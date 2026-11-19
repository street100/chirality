---
row: enforcement/N56
arc: enforcement
title: the grade signature decision, its law checker, the refinement rule from {0, 1, ω} with its proof obligations, and the witness rule
kind: law
origin: new
req: 1
status: blocked
updated: 2026-11-19
---

# enforcement/N56: the grade signature

> One roster row worked up, produced by the `element-design` run, queue row
> `GS2`. Measured at `c622aedc`, 2026-11-19. Every `lib/` file cited here is
> clean against HEAD in the working tree; `bin/chirality-bin` is not (another
> lane's uncommitted build), and the two kernel-side probes below ran against
> the working-tree binary. The roster row's `state` was left at `open`: the
> dispatch allowed this one file, so `pack.py --start` was not run and the arc
> file is untouched. The move to `designed` is the orchestrator's.
>
> ⚑ *2026-11-19, DESIGN audit at `c33b7022`: citations re-taken, measurements
> 2 and 3 recomputed by an independent script, fixes noted in place. Status
> stays `blocked` on `records/author-calls.md:799` to `:801`; with those
> answered the design is ready to mint. Tier residue: this human-tier file
> cites `.planning/` (`DISPATCH-QUEUE.md`, `CAPABILITY-USER-MODEL.md`,
> `SEMIRING-MODELS-DISCUSSION.md`) where no human-tier text carries the fact.
> The decision note must state inline what it takes from them: the witness
> table (`CAPABILITY-USER-MODEL.md:180-188`), the five bound items
> (`:272-282`), and the author's direction that the semiring itself is
> verified (`:496-498`), which no `records/author-calls.md` row records yet.*

## 1. The obligation

- **The row:** one decision that settles four things and replaces two texts.
  The author ruled at `records/author-calls.md:603`, option (a), supersede: a
  new decision settles the grade signature, the law checker, the lax
  refinement map from `{0, 1, ω}` into richer carriers, and M3's witness rule,
  carrying the six factors of G3 as its built-in algebras. It replaces
  `docs/decisions/decision-grade-factors.md` and the freeze in
  `docs/decisions/decision-graded-kernel.md` point 1 (`:44-46`, widened at
  `:119-125`), and moves the seat count of
  `docs/decisions/decision-effect-facets.md:77-86` and the staging edge of
  `docs/decisions/decision-reflective-floor.md` with it.
- **What it must also carry, by later rulings:** `:607` (no origin's mint
  stands on that origin's word alone, and this decision carries those words),
  `:614` (a user is a typed verifier beside possession and holds nothing),
  `:615` (semirings only; partial structures handled outside, each by its own
  construct), `:616` (the rung is a grade, a chain, composition takes the
  weaker), `:618` (tag every answer, sign what travels), `:620` (a capability
  names no holder), `:735` (one user model, a manifest view, tags), and the
  two senses of *factor* (queue row `DU3`, `.planning/DISPATCH-QUEUE.md:497`;
  `docs/decisions/decision-ceremony.md:99-107`).
- **What it owes named consumers:** `enforcement/N30` defers its seat-count
  question here (`docs/arcs/parts/enforcement-N30.md:212`); `enforcement/N25`
  §8 question 1 lists the statements this decision owes the row
  (`docs/arcs/parts/enforcement-N25.md:510-530`, the edge at `:599`);
  `enforcement/N87`, `N88` and `N89` name `N56` as their blocking condition
  (`docs/arcs/enforcement-arc.md:1694-1696`); `docs/decisions/decision-capability-model.md:65-66`
  says the grade semiring carries the grant; PRB-232 names this row its owner
  (`records/lenses/problems.md:3050-3057`).
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], widened 2026-10-01 to
  every class in [[bug-classes]] whose `owner` cell names this arc. The row
  itself enforces nothing; every grade-carried class (`N30`'s two cost
  classes, `N87`'s process rights, `N88`'s disagreement classes) is checked
  against the signature this row fixes.
- **Goal:** [[goals/enforcement]], condition 1.

## 2. What the tree holds

### The bank

**No bank holds the grade signature as a concept.** `docs/banks/INDEX.md`
lists twenty-two banks and none is "grade" or "semiring". The concept is
refracted across shards in four of them, each measured:

| shard | what it holds | where |
|---|---|---|
| erasure A, quantity erasure | a `q=0` binder has no run-time presence; `qmul`'s zero arm annihilates | `docs/banks/erasure.md:78` |
| erasure B, erased-position purity | `seat-at` sends a `q=0` position to the empty row | `docs/banks/erasure.md:79`; `lib/typing/kernel.chiral:635` |
| capability A and C | the authority is a linear port; attenuation is subtyping and refinement | `docs/banks/capability.md:120`, `:181-186` |
| capability H | reflection without authority, an erased witness | `docs/banks/capability.md:279-284` |
| memory 8 | space as a grade, filed `REFACTOR` under `E38` | `docs/banks/memory.md:196-201`, `:266-273` |

A bank is owed (`docs/banks/INDEX.md` §The schema). This run writes one file,
so the bank is named here and not built; the census below stands in for its
§2 until it is.

### The two texts being replaced

- **The six factors.** `docs/decisions/decision-grade-factors.md:71-78`: usage
  `{0, 1, ω}`, time and space over the naturals with `∞`, information flow
  `{L, H}`, authority as sets of capabilities (`⊇` order, `∪` as `+`, `∩` as
  `·`, `∅` as `0`), availability `{S, D}`. The product is pointwise (`:67-69`),
  and the note reads "a product of semirings is a semiring, so the product's
  laws are each factor's laws" (`:68-69`). Parts 1 to 6 are the ruling of
  `records/author-calls.md:544` (`:53-60`). `(0, S)`, a compile-time value
  erased from run time, is named as meaningful (`:105-108`).
- **The freeze.** `docs/decisions/decision-graded-kernel.md:39-49`: one product
  semiring, the kernel parametric over its grade set, the width frozen. The
  2026-10-01 amendment widens to six and keeps the freeze (`:119-125`).
- **The Pi's carrier.** `docs/decisions/decision-effect-facets.md:77-86` states
  the target `(q, row, grades⟨usage×time×space×info-flow⟩, totality-mark, dom,
  cod)` with the seat count frozen.
- **Already moved off the six.** `enforcement/N30` chose Shape B
  (`docs/arcs/parts/enforcement-N30.md:190-191`, the shape at `:151`): time and
  space leave the coeffect product and ride an effect-side cost grade, a monoid
  in counted units, per CI17 (`:211`). That row records the move as owed to
  this note (`:212`).
- **EN-42's reading.** `records/enforcement-arc.md:473-477`: the six stand as
  content; the frozen width, the closed usage carrier and the third layer
  reopen; the first refinement map is lax; share is partial; principal has no
  counterpart; which factors are security grades is unstated.

### The kernel's quantity handling, live

| what | where | measured |
|---|---|---|
| the grade set | `(data Qty () (q0) (q1) (qw))` | `lib/typing/qtt.chiral:14` |
| the four tables | `qadd` `:17-22`, `qmul` `:24-29`, `qjoin` `:32-37`, `qfits` `:40-45` | total, coverage-checked |
| the vector algebra | `uzero`, `uadd`, `uscale`, `ujoin` | `lib/typing/qtt.chiral:50-78`; `uadd`, `uscale` and `ujoin` read only the tables, `uzero` builds `(q0)` itself (`:53`) |
| "the swappable seat" | the comment names the E38 enrichment at frozen width | `lib/typing/qtt.chiral:7-10`; queue row `MO7` lists it as behind (`.planning/DISPATCH-QUEUE.md:999`) |
| the Pi | `t-pi (q Qty) (s Seat) (dom Term) (cod Term) (m Qty)` | `lib/surface/syntax.chiral:25`; `v-pi` at `lib/typing/kernel.chiral:27` |
| the effect seat | a one-field record over the row, kept a record so `N56` and `N30` can add a field | `lib/surface/syntax.chiral:14`; `VSeat` at `lib/typing/kernel.chiral:39`; the reason at `docs/arcs/parts/enforcement-N25.md:544` |
| `E260`'s mark | `m` is the arrow's own multiplicity; `is-linear` answers true at `m = q1` | `lib/typing/kernel.chiral:348`; `lam-capture` at `:723-731` |
| quantities compared | by equality in `conv` and in `subtype` | `lib/typing/kernel.chiral:848-849`, `:1038-1039` |
| a second quantity type | `(data Qtt () (q0) (q1) (qw))` | `lib/typing/effects.chiral:32`; no compiler importer (`docs/elements/ledger.md:113`) |

**The seat is not sealed.** Measured by grep for `(q0)`, `(q1)` and `(qw)`:
`lib/typing/kernel.chiral` reads the constructors on 17 lines (`:348`, `:380`,
`:387`, `:635`, `:640-642`, `:653`, `:662`, `:716`, `:727`, `:1175`, `:1202`,
`:1372`, `:1536`, `:1574-1575`), and nine more `lib/` files on 48 lines:
`typing/diag.chiral` 22, `module/loader.chiral` 17, `surface/pretty.chiral` 2,
`lowering/upper/specialize-singleton.chiral` 2, and one each in
`typing/effects.chiral`, `lowering/compile-front.chiral`,
`lowering/upper/closconv-driver.chiral`, `lowering/tal/erase.chiral` and
`lowering/tal/bytes.chiral`. The kernel reads four facts off the constructors:
"is zero" (erasure: `:387`, `:635`, `:1175`, `:1202`, `:1574-1575`), "is one"
(linearity: `:348`, `:380`, `:727`), equality (`:637-642`), and the surface
spelling (`i->qty`, `:1372`: `0`, `1`, and any other integer to `ω`). `:1175`
builds a zero binding (`ctx-bind (q0)` in `infer-pi2`) and reads nothing. The
vector algebra is parametric but for `uzero`'s zero.
⚑ *2026-11-19 audit: "reads only the four tables", `:1175` listed as a zero read
and the spelling "`0`, `1`, `2`" corrected against the lines; the 17 and 48
counts re-measured and hold (`qtt.chiral` itself holds 14).*

### The effect side, live

`E39`'s first build is the set algebra the row is: `(top, ents, vars)`,
`row-le` and `row-lub` over a passed equality, label-blind
(`lib/typing/effect-row.chiral:1-15`, `:57`, `:64`), one kind
`(data EKind () (ek-region))` (`:20`) and one label, `st` (`:26`). The profile
layer already narrows by intersection: `pm-isect` and `ports-manifest`
(`lib/lowering/compile-front.chiral:423-440`, *"A profile is an ATTENUATION of
that closed set, never a grant"*).

### The staging floor

`lib/typing/reflect-floor.chiral:1-16` (the header) and the code: `SigB`
(`:27`), `Frozen` (`:29`) and one linear `freeze` (`:42`), seeded at the type level; `E45` is `design`
(`docs/elements/ledger.md:239`). Nothing stages an algebra today.

### Measured in this run

**1. The law kit over the live seat.** A probe imports `typing/qtt` and checks,
exhaustively over `Qty`, the semiring laws (associativity and commutativity of
`qadd`, associativity of `qmul`, both distributivities, `q0` the unit of
`qadd` and annihilator of `qmul`, `q1` the unit of `qmul`), positivity,
zero-product, the `qfits` order (reflexive, antisymmetric), `qadd` and `qmul`
monotone in it on both sides, and `qjoin` commutative and an upper bound: 261
checks (18 unary, 54 binary, 189 ternary). `tools/contain/contain.sh -- bin/chirality run`
exits **100, zero failures**, peak 21 MB. A mutant copy that sets `1 · ω = 0`
in the zero-product check exits **101**, one failure, at `(q1, qw)`. The probe
is 60 lines; its text is in the session scratchpad
(`n56-qtt-laws.prog`, `n56-qtt-laws-mutant.prog`) and untracked.

**2. A product does not keep zero-product.** Over usage `{0, 1, ω}` × secrecy
`{L, H}` × availability `{S, D}`, each in the table's shape
(`docs/decisions/decision-grade-factors.md:73`, `:76`, `:78`), a script finds
on the 12-element product **22 zero-product failures**, 0 positivity failures,
and **0 failures of zero-product read on the usage projection**. First
counterexample: `(0, L, S) · (1, H, D) = (0, H, D)`, the product's zero, with
neither factor zero. So the note's "the product's laws are each factor's laws"
(`:68-69`) holds of the semiring laws and positivity, and fails for the law
Atkey adds for substitution (GSATKEYQTT:213-216, used at the 0-fragment
premise, GSATKEYQTT:331-335). FD-216 measured each family alone and did not
measure the product.
⚑ *2026-11-19 audit, recomputed by an independent script over the operations
of `decision-grade-factors.md:73`, `:76`, `:78` (secrecy and availability each
meet as `+`, join as `·`, `0` the top point): 22 holds as **ordered** pairs of
the 144 (11 unordered), positivity 0, zero-product on the usage projection 0,
and each factor alone 0. The failure needs only two factors with a non-unit
zero: usage × secrecy fails at 4 of 36 ordered pairs, usage × availability at
4 of 36, secrecy × availability at 2 of 16. So it is not availability's doing,
and it would return for any second axis Shape B admits; the usage projection
is what holds, as §5 row 3 requires.*

**3. The coarsening is strict.** Let `h` send `[0,0] ↦ 0`, `[1,1] ↦ 1`, and every
other interval to `ω`, and `e` be FD-216's map (`0 ↦ [0,0]`, `1 ↦ [1,1]`,
`ω ↦ [0,∞]`). Over the 14 intervals with bounds in `{0, 1, 2, 3, ∞}`, 196
pairs: `h` preserves interval `+`, `·` and hull exactly (0 failures), is
monotone from inclusion into `qfits`, `h ∘ e` is the identity, and
`x ⊑ e(h(x))` for all 14. With both maps monotone this is a Galois insertion,
`h(x) ≤ q ⟺ x ⊑ e(q)`, and `e`'s laxity (FD-216 §1: strict on `·`, lax on `+`
and join) follows from it.
⚑ *2026-11-19 audit, recomputed: 14 intervals, 196 pairs, `h` preserves `+`,
`·` and hull with 0 failures, is monotone, `h ∘ e = id`, `x ⊑ e(h(x))` for all
14, and `h(x) ≤ q ⟺ x ⊑ e(q)` at all 42 pairs. What follows from the insertion
with `h` a homomorphism is the lax direction only: `e(a) + e(b) ⊑ e(h(e(a) +
e(b))) = e(a + b)`, and likewise for join. Strictness on `·` does not follow; it
is a separate fact of this pair, measured: `e` is strict on `·` at all nine
pairs, and not strict on `+` at `(1, 1)`, `(1, ω)`, `(ω, 1)` (`e(1) + e(ω) =
[1, ∞]`) nor on join at `(0, 1)`, `(1, 0)`. The checker of §5 item 3 has to
check strictness where P1 leans on it, since the insertion does not give it.* Script in the session scratchpad
(`n56-coarsen.py`), untracked.

