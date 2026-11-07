---
row: checker-core/CK40
arc: checker-core
title: a type inferred for a `let` names nothing the `let` binds, so no fact, index or closure about its binder outlives the binder's scope
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-07
---

# checker-core/CK40: a `let`'s inferred type does not outlive its binder

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `eaa21de8`, re-measured by the audit (§7) at `77d274aa`, which changes nothing under `bin`, `lib` or `prog`. `bin/chirality-bin` sha256 `17a6769d…` is the binary
`checker-core/CK39` probed. Probes ran over a `git archive` of `bin`, `lib` and
`prog` at that commit. `lib/typing/kernel.chiral` last changed at `5fb30345` and `lib/typing/refine.chiral`
at `c6e2c5da`, so every line cited in them below is at `HEAD`.

## 1. The obligation

- **The row:** when `infer` leaves a binder's scope, the type it returns makes sense
  in the outer context. It names no level the outer context lacks, whether in a
  refinement's symbolic fact, a data type's index or a closure's environment. A
  type that would name one is refused. The rule holds at every quantity and at every
  site that infers under a binder.
- **Why "every value", not only facts:** the row names refinement facts, and the probes
  find the same route carrying a data index (A14) and a Pi's codomain (A13). Values
  are de Bruijn levels (`fresh`, `lib/typing/kernel.chiral:574`; `env-of`, `:663`).
  A level the context has dropped is not shifted or closed. It dangles, and the
  next binder pushed at that level inherits whatever names it.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records
  as refusing refuses every case it claims to refuse". `entails`
  (`lib/typing/refine.chiral:93-102`) claims to refuse an unproved bound, and P15
  checks `5 < 5`.
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3. Also
  [[goals/enforcement]], through every `(< n)` index of `E259` (`lib/memory/buf.chiral:42-61`)
  and `E84`.
