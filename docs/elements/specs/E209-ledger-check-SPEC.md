---
element: E209
slug: ledger-check
title: **The ledger judge**
design: arcs/parts/enforcement-N38.md
status: audited
updated: 2026-11-19
---

# E209 SPEC: **The ledger judge**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N38.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** each rung row under a `## Built` heading of `docs/definitions/status-ledger.md` carries a `Gate` cell. A native judge,
  `prog/gate-ledger-check.chiral`, runs after the registration witness on every
  suite run. It reads the ledger, the dispatch table, this run's trace files and the runner's `$T/phases` (§3 step 5, §6).
  ⚑ This read "the ledger, the dispatch table and this run's phase logs" until 2026-11-19: `E213`'s position sweep moved every trace out of the phase log, which each subject also prints to (`docs/arcs/parts/enforcement-N11.md:377-407`).
  It blocks on four things:
  - an ENFORCED row whose key is missing, names an undispatched phase, or names
    a mutant that did not run, build, differ and redden its phase in this run;
  - a GATED, UNPROVEN row whose key names no dispatched phase;
  - a dispatched phase, or an element a `run_phase` title names, that no key
    and no residue entry accounts for;
  - a residue entry that is stale, or has no reason or no owner.

  Its own gate is Phase 150.
- **Chosen shape:** Shape K, the design's call (`enforcement-N38.md:238-242`,
  shape at `:205-218`). The key sits in the ledger row and has a fixed grammar.
  The judge is native on `E208`'s floor, judges L1 to L4
  (`:246-263`), prints the view (`:264-266`) and runs the falsifiers X1 to X7 in
  memory (`:267-273`). Questions 1 to 9 stand as the design dispositioned them
  (`:277-285`).
- **Names and rules this SPEC fixes,** which the design left to the build or
  which E208 settled after it:
  - **The judge** is `prog/gate-ledger-check.chiral`, a raw `.chiral` entry
    module with the entry `gate-ledger-check-main`. It is built by
    `tools/test/judge.sh`'s `judge_build` with `bin/chirality-bin` (ruling
    `records/author-calls.md:698`; E208 SPEC `:117-128`). The design's
    `prog/ledger-check.prog` (`enforcement-N38.md:309`) is no longer an
    admissible kind for a judge. §2 F5.
  - **The front end** is `tools/test/ledger-check.sh`, dispatched as Phase 150. It has three modes, each found anywhere in its arguments. `--live <dir>` judges this run's trace files and `$T/phases` in `<dir>`, and the suite's unnumbered block calls this mode. `--record` writes the dated reading.
    With neither it runs the fixture gate, and any other argument is no mode. From `E213`'s step 3 `run_phase` calls every dispatched script with `--trace <path>` (`E213-gate-witness-SPEC.md:433`), and that step converts this front end to hand the path to the fixture gate through `trace_arg` and `trace_line` (`:103`, `:149-150`).
    ⚑ This read "With no argument it runs the fixture gate", and step 3 "with no argument", until 2026-11-19: Phase 150's call then carries `--trace <path>`, which a no-argument test reads as an unknown mode (`E213-gate-witness-SPEC.md:142-143`).
    ⚑ `--live` read "judges this run's logs" until 2026-11-19; since EN-94 it lists trace files and `$T/phases`, never a log (step 4).
  - **The residue** is `tools/test/census/ledger-residue.chiral`, a `.chiral`
    data module of `gj-entry` values: site, why, owner
    (`lib/evidence/gate-judge.chiral:296`). It is imported by the key
    `ledger-residue` under the census root that `judge_blob` adds
    (`tools/test/judge.sh:44-47`). The precedent is
    `tools/test/census/gate-reach.chiral:1-12`. It replaces the design's
    `ledger.manifest` (`:312`). §2 F5.
  - **The dated reading** is a `CR-ledger-<n>` row in
    `records/census-readings.md`. It has E208's six fields and RETIRED
    treatment (E208 SPEC `:150-183`), and only `ledger-check.sh --record`
    writes it. It replaces the design's row in `records/enforcement-arc.md`
    (`:313`).
  - **The key grammar.** A Gate cell is written in plain text, with no code span,
    so `ledger-lint` check A's code-span scan stays out of it
    (`tools/ledger-lint/ledger-lint.py:163-187`). The grammar:
    `<elements> · <clause>; <clause>…`.
    - `<elements>` is `E<n>` separated by `, `, or `—` when there are none.
    - A clause has one of three forms:
      - `P<n>` followed by zero or more mutant labels;
      - `Preg` followed by zero or more labels. This is the unnumbered registration witness, whose trace is `$T/registration.trace` (`enforcement-N11.md:381`). §2 F8.
        ⚑ This read "whose log is `$T/registration.log` (`tools/test/run-tests.sh:460` at HEAD)" until 2026-11-19: the log stays the person's view, and step 5 reads the labels from the trace file.
      - `derived <profile>: <def> <def>…`.
    - A cell of `—` alone is an empty key.
    - Labels are matched exactly, each unique within its phase (`docs/arcs/parts/enforcement-N11.md:201`), and drawn from `E213`'s closed alphabet: letters, digits, `.`, `_` and `-` (`enforcement-N11.md:383`), 1 to 64 bytes (`trc-id?`, `E213-gate-witness-SPEC.md:276`; ⚑ *no bound until the 2026-11-19 re-audit, though `E213` `:134-135` binds a key label to it*).
      Any other token in a clause is `K:bad`, so no label carries the key's own separators (`·`, `;`, `,`, a space).
      ⚑ The grammar fixed no alphabet for a label until 2026-11-19; `E213`'s trace now takes its names from this one, and a label outside it could never match a trace.
    - The live ledger judge has no token and cannot appear in a key, because it
      would judge its own row.
  - **A row** is a line opening `| ` under a heading opening `## Built`, up to
    the next `## ` heading. The column header and its separator are not rows.
    The diagnostics banner table at `status-ledger.md:60-67` is not a row (Q5).
    Blank lines inside a rung's table are skipped. §2 F11.
  - **A row's filed rung** is the one its heading names: ENFORCED, GATED,
    IMPLEMENTED or SEEDED. One rung may sit under more than one `## Built`
    heading, which is how rows appended at the file's end are read (§3 step 1).
    **The Gate cell** is a row's last cell, so SEEDED's three columns and the
    others' two read alike.
- **Non-goals.**
  - The trace grammar, its parser and the `$T/phases` reader. They are `E213`'s (`enforcement/N11`, §8), `trc-parse` and `trc-phases` in `lib/evidence/gate-trace.chiral`, and step 5 imports them.
    ⚑ This named the trace grammar and its parser alone until 2026-11-19; `$T/phases` is the runner's file `E213`'s position sweep added (`enforcement-N11.md:381`).
  - The kill matrix a derived clause reads. It is `E211`'s
    (`enforcement/N49`), and step 6 reads it.
  - A tier other than every run. That is `enforcement/N44` (Q6).
  - The class cells of [[bug-classes]]. Those are `enforcement/N21` (Q8).
  - Repairing the phases that skip at shallow depth. That is
    `enforcement/N36` (Q9).
  - Moving any row to another rung. The judge reports the computed rung and
    blocks on disagreement, and it never rewrites the ledger (Shape G refused,
    `:220-230`).
  - Re-filing the three IMPLEMENTED rows that cite gating phases. §2 F12 and
    §5 cover them.

