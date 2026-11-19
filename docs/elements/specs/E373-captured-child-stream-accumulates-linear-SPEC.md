---
element: E373
slug: captured-child-stream-accumulates-linear
title: **A captured child stream accumulates in linear time and space**
design: arcs/parts/enforcement-N80.md
status: draft
updated: 2026-11-19
---

# E373 SPEC: **A captured child stream accumulates in linear time and space**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N80.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `4f8055b0`, 2026-11-19, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there. The design is audited PASS at `1adffa17` and
minted at `595181dc`; `tools/pack/pack.py E373 --spec` printed E373's own bundle.

Every `lib/` line cited here is one a build ahead of this one may move. Step 0 re-takes
each by name.

| cited here | moved by | how |
|---|---|---|
| every path under `lib/lowering/tal/` | `E330` | to `lib/lowering/lower/` (`E330` SPEC `:281` moves the `SYS=` line of four scripts) |
| every `ti-tcase` and `ti-cona` written in `sys.chiral` | `E300` | `ti-ncase` and `ti-conn` by name, and a literal form in a hand library refused at emit (`E300` SPEC `:16-23`) |
| `sys.chiral:1550-1558` `nb-drain-t`, `:3159` its `sys-lib` entry | `E349` | six defs inserted between `nb-pool-close-t` and `nb-drain-t` (`E349` SPEC `:240`, `:506`) |
| `sys-linkage.chiral:111-112` `link-lib`, `compile-emit.chiral:443-459` | `E176` step 1 | `link-lib` gains `bounds-lib` by `append`; the `E204` block gains `ends` (`E176` SPEC `:259-268`) |
| `tools/test/apply-word.sh:147`, Phase 25's base revision | `E176` step 2, any promotion | names the promotion before the change under test |

## 1. Deliverable

- **After this runs:** a child's captured stdout and stderr each accumulate in one byte
  cell grown by doubling from 4,096, read into its spare capacity by a registered
  read-into routine, and sealed at `nb-rb-loop`'s one exit by a store of the used count
  into the length word, so an n-byte capture copies under 2n bytes and touches under 4n
  where one `bcat` per read touched about n²/8,192; `nb-drain` is gone.
- **Chosen shape:** Shape A, one doubling cell read into its spare capacity
  (`docs/arcs/parts/enforcement-N80.md:139-156`, the call at `:181-186`), with the
  design's §5 table carried as settled: no wait on `memory-discipline/M8` (row 1), the
  defect in `nb-rb-stream` (row 2), factor 2 from 4,096 (row 3), `nb-drain` deleted
  (row 4).
- **Prior art.** Doubling is pinned three times by [[records/findings]] FD-160 §2
  (`records/findings.md:5266`: `BLDGOSTRB:61`, `BLDRSRAWVEC:651-653`, `BLDJDKASB:216`).
  The process runners are FD-100 §2 (`:3714`): CPython's `communicate` appends each read
  to a list and joins once (`PYSUBPSRC:316`, `:325`, `:2462`), Go's `Output` reads stdout
  into a `bytes.Buffer` (`GOEXEC:1032`) and caps stderr at 32 KiB (`GOEXEC:1037`,
  `:1138`). The read's count contract and its clamp at `MAX_RW_COUNT` are FD-192
  (`:5829`, `LXREADWRITE:563-564`). The query
  `read_to_end|ReadAll|io\.ReadAll|bytes\.Buffer|MinRead` over `records/findings.md`
  matched nothing on 2026-11-19. **Owed research, unpinned, not blocking:** Go's
  `bytes.Buffer` growth with `io.ReadAll`, and Rust's `read_to_end` reading into a
  growing buffer's spare capacity, the published form of this exact read. One `research`
  run owns both.
