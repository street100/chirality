---
element: E208
slug: gate-judge-floor-adopted-native
title: "**The gate judge floor, adopted: a native judge built by the promoted binary reads the artifacts a shell front end built, observes them …"
design: arcs/parts/enforcement-N10.md
status: implemented
updated: 2026-10-08
---

# E208 SPEC: **The gate judge floor, adopted: a native judge built by the promoted binary reads the artifacts a shell front end built, observes them …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N10.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `tools/test/registration.sh` judges nothing. It lists
  its inputs and hands them on stdin to `prog/gate-registration.chiral`, a
  native judge written as a raw entry module and built by `bin/chirality-bin`
  whatever `CHIRALITY_COMPILE` says. That
  judge carries G1 to G6 and M1 to M7 as today, and it reddens on four more
  things: a judge program no run script reaches, a judge built by anything
  other than the promoted binary, a floor module inside the compiler's import
  closure, and a census site nobody accounted for. It prints condition 5's
  reach census and the tally that `tools/test/run-tests.sh:421` already
  parses. The floor it is written on, `lib/evidence/gate-judge.chiral`, has a
  phase of its own whose judgment is native too.
- **Chosen shape:** Shape J, the design's §5 call
  (`docs/arcs/parts/enforcement-N10.md:264`, shape at `:215-251`): a judge
  floor beside the test floor, the build half left in shell, the witness as
  the floor's first consumer, the reach census riding the witness, and the port
  protocol (a) to (d) at `:238-247`, applied first to the witness itself.
- **Names and rules this SPEC fixes,** which the design left to the build:
  - **`lib/evidence/expect.chiral`**, new: the pure core of the test floor,
    moved out of `lib/evidence/test-floor.chiral` unchanged. It holds `ExProv`,
    `prov-rank`, `Obs`, `CheckR`, `obs-cmp`, `ObsKey`, `obk-show`, `Expect`,
    `ex-check` and `obs-show`, and imports `prelude/prelude`, `prelude/list`,
    `prelude/string` and `evidence/ddc` only. §2 gives the reason.
  - **The stdout arm** (design Q2, `enforcement-N10.md:273`, *"The SPEC names the arm"*):
    `(ob-stdout (b Bytes))` on `Obs`, compared by `ddc`'s `bytes=?` like
    `ob-bytes`. It is a separate arm because `ob-bytes` reads *"the emitter
    produced these bytes"* (`lib/evidence/expect.chiral:60`) and a child's
    stdout is a different observation.
  - **The stderr arm:** `(ob-stderr (b Bytes))` on `Obs`, compared by
    `bytes=?` like `ob-stdout`, for the same reason: a child's stderr is a
    third observation, and E207's rows read a compiler diagnostic, which the
    compiler writes to stderr (`docs/elements/specs/E207-domain-separator-SPEC.md:124-127`,
    `:178-181`; `tools/test/run-tests.sh:182`). The stream is captured apart by
    the spawn row (`records/author-calls.md:703`).
  - **`lib/evidence/gate-judge.chiral`**, new, every top-level name prefixed
    `gj-`. It imports `evidence/expect`, `runtime/proc`, `ports/ports` and the
    preludes, and gives a judge five things: a file read (`gj-read-path`, the
    read-only `open-ro` crossing imported from `lib/ports/file.port`, where
    `tool-authority/TA1` (`E240`) placed it, a 64K loop over `read`, and the
    descriptor released by `adopt-fd` then `fd-close`), the stdin line list
    (`gj-stdin-lines`), a run of a pre-built ELF by path under a deadline
    (`gj-run`, over the spawn row's bounded run, returning a sum
    `gj-ran (exit Obs) (out Obs) (err Obs)`,
    `gj-signaled (sig I64) (out Bytes) (err Bytes)`,
    `gj-timed-out (out Bytes) (err Bytes)` or `gj-spawn-err (e SpawnErr)`, with
    no sentinel exit code; `out` is an `ob-stdout` and `err` an `ob-stderr`),
    ⚑ *read "over `proc-spawn` and `wait`" with three arms and no stderr until
    2026-10-04; the spawn row (`records/author-calls.md:703`, ruled (B):
    `enforcement/N52`, [[decisions/decision-child-run-deadline]] §8, §9)
    settles that a child runs under a deadline, killed when it passes, timed
    out its own outcome, and stdout and stderr returned apart, with `gj-run`
    its first consumer. The grace before `SIGKILL` is `:730`'s and a
    descendant that leaves the group is killed with the child's cgroup
    (`:731`, cgroup v2 `cgroup.kill`). Prior art: FD-100 (six runners hold
    the deadline in the parent, kill the group, and drain both pipes together)
    and FD-114 (a group kill misses a descendant that calls `setsid`;
    `cgroup.kill` reaches it)*, a row check (`gj-row`, an `Expect` against an `Obs`,
    printing the suite's `  ok    ` and `  FAIL  ` forms), and the residue
    accounting of [[decisions/decision-census-gates]] (`gj-residue`: sites
    against entries, giving unlisted, stale, and unreasoned or unowned). A
    sixth is a mutant's text edit (`gj-edit`, step 2b), and it applies the
    edit to text and writes the result to a scratch path, while the scratch
    copy and its compile stay in the build half. It
    ends in `gj-tally`, which prints `<name>: <p> passed, <f> failed` and
    returns the exit code.
  - **`lib/evidence/dispatch-table.chiral`**, new, every top-level name
    prefixed `dt-`. It reads the dispatch table and script headers, and every
    judge that reads the table imports it. It is pure text to values and
    imports only the preludes. It exports:
    - `dt-phases`, which turns `run-tests.sh`'s text into a list of
      `(data Phase () (ph-dispatched (num I64) (title Str) (script Str) (line I64)) (ph-inline (num I64) (title Str) (line I64)))`.
      A `ph-dispatched` comes from a line opening `run_phase <digits>`, with
      the script as its last field, which is `registration.sh:87-89`'s rule.
      A `ph-inline` comes from a line opening `echo "=== Phase <digits>:`,
      which is how phases 1, 2 and 7 are dispatched (`run-tests.sh:73`, `:92`,
      `:172`).
    - `dt-declares-out` and `dt-reason`, the `not-a-phase:` line read at line
      start, for both `#` and `;` comment leaders.
    - `dt-judge-builds`, which gives the `judge_build` calls on a script's
      non-comment lines.
    - Its needles are assembled. The registration witness is its first
      importer and `enforcement/N38`'s ledger judge its second.
  - **`tools/test/judge.sh`**, new, a sourceable library declared out with
    `# not-a-phase:` on the precedent of `tools/test/mutant.sh` (registration
    prints its reason as *"a sourceable library plus a matrix driver"*). It
    holds two functions. `judge_blob <root.chiral> <entry>` resolves the root
    with `chirality_blob_file "lib:prog:tools/test/census"` and appends the
    alias `(def compile-main (=> I64 I64) (lam (chirality-entry-arg) (<entry>
    chirality-entry-arg)))`, the composition `bin/chirality:91-97` makes for
    `--entry`. `judge_build <root.chiral> <entry> <out>` pipes that blob into
    `"$JB_REPO/bin/chirality-bin"` under `ulimit -s unlimited`. It calls
    `bin/chirality-bin` directly and never the `bin/chirality` front end,
    whose `:56` compiles with `CHIRALITY_COMPILE` whenever it is set, so a
    judge built through `chirality compile` inside a mutant run would be built
    by the mutant. It checks the ELF is non-empty and reads neither
    `CHIRALITY_COMPILE`, `CHIRALITY_MUTANT_BASE` nor `$CC`. Every judge is
    built through it, so the builder rule has one site.
    ⚑ *Read `judge_build <root.prog> <out>` with no entry argument until
    2026-10-04; a judge is no `.prog` under `records/author-calls.md:698`, and
    EN-54 measured `bin/chirality:56`.*
  - **A judge** is a raw entry module: a `.chiral` under `prog/` or
    `tools/test/samples/`, at any depth, whose source carries
    `(import "evidence/gate-judge")` at the start of a line, its entry a def
    named `<basename>-main`. The front end lists every `.chiral` and `.prog`
    under both directories recursively, so a judge in a subdirectory such as
    `prog/scriba/` is scanned too. The witness scans the `.chiral` files it is
    handed for judges, and the `.prog` files for one carrying that import,
    which G7 reads bad. ⚑ *Read "`prog/*.chiral` and
    `tools/test/samples/*.chiral`", one level, until 2026-10-04 (SPEC audit):
    a judge one directory down met the definition and escaped G7.* ⚑ *Read "a `.prog` whose source carries the import", scanned
    over `prog/*.prog` and `tools/test/samples/*.prog` only, until 2026-10-04;
    re-read against `records/author-calls.md:698`.*
  - **The run set** is every script a dispatch line names, plus
    `registration.sh` (invoked at `tools/test/run-tests.sh:414-419`), plus
    `run-tests.sh` itself (it builds `prog/test-runner.prog` at `:95`). A
    `.prog` or a judge is **reached** when a non-comment line of a run-set
    script names its basename. A judge is reached only through a `judge_build`
    call.
  - **File kinds: phase 1 only.** Every file this element writes is
    `.chiral`, `.port`, `.profile`, or plain bytes the judge reads. The author
    put file types beyond `.chiral`, `.port` and `.profile` after the
    enforcement baseline (`docs/arcs/file-types-arc.md:263-266`,
    `docs/arcs/surface-syntax-arc.md:273-276`). The manifest realm was re-ruled
    as the `<name>.m.<facet>` kinds (`records/author-calls.md:56`), and
    `MAP.md:15-21` says the `.manifest` row's amendment is owed. So this
    element writes no `.manifest` and no `.m.<facet>`. Each file:
    - **The census residue** is `tools/test/census/gate-reach.chiral`, a
      `.chiral` data module. It is declared by hand (site, why it stands,
      owning roster row) and imported by the judge as the key `gate-reach`
      under the `tools/test/census` root `judge_build` adds. The directory
      follows `docs/arcs/parts/enforcement-N48.md:226-228`, the one census
      residue the tree has designed. That part names a `.manifest` there,
      which these rulings now place in phase 2.
    - **The dated reading** is derived, since the witness computes it. A
      `.manifest` is *"declared in the file, not derived"* (`MAP.md:13`), and a
      phase-1 `.chiral` is declared source too. So the reading goes in the
      records tier as plain bytes: a `###` row in `records/census-readings.md`
      (new), in `records/README.md:43-55`'s six-field format. `MAP.md:159-161`
      makes `records/` the measured tier, *"a claim beside its measurement,
      with a state"*. `MAP.md:178-183` makes it the mutable tier, *"extended
      and amended in place by whoever measures something"*, while *"every
      other doc tier is written once and audited"*. That last clause also
      rules out `docs/benchmarks/` (`MAP.md:158`).
      - The row id is `CR-<census>-<n>`. This census writes `CR-reach-<n>`.
        Its six fields: `state: OPEN` while `shell` is above zero, since the
        claim and the measurement disagree (`records/README.md:65`);
        `claim:` condition 5 at `docs/goals/enforcement.md:61-63`;
        `measured:` `shell=<n> native=<n> reached=<n>` and then every site as
        `<path>=<lines><r|u>`, on the one line, so the next reading can print
        each node's change ([[decisions/decision-census-gates]] `:51`);
        `evidence:` the residue module and the front end, at the commit
        named; `checked:` the date; `element: E208`.
      - A reading is superseded by the next. In the same write, the witness
        sets the previous `CR-reach-<n>` row to `state: RETIRED` with a fresh
        `checked:` date and a pointer forward, the treatment
        `records/README.md:17-19` gives a moved row. Without it, `ledger-lint`
        check AI (`tools/ledger-lint/ledger-lint.py:2424-2429`) reads every
        earlier reading as unverified the first time a file it cites changes.
      - Only the witness writes it, through `registration.sh --record`, which
        hands the judge `record`, `date` and `commit` lines. The judge reads
        the file, appends its own computed row, and writes the file whole with
        `open-create` (`lib/ports/file.port:15`). A plain suite run only reads
        it, so the tree stays clean, and no number is typed by hand
        ([[decisions/decision-census-gates]] `:44`).
      - **`enforcement/N11`'s witness uses the same home** under its own
        census name, which is the open question EN-52 left to the SPECs.
    - **Constants under `ExProv`** live in the judge source that compares
      against them, or in a `.chiral` data module beside it. A constant
      derived outside the compiler is plain bytes with a `pv-fixed` label
      (path and digest).
    - **The registration inputs** are plain bytes on stdin, as now. The seed
      list of shell gates (step 7) is a constant in
      `prog/gate-registration.chiral`.
    - **Judges are raw `.chiral` entry modules, ruled at
      `records/author-calls.md:698`.** A judge's logic and its entry def sit
      in `.chiral` modules holding no `extern` or `porttype`, every crossing
      it uses comes from a `lib/ports/*.port`, and no judge redeclares
      `open-ro` ([[decisions/decision-program-kinds]] §Amended 2026-10-02,
      `:124-151`). The entry is a def in a raw module (`records/author-calls.md:561`), named for the
      build by `judge_blob`'s alias until a `.profile` names it
      (`file-types/M3`). This element writes `prog/gate-registration.chiral`
      and `tools/test/samples/e208_floor_judge.chiral`. No judge is a `.prog`.
      A probe is no judge: `e208_probe.prog` is a program the fixture judge
      runs, built by `$CC` as every probe is (step 3).
      - **Prior art.** `records/findings.md` FD-103: no published build system
        pinned there makes a test program a file kind of its own. dune's
        `test` stanza names an ordinary module holding the entry, Cargo
        builds each `tests/` file as an ordinary crate and `harness = false`
        hands `main()` to the author, Go and `rustc --test` generate the main
        over ordinary source. What marks a test is outside the source's kind:
        a stanza, a manifest table, a flag. Here it is the floor import and
        the `judge_build` call, the dune shape.
      - **Phase 7 and the tree contract.** Phase 7 compiles every file under
        `lib/` and `prog/` holding a line that opens `(def compile-main`
        (`tools/test/run-tests.sh:175-176`). Its search covers `lib` and
        `prog` only, so `tools/test/` is outside it.
        A judge's entry is `<basename>-main` and its alias exists only in
        `judge_blob`'s output, so Phase 7 picks up neither judge, and no
        candidate compiler builds one anywhere in the suite. `MAP.md:9`'s
        `.chiral` row, *"module, importable computation"*, admits an entry
        module, and `bin/chirality-resolve.sh:65` probes `.chiral` first, so
        `prog/gate-registration.chiral` resolves as the key
        `gate-registration`. Nothing imports it, and the witness's C2 (step 6)
        sees its closure.
      ⚑ *Read until 2026-10-04 as a FLAG asking whether judges are `.prog`,
      the entry kind built today, with the coder-view move left to a later
      run. `records/author-calls.md:698` ruled it.*
- **Non-goals.** Any gate port other than the witness. Those are
  `enforcement/N39`. The build half native, which is `enforcement/N40`.
  `prose-lint`'s switch, which is `text-tools/A2`. Phase 12, which is
  `lowering-and-emit/LE22`. Unifying the tree's three read loops, which is
  `binary-split/B1`. The read-only `open-ro` in `lib/ports/file.port`, which is
  `tool-authority/TA1`, built as `E240`, and which step 2 waits on.
  Whether Phase 2's runner should be built by `$CC` (`enforcement-N10.md:141-143` leaves
  it outside the row).