### Prior art

⚑ *2026-11-19 audit: three rows corrected against their pins. Pointwise
products are FD-65 §4 and §6, not §1; the morphism claim is FD-216's "the
only one found", and RNGRANULE:610 is `flatten`'s homomorphism; "the effect
side in every source read" overstated FD-218, since Granule's `cap` is a set
coeffect and Pony's authority is nominal. FD-217, uncited before, added.*

| fork | published answer | pin |
|---|---|---|
| the signature | a semiring, positive and zero-product, for substitution | FD-216 §0; GSATKEYQTT:213-217, :331-335 |
| a product of grades | Granule builds products pointwise; Abel and Bernardy publish the product as aspects "checked, but separately", or a finer ringoid of multisets | FD-65 §4 and §6 (`records/findings.md:2156`, `:2170`; AUGIFCSEC:664-666); GSABELBERN:511-516 |
| zero-product in a product | **not found.** A grep of `GSABELBERN` for "positiv" and "zero divisor" finds no such law in its ringoid (only `:301`, `:320`, on reals); Atkey states it for one semiring | this run |
| the refinement map | the only morphism of grade algebras FD-216 found is strict and monotone, with a translation of derivations; Granule's `flatten` is a homomorphism of the resource operations, merging nested modalities, not a map between two algebras | GSGRASS:358-364, :377-383; RNGRANULE:610 |
| a lax map with conservativity | **not found**; FD-216's searches returned none | FD-216 evidence |
| the Galois-insertion reading | standard abstract interpretation (Cousot and Cousot 1977) | **unpinned, owed** a `research` pin if the note leans on the name |
| authority as a grade | privilege sets ride row types or the caller's capability set in Hack and the typed Java work; Granule carries authority as a set coeffect, which FD-65 §5 reads as playing the row's part; Pony carries it as nominal types | FD-218 §1, §7 (SACPSS:122-123, AUGHACKINTRO:56); FD-65 §1, §5 (AUGGRPRIM:781) |
| an effect as a definition, its kind from a closed compiler-held set | the effect side's kinds and what removing a built-in costs | FD-217 §2 to §4 |
| fractions | a second modality beside the semiring, `p + q ≤ 1` a side condition | FD-216 §3 (GSFRACUNIQ:431-466) |
| a static grade checked again at run time | casts, locks and caveats beside the types; none keyed to one shared algebra | FD-216 §7; FD-65 §3, §7 |
| capabilities as types, the second judgment | pinned | FD-221; `docs/decisions/decision-capability-model.md:126-149` |

