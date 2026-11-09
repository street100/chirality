---
element: E241
slug: bounded-run-one-core-sys
title: "**The bounded run: one core in sys.chiral that nb-run-cmd and nb-run-elf both call**"
design: arcs/parts/enforcement-N52.md
status: audited
updated: 2026-11-08
---

# E241 SPEC: **The bounded run: one core in sys.chiral that nb-run-cmd and nb-run-elf both call**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N52.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every child that `nb-run-cmd` or `nb-run-elf` starts
  runs in a cgroup v2 cgroup of its own under a caller-written deadline, is
  sent SIGTERM at the deadline, then waits a typed grace, then the whole
  cgroup gets `cgroup.kill`, and the caller reads one of four outcomes
  (`exited`, `signaled`, `timed-out`, `refused`) with stdout and stderr
  returned apart.
- **Chosen shape:** Shape A, one bounded core, here `nb-run-bounded`, in
  `lib/lowering/tal/sys.chiral`, which both runners call as wrappers
  (`docs/arcs/parts/enforcement-N52.md` §5). The mechanism choices are the
  design's: placement by a `cgroup.procs` write before a go byte, the exit
  event `cgroup.events` in the `poll` set, removal by `rmdir` 84, the first
  signal by `kill` 62 on the direct child's pid. `refused` is the `SpawnErr`
  arm `se-nocgroup (path Str) (errno I64)`. `Grace` is `g-none`,
  `g-cleans ms` or `g-untyped`, the last read as 10 s. `Deadline` is `dl-ms n`
  or `dl-unbounded`, with no default.
- **Non-goals:** no `setrlimit`, no `memory.*` or `pids.*` limit, no
  controller enabled in any `cgroup.subtree_control` (design §4 answers 2 and
  7). No `pidfd_open`, `waitid`, `clone3` or `setpgid`. `nb-spawn-in-pty`
  stays unbounded. No deadline value for `gj-run` or `CC6`; each consumer sets
  its own. No fallback to a process-group kill on a host without a writable
  cgroup v2 hierarchy (`records/author-calls.md:731`). Containment carried by
  the type system is `tool-authority/TA17`'s. §5 lists each.

## 2. What the code forces

The design chose a shape against structural outlines. This is where the live
files push back.

