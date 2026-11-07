---
row: enforcement/N38
arc: enforcement
title: the ledger checked against the dispatch table and the run, every row filed ENFORCED on a dispatched phase and a run mutant that reddened it
kind: tool
origin: new
req: 1
status: draft
updated: 2026-10-03
---

# enforcement/N38: the ledger checked against the dispatch table and the run

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** after every suite run, a judge that no gate script wrote reads
  [[status-ledger]], the dispatch table in `tools/test/run-tests.sh` and the
  run's phase logs, and blocks when a row filed ENFORCED names no dispatched
  phase, or names no mutant that its phase ran in this run and that turned the
  phase red; when a row filed GATED, UNPROVEN names no dispatched phase; and
  when a dispatched phase, or an element its title names, is accounted by no
  ledger row and no residue entry.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], the roster's `req`
  cell, *"A capability sits at ENFORCED, or its ledger row says why it does
  not"*, widened 2026-10-03 to read cell M. The check is what makes an
  ENFORCED filing in the ledger a measured claim.
- **Goal:** [[goals/enforcement]], condition 4, which names this check in its
  observation: *"a ledger row filed ENFORCED names a dispatched phase"*
  (`docs/goals/enforcement.md:57-58`). The goal files it under condition 4 and
  the roster under requirement 1, whose parent is condition 1; see the drift
  list in §6.

## 2. What the tree holds

Measured 2026-10-03 at `4da2dad`, citations re-read at `6773d49`. **Which
ledger copy.** At `4da2dad` the working copy of
`docs/definitions/status-ledger.md` differed from HEAD by one inserted row, the
crypto session's `Keccak-p[1600, nr], step 1 of 5 (E205)`, filed in the SEEDED
table and citing Phase 38, and `tools/test/run-tests.sh` by one dispatch line,
`run_phase 38 … keccak-p.sh`. The rung definitions, the ENFORCED table and the
GATED table were identical in both. This design read the rung definitions at
HEAD and measured both copies. During the run `82f6ce0` committed both edits,
so HEAD and the working copy now agree, and every line cited below is a line
at `6773d49`: the E205 row is `status-ledger.md:227`, and ledger lines from
there on sit one lower than at `4da2dad`.

- **Bank.** No bank holds the ledger as a concept. The nearest is
  [[banks/verification]] Shard 7, the run-the-mutant rule, *"every gate row
  names a mutant and runs it"* (`docs/banks/verification.md:260-264`), built
  structurally only for gates on E168's floor, where `Gate` cannot be formed
  without a `MutRun` (`lib/evidence/test-floor.chiral:534`). This row applies
  that shard to the document that reports rungs, which is a cross-cut between
  the shard and [[status-ledger]]. Nothing in the bank re-derives a ledger row,
  so no phantom is named here.

### Reading 1: the rung definitions are already split

`docs/arcs/enforcement-arc.md:592`, the roster row, ends *"[[status-ledger]]'s
rung definitions owe that split before this check can read it"*, and the arc's
resume (`:679-683`) lists it as owed. **Both are behind.** `70a780b` (2026-10-03 03:30) landed it 30 minutes after `18270f2`
wrote that resume. ⚑ *Audit 2026-10-03: an agent-tier queue citation cut here and in §6, reported to the session.*

| what exists | where | state |
|---|---|---|
| the four rungs, ENFORCED reading *"a check … fails when the property stops holding"* | `docs/definitions/status-ledger.md:144-151` | current |
| the split: GATED, UNPROVEN where no run mutant is shown to redden the gate; ENFORCED where the derived mutants ran and were killed | `status-ledger.md:153-166` | current, under `records/author-calls.md:549` |
| the interim reading this check executes: *"Until it runs, a row reads ENFORCED when a named mutant of the rule its claim rests on runs in a phase `tools/test/run-tests.sh` dispatches and the gate goes red under it. A part of the claim no mutant reaches is named in the row."* | `status-ledger.md:163-166` | current; `N49` is the "it" |
| *"Every gate owes a run mutant. Cost decides only the tier that runs it."* | `status-ledger.md:168` | current |
| the ENFORCED table, six rows | `status-ledger.md:184-193` | filed |
| the GATED, UNPROVEN table, two rows | `status-ledger.md:195-200` | filed |
| the ledger as the status source of truth | `status-ledger.md:297-298` | current |

