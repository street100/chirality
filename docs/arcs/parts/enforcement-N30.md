---
row: enforcement/N30
arc: enforcement
title: the cost grades, steps and heap cells carried on the Pi beside the usage semiring, and a term whose cost exceeds its grade refused
kind: primitive
origin: bind
req: 1
status: blocked
updated: 2026-11-07
---

# enforcement/N30: the cost grades on the Pi

> One roster row worked up, produced by the `element-design` run. The row
> already carries `E38` (`docs/elements/catalog.md:168`,
> `docs/elements/ledger.md:115`), so §6 amends that element and mints nothing.
> Measured at `1f98e825`, 2026-11-07. Code was read with `git show HEAD:`,
> since the working tree's `lib/` holds an uncommitted build. No probe was run.

## 1. The obligation

- **The row:** every arrow carries a cost grade, counted steps and peak live
  heap cells, beside the usage semiring; the kernel synthesizes each term's
  cost, and a term whose synthesized cost exceeds the grade written for it is
  refused with a judgment. What the kernel cannot bound is marked unbounded and
  counted as a residue that only falls.
- **The direction it is designed inside:** queue row CI17
  (`.planning/DISPATCH-QUEUE.md:621`), settled with the author 2026-10-03
  after FD-82 and FD-84: cost is an additive count published as a
  monoid-graded effect, in counted units, never seconds; the heap grade is
  peak live cells with release; inference where it reaches, written bounds
  checked, the rest unbounded and counted; a function argument carries its
  cost in its type. Seconds are the per-target timing model in the `.profile`,
  ruled (a) the same day (`:621`, the ⚑).
- **The row's title is behind that direction.** It reads "usage, time and space
  as grades of the kernel semiring" (`docs/arcs/enforcement-arc.md:584`), the
  wording of `docs/decisions/decision-graded-kernel.md:39-47`. CI17 moved time
  and space out of the coeffect product into an effect grade. §5 row 2 carries
  that.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], widened 2026-10-01:
  every class in [[bug-classes]] whose `owner` cell names this arc. Two do:
  *unbounded allocation* (`docs/definitions/bug-classes.md:74`) and *time or
  fuel budget exceeded* (`:76`), both `DESIGNED` with owner `E38`, obligation
  P2.e (`:295`).
- **Goal:** [[goals/enforcement]], condition 1 (the two classes reach
  ENFORCED or say why not) and condition 2 (the refusal is a `Judg`).

## 2. What the tree holds

- **Bank:** [[banks/memory]], shard 8, *space-as-a-grade*
  (`docs/banks/memory.md:196-207`, cross-cut `:268-274`, gradient `:356-360`).
  It describes the grade as a coeffect factor in a product semiring
  `usage × time × space × info-flow` with `cost = ℕ∞`, "DECISION SETTLED, not
  built", reshaping `qadd/qmul/qjoin/qfits` while leaving the judgment seams
  untouched. That is the pre-CI17 shape and the bank is stale against it
  (§3). Shards 4 and 5 (region and linear disciplines) are the reclamation
  homes this grade reads.

