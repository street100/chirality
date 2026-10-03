---
node: decision-preserve-check-line
layer: decision
related: [decision-preserve-check, decision-def-partition, decision-tal-word-top, arcs/enforcement-arc, records/author-calls, records/findings]
status: draft
updated: 2026-10-03
---

# Decision: the preserve-check's two rungs stack by property, and no type translation's refusal region draws the line between them

Derived 2026-10-03 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option, and the author keeps a veto
([[records/author-calls]], the row this note is cited from).

## 0. The fork

**Where the line between [[decisions/decision-preserve-check]]'s T0 and T1 runs.**
The note settled 2026-09-08 that a preserve-check is both routes, each on its own
rung of `PRINCIPLES.md` §5 (`docs/decisions/decision-preserve-check.md:16-17`).
Its table first drew the line at `ttype`'s `Maybe`: T0 over the region where
`ttype` answers `some`, T1 over the region where it answers `none`. A `revisit`
run amended the table on 2026-09-09 (`06862c2`, [[records/enforcement-arc]]
EN-27) so both rungs range over every definition that lowers, T0 carrying type
preservation and T1 value agreement (`:19-22`, the correction at `:31-56`).
[[arcs/parts/enforcement-N14]] §5 decision 1 (`:416`) raised the call before the
amendment, and [[arcs/parts/enforcement-N13]] §5 Q2 (`:244`) carries it after.

**The answer.** Option G, the amended text. The rungs stack over one population
and split by property. This note changes no word of the settled note. It is the
derivation behind the 2026-09-09 amendment, which a session made and the author
has not seen ruled.

⚑ **Corrected 2026-10-03 by the check run. G settles the split and the
population. It leaves T1's reach inside that population to the author.** The
text claimed more in three places: G as "both rungs over every definition that
lowers" (§1), "G puts every lowered value under T1" (§3, P1), and "every lowered
definition is checked by both rungs" (§3, P4). T1 needs inputs to run a
definition. Whether its claim attains every lowered definition, on inputs drawn
from the type, or a corpus's counted reach, is the `unreviewed` row
`records/author-calls.md:552`, `N13` §5 Q3 (`docs/arcs/parts/enforcement-N13.md:245`).
Read as attainment, G would rule Q3 for Shape P. So G is three claims and no
more: the rungs split by property, type at T0 and value at T1; T1's population is
the lowered set, with no type translation's refusal region carving it; and T0
ranges over the same set. Every elimination in §2 holds under either answer to
Q3, because A to D exclude EN-20's definition from T1's population whatever
inputs T1 is given.

⚑ **The amendment's standing, tested 2026-10-03.** `06862c2` was a `revisit`
AMEND (`.claude/skills/revisit/SKILL.md:86`), and it rewrote the settled note's
title, its decision sentence, both rows' `covers` column, and added the
population paragraph (`docs/decisions/decision-preserve-check.md:119-123`). That
is more than a detail, on a note `.planning/PERSONA.md:27-28` closes to anyone but
the author. This derivation does not lean on that edit for any elimination. The
two places it did are corrected in §2. "The line moves" is forced by the author's
own ruling at `records/author-calls.md:88`, which refused giving `ttype` a caller,
and by the measurement that the old line's T1 region is empty. Where it moves is
§2's work. The author batch entry must say plainly that a session rewrote a
settled note's line and that this note stands behind it; a veto restores the
author's choice.

## 1. The options

| # | option | shape |
|---|---|---|
| A | the line at `ttype`'s `Maybe`, the 2026-09-08 text | proper in form |
| B | the line at the live translation's refusal region, `term->ntalty`'s `(none)` | proper in form |
| C | the line at coarseness: T1 where the target type is `tt-word` | proper in form |
| D | the line at the written casts: T1 at the `i-cast` sites [[decisions/decision-tal-word-top]] puts in the artifact | proper in form |
| E | the line at the term-level door: what lowers against what is dropped | proper in form |
| F | the line by pass: T0 widened to a semantic preservation proof, T1 for the passes it leaves unproved | proper in form |
| G | no region line: both rungs range over the definitions that lower, T0 for the type and T1 for the value | proper |

