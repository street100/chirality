---
row: enforcement/N85
arc: enforcement
title: a mutant of `linear-binder-bad`'s body (the kernel's linear-binder rule) is named and run in Phase 6, so the rule's gate row can fail: found by `checker-core/CK63`'s design, which removes the uncalled restatements in `typing/effects` and leans on the kernel's twin being falsified (Phase 36 M1 and M2 cover the seat and the row; nothing covers this body). Requirement 6. **Blocking condition**: none
kind: law
origin: new
req: 6
status: audited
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
| `refuse` reds a row on acceptance and on a refusal for another reason; `admit` reds a row on any `load:` error | `tools/test/linear-mint.sh:81-92`, `:100-108` | IMPLEMENTED | every refuse and admit row |
| the fixtures' shared prelude: `CAP` declares `(extern burn (=> (1 c Cap) Unit))` ahead of every row that uses it, a linear binder at 1 | `tools/test/linear-mint.sh:134-137` | IMPLEMENTED | every `CAP` row of A to E |
| the loader stops at the first refusal: `LoadR` carries one `Reason` | `lib/module/loader.chiral:64`; extern and declare types are judged by `infer` (`:647`, `:423`) | IMPLEMENTED | every load |
| the mutant block: a leg re-runs the whole file under the mutant compiler, each `mut_row` pins the full red set, BUILD:fail and INERT score red, the base red set asserted empty | `tools/test/linear-mint.sh:404-416`, `:423-508`; `mutant_build` at `tools/test/mutant.sh:130-155` | IMPLEMENTED | Phase 6 on every suite run |
| M1 to M5: three target `qtt.chiral`, M4 the lam binder's usage audit, M5 the let binder's | `tools/test/linear-mint.sh:466-507` | ENFORCED for those rows | Phase 6 |
| the file's own residue comment: sections A, B and C and the two `runs` controls, "twenty-two of the thirty-two rows" | `tools/test/linear-mint.sh:417-422` | named residue | nothing |
| Phase 36 M1 and M2: the seat refusal off, erased positions keep the ambient | `tools/test/membrane.sh:231`, `:237` | ENFORCED for the seat | Phase 36; neither touches this body |
| `enforcement/N45`: a run falsifier for each counted gate row no mutant reddens, `linear-mint.sh`'s 22 among them; its hand mutants are the first rows `N49` derives | `docs/arcs/enforcement-arc.md:599` | open, unminted | nothing yet |
| `enforcement/N49`, `E211`: the derived mutant set per refusal profile, kernel first, fixtures from `E210`'s kernel index; its candidates add arm select to FD-73's operators | `docs/arcs/enforcement-arc.md:603`; `docs/elements/specs/E211-mutant-derive-SPEC.md:26-30` | specced | nothing yet |
| `checker-core/CK25`: `infer-let2`'s `r-linear` site has no dispatched fixture; Phase 6's let rows reach the checking twin | `docs/arcs/checker-core-arc.md:225` | open, unminted | nothing yet |
| `checker-core/CK63`'s question 4 registered this row | `docs/arcs/parts/checker-core-CK63.md:60`, `:210` | designed, `E324` minted | |
| bug-classes M cell for use-after-free names the usage-audit mutants and no binder-rule mutant | `docs/definitions/bug-classes.md:51` | | |

Of section B's eight rows, M5 reddens two (`:203`, `:208`); of section C's six,
M4 reddens one (`:238`). The other eleven rows of B and C judge this rule, and
no mutant reddens them. Section A's five rows judge the extern-arrow rule
(`ty-crosses` and the registries) and stay outside this rule's body.

The file's residue comment is short by its own count. M1 to M5's pins hold ten
rows (`:203`, `:208`, `:238`, `:300`, `:308`, `:327`, `:342`, `:370`, `:374`,
`:379`), so the 22 reddened by nothing are A's five, B's six, C's five, the two
`runs` controls, and four direction controls of E and F that no pin holds
(`:316`, `:334`, `:386`, `:389`). The comment names the first four groups,
which are 21 rows less M4's and M5's three.

**Prior art.** FD-73 (`records/findings.md:2818`) pins the fork. Ammann,
Delamaro and Offutt's dynamic subsumption drops a mutant every test killing
another also kills (MUTMINIMAL, `records/findings.md:2824`), and FD-73's
operator row lists the rule-disable mutant per refusal site with ROR, LCR, AOR,
UOI and statement deletion (MUTSUFFOPS, `records/findings.md:2842`); `N49`'s
row adds arm select as the statement-deletion analog
(`docs/arcs/enforcement-arc.md:603`). Google mutates per changed line, at most
one mutant a line (MUTGOOGLE, `records/findings.md:2830`); that tiering is
`N44`'s. No source FD-73 read measures a type checker's refusal code
(`records/findings.md:2855`), so the pins this row writes are a measurement of
their own.

