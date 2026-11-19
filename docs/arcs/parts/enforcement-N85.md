---
row: enforcement/N85
arc: enforcement
title: a mutant of `linear-binder-bad`'s body (the kernel's linear-binder rule) is named and run in Phase 6, so the rule's gate row can fail: found by `checker-core/CK63`'s design, which removes the uncalled restatements in `typing/effects` and leans on the kernel's twin being falsified (Phase 36 M1 and M2 cover the seat and the row; nothing covers this body). Requirement 6. **Blocking condition**: none
kind: law
origin: new
req: 6
status: draft
updated: 2026-11-19
---

# enforcement/N85: the linear-binder rule's body falsified in Phase 6

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** each Phase 6 row that judges the binder rule, the let rows of
  section B and the pi rows of section C, is reddened by a named mutant of
  `linear-binder-bad`'s body that the phase builds and runs, with its full red
  set pinned.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]], "Every gate row names a
  mutant that is actually run", read under the ruling at
  `records/author-calls.md:549`: a gate with no run mutant reads gated, unproven.
- **Goal:** [[goals/enforcement]], condition 4, "A passing gate means the
  property holds", observed by cell M.

## 2. What the tree holds

Measured 2026-11-19 at `e7640772`.

- **Bank:** no bank holds mutation coverage as a concept; [[banks/capability]]
  names the rule (`docs/banks/capability.md:147`) and
  [[banks/effect-and-alarm]] cites it (`docs/banks/effect-and-alarm.md:308`).
  Both describe the rule and neither owns its falsification. The concept here is
  a gate's mutant, whose home is the gate script and FD-73's derivation, so no
  bank is built for it.

| what exists | where | rung | reached by |
|---|---|---|---|
| the rule: `(lam (s q v) (case q ((q1) false) (_ (is-linear s v))))` | `lib/typing/kernel.chiral:379-380`; the anchor string occurs once in the file (`grep -c`, 2026-11-19) | IMPLEMENTED | Pi formation `infer-pi-lin` (`:1165-1172`), `infer-let2` (`:1261-1263`), `check-let2` (`:1349-1351`) |
| `is-linear`, the read inside the `_` arm | `lib/typing/kernel.chiral:343-349` | IMPLEMENTED | this rule, `ctor-field-types`, the loader's `linear-bad?` (`docs/arcs/parts/checker-core-CK35.md:71`) |
| `Qty`, three constructors | `lib/typing/qtt.chiral:14` | IMPLEMENTED | every binder |
| Phase 6, section B, the let binder: three ω refusals, one 0 refusal, the q1 admit, two usage-audit controls, the non-linear admit | `tools/test/linear-mint.sh:171-215` (rows at `:173`, `:190`, `:196`, `:213`) | GATED | `run_phase 6`, `tools/test/run-tests.sh:155` |
| Phase 6, section C, the pi binder: two ω refusals, one 0 refusal, the q1 admit, one usage-audit control, the non-linear admit | `tools/test/linear-mint.sh:217-245` (rows at `:219`, `:224`, `:229`, `:234`, `:243`) | GATED | same |
| `refuse` reds a row on acceptance and on a refusal for another reason | `tools/test/linear-mint.sh:81-92` | IMPLEMENTED | every refuse row |
| the mutant block: a leg re-runs the whole file under the mutant compiler, each `mut_row` pins the full red set, BUILD:fail and INERT score red, the base red set asserted empty | `tools/test/linear-mint.sh:404-416`, `:423-508`; `mutant_build` at `tools/test/mutant.sh:130-157` | IMPLEMENTED | Phase 6 on every suite run |
| M1 to M5: three target `qtt.chiral`, M4 the lam binder's usage audit, M5 the let binder's | `tools/test/linear-mint.sh:466-507` | ENFORCED for those rows | Phase 6 |
| the file's own residue: sections A, B and C and the two `runs` controls are reddened by nothing | `tools/test/linear-mint.sh:417-422` | named residue | nothing |
| Phase 36 M1 and M2: the seat refusal off, erased positions keep the ambient | `tools/test/membrane.sh:231`, `:237` | ENFORCED for the seat | Phase 36; neither touches this body |
| `enforcement/N45`: a run falsifier for each counted gate row no mutant reddens, `linear-mint.sh`'s 22 among them; its hand mutants are the first rows `N49` derives | `docs/arcs/enforcement-arc.md:599` | open, unminted | nothing yet |
| `enforcement/N49`, `E211`: the derived mutant set per refusal profile, kernel first, fixtures from `E210`'s kernel index | `docs/arcs/enforcement-arc.md:603`; `docs/elements/specs/E211-mutant-derive-SPEC.md:26-30` | specced | nothing yet |
| `checker-core/CK25`: `infer-let2`'s `r-linear` site has no dispatched fixture; Phase 6's let rows reach the checking twin | `docs/arcs/checker-core-arc.md:225` | open, unminted | nothing yet |
| `checker-core/CK63`'s question 4 registered this row | `docs/arcs/parts/checker-core-CK63.md:60`, `:210` | designed, `E324` minted | |
| bug-classes M cell for use-after-free names the usage-audit mutants and no binder-rule mutant | `docs/definitions/bug-classes.md:51` | | |