D and F are the options no document wrote down. No option is refused at step 1.

⚑ **Options the check run added, 2026-10-03.** (H) the line at T0's discharge:
T1 over the definitions FD-17's chosen discharge leaves unproved. EN-20's
definition is well-typed and T0 discharges it, so H excludes it as A to D do.
(I) a line at what T1 can run: first-order definitions only, or the evaluators'
present reach, where `eval-prim` answers `(v-i64 0)` for 35 of 40 lowered op names
(`records/author-calls.md:117`). The second is a narrower claim taken because the
full one is hard, refused at step 1. The first is a reach inside G's population
and belongs to Q3, the ⚑ in §0. Neither revives a rival to G's split.

## 2. Eliminated

**A, by measurement, by a ruling and by a settled note.** `ttype`
(`lib/lowering/upper/lower.chiral:35`) has no caller outside the dead partition
around it. Re-measured 2026-10-03 at `26f508f`:
`grep -rnw --include='*.chiral' --include='*.prog' ttype lib prog tools bin`
outside `lower.chiral` returns two comments, `lib/lowering/lowspec.chiral:27` and
`lib/lowering/compile-front.chiral:324`. Inside the file its uses are
`ttype-list`, `doms-lower?` and `types-lower?` (`:45`, `:54`, `:77`, `:79`), all
in the partition. Giving the region a caller means repairing that partition,
which the author refused on 2026-09-09 (`records/author-calls.md:88`, Shape A).
[[decisions/decision-def-partition]], `status: settled`, retires `ttype` inside
E184's build cycle and states that it can because this line moved
(`docs/decisions/decision-def-partition.md:286-287`).

⚑ **Corrected 2026-10-03: the third ground is the amendment itself.** The cited
lines give the 2026-09-09 amendment as the reason `ttype` can go, so they restate
the edit this note derives. A falls on the other grounds: the measurement, the
author's ruling at `:88`, and EN-20 below.

**A and B, by the note's own counterexample.** The note's case for T1 is EN-20
(`docs/decisions/decision-preserve-check.md:66-70`): the codomain is ground
`I64`, `const 0` matches the declared return, and T1 convicts what T0 accepts.
That definition sits where a type translation answers `some`
(`docs/arcs/parts/enforcement-N14.md:416`). A T1 confined to the `none` region
excludes the case the note gives as its reason for having T1. B adds a second
ground: `term->ntalty` answered `(none)` on zero of 22,742 globals over 63 roots
(`docs/arcs/parts/enforcement-N14.md:78-85`, measured 2026-09-09), and its only
refusals are 153 extern signatures, which carry no body for either rung
(`docs/decisions/decision-preserve-check.md:43-47`). That count rests on a probe
that was never committed ([[records/enforcement-arc]] EN-28, finding F3), so the
elimination leans on EN-20 and holds without it.

**A and B, by the published theorem.** Each of FD-15's five lemmas is stated
against a type translation total on the well-typed programs of its input
(`records/findings.md:155`). As T0 is discharged, the `none` region a lemma ranges
over empties by construction, and a T1 drawn there ranges over nothing.

**C, by EN-20.** The codomain there is ground `I64`, so the definition lies
outside every `tt-word` region and C leaves it unconvicted
(`docs/decisions/decision-preserve-check.md:52-56`).

**D, by EN-20 again.** `const 0` at a ground `I64` return writes no cast, so D
excludes it as C does. [[decisions/decision-tal-word-top]] §4 P5
(`docs/decisions/decision-tal-word-top.md:164-167`) seats the casts as material
T1 reads, which places them inside G's population.

**E, because it draws the population of both rungs and leaves them unsplit.** A
dropped definition has no tal image, so neither rung can be formed over it, and
the settled note already draws T1's population at what lowers
(`docs/decisions/decision-preserve-check.md:119-123`). Dropping is the routing
defect the same note names (`:94-101`), and the author's ruling on E184's domain
makes deletion no fate at all (`records/author-calls.md:87`). Over the lowered
set E leaves T0 and T1 on the same definitions, which is G.