| what exists | where | rung | reached by |
|---|---|---|---|
| the usage semiring, `Qty` with `qadd`, `qmul`, `qjoin`, `qfits` and the usage vectors | `lib/typing/qtt.chiral:14-78`; its header names itself the seat E38 replaces (`:7-10`) | ENFORCED for `r-usage` (`docs/definitions/status-ledger.md:198`) | every compile, through the kernel |
| the kernel's result types, a type and a usage vector, nothing for cost | `TcR` and `CkR` at `lib/typing/kernel.chiral:427-428`; 34 lines construct `tc-ok` and 22 `ck-ok` in the kernel (grep counts) | IMPLEMENTED | every compile |
| the Pi's seat, a one-field record over the row, kept a record so `N56` and `N30` can add a seat | `Seat` at `lib/surface/syntax.chiral:14`, `t-pi` at `:25`; `VSeat` at `lib/typing/kernel.chiral:39`; the reason at `docs/arcs/parts/enforcement-N25.md:544` | built with `E39` | every Pi |
| the effect row, a set semilattice over entries whose algebra never reads a label | `lib/typing/effect-row.chiral:3-14`, `:57-80`; `E39` built 2026-11-07 (`docs/elements/ledger.md:116`) | built, Phase 58 | every Pi; the call rule checks callee row against the ambient (`kernel.chiral:590-596`) |
| the E39 SPEC's non-goal leaving the grade seat to this row | `docs/elements/specs/E39-effect-row-SPEC.md:52-55` | n-a | n-a |
| refinement over `I64`, constant part sound and complete, no arithmetic between variables | `lib/typing/refine.chiral`; `docs/definitions/status-ledger.md:224` | IMPLEMENTED | the kernel's `v-refine` |
| the termination classifier: structural descent and numeric measures, no sizes on types | `lib/typing/totality.chiral:1-20` (`E11`, `checker-core/CK12` built); sized types `CK29` (`E47`) open; the flip `CK22` open | IMPLEMENTED, classifying | `compile-front`'s gate |
| the reference evaluator is call by value: a `let` right side and an argument are evaluated once, before the body | `lib/evidence/interp.chiral:82-86` | SEEDED (zero importers) | nothing |
| the arena: 8-byte-aligned cells `[tag][field0]…`, a constructor of `k` fields bumps `8 · (1 + k)` bytes | `lib/lowering/x64/mach.chiral:411`, `:489`, `:501` | built | every allocation |
| the arena cursor read out, total bytes ever allocated | `heap-allocated` at `lib/ports/process.port:36`; `mach.chiral:565` | built | used as an instrument by E200's measurement (`docs/definitions/status-ledger.md:201`) |
| reclamation: the seal is typing only; the scope reset is specced; reuse designed | `memory-discipline/M9` `E258` built; `M2` `E82` specced and audited, its reset zeroing every byte the block allocated (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:22-30`); `M3` `E83` designed | built / specced / designed | nothing frees at HEAD |
| the profile's size-bound consumer | `memory-discipline/M5` (`E85`, designed), "an optional static size bound from `E38`" (`docs/elements/catalog.md:335`) | designed | n-a |
| the census rule for a falling residue | `docs/decisions/decision-census-gates.md` (every site fixed or listed with reason and owning row; the gate blocks on unlisted and stale) | settled | the census gates |

**The two prerequisites CI17 names, at HEAD.**

- *Integer overflow refused:* rung `none`. `docs/definitions/bug-classes.md:86`
  reads overflow wraps silently and `/` is declared bare; owner
  `enforcement/N31`, `open`, `unminted` (`docs/arcs/enforcement-arc.md:585`).
  The linear arithmetic bound a potential needs (`v < n + 1`) is `E41`'s
  (`docs/arcs/checker-core-arc.md:135`), not built.
- *PRB-101:* `OPEN` at HEAD (`records/lenses/problems.md:1422`), owner
  `checker-core/CK20`. `CK20` is now `E260`, specced and audited (`1119c547`).
  The working tree carries an uncommitted rescope giving the no-closure half to
  `checker-core/CK35`, `designed`, `unminted`.

**Prior art, read from the tree's pinned rows; no new search was run.**
FD-82 (`records/findings.md:3348`): compilers bound cost only in counted
units and only for restricted code, and seconds come from a second analysis
with a validated timing model. FD-84 (`:3400`): every RAML gap FD-82 names has
a published type-system fix at a stated price; cost is published as an effect
graded by a monoid, usage as a coeffect over a semiring (§5); integer
potentials need a decidable logic and refused overflow (§7); closures carry
cost on the arrow, quantity 1 letting them hold potential (§2). FD-90
(`:3520`), which is CI18's run: the high-water mark is the bound AARA proves
whenever resources return (RAML's watermark, `PCRAML:401`), freeing is a
destructive match, soundness rests on affine use, a region size refused when
overfull is published twice with written sizes, and every space-bound system
pinned is first-order. FD-145 (`:4708`): a phase reset delivers in-phase
allocation plus survivors. **CI18 is a precondition of the release half only,
and it has landed as FD-90 with eleven pins.** It is no precondition of the
first build in §5, which releases nothing. Sources still unreached and named
as such in those rows: Atkey's QTT paper and Jost et al. POPL 2010 (FD-84
evidence), Madiot and Pottier POPL 2022 and the ISMM 2008 peak predictor
(FD-90, not reached). None bears on the first build.

## 3. The delta

Nothing in the tree counts a cost. What is missing:

1. **A cost carrier and its algebra.** Steps in `ℕ∞` under `+` with `max` at a
   branch; heap as the watermark pair (peak, residual) in `ℕ∞` composing
   `(p₁, r₁) ; (p₂, r₂) = (max(p₁, r₁ + p₂), r₁ + r₂)`, the form RAML proves
   (FD-90 §2). No module holds it.
2. **A cost seat on the Pi.** `Seat` holds the row alone
   (`syntax.chiral:14`).
3. **Synthesis in the kernel.** `TcR` and `CkR` carry no cost, so no rule can
   add a call's cost to its arguments'.
4. **The refusal.** No `Judg` arm for a cost over its grade.
5. **The residue.** No census of defs the kernel cannot bound.
6. **A falsifier tying the heap count to emitted code.** The kernel counts
   source forms; the lowering adds closure records and boxing the source does
   not show, the gap FD-90 §6 (vi) names.
7. **Drift to fix after this design passes, outside this row:** the bank shard
   8 text, the `qtt.chiral:7-10` header, `E38`'s catalog title "Graded cost /
   coeffect semiring" and ledger module `coeffect`, and the row's own title all
   describe the coeffect shape. CI17 also names `memory-discipline/M10` for
   zeroing freed secrets; `M10` at HEAD is the fresh-cell zero contract
   (`E255`, built), and the zeroing on release is `E82`'s reset.

Out of the first build, each because its prerequisite is unbuilt (§5): bounds
over sizes (`CK29`), integer loops paid from refinement potential (`N31`,
`E41`), release rules (`E82`, `E83`, with linearity sound under `E260` and
`CK35`), potential captured in closures, and seconds.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: cost as an entry kind in the effect row
- **Form:** `EKind` gains a cost arm and an entry carries a count, so a row
  reads `(row put (cost 40 6))`.
- **Costs:** no new seat.
- **Forbids:** a sound sum. The row's join is set union
  (`effect-row.chiral:48-55`, `:64`) and its algebra never reads a label
  (`:7-9`), so two calls of cost 3 join to one entry of 3. Making it add
  breaks the label-blind invariant and gives one algebra two meanings. The
  call rule compares each callee row with the ambient (`kernel.chiral:590-596`)
  and never sums. Rejected.

### Shape B: a cost seat beside the row, synthesized by the kernel
- **Form:** `Seat` becomes `(seat (row Term) (cost Term))` and `VSeat` gains a
  `Clos` for it, scoped like the row so a later size-indexed bound can name
  the binder. A leaf `lib/typing/cost.chiral`, built on the swappable-seat
  pattern of `qtt.chiral` and `effect-row.chiral`, holds the carrier, `seq`,
  `join`, `le` and saturating addition. `TcR` and `CkR` carry a synthesized
  cost beside `use`. A written cost is checked at the lambda; an unwritten one
  is top in a type, and a global reference takes its inferred cost.
- **Costs:** the kernel's judgment seams change: the 56 result constructions
  above, the four `v-pi` arms of eval, conv, quote and subtype
  (`kernel.chiral:715`, `:777`, `:865`, `:916`), 17 `(seat ` sites in five
  files. The bank's claim that the seams stay untouched does not survive the
  move to an effect.
- **Forbids:** nothing CI17 asks for. It keeps `Qty` and the row algebra
  whole.

### Shape C: time and space as factors of the coeffect product
- **Form:** point 1 as written (`decision-graded-kernel.md:39-47`), the factor
  table of `docs/decisions/decision-grade-factors.md:74-75`: `Qty` becomes a
  product, cost per binder in the usage vector.
- **Costs:** the vector algebra stays, only the carrier widens.
- **Forbids:** the cost of a closed term, which has no binder to grade. And it
  is wrong for this evaluation order: a coeffect scales under substitution
  (`decision-graded-kernel.md:41`), while under call by value a `let` right
  side runs once however often its variable is used (`interp.chiral:82-83`).
  The watermark pair is no semiring under scaling. FD-84 §5 places cost with
  effects. Superseded by CI17.

### Shape D: a cost analysis outside the kernel over checked Core
- **Form:** a separate walk after acceptance, as `totality-check` runs.
- **Costs:** no kernel edit.
- **Forbids:** a cost in a type, so a function argument cannot carry one, which
  CI17 requires. `t-lam` carries no annotation (`syntax.chiral:26`), so the
  walk would re-infer every local arrow, a second kernel. The decision chose
  cost in the kernel over this option (`decision-graded-kernel.md:29-34`).
  Rejected.

## 5. The call

- **Chosen:** Shape B. It is the one shape that adds under sequencing, puts the
  cost in the type, and leaves both built algebras whole.

**The rules of the first build.** Steps count one per application, one per
case scrutiny and one per primitive operation, on the kernel's `Term`.
Heap counts arena words, `1 + k` for a constructor of `k` fields
(`mach.chiral:489`), the closure record for a lambda by its captured run-time
variables, and an extern's allocation from its cost entry. Rules: a variable,
literal or type costs nothing; `let` costs its right side plus its body, once;
an application costs its arguments, one step, and the callee's cost read from
its `VSeat`; a case costs its scrutinee, one step and the `join` of its arms;
an extern costs its table entry, or top where it has none; a call into the
def's own recursion group costs top. A constant refinement bound on a size
argument (`v < K`) bounds an allocation through the refinement logic's sound
and complete constant part. Release rules are absent, so peak equals residual
everywhere, which is exact while nothing frees and an over-approximation once
`E82` lands; the pair is carried so each release rule adds without changing
the form.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where cost sits: row entry, own seat, coeffect factor, outside pass | RESOLVED: Shape B | CI17 (`.planning/DISPATCH-QUEUE.md:621`); cost in the kernel (`decision-graded-kernel.md:29`); the row's label-blind algebra (`effect-row.chiral:7-9`); call by value (`interp.chiral:82-86`) |
| 2 | Recording that time and space leave the frozen six-factor product, and the Pi's seat count | DEFERRED(`enforcement/N56`) | The author ruled at `records/author-calls.md:603` that a new decision settles the grade signature and replaces the freeze; that note does not exist, `GS1`'s research has no `FD` row, and the roster orders `N56` ahead of this row (`docs/arcs/enforcement-arc.md:610`). The content is fixed by CI17; the note records it. `design-to-spec` on `E38` cites the note for the seat, so it runs after `N56` lands |
| 3 | The step unit | RESOLVED: one per application, case scrutiny and primitive operation, on the kernel's `Term` | Counted where cost lives, in the kernel (`decision-graded-kernel.md:29`); the lowering's expansion is what the timing model calibrates (CI17's ruled (a)) |
| 4 | The heap unit and form | RESOLVED: the arena word, carried as the watermark pair | The cell layout (`mach.chiral:411`, `:489`); CI17's heap ruling, peak live cells with release; the watermark composition RAML proves (FD-90 §2) |
| 5 | An unwritten cost | RESOLVED: top in a type; a global reference takes its inferred cost | CI17 "inference where it reaches"; every existing type keeps its meaning, so no program changes verdict until it writes a bound |
| 6 | Recursion, an unknown arrow, an unlisted extern | RESOLVED: top, each def with a top component listed in a residue file | `docs/decisions/decision-census-gates.md`: each entry names `file:line`, its reason class and owner `enforcement/N30` |
| 7 | Whether the canonical profile refuses an unbounded def that is not marked | NEEDS-AUTHOR | Two settled texts pull apart: the canonical profile is the most hardened (`docs/decisions/decision-ceremony.md:64`) and the same shape ruled for totality (`records/author-calls.md:654` part 1), against `PRINCIPLES.md:137-142`, where an opt-out marked on most safe code stops being a signal and the sacrifice is "a decision owed". With constant bounds alone every recursive def is unbounded |
| 8 | How a bound is written on an arrow | NEEDS-AUTHOR | The row's spelling was the author's (`records/author-calls.md:538`, a leading `(row …)` item); no ruling covers a cost item, and that ruling's subject is the row |
| 9 | Release: the scope reset, in-place reuse, and zeroing charged to steps | DEFERRED(`E82`, `E83`) | Later stages of `E38`, each when its element is built. Reuse is sound only when linearity is: `E260` (`checker-core/CK20`) and `checker-core/CK35` |
| 10 | Integer loops paid from refinement potential | DEFERRED(`enforcement/N31`, `E41`) | FD-84 §7: a potential over a wrapping value is unsound, and the bound needs linear arithmetic |
| 11 | Bounds over sizes | DEFERRED(`E47`, `checker-core/CK29`) | CI17: sizes come from the termination work, the two structures kept apart (FD-84 §4) |
| 12 | The extern cost table's home | DEFERRED(`E262`, `enforcement/N70`) | One table of every compiler-known extern's type; its cost column joins it once built. Until then the first build holds entries for the operators it bounds, and every other extern is top |
| 13 | A profile's peak budget for `main` (the 4 KB floor, `records/author-calls.md:628`) | DEFERRED(`E85`, `memory-discipline/M5`) | The consumer `docs/elements/catalog.md:335` names |
| 14 | Seconds | owed row, not opened | CI17's ruled (a), a per-target timing model in the `.profile` with a gate. No roster row holds it, and this run writes one file. Not part of the first build |
| 15 | Stack depth as a third count | out of scope | `docs/definitions/bug-classes.md:57` puts depth beside this grade, owned by `substrate-floor/SU17` and `SU18` |

**The two NEEDS-AUTHOR questions, plainly.**

- *Q7.* With only constant bounds in the first build, almost every recursive
  function in the tree is unbounded. Should the canonical profile refuse such a
  function at compile unless it is marked unbounded from day one, or should the
  first build list them in a census the gate holds, with the compile-time
  refusal landing when size bounds make the mark rare? Recommended: the
  census now, and the refusal together with `CK22`'s totality flip, since both
  catch the same functions and one mark can serve both.
- *Q8.* How is a cost bound written? Recommended: a leading `(cost S H)` item
  after any `(row …)` item, bounding the saturated call, `_` for an unbounded
  part, as in `(-> (cost 40 6) I64 I64)`.

## 6. The mint packet

- **Elements:** one, `E38`, already minted. The carrier, the seat, the
  synthesis and the refusal constrain each other, and each later stage (§5
  rows 9 to 11) adds rules to the same judgment, so it is one element built in
  stages. Nothing is minted.
- **The first build, complete in itself:** `lib/typing/cost.chiral` with its
  laws; the cost seat on `t-pi` and `v-pi`, erased; synthesis in `TcR` and
  `CkR` under the rules of §5; the check at the lambda with a `jg-cost-exceeds`
  arm in `lib/typing/diag.chiral` naming the part and both numbers; inferred
  costs for global references; the residue file under
  `decision-census-gates`; a gate phase with one refusal and one admit per
  rule (a written bound one below the synthesized cost refused, at it
  admitted), a heap falsifier running fixtures and holding the
  `heap-allocated` delta at or below the bound times 8 B, run mutants on each
  rule, and BUILD RULE `C1 == C2` with a byte-identical blob, since the seat
  erases. It needs neither prerequisite: it holds no potential over program
  integers and releases nothing.
- **Band:** none drawn. `E38` predates the arc's block `E184-E189`.
- **Catalog row, amended:**
  `| E38 | **The cost grade on the Pi**: counted steps and peak live heap words as a monoid-graded effect beside the usage semiring, synthesized by the kernel and checked against a written bound; first build constant bounds, release, integer potential and sizes as later stages | DESIGNED; edges 2,3 | AARA (Hofmann and Jost; RAML), graded monads (Granule) (`PAPER`) | SH |`
- **Ledger row, amended:**
  `| E38 | cost | design | The cost grade on the Pi, first build: carrier and watermark algebra, the seat, synthesis, refusal, inferred costs, residue census. Check: a gate phase with a refusal and an admit per rule, the heap bound held against `heap-allocated`, mutants run on each rule, a byte-identical blob | FD-82, FD-84, FD-90 | SH |`
- **Size:** about 10 files and 550 lines, the residue file aside. Basis: `E39`
  reached the same seat sites at about 14 files and 420 lines
  (`docs/arcs/parts/enforcement-N25.md` §6); 34 `tc-ok` and 22 `ck-ok` lines in
  the kernel at one field each; 17 `(seat ` sites in five files; a leaf near
  the 78 and 82 lines of `qtt.chiral` and `effect-row.chiral`; a gate near
  150. The residue's size is unmeasured.
- **Related:** [[arcs/enforcement-arc]] `N56`, `N31`, `N33`, `N70`;
  [[arcs/memory-discipline-arc]] `M2`, `M3`, `M5`; [[arcs/checker-core-arc]]
  `CK20`, `CK22`, `CK29`, `CK35`; consumers CI20 (`.planning/DISPATCH-QUEUE.md:628`,
  inline below the boundary's cost) and CI22 (`:630`, memoize where
  recomputation costs more); CI21 (`:629`), which bounds each long-lived
  region by this grade once release lands; [[records/findings]] FD-82, FD-84,
  FD-90, FD-145.