## 2. What the code forces

Measured 2026-10-03 at `bbb4fb8`. **The copy of `tools/test/run-tests.sh` this
plan was made against is HEAD's.** The edits another session had in the
working copy were committed at `82f6ce0` before this run read the file, and
`git status` showed it clean. The crypto session adds `run_phase` lines above
the witness block, so citations below `:391` move with each one. Each is given
with its anchor.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `prog/compiler.prog`'s closure, by `chirality_blob_file lib:prog prog/compiler.prog` and its `(end-module "<key>")` markers | the floor sits outside the closure, beside the test floor (`enforcement-N10.md:217-218`, `enforcement-N10.md:333-334`) | 61 modules, the figure the design read, counted as `(end-module "<key>")` markers at line start (the blob's comments carry the marker's spelling on eight more lines). No `evidence/` key is among them: `ddc`, `harness`, `interp` and `test-floor` are all outside, and so are `runtime/proc` and `module/resolve`. Inside are `prelude/*` (7), `ports/*` (10), `surface/*` (6), `typing/*` (7), `memory/*` (2), `module/load-batch`, `module/loader`, and `lowering/*` | agrees. The closure claim holds today, and §3 checks it per step and §4 gates it with a run mutant |
| `lib/evidence/test-floor.chiral:23-44` | a judge reuses the floor's labelled expectations and observation sum (`enforcement-N10.md:220`, Q2 at `enforcement-N10.md:273`) | `ExProv` (`:51`), `Obs` (`:89`), `obs-cmp` (`:108`) and `Expect` (`:151`) live in a file that imports `lowering/compile-all` (`:34`) and `module/resolve` (`:44`). A judge importing it carries the whole compiler in its closure. That breaks Q5's closure condition (`enforcement-N10.md:276`, `records/author-calls.md:545`, *"its import closure holds no module that defines what it judges"*) for every later port that judges compiler output (`enforcement/N39`). The file's own header says the pure core and the orchestration should be split (`:18-21`, citing `ddc.chiral:1-5`) and it has not been | **constrains**: step 1 moves the pure core to `lib/evidence/expect.chiral`, which imports only the preludes and `evidence/ddc` (whose sole import is `prelude/prelude`, `ddc.chiral:24`). It adds one module the design's §6 table did not list |
| 65 citations of `test-floor.chiral:<line>` (`grep -rhoE 'test-floor\.chiral:[0-9]+' docs records`, re-read 2026-10-04): 56 in 27 `docs/` files, 9 in 6 `records/` files | the floor is untouched (§6 table, `enforcement-N10.md:323-329`) | the move shifts every line from `:46` on | **constrains**: step 1 repoints the `docs/` citations in the same commit. `records/` rows are dated history and stay: `ledger-lint` never scans that tier (`tools/ledger-lint/ledger-lint.py:1505-1507`), and a row whose evidence moved after its `checked:` date reads unverified by the tier's own rule (`records/README.md:90-92`) |
| `lib/lowering/compile-all.chiral:47-54`, `lib/module/resolve.chiral:57-64` | a judge reads its files with `read-fd-all`, the probes' idiom (`prog/prose-lint.prog:42`, `:236`, `:251`) | `read-fd-all` is in the compiler's closure, which is `binary-split/B1`'s subject. `slurp-fd` in `module/resolve` was renamed to avoid a `duplicate label` against it (`:57-62`). `module/resolve` imports `surface/sexp`, which is also in the closure | **constrains**: the floor carries its own read loop, `gj-read-path`, under a prefixed name. It is the tree's third copy, and `binary-split/B1` owns unifying them. A side effect is that a judge on the floor does not carry the compiler, so the 1.3 MB size the design read at `enforcement-N10.md:154-159` does not apply to it |
| `lib/evidence/test-floor.chiral:77-85` | the floor opens files | *"a duplicate extern is `load: extern redeclared: open-ro`"*. `open-ro` is declared once, at `lib/ports/file.port:16`, and the six modules that declared the read-only `openat` outside `lib/ports/` import `ports/file` on that line (`lib/module/resolve.chiral:49`, `prog/prose-lint.prog:45`, `prog/shape-census.prog:58`, `prog/paren-audit.prog:36`, `prog/wield.prog:14`, `prog/samples/e106_drain_control.prog:18`). ⚑ *Read "`:76-79` … `redeclared: openat` (measured) … `openat` is declared outside `lib/ports/` in six places" until 2026-10-05, when `E240` landed* | **constrains**: `gate-judge.chiral` declares no `extern` and no judge declares one ([[decisions/decision-program-kinds]] `:136-139`, `records/author-calls.md:698`). Its crossings come from `lib/ports/`: `read` (`lib/ports/fd.port:34`), `adopt-fd` (`:32`) and `fd-close` (`:22`, which takes a linear `Fd`, so a descriptor is released through `adopt-fd` as `prog/scriba/file-io.chiral:37-38` does), and `open-create` (`lib/ports/file.port:15`) for the one file the judge writes. `open-rw` (`:14`) does not suit its reads. It opens `O_RDWR`, and measured 2026-10-04 at HEAD, as uid 65534 over `tools/test/run-tests.sh`, `tools/test/registration.sh`, `prog/compiler.prog` and `records/enforcement-arc.md`, `O_RDONLY` opened all four and `O_RDWR` was refused `EACCES` on all four; as root, `O_RDWR` on `bin/chirality-bin` while it ran was refused `ETXTBSY`. A judge reading the tree takes write authority it never uses and is refused on any checkout its user cannot write. So the read-only crossing is owed, and it is `tool-authority/TA1`'s (`docs/arcs/tool-authority-arc.md:199`, `designed`, part `docs/arcs/parts/tool-authority-TA1.md`), which placed it as `open-ro` in `lib/ports/file.port` beside `open-rw` and `open-create` (`E240`, 2026-10-05). The name is routed to `nb-sys-open-ro` (`lib/lowering/tal/crossing-wraps.chiral:20`), whose flags are `O_RDONLY` (`lib/lowering/tal/sys.chiral:34`, documented at `:648`). ⚑ *Read "`gate-judge.chiral` declares `openat` and `close` once, and no judge on the floor declares either" until 2026-10-04; a `.chiral` holds no `extern` under `:698`* |
| `lib/runtime/proc.chiral:32-33`, `:110`, `:117`, `:124-129` | a child-stdout observation is carried as bytes from `proc-spawn` (`enforcement-N10.md:218-219`) | `proc-spawn` returns `Child (reap, io)`, with `io` the captured stdout, and `wait` consumes the linear `Reap` into `exited` or `signaled`. The child inherits the judge's stdin, which the judge has already read to EOF. `prog/samples/a5_proc_spawn.prog` is the working use | agrees. A pre-built ELF and a child's stdout are one primitive, `gj-run`, over the path as `argv[0]` |
| `lib/evidence/test-floor.chiral:89-92`, `:83-87` | `Obs` has no stdout arm (`enforcement-N10.md:174-175`) | three arms and no default in `obs-cmp` (`:108-121`) or `obs-show` (`:795-800`). Constructions at `:227` and `:366` build `ob-exit` and `ob-bytes` only | agrees. Adding `ob-stdout` forces those two functions, both of which are in the moved core |
| `tools/test/pretty.sh:533-539` G8(e), `:540-544` M26 | `run-tests.sh`'s witness block is rewritten to build the judge (§6 table, `enforcement-N10.md:328`, 5 to 15 lines) | G8(e) requires `registration.sh` to exist and `run-tests.sh` to contain both `registration.sh` and `bash "$REG"`. G8(c)'s eight sha256 pins (`:475-482`) cover neither `run-tests.sh` nor `registration.sh` | **constrains**: the judge is built in the front end through `judge_build`, which is where every later port builds its own. The block at `tools/test/run-tests.sh:414-432` (anchor `REG="$HERE/registration.sh"`) stays byte for byte, so G8(e) stays green unedited. `run-tests.sh` changes by one comment line (`:409`, *"costs no compiler"*) and one `run_phase` line |
| `tools/test/run-tests.sh:125-143`, `:134`, `:419-427` | the judge prints the tally `run_phase` parses (`enforcement-N10.md:174-175`) | both parsers take the last `[0-9]+ passed, [0-9]+ failed` of the log, and both fail the run on a non-zero exit | agrees. `registration.sh` ends by running the judge as its last command and returns its exit code |
| `tools/test/registration.sh:77-82`, `:87-95` | G1 to G6 port as text against text (`enforcement-N10.md:230`) | the needles are assembled (`"run""_phase"`, a `#` held apart) so the witness's own source cannot satisfy them. `dispatched` takes the second and last whitespace fields of a line opening `run_phase <digits>`. `declares_out` matches at line start | **constrains**: the reader assembles its needles with `str-cat` and matches `not-a-phase:` at line start, so the judge's source, which it reads as a `prog/*.chiral` input, cannot declare itself out by accident |
| `enforcement-N10.md:326`, the §6 table row for `prog/gate-registration.chiral` | the dispatch-table parse lives in the witness's entry module | an entry module is imported by nothing, and a `.prog` cannot be imported at all. `MAP.md:30`: *"a `.prog` defines an entry, and two entries in one blob is a duplicate label"*. `enforcement/N38`'s ledger judge reads the same table, including inline phases 1, 2 and 7 (`docs/arcs/parts/enforcement-N38.md:82-85`, inline at `run-tests.sh:73`, `:92`, `:172`). `enforcement/N11`, minted E213 at `a831c90` after this SPEC was written, puts its trace parser in a `lib/evidence/` module for the same reason (`docs/arcs/parts/enforcement-N11.md:280`) | **constrains**: the reader moves to `lib/evidence/dispatch-table.chiral`, step 4, and the witness imports it. E213's parser is §5's |
| `tools/test/registration.sh:190`, `:199-291` | M1 to M7 move in memory and the scratch-tree copy goes away (`enforcement-N10.md:232-234`) | every mutant edits one file's text and recomputes a six-token verdict over the directory and the table. M1 asserts the reddened count equals the number of dispatch lines (`:197-198`, `:213`) | agrees. The judge holds `(path, text)` pairs and each mutant substitutes one pair |
| `enforcement-N10.md:231-232` against `enforcement-N10.md:179-182` and `enforcement-N10.md:250` | an unreached judge *"else `PEND`"* | `enforcement-N10.md:179-182` names the defect as *"Nothing reddens when a native judge exists and no dispatch line reaches it"*, and the Forbids line at `enforcement-N10.md:250` reads *"a native judge nobody dispatches (the witness reddens)"*. In the shell witness `PEND` means declared out, neither pass nor failure (`registration.sh:42-45`) | **constrains**: the SPEC reads `enforcement-N10.md:232` by `enforcement-N10.md:250`. An undeclared unreached judge is G7 bad. A judge whose own header carries `; not-a-phase: <reason>` prints `PEND` |
| `tools/test/*.sh` and `prog/*.prog` on disk, and [[decisions/decision-census-gates]] `:32-51` | the reach census prints three figures (`enforcement-N10.md:235-237`) | the decision was ruled after the design's figures were taken, and it reaches *"every counting gate after them"* (`:64-68`): every site fixed or listed with a reason and an owner, and the gate blocks on unlisted, stale and unowned entries. Today 4 of 14 `prog/*.prog` are unreached by the run set: `paren-audit` 244, `resolve` 104, `wield` 44, and `shape-census` 671, whose front end is declared out. That leaves 1,494 of 2,557 native lines reached, against 12,927 shell lines over 32 scripts (all re-measured 2026-10-04) | **constrains**: the census is a counting gate under the decision. A reached `.prog` is accounted by its reach. It accounts every unreached `.prog` and every shell script that is not a judge front end in the residue module, and prints the decision's tree view (`:48-51`). This turns the Q6 rule into a mechanical block (§3 step 7) |
| `tools/test/run-tests.sh:175-176`, `:181-182` | none | Phase 7 compiles with `$CC` every file under `lib/` and `prog/` holding a line that opens `(def compile-main`, and reads nothing under `tools/test/`. A judge's entry is `<basename>-main`, and `compile-main` exists only in `judge_blob`'s output, so neither judge is a Phase 7 root. ⚑ *Read "`prog/gate-registration.prog` is compiled by the candidate there, compile-only" until 2026-10-04, when the judge was a `.prog`* | agrees. No candidate compiler builds a judge anywhere in the suite |
| `lib/evidence/harness.chiral:1-28` | the audit added it to §2 (`enforcement-N10.md:112`) | 28 lines, no importer (`grep -rn 'evidence/harness' lib prog tools bin` finds none), not a root (it defines `harness-main` and no `compile-main`), so nothing compiles it. Its one behaviour spawns `python3 -m unittest discover -s tests`, the suite the tree cut. Its header calls itself *"the chirality test orchestrator"* | **constrains**: step 8 deletes it. §3 gives the reason |

