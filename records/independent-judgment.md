---
node: records-independent-judgment
layer: navigation
related: [records/README, arcs/independent-judgment-arc, goals/independent-judgment, goals/enforcement, bug-classes, verification-coverage, status-ledger, index]
status: current
updated: 2026-10-01
---

# Independent judgment arc

Every row is a claim [[arcs/independent-judgment-arc]] makes, beside what was
measured against it. The prefix is `IJ`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

### IJ-01 the full-enforcement cascade names a referee, a core order, a ledger check and four coverage items this roster did not hold

- state:    FIXED
- claim:    `docs/arcs/independent-judgment-arc.md` read five rows, `J1` to `J5`, serving [[goals/independent-judgment]] alone, requirement 4 served by no row with whether it takes one an author call (GAP-06), and no row for the referee, the order of cores, the tal floor's cross-check, the alignment register or adequacy per ordered pair
- measured: only the arc moves. [[bug-classes]] states the referee naming the disagreeing legs (`M.n`), the strict order of cores for soundness (`M.p`), the quorum refusing fewer than two live legs (`M.m`) and the ledger telling error from adversary (`M.y`) as mediator obligations, and `:416` reads the referee and the order unrostered. `lib/evidence/ddc.chiral` still folds `Bytes` (`:97`), `leg2-disjoint?` is a property of a pair (`:68`), `ddc-diverged` names two legs (`:39`), and nothing produces `ddc-bad-quorum` (`:133-139`). `lib/lowering/tal/eval.chiral:10-11` names the `ck-ok`/`r-err` cross-check and nothing runs it. `status-ledger.md:162-165` is one banner over every rung. Against queue row FE7, GAP-06, [[bug-classes]] `:348`, `:360`, `:372`, `:414` to `:416`, and coverage items U7 to U10, 12 items disposed one per line in the arc's resume entry. RESCOPE: rows `J6` to `J11` open, the count line reads eleven, requirement 4 is served by `J8`, and the goal line adds [[goals/enforcement]] condition 1. Requirements 2 and 3 are owed text that reaches the new rows
- evidence: .planning/DISPATCH-QUEUE.md:99, :119; records/lenses/gaps.md:75-87; docs/definitions/bug-classes.md:348, :359-:363, :372, :414-:416; docs/definitions/verification-coverage.md:162-234, :325-328, :392-404; docs/decisions/decision-self-verification.md:214-224, :233-238; docs/decisions/decision-formulation-distinctness.md:291-335; docs/goals/independent-judgment.md:28-29; docs/definitions/status-ledger.md:162-165; lib/evidence/ddc.chiral:39, :54, :68, :97, :133-139; lib/lowering/tal/eval.chiral:10-11; docs/arcs/enforcement-arc.md:579
- checked:  2026-10-01
- element:  `independent-judgment/J6` to `J11`, state `open`, `unminted`. The next stage is `element-design` on `J9`