So the definition this check reads exists and needs no edit first.

### Reading 2: the dispatch table

| what exists | where | rung | reached by |
|---|---|---|---|
| `run_phase`, one function per numbered phase, a log per phase in `$T/p<num>.log` | `tools/test/run-tests.sh:125-143` | ENFORCED (registration's G1 to G6) | every run |
| 25 numbered `run_phase` lines (3 to 6, 13 to 20, 24 to 33, 36 to 38); 24 at `4da2dad`, before Phase 38 | `grep -c '^run_phase [0-9]'`, measured at both commits | | |
| three inline phases, 1, 2 and 7, dispatched by `echo` blocks rather than `run_phase` | `run-tests.sh:73`, `:92`, `:172` | | every run |
| the witness that parses the table, run after it with no number of its own | `tools/test/registration.sh:50-55` (G1 to G6), `run-tests.sh:398-417` | ENFORCED | `run-tests.sh` itself |
| the logs live in a scratch directory removed at exit | `run-tests.sh` `T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT` (line 57) | | a judge reading them runs inside the same invocation |

### Reading 3: the ledger rows against the table

A script over both HEAD files, run from the scratchpad and not committed,
reads each rung-table row for `Phase N` and `Phases N to M` citations and each
`run_phase` title for `E<n>` ids.

**Half 1, ENFORCED rows to dispatched phases: holds today.** All six rows cite
a dispatched phase: Quantities 3 and 6 (`:188`), Linear types 6 (`:189`),
the matcher 19 (`:190`), `bover` 33 (`:191`), the membrane and extern honesty
36 and 37 (`:192`), closure-conversion 25 to 28 (`:193`). Both GATED rows do:
QTT core 3 (`:199`), the syscall chokepoint 5 and 4 (`:200`).

**Prose does not separate a gate citation from a mention.** The Linear types
row cites Phase 7 as the phase that *skips* its field-leg fixtures by name
(`:189`). A reader of prose takes that as a gate the row rests on.

**Half 2, dispatched elements to rows: fails today.** Of the elements the
`run_phase` titles name:

| element | phase | status-ledger | element ledger |
|---|---|---|---|
| E159 | 6 | no line names it | `built` (`docs/elements/ledger.md:307`) |
| E189 | 32 | no line names it | `built` (`:333`) |
| E196 | 29 | no line names it | `built` (`:334`) |
| E197 | 30 | no line names it | `built` (`:335`) |
| E157, E158, E174, E175, E181, E182 | 13 to 18, 24 | only the diagnostics banner's table (`status-ledger.md:60-67`), a blockquote above `## The four rungs`, so on no rung | built |
| E130, E131 | 20 | the Orchestration substrate row (`:216`), IMPLEMENTED, which cites no Phase 20 | |
| none named | 3, 4 | cited by rows at `:188`, `:199`, `:200` | |
| none named, *"N1 slices 1 and 2"*; inline Phase 1 (`run-tests.sh:73`) | 31, 1 | no row cites Phase 31 or Phase 1 | |

So ten built elements a dispatched phase names sit on no rung row, against the
roster's *"Until 2026-10-01 five built elements had none"*: four appear nowhere
and six only in the banner. Phases 1 and 31 are accounted by nothing. E205's
row cites Phase 38 (`status-ledger.md:227`), so Phase 38 is accounted. ⚑ *Audit 2026-10-03: by phase alone, L4's first half,
twelve dispatched phases are cited by no rung row: 1, 13 to 18, 20, 24, 29, 31 and 32. Rows at `:224`, `:230` and `:231` cite Phases 8, 12 and 22, which no line dispatches.*

### Reading 4: the mutants the ENFORCED rows name

The interim reading (`status-ledger.md:163-166`) needs a *named* mutant.

| row | names a mutant label | what the row carries |
|---|---|---|
| Quantities (`:188`) | yes | `qfits-q1-accepts-all`, `qfits-refuses-all` in Phase 3; `qjoin-q1-no-saturate`, `qjoin-q0-no-saturate`, `qfits-q0-accepts-all` in Phase 6, each at a script line |
| Linear types (`:189`) | yes | `strip-binder-off`, `close-binder-off` in Phase 6 |
| the matcher (`:190`) | no | *"14 mutants"* |
| `bover` (`:191`) | no | *"five mutants"* |
| membrane and extern honesty (`:192`) | no | *"four mutants"*, *"two mutants and three poisons"* |
| closure-conversion (`:193`) | no | the R6 note, and five mutants per phase skipped at shallow depth |

The labels exist in the gates. `membrane.sh:232-259` runs `m1-refusal-off` to
`m4-annotation-type-ambient` through a `mut_row` helper whose pass line prints
the label (`tools/test/check-cli.sh:130-139` is the same helper);
`matcher.sh:41-50` names M1 to M14 in its row index. Each label is local to its
script. **Four of the six ENFORCED rows cannot be read against the interim
definition today**, since the row does not say which run mutant it rests on.
Under `status-ledger.md:193`'s own note, the closure-conversion row reads
GATED, UNPROVEN on any checkout without history, because Phases 25, 27 and 28
skip their mutants there; `enforcement/N36` owns that.

### Reading 5: the neighbours this row reads from

| row | what it gives this row | state |
|---|---|---|
| `enforcement/N10` | the judge floor: a native judge built by the promoted binary, its closure free of what it judges, run after the table; registration ported native as the first consumer, reading `run-tests.sh` (`docs/arcs/parts/enforcement-N10.md:215-251`, `:295-333`) | minted `E208` at `3d439f6` (`docs/elements/ledger.md:479`), state `design`; its SPEC is being written this session |
| `enforcement/N11` | one trace grammar per mutant, `trace mutant <name> matched=<n> built=<yes\|no> <row>:<ok\|bad> …`, printed from the observed vector in every phase log, and its fold after the table (HEAD `docs/arcs/parts/enforcement-N11.md:195-224`); native, the floor's second consumer (`records/author-calls.md:548`) | designed, part under revisit |
| `enforcement/N48` | per refusal profile, the required gates and a census of each fixture's phase as dispatched (`docs/arcs/parts/enforcement-N48.md:188-245`) | designed |
| `enforcement/N49` | per refusal profile, the derived mutant set, a kill matrix keyed by (module, `def`, arm or operator, ordinal), and zero live mutants other than listed equivalents as the test for ENFORCED (`docs/arcs/parts/enforcement-N49.md:213-240`, Q8 at `:343`) | designed |
| [[decisions/decision-census-gates]] | every site accounted, block on unlisted, stale, unowned; the tree view (`docs/decisions/decision-census-gates.md:32-51`) | ruled |
| the gate rulings | every gate is chirality (`records/author-calls.md:546`); a native judge does not wait on `J1` (`:545`); the mutant witness is native with no shell first (`:548`); cost picks the tier and exempts nothing (`:549`) | ruled |

Machine-read tables in `docs/` have precedent: the arc roster's `state` and
`req` cells are read by `tools/pack/pack.py` and by `ledger-lint` checks AG and
AH, and check A reads `status-ledger.md` for evidence paths
(`tools/ledger-lint/ledger-lint.py:163-180`). No check in `ledger-lint` reads
the ledger against the dispatch table or the run.

## 3. The delta

1. **No key.** A ledger row states its phases and mutants in prose, so nothing
   can tell the phase a claim rests on from a phase it mentions (Reading 3,
   Phase 7), and four ENFORCED rows name no mutant label (Reading 4).
2. **No judge.** Nothing compares a row's filing against the dispatch table or
   against what the run's mutants did.
3. **No inverse census.** Nothing lists the dispatched phases and elements a
   rung row does not account for; ten elements and two phases are unaccounted
   today (Reading 3).
4. **No reading against the derived set.** Once `N49` runs, an ENFORCED row in
   a refusal profile reads on that profile's matrix (`status-ledger.md:162-163`),
   and nothing maps a row to the `def`s its claim rests on.
5. **The trace this judge needs is `N11`'s and is unbuilt.** The run-half
   cannot read heterogeneous pass lines without re-implementing `N11`'s
   parser; it reads `N11`'s trace.

**Verdict:** a real delta. The definition it executes exists (Reading 1); the
key, the judge and the census do not.

## 4. The shapes

### Shape P: the judge reads the ledger's prose
- **Form:** patterns over each row's text: `Phase N` for the phase, a
  backticked token near the word *mutant* for the label.
- **Costs:** no ledger edit.
- **Forbids:** nothing reliably. Reading 3 measures a prose citation that is
  no gate (Phase 7 in the Linear types row), and a parser that reads prose
  blesses a row whose text mentions a dispatched phase it does not rest on.
  A gate whose pass depends on how a sentence is worded can be passed by
  rewording it. Refused.

### Shape M: a separate manifest maps each row to its gate
- **Form:** `tools/test/census/ledger.manifest`, one line per ledger claim:
  title, phases, mutant labels. The ledger stays prose.
- **Costs:** a manifest line per row, matched to the ledger by claim title.
- **Forbids:** a filing with no manifest line. It writes each claim's gate in a
  second place, which is the drift the ledger exists to prevent
  (`status-ledger.md:297-302`), and the title join breaks on every retitle.
  Refused.

### Shape K: a gate key in the ledger row, read by a native judge
- **Form:** each rung table under `## Built` gains a `Gate` column with a fixed
  grammar a person reads too: the elements the row covers, then per phase the
  mutant labels it rests on, or a derived clause naming a refusal profile and
  the `def`s the claim rests on, or `—`. For example
  `E171, E204 · P36 m1-refusal-off m2-erased-arg-off; P37 m1-load-off`. A
  native judge on `N10`'s floor, run after the table, reads the column, the
  dispatch table and the phase logs through `N11`'s trace grammar.
- **Costs:** one column on four rung tables (29 rows); one judge; one
  residue manifest; a dependence on `N10`'s floor and `N11`'s trace.
- **Forbids:** an ENFORCED filing with no key; a key naming an undispatched
  phase; an ENFORCED key whose mutant did not run, was not built, was inert, or
  left its phase green in this run; a dispatched phase or element accounted by
  no row and no entry. All wanted.

### Shape G: the judge writes the rung
- **Form:** the judge computes each row's rung from its key and the run, and a
  tool rewrites the section a row sits in, as `lens.py overview` generates
  `docs/definitions/OVERVIEW.md`.
- **Costs:** a tracked human-tier document rewritten by a tool from a run.
- **Forbids:** a misfiled row, by construction. It also makes a tracked file
  depend on the environment that ran: on a checkout without history Phases 25,
  27 and 28 skip their mutants (`status-ledger.md:193`), so the closure row
  would move section on every shallow clone. A check that reports the run and
  blocks on disagreement keeps the record stable and still forbids the
  misfiling. Refused.

**The tree does not settle the shape.** `ledger-lint` check A parses prose
paths and the roster cells are a fixed grammar, so both P and K have precedent;
§5 takes K.

## 5. The call

- **Chosen: Shape K.** The ledger stays the one statement of each claim, its
  gate becomes readable by a machine in the same row, and the judge reads the
  run rather than the row's own account of it. It reads `N11`'s trace, so it
  adds no per-gate parsing, and it reads `N49`'s matrix when a row's claim sits
  in a refusal profile.

**The judge's rows.**

- **L1.** A row filed ENFORCED carries a key, and every phase in it is
  dispatched: a `run_phase` number or one of the inline phases 1, 2 and 7.
- **L2.** For each named-mutant clause of an ENFORCED key, the phase's log in
  this run holds a trace for each label with `built=yes`, `matched>0`, a vector
  that differs from base, and at least one row `bad`. For each derived clause,
  `N49`'s matrix for that profile in this run holds no live mutant in the named
  `def`s other than a listed equivalent (`N49` Q8). A miss prints the row's
  computed rung, GATED, UNPROVEN, and blocks; the fix line is *"name a mutant
  that ran"* or *"move the row to `## Built: GATED, UNPROVEN`"*.
- **L3.** A row filed GATED, UNPROVEN carries a key naming at least one
  dispatched phase. Mutants in its key are read and printed, never required:
  a gated row may hold a killed mutant on one leg (QTT core, 2 of 38 arms,
  `status-ledger.md:199`).
- **L4, the census.** Every dispatched phase number appears in some row's key,
  and every `E<n>` a `run_phase` title names appears in some row's key
  elements, on any rung, or in `tools/test/census/ledger.manifest` with its
  reason and owning row. Unlisted, stale and unowned entries block
  (`docs/decisions/decision-census-gates.md:36-42`).
- **The view.** On a block: rung, then row, then clause, each with why and the
  one-line fix. On a pass: every row with its filed and computed rung and the
  mutants read for it, and the census counts.
- **Its own falsifiers,** text edits done in memory on copies of the run's
  inputs, on `N10`'s registration precedent: X1 a named label's trace deleted
  from its phase log; X2 that trace at `built=no`; X3 that trace with a vector
  equal to base; X4 a key's phase renumbered to an undispatched number; X5 a
  GATED row moved under ENFORCED with no killing mutant; X6 a dispatched
  phase's only keyed row deleted; X7 an empty log set, which must block (`N11`
  W5's reason). Each is pinned on its full verdict line.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the judge read prose or a key? | RESOLVED: a key in the row | Reading 3 measures a prose citation that is no gate; the ledger is the one statement of its claims (`status-ledger.md:297-302`); machine-read doc tables have precedent in the roster's cells and `ledger-lint` check A. ⚑ *Audit 2026-10-03, tested as an author call and not one: the ruled rung text already requires the row to name its phase and mutant (`status-ledger.md:163-166`), so the column fixes where the row says it; no decision reserves the ledger's form, and a column cuts no caveat ([[goals/presentability]] §Honest limits)* |
| 2 | Native, and on whose floor? | RESOLVED: a native judge on `N10`'s floor, built by the promoted binary, run after the table, no shell judge first | `records/author-calls.md:546` every gate is chirality; `:548`'s precedent for a witness of the run; `N10` Q1 and Q5 (`enforcement-N10.md`, §5). The run half reads `N11`'s trace, which lands after the floor, so no window opens where a shell judge would be the only one |
| 3 | Which mutant reading governs, named or derived? | RESOLVED: derived where the row's key names a profile's `def`s, named elsewhere, both in one key where a row spans both | `status-ledger.md:162-166`: ENFORCED is the derived set killed, the named reading holds *"until it runs"*. `N49` derives only for refusal profiles, so a row like `bover` keeps the named form; `N49` names that gap in its residue |
| 4 | A row filed GATED whose key holds a killing mutant: under-claim, block? | RESOLVED: printed, never blocked | the judge cannot compute whether a mutant reaches *"the rule its claim rests on"* across the whole claim (`status-ledger.md:164-166`); promoting is a filing someone argues, demoting is mechanical |
| 5 | Does the diagnostics banner table count as a row? | RESOLVED: no; a row is a row under a `## Built` rung heading | `status-ledger.md:184`, `:195`, `:202`, `:218`. The six elements owe rung rows, written before the first run or listed as residue |
| 6 | A mutant run at a tier other than every run | DEFERRED(`enforcement/N44`) | `records/author-calls.md:549`: cost picks the tier only. Every label the ENFORCED rows name today runs inside its phase on every run (Reading 4), so the first run does not meet the case. When `N44` places a mutant at promotion, this judge reads that tier's latest record for it; the record's form is `N44`'s |
| 7 | Is a named mutant *of the rule the claim rests on*? | RESOLVED as a stated limit | for unprofiled claims no instrument can decide it; for profiled ones `N48`'s census accounts every premise and `N49`'s matrix every site (FD-73 §8: whether the premises state the intent is undecidable, `records/findings.md:2818`). The rung text's own remedy stands: a part no mutant reaches is named in the row |
| 8 | Does the check also read [[bug-classes]]' ENFORCED cells? | DEFERRED(`enforcement/N21`) | `N21` rolls the class cells up from `N48` and `N49`; this row reads the status ledger alone |
| 9 | Shallow checkouts fail L2 on Phases 25, 27, 28 | RESOLVED: correctly | the verdict then depends on depth, which condition 4 forbids; `enforcement/N36` owns the repair (`status-ledger.md:193`) |

No question needs the author, so `status: draft`.

## 6. The mint packet

- **Elements:** one. The key grammar, the judge's four rows and the residue
  manifest constrain each other: L2 and L4 read only what the key states, and
  the manifest holds only what L4 can list. It stays apart from `N11`, whose
  fold covers each gate row and reads no ledger, and from `N48` and `N49`,
  which derive per refusal profile and know no ledger row.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:38-48`); the allocator takes the next
  number free tree-wide, as `N10` (`E208`), `N48` and `N49` do.
- **Catalog row:**
  `| E<NN> | **The ledger judge**: every status-ledger rung row carries a gate key (elements; per phase the mutant labels it rests on, or a derived clause naming a refusal profile's defs); a native judge on enforcement/N10's floor, run after the dispatch table, blocks on an ENFORCED row whose phase is undispatched or whose named mutant did not run, build, differ and redden its phase in this run, or whose derived defs hold a live unlisted mutant; on a GATED row naming no dispatched phase; and on a dispatched phase or element accounted by no row and no residue entry | tool | status-ledger.md:153-168 (the rung split, records/author-calls.md:549); OURS | OURS | measured 2026-10-03: four of six ENFORCED rows name no mutant label, ten built elements a dispatched phase names sit on no rung row, Phases 1 and 31 are accounted by none | SH |`
- **Ledger row:** ⚑ *Audit 2026-10-03: was five cells in no header's order; now `docs/elements/ledger.md`'s six, as `E208`'s, and the catalog's track `SH` as `E208`'s.*
  `| E<NN> | ledger-check | design | The ledger judge: a gate key in each status-ledger rung row, read with the dispatch table and the run's phase logs by a native judge on E208's floor; blocks on an ENFORCED row no run mutant reddened and on a dispatched phase or element no row or residue entry accounts for | enforcement/N38 | SH |`
- **Size.** Basis: `tools/test/registration.sh` is 300 lines for six rows and
  seven mutants; `N48`'s census estimate is 650 native lines; the inputs here
  are three text files and the trace parse is imported.

  | file | change | lines |
  |---|---|---|
  | `prog/ledger-check.prog` (new) | rung-table and key parse, L1 to L4, the view, X1 to X7 in memory | 400 to 550 native |
  | `tools/test/run-tests.sh` | build the judge with the promoted binary after the table, hand it the logs | 10 to 20 |
  | `docs/definitions/status-ledger.md` | the `Gate` column on the four `## Built` tables, 29 rows; labels for the four ENFORCED rows that carry counts | 29 cells |
  | `tools/test/census/ledger.manifest` (new) | residue for what the first run cannot key, each with reason and owner | 0 to 15 |
  | `records/enforcement-arc.md` | the first reading, dated, before any manifest entry is touched | 1 row |

  Five files. Outside `prog/compiler.prog`'s closure, so the BUILD RULE owes no
  cycle. It builds after `N10`'s element (the floor and its dispatch-table
  reader) and `N11`'s (the trace). Its derived clause reads `N49`'s matrix, so
  that clause is exercised from `N49`'s first run. ⚑ *Audit 2026-10-03: the arc orders design only (`docs/arcs/enforcement-arc.md:714-717`).
  Neither import has a `lib/` home in any plan (`enforcement-N10.md:317`, `enforcement-N11.md:280`; `E208`'s SPEC is unfilled),
  so this element's SPEC owes the lift until each lands in `lib/`, and the table above does not count it.*
- **Related:** [[status-ledger]]; [[decisions/decision-census-gates]];
  [[banks/verification]] Shard 7; `enforcement/N10`, `N11`, `N21`, `N36`,
  `N44`, `N48`, `N49`; `records/author-calls.md:545-549`.

**Seams.**

| row | reads from N38 | gives N38 |
|---|---|---|
| `enforcement/N10`, `E208` | a third consumer of the floor beside registration and `N11`'s witness | the floor, and the dispatch-table reader in a `lib/` module both judges import; `N10` §6 places registration in `prog/gate-registration.prog`, which no program can import, so `E208`'s SPEC is where the reader's home is settled |
| `enforcement/N11` | nothing; its fold judges gate rows and never reads the ledger | the trace grammar and its parser in a `lib/` module, where `N11` §6 places it in its witness `.prog`; a mutant label stable and unique within its phase, since a ledger key names it across commits |
| `enforcement/N48` | nothing; its census checks each required fixture's phase is dispatched, the direction from element to table, where this row checks from ledger row to table | a profile's module and `def` names, which a derived clause cites |
| `enforcement/N49` | nothing | per run and profile, the kill matrix restricted to named `def`s, and the listed equivalents |
| `enforcement/N21` | the computed rung per ledger row, should a class's row cite one | nothing; the class census is its own |
| `enforcement/N36` | L2 is how a depth-dependent phase shows in the ledger | the repair |
| `enforcement/N44` | L2 reads a tier's latest record for a mutant not run every run | where each tier runs, and the record's form |

**Owed, named and not written by this run.**

| what | where | why |
|---|---|---|
| the roster row's last sentence, *"[[status-ledger]]'s rung definitions owe that split before this check can read it"* | `docs/arcs/enforcement-arc.md:592` | spent at `70a780b` (Reading 1) |
| the arc's resume entry, first owed bullet | `docs/arcs/enforcement-arc.md:695-699` | the same |
| condition 4's *"the ledger check are unrostered"* | `docs/goals/enforcement.md:59-60` | rostered as this row since 2026-10-01; and the condition's observation reads the phase alone, without the mutant the ruling adds |
| the roster's `req` cell, 1, against the goal's condition 4 | `docs/arcs/enforcement-arc.md:592`; `docs/goals/enforcement.md:52-60` | requirement 6 inherits condition 4; whether the row serves 1, 6 or both is a revisit's |
| the roster's *"five built elements had none"* | `docs/arcs/enforcement-arc.md:592` | measured ten at HEAD, Reading 3 |
| rung rows for E159, E189, E196, E197 and the six diagnostics elements, and rows citing Phases 1 and 31 | `docs/definitions/status-ledger.md` | L4 blocks on them at the first run; writing them is clerical and may precede the build |
| labels in place of counts in four ENFORCED rows | `status-ledger.md:190-193` | L2 cannot read a count |
| `N10`'s dispatch-table reader and `N11`'s trace parser each in a `lib/` module | their parts | the seams above |

Every `E#` named here is already minted.