Of section B's eight rows, M5 reddens two (`:203`, `:208`); of section C's six,
M4 reddens one (`:238`). The other eleven rows of B and C judge this rule, and
no mutant reddens them. Section A's five rows judge the extern-arrow rule
(`ty-crosses` and the registries) and stay outside this rule's body.

**Prior art.** FD-73 (`records/findings.md:2818`) pins the fork. Ammann,
Delamaro and Offutt's dynamic subsumption drops a mutant every test killing
another also kills (MUTMINIMAL, `records/findings.md:2824`), and FD-73's
operator row lists arm select and the rule-disable mutant at a decision
(MUTSUFFOPS, `records/findings.md:2842`). Google mutates per changed line, at
most one mutant a line (MUTGOOGLE, `records/findings.md:2830`); that tiering is
`N44`'s. No source FD-73 read measures a type checker's refusal code
(`records/findings.md:2855`), so the pins this row writes are a measurement of
their own.

## 3. The delta

Four mutants of the one-line body and their pinned red sets, in Phase 6's
existing mutant block. Nothing else is missing: the leg, the pin grading, the
build and the INERT check exist (`linear-mint.sh:423-464`).

The candidates, by the operators FD-73 lists, over
`(case q ((q1) false) (_ (is-linear s v)))`:

| mutant | replacement | predicted kills among the eleven |
|---|---|---|
| rule off | `(_ false)` | all seven refusals of B and C |
| ω arm off | `((q0) (is-linear s v)) ((qw) false)` | B `:173`, `:178`, `:183`; C `:219`, `:224` |
| 0 arm off | `((q0) false) ((qw) (is-linear s v))` | B `:190` (the outer binder's usage audit refuses instead, another reason); C `:229` |
| q1 arm refusing | `((q1) (is-linear s v))` | B `:196`; C `:234` |
| read replaced | `(_ true)` | B `:213`; C `:243` |

The rule-off mutant is killed by every row that kills either split arm, so
each split arm dynamically subsumes it and it drops (MUTMINIMAL). The other
four are each the only killer of some row in the eleven. The q1-arm mutant and
the read-replaced mutant redden many more rows than these, since most fixtures
bind a linear value at 1 or an `I64` at ω; their full red sets are measured at
build. The predicted column is a reading of the fixtures and is confirmed or
corrected by the first run.

**Verdict:** a real delta, four `mut_row` blocks and their pins, plus the
file's residue comment brought to what stays uncovered.

## 4. The shapes

### Shape A: four hand mutants in Phase 6's block
- **Form:** four `mut_row` calls after M5 in `tools/test/linear-mint.sh`, file
  `lib/typing/kernel.chiral`, count 1, anchor the body's `case`, each pinned on
  its measured full red set. The ω-off and 0-off pins form a diagonal as M1 and
  M2 do (`:414-416`): the ω pin holds the five ω rows and neither 0 row, the 0
  pin the reverse.
- **Costs:** four more compiler builds and four more legs per Phase 6 run, on
  top of today's five. Unmeasured; the build measures Phase 6's wall before and
  after.
- **Forbids:** a body edit to `linear-binder-bad` that drops an arm, refuses at
  1 or ignores the type, passing the suite.

### Shape B: fold into `enforcement/N45` and mint nothing
- **Form:** this row closes as a duplicate; `N45` designs Phase 6's 22 rows and
  `profile-target.sh`'s eleven in one element.
- **Costs:** the binder rule waits on a wider design over two gates and the
  extern-arrow and registry rules.
- **Forbids:** nothing more than A once `N45` builds. Until then the eleven
  rows read gated, unproven.

### Shape C: wait for `E211`'s derived kernel set
- **Form:** `E211`'s arm-select and rule-disable mutants over
  `kernel.chiral` cover the body.
- **Costs:** `E211` kills against `E210`'s kernel index (`E211` SPEC `:29`),
  so Phase 6's rows are still reddened by nothing it runs, and requirement 6 is
  per gate row.
- **Forbids:** nothing in Phase 6.

**The tree settles the form.** The block's shape is fixed by GA-18 and GA-22
(`linear-mint.sh:404-413`) and five rows already use it; the only open choice
was which mutants, and FD-73's subsumption rule settles that. Shape B differs
in where the record sits and Shape C does not meet requirement 6. The row is
`direct`.

## 5. The call

- **Chosen:** Shape A, `direct`. It is complete for one rule: the eleven rows
  of B and C that judge `linear-binder-bad` each get a killing mutant. `N45`
  keeps section A's five and `profile-target.sh`'s eleven, and its own text
  makes hand mutants the first rows `N49` derives
  (`docs/arcs/enforcement-arc.md:599`), so a per-rule slice is the form it
  already expects.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is this `N45`'s work? | RESOLVED | A slice of it: `N45` names `linear-mint.sh`'s 22 (`docs/arcs/enforcement-arc.md:599`); this row takes the eleven that judge one rule and leaves the rest. Homing a row is clerical; the mint session appends a ⚑ to `N45` stating its count drops by the rows this element's pins hold |
| 2 | Which mutants? | RESOLVED | FD-73 M1 and M4 (`records/findings.md:2842`, `:2845`): arm select over the body, the rule-off mutant dropped as subsumed by each split arm |
| 3 | The read-replaced mutant is subsumed by the q1-arm mutant if its red set is a superset; keep it? | RESOLVED | Kept: requirement 6 is per row (`docs/arcs/enforcement-arc.md`, requirement 6), and it is the only body mutant that reddens `:213` and `:243`. Subsumption orders mutants and leaves a row's coverage to requirement 6 |
| 4 | `infer-let2`'s call site: a fault there alone is unkilled, since Phase 6's let rows reach `check-let2` | DEFERRED(`checker-core/CK25`) | `CK25` owns the fixture (`docs/arcs/checker-core-arc.md:225`); `E211`'s rule-disable mutant per refusal site owns the site mutant. A body mutant moves all three sites at once and says nothing per site |
| 5 | `is-linear`'s own arms (the registries) | DEFERRED(`enforcement/N45`) | Outside this body and shared by three callers; Phase 45's M1 covers the `ldatas` registration (`docs/definitions/status-ledger.md:210`); the rest is `N45`'s, with section A |
| 6 | Cost of four more builds per run | RESOLVED | Cost exempts no row (`records/author-calls.md:549`); a tier move is `N44`'s. The build measures and reports Phase 6's wall |
| 7 | When `E211` runs | RESOLVED | Its derived set replaces the hand count (`docs/arcs/enforcement-arc.md:599`); these four stay as Phase 6's pinned rows until then |

No NEEDS-AUTHOR.

**Position sweep:** not applicable. The row adds gate mutants and designs no
primitive that builds, formats, parses, frees, indexes or crosses.

## 6. The mint packet

- **Elements:** one. The four mutants share an anchor, a file, a block and a
  diagonal, and each pin is read against the others.
- **Band:** `E184-E189` is spent; an arc with no band takes the next free
  number tree-wide (`docs/decisions/decision-lane-split.md:31-35`, `:60-62`).
  The highest minted at `e7640772` is `E369`; `pack.py --mint` recomputes it.
- **Catalog row:**

`| E<NN> | **The linear-binder rule's body falsified in Phase 6**: four arm mutants of linear-binder-bad in tools/test/linear-mint.sh's mutant block, each built over a scratch lib/ and pinned on its full red set: the omega arm off (the five omega refusals of sections B and C red, neither zero row), the zero arm off (the two zero rows red, no omega row), the q1 arm refusing (the q1 admits red), and the linearity read replaced by true (the non-linear admits red); the rule-off mutant is dropped as subsumed by each split arm; the file's residue comment names what stays uncovered | law | Ammann, Delamaro and Offutt's dynamic subsumption (MUTMINIMAL) and the sufficient operator set (MUTSUFFOPS), FD-73 | published-pattern | requirement 6: the eleven Phase 6 rows that judge E159's binder rule were reddened by no mutant (linear-mint.sh:417-422). A slice of enforcement/N45; infer-let2's site is checker-core/CK25's. Designed by enforcement/N85 | SH |`

- **Ledger row:**

`| E<NN> | linearity | design | Phase 6 mutants of linear-binder-bad's body: omega arm off, zero arm off, q1 arm refusing, read replaced by true, each a mut_row with a measured full red set after M5 in linear-mint.sh; residue comment updated | enforcement/N85, enforcement/N45, E159, checker-core/CK25 | SH |`

- **Size:** two files. `tools/test/linear-mint.sh`, about 45 lines: four
  `mut_row` blocks of 3 to 6 lines each plus their pins (the q1-arm and
  read-replaced pins run to tens of rows each, measured by the first run), and
  the residue comment at `:417-422` rewritten. `docs/definitions/bug-classes.md`,
  the M cells of the rows that cite the binder refusals (`:51`, `:53`, `:75`)
  gain the four names where they read the rule, a few lines. Basis: M1 to M5 are 42 lines over `:466-507`. The build runs
  Phase 6 alone, once to measure the pins and once to confirm, under
  `tools/contain/contain.sh`.
- **Related:** [[arcs/enforcement-arc]] `N45`, `N44`, `N49`;
  [[arcs/checker-core-arc]] `CK25`, `CK63`; FD-73.

Every `E#` named here is already minted. The owed per-site fixture is
`checker-core/CK25`.
