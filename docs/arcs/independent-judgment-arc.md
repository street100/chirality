---
node: arc-independent-judgment
layer: navigation
related: [arcs/README, goals/independent-judgment, decision-self-verification, decision-formulation-distinctness, decision-work-ids, certificate-discipline, records/tooling-classification, status-ledger, index]
status: current
updated: 2026-09-05
---

# Arc: judgment that does not rest on one formulation

- goal: [[goals/independent-judgment]].
  [[goals/enforcement]], condition 1: "Every class in [[bug-classes]] and every
  capability in [[status-ledger]] sits at ENFORCED, or its row says why it does
  not," through the [[bug-classes]] rows whose `owner` cell names this arc
  (`:414`, `:415`, `:416`) and the mediator obligations `M.a`, `M.m` and `M.y`
  (`:348`, `:360`, `:372`). `J6` to `J8`, `J10` and `J11` serve it.
- checklist: [[records/independent-judgment]], prefix `IJ`, opened 2026-10-01
  by IJ-01.
- reserved element block: **none**. Rows carry arc-local ids `J1` and up, per
  [[decisions/decision-work-ids]], and map to `unminted`.
- build-state authority: [[status-ledger]]

Opened 2026-09-01. The goal was stated and carried no arc, so nothing in the
tree could be scheduled against it and `ledger-lint` check V reported it as a
goal with no path to work.

## Why this arc exists

External judgment is cut. The Rocq leg, the CompCert leg and the Python oracle
are gone, and what replaces them is three semantically distinct judgment cores
that must agree. `docs/decisions/decision-self-verification.md` records the call.

The criterion is **different formulations**. Three encodings of one rule set are
worth nothing, which is why the C backend was dropped rather than counted as a
leg: it shared `compile-front` and `compile-back` whole and differed only at
emit, making it a second target under one formulation
(`docs/elements/catalog.md`, E166).

Until a second formulation exists, every rung in [[status-ledger]] is enforcement
against error. An adversary who controls the source is out of reach of all of
them, and the ledger says so.

## What is in the tree already

| module | lines | importers | |
|---|---|---|---|
| `lib/evidence/ddc.chiral` | 213 | 1 | the quorum machinery. `prov-disjoint`, `leg2-disjoint`, `ddc-compare`, and the refusal `ddc-bad-quorum` for fewer than two legs of disjoint provenance |
| `lib/typing/kernel-core.chiral` | 60 | 0 | written, unreached. It holds the judgment's own decomposition, and that is inert too |
| `lib/typing/reflect-floor.chiral` | 54 | 0 | written, unreached |
| `lib/lowering/tal/eval.chiral` | 187 | 0 | ⚑ **added 2026-09-08, and this table omitted it until now while `:125` below said so.** The reference tal interpreter, and by line count the largest unreached member here. [[records/findings]] FD-20 measured it as the TARGET half of a preservation check's T1 rung, whose source half is `lib/evidence/interp.chiral` at 109 lines and also zero importers. `docs/decisions/decision-preserve-check.md` settles that pairing and `enforcement/N13` rows it |

⚑ Measured 2026-09-02, `records/findings.md` FD-09. `kernel-core` carries
`(data JForm () (j-check) (j-infer) (j-conv) (j-usage) (j-data) (j-membrane))`,
the six forms the judgment splits into, and each constructor has **one use**: its
own declaration line. `SpecRule` 2, `Spec` 3. Nothing imports the module, so
`recheck` has never run against a populated `Spec`, and it compiles clean
standalone with no phase touching it.

Two consequences the arc owes an answer to, beyond wiring:

- **The demanded statement is a `Str`.** `(spec-rule (form JForm) (name Str)
  (statement Str))`. [[certificate-discipline]] says the one vacuity a
  certificate cannot absorb is whether the demanded statement is meaningful, and
  pins it by making that statement a single audited artifact. Held as prose, it
  is audited by reading and by nothing else.