- **Constraints carried into §3:** the pure core moves before the floor is
  written. The floor reads files with its own loop over crossings imported
  from `lib/ports/`, the read-only `open-ro` among them, and neither the floor
  nor any judge declares an `extern`. Every judge is built through
  `judge_build`. The dispatch-table reader is a `lib/` module, so later judges
  can import it. The witness block in `run-tests.sh` stays byte-identical. An
  unreached judge is red and a declared-out one is `PEND`. The census is a
  counting gate under [[decisions/decision-census-gates]].
- **Refusals:** none. Shape J stands. The one new module, `evidence/expect`,
  is the split the floor's own header prescribes, made because Q5's closure
  condition reaches every later port.

## 3. Change plan (ordered, commit-sized)

**The closure check at every step.** No step touches a module inside
`prog/compiler.prog`'s closure, so no step owes the build rule's generation
cycle ([[working-discipline]], *"When the compiler's own sources changed"*).
That is checked rather than assumed. Before and after each step, resolve
`chirality_blob_file lib:prog prog/compiler.prog` into a file, check both are
non-empty, and `cmp` them. Identical blobs mean the compiler's sources did not
change. A differing blob stops the step, and from then on it owes the full
recipe up to `C4`.

**Order and the author flags.** Q6 is ruled (`records/author-calls.md:546`, the
⚑ at `b1567cb`): no new gate is written in shell, and a gate needed before E208
lands waits for it. Q7 is ruled (b) (`records/author-calls.md:547`, the ⚑ at
`959f22f`): every comparator ports and condition 5 counts no exception bucket.
Both flags are ruled, and this plan carries those branches only. Step 5 and
step 7 are where they bind.