Each claim in the design's §2 was checked again at HEAD on 2026-10-05. `E240`
renamed `nb-sys-openat` to `nb-sys-open-ro` since the design was written, so
lines quoted below are today's.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `nb-run-cmd`, `lib/lowering/tal/sys.chiral:1142-1220` | two `pipe2`, `fork` at `:1183`, drain at `:1201`, reap at `:1205` and `:1217` | the same, 61 registers; the exec-error pipe is made with `O_CLOEXEC` 524288 (`:1173`), stdout's with flags 0 (`:1161`) | agrees |
| `nb-cmd-child`, `sys.chiral:1221-1237` | `dup2` of fd 1 only at `:1224`, `execve` at `:1228`, errno to the error pipe, exit 127 | the same; 7 parameters, 21 registers | agrees |
| `nb-run-elf`, `sys.chiral:450-470` | blocking `wait4` at `:465`, byte 1 of the status read at `:466-468` | the same. Its child exits with the `-errno` of a failed `nb-sys-exec-elf` (`:459-461`), so a broken ELF reads as an exit code today | agrees; the exec-error pipe of the core makes that failure `se-noexec` |
| `nb-sys-wait4`, `sys.chiral:433-439` | options a constant 0 | the same, `:436` | agrees. A waits only on a pid `populated 0` already says is dead, so no `WNOHANG` sibling is owed |
| `nb-sys-poll`, `sys.chiral:302-306` | built, no caller on the spawn path | the same; in `sys-lib` at `:1339` | agrees |
| `nb-pollfd-fill`, `sys.chiral:310-335` | not named | builds a fixed 2-entry array with `events` 1 (POLLIN) on both | **constrains**: the core needs three entries, POLLPRI (2) on the `cgroup.events` entry (FD-125 §1), and an entry it can drop by writing fd `-1`. A new helper, below |
| `nb-sys-open-ro`, `sys.chiral:30-37` | the cgroup files open through `openat` 257 | `O_RDONLY` only, NUL-terminated path cell. `nb-sys-open-rw` (`:654`) is `O_RDWR`, and `nb-sys-open-create` (`:670`) adds `O_CREAT|O_TRUNC` | **constrains**: `cgroup.kill` has a write handler and no read (`LXCGROUPC:5612-5615`), so `cgroup_file_mode` gives it `S_IWUSR` alone (`LXCGROUPC:1594-1609`), and an `O_RDWR` open of it is refused to any opener without `CAP_DAC_OVERRIDE`. A write-only sibling on 257, `nb-sys-open-wo`, `O_WRONLY|O_CLOEXEC` = 524289, follows the `open-rw`/`open-create` precedent (`target-linux.manifest:36-37`). No new number |
| `nb-sys-lseek`, `sys.chiral:64-67` | not named | `lseek` 8, registered (`target-linux.manifest:26`) | agrees, and it is the seek to 0 FD-125 §2 requires before each re-read of `cgroup.events` |
| `nb-sys-dup2`, `sys.chiral:576-579`; `nb-signal`, `:586-595` | `:575-579`, `:581-595` | definitions at `:576` and `:586`, their comments above | agrees, lines moved by one |
| `nb-wait`, `sys.chiral:1301-1306` | decodes the status the spawn reaped | it reads the `code` word of `Reap` and builds arm 0, `exited`, always. No path produces `signaled` today | **constrains**: the core stores the whole status word in `Reap`'s `code`, with bit 16 marking timed-out, and `nb-wait` decodes all three arms. The word never leaves the membrane except as `ExitStatus` |
| `target-linux.manifest:20-62` | 40 rows; 62, 84, 258 absent | 40 rows, the `(nil)` closer at `:62`; a `grep` finds no row on 62, 84 or 258 | agrees |
| `ck-tiprog`, `lib/lowering/tal/sys-check.chiral:72-77`; its call, `lib/lowering/compile-emit.chiral:353` | refuses an image with an unregistered number | it walks every `ti-sys` of every routine by name | agrees: the three new rows ride the commit that adds their crossings |
| `crossing-wraps.chiral:22`, `:24`, `:54`, `:56` | `run-elf`, `nb-poll`, `raw-proc-spawn`, `signal` | the same | agrees |
| `lib/runtime/proc.chiral:20-23`, `:32-33`, `:41-43`, `:110`, `:117` | `SpawnErr` three arms, `Child` one stream, `ExitStatus` two arms, stale comments at `:3-7`, `:108-109`, `:116` | the same; `proc.chiral` imports only the prelude (`:12`) | agrees. `se-nocgroup` is the fourth arm, so the three existing tags keep their numbers |
| `prog/shilpa/turn.chiral:35-36`, `:46`, `:63-67` | its own copy of `Child` and the extern | the same copy, matched at `:65-67` | **constrains**: the core builds a three-field `child` cell. The copy has to change in the same commit, or its pattern binds the wrong field |
| `lib/evidence/test-floor.chiral:85`, `:106-110`, `:116-120` | `run-elf`'s `I64` and `ObsR`'s four arms | the same. `test-floor` does not import `runtime/proc`, so `SpawnErr` and `ExitStatus` are out of scope there. It takes `nul-byte` from `module/resolve` (`:39`, `:48`), which defines its own at `lib/module/resolve.chiral:54`, and `runtime/proc` defines another at `:91`; two defs of one name in one blob is `duplicate label` (`resolve.chiral:59-61`, and the reason `prog/shilpa/turn.chiral:24-26` copies the types instead of importing them) | **constrains**: `test-floor` gains `(import "runtime/proc")`, and in the same commit the resolver's copy is renamed, the precedent `resolve.chiral:56-63` set for `read-fd-all` ("the resolver copy is the one that moved"). Both modules are outside the compiler's closure, and the resolver's copy has one use (`:201`) where `proc.chiral`'s is used by `gate-judge.chiral:32` and the spawn path |
| the `ObsR` consumers | not counted | six `case` sites in the floor match all four arms with no default: `:313-322` (two, the differ), `:512-520` (two, `mut-run`), and `observe-exs` at `:810-813` and `:821-824`, the second added by `E208` step 2's `ex-has` arm (`1f997c2`). `oracle-ask` (`:235-266`) and `run-src` (`:116-120`) build an `ObsR` and match none. Five fixtures outside the floor also match all four arms: `tools/test/samples/e168_cap_thread.prog:38-51`, `e168_reject_nocap.prog:24-27`, `e168_reject_port_twice.prog:19-22`, `e170_fixed_digest.prog:83-94`, `e170_resolve_observe.prog:74-82`. `mut-fail-show` (`:706-713`) matches every `MutFail` arm. The comment at `:99-105` refuses folding a new reason onto `ob-nobuild` as a which-of-N string | **constrains**: every site gains the new arms, the five fixtures and `mut-fail-show` included, since a `case` missing a constructor is refused (`non-exhaustive case`). A typed `RunEnd` carries them into `MutFail`. The design's "arms of their own" (§6 build step 4) is followed, and the refused run gets one too, as `E208`'s `gj-spawn-err` does |
| the build closure | `sys.chiral` reaches `prog/compiler.prog:13` | `sys-linkage.chiral:22` → `compile-emit.chiral:17` → `compile-all.chiral:15` → `compiler.prog:13`. `proc.chiral` and `test-floor.chiral` are outside it (imported by `harness.chiral:7`, `a5_proc_spawn.prog:7`, `prog/test-runner.prog:29`) | agrees: one C4 rebuild, in the commit that edits `sys.chiral`, the manifest or `crossing-wraps.chiral` |
| the names | `nb-run-bounded`, `nb-sys-kill`, `nb-sys-mkdirat`, `nb-sys-rmdir`, `Deadline`, `Grace`, `se-nocgroup`, `timed-out` | a `grep -rnw` over `lib` and `prog` finds none of them. `g-none` is taken as a constructor of `Guard` (`lib/typing/refine.chiral:141`) | **constrains**: constructors share a namespace across a blob that imports both, so `Grace`'s arms are `gr-none`, `gr-cleans`, `gr-untyped` |