- **The form set is incomplete.** Totality has two modules
  (`typing/totality.chiral`, `typing/totality-check.chiral`) and no form of its
  own, presumably folded into `j-data` with nothing saying so. Refinement has
  `typing/refine.chiral` and `t-refine` at 29 uses across 7 modules, and no form
  at all.

`ddc.chiral` still carries `ddc-legc` and `ddc-legcc`, the two C legs, with zero
callers and zero assertions since the backend was dropped. The disjointness check
runs before any byte is read, which was a repair: it once folded bytes without
consulting provenance, so leg 0 plus both C legs came back converged as a
three-leg quorum carrying two opinions.

## REQUIREMENTS

Done when all five hold.

1. **What counts as a distinct formulation is written down**, so a candidate leg
   can be judged against it rather than argued about. `Prov` has four axes and
   `leg2-disjoint` checks two, with `author` assertable only.
2. **A second judgment core exists in a different formulation**, and the quorum
   it forms is disjoint on the axes that matter.
3. **The quorum refuses what it should.** `ddc-bad-quorum` fires on fewer than
   two disjoint legs, with a mutant that is actually run.
4. **`status-ledger` stops saying every rung is enforcement against error**,
   because it no longer is.
5. **The demanded statement is a form a check can read**, and `JForm` either
   covers every judgment the tree runs or says what it excludes. Added
   2026-09-02 off FD-09: requirements 1 to 4 are all satisfiable while the
   statement every leg is judged against stays prose.

## Roster