**Prior art, by step.**
- Steps 1 and 3, a judge as an ordinary module with an author-written entry:
  `records/findings.md` FD-103 (§1, *Judges are raw `.chiral` entry modules*).
- Steps 2 and 3, the bounded run with both streams apart: FD-100 and FD-114
  (§1, `gj-run`); the rulings at `records/author-calls.md:703`, `:730`, `:731`
  carry them into `enforcement/N52`.
- Step 2b, a text edit refused unless each needle matches once and the text
  changes: no `FD` row pins a published mutation tool's refusal rule. The rule
  is the tree's own (`tools/test/keccak-p.sh:30-33`). Query run 2026-10-04,
  *"mutation testing tool source mutant text replacement must match exactly
  once refuse equivalent unchanged mutant"*: the tools it returned (MutPy,
  go-mutesting, R `muttest`) mutate the syntax tree and state no such rule.
  Nothing is pinned, so nothing is quoted; a `research` run is owed.
- Step 4, the dispatch-table reader: the table is this tree's own format and
  no published object defines it, so no search was run.
- Step 6, the closure rows: Q5's condition (`records/author-calls.md:545`) is
  the tree's ruling. No `FD` row pins a published import-closure check and
  none was searched; owed with step 2b's.
- Step 7, the residue: the rule is [[decisions/decision-census-gates]]
  (settled). Query run 2026-10-04, *"lint baseline suppressions file each
  entry must still match, stale suppression error"*: ESLint's bulk
  suppressions report an entry that no longer occurs and prune it, the
  stale-entry half of the rule. Unpinned, it stays unquoted; a `research`
  run is owed.

### Step 1: the test floor's pure core, moved out. Waits on nothing

- **Target:** `lib/evidence/expect.chiral` (new), and
  `lib/evidence/test-floor.chiral` at `:46-156` (sections 1 to 3; section 4's
  header at `:157-178` stays with `Builder`) and `:795-800`.
- **Change:** move `ExProv`, `prov-rank`, `Obs`, `CheckR`, `obs-cmp`,
  `ObsKey`, `obk-show`, `Expect`, `ex-check` and `obs-show` with their
  comments, byte for byte, into `expect.chiral`. Its imports are
  `prelude/prelude`, `prelude/list`, `prelude/string` and `evidence/ddc`.
  `test-floor.chiral` gains `(import "evidence/expect")` and loses the moved
  forms. No definition changes. Repoint the `docs/` citations of moved and
  shifted `test-floor.chiral` lines in the same commit.
- **Check:** compiler blob identical (above). Phase 2's runner rebuilt by
  `bin/chirality-bin` prints byte-identical output before and after. Every
  `tools/test/samples/e168_*` and `e170_*` fixture compiles, or is refused, the
  same way before and after under `bin/chirality-bin`, with the counts in the
  commit message. `python3 tools/ledger-lint/ledger-lint.py` names no new
  stale citation of `test-floor.chiral`.
- **Size:** M. About 120 lines moved, and citations repointed across up to 27
  `docs/` files.

### Step 2: the floor. Waits on step 1

- **Target:** `lib/evidence/expect.chiral` (`Obs`, `obs-cmp`, `obs-show`), and
  `lib/evidence/gate-judge.chiral` (new).