## 3. The delta

Subtracting §2, five things are missing, and none of them is code that exists
under another name.

1. **The note itself.** No decision carries the signature; the six factors,
   the freeze and the seat count stand in three settled texts that the author
   ruled superseded (`records/author-calls.md:603`).
2. **The signature's shape against what was measured.** Three facts the
   superseded note does not account for: authority as a grade fails
   zero-product and duplicates the row (PRB-232, FD-218 §7,
   `docs/decisions/decision-grade-factors.md:155-159`); the product of the
   factors fails zero-product though each factor holds it (§2 measurement 2);
   time and space have left the product (`N30` Shape B).
3. **The law checker.** Nothing checks a grade algebra. The seat is a single
   hard-coded instance whose constructors the kernel reads on 17 lines and
   nine other files read on 48 (§2). The kit runs in 60 lines over the live
   tables and its mutant fails (§2 measurement 1), so the checker is small; it
   has no home.
4. **The refinement rule and its proof.** FD-216 leaves "a proof that a lax
   monotone map with approximation carries derivations, or a choice of strict
   refinements only" owed (`records/findings.md:6341`). §2 measurement 3 finds
   a third way: stage a strict morphism down and derive the lax map up. The
   proof is still owed, smaller.
5. **The witness rule.** Which axes carry a witness, when a witness is made,
   what it binds, and how agreement is read. EN-42 §3 records the list as
   unstated; the capability model fixes possession and the second judgment
   (`docs/decisions/decision-capability-model.md:21-35`, `:67-103`) and leaves
   the grade's side of the witness here.