## 2. What the code forces

Every design citation was re-taken at HEAD `170f8225` on 2026-11-19. Ledger
lines from the design's `:153` on sit ten to twenty-three lower now. The
rung split is `status-ledger.md:163-178`, with the interim reading at
`:173-176` and *"Every gate owes a run mutant"* at `:178`. The ENFORCED table is
`:194-217`, the GATED table `:218-223`, the IMPLEMENTED table `:225-239`, the
SEEDED table `:241-254`, and "status source of truth" `:320`. The ruled text
(`records/author-calls.md:545-549`, `:698`) reads as the design and E208 cite it.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/evidence/gate-judge.chiral:43-427` (E208, built 2026-10-08, `docs/elements/ledger.md:479`) | `N10`'s floor, unbuilt then (`enforcement-N38.md:151`) | built: `gj-read-path` (`:88`), `gj-stdin-lines` (`:112`), `gj-row`, `gj-ok`, `gj-fail` (`:248-264`), `gj-tally` (`:279`), `gj-residue` over `GjEntry` (`:296-349`), `gj-edit` (`:401`), `gj-write-path` (`:417`) | **agrees** |
| `lib/evidence/dispatch-table.chiral:30-175` | a dispatch-table reader with no `lib/` home (`enforcement-N38.md:317-320`, seam `:329`) | built. `dt-phases` gives `ph-dispatched` and `ph-inline` (`:114-175`), and its header names this judge as the second importer (`:5-6`). Its inline rule reads `echo "=== Phase <digits>:` at line start (`:136-157`), which is the form at `run-tests.sh:79`, `:98` and `:181`. `run_phase`'s own `echo "=== Phase $num:` (`:137`) is indented and carries no digits, so it is no match | **agrees** |
| Reading 2, the dispatch table (`enforcement-N38.md:78-87`) | 25 numbered `run_phase` lines; inline phases at `:73`, `:92`, `:172`; registration at `registration.sh:50-55` and `run-tests.sh:398-417` | 58 `run_phase` lines at HEAD (3 to 147, unordered: `:424`, `:427-429`, `:431` and `:434-436` follow higher numbers), plus inline 1, 2 and 7 at `:79`, `:98`, `:181`, so 61 dispatched. Registration is the native `prog/gate-registration.chiral` (rows G1 to G9 and C1, C2 at `:24-48`), invoked unnumbered at `run-tests.sh:438-474`. The probe `e209p1` (below) read the same 61 through `dt-phases` | **constrains**: counts move (F4) |
| Reading 2, the logs (`:82`, `:86`) | a log per phase in `$T/p<num>.log`, the scratch directory removed at exit | `run_phase` tees `$T/p$num.log` (`run-tests.sh:134`, `:138`), Phase 2 tees `$T/p2.log` (`:112`), registration `$T/registration.log` (`:460`), and `T` is `mktemp -d` with an EXIT trap (`:63`). **Phases 1 and 7 write no log** | **constrains**: F6 |
| `tools/test/judge.sh:62-87`, a HOST stop (E257, after the design) | a phase runs or fails | `host_stopped` and `suite_verdict`: a phase stopped for a host reason is *"never green, never a failure"* (`run-tests.sh:62`), and the suite returns 99 (`judge.sh:32-35`; ⚑ *read `:31-34` until the 2026-11-19 re-audit*) | **constrains**: F7 |
| `docs/definitions/status-ledger.md:194-254`, the rung tables | 29 rows, four two-column tables (`enforcement-N38.md:213`, `:311`) | 42 rows: ENFORCED 19 (`:198-204`, `:206-217`), GATED 2 (`:222-223`), IMPLEMENTED 11 (`:229-239`), SEEDED 10 (`:245-254`). SEEDED has **three** columns (`:243`), so Gate is its fourth. A blank line at `:205` splits the ENFORCED table, and `:217` runs into the `:218` heading with no blank line. The probe counted 42 | **constrains**: F1, F11 |
| Reading 3, ledger rows against the table (`:88-122`) | ten built elements and phases 1 and 31 unaccounted; rows cite undispatched 8, 12, 22 | re-read by a scratch script over both HEAD files, prose citations only. **20 dispatched phases are cited by no rung row**: 1, 13 to 18, 20, 24, 29, 31, 32, 50, 56, 60, 75, 77, 79, 122, 135. **18 title elements are named by no rung row**: E157 (13), E158 (17), E174 (15), E175 (16), E181 (18), E182 (24), E189 (32), E196 (29), E197 (30), E248 (50), E255 (56), E258 (60), E259 (61), E278 (75), E279 (77), E284 (79), E322 (122), E338 (135). E159 and E130/E131 are now named. Phase 12 is dispatched (`:156`). The SEEDED rows `:245` and `:247` cite undispatched 63, 8 and 22. E248's element-ledger state reads `design` (`docs/elements/ledger.md:501`) while Phase 50 dispatches its gate | **constrains**: F2 |
| Reading 4, mutant labels (`:124-145`) | four of six ENFORCED rows give a count | 19 ENFORCED rows. Counts or ranges still stand in for labels in several of them, for example `:200` *"14 mutants"* and `:201` *"five mutants"* | **constrains**: F3 |
| `docs/arcs/parts/enforcement-N11.md:195-224`, `:280`, the trace (E213) | `N11`'s trace grammar and parser, built before this element (`enforcement-N38.md:177-180`, `:316-320`) | `E213` is minted with no SPEC (`docs/arcs/enforcement-arc.md:565`), and its part *"predates the widening and owes a revisit"* (same row). `grep -rln 'trace mutant' tools lib prog` finds nothing, so no gate prints the line. Today a mutant's result prints in each gate's own form: `M1: RUN, killed, red set [...]` in native judges (`prog/gate-open-ro.chiral:256`), and `mut_row` in shell gates (`tools/test/check-cli.sh:130`) | **constrains**: F9. L2's named reading waits on E213 (step 5). This ordering was the design's own (`:315-316`) |
| `enforcement/N49`, `E211` | the matrix exists from N49's first run (`:317-318`) | minted, unbuilt (`docs/elements/ledger.md:482`) | **constrains**: F10 |
| `records/author-calls.md:698`, E208 SPEC `:135-149` | `prog/ledger-check.prog`, `ledger.manifest`, a reading in `records/enforcement-arc.md` | a judge is a raw `.chiral`; phase-1 file kinds only, with no `.manifest`; a census reading is a `CR-` row in `records/census-readings.md` (`records/census-readings.md:18-21`) | **constrains**: F5 |
| registration and ledger-lint, against this element's job | none reads the ledger against the table (`enforcement-N38.md:162`) | **still none.** Registration reads only the table, the scripts, the judges and the closures. G1 to G6 check script against table, G7 and G8 check reach and builder, and G9 counts unreached `prog/*.prog` and `tools/test/*.sh` (`prog/gate-registration.chiral:24-48`). Ledger-lint's one reader of the status ledger is check A, which tests that code-span paths exist (`ledger-lint.py:163-187`). Checks J, N, AB and AC read `docs/elements/ledger.md`. No check reads a phase number or a mutant label against the ledger. What this element reuses: `dt-phases`, `gj-residue`, and G5 (*"no phase number is dispatched twice"*, `gate-registration.chiral:29`), on which L1's phase-to-log map rests | **agrees**: no overlap |
| `tools/test/judge.sh:44-47`, `bin/chirality-resolve.sh:293-294` | the judge built once | `judge_blob` resolves a root outside every root by its imports, which is how `registration.sh:56-63` builds over scratch copies. G8 refuses any non-comment line of a run-set script that names a judge's basename and is not a `judge_build` call (`gate-registration.chiral:35-38`) | **constrains**: the front end's basename (`ledger-check`) must not contain the judge's (`gate-ledger-check`), and the live block in `run-tests.sh` names only `ledger-check.sh` |

**The flags.** These are design claims that no longer hold. None breaks
Shape K or a row. All but F12 are counts, file kinds or inputs that moved,
and F12 is a case the design did not meet. Each is carried into §3:

- **F1. The table size.** It is now 42 rows on four tables, and SEEDED's Gate
  cell is its fourth column. The design said 29 rows and two columns
  (`:213`, `:311`).
- **F2. Reading 3's counts.** There are now 20 unaccounted phases and 18
  unaccounted elements, against the design's 2 and 10. The catalog row's
  measurement (`docs/elements/catalog.md`, E209) is stale with them. Step 0
  re-takes the counts at the implementer's HEAD, because every build in
  flight adds a phase and a row.
- **F3. Reading 4.** The *"four of six"* is now some of 19. Step 1 reads each
  gate's labels from its script or judge.
- **F4. Reading 2's line numbers and count.** The reader already handles
  both forms, so nothing changes in shape.
- **F5. The design's three file kinds.** `.prog`, `.manifest` and the
  `records/enforcement-arc.md` reading are refused by `:698` and E208's §1.
  The renames are in §1.
- **F6. A phase with no trace file.** A named-mutant clause on a phase that wrote no `$T/p<n>.trace`, or one `E213`'s parser refuses, has nothing to read, so L2 blocks on it with the reason *"phase writes no trace"*.
  Phases 2 and 7 write none. Phase 1 writes `$T/p1.trace` from `E213`'s step 3, six base rows `I1` to `I6` and no mutant line (`E213-gate-witness-SPEC.md:445-454`), so a named mutant on P1 finds its trace and no line for its label: a miss, `computed: GATED, UNPROVEN` (step 5), and not this block. A bare `P1`, `P2` or `P7` in a key is fine for L1, L3 and L4.
  ⚑ This read "Phases 1 and 7 write no log", with the reason *"phase writes no log"*, until 2026-11-19 (EN-94: L2 reads trace files and never a log, `enforcement-N11.md:381`); and then "Phases 1 and 7 write none today; Phase 1 gains one or a phase-level residue entry by `E213`'s SPEC" until 2026-11-19, when that SPEC picked the trace (`E213-gate-witness-SPEC.md:136-141`).
- **F7. HOST.** E257 landed after the design. A named-mutant clause whose phase's `$T/phases` line reads `host=yes` prints `HOST` for that row. The runner writes that line only after `host_stopped` answers, from exit 99 and the sentinel last line together (`judge.sh:27-30`, `run-tests.sh:139`), and the judge reads no phase log, so a subject printing the sentinel cannot reach it.
  HOST is neither ok nor bad, and when HOST is its only non-ok outcome the judge ends through `host-stop` (`lib/evidence/host-stop.chiral:83-86`, which `evidence/gate-judge` imports at `:34`), so its last line is the reserved one and its exit 99. ⚑ *Read "the judge exits 99" until 2026-11-19 (SPEC re-audit): `host_stopped` needs that line last as well as the code, and a bare 99 counted as a failure.* The
  live block then counts it through `host_stopped`, which is
  `suite_verdict`'s three-valued rule (`judge.sh:32-35`; ⚑ *read `:31-34` until 2026-11-19*).
  ⚑ This read "whose phase log ends in the HOST line" until 2026-11-19: read from the log alone, a subject that prints `E257`'s sentinel last forged a host stop (`records/findings.md` FD-220; `enforcement-N11.md:388`).
- **F8. Registration's mutants.** Registration's in-memory and closure
  mutants (`M1` to `M16`, `MC1` and `MC2`) run in an unnumbered witness, so
  under the design's phase-only grammar the registration half of E208's row
  could not be keyed. Hence the `Preg` token. It counts as dispatched when
  `run-tests.sh` carries the `REG=` invocation (`:456`), which `pretty.sh`
  G8(e) already witnesses.
- **F9. L2's named reading has no input until E213 lands.** This SPEC lands
  L1, L3 and L4 first, each complete in its own rows. L2 named is step 5,
  and E209 reads `built` only after step 5. Before that the live view prints
  `L2: unread, E213 unbuilt` beside each ENFORCED row and does not pass it.
- **F10. A derived clause fails closed until E211 lands.** It prints
  `L2:bad derived <profile>: no E211 kill matrix in this run`.
- **F11. The parser reads rows by heading.** The blank line at `:205`, which
  leaves twelve ENFORCED rows rendering with no header, is a doc-tier defect.
  E209 does not repair it, because removing a line shifts every ledger
  citation below it. §5 carries it.
- **F12. Three IMPLEMENTED rows cite gating phases**: `:229` cites 73, `:231`
  cites 30, 68, 69 and 72, and `:232` cites 12 and 81. A gate contradicts the
  rung's definition, *"no gate fails if you break it"* (`:157-158`). The
  design's Q4 reasoning (*"promoting is a filing someone argues, demoting is
  mechanical"*, `:280`) gives the judge's behaviour: it prints such a row as
  `under-filed` and never blocks. The re-filing is the doc tier's (§5).

**Prior art.** FD-73 §4 and §5 (`records/findings.md:2828-2830`) pin the two
halves. DO-178 traces each requirement to its tests and asks for no mutant
(`MCDCTUT:440`). Google mutates changed lines and traces no requirement
(`MUTGOOGLE:240`). FD-73 also records that no published system checks both
per build (`:2856`). The ledger key is the trace from claim to gate, and L2 is
the per-build killed-mutant half. Requirement-tracing tools that run per build
(OpenFastTrace, which imports coverage tags from source and reports items not
covered) answer L1 and L4's direction from claim to test and back. No `FD` row
pins them. Query run 2026-11-19: *"OpenFastTrace requirement tracing uncovered
items build fails coverage test tags"*. It returned OFT's design spec (deep
coverage, duplicate-item detection) and Eclipse Ankaios's use of it as a report
step, and it did not show whether OFT exits non-zero on a gap. **Owed
research:** one `research` run pinning OpenFastTrace's user guide, on whether
an uncovered item fails the trace. Doorstop is a second candidate. The SPEC
quotes neither.

**The probe** (`e209p1`, scratchpad, not committed): one `judge_build` with
`bin/chirality-bin` and one run under `tools/contain/contain.sh`, over HEAD's
`run-tests.sh` and `status-ledger.md`. It imports `evidence/gate-judge` and
`evidence/dispatch-table` and prints `dt-phases`' count split by arm, and the
rows under `## Built` headings. Result: `phases 61 dispatched 58 inline 3`, `built-rows 42`; `contain.sh: rc=0 peak=35MB cap=1024MB oom_kill=0`. The floor reads both files and the reader parses HEAD's table as §2 counts it.

- **Constraints carried into §3:** the three renames (F5); the `Preg` token
  (F8); no log for P1 and P7 (F6); HOST (F7); L2's two halves after E213 and
  E211 (F9, F10); the front end's basename (G8); reading rows by heading
  (F11); re-taking the counts at HEAD (F2); `under-filed` (F12); new rows
  at the file's end, since every rung table ends above cited lines.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

No step touches the compiler's closure. The judge and its fixture judge sit
under `prog/` and `tools/test/samples/`, import only `evidence/*`, `ports/*`
and the preludes, and are built by `judge_build` with the promoted binary.
Registration's C1 and C2 hold that line on every run
(`gate-registration.chiral:39-42`). **Nothing is promoted and no generation
is built.** Each step's check is that the compiler blob is unchanged: resolve
`prog/compiler.prog` under `lib:prog` before and after, `[ -s ]`, then `cmp`.
No step edits `lib/`. If a step finds it must, it stops and reports, because a
`lib/` edit is compiler source under [[working-discipline]].

Both `tools/test/run-tests.sh` and `docs/definitions/status-ledger.md` are
edited by nearly every build in flight (`E266`, `E310`, `E176`, `E315`, `E328`,
`E283`, `E331`, `E332`, `E335`, `E337`, `E333`, `E344`, `E218`, `E345`, `E343`,
`E348`, `E352`, `E353`). So steps 1 and 4 build in a worktree of HEAD, re-take
step 0 there, and land through the shared land rule (PRB-150, owner
`enforcement/N51`). Another lane's uncommitted `run_phase` lines are never
this element's input.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Here `prog/` holds only the judge, which
> sits outside `prog/compiler.prog`'s closure, so the rule reduces to the
> unchanged-blob check above.

### Step 0: re-take at HEAD. Waits on nothing

- **Target:** none written.
- **Change:** at the implementer's HEAD, take four readings:
  - the dispatched phases (`dt-phases` over `run-tests.sh`);
  - the 42-or-more rung rows;
  - per row, the phases and labels its prose cites, and per gate the labels
    its script or judge prints;
  - the phases and title elements that no row names.

  This is the list step 1 keys or enters as residue. Record the counts in
  the step 1 commit message.
- **Size:** S.

### Step 1: the Gate column, and rows for what no row names. Waits on step 0

- **Target:** `docs/definitions/status-ledger.md`, the four `## Built`
  tables, and new sections at the file's end.
- **Change:**
  - **The header.** Each header and separator gains `| Gate |` and `|---|`
    (8 lines edited in place).
  - **The Gate cell.** Each row gains one, in the §1 grammar. The elements
    are those its claim covers.
    - An ENFORCED row names every label it rests on, read from the gate. A
      count such as `:200`'s *"14 mutants"* becomes the labels. A part of the
      claim no label reaches stays named in the Evidence cell, as `:176`
      requires.
    - A GATED row names its phases, and its labels where any exist (Q4).
    - An IMPLEMENTED or SEEDED row names its elements and, where its prose
      cites a gate, that phase.
    - E208's row adds `Preg` with registration's labels.
  - **New rows.** For each element and phase step 0 found on no row, write a
    row on the rung its gate puts it on, with Evidence from its
    `docs/elements/ledger.md` build note. The rows go **at the end of the
    file**, after `## Maintenance` (`:318-325`), under one new heading per
    rung that gains rows, of the form `## Built: <RUNG>, rows added
    <date> (E209)`, the colon form of `:218` (⚑ *read `## Built —` until the 2026-11-19 re-audit, a dash `tools/prose-lint/prose-lint.sh` counts in every heading it would add*), each with its own header and separator carrying `Gate`
    and a sentence saying the section sits at the end because the tables
    above are cited by line. That is `docs/definitions/bug-classes.md:564`
    and `:656`'s precedent. Every line from `:1` to `:325` keeps its number,
    and the 349 line citations of `status-ledger` in 130 tracked files
    (`git grep -ohE 'status-ledger(\.md)?(:| line | lines )[0-9]+'`,
    2026-11-19) stay pointed where they were. §1's rung-by-heading rule
    reads these rows. ⚑ *Read "append a row at the end of the rung table its gate puts it on"
    until 2026-11-19 (SPEC audit): each rung table ends mid-file (`:217`,
    `:223`, `:239`, `:254`), and lines below each are cited (`:218` to
    `:253` and `:297-302` among them), so an append there moved every
    citation below it. The same text claimed `ledger-lint` check G re-reads
    every line citation; it checks only that a `.py` or `.chiral` span fits
    its file's length (`tools/ledger-lint/ledger-lint.py:457-500`), and it
    never reads a citation of this file.*
  - **Residue.** Where a filing cannot be measured, the site goes into the
    residue instead (step 2) with its reason and owner. Phase 31 (*"N1 slices
    1 and 2"*, `run-tests.sh:376`) names no element and is keyed as `— · P31`
    on a crypto-kernels row, an appended row where no rung row covers the
    kernels.
  - **The blank line.** `:205` is left as it is (F11).
- **Size:** M. About 42 cells, 8 header lines and up to about 20 appended
  rows, re-counted at step 0.

### Step 2: the judge, L1, L3, L4, and the residue. Waits on step 1

- **Target:** `prog/gate-ledger-check.chiral` (new),
  `tools/test/census/ledger-residue.chiral` (new).
- **Change:**
  - **The judge's front matter.** It is a raw entry module. Its `;` header
    lists the stdin keys and the rows, on `gate-registration.chiral:1-48`'s
    model, and it imports `evidence/gate-judge`, `evidence/dispatch-table`,
    `ledger-residue` and the preludes. Its stdin keys are:
    - `ledger <path>`
    - `table <path>`
    - `ptrace <num> <path>`, one for each `$T/p<num>.trace` the live block finds; `regtrace <path>`, `$T/registration.trace`; `phases <path>`, `$T/phases`. Step 5 reads all three, no key carries a log, and no key opens with the word `trace`, which `E213`'s `gj-start` reads as the path of the judge's own trace (`E213-gate-witness-SPEC.md:375-376`)
    ⚑ These read `log <num> <path>` and `reglog <path>`, the phase logs, until 2026-11-19 (EN-94, `enforcement-N11.md:381`); and the phase key read `trace <num> <path>` until 2026-11-19, a line `gj-start` would take for this judge's own trace path.
    - `readings <path>`, `records/census-readings.md`, read on every run so
      the pass view prints each node's change since the last `CR-ledger`
      row (`decision-census-gates.md:51`)
    - `mode live|record`, and under `record` the `date <d>` and `commit <c>`
      lines registration's `--record` hands its judge
      (`gate-registration.chiral:19-20`)

    ⚑ *Read `mode live|fixture|record` with no `readings`, `date` or
    `commit` until 2026-11-19 (SPEC audit): the fixture judge of step 3 has
    its own entry, so no mode names it, and `--record` cannot write the
    reading E208's rules ask for without the file, the date and the
    commit.*
  - **The residue as an argument.** The judge's checks take the residue list
    as a parameter. `gate-ledger-check-main` passes `ledger-residue`'s value
    and the fixture judge its own, so a fixture never reads the live
    residue.
  - **Reach until step 3.** No `judge_build` call names this judge until
    step 3's front end, so its header carries a `; not-a-phase:` line with
    that reason, which G7 prints PEND (`gate-registration.chiral:31-34`),
    and step 3 deletes the line. Without it G7 reads the step 2 commit bad.
  - **Its parts:**
    - the row parse (§1);
    - the key parse, where a malformed cell is its own finding `K:bad <line>
      <cell>` and never an empty key;
    - **L1**: an ENFORCED row is keyed, and every `P<n>` is a `dt-phases`
      number and `Preg` matches `REG=`;
    - **L3**: a GATED row names at least one dispatched phase;
    - **L4**: every dispatched number and every title `E<n>` appears in some
      key or as a residue site (`P<n>` or `E<n>`), and `gj-residue` gives
      the unlisted, stale and unreasoned or unowned findings;
    - the `under-filed` print (F12);
    - the derived clause failing closed (F10);
    - the view (`enforcement-N38.md:264-266`), with the census tree on
      [[decisions/decision-census-gates]]'s form (`:44-51`);
    - the falsifiers **X4** (a key's phase renumbered to an undispatched
      number) and **X6** (a dispatched phase's only keyed row deleted), run
      in memory on copies of the live inputs and each pinned on its full
      verdict line. Each refuses a vacuous subject: no ENFORCED row to edit,
      or no phase with exactly one keyed row, reads `X<n>: nothing to
      mutate`, bad.
  - **The ENFORCED view.** Until step 5 an ENFORCED row prints `L2: unread,
    E213 unbuilt` (F9).
  - **The residue module** holds only what step 1 could not key, each entry
    cited to its owner's roster line, on `gate-reach.chiral:14-26`'s header
    model.
- **Size:** L, about 350 to 450 native lines; the residue 0 to 20 entries.

### Step 3: Phase 150, the judge's own gate. Waits on step 2

- **Target:** `tools/test/ledger-check.sh` (new); `tools/test/samples/e209/`
  (new): `table.sh`, `ledger.md` (step 5 adds the trace sets; ⚑ *a `logs/` stood here until the 2026-11-19 re-audit, which no row of any step reads*), and
  `e209_fixture_judge.chiral`, which imports `gate-ledger-check` and holds
  its fixture residue inline. `tools/test/run-tests.sh` gains
  `run_phase 150 "the ledger judge on fixtures (E209)" ledger-check.sh`,
  appended after the last dispatch line.
- **Change:** with no mode argument (§1), the front end first builds the live judge,
  `judge_build "$J" gate-ledger-check-main`, as a row of its own: a failed
  build is a failed row. That call is what names `$J`, so the copies the
  mutants take through `$J` satisfy G8, and it reaches the judge, so step
  2's `; not-a-phase:` line is deleted here. It then builds the fixture
  judge and runs it over the fixture set. It runs the rows below.

  | row | the fixture | the pinned verdict |
  |---|---|---|
  | F1 | the base, with one rung under two `## Built` headings and a non-`Built` section between them, and a blank line inside a rung's table (§1) | `K:ok L1:ok L3:ok L4:ok`, exit 0 |
  | F2 | an ENFORCED key naming `P9`, which is undispatched | `L1:bad` |
  | F3 | an ENFORCED row with an empty key | `L1:bad` |
  | F4 | a GATED key naming no dispatched phase | `L3:bad` |
  | F5 | a dispatched phase, and a title element, that no key names | `L4:bad`, both sites printed |
  | F6 | three residue cases: an entry covering F5's element (ok), a stale entry (bad), an entry with no owner (bad) | as stated per case |
  | F7 | a malformed Gate cell | `K:bad`, with the line named |
  | F8 | a derived clause | `L2:bad … no E211 kill matrix` |
  | F9 | `Preg` against a table with and without `REG=` | `L1` ok, then bad |
  | F10 | an IMPLEMENTED key naming a dispatched phase | `under-filed` printed, verdict ok |
  | F11 | `tools/test/run-tests.sh` itself. It joins Phase 150 in step 4's commit, the one that writes the line it reads (⚑ *landed at step 3 until the 2026-11-19 re-audit, red from step 3 to step 4*) | exactly one non-comment line contains `bash "$HERE/ledger-check.sh" --live "$T"` |

  F11 is half of the pair witness. The other half is L1 on E209's own row
  keyed `P150` (step 4), so neither invocation can be dropped with one
  edit, which is the `pretty.sh` G8(e) pairing (`run-tests.sh:452-455`).

  **Mutants.** Each is a text edit to a scratch copy of the judge. The edit's
  needle must match exactly once, as in `registration.sh:61-66`. The copy
  sits at the root of a scratch copy of `lib/`, a real directory and never
  a symlink (the guard at `tools/test/gate-judge.sh:93`), and the fixture
  judge is built over it by `JB_LIB=<scratch> judge_build`, the use
  `tools/test/judge.sh:37-39` documents and `tools/test/gate-judge.sh:92-96`
  makes. The lib root is searched first (`judge.sh:47`) and the first root
  holding a key wins (`bin/chirality-resolve.sh:219-223`), so the import
  `gate-ledger-check` resolves to the edited copy ahead of `prog/`'s. The
  script names the judge's basename only through the variable a
  `judge_build` call reads, which G8 requires
  (`gate-registration.chiral:35-38`). Each mutant is run on the fixtures
  and pinned on its red set. ⚑ *Until 2026-11-19 (SPEC audit) the step did
  not say how a fixture judge that imports the judge from `prog/` reads an
  edited copy. `judge_blob` hard-codes `prog/` as a root
  (`judge.sh:47`), so an edited copy in a scratch directory is not what
  the import resolves.*

  | mutant | the edit | red set |
  |---|---|---|
  | ML1 | the dispatched test answers true. One predicate answers a clause's phase for both forms, `P<n>` against `dt-phases` and `Preg` against `REG=`, and L1 and L3 both call it | {F2, F4, F9}: F4's GATED key then names a dispatched phase (⚑ *read {F2, F9} until the 2026-11-19 re-audit, which held only if L3 kept a second dispatched test*) |
  | ML1E | an empty ENFORCED key is accepted | {F3} |
  | ML3 | L3's test is dropped | {F4} |
  | ML4P | the phase half of the census collects no site | {F5} |
  | ML4E | the element half of the census collects no site | {F5, F6}: F6's covering entry names an element no longer collected, so it reads stale |
  | MR | the residue's stale finding is dropped | {F6} |
  | MK | a malformed cell reads as an empty key | {F7} |
  | MD | the derived clause is accepted | {F8} |
  | M0 | none: every mutant source differs from the base, built, and its `judge_blob` output carries the edited text, so the build read the copy and not `prog/`'s | none |

  The front end prints the tally `ledger-check: <p> passed, <f> failed`.
- **Size:** M, about 150 shell lines, the fixture judge about 120 native lines,
  and about 10 fixture files.

### Step 4: the live block and the first reading. Waits on step 3

- **Target:** `tools/test/run-tests.sh`, a block after registration's
  (`:438-474` at HEAD), unnumbered on registration's precedent and with the
  same comment form. `tools/test/ledger-check.sh`'s `--live` and `--record`
  modes. `records/census-readings.md`. `docs/definitions/status-ledger.md`,
  E209's own row.
- **Change:**
  - **The live block.** It runs `bash "$HERE/ledger-check.sh" --live "$T"` and tees `$T/ledger.log`.
    F11 joins Phase 150 in this commit (step 3). It counts a host stop through `host_stopped` and any other non-zero exit as `fail+1`, and adds no tally. It gates by exit code, as Phase 2 and `E213`'s live block do (`E213-gate-witness-SPEC.md:111`, `:591-592`), so the suite's assertion line counts no row of this block, and no counted row lacks a trace.
    ⚑ This read "adds the tally as registration's block does" until 2026-11-19: registration's rows are traced into `$T/registration.trace` from `E213`'s step 3, and this block's tally would add counted rows that no trace carries (`E213-gate-witness-SPEC.md:144-146`).
    The live judge is handed no `--trace`, so `gj-start` finds no path and it writes no trace of its own (`E213-gate-witness-SPEC.md:96`).
  - **`--live`.** The front end lists `$T/p*.trace`, `$T/registration.trace` and `$T/phases` as `ptrace`, `regtrace` and `phases` lines, never a `.log`,
    builds `gate-ledger-check-main` with `judge_build`, and runs it in `mode live`.
    ⚑ This listed `$T/p*.log` and `$T/registration.log` as `log` and `reglog` lines until 2026-11-19 (EN-94, `enforcement-N11.md:381`), and the phase key as `trace` until 2026-11-19 (step 2).
  - **`--record`.** This mode reads no trace file and no `$T/phases` (⚑ *read "no logs" until the 2026-11-19 re-audit; since EN-94 no mode reads a log*), and skips L2 by name. It appends
    `CR-ledger-1` with `state: OPEN` while the residue is non-empty, under
    E208's field rules. Write the dated reading **before** any residue entry
    is touched (`enforcement-N38.md:313`).
  - **E209's own row.** Phase 150 is dispatched from step 3, and its title
    names E209, so L4 blocks on both unless a key names them. The row is
    appended to step 1's ENFORCED section at the file's end, keyed
    `E209 · P150 ML1 ML1E ML3 ML4P ML4E MR MK MD`. Its claim is L1, L3 and
    L4, which those mutants run in Phase 150 and turn red, the interim
    reading of `status-ledger.md:173-176`. Its Evidence names L2 as the part
    no mutant reaches yet, as `:176` requires. ⚑ *The row waited for step 5
    until 2026-11-19 (SPEC audit), which left the live block of step 4
    blocking on its own phase and F11's pair half-built.*
- **Size:** S, about 25 lines in `run-tests.sh`, about 30 in the front end,
  and one ledger row.

### Step 5: L2, the named reading. Waits on `E213` built

- **Target:** `prog/gate-ledger-check.chiral`; the fixture set; and
  E209's own row in `docs/definitions/status-ledger.md`, edited in place.
- **Change:**
  - **The import.** The judge imports E213's trace parser and its `$T/phases` reader from the
    `lib/evidence/` module E213's SPEC names, `trc-parse` and `trc-phases` in `lib/evidence/gate-trace.chiral` (`E213-gate-witness-SPEC.md:43-46`, `:283`, `:298-303`). It needs from each trace: the
    label, `built`, `matched`, whether the vector differs from base, and each
    row's ok or bad (`enforcement-N38.md:248-254`). `gate-trace` gives them as a `TrcMut`'s name, `matched` and `built`, `trc-differs`, and each `TrcRow`'s verdict (`E213-gate-witness-SPEC.md:304-307`).
    ⚑ This read "If E213's revisit changes the line, this step reads whatever record its parser returns, which carries those five facts or E213's SPEC owes them" until 2026-11-19, when E213's SPEC audit named the module, both readers and the five facts.
    The judge defines no `trc-` name, so the import adds no `duplicate label` (`lib/module/resolve.chiral:57`).
  - **L2.** For each named clause of an ENFORCED key, each label's line in `P<n>`'s trace file,
    `$T/p<n>.trace` (`$T/registration.trace` for `Preg`), as E213's parser returns it, must show:
    - `built=yes` and, beside it,
    - `matched>0`, the two read as one test, `trc-runs?` (`E213-gate-witness-SPEC.md:308`), whose body `E213`'s MF1 gates (⚑ *read as two field tests until the 2026-11-19 re-audit, with no fixture or mutant on `matched`*);
    - a vector that differs from base;
    - at least one row bad.

    Exceptions, read in this order. First the phase's `$T/phases` line: a keyed phase with no line, or a `$T/phases` the reader refuses, blocks, and a line reading `host=yes` prints HOST (F7) whatever the trace file holds or lacks. Then the trace: a keyed phase with no trace file, or one E213's parser refuses (a control byte, a wrong row count, a duplicate key, a missing or wrong `trace end` line), blocks (F6). ⚑ *No order stood until the 2026-11-19 re-audit. A host-stopped gate exits through `host-stop` before `gj-tally` writes its file (`E213-gate-witness-SPEC.md:401-406`), so a no-trace test read first left HOST unreachable.*
    ⚑ This read "each label's trace in `P<n>`'s log (or registration's for `Preg`)", with "no log is a block" and "a HOST-stopped log prints HOST", until 2026-11-19 (`enforcement-N11.md:377-407`, FD-220).
    A miss prints `computed: GATED, UNPROVEN` and the two fix lines (`:252-254`).
  - **Falsifiers.** X1, X2, X3, X5 and X7 join X4 and X6 in memory, the design's edits (`enforcement-N38.md:267-273`) made on the trace set: X1 deletes a named label's line from its trace file, X7 empties the trace set. X1 to X3 refuse a run with no named label, and X5 one with no GATED row, as `X<n>: nothing to mutate`, bad, as X4 and X6 do (⚑ *the edits read the design's logs, and only X4 and X6 refused a vacuous subject, until the 2026-11-19 re-audit*).
  - **Phase 150's new rows:**
    - F12, a passing trace; F13, X1; F14, X2, the label's line at `built=no`, and a second keyed label's line at `matched=0`; F15, X3, a vector equal to a base that holds one bad row; F16, no row bad, under a vector that differs from a base holding one bad row. Each F14 line differs from base with a row bad, so only `trc-runs?` blocks it; F15 passes the red test and F16 `trc-differs`, so each blocks on its one test (⚑ *read "F13 to F16, X1 to X3 and no row bad" until the 2026-11-19 re-audit: over an all-ok base, a vector equal to base has no bad row, so the red test and `trc-differs` blocked the same fixtures and ML2D and ML2R survived*);
    - F17, HOST: a `host=yes` line, for a phase with no trace file, prints HOST, and with no other non-ok outcome the run's verdict is host, the value `gate-ledger-check-main` ends on through `host-stop` (F7); an `exit=0 host=no` line and an `exit=99 host=no` line, each for a phase with no trace file, block, whatever the phase's log ends in;
    - F18, an empty trace set; F19, a named mutant on P1, whose fixture trace holds `I1` to `I6` and no mutant line, beside its `phase 1 exit=0 host=no` line (`E213-gate-witness-SPEC.md:453-454`): a miss, `computed: GATED, UNPROVEN`, never the reason *"phase writes no trace"*;
    - F20, a trace file without its `trace end` line, and a keyed phase with no `$T/phases` line: each blocks.
    ⚑ F17 read "HOST" and F18 "an empty log set", and F20 did not exist, until 2026-11-19 (`enforcement-N11.md:388`, `:392`).
    ⚑ F19 read "a named mutant on P1", P1 then writing no trace and the verdict F6's block, until 2026-11-19 (F6).
  - **Phase 150's new mutants:**
    - ML2R, the red test dropped (red set {F16}); ML2B, `trc-runs?` unread ({F14}); ML2D, `trc-differs` unread ({F15}); ML2H, HOST read as a pass ({F17}); ⚑ *ML2B read "`built` unread", and these four and ML2E carried no red set, until the 2026-11-19 re-audit*
    - ML2C, HOST read from `exit=99` in place of `host=`, the code alone (red set {F17});
    - ML2E, an empty trace set accepted ({F18}, pinned on its full verdict line, which names the empty set).
    ⚑ ML2C did not exist, so step 5 had five mutants, and ML2E read "an empty log set", until 2026-11-19.
  - **The view.** `L2: unread` goes.
  - **E209's own row.** Phase 150's own mutant results print in E213's
    grammar, and step 4's row is edited in place: its key becomes
    `E209 · P150 ML1 ML1E ML3 ML4P ML4E MR MK MD ML2R ML2B ML2D ML2H ML2C ML2E`,
    and its claim gains L2 named. No line moves.
    The roster row and `docs/elements/ledger.md` move to `built`.
- **Size:** M, about 120 native lines, 9 fixture trace sets with their `$T/phases` files, and 6 mutants.

### Step 6: L2, the derived reading. Waits on `E211` built ⚑ *2026-11-19, the SPEC audit: this step leaves the build; it is owed to a `revisit` of E209 that runs when `E211` is built, and E209 reaches `built` at step 5.*

- **Target:** `prog/gate-ledger-check.chiral`, and Phase 150's F8.
- **Change:**
  - **The derived reading.** For a derived clause, the judge reads E211's
    kill matrix for the profile in this run, through the reader E211's SPEC
    places in `lib/evidence/`. It blocks on a live mutant in a named `def`
    unless that mutant is a listed equivalent (`enforcement-N49.md` Q8).
  - **The fixture.** F8 becomes a passing and a failing fixture.
  - **The mutant.** MD's red set moves to the failing one.
- **Size:** S to M, sized when E211's matrix form exists.

## 4. Conformance gate

- **Baseline:**
  - **The suite.** At HEAD `170f8225`, 61 phases are dispatched and nothing
    reads the ledger against them (§2).
  - **Phase 150** does not exist.
  - **The census.** Of the 42 rung rows, none carries a key. 20 dispatched
    phases and 18 title elements are named by no row, and the SEEDED rows cite
    three undispatched phases.
- **Expected:**
  - **Phase 150** reads `ledger-check: N passed, 0 failed`. At step 3 these
    are the live judge's build, F1 to F10 and the 8 mutants (step 4 adds F11; ⚑ *read "F1 to F11" here until the 2026-11-19 re-audit*), each
    `RUN, killed` on its pinned red set, plus M0. Step 5 adds F12 to F20 and 6 mutants.
    ⚑ This read "F12 to F19 and 5 mutants" until 2026-11-19: F20 and ML2C came with `E213`'s position sweep (§6).
  - **The live block.**
    - Ledger rows: every row is keyed.
    - L1 and L3: no `bad`.
    - L4: every dispatched phase and title element is accounted for, by a
      key or by a reasoned and owned residue entry.
    - X4 and X6 are pinned on their lines.
    - From step 5, every ENFORCED row computes ENFORCED, or the run fails
      naming it.
  - **The reading.** `CR-ledger-1` is written.
  - **Unchanged:** the compiler blob is byte-identical before and after, and
    registration's G1 to G9 and C1, C2 stay green. G2 sees `ledger-check.sh`
    dispatched, and G7 and G8 see both judges reached through `judge_build`.
- **Named phase:** Phase 150, `tools/test/ledger-check.sh`, plus the
  unnumbered live block after registration.
- **Mutant:** the mutant table in steps 3 and 5. For example, ML1 makes the
  dispatched test answer true, and F2's ENFORCED key naming `P9` then reads
  `L1:ok`, so F2 goes red. ML2R drops the red test, and F16's mutant that left
  every row ok then reads ENFORCED, so F16 goes red. Each mutant is built and
  run, never assumed.
- **Done when:**
  - **Steps 1 to 4:** Phase 150 passes with every mutant killed on its pinned
    set, the live block passes on the tree with every row keyed and the census
    accounted for, and `CR-ledger-1` stands in `records/census-readings.md`.
  - **Step 5:** E209 is `built` when, in addition, each ENFORCED row's
    named mutants are read from E213's traces in the same run and found
    killed.

## 5. Residue and links

- **Deliberately unbuilt:**
  - **Tiers.** A mutant run at a tier other than every run is
    `enforcement/N44`'s (Q6).
  - **Class cells.** [[bug-classes]]' ENFORCED cells are `enforcement/N21`'s
    (Q8).
  - **Depth.** Phases 25, 27 and 28 at shallow depth are `enforcement/N36`'s
    (Q9; `status-ledger.md:203`). L2 blocks on them there, correctly.
  - **The blank line** at `status-ledger.md:205`, which splits the ENFORCED
    table (F11). This is a `doc-audit` of [[status-ledger]], and it is the same
    run as the next item. Folding step 1's sections at the file's end back
    into their rung tables moves lines too, so it belongs to the same run,
    which re-points every citation it moves.
  - **The three under-filed IMPLEMENTED rows** at `status-ledger.md:229`,
    `:231` and `:232` (F12). A `doc-audit` of [[status-ledger]] re-files them
    against the rung definitions, and it can land before or after this
    element.
  - **E248's element-ledger state** `design` (`docs/elements/ledger.md:501`)
    against a dispatched Phase 50 (F2). This is ledger-lint check AC's class.
    The owner is E248's lane.
  - **Stale design citations** that this SPEC reads past rather than edits.
    The catalog row's measurement, F2. The roster row's
    *"ten built elements … Phases 1 and 31"* (`docs/arcs/enforcement-arc.md:592`).
    Condition 4's *"the ledger check are unrostered"*
    (`docs/goals/enforcement.md:59-60`). Each is a `revisit` of its own
    document, triggered by this SPEC.
  - **The per-build habit.** After step 4, every build that puts its
    build-state change in [[status-ledger]] (the home
    `docs/definitions/working-discipline.md:188` names) writes its row's Gate
    cell, or the live block blocks. The agent tier's implement procedure
    owes that one line, and the agent tier writes it. ⚑ *Cited an agent-tier
    path for the way out until 2026-11-19 (SPEC audit).*
  - **Prior art:** the OpenFastTrace pin, as owed research (§2).
- **Follow-on:**
  - `E213`, minted, its SPEC audited 2026-11-19 (`docs/elements/specs/E213-gate-witness-SPEC.md`), which owes its build. Step 5 waits on it. Its step 2 appends `E213`'s own status-ledger row, keyed `E213 · P155 MT1 MT2 MT3 MT4 MT5 MT6`, so L4 never blocks on Phase 155's title (`:348-353`); this element keys no `E213` row. If this element builds first, `E213`'s step 3 converts this judge and its front end to write traces (`:149-150`). If `E213` builds first, the edit is this element's, since whichever SPEC builds second carries it (`:147-149`): step 3 lands Phase 150 writing its trace, each counted row one base row or one mutant line (`:96`, through `gj-mut` or `judge.sh`'s `tr_row`, `tr_mut` and `tr_close`, `:378-431`), or `E213`'s witness blocks the phase. ⚑ *Only the first order was written until the 2026-11-19 re-audit.*
    Step 5 also rests on the seams §6 names, which `E213`'s SPEC now holds.
    ⚑ This read "which owes its part's revisit, its SPEC and its build" until 2026-11-19 (EN-94), then "its design re-audited `status: audited` at `43d3c574`, which owes its SPEC and its build" until 2026-11-19.
  - `E211`, minted, which step 6 waits on.
  - `E210`, minted, which names the profile `def`s a derived clause cites
    (design seams, `enforcement-N38.md:331`).
- **Related:** [[status-ledger]]; [[decisions/decision-census-gates]];
  [[banks/verification]] Shard 7; `E208`
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md`);
  `enforcement/N10`, `N11`, `N21`, `N36`, `N44`, `N48`, `N49`;
  `records/author-calls.md:545-549`, `:698`; `records/findings.md` FD-73.
- **NEEDS-AUTHOR:** none. Every fork above follows from the design's Q1 to Q9,
  E208's settled homes, or a ruling cited at its line.

## 6. The position sweep: [[banks/attack-position]] shard 3, the gate log

Added 2026-11-19 by a `revisit` against `E213`'s design re-audit (`docs/arcs/parts/enforcement-N11.md:377-407`, `43d3c574`), from the table at `docs/banks/attack-position.md:351-365`, researched in `records/findings.md` FD-220. The position: this judge parses four inputs, and from step 5 a fifth and sixth. The status ledger, `run-tests.sh` and `records/census-readings.md` are tracked files, written by builds and read whole through `gj-read-path`; no subject prints into them. The trace files `$T/p<n>.trace` and `$T/registration.trace`, and the runner's `$T/phases` line per phase (`phase <num> exit=<rc> host=<yes|no>`, `enforcement-N11.md:381`), are the run's evidence. The judge reads no phase log: no stdin key carries one (step 2), and `--live` lists none (step 4). Its own log `$T/ledger.log` carries ledger text, labels from the closed alphabet and paths, so the live block's `host_stopped` on it reads this judge's own exit and last line.

| class | CWE | where it reaches this judge | how `E209` holds it |
|---|---|---|---|
| a forged result line: a subject prints text spelling a trace line | 117 | only through a phase log, which this judge does not read | construction: labels are read from the trace files the runner names, which no subject is handed (`E213`'s W12 witnesses the shared side) |
| a forged host stop: a subject prints `E257`'s sentinel last | 117 | F7, which read HOST from the log until 2026-11-19 | HOST only from a `host=yes` line in `$T/phases`, which the runner writes after `host_stopped` needs exit 99 and the line together (`judge.sh:27-30`). Phase 150's F17; mutants ML2H, ML2C |
| one line read as two: a newline or carriage return inside a field | 117, 93 | a trace or `$T/phases` field; a ledger row is one line of a tracked file | `E213`'s parser refuses a control byte (its W14(a)), and a refused file is F6's block (F20). A key label outside the alphabet is `K:bad` (§1) |
| a separator inside a field, or a field missing or extra | 1286 | the Gate cell's own separators; trace rows; the `$T/phases` fields | key labels from the closed alphabet, so `·`, `;`, `,` and a space never sit inside one, and a malformed cell is `K:bad` (Phase 150's F7). Trace and `$T/phases` field counts are `E213`'s parser's (W7, W14(b)); a refused line blocks the phase |
| two lines for one key, or lines that disagree | 1288 | a second trace line per (phase, mutant); a second `$T/phases` line per phase | `E213`'s parser refuses both (W14(c)), and a refused file blocks every named clause it would have read. Two ledger rows keying one phase is the meant case: L4 counts either, X6 reads the phase with one row |
| a truncated or interleaved line | 1286 | a trace file cut short; a `$T/phases` cut short | one writer per file. A trace without its `trace end <n>`, or with a wrong count, reads as no trace and blocks (F6, F20); a keyed phase with no `$T/phases` line blocks (F20) |
| a line naming a row or mutant that does not exist, or a stale listed name | 20 | a key label no trace carries; a key phase not dispatched; a stale residue site | a label no trace carries is a miss, `computed: GATED, UNPROVEN` (step 5); an undispatched phase is `L1:bad` (Phase 150's F2); a stale residue entry is `gj-residue`'s finding (Phase 150's F6) |
| no trace read as no failure | 20 | every named clause | fail closed: no trace file, a refused trace, no `$T/phases` line or an empty trace set blocks (F6, F18, F20, ML2E); HOST is never ok and exits 99 (F7) |
| a flood until the trace is lost or the reader runs out | 400 | the trace files and `$T/phases` | apart from subject output, so their size is the harness's; `E213`'s parser bounds a line's length and a file's line count. The tracked inputs are the tree's own size |

The shard 4 classes outside this table reach nothing here: the key grammar is flat (674, 776, 409), builds no object from the text (502), and its fields are ASCII ids with no canonical form (180).

**Seams with `E213`'s SPEC**, held there since its audit: the `$T/phases` reader is `trc-phases`, in `lib/evidence/gate-trace.chiral` beside `trc-parse`, and refuses a control byte, any other shape and a phase named twice (`E213-gate-witness-SPEC.md:298-303`), so this judge parses no runner line of its own; the runner writes a `$T/phases` line for every `run_phase` phase, for Phase 1 beside its trace, and for registration as `reg` (`:438-440`, `:452-454`, `:457`).
Phases 2 and 7 get neither a line nor a trace, so a labelled clause on either blocks (F6, F20) and a host stop in Phase 2 never reaches L2; a bare `P2` or `P7` serves L1, L3 and L4.
⚑ This read "Seams owed to `E213`'s SPEC, which step 5 waits on with its build", and asked a `$T/phases` line for Phase 2's host stop at `run-tests.sh:115`, until 2026-11-19.

**Named limit,** `E213`'s (`enforcement-N11.md` §8): a subject with ambient write authority under the suite's uid could find `$T` and write a well-formed trace file or `$T/phases` line. The parser rules catch a malformed one only. The hold for a program nobody trusted is shard 8's, fuel and an effect row with no file authority (`docs/banks/attack-position.md:142`).

**Prior art.** FD-220: Go's test2json recognises a harness line behind a marker byte that every relayed test line must escape (GOTEST2JSON:104-108), the in-band fallback `E213` refuses; KTAP lets no line outside its grammar carry a status (KTAPSPEC:174-175), which this judge's miss rule matches; the out-of-band file is construction. No further query run: the sweep's sources answer this judge's side.