- **Change:** add `(ob-stdout (b Bytes))` to `Obs`, with its arm in `obs-cmp`
  (by `bytes=?`, constructors mismatched fail, as the other arms do) and in
  `obs-show`. Write `gate-judge.chiral` with the five pieces §1 names. Its
  header states the closure rule: imports are `evidence/expect`,
  `runtime/proc`, `ports/ports` and the preludes, and nothing under
  `lowering/`, `typing/`, `surface/`, `module/` or `memory/`. It declares no
  `extern` and no `porttype`. `gj-read-path` opens with the read-only
  `open-ro` from `lib/ports/file.port`, reads with `read`
  (`lib/ports/fd.port:34`) in 64K chunks, and releases the descriptor with `adopt-fd` then
  `fd-close` (`:32`, `:22`). The chunks are collected in a list and joined
  once by a pairwise fold, the shape of `bcat-all`
  (`lib/lowering/mach/asm-reloc.chiral:138-154`, written under a `gj-` name
  since that module is inside the compiler's closure).
  ⚑ *Read "a 64K loop over `read`" with no join stated until 2026-10-04.
  The loop it is modelled on, `read-fd-go`
  (`lib/lowering/compile-all.chiral:47-52`, the `read-fd-all` of
  `prog/prose-lint.prog:42`, `:249-251`), appends each chunk with `bcat`,
  which allocates the sum and copies both sides
  (`lib/lowering/tal/bytes.chiral:117-126`). Over
  the `KATSHAKE256` pin (`records/findings.md` FD-86), 2,685,438 B, that is 41 reads and 41
  copies totalling 56,424,958 B allocated for a 2.7 MB result, quadratic in
  the chunk count, where the pairwise join copies about 2.7 MB per level over
  six levels, about 16 MB. The compiler's own stdin, a blob of 857,342 B
  measured at HEAD, is 14 chunks through the same loop on every build.*
  The census write uses `open-create`
  (`lib/ports/file.port:15`). It defines no `nul-byte`, using
  `lib/runtime/proc.chiral:91`'s. `gj-run`'s result is the four-armed sum, so
  a signal, a passed deadline or a failed spawn is a failing row with its
  reason and never an exit code. Add `(ob-stderr (b Bytes))` to `Obs` beside
  `ob-stdout`, with its arms in `obs-cmp` and `obs-show`. The sum's shape is
  written here; `gj-run`'s body and its first caller wait on the spawn row
  (step 3). Add a second `Expect` constructor, `(ex-has (what ObsKey)
  (needle Bytes) (src ExProv))`, the substring expectation E207's N1 and M8
  pin on a diagnostic (`docs/elements/specs/E207-domain-separator-SPEC.md:124-127`,
  `:178-181`): `ex-check` passes it when the observation is an
  `ob-stdout`, `ob-stderr` or `ob-bytes` holding the needle, and fails it with
  the observed bytes otherwise, so a failure shows the text it searched. Its
  home is `lib/evidence/expect.chiral`, beside `ex`, because it is an
  expectation, and an `ob-int 1` computed by `str-contains`
  (`lib/prelude/string.chiral:32`) would drop the searched text from the
  failing row. ⚑ *Read "It declares `openat` and `close`" until 2026-10-04; a
  `.chiral` holds no `extern` under `records/author-calls.md:698`.*
  **The new constructor forces four functions that stay in
  `test-floor.chiral`.** `best-rank`, `worst-rank` and `first-fail` (section
  8, `:671-712` before step 1) and `observe-exs` (section 9, `:789-807`) each
  `case` over `Expect` with the one `ex` arm and no default, and the checker
  refuses a `case` that leaves a constructor uncovered, `non-exhaustive case`
  (`lib/typing/kernel.chiral:1330-1332`). Each gains an `ex-has` arm doing what
  its `ex` arm does with the same fields: rank by `src`, check by `ex-check`,
  gather by `what`. No existing arm changes. ⚑ *Read until 2026-10-04 (SPEC
  audit) with `ex-has` added to `expect.chiral` alone, which Phase 2's runner
  would have refused to load.*
  - **Waits on `tool-authority/TA1`.** The judge's reads need an `O_RDONLY`
    open, and `open-rw` is refused on a file its user cannot write and on a
    running ELF (§2, measured). The crossing is `TA1`'s
    (`docs/arcs/tool-authority-arc.md:199`), a row on another lane's arc, now
    `designed` and `unminted` (`docs/arcs/parts/tool-authority-TA1.md`,
    `status: draft`, its audit not yet run), and no `enforcement` row owns it.
    `TA1` edits `lib/ports/file.port`, which sits inside
    `prog/compiler.prog`'s closure, so the generation cycle it owes is
    `TA1`'s and E208's blob check stays as it is. The design names the
    crossing `open-ro`, routed to `nb-sys-open-ro`, and settles the order in
    its Q8: `TA1` mints and builds alone before this step, so the cross-arc
    pair that `docs/decisions/decision-primitive-with-consumer.md:126-128`
    leaves unruled (PRB-85) never arises. This SPEC wrote "the read-only
    `openat`" until that design passed its audit. The name `TA1` landed is
    `open-ro` (`E240`, 2026-10-05), and the implement run uses it. `TA1`'s own gate is a fixture judge on this floor,
    landing with step 3. Nothing on the floor stands in for the crossing.
    ⚑ *Read "`open` and `unminted`", with the pair question open, until
    2026-10-04 (SPEC audit).*
- **Check:** compiler blob identical. Phase 2 green and its output
  byte-identical to step 1's, since its runner imports the floor whose `Obs`
  and `Expect` gained arms. The floor has no consumer until step 3, and step 3
  waits on `enforcement/N52`, so steps 2 and 2b are held until step 3 can land
  in the same session, and neither lands unexercised.
- **Size:** M. About 180 to 260 lines.

### Step 2b: a mutant's text edit. Waits on step 2

- **Target:** `lib/evidence/gate-judge.chiral` (`EditR`, `gj-edit`,
  `gj-write-path`).
- **Why here:** the crypto gates edit their mutants' text in shell
  (`sed -i` at `tools/test/crypto.sh:298` and `:381`, an `awk` replace at
  `tools/test/keccak-p.sh:202`), and E207's M7 and M8 need several
  needles at once (`docs/elements/specs/E207-domain-separator-SPEC.md:173-182`:
  M7 moves a declaration and its body, M8 adds an arm, its length and its
  encoder case). A
  ported gate's refusal rule for a bad edit is a judgment, so it is a value
  on the floor.
- **Change:**
  - `(data EditR () (ed-ok (text Str)) (ed-missing (needle Str))
    (ed-repeated (needle Str) (count I64)) (ed-unchanged))`.
  - `(declare gj-edit (-> Str (List (Pair Str Str)) EditR))`, pure. For each
    `(needle, replacement)` pair in order, it counts the needle in the
    current text with `str-find-from` (`lib/prelude/prelude.chiral:85`), refuses with
    `ed-missing` at zero and `ed-repeated` above one, and replaces it with
    `str-replace` (`lib/prelude/string.chiral:186`). When every pair has
    applied and the text equals the input, it refuses with `ed-unchanged`.
    An empty needle is `ed-missing`, since `str-replace` returns the text
    unchanged on one (`:188-189`).
  - `(declare gj-write-path (=> Str Str I64))`, effectful, writes the text whole to a path the
    front end handed in, through `open-create` (`lib/ports/file.port:15`),
    then `write-fd` (`lib/ports/fd.port:35`), and `adopt-fd` then `fd-close`.
    It returns 0 or the negative errno. It writes only a path given on stdin
    as `scratch <path>`, the same crossing the census write uses (§1).
  - The scratch copy of the tree and the mutant's compile stay in the build
    half, `enforcement/N40` (`docs/arcs/enforcement-arc.md:594`). The front
    end makes the copy, hands the judge the scratch path, and builds what the
    judge wrote.
- **Rows,** in the fixture judge with step 3's commit, each a constant under
  a `pv-meaning` label:
  - E1: one needle found once gives `ed-ok` with the replaced text.
  - E2: a needle found twice gives `ed-repeated` with count 2.
  - E3: a missing needle gives `ed-missing`.
  - E4: a replacement equal to its needle gives `ed-unchanged`.
  - E5: two needles applied in order give `ed-ok`, and a second needle that
    only the first replacement created reads as found once, so the order is
    pinned.
  - E6: `gj-write-path` to a scratch path the front end handed in, read back
    with `gj-read-path`, gives the same bytes.
  - Mutant M-E: a scratch `lib/` in which `gj-edit` accepts a count above
    zero. E2 must go red.
- **Check:** compiler blob identical. Phase 2 green.
- **Size:** S. About 50 to 70 chirality lines.

### Step 3: the builder library and the floor's own phase. Waits on step 2 and `enforcement/N52`

- **Waits on:** step 2, and `enforcement/N52`, the spawn row
  (`records/author-calls.md:703`, ruled (B) 2026-10-04). This step holds
  `gj-run`'s first caller, and `gj-run` runs a child under a deadline with
  stderr apart, which only that row builds. The row's grace is ruled at
  `:730` and its kill reaches escaped descendants by cgroup at `:731`. The
  row is absent from [[arcs/enforcement-arc]]'s roster until the arc's
  revisit writes it, then its design, audit, mint, SPEC and implement run
  ([[decisions/decision-child-run-deadline]] §8). Nothing on the floor stands
  in for it: no shell `timeout` around the ELF and no `2>file`. ⚑ *Read
  "the spawn row", its seat B or C2 open with the author, until 2026-10-04
  (SPEC audit); `:703` was ruled (B) the same day.*
- **Target:** `tools/test/judge.sh` (new), `tools/test/gate-judge.sh` (new),
  `tools/test/samples/e208_probe.prog`, `e208_probe_hang.prog` and
  `e208_probe_streams.prog` (new),
  `tools/test/samples/e208_floor_judge.chiral` (new), and one `run_phase` line in
  `tools/test/run-tests.sh`.
- **Change:**
  - `judge.sh` as §1 fixes it, with the `# not-a-phase:` line *"a sourceable
    library: builds a native judge with the promoted binary, and judges
    nothing"*.
  - `e208_probe.prog` is a probe that prints a fixed byte string and exits with
    a fixed code. `gate-judge.sh` builds it with `$CC`, as every probe is built.
  - `e208_floor_judge.chiral` is a fixture judge, its entry
    `e208_floor_judge-main`. `gate-judge.sh` builds it through `judge_build`
    and hands it the probe ELF's path and the mutant
    probes' paths on stdin. It holds rows F1 to F8, each a constant under a
    `pv-meaning` label citing the probe's source:
    - F1: the exit code.
    - F2: the stdout bytes, compared with `bytes=?`.
    - F3: a mutant probe printing one byte more is F2 red, with F1 still green.
    - F4: a mutant probe with a different exit code is F1 red, with F2 still
      green.
    - F5: a nonexistent path is `gj-spawn-err` and reads red.
    - F6: `e208_probe_hang.prog`, a probe that never exits (a tail call to
      itself), run under the fixture's deadline, reads `gj-timed-out`.
    - F7: `e208_probe_streams.prog` writes one byte string to fd 1 and a
      different one to fd 2 (`write-fd`, `lib/ports/fd.port:35`). Its
      `ob-stdout` and `ob-stderr` each match their own constant, and neither
      matches the other's.
    - F8: an `ex-has` on F7's `ob-stderr` with a needle inside it passes, and
      one with a needle absent from it fails. Mutant M-H, a scratch `lib/` in
      which `ex-has` always passes, turns F8's second half green, so F8 reads
    red under it.
  - Mutant M-T removes the deadline from F6's `gj-run` call: a scratch copy
    of the fixture judge whose F6 deadline is longer than the outer one below
    (or the unbounded form, if `N52` keeps one,
    [[decisions/decision-child-run-deadline]] §8). The mutant judge is never
    run bare. The fixture judge runs it through `gj-run` under an outer
    deadline, so the mutant's hang ends as the outer `gj-timed-out`, and the
    row pins that arm. The mutant judge cannot read its probe's path from
    stdin, since a child inherits a stdin its parent already read to EOF (§2),
    and the tree has no argv crossing (`zero-python/Z3`). So the front end,
    when it makes the scratch copy, writes the hang probe's absolute path into
    it as a constant. The kill reaches the hanging probe the mutant judge
    started: neither the mutant judge nor `e208_probe_hang.prog` calls
    `setsid`, so both stay in the group a group kill reaches (FD-114 §2), and
    `N52` kills the child's cgroup in any case (`records/author-calls.md:731`).
    The suite cannot hang on it. Both deadlines' unit and form are `N52`'s to
    fix; the fixture states its two values beside F6 and M-T, the outer one
    larger. ⚑ *Read "FD-114: a group kill reaches every member that has not
    called `setsid`" until 2026-10-04 (SPEC audit); FD-114 §2 says a
    descendant that calls `setsid` again leaves the group, and the reach here
    holds because neither process calls it.*
  - **The stack limit reaches the child.** `gate-judge.sh` starts the
    fixture judge under `ulimit -s unlimited`, and the probes it spawns run
    with the same limit. `RLIMIT_STACK` is inherited across `fork` and kept
    across `execve` unless the process resets it (LXRLIMIT:403-404, pinned
    under FD-100), and measured 2026-10-04 by a shell probe: a parent at `ulimit -s unlimited` (outer default 8192) gave
    `unlimited` to a forked child and to a grandchild after `exec`, and
    `/proc/self/limits` read `Max stack size unlimited`. The spawn path sets
    none: `nb-cmd-child` (`lib/lowering/tal/sys.chiral:1221-1232`) calls only
    `dup2`, `close` and `execve`, and `grep -n 'rlimit'` over `sys.chiral`,
    `lib/runtime/proc.chiral` and `target-linux.manifest` finds nothing.
    `N52` edits that path, and its design states whether the inherited limit
    is kept.
  - Mutant M-S builds the fixture judge from a scratch `lib/` in which
    `gj-run` hands the stderr bytes to `out` and the stdout bytes to `err`.
    F7 must go red.
  - `gate-judge.sh` also carries the poison row G-P. It runs `judge_build`
    with `CHIRALITY_COMPILE`, `CHIRALITY_MUTANT_BASE` and `CC` all set to
    `/bin/false`, and the fixture judge is still built and still prints its
    tally. Its mutant M-P runs the same call against a scratch copy of
    `judge.sh` whose compiler line reads `${CHIRALITY_COMPILE:-…}`, and the
    build must fail.
  - The floor mutant M-F builds the fixture judge from a scratch `lib/` in
    which `obs-cmp`'s `ob-stdout` arm returns `ck-pass` unconditionally. F3's
    one-byte-longer probe then compares equal, so F3 reads red and M-F is
    killed on it.
  - The phase takes the number first free at this step's commit, under the
    2026-09-06 ruling (`tools/test/run-tests.sh:348-351`): a number is taken
    when it collides with no `run_phase` line and no claim a SPEC or gate
    states, read on the day the line is written. Read 2026-10-04 at HEAD:
    `run_phase` lines hold 1 to 7, 13 to 20 and 24 to 38 less 34 and 35
    (`grep -nE '^run_phase [0-9]+|=== Phase [0-9]+' tools/test/run-tests.sh`);
    8 to 12 and 21 to 23 are reserved (`:350-351`); 34 is
    `shape-census.sh`'s, 35 E202's SPEC's, 39 E206's
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:133`) and 40 E207's
    (`docs/elements/specs/E207-domain-separator-SPEC.md:89`). So 41 reads
    first free today, and the crypto lane may take it first.
    ⚑ *Read "40 reads first free" until 2026-10-04; E207's SPEC claimed 40.*
- **Check:** compiler blob identical. The new phase is green. The shell
  `registration.sh`, still live, stays green: G2 sees `judge.sh` declared out
  and `gate-judge.sh` dispatched.
- **Size:** M. About 60 shell lines in `judge.sh` and `gate-judge.sh`, and
  about 120 chirality lines of fixtures.

### Step 4: the dispatch-table reader. Waits on step 3

- **Target:** `lib/evidence/dispatch-table.chiral` (new),
  `tools/test/samples/e208_table.txt` (new), and
  `tools/test/samples/e208_floor_judge.chiral` and `tools/test/gate-judge.sh`
  (rows added).
- **Change:**
  - Write the reader as §1 fixes it.
  - `e208_table.txt` is a fixture table holding every form the reader must
    tell apart, each counted by hand:
    - three `run_phase` lines, one with a multi-word quoted title;
    - two inline `echo "=== Phase N:` headers;
    - a `# run_phase 9 x.sh` comment;
    - a `run_phase` line with no number;
    - the function's own definition line, `run_phase() {`, which
      `run-tests.sh:125` carries and which must not read as a dispatch;
    - an indented `run_phase` call inside a function body;
    - a script header with `# not-a-phase: <reason>`;
    - one with `# not-a-phase:` and no reason;
    - a `; not-a-phase:` judge header;
    - a `judge_build` call;
    - a commented `judge_build`;
    - a non-comment line carrying `not-a-phase:` after other text, such as
      `echo "see # not-a-phase: x"`, which must not read as a declaration.
  - The fixture judge gains five rows. Each is a constant under a
    `pv-meaning` label citing the fixture line:
    - D1: the exact `ph-dispatched` list (number, script, line).
    - D2: the exact `ph-inline` list.
    - D3: the declared-out and reason readings, empty reason included.
    - D4: the `judge_build` calls, with the commented one absent.
    - D5: the reader over the live `run-tests.sh` gives inline phases 1, 2
      and 7, and as many `ph-dispatched` as the table has `run_phase` lines at
      line start. The second figure is the one the witness's M1 count asserts
      in step 5, so the two rows read one fact two ways.
  - Mutant M-D runs a scratch `lib/` in which `dt-phases` matches
    `run_phase <digits>` anywhere on a line instead of at line start, so the
    `# run_phase 9 x.sh` comment and the indented call read as dispatches,
    and D1 must go red. Mutant M-D2 runs a scratch `lib/` in which
    `dt-declares-out` matches anywhere on a line, so the mid-line
    `not-a-phase:` reads as a declaration, and D3 must go red. ⚑ *M-D read
    "stops skipping comment lines" until 2026-10-04 (SPEC audit): a reader
    anchored at line start never sees a comment's `run_phase`, so that edit
    changed nothing D1 reads. M-D2 had no mid-line form in the fixture to
    find.*
- **Check:** compiler blob identical. The floor phase is green with D1 to D5,
  and M-D and M-D2 are killed.
  ⚑ *2026-10-07, built to the tree's needs where §1 left the shape: the
  `judge_build` calls `dt-judge-builds` gives are `(data DtBuild () (dt-build
  (line I64) (text Str)))`, a type §1 did not name; and `e208_table.txt` holds
  its header forms as `--- <name>` sections, which D3 reads as one file each,
  because `dt-declares-out` and `dt-reason` read the first declaration of a
  whole text and five headers cannot share one.*
- **Size:** M. About 120 to 160 chirality lines, a 20-line fixture, and 10 to
  15 shell lines.

### Step 5: the witness switched, under the port protocol. Waits on step 4

- **Target:** `prog/gate-registration.chiral` (new, entry
  `gate-registration-main`), `tools/test/registration.sh`
  (reduced), the comment at `tools/test/run-tests.sh:409`, and one row
  appended at the end of `records/enforcement-arc.md`.
- **Change:**
  - The judge reads stdin sections: `table <path>`, `script <path>` for each
    `tools/test/*.sh`, `prog <path>` for each `.prog` and `.chiral` under
    `prog/` and `tools/test/samples/` at any depth (§1, *A judge*), and
    `builder <path>` for `judge.sh`. It reads
    each file with `gj-read-path` and parses the table and the headers with
    `evidence/dispatch-table`. It parses nothing itself. It carries these
    rows:
    - G1 to G6, the verdict function of `registration.sh:103-153` ported over
      `dt-phases`' `ph-dispatched` arm.
    - G7, reach: every judge is named by a `judge_build` call on a non-comment
      line of a run-set script, or carries `; not-a-phase: <reason>` at a line
      start of its own header, which prints `PEND`. A `.prog` carrying the
      floor import is bad. Anything else is bad.
    - G8, builder: every non-comment line of a run-set script that names a
      judge's basename is a `judge_build` call, and `judge_build`'s body in
      `judge.sh` names `bin/chirality-bin` and none of `CHIRALITY_COMPILE`,
      `CHIRALITY_MUTANT_BASE` or `$CC`.
    - M1 to M7 in memory, each pinned on the full six-token line as today,
      with M1's count asserted.
    - M8: delete `gate-judge.sh`'s dispatch line. That pins G2 and G7 bad,
      because the fixture judge loses its only reach.
    - M9: `registration.sh`'s `judge_build` line rewritten to
      `judge_blob prog/gate-registration.chiral gate-registration-main | "$CC" >"$elf"`
      pins G7 and G8 bad: the line names the judge and is no `judge_build`
      call, and no `judge_build` call reaches the judge. ⚑ *Read
      `"$CC" <"$blob" >"$elf"` pinning G8 alone until 2026-10-04 (SPEC
      audit): that line names no judge, so G8 never reads it and only G7
      reddens.*
    - M10: `judge.sh`'s compiler line rewritten to read `CHIRALITY_COMPILE`
      pins G8 bad.
    - M11: a fixture judge with its `judge_build` line removed and no
      declaration pins G7 bad.
    - A leak row, as at `registration.sh:294-296`.
    - Needles assembled per §2.
  - `registration.sh` keeps its header, sources `bin/chirality-resolve.sh` and
    `judge.sh`, lists its inputs, builds the judge with `judge_build`, and runs
    it last. It keeps its `# not-a-phase:` line, whose reason stays true.
  - The comment at `run-tests.sh:409` changes *"costs no compiler"* to the
    judge build it now costs.
- **The port protocol** (`enforcement-N10.md:238-247`), applied to this switch:
  - (a) Before the commit, run the shell `registration.sh` at HEAD and the
    native judge from the working tree on the same inputs. The inputs are the
    base tree and a scratch tree per shell mutant: each of the `N` dispatch
    lines deleted, the ghost script, the stripped reason, the dispatched and
    declared-out script, the duplicate number, the missing script, and the
    reserved band. That is `N + 7` trees. `N` was 25 at `bbb4fb8` and is at
    least 26 here, since step 3 adds the floor's line; the run reads it. On each, both tools print their base
    six-token verdict. The two vectors must agree on every tree, and on the
    base tree the native judge's row list must contain all nine of the
    shell's rows.
  - (b) Append a row at the end of `records/enforcement-arc.md` with the
    command, the commit, `N`, and both `N + 7`-entry vectors. ⚑ *Read "25
    dispatch lines" and "32 trees" until 2026-10-04 (SPEC audit), a count
    step 3's own phase line makes stale before this step runs.*
  - (c) One commit adds the judge, reduces `registration.sh` to its front end
    (the shell `findings`, `verdict` and mutant blocks go), and changes nothing
    in the invocation at `run-tests.sh:414-419`. No commit carries both
    judgments.
  - (d) G7 holds the judge's reach from this commit on.
- **Q6.** The design's rule counted new native gates from this commit (the
  struck reading, quoted under ⚑ at `enforcement-N10.md:294-299`).
  The author struck that clause (`records/author-calls.md:546`,
  ⚑ at `b1567cb`): no gate is written in shell at any commit. A gate work
  needs before this commit waits for it, and step 7's G9 makes the ruling
  mechanical.
