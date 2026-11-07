---
row: checker-core/CK40
arc: checker-core
title: a type inferred for a `let` names nothing the `let` binds, so no fact, index or closure about its binder outlives the binder's scope
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-07
---

# checker-core/CK40: a `let`'s inferred type does not outlive its binder

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `eaa21de8`. `bin/chirality-bin` sha256 `17a6769d…` is the binary
`checker-core/CK39` probed. Probes ran over a `git archive` of `bin`, `lib` and
`prog` at that commit. `lib/typing/kernel.chiral` and `lib/typing/refine.chiral` last
changed at `5fb30345`, so every line cited in them below is at `HEAD`.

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
  (`.planning/DISPATCH-QUEUE.md`, MO37).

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
in eight `prog/gate-*.chiral` files, and `t : Str` at `prog/prapanca/core/flow.chiral:691`.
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
The route is reachable by any program that writes A14's shape over one of those
carriers, and `E84` is about to add callers.

## 3. The delta

1. **One check is missing, at one site.** `infer-let3` (`:1103-1110`) needs the escape
   check `proc-branch2` already runs (`:1488`). It is the only producer of a dangling
   level the read found. `check-let3` returns no type. A lambda is never inferred. `the`,
   the seal block and `E258`'s binder change no scope on the infer side. A def is checked
   at `ctx-nil`. Every probe that escapes (A01, A03, A08, B01, B02, B04, A13, A14, A11)
   passes through `infer-let3`.
2. **The shared check itself has a gap.** `ub-at` (`:1388`) counts only indices inside
   the binder band. An index the quote turns negative, meaning a level past the inner
   context, passes, and `stuck` re-aims it at level 0 (A11). Once item 1 is in, no
   producer of such a level is known. The check is still the scope judgment, and a
   judgment that admits an ill-scoped type is wrong on its face. A refusal of any index
   below 0 belongs in the same function.
3. **The refusal needs its own arm.** `jg-esc-binders`' message names a case branch
   (`lib/typing/diag.chiral:447`), and C26 reads it verbatim
   (`prog/gate-effect-row.chiral:262`). A let site that reused it would print a case
   message, and rewording it would break C26.
4. **Nothing to migrate.** §2's census finds no shipping site whose inner binder reaches
   a dependent type, so no root's check can move.

**Verdict:** a real delta: the escape check at `infer-let3`, the negative-index
refusal in the shared check, one judgment arm, and a gate.

## 4. The shapes

Every shape below must refuse A13 and A14. A data index has no supertype to weaken
to: `(Tag n)` is below nothing but itself. Dropping a fact in a Pi's domain strengthens
the function's claim, which is unsound. So refusal is the floor for every shape, and
the shapes differ only in what they admit above it.

### Shape A: refuse, by the case arm's own rule

- **Form:** `infer-let3` passes the body type through the shared escape check with
  `outer = c`, `inner = ctx-bind q vty c`, so `nb = 1`. On a hit it refuses with a new
  arm `jg-let-escapes`. On a pass it returns the shifted, re-evaluated type, as
  `ensure-escapes` does (`:1455`). `ensure-escapes` takes the refusal as a parameter, or
  returns a bare verdict that each site wraps. `ub-at`'s `t-var` arm also answers true
  for an index below 0.