- **Non-goals:**
  - A ceiling on captured bytes: design §5 question 5, `unknown-program/UP14` and
    `errors-as-values/EV19`.
  - The fixed-count `bcat` sites of the bounded run, `nb-rb-own` and `nb-rb-cg`
    (design `:76`): path building, out of scope.
  - `E84`'s typed builder and its `read-into` question (`E84` SPEC `:54`, `:905-906`):
    the routine here is internal to `sys-lib` and behind no extern.
  - The judges that route large records to files because capture was quadratic (`E205`,
    `E244`, `E249`, `E250`, `E251`, design `:25`): each keeps its form.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/sys.chiral:1756-1781` `nb-rb-stream` | grow if c - u is 0, then one read of c - u at the payload plus u (design `:140-144`) | a `TCode` is `t-seq`, `ti-ret`, `ti-retn` or `ti-tcase` (`lib/lowering/tal/ir.chiral:46-52`): no arm joins after a case, so a read that follows a conditional grow cannot sit below it | **constrains**: the read lives in a helper `nb-rb-fill` that both arms of the grow test tail-call, each a tail pair since `E266` (`E176` SPEC `:544`) |
| the same, u read once per wake (design §5a, `:218`) | one state-cell read per wake | `nb-rb-stream` reads u for the grow test; `nb-rb-fill` would read it again | **constrains**: u passes to `nb-rb-fill` as its fourth argument; four arguments, inside the six registers |
| `sys.chiral:39-52` `nb-sys-read`, `:1003-1012` `nb-sock-recv` | a read routine that takes a cell and an offset, its own manifest row (design `:101-106`) | both read into a fresh cell at its payload (`ti-bptr`) and copy; neither takes an offset. `ti-bptr` gives the payload address and `ti-prim (op-add)` takes a word | **constrains**: a new routine `nb-sys-read-into (fd, cell, off, n)`, four instructions. The name follows `E84`'s "read-into crossing" (`E84` SPEC `:54`); "read-at" reads as `pread64`'s file offset |
| `lib/lowering/tal/target-linux.manifest:22` | one row at nr 0 | rows are `(sys-row name nr)` in one `cons` chain closed at `:75` | agrees: a row after `nb-sys-read`'s, one `)` added at `:75` |
| `lib/lowering/compile-emit.chiral:458-459`, `tools/test/syscall-manifest.sh:147-163` | H7 holds the new `ti-sys` to the registry | `ck-tiprog linux-syscalls image` over the whole image; the clean-blob control (`:151-153`) builds the compiler, which carries `sys-lib` | agrees: without the row the step 2 build itself is refused at emit |
| `sys.chiral:1814-1829` `nb-rb-loop`, its exit arm at `:1828` | the length stores at the one exit (design `:144-146`) | the exit is arm 0 of `(ti-tcase 14 …)`, `(ti-cona 15 0 (cons 1 (cons 2 nil)))` then `(ti-ret 15)`; the other arm and the poll-failure arm each tail-call the loop | agrees: seven instructions before the `ti-cona`, `nregs` 41 to 46, seven `)` more on `:1829` |
| `ir.chiral:34` `ti-sput`, `lib/lowering/x64/mach.chiral:737-755` | slot -1 at word width is the length word (design `:58-64`) | `x-spt` stores at `[rax + rcx*8 + 8]`, and the comment at `:739` says index -1 is the length word `bbuf-used` stores; `sw64` reaches `sys.chiral` through `lowering/tal/ir` (`:15`) as it reaches `bytes.chiral` (`:20`, `:834`) | agrees |
| `x-bnw`, `mach.chiral:663-684` | allocation under 4n, touched bytes under it | `ti-bnew` bumps and stores the length only; untouched pages stay non-resident | agrees: resident growth counts the bytes copied and read, about 3n for n a power of two (§4 R1) |
| `sys.chiral:1617-1625` the state cell comment, `:3015` `(ti-const 22 96)`, `:3041-3042` the zero at 88 | 88 and one more word, the cell 104 bytes (design `:146-147`) | 88 is written 0 at `:3041-3042`; nothing reads 88 or 96 | agrees: 96 written 0 beside it, `nregs` 90 to 92 |
| `sys.chiral:2940-2942`, the shared empty starting cell | capacity 0, so a grow precedes any read (design `:227`) | `(ti-bnew 79 78)` with 78 = 0, passed as both streams | agrees: `u < c` is false at 0, and the exit stores 0 into it when a stream never grew |
| `sys.chiral:1550-1558` `nb-drain`, `:3159` | dead, deleted with its entry | no caller in `lib/`, `prog/` or `tools/` (grep 2026-11-19); `E349` SPEC anchors on it (`:240`, `:506`) | agrees: the span and one `cons` line go, one `)` from the list's close |
| Phase 100's needles, `tools/test/run-bounded.sh:157-170` | rows beside Phase 100 (design `:243-245`) | the eight needles sit in `nb-rb-tmo`, `nb-cmd-child`, `nb-rb-killall`, `nb-rb-cg`, `nb-rb-fire`, `nb-wait-end`, `nb-rb-parent` and `proc.chiral`, none in a def changed here; each mutant set runs all seven fixtures, and `prog/gate-run-bounded.chiral:225-235` pins eight red sets over them | **constrains**: the rows go in a phase of their own, below |
| `tools/test/apply-word.sh:147` | none | R6 compares a fixture's ELF under the pinned revision's binary and the promoted one byte for byte; `sys-lib` is linked whole into every image (`compile-emit.chiral:453`) | **constrains**: a step names step 2's commit there |

- **Constraints carried into §3:**
  - `nb-rb-fill (st, off, cell, u)` holds the read, the advance and the close; both grow
    arms tail-call it.
  - `nb-sys-read-into` is the routine's name, with one manifest row at nr 0.
  - **The phase.** The rows go in Phase 171, a script, judge and fixtures of their own.
    Inside Phase 100 every one of its eight mutant sets would build and run the capture
    fixtures and every capture mutant would build and run Phase 100's seven fixtures (R3
    and R5 each wait about 2 s); all twelve red sets would be pinned again, and Phase
    100's M2, which takes fd 2 from the stdout pipe, would red the interleaved row. Apart,
    the capture mutants build two fixtures each and Phase 100 stays as `E241` SPEC §4
    states it. The design's R4, "Phase 100's R1 to R8 unchanged", becomes Phase 100's
    line equal to its baseline. 168 to 170 are claimed; 171 is unclaimed in
    `tools/test/run-tests.sh`, `docs/`, `records/`, `.planning/` and `tools/` at HEAD.
  - The script carries `run-bounded.sh`'s `defedit`, `blob` and `build` (`:66-93`)
    under the same names, the per-script form `closure-dispatch.sh:56-75` also follows.
  - Phase 25's base revision moves to step 2's commit, a commit of its own.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions (no commit)

- **A lib-touching build in flight:** step 2 waits until it lands, and builds on that
  HEAD. Order-conditional, by element:
  - **`E176` steps 1 and 2** (building now): step 1 edits `sys-linkage.chiral` and
    `compile-emit.chiral`, not `sys.chiral`; no text here overlaps it. Its step 2 moves
    Phase 25's pin; step 3 here reads `apply-word.sh:147` at its own base.
  - **`E371` step 1:** every hand-written no-default case gains a dead trap tail at emit,
    with no source change (`E371` SPEC `:75`); the three cases written here gain it too.
    Serial build only.
  - **`E370`:** mutants in `tools/test/linear-mint.sh` over scratch `lib/` copies; no
    `lib/` text here. Serial build only, if it promotes.
  - **`E300`, if landed first:** every case and constructor written in step 2 takes its
    named form, `(ti-ncase s "Bool" …)` with arms `false` and `true`, and the exit's
    `ti-cona` is already `ti-conn`. The M2, M3 and M4 needles sit on `ti-prim` and
    `ti-sput` lines, which `E300` leaves; M1's restored text is `nb-rb-stream` as it
    reads at step 2's base.
  - **`E330`, if landed first:** every `lib/lowering/tal/` path here reads
    `lib/lowering/lower/`, the script's `SYS` with it. If this lands first, `E330`'s
    build owes the fifth `SYS=` line (§5).
  - **`E349`:** either order. Landed first, its six defs sit before `nb-drain-t` and step
    2 deletes `nb-drain-t`'s span alone. Landing after, its step 0 finds `(def nb-drain-t
    TIFn` gone and re-measures by its own rule.
- **Anchors**, each found once in `sys.chiral`: `(def nb-rb-stream-t TIFn` and its
  comment `; nb-rb-stream(st, off, acc, revents)`; `(def nb-rb-loop-t TIFn` with
  `(ti-cona 15 0 (cons 1 (cons 2 nil)))`; `(def nb-run-bounded-t TIFn` with
  `(ti-const 22 96)` and `(t-seq (ti-const 48 88)`; `(def nb-drain-t TIFn`;
  `(cons nb-drain-t` in `sys-lib`; `(cons nb-rb-stream-t` in `sys-lib`; the state
  comment's `88 unused (zero).` In the manifest, the `nb-sys-read` row.
- **Names free** under `lib/`, `prog/`, `tools/`: `nb-sys-read-into`, `nb-rb-grow`,
  `nb-rb-fill`, `e373`, `capture-linear` (free at HEAD).
- **Phase 171** re-grepped as `Phase 171`, `phase 171`, `run_phase 171` across
  `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/`;
  if taken at the base, the next free, stated in step 1's commit.
- **Byte-pinned phases:** re-grep `tools/test/*.sh` for a baseline revision whose ELF is
  compared byte for byte. At HEAD only Phase 25's R6 (`apply-word.sh:147`); `E187`,
  `E188` and `E256`'s base revisions compare behaviour.
- **Host:** `/sys/kernel/mm/transparent_hugepage/enabled` reads `[madvise]` here; R1
  assumes no huge page backs the arena (§4).
- **Baselines** from the saved suite baseline: the summary line and Phases 5, 25, 41,
  59, 100.

### Step 1: the gate's base half, red on R1 today

- **Target:** new `tools/test/samples/e373/rss.chiral`, `tools/test/samples/e373/bytes.chiral`,
  `prog/gate-capture-linear.chiral`, `tools/test/capture-linear.sh`.
- **Change:**
  - `rss.chiral`, entry `e373-rss-main`, imports `e241/common` (`e241-sh`,
    `e241-read`, `e241-refusal`). `e373-rss (=> Unit I64)`: `/proc/self/status` by
    `e241-read`, the `VmRSS:` line, prefix stripped, `str-trim`, cut at its space,
    `str->i64`, in kB. A warm-up capture of `head -c 65536 /dev/zero`, then for N in
    262144, 524288, 1048576: rss, `proc-spawn (e241-sh "head -c N /dev/zero") (dl-ms
    20000) gr-none`, `blen out`, `wait`, rss again. Prints one line
    `R1 N1 L1 D1 N2 L2 D2 N3 L3 D3`, D the kB delta; a refusal or an end other than
    `exited 0` prints `R1 ` and its rendering in place of the triple.
  - `bytes.chiral`, entry `e373-bytes-main`, `(def e373-dir Str "")` baked by the
    script. Reads `<dir>pat` and `<dir>pat2` by `e241-read`. R2: for N in 0, 4095,
    4096, 4097, 8193, 65537, 1048577, `head -c N <dir>pat` captured and compared with
    `bslice pat 0 N` by `str-eq` over `bytes->str`; item `N:ok`, `N:len L`, or `N:diff`.
    R3: `head -c 1048576 <dir>pat & head -c 1048576 <dir>pat2 >&2; wait`, out against
    `bslice pat 0 1048576`, err against `pat2`; `out ok err ok exited 0` on agreement,
    each failing half as `out len L` or `out diff`. Prints `R2 …` and `R3 …`.
  - `prog/gate-capture-linear.chiral`, a raw entry module, entry
    `gate-capture-linear-main`, in `prog/gate-run-bounded.chiral`'s form: stdin lines
    `cc`, `thp <mode>`, `fx <set> <row> <elf>` (rows `rss`, `bytes`); each fixture run
    by `gj-run-argv` under `dl-ms 60000`, `gr-none`. Rows over a set:
    - **R1** from `rss`'s `R1` line: `len` (each L equals its N), `bound` (each D at
      most 4N/1,024 + 1,024 kB), `growth` (each consecutive pair, 2·D(2N) at most
      5·D(N) + 2,048). Observed `len ok bound ok growth ok`; a failing part names its N
      and numbers; an unparsed line is observed as itself.
    - **R2** from `bytes`'s `R2` line, want `0:ok 4095:ok 4096:ok 4097:ok 8193:ok
      65537:ok 1048577:ok`.
    - **R3** from `bytes`'s `R3` line, want `out ok err ok exited 0`.
    - **HOST:** `thp` holding `[always]`, or a base fixture line opening `refused` or
      `cgroup-kept`, stops HOST through `lib/evidence/host-stop.chiral`, the
      `gate-run-bounded-main` rule (`prog/gate-run-bounded.chiral:302-311`).
    No mutant block yet. Tally `capture-linear`.
  - `tools/test/capture-linear.sh`: `CC` and `judge.sh` as `run-bounded.sh:38-45`;
    `pat` from `seq 1 200000 | head -c 1048577` and `pat2` from `seq 200000 -1 1 |
    head -c 1048576` in the scratch directory, each size checked, exit 2 otherwise;
    `blob` and `build` carried from `run-bounded.sh`; `fixtures SET LIB COMPILER`
    bakes `e373-dir` into `bytes.chiral`'s copy, builds both, writes `fx` lines; the
    base set by `$CC`; `thp` from the host file; the judge by `judge_build`, run last.
- **Run:** `tools/test/capture-linear.sh` with `bin/chirality-bin` at the base, under
  `tools/contain/contain.sh`. Expected: R1 red with D near 8, 32 and 128 MiB, the `bcat`
  sum (design `:79-84`), and its growth near 4x; R2 and R3 green. Those numbers go in the
  judge's header as the pre-change reading.
- **Build:** none. `prog/gate-capture-linear.chiral` and the fixtures sit outside
  `prog/compiler.prog`'s closure: `chirality_blob_file "lib:prog" prog/compiler.prog`
  holds neither name. Not registered in `run-tests.sh` until step 4.
- **Size:** M (~150 fixture lines, ~230 judge, ~110 script).

### Step 2: the capture reads into a doubling cell (`lib/`, the build rule)

- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/target-linux.manifest`.
- **Change, `sys.chiral`** (registers as written; a build that renumbers states it, and
  §4's needles follow):
  - After `nb-sys-read-t`, `nb-sys-read-into-t`, `(ti-fn "nb-sys-read-into" 4 7 …)`:
    `(ti-bptr 4 1)`, `(ti-prim 5 (op-add) 4 2)`, `(ti-sys 6 0 (cons 0 (cons 5 (cons 3
    nil))))`, `(ti-ret 6)`. Comment: read(fd, payload of cell + off, n), the raw return;
    the caller holds off + n at most the cell's length; one `E76` row.
  - `nb-rb-stream-t`, `(ti-fn "nb-rb-stream" 4 21 …)`: registers 4 to 12 and the
    no-event arm unchanged; the event arm becomes `(ti-const 13 88)`,
    `(ti-prim 14 (op-add) 1 13)`, `(ti-call 15 "nb-cell-i64" (cons 0 (cons 14 nil)))`
    (u), `(ti-blen 16 2)` (c), `(t-seq (ti-prim 17 (op-lti) 15 16)`, then
    `(ti-tcase 17 false …)`: arm 0 `(ti-call 18 "nb-rb-fill" (cons 0 (cons 1 (cons 2
    (cons 15 nil)))))`, `(ti-ret 18)`; arm 1 `(ti-call 19 "nb-rb-grow" (cons 2 (cons 15
    nil)))`, `(ti-call 20 "nb-rb-fill" (cons 0 (cons 1 (cons 19 (cons 15 nil)))))`,
    `(ti-ret 20)`. Its comment rewritten: the used count at state offset `off` + 88, a
    full cell grown first, the read into the spare capacity. No blank line inside the
    def (M1's span).
  - After it, `nb-rb-grow-t`, `(ti-fn "nb-rb-grow" 2 12 …)`, (acc, u), called only at
    u = c: `(ti-blen 2 0)`, `(ti-const 3 4096)`, `(ti-prim 4 (op-lti) 2 3)`,
    `(ti-tcase 4 false …)`: arm 0 `(ti-bnew 5 3)`, `(ti-const 6 0)`, `(ti-call 7
    "nb-copy" (cons 5 (cons 0 (cons 6 (cons 6 (cons 1 nil))))))`, `(ti-ret 7)`; arm 1
    `(t-seq (ti-prim 8 (op-add) 2 2)`, `(ti-bnew 9 8)`, `(ti-const 10 0)`, `(ti-call 11
    "nb-copy" (cons 9 (cons 0 (cons 10 (cons 10 (cons 1 nil))))))`, `(ti-ret 11)`.
  - After it, `nb-rb-fill-t`, `(ti-fn "nb-rb-fill" 4 17 …)`, (st, off, cell, u):
    `(ti-call 4 "nb-cell-i64" (cons 0 (cons 1 nil)))` (fd), `(ti-blen 5 2)`,
    `(ti-prim 6 (op-sub) 5 3)`, `(ti-call 7 "nb-sys-read-into" (cons 4 (cons 2 (cons 3
    (cons 6 nil)))))`, `(ti-const 8 0)`, `(ti-prim 9 (op-lti) 8 7)`, `(ti-tcase 9 false
    …)`: arm 0 `(t-seq (ti-prim 10 (op-add) 3 7)`, `(ti-const 11 88)`, `(ti-prim 12
    (op-add) 1 11)`, `(ti-call 13 "nb-cell-put-i64" (cons 0 (cons 12 (cons 10 nil))))`,
    `(ti-ret 2)`; arm 1 `(ti-call 14 "nb-sys-close" (cons 4 nil))`, `(ti-const 15 -1)`,
    `(ti-call 16 "nb-cell-put-i64" (cons 0 (cons 1 (cons 15 nil))))`, `(ti-ret 2)`.
    A return at or below 0 closes and writes -1, as `nb-rb-stream` does today
    (`:1777-1780`).
  - `nb-rb-loop-t`: `nregs` 41 to 46; the exit arm opens `(t-seq (ti-const 41 88)`,
    `(ti-call 42 "nb-cell-i64" (cons 0 (cons 41 nil)))`, `(ti-const 43 -1)`,
    `(t-seq (ti-sput (sw64) 1 43 42)`, `(ti-const 44 96)`, `(ti-call 45 "nb-cell-i64"
    (cons 0 (cons 44 nil)))`, `(t-seq (ti-sput (sw64) 2 43 45)`, then the `ti-cona`
    and `ti-ret` as today, seven `)` more. Its comment gains: the exit seals each cell
    at its used count, `bbuf-used`'s store (`lib/lowering/upper/lower.chiral:240`).
  - `nb-run-bounded-t`: `(ti-const 22 96)` to 104; after the put at 88,
    `(t-seq (ti-const 90 96)` and `(t-seq (ti-call 91 "nb-cell-put-i64" (cons 23 (cons
    90 (cons 25 nil))))`; `nregs` 90 to 92, two `)` at the routine's close.
  - The state comment (`:1617-1625`): a 104-byte cell; 88 stdout's used count, 96
    stderr's, each 0 until a read (E373).
  - `nb-drain-t` (`:1550-1558`) deleted with its blank line; `sys-lib`: `(cons
    nb-drain-t` removed, `(cons nb-sys-read-into-t` beside `nb-sys-read-t`, `(cons
    nb-rb-grow-t (cons nb-rb-fill-t` after `nb-rb-stream-t`; the list's close two `)`
    more net.
- **Change, manifest:** after `:22`, `(cons (sys-row "nb-sys-read-into"      0)   ;
  E373: read into a cell's spare capacity, the bounded run's capture`; one `)` at
  `:75`.
- **Build:** the rule in [[working-discipline]] (`docs/definitions/working-discipline.md:19-55`):
  build-new from the promoted binary, generations until two consecutive are
  byte-identical with a non-empty check before every `cmp`, stop at `C4`. `sys-lib` is
  data the compiler links into what it emits, so `C1` carries the old runtime and the
  first agreement is `C2 == C3`. Before promotion, with `CHIRALITY_COMPILE` naming the
  new binary: Phase 171's base rows green (R1, R2, R3); Phases 5, 41, 59 and 100 at
  their baselines. Promote; one commit with `bin/chirality-bin`, pathspec only.
- **Size:** M (~+60, -10 in `sys.chiral`; +1 manifest).

### Step 3: Phase 25's base revision names step 2's commit

- **Target:** `tools/test/apply-word.sh:147`, `E185_BASE_REV`'s default, and the note at
  the file's head (`:38-46`).
- **Change:** the default reads step 2's commit; `E373` joins the note's list of moves.
  A commit of its own because it names step 2's hash.
- **Build:** none. Phase 25 green.
- **Size:** S.

### Step 4: the mutants, their pins, and the phase registered

- **Target:** `tools/test/capture-linear.sh`, `prog/gate-capture-linear.chiral`,
  `tools/test/run-tests.sh`.
- **Change:**
  - Script: `defedit` carried from `run-bounded.sh:66-80`; `defswap FILE DEF TEXT`,
    which replaces DEF's span (the `(def` line to the first blank line) with TEXT and
    refuses unless the span opens `(def nb-rb-stream-t TIFn` once and the file changed;
    `mutant` as `run-bounded.sh:133-155` for `sys.chiral` alone: a compiler from
    `prog/compiler.prog` over the scratch `lib/`, which builds both fixtures. M1 to M4
    of §4, in order. M1's TEXT is `nb-rb-stream-t` verbatim as it read at step 2's
    base, held in the script.
  - Judge: `mode full`, `mut` lines, M0 (`M1 M2 M3 M4 `), each mutant asserted to
    differ from the base and to have a built compiler, and its whole red set pinned,
    `grb-mut-row`'s form (`prog/gate-run-bounded.chiral:249-268`). The pins are the
    measured ones; §4 gives the expected.
  - `run_phase 171 "a captured child stream accumulates in linear time and space (E373)"
    capture-linear.sh` after the last `run_phase` line present when it lands.
- **Run:** Phase 171 under `contain.sh`, its time and peak recorded in the commit; then
  `tools/test/run-tests.sh` once. If Phase 171's four compiler builds put the suite over
  its budget, the mutant tier runs in the expensive tier under
  `records/author-calls.md:549`, every mutant still run.
- **Build:** none (no `lib/` change; the judge and fixtures sit outside the compiler's
  closure, step 1).
- **Size:** M (~60 script, ~50 judge, 1 registry line).

## 4. Conformance gate

- **Baseline:** at the base, Phase 171 (unregistered) reads R1 red, D near 8, 32 and
  128 MiB, growth near 4x (step 1); R2 and R3 green. PRB-118's judge failed its fourth
  fork at 3.1 MB (`records/lenses/problems.md:1660-1668`).
- **Expected:** Phase 171 reads R1, R2, R3, M0, M1 to M4 passed, 8 passed, 0 failed.
  D is about 3N plus the per-wake cells, under 4N + 1,024 kB: cells of 4,096 to N are
  each filled once (2N), and the end-of-stream wake at u = c copies N into a cell of 2N.
  Phase 100's and Phase 5's lines equal their baselines (the design's R4); Phase 25
  green under step 3's pin; the suite otherwise at its saved baseline.
- **Named phase:** 171, `tools/test/capture-linear.sh`, judged by
  `prog/gate-capture-linear.chiral`; each row is observed in a fixture the compiler under
  test built.
- **Mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/`
  with one edit to `sys.chiral`, building both fixtures:

  | mutant | edit | breaks | expected red set |
  |---|---|---|---|
  | M1 | `nb-rb-stream-t`'s def replaced by its pre-E373 text: one `nb-sys-read` of 4,096 and one `nb-bcat` per wake | the class returns; u never advances, so the exit seals each `bcat` result at 0 | R1 R2 R3 |
  | M2 | in `nb-rb-grow-t`, `(t-seq (ti-prim 8 (op-add) 2 2)` to `(t-seq (ti-prim 8 (op-add) 2 3)` | growth by a fixed 4,096: each read fills 4,096 of spare and the next wake copies u, the quadratic sum at about 168 MiB over the three sizes | R1 |
  | M3 | in `nb-rb-loop-t`, `(t-seq (ti-sput (sw64) 1 43 42)` to `(t-seq (ti-const 41 0)` | stdout sealed at its capacity: the length word stays c, the tail past u visible | R1 R2 R3 |
  | M4 | in `nb-rb-fill-t`, `(t-seq (ti-prim 10 (op-add) 3 7)` to `(t-seq (ti-prim 10 (op-add) 3 8)` | u not advanced by the return: each read lands at 0 and the seal reads 0 | R1 R2 R3 |

  R1's `len` part is what keeps M4 from passing R1 on a small delta, and R2's 4,095,
  4,096 and 4,097 put a grow at the first cell's edge. The sizes stop at 1 MiB so the
  quadratic M1 and M2 allocate about 170 MiB under the 3,072 MB cap (design `:249-251`).
- **Done when:** `tools/test/capture-linear.sh` prints `capture-linear: 8 passed, 0
  failed` with each mutant's red set equal to its pin, and Phases 5, 25 and 100 read as at
  their baselines.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A ceiling on captured bytes, so a child writing without end cannot exhaust the
    parent's arena: `unknown-program/UP14`, `errors-as-values/EV19` (design §5
    question 5). The run's deadline bounds a capture until then.
  - About log2(n/4,096) abandoned cells per capture stay in the arena until `E82`'s
    reset clears what it frees (design `:215`).
  - R1 assumes the arena is not backed by transparent huge pages; a host reading
    `[always]` stops HOST.
  - Go `bytes.Buffer` and `io.ReadAll`, Rust `read_to_end`: owed research, unpinned (§1).
- **Follow-on and triggers:**
  - `E349`'s step 0 anchors on `(def nb-drain-t TIFn` (`E349` SPEC `:240`, `:506`);
    landing after this, it inserts after `nb-pool-close-t`'s span by its own re-measure.
  - `concurrency/CC6`'s mutant reorders `nb-drain` and `wait4`
    (`docs/arcs/concurrency-arc.md:153`), a target dead since `bdf3a44e` and absent after
    step 2: a `revisit` of that row, triggered by `E241`, sharpened here.
  - `E330`, landing after this, moves `tools/test/capture-linear.sh`'s `SYS=` with the
    four `E330` SPEC `:281` names.
  - At landing, PRB-118 (`records/lenses/problems.md:1660`) is closed by Phase 171 and
    the ledger row moves to built.
- **Related:** [[arcs/parts/enforcement-N80]], [[arcs/enforcement-arc]],
  [[arcs/parts/enforcement-N52]], [[banks/memory]], [[banks/attack-position]],
  [[records/findings]], `E241`, `E259`, `E84`, `E349`, `E300`, `E330`, `E176`,
  `memory-discipline/M8`, `unknown-program/UP14`, `errors-as-values/EV19`.