- **Consumer:** `E84`, whose SPEC takes `CK36`, `CK39`, `CK40` and `CK41` in step 0
  (no `E84` SPEC exists yet; its bytes are refinements over the block's length, `docs/arcs/parts/memory-discipline-M4.md:747`).

## 2. What the tree holds

- **Bank:** none refracts the judgment (`docs/arcs/checker-core-arc.md` §3).
  [[banks/erasure]] shard C erases a refinement at the type peel, so nothing checks at
  run time what this rule fails to refuse. This is a checker law, not a primitive in an
  exposed position, so it needs no position sweep. Its consumers are in
  [[banks/attack-position]] Shard 1 under `E259` and `E84`.

| what exists | where | rung | reached by |
|---|---|---|---|
| an inferred `let` infers its body in `ctx-bind q vty c` and returns the body's type unchanged | `infer-let3`, `lib/typing/kernel.chiral:1103-1110` | IMPLEMENTED | `infer`'s `t-let` arm `:946`, at every quantity |
| a checked `let` checks its body against the outer `want` and returns usage only | `check-let3`, `:1186-1190` | IMPLEMENTED | `check-body` `:1150` |
| a case arm's inferred type is quoted at the inner length and refused if it names the arm's binders, then shifted down and re-evaluated in the outer env | `ensure-escapes` `:1449-1455`, `ub-at` `:1385-1399`, `sc-at` `:1414-1433` | IMPLEMENTED | `proc-branch2` `:1488`, first arm only (later arms are checked against it, `:1491`) |
| that refusal's arm and its message, "case branch type mentions branch binders" | `jg-esc-binders`, `lib/typing/diag.chiral:103`, `:447` | ENFORCED for the case arm | read verbatim by `prog/gate-effect-row.chiral:262` (C26) |
| a symbolic fact is keyed by the operand's level, and quoted back as `t-var (lvl-1-level)` | `c-sym-atom` `lib/typing/refine.chiral:123-124`; `fold-atoms` `kernel.chiral:1547-1557`; `sym-atoms` `:1563-1565` | IMPLEMENTED | `eval-term`'s `t-refine` arm `:728` |
| no shifting of facts on scope exit exists: `refine.chiral` holds no shift, and levels need none on extension | `lib/typing/refine.chiral:1-168` | n/a | nothing |
| `eval-term` substitutes a let's value (ζ) | `:718` | IMPLEMENTED | every evaluation of a term, so a let *inside a type or an argument* is closed already (A16) |
| `nth` past the end of an env returns `stuck`, which is `n-var 0`, the outermost binder. The comment calls the arm dead | `:577-581`, `:575` | IMPLEMENTED | `eval-term`'s `t-var` arm. `ensure-escapes`'s re-evaluation reaches it on a dangling level (A11) |
| a def body is checked against its declared type in the empty context | `lib/module/loader.chiral:441` | IMPLEMENTED | every def, so no route runs at top level |
| a lambda is never inferred; it is checked against a Pi, its body against the codomain at a fresh level | `kernel.chiral:944`, `:1138-1143` | IMPLEMENTED | no route of its own |
| `the` checks its term against an annotation evaluated in the current context | `infer-ann2` `:1118-1125` | IMPLEMENTED | no scope change; it can *write* a type naming a let binder inside the let (A13) |
| the seal's block, and `E258`'s `Region` binder, are a lambda checked against the extern's declared arrow. The block's result type comes from that arrow, and its `A` is elaborated outside the block | `lib/memory/seal.chiral:18`, `lib/memory/buf.chiral:67-69`, `kernel.chiral:1138-1143` | IMPLEMENTED | no route of its own; an inferred `let` inside a block is `infer-let3` |

**Probes.** Each is a single check of a `.prog` on the archived binary, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40/p/`.
Every probe is `(def t (=> I64 I64) (lam (u) BODY))`, so `u` sits at level 0 and the
first `let` binder at level 1. Its header is CK39's P15 header: `lt-of : (=> (w n I64) I64 (refine I64 (< n)))`,
checked honestly by recursion, and `need-lt : (=> (w a I64) (refine I64 (< a)) I64)`.
A further header line declares `(data Bx () (bx (k I64)))`, `(data Tag ((n I64)) (tag (v I64)))`,
`tag-of : (=> (w n I64) (Tag n))` and `need-tag : (=> (w m I64) (Tag m) I64)`. The
B-series swaps in pure externs: `ltp`, `ltp1` with a `1` seat, `ltp0` with a `0`
seat, and `need1` with a `1` second seat. The header alone checks (A00, B00).
"Pad" means an extra binder `a` that shifts the leaked level by one, so the fact
lands on a later binder `w` instead of on `z` itself.

| # | route | BODY | today | means |
|---|---|---|---|---|
| A01 | `infer-let3`, ω, self | `(let (z (let (n 1000) (lt-of n 5))) (need-lt z z))` | **OK** | P15: `5 < 5` |
| A02 | control | `(let (z (lt-of 1000 5)) (need-lt z z))` | refused | |
| A03 | `infer-let3`, onto another binder | `(let (z (let (a 0) (let (n 1000) (lt-of n 5)))) (let (w 3) (need-lt w z)))` | **OK** | `5 < 3`: the fact lands on whichever binder takes the level |
| A04 | control | A03 with `(need-lt 3 z)` | refused | |
| A08 | onto a lambda parameter | A03's `z`, then `((the (=> I64 I64) (lam (w) (need-lt w z))) 3)` | **OK** | any binder kind inherits |
| B01 | inner binder at `1` | `(let (z (let (a 0) (let (1 n 1000) (ltp1 n 5)))) (let (w 3) (need1 w z)))` | **OK** | |
| B02 | inner binder at `0` | `(let (z (let (0 n 1000) (ltp0 n 5))) (need-lt z z))` | **OK** | |
| B04 | outer binder at `1` | `(let (1 z (let (a 0) (let (n 1000) (ltp n 5)))) (let (w 3) (need1 w z)))` | **OK** | |
| B05 | control | `(let (1 z (ltp 1000 5)) (let (w 3) (need1 w z)))` | refused | |
| A05, A06, A07, B03 | `lt-of` at a `1`/`0` binder, an effectful value at a `0` let, a probe that never used `z` | | refused, each on usage, purity or the literal | malformed probes, replaced by B01, B02, B04 |
| A13 | a Pi's codomain closure | `(let (g (let (a 0) (let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x)))))) (let (w 3) (need-lt w (g 5))))` | **OK** | a closure carries the level too |
| A14 | a data index | `(let (t (let (a 0) (let (n 1000) (tag-of n)))) (let (w 3) (need-tag w t)))` | **OK** | `(Tag 1000)` accepted as `(Tag 3)`; no refinement involved |
| A15 | control | `(let (t (tag-of 1000)) (let (w 3) (need-tag w t)))` | refused, `type mismatch` | |
| A10 | case field binder | `(let (z (case (bx 1000) ((bx k) (lt-of k 5)))) (need-lt z z))` | refused, `case branch type mentions branch binders` | `ensure-escapes` holds |
| A11 | an inferred `let` inside a case arm | `(let (z (case (bx 7) ((bx k) (let (n 1000) (lt-of n 5))))) (need-lt u z))` | **OK** | hole H2 (below): the fact is re-aimed at `u` |
| A12 | control | A11 with the arm `(lt-of 1000 5)` | refused | |
| A09 | the honest annotation | `(let (z (the (refine I64 (< 1000)) (let (n 1000) (lt-of n 5)))) (need-lt 1000 z))` | refused | the binder is opaque: `< n` does not entail `< 1000` |
| A16 | a let in an argument | `(need-lt 1000 (lt-of (let (n 1000) n) 5))` | OK, sound | `eval-term`'s ζ (`:718`) puts `1000` into the codomain |
| A17 | a multi-binding `let` | `(let ((z (let (n 1000) (lt-of n 5))) (w 3)) (need-lt w z))` | refused | unpadded, so the fact names `z`. `build-lets` nests (`lib/surface/surface.chiral:335-341`), so this is A03's route |
| C01 | not a scope route | `(need-lt (+ u 1) 99999)` | **OK** | hole H3 (below) |
| C02, C03 | controls | `(need-lt u 99999)`, `(need-lt 5 99999)` | refused | |

**Mechanisms, read.** A01: `n` takes level 1. `lt-of n 5`'s codomain evaluates to
a refinement with the fact `(s-lt, 1)`, and `infer-let3` returns it (`:1107-1110`).
`z` then takes level 1, so the fact reads `z < z`. A14 is the same with `v-tcon "Tag"
[n-var 2]`, and A13 with a `clos` whose env holds `fresh 2`. A11: the inner `let`
leaks `(s-lt, 2)` into the arm, whose context `[u, k]` has length 2. `ensure-escapes`
quotes it at 2 as `t-var -1` (`:1565`). `ub-at` looks only at `[depth, depth+b)`
(`:1388`), so it passes. `sc-at` keeps it (`:1417`), and `eval-term` in the outer env
calls `nth env -1`, which runs off the end and returns `stuck`, `n-var 0` (`:575`,
`:580`). The fact now names `u`.

**The census, shipping code.** An s-expression scan of all 348 `.chiral`, `.prog`,
`.port`, `.manifest` and `.profile` files under `lib/` and `prog/` at `HEAD`
(script: `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40/scripts/census.py`).
It walks every `let` value, the inferred position whose type a binder then stores,
into nested `let` bodies and the first arm of a `case`, `cond` or `if`. It finds
**15 inferred `let`s inside a `let` value.** Every one applies a function to an inner
binder: `gj-ok`, `gcd-red`, `glr-muts`, `gp-muts`, `gsr-muts`, `gsh-muts`, `gur-muts`
in nine `prog/gate-*.chiral` files (11 lines, two lets on four of them), and `t : Str` at `prog/prapanca/core/flow.chiral:691`.
**None has a dependent type.** Each callee's declared type names no binder
(`gj-ok : (=> GjCount Str GjCount)`, and so on), so no fact or index can name the
inner binder. `(case (let …) …)`, the other position that stores an inferred type (its
type arguments become field types), occurs 0 times. **No function in `lib/` or
`prog/` returns a refinement naming a binder.** The 14 symbolic refinements outside
`lib/typing/` and `lib/surface/` are all in parameter positions: 13 in `lib/memory/buf.chiral`
and 1 in `lib/memory/mem-linear.chiral:27`. The dependent results that could carry a
leaked index are `E259`'s carriers `(Buf s A n)`, `(Bbuf s n)`, `(Hbuf s n)`, the
`Arr`/`Harr` seal results and `(Pool n)`. No inferred `let` returns one. **So no
shipping code path reaches a buffer index through a leaked fact or index today.**
The route is reachable by any program that writes A14's shape over one of those carriers, and `E84` is about to add callers: the audit's D08 types index 999 into a 4-byte `Bbuf` (§7), and
`checker-core/CK41`'s c5 runs one to an overrun, exit 65 (`docs/arcs/parts/checker-core-CK41.md:107`). §7 re-takes this census over every `let` and `do` binder.

## 3. The delta

1. **One check is missing, at one site.** `infer-let3` (`:1103-1110`) needs the escape
   check `proc-branch2` already runs (`:1488`). It is the only producer of a dangling
   level the read found. `check-let3` returns no type. A lambda is never inferred. `the`,
   the seal block and `E258`'s binder change no scope on the infer side. A def is checked
   at `ctx-nil`. Every probe that escapes (A01, A03, A08, B01, B02, B04, A13, A14, A11, and the audit's D01, D03, D05, D08, D10, D12)
   passes through `infer-let3`. The only `infer` calls on an extended context are `:1055` (a Pi's codomain, whose type is a universe), `:1105` and `:1485` (§7).
2. **The shared check itself has a gap.** `ub-at` (`:1388`) counts only indices inside
   the binder band. An index the quote turns negative, meaning a level past the inner
   context, passes, and `stuck` re-aims it at level 0 (A11). A level at the inner length can also be captured: the quote gives the type's own Pi or lambda binder that same level (`:865-868`), so it reads as an index under that binder and passes as internal (the audit's D12: a fact about `n` becomes a fact about the function's argument). Once item 1 is in, no
   producer of such a level is known. The check is still the scope judgment, and a
   judgment that admits an ill-scoped type is wrong on its face. A refusal of any level the outer context lacks, in either form,
   belongs in the same function. `ub-at` on the quoted term cannot see the captured form, so the clause reads the value, or quotes with the type's own binders above every level the value holds; the SPEC picks which.
3. **The refusal needs its own arm.** `jg-esc-binders`' message names a case branch
   (`lib/typing/diag.chiral:447`), and C26 reads it verbatim
   (`prog/gate-effect-row.chiral:262`). A let site that reused it would print a case
   message, and rewording it would break C26.
4. **Nothing to migrate.** §2's census finds no shipping site whose inner binder reaches
   a dependent type, so no root's check can move.

**Verdict:** a real delta: the escape check at `infer-let3`, the dangling-level
refusal in the shared check (below 0 or captured), one judgment arm, and a gate.

## 4. The shapes

Every shape below must refuse A14 and the audit's D10. A data index has no supertype to weaken
to: `(Tag n)` is below nothing but itself. Dropping a fact in a Pi's domain strengthens
the function's claim, which is unsound (D10: a body that assumes `x < 0` is called at 5). A13's fact sits in a codomain, which is covariant, so dropping it is sound. So refusal is the floor for every shape, and
the shapes differ only in what they admit above it.

### Shape A: refuse, by the case arm's own rule

- **Form:** `infer-let3` passes the body type through the shared escape check with
  `outer = c`, `inner = ctx-bind q vty c`, so `nb = 1`. On a hit it refuses with a new
  arm `jg-let-escapes`. On a pass it returns the shifted, re-evaluated type, as
  `ensure-escapes` does (`:1455`). `ensure-escapes` takes the refusal as a parameter, or
  returns a bare verdict that each site wraps. The shared check also refuses any level the outer
  context lacks, whether the quote shows it below 0 (A11) or captures it under the type's own binder (D12), per §3 item 2.
- **Costs:** one quote and one re-evaluation per inferred `let`. The census counts 15
  such sites in `lib/` and `prog/`. A `let` whose body returns a type naming its binder is
  refused outright, even when the binder is a literal (A09's inner `let` stays refused).
  The workaround is to drop the binder: A16 and A02 show the inlined form types.
- **Forbids:** every escape in §2's table. A01, A03, A08, B01, B02 and B04 refuse at
  the inner `let`, A13, A14 and D01 to D12 likewise, and so does A11: its inner `let` is inferred inside the arm and refuses before the arm's check runs.

### Shape B: weaken refinement facts, refuse the rest

- **Form:** A's check, except that a symbolic fact naming the binder in a covariant
  `v-refine` at the type's top is dropped rather than refused. Any other mention
  refuses.
- **Costs:** a polarity-aware walk over `Value`, a second walker beside `ub-at`/`sc-at`
  that has no precedent in the tree. Weakening is sound at the top and in any covariant place, a codomain included (A13). Inside a Pi's
  domain or a data index it is unsound or impossible (D10, A14), so B is A plus a special case.
- **Forbids:** what A forbids, except that A01's inner `let` types `z` at the base,
  so the refusal moves to `need-lt`. This is the Liquid Types reading (prior art, below).
  Nothing in the tree uses what B admits beyond A.

### Shape C: substitute the binder's value (ζ in the checker)

- **Form:** a `let` binder carries its value in the context, and `env-of` yields that
  value instead of a fresh neutral, so a body type never names the binder.
  Dependent type theory's rule: `let x = v in b : B[v/x]`. `eval-term` already does it
  (`:718`).
- **Costs, measured:** (i) It reopens PRB-147 for `let`. A let-bound effectful value
  would be copied into types and compared by syntax, the route `CK41` owns and `E84`
  closes by *binding* the length (`docs/arcs/parts/memory-discipline-M4.md` §10.3, t8, t9).
  Binding a value once is today's defence, and C would undo it. (ii) It widens H3. A
  substituted operand that is not a literal or a bare variable is dropped by `fold-atoms`
  (`:1554-1557`), and in a want that weakens the obligation (C01). `(let (n (+ u 1)) (need-lt n 99999))`
  is refused today and would be admitted under C. (iii) A new `Ctx` arm, which every
  context walker must take.
- **C′, literals only:** substitute when the value evaluates to `v-lit-i`, else Shape A.
  It avoids (i) and (ii) and admits A09. It still costs (iii), and it gives a `let` two
  semantics, transparent at a literal and opaque otherwise.
- **Forbids:** with A as its fallback, what A forbids. It admits A09.

### Shape D: existential closing

- **Form:** the let's type becomes `∃n:vty. B`.
- **Costs:** a new type former, with its own `conv`, `subtype`, `quote` and elimination.
  B is D's sound projection when the existential is forgotten.
- **Forbids:** what A forbids. No consumer exists.

### What each probe forces

| probe | A | B | C′ |
|---|---|---|---|
| A01, A03, A08, B01, B02, B04 (facts) | refuses the inner `let` | types `z` at the base; the use refuses | types `z` at `< 1000`; the use refuses |
| A14 (data index), D10 (Pi domain) | refuses | **must refuse**: no sound weakening; A13 (Pi codomain) refuses as B is written, and a polarity-aware B could weaken it | substitutes the literal; a non-literal value falls back to refusal |
| A11, D12 (dangling level in an arm) | refused at the inner `let`; the dangling-level clause has no live witness | same | same |
| A09 (honest annotation) | refused | refused | admitted |
| C01 | out of every shape: H3 | | |

**The tree does not settle the shape alone.** A, B and C′ are all buildable. It settles
the discipline: the case binder already refuses by this check (`:1449-1455`), and A is
that check at the one site that lacks it.

### Prior art

Liquid Types requires a type's refinements to be well-formed in the environment where
the type is used. For a `let`, the inferred template ranges over the outer scope only,
so a qualifier naming the binder cannot be chosen: that is weakening, Shape B. Dunfield
and Krishnaswami's algorithmic contexts drop a binder's suffix on scope exit (`Γ, x:A, Θ`
back to `Γ`), and the output type must be well-formed under what remains. Their system
is not dependent, so a let-bound term cannot occur in a type. A dependent kernel's
answer is ζ, Shape C, which is what `eval-term` does. In `records/findings.md`:
`Dunfield` and `Rondon` return 0 hits. `Krishnaswami` returns 3 and `Liquid` 10, none
on let well-formedness. `zeta` returns 0. **Owed to a `research` run, an `FD` row; none is pinned
at the audit either** (`avoidance` and `Pierce` return no row on it): Rondon, Kawaguchi and Jhala, "Liquid Types" (PLDI 2008),
the well-formedness judgment of a let; Dunfield and Krishnaswami, "Complete and Easy
Bidirectional Typechecking for Higher-Rank Polymorphism" (ICFP 2013) and "Bidirectional
Typing" (2021), the context discipline; a dependent kernel's ζ rule with let-transparency
(the Coq or Agda kernel).

## 5. The call

- **Chosen:** Shape A. It is the tree's own rule for the other binder an inferred type
  can leave (`:1449-1455`), and it closes every escape §2 measures with the least new
  mechanism. B adds a polarity walker that buys nothing a shipping site uses. C reopens
  PRB-147 for `let` and widens H3. C′ adds a second semantics for `let` with no
  consumer. Refusal is also the floor every shape needs for A14 and D10 (§4), so A is that
  floor taken alone.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | refuse, weaken or substitute | RESOLVED: refuse (A) | the case arm's discipline at `:1449-1455`; §4's table: refusal is forced for A14 and D10 under every shape; §2's census, re-taken over every binder in §7: nothing admitted by B or C′ is used |
| 2 | a new arm or a reworded `jg-esc-binders` | RESOLVED: a new arm, `jg-let-escapes`, message "let body type mentions the let's binder" | C26 reads the case message verbatim (`prog/gate-effect-row.chiral:262`); one arm per refusal site is how `Judg` is counted (`docs/arcs/checker-core-arc.md` requirement 1) |
| 3 | does H2's fix belong here | RESOLVED: the dangling-level clause in the shared check, complete, below 0 and captured (D12), yes; `stuck`'s aliasing for other callers of `nth`, no | the clause is part of the scope judgment this row builds (§3 item 2), and `checker-core/CK42`'s row gives this element "the escape check's half" (`docs/arcs/checker-core-arc.md:660`). Making `nth`'s out-of-range arm not alias level 0 touches every evaluation and is `CK42`'s |
| 4 | H3 | not this row | not a scope route: C01 has no `let`. It gets a row (§6) beside `checker-core/CK41` |
| 5 | admit A09 (C′) | not taken | no consumer: §2's census. A later row can take it with a measured consumer |
| 6 | order against `CK39` and `CK36` (`E275`) | RESOLVED: independent, composing; serial builds on one file | see composition, below |
| 7 | the gate's home | DEFERRED to the SPEC | as `CK39` §5 question 6 |

No question here is the author's.

**Composition.** `CK39` (designed) edits `check` (`:1130-1134`) so a refined want over a
`t-let` goes to `check-let`, which returns no type, so it adds no inferred `let` and
removes the ones `check-against`'s whole-term infer made (`:1637`). That infer only
compared the leaked type against a want whose facts name live levels, so it was never a
false entailment. Its storing routes are this row's. `CK39` §3 item 5 already set the hole
aside to this row. `E275` (`CK36`, minted) gives `band`, `bor`, `bxor` and `shr` a
constant range `[0, h]` from a literal (`docs/arcs/checker-core-arc.md:654`). A constant
interval names no level, so it adds no route and reads none. All three edit
`lib/typing/kernel.chiral`, at `:1130-1134`, `:1632-1644` and `:1103-1110` with
`:1385-1455`, so the builds run in series and each re-takes line numbers at step 0.
`E84`'s block binds `m` as a Pi binder, checked against the declared arrow
(`docs/arcs/parts/memory-discipline-M4.md:600-602`), so this row does not touch it. An
inferred `let` inside the block that returned `(Bld s m′ …)` over its own `m′` is
refused by this row.

**The mutants that must redden.** **MT1**, the escape check removed from `infer-let3`
(today's code): A01, A03, A08, B01, B02, B04, A13, A14, A11 and the audit's D01, D03, D05, D08, D10 and D12 admitted (⚑ 2026-11-07, `E276`'s SPEC audit: under the completed clause the SPEC's R9 and R15 refuse at the case arm instead, with the dangling-level message, and still read red). **MT2**, the check
reading only a top-level `v-refine`'s facts and not the whole quoted type: A13, A14, D01, D05, D10 and D12 admitted, which
is the mutant that convicts a fact-only fix such as the row's own wording. **MT3**, the
dangling-level clause removed from the shared check. No checked program reddens it once MT1's check is in: A11 and D12 refuse at their inner `let` before the arm's check runs, and no other producer of a dangling level is known (§3 item 1). Its witness therefore calls `ensure-escapes` directly on a constructed value carrying a level at the inner length, once in A11's form (an index below 0) and once in D12's (a level captured under the type's own Pi binder). Where that call lives is question 7's.

## 6. The mint packet

- **Elements:** one. The `let` site, the shared check's dangling-level clause and the
  arm constrain each other: the clause is what keeps the scope judgment sound if a
  producer the read missed leaks a level, and the arm is the `let` site's refusal.
- **Not `direct`.** The shape is chosen here over B and C′, and the gate's home is open
  (question 7), so the element goes to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A let's inferred type does not outlive its binder**: infer-let3 runs the escape check case arms run (ensure-escapes), refusing as jg-let-escapes a body type that names the let's binder anywhere in it, a refinement fact, a data index or a closure, in a codomain or a domain; the shared check also refuses any level the outer context lacks, whether the quote shows it below 0 or captures it under the type's own binder; every quantity; no inferred type that names no binder changes | law | scoped binders in a dependent checker; research owed on Liquid Types' well-formedness of a let (Rondon, Kawaguchi and Jhala 2008), Dunfield and Krishnaswami's context discipline (2013, 2021), a dependent kernel's zeta rule | internal | infer-let3 returned the body's type with its binder's level in it, and levels dangle on scope exit, so the next binder at that level inherited a fact or an index: the checker accepted 5 < 5 and (Tag 1000) as (Tag 3) (PRB-146); every (< n) index of E259 and E84 is a consumer | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A let's inferred type does not outlive its binder: infer-let3 runs the shared escape check, refusing jg-let-escapes; the shared check refuses a level the outer context lacks, below 0 or captured. Check: refusals R1 (let (z (let (n 1000) (lt-of n 5))) (need-lt z z)), R2 the same onto a later binder w, R3 onto a lambda parameter, R4 inner binder at 1, R5 inner binder at 0, R6 outer binder at 1, R7 a Pi codomain naming n, R8 (Tag n) as a data index, R9 an inferred let inside a case arm re-aimed at u, R10 a let as a case scrutinee whose index types the field (D01), R11 a let in a constructor argument whose type becomes the field's (D03), R12 a let in an application's head (D05), R13 a Pi domain naming n (D10), R14 an E259 Bbuf index from a let inside a seal block (D08), R15 an inferred let inside a case arm whose Pi codomain the quote captures (D12), each refused as jg-let-escapes; admits A1 (let (n 1000) (lt-of 1000 5)), A2 (let (n 1000) n), A3 (need-lt 1000 (lt-of (let (n 1000) n) 5)), A4 the case-arm refusal unchanged (C26's message); limit L1 (the (refine I64 (< 1000)) (let (n 1000) (lt-of n 5))) stays refused; mutants, each red: MT1 no check at infer-let3 (R1 to R15 admitted), MT2 the check reads a top-level refinement's facts only (R7, R8, R10, R12, R13, R15 admitted), MT3 no dangling-level clause (red on a direct call of ensure-escapes with a level at the inner length, below 0 and captured; no checked program reaches it once MT1's check is in); the census of prog/ roots that check, before equal to after; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK40 | SH |`