- **Check:** compiler blob identical. The vectors in (a) agree. The native
  witness prints `registration: <p> passed, 0 failed`, with `<p>` at least 9
  plus G7, G8 and M8 to M11. `pretty.sh` G8(e) and M26 stay green with
  `pretty.sh` unedited.
  ⚑ *2026-10-08, built to the tree: `gate-judge.sh:40-41` names the fixture
  judge on the assignment lines `JUDGE=` and `ENTRY=` and calls
  `judge_build "$JUDGE" "$ENTRY"`, so G8 read as written is bad on the base
  tree and G7 finds no call naming the judge. G8 passes a `NAME=` assignment
  line, and G7 counts a `judge_build` call reading `$NAME` when an assignment
  line of the same script sets `NAME` to a value naming the judge. Owed: a
  line that reads such a variable and is no `judge_build` call escapes G8.*
- **Size:** L. About 350 to 450 chirality lines in, `registration.sh` going
  from 300 lines to between 40 and 60, and one record row.

### Step 6: the closure rows. Waits on step 5

- **Target:** `prog/gate-registration.chiral` and `tools/test/registration.sh`.
- **Change:**
  - The front end resolves two blobs, `prog/compiler.prog` and
    `prog/gate-registration.chiral`, and hands their `(end-module "<key>")` keys
    as `compiler-closure <key>` and `judge-closure <key>` lines.
  - C1: no module under `evidence/` appears in the compiler closure. ⚑ *Read
    "and no module a judge imports" until 2026-10-04 (SPEC audit): a judge
    imports `prelude/*` and `ports/ports`, which sit in the compiler closure,
    so C1 read bad on the base tree. C2 carries that intersection.*
  - C2: the judge closure's intersection with the compiler closure contains
    only `prelude/*` and `ports/*` keys.
  - The two mutants run for real, in scratch trees, and cost blob resolves
    only, with no compiler build. The front end resolves both and hands the
    keys in `mut-c1-closure` and `mut-c2-closure` sections.
    - MC1: `lib/lowering/compile-all.chiral` gains
      `(import "evidence/gate-judge")`. The compiler closure then holds
      `evidence/gate-judge`, `evidence/expect` and `evidence/ddc`, so C1 reads
      bad, and those keys are in the judge closure too, so C2 reads bad.
    - MC2: `lib/evidence/gate-judge.chiral` gains
      `(import "lowering/compile-all")`. The compiler closure is unchanged, so
      C1 stays green and C2 reads bad.