Groups: `criterion` is what distinctness means, `core` is a second judgment
core, `form` is the statement a check can read, `quorum` is how the cores'
verdicts are compared and what a pair of cores owes, and `ledger` is what the
ledger claims about them.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `independent-judgment/J1` | the distinctness criterion, written. Drafted 2026-09-04 as [[decisions/decision-formulation-distinctness]], `status: draft` and awaiting the author | criterion | decision | new | 1 | open | `unminted` |
| `independent-judgment/J2` | `kernel-core` and `reflect-floor` wired, or moved to SEEDED with the reason. Both are written with zero importers | core | tool | connect | 2 | open | `unminted` |
| `independent-judgment/J3` | a second judgment core in a different formulation | core | primitive | new | 2 | open | `unminted` |
| `independent-judgment/J4` | the two dead C legs retired or re-grounded. `ddc-legc` and `ddc-legcc` have zero callers since the backend was dropped, and the J1 draft answers half of it: neither can be re-grounded as a judgment leg | core | decision | new | 3 | open | `unminted` |
| `independent-judgment/J5` | the demanded statement given a form a check can read, and `JForm` completed or closed. `SpecRule.statement` is a `Str`; totality and refinement have no form. FD-09 | form | primitive | new | 5 | open | `unminted` |
| `independent-judgment/J6` | the referee repointed from bytes to verdicts, per §5 of the `J1` draft (`docs/decisions/decision-formulation-distinctness.md:291-335`). `ddc-fold` (`lib/evidence/ddc.chiral:97`) folds a verdict value with verdict equality, and `bytes=?` (`:54`) stays for `lib/evidence/test-floor.chiral:31`. `Prov` gains a formulation field, the judge's closure and the building binary's identity. `leg2-disjoint?` (`:68`, a property of a pair) is replaced by a predicate relative to the subject. A divergence names the two legs that disagreed (`ddc-diverged`, `:39`), and the quorum refuses fewer than two live legs (`:133-139`) with a fixture that produces `ddc-bad-quorum` and a mutant that is run; no fixture produces it today ([[bug-classes]] `:416`). [[bug-classes]] `M.m`, `M.n`; coverage map U8. **Blocking condition**: `J1`, open with the author | quorum | tool | new | 1, 3 | open | `unminted` |
| `independent-judgment/J7` | soundness exchanged only along a strict order of cores: a record of which core certifies which core's soundness, and a check refusing a cycle, with a cycle as its run mutant. Derivations, faithfulness and adequacy may go in either direction (`docs/decisions/decision-self-verification.md:233-238`). [[bug-classes]] `M.p` | quorum | law | new | 2 | open | `unminted` |
| `independent-judgment/J8` | [[status-ledger]] tells enforcement against error from enforcement against an adversary: each rung reads which it is, and a mechanical check refuses an adversary claim that names no running quorum of distinct cores. Today one banner (`docs/definitions/status-ledger.md:162-165`) says every rung is against error. [[bug-classes]] `M.y`; GAP-06 | ledger | tool | new | 4 | open | `unminted` |
| `independent-judgment/J9` | the tal floor's cross-check run: no `ck-ok` program evaluates to `r-err` under `lib/lowering/tal/eval.chiral` (header `:10-11`). §4 of the `J1` draft qualifies the evaluator as a second formulation over the tal floor, a narrower subject than `J3`'s. Precondition: `enforcement/N35`, `eval-prim`'s comparison arms. Coverage map U7 | core | tool | connect | 2 | open | `unminted` |
| `independent-judgment/J10` | the alignment register: for each judgment form and each pair of cores, a relation declared before the run, and each `equal` or `implies` relation carrying a run mutant that makes the cores disagree. `docs/definitions/verification-coverage.md` §5 reads five relations and three rules. **Author questions**: the goal's done-condition reads every disagreement as a refusal (`docs/goals/independent-judgment.md:28-29`), and its amendment is the author's; coverage §9 questions 3 and 4 (the `implies` reading, and whether the register lives in `J5`'s form). Coverage map U9 | quorum | tool | new | 3 | open | `unminted` |
| `independent-judgment/J11` | per ordered pair of cores, an encoding, an adequacy argument and a conservativity direction, through a hub so n cores owe n arguments (`docs/decisions/decision-self-verification.md:214-224`). Owed for every pair `J3` and `J9` form, so it is its own row. [[bug-classes]] `M.o`; coverage map U10 | quorum | law | new | 2 | open | `unminted` |

### Coverage

Eleven rows. All five requirements are served: 1 by J1 and J6, 2 by J2, J3,
J7, J9 and J11, 3 by J4, J6 and J10, 4 by J8, 5 by J5. Every row serves one.
`J2` and `J9` are `connect`: the cores they reach are written and nothing
imports them. Requirements 2 and 3 are owed text that reaches `J7` and `J9` to
`J11`.

⚑ *This section read requirement 4 as served by no row, enumerated as `GAP-06`,
and whether a ledger correction takes a row as an author call, measured
2026-09-05. [[bug-classes]] `M.y` (`:372`) states it as a mediator obligation
under [[goals/enforcement]] condition 1, so `J8` opens 2026-10-01 as a check
over the ledger.*

## Resume state

⚑ **2026-10-01: RESCOPE. The full-enforcement cascade folds in: `J6` to `J11`
open, requirement 4 takes `J8`, and [[goals/enforcement]] condition 1 joins the
goal line.** Trigger: queue row FE7 (`.planning/DISPATCH-QUEUE.md:119`); GAP-06
(`records/lenses/gaps.md:75`); the [[bug-classes]] rows naming this arc
(`:348`, `:360`, `:372`, `:414` to `:416`); coverage map items U7 to U10
(`docs/definitions/verification-coverage.md:325-328`). Each item is settled one
way: (a) a row here holds it, (a′) it widens one, (b) a new row here, (c)
another arc or track owns it, (d) an author call.

| # | item | source | way | where |
|---|---|---|---|---|
| 1 | the referee names the disagreeing legs | FE7, `M.n` | b | `J6`, after `J1` |
| 2 | only a strict order of cores exchanges soundness | FE7, `M.p` | b | `J7` |
| 3 | a row for requirement 4 | FE7, GAP-06, `M.y` | b | `J8` |
| 4 | `kernel-spec` a small audited rule table held as data | `M.a`, `:348` | a | `J5` |
| 5 | the quorum refuses fewer than two live legs | `M.m`, `:360` | b | `J6`'s fixture and run mutant |
| 6 | the running judgment reconfigured | `:414` | a, c | `J2` wires the model; succession is `E45`, OT, UNS-10 |
| 7 | a vacuous certificate | `:415` | a, c | `J5`; `E52` is OT and has no lens row |
| 8 | agreement that is correlated | `:416` | a, b | `J1`, `J3`, `J4`; the referee `J6`, the order `J7`, adequacy `J11` |
| 9 | no `ck-ok` program evaluates to `r-err` | U7 | b | `J9`, beside `J3`; precondition `enforcement/N35` |
| 10 | `ddc-fold` over verdicts, `Prov` with formulation, a subject-relative predicate | U8 | b | `J6`, one change to one file per the `J1` draft §5; waits on `J1` |
| 11 | the alignment register | U9 | b, d | `J10`; the goal's done-condition text, coverage §9 questions 3 and 4 are the author's |
| 12 | adequacy per ordered pair | U10, `M.o` | b | `J11`. Owed per pair, so it stays out of `J3` |

**Owed outside this run's write surface.** §REQUIREMENTS 2 and 3 do not name
the soundness order, the tal floor, the register or the per-pair triple.
[[bug-classes]] `:416` reads the referee and the core order unrostered, and they
are `J6` and `J7`. GAP-06 is served by `J8`, and its lens row is open.
[[goals/independent-judgment]] condition 5 reads "No row serves this", and the
goal numbers the ledger condition 5 where this arc numbers it requirement 4.
[[arcs/README]] `:172` reads five rows. `verification-coverage.md:327` cites the
register to `.planning/DISPATCH-QUEUE.md:68`, which now holds row O1.
[[records/independent-judgment]] IJ-01 carries the run. **Next**:
`element-design` on `J9`, the tree's one L4 asset, whose design waits on
nothing; `J8` and `J7` are the other rows `J1` does not block.

Nothing built. **J1 has a proposal and no ruling**, drafted 2026-09-04 as
[[decisions/decision-formulation-distinctness]] against
[[records/tooling-classification]], which measured 288 gate-tier call sites
blocked on this criterion existing. The proposal is that formulation is the only
axis that alone makes two judges distinct, with closure disjointness against the
subject and build independence as mechanical side conditions, and that profile,
port set, runtime, language, toolchain, author and epoch are recorded and never
counted. It refuses E166 on two independent grounds. Requirement 2 stays
unjudgeable until the author rules, and §7 of the note lists the five calls.

Three findings the draft carries back into this arc:

- **`lib/lowering/tal/eval.chiral` qualifies and this arc's own table omits it.**
  187 lines, zero importers, closure `prelude/prelude` and `lowering/tal/ssa`
  only. `records/tooling-classification` TC-13. It is a second formulation over
  the tal floor and it is not a second judgment core over the whole rule set.
- **`kernel-core` and `reflect-floor` do not qualify**, for different reasons.
  `recheck` re-runs the existing judgment and imports the typing modules it would
  judge; `reflect-floor` decides nothing. That does not weaken J2, which wires
  them for their own reasons.
- **J4's re-grounded option now has a criterion**, and the answer it gives is
  that gcc and CompCert judge C and hold no opinion about whether a chirality
  term type-checks. Whether the constants are retired or kept as a dated record
  is the half the criterion does not settle.

**J5 was added 2026-09-02** off FD-09, from a file-types session reading
`kernel-core` for its demanded-statement contract. It is separable from J2: J2
wires the module, J5 asks whether what the module demands can be checked at all.
Wiring a core whose statement is prose satisfies J2 and leaves the vacuity.

**What blocks the arc.** No reserved element block, so nothing here can be
minted. That is an author call and the rows carry arc-local ids meanwhile.

**A trap already recorded.** A leg that shares a front end and differs at emit is
one formulation emitting twice. E166 was built, measured, and dropped on exactly
that reading, and its catalog row keeps the whole record of the leg while it ran.
Any candidate for J3 meets the same test.