## 4. The shapes

The four shapes differ on where each of the six (and the later axes) sits.
All four keep the pointwise product of
`docs/decisions/decision-graded-kernel.md:39-41` for whatever stays on the
coeffect side, and all four keep partial structures outside per
`records/author-calls.md:615`.

### Shape A: one coeffect product holding every axis, extensible

The superseded note made extensible: usage, availability, secrecy, authority
(and time and space, unless `N30`'s move is undone) as factors of one product,
each law-checked, new axes staged into the same product.

- **Costs:** authority is then two accounts of one thing, the binder grade and
  the row the arrow already checks (`docs/decisions/decision-grade-factors.md:155-159`),
  the shape `docs/decisions/decision-effect-facets.md` rejected under P2. It
  undoes `N30`'s Shape B. And it needs zero-product of the whole product,
  which fails at 22 of 144 ordered pairs on three factors (§2 measurement 2).
- **Forbids:** nothing it can keep sound; it has to choose between dropping
  `(0, S)` (`docs/decisions/decision-grade-factors.md:105-108`) and dropping
  the substitution law.

### Shape B: a split signature, coeffect product plus effect algebras, laws per axis

- **The coeffect side.** A pointwise product of named axes. Each axis is a
  record: carrier, `0`, `1`, `+`, `·`, join, a preorder, decidable equality,
  a witness kind or none. Every axis must be a semiring whose operations are
  monotone in its order and whose join is an upper bound. **One axis, usage,
  is distinguished:** it alone must be positive and zero-product, and the
  kernel's erasure and linearity facts read the usage projection. Built-ins:
  usage `{0, 1, ω}`, availability `{S, D}`, secrecy `{L, H}` (a chain first;
  under the projection a non-chain lattice is admissible later).
- **The effect side.** Preordered monoids with a join: the row, which is the
  authority set lattice (`E39`, built; crossing entries `N62`), with the
  compartment view chain `none < view < write` inside it per `:615`; the cost
  grade (`N30`); per-event counts (FD-216 §6); the rung as `(T0..T3, min, T3)`,
  "composition takes the weaker" read literally (`:616`; FD-216 §8 finds `min`
  for both semiring operations fails, of AU0's evidence-tier chain, the rung's
shape; a monoid does not need two).
- **Outside the signature, each by its own construct:** fractions (`:615`),
  origin as a static disjointness index (`:615`), the user's allowance as a
  verifier checked beside possession (`:614`, FD-218 §6), the epoch as a
  run-time index (`.planning/CAPABILITY-USER-MODEL.md:81`).
- **Costs:** two law kits instead of one (semiring, preordered monoid), both
  finite and exhaustive; one proof that erasure read on the usage projection
  keeps substitution admissible (P2, §5).
  ⚑ *2026-11-19 audit: `records/author-calls.md:615` rules "one law kit in
  the trusted checker". Its subject is the semiring signature, and the
  alternative it declined was admitting partial commutative monoids beside the
  semirings, which "needs a second law kit"
  (`.planning/CAPABILITY-USER-MODEL.md:426-427`). The effect-side algebras are
  total and graded on no binder, and the row and cost are already their own
  constructs outside the semiring (`E39`, `N30`), which is where `:615` sends
  what is not a semiring. So the coeffect side keeps the one semiring kit, and
  the preordered-monoid check is the effect constructs' own staging check,
  outside the semiring's trusted kit. If the author reads `:615` as covering
  every algebra the checker stages, D2's effect-side check moves to each
  construct's own gate and nothing else in the design moves.*
- **Forbids:** an axis other than usage deciding run-time presence; a staged
  axis whose carrier is not finite (§5 row 6).

### Shape C: usage alone on the coeffect side

Usage is the only binder grade. Availability, secrecy and the rest become
effect-side grades or erased indices.

- **Costs:** secrecy is a property of a variable, and Granule carries it as a
  coeffect (FD-65 §4, `records/findings.md:2156`; `AUGIFCSEC:682`, lattices as
  semirings; the "for that reason" is this tree's reading); as an effect it labels
  what a computation does and not what a binder holds, so a helper handed a
  secret has nowhere to record it. `(0, S)` and part 6 lose their carrier.
- **Forbids:** per-binder secrecy and availability.

### Shape D: one ringoid combining usage with a second axis

Abel and Bernardy's finer construction: multisets of levels, "one public usage
or three private ones" (GSABELBERN:513-516).

- **Costs:** the carrier is the product of the interactions, so every new axis
  changes the combined algebra and its law check; no axis can be added alone,
  against M1's extensible set.
- **Forbids:** independent extension. It expresses what the pointwise product
  cannot (cross-axis trade-offs), and no row in the tree asks for one.

## 5. The call

- **Chosen: Shape B**, with three questions put to the author. It is the one
  shape that keeps the substitution law (on the axis that needs it), keeps
  `(0, S)`, keeps `N30`'s move and the row as authority's single account, and
  lets an axis join without touching the others.

### The decision note's outline

The note is `docs/decisions/decision-grade-signature.md`. Its sections, each
carrying the dispositions below:

1. **The signature (D0).** The two sides of Shape B, the per-axis law kits,
   the distinguished usage axis, the built-ins, the outside constructs. The
   product is pointwise (`decision-graded-kernel.md:39-41`, which `:603`
   leaves standing). *Axis* names the grade sense of *factor*; *factor* is
   kept for the ceremony sense (`decision-ceremony.md:99-107`).
2. **The law checker (D2).** At staging, before `freeze`
   (`lib/typing/reflect-floor.chiral:6-15`), every staged axis is checked
   exhaustively over its finite carrier by the kit of §2 measurement 1, plus
   transitivity; the usage axis adds positivity and zero-product; an
   effect-side algebra is checked by the preordered-monoid kit. An axis that
   fails does not stage, and the refusal names the law and the witnessing
   tuple. The staged signature's digest is bound into the frozen judgment.
3. **The refinement rule.** A finer instance of an axis stages with a strict
   monotone morphism `h` down to the coarser one and a monotone section `e`
   up; the checker verifies `h` preserves `0`, `1`, `+`, `·` and join, both
   maps are monotone, `h ∘ e = id` and `x ⊑ e(h(x))`. The lax map is `e`, and
   its laxity is a consequence. Two proofs are carried in the note (P1, P2
   below).
   ⚑ *2026-11-19 audit: the insertion gives `e`'s laxity and not its
   strictness (§2 measurement 3's note). P1 leans on `e(0) = 0`, `e(1) = 1`
   and `e` strict on `·`, so the checker verifies those three as well; `h ∘ e
   = id` does not imply them on a general carrier.*
4. **The witness rule (M3).** Below.
5. **What moves:** the supersede and amend lines below, and the statements
   `N25` §8 question 1 asks for.

### The two proof obligations

- **P1, conservativity of a refinement.** Claim: a term the kernel accepts
  under the coarse axis is accepted under the fine one after `e`. Sketch: by
  induction on the judgment, each computed fine usage lies inside `e` of the
  coarse one, since the fine `+`, `·` and join are monotone (law-checked) and
  `e` is lax on `+` and join and strict on `·`, `0`, `1`; the binder audit's
  `qfits(c, d)` gives `e(c) ⊑ e(d)`; `e` is injective, so `conv` and
  `subtype`'s equality on `q` and `m` (`kernel.chiral:848-849`, `:1038-1039`)
  and the "is zero" and "is one" reads are preserved. The converse direction,
  a fine derivation read in the coarse system, is `h`'s translation, the
  shape GSGRASS:383 publishes for its own calculus; that it carries this
  kernel's derivations is part of the proof. Owed in the note, audited with it.
- **P2, erasure on the usage projection.** Claim: with the product failing
  zero-product (§2 measurement 2), substitution stays admissible when the
  0-fragment premise of the application rule (GSATKEYQTT:331-335) reads
  `σ · π_usage = 0` on the usage axis alone. The usage axis is positive and
  zero-product, and the measured product holds zero-product on that
  projection at every pair. The other axes are carried, scaled and summed, and
  decide no run-time presence. Owed in the note, audited with it.

### The witness rule

- **Which axes carry one.** Each axis's record names its witness kind or
  none. Built-ins: usage, on linear types only (a sealed counter or a one-use
  nonce for `1`, `.planning/CAPABILITY-USER-MODEL.md:182`; the seal of
  `lowering-and-emit/LE58` for `0`, FD-216 §7); the row's authority (a token
  tag, the binary's measured identity, `:183`); secrecy (the level in the
  seal's associated data, `:186`); the rung (the verdict names it, `:187`);
  per-event counts over a capability (the epoch counter, FD-216 §6).
  Availability and cost carry none.
- **When one is made.** Where the static grade does not reach, and nowhere
  else: every run-time answer of the capability and user model (`:618`; the
  model's static answers need no tag, `.planning/CAPABILITY-USER-MODEL.md:266`);
  a graded value leaving checked code, to another process, the wire or
  storage; and the unchecked boundary of
  `docs/decisions/decision-capability-model.md:104-108`. Inside checked code
  no per-use check runs (`:21-35`, `:62-64`), and the binary's measured
  identity stands for the static grades
  (`.planning/SEMIRING-MODELS-DISCUSSION.md:128`).
- **What it binds.** The five items of
  `.planning/CAPABILITY-USER-MODEL.md:272-282`, the grade in its axis's
  carrier encoding, and the staged signature's digest, so a witness made under
  another algebra fails (the author's *"semiring itself needs to be fully
  cryptographically verified too"*, `.planning/CAPABILITY-USER-MODEL.md:494-498`).
- **Agreement.** A witnessed grade agrees when it lies at or below the static
  grade in that axis's order, evaluated by the same staged axis. FD-216 §7
  finds no precedent for one algebra read by both halves, so the rule is this
  tree's.
  ⚑ *2026-11-19 audit, against EN-96's revisit of the capability model: the
  staged axis is an input both halves read, and "a shared input passes both"
  (`docs/decisions/decision-capability-model.md:87-90`). The digest catches an
  algebra swapped after staging and the law checker catches a lawless one; a
  lawful algebra that is the wrong one passes both halves and agreement
  cannot see it. The note states this as a limit of agreement.* The four disagreement classes and their engines are `N88`'s
  (`docs/decisions/decision-capability-model.md:76-79`).
- **Grade 0.** No token exists for a usage-0 right; a witness observed on one
  is `N88`'s third class.
- **Tag or signature.** `:618`.

### Dispositions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One semiring or a product | RESOLVED: a pointwise product of named axes | `decision-graded-kernel.md:39-41`, left standing by `:603`, which replaces the freeze only; Shape D forbids independent extension, against M1 |
| 2 | Where authority lives: a coeffect axis (part 1 as ruled) or the effect row | **NEEDS-AUTHOR** (Q1) | Part 1's form is the author's (`:544`); PRB-232, FD-218 §7, the duplicate account against part 3 (`decision-grade-factors.md:155-159`) |
| 3 | The product fails zero-product | RESOLVED: the law is required of the usage axis alone; erasure and linearity read the usage projection; P2 owed in the note | §2 measurement 2; the whole-product alternative drops `(0, S)` (`decision-grade-factors.md:105-108`, part 6 at `:544`) |
| 4 | Usage intervals in phase 1, or `{0, 1, ω}` alone | **NEEDS-AUTHOR** (Q2) | M2 asks for values past `ω` with no date; `N87` is phase 1 (`docs/decisions/decision-capability-model.md:36-42` names `N87`'s rights, `:110-114` places the model in phase 1; the author's direction of 2026-11-19 as `records/author-calls.md:800` records it) |
| 5 | The refinement map and its proof | RESOLVED: stage a strict `h` down with a monotone section `e`, checked as a Galois insertion; P1 in the note | §2 measurement 3; GSGRASS:358-383 for the strict direction; FD-216's owed proof (`records/findings.md:6341`) |
| 6 | Infinite carriers | RESOLVED (FD-217 §2 to §3 for the trusted built-in kinds): a staged axis has a finite carrier; an unbounded interval axis stages as the quotient `{0..N, ∞}` (values past `N` identified with `∞`, a congruence for `+` and `·`), sound by rounding up; built-in effect-side algebras with infinite carriers (the row's sets, `N30`'s counts) are in the trusted base with a finite truncation checked as a gate | FD-216 §1 (variable bounds need a solver, RNGRANULE:453, :1261) and §2 (indexed bounds undecidable, not needed in phase 1); proof-checked infinite extensions are **an owed row, not opened** (this run writes one file) |
| 7 | Fractions for `N87`'s observe against control and the spawn split | **NEEDS-AUTHOR** (Q3) | `:615` keeps them outside "when one is needed"; whether phase 1 needs one is the author's |
| 8 | A principal axis | RESOLVED: none | `:614` (a user is a verifier beside possession), `:620` (no holder enters the check); the powerset fails zero-product (FD-216 §4); the allowance keys off the kind (FD-218). ⚑ *2026-11-19 audit: FD-216 §4 and its summary also offer a principal axis that does stage, a chain or an erased index, for `N87`'s "one named holder". The rulings, not the algebra, exclude it: `:620` keeps holder identity out of the check* |
| 9 | The rung's form | RESOLVED: effect side, `(T0..T3, min, T3)`, subsumption against a requirement | `:616` read as written; FD-216 §8. ⚑ *2026-11-19 audit: forced by two rulings together. `:616` makes the rung a grade whose composition takes the weaker; FD-216 §8 finds `min` for both semiring operations fails the laws; `:615` keeps the semiring to semirings. A grade that is no semiring has the effect side as its one home* |
| 10 | Time and space | RESOLVED: off the product, `N30`'s effect-side cost grade | `docs/arcs/parts/enforcement-N30.md:190-191`, `:212`; CI17 |
| 11 | What a crossing entry names (`N25` §8 Q1) | RESOLVED, conditional on Q1 yes: the capability kind, the definition's name at the kind; the minted instance is possession | FD-218 §1-§2; `docs/decisions/decision-capability-model.md:36-42`; `N62` and `N57` consume it |
| 12 | `top` and A2's `1` (`N25` §8 Q1) | RESOLVED: the effect side has no `·`, so no `1` is claimed; `top` is the row's greatest element in its own order, which excludes regions and variables | `lib/typing/effect-row.chiral:11-14`; `docs/arcs/parts/enforcement-N25.md:524`; `docs/decisions/decision-effect-facets.md:209-210` corrected |
| 13 | The Pi's seats | RESOLVED: three, `q` the coeffect product element, `s` the effect record (row now, cost by `N30`), `m` `E260`'s usage mark; the freeze becomes "the signature frozen at staging" | `lib/surface/syntax.chiral:14`, `:25`; `docs/arcs/parts/enforcement-N25.md:544`; X2 at `.planning/CAPABILITY-USER-MODEL.md` §7 |
| 14 | The root rule | RESOLVED: part 4 stands with `:607`'s words, no origin's mint on its own word | `decision-grade-factors.md:165-174`; `records/author-calls.md:607` |
| 15 | Secrecy's default | DEFERRED(queue `CI3`, `crypto-primitives/K54`) | left open at `decision-grade-factors.md:193-197`; `.planning/DISPATCH-QUEUE.md:686` |
| 16 | Availability's kernel rules | owed row, not opened | part 6 sent the check to `N30` (`decision-grade-factors.md:100-101`), whose Shape B is cost alone; no row holds it |
| 17 | Who records forwarded authority in a witness | DEFERRED(`enforcement/N88`) | EN-96 (iii), `docs/arcs/enforcement-arc.md:1695` |
| 18 | `N87`'s "one named holder" | RESOLVED for the grade: usage `[1,1]` or `1` on the capability value, the right as a kind the spawn component mints; "named holder" is no grade | `:620`; `N87`'s row text is a session's, carried to `N87`'s design. ⚑ *2026-11-19 audit: FD-216 §4 was cited here in support; it reads "one named holder" as usage `1` times a principal chain or erased index, the reading `:620` rules out (row 8)* |

### The three NEEDS-AUTHOR questions, plainly

- **Q1. Where does authority live?** The old decision made "which
  capabilities a term needs" one of the six grade axes, combined by union and
  narrowed by intersection. Two distinct single capabilities then multiply to
  the empty set, which the kernel would read as "unused" (PRB-232), and the
  same fact is already checked by the effect row at every arrow (part 3 of
  that ruling). Should authority be the effect row's set of capability kinds,
  with narrowing done on the bound (the profile already intersects, and a
  user's allowance is checked beside it), and no longer a binder grade?
  **Recommended: yes.** It keeps one account of authority, matches Hack, the
  typed Java work and FD-65 §5's reading of Granule's set (the requirement set
  playing the row), and leaves the narrowing where the tree already does it.
  *Ids: `records/author-calls.md:544` part 1, PRB-232, FD-217 §2 and §4,
  FD-218 §7. Registered at `records/author-calls.md:799`.*
  ⚑ *2026-11-19 audit: under Shape B, PRB-232 alone no longer forces this
  answer. Zero-product is required of usage only and the kernel reads "is
  zero" off the usage projection (§5 row 3), so a set-valued authority axis
  would pass the semiring kit and the kernel would not read `{a}·{b} = ∅` as
  "unused". What still argues for yes is the duplicate account against part 3
  (`decision-grade-factors.md:155-159`) and the precedent. `:799`'s plain words
  lead with the broken law; they read true of Shape A and overstate it for
  Shape B.*
  **If yes:** the design stands as written. **If no:** authority returns as a
  built-in coeffect axis (sets, `⊇`, `∪`, `∩`, `∅`) beside usage, availability
  and secrecy, law-checked by the semiring kit with no zero-product demand;
  row 11 drops (a crossing entry names whatever the axis carries); the row
  stays the arrow's exercise check, and the note owes the rule that keeps the
  two accounts equal, which part 3 asserts and nothing checks; the witness
  rule moves authority's witness from the row to the axis; the mint packet
  gains the axis and an agreement check between it and the row.
- **Q2. Does usage get intervals in phase 1?** Today usage is `0`, `1` or
  "many", so a right granted once in two places sums to "many", and "at most
  once" (affine) or "at most n" cannot be written. Intervals (`[1,1]`,
  `[0,1]`, `[0,n]`, `[0,∞]`) fix both, keep `0`, `1` and "many" as three of
  their points, and with this design's strict coarsening the proof owed is
  small. Should intervals land in phase 1, with process rights written in
  them, or should `{0, 1, ω}` stay the only usage instance until a program
  needs a count? **Recommended: phase 1**, as the quotient `{0..N, ∞}` so the
  law checker stays exhaustive, because the process rights are phase 1 and
  their counts are the first consumer. If yes, how an interval is written on
  a binder is a spelling the author has ruled on before (`:538`) and is owed
  with it. *Ids: FD-216 §1, `enforcement/N87`. Registered at
  `records/author-calls.md:800`.*
  **If yes:** the interval quotient `{0..N, ∞}` is a built-in beside
  `{0, 1, ω}`, the refinement check of §5 item 3 has its first subject and is
  built in `E<NN>`, P1 is proved for that pair, the catalog row's conditional
  clause becomes plain text, the size is the larger figure in §6, and the
  binder spelling of an interval is owed to the author with it. **If no:**
  `{0, 1, ω}` is the only usage instance; the refinement rule and P1 stay in
  the note with no instance to check, built with the first refinement; the
  catalog row loses its last clause; the size is about 350 lines; `N87`
  writes its rights in `{0, 1, ω}`, where a right granted in two places sums
  to "many" and "at most once" is unwritable.
- **Q3. Is a fraction construct needed in phase 1?** Fractions let many
  observers share a process while only the whole may control it, and let
  shares recombine into control. The same split can be had without fractions:
  observe and control as two capability kinds, control including observe
  (the `none < view < write` pattern ruled for compartments), the spawn handing
  the child's control on by a linear move and keeping an observe facet. That
  loses only recombination. Should phase 1 use the two kinds, with a fraction
  construct opened as a row when a program needs recombination? **Recommended:
  yes, the two kinds now.** *Ids: `records/author-calls.md:615`, FD-216 §3,
  `enforcement/N87`. Registered at `records/author-calls.md:801`.*
  **If yes:** nothing in the signature moves; observe and control are kinds
  on the effect side, owned by the spawn component
  (`docs/decisions/decision-capability-model.md:36-42`), and §5 row 7
  becomes RESOLVED. **If no:** a fraction construct is designed outside the
  signature as its own construct (`:615`), a partial modality beside usage in
  the shape GSFRACUNIQ:431-466 publishes; that is a row this design names and
  does not open, `N87` blocks on it, and the witness rule gains the share as a
  bound item. `E<NN>`'s packet does not change, since the construct is not an
  axis.

Each is registered in `records/author-calls.md`: Q1 at `:799`, Q2 at `:800`,
Q3 at `:801`, all `unreviewed`.

### What the decision supersedes and amends

Each line dated, the earlier text left in place:

- `docs/decisions/decision-grade-factors.md`: status `superseded`; parts 2 to 6
  carried as content, part 1 per Q1, the factor table split per §5.
- `docs/decisions/decision-graded-kernel.md` point 1 and its 2026-10-01
  amendment: the freeze replaced by the signature frozen at staging; time and
  space moved per `N30`.
- `docs/decisions/decision-effect-facets.md:77-86`: the carrier's seats per
  row 13.
- `docs/decisions/decision-reflective-floor.md`: the staged signature and its
  digest join what `freeze` closes; changing it after staging is a certified
  succession.
- Records it closes or moves: EN-42 (`records/enforcement-arc.md:473-477`),
  PRB-232, and the "owed to D2" line of FD-216.

## The position sweep

Not applicable. This row designs a decision and a staging-time checker; it
builds, formats, parses, frees, indexes and crosses nothing. The witness
verifiers sit at crossings and are `enforcement/N88`'s and the crypto arc's
(`.planning/CAPABILITY-USER-MODEL.md` §4); their position sweeps belong to
those designs.

⚑ *2026-11-19 audit: one class of [[banks/attack-position]] reaches the
checker itself, the checker bomb (`docs/banks/attack-position.md:162`). The
exhaustive kit is cubic in carrier size and row 6 bounds a carrier to finite,
not to a size. Answer, by construction: an axis stages only before `freeze`,
under the staging floor, and a change after it is a certified succession
(§5, the reflective-floor amendment), so no program run after staging can
declare an axis. Named limit: the staging authority can still stage a huge
carrier; the note states a carrier bound, or `N74`'s fuel applied to checking
covers the law check as it covers normalization.*

## 6. The mint packet

**Two products.** The decision note takes no element number: it is a
decision, as the roster row allows (`docs/arcs/enforcement-arc.md:610`). The
kernel side is one element, because the signature and the law checker
constrain each other: the checker verifies exactly the facts the kernel reads
through the signature, and each half is untestable without the other. `E38`
does not absorb it: its title is queued to move to cost alone (`MO7`,
`.planning/DISPATCH-QUEUE.md:999`), and `N30`'s Shape B builds cost.

- **Band:** Lane A's `E184-E189` is spent (`docs/elements/catalog.md:505-510`);
  under the overlap ruling an arc mints the next number free tree-wide
  (`docs/decisions/decision-lane-split.md:40-49`). The highest in the catalog
  at measurement is `E360`.
- **Waits on:** Q1 to Q3. Q2 sets whether the interval instance and the
  refinement check are in scope; without a refinement instance the check has
  no subject in phase 1 and is specified in the note and built with the first
  refinement.

⚑ *2026-11-19 audit: the packet is sound against the catalog (highest `E360`,
next free tree-wide under `decision-lane-split.md:40-49`), and both rows name
no unminted `E#`. Before `--mint` runs, the catalog row's "if Q2 answers phase
1" clause is resolved by `:800`'s answer (kept as plain text, or dropped), and
under a Q1 "no" the row gains the authority axis (§5, Q1's "If no"). `E38`'s
move to cost alone rests on queue row `MO7`, agent tier; the catalog's `E38`
row is the human-tier text to cite once it moves.*

**The catalog row:**

`| E<NN> | **The grade signature in the kernel**: the coeffect side a pointwise product of named axes, each a record of carrier, 0, 1, +, ·, join, preorder, decidable equality and witness kind; a law checker at staging, before freeze, that checks every axis exhaustively over its finite carrier (semiring laws, operations monotone, join an upper bound; positivity and zero-product on the usage axis alone) and every effect-side algebra by the preordered-monoid kit, refusing an axis that fails with the law and the tuple; the staged signature's digest bound into the frozen judgment; the kernel's reads of q0, q1 and qw routed through the usage axis's zero, one and equality, so erasure and linearity read the usage projection; {0, 1, ω} the first built-in; if Q2 answers phase 1, the interval quotient {0..N, ∞} with its strict coarsening and monotone section checked as a Galois insertion | Not built. Minted from [[arcs/parts/enforcement-N56]] | graded modal types and QTT: Atkey LICS 2018, Orchard, Liepelt and Eades ICFP 2019, Hanukaev and Eades MFPS XLII (`PAPER`) | SH |`

**The ledger row:**

`| E<NN> | grade-sig | design | The grade signature in the kernel: axis records, the staging law checker, the usage projection, {0, 1, ω} first (decision-grade-signature) | SH |`

**Size.** 8 to 12 files, 400 to 600 lines, if Q2 answers phase 1; about 350
lines without the interval instance. Basis: the law kit over one carrier is
60 lines (§2 measurement 1), generic over a record of operations about three
times that; 17 kernel lines and 48 lines in nine other files read the
constructors (§2), most of them in `diag.chiral` and `loader.chiral`
printing and registering grades; the interval quotient and the coarsening
check about 120 lines (§2 measurement 3's script is 35 lines of arithmetic);
a gate with one mutant per law family, on the shape of the probe's mutant.
`enforcement/N61`'s corpus reruns at this element and every program keeps its
verdict and bytes (`docs/arcs/enforcement-arc.md:615`).

**The decision note.** `docs/decisions/decision-grade-signature.md`, about 250
to 350 lines on the size of the note it replaces (246 lines), carrying P1 and
P2 in full; dated supersede and amend lines in four notes (§5).

**Related, not minted here:** `enforcement/N30` (`E38`, cost), `N25` and
`N62` (the row and its crossing entries), `N57` and `N60` (definitions and
tags), `N87`, `N88`, `N89`; owed rows named in §5 rows 6 and 16 and the
grade-signature bank (§2), none opened.
