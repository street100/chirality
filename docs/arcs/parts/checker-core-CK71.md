---
row: checker-core/CK71
arc: checker-core
title: arithmetic transfer functions over the refinement domain, so a value moved through `+`, `-`, `*` or `shl` by a literal keeps an interval sound at the 64-bit word
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-22
---

# checker-core/CK71: arithmetic transfer functions over the refinement domain

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22 against `HEAD` `f91934c5`; `lib/typing/kernel.chiral` last changed at
`b3f9e7ea` and `lib/typing/refine.chiral` with it, so every line cited in them holds at the
later heads the prototype ran on (`9498177b`, `ad3648a2`, `d8297485`). The prototype ran on
shredtower through `tools/contain/remote.sh`, promoted `bin/chirality-bin` sha256
`1fedfb24efe18b8b`, the patched compiler `aa7dee4e0c13e10e`. Sources, run scripts and logs,
no ELF: `records/probes/session-5ac3cc62-ck71.tar.xz` (its `README` maps each log).

## 1. The obligation

- **The row:** a term built from `+`, `-`, `*` and `shl` by a literal, checked against a
  refinement, gets an interval derived from its operands' intervals, and the interval
  holds for the 64-bit two's complement instruction the lowering emits. A bound that would
  leave the word widens the result to the whole word; no interval wraps. `(+ (* h 16) l)`
  over two digits in `[0, 16)` proves a byte; `(- x 1)` under `(<i x 1)` false proves
  `x - 1 >= 0`; `(+ lo 1)` under `lo <= n` with `n <= 255` proves `lo + 1 <= 256`.
