---
element: E213
slug: gate-witness
title: "**The mutant witness: every counted gate row is turned red by a mutant the suite ran, or reads gated and unproven with its reason and owner …"
design: arcs/parts/enforcement-N11.md
status: draft
updated: 2026-11-19
---

# E213 SPEC: **The mutant witness: every counted gate row is turned red by a mutant the suite ran, or reads gated and unproven with its reason and owner …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N11.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `27d32229`, 2026-11-19. Every `file:line` below is at that commit
unless it says otherwise. E266 landed during this run (`df30ae8b`), adding
`run_phase 66` at `run-tests.sh:438`, and `E209`'s revisit EN-94 landed
(`e14e8287`). The working tree carries E243's uncommitted Phase 46; it is not
cited.

## 1. Deliverable

- **After this runs:** every counted gate row of a suite run reads either
  enforced, turned red by a mutant the suite ran, or gated and unproven with
  a `no-mutant` residue entry giving its reason and owning row. Each gate
  writes its trace to a file the runner names, and a native judge folds those
  files after the dispatch table. Its own falsifiers are Phase 155. It blocks
  on an uncovered row with no entry, a stale or unowned entry, a phase with no
  trace, a malformed trace and a log with no tally. On failure it prints the
  blocking items as a tree; on a pass, the whole tree against the last dated
  reading.
- **Chosen shape:** Shape T, trace and fold, its fold a native judge on
  `E208`'s floor (`enforcement-N11.md:237-239`, Q5 at `:254`). The trace
  leaves the phase log for runner-named files, HOST is read from the runner's
  `$T/phases` line, and the grammar ends in `trace end <n>` over a closed
  alphabet (§8, `:377-411`). The declaration is a `GjEntry` read by
  `gj-residue` (§7 item 4, `:339`). Staging is the audit's (`:372`): this
  element lands whole and `built` on the named half, and the derived half
  waits for a `revisit` once `E210` and `E211` are built.
- **What lands, by file:**
  - `lib/evidence/gate-trace.chiral` (new, prefix `gt-`): the grammar. One
    module holds both the formatter and the parser, which `E209` also
    imports. It is pure and imports only the preludes.
  - `lib/evidence/gate-judge.chiral`: `GjCount` carries the trace,
    `gj-start` reads the handed path, `gj-mut` grades a mutant's row and
    records its trace line in one call, and `gj-tally` writes the file whole.
  - `tools/test/judge.sh`: `trace_arg` and `trace_line` for every front end,
    and the shell gates' `tr_row`, `tr_mut` and `tr_close`.
  - `prog/gate-witness.chiral` (new): the witness. It is a raw `.chiral`
    entry module, entry `gate-witness-main`, with crossings from `.port`
    files only (`records/author-calls.md:698`).
  - `tools/test/witness.sh` (new): its front end. With no mode argument it
    is Phase 155 on fixtures; `--live <dir>` folds a run; `--record` writes
    the dated reading.
  - `tools/test/census/witness-residue.chiral` (new): the `no-mutant`
    entries.
  - `tools/test/samples/e213/`: the fixture run.
  - `records/census-readings.md`: `CR-witness-<n>`.
  - `tools/test/run-tests.sh`:
    - names each phase's trace file and writes `$T/phases`;
    - gives Phase 1 a trace and a log;
    - passes registration its trace path;
    - runs the live fold after registration;
    - dispatches Phase 155;
    - takes `--record-witness`.
  - The five `N ok, M FAIL` tallies repaired.
  - Every native judge and its front end, registration among them, and every
    shell gate's grading helpers, writing the trace.
- **Non-goals:**
  - The derived half: W8 to W10 and the blocks on `E210`'s and `E211`'s sets.
    Until its revisit the view prints that half unread, and it blocks nothing.
  - Running any mutant. Each gate runs its own.
  - Porting a shell gate to native (`enforcement/N39`).
  - The class fold (`enforcement/N21`).
  - The `PEND` gates' dispatch (author-held).
  - `mutant.sh`'s matrix (PRB-55).
  - Writing a mutant for any uncovered row. Each one lands declared, and
    supplying its mutant is its owner's work.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `tools/test/run-tests.sh:132-150`, `run_phase` | the runner names `$T/p<num>.trace`, hands it to the script as an argument, and writes `phase <num> exit=<rc> host=<yes\|no>` after `host_stopped` answers (§8, `:381`) | the script runs as `bash "$script" 2>&1 \| tee "$log"` (`:138`) and the host test is one line, `if host_stopped "$rc" "$log"; then host=$((host+1)); return 0; fi` (`:139`). That line is Phase 59's MR needle, `tools/test/run-cgroup.sh:254`, and Phase 59's C11 reads `run_phase`'s body for a `host_stopped` call (`prog/gate-run-cgroup.chiral:461-467`) | **constrains**: the answer is taken once into `h`, then the phases line is written, then the return happens, so `:139` changes. MR's needle moves to the new call line in the same commit. Under MR, C11 still sees no call and the host stop still reads as a failure, so MR's red set holds. Step 3 |