- **Check:** compiler blob identical. C1 and C2 green; MC1 pinned on C1 and C2
  both bad, MC2 on C2 bad with C1 green. ⚑ *Read "each pinned red on their own
  row alone" until 2026-10-04 (SPEC audit); MC1 reaches both rows.*
  ⚑ *2026-10-08, built to the tree: the front end resolves the two blobs with
  `chirality_blob_file lib:prog` and `judge_blob`, the judge's own composition,
  and each mutant over a scratch `lib/` copy edited by one line inserted after
  an anchor import that must match once (MC1 after
  `(import "lowering/compile-front")`, MC2 after `(import "prelude/prelude")`).
  The mutant sections carry `compiler <key>` and `judge <key>` lines. MC1's
  compiler closure also gains `runtime/proc`, which the floor imports; C2 is
  bounded to this judge's closure, so a judge whose reader imports
  `surface/sexp` (E219) is not refused by it.*
- **Size:** S to M. About 60 to 90 chirality lines and 15 to 25 shell lines.

### Step 7: the reach census and its residue. Waits on step 6

- **Target:** `prog/gate-registration.chiral`,
  `tools/test/census/gate-reach.chiral` (new), `records/census-readings.md`
  (new, its first `CR-reach-1` row written by `--record`), and
  `registration.sh` (the `tools/test/census` root is already in
  `judge_build`'s ROOTSPEC; the `--record` mode is added here).
- **Change:**
  - The census sites are every `prog/*.prog`, reached or not, and every
    `tools/test/*.sh` that is not a judge front end.
  - G9 is `gj-residue` over the sites against `gate-reach`'s entries. It is
    bad on an unlisted site, a stale entry, or an entry without a reason or an
    owner.
  - The view follows [[decisions/decision-census-gates]] `:48-51`. On failure
    the judge prints a tree, directory then file, of the blocking items only,
    each with why it is iffy and the one line to add or delete. On a pass it
    prints the full tree and `census shell=<n> native=<n> reached=<n>`, each
    with its change since the last `CR-reach-<n>` row in
    `records/census-readings.md`. A missing file or row prints `first
    reading` and fails nothing.
  - The mutants run in memory:
    - M12: a ghost unreached `.prog` pins G9 bad as unlisted.
    - M13: an entry dropped pins G9 bad as unlisted.
    - M14: an entry for a missing site pins G9 bad as stale.
    - M15: an entry with an empty owner pins G9 bad as unowned.
  - Seed entries, each owner read and cited by the implement run:
    - `paren-audit.prog`: `zero-python/Z6` (`docs/arcs/zero-python-arc.md:74`).
    - `resolve.prog`: `lowering-and-emit/LE16`
      (`docs/arcs/lowering-and-emit-arc.md:261`).
    - `shape-census.prog`: `errors-as-values/EV12` (E201,
      `docs/arcs/enforcement-arc.md:835`), whose hold at
      `tools/test/shape-census.sh:3` waits on its revisit against
      [[decisions/decision-census-gates]].
    - `wield.prog`: a grep of every arc roster found no row naming it. The
      implement run registers a row for it or returns the gap. It does not
      invent an owner.
    - Every remaining shell script: owner `enforcement/N39`, except the
      declared-out tooling (`map-integrity.sh`, `mutant.sh`, `judge.sh`,
      `run-tests.sh`), each with its reason.
- **Q6, ruled: no new gate in shell.** The author struck the transitional
  clause (`records/author-calls.md:546`, the ⚑ added at `b1567cb`): *"no new
  gate is written in shell"*, a gate needed before E208 lands waits for E208,
  and the gates already in shell port under `enforcement/N39`. So the shell
  entries are a closed list:
  - The seed is every `tools/test/*.sh` at `b1567cb`, the ruling's commit,
    that is not a judge front end. That includes `keccak-p.sh` (phase 38).
    Owner `enforcement/N39`.
  - `judge.sh` and `gate-judge.sh` are this element's and judge nothing in
    shell: the first is a library and the second names a judge.
  - On an unlisted shell script, G9's view prints the fix as *"port its
    judgment to a native judge (`records/author-calls.md:546`)"*. It never
    offers the entry to add, so the convenient handling of
    [[decisions/decision-census-gates]] `:44-46` is closed for this class.
  - An entry may only leave the list, when its gate ports and the entry goes
    stale.
  - Mutant M16 adds a shell script that names no judge, with a matching entry
    whose reason is new. G9 must still read bad, because a shell entry absent
    from the seed list the judge holds as a constant is refused.
  - The implement run checks the seed against
    `git ls-tree --name-only b1567cb tools/test/` and states the result in
    the commit message.
  - No step of this SPEC lands a gate in shell. The floor's own phase (step 3)
    judges natively, and its shell front end only builds.
- **Q7, ruled (b): every comparator ports and the census has no bucket.**
  The author confirmed the reading (`records/author-calls.md:547`, ⚑ at
  `959f22f`). The entry type carries site, reason and owner, and has no bucket
  column, so a retained comparator cannot be written into the residue.
  `mul-widen.sh`'s bash reference is one more `N39` entry. When its gate
  ports, the reference either moves to a native path that never calls what it
  checks, or its constants come from a constant file under an `ExProv` label,
  produced by a swappable data tool. The census prints `shell`, `native` and
  `reached` only. A data tool that derives constants is not a gate and is no
  census site, since it lives outside `tools/test/` and is named by the
  constant file's label.
- **Check:** compiler blob identical. G9 green on the seeded residue, and M12
  to M16 each pinned. The census line printed and cited in the commit message
  with its date.
  ⚑ *2026-10-08, built to the tree:*
  - *What a site is.* A reached `prog/*.prog` is counted and accounted by its
    reach (§2, the census row), so only an unreached top-level `prog/*.prog`
    is a residue site. Judges are counted native and reached by G7's rule and
    are no sites; an unreached judge is G7's. A shell script is reached when
    it is dispatched or a non-comment line of a run-set script names it, so
    `judge.sh`, sourced by both front ends, reads reached. *Read "every
    `prog/*.prog`, reached or not" until 2026-10-08.*
  - *`judge.sh` is no entry.* The Change listed it among the declared-out
    tooling with a reason, but it is not in the `b1567cb` seed, so M16's rule
    would refuse its entry. It is the builder (`builder` input), and like the
    two front ends (`registration.sh`, `gate-judge.sh`: a script carrying a
    `judge_build` call) it is no site. `registration.sh` is in the seed and is
    a front end, so it has no entry either.
  - *Owners.* `mutant.sh` and `run-tests.sh` are owned by `enforcement/N40`,
    the build half (`mutant.sh:146` is its cited instance), and
    `map-integrity.sh`, a declared-out script that judges, by `N39`.
    `resolve.prog`'s owner `LE16` sits at
    `docs/arcs/lowering-and-emit-arc.md:292` and `shape-census.prog`'s
    `EV12` at `docs/arcs/errors-as-values-arc.md:208`; *read `:261` and
    `enforcement-arc.md:835` until 2026-10-08.* `wield.prog` had no row, so
    this run registered `enforcement/N55` (EN-59).
  - *The verdict line* every G9 row and M12 to M16 pins is `G9:<ok|bad>
    unlisted=<n> stale=<n> unreasoned=<n> unowned=<n> unseeded=<n>`. M16's
    refusal is the `unseeded` count, the shell entries outside the 32-name
    seed the judge holds (`rg-seed`). The seed was checked against
    `git ls-tree --name-only b1567cb tools/test/`: 32 `.sh`, today's 34 less
    `gate-judge.sh` and `judge.sh`.
  - *The census is computed once* per run and the mutants extend it with
    their one file. Recomputing it per mutant drove the judge past 7 GB and
    the kernel killed it.
  - *`--record` writes only on a green G9*, and refuses when the readings
    file, the date or the commit is missing.
  - *Owed, not closed by G9:* step 5's ⚑ above stands. A line reading a
    judge-naming variable that is no `judge_build` call passes G8, and
    `registration.sh`'s `J=` line, read by `judge_blob "$J"` in `closures`,
    is a live instance. G9 counts files and cannot see it. No roster row
    names the widening yet. It is handed to the next `N10` revisit and is
    recorded at EN-59.*
- **Size:** M to L. About 150 to 220 chirality lines and a residue module of about
  40 entries.

### Step 8: the dead orchestrator deleted. Waits on step 5

- **Target:** `lib/evidence/harness.chiral` (deleted), and
  `docs/examples/INDEX.md:80`, which cites it as E33's importer.
- **Change:** delete the file. Repoint the INDEX claim to
  `prog/samples/a5_proc_spawn.prog`, a Phase 7 root, and to
  `lib/evidence/gate-judge.chiral`, the floor that spawns through E33.
- **Why delete:** it is reached by nothing and compiled by nothing. Its one
  behaviour runs a Python suite the tree cut. Its header names it the test
  orchestrator, which from step 5 on is the floor and the witness, so keeping
  it leaves a reader two orchestrators, one dead. The shape
  `records/lane-a-record.md:274-276` asks to be re-verified (a linear `Reap`
  consumed by `wait`) survives in `lib/runtime/proc.chiral:136-148` and in
  `a5_proc_spawn.prog`, which Phase 7 compiles. `harness.chiral` gives that
  check nothing, since nothing compiles it. Records citing it stay as dated
  history.
- **Check:** compiler blob identical. `grep -rn 'evidence/harness' lib prog
  tools bin` returns nothing. `ledger-lint` names no new dangling citation in
  `docs/`.
- **Size:** S.

### Owed alongside, by the implement run

- Every step updates the E208 ledger row (`docs/elements/ledger.md`) and its
  rung in `docs/definitions/status-ledger.md`.
- The roster row moves `specced` to `building` to `built`.
- `docs/goals/enforcement.md:61-63`'s condition-5 figures cite the census by
  date in place of a hand count (`PRB-68`).

## 4. Conformance gate

- **Baseline** (`bbb4fb8`, run this session):
  - `bash tools/test/registration.sh` prints `25 dispatch lines in
    run-tests.sh, 32 scripts`, `7 of 32 scripts are outside the dispatch
    table`, and `registration: 9 passed, 0 failed`.
  - Its judgment is bash, and no native judge exists.
  - No floor phase exists.
  - The compiler closure is 61 modules with no `evidence/` key.
- **Expected:**
  - The registration block at `tools/test/run-tests.sh:414-432` prints, from
    `prog/gate-registration.chiral` built by `bin/chirality-bin`, rows G1 to G9,
    C1 and C2, mutants M1 to M16 and MC1 to MC2 each killed on its pinned
    line, the leak row, the census tree, and `registration: <p> passed, 0
    failed`.
  - The floor phase prints F1 to F8, E1 to E6, D1 to D5, G-P, M-P, M-F, M-T,
    M-S, M-H, M-E, M-D and M-D2, and
    `gate-judge: <p> passed, 0 failed`.
  - `registration.sh` holds no verdict code.
- **Named phase:** the registration block, which has no number and is run
  because `run-tests.sh` runs (`:397-413`). The floor's phase is the first
  free number at step 3's commit, 41 as read 2026-10-04 (§3 step 3).
- **Mutants:**
  - **M1 to M7** are run in memory on every suite run. Each breaks one of G1
    to G6 and pins the full verdict line. A judge whose verdict function
    always answers ok fails M1 to M7 together.
  - **M8 and M11** break reach. Dropping the floor phase's dispatch line, or a
    judge's `judge_build` line, leaves a judge nobody runs, and G7 must catch
    it. This is the defect the design exists for (`enforcement-N10.md:179-182`).
  - **M9 and M10** break the builder rule by putting the candidate compiler in
    the build path. **G-P and M-P** check the same rule by behaviour, with a
    poisoned `$CC` and a poisoned `judge.sh` copy.
  - **MC1 and MC2** break the closure claim in a real scratch tree. One puts
    the floor inside the compiler's closure and the other puts the compiler
    inside the floor's. Because both are run, the closure claim is checked.
  - **M12 to M15** break the census's accounting. **M16** tries to bring a
    new shell gate in by adding its own entry. Under `records/author-calls.md:546`
    that must stay red.
  - **M-D and M-D2** break the dispatch-table reader in a scratch `lib/`. One
    unanchors the dispatch match, so a commented or indented `run_phase` reads
    as a dispatch, and the other finds a declaration mid-line. D1 and D3 must catch each. Because the witness and
    E209's judge both import the reader, its gate is the floor phase's, and
    neither consumer's.
  - **M-F** breaks the floor's comparison itself. With the `ob-stdout` arm
    always passing, F3's longer probe compares equal, so F3 reads red.
  - **M-T** drops the deadline from a run of a child that never exits. The
    fixture judge runs the mutant judge under its own outer deadline, so the
    mutant reads `gj-timed-out` at the outer level and the suite never hangs.
    **M-S** swaps the two streams in `gj-run`, and F7 must catch it.
    **M-H** makes `ex-has` always pass, and F8 must catch it.
  - **M-E** makes `gj-edit` accept a needle found twice, and E2 must catch
    it.
- **Done when:** `bash tools/test/run-tests.sh` ends `gate PASSED`, with
  `registration.sh` reduced to a front end and its tally coming from the
  native judge with every M and MC row killed, the floor phase green with M-F,
  M-P, M-T, M-S, M-H, M-E, M-D and M-D2 killed, `pretty.sh` G8(e) green
  unedited, and at every step a compiler blob byte-identical before and after
  it (§3). ⚑ *Read "byte-identical to `bbb4fb8`'s" until 2026-10-04 (SPEC
  audit): `tool-authority/TA1` edits `lib/ports/file.port` before step 2, so
  the compiler's blob moves under E208 by another element's cycle.*

## 5. Residue and links

- **Deliberately unbuilt:**
  - Every other gate port is `enforcement/N39`
    (`docs/arcs/enforcement-arc.md:593`). It starts on this floor, and the
    census's `N39` entries are its worklist.
  - Blob resolution and the `$CC` and mutant builds without shell are
    `enforcement/N40` (`:594`).
  - `prose-lint`'s switch is `text-tools/A2`.
  - Phase 12 and a `MutRun` per gate row are `lowering-and-emit/LE22`
    (`docs/arcs/lowering-and-emit-arc.md:267`). The design asks that it land
    before this implement stage (`enforcement-N10.md:333-336`), *"the floor
    this builds beside has its own gate unported"*. The SPEC's reading holds,
    for this reason: E208 touches the floor in two places, the move (step 1)
    and the new arms and constructor in `expect.chiral` (step 2), and each is
    gated by its own steps. The move is checked byte for byte against Phase 2
    and the `e168_*` and `e170_*` fixtures, and every added arm has a floor
    row and a killing mutant in phase 41 (F2, F3, F7, F8 with M-F, M-S,
    M-H). What Phase 12 gates and nothing else does is the floor's `Gate`
    and `MutRun` claims (`lib/evidence/test-floor.chiral` section 4 on),
    which E208 neither changes nor relies on. So no step waits on `LE22`, and
    the design's ordering is a preference whose reason E208's own rows meet.
    ⚑ *Read "Nothing this SPEC builds depends on it" with no reason until
    2026-10-04.*
  - One read loop for the tree is `binary-split/B1`
    (`docs/arcs/binary-split-arc.md:111`).
  - The read-only open in the ports floor is `tool-authority/TA1`
    (`docs/arcs/tool-authority-arc.md:199`, `designed`). Step 2 waits on it
    (§3 step 2).
  - **The digest is the crypto lane's seam.** A judge authenticating a
    pinned source is `crypto-primitives/K24`'s, under
    [[decisions/decision-pin-digest]] (`settled`): a SHA-256 in `lib/evidence/`
    and the pin reader built as one `pair` element. E208 builds no hash and
    no pin check, and no shell `sha256sum` stands in.
  - **Hex text has its home in `K24`'s pin reader.** Every hex reading the
    crypto gates need reads a pin: `KECCAKIV1600`'s 16-hex constants, RFC
    8439's hexdump rows, `KATSHAKE256`'s hex (`tools/test/keccak-p.sh:136`,
    `tools/test/crypto.sh:248-250`,
    `docs/elements/specs/E206-keccak-sponge-SPEC.md:77`). `K24`'s Shape B
    gives one parser per pin format (`docs/arcs/parts/crypto-primitives-K24.md:155-165`),
    and [[decisions/decision-pin-digest]] `:164-166` puts the reader's
    parsers in a module that imports no hash. So E208 builds no hex parser.
    `lib/prelude/string` would be the wrong home: `prelude/*` is inside the
    compiler's closure, so a parser added there owes the generation cycle
    §3's blob check stops on. The two private copies
    (`lib/protocol/json.chiral:149`, `:178`; `lib/protocol/apc.chiral:132-137`)
    stay as they are.
  - A child run under a deadline, killed with its cgroup, timed out its own
    outcome, and stderr captured apart is `enforcement/N52`, ruled (B) at
    `records/author-calls.md:703`, its grace at `:730` and its escape scope at
    `:731` ([[decisions/decision-child-run-deadline]]). The arc's revisit
    writes the roster row. Step 3, `gj-run`'s first caller, waits on it, and
    no shell `timeout` or `2>file` stands in.
  - An owner for `prog/wield.prog` is unrostered and is handed to the implement
    run (step 7).
- **Follow-on:**
  - `enforcement/N11` (`:565`) is the floor's second consumer, native with no
    shell witness first (`records/author-calls.md:548`). It needs the floor
    from step 2 and the residue accounting from step 7.
  - `enforcement/N38`, minted E209 at `0c4c956`, is the floor's third
    consumer. Its ledger judge imports `evidence/dispatch-table` (step 4) for
    the `run_phase` lines and the inline phases 1, 2 and 7. It parses no table
    of its own.
  - **N11's trace parser is owed by E213's SPEC.** `enforcement/N11` minted
    E213 at `a831c90` with the parser in a `lib/evidence/` module imported by
    E209 too (`docs/arcs/parts/enforcement-N11.md:280`). The trace line's
    format is E213's to fix and no E213 SPEC exists yet, so this SPEC writes
    no parser. ⚑ *Read "Its packet puts the parser in a `.prog`" and "N11 is
    unminted" until 2026-10-04 (SPEC audit); both were stale against §2's own
    row.* The seam it leaves:
    - the parser goes in a `lib/evidence/` module beside
      `evidence/dispatch-table`, prefixed and importing only the preludes, so
      step 6's C1 and C2 cover it with no new row;
    - its row-id grammar reuses the reader's line rule (assembled needles,
      matches at line start);
    - its owner is E213's SPEC, which names the module.
    This is handed to E213's SPEC as an owed decision. It is neither built nor
    deferred to a phantom.
  - E201's hold on phase 34 becomes a census entry at step 7.