The prior art the SPEC now stands on, beside the design's FD-100 and FD-114:
**FD-125** (`records/findings.md:4201`) settles the owed research the design's
§6 named. Wait for POLLPRI on `cgroup.events`, since POLLIN is always set there.
Read the file once before the first `poll`, and after every wake seek to 0 and
parse `populated`, judging by the text read and not by the wake (§1, §2).
`populated 0` arrives before the zombie is reaped, and `rmdir` is accepted then
(§3). After `rmdir` the held events fd polls POLLPRI|POLLERR forever and `read`
gives `ENODEV`, so the loop drops it. `rmdir` is `EBUSY` while a live member or
child cgroup remains, and `mkdirat` is `EAGAIN` at `cgroup.max.depth` or
`cgroup.max.descendants` (§4). A `cgroup.procs` write is checked against the
opener's credentials under the common-ancestor rule, and `EBUSY` is the
no-internal-process rule (§5). `cgroup.kill` accepts only `1`, returns once the
signals are sent rather than once the members are dead, and exists from Linux
5.14 (§6).

- **Constraints carried into §3:** the `open-wo` sibling and the 3-entry pollfd
  helper (step 1); bit 16 of `Reap`'s `code` and `nb-wait`'s three-arm decode
  (steps 2 and 3); `gr-` names (step 3); `turn.chiral`'s copy in the same
  commit as `Child` (step 3); `test-floor`'s import and six `ObsR` sites
  and the resolver's `nul-byte` renamed (step 3); `rmdir` after the reap, with
  the events fd closed first (step 2).
- **Refusals:** none. Every target admits Shape A, so `status` stays `draft`.

## 3. Change plan (ordered, commit-sized)

Four steps and three commits that touch compiler source. Steps 1 to 3 each edit
`sys.chiral`, the manifest or `crossing-wraps.chiral`, so each pays the build
rule on its own. The split costs two extra rebuilds and gets a green suite at
each commit in return. Step 2 cannot be split further: the routine's cell
layout and the types that read it have to agree in one commit.

Three choices made here and not in the design, each forced by §2. **The cgroup
is named after the fork**: `<root><own>/chirality-run-<pid>`, made by the parent
while the child waits on the go pipe. The child's pid is unique among live
processes, it is in the `Reap` the caller holds, so a judge can derive the path,
and a `mkdirat` failure takes the go-pipe failure path the design already
specifies (its §4 shape A step 4). **The deadline and grace cross the membrane
as integers**: `dl-ms n` is `n`, `dl-unbounded` is `-1`, `gr-none` is `0`,
`gr-cleans ms` is `ms`, `gr-untyped` is `10000`. A total function in
`proc.chiral` maps the sums, and the core reads integers. **`timed-out` carries
the direct child's end as an `ExitStatus`**, nested, so no raw status word
leaves the membrane.

Prior art per step, as `.planning/protocol/workflow.md` §Every stage looks
outward asks: FD-100 for the shape every runner shares (a deadline held in the
parent, both pipes drained together, exited told from signaled), FD-114 for
`cgroup.kill` over a group kill (§2), the `clock_gettime` deadline (§3) and the
grace (§5), and FD-125 for every `cgroup.events`, `mkdirat`, `rmdir`,
`cgroup.procs` and `cgroup.kill` behaviour the core depends on.

### Step 1: the crossings and their registry rows
- **Target:** `lib/lowering/tal/sys.chiral`, beside `nb-sys-dup2-t` (`:576`)
  and `nb-sys-open-create-t` (`:670`), and the `sys-lib` list (`:1308-1343`).
  `lib/lowering/tal/target-linux.manifest:20-62`.
- **Change:** five routines, none called yet.
  - `nb-sys-kill (pid sig)`: `ti-sys` 62, two integers, the pattern of
    `nb-sys-dup2`.
  - `nb-sys-mkdirat (path mode)`: `ti-bptr` on the NUL-terminated path, then
    `ti-sys` 258 with `AT_FDCWD` -100, the pattern of `nb-sys-open-ro`
    (`:30-37`).
  - `nb-sys-rmdir (path)`: `ti-bptr`, `ti-sys` 84.
  - `nb-sys-open-wo (path)`: `openat` 257, `O_WRONLY|O_CLOEXEC` 524289, mode 0,
    for `cgroup.procs` and `cgroup.kill` (§2: `cgroup.kill` is `S_IWUSR` alone).
  - `nb-pollfd3-fill (fa fb fc)`: a 24-byte pollfd array, `events` 1 (POLLIN)
    on entries 0 and 1 and 2 (POLLPRI) on entry 2, following `nb-pollfd-fill`
    (`:310`). An fd of `-1` written into an entry makes `poll` skip it.

  Four `sys-row`s, each with a comment naming `E241`: `nb-sys-kill` 62,
  `nb-sys-mkdirat` 258, `nb-sys-rmdir` 84, `nb-sys-open-wo` 257. The commit
  message names the widening, since who may widen the set is
  `syscall-custody/SC4`'s question (`docs/arcs/syscall-custody-arc.md:179`).
- **Build rule:** C4 recipe (`docs/definitions/working-discipline.md:15-50`).
  Predicted first agreement `C2 == C3`: five routines join the native library
  every output carries, and `C1`'s copy is the one the old binary held. `E240`
  measured `C1 == C2` for a rename that kept a label's length. Here the library
  grows, so that measurement does not carry over. The commit records which held.
- **Size:** S. About 40 TAL lines and four manifest rows.

### Step 2: the core, `nb-run-cmd` as its wrapper, and the surface
- **Target:** `sys.chiral`: new `nb-run-bounded` and its helpers;
  `nb-cmd-child` (`:1221`); `nb-run-cmd` (`:1142`); `nb-wait` (`:1301`).
  `lib/runtime/proc.chiral`. `prog/shilpa/turn.chiral:35-36`, `:46`, `:63`.
  `lib/evidence/harness.chiral:12`. `prog/samples/a5_proc_spawn.prog:11`.
  `crossing-wraps.chiral:54` keeps its pair; the extern's arity changes.