- **Costs:** one quote and one re-evaluation per inferred `let`. The census counts 15
  such sites in `lib/` and `prog/`. A `let` whose body returns a type naming its binder is
  refused outright, even when the binder is a literal (A09's inner `let` stays refused).
  The workaround is to drop the binder: A16 and A02 show the inlined form types.
- **Forbids:** every escape in §2's table. A01, A03, A08, B01, B02 and B04 refuse at
  the inner `let`, A13 and A14 likewise, and A11 at the arm via the negative index.

### Shape B: weaken refinement facts, refuse the rest

- **Form:** A's check, except that a symbolic fact naming the binder in a covariant
  `v-refine` at the type's top is dropped rather than refused. Any other mention
  refuses.
- **Costs:** a polarity-aware walk over `Value`, a second walker beside `ub-at`/`sc-at`
  that has no precedent in the tree. Weakening is sound only at the top. Inside a Pi's
  domain or a data index it is unsound or impossible, so B is A plus a special case.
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
| A13 (Pi), A14 (data index) | refuses | **must refuse**: no sound weakening | substitutes the literal; a non-literal value falls back to refusal |
| A11 (dangling level in an arm) | the negative-index clause | same | same |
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
on let well-formedness. `zeta` returns 0. **Owed to research, folded into MO35's run**
(`.planning/DISPATCH-QUEUE.md`): Rondon, Kawaguchi and Jhala, "Liquid Types" (PLDI 2008),
the well-formedness judgment of a let; Dunfield and Krishnaswami, "Complete and Easy
Bidirectional Typechecking for Higher-Rank Polymorphism" (ICFP 2013) and "Bidirectional
Typing" (2021), the context discipline; a dependent kernel's ζ rule with let-transparency
(the Coq or Agda kernel).

## 5. The call

- **Chosen:** Shape A. It is the tree's own rule for the other binder an inferred type
  can leave (`:1449-1455`), and it closes every escape §2 measures with the least new
  mechanism. B adds a polarity walker that buys nothing a shipping site uses. C reopens
  PRB-147 for `let` and widens H3. C′ adds a second semantics for `let` with no
  consumer. Refusal is also the floor every shape needs for A13 and A14, so A is that
  floor taken alone.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | refuse, weaken or substitute | RESOLVED: refuse (A) | the case arm's discipline at `:1449-1455`; §4's table: refusal is forced for A13 and A14 under every shape; §2's census: nothing admitted by B or C′ is used |
| 2 | a new arm or a reworded `jg-esc-binders` | RESOLVED: a new arm, `jg-let-escapes`, message "let body type mentions the let's binder" | C26 reads the case message verbatim (`prog/gate-effect-row.chiral:262`); one arm per refusal site is how `Judg` is counted (`docs/arcs/checker-core-arc.md` requirement 1) |
| 3 | does H2's fix belong here | RESOLVED: the negative-index clause in the shared check, yes; `stuck`'s aliasing for other callers of `nth`, no | the clause is part of the scope judgment this row builds (§3 item 2). Making `nth`'s out-of-range arm not alias level 0 touches every evaluation and is H2's own row |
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
(today's code): A01, A03, A08, B01, B02, B04, A13 and A14 admitted. **MT2**, the check
reading only `v-refine` facts and not the whole quoted type: A13 and A14 admitted, which
is the mutant that convicts a fact-only fix such as the row's own wording. **MT3**, the
negative-index clause removed from `ub-at`: A11 admitted.

## 6. The mint packet

- **Elements:** one. The `let` site, the shared check's negative-index clause and the
  arm constrain each other: the clause is what makes the `let` check sound when a
  nested site leaks, and the arm is its refusal.
- **Not `direct`.** The shape is chosen here over B and C′, and the gate's home is open
  (question 7), so the element goes to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A let's inferred type does not outlive its binder**: infer-let3 runs the escape check case arms run (ensure-escapes), refusing as jg-let-escapes a body type that names the let's binder anywhere in it, a refinement fact, a data index or a closure; the shared check also refuses an index the quote puts outside the inner context; every quantity; no inferred type that names no binder changes | law | scoped binders in a dependent checker; research owed on Liquid Types' well-formedness of a let (Rondon, Kawaguchi and Jhala 2008), Dunfield and Krishnaswami's context discipline (2013, 2021), a dependent kernel's zeta rule | internal | infer-let3 returned the body's type with its binder's level in it, and levels dangle on scope exit, so the next binder at that level inherited a fact or an index: the checker accepted 5 < 5 and (Tag 1000) as (Tag 3) (PRB-146); every (< n) index of E259 and E84 is a consumer | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A let's inferred type does not outlive its binder: infer-let3 runs the shared escape check, refusing jg-let-escapes; ub-at refuses an index below 0. Check: refusals R1 (let (z (let (n 1000) (lt-of n 5))) (need-lt z z)), R2 the same onto a later binder w, R3 onto a lambda parameter, R4 inner binder at 1, R5 inner binder at 0, R6 outer binder at 1, R7 a Pi codomain naming n, R8 (Tag n) as a data index, R9 an inferred let inside a case arm re-aimed at u; admits A1 (let (n 1000) (lt-of 1000 5)), A2 (let (n 1000) n), A3 (need-lt 1000 (lt-of (let (n 1000) n) 5)), A4 the case-arm refusal unchanged (C26's message); limit L1 (the (refine I64 (< 1000)) (let (n 1000) (lt-of n 5))) stays refused; mutants, each red: MT1 no check at infer-let3 (R1 to R8 admitted), MT2 the check reads refinement facts only (R7, R8 admitted), MT3 no negative-index clause (R9 admitted); the census of prog/ roots that check, before equal to after; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK40 | SH |`
- **Size:** 2 compiler files. In `lib/typing/kernel.chiral`, `infer-let3` gains one case
  of about 4 lines, `ensure-escapes` takes its refusal as a parameter at its one existing
  caller (`:1488`) for about 3 lines, and `ub-at`'s `t-var` arm takes 1 line. In
  `lib/typing/diag.chiral`, the arm in `Judg` (`:99-116`, 46 arms at `HEAD`; the SPEC
  re-takes the count after `E269` to `E271`) and its message, 2 lines. The gate is 13
  check rows, three mutants and one census comparison, about 80 to 120 lines wherever
  question 7 lands. Basis: §4's form; `checker-core/CK39` §6's gate sizes. Both files are
  inside the closure, so the BUILD RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved
  `docs/arcs/checker-core-arc.md:658` from `open` to `designed`. Its text names
  refinement facts only. Per §1 it should read that any value naming the binder escapes
  (A13, A14), at every quantity, and that a dangling level inside a case arm is re-aimed
  at level 0 (A11).
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK39`, `checker-core/CK36`
  (`E275`), `checker-core/CK41` (PRB-147), `checker-core/CK13` (`E6`, `jg-esc-binders`),
  `checker-core/CK19`, `checker-core/CK26`, `E84`, `E259`, `records/lenses/problems.md`
  PRB-146.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| **H1 widened:** PRB-146's claim names a refinement fact; the route carries any value naming the binder | A13 (a Pi codomain) and A14 (a data index, `(Tag 1000)` as `(Tag 3)`) check, at every quantity (B01, B02, B04) | an amendment to PRB-146's `measured:` line, owner unchanged |
| **H2:** a dangling level reaching `ensure-escapes` is re-aimed at the outermost binder | `ub-at` (`:1388`) ignores indices below 0, and `nth`'s out-of-range arm returns `stuck = n-var 0` (`:575`, `:580`), whose comment calls it dead. A11 checks `5 < u` with `u` arbitrary | a PRB row. This element closes the shared check's half (question 3). The `stuck` aliasing for other `nth` callers needs a row of its own in `checker-core` |
| **H3:** a refined seat instantiated at an argument that is not a literal or bare variable loses its fact in the want | `fold-atoms` drops a non-operand silently (`:1554-1557`). `(need-lt (+ u 1) 99999)` checks (C01) where `(need-lt u 99999)` is refused (C02). It differs from PRB-147, an effectful argument copied by syntax: here the argument is pure and the fact is dropped. Shipping reach: 1 call to the indexed buffer operations in `lib/` and `prog/` (`lib/memory/buf.chiral:87`), its length a bare name (script `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck40/scripts/h3.py`) | a PRB row, and a `checker-core` row beside `CK41`, or `CK41` widened: a dependent seat whose instantiated operand cannot be represented refuses in want polarity |
| pinned sources on let well-formedness | §4's prior art is unpinned | MO35's `research` run, an `FD` row |