- **Boundary:** the four operations the row names. `/` and `%` stay outside (§5
  question 7). The relational fact `c < n` entails `c + 1 <= n` is `E41`'s
  (`docs/arcs/parts/memory-discipline-M4.md:714`, K-b;
  `docs/elements/specs/E41-region-types-SPEC.md:29-42`). An application written *inside* a
  refinement atom is `enforcement/N22`'s (`docs/arcs/enforcement-arc.md:576`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as
  refusing refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155-156`),
  through the refusal half: a sum, difference, product or shift whose bounds leave the word
  stays refused, each under a mutant (§6). The admitting half serves [[goals/enforcement]]
  through the out-of-range values row and the overflow row of
  [[bug-classes]] (`docs/definitions/bug-classes.md:84`, `:86`), and Shard 1's truncation
  row of [[banks/attack-position]] (`docs/banks/attack-position.md:73`), where a byte is
  held by proving the value.
- **Goal:** [[goals/self-hosting]], condition 4 (`docs/goals/self-hosting.md:52`), through
  requirement 3; [[goals/enforcement]] through the rows above.
- **Consumers:** `lowering-and-emit/LE94`'s residue L1, L2 and L3
  (`docs/arcs/parts/lowering-and-emit-LE94.md:469-471`, record LE-46 at
  `records/lowering-and-emit.md:422`), each today routed through `lowering-and-emit/LE96`'s
  checked conversion (`docs/arcs/lowering-and-emit-arc.md:748`).

## 2. What the tree holds

**Bank.** No bank refracts the refinement domain. [[banks/bounds]] reads the bounds class
whole and lists its proofs at two levels; [[banks/erasure]] shard C records that a
refinement is checked nowhere at run time, which is what every range rule here trusts.
CK36's design (`docs/arcs/parts/checker-core-CK36.md` §2) measured the same absence and
built no bank, and this row adds one rule family to the mechanism that design placed, so
none is built here either; the bank question is the same one CK36 left open.

| what exists | where | rung | reached by |
|---|---|---|---|
| the domain: inclusive floor and ceiling as `Maybe I64`, a hole list, symbolic `(op, level)` facts | `lib/typing/refine.chiral:13-18` | IMPLEMENTED | every refinement the kernel evaluates |
| `entails`: emptiness first, then floor, ceiling, holes, and the seat's symbolic facts as a syntactic subset of the value's | `lib/typing/refine.chiral:93-102`, `sym-subset` at `:86` | IMPLEMENTED | `check-against` (`lib/typing/kernel.chiral:1878-1890`) |
| `c-atom`, whose `s-gt` and `s-lt` arms compute `k + 1` and `k - 1` unguarded (PRB-17's wrap) | `lib/typing/refine.chiral:113-121` | IMPLEMENTED | `fold-atoms` (`kernel.chiral:1783-1792`), `apply-ops` (`:1964-1972`) |
| E275's four bitwise rules over a non-negative ceiling `Maybe I64`: `bt-lit`, `bt-nn`, `bt-band`, `bt-bor` with the smear, `bt-shr`, `bt-ceil-c` | `lib/typing/refine.chiral:169-203` | ENFORCED, Phase 72 23/0 at HEAD (`results3.log`) | `bt-op` |
| the walk: `bt-rng` (literal, prim spine, else leaf), `bt-leaf` (infer, `base-cns`, `bt-nn`), `bt-op` (four bitwise heads, else leaf), `bt-entails?` | `lib/typing/kernel.chiral:1892-1922` | ENFORCED | `check-against`'s refused branch, `:1890` |
| arithmetic heads: `+`, `-`, `*` fall to `bt-leaf`, which infers `I64` and reads no range; `shl` likewise | `kernel.chiral:1919` | absent | nothing |
| narrowing: a comparison of two operands, each a literal or a bare variable, tightens a variable's constraint per branch; against a literal it adds a constant bound, against a variable a symbolic fact keyed by that variable's level | `learn-ops` `:1955`, `apply-ops` `:1964-1972`, `narrow-side` `:1973`, `narrow-branch` `:1987` | IMPLEMENTED | `proc-branch2` (`:1712`) |
| a symbolic fact is read only by `sym-subset`; nothing reads the bounding binder's own constant bounds through it | `refine.chiral:86-91`, `:102` | absent | |
| refinement atom operands: a literal or a bare variable, else `jg-refine-opnd-form` | `operand-ok?` `kernel.chiral:1830-1834`, `check-ratoms` `:1858-1871` | IMPLEMENTED | written refinements only |
| run-time semantics: `I64` overflow wraps silently | `docs/definitions/bug-classes.md:86` | stated | |
| the instructions: `add` `lib/lowering/x64/mach.chiral:150`, `sub` `:152`, `imul` `:154` and `imul rax, rax, imm32` `:911`, `shl rax, imm8` `:348`, the dispatch `:368-372`, `:398`; a literal operand `:1065` (`imul` at an `imm32`) and `:1089-1091` (`shl` at a count 0 to 63 as `imm8`, any other through `rcx` and `shl rax, cl` `:342`) | `lib/lowering/x64/mach.chiral` | IMPLEMENTED | every compile |
| the one folder: `fold-prim` folds `+`, `-`, `*` with the compiler's own (wrapping) operations; `shl` is not folded | `lib/lowering/upper/optimize.chiral:62-66` | IMPLEMENTED | the optimizer |

**The three consumer sites, probed.** LE94's revisit measured each refused at the promoted
binary (`docs/arcs/parts/lowering-and-emit-LE94.md:437-445`, probes c1, h2, h3 in
`records/probes/session-5ac3cc62-le94-rv.tar.xz`). L1 is `pt-pair`'s `(+ (* h 16) l)`
(`lib/evidence/pin-text.chiral:135-139`), L2 `sh-split-go`'s `(- x 1)`
(`lib/crypto/shamir.chiral:74-80`), L3 `sr-at-all`'s `(+ lo 1)`
(`lib/crypto/shamir-refresh.chiral:133-138`). L2's guard is `(<i x x0)` with `x0` a binder,
and L3's `(<i n lo)`, so each needs a symbolic fact read through the other binder's bounds
as well as the arithmetic rule.

**Ownership as the tree records it.** CK36 §5 question 3 put `+ - * / %` outside and read
the constant sum as M4's K-b under `E41` (`docs/arcs/parts/checker-core-CK36.md` §5); the
arc's *What this arc does not take* repeats it (`docs/arcs/checker-core-arc.md:358`);
GAP-23's owner cell reads "`+ - * / %` stay open under `E41`"
(`records/lenses/gaps.md:313-324`). K-b names two facts, "`c < n` entails `c + 1 <= n`, and
two lengths under a bound sum under the ceiling" (`memory-discipline-M4.md:714`). The first
is relational and is the linear sum `E41`'s SPEC scopes, a sum of atoms against an atom
(`E41-region-types-SPEC.md:29-42`). The second is a constant interval sum: M4's probe P6a,
`bbuf-new` at `(+ a b)` with `a` and `b` each under 2^58 (`memory-discipline-M4.md:575`),
is this row's a1 at another width. This row was opened at `bb113bcb` to take GAP-23's
arithmetic half, so the constant half of K-b moves here and the relational half stays.

**Prior art.** Go's `prove` pass and the Linux eBPF verifier both widen to the word on
overflow, and both stop short of signed multiplication.
- Go (`GOPROVE`, go1.25.0, pinned 2026-11-19). The add keeps both bounds only when both
  sums fit, else the full limit:
  GOPROVE:251 "func (l limit) add(l2 limit, b uint) limit {"
  GOPROVE:253 "min, minOk := safeAdd(l.min, l2.min, b)"
  GOPROVE:356 "var noLimit = limit{math.MinInt64, math.MaxInt64, 0, math.MaxUint64}"
  Multiplication is unsigned only:
  GOPROVE:300 "// Signed is harder, so don't bother. The only useful"
  The relational step is a separate rule over facts, the split this design draws between
  the constant domain and `E41`:
  GOPROVE:980 "// x+1 > w  ⇒  x >= w"
- eBPF (`BPFVERC612`, `kernel/bpf/verifier.c` at v6.12, pinned this run). The add widens
  both signed bounds when either sum overflows:
  BPFVERC612:13509 "if (check_add_overflow(*dst_smin, src_reg->smin_value, dst_smin) ||"
  BPFVERC612:13510 "check_add_overflow(*dst_smax, src_reg->smax_value, dst_smax)) {"
  The 64-bit multiply gives up on any negative operand and on any operand above 2^32:
  BPFVERC612:13610 "if (smin_val < 0 || dst_reg->smin_value < 0) {"
  BPFVERC612:13618 "if (umax_val > U32_MAX || dst_reg->umax_value > U32_MAX) {"
  CK36's FD-152 row 38 (CVE-2021-3490) is the defect class of an inverted interval, which
  §5.1's invariant forbids here too.
- Liquid Haskell (`LHOPTIONS`, pinned this run). Linear arithmetic goes to the SMT solver
  and multiplication can be made uninterpreted:
  LHOPTIONS:670 "division and multiplication on integers are interpreted by `z3`. To treat division"
  LHOPTIONS:671 "and multiplication as uninterpreted functions use the `--linear` flag."
  Whether it models `Int`'s machine wrap was not settled from a pinned source and is owed.
- Cousot and Cousot (POPL 1977) is the interval domain's origin. The PDF at
  `di.ens.fr/~cousot` answered 200 and is a scan with no text layer this VM can extract,
  so it is unpinned and owed. Wrapped intervals (Navas et al., signedness-agnostic
  analysis), the precise alternative to widening, are unpinned and owed.
- Queries over `records/findings.md`: `Cousot` 0, `prove pass` 0 outside FD-234 (Go's
  prove read for bounds-check removal, not its arithmetic), `overflow` in an FD title 0.
  FD-255 ties the three pins (`records/findings.md:7032`).

## 3. The delta

1. **No arithmetic transfer rule.** `bt-op` names four bitwise heads and hands `+`, `-`,
   `*` and `shl` to `bt-leaf` (`kernel.chiral:1911-1919`), so every arithmetic term reads
   as no range. Measured: a1 to a7, h2, h3 and the three site probes refuse at the promoted
   binary (`results.log`).
2. **The walk's carrier cannot hold a negative floor.** E275's `Maybe I64` is a
   non-negative ceiling or "may be negative" (`refine.chiral:169-185`). `(- x y)` over
   `[0, 255]` and `[1, 255]` is `[-255, 254]`, and `(* x x)` over `[-10, -1]` is `[1, 100]`;
   neither is expressible, and h3, `(bor (shl h 4) l)`, needs the bitwise rule to read the
   arithmetic rule's answer. One carrier serves both families or two walks call each other
   (§4).
3. **A symbolic fact is never read through its binder.** L2 needs `x >= x0` with `x0 >= 1`
   to give `x >= 1`; L3 needs `lo <= n` with `n <= 255` to give `lo <= 255`. Neither is a
   new relational fact: each tightens one binder's constant bounds by another's.
4. **No overflow discipline exists to inherit.** Nothing in the checker computes a bound by
   addition except `c-atom`'s unguarded `k + 1` and `k - 1` (`refine.chiral:118`, `:120`).
5. **What is not missing:** the hook (`check-against`'s refused branch), the meet
   (`entails`), the bitwise rules, the narrowing that writes the facts, and the instruction
   semantics. The delta is the rules, the carrier, the one-step reading of symbolic facts,
   and the overflow test.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a second walk for arithmetic beside E275's

- **Form:** E275's walk and its `Maybe I64` ceiling stay as built. A new walk over a
  signed interval handles `+`, `-`, `*`, `shl`; each walk calls the other where a bitwise
  head meets an arithmetic operand or the reverse, converting at the crossing.
- **Costs:** two carriers, two leaf readers and four conversions, mutually recursive
  across the two files. E275's mutants keep their targets.
- **Forbids:** nothing Shape B admits. It keeps two answers to "what range does this leaf
  have", which must agree, and is a second statement of one rule.

### Shape B: one walk over a signed interval

- **Form:** the walk answers `Rng`, `(rng lo hi)` with `lo <= hi` always, the word
  `[MIN, MAX]` meaning no range. A literal is its point. `band`, `bor`, `bxor`, `shr` keep
  E275's rules over the operands' ceilings, read as `hi` when `lo >= 0` and "may be
  negative" otherwise, their answer `[0, h]`. `+`, `-`, `*` and `shl` at a literal 1 to 62
  take interval rules that compute every bound with an overflow test and answer the word
  when any test fails. A leaf infers and reads its refinement; each of its symbolic facts
  `(op, level)` is tightened once by the constant bounds of the binder at that level in the
  current context. The meet is `entails (constraint (some lo) (some hi) nil nil) cns`.
  E275's `bt-lit`, `bt-nn` and `bt-ceil-c` retire. Prototype: 63 lines appended to
  `refine.chiral`, about 50 changed in `kernel.chiral` (archive, `refine-add.chiral`,
  `kernel-walk.chiral`).
- **Costs:** E275's MT1, MT4, MT6 and MT7 aim at the three retired helpers and survive
  against the patched lib (Phase 72 19/4, `results3.log`); the SPEC re-aims them at
  `ar-cl`'s floor test and `ar-of-c`, `ar-c`. A let-bound intermediate still loses its
  range, as under E275.
- **Forbids:** an inverted or empty derived interval, by construction; a wrapped bound,
  by the overflow tests; reading a fact through more than one binder.

### Shape C: interval rules in `infer`

- **Form:** `infer`'s application arm returns `v-refine I64 [lo, hi]` for the eight heads,
  so ranges flow through `let` and narrowing.
- **Costs:** every arithmetic application in the tree gets a new inferred type. CK36's Q5
  measured the cost for `band`: an inferred `case` takes its first arm's refined type and
  refuses a plain later arm, PRB-48; `E307` (the join) and `E286` (the pushed want) are
  specced and unbuilt (`docs/elements/ledger.md:539`, `:560`). `+` is far more frequent than
  `band`.
- **Forbids:** what B forbids, plus programs that check today until `E307` builds.

### Shape D: refined signatures on new extern names

- **Form:** Liquid Haskell's assume route: `add8` and friends with a refined result.
- **Costs:** a sum's interval depends on both operands' intervals, which no atom can name
  until `enforcement/N22` admits an application as an operand; each signature a trust root.
- **Forbids:** any operand-dependent interval, which is every consumer here.

### Sub-forks inside Shape B

- **Overflow:** widen to the word (Go, eBPF) or keep a wrapped interval (wrapped-interval
  domains). Widening needs no new carrier and no consumer needs the wrapped answer.
- **`*`:** signed corners with a checked product, or non-negative operands only (Go,
  eBPF), or a literal factor only. The corner rule is the textbook interval product and
  costs one more test than the non-negative rule; the consumers need only non-negative.
- **Symbolic facts:** drop them (L2 and L3 stay refused), read each once through its
  binder's constant bounds, or carry them through `+` and `-` relationally (`E41`).

**The tree does not settle the shape**: A to D are buildable on today's kernel, so the row
is not `direct`.

## 5. The call

- **Chosen:** Shape B, with widening, signed corners and the one-step reading, because it
  is the only form that proves all three consumer sites (measured), it states each range
  rule once, and it changes no inferred type: every program that checks today still checks
  (E275's fifteen samples give the same verdicts under both compilers, and Phases 73, 77
  and 69 read 29/0, 23/0 and 11/0 under both, `results.log`, `results2.log`).

**The prototype.** Every probe under the promoted and the patched compiler, `bin/chirality
check`, sources in the archive under `tree/prog/`.

| probe | what | promoted | patched |
|---|---|---|---|
| `l1` | L1: `pt-hexv` answering a digit in `[0, 16)` (written `(- d 48)` and `(- d 87)` under nested guards, no mask), `pt-pair` building `(pr-byte (+ (* h 16) l))` into a byte field | refused | **OK** |
| `h2`, `h3` | LE94's h2 `(+ (* h 16) l)` and h3 `(bor (shl h 4) l)` at `pack-u8` | refused | **OK** |
| `ck71s/shamir` | L2: LE94's copy of `shamir.chiral` with `le96-to-byte x` removed, `sh-split-go`'s `x` at the byte type and `x0` at `[1, 256)`, `sh-split`'s `or` test written nested | refused | **OK** |
| `ck71s/shamir-refresh` | L3: LE94's copy with `le96-to-byte lo` removed, `lo` at `[0, 256]` and `n` at the byte type | refused | **OK** |
| `le94rv/c1` | LE94's c1, a counter decremented under both guards | refused | **OK** |
| `l1n-digit`, `l1n-mul`, `h3n` | L1 with `(- d 86)`, with `(* h 17)`, with `(shl h 5)` | refused | refused |
| `ck71s/shamir-neg`, `shamir-refresh-neg` | L2 with `x0` floored at 0; L3 with `n` up to 256 | refused | refused |
| a1, a2 | GAP-23's probes: `a + b` in `[0, 2^27)` and `a * b` in `[0, 2^52)` from `[0, 2^26)` | refused | OK |
| a3 | `(+ (band a 127) (band b 127))` at a byte, GAP-23's mixed probe | refused | OK |
| a4, a5 | `(* x x)` over `[-10, -1]` at `[1, 100]`; `(- x y)` at `[-255, 255]` | refused | OK |
| a6, a7, a8 | `(shl x 1)` from `[0, 2^62 - 1]`; `(+ x 1)` from a byte at `[1, 256]`; `(- x 1)` under `(<i x 1)` false | refused | OK |
| a9, a10, a11 | `lo <= n`, `n <= 255`; `n >= x0`, `x0 >= 1`; `lo < n`, `n <= 256` | refused | OK |
| r1 | `(+ x 1)` from `[0, MAX]` at `>= 1` (wraps to `MIN`) | refused | refused |
| r2, r6 | `(- x 1)` under `(<i x 0)` false; `(- 0 x)` from `<= 0` (`0 - MIN` wraps) | refused | refused |
| r3, r12 | `(* a b)` from `[0, 2^32]` at `>= 0`; `(* x 3)` from `[-2^62, 0]` at `<= 0` | refused | refused |
| r4, r5 | `(shl x 63)` from `[0, 1]`; `(shl x 1)` from `[0, 2^62]` | refused | refused |
| r7, r8 | a3 at `< 254`; a4 at `[2, 100]` | refused | refused |
| r9, r10, r11 | a9 with `n <= 256`; a11 at `< 255`; a10 with `x0 >= 0` | refused | refused |

**Mutants**, each a compiler from the patched lib with one edit to `refine.chiral`, run on
every refusal probe: M1, `ar-add`'s overflow test dropped, admits r1 alone; M2, `s-lt`
read as `<= h - 2`, admits r10 alone; M3, `ar-mul`'s test dropped, admits r3 alone
(`results.log`). The patched compiler reaches its fixpoint at the first generation, C1 ==
C2 == C3 at `aa7dee4e0c13e10e` (`results2.log`).

**How the facts meet the rest of the kernel.**
- **`entails`.** The walk's answer becomes a constraint with both bounds present, no holes
  and no symbolic facts. `entails` (`refine.chiral:93-102`) decides it on floor and ceiling
  alone; a hole the seat punches inside the interval refuses (`holes-ok`, `:45-54`); a
  symbolic atom on the seat refuses, since `sym-subset` finds no fact on the left
  (`:86-91`, `:102`). That last refusal is where `E41` begins: a seat `(<= n)` against
  `(+ c 1)` under `c < n` (M4's P1) stays refused here.
- **`operand-ok?` and `enforcement/N22`.** Untouched. The walk derives a range for a
  *checked term*; `operand-ok?` (`kernel.chiral:1830-1834`) governs the operand of an
  *atom written in a type*. `(refine I64 (< (+ n 1)))` is still refused as
  `jg-refine-opnd-form`, and `fold-atoms` still answers none on it (`:1783-1792`). When
  `N22` admits a saturated application as an operand it needs a term-keyed fact
  (`docs/arcs/enforcement-arc.md:576`); this row's interval is not one.
- **Symbolic bounds through `+` and `-`.** Dropped at the arithmetic node: the result
  carries no symbolic fact, which only widens. At a leaf, each fact `(op, level)` is read
  once through the binder at that level, its constant bounds from `base-cns`: `<= n` gives
  `hi := min(hi, n.hi)`, `< n` gives `min(hi, n.hi - 1)` only when `n.hi > MIN`, `>= n`
  gives `lo := max(lo, n.lo)`, `> n` gives `max(lo, n.lo + 1)` only when `n.lo < MAX`, `<>`
  nothing. The bounding binder's own symbolic facts are not chased. The relational answer,
  `c < n` giving `c + 1 <= n`, is `E41`'s.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | one walk or two | RESOLVED: one walk, one carrier | §3 item 2: h3 needs `bor` over `shl`'s answer, measured; two walks state each leaf reading twice, which the splitting law counts as one rule written twice (`docs/definitions/splitting-law.md:19-23`) |
| 2 | overflow | RESOLVED: widen to the word | the row's own text; `docs/definitions/bug-classes.md:86` (overflow wraps silently at run time); GOPROVE:251-256, :356 and BPFVERC612:13509-13510 do the same; r1, r6, r12 and M1 measure it |
| 3 | `*` over signed operands | RESOLVED: signed corners, each product tested `\|a\| <= MAX / \|b\|`, `MIN` as a factor widening | §5.1 proves it; Go (GOPROVE:300) and eBPF (BPFVERC612:13610, :13618) stop at non-negative, which is a subset; the corner rule costs one test more and a4, r8, r12 exercise its signed half |
| 4 | `shl` counts | RESOLVED: 1 to 62 as a product by `2^s`; any other literal, and any non-literal count, the word | `2^63` is not a positive `I64`; a count outside 0 to 63 goes through `cl` masked to six bits (CK36 §5.1, `mach.chiral:348`, `:398`, the literal dispatch `:1089-1091`); r4, r5 |
| 5 | symbolic facts | RESOLVED: read once through the bounding binder at a leaf; relational output DEFERRED(`E41`) | L2 and L3 need exactly the one-step reading (`shamir-neg` and `shamir-refresh-neg` show the binder's bound is what decides); K-b's relational half is `E41`'s by `memory-discipline-M4.md:714` and `E41-region-types-SPEC.md:29-42` |
| 6 | check side or infer side | RESOLVED: check side | CK36 §5 question 2's reason, PRB-48, holds with `E286` and `E307` unbuilt |
| 7 | `/` and `%` | outside this row | the row names four operations; `/` traps on a zero divisor (`bug-classes.md:86`) and `idiv` on `MIN / -1`, a different soundness argument (CK36 §5 question 3); GAP-23 keeps them, owner none, residue |
| 8 | an empty leaf constraint (a narrowed binder whose floor passed its ceiling) | RESOLVED: reads as the word | CK36 §5.1's guard: an empty operand would make every rule's answer entail everything; reading the word is the conservative branch |
| 9 | E275's retired helpers and their mutants | DEFERRED to the SPEC | measured: MT1, MT4, MT6, MT7 survive against the patched lib (`results3.log`); the SPEC retires `bt-lit`, `bt-nn`, `bt-ceil-c` and re-aims the four at `ar-cl`'s `lo < 0` test, `ar-of-c` and `ar-c`. Deleting the helpers leaves the four needles (`tools/test/refine-bits.sh:88`, `:91`, `:94`, `:95`) matching nothing, and the gate refuses such an edit (`:20`), so the re-aim lands in the retiring commit or Phase 72 goes red |
| 10 | the gate's home: Phase 72 widened or a new phase | DEFERRED to the SPEC | as CK36 §5 question 7 and CK34 §6 left it |
| 11 | `LE96` once L1 to L3 prove | not this row | LE94's §5c table names this row as what retires each (`lowering-and-emit-LE94.md:469-471`); whether `LE94` builds after this row or with `LE96` first is the queue's order, residue |

No question here is the author's.

### 5.1 Soundness against the lowering

Values are 64-bit two's complement. `MIN = -2^63`, `MAX = 2^63 - 1`. The instructions are
`add`, `sub`, `imul` (register and `imm32` forms) and `shl rax, imm8`
(`mach.chiral:150-154`, `:348`, `:911`), each computing the exact result modulo 2^64, and
`fold-prim` folds `+`, `-`, `*` with the compiler's own instructions
(`optimize.chiral:62-66`), so there is one semantics.

- **`+`.** If `a1 + a2` and `b1 + b2` are both in the word, then for every `x` in
  `[a1, b1]` and `y` in `[a2, b2]` the true sum lies in `[a1 + a2, b1 + b2]`, inside the
  word, so the instruction computes it without wrapping. `ar-add-ok a b` tests `a <= MAX -
  b` for `b >= 0` and `a >= MIN - b` for `b < 0`; neither subtraction can wrap.
- **`-`.** `[a1 - b2, b1 - a2]`, tested by `ar-sub-ok`: `a >= MIN + b` for `b >= 0`, `a <=
  MAX + b` for `b < 0`. `0 - MIN` fails the test (r6).
- **`*`.** A product over a box takes its extremes at the corners, so if the four corner
  products are in the word, every product is, and the interval is the corners' min and max.
  `ar-mul-ok a b` answers true when either is 0, false when either is `MIN` (whose
  magnitude is not an `I64`), and otherwise `|a| <= MAX / |b|`, with `|b| >= 1` so the
  division is by a positive value and cannot trap.
- **`shl` by `s` in 1 to 62.** `x << s` is `x * 2^s` modulo 2^64 for every `x`, negative
  included, so the rule is `*` by the point `[2^s, 2^s]`, `2^s` computed as `(shl 1 s)`
  with `s <= 62`.
- **Widening.** When any test fails the answer is the word, which entails only a
  refinement every `I64` satisfies. No rule computes a bound outside its tests, so no
  bound wraps; M1 and M3 show what a dropped test admits.
- **No empty or inverted answer.** Every rule's inputs satisfy `lo <= hi`, and so does its
  output: `+` adds floor to floor and ceiling to ceiling; `-` takes `a1 - b2` and `b1 - a2`,
  ordered because `a1 <= b1` and `a2 <= b2`; `*` takes the minimum and the maximum of the
  same four corners, ordered by construction and not by monotonicity, which `*` lacks over
  signed operands. The word and the literal point satisfy it; a leaf whose constraint is empty reads as the word (question 8). The bitwise rules
  keep E275's `[0, h]`, `h >= 0`.
- **The one-step reading.** A fact `(op, level)` on `x` was written by a guard comparing
  `x`'s value with the binder at `level`, on the path to this leaf; binders are immutable,
  so the comparison still holds, and the bounding binder's constraint holds of its value.
  `< n` becomes `<= n.hi - 1` only when `n.hi > MIN`, and `> n` becomes `>= n.lo + 1` only
  when `n.lo < MAX`, so the reading never computes PRB-17's wrap. A level outside the
  context is skipped. A type cannot carry a fact out of the bounding binder's scope:
  `E276`'s escape check counts symbolic levels (`sym-top`, `kernel.chiral:1656`) and refuses
  a let body or case arm whose type names a dropped binder (`ensure-escapes`, `:1677`), so a
  level the walk reads names the binder the guard compared against, never a later binder at
  the same level. M2 shows what an off-by-one reading admits.
- **What the rule trusts.** As E275: a binder's refinement, checked nowhere at run time
  ([[banks/erasure]] shard C), and the entry argument's, which `E270` refuses
  (`docs/definitions/bug-classes.md:84`).
- **Cost.** The walk infers each leaf once and visits each arithmetic node once. At HEAD an
  arithmetic term on the refused branch is inferred whole once by `bt-leaf`; under Shape B
  its leaves are inferred instead, the same work. No new re-inference is added beyond what
  `check-against` already does (`kernel.chiral:1878-1890`).

## 6. The mint packet

- **Elements:** one. The carrier, the four arithmetic rules, the one-step reading and the
  retirement of E275's ceiling helpers constrain each other through one invariant (every
  answer an interval `lo <= hi` with no wrapped bound) and one gate.
- **Not `direct`.** §4 found the shape unsettled by the tree, and questions 9 and 10 are
  the SPEC's.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **Arithmetic transfer functions over the refinement domain**: on check-against's refused branch, E275's walk answers a signed interval [lo, hi], lo <= hi; + - * and shl by a literal 1 to 62 take interval rules whose every bound is tested against the 64-bit word, the whole word answered when a test fails, so no interval wraps; band, bor, bxor and shr keep E275's rules read through the interval's ceiling; a leaf's symbolic facts are read once through the bounding binder's constant bounds; so LE94's three residue sites (pt-pair's byte, sh-split-go's x, sr-at-all's lo) prove | law | Go's prove pass widening to noLimit on overflow (GOPROVE:251-256, :356), the eBPF verifier's scalar_min_max_add and _mul (BPFVERC612:13509-13510, :13610, :13618), both in FD-255; interval domain (Cousot 1977, unpinned) | internal | GAP-23's arithmetic half: no arithmetic operation moved a value through the domain, so (+ (* h 16) l) over two digits could not be a byte and LE94's L1 to L3 took LE96's checked conversion; / and % stay GAP-23's | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | Arithmetic transfer functions over the refinement domain: the walk's carrier a signed interval, rules for + - * and shl at a literal 1 to 62 with every bound tested against the word, E275's bitwise rules read through the ceiling, symbolic facts read once through the bounding binder; bt-lit, bt-nn, bt-ceil-c retired. Check: admits a1-a11, h2, h3, l1, the L2 and L3 module copies, LE94's c1, the audit's c01-c10; refusals r1-r12, h3n, l1n-digit, l1n-mul, the L2 and L3 negatives, the audit's x01-x17, s01-s08, b01-b08, y01-y15 (records/probes/session-5ac3cc62-ck71-audit.tar.xz); mutants M1 add test dropped (r1), M2 s-lt read at h - 2 (r10), M3 mul test dropped (r3), M4 the corner min and max dropped, an inverted interval (r8), M5 two corners tested of four (x09, x10), M6 the bounding binder's level read as an index (y07 admitted; a9, a10, c03, c07 and the L2 and L3 copies refused), and E275's MT1, MT4, MT6, MT7 re-aimed at their successors (MT1's at ar-cl's floor test: dropped, it admits b01-b08) with Phase 72's rows unchanged; BUILD RULE C1 == C2 | checker-core/CK71 | SH |`