## 3. The delta

Three mutants of the one-line body and their pinned red sets, in Phase 6's
existing mutant block. Nothing else is missing: the leg, the pin grading, the
build and the INERT check exist (`linear-mint.sh:423-464`).

The candidates, by `N49`'s operators, over
`(case q ((q1) false) (_ (is-linear s v)))`, with each one's predicted red set
among the eleven:

| mutant | replacement | predicted red among the eleven | rows it alone reddens |
|---|---|---|---|
| rule off | `(_ false)` | the seven refusals of B and C | none |
| ω arm off | `((q0) (is-linear s v)) ((qw) false)` | B `:173`, `:178`, `:183`; C `:219`, `:224`; nothing else in the file | none |
| 0 arm off | `((q0) false) ((qw) (is-linear s v))` | B `:190` (the outer binder's usage audit refuses instead, another reason); C `:229`; nothing else in the file | none |
| q1 arm refusing | `((q1) (is-linear s v))` | every `CAP` row of the eleven, refused at `burn`'s `(1 c Cap)` before the judged binder: `:173`, `:178`, `:183`, `:190`, `:196`, `:219`, `:229`, `:234` | none |
| read replaced | `(_ true)` | every row with an ω or 0 binder of any type ahead of its judged one: `:173`, `:178`, `:183`, `:190` and `:196` at `mint`'s `I64` parameter, `:213`, `:234` and `:243` at an `I64` parameter of `compile-main` or `id2`; `:224` turns on how `ICap`'s index is judged | `:213`, `:243` |

No row's "alone" column holds a refusal, because every refusal is reddened by
two mutants; the column that decides a drop is subsumption. Reading the kill
sets over the whole file:

- **Rule off drops.** The ω-arm and 0-arm mutants each redden a subset of its
  rows, so each dynamically subsumes it (MUTMINIMAL).
- **q1 arm refusing drops.** The 0-arm mutant reddens `:190` and `:229` and
  nothing else, and the q1-arm mutant reddens both at `burn`, which `CAP`
  declares ahead of each judged binder; the loader stops at its first
  refusal (`loader.chiral:64`), met in source order. `:190` is red under it
  in either order, since `f` binds `(1 c Cap)` too. So the 0-arm mutant subsumes it. Its kills of the q1
  admits `:196` and `:234` run through `burn` as well, never through the let
  or parameter those rows bind, so it buys no row a falsifier the read mutant
  lacks.
- **ω arm off, 0 arm off and read replaced stay.** None of the three has a
  kill set inside another's: the ω arm's holds `:219`, which the read mutant
  leaves green (its first refusal, `sink`'s ω `Cap`, carries the wanted text);
  the 0 arm's holds `:229`, green under the read mutant for the same reason;
  the read mutant's holds `:213` and `:243`, which no other candidate reaches.

Together the three redden all eleven: the ω arm five, the 0 arm two, and the
read mutant the remaining four (`:196`, `:213`, `:234`, `:243`). The read
mutant's full red set is most of the file's rows, since nearly every fixture
binds an `I64` at ω; it is measured at build. The predicted sets are a reading
of the fixtures and the first run confirms or corrects them. A measured set
that breaks a subsumption above, or leaves one of the eleven green, goes back
to this design by `revisit` before the row lands.

**Verdict:** a real delta, three `mut_row` blocks and their pins, plus the
file's residue comment brought to what stays uncovered.

## 4. The shapes

### Shape A: three hand mutants in Phase 6's block
- **Form:** three `mut_row` calls after M5 in `tools/test/linear-mint.sh`, file
  `lib/typing/kernel.chiral`, count 1, anchor the body's `case`, each pinned on
  its measured full red set. The ω-off and 0-off pins form a diagonal as M1 and
  M2 do (`:412-415`): the ω pin holds the five ω rows and neither 0 row, the 0
  pin the reverse.
- **Costs:** three more compiler builds and three more legs per Phase 6 run, on
  top of today's five. Unmeasured; the build measures Phase 6's wall before and
  after.
- **Forbids:** a body edit to `linear-binder-bad` that drops the ω or 0 arm or
  ignores the type, passing the suite. An edit refusing at 1 is caught through
  the subsumption: it reddens every row the 0-arm pin holds.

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
(`linear-mint.sh:404-410`) and five rows already use it; the only open choice
was which mutants, and FD-73's subsumption rule settles that. Shape B differs
in where the record sits and Shape C does not meet requirement 6. The row is
`direct`.

## 5. The call

- **Chosen:** Shape A, `direct`. It is complete for one rule: the eleven rows
  of B and C that judge `linear-binder-bad` each get a killing mutant. `N45`
  keeps the rest of `linear-mint.sh`'s 22 (section A's five, the two `runs`
  controls and the four E and F direction controls of §2) and
  `profile-target.sh`'s eleven, and its own text makes hand mutants the first
  rows `N49` derives (`docs/arcs/enforcement-arc.md:599`), so a per-rule slice
  is the form it already expects.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is this `N45`'s work? | RESOLVED | A slice of it: `N45` names `linear-mint.sh`'s 22 (`docs/arcs/enforcement-arc.md:599`); this row takes the eleven that judge one rule and leaves the other eleven. Homing a row is clerical; the mint session appends a ⚑ to `N45` stating its count drops by these eleven. The read mutant's pin also holds rows of other rules (A's `CAP` rows, the `runs` controls, E and F's direction controls), reddened at an unrelated `I64` binder; those are listed for `N45` to weigh and not claimed here |
| 2 | Which mutants? | RESOLVED | `N49`'s candidates (`docs/arcs/enforcement-arc.md:603`), FD-73 M1 with arm select, reduced by FD-73 M4's dynamic subsumption (`records/findings.md:2842`, `:2845`): rule off subsumed by each split arm, q1 arm refusing by the 0 arm (§3) |
| 3 | Keep the read-replaced mutant, whose red set is most of the file? | RESOLVED | Kept: no other candidate's kill set lies inside its own (§3), so FD-73 M4 keeps it, and it is the only body mutant that reddens `:213` and `:243` (requirement 6, `docs/arcs/enforcement-arc.md:376`) |
| 4 | `infer-let2`'s call site: a fault there alone is unkilled, since Phase 6's let rows reach `check-let2` | DEFERRED(`checker-core/CK25`) | `CK25` owns the fixture (`docs/arcs/checker-core-arc.md:225`); `E211`'s rule-disable mutant per refusal site owns the site mutant. A body mutant moves all three sites at once and says nothing per site |
| 5 | `is-linear`'s own arms (the registries) | DEFERRED(`enforcement/N45`) | Outside this body and shared by three callers; Phase 45's M1 covers the `ldatas` registration (`docs/definitions/status-ledger.md:210`); the rest is `N45`'s, with section A |
| 6 | Cost of three more builds per run | RESOLVED | Cost exempts no row (`records/author-calls.md:549`); a tier move is `N44`'s. The build measures and reports Phase 6's wall |
| 7 | When `E211` runs | RESOLVED | Its derived set replaces the hand count (`docs/arcs/enforcement-arc.md:599`); these three stay as Phase 6's pinned rows until then |

No NEEDS-AUTHOR.

**Position sweep:** not applicable. The row adds gate mutants and designs no
primitive that builds, formats, parses, frees, indexes or crosses.

## 6. The mint packet

- **Elements:** one. The three mutants share an anchor, a file and a block, the
  ω and 0 pins form a diagonal, and each pin is read against the others.
- **Path:** `direct`. §4 finds the form settled by the block at
  `linear-mint.sh:404-415`, so the row mints and goes to implement with no
  SPEC (`docs/definitions/working-discipline.md:168-171`).
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md:31-36`);
  under the overlap ruling an arc mints the lowest number free tree-wide
  (`:44-55`), and an arc with no band still mints (`:60-62`). The highest
  minted at `e7640772` is `E369`; `pack.py --mint` allocates.
- **Catalog row:**

`| E<NN> | **The linear-binder rule's body falsified in Phase 6**: three mutants of linear-binder-bad in tools/test/linear-mint.sh's mutant block, each built over a scratch lib/ and pinned on its full red set: the omega arm off (the five omega refusals of sections B and C red, neither zero row), the zero arm off (the two zero rows red, no omega row), and the linearity read replaced by true (both q1 admits and both non-linear admits among its red set); the rule-off mutant and the q1-arm-refusing mutant are dropped as dynamically subsumed; the file's residue comment names what stays uncovered | law | Ammann, Delamaro and Offutt's dynamic subsumption (MUTMINIMAL) and the sufficient operator set (MUTSUFFOPS), FD-73 | published-pattern | requirement 6: the eleven Phase 6 rows that judge E159's binder rule were reddened by no mutant (linear-mint.sh:417-422). A slice of enforcement/N45; infer-let2's site is checker-core/CK25's. Designed by enforcement/N85 | SH |`

- **Ledger row:**

`| E<NN> | linearity | design | Phase 6 mutants of linear-binder-bad's body: omega arm off, zero arm off, read replaced by true, each a mut_row with a measured full red set after M5 in linear-mint.sh; residue comment updated | enforcement/N85, enforcement/N45, E159, checker-core/CK25 | SH |`

- **Size:** two files. `tools/test/linear-mint.sh`, about 45 lines: three
  `mut_row` blocks of 3 to 6 lines each plus their pins (the read-replaced pin
  runs to most of the file's rows, measured by the first run), and the residue
  comment at `:417-422` rewritten to the 11 rows that remain.
  `docs/definitions/bug-classes.md`, the M cells of the rows that cite the
  binder refusals (`:51`, `:53`, `:75`) gain the three names where they read
  the rule, a few lines. Basis: M1 to M5 are 42 lines over `:466-507`. The
  build runs Phase 6 alone, once to measure the pins and once to confirm,
  under `tools/contain/contain.sh`.
- **Related:** [[arcs/enforcement-arc]] `N45`, `N44`, `N49`;
  [[arcs/checker-core-arc]] `CK25`, `CK63`; FD-73.

Every `E#` named here is already minted. The owed per-site fixture is
`checker-core/CK25`.

## 7. Design audit, 2026-11-19

`pipeline-audit` at DESIGN level, at `a504811f`. **Verdict: PASS.** No FLAG.
Not minted in this run; the mint is serial and the session's.

**What holds.** The rule at `kernel.chiral:379-380`, its three call sites and
the anchor's single occurrence; `r-linear` over the let and pi subjects is
built only at those sites (`:1169`, `:1264`, `:1352`). Each of the eleven rows'
fixtures was read: the ω-arm and 0-arm red sets are exact over the whole file,
since both mutants only weaken a refusal and no other row binds a linear value
at ω or 0. M4's pin (`:238`, `:342`, `:379`) and M5's (`:203`, `:208`, `:300`,
`:308`, `:327`, `:370`, `:374`) hold none of the eleven. No mutant of this body
exists in `tools/test/`, so check 2 finds no phantom. `direct` is the
working-discipline outcome for a form the tree settles, and the block fixes
the form. Requirement 6, the ruling at `author-calls.md:549`, FD-73's rows,
`N45`, `N49`, `CK25`, `CK63` and the bug-classes cells read as cited. The
catalog row is the first placeholder row of §6, seven cells as `E365` to
`E369` carry; the ledger row has six. Neither the packet nor the prose
escapes a backtick.

**FIXes, in place.** (1) §3's table read "predicted kills among the eleven"
but gave the q1-arm and read mutants only their target rows; both redden most
of the eleven, the q1-arm mutant at `CAP`'s `burn (1 c Cap)` and the read
mutant at the fixtures' ω `I64` parameters. (2) With those sets, the 0-arm
mutant dynamically subsumes the q1-arm mutant, and the read mutant also
reddens `:196` and `:234`, so the design's own rule (Q2, Q3) drops it as it
dropped rule off; four mutants became three through §3 to §6, the catalog and
ledger rows included. (3) Q3 assumed the read mutant might be subsumed by the
q1-arm mutant; neither kill set lies inside the other. (4) FD-73's operator row
(`findings.md:2842`) lists no arm select; that is `N49`'s addition (`:603`). (5)
Q1's ⚑ to `N45` dropped the count by every row the pins hold, which would claim
A's rows and the `runs` controls the read mutant reddens incidentally; it now
drops by the eleven. (6) The file's residue is 22 rows including four E and F
direction controls, not A, B, C and `runs` alone; §2 and §5 say so. (7)
Citations: `mutant_build` ends at `mutant.sh:155`, the diagonal comment is
`linear-mint.sh:412-415`, the shape paragraph `:404-410`, the band ruling
`decision-lane-split.md:44-55`. (8) §6 now carries the `direct` path line the
element-design charter asks for. §2 gained the `CAP` prelude, `admit`'s grading
and the loader's single reason, which the predicted sets rest on.

**Prior art.** FD-73 is the pin; no new source was needed. The read mutant's
near-total red set is the case FD-73's MUTMINIMAL warns inflates a score; it is
kept for coverage of two rows, not counted toward a score.

**Next:** `python3 tools/pack/pack.py enforcement/N85 --mint`, then implement.