| `run-tests.sh:66-89`, Phase 1 | Phase 1 writes a trace or takes a phase-level residue entry (§7 item 8, `:349`; §8 `:406`) | `check()` echoes each row and counts in the runner's own process. The rows carry prose labels (`constant 42`). The tally line `inline behavioral:` (`:89`) goes to stdout alone | **constrains**: Phase 1 writes a trace. `check()` takes ids `I1` to `I6` and records through `tr_row`. Each row line and the tally also go to `$T/p1.log`, and the runner writes `phase 1 exit=<0\|1> host=no`. Its six rows land declared, owner `enforcement/N49`. No phase-level entry is needed. Step 3 |
| `run-tests.sh:458-476`, registration | registration's mutants print through the floor function into `$T/registration.trace` (`:373`, `:381`) | `bash "$REG" 2>&1 \| tee "$reglog"` (`:463`). `registration.sh` reads `${1:-}` for `--record` (`tools/test/registration.sh:72`, `:83`). `pretty.sh` G8(e) greps for the substring `bash "$REG"` (`tools/test/pretty.sh:536-542`) | **constrains**: `--trace "$T/registration.trace"` goes after `bash "$REG"`, which keeps G8(e)'s substring. `registration.sh` finds `--record` anywhere in its arguments. The runner writes `phase reg exit=<rc> host=no`, so the phases grammar takes `reg` as a number |
| `lib/evidence/gate-judge.chiral:235-293`, the row and the tally | a trace function beside `gj-row` takes the name, `matched`, `built`, the base vector, the observed vector and the pinned set, prints the trace line and grades the row in one call (§7 item 5, `:342`) | `GjCount` is `(gj-count pass fail)` (`:235`). Only the floor matches on it: `grep -lE '\(gj-count ' prog tools/test lib` finds `gate-judge.chiral` alone. Every native row goes through `gj-ok` or `gj-fail` (`:248-262`); no `prog/gate-*.chiral` prints an `ok` line of its own. `gj-tally` prints the line `run_phase` parses (`:279-290`). The floor has no file path and no stdin | **constrains**: `GjCount` gains a third field holding the trace. `gj-ok` and `gj-fail` record each row they print as a base row, so the floor counts and traces the same rows. `gj-mut` takes the observed red ids, the pinned ids, `matched` and `built`, and builds the vector from the recorded base rows. The design's base and observed vectors are those two lists. `gj-start` reads the `trace <path>` line from the judge's stdin lines; `gj-zero` stays as the start with no path, so a judge started without a trace writes no file. `gj-tally` writes the file whole before its line |
| the same file, the sites other gates edit | none named | Phase 41 edits `gj-ran` in `gj-run` and the `gj-edit-go` call (`tools/test/gate-judge.sh:115-122`). Phase 59 edits five `gj-run` arms (`run-cgroup.sh:245-259`). Registration's MC2 inserts after `(import "prelude/prelude")` and requires exactly one match (`registration.sh:62-67`, `:81`) | **constrains**: the new code repeats none of those texts. One new import, `evidence/gate-trace`, goes below the prelude import. Step 0 re-reads these after `E176` and `E331`, whose SPECs edit this file and narrow its imports (`docs/elements/specs/E331-*-SPEC.md:181-182`) |
| `tools/test/judge.sh` | not named. §6 put the shell edit in each grading helper and in `mutant.sh` | `judge.sh` is the one library every front end sources (`:1-40`), and registration's census exempts it as the builder (`tools/test/census/gate-reach.chiral:14-17`). A new `tools/test/trace.sh` would be a census site outside G9's seed, which blocks (`:9-12`; `records/author-calls.md:546`). Phase 59 copies `judge.sh` as a subject and edits `  [ "$rc" = 99 ] \|\| return 1` (MS1, `run-cgroup.sh:252`). Phase 41's M-P edits `"$JB_REPO/bin/chirality-bin" >"$out.new"` (`gate-judge.sh:107`) | **constrains**: the shell helpers go in `judge.sh`, and the 24 shell gates source it. Neither needle is repeated. The `not-a-phase:` line gains "and writes a shell gate's trace" |
| `tools/test/mutant.sh` | the library's trace line reaches phases 3, 4, 6, 36, 37 (§6) | `mutant.sh` builds mutants and measures them (`mutant_build`, `mutant_differs`, `mutant_red`, `:130-186`). In a dispatched phase the grading is the sourcing script's own `mut_row` (`tools/test/check-cli.sh:130-145`). Phase 59 copies `mutant.sh` and edits its `mutant_red` (MM, `run-cgroup.sh:255`) | **constrains**: `mutant.sh` is unchanged. The five sourcing scripts trace from their own `mut_row`. That leaves Phase 59's MM subject alone |
| the gates' row ids | stable ids where a script has none; names and ids from a closed alphabet, unique within the phase (§8, `:383`) | native labels open with an id almost everywhere. A grep of the first words of literal labels finds eight prose leaders (`inputs`, `the`, `record`, `every`, `a`, `M`, `S`, `SC`) and `M12-M16`. Registration's mutant rows are prose (`prog/gate-registration.chiral:599`). Shell gates run from ids (`apply-word.sh:225`, `R$1`) to prose (`check-cli.sh`'s rows are their descriptions, matched by text against the leg's red log, `:121-127`) | **constrains**: a row's id is its label's first word. It must match `[A-Za-z0-9._-]{1,64}` and be unique among the phase's base rows. A mutant's name must be unique among its mutants. The producer refuses otherwise (step 3, step 4). Each prose label gains an id word. In a shell gate whose mutant check reads the leg's red log, the pinned want-strings change with the labels. Step 0 counts the labels from one suite log |
| a row's `@<line>` (Shape T, `:200`) | each base row carries the line that grades it | the language has no source-position form (`grep -rnE '__LINE__\|here-line\|src-line' lib prog`, empty). A native row is graded inside the floor (`gj-row`, `gate-judge.chiral:264`), whose line says nothing. Bash gives a shell row's call line as `${BASH_LINENO[1]}` inside a helper the gate's `ok` calls | **constrains**: a shell row's `<line>` is the line of its `ok`/`bad` call in the gate script. A native row's is `0`, since the grammar's lines are 1-based and no native row has a source position. For the view, the witness locates a native row as the first line of the phase's judge source holding the id's label literal (`"<id> ` or `"<id>"`). It finds the judge source through the front end's `judge_build` call (`dt-judge-builds`, `lib/evidence/dispatch-table.chiral:252`, as registration does). When the literal is absent the view prints the file and the id. The line is a view aid: no verdict reads it, and `E209` takes none of its five facts from it (`E209-ledger-check-SPEC.md:457-461`) |
| shell mutant helpers | each prints the vector it already computes (§6 basis) | three forms (`enforcement-N11.md` Reading 2). A red set over row descriptions comes from a leg (`check-cli.sh:121-127`). A case number is the fixture's first failing case (`tools/test/diag.sh:95-98`, *"fixture fails at case 13"*). A count is all some print | **constrains**: `tr_mut` records the red ids the helper computes, mapped to row ids where the observation names a row: a leg's red description gives its first word, and a case number gives the row grading that case. Where it names none, the reds are empty and the line covers nothing. Unlike the floor, `tr_mut` does not grade, so a shell gate keeps its own verdict until `N39` ports it. The rows it leaves uncovered land declared |
| native front ends | the path goes to the judge on stdin (§8, `:381`; `enforcement-N10.md:225-228`) | each front end pipes a line set into its judge (`tools/test/default-arm.sh:110-112`). `test-floor.sh:44` and `i64-str.sh:32` re-exec through `contain.sh` with `"$@"`. `effect-row.sh:39` reads `${1:-}` for `--record` | **agrees**: `trace_arg "$@"` finds `--trace <path>` anywhere and sets `TR_PATH`, unexported. `trace_line` adds `trace <path>` to the judge's input. A contained re-exec carries the argument. No mode test misreads `--trace`. A child a judge runs, a mutant judge or a fixture judge, is never handed that line (`gate-judge.chiral:100-102`: a child inherits stdin already at EOF) |
| shell gates that re-run themselves | the trace path is never exported into a subject's environment (§8) | the legs run `bash "$SELF"` with no arguments (`check-cli.sh:124`). No script uses `set -a` or `allexport` (`grep -l`, empty) | **agrees**: a leg gets no `--trace`, so it writes no trace |
| the writer | the judge writes whole, once, through `open-create` (`O_TRUNC\|O_CLOEXEC`, `lib/ports/file.port:15`). A shell gate appends from its one process. No gate runs mutants concurrently | `gj-write-path` is that write (`gate-judge.chiral:416-428`). No `wait` and no `xargs -P` in `tools/test/*.sh` | **constrains**: a shell gate also writes whole, at `tr_close`, by one `printf >"$TR_PATH"`. The end count is only known then |
| Phase 155's mutant judges | not named | a mutant judge cannot read stdin its parent read to EOF (`tools/test/gate-judge.sh:17-21`). `E332` runs a child over a file as `gj-run-argv` over `/bin/sh -c 'exec "$0" <"$1"'` (`docs/elements/specs/E332-peel-census-SPEC.md:54`) | **constrains**: the front end writes the fixture input once, with no `trace` line. The base witness runs each mutant witness over it by `E332`'s form and reads the `  FAIL  ` lines' ids as the mutant's red set, as `prog/gate-test-floor.chiral:773` reads its children |
| pins on the edited shell gates | none named | `pretty.sh` G8(c) pins `diag.sh`, `doc.sh`, `row.sh`, `face.sh` and `render-doc.sh` by sha256 (`pretty.sh:478-485`). `render-doc.sh` pins the first four. `row.sh` and `face.sh` pin `diag.sh` and `doc.sh` (`row.sh:661-664`, `face.sh:542-546`). `doc.sh` pins `diag.sh` (`:593`) | **constrains**: step 4 edits all six. The pins are re-taken in the same commit from the bottom of the cascade up: `diag.sh`, then `doc.sh`, then `row.sh` and `face.sh`, then `render-doc.sh`, then `pretty.sh`. That is the loud path G8(c) exists to force (`pretty.sh:476-477`) |
| the closure | outside the compiler's closure, so no generation cycle (§6) | `chirality_blob_file lib:prog prog/compiler.prog` at `6933bc5a` (E266 has moved it since; step 0 re-takes it), 1,119,243 B, holds no `(def gj-`, `gj-tally`, `dt-phases` or `mu-killed` (`grep -c`, 0) | **agrees**: E208's check runs at every step (`E208-gate-judge-floor-adopted-native-SPEC.md:275-282`) |
| the dated reading | `CR-<census>-<n>` in `records/census-readings.md`, written only by the witness's record route, the previous row `RETIRED` (§7 item 3, `:337`) | `registration.sh --record` reads tree files that exist at any time (`registration.sh:67-73`). This witness reads a run's traces, which live in the suite's `$T`, removed at exit (`run-tests.sh:63`) | **constrains**: `run-tests.sh --record-witness` sets an unexported flag, and the live block passes `--record` to `witness.sh`. The census name is `witness` |
| the tally | the fold's tally row convicts Reading 1's five phases on its first run (§6) | `run_phase` adds a tally only when one parses, with no `else` (`run-tests.sh:141-146`). The five lines still print `N ok, M FAIL`: `apply-word.sh:240`, `:332`; `capture-fields.sh:163`, `:257`; `defunc-blame.sh:266`, `:364`; `apply-spine.sh:261`, `:358`; `crypto.sh:401`. The other 54 dispatched scripts print `passed, failed` or reach `gj-tally` | **agrees**: step 1 repairs nine lines. The witness's WT refuses a log with no tally, so `run_phase` gains no second check. Only the witness reads the tally line |
| the witness's own rows | the live fold runs unnumbered after the table, its falsifiers in a numbered phase, and it never folds its own trace (`:373`; `records/author-calls.md:556`) | registration's block adds its tally (`run-tests.sh:466-469`). Phase 2 gates by exit code and stays out of the count (`:492`) | **constrains**: the live block gates by exit code and adds no tally, as Phase 2 does, so the live fold has no counted row that would need a trace. Its falsifiers are Phase 155's rows, which are counted and folded like any phase's |
| the required set | W5 counts logs against `dt-phases` (`:373`) | `dt-phases` returns dispatched phases and the inline phases 1, 2 and 7 (`dispatch-table.chiral:30-34`). Phase 2 grades itself and Phase 7 asserts nothing (Q1, `:250`) | **constrains**: the required set is every dispatched phase, Phase 1, and registration when the `REG=` invocation is present (E209's `Preg`, `E209-ledger-check-SPEC.md` F8). The witness holds `{2, 7}` as Q1's exclusions with their reasons. An inline phase it does not classify blocks |

- **Constraints carried into §3:**
  - MR's needle moves with `run_phase` (step 3).
  - The shell helpers live in `judge.sh`, and `mutant.sh` is untouched.
  - The pin cascade goes in one commit (step 4).
  - Native rows carry `@0` and the witness locates them.
  - Phase 1 traces with six declared rows.
  - The live block adds no tally.
  - The needles in `gate-judge.chiral` and `judge.sh` are never repeated.
  - Step 0 re-reads after `E176`, `E331` and the rest of the build queue.
- **Refusals:** none. `status: draft`.

### The seams with `E209` and `E211`

- **`E209`** (revisited EN-94 at `e14e8287`, its SPEC audit re-run owed):
  - Held by EN-94: step 5 reads `$T/p<n>.trace` and `$T/registration.trace`
    through `gt-parse`; F7 reads HOST from `$T/phases` (§8, `:405`); labels
    take this alphabet (`E209-ledger-check-SPEC.md:72-74`). This SPEC adds a
    64-byte bound on ids and names, which a key label then also obeys.
  - The audit gave `E213` the Phase 1 seam as the SPEC that lands second
    (`:373`), and `E209`'s F6 still reads *"Phase 1 gains one or a
    phase-level residue entry by `E213`'s SPEC"* (`:146-147`). This SPEC
    picks the trace: Phase 1 writes one with no mutant line. So `E209`'s F6
    for P1 becomes "P1's trace holds no such label", a miss, and its F19
    fixture changes with it.
  - Its front end's no-argument mode must treat `--trace <path>` as no mode
    (`:45-48`).
  - Its live block adds a tally (`:427-431`), and that adds rows the
    assertion line counts with no trace. It either adds no tally, as this
    live block does, or writes a trace.
  - The last three are owed to a `revisit` of `E209` against this SPEC
    (or its pending audit re-run). Whichever element builds second carries
    the edit. If `E209` is built first, step 3 converts
    `prog/gate-ledger-check.chiral` with the other judges.
- **`E211`** (item 9, `:350`; this SPEC is the first of the two):
  - A derived mutant's phase run reaches the witness in this grammar.
  - `N49`'s runner names one trace file per profile,
    `$T/derived/<profile>.trace`. In it, one `trace mutant <derived-name>`
    line per derived mutant and phase carries the vector the phase's own base
    line read under that mutant compiler, over the base rows of the run under
    the promoted one.
  - The witness reads it with `gt-parse`. No TSV reader is built. One grammar
    and one parser serve this witness, `E209` and `N10`'s port protocol clause
    (a) (`enforcement-N10.md:239-242`).
  - `E211`'s SPEC adopts this or opens a revisit here.

### Prior art

- **The kill matrix.** FD-73: rows are mutants and columns are tests
  (MUTMINIMAL:406), and Google mutates per change (MUTGOOGLE:240). A
  `trace mutant` line is one matrix row over a gate's rows. The vector is
  kept whole, GA-18's full-line pin (LIM-14).
- **Out of band.** FD-220 §4 holds a result written to a channel the code
  under test cannot write. Go escapes an in-band marker instead
  (GOTEST2JSON:104-108), which §8 refuses. KTAP lets no non-grammar line
  carry status (KTAPSPEC:174-175), which the parser's refusals keep.
- **The end line** is TAP's plan. TAP14:180, *"a check that the test file
  hasn't stopped prematurely"*. TAP14:186, *"A Harness _must_ treat a TAP
  stream lacking a plan as a failed test"* (pinned under FD-32). The end count
  and W4 are that rule.
- **Unpinned.** Stryker's mutation-testing-report schema has per-mutant
  status and `killedBy` (§7 item 11, fetched 2026-11-19), and `built=no` is
  its `CompileError`. `records/findings.md` greps for Stryker, pitest,
  killedBy, mutation-testing-report and mutmut find nothing. **Owed research:**
  one `research` run pinning that schema and PIT's XML report, before this
  SPEC's audit accepts the comparison. No conclusion here rests on it.

## 3. Change plan (ordered, commit-sized)

**The closure check at every step.** Before and after each step, resolve
`chirality_blob_file lib:prog prog/compiler.prog` into a file, check it is
non-empty, and `cmp` it with the first. Identical blobs mean no compiler source
changed, and nothing is promoted. A differing blob stops the step, and from then
on the step owes [[working-discipline]]'s full recipe up to `C4`. Every judge
is rebuilt by `judge_build` on every run, so a floor edit reaches every judge
with no promotion.

**Queue.** This element builds after the queue the dispatch names: E266, E310,
E176, E315 b to d, E328, E283, E331, E332, E335, E337, E333, E344, E218, E345,
E343, E348, E352, E353 and E209. E243's Phase 46 is building in the working
tree. Each of them adds a native judge, a phase, or both. Steps 3 and 4 are
lib-touching and tree-wide, so they run alone (serialize-promotions), on the
HEAD where they land.

### Step 0: re-checks, no commit

- **Target:** the tree at the step's HEAD.
- **Change:** none. Measure and record in the step-1 commit message:
  - Phase 155 is still free in `run-tests.sh`, `docs/`, `records/` and
    `.planning/`. At `27d32229` the claims run to 153: 150 E209, 151 E351,
    152 E354, 153 E355 (`2395fd19`). 154 is left to E358, whose SPEC is being
    written now. If 155 is taken, use the next
    free number and carry it through every step.
  - The counts:
    - `run_phase` lines (60 at `27d32229`);
    - native front ends, those with a `judge_build` call (35);
    - shell gates (25: 24 with mutants, and `transport.sh`, which has none,
      `:34-37`);
    - `prog/gate-*.chiral` (35 tracked, `gate-tail-stack` the newest, plus E243's
      `prog/gate-peel-index.chiral` untracked);
    - the native judges outside `prog/`: `tools/test/samples/e208_floor_judge.chiral`
      for Phase 41.
  - One suite log at HEAD, run through `tools/contain/contain.sh`. From it,
    each phase's base rows whose label's first word fails the id rule or
    repeats, per phase, and each shell mutant helper's observation form
    (reds, case number, count). This sizes steps 3 and 4.
  - Every needle §2 names still matches exactly once:
    - `run-cgroup.sh` MS1, MR and MM, and `:245-259`;
    - `gate-judge.sh:107`, `:115-122`;
    - `registration.sh:81`.
  - Re-read `gate-judge.chiral` after `E176`'s and `E331`'s edits.
  - `E209`'s state: built or not, and whether its SPEC audit re-run (owed by EN-94) moved any line cited here.
- **Size:** S.

### Step 1: the tally repair

- **Target:**
  - `tools/test/apply-word.sh:240`, `:332`;
  - `capture-fields.sh:163`, `:257`;
  - `defunc-blame.sh:266`, `:364`;
  - `apply-spine.sh:261`, `:358`;
  - `crypto.sh:401`.
- **Change:** `$pass ok, $fail FAIL` becomes `$pass passed, $fail failed`.
  The rest of each line is kept. No other text moves.
- **Gate:** the assertion line rises by exactly the five phases' row count
  (50 on 2026-09-29, re-measured at HEAD). Every phase's verdict is
  unchanged. This step's run mutant arrives at step 5, where WT reddens on a
  log with no tally. Until then the rise is the measurement, and the commit
  message reads it as the repair (§6).
- **Size:** S, nine lines.

### Step 2: the grammar, and Phase 155 on the parser

- **Target:** `lib/evidence/gate-trace.chiral` (new); `prog/gate-witness.chiral`
  (new, fixture mode, the parser rows); `tools/test/witness.sh` (new);
  `tools/test/samples/e213/` (new); `tools/test/census/witness-residue.chiral`
  (new, empty list); `run-tests.sh`, one dispatch line.
- **Change:**
  - **`gate-trace.chiral`**, pure, imports the preludes only:
    - `GtRow (id line ok)`, `GtMut (name matched built vec)` and
      `GtTrace (base muts)`.
    - `gt-id?`, the closed alphabet `[A-Za-z0-9._-]`, 1 to 64 bytes.
    - The formatter:
      - `gt-base-line` gives `trace base <id>@<line>:<ok|bad> …`;
      - `gt-mut-line` gives
        `trace mutant <name> matched=<n> built=<yes|no> <id>:<ok|bad> …`;
      - `gt-file` gives the base line, the mutant lines, and `trace end <n>`,
        where `<n>` is the count of lines before it, each line ending in `\n`.
    - The parser `gt-parse (-> Str GtParseR)` returns `gt-ok` with a
      `GtTrace`, or `gt-refused` with one of these, each carrying the 1-based
      line:
      - `gt-r-control`: a byte below 32 other than the line's `\n`, or 127.
        This is W14(a).
      - `gt-r-shape`: an unknown line kind, a missing, extra or malformed
        field, or a name or id outside the alphabet.
      - `gt-r-rows`: a mutant line's rows are not exactly the base ids, in
        base order. This covers W7 and W14(b).
      - `gt-r-dup`: a second base line, a repeated mutant name, or a repeated
        base id. This is W14(c).
      - `gt-r-end`: the end line is missing, its count is wrong, a line
        follows it, or the last line is unterminated. This is W14(d).
      - `gt-r-bound`: a line over 65,536 bytes, or a file over 4,096 lines.
      - `gt-r-nobase`: no base line before the first mutant line.
    - The facts `E209` reads (`E209-ledger-check-SPEC.md:457-461`):
      - a mutant's name, `matched` and `built`;
      - `gt-differs (-> GtTrace GtMut Bool)`;
      - each row's verdict.
    - `gt-runs? (-> GtMut Bool)`: `built` and `matched > 0`.
    - `gt-covers (-> GtTrace GtMut (List Str))`: the rows bad under the
      mutant and ok in the base, when it runs, else nil.
  - **The bounds' basis.** The largest base line, about 200 rows of 20 bytes,
    is about 4 KB. The most mutants in one phase is about 30 (Phase 116's
    judge has 24, `prog/gate-guard-audit.chiral:168`). Both bounds are
    unmeasured against a real run. The view prints the run's longest line and
    longest file, and the `CR-witness` row records them.
  - **`gate-witness.chiral`**, fixture mode, the parser rows:
    - WG: `gt-parse (gt-file t)` gives `t` back, for every fixture trace.
    - W7, W14a, W14b, W14c and W14d, each a refusal pinned on its whole
      verdict line.
    - The fixtures are in-memory edits of `samples/e213/p901.trace`. W14 has
      four ids, `W14a` to `W14d`.
  - **`witness.sh`**:
    - With no mode, it builds the base judge with `judge_build` and the
      mutant judges.
    - Parser mutants use a scratch lib/ with one edit to `gate-trace.chiral`
      (`JB_LIB`, Phase 41's form, `gate-judge.sh:90-96`). Fold mutants use a
      scratch copy of `prog/gate-witness.chiral` as the root.
    - It writes the fixture input file and runs the base judge with the
      input plus `trace_line` and `mutj <label> <elf>` lines.
    - Each edit is refused unless its needle matches once and the file
      changed (`default-arm.sh:46-54`).
  - **Phase 155's mutants at this step:**
    - MT1: the control-byte refusal is off.
    - MT2: the rows check is off.
    - MT3: the duplicate check is off.
    - MT4: the end check is off.
    - MT5: `gt-base-line` writes its rows reversed.
    - M0: an unedited scratch build, the control.
  - **The dispatch line:**
    `run_phase 155 "the mutant witness on fixtures (E213)" witness.sh`.
  - **The residue module** declares the empty list with its header, on
    `gate-reach.chiral:1-26`'s model.
- **Size:** M. About 400 native lines in `gate-trace`, 250 in the witness's
  fixture half, 90 in `witness.sh`, and six fixture files.

### Step 3: the native producers and the runner files

- **Target:**
  - `lib/evidence/gate-judge.chiral`;
  - `tools/test/judge.sh`;
  - `run-tests.sh`: `run_phase`, Phase 1 and the registration block;
  - `run-cgroup.sh:254` (MR's needle);
  - every native judge at HEAD and its front end, registration and Phase
    155's judge included;
  - Phase 41's judge, `tools/test/samples/e208_floor_judge.chiral`, and its
    front end.
- **Change:**
  - **The floor:**
    - `GjCount` becomes `(gj-count pass fail tr)`. `tr` holds the path (empty
      for none), the base rows, the mutant lines in call order, and a refusal
      text (empty for none). `gj-zero` keeps the empty path.
    - `gj-start (=> (List Str) GjCount)` takes the path from a `trace <path>`
      line.
    - `gj-ok` and `gj-fail` record `GtRow (first-word label) 0 ok|bad`.
    - `gj-mut (=> GjCount GjMut GjCount)`, with
      `GjMut (name what matched built reds pinned)`, prints the row and
      records the line in one call. Neither path writes the row without the
      line. It checks, in order:
      1. A name outside the alphabet, or repeated: a FAIL row, and the
         trace's refusal set.
      2. No base row recorded yet: FAIL, with the refusal set.
      3. A red id absent from the base: FAIL, with the refusal set.
      4. `matched = 0` with a non-empty pin: FAIL, *"the edit matched
         nothing"*. The line is recorded.
      5. Unbuilt: FAIL, *"an unbuilt mutant measures nothing"*. The line is
         recorded with `built=no`.
      6. A built mutant, its edit matched, no red row, and a non-empty pin:
         FAIL, *"survived: every row green"*. The line is recorded.
      7. Reds differing from the pin: FAIL, with both sets. The line is
         recorded from the reds, the observation (Q3, `:252`).
      8. Reds equal to the pin: `ok <name> <what>: RUN, killed, red set
         [<ids>]`, or with an empty pin and `matched = 0`,
         `ok <name> <what>: control, every row green`.

      A line's row is `bad` when its id is among the reds, else `ok`.
    - `gj-tally`, when the path is set:
      - A refusal prints `  FAIL  trace: <why>`, counts it, and writes no
        file.
      - Otherwise it writes `gt-file` through `gj-write-path`. A write error
        prints `  FAIL  trace: not written (<errno>)` and counts it.
      - The tally line comes last, as now.
  - **The judges.**
    - Each `<x>-main` starts from `(gj-start ls)` in place of `gj-zero`.
    - Each mutant-row function computes `matched` (1 when the front end's
      mutant source differs from the base, 0 when it was refused or is the
      control), `built` (a non-empty mutant compiler) and its reds as ids,
      then calls `gj-mut`.
    - The judge's own copy of the four-way check goes, for example
      `gda-mut-row`'s body at `prog/gate-default-arm.chiral:200-220`.
    - Prose labels gain an id word. Registration's mutant rows take their
      label's first word, `M1` to `M16`, `MC1` and `MC2`. Their reds are the
      G ids of the vector they already compute (`rg-pin`, `:568`).
  - **The front ends.**
    - Each one adds `trace_arg "$@"` after sourcing `judge.sh`, and
      `trace_line` to its judge's input.
    - `registration.sh` reads `--record` from any argument.
  - **`judge.sh`.**
    - `trace_arg` and `trace_line`.
    - `tr_row <label> ok|bad` is a no-op without `TR_PATH` or under
      `TR_MUT`. Otherwise it records `<first-word>@${BASH_LINENO[1]}:<v>`.
    - `tr_mut <name> <matched> <yes|no> <red ids…>` records the line over the
      recorded base ids.
    - `tr_close` validates ids and names under the same rules as `gt-id?`. It
      writes the file whole, or prints `  FAIL  trace: <why>`, writes
      nothing, and returns 1.
    - Step 4 is their first caller apart from Phase 1.
  - **`run_phase`.**
    - `bash "$script" --trace "$T/p$num.trace"`.
    - Then `h=no; if host_stopped "$rc" "$log"; then h=yes; fi`.
    - Then `echo "phase $num exit=$rc host=$h" >>"$T/phases"`.
    - Then `[ "$h" = yes ] && { host=$((host+1)); return 0; }`.
    - A missing script writes `phase $num exit=127 host=no`.
    - MR's needle in `run-cgroup.sh:254` becomes the new `host_stopped`
      line, with the replacement `    :`.
  - **Phase 1.**
    - Labels `I1 constant 42` to `I6 enum tag dispatch`.
    - `check()` calls `tr_row` and appends its line to `$T/p1.log`.
    - The tally line also goes to the log.
    - `TR_PATH="$T/p1.trace"; tr_close` runs after `:89`, then
      `phase 1 exit=<0|1> host=no`.
  - **Registration.**
    - `bash "$REG" --trace "$T/registration.trace" 2>&1 | tee "$reglog"`.
    - Then `phase reg exit=$regrc host=no`.
  - **Phase 41 gains:**
    - FT1: a fixture judge's written trace parses with `gt-parse`; its vector
      is the reds handed in and differs from the pin; its end count is right.
    - FT2: a name outside the alphabet fails the tally and writes no file.
    - FT3: `gj-zero` writes no file.
    - The floor mutants, each on a scratch lib/: MTF1, the vector from the
      pin in place of the reds; MTF2, `gj-ok` not recording; MTF3, no end
      line written.
- **Gate:** every phase reads as before, apart from the changed mutant-row
  text. Phase 41's new rows pass with each floor mutant killed on its pin.
  Every native phase leaves a `$T/p<n>.trace` that `gt-parse` accepts, read by
  hand from one suite's `$T` with the flag that keeps it. Phase 59 passes with
  MR on its old red set.
- **Size:** L. About 120 native lines in the floor, 60 shell lines in
  `judge.sh`, and 30 in `run-tests.sh`. Each judge changes 5 to 25 lines,
  mostly deleted (37 judges at `27d32229`). Each front end changes 2. If one commit is too
  wide, split it into 3a (the floor, `judge.sh`, the runner, Phase 41) and 3b
  (the judges). Between them nothing reads a trace, and every phase stays
  green.

### Step 4: the shell producers

- **Target:** the 24 shell gates with mutants, and `transport.sh` (base rows
  only):
  - phases 3 to 6;
  - phases 13 to 20 (`diag`, `doc`, `row`, `face`, `render-doc`, `pretty`,
    `matcher`);
  - phases 24 to 33 and 36 to 38: `arity`, `apply-word`, `capture-fields`,
    `defunc-blame`, `apply-spine`, `encoding`, `recording`, `crypto`,
    `mul-widen`, `span-over`, `membrane`, `extern-honesty`, `keccak-p`.

  The helpers, by the step-0 list: `ok`, `bad`, and per gate `mut_row`,
  `mutant`, `run_mutant`, `g1_mutant`, `g4_mutant`, `poison`, `mut_blob`,
  `mutprog`, `arm_mutant`, `g3_bad`.
- **Change:**
  - Each gate sources `judge.sh` and runs `trace_arg "$@"`.
  - `ok` and `bad` call `tr_row`.
  - Each mutant helper calls its `ok`/`bad` under `TR_MUT=1`, then `tr_mut`
    with its name, the matched count, built, and its reds mapped to ids (§2).
  - `tr_close || fail=$((fail+1))` runs just before the tally line.
  - Prose labels gain ids, and a leg's pinned want-strings follow them.
  - The pin cascade is re-taken in this commit (§2).
- **Gate:** every shell phase reads as before, its mutant rows on their
  re-taken wants. Each leaves a trace `gt-parse` accepts. `pretty.sh` G8(c)
  passes on the re-taken pins, and M10 still moves each one.
- **Size:** L, unmeasured: 4 to 12 lines a helper, plus one line per relabeled
  row (step 0 counts it). Split by phase group if one commit is too wide.
  Every group leaves the suite green.

### Step 5: the fold, the declaration, the view, the live block

- **Target:** `prog/gate-witness.chiral` (the fold, the live mode, the view);
  `tools/test/witness.sh` (`--live`); the residue module (populated);
  `samples/e213/` (the fold fixtures); `run-tests.sh`, the live block.
- **Change:**
  - **The pure fold** `gw-fold` takes six inputs:
    - the table text;
    - the `phases` text;
    - a list of (phase, trace text or none);
    - a list of (phase, log tally or none);
    - each judge source for the view;
    - the entries.

    It returns the tree, the blocking items, and the counts. The rules:
    1. The required set is every dispatched phase, Phase 1, and `reg` when the
       table holds the `REG=` invocation. An inline phase outside `{1}` and
       outside Q1's `{2, 7}` blocks.
    2. A required phase with no `phases` line, or an empty set, blocks. This
       is W5.
    3. A phase whose line reads `host=yes` is HOST. It is neither covered nor
       blocking. Its trace, if any, is not folded. Entries under
       `<script>:` for it are held out of the residue accounting, so none
       reads stale (W11). `host=` is read from the `phases` line only. A log
       ending in `E257`'s sentinel under `host=no` is not HOST (W13).
    4. A non-HOST phase with no trace, or a refused one, blocks, naming the
       refusal (W4, W7, W14), unless an entry lists `<script>`. None does at
       landing.
    5. A log with no `[0-9]+ passed, [0-9]+ failed` line blocks (WT).
    6. A tally `p + f` differing from the trace's base rows plus mutant lines
       blocks (W15). This is the cross-check on a tally read from the shared
       log.
    7. The trace is read from the trace file only. A log is read for its
       tally line and nothing else (W12).
    8. The uncovered rows are every base row of a folded phase in no running
       mutant's `gt-covers`, written `<script>:<id>`. They and the no-trace
       phases are the sites handed to `gj-residue` with the entries. Each
       finding blocks (W1, W2, W3, W6).
    9. The derived half prints `derived: unread, E210 unbuilt` and `E211
       unbuilt`, and blocks nothing (WD).
  - **The view** is `decision-census-gates.md:48-51`'s.
    - On a block it prints the tree: `tools/test/`, then the script, then
      `file:line`, holding only the blocking items.
    - Each item's `file:line` is the row's line, a shell `ok`/`bad` call or
      the located native literal. For a stale, unreasoned or unowned entry it
      is the entry's line in `witness-residue.chiral`. For a phase with no
      trace or no tally it is the script alone.
    - Each item carries its why and one fix: the entry to add (printed whole,
      site, reason and owner left for the author of the fix), the entry to
      delete, the field to fill, or the trace or tally to restore.
    - On a pass it prints every script with `enforced=<n> unproven=<n>`, HOST
      nodes, the derived line, and each node's change since the last
      `CR-witness` row.
    - The verdict line is `witness: pass|block e=<n> u=<n> h=<n> blocks=<n>`.
  - **The live mode.** `witness.sh --live <dir>` hands in the following lines:
    - `table`, the `run-tests.sh` path;
    - `phases <dir>/phases`;
    - `trace <n> <dir>/p<n>.trace` for each that exists, and
      `trace reg <dir>/registration.trace`;
    - `log <n> <dir>/p<n>.log` and `log reg <dir>/registration.log`;
    - `readings`.

    The judge opens each with `gj-read-path` and passes the texts to `gw-fold`.
  - **The live block** follows registration's, with the same comment form:
    - It runs `bash "$WIT" --live "$T" ${WITNESS_RECORD:+--record} 2>&1 | tee
      "$T/witness.log"`. A non-zero exit is `fail+1`, and no tally is added.
    - The assertion line's comment (`:485-490`) names it as gating by exit
      code.
    - Its needle is assembled in Phase 155's WL, the pair of registration's
      witness of the 155 line, as `pretty.sh` G8(e) pairs registration
      (`run-tests.sh:454-457`).
  - **The residue.** From one suite at HEAD, one entry per uncovered row:
    - site `<script>:<id>`;
    - why: the measured reason, e.g. *"M3 observes the fixture's exit, not a
      row"* or *"harness row: checks the mutant inputs"*;
    - owner: the roster row whose element built the gate (its ledger Cites
      cell), `enforcement/N39` for a shell gate until it ports, and
      `enforcement/N49` for Phase 1's six.

    `profile-target.sh`'s eleven take PRB-56's owner. `linear-mint.sh`'s
    uncovered rows (22 on 2026-09-29) and `defunc-blame.sh`'s R1, R5 and R6
    (`defunc-blame.sh:96-100`) take theirs. The live fold then passes (Q7,
    `records/author-calls.md:550`).
  - **Phase 155's fold rows**, over `samples/e213/` and in-memory edits of
    it. The base fixture:
    - `p901`: rows A1 to A3, X1 reddens A1, X2 reddens A2 and A3.
    - `p902`: B1 covered by Y1, B2 declared.
    - `p903`: HOST, with an entry for C1.
    - `p1`: I1 declared.
    - `reg`: G1 covered by R1.
    - The base verdict is pinned as `witness: pass e=5 u=2 h=1 blocks=0`.

    The rows:
    - W1: each mutant line deleted in turn. The new blocks are the rows that
      line alone covered, and the loop count equals the mutant-line count.
    - W2a: X1 at `built=no`. W2b: X1 at `matched=0`. Each leaves A1 unlisted.
    - W3: X1's vector equal to a base in which A1 reads bad. A1 is not
      covered.
    - W4: `p901.trace` removed. `notrace` blocks at `p901`.
    - W5a: an empty set. W5b: one `phases` line dropped.
    - W6a: B2's reason emptied. W6b: B2's owner emptied. W6c: an entry for
      covered A1, stale. W6d: an entry for A9, which no base line holds,
      stale.
    - W11a: the base's HOST p903, its C1 entry not stale. W11b: p903 at
      `host=yes` with a trace that covers nothing. It is still HOST, and its
      rows are not counted.
    - W12: X1 deleted, and its exact line printed into `p901.log`. A1 stays
      unlisted.
    - W13: `p902.log` ends in the HOST sentinel under `exit=0 host=no`. The
      verdict equals the base's.
    - W15: `p901.log`'s tally one short of its trace.
    - WT: `p902.log` with no tally.
    - WL: the live table holds the witness invocation after `REG=`, and the
      same table with that line removed reads absent.
    - WV: W6a's printed tree, pinned whole.
    - WD: the derived line, with a verdict that is not blocked by it.

    Each row is pinned on its whole verdict line.
  - **Phase 155's fold mutants**, each one edit to the scratch judge:
    - MF1: `gt-runs?` answers true.
    - MF2: `gt-covers` drops "ok in base".
    - MF3: a missing trace does not block.
    - MF4: the required-set check is off.
    - MF5: covered rows are handed in as sites too.
    - MF6: HOST is read from the log's last line.
    - MF7: `host=yes` is ignored.
    - MF8: the logs are folded as traces.
    - MF9: the count cross-check is off.
    - MF10: the tally check is off.
    - MF11: a row is covered when any running mutant line exists in its
      phase.
    - MF12: WL's search reads true.
    - MF13: the view's site order is reversed.
    - MF14: `gj-residue`'s findings are filtered to unlisted and stale.
    - MF15: the derived half reads passed.

    Each pin is the whole red set (§4).
- **Gate:** Phase 155 passes, with every mutant killed on its pin. The live
  block reads `witness: pass` with `derived: unread`, and the suite stays green
  with every uncovered row declared.
- **Size:** L. About 700 native lines in the fold, the view and the live mode
  (registration's 1,367 is the largest judge), 40 in `witness.sh`, 25 in
  `run-tests.sh`, about 20 fixture files, and one entry per uncovered row
  (34 or more). Phase 155's cost is unmeasured: 21 mutant judges plus M0 are
  built per run, as Phase 59 builds 19. A single judge build could not be
  timed in this run, since `contain.sh` held it behind the running suite.
  Step 2 times one build and the commit message records the phase's wall.

### Step 6: the dated reading, and the element's rows

- **Target:** `prog/gate-witness.chiral` (the record route, WR);
  `run-tests.sh` (`--record-witness`); `records/census-readings.md`;
  `docs/elements/ledger.md`, `docs/elements/catalog.md`,
  `docs/definitions/status-ledger.md`; the roster row.
- **Change:**
  - **The record route.** `record yes`, `date` and `commit` lines make the
    judge do three things in one write, through `open-create`, as E208's rule
    has it (`E208-gate-judge-floor-adopted-native-SPEC.md:160-182`):
    - append `CR-witness-<n+1>` under a new `## The mutant witness (E213,
      [[goals/enforcement]] condition 4)` heading;
    - set the previous row `RETIRED`, with a fresh `checked:` and a pointer
      forward;
    - write the file whole.
  - **The row's fields:**
    - `state:` OPEN while `unproven > 0`.
    - `claim:` condition 4, `docs/goals/enforcement.md:52-60`.
    - `measured:` `enforced=<n> unproven=<n> host=<n> phases=<n>
      maxline=<n> maxlines=<n>`, then `<script>=<e>e<u>u` for each script on
      the one line.
    - `evidence:` the residue module and `witness.sh` at the commit.
    - `checked:` the date.
    - `element: E213`.
  - **WR**: the route over a fixture readings text, in memory. **MF16**:
    the previous row is not retired.
  - Run `bash tools/test/run-tests.sh --record-witness` once, to write
    `CR-witness-1`.
  - The roster row moves to `built` with what was measured. The ledger and
    catalog states move. The status-ledger row goes at the file's end under
    its rung's Built heading, so no cited line moves (E209's rule). If `E209`
    is built, its L4 key `E213 · P155 MT1 … MF16` goes in the same append.
- **Gate:** WR passes with MF16 killed. `CR-witness-1` exists, written by the
  route. A plain suite run leaves `git status` clean.
- **Size:** S to M. About 120 native lines and one record row.

## 4. Conformance gate

- **Baseline:**
  - No gate writes a trace: `grep -rn 'trace mutant' tools lib prog` is
    empty at `27d32229`.
  - Phase 155 does not exist.
  - Five phases' rows are missing from the assertion line.
  - No `CR-witness` row exists.
- **Expected:**
  - The assertion line rises by the five phases' rows (step 1), then by
    Phase 41's and Phase 155's new rows.
  - Phase 155 reads `witness: <N> passed, 0 failed`, with every mutant below
    killed on its pinned red set.
  - The live block, after registration, prints `witness: pass e=<n> u=<n>
    h=0 blocks=0`, the whole tree, and `derived: unread, E210 unbuilt; E211
    unbuilt`.
  - Every dispatched phase, Phase 1 and registration leave a trace file that
    `gt-parse` accepts.
  - `records/census-readings.md` holds `CR-witness-1`.
- **Named phase:** Phase 155, `tools/test/witness.sh`, and Phase 41's FT1 to
  FT3. The live block runs unnumbered, on registration's route, and gates by
  exit code.
- **Mutants, each actually run, and the rows each must redden.** These are
  the design's intent. Each set is measured at build, and a disagreement is a
  finding, never a re-pin.

  | mutant | edit | pinned red set |
  |---|---|---|
  | M0 | unedited scratch build | none (control) |
  | MT1 | parser: control-byte refusal off | W14a |
  | MT2 | parser: the rows check off | W7 W14b |
  | MT3 | parser: duplicate check off | W14c |
  | MT4 | parser: end check off | W14d |
  | MT5 | formatter: base rows reversed | WG |
  | MF1 | `gt-runs?` true | W2a W2b |
  | MF2 | `gt-covers` without "ok in base" | W3 |
  | MF3 | a missing trace does not block | W4 |
  | MF4 | required-set check off | W5a W5b |
  | MF5 | covered rows handed in as sites | W6c |
  | MF6 | HOST from the log's last line | W13 |
  | MF7 | `host=yes` ignored | W11a W11b |
  | MF8 | logs folded as traces | W12 |
  | MF9 | count cross-check off | W15 |
  | MF10 | tally check off | WT |
  | MF11 | any running line covers its phase | W1 |
  | MF12 | WL's search reads true | WL |
  | MF13 | view order reversed | WV |
  | MF14 | findings filtered to unlisted, stale | W6a W6b |
  | MF15 | derived half reads passed | WD |
  | MF16 | previous reading not retired | WR |
  | MTF1 (Phase 41) | `gj-mut`'s vector from the pin | FT1 |
  | MTF2 (Phase 41) | `gj-ok` records nothing | FT1 |
  | MTF3 (Phase 41) | no end line | FT1 |

  MF4 may also redden W4, since an empty set has no trace. The pin is
  whatever the build measures, read against this table.
- **The sweep's classes, each held by construction or by a row** (§8,
  `:385-397`, and one this SPEC found):

  | class | CWE | held by |
  |---|---|---|
  | a forged result line: a subject prints a trace line | 117 | construction: only the trace files are parsed, and no subject is handed their path (§2, the front ends and legs). W12, MF8 |
  | a forged host stop | 117 | construction: HOST only from the runner's `phases` line, written from the exit code and `host_stopped`. W13, MF6 |
  | one line read as two: a control byte in a field | 117, 93 | `gt-r-control`, and the producers refuse a name or id outside the alphabet (FT2). W14a, MT1 |
  | a separator in a field; a missing or extra field | 1286 | `gt-r-shape` and `gt-r-rows`. W7, W14b, MT2 |
  | two lines for one key | 1288 | `gt-r-dup`. W14c, MT3 |
  | a truncated or interleaved line | 1286 | one writer per file, written whole; `gt-r-end`. W14d, MT4, FT1/MTF3 |
  | a row or mutant that does not exist; a stale listed name | 20 | `gt-r-rows` for a row outside base; `gj-mut`'s rule 3; stale entries. W7, W6c, W6d, MF5 |
  | no trace read as no failure | 20 | fail closed: W4, W5a, W5b, MF3, MF4 |
  | flooding the reader | 400 | the trace file is apart from subject output; `gt-r-bound` at 65,536 bytes a line and 4,096 lines |
  | **a forged tally** (this SPEC): a subject prints `N passed, M failed` into the log the tally is read from | 117 | the gate prints its tally last, after every subject it runs has exited, and the fold cross-checks the tally against the trace's row count. W15, MF9 |
  | a no-trace phase read as clean (Reading 1's shape) | 20 | WT, MF10 |
  | a HOST phase read as covered, or convicted as missing | n/a | W11a, W11b, MF7 |

  The named limit (§8, `:399`) stands: a subject with write authority under
  the suite's uid could write a well-formed trace file. Shard 8's fuel and
  effect row are the hold for a program nobody trusted.
- **Done when:** on the step-6 HEAD, one suite run through `contain.sh` shows
  Phase 155 and Phase 41 green with every mutant above on its pin, and the
  live block reads `witness: pass` over every required phase. `gt-parse`
  accepts every trace in that run's `$T`. `CR-witness-1` is in
  `records/census-readings.md`, written by the route.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The derived half: W8 to W10, and the blocks on a required gate absent, a
    required mutant unrun, and a live mutant with no owed fixture and no
    equivalent entry. They are owed to a `revisit` of `E213` once `E210` and
    `E211` are built (`:372`). Until then requirement 6's widening reads
    unmet (`docs/arcs/enforcement-arc.md:565`).
  - Each uncovered row's mutant belongs to the owner its entry names. Each row
    reads gated and unproven until a mutant runs (Q6,
    `records/author-calls.md:549`).
  - Shell gates grading their own mutant rows, where the trace records and
    does not grade: `enforcement/N39`, the ports.
  - `mutant.sh`'s matrix: PRB-55, `owner: none`.
  - The `PEND` gates' mutants: author-held.
  - `E168`'s one `MutRun` per `Gate`: beside `enforcement/N10`.
- **Owed outside this file:**
  - A `revisit` of `E209` against this SPEC: F6 and F19 for P1,
    the front end's no-argument mode with `--trace`, and its live block's
    tally (§2).
  - `E211`'s SPEC: the derived trace file (§2).
  - One `research` run pinning Stryker's report schema and PIT's XML report
    (§2 Prior art).
  - The doc tier at build: `docs/banks/verification.md` shard 7's build-state
    line, `docs/definitions/testing-floors.md:287-292`'s mechanical check,
    and `records/gate-audit.md` GA-04, GA-07 and GA-21 against the first
    reading.
- **Follow-on:**
  - `E209` reads the traces.
  - `E208`'s port protocol clause (a) compares two traces.
  - `E210` and `E211` feed the derived half.
  - `enforcement/N21` rolls up classes, with no input from this element.
- **Related:** [[arcs/parts/enforcement-N11]] · [[goals/enforcement]]
  condition 4 · [[decisions/decision-census-gates]] · [[banks/attack-position]]
  shard 3 · FD-73 · FD-220 · `E208`, `E209`, `E210`, `E211`, `E168`, `E257`,
  `E332` · GAP-03 · PRB-55, PRB-56 · LIM-14.