- **Size:** 2 compiler files. `lib/typing/refine.chiral`: about 63 lines added (the
  prototype's `refine-add.chiral`), about 15 retired (`bt-lit`, `bt-nn`, `bt-ceil-c`), the
  header's non-goal line (`:7`) amended. `lib/typing/kernel.chiral`: about 50 lines in
  `:1892-1922`, three declares at `:580-582` retyped and two added (the prototype's diff).
  The gate: 92 sources (fifteen admit probes, fifteen refusal probes, the L2 and L3 copies
  and their two negatives, and the audit's 48 refusals and ten admits), six new mutants (M1
  to M3, and the audit's M4 to M6), four re-aimed, about 200 to 300 lines wherever question
  10 lands. Basis: the prototype and the audit, measured, and CK36 §6's gate size. Both compiler files are inside the closure,
  so the BUILD RULE runs.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK36` (`E275`), `checker-core/CK10`
  (`E9`, PRB-17, PRB-48), `checker-core/CK39` (`E286`), `checker-core/CK48` (`E307`),
  `E41`, `enforcement/N22`, `lowering-and-emit/LE94`, `lowering-and-emit/LE96`,
  `docs/arcs/parts/memory-discipline-M4.md` K-b, `records/lenses/gaps.md` GAP-23.

### Residue for the orchestrating session

The arc file is unedited; each line below is the session's to place.

| what | why | where it would go |
|---|---|---|
| CK71's roster cell: the shape (one walk over a signed interval, widening, signed corners, the one-step reading) and the retirement of three E275 helpers | the cell names the four operations and the overflow rule and not the symbolic reading L2 and L3 need | `docs/arcs/checker-core-arc.md:689`, a dated ⚑ note |
| the ownership line "`+ - * / %` stay outside under `E41`" | the constant half of K-b moves to this row; the relational half and `/`, `%` do not | `docs/arcs/checker-core-arc.md:358`, CK36's question 3 (`docs/arcs/parts/checker-core-CK36.md` §5), M4's K-b row (`memory-discipline-M4.md:714`, P6a now this row's) |
| GAP-23's owner cell | `+ - * shl` become CK71's; `/` and `%` stay open with no owner and no row; a row is owed if any consumer needs them | `records/lenses/gaps.md:324` |
| `LE96`'s consumers | L1 to L3 prove under this row; `LE94` §5c, §6's blocking condition and `LE96`'s row read them as `LE96`'s | a revisit of `LE94` and `LE96` once this row builds, or the queue ordering this row before `LE94`'s build |
| E275's gate | MT1, MT4, MT6, MT7 survive against Shape B's lib, measured | the SPEC's re-aim, in the commit that deletes the helpers; the four needles are `tools/test/refine-bits.sh:88`, `:91`, `:94`, `:95` (§5 question 9) |
| a gate hole found in passing | a 0-byte compiler handed as `CHIRALITY_COMPILE` makes `bin/chirality check` print OK at exit 0 on a program the promoted binary refuses (`remote4.out`); a mutant build that fails to empty output would read every refusal as an admit | placed as `checker-core/CK72` at `f1714abb` (`docs/arcs/checker-core-arc.md:690`) |
| prior art owed | the `FD` row over GOPROVE, BPFVERC612 and LHOPTIONS is written, FD-255 (`records/findings.md:7032`); still owed: Cousot and Cousot 1977 and a wrapped-interval paper pinned, and whether Liquid Haskell models `Int` wrap | a `research` run |

## 7. Design audit, 2026-11-22

`pipeline-audit` at DESIGN level, at `e610e9dc`; `git log f91934c5..HEAD` touches none of
`lib/typing/`, `mach.chiral`, `optimize.chiral`, `prelude.chiral`, `pin-text.chiral`,
`shamir.chiral`, `shamir-refresh.chiral`, `refine-bits.sh` or `gate-refine-bits.chiral`.
**Verdict: PASS**, nine FIXes, no FLAG. The mint is the session's: this run writes neither
the arc, the catalog nor the ledger, so `python3 tools/pack/pack.py checker-core/CK71 --mint`
is owed, and it takes the next number free tree-wide, since the arc holds no band.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below, and the
eleven pinned quotes resolve (`tools/xlat/xlat.sh check`, 11 of 11). The delta is real: the
walk at `kernel.chiral:1896-1922` hands every head but the four bitwise ones to `bt-leaf`,
and no bank or element computes an arithmetic range. The four shapes are distinct. Each
RESOLVED cites a settled doc or a measurement; questions 9 and 10 defer to this element's
own SPEC. The band reads `UNASSIGNED`, as the arc reserves none. The rule designs no
primitive that builds, formats, parses, frees, indexes or crosses, so no position sweep is
owed. The only callers of `bt-lit`, `bt-nn` and `bt-ceil-c` are the walk itself and Phase
72's mutant needles (`tools/test/refine-bits.sh:88`, `:91`, `:94`, `:95`); `bt-top`,
`bt-band`, `bt-bor` and `bt-shr` stay called.

**Soundness, worked.** `ar-add-ok` and `ar-sub-ok` each compute `MAX - b`, `MIN - b`,
`MAX + b` or `MIN + b` only on the sign of `b` that keeps it in the word, and are exact at
`b = MIN` and `b = MAX`. `ar-mul-ok` answers true on a zero factor, false on `MIN` (so
`ar-abs` never meets it, and `-1 * MIN` is refused), and otherwise `|a| <= MAX / |b|` with
`|b| >= 1`, exact for truncating division; a product equal to `MIN` widens, which is
conservative. The four corners bound a bilinear product, so all four tested and the min and
max taken is the whole range. `shl` at 1 to 62 is `* 2^s` modulo 2^64 for every `x`; 0, 63,
64 and above, a negative literal and a non-literal count answer the word, and the lowering
masks every count outside 0 to 63 through `cl` (`mach.chiral:1089-1091`). The word as a
constraint is never empty: `is-empty` wraps `(+ (- h l) 1)` to 0 at `[MIN, MAX]`, then
`range-punched` over no holes answers false, so a widened answer never reaches entailment's
vacuous branch. `ar-cl` reads "may be negative" whenever `lo < 0`, so no bitwise rule takes
a ceiling from an interval with a negative floor. A level the walk reads names the binder
the guard compared against, by `E276`'s escape check (the FIX to §5.1).

**Probes, on shredtower** through `tools/contain/remote.sh -c HEAD` at `dc03ad5f`, promoted
`bin/chirality-bin` `5682ca7b0891c5de` (E383's), the prototype's two files unchanged as the
patch, patched compiler `7891b25f5db8c584`, C1 == C2. **The three LE94 sites still prove:**
`l1`, `ck71s/shamir` (L2), `ck71s/shamir-refresh` (L3), with `h2`, `h3` and LE94's `c1`, all
refused by the promoted binary and OK under the patch; `l1n-digit`, `l1n-mul`, `h3n` and
both negatives stay refused, as do r1 to r12; a1 to a11 prove. **48 adversarial probes, each
trying to prove an out-of-range value, all refused under both compilers:** x01 to x17 (`+`
and `-` at both ends of the word, `0 - x` and `x - 2` at `MIN`, `x * -1` and `-1 * x` over a
floor at `MIN`, each of the four corners overflowing alone, `x * x` at 3,037,000,500 either
sign, `x * 2` at 2^62, `MIN * -1` as two binders), s01 to s08 (`shl` at 62 over `[0, 2]` and
`[-3, 0]`, at 63, 64, 65 and -1, at a non-literal count over `[0, 70]`, at 1 below
`-2^62`), b01 to b08 (each bitwise rule over a negative floor, alone and over `(- x 10)`,
`(- x 1)`, `(shl x 4)` and `(* x -1)`), y01 to y15 (an unbounded bounding binder; a fact
read after a shadowing let, a shadowing lambda parameter, case fields with byte ranges and a
data parameter, each placing a tighter binder at a later level; a lower-only narrowing; the
wrong direction; `=i` false; `x < x`; `<=i` at 256; and two dangling levels carried out of a
let and a case arm, which `E276` refuses before the walk). 46 refuse as `cannot prove
refinement`, y08 and y15 as the let and case escape refusals. Ten admit controls (c01 to
c10: signed corners, `band` over a negative floor, the same symbolic forms with a byte
bound) all prove under the patch, so the refusals are the rules' and not the forms'. **No
adversarial probe proved an out-of-range value.** Four mutants, one edit each: the
two-corner test admits x09 and x10; the corner min and max dropped admits r8, through an
inverted interval read as empty (FD-152 row 38's class); `ar-cl`'s floor test dropped admits
b01 to b08; the bounding binder's level read as an index admits y07 and refuses a9, a10, c03,
c07 and the L2 and L3 copies. The first, second and fourth enter the ledger row as M5, M4 and M6; the third is what
MT1's re-aim measures. Archive, sources and logs, no ELF:
`records/probes/session-5ac3cc62-ck71-audit.tar.xz`.

**FIXes.**
1. §2's instruction row and §5 question 4 cite the literal dispatch, `mach.chiral:1065` and
   `:1089-1091`, which is where a literal count chooses `imm8` or `cl`.
2. §5.1's "each rule is monotone in its bounds" is false for `-` and `*` over signed
   operands; the line now states how each rule orders its bounds.
3. §5.1's one-step reading rested on immutability alone; a fact carried out of its binder's
   scope would name a later binder at the same level. `E276`'s escape check closes that, and
   the paragraph cites it (`kernel.chiral:1656`, `:1677`), measured by y08 and y15.
4. §5 question 9: deleting the three helpers leaves four Phase 72 needles matching nothing,
   which the gate refuses (`refine-bits.sh:20`); the re-aim is forced into the retiring
   commit, and the line says so.
5. §6 Size: three declares retyped at `:580-582` and two added, where it read two at
   `:580-583`.
6. §6's packet: the ledger row's check names the audit's 48 refusals, ten admits and three
   mutants, the catalog row cites FD-255, and Size counts 92 sources and six new mutants.
7. Residue: E275's gate cell cited `refine-bits.sh:14-17`, a header count; the needles are
   at `:88`, `:91`, `:94`, `:95`.
8. Residue: the gate hole is placed, as `checker-core/CK72` at `f1714abb`
   (`docs/arcs/checker-core-arc.md:690`).
9. §2 and the residue: the owed `FD` row is written, FD-255 (`records/findings.md:7032`),
   through the `research` form over `GOPROVE`, `BPFVERC612` and `LHOPTIONS`, 14 of 14 quotes
   resolving; Cousot and Cousot, a wrapped-interval paper and Liquid Haskell's `Int` wrap stay
   owed.

**Next:** the session runs `python3 tools/pack/pack.py checker-core/CK71 --mint`, then
`design-to-spec` on the minted element.

⚑ *2026-11-22: minted `E411`.*