⚑ **Corrected 2026-10-03: `:119-123` was written by the amendment.** The
paragraph came in with `06862c2`, so it cannot stand as an independent settled
ground. E falls without it. Read as a tier line, E puts T1 over the dropped
definitions, which have no tal image for `lib/lowering/tal/eval.chiral` to run,
and puts EN-20's definition, which lowers, outside T1.

**F, by the settled T0 row.** The settled note fixes T0 as the typed route,
FD-15's lemmas `⊢ e : τ` implies `⊢ [[e]] : [[τ]]`
(`docs/decisions/decision-preserve-check.md:21`), and a typed lemma states no
value. Widening T0 into a semantic proof reopens that row, which is the author's.
The source behind F does not transfer either, §4.

## 3. The survivor against the principles

**P1** (`PRINCIPLES.md:25-28`): what happens outside the framework is
ungoverned. Under A through D, EN-20's definition passes T0, falls outside T1,
and returns `0` where the source returns `30` with nothing noticing. G puts
every lowered definition in T1's population.

**P2** (`:53-58`): the type is the proof where the thing is typeable. G keeps T0
at full reach over the lowered set and claims nothing more from it.

**P3** (`:78-84`): T1 reads two evaluators over the lowered artifact, interior
work. G moves no port.

**P4** (`:125-128`): the safe shape as the default. Under G every lowered
definition is in both rungs' population with no opt-in. Under A through D, T1's reach
turns on an incidental property of the definition's type that its writer cannot
see.

**P5** (`:154-157`): *"a single source of truth is right when the thing is
provable and wrong when it is not"*. The thing T1 guards is the value, and T0's
typed claim leaves the value unproved at every definition, EN-20 at a ground
type included. The table's T1 row, *"integrity for the untypeable"* (`:172`),
reads on the value. The principle draws rungs per property in its own words,
*"A requirement names the minimum rung per axis it needs"* (`:191-194`), and its
reconciler already stacks, *"a T0 singleton guarding T1 material"*
(`:181-182`). Verb honesty (`:159-162`) is met: the settled note names T1
detection (`docs/decisions/decision-preserve-check.md:60-64`). The principle's
honest limit (`PRINCIPLES.md:200-207`) is zeroing on drop and does not reach this
fork.

## 4. Sources

| system | where its line runs | transfers |
|---|---|---|
| CompCert, FD-20 (`records/findings.md:201`) | a semantic proof over all programs, plus per-pass validators for the passes left unproved, both over every program the compiler accepts | the stacking transfers: proof and validator range over the same programs. The per-pass line rests on a semantic proof, which chirality's typed T0 does not state, so F does not inherit it |
| TAL, FD-15 (`records/findings.md:155`) | five typed lemmas, each over a total type translation | yes. A typed preservation claim has no refusal region inside its domain, so no tier line can run through one |
| HotSpot C2 and six other compilers, FD-16 | a refused method keeps running from the verified class file | yes, as the settled note reads it (`docs/decisions/decision-preserve-check.md:94-98`). It bears on E, the population, and draws no line between rungs |

No research is owed. Every source is a pinned `FD` row.

## 5. What it leaves open

Each item is queued work or another row's call. None is a reason to build less.

- **T1's reach inside the lowered set.** Whether T1 claims every lowered
  definition or a counted corpus is `N13` §5 Q3
  (`docs/arcs/parts/enforcement-N13.md:245`), its own call, registered
  `unreviewed` at `records/author-calls.md:552`. G does not answer it (⚑ §0).
- **Where the T1 verdict is consumed.** `N13` §5 Q1 (`:243`), against the
  author's 2026-09-29 ruling at `records/author-calls.md:117`.
- **Which discharge T0 takes.** Left open by the settled note
  (`docs/decisions/decision-preserve-check.md:125-126`) and worked by
  `enforcement/N15`.
- **Stale readings of the old line.** `records/lenses/gaps.md` GAP-22's
  `measured` field and the citations [[decisions/decision-def-partition]] lists
  (`docs/decisions/decision-def-partition.md:304-306`) belong to their owners.
- **A semantic T0.** F would reopen the settled note's T0 row. No row asks for it,
  and it is the author's if one does.