- **Revisits this run turned up**, against the design, none blocking:
  - §6's file table omits the core split (`evidence/expect`), the
    dispatch-table reader (`enforcement-N10.md:326` puts the parse in the
    registration judge, which nothing imports), `judge.sh`, the floor phase and the census residue. It puts the
    judge build in `run-tests.sh`, which `pretty.sh` G8(e) makes the wrong
    place.
  - `:232`'s *"else `PEND`"* contradicts `:179-182` and `:250`.
  - Answered by the `N10` revisit EN-54 (`records/enforcement-arc.md`,
    2026-10-04): the new-gate rule's transitional clause is struck at
    `enforcement-N10.md:281-299`, and the design's judge is raw source
    (`:223`, Q8 at `:279`, §6 at `:325-326`). ⚑ *Read until 2026-10-04 that
    the new-gate rule still carried the struck clause.*
  - [[decisions/decision-census-gates]] reaches the reach census, and the
    design predates applying it.
  - These are recorded here for the SPEC audit and an `N10` revisit, and the
    part file is left alone.
- **Related:** [[arcs/parts/enforcement-N10]] · [[arcs/enforcement-arc]] ·
  [[goals/enforcement]] condition 5 · [[decisions/decision-census-gates]] ·
  [[decisions/decision-primitive-with-consumer]] · [[working-discipline]] ·
  `records/author-calls.md:545`, `:546`, `:547`, `:548` · E33, E168, E201,
  E202, E206, E209.