- **Change, the core.** `nb-run-bounded (mode payload deadline-ms grace-ms
  capture root)` in order:
  1. `nb-sys-open-ro` on `/proc/self/cgroup`, read, and require the line to
     open `0::`. The own path runs to the newline (`LXCGROUPV2:295-302`).
     Failure is `refused` naming `/proc/self/cgroup` and the errno, or `0` for
     a line without `0::`. Nothing is forked yet.
  2. `pipe2` four times: stdout and stderr with flags 0 when capturing (none
     when not), the exec-error word and the go pipe with `O_CLOEXEC` 524288,
     as `:1173` does. `fork`.
  3. The child, `nb-cmd-child` extended: read one byte from the go pipe. A read
     of 0 bytes is `exit_group` 127 with no exec. Then, when capturing, `dup2`
     stdout onto 1 and stderr onto 2. Close the rest and exec by mode, `execve`
     on the argv packet or `nb-sys-exec-elf` on ELF bytes. An exec failure
     writes the errno to the error pipe and exits 127, as today.
  4. The parent closes its copies of the child's ends. `nb-sys-mkdirat` on
     `<root><own>/chirality-run-<pid>` with mode 493 (0755). `nb-sys-open-wo`
     on its `cgroup.procs`, write the pid in decimal, close. `nb-sys-open-ro`
     on its `cgroup.events` and `nb-sys-open-wo` on its `cgroup.kill`, both
     held. Any failure here closes the go pipe's write end, so the child reads
     no byte and exits 127 unexeced, then reaps it with `nb-sys-wait4`, removes
     the directory if it was made, and returns `refused` naming the file and
     the errno. FD-125 §4 and §5 give the errnos a caller sees: `EACCES`,
     `EROFS`, `ENOENT`, `EAGAIN` at the depth or descendant limit, `EEXIST`
     for a directory a crashed runner left behind, and on `cgroup.procs`
     `EACCES` under the common-ancestor rule or `EBUSY` under the
     no-internal-process rule. None of them falls back to an unconfined run
     (`records/author-calls.md:731`).
  5. Write the go byte, close the go pipe. Read the 8-byte exec-error word as
     `:1192-1196` does. A word means `se-noexec errno` once the loop below has
     run and the reap is done.
  6. One loop. Read `cgroup.events` once before the first `poll` (FD-125 §2:
     a new open reports POLLPRI|POLLERR at once). Each pass computes the
     remaining milliseconds from `nb-sys-clock-gettime` (228,
     `CLOCK_MONOTONIC` 1), or `-1` when unbounded, and calls `nb-sys-poll`
     over the three entries. POLLIN or POLLHUP on stdout or stderr: read up to
     4096 bytes and append to that stream. A read of 0 closes the fd and writes
     `-1` into its entry. POLLPRI or POLLERR on `cgroup.events`: `nb-sys-lseek`
     to 0, read, and parse `populated`. The text read decides the end; a wake alone decides
     nothing (FD-125 §1, §2). The loop ends when `populated` reads 0 and both streams are
     closed. Once every member has exited, every write end is closed and the
     remaining reads cannot block.
  7. The deadline passes with `populated 1`: mark the run timed out. With a
     grace above 0, `nb-sys-kill (pid 15)` and set the deadline to now plus the
     grace. When that passes, or at once when the grace is 0, write `1` to the
     held `cgroup.kill` fd (`LXCGROUPV2:1055-1059`) and continue the loop with
     no deadline. `cgroup.kill` returns once the signals are sent, and the
     members may still be alive then (FD-125 §6), so `populated 0` remains the only exit.
  8. Close the events and kill fds. `nb-sys-wait4` on the pid, which
     `populated 0` says is a zombie, and `nb-sys-rmdir` on the directory (both
     orders are legal, FD-125 §3; this one closes the held fds first, so the
     `ENODEV` state of §3 never reaches the loop). The status word goes into
     `Reap`'s `code` with bit 16 set when the run timed out.

  `nb-run-cmd (pkt deadline-ms grace-ms root)` calls the core with mode argv
  and capture on, and builds `sp-ok (child (reap pid code) out err)` or
  `sp-err` with `se-noexec` or `se-nocgroup`. `nb-wait` decodes `code`: low 7
  bits 0 is `exited ((code >> 8) & 255)`, otherwise `signaled (code & 127)`,
  and bit 16 wraps either in `timed-out`.
- **Change, the surface** (`proc.chiral`): `SpawnErr` gains
  `(se-nocgroup (path Str) (errno I64))` as its fourth arm. `Child` becomes
  `(child (1 reap Reap) (io Bytes) (err Bytes))`. `ExitStatus` gains
  `(timed-out (end ExitStatus))`. `(data Deadline () (dl-ms (ms (refine I64 (>= 0)))) (dl-unbounded))`
  and `(data Grace () (gr-none) (gr-cleans (ms (refine I64 (>= 0)))) (gr-untyped))`,
  with `grace-untyped-ms` 10000 under a comment that cites the design's
  derivation (`docs/arcs/parts/enforcement-N52.md` §5, FD-114 §5).
  `raw-proc-spawn` becomes `(=> Bytes I64 I64 Str SpawnRes)`. `proc-spawn`
  takes the `Deadline` and `Grace` and the root `"/sys/fs/cgroup"`.
  `proc-spawn-in` takes the root as an argument, for the refusal fixture.
  `run-filter` threads them. The stale comments at `:3-7`, `:108-109` and
  `:116` are corrected to name `nb-run-cmd` in `lib/lowering/tal/sys.chiral`.
