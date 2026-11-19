---
row: enforcement/N11
arc: enforcement
title: every gate row names a mutant that is actually run, checked mechanically rather than per gate by hand
kind: tool
origin: new
req: 6
status: audited
updated: 2026-11-19
---

# enforcement/N11: every gate row names a mutant that is actually run, checked mechanically

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** after every suite run, a check that no gate script wrote reads
  what each gate printed beside `N48`'s and `N49`'s derived sets, and prints a
  counted row that no run mutant turned red as gated, unproven, never enforced.
  Today that judgment exists only as hand audits in [[records/gate-audit]], and
  each one went stale the day it was taken.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:376`), "**Every gate row names a mutant that
  is actually run.**" The row owns `GAP-03` (`records/lenses/gaps.md:33`,
  `owner: enforcement/N11` at `:44`), closed on the author's 2026-09-06 note
  *"native tests and harnesses. Carried with GAP-02: a native harness is what
  makes a mutant checkable mechanically"* (`:37`).
- **Goal:** [[goals/enforcement]], condition 4 (`docs/goals/enforcement.md:52-60`),
  which names this row at `:58`. ⚑ Audit 2026-10-04: cited `:36-38` and `:373` above, and quoted *"No row serves this"*, which the goal no longer holds.
- **The call on condition 4 is ruled.** `records/author-calls.md:99` asked
  whether condition 4 quantifies over gate rows or over bug classes, and the
  author ruled 2026-10-01, *"(a) Gate rows; classes are cond. 1"*. So:
  - *Rows.* The mechanism below is the whole deliverable.
  - *Classes.* Condition 1's, served by `enforcement/N21`
    (`docs/arcs/enforcement-arc.md:575`), which rolls a class up from `N48`'s
    premise census and `N49`'s kill matrix and names no input from this row's
    trace. The `class=` field this row reserved, so that either ruling cost no
    format change, has no reader, and the trace drops it.
  ⚑ Audit 2026-10-04: read `:98` at `unreviewed`, the field reserved, and `N21`
  at `:552`; the call was ruled before this part's 2026-10-03 revisits.

## 2. What the tree holds

Measured 2026-09-29 at `271c712`, with the author's working tree as left.
Every `file:line` below was opened this run. ⚑ Audit 2026-10-04: re-opened at `290cd3e`. Moved since: `run-tests.sh:397` is `:414`, `linear-mint.sh:434` is `:437`. Grown since: the helper grep reads 36 in 22 scripts, the header-map grep 11, and `mutant.sh` reaches five dispatched phases, `membrane.sh:192` (phase 36) and `extern-honesty.sh:53` (phase 37) added. The five `N ok, M FAIL` phases and `run-tests.sh:134-138` are unchanged.

- **Bank:** [[banks/verification]] shard 7, *expectation provenance and the
  run-the-mutant rule*, reads **DOCS ONLY** outside the native floor
  (`docs/banks/verification.md:260-264`). The rule's home is
  `docs/definitions/testing-floors.md:287-292`: a gate row must name a
  mutant that falsifies it, *"and the mutant must be RUN"*. The bank's
  one-line form is at `docs/banks/verification.md:95-97`. No bank shard holds
  a mechanical check of the rule, and this run builds none. The concept sits
  in shard 7, and its build-state line is the gap this row sizes.

### Reading 1: the suite, taken

`bash tools/test/run-tests.sh`, 4m44s wall, exit 0:
`assertions: 441 passed, 0 failed`, `compile-only: 96 roots built, 0 failed`,
`gate PASSED`. That reproduces the brief's figures.

**The 441 is short by 50.** `run_phase` reads a phase's count with
`grep -oE '[0-9]+ passed, [0-9]+ failed'` and adds nothing when the grep finds
nothing, with no `else` (`tools/test/run-tests.sh:134-138`). Five dispatched
phases print `N ok, M FAIL` instead: `apply-word.sh:290`,
`capture-fields.sh:257`, `defunc-blame.sh:364`, `apply-spine.sh:358`,
`crypto.sh:401`. Their 11 + 9 + 11 + 11 + 8 = 50 rows run and gate by exit
code, and the assertion count omits them. The log holds **491** `ok` lines
against the reported 441, and the 19 tallies that do parse sum to exactly 441.
The tally reads nothing from those five phases and reports that as nothing to
add, which is the shape `ledger-lint` checks AM and AL had until `fa4461a` and
`fe5fd88`.

### Reading 2: the inventory the brief asks for

Rows counted by their printed labels. Session script `inv.awk` over the suite
log; the rule: a counted `ok` line is a *mutant row* when its label starts
`M<n>` or carries `reddens`, `RUN:`, `mutant`, `poison` or `mutat`, else a
*base row*.

| measure | count |
|---|---|
| `ok` lines in the dispatched phases, phase 1 and the registration witness | 491 |
| mutant rows | 196 |
| base rows | 295 |
| mutant rows that print the observed red set (`G1:bad …`, `RUN: 'ok bad …'`, `reddens exactly [...]`) | 46 |
| mutant rows that print a count only (`1 row(s) red, exactly the pinned ones`) | 39 |
| mutant rows that print neither | 111 |

The label rule is itself a heuristic. `syscall-manifest.sh`'s four poison rows
(`tools/test/syscall-manifest.sh:113-121`) carry none of the markers and count
as base rows. That a script is needed to guess which rows are mutants is the
measurement: **no format in the tree says which row a mutant reddened**, so the
fraction of the 295 base rows with a run mutant cannot be read off the suite's
output today. It can be read for the 46 lines that print a vector, and the fold
over those reproduces three hand audits exactly:

| phases | fold over the printed vectors | the hand record it matches |
|---|---|---|
| 4, `profile-target.sh` | 11 of 34 base rows in no pinned red set | GA-04's *"eleven rows are reddened by nothing"* (`records/gate-audit.md:145`), carried on as PRB-56, `OPEN`, `unreviewed` (`records/lenses/problems.md:784`) |
| 6, `linear-mint.sh` | 22 of 32 in no pinned red set | GA-07's *"Ten of the thirty-two rows now have a falsifier"* (`records/gate-audit.md:174`), whose state reads `FIXED` |
| 25 to 28 | one row reddened by no mutant, `defunc-blame.sh` R1 | the script's own header, `R1 … graded, unfalsified` (`tools/test/defunc-blame.sh:29`) and `:96-98` |

So at least **34 counted rows carry no run mutant today**, inside a suite that
reads green, and GA-07's `FIXED` covers ten of its thirty-two.

**Mutants that run under no dispatched phase.** Three `PEND` gates carry
mutants the suite never executes: `shape-census.sh` eight
(`tools/test/shape-census.sh:34-46`), `opt-census.sh` four, `tal-check.sh`
three. The registration witness names all three as outside the table
(`registration.sh` output this run: `7 of 29 scripts are outside the dispatch
table by their own declaration`). `mutant.sh`'s matrix is PRB-55, `OPEN`,
`owner: none` (`records/lenses/problems.md:770`).

### Reading 3: the rule is re-implemented per script

`grep -nE '^[a-z0-9_]*(mutant|mut|mutlib|poison)[a-z_]*\(\)' tools/test/*.sh`,
excluding `mutant.sh`: **36 helper definitions in 20 scripts.** Three scripts
source the library instead (`check-cli.sh:118`, `profile-target.sh:220`,
`linear-mint.sh:434`). Ten scripts carry a header map from row to mutant in the
form `[M1,M2]` (`grep -cE '^#.*\[(M[0-9]+[a-z]?[, ]*)+\]'`). A map is a claim:
GA-21 found `matcher.sh`'s `[M4-adjacent]` beside a row M4's own pin leaves
green (`records/gate-audit.md:310`). One dispatched phase carries no mutant by
declaration, `transport.sh:34-37`.

| what exists | where | rung | reached by |
|---|---|---|---|
| the rule, stated | `docs/definitions/testing-floors.md:287-292` | DESIGNED | every gate author, by hand |
| the four silent failures, closed by assertion in one library | `tools/test/mutant.sh:39-57` | IMPLEMENTED | three dispatched phases |
| the full-line pin: a mutant's row pins the whole verdict, computed by the function that graded the base | GA-18, `records/gate-audit.md:283`; e.g. `tools/test/apply-word.sh:255-258` | ENFORCED where used | about ten scripts |
| the two-sources witness: directory against dispatch table, one declaration bit living in the file it describes | `tools/test/registration.sh:22-40`, `:103-104` | ENFORCED | `run-tests.sh:397` after the table |
| a counted loop, so a loop whose body never ran is a FAIL | `registration.sh:57-60` (GA-19) | ENFORCED | registration M1 |
| needles assembled, so the checker's own source cannot satisfy its check | `registration.sh:77-82` | ENFORCED | registration |
| native: a `Gate` cannot be built without a `MutRun` | `lib/evidence/test-floor.chiral:394-396`, `:534` | IMPLEMENTED | Phase 2 only |
| the native type's limit: one `MutRun` per gate, public constructors | `test-floor.chiral:399-406`, `:423-425`; `docs/definitions/testing-floors.md:389-390` | stated | nothing |
| the per-row verdict vector N10's port protocol asks for | `docs/arcs/parts/enforcement-N10.md:237-242` | DESIGNED | nothing |
| the hand audit | [[records/gate-audit]], 26 rows; three passes in 2026-09-04 and -05 | record | nothing re-derives it |

### Reading 4: N10's witness, and whether this is the same mechanism

`docs/arcs/parts/enforcement-N10.md` (`87b41e6`) claims four things
(`:228-246`): a native judge floor, registration moved native with a reach row
over judge programs, a reach census, and a port protocol whose clause (a)
has the shell gate and the native judge agree *"row for row"* over *"the base
tree and every mutant the shell gate names"*. Registration's subject is the
dispatch table. This row's subject is the per-row verdict under each mutant.
The two meet at one artifact: clause (a) needs a per-row vector per mutant,
and nothing prints one uniformly today (Reading 2). **Two mechanisms, one
data format.** §5 draws the line.

## 3. The delta

**Verdict: a real delta, three parts.**

1. **A trace.** Each gate prints, from the helper that grades it, one base
   line, each row with the line that grades it, and one line per mutant carrying the mutant's name, whether it matched
   and built, and the observed vector over the gate's row ids. Today 111 of
   196 mutant rows print no vector and 39 print a count, and row ids are
   unstable labels in about half the scripts.
2. **A fold.** A witness no gate wrote reads the same run's phase logs beside `N48`'s required
   gate set and `N49`'s required mutant set and live census, and reddens on: a counted row in no
   run mutant's red set with no declaration; a stale declaration, its row gone or now reddened by a
   run mutant; a declaration with no reason or no owning row; a required gate absent; a required mutant
   unrun; a live mutant with neither an owed fixture nor an equivalent entry; a phase log with no trace
   and no declaration; a log with no parseable tally, Reading 1's 50 rows, convicted on its first run.
3. **A declaration.** One `no-mutant` entry per unmutated row, a `GjEntry` of site, reason and owning row in a declared residue
   module read by E208's `gj-residue` (§7 item 4). It explains the row and exempts none:
   the row prints gated, unproven, never reads as enforced, and owes a run mutant, whose cost picks only
   its tier. `defunc-blame.sh` R1, `transport.sh` and GA-08's `(memory ...)` rows are the cases today.

Not in the delta: running mutants (each gate runs its own, `N49` runs the derived set, and the
fold reads both), deriving either set (`N48`, `N49`), and the `PEND` gates' dispatch (author-held).

## 4. The shapes

### Shape S, parse the static maps
- **Form:** read the `[M…]` header maps and check that each row lists a mutant
  and that the mutant's name appears in a helper call.
- **Costs:** one script, no gate changes.
- **Forbids:** nothing about running. It reads claims, ten scripts carry them,
  and GA-21 measured one lying. It has exactly the shape this row exists to
  remove. Refused.

### Shape R, re-execute every mutant from outside
- **Form:** a meta-harness applies every declared mutant and re-runs the phase
  under it, the `mutant.sh --matrix` shape.
- **Costs:** 3m00s for seven mutants (GA-01, `records/gate-audit.md:102`);
  196 mutant rows would multiply the suite's 4m44s several times. It also
  re-implements each gate's mutation and so drifts from it.
- **Forbids:** a gate lying about a mutant it ran. That lie is already closed
  per gate by the full-line pin (GA-18). Refused on cost and duplication.

### Shape T, trace and fold
- **Form:** Part 1's trace from every helper, Part 2's fold as a witness that
  runs after the table in `run-tests.sh` on registration's route (GA-24's
  reason: a witness under its own `run_phase` line cannot fire), Part 3's
  in-file declaration. **The view** is `docs/decisions/decision-census-gates.md:48-51`'s, since the witness counts sites and accounts each as fixed or declared (`:32-34`): on failure a tree, directory, then gate script, then `file:line` (a row's grading line or a `no-mutant:` line; the script alone for a log with no trace or no tally; a derived-set item under the site `N48` and `N49` key it), holding only the blocking items, each with why it is iffy and its one fix, the `no-mutant:` line to add or delete, the field to fill, or the mutant or fixture owed; on a pass the full tree, each node's rows enforced and rows gated unproven with the change since the last dated reading, which the witness writes and no hand edits (`:44`). ⚑ 2026-10-03: the design printed verdict lines and no view until the revisit `decision-census-gates.md:64-68` owes every counting gate.
- **Trace, one grammar:** `trace base <row>@<line>:<ok|bad> …`;
  `trace mutant <name> matched=<n> built=<yes|no> <row>:<ok|bad> …`, each `<name>` stable across commits and unique within its phase, since E209's ledger key names it (`docs/arcs/parts/enforcement-N38.md:330`);
  printed from the observed vector, so a green run and the fold
  read the same evidence the gate graded. The grammar's parser is a `lib/evidence/` module the witness and E209's judge both import, since a `.prog` cannot be imported (`MAP.md:30`); this row's SPEC names it (`enforcement-N38.md:330`, `:348`). ⚑ Audit 2026-10-04: `[class=<id>]` dropped on Q4's ruling; the stable name and the parser's home are the seam E209 asks for.
- **The witness's own falsifiers,** each pinned on its full verdict line and
  run over copies of the real run's logs:
  - W1: every mutant trace line deleted in turn; the reddened set equals the rows
    that line alone covered, and the loop count equals the trace-line count;
  - W2: a trace at `built=no` or `matched=0`, which must cover nothing;
  - W3: an inert mutant whose vector equals base, which covers nothing;
  - W4: a phase log with its trace removed, which must redden;
  - W5: an empty log set, which must redden. The witness asserts it read one
    log per dispatch line, counted by registration's own `dispatched`;
  - W6: a `no-mutant:` line with its reason stripped, one with its owning row stripped, and one naming a row a run mutant reddens or no base line holds, each of which must redden;
  - W7: a trace naming a row absent from its base line;
  - W8 to W10: a required gate dropped from the run, a required mutant left unrun, and a live mutant with its owed fixture and equivalent entry both removed, each of which must redden.

  W4 and W5 are what keep the witness off AM's and AL's shape. A run that reaches no verdict reads red.
- **Costs:** one trace function in the judge floor, called by each native judge's mutant row, and one edit per grading helper in the 24 shell gates that carry mutants (§7 item 5); stable row
  ids where a script has none; the trace parser in a `lib/evidence/` module; one native judge on N10's floor, raw `.chiral` with `.port` crossings, built by the promoted binary and
  outside the compiler's closure; its derived-set half lands after `N48`'s and `N49`'s elements, whose sets it reads, and the rest does not wait (§7 item 6).
- **Forbids:** a counted row with no run mutant and no declaration with its reason and owning row; a
  stale or unowned declaration; a stated reason reading as enforced; a required gate or mutant missing from the run; a gate that stops printing its trace;
  a tally format the suite cannot read. All wanted.

### Shape N, per-row `MutRun` on the native floor
- **Form:** every gate a `Gate` value, with `Gate`'s single `adequacy` field
  (`test-floor.chiral:534`) widened to one `MutRun` per check.
- **Costs:** the whole tier ported, which is `N39`'s programme on N10's floor;
  N10's Q5 holds no port on `J1` (`docs/arcs/parts/enforcement-N10.md:275`).
- **Forbids:** omission per row by construction. It inherits the floor's
  forgeability (`test-floor.chiral:399-406`). This is the endpoint, and it
  waits on every port. Deferred, and the trace is the evidence format a
  port carries over.

## 5. The call

- **Chosen:** Shape T, its fold a native judge on N10's floor (Q5). It is the
  one shape that reads what was run and ports no gate to do it. It also supplies the
  per-row vector N10's port protocol clause (a) otherwise has to invent.

**The line against N10.** This row owns the trace grammar, the coverage fold
and the `no-mutant:` declaration. N10 owns the judge floor, registration's
port, the reach census and the port protocol, and its clause (a) consumes this
row's traces as the two vectors it compares. Neither row claims the other's
file. The witness is the floor's second consumer, a judge beside registration's,
and registration gains nothing from this row. `N48` and `N49` own the derived sets; this row owns the blocks on them.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What counts as a gate row | **RESOLVED → a row the suite's assertion line counts** | `run-tests.sh:447` prints the count. Phase 2 grades itself through E168's per-gate `MutRun` and Phase 7 *"asserts nothing"* (`:450`), so both stay outside. ⚑ Audit 2026-10-04: cited `:430` and `:433` |
| 2 | Where the witness runs | **RESOLVED → after the table, by `run-tests.sh` itself, no phase number** | GA-24's reasoning, `registration.sh:1-11`; `run-tests.sh:397-419`. ⚑ Audit 2026-10-04: cited `:380-397` |
| 3 | Trace from the pin or from the observation | **RESOLVED → the observation** | GA-18, retired to LIM-14 at `accepted` (`records/lenses/limits.md:187`): the want is computed by the function that graded the base; a trace of the pin would be a second copy of a claim |
| 4 | Does condition 4 quantify over rows or classes | **RESOLVED → gate rows** | ruled 2026-10-01, *"(a) Gate rows; classes are cond. 1"* (`records/author-calls.md:99`). The class fold is `enforcement/N21`'s under condition 1, and the `class=` field reserved for the other reading is dropped. ⚑ Audit 2026-10-04: read DEFERRED to `:98`, which is a different row |
| 5 | Does GAP-03's note, *"a native harness is what makes a mutant checkable mechanically"* (`records/lenses/gaps.md:37`), require this witness to be native, which sequences it behind N10's element and N10's three open calls? | **RESOLVED → yes; native, the second consumer of N10's judge floor, no shell witness first** | ⚑ 2026-10-03: read NEEDS-AUTHOR until the author ruled the session's derivation, *"1-5 are good"* (`records/author-calls.md:548`). Every gate is chirality (`:545`, `:546`), and N10's three blocking calls are ruled (`:545` to `:547`), so the floor is no longer the long wait the question assumed. The witness is a judge on that floor, built by the promoted binary, its import closure holding no module that defines what it judges (`docs/arcs/parts/enforcement-N10.md:217-222`), and it builds after N10's element. The gates whose traces it folds stay shell until `N39` ports them. Read a shell witness file beside `registration.sh` landing ahead of N10, and corrected to this ruling: §2's N10 cell (blocked), §4 Shape T's and Shape N's costs, §5's chosen line and the line against N10, §6's catalog row, ledger row and size table |
| 6 | Is cost an admissible reason on a `no-mutant:` line, or only impossibility? | **RESOLVED → neither exempts a row: a `no-mutant:` line explains it, the row reads gated and unproven, and cost picks only the tier that runs its mutant** | ⚑ 2026-10-03: read NEEDS-AUTHOR, with declared rows printed `OWED`, neither pass nor fail, until the author ruled *"Gates without mutants are the first basic layer of verification of a program being a provable program, but none are a trust sign. Required focus but so is actual mutants"*, confirmed on the reading that an unmutated gate is reported gated and unproven, only a gate with a run mutant reads as enforced, every gate owes a real run mutant, and cost decides only which tier runs an expensive mutant (`records/author-calls.md:549`). The amounts are derived by `N48` and `N49`, and the tiers are `N49`'s table with `N44`'s triggers (`docs/arcs/parts/enforcement-N49.md:287-296`). GA-04's eleven rows, held on *"measured churn: eleven message-rename mutants and eleven compiler builds"* (`docs/arcs/enforcement-arc.md:459`), and GA-08's, held on a consumer that does not exist, each owe a run mutant and read gated, unproven until one runs. Corrected on the lines the ruling and the row's widening (`docs/arcs/enforcement-arc.md:565`) reach: §1's row, §3's fold, declaration and exclusions, §4 Shape T's falsifiers, costs and forbids, §5's line against N10, §6's catalog row, ledger row and size table, the residue's GA-04 row |
| 7 | Does the witness land red, or with every uncovered row declared | **RESOLVED → it lands with every uncovered row declared, each `no-mutant:` line carrying its reason and owning row; an undeclared row, a stale line or an unowned line blocks** | ⚑ 2026-10-03: read NEEDS-AUTHOR, proposing one `no-mutant:` line per uncovered row with its reason and each `OWED` line as condition 4's residue, until `records/author-calls.md:550` ruled it by derivation from `docs/decisions/decision-census-gates.md:32-46`, not by author words of its own. A declared row reads gated and unproven, never exempt, as Q6 rules (`records/author-calls.md:549`); declaring it accounts for it, so the suite stays green on it, and it is condition 4's residue until a run mutant covers it, when its line goes stale and the witness names it for deletion. At least 34 rows are uncovered today (Reading 2). Corrected on the lines the ruling reaches: §3's fold and declaration, §4 Shape T's W6 and forbids, §6's catalog row, ledger row and size table |

No question stands open, so `status: draft`: Q4 to Q6 are ruled at
`records/author-calls.md:99`, `:548` and `:549`, and Q7 rests on the derivation at `:550`, which carries no author words.

## 6. The mint packet

- **Elements: one.** The trace, the fold and the declaration constrain each
  other: the fold reads nothing without the trace, and the declaration is the
  fold's third source. The tally repair of Reading 1 rides the element's first
  commit because the fold's tally row convicts it on landing.
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md:31-36`,
  as N10 §6 read it). The next free number tree-wide at mint. N10, N38, N48 and N49 took
  E208 to E211; N23 and N24 draw on the same pool, so the number depends on mint order.
- **Catalog row:**
  `| E<NN> | **The mutant witness: every counted gate row is turned red by a mutant the suite ran, or reads gated and unproven with its reason and owner in a declared residue** | Not built. Each gate writes a trace line per mutant carrying the observed per-row vector, from the function that graded the base, a native judge through one floor function and a shell gate from its grading helper, to a file the runner names and no subject is handed, apart from the phase log; a native judge on `enforcement/N10`'s floor, beside its registration witness, run by `run-tests.sh` after the table, folds the trace files of the same run with the runner's phase lines and reddens on a row in no run mutant's red set, a phase with no trace, a malformed, duplicated or unterminated trace, and a log with no parseable tally. Once `enforcement/N48`'s and `enforcement/N49`'s elements are built it also blocks on a required gate absent, a required mutant unrun, and a live mutant with neither an owed fixture nor an equivalent entry, read from their derived sets; until then it prints that half unread and never passed. A row with no run mutant prints gated, unproven, and its `no-mutant` residue entry gives a reason and an owning row and exempts nothing; an undeclared row, a stale entry, or an entry with no reason or no owner blocks. A phase stopped for a host reason prints HOST, neither covered nor blocking. On failure it prints the blocking items as a tree, directory, gate script, `file:line`, each with why and its one fix; on a pass, the full tree with each node's change since the last dated reading. Measured 2026-09-29: 34 counted rows uncovered in three phases where a vector is printed, 111 of 196 mutant rows printing no vector, and 50 rows missing from the assertion count | `OURS`; the hand audit `records/gate-audit.md` GA-04, GA-07, GA-21 | SH |`
- **Ledger row:** six cells, `| E# | Module | State | Title | Cites | Track |`, Cites the origin row as E208 to E210's are (`docs/elements/ledger.md`, last rows). ⚑ Audit 2026-10-04: Cites held dependency arrows, and the Title a reserved class column.
  `| E<NN> | gate-witness | design | The mutant witness: a trace line per mutant, written by one floor function in each native judge and by the grading helper in each shell gate, its parser in a lib/evidence/ module E209 also imports; a coverage fold over one suite run's trace files and the runner's phase lines as a native judge on E208's floor beside E168's test floor; once E210 and E211 are built, blocks on E210's required gate set and E211's required mutant set and live census; a no-mutant residue entry read by E208's gj-residue, with its reason and owning row, that explains a row and exempts none, blocking when undeclared, stale, unreasoned or unowned; HOST its own verdict, read from the runner's phase line; traces in runner-named files apart from subject output, a closed-alphabet grammar with an end count (attack-position shard 3, the gate log); the census tree view against a dated reading; falsifiers W1 to W14; tally repair on five phases. Its per-row vectors are the input E208's port protocol compares | enforcement/N11 | SH |`
- **Size.** Basis: the native judges run 206 to 1,367 lines (`prog/gate-registration.chiral`, 11 rows and
  18 mutants, is the largest); a helper edit is a `printf` of the vector the helper already
  computes.

  | file | change | lines |
  |---|---|---|
  | the witness, a raw `.chiral` judge on N10's floor (new), its trace parser in a `lib/evidence/` module (new, imported by E209 too), the trace function beside `gj-row` in `lib/evidence/gate-judge.chiral` (§7 item 5), its residue module (new), and the dated reading it writes, a `CR-` row in `records/census-readings.md` (§7 items 2 to 4) | trace parser, fold, derived-set blocks, gated-unproven report, the tree view against the dated reading, W1 to W14 (§8) | unmeasured native; 250 to 350 was the shell estimate |
  | 34 native judges' mutant rows (33 at `bb70f1ab`, `gate-route` since), 24 shell gates' grading helpers | call the floor's trace function; print the trace line | 2 to 8 each, unmeasured in all (§7 item 5) |
  | `tools/test/mutant.sh` | the library's trace line, reaching phases 3, 4, 6, 36, 37 | 5 to 10 |
  | 5 gate scripts | tally line to `N passed, M failed` | 1 each |
  | gate scripts with unstable row ids | stable ids | unmeasured; `face.sh`, `pretty.sh`, `doc.sh` are the candidates |
  | uncovered rows | one `no-mutant` entry each in the residue module, with its reason and owning row, at landing (Q7) | 34 or more |
  | `tools/test/run-tests.sh` | name each phase's trace file, write the `$T/phases` line, invoke the witness after registration (§8) | 15 to 30 |

  One judge outside the compiler's closure, as N10's floor is
  (`enforcement-N10.md:217-218`), so the BUILD RULE owes no cycle. The suite's assertion count rises by 50 at the first commit, which is
  the repair and should be read as one.
- **Related:** [[goals/enforcement]] condition 4 · `GAP-03` · [[records/gate-audit]]
  GA-01, GA-04, GA-07, GA-18, GA-19, GA-21, GA-24 · PRB-55, PRB-56 ·
  `enforcement/N10` (E208), `enforcement/N38` (E209), `enforcement/N48` (E210), `enforcement/N49` (E211), `enforcement/N21` · E168, LIM-14

Every `E#` named here is already minted: E168, E208, E209, E210 and E211.

## Residue

### Needed and unrostered

Grepped 2026-09-29 over `docs/arcs/*-arc.md` roster rows for `mutant`,
`gate-audit`, `GA-`, `PRB-55`, `matrix`, `registration`, `tally`, `ok, 0 FAIL`,
`LE22`. Read N10's residue (`docs/arcs/parts/enforcement-N10.md:334-354`) and repeat none of its
items. ⚑ Audit 2026-10-04: cited the agent tier's dispatch queue. Rostered and left out: Phase 12 (`lowering-and-emit/LE22`), the
class fold (`enforcement/N21`), the gate ports (N10's residue).

| needed | evidence | arc it belongs to |
|---|---|---|
| the suite's tally reads the five phases that print `N ok, M FAIL`, or refuses a phase log with no tally. Absorbed by this design's first commit if the element mints as sized; a row only if it should land sooner | `tools/test/run-tests.sh:134-138`; `apply-word.sh:290`, `capture-fields.sh:257`, `defunc-blame.sh:364`, `apply-spine.sh:358`, `crypto.sh:401`; 441 reported against 491 run | enforcement, requirement 6 |
| `mutant.sh`'s matrix under a phase or under the witness's route | PRB-55, `OPEN`, `owner: none` (`records/lenses/problems.md:770`) | enforcement, requirement 6 |
| a falsifier for each of `profile-target.sh`'s eleven uncovered rows; Q6 is ruled, cost exempts none and picks the tier (`records/author-calls.md:549`) | PRB-56, `OPEN` (`records/lenses/problems.md:784`); Reading 2 | enforcement, requirement 6 |
| a falsifier for `linear-mint.sh`'s 22 uncovered rows; GA-07 reads `FIXED` over ten of 32 | `records/gate-audit.md:174`; Reading 2 | enforcement, requirement 6 |
| the three `PEND` gates' mutants reach a run: `shape-census.sh` held on its R2 ruling (`:3`), `opt-census.sh` and `tal-check.sh` on phase numbers | registration output this run | enforcement, requirements 3 and 6 |
| E168's `Gate` carries one `MutRun` per gate, so the native floor quantifies over gates and a port to it loses per-row coverage | `lib/evidence/test-floor.chiral:534` | enforcement, beside `N10` |

### Drift against the brief, the row and the tree

- The suite figures reproduce: 441 and 96, 2026-09-29. The 441 omits 50 run
  rows, Reading 1.
- `records/gate-audit.md:174` GA-07 reads `FIXED` with ten of 32 rows covered.
  The row says so in its own text; the state word overstates it.
- ⚑ Audit 2026-10-04: `docs/goals/enforcement.md` no longer reads *"No row serves this"*;
  condition 4 names this row and `N21` (`:58`), while `records/author-calls.md:99`
  places `N21` under condition 1.
- `records/gate-audit.md:12` says requirement 5 inherits the mutant rule. It is
  requirement 6 (`docs/arcs/enforcement-arc.md:376`).
- `tools/test/defunc-blame.sh` R1 is an honest shortfall stated in its header
  (`:96-98`) with no machine-readable form. Part 3 gives it one.

## 7. Against the tree at `bb70f1ab`, 2026-11-19

The trigger, read first: `E209`'s SPEC (`docs/elements/specs/E209-ledger-check-SPEC.md:121`, `:160-165`, `:451-461`) found `E213` with no SPEC, no gate printing `trace mutant` (`grep -rln 'trace mutant' tools lib prog`, empty at HEAD), and its step 5 waiting on this element; the rulings since 2026-10-04 (`records/author-calls.md:545-547`, `:552`, `:553`, `:556-558`, `:625`, `:698`, `:703`); `E208` built (`docs/elements/ledger.md:479`); the native judges built since. Shape T stands: trace, fold, declaration, one native judge. Each item below is one fold, and each ⚑ names the line it corrects.

1. **What `E209` reads holds.** Step 5 needs five facts from each trace: the label, `built`, `matched`, whether the vector differs from base, each row's verdict (`E209-ledger-check-SPEC.md:457-459`). Shape T's grammar (`:200-201`) carries the first three and the vector, and the parser computes the fourth against the same phase's `trace base` line. The grammar is unchanged.
2. **File kind, ruled at `records/author-calls.md:698`.** The witness is a raw `.chiral` entry module with its crossings imported from `.port` files, its entry a def named by `--entry`, as every judge on the floor is (`docs/arcs/parts/enforcement-N10.md:223`).
⚑ `:280` read "a `.prog` judge" until 2026-11-19.
3. **The dated reading has its home.** `E208`'s SPEC puts a census reading in `records/census-readings.md` as `CR-<census>-<n>`, written only by the witness's `--record` route, the previous row set `RETIRED` in the same write, and names this witness as using the same home under its own census name (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:160-182`; `records/census-readings.md:16-22`). The census name is the SPEC's.
⚑ `:280` read "whose home is the SPEC's" until 2026-11-19, EN-52's owed item.
4. **The declaration is a residue entry.** `E208` built the accounting [[decisions/decision-census-gates]] asks for (`:32-34`, entries *"listed in a declared residue file"*): `gj-residue` over `GjEntry (site why owner)` returns `gj-unlisted`, `gj-stale`, `gj-unreasoned` and `gj-unowned` (`lib/evidence/gate-judge.chiral:296-349`), which are Part 3's four blocks and W6's three cases. Its SPEC names the residue accounting as what this witness needs from it (`E208-gate-judge-floor-adopted-native-SPEC.md:1017-1019`), and the reach census (`tools/test/census/gate-reach.chiral`) uses it, as `E209`'s SPEC puts its ledger residue on it (`E209-ledger-check-SPEC.md:50`). So a declaration is a `GjEntry` in a residue module under `tools/test/census/`: site `<script>:<row>`, the gate script and the row's stable id (Part 1), the view printing the row's grading `file:line` from the base trace beside it; why the reason; owner the owning row. The witness hands `gj-residue` the uncovered rows as its sites, so a row a run mutant now reddens leaves its entry stale.
⚑ `:168-169` read "one comment line per unmutated row in the gate's own file, `no-mutant: <row> <owning-row> <reason>`, on registration's `not-a-phase:` shape" until 2026-11-19; `:213` (W6), `:221-222`, `:254-256` and `:271`, `:273` say "line" where the carrier is now an entry, and their semantics hold.
⚑ `:285` read "one `no-mutant:` line each" until 2026-11-19.
5. **The native judges print most of a trace line, each its own way.** 33 of the 58 `run_phase` lines at `bb70f1ab` build a native judge, 25 are shell, 24 of those with mutants, `transport.sh` none (`tools/test/transport.sh:34-37`). 29 of the 33 tracked `prog/gate-*.chiral` print a mutant row carrying the observed red set in one of two forms, `<M>: RUN, killed, red set [...]` in 22 and `<M>: RUN, red set [...]` in 7 (`prog/gate-open-ro.chiral:252-256`, `prog/gate-default-arm.chiral:216-220`); `gate-zero-contract`, `gate-i64-str`, `gate-guard-audit` (`killed as predicted`, `prog/gate-guard-audit.chiral:195`) and `gate-registration` (a prose row per mutant, M1 at `:599`) print theirs in forms of their own, and `gate-test-floor` also prints `RUN, killed, the row went red` (`:572`). That row carries the name, a vector differing from base (`killed`, else `survived: every row green`) and the bad rows. It does not carry `matched` or `built` as fields (each is a `FAIL` reason, `gate-default-arm.chiral:209`, `:212`), nor the base row list with grading lines, nor one grammar. Each judge re-implements the same four-way check, the edit changed nothing, unbuilt, survived, red set against pinned, which is Reading 3's per-script re-implementation reproduced natively; the floor has no mutant-row function (`gate-judge.chiral:248-279` grades rows only), and no judge uses `E168`'s `MutRun` (`grep -c 'mu-killed' prog/gate-*.chiral`, zero). A sample over an in-progress suite's 32 phase logs, working tree and no measurement, reads 0 `trace ` lines and nine forms after `RUN`. So the trace has one source on the native side: a floor function beside `gj-row`, taking the name, `matched`, `built`, the base vector, the observed vector and the pinned set, which prints the trace line and grades the mutant's row in the same call, so a judge's row and its trace cannot disagree and the judges' copies of the four-way check go. Each shell gate prints from its grading helper until `N39` ports it. The helper grep of Reading 3 reads 70 definitions in 52 scripts at `bb70f1ab`, the native judges' front ends among them, which build mutants and grade none, so it no longer counts trace sites. `mutant.sh` is sourced by five scripts (`check-cli.sh:118`, `profile-target.sh:258`, `linear-mint.sh:437`, `membrane.sh:192`, `extern-honesty.sh:53`); `run-cgroup.sh` copies it into a fixture as a subject (`tools/test/run-cgroup.sh:26-28`, `:178`).
⚑ `:218` read "one edit per helper, 36 in 22 scripts plus one in `mutant.sh` for five" until 2026-11-19, and `:281` "22 gate scripts, 36 helpers".
⚑ `:274-275` read "`tools/test/registration.sh` is 300 lines for six rows and seven mutants" until 2026-11-19; that shell witness is now an 88-line front end for `prog/gate-registration.chiral`.
6. **The derived-set half lands after `E210` and `E211`; the rest does not wait.** Both are minted with no SPEC and unbuilt (`docs/elements/ledger.md:481-482`), and `E209` step 5 waits on this element (`E209-ledger-check-SPEC.md:451`). Condition 4 quantifies over gate rows (`records/author-calls.md:99`), which the trace, the fold and the declaration over the gates' own mutants cover whole. The blocks on `N48`'s and `N49`'s sets, W8 to W10, are requirement 6's widening (`docs/arcs/enforcement-arc.md:565`) and land with those elements; until then the view prints `derived: unread, E210 unbuilt` or `E211 unbuilt` and never reads that half as passed, the treatment `E209`'s SPEC gives its own two waits (F9, F10, `:160-165`).
⚑ `:220` read "built after `N48`'s and `N49`'s elements, whose sets it reads" until 2026-11-19.
7. **A host stop is its own verdict.** `E257` built after this design: a phase stopped for a host reason exits 99 with `HOST: not run for a host reason: ` as its last line, never green and never a failure (`tools/test/judge.sh:27-35`, `tools/test/run-tests.sh:139`). Such a log carries no trace by construction, so the fold prints it HOST in the tree, neither covered nor blocking, as `E209` does (F7). W11 joins the falsifiers: a HOST log read as covered, and a HOST log convicted as a missing trace, each of which must redden.
⚑ `:204-217` read W1 to W10 until 2026-11-19.
8. **Phase 1 writes no log.** Its inline rows are counted in the assertion line (`run-tests.sh:485-489`) and so are gate rows under Q1, and `run_phase` alone tees a log (`:132-138`); Phase 2 tees its own (`:112`), registration `$T/registration.log` (`:461`), Phase 7 none and asserts nothing (`E209-ledger-check-SPEC.md` F6). The SPEC tees Phase 1 to a log or gives Phase 1 a phase-level residue entry; a witness blocking on it, W4's case, would land red against Q7 (`records/author-calls.md:550`).
9. **`E211`'s seam is owed to the first of the two SPECs.** `N49`'s derived mutants run as full compilers under the phases a manifest names (`docs/arcs/parts/enforcement-N49.md:291-292`), and its matrix is one scratch TSV per run (`:338`). Whether a derived mutant's phase run prints in this grammar, a `trace mutant <derived-name>` line taken from the phase's base trace under that compiler, or the witness reads the TSV for it, is unstated in both designs. One grammar and one parser serve this witness, `E209` and `N10`'s port protocol clause (a) (`enforcement-N10.md:239-242`); the choice is the SPEC's.
10. **Citations re-taken at `bb70f1ab`.** Moved:
- `run-tests.sh:134-138` (Reading 1, residue `:309`) is `:141-146`, still with no `else`;
- `:397`, `:414` is `:457-475`, the registration block;
- Q2's `:397-419` is `:439-477`;
- Q1's `:447` is `:489` and `:450` is `:492`;
- `apply-word.sh:290` is `:332`; the other four tally lines hold, all five still print `N ok, M FAIL`;
- `profile-target.sh:220` is `:258`;
- `syscall-manifest.sh:113-121` is `blob_cc`, the poison helper is `:88`, and the four poison rows are `:151-162`;
- `registration.sh:22-40`, `:103-104`, `:57-60`, `:77-82` cite the shell witness `E208` replaced; the rows are `prog/gate-registration.chiral:24-48` and the needles assembled at `:62`, `:77`;
- `test-floor.chiral:394-396` and `:423-425` are `MutRun` at `:486-488`, `:534` is `Gate` at `:622`, and `:399-406` is the forgeability note at `:462-475`;
- `enforcement-N10.md:237-242` is `:239-242`; `:275` (Shape N) is Q4, and Q5 is `:276`; N10's residue `:334-354` begins at `:345`;
- `records/lenses/problems.md:770` is `:771` (PRB-55) and `:784` is `:785` (PRB-56);
- `records/gate-audit.md:12` is `:13`.
Held: `check-cli.sh:118`, `linear-mint.sh:437`, `mutant.sh:39-57`, `shape-census.sh:34-46`, `transport.sh:34-37`, `defunc-blame.sh:29`, `testing-floors.md:287-292`, `:389-390`, `verification.md:95-97`, `:260-264`, `gaps.md:33-44`, `docs/goals/enforcement.md:52-60`, `decision-census-gates.md:32-34`, `:44`, `:48-51`, `:64-68`, `enforcement-N38.md:330`, `:348`, `MAP.md:30`, `enforcement-N49.md:287-296`, `decision-lane-split.md:31-36`, `records/author-calls.md:99`, `:548-550`.
⚑ `defunc-blame.sh:96-100` now names R1, R5 and R6 reddened by nothing; `:104`, `:171` and `:327` read R1 alone until 2026-11-19. Reading 2's counts and Reading 1's 441 against 491 are dated 2026-09-29 and were not re-taken: no suite ran in this revisit.
11. **Prior art.** FD-73 holds the kill matrix, rows mutants and columns tests (MUTMINIMAL:406), and per-change mutation (MUTGOOGLE:240), of which a trace line is one matrix row over a gate's rows. Stryker's mutation report schema, fetched 2026-11-19 and unpinned, records per mutant a status (`Killed`, `Survived`, `NoCoverage`, `CompileError`, `RuntimeError`, `Timeout`, `Ignored`, `Pending`) and `killedBy`, the test ids that killed it, and allows one id where the run bails on the first failure. The trace keeps the whole vector, the full-line pin of GA-18 (LIM-14), and `built=no` is `CompileError`'s case. `records/findings.md` grepped for Stryker, pitest, killedBy, mutation-testing-report and mutmut: no hits. Owed: one `research` run pinning that schema and PIT's XML report.
12. **Status.** No question stands open; `status: draft`. The DESIGN audit re-runs before the SPEC (`pack.py E213 --audit design`): items 4 to 8 are new since the PASS that minted it at `a831c90`, and no audit has read them. On PASS the part reads `status: audited` and `design-to-spec` runs.
13. **DESIGN audit, 2026-11-19, at `8ce1ccc9`: BLOCKED on the position sweep (check 6); every other check holds after the fixes below.** Shape T stands, the delta is real (no shard builds a trace or a coverage fold), §5's rulings cite settled rows, and every `E#` named is minted.
⚑ Audit 2026-11-19, citations: `E209`'s SPEC audit (`6889b0b7`) moved its lines after `bb70f1ab`, so `:116`, `:155-158`, `:382-392`, `:388-390`, `:382` and `:155-160` read `:121`, `:160-165`, `:451-461`, `:457-459`, `:451` and `:160-165` (items 1, 6 and the trigger, edited in place). `E350`'s Phase 147 (`c1005f2e`) put one `run_phase` line at `run-tests.sh:437`, so every line below it moved by one: item 8's `:484-488` and `:460` read `:485-489` and `:461`, item 10's `:456-474`, `:438-476`, `:488`, `:491` read `:457-475`, `:439-477`, `:489`, `:492`. `enforcement-N10.md:222` (item 2) is `:223`. `syscall-manifest.sh:113` is `blob_cc`; the poison helper is `:88`.
⚑ Audit 2026-11-19, item 5's counts at `8ce1ccc9`: 59 `run_phase` lines, 34 building a native judge, 25 shell, 24 of those with mutants; 34 tracked `prog/gate-*.chiral`, 30 printing one of the two forms (22 `RUN, killed, red set`, 8 `RUN, red set`, `prog/gate-route.chiral:348` the eighth) and four in forms of their own, of which item 5 named two and now names `gate-guard-audit` and `gate-registration` too; the helper grep reads 71 in 53 (`tools/test/route.sh:78`). `mutant.sh` is sourced by five scripts, where item 5 read six: `run-cgroup.sh` (Phase 59) copies it as a subject it mutates, so a trace line added to `mutant.sh` changes Phase 59's subject and the SPEC re-reads that phase's pins.
⚑ Audit 2026-11-19, the residue site (item 4, edited): read "site the row's grading `file:line`". A line-number key goes stale and unlisted at once on any edit above the row, two blocks for no change in coverage. The site is `<script>:<row>` on Part 1's stable row ids, as `E209`'s sites are `P<n>` and `E<n>` (`E209-ledger-check-SPEC.md:334`) and `E208`'s are paths (`tools/test/census/gate-reach.chiral:34-41`); the view still prints the grading `file:line` [[decisions/decision-census-gates]] asks for (`:48-51`).
⚑ Audit 2026-11-19, staging (item 6): `E213` lands first, and lands whole as `built` on the named half: trace, parser, fold over the gates' own mutants, declaration, view, W1 to W7, W11 and the tally repair. W8 to W10 and the derived-set blocks leave the build to a `revisit` of `E213` that runs when `E210` and `E211` are built, the treatment `E209`'s audit gave its own step 6 (`E209-ledger-check-SPEC.md:493`). Without it `E209` step 5, which *"Waits on `E213` built"* (`:451`), would wait on two elements with no SPEC. Until that revisit the derived half prints unread, blocks nothing, and requirement 6's widening (`docs/arcs/enforcement-arc.md:565`) reads unmet. §6's catalog and ledger rows (`:271`, `:273`) are edited in place to say so; they read the 2026-10-04 packet until 2026-11-19.
⚑ Audit 2026-11-19, the seams with `E209`: registration's mutants print through the same floor function and the fold reads `$T/registration.log` beside the phase logs, since `E209` keys them `Preg` (F8, `E209-ledger-check-SPEC.md:154-159`) and step 5 reads their labels there (`:462-463`). The witness's own falsifiers run as fixtures in a numbered phase and its live fold runs unnumbered after the table, the split `E209` makes between Phase 150 and its live block (`:45`, `:428`), so `E209` keys `E213`'s ledger row `P<n>` and the witness never folds its own trace (`records/author-calls.md:556`). W5 counts logs against `dt-phases` (`lib/evidence/dispatch-table.chiral:114-175`); the shell `dispatched` it names left with `registration.sh`'s port. A Phase 1 log (item 8, edited) moves `E209`'s F6 and F19 for P1 (`:146-148`), owed to whichever of the two SPECs lands second.
⚑ Audit 2026-11-19, decision discipline: `:545` to `:547` hold, the witness native and the shell helpers printing until `N39` ports them; `:553` holds, the dated reading being a tracked `CR-` row and no git history read; `:552` and `:558` do not reach this row; `:698` is item 2. `:625` with `:557`: whether a `no-mutant` entry is a change to a test requirement that needs the typed capability is the profile's setting, and the capability lands at the commit through `enforcement/N51` (`docs/arcs/enforcement-arc.md:605`), over this residue module as over `E208`'s and `E209`'s; `E213` mints no key and leaves nothing for `N51` to special-case.
⚑ Audit 2026-11-19, the position sweep owed: the trace function formats a line that two judges parse (shard 3 of [[banks/attack-position]], logs, CWE 117), and the parser reads log text that also carries what subject programs print, mutant compilers' outputs among them (shard 4, unswept; shard 8, a program nobody trusted run against gates). The design carries no class table (`docs/banks/attack-position.md:29-35`). One class found in this audit: a subject program that prints a line reading as `trace mutant …` into a gate's log covers rows no mutant reddened. The sweep is inline research for the session; on its table the audit re-runs. `status: draft`.

## 8. The position sweep: [[banks/attack-position]] shard 3, the gate log

Added 2026-11-19 by the DESIGN re-audit, from the table at `docs/banks/attack-position.md:351-365`, researched in `records/findings.md` FD-220. The position: the trace function writes a result line, and this witness's parser and `E209`'s read it back. Today the only carrier is the phase log, one stream for the harness and every program the phase runs (`tools/test/run-tests.sh:138`), and no trace line exists yet (`grep -rn 'trace mutant' tools lib prog`, empty at `cce7bd89`).

**The hold is construction: the trace leaves the phase log.** Each gate writes its trace to `$T/p<num>.trace`, a file the runner names. The runner hands the path to the gate script as an argument and never exports it into a subject's environment. A front end hands it to its judge on stdin, the input idiom the floor already has (`docs/arcs/parts/enforcement-N10.md:225-228`). The judge writes the file whole, once, at its tally, through `open-create`, which opens with `O_TRUNC|O_CLOEXEC` (`lib/ports/file.port:15`), so no child it spawns holds the descriptor. A shell gate appends from its one process. No gate runs mutants concurrently: `wait` and `xargs -P` do not appear in `tools/test/*.sh`. Registration writes `$T/registration.trace`. The runner owns a third file, `$T/phases`: after `host_stopped` answers (`run-tests.sh:139`), it writes one line per phase, `phase <num> exit=<rc> host=<yes|no>`. Only those three files are parsed. The phase log stays the person's view and the place the tally is read. Go's escaped marker (GOTEST2JSON:104-108) is the fallback this refuses: it needs every line a gate relays from a subject escaped, across 25 shell gates' own relays, which is escaping by care at each site, Reading 3's per-script re-implementation again.

**The grammar gains one line and tighter fields.** It is still Shape T's two forms (`:200-201`), plus a last line `trace end <n>`, the count of lines before it. Every name and row id comes from a closed alphabet, letters, digits, `.`, `_` and `-`, using Part 1's stable ids. A `trace mutant` line carries exactly the base line's rows, in base order. The five facts `E209` step 5 reads are unchanged (`E209-ledger-check-SPEC.md:457-459`).

| class | CWE | today, at `cce7bd89` | how `E213` holds it |
|---|---|---|---|
| a forged result line: a subject or fixture prints text spelling a trace line | 117 | no trace yet. The log is shared (`run-tests.sh:138`), and native judges relay subject text into their rows (`prog/gate-open-ro.chiral:256`, `row 1 read: `) | construction: the parser opens only the trace files, which no subject is handed. W12: a subject's forged `trace mutant` line in the phase log covers nothing |
| a forged host stop: a subject prints `E257`'s sentinel last | 117 | the runner holds: `host_stopped` needs exit 99 and the line (`tools/test/judge.sh:27-30`, `run-tests.sh:139`). A witness reading only logs would see the line alone. `E209`'s F7 reads it from the log (`E209-ledger-check-SPEC.md:149-153`) | the witness reads HOST only from the runner's `$T/phases` line, which `host_stopped` wrote from the exit code and the line together (§7 item 7). W13: a log ending in the sentinel under `exit=0` does not read HOST |
| one line read as two: a newline or carriage return inside a field | 117, 93 | row labels are prose today (`prog/gate-registration.chiral:599`) | the floor function fails the mutant's row on a field outside the closed alphabet, and the parser refuses a line holding a control byte. W14(a) |
| a separator inside a field, or a field missing or extra | 1286 | none | fixed fields; the row count must equal the base line's. W7 and W14(b) |
| two lines for one (gate, mutant), or lines that disagree | 1288 | none | a name is unique within its phase (`:201`); the parser refuses a second line per key and a second base line. W14(c) |
| a truncated or interleaved line: two writers, or a partial write | 1286 | none | one writer per file. A file without its `trace end <n>` line, with a different count, or with an unterminated last line is refused and reads as no trace, W4's case. W14(d) |
| a line naming a row or mutant that does not exist, or a stale listed name | 20 | `gj-residue`'s stale and unlisted findings (`lib/evidence/gate-judge.chiral:296-351`) | W7 for a row absent from base; residue entries go stale (§7 item 4); `E209` reads a missing label as a miss |
| no trace read as no failure | 20 | the tally reads nothing as nothing to add (Reading 1, `run-tests.sh:141-146`) | fail closed: a phase in `$T/phases` with no trace file and no declaration reddens (W4), and so does an empty set (W5, counted against `dt-phases`, §7 item 13) |
| a subject flooding the log until the trace is lost or the reader runs out | 400 | nothing bounds a log | the trace file is apart from subject output, so its size is the harness's. The parser bounds a line's length and a file's line count, numbers the SPEC fixes |

The shard 4 classes outside this table have nothing to reach. The grammar is flat, with no nesting (674, 776, 409), it builds no object from the text (502), and its fields are ASCII ids with no canonical form to validate against (180).

**Named limit.** A subject with ambient write authority under the suite's uid could find `$T` and write a well-formed trace file. The parser rules catch a malformed one only. The hold for a program nobody trusted is shard 8's: it runs under fuel and a named effect row with no file authority (`docs/banks/attack-position.md:142`). The tree's own compilers and fixtures, run unsealed by the shell gates, are trusted to that extent until `N39` ports them.

**What moves.**
- Shape T's W4 and W5 read trace files and `$T/phases` in place of phase logs.
- W12 to W14 join the falsifiers. W14 is four refusals: (a) a control byte, (b) a wrong row count, (c) a duplicate key, (d) a missing or wrong end line.
- §6's catalog and ledger rows and the `run-tests.sh` size row are edited in place to say so.
- `E209` step 5 reads label traces from `$T/p<n>.trace` and `$T/registration.trace` in place of the logs (`:462-463`). Its F7 reads HOST from `$T/phases`, which closes the forged host stop on its side too. Its step 5 already takes *"whatever record its parser returns"* (`:459-461`), so this is a path and F7. It is owed to a `revisit` of `E209` when this SPEC is audited.
- §7 item 8's Phase 1 choice becomes: Phase 1 writes a trace file, or takes a phase-level residue entry.

⚑ Audit 2026-11-19, re-run after §8: item 13's BLOCKED (`:368`, `:375`) is lifted. Check 6 holds on §8. Checks 1 to 5 hold on the re-read at `cce7bd89`, with §8's citations opened. `status: audited`. E213 is already minted, so no mint runs; `design-to-spec` is next.