- **Size:** 2 compiler files. In `lib/typing/kernel.chiral`, `infer-let3` gains one case
  of about 4 lines, `ensure-escapes` takes its refusal as a parameter at its one existing
  caller (`:1488`) for about 3 lines, and the dangling-level clause about 15 to 25 lines, a walk over `Value` beside `ub-at` or a quote that starts the type's own binders above every level held. In
  `lib/typing/diag.chiral`, the arm in `Judg` (`:99-116`, 46 arms at `HEAD`; the SPEC
  re-takes the count after `E269` to `E271`) and its message, 2 lines. The gate is 19
  check rows, three mutants (MT3's a direct call) and one census comparison, about 110 to 160 lines wherever
  question 7 lands. Basis: §4's form; `checker-core/CK39` §6's gate sizes. Both files are
  inside the closure, so the BUILD RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved
  `docs/arcs/checker-core-arc.md:658` from `open` to `designed`. Its text names
  refinement facts only. Per §1 it should read that any value naming the binder escapes
  (A13, A14), at every quantity, and that a dangling level inside a case arm is re-aimed
  at level 0 (A11) or captured by the arm type's own binder (D12).
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK39`, `checker-core/CK36`
  (`E275`), `checker-core/CK41` (PRB-147), `checker-core/CK13` (`E6`, `jg-esc-binders`),
  `checker-core/CK19`, `checker-core/CK26`, `E84`, `E259`, `records/lenses/problems.md`
  PRB-146.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| **H1 widened:** PRB-146's claim names a refinement fact; the route carries any value naming the binder | A13 (a Pi codomain) and A14 (a data index, `(Tag 1000)` as `(Tag 3)`) check, at every quantity (B01, B02, B04) | an amendment to PRB-146's `measured:` line, owner unchanged. ⚑ *Rostered: PRB-146's owner line carries the widening (`records/lenses/problems.md:2051`). The audit adds the domain (D10), the case scrutinee (D01), a constructor argument (D03) and an application head (D05)* |
| **H2:** a dangling level reaching `ensure-escapes` is re-aimed at the outermost binder | `ub-at` (`:1388`) ignores indices below 0, and `nth`'s out-of-range arm returns `stuck = n-var 0` (`:575`, `:580`), whose comment calls it dead. A11 checks `5 < u` with `u` arbitrary | a PRB row. This element closes the shared check's half (question 3). The `stuck` aliasing for other `nth` callers needs a row of its own in `checker-core`. ⚑ *Rostered: PRB-148, owner `checker-core/CK42`. The audit's D12 is the same hole's second form, a dangling level captured under the arm type's own binder rather than read below 0; PRB-148's `measured:` line names only the first, and this element's clause takes both* |
| **H3:** a refined seat instantiated at an argument that is not a literal or bare variable loses its fact in the want | `fold-atoms` drops a non-operand silently (`:1554-1557`). `(need-lt (+ u 1) 99999)` checks (C01) where `(need-lt u 99999)` is refused (C02). It differs from PRB-147, an effectful argument copied by syntax: here the argument is pure and the fact is dropped. Shipping reach: 1 call to the indexed buffer operations in `lib/` and `prog/` (`lib/memory/buf.chiral:87`), its length a bare name (script `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40/scripts/h3.py`) | a PRB row, and a `checker-core` row beside `CK41`, or `CK41` widened: a dependent seat whose instantiated operand cannot be represented refuses in want polarity. ⚑ *Rostered: PRB-149, owner `checker-core/CK43`* |
| pinned sources on let well-formedness | §4's prior art is unpinned | a `research` run, an `FD` row |
| **H4, found by the audit:** a `case` on a neutral scrutinee evaluates to `stuck`, so a type that cases on a parameter names the outermost binder | `eval-case`'s fallback arm returns `stuck = n-var 0` (`:708`), and `operand-ok?` (`:1594-1598`) and `fold-atoms` (`:1555`) read it as a symbolic fact on level 0, `conv` as that binder. E01: `g : (=> (w v I64) (w b Bool) (refine I64 (< (case b ((true) 5) ((false) 7)))) I64)` checks a body `(need-lt v x)`, and `(g 0 true 4)` checks, so `4 < 0` is accepted; E03 does it with `(Tag (case b …))`; E02, the literal `5` in place of the `case`, is refused. No `let`, so not this row's route | a PRB row. `checker-core/CK42`'s row named `nth` alone (`docs/arcs/checker-core-arc.md:660`); the other `stuck` producers are `:642`, `:707`, `:708` and `:762`. ⚑ *Rostered while the audit ran: `0e97d9d9` widened PRB-148 and `CK42` to `eval-case`'s `stuck` (§7, R1)* |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `77d274aa`; `HEAD` reached `724951dc` while it ran, with no change under `bin`, `lib` or `prog`. **Verdict: PASS.** No blocking
FLAG. The mint is the session's: this run writes neither the arc, the catalog nor
the ledger, so `python3 tools/pack/pack.py checker-core/CK40 --mint` is owed, and it
takes the next number free tree-wide, since the arc holds no band. Nothing under
`bin`, `lib` or `prog` changed between `eaa21de8` and `77d274aa`; code was read with
`git show HEAD:`, since the working-tree `lib/` holds another lane's edits.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
`fresh` `kernel.chiral:574`, `stuck` `:575`, `nth` `:577-581`, `env-of` `:663`,
`eval-term`'s ζ `:718` and refine arm `:728`, `infer`'s `t-let` arm `:946` and lambda
refusal `:944`, `infer-let3` `:1103-1110`, `infer-ann2` `:1118-1125`, `check`
`:1130-1134`, the lambda arm `:1138-1143`, `check-body`'s `t-let` arm `:1150`,
`check-let3` `:1186-1190`, `ub-at` `:1385-1399`, `sc-at` `:1414-1433`,
`ensure-escapes` `:1449-1455`, `proc-branch2`'s call `:1488` and later arms `:1491`,
`fold-atoms` `:1547-1557`, `sym-atoms` `:1563-1565`, `check-against` `:1632-1644`
with its infer at `:1637`; `entails` `refine.chiral:93-102`, `c-sym-atom` `:123-124`,
168 lines and no shift; `Judg` `diag.chiral:99-116` at 46 arms, `jg-esc-binders`
`:103` and `:447`; C26 at `prog/gate-effect-row.chiral:262`; `load-finish`
`loader.chiral:441`, and `load-def` checks at `ctx-nil` too (`:402`); `seal`
`lib/memory/seal.chiral:18`; the seal arms `buf.chiral:67-69` and the `(< n)` indices
`:42-61`; `build-lets` reached from `elab-let` `surface.chiral:335-341`; the arc's
roster `:658`, `:660`; M4 `:600-602`, `:611`; `CK39` §3 item 5. Check 2: no bank
refracts the judgment and nothing in the tree closes a let's scope. Check 3: A, B, C
and D are distinct, and A14, D10 and A09 separate them. Check 4: question 3 now
rests on the arc's own assignment (`:660`). Check 5: band `UNASSIGNED`, both rows
match their tables (catalog `:706`, ledger `:528`, `E275`'s form), no unminted `E#`.
Check 6 does not apply: a checker law, no primitive.

**Probes re-run** on `git show HEAD:bin/chirality-bin`, sha256 `17a6769dc042…`, over a
`git archive` of `bin`, `lib` and `prog` at `77d274aa`, one check at a time. All 27 of
§2's probes give §2's result. The audit's own, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40a/p/`,
with §2's header plus `(data Box ((n I64)) (box (k (refine I64 (< n)))))` and an
extern `mk-box : (-> (w n I64) (Box n))`:

| # | route | BODY | today | means |
|---|---|---|---|---|
| D01 | a `let` as a case scrutinee | `(case (let (n 1000) (mk-box n)) ((box k) (need-lt k k)))` | **OK** | the index lands on the field binder `k`, which takes `n`'s level. No outer `let`, and the arm's own check never sees it: the leak is in the field's type, not the arm's |
| D02 | control | `(case (mk-box 1000) ((box k) (need-lt k k)))` | refused | |
| D03 | a `let` in a constructor argument | `(case (some (let (n 1000) (lt-of n 5))) ((some k) (need-lt k k)) ((none) 0))` | **OK** | `check-con` infers `Maybe`'s parameter from the argument (`:1337`) |
| D04 | control | D03 with `(lt-of 1000 5)` | refused | |
| D05 | a `let` in an application's head | `(let (z ((let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x)))) 5)) (need-lt z z))` | **OK** | `infer-app` infers the head (`:1071`) |
| D06 | a `let` in a lambda body, returned | `(let (g (the (=> (w x I64) (refine I64 (< x))) (lam (x) (let (n 1000) (lt-of n 5))))) (need-lt 3 (g 3)))` | refused | checked, so no route |
| D07 | `the` at a data index over a `let` | `(let (t (the (Tag 3) (let (n 3) (tag-of n)))) (need-tag 3 t))` | refused, `type mismatch` | the binder is opaque, A09's limit at an index |
| D08 | an `E259` index from a `let`, inside `seal` | in `f : (-> I64 I64)`, `(seal I64 (row) (lam (s u) (let (i (let (a 0) (let (n 1000) (lt0-of n 999)))) (let (m (the (refine I64 (>= 0) (< 576460752303423488)) 4)) (let (b (bbuf-new s m 0)) (case (bbuf-put s m b i 65) ((unit) 0)))))))`, `lt0-of : (-> (w n I64) I64 (refine I64 (>= 0) (< n)))` checked honestly | **OK** | index 999 into a 4-byte `Bbuf`; D08d, `(lt0-of 1000 999)` with no inner `let`, is refused |
| D09 | mutual recursion through `declare`, a `let` in the declared codomain | `h1`, `h2 : (=> (w n I64) I64 (let (m n) (refine I64 (< m))))`, then `(let (z (h1 1000 5)) (let (w 3) (need-lt w z)))` | refused; `(need-lt 1000 z)` OK | ζ closes a `let` in a type; `declare` infers nothing |
| D10 | a Pi's domain | `(let (g (let (a 0) (let (n 0) (the (=> (refine I64 (< n)) I64) (lam (x) (need-lt n x)))))) (let (w 99999) (g (lt-of w 5))))` | **OK** | a body that assumes `x < 0` is called at 5 |
| D11 | control | D10 with `(< 0)` written in place of `n` | refused | |
| D12 | an inferred `let` in a case arm, its fact in a Pi codomain | `(let (g (case (bx 7) ((bx k) (let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x))))))) (need-lt 3 (g 3)))` | **OK** | `g` comes out as `y -> {< y}`: `n`'s level is the arm's length, the quote gives the Pi's own binder that level (`:865`), and `ensure-escapes` reads it as internal |
| D13, D14 | discriminate D12 | `(need-lt u (g 3))`; the arm with `1000` in place of `n` | refused, both | so D12 is capture, not A11's re-aim at `u` |
| E01 | `stuck` from a type-level `case` | `g : (=> (w v I64) (w b Bool) (refine I64 (< (case b ((true) 5) ((false) 7)))) I64)`, body `(need-lt v x)`, then `(g 0 true 4)` | **OK** | `4 < 0`: H4, §6. Not a `let` route |
| E02 | control | E01 with `(< 5)` | refused | |
| E03 | the same at a data index | `(Tag (case b …))` in a domain, body `(need-tag v x)` | **OK** | |

**Routes.** Every `infer` on an extended context was enumerated: `:1055` (a Pi's
codomain, whose type is a universe), `:1105` (`infer-let3`) and `:1485` (the first case
arm). No other site infers under a binder, so `infer-let3` and the arm are the only
producers, and §3 item 1 holds. D01, D03, D05, D08, D10 and D12 are new shapes of
storing the leak (a field's type, a constructor's parameter, a head's codomain, a
domain), and every one is produced at `infer-let3`, so Shape A as written refuses each
at the inner `let`. The seal block adds no route: its result type is fixed outside
the block (`seal.chiral:18`). Nested lets in a scrutinee, a `let` under `the`, and
`declare` add none beyond D01, D07 and D09.

**Shape B checked.** Weakening a domain is unsound: D10 is the shape, and a B that
dropped every fact naming the binder would type D10's `g` at `(=> I64 I64)` and admit
any argument into a body that assumes `x < 0`. B as written refuses there, since the
fact is not at the top. The design's reason for refusing A13 was wrong: a codomain is
covariant, so dropping A13's fact is sound weakening. The call does not move, since
nothing in the tree uses what a polarity-aware B would add.

**Census, re-taken over every binder.** §2's script reproduces 15 inferred lets inside
a `let` value. A broader scan
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40a/scripts/broad.py`)
takes every `let` and `do` binder in any mode, across the 348 files and the 347 under
`tools/test/samples/`, and asks whether its body passes the binder at a seat the
callee's result names (122 dependent-result functions, 9 constructors of
`I64`- or `Region`-indexed data) or writes a refinement over it. 12 syntactic
candidates come back and none is real: a value at a type seat, a binding pair read as
an application, or `grid`'s index, which comes from its `store` field and not the
`let`'s value. No `let` sits as a scrutinee, an application head, an `if` test or the
body of a refined `the`. No narrowing guard compares a `let` binder with a variable that
an arm then returns. So no `let` in shipping code or in a gate's sample has a type
naming its binder: Shape A refuses no root, changes no sample's refusal message, and
does not depend on `CK39` landing first.

**FIXes made here, each keeping §1's `:41`, §4's `:198-201` and §5's `:251-256` at
their lines.**
- Header: re-measured at `77d274aa`; `refine.chiral` last changed at `c6e2c5da`, not
  `5fb30345`.
- §1 consumer: the citation pointed into `.planning/`, the agent tier. It now names
  M4's `:747`, and says `E84` has no SPEC yet.
- §2 census: nine gate files, not eight; D08 and `CK41`'s c5 (an overrun, exit 65,
  `checker-core-CK41.md:107`) added beside "reachable by any program".
- §3 items 1 and 2, §4 Shape A, the probe table, §5 questions 1 and 3, MT1 to MT3, §6
  catalog, ledger, size and roster: A11 under Shape A refuses at its inner `let`, not
  at the arm, so MT3 as written had no witness. The clause is completed to D12's
  captured form, which an index-below-0 test on the quoted term cannot see, on the
  design's own ground (§3 item 2) and the arc's assignment of the escape check's half
  to this element (`:660`). MT3's witness becomes a direct call of `ensure-escapes`.
  The ledger row gains R10 to R15, and the gate grows to 19 rows.
- §4's floor and Shape B: refusal is forced for A14 and D10, not A13.
- §4 prior art: the `.planning/` pointer dropped.
- §6's unrostered table: H1, H2 and H3 marked rostered (PRB-146, PRB-148 with `CK42`,
  PRB-149 with `CK43`); D12 noted as H2's second form; H4 added.

**Prior art.** `records/findings.md` at `77d274aa`: `Dunfield`, `Rondon` and `zeta`
return nothing; `Krishnaswami` 3 lines and `Liquid` 16, FD-164's Liquid Haskell among
them, none on a `let`'s well-formedness; `avoidance` and `Pierce` 2 each, on other
subjects. Still unpinned and owed to a `research` run: §4's sources, and the
polarity-aware answer to a variable leaving scope (weaken where covariant, refuse or
strengthen where contravariant), which bears on Shape B's corrected reading.

**Residue for the session, none blocking.**
- **R1.** H4 was rostered while this audit ran: `0e97d9d9`, the `CK41` audit, widened
  PRB-148 and `CK42` to `eval-case`'s `stuck`. E01 and E03 are a second measurement of it.
  Both widenings cite `kernel.chiral:61-62`, a comment; the arm is `:707-708`.
- **R2.** PRB-148's `measured:` line names the re-aim below 0 only; D12's capture is
  its second form, and this element's clause covers both.
- **R3.** PRB-146's widening can add the domain (D10) and the storing routes D01, D03,
  D05; the arc's roster cell `:658` still names refinement facts only (§6).
- **R4.** The SPEC picks the clause's mechanism and the home of MT3's direct call.

**Next.** The session runs `pack.py checker-core/CK40 --mint`, then `design-to-spec` on
the minted element.