- **Change, the callers:** `turn.chiral` updates its `Child` copy and extern
  in the same commit, unless `tool-authority/TA2` retired the copy first, and
  `ag-bash` passes `gr-untyped`. `harness.chiral:12` and the sample pass a
  deadline and `gr-untyped`, since `python3` and `/bin/echo` are external.
  Every `(child r out)` pattern (`proc.chiral:142`, `harness.chiral:16`,
  `a5_proc_spawn.prog:14`, `turn.chiral:67`) binds the third field.
- **Build rule:** C4. Predicted first agreement `C2 == C3`, for the reason in
  step 1. The commit records which held.
- **Size:** L. About 260 TAL lines and 60 chirality lines.

### Step 3: `nb-run-elf` as the second wrapper, and the floor
- **Target:** `sys.chiral:441-470`. `lib/evidence/test-floor.chiral:85`,
  `:106-120`, the `ObsR` sites at `:313-322`, `:512-520`, `:810-813` and
  `:821-824`, `MutFail` (`:451-456`) and `mut-fail-show` (`:706-713`).
  `lib/module/resolve.chiral:54` and `:201`. The five fixtures of §2 that
  match `ObsR` (`tools/test/samples/e168_cap_thread.prog`,
  `e168_reject_nocap.prog`, `e168_reject_port_twice.prog`,
  `e170_fixed_digest.prog`, `e170_resolve_observe.prog`).
- **Order against `E208`:** `E208` step 2 lands first, and this step is
  built on its commit. Its edits at `1f997c2` gave
  `Expect` the `ex-has` arm and `observe-exs` its second `ObsR` match
  (`:821-824`), and wrote `gate-judge.chiral`, which imports `runtime/proc` and
  not `module/resolve`. The lines above are read at that commit, and the
  implement re-reads them at its own HEAD if step 2 or 2b has moved them. The two touch different sums, `Expect` there and
  `ObsR`/`MutFail` here, and the only shared site is `observe-exs`, which
  gains `ob-ended` in both of its arms. `E208` step 2b edits only
  `gate-judge.chiral` and does not collide.
- **Change:** `nb-run-elf (elf deadline-ms grace-ms root)` calls the core with
  mode ELF and capture off, so the floor's children keep writing to the floor's
  own fds as today. It returns a `RunEnd` declared in `proc.chiral`:
  `(re-ended (s ExitStatus))` or `(re-refused (e SpawnErr))`. An exec failure
  is now `re-refused (se-noexec errno)`, no longer an exit code.
  `test-floor` imports `runtime/proc`, and `resolve.chiral`'s `nul-byte` is
  renamed `res-nul-byte` at `:54` and `:201`, so the floor's blob holds one
  `nul-byte`, `proc.chiral`'s (§2); the floor's comments at `:39` and `:77`,
  which say it takes `nul-byte` from the resolver, are corrected. The extern becomes
  `(extern run-elf (=> Bytes I64 I64 Str RunEnd))`. `ObsR` gains
  `(ob-ended (e RunEnd) (1 bld Builder))`, one typed arm in the place
  `:99-105` requires; `ob-nobuild` carries no new string. `run-src` passes
  `floor-deadline-ms`, `gr-none` (a tree-built child, design §4 answer 5) and
  `"/sys/fs/cgroup"`, and maps `re-ended (exited c)` to `ob-ok (ob-exit c)`
  and every other end to `ob-ended`. Each `ObsR` site gains the arm. The
  differ reports it as `df-unasked` with the end shown. `mut-run` reads it on
  the base as `mu-unbuilt (mf-base-ended e)` and on the mutant as
  `mu-unbuilt (mf-mutant-ended e)` when it is a refusal. A mutant that was
  signaled or timed out goes to the arm a differing observation takes today,
  since its end differs from the base's exit. `MutFail` gains the two arms, and
  `mut-fail-show` a line for each. Each of the five fixtures gains an
  `ob-ended` arm returning a code of its own, as each existing arm does.
- **`floor-deadline-ms`:** the implement measures the slowest test ELF the
  floor runs at that commit, sets the constant to ten times that, rounded up to
  the second, and records both numbers in the commit. The value is a measured
  input under a stated rule, and it is the floor's own, as design §4 leaves
  each consumer its value. The rule is a margin over a measured run, the form
  FD-100 §3 records for Go (the test's timeout plus a margin) and Bazel (a
  budget sized by label); the factor ten is this SPEC's choice of margin, and
  the commit's two numbers are what a later revisit reads. No number is
  guessed here.
- **Build rule:** C4, first agreement predicted `C2 == C3`.
- **Size:** M. About 30 TAL lines and 50 chirality lines.

### Step 4: the gate, Phase 100, a native judge with a shell front end (its waits are met)
- **Precondition:** a `research` run has pinned the shell standard's clause on
  when a trap action runs during `wait`, as an `FD` row in
  `records/findings.md`, and R5's fixture cites it. Until that row exists, R5
  does not land, and this step does not land without R5. ⚑ *Paid by FD-126 (`records/findings.md:4224`), pinned 2026-10-05: a shell blocked in `wait` runs the trap at once, and R5's verbatim script exited 0 about 0.115 s after SIGTERM with `M` written, under dash and bash.*
