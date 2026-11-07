---
row: checker-core/CK36
arc: checker-core
title: bitwise transfer functions over the refinement domain, so a computed byte is proven in range where it is written
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-07
---

# checker-core/CK36: bitwise transfer functions over the refinement domain

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `6aa77eac`, `bin/chirality-bin` sha256 `17a6769d…` (the binary
`docs/arcs/parts/memory-discipline-M4.md` §10 probed), over a `git archive` of `bin`,
`lib` and `prog` at that commit. `lib/typing/kernel.chiral` last changed at `5fb30345`
and `lib/typing/refine.chiral` at `c6e2c5da`; every line cited in them below is at `HEAD`.

## 1. The obligation

- **The row:** an application of `band`, `bor`, `bxor` or `shr` checked against a
  refinement gets a range derived from its operands' ranges, where a literal
  operand is its own point range. `(band v 255)` with `v` unconstrained proves
  `0 <= _ <= 255`; `(bor 128 (band cp 63))` proves a UTF-8 continuation byte;
  `(bxor a b)` over two bytes proves a byte. No derived range is ever empty, and
  every one holds for the instruction the lowering emits, negative operands included.
- **Boundary:** the four bitwise operations only. `+`, `-`, `*`, `/` and `%` stay
  outside, §5 question 3. Admitting an application *inside* a refinement atom is
  `enforcement/N22`'s (PRB-82). The linear sum `c + 1 <= n` is `E41`'s
  (`docs/elements/specs/E41-region-types-SPEC.md:29-42`). The arc's *What this arc
  does not take* still reads that it takes no transfer function and `CK10` adds no
  row for one (`docs/arcs/checker-core-arc.md:354-358`); this row was added under
  *Roster, rows added 2026-11-07* (`:648-650`) from `M4`'s revisit, and that line
  is the arc owner's to amend, §7.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records
  as refusing refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155-156`),
  through the rule's refusal half: a mask that is not provably non-negative, a shift
  outside 1 to 63 and an operand that may be negative stay refused, each under a
  mutant (§6). The admitting half serves [[goals/enforcement]] through the
  out-of-range values row (`docs/definitions/bug-classes.md:84`) and Shard 1's
  truncation row of [[banks/attack-position]] (`docs/banks/attack-position.md:73`),
  which names "the value proven in 0 to 255" as how `E84` holds CWE-197.
- **Goal:** [[goals/self-hosting]], condition 4 (`docs/goals/self-hosting.md:52`),
  through requirement 3; [[goals/enforcement]] through the row above.
- **Consumer:** `E84`, whose SPEC step 0 item 2 reads this row built
  (`docs/arcs/parts/memory-discipline-M4.md` §10.8).

## 2. What the tree holds

- **Bank:** no bank refracts the judgment (`docs/arcs/checker-core-arc.md` §3, "No
  bank holds a refraction of the judgment itself"). Two banks touch this row.
  [[banks/erasure]] shard C erases a refinement to its base at the type peel
  (`docs/banks/erasure.md:80`), so a range proven here costs nothing at run time
  and is checked nowhere at run time either: the rule is the whole guarantee.
  [[banks/attack-position]] Shard 1's truncation row (`docs/banks/attack-position.md:73`)
  is the class this rule serves; the dispatch states this is a checker rule in no
  exposed position, so no sweep runs here.

| what exists | where | rung | reached by |
|---|---|---|---|
| the domain: inclusive floor, ceiling, holes, symbolic bounds by level | `lib/typing/refine.chiral:13-18` | IMPLEMENTED | every refinement check |
| `entails`, emptiness decided first, so an empty left side entails everything | `lib/typing/refine.chiral:93-102`, `is-empty` at `:63-72` | IMPLEMENTED | `refine-entails?`, `subtype` |
| no transfer function: the file's exports decide entailment between two constraints in hand, and its header sends arithmetic to `E41` | `lib/typing/refine.chiral:1-7`; `records/lenses/gaps.md` GAP-23 (`:313`), owner none when designed, the bitwise part this row's since `d5dc166c` (`:324`) | absent | nothing |
| `c-atom`, which computes `k+1` and `k-1` for `>` and `<` and wraps at the extremes | `lib/typing/refine.chiral:113-121`; PRB-17, `CK10`'s | IMPLEMENTED | `fold-atoms`, `apply-ops` |
| every refined expected type routes to one site: `check` sends a `v-refine` want to `check-against` | `lib/typing/kernel.chiral:1130-1133` | IMPLEMENTED | extern and def arguments through `infer-app2` (`:1074-1084`), constructor fields, returns |
| `check-against`: checks the base, infers the term, accepts when the inferred refinement entails the wanted one, else accepts a bare literal that satisfies it, else refuses `jg-refine-unproved` | `lib/typing/kernel.chiral:1632-1644`, `unann-lit` at `:1630-1631` | IMPLEMENTED | the refused branch at `:1643-1644` is where this rule hooks |
| an application of an extern infers its declared codomain: `band` is `(extern band (-> I64 I64 I64))`, so `(band v 255)` infers bare `I64` | `lib/prelude/prelude.chiral:67-72`; `infer-app2` at `lib/typing/kernel.chiral:1074-1084` | IMPLEMENTED | every call |
| the prim spine `(t-app (t-app (t-prim op) a0) a1)`, already matched by narrowing | `lib/typing/kernel.chiral:1709-1720` | IMPLEMENTED | `proc-branch2` |
| a binder's constraint read from the context | `base-cns`, `lib/typing/kernel.chiral:1666-1670` | IMPLEMENTED | narrowing |
| narrowing on nested guards tightens a variable's floor and ceiling | `lib/typing/kernel.chiral:1647-1720` | IMPLEMENTED | Q7 below |
| an inferred `case` takes the first arm's type and checks later arms against it | `check-case` with `expected` none, `lib/typing/kernel.chiral:1503-1516`, `cst expected none nil` at `:1513` | IMPLEMENTED | Q5, Q6; PRB-48's mechanism |
| the lowering of the four operations, x86-64 only: `and`, `or`, `xor` on registers (`lib/lowering/x64/mach.chiral:329-333`, dispatch `:383-389`); at an immediate, `and`/`or`/`xor rax, imm32` sign-extended when `imm32?` holds, else the immediate moved to `rcx` (`bini-body` `:987`, `:1009`, `:1037`, `:1041`; `imm32?` `:885`; encodings `:871-875`); `shr rax, imm8` for a literal count in 0 to 63, else `shr rax, cl` (`:1003`, `:327`, `:337`) | as cited | IMPLEMENTED | every compile |
| no fold of a bitwise op: the optimizer folds `+ - * / %` only | `lib/lowering/upper/optimize.chiral:61-66` | IMPLEMENTED | so no second evaluator of these ops can disagree with the instruction |
| `%` is Euclidean and a power-of-two divisor lowers to an `and` mask | `lib/lowering/x64/mach.chiral:160-170`, `x-mod-imm` `:951-963` | IMPLEMENTED | outside this row, §5 question 3 |

**Probes.** Single checks, one at a time, under a resident watchdog on the probe's
process tree; Q9 and Q10 are single compiles run once. `byte` below is
`(refine I64 (>= 0) (< 256))`.

| # | probe | result |
|---|---|---|
| Q0 | a def returning the literal `255` at `byte` | OK |
| Q1 | `(lam (v) (band v 255))` at `(-> I64 byte)` | `cannot prove refinement`. M4's P5c without `bget`: the mask alone proves nothing |
| Q2 | a body `(case (=i c 110) (true 10) (false 92))` at `byte` | `cannot prove refinement`: a refined want is not pushed into the arms |
| Q3 | a body `(let (x 10) x)` at `byte` | `cannot prove refinement`: nor into a let body |
| Q4 | the Q2 case with both arms a global declared at `byte` | OK: an inferred case carries its arms' refinement |
| Q5 | `(let (y (case b (true byte-global) (false x))) y)` in a def at `I64` | `cannot prove refinement`: the first arm's refinement becomes the case's type |
| Q6 | Q5 with the arms swapped | OK |
| Q7 | `cp` under `(<i cp 128)` false then `(<i cp 2048)` true, passed to a function at `(refine I64 (>= 128) (<= 2047))` | OK: nested guards give the operand a floor and a ceiling |
| Q8 | `cp` under `(<i cp 128)` true alone, passed at `byte` | `cannot prove refinement`: no floor |
| Q9 | compiled and run: `scan-string` (`lib/protocol/json.chiral:241-242`) over the source bytes `"\uZZZZ"` | `s-ok`, a one-byte string, byte `239` (0xEF). A non-hex escape decodes to a stray UTF-8 lead byte with no refusal |
| Q10 | compiled and run: from arguments the optimizer cannot fold, `band` of -5, -1 and `INT_MIN` with 255; `%` of the same by 256 and of -1 by 7; `(shr -1 56)`; `(band 255 -5)` | all nine identities hold (251, 255, 0; 251, 255, 0, 6; 255; 251), exit 0 |
| Q11 | added by the audit, §7: `v` at `(refine I64 (>= 0))`, under `(<i v 0)` true, passed at `byte` | OK: narrowing leaves `v` with floor 0 and ceiling -1, an empty constraint, and `entails` answers true from it. The control, `v` under the false arm, is refused |
| Q12 | added by the audit, §7: compiled and run, from `-1`, `INT_MIN` and `0` the optimizer cannot fold: `band` at the masks 2^31, 2^32-1, 2^62 and `INT_MAX`, mask on either side; `bor` at 2^31; `bxor` at 2^32 and 2^31; `shr` at the literal counts 1, 63, 0, 64 and -1 and at the counts 0 and 64 through a variable | all seventeen identities hold, exit 0. The imm64 path is exact; `(shr -1 64)` and `(shr -1 0)` stay -1 by either route, and the literal -1 shifts by 63 |

Q9's mechanism, read: `hex-val` answers `-1` for a non-hex byte (`json.chiral:149-155`),
`hex4` sums four of them unchecked (`:178-182`) to `-4369`, `is-hi-surr` is false, and
`utf8`'s first arm `(<i cp 128)` sends the negative code point to `u8`
(`:161-163`), whose `pack-u32` slice keeps the low byte (`:26`).

**E84's six sites, measured by reading.** The sites are M4's (§9.2, §10.3). For
each computed byte, what a proof of `byte` needs.

| site | computed bytes | needs |
|---|---|---|
| emit's image, `apply-enc` (`lib/lowering/mach/asm-reloc.chiral:98-114`) | literal opcodes (Q0, nothing); four bytes of a signed rel32 `d` per relocation through `pack-u32 d`; the condition code `cc` of `e-jcc` (`:114`) | `(band (shr d 8) 255)`: **band at a literal**, `d` negative included. `cc`: band, or the `EncTag` field declared at `byte` |
| the ELF entry stub, `entry-stub-v2` (`lib/lowering/compile-emit.chiral:60`, called from `assemble-elf` `:143-151`) | the bytes of five offsets | **band at a literal** |
| the JSON string, `scan-str-go` (`lib/protocol/json.chiral:194-242`) | raw copies `(u8 c)` from `bget`; `esc-char` (`:140-147`); `utf8` (`:161-173`) | copies: `E84`'s narrowed `bget`, no rule. `utf8`: **bor, shr, band** over `cp`'s guarded range (Q7), plus a floor guard (Q8, Q9) and a ceiling guard on the four-byte arm. `esc-char`: a cond returning a byte, which needs a refined want pushed into arms (Q2) |
| the source literal, `scan-str` (`lib/surface/sexp.chiral:191-209`) | raw copies; `esc-char` (`:180-186`) | copies: `bget`. `esc-char`: arms pushed (Q2); its `CH-*` globals declared at `byte` |
| `chacha-xor`, `cx-run` (`lib/crypto/chacha.chiral:168-175`) | `(bxor (cc-at msg i) (cc-at ks j))` | **bxor** over two bytes, and `cc-at` (`:35-39`) returning `byte`, a cond: arms pushed (Q2) |
| `read-fd-go` and its copies (`lib/lowering/compile-all.chiral:72-79`); `recv-all` (`lib/protocol/http.chiral:400-410`) | none: chunk bytes copied | nothing from this row |

## 3. The delta

1. **No transfer function exists.** Every application of a bitwise op infers bare
   `I64` and `check-against` has no route from the term's shape to a range (Q1).
   GAP-23's first entries are missing.
2. **One mechanism serves four operations.** Measured against §2's table, `E84`
   needs band at a literal (emit, the ELF stub, every mask), bxor over two
   operand ranges (chacha), and bor and shr over operand ranges (`utf8`). All four
   are bit-pattern operations whose result range follows from the operands'
   ranges by one containment argument (§5.1), and all four match the same prim
   spine. A band-only rule forces every one of those bytes through an outer mask,
   and an outer mask on `utf8` would keep Q9's bug compiling: it truncates the
   negative code point exactly as `u8` does today.
3. **Two needs of `E84` lie outside any transfer function**, found by Q2 and Q3:
   a refined want reaches a `case` or a `let` only through inference, so a
   function whose body is a cond cannot be declared to return a byte. That blocks
   `esc-char` in both decoders and `cc-at` in chacha. It is a different mechanism
   (where `check-against` routes), unrostered, §6's last table.
4. **Q9 is a defect in a site `E84` rewrites**, unrecorded: a malformed `\u` escape
   decodes to `0xEF`. Under this row's rule the rewrite cannot type it without a
   floor guard, so the fix is forced; the record is owed (§6's last table).

**Verdict:** a real delta: four transfer rules over one term walk, hooked at one
refusal site.

## 4. The shapes

### Shape A: band at a literal, in `check-against`

- **Form:** on the refused branch at `lib/typing/kernel.chiral:1644`, a term
  `(band e k)` or `(band k e)` with `k` a literal in 0 to 255 is read as `[0, k]`.
  About 15 lines.
- **Costs:** every computed byte written with an outermost `(band _ 255)`: chacha's
  xor, `utf8`'s six arithmetic bytes, the emit bytes.
- **Forbids:** nothing new. It proves a mask is in range and nothing about the
  value under it, so `utf8`'s negative code point (Q9) stays a silent truncation
  with a proof attached. The masks on chacha's lanes would also convert a future
  `-1` sentinel to `255`, the class `lib/crypto/chacha.chiral:32-34` names.

### Shape B: four bitwise transfers over one term walk, in `check-against`

- **Form:** a pure function `rng` over the term, called only on the refused branch
  at `:1644`, answering `none` or a ceiling `[0, h]` with `h >= 0`:
  - a literal `k >= 0` is `[0, k]` read as a point ceiling; a negative literal is "may be negative";
  - a variable reads its binder through `base-cns` (`:1666-1670`), so narrowing's
    facts arrive (Q7);
  - `(op a0 a1)` on the prim spine for `band`, `bor`, `bxor`, `shr` applies the
    op's rule to `rng a0` and `rng a1`;
  - anything else infers the term and reads its refinement, so a declared result
    such as `E84`'s narrowed `bget` is a leaf; an inference that fails reads as
    no range.

  An operand is non-negative with ceiling `h` when its floor is `>= 0` and its
  ceiling, where present, is `>= 0`; a missing ceiling over a non-negative floor
  reads as `2^63 - 1`. A floor `>= 0` under a negative ceiling is an empty
  constraint, which narrowing produces (Q11), and it reads as "may be negative",
  so no rule inherits an empty operand. The rules:
  - `band`: either operand non-negative gives `[0, min of the non-negative ceilings]`;
  - `bor`, `bxor`: both non-negative give `[0, 2^b - 1]`, `b` the bit length of the larger ceiling,
    computed by the cumulative smear of §5.1;
  - `shr v s`, `s` a literal in 1 to 63: `v` non-negative with ceiling `h` gives
    `[0, h >> s]`, else `[0, 2^(64-s) - 1]`.

  Then `entails [0, h] cns`. The rules live in `lib/typing/refine.chiral` beside
  the domain, the walk in the kernel. About 50 lines across the two files.
- **Costs:** a re-inference of leaf subterms on the refused path only. A
  let-bound intermediate loses its range, since the let binds its inferred type;
  the written route is `(the (refine I64 …) e)` at the let, which `infer-ann`
  checks through `check-against`.
- **Forbids:** an empty or inverted derived range, by construction (every result
  is `[0, h]`, `h >= 0`, since every ceiling a rule reads is `>= 0`). Holes and symbolic facts on operands are dropped, which
  only widens. It changes no inferred type, so every program that checks today
  still checks: the rule is strictly additive.

### Shape C: Shape B's rules in `infer`

- **Form:** `infer`'s `t-app` arm (`:945`) returns `v-refine I64 [0, h]` for the
  four ops, so a range flows through `let` and narrowing with no annotation.
- **Costs:** every one of the 97 `band` applications under `lib` and `prog`
  (`git grep -o "(band "`) gets a new inferred type. Q5 shows the cost: an inferred `case` whose first arm is
  refined refuses a later plain arm, so `(let (y (case b (true (band x 255)) (false x))) y)`,
  which checks today, would be refused. PRB-48 is the same mechanism already
  biting. Constructor parameters inferred from an argument would pick up the
  refinement too.
- **Forbids:** what Shape B forbids, plus programs that check today, until PRB-48's
  join is fixed in `CK10`.

### Shape D: refined signatures on new extern names, no kernel change

- **Form:** a second name per instruction carrying its range as a dependent
  signature, Liquid Haskell's assumed-spec route:
  `(extern mask (=> (v I64) (k (refine I64 (>= 0))) (refine I64 (>= 0) (<= k))))`,
  the symbolic ceiling becoming a constant at a literal through `clos-apply`
  (`:1084`); `bxor8` and `bor8` over `byte` operands; erase maps each name to the
  same op (`lib/lowering/tal/erase.chiral:104-106`).
- **Costs:** two names per instruction; `band` itself keeps proving nothing, so
  Q1 stays refused. `shr`'s range `2^(64-s) - 1` is not expressible as an atom, so
  `utf8`'s lead bytes need a byte-specific shift. Each signature is a trust root
  the loader would pin, as `E259` pins its names.
- **Forbids:** an operand-dependent range beyond the fixed signatures: `bxor` of
  two values under 64 cannot get `[0, 63]`.

**The tree does not settle the shape**: A to D are all buildable on today's kernel,
so the row is not `direct`.

### Prior art

`records/findings.md` FD-152 row 38 pins the failure this design is built against:
the Linux eBPF verifier's 32-bit bounds for `AND`, `OR` and `XOR` reached an
inverted interval, CVE-2021-3490 (`LXEBPF049C:16`, "32 bit bounds reach an invalid
state"). Here an inverted interval is empty and `entails` answers true from it
(`lib/typing/refine.chiral:97-98`), so the same defect would admit every program at
every refinement. Shape B's every-result-is-`[0, h]` invariant and mutant MT1 (§6)
are the answer. Queries over `records/findings.md`: `known bits`, `KnownBits`,
`range analysis`, `value range`, `Frama` return 0; `tnum` returns two hits, neither
the eBPF tracker; `Liquid` returns 10, none on bit operations. Unpinned and owed to
a `research` run: the eBPF verifier's `tnum` and scalar bounds for `AND`, `OR`,
`XOR`, `RSH`; LLVM's `KnownBits` and `ConstantRange` for `and`, `or`, `xor`,
`lshr`; Liquid Haskell's specifications for `Data.Bits`.

## 5. The call

- **Chosen:** Shape B, because it is the only shape that proves every computed byte
  `E84` writes without a mask that hides a range error (§2's site table; Q9 is the
  measured case), and it changes no inferred type (Q5, Q6 measure what Shape C
  would break). One element, four rules, one walk.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | one transfer function or a family | RESOLVED: the four bitwise ops, one mechanism | §3 item 2's measurement against the row's own consumers: the roster cell as opened names "the decoders' UTF-8, ChaCha's xor" among the bytes it unblocks (`docs/arcs/checker-core-arc.md:654`), which band at a literal reaches only through an outer mask. Shard 1's truncation row (`docs/banks/attack-position.md:73`) holds CWE-197 by proving the value, which a band-only rule does for the mask alone. The four rules have one type shape, so a split would be spurious (`docs/definitions/splitting-law.md:19-23`). Shape B admits every term Shape A admits, so `M4` §10.6 question 16's "a computed byte masked in the source" still checks. The ruling at `records/author-calls.md:751` rules on `E84`, the consumer, and is context here, not this row's authority. The roster cell widens with it, §6 |
| 2 | check side or infer side | RESOLVED: check side | Q5 and Q6: the infer side refuses programs that check today through the first-arm join, PRB-48's mechanism, whose repair is `checker-core/CK10`'s. Shape B is strictly additive |
| 3 | `+ - * / %` in this row | RESOLVED: outside it | none of `E84`'s computed bytes needs one once `utf8` is written with `bor`, `shr`, `band` (§2's table). `+` and `-` wrap (`docs/definitions/bug-classes.md:86`) and the constant-interval sum is M4's K-b, assigned to `E41` (`docs/arcs/parts/memory-discipline-M4.md` §10.5); `%` rests on `idiv` and its correction (`lib/lowering/x64/mach.chiral:160-170`), a different soundness argument. GAP-23 stays open for these, owner none |
| 4 | masks only in 0 to 255, as the row reads | RESOLVED: any literal `k >= 0` | §5.1 holds for every non-negative `k`, imm32 or imm64; capping at 255 forbids nothing harmful and adds a test |
| 5 | how `rng` reads a negative literal, a missing floor, holes, symbolic facts | RESOLVED: "may be negative", "may be negative", dropped, dropped | each drop widens, so soundness holds; PRB-140's floor-before-hole reading (`CK10`'s) never sees a hole from this rule, since every result is hole-free |
| 6 | the refined want pushed into `case` arms and `let` bodies (Q2, Q3) | not this row | a different mechanism; unrostered, §6's last table. `E84`'s `esc-char` and `cc-at` wait on it |
| 7 | the gate's home: a new phase or an existing refinement phase | DEFERRED to the SPEC | the shape is settled and the gate's phase is not, as `docs/arcs/parts/checker-core-CK34.md` §6 left it |

No question here is the author's.

### 5.1 Soundness against the lowering

Values are 64-bit two's complement; "non-negative" means bit 63 clear. Each rule is
checked against the instruction `lib/lowering/x64/mach.chiral` emits, the only target.

- **`band`.** All three encodings compute the exact 64-bit AND: `and rax, rcx`
  (`:329`), `and rax, imm32` whose immediate is sign-extended, the identity for
  `0 <= k < 2^31` (`:871`, gated by `imm32?` at `:885`), and the immediate moved
  whole into `rcx` otherwise (`:1009-1011`). If `a` is non-negative, `r = a & b`
  has bit 63 clear, so `r >= 0`, and every set bit of `r` is set in `a`, so
  `r <= a` unsigned, hence signed. So `r` is in `[0, ceil(a)]`, for every `b`,
  negative included. Q10 measured it at -5, -1 and `INT_MIN`.
- **`bor`, `bxor`.** Same encodings (`:331-333`, `:873-875`, `:1037-1043`). If both
  operands are in `[0, 2^b - 1]`, every set bit of either lies below bit `b`, and
  OR and XOR set no other bit, so `r` is in `[0, 2^b - 1]`. If either may be
  negative, bit 63 may be set; no rule.
- **`shr`.** A literal count in 0 to 63 emits `shr rax, imm8` (`:1003-1005`), a
  logical shift that fills with zeros; any other count goes through `cl`, which the
  processor masks to six bits, so `(shr v 64)` is `v`. The rule fires on 1 to 63
  only. For such `s`, `r` has its top `s` bits clear, so `r` is in
  `[0, 2^(64-s) - 1]`; for non-negative `v` the shift is monotone, so `r <= h >> s`.
- **The checker's own arithmetic does not wrap.** `2^b - 1` is computed by
  smearing the larger ceiling right in six cumulative steps, `h := h | h>>1`, then
  `h := h | h>>2`, `>>4`, `>>8`, `>>16`, `>>32`, each step on the value the last one
  left. An OR of shifts of the original `h` falls short: `h | h>>1 | h>>2 | h>>4 | …`
  from a ceiling of 8, the full run `h>>0` to `h>>32` from 2^33. At 2^62 both answer
  below `2^63 - 2` while `(bor 2^62 (2^62 - 1))` is `2^63 - 1`, which R8 refuses and
  MT5 admits. `2^(64-s) - 1` is `(shr -1 s)`; no
  rule calls `c-atom`, so PRB-17's `k+1` never runs; `min` and `>>` on
  non-negative values cannot overflow.
- **No result is empty.** Every ceiling a rule reads is `>= 0`, since an operand
  whose floor is `>= 0` and whose ceiling is negative reads as "may be negative",
  so every rule answers `[0, h]` with `h >= 0`, `is-empty` is false for it and
  `entails` decides on its bounds. Without that guard the walk inherits an empty
  operand: Q11 shows narrowing leaves a binder at floor 0 and ceiling -1, and
  `band` of it with 4096 would answer `[0, -1]`, which entails every refinement.
  R7 refuses it and MT4 admits it. `E271` refuses an empty refinement where it is
  written and leaves the narrowed one, so the guard is this row's. With it the
  eBPF defect above cannot be expressed.
- **What the rule trusts.** A range read from a binder is the binder's refinement,
  checked nowhere at run time ([[banks/erasure]] shard C). The rule is sound
  wherever every binder's refinement holds; the entry argument's refinement is
  trusted today (`docs/definitions/bug-classes.md:84`, `checker-core/CK33`),
  which `E270` refuses.
- **No second evaluator.** The optimizer folds no bitwise op
  (`lib/lowering/upper/optimize.chiral:61-66`), so the instruction is the one
  semantics.

## 6. The mint packet

- **Elements:** one. The walk and the four rules constrain each other through one
  invariant (every result `[0, h]`) and one gate.
- **Not `direct`.** The shape is settled here (§4 did not find it settled by the
  tree) and the gate's home is not (question 7), so the element goes to
  `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **Bitwise transfer functions over the refinement domain**: on check-against's refused branch, a pure walk over the term gives band, bor, bxor and shr-by-a-literal a range from their operands' ranges (a literal is its own point, a variable its binder's narrowed constraint, any other leaf its inferred refinement); every result is [0, h] with h >= 0, so none is empty; band at a non-negative literal mask proves 0 to k for any operand, negative included, so a computed byte is proven where it is written | law | the eBPF verifier's bounds for AND, OR, XOR reaching an inverted interval, CVE-2021-3490 (LXEBPF049C:16, FD-152 row 38); research owed on eBPF tnum, LLVM KnownBits, Liquid Haskell's Data.Bits | internal | the refinement domain had no transfer function (GAP-23), so (band v 255) proved nothing (M4 §10.2 P5c) and E84's computed bytes could not be typed; + - * / % stay GAP-23's | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | Bitwise transfer functions over the refinement domain: rng over the term on check-against's refused branch, rules for band, bor, bxor, shr at a literal 1 to 63, each result [0, h], h >= 0. Check: admits A1 (band v 255) with v bare, A2 (band (shr d 8) 255) with d bare, A3 (band 255 v), A4 (bxor a b) over two byte binders, A5 (bor 128 (band cp 63)), A6 (bor 192 (shr cp 6)) under the nested guards of Q7; refusals R1 (band v -1) at byte, R2 (bor 128 v) with v bare, R3 (shr v 64) at (refine I64 (>= 0) (<= 0)), R4 (bxor v 255) with v bare, R5 (bor 240 (shr cp 18)) with cp only floored at 65536, R6 (band v 256) at byte, R7 (band v 4096) at byte with v at (refine I64 (>= 0)) under (<i v 0) true, R8 (bor a b) with a and b at (refine I64 (>= 0) (<= 4611686018427387904)) checked at (refine I64 (>= 0) (<= 9223372036854775806)); a run root asserting Q10's nine and Q12's seventeen identities natively; mutants, each red: MT1 band's non-negative test dropped (R1 admitted, since [0,-1] is empty), MT2 shr firing at counts 0 and 64 (R3 admitted), MT3 bor and bxor needing one non-negative operand (R4 admitted), MT4 the operand's ceiling >= 0 test dropped (R7 admitted, since [0,-1] is empty), MT5 the smear as one OR of shifts of the original ceiling (R8 admitted); gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK36 | SH |`
- **Size:** 2 compiler files, about 50 lines: the four rules and the smear in
  `lib/typing/refine.chiral`, about 25, with its header's non-goal line (`:7`)
  amended to name what moved in; `rng` and the hook in `check-against`
  (`lib/typing/kernel.chiral:1632-1644`), about 25. The gate: fourteen check rows,
  one run root, five mutants, about 120 to 170 lines wherever question 7 lands.
  Basis: §4's form and `checker-core/CK34` §6's gate sizes. Both compiler files are
  inside the closure, so the BUILD RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved
  `docs/arcs/checker-core-arc.md:654` from `open` to `designed`. Its text widens
  from band alone to the four bitwise operations, per question 1; the widening
  landed at `d5dc166c` as a dated ⚑ note on the cell.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK10` (`E9`, PRB-17, PRB-48,
  PRB-140), `checker-core/CK34` (`E271`), `checker-core/CK38`,
  `docs/arcs/parts/memory-discipline-M4.md` §10.2, §10.5, §10.8, `E84`, `E41`,
  `enforcement/N22`, `records/lenses/gaps.md` GAP-23, [[records/findings]] FD-152.

### Needed and unrostered

The first three rows were placed at `d5dc166c`; the last is still owed.

| what | why this row or `E84` needs it | where it went |
|---|---|---|
| a refined want checked through a `case`'s arms and a `let`'s body: `check-against` dispatching a `t-case` to `check-case` with the refinement as `expected`, and a `t-let` to `check-let` | Q2, Q3: `esc-char` in both decoders and chacha's `cc-at` cannot be declared to return `byte`, so `E84`'s escape bytes and chacha's xor wait on it with this row built. M4 §10.5's K-a row reads those sites as waiting on the band rule alone | `checker-core/CK39`, law, req 3, `open` (`docs/arcs/checker-core-arc.md:657`), which names Q2, Q3 and the three sites. Its group cell reads G5, the linearity floor; this design proposed G3, where `CK10`, `CK33` and `CK34` sit. `E84`'s SPEC step 0 gains it |
| a non-hex `\u` escape decodes to the byte `0xEF` with no refusal | Q9, `lib/protocol/json.chiral:149-163`, `:178-182` | PRB-145 (`records/lenses/problems.md:2028`), owner `E84`; `E84`'s `utf8` rewrite must add the floor guard this row's rule will demand, and the ceiling guard on the four-byte arm (R5) |
| GAP-23's owner cell | this row owns its four bitwise entries; `+ - * / %` stay open, the constant sum read as `E41`'s by M4 §10.5 K-b | `records/lenses/gaps.md:324`, the bitwise part `checker-core/CK36`'s, the rest open under `E41` |
| pinned sources for eBPF's `tnum` and scalar bounds, LLVM's `KnownBits` and `ConstantRange`, Liquid Haskell's `Data.Bits` specifications | §4's prior art names them unpinned | a `research` run, an `FD` row |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `9f83f661`; `2d435fcd`, which landed during the
run, changes no file cited here. **Verdict: PASS.** No blocking
FLAG. The mint is the session's: this run writes neither the arc, the catalog nor
the ledger, so `python3 tools/pack/pack.py checker-core/CK36 --mint` is owed, and
it takes the next number free tree-wide, since the arc holds no band. `git log
6aa77eac..HEAD` touches none of `kernel.chiral`, `refine.chiral`, `mach.chiral`,
`optimize.chiral`, `prelude.chiral`, `erase.chiral` or `json.chiral`, and
`bin/chirality-bin` at `HEAD` is the binary §2 names, sha256 `17a6769dc042…`.
Every `lib/` line was read by `git show HEAD:`, since the working tree's `lib/`
holds an uncommitted build.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
the `Constraint` carrier, `is-empty`, `entails` and its test at `:97-98`, `c-atom`,
the header; `check` at `:1130-1133`, `infer`'s arm at `:945`, `infer-app2` at
`:1074-1084`, `check-case` and `:1513`, `refine-entails?`, `unann-lit`,
`check-against` with both refusals at `:1643-1644`, `base-cns`, narrowing at
`:1647-1720`; the six externs at `prelude.chiral:67-72`; every encoding cited in
`mach.chiral`, opened byte by byte: `and`, `or`, `xor rax, rcx` (`48 21 C8`,
`48 09 C8`, `48 31 C8`), the imm32 forms `48 25`, `48 0D`, `48 35`, `shr rax, cl`
`48 D3 E8` and `shr rax, imm8` `48 C1 E8` (both `/5`, the logical shift; `sar` is
`/7`), `imm32?` at `:885` over `[-2^31, 2^31 - 1]`, and the fallback
`x-mov-rcx-imm` at `:881`, `48 B9` with eight bytes; `fold-prim` at
`optimize.chiral:61-66`; the json, asm-reloc, compile-emit, sexp, chacha,
compile-all and http spans; FD-152 row 38 at `records/findings.md:5090` with
`LXEBPF049C:16` resolving in its pin; the bank rows `attack-position.md:73`,
`erasure.md:80`, `bug-classes.md:84`, `:86`. The prior-art queries over
`records/findings.md` return what §4 says. **No second evaluator:** the names
`band`, `bor`, `bxor`, `shr` are read only by `erase.chiral:103-106` and the
prelude, and `emit-core.chiral:157-166` takes the immediate form only for a
second operand it knows is constant, the same value. **A name is a prim only
when it is not shadowed:** `resolve` (`lib/surface/surface.chiral:182-195`)
tries binders, constructors, data and globals before prims, so a local or global
`band` reaches the walk as a variable or a global and no rule fires. **The
literal is one value end to end:** `digits->i64` folds a literal once
(`lib/surface/sexp.chiral:128-133`), wrapping as the machine does, and the
checker's `t-lit-i` and the lowering's `nc-lit-i` carry that value.

**Probes re-run** on that binary, one at a time, by `bin/chirality check` or
`run` over a `git archive` of `bin`, `lib` and `prog` at `HEAD`, from sources
written afresh in the session scratchpad: Q0 to Q8 give the results §2
records; Q9 prints `s-ok`, one byte, 239; Q10 holds, nine identities where §2
said eight and listed eight values, fixed below.

**The adversarial pass.** Each attempt to build a term the rules admit at a range
the machine value can leave:
- *Negative operands.* `band` needs one operand non-negative and reads only
  that one's ceiling; the AND of a non-negative value with anything clears bit 63
  and sets no bit the non-negative side lacks. Q10 at -5, -1, `INT_MIN`. `bor`
  and `bxor` need both (R2, R4, MT3); `(bxor -1 2^31)` is -2^31 - 1 (Q12).
- *A mask past 2^31.* `imm32?` sends every `k >= 2^31` to the 64-bit move, so
  the immediate is never sign-extended into the high half. Q12 at 2^31, 2^32 - 1,
  2^62 and `INT_MAX`, mask on either side: exact.
- *`shr` counts.* Counts 0 and 64 leave -1 at -1 by the literal route and the
  variable route alike (Q12), so the rule's window of 1 to 63 is right and MT2
  is live; a variable count, a literal under `the`, and the literal -1 (which
  shifts by 63) fire no rule. Any count in 1 to 63 gives one value by either
  route, so the rule does not depend on which instruction is picked.
- *Nesting.* Each rule reads only `[0, h]` from its operands, so a composite is
  sound once each rule is: A2, A5, A6 and R5 reduce to the single rules.
- *An empty interval.* **Found:** the walk could inherit one. Narrowing leaves a
  binder at floor 0 and ceiling -1 (Q11), and the operand rule as written read it
  as non-negative with ceiling -1, so `(band v 4096)` would answer `[0, -1]`,
  empty, and `entails` would answer true at any refinement, the eBPF class
  reached through the leaf where §5.1 had closed it in the rules. Today `v`
  itself is admitted there by vacuity; the rule would extend that to a computed
  value. Fixed in §4 and §5.1 by reading a negative ceiling as "may be negative",
  with R7 and MT4 in the ledger row.
- *The smear.* **Found:** "`h | h>>1 | … | h>>32`" reads as one OR of shifts of
  the original ceiling, which under-approximates `2^b - 1` (§5.1), so `bor` of
  two values at most 2^62 would be bounded below its true `2^63 - 1`. Fixed by
  stating the six cumulative steps, with R8 and MT5.
- No other route was found. The rule's trust in a binder's refinement is named
  in §5.1; it adds no exception of its own.

**The widening.** The design may widen the row. The cell as opened already names
the decoders' UTF-8 and ChaCha's xor among what it unblocks (`checker-core-arc.md:654`),
the four rules are one shape, and Shape B admits every term Shape A admits, so
`E84`'s settled "computed byte masked in the source" (`M4` §10.6 question 16)
still checks. The ruling at `records/author-calls.md:751` decides what `E84`
becomes; it says nothing on this row's width, and question 1 leaned on it as the
authority. Re-grounded below. The widened cell at `d5dc166c`, GAP-23's owner at
`gaps.md:324`, `CK39` at `:657` and PRB-145 at `problems.md:2028` each match the
design, Q9 re-measured, with the one group difference in R2 below.

Check 2: no transfer function exists anywhere under `lib/`; `refine.chiral`
exports entailment between constraints in hand. Check 3: the four shapes are
distinct, C is excluded by Q5 and PRB-48, D by what fixed signatures cannot
express. Check 4: question 7 defers to this element's own SPEC. Check 5: the band
reads `UNASSIGNED`; the catalog row has the seven columns of `E271`'s and the
ledger row the six, one line each as `--mint` reads them. Check 6 does not apply
as a sweep: the row is a checking rule and designs no primitive in a position the
bank lists; its soundness is tested by the pass above instead.

**FIXes made here.**
- `refine.chiral` last changed at `c6e2c5da`, not `5fb30345`.
- `(shr d 8i)` in §2's site table is `(shr d 8)`: `8i` is a symbol to the reader
  (`sexp.chiral:7-8`, `-?[0-9]+`).
- Q10 is nine identities, values 251, 255, 0, 251, 255, 0, 6, 255, 251.
- Shape C's 104 `band` occurrences are 97 applications by `git grep -o "(band "`;
  the bare word occurs 113 times.
- §2's GAP-23 cell said owner none; the bitwise part is this row's since `d5dc166c`.
- The operand rule gains the ceiling `>= 0` test; §5.1's emptiness bullet is
  restated on it, with Q11, R7 and MT4.
- The smear is stated as six cumulative steps, with R8 and MT5; the gate grows to
  fourteen check rows and five mutants, and the run root asserts Q12 as well.
- The walk reads a failed leaf inference as no range.
- §5.1 names what the rule trusts: binder refinements, the entry's among them
  until `E270`.
- Question 1 rests on the row's own consumers, Shard 1 and the splitting law, with
  `:751` as context.
- §1 cites the arc's refusal of transfer functions; *Needed and unrostered* points
  at `CK39`, PRB-145 and GAP-23's owner, placed at `d5dc166c`.
- Q11 and Q12 join §2's probe table.

**Residue for the session, none blocking.**
- **R1.** `docs/arcs/checker-core-arc.md:354-358` (*What this arc does not take*)
  still reads that the arc takes no transfer function over the refinement domain
  and that `CK10` adds no row for it. `CK36` contradicts it. The line wants a
  carve-out citing *Roster, rows added 2026-11-07*: the bitwise part is
  `CK36`'s, `+ - * / %` stay with `docs/goals/emitted-speed.md` condition 3 and
  `E41`.
- **R2.** `CK36` to `CK39` carry group G5, which the arc names the linearity floor
  (`:98`, `:125`); refinement rows `CK10`, `CK33` and `CK34` are G3, the judgment
  (`:86-88`). G3 looks right for all four.
- **R3.** `M4` §10.5 K-a reads the rule as "inferred at" the range, and §10.6
  question 16 plans every computed byte masked. Under this design the range is
  derived where a refinement is checked, a let-bound intermediate loses it, and
  `bor`, `bxor` and `shr` need no mask; `E84`'s SPEC should read it so.
- **R4.** The prior art in §4 stays unpinned and owed to a `research` run, as
  *Needed and unrostered* says.