- **Target:** `prog/gate-run-bounded.chiral` (new), a raw entry module with entry `gate-run-bounded-main`, no `extern` and no `porttype`, built by `tools/test/judge.sh`'s `judge_build` (`:51-58`) with the promoted binary and run last by `tools/test/run-bounded.sh` (new), the shell front end, which builds inputs and judges nothing; its fixtures under `tools/test/samples/e241/` (new). Every new gate takes this form (`records/author-calls.md:546`, `:547`, `:698`). The templates are `tools/test/linear-record.sh` and `prog/gate-linear-record.chiral`, Phase 45 (`tools/test/run-tests.sh:409`), and the nearest sibling is `E240`'s step 4 (`docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md:226-237`).
  The phase is `run_phase 100 "the bounded run: deadline, grace, stderr apart, four outcomes, one core (E241)" run-bounded.sh`, under the registration witness (`tools/test/run-tests.sh:422-456`). 95 is the lowest number that no file in `docs/`, `records/`, `.planning/` or `tools/` names as a phase at `a142fd80` (59 is `E257`'s; measured 2026-11-08 by grep); the build re-reads and takes the next free number if 95 is claimed by then. It edits only its own line of `run-tests.sh` and commits only that hunk (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:251-256`).
- **Inputs, on stdin as lines:** `cc`; the fixture ELFs, built by the front end with each compiler handed in, the base `$CC` and the mutant compilers of §4, as `linear-record.sh:63-68`'s `fixture` builds; the three children they run (the looping child, the child that ignores SIGTERM, the child that divides by zero), built once by `$CC`. Each fixture is a chirality program that calls `proc-spawn`, `proc-spawn-in` and `wait` directly, R1's second leg and R7 calling `run-elf` from `evidence/test-floor` (`lib/evidence/test-floor.chiral:97`); its paths are baked constants (the `e208-baked` form), and it prints its typed observation as one line. The judge runs each through `gj-run-argv` (`lib/evidence/gate-judge.chiral:168`) under an outer deadline and reads that line. This is `E257`'s fixture form (`E257` SPEC `:443-451`): the judge is built by the promoted binary and carries the promoted bounded run, so no row observes the judge's own runs, and every row is observed inside a fixture the compiler under test builds.
- **Waits on:** nothing open. `E208` is built in full (`docs/elements/ledger.md:479`), and `E257` steps 1 to 3 are built (`13238271`, `155fc89b`): `gj-run-argv` stops HOST through `host-stop` on a host refusal or a cgroup kept on the host's side (`lib/evidence/gate-judge.chiral:168-185`), so a host fault in the judge's own runs stops the phase HOST, and a refusal a fixture asks for (R4) is its printed observation and never stops the judge (`docs/arcs/parts/enforcement-N68.md:460-462`).
- **Change:** §4's rows R1 to R8 and M0 with their mutants. Seven mutants edit `lib/lowering/tal/sys.chiral`, each a compiler built from `prog/compiler.prog` over a scratch `lib/` (`linear-record.sh:90-106`), which carries the mutated native library into every fixture it builds (`E257` SPEC `:427-428`). R6's edits `lib/runtime/proc.chiral`, outside the compiler's closure, so its fixture is resolved over the scratch `lib/` and built by `$CC`.
  ⚑ *Read "a judge on `E208`'s floor" landing "with `E208`'s step 3 or after" (`E208` SPEC `:466`), each mutant "judged under an outer deadline by the unmutated floor", until 2026-11-08: `E208` is built in full, `E257` steps 1 to 3 named a run past its pid and made a host refusal HOST, and a native judge is built by the promoted binary (`tools/test/judge.sh:51-58`) while the compiler under test builds what it observes.*
- **Beside `E257`'s Phase 59,** unbuilt at `a142fd80` (its steps 4 and 5; no `run_phase 59` line): its rows C1 to C5 witness removal on the paths its fixtures place and C6 to C15 the HOST verdict, and none of its nineteen mutants edits the deadline, the grace, stderr, the status decode or the four outcomes. No row here is carried there. R8 shares C1's reading; R8's paths are each outcome's own where C1's is a nested runner's, and R8's mutant drops the end path's removal where C1's MW skips the walk. Seven compiler builds per run, `records/author-calls.md:549`'s expensive tier, beside `E257`'s six.
- **Size:** M. About 250 lines of judge, 100 of front end and 150 of fixtures. ⚑ *Read "about 200 chirality lines and the fixtures" until 2026-11-08.*

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** `tools/test/run-tests.sh` at HEAD, as `gate-check` saves it. No
  phase observes a deadline, stderr, a cgroup or a signal death. Phase 2, the
  test-runner (`run-tests.sh:85-92`), runs every test ELF through `run-elf`
  with no bound. Phase 5, "syscall manifest enforced (E76 chokepoint)"
  (`:146`), holds 40 rows.
- **Expected, steps 1 to 3:** every existing phase stays green at each of the
  three commits, with Phase 5 over 44 rows. Two observations are recorded with
  no claim of a gate: the sample `prog/samples/a5_proc_spawn.prog` still
  exits 42 through the bounded path, and Phase 2's wall time is recorded beside
  `floor-deadline-ms`.
- **Between step 3 and step 4:** the eight rules are **gated-unproven**, on
  the ruling at `records/author-calls.md:549`, which counts an unmutated gate
  as the basic layer and reports it that way. The ledger row stays below
  `built` until step 4 runs its mutants.
- **Named phase, step 4:** Phase 100, "the bounded run: deadline, grace, stderr apart, four outcomes, one core (E241)", `tools/test/run-bounded.sh`, judged by `prog/gate-run-bounded.chiral` (step 4).
  ⚑ *Read "a new phase, 'bounded run (E241, native judge)', added by `run_phase` (`run-tests.sh:125`), running on `E208`'s floor" until 2026-11-08; `run_phase` is at `:132`.*
- **The eight rules and their run mutants.** Each mutant but R6's is a compiler the front end builds over a scratch `lib/` with the named edit, anchored to its def's span and refused unless exactly one line changed (`linear-record.sh:49-57`), handed in as a `mut` line; R6's is a scratch `lib/` its fixture is resolved over. Every fixture is rebuilt by each compiler and run by the judge, built by the promoted binary, under an outer deadline,
  five seconds where a row names none, so a mutant that hangs reads red at the outer `gj-timed-out`, as
  `E208`'s M-T does (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:511-517`).
  Each mutant is killed on its pinned red set (`prog/gate-closure-dispatch.chiral:363-380`, `:401-421`); M0 reads the labels R1 to R8 each handed in once, in order (`prog/gate-linear-record.chiral:248`), and a mutant whose edit was refused or whose compiler did not build fails its own row (`:205-216`).
  ⚑ *Read "a scratch `lib/` with the named edit, built, and judged by the unmutated floor under an outer deadline" until 2026-11-08 (step 4's ⚑).*

  | # | rule | fixture | mutant that must redden it |
  |---|---|---|---|
  | R1 | a child that never exits is timed out, through both wrappers of the one core | a compiled child looping forever, `dl-ms 200`, `gr-none`, run twice by the fixture, once by `proc-spawn` (`nb-run-cmd`) and once by `run-elf` (`nb-run-elf`); both read `timed-out`. One edit inside `nb-run-bounded` reddening both legs is the one-core claim's witness | the deadline check removed from the loop of step 2.6: `nb-rb-tmo` (`sys.chiral:1480-1506`) answers -1 in place of its `nb-rb-fire` call, and both legs hang to the outer deadline |
  | R2 | stderr returns apart | `/bin/sh -c 'printf o; printf e >&2'`; `out` is `o` and `err` is `e` | `nb-cmd-child`'s fd 2 `dup2` taken from the stdout pipe (`sys.chiral:2511-2515`, the stderr slot's offset 24 read as stdout's 8) |
  | R3 | an escaped grandchild dies with the run | `/bin/sh -c` starting `setsid sh -c 'sleep 1; : > M'` in the background and exiting at once, `dl-ms 200`, `gr-none`; the run reads `timed-out`, and 2 s later the marker `M` is absent. The marker is the observation, since a killed grandchild left as a zombie still answers `kill(pid, 0)` (`LXKILL:127-130`) | the `cgroup.kill` write of `nb-rb-killall` (`sys.chiral:1429`) replaced by `nb-sys-kill (pid 9)` on the direct child |
  | R4 | no writable cgroup is a refusal | `proc-spawn-in` with root `/proc`, where `mkdirat` fails; the run reads `sp-err (se-nocgroup path e)` with `path` under `/proc` and the child never execs, so a marker its argv would write is absent. The fixture calls `proc-spawn-in` itself, so the refusal is its observation and never the judge's HOST stop | `nb-rb-cg`'s `mkdirat` failure arm (`sys.chiral:1860`) routed to the go byte: fork, exec and reap with no cgroup |
  | R5 | the grace is honoured for a cleaning child | `/bin/sh -c 'trap "sleep 0.1; : > M; exit 0" TERM; sleep 5 & wait'` under `gr-cleans 2000`, `dl-ms 200`; `M` exists after the run. The shell waits in `wait` because POSIX runs a trap only once a foreground command ends, and `wait` is interrupted by a trapped signal. That clause is pinned by FD-126 (`records/findings.md:4224`). The run reads `timed-out`: the backgrounded `sleep 5` outlives the trap's `exit 0` until `cgroup.kill` at the grace's end (FD-126 §4) | the grace skipped: `nb-rb-fire` (`sys.chiral:1452`) writes `cgroup.kill` at the deadline whatever the grace |
  | R6 | `gr-none` waits no grace | a compiled child that calls `(signal 15 1)` and loops, `gr-none`, `dl-ms 200`; the run returns within 1.2 s, the judge's outer deadline on the fixture. A child left at `SIG_DFL` would die at the mutant's SIGTERM and let the mutant survive | `gr-none` mapped to 10000 in `grace->ms` (`lib/runtime/proc.chiral:125`), the scratch-`lib/` tier: the 10 s grace ends at the outer `gj-timed-out` |
  | R7 | a signal death no longer reads 0 | a compiled child that divides by zero, trapping on `ud2` (`docs/elements/catalog.md:130`), through `run-elf`; it reads `re-ended (signaled 4)` | `nb-wait-end`'s decode (`sys.chiral:2864-2888`) restored to byte 1 of the status, one edit since both wrappers decode through `nb-wait` (`:2890-2894`; `nb-run-elf` at `:488-497`). ⚑ *Read "`nb-wait`'s decode, and `nb-run-elf`'s" until 2026-11-08* |
  | R8 | the cgroup is removed on each outcome's path | each fixture of R1 to R7, after its own runs end, reads `nr_descendants` from the `cgroup.stat` of its own run cgroup (the directory `/proc/self/cgroup` names, which the judge's `gj-run-argv` made) and prints it; want 0, each run's end read with no `cgroup-kept`. `E257`'s C1 reading (`E257` SPEC `:455`, `:576`): a run is named `chirality-run-p<pid>-i<ino>` since `E257` step 2, and no path is derived from the `Reap` | the end path's removal dropped: `nb-rb-parent`'s `(ti-call 92 "nb-cg-remove" …)` (`sys.chiral:2705`) replaced by `(ti-const 92 0)`, so the run reads clean and its directory stays. ⚑ *Read "an `openat` on each run's `<root><own>/chirality-run-<pid>` answers `ENOENT`, the pid taken from the `Reap`", mutant "the `nb-sys-rmdir` call removed", until 2026-11-08: `E257` named the run past its pid and moved removal into `nb-cg-remove` (`sys.chiral:2291-2310`), whose first call is the `rmdir`* |

  R3 and R8 also check `dl-unbounded` once: the R3 fixture under
  `dl-unbounded` returns `exited 0` after about 1 s with `M` present, which is
  the "waits on every descendant" clause of design §4 answer 6.
- **Host precondition:** before any row the judge runs a probe fixture, built by the base compiler, that spawns `/bin/true` by `proc-spawn` and prints its end; a refusal or a kept cgroup there stops the judge HOST through `host-stop` with the probe's line, exit 99 and the reserved line last (`lib/evidence/host-stop.chiral:18-20`), which `run_phase` and the suite's verdict read as a host phase, never green (`E257` SPEC `:477-489`, the probe form).
  A fixture's refusal after the probe passed reads red, since only a change of host between the two separates them. The judge's own runs need no probe: `gj-run-argv` stops HOST on them already (step 4).
  It does not skip, since `records/author-calls.md:731` makes a host without the hierarchy a refusal and not a pass, and `E257` gives that refusal its own verdict.
  ⚑ *Read "on a host where it fails the phase prints the refusal with its errno and stops red" until 2026-11-08: `E257` step 1 made a host cause HOST, a third ending that is never green (`docs/arcs/parts/enforcement-N68.md:487`, row 8).*
  No mutant compiler rebuilds the probe, since only the base's run reads the host.
- **Done when:** Phase 100 prints nine green rows, R1 to R8 and M0, and eight mutants each killed on its pinned red set, every earlier phase stays green,
  the suite's last line reads `gate PASSED` with 0 host phases, and Phase 5 counts 50 rows (`lib/lowering/tal/target-linux.manifest:22-71`; `E257` widened it from 44).
  ⚑ *Read "eight green rules and eight reddened mutants on `E208`'s floor" and "Phase 5 counts 44 rows" until 2026-11-08.*

## 5. Residue and links

- **Deliberately unbuilt:**
  - the deadline values `gj-run` and `CC6` pass, each owned by its consumer:
    `E208` step 3 and `concurrency/CC6`;
  - `nb-spawn-in-pty` (`sys.chiral:694`), unbounded, and containment carried by
    the type system, both `tool-authority/TA17`'s
    (`docs/arcs/tool-authority-arc.md:221`);
  - who may widen the syscall registry, `syscall-custody/SC4`
    (`docs/arcs/syscall-custody-arc.md:179`);
  - `concurrency/CC2`'s child-arm check, which now meets a child that reads a
    pipe and `dup2`s fd 2 before exec (`docs/arcs/concurrency-arc.md:148`);
  - `CC6`'s drain-order law restated over the `poll` loop, the revisit
    `records/author-calls.md:703` owes;
  - a `g-cleans` inhabitant among compiled programs, which waits on a
    `nb-signal` that installs a real handler; the row that adds one owes the
    design's §4 answer 5 a revisit;
  - the cgroup a runner leaves when it is killed between `mkdirat` and
    `rmdir`. It is reported as a refusal and not swept: a later run whose pid
    is the dead runner's child's, reused, meets `EEXIST` and reads
    `se-nocgroup`. No roster row owns a sweep and this SPEC schedules none. It
    is a gap, so the commit of step 2 adds a `GAP-` row to
    `records/lenses/gaps.md` naming it, with `owner: none` (the lens's form for
    something wanted that nothing schedules).
- **Follow-on:** `E208` step 3 consumes the four outcomes as `gj-ran`,
  `gj-signaled`, `gj-timed-out` and `gj-spawn-err`
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:56-62`);
  this SPEC's `timed-out (end ExitStatus)` gives `gj-run` the direct child's
  end, which its sum drops, so nothing it reads is lost. `concurrency/CC6`.
- **Prior art:** FD-100, FD-114 §2, §3, §5, FD-125 §1 to §6, each cited at the
  step it binds in §3. A shell's trap timing (R5) is still unpinned; pinning it
  is step 4's precondition (§3).
- **Related:** [[arcs/parts/enforcement-N52]], [[arcs/enforcement-arc]],
  [[decisions/decision-child-run-deadline]], [[records/findings]],
  [[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
  [[arcs/concurrency-arc]], [[arcs/tool-authority-arc]],
  [[arcs/syscall-custody-arc]], [[working-discipline]].
