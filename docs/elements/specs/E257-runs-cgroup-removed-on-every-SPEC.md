---
element: E257
slug: runs-cgroup-removed-on-every
title: "**A run's cgroup removed on every path, and a host refusal its own verdict**"
design: arcs/parts/enforcement-N68.md
status: audited
updated: 2026-11-06
---

# E257 SPEC: **A run's cgroup removed on every path, and a host refusal its own verdict**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N68.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read against the tree at `94dfd797`, whose `bin/chirality-bin` is 1,606,008 B,
sha256 `b486836bfd8fd375…`, promoted at `bf94d69a`. No file this SPEC cites under
`lib/lowering/tal`, `lib/runtime`, `lib/evidence`, `prog/shilpa`, `tools/test/run-tests.sh`,
`tools/test/mutant.sh`, `tools/test/judge.sh` or `tools/test/samples/e208_floor_judge.chiral`
changed between the audit's `9f382575` and this head (`git diff --stat 9f382575 94dfd797`
over them is empty). The working tree holds another lane's uncommitted edits to
`tools/test/run-tests.sh` (`:401`, Phase 46) and to nine closure files under `lib/`
(`git status`), which bear on §3's ordering and touch no line cited here.
Rechecked by the SPEC audit at `ccf532e5`: `E39` step 2 is committed and promoted at
`9bb5f96c`, so the promoted `bin/chirality-bin` is 1,626,488 B, sha256
`e31c60faa63e107d…`, and its closure edits are no longer uncommitted. No file cited
above changed between `94dfd797` and `ccf532e5` except `run-tests.sh`, which gained
Phase 58 at `:404`; the verdict is still `:465-470` at that head. The working tree holds
one other lane's uncommitted line, Phase 46 at `:401`. Re-audited for EN-71's parts at
`b2386127`: the same diff from `ccf532e5` over the files above, `prog/samples/a5_proc_spawn.prog`
and `prog/gate-pin.chiral` is empty, and the one uncommitted line is still Phase 46 at `:401`.

FD-148 (`records/findings.md:4959`) pins the design's sources at the measured kernel
and qualifies four claims. This SPEC settles all four: the kernel citations move to
6.12.109 (§2, row K1), concurrent removal's answers are classed (§2, row K2), guard (c)
is stated as this tree's own (§2, row K3), and the name is decided (§2, row N1). The
name decision departs from the design's 2B, so a `revisit` of the design is owed
before step 2 is built (§5).

## 1. Deliverable

- **After this runs:** a bounded run's cgroup subtree is removed by the surviving
  runner on the end path and the refusal path, leaf first after `populated 0`, bounded
  by its descendant count, kept to its own mount and checked; a run is named
  `chirality-run-p<pid>-i<id>` with `<id>` the child's pidfd inode, which no other
  process of this boot shares in any pid or time namespace; a removal that fails after
  the child ran ends as `cgroup-kept`, a typed arm of `ExitStatus` carrying its side,
  the run's own (`ck-run`), which `gj-run-argv` returns as a failing arm and `run-src`
  as `ob-ended`, or the host's (`ck-host`); and the shared run
  primitives (`gj-run-argv`, `run-src`) stop their process on a host cause with exit 99
  and one reserved line, which the suite, Phase 2 and the mutant matrix read as HOST,
  a third ending that is never green.
- **Chosen shape:** design §5, 1A, 2B and 3B in one element
  (`docs/arcs/parts/enforcement-N68.md` §5 rows 1, 3, 4, 5). 1A and 3B are carried as
  chosen. 2B's aim, a name a later run cannot meet, is carried with the pidfd inode
  in place of the `CLOCK_MONOTONIC` reading, the means the design itself names as
  systemd-run's (design §4 2B, SDRUN:1594). §2 row N1 gives the reason and §5 the
  revisit it owes.
- **Non-goals:** a sweep of stale `chirality-run-*` directories (design §4 1B,
  rejected); the runner's own death mid-run (`tool-authority/TA17`, design §5 row 6);
  the stale directories already on the host (design §5 row 7, left alone); `E241`'s
  unbuilt step 4 (design §5 row 8, its own revisit); a pidfd held past naming, for
  waiting or kill-on-close (`TA17`'s question, `docs/arcs/tool-authority-arc.md:221`).

## 2. What the code forces

### The kernel and the sources, at the measured 6.12.109

| # | the design said | the pin says | verdict |
|---|---|---|---|
| K1 | rmdir is EBUSY on a userspace-visible task or an online child, LXCGROUPC:6316 | the measured kernel tests `populated` first, LXCG612109:6038 "if (cgroup_is_populated(cgrp))", then an online child, LXCG612109:6046 "if (css_has_online_children(&cgrp->self))", with dying children ignored, LXCG612109:6043-6044; the name is free once that stage passes, LXCG612109:6020; `cgroup.kill` walks live descendants, LXCG612109:4094 | constrains: every kernel citation in step 2's comments is to LXCG612109. The walk already runs only after `populated 0`, which is the kernel's own precondition for the first rmdir |
| K2 | ENOENT counts as removed (CGRUTILS:236) | a directory another remover is taking down answers ENODEV, KFSDIR612109:1261-1262, or 0, LXCG612109:6102-6104, besides ENOENT | constrains: 0, ENOENT (2) and ENODEV (19) from a removal all count as removed, at a leaf and at the run directory alike. 0 needs no class, since a concurrent remover's 0 and this runner's are the same answer. ENOENT and ENODEV both say the name is gone or going, and a dying child no longer blocks its parent (LXCG612109:6043-6044), so the next pass proceeds. Every other errno is HOST. §4 gates ENOENT (C4); ENODEV needs a kernel race no fixture can place, so its arm is stated in §5 as ungated |
| K3 | guard (c), `openat2` under `RESOLVE_NO_XDEV`, with systemd's access walk as precedent | neither runtime's removal walk tests for a mount: CGRUTILS:279 descends on `info.IsDir()` alone and the trim passes only SDCGSETUP:90 "RECURSE_DIR_ENSURE_TYPE,"; SDCGSETUP:309 is a different walk | agrees, stated as this tree's own extension: the removal walk stays on its mount because a privileged contained process can leave one inside the subtree (design probes 7, 8), and no published removal walk is the precedent for that guard |
| K4 | `getdents64` record name at byte 19, a child cgroup always `DT_DIR` | GETDENTS2:170-174, KFSDIR612109:1864; end of listing GETDENTS2:180 | agrees |

### The live files

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| N1 the name, `nb-rb-cg`, `lib/lowering/tal/sys.chiral:1664-1685` | `chirality-run-<pid>-<ns>`, one `clock_gettime` | the name is built from the 15 bytes `/chirality-run-` and `nb-i64s pid` (`:1671-1683`) after the fork, while the child blocks on the go pipe (`nb-cmd-child`, `:1770-1785`), so the child is alive and unreaped when the name is made | constrains, and changes the means; see **The name** below |
| guard (c) at the run directory itself, the end path `:1982` | `openat2` for "every directory below the run's own" | `RESOLVE_NO_XDEV` refuses an absolute path from `AT_FDCWD`, since `/sys/fs/cgroup` is a mount (probe P2: EXDEV). A mount placed on the run directory itself is entered by any open of its path | constrains: the walk opens the runner's own cgroup directory by path and the run directory with `openat2(parent fd, leaf, RESOLVE_NO_XDEV)`. `nb-rb-cg`'s ok result gains the parent path and the leaf name beside the full path (`:1756` builds `[0][dir]` today), and `nb-rb-parent`'s `tcase` at `:1946` binds three fields. The refusal path removes too (`:2015`), and its arm carries only `[1][path][errno][dir][made]` (five sites, `:1691`, `:1708`, `:1716`, `:1733`, `:1751`, bound at `:1995`), so every refusal gains the same two fields and `:1995` binds six |
| the leaf's removal | "rmdir that leaf" | `nb-sys-rmdir` takes a path (`:631-640`). A path re-resolves every component at removal time, so a mount placed between the `openat2` check and the `rmdir` is crossed, which is guard (c)'s case | constrains: a leaf is removed by `unlinkat(parent fd, name, AT_REMOVEDIR)`, nr 263 (LXSYSTBL64:275), relative to the fd `openat2` returned, the form systemd's trim uses (SDCGSETUP:70). A third crossing for the walk. The common path keeps one `rmdir(path)` and walks only on EBUSY |
| `..` in a listing | the scan skips `.` and `..` | `openat2(fd, "..", RESOLVE_NO_XDEV)` succeeds (probe P2) | constrains: the name test is load-bearing; a scan that took `..` would walk out of the subtree on the same mount |
| guard (a) and (b), fresh `cgroup.events` and `cgroup.stat` | read by path | the walk holds the run directory's fd | constrains: both are opened with `openat2(run fd, "cgroup.events" / "cgroup.stat", O_RDONLY|O_CLOEXEC, RESOLVE_NO_XDEV)`, the same crossing with a flags argument. `cgroup.stat`'s first line is `nr_descendants N` on this kernel (probe P2), and no decimal reader exists among the TAL helpers (`lib/lowering/tal/bytes.chiral` holds `nb-i64s` at `:294`, the other direction), so step 2 adds `nb-dec-at` |
| the state cell, `:1280-1288` | "a loop of tail calls with no stack, the form `nb-rb-loop` takes" | the run's 96-byte cell has 80 and 88 free; the walk needs a parent fd, a current fd, the run fd, the own-dir fd, a pass count and a bound; `nb-ev-pop` reads a short read as 0 and ends the loop on it (`:1309-1313`), and its two callers (`:1459`, `:1966`) hold the cell | constrains: the walk keeps its own 48-byte cell. Offset 80 becomes the run's unread mark, 1 when `nb-ev-pop` met a short read, since the design's host side for a live member after the end rests on it (design §4 1A) |
| the mark on the end, `nb-rb-parent` `:1973-1998`, `nb-wait` `:2136-2156` | "`nb-wait` decodes the removal mark; `proc.chiral` gains the end's arm" | the status word is `wait-status + 65536·timed-out` (`:1985-1989`), decoded in `nb-wait`; `ExitStatus` has three arms (`lib/runtime/proc.chiral:53-56`) | agrees, with the encoding fixed here: the word gains `131072·k`, `k` 0 when removed; the host's side, design §4 1A, `k` 1 to 4095 the errno and 4096 for guard (a)'s `populated` other than 0 after a short read of the end path's own; the run's side `8192 + j`, `j` 1 to 4095 the errno, 4096 for `populated` other than 0 after the end path read 0, 4097 for the pass bound. `nb-wait` builds a typed arm from `k` (step 2), so no magic number crosses the membrane (`lib/evidence/test-floor.chiral:107-109` states that rule for `ObsR`). ⚑ *Read one band, every `k` the host's, until 2026-11-06; the design's two sides replace it (`docs/arcs/parts/enforcement-N68.md` §4 1A)* |
| the refusal path, `:2013-2020` | "both rmdir sites call it and check it" | the refusal returns `se-nocgroup` (tag 3) with the first cause; `SpawnErr` has four arms (`proc.chiral:28-32`) | constrains: a removal that fails on the refusal path has a second cause and a directory left. `SpawnErr` gains a fifth arm, `se-cgroup-kept`, carrying both, so the result is read and the first cause is kept. The child never ran there, so a `k` on either side reads host (design §4 1A, the refusal path) |
| `ExitStatus` and `SpawnErr` case sites | "`gate-judge`, `test-floor`, `prog/shilpa/turn.chiral`'s copy, the samples" | `grep -rn '(timed-out'` finds `proc.chiral:219`, `test-floor.chiral:148`, `:158`, `:577`, `gate-judge.chiral:167`, `prog/samples/a5_proc_spawn.prog:24`, `prog/shilpa/turn.chiral:78`; `turn.chiral` holds its own copies of `SpawnErr` (`:27-31`) and `ExitStatus` (`:43-46`) over the same externs (`:52-53`); `SpawnErr` is rendered at `gate-judge.chiral:170-176` and `test-floor.chiral:160-166` | agrees: every site gains the arm in the commit that adds it |
| the stop, `gj-run-argv` `lib/evidence/gate-judge.chiral:157-167`, `run-src` `test-floor.chiral:138-149` | "print one reserved line ... and exit with one reserved code" at two sites | both import `runtime/proc` (`gate-judge.chiral:32`, `test-floor.chiral:52`); `exit` is `(extern exit (-> (0 A (type 0)) (=> I64 A)))` (`lib/ports/process.port:13`), polymorphic, reached through `ports/ports` (`lib/ports/ports.chiral:40`); `test-floor` imports neither `gate-judge` nor `ports/ports` | constrains: the reserved line, the code and the cause renderings get one owner, a new module `lib/evidence/host-stop.chiral`, imported by both. Two copies of the text would drift |
| the judge-running entry | "at an entry of its own beside `gj-run-argv`" | the only judge that runs judges is the floor's fixture, `tools/test/samples/e208_floor_judge.chiral`, at `e208-mut-row` (`:464-483`), `e208-gp` (`:484-496`) and `e208-mt` (`:507-516`); `e208-mut-row` and `e208-mt` call `gj-run` (`:469`, `:513`), and `e208-gp` reaches it through `e208-path-run` (`:126-130`), which `e208-f12` and the probe rows share (`:134`, `:143`, `:155`, `:214`) | agrees: `gj-run-judge` is added beside `gj-run` and those three switch to it, `e208-gp` by calling it directly, so `e208-path-run` and its program-under-test callers keep `gj-run` |
| `run_phase`, `tools/test/run-tests.sh:124-142` | `run_phase` and the last line read HOST | Phase 2 runs the test-runner inline (`:104-112`) and counts any non-zero exit as a failure, and the test-runner reaches `run-src` through `test-floor`; its output is not logged | constrains: Phase 2's block reads HOST too, or `run-src`'s stop reads red there. Its output goes through `tee` to a log |
| a native judge over the suite's reading | the gate shows "the suite reads HOST" | `run_phase` and the verdict at `:465-470` are inline in `run-tests.sh`, which no judge can call | constrains: the reading of `(code, log)` moves into `host_stopped` and the final verdict into `suite_verdict`, both in `tools/test/judge.sh`, which every front end sources (`judge.sh:1-40`) and which is in the registration seed (`prog/gate-registration.chiral:850-853`). The judge then runs them over fixtures, and `run-tests.sh`'s own edit shrinks to call sites. A new `tools/test/*.sh` library would be refused by the registration witness (`docs/elements/specs/E39-effect-row-SPEC.md:88`) |
| `mutant_red`, `tools/test/mutant.sh:167-172` | reads HOST and reports the cell void | output goes to `/dev/null`; the matrix marks a mutant survived unless a cell is `RED` (`:314-320`) | constrains: `mutant_red` writes a log, prints `VOID` on a host stop, and the matrix reports a mutant with a `VOID` cell and no `RED` cell as void, without the survived flag |
| the mount row of design §6 step 3 | "run only where the host lets the fixture mount and otherwise reported not run" | a row reported not run inside a green phase is the outcome `records/author-calls.md:731` refuses | constrains: a refused mount stops the judge HOST, the 3B reading the design chose for every other host cause |

### The name

FD-148's bearing (d) left the choice to this run. The two candidates:

| | `<pid>-<CLOCK_MONOTONIC ns>` (design 2B) | `p<pid>-i<pidfd inode>` |
|---|---|---|
| holds | within one pid namespace and one time namespace, from two premises, reuse only after a reap and a clock finer than reap plus fork (design §4 2B), neither pinned (FD-148 §7) | in every pid and time namespace of one boot, from one kernel counter: LXPIDC612109:71 "static u64 pidfs_ino = RESERVED_PIDS;", incremented once per `struct pid` at LXPIDC612109:280 "pid->ino = ++pidfs_ino;", and the pidfd's inode number is that counter on 64-bit, LXPIDFS612109:270, :363 |
| across a namespace | a meeting is refused, EEXIST, so the run reads HOST | no meeting; cgroupfs does not outlive the boot that numbered it |
| cost | one `clock_gettime`, registered | `pidfd_open` 434, `fstat` 5 and `fstatfs` 138 (LXSYSTBL64:361, :17, :150), three rows, about 30 TAL lines |
| race | none | none: the child is unreaped while it waits on the go pipe, and `pidfd_open` after `fork` refers to it while SIGCHLD is not `SIG_IGN` and nothing else reaps it (LXPIDFDOPEN:143-147, FD-114 at `records/findings.md:4023`); `nb-rb-parent`'s own `wait4` (`:1981`) already requires the same |

**Choice: the pidfd inode.** A name that cannot collide anywhere on this boot beats one
that cannot collide within one namespace pair, and PRINCIPLES §4 (`PRINCIPLES.md:124-133`) puts the property in
the runtime at the cost of three crossings. The pid stays in the name for a reader,
as systemd-run keeps it (SDRUN:1615); the id carries uniqueness.

**Probe P1, a measurement, not a pin**
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e257-spec/probe/pidfd.py`,
raw syscalls through `ctypes`, no cgroup made). On 6.12.109, `LONG_BIT` 64: `fstat` on a
pidfd returns 0 with `st_ino` at byte 8 of the 144-byte `struct stat`; four children of
one parent read 263439 to 263442, one apart; under `unshare -p -f`, two runners' children
with pid 2 read 263445 and 263588, and a third under `unshare -T --monotonic=-3600` read
263814; `fstatfs` on every pidfd returned `f_type` `0x50494446`. FD-148 §7's open
question, whether `fstat` reports `i_ino` as `st_ino`, is answered yes on this kernel.

**What the code forces on the choice.** Before pidfs, a pidfd is an anonymous inode
and every pidfd shares one inode (LXPIDFSADD:23, FD-150 at `records/findings.md:5005`).
The name would then degrade to the pid alone and meet PRB-126 again, read as HOST.
`nb-rb-cg` therefore checks `fstatfs(pidfd).f_type == 0x50494446` and refuses the run
as `se-nocgroup` on a mismatch with EOPNOTSUPP (95), the answer systemd gives a pidfd
off pidfs (SDPIDFDUTIL:316-317), so a kernel without the counter reads HOST on every
run, deterministically. The constant is `PID_FS_MAGIC`, LXMAGIC612109:105, and pidfs
with its 64-bit counter is in every release from 6.9 (LXPIDFSADD:15, :432), so on
x86-64 the `f_type` check alone implies the counter (FD-150 bearing (a)).

**Probe P3, the audit's**
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e257-audit/probe/rewind.py`,
one cgroup `e257aud-1` with `a` and `b`, removed, none left): a directory fd read by
`getdents64` to its end, then `unlinkat(R, "a")`, lists nothing on a second read; after
`lseek(R, 0, SEEK_SET)` it lists `b`. A directory fd keeps its read offset, so every
pass of the walk rewinds the run fd (step 2.4).

**Probe P4, the re-audit's, for EN-71's EACCES**
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e257-audit2/probe/eacces.py`,
one cgroup `e257aud2-1` owned by uid 65534, removed, none left): a process of that uid,
standing for both the program and a runner of its uid, made `run/c` and set `run` to
mode 0. The first `rmdir` of the run path answered EBUSY, the open of the own directory
succeeded, and `openat2(own fd, "run")` answered EACCES. At mode 0555,
`unlinkat(run fd, "c")` answered EACCES, and with `run/cgroup.events` at mode 0 its
`openat2` answered EACCES. With `c` gone and `run` at mode 0, `unlinkat(own fd, "run")`
answered 0. A mode the program sets inside its run reaches only the calls step 2.4
places on the run's side. The first `rmdir`'s EBUSY comes after the kernel has checked
write and search on the own directory, so an EACCES from the run directory's `openat2`
is the run directory's own mode.

**Probe P2**
(`.../scratchpad/e257-spec/probe/walk.py`, one cgroup `e257spec-1` with `a/b`, removed,
final listing empty): `O_DIRECTORY|O_CLOEXEC` is 589824; `openat2(AT_FDCWD,
"/sys/fs/cgroup/e257spec-1")` under `RESOLVE_NO_XDEV` is EXDEV; relative to the
directory's fd, `"a"`, `"cgroup.stat"` and `".."` open; `unlinkat(R, "a")` with `b`
present is EBUSY; `unlinkat(a, "b")` is 0, again ENOENT; then `unlinkat(R, "a")` is 0;
on the stale fd of the removed `a`, `openat2`, `getdents64` and `unlinkat` answer ENOENT.
`cgroup.stat` read `nr_descendants 2` then `nr_subsys_cpuset 0`.

- **Constraints carried into §3:** three crossings beyond the design's two (`unlinkat`,
  `fstat`, `fstatfs`) and one renamed in purpose (`pidfd_open` for `clock_gettime`):
  217, 437, 263, 434, 5, 138, so the manifest goes from 44 rows
  (`lib/lowering/tal/target-linux.manifest:22-65`) to 50; both arms of `nb-rb-cg`'s
  result gain two fields; the walk's own cell; `nb-dec-at`; `CgFault` and `CgKept`, the side a
  constructor, an `ExitStatus` arm, a `SpawnErr` arm and a `GjRunR` arm; the run's unread
  mark at offset 80; `lib/evidence/host-stop.chiral`; `gj-run-judge`; `host_stopped` and
  `suite_verdict` in `judge.sh`; Phase 2's log. The host stop lands before the core
  (step 1 before step 2), so the core's new arms meet a stop that exists.
- **Ordering with the other builds.** `judge_build` and the compiler's blob both read
  the working tree (`tools/test/judge.sh:34-37`, `docs/definitions/working-discipline.md:23-31`).
  Every E257 step runs while no other lane builds or gates in the tree. Step 2 edits
  the compiler's closure (`sys.chiral`, the manifest), which `E39`'s build does not
  touch, and `E39`'s build edits closure files E257 does not touch (`lib/typing`,
  `lib/surface`, `lib/lowering/upper`, `lib/module`). Their files are disjoint and
  their builds are not: step 2's blob carries whatever closure edits stand in `lib/`,
  so step 2 starts only after `E39`'s closure edits are committed and promoted, and
  no `E39` generation starts while step 2's stand uncommitted. Either may go first.
  Each promotion moves every root's bytes, and whichever lands second re-pins the
  byte-identity pins the first moved (step 3). Step 1 is outside the compiler's
  closure and still reads `lib/` through the working tree: every judge it rebuilds
  and Phase 2's test-runner, whose `test-floor` imports `lowering/compile-all`
  (`lib/evidence/test-floor.chiral:38`), so step 1 is tested only on a tree that
  holds no other lane's uncommitted `lib/` edits. `E39`'s steps 3 to 5 remain at
  `ccf532e5` and edit `lib/typing` and `lib/surface` again.
- **Refusals:** none. The pidfd name changes 2B's means and keeps its aim and its
  refusal on EEXIST; the revisit it owes is in §5.

**Prior art.** Leaf-first removal: runc (CGRUTILS:252-253, :236) and systemd's trim
(SDCGSETUP:68-71). Fd-relative removal: SDCGSETUP:70. A walk kept to one mount:
SDCGSETUP:309, a different walk, so guard (c) has no published removal precedent
(K3). Naming by pid plus a kernel id: SDRUN:1594, :1615. A third verdict: Automake's
hard error (AUTOMAKE:9735, :9777) and TAP's bail out (TAP14:615-616), surveyed in FD-32
(`records/findings.md:505`). All pinned through FD-148 (`records/findings.md:4959`).
pidfs's magic, its history and systemd's refusal off it are pinned through FD-150
(`records/findings.md:5005`).

## 3. Change plan (ordered, commit-sized)

### Step 1: the host stop, at the shared run primitives and their readers

- **Target:** new `lib/evidence/host-stop.chiral`; `lib/evidence/gate-judge.chiral`
  at `gj-run-argv` (`:157-167`), beside it `gj-run-judge`; `lib/evidence/test-floor.chiral`
  at `run-src` (`:138-149`); `tools/test/samples/e208_floor_judge.chiral` at
  `e208-mut-row`, `e208-gp`, `e208-mt`; `tools/test/judge.sh`; `tools/test/run-tests.sh`
  at Phase 2 (`:104-112`), `run_phase` (`:124-142`) and the verdict (`:465-470`);
  `tools/test/mutant.sh` at `mutant_red` (`:167-172`), the matrix (`:314-320`) and the
  control (`:336-340`).
- **Change:**
  - `host-stop.chiral` imports `prelude/prelude`, `prelude/string`, `ports/ports` and
    `runtime/proc`. It holds `host-code` 99, `host-prefix` `"HOST: not run for a host reason: "`,
    `host-spawn-cause (-> SpawnErr (Maybe Str))`, `some` for `se-nocgroup` and `se-nomem`
    (and `se-cgroup-kept` from step 2), `none` for `se-noexec` and `se-badargv`, which
    are the judge's own fixture faults; `host-stop (-> (0 A (type 0)) (=> Str A))`, the
    type of `exit` itself (`lib/ports/process.port:13`), which `put`s the prefix, the
    cause and a newline and calls `(exit A host-code)`, each call site naming its result
    type as `halt`'s do (`lib/lowering/mach/asm-reloc.chiral:81`, `(halt I64 …)`); no def
    in the tree has an erased type binder before a `=>` yet, so the build is its first
    measurement; and `host-stopped? (-> I64 Bytes Bool)`, true when the exit is 99 and
    the last non-empty line of the bytes starts with the prefix.
  - `gj-run-argv`: on `sp-err e` with `host-spawn-cause e` `some`, `(host-stop GjRunR …)`.
    Otherwise as today.
  - `gj-run-judge (=> Str Deadline Grace GjRunR)`: `gj-run`, then on `gj-ran x o e`
    with `host-stopped?` over the code in `x` (`ob-exit`) and the bytes in `o`
    (`ob-stdout`), `host-stop` with the child's line after the prefix. It is called
    only where the program run is a judge.
  - `run-src`: on `re-refused e` with `host-spawn-cause e` `some`, `host-stop` at
    `ObsR`, after taking `bld` apart by `case` as `oracle-drop` does
    (`lib/evidence/test-floor.chiral:267-268`): `bld` is a q1 binder, and an arm that
    drops one is refused (`load: linear binder usage mismatch`, `:60-61`).
  - `e208_floor_judge.chiral`: the three entries above call `gj-run-judge`, `e208-gp`
    directly in place of `e208-path-run`; `e208-path-run`, `e208-f12` and the probe
    rows keep `gj-run`, since a probe is a program under test.
  - `judge.sh`: `host_stopped <rc> <log>` returns 0 when `rc` is 99 and the log's last
    non-empty line starts with the prefix; `suite_verdict <fail> <host>` prints
    `chirality test: gate FAILED (...)` when `fail` > 0, then
    `chirality test: gate NOT RUN for a host reason (<host> phase(s))` when `host` > 0,
    `chirality test: gate PASSED` only when both are 0, and returns 1 when `fail` > 0,
    else 99 when `host` > 0, else 0. The `not-a-phase:` reason in its header gains
    "and reads a host stop".
  - `run-tests.sh`: sources `judge.sh`; `host=0` beside `fail`; `run_phase` calls
    `host_stopped "$rc" "$log"` first and on 0 adds 1 to `host`, no tally and no
    failure; Phase 2 runs the test-runner through `tee "$T/p2.log"` with `PIPESTATUS`
    and reads it the same way; the verdict at `:465-470` becomes `suite_verdict "$fail" "$host"`
    as the last command.
  - `mutant.sh`: sources `judge.sh` when `host_stopped` is undefined; `mutant_red`
    writes its leg's output to a log under `$MUT_WORK` and prints `VOID` when
    `host_stopped` reads it, `RED` on any other non-zero exit, `green` on 0. The
    matrix sets `survived` only when no cell is `RED` and none is `VOID`, and prints
    `VOID -- a host stop; this mutant measured nothing there` for a mutant with a
    `VOID` cell and no `RED` one. The control aborts on `VOID` with a line naming the host.
- **Holding `run-tests.sh`:** `E39`'s build and `E256`'s follow-ons hold it between
  steps, and another lane's uncommitted Phase 46 line stands at `:401`. This step
  edits only its own lines (the `source`, `host=0`, `run_phase`'s body, Phase 2's
  block, the verdict), after the holder releases the file, and commits only its own
  hunks: a patch of them applied with `git apply --cached`, checked by
  `git diff --cached tools/test/run-tests.sh` showing no other lane's line.
- **Build rule:** `lib/evidence/` and `tools/test/` are outside the compiler's
  closure (`prog/compiler.prog:13` imports `lowering/compile-all`, which imports
  neither), so no generation is owed. Every judge is rebuilt by its phase through
  `judge_build`.
- **Size:** about 70 chirality lines, 40 shell lines. M.

### Step 2: the core, in `sys.chiral` and the sums it produces

- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/target-linux.manifest`,
  `lib/runtime/proc.chiral`, and every case site of §2 (`gate-judge.chiral`,
  `test-floor.chiral`, `lib/evidence/host-stop.chiral`, `prog/shilpa/turn.chiral`,
  `prog/samples/a5_proc_spawn.prog`).
- **Change:**
  1. Six crossings, each a `nb-sys-*` def and a `sys-row` with its LXSYSTBL64 line in
     the comment, the `E241` step 1 form (`target-linux.manifest:62-65`):
     `nb-sys-getdents64 (fd cell) -> n | -errno` 217, filling a caller's 4096-byte
     cell (the `nb-sys-clock-gettime` form, `sys.chiral:223-230`);
     `nb-sys-openat2 (dirfd path flags) -> fd | -errno` 437, `struct open_how`
     `{flags, 0, RESOLVE_NO_XDEV 1}` in a 24-byte cell, size 24;
     `nb-sys-unlinkat-dir (dirfd name) -> 0 | -errno` 263 with `AT_REMOVEDIR` 512;
     `nb-sys-pidfd-open (pid) -> fd | -errno` 434, flags 0;
     `nb-sys-fstat-ino (fd) -> st_ino | -errno` 5, a 144-byte cell, `st_ino` at byte 8;
     `nb-sys-fstatfs-type (fd) -> f_type | -errno` 138, a 120-byte cell, `f_type` at byte 0.
  2. `nb-dec-at (cell off) -> n`: the decimal digits from `off`, about 12 lines.
  3. `nb-rb-cg`: after the fork's pid arrives, `pidfd-open`, `fstatfs-type` against
     `0x50494446`, `fstat-ino`, `close`; a failed crossing is the existing refusal arm
     with `made` 0, the path naming the pidfd and the crossing's errno, and a mismatch is
     the same arm with EOPNOTSUPP (95). The name becomes
     `<root><own>/chirality-run-p<pid>-i<ino>`, `<ino>` written by `nb-i64s`
     (`bytes.chiral:294`); the counter starts at `RESERVED_PIDS` (LXPIDC612109:71), far
     below 2^63, so it writes digits only. The ok result becomes
     `[0][dir][parent][leaf]`, the parent `<root><own>` and the leaf
     `chirality-run-p<pid>-i<ino>`, each NUL-terminated, and each of the five refusals
     becomes `[1][path][errno][dir][parent][leaf][made]`, with `dir`, `parent` and `leaf`
     empty where the name is not yet built; `nb-rb-parent` binds three at `:1946` and six at `:1995`. The comment at `:1655-1663`
     cites LXCG612109 and states that EEXIST now means a directory this boot's
     runners never name.
  4. `nb-cg-remove (dir parent leaf unread) -> k`, each `k` on its side by where the
     failing call acted (design §4 1A, the two sides). Two readings hold at every
     site: 0, ENOENT (2) or ENODEV (19) is removed, or ends the pass where a pass is
     running (K2); ENOMEM (12), ENFILE (23) or EMFILE (24) is host, `k` = errno. Every
     other answer is classed by its site.
     `rmdir dir`: EBUSY walks; any other errno is host, `k` = errno, since the
     run directory's parent is the runner's own. The walk, in its own 48-byte cell,
     every word written before it is read, since `ti-bnew` does not zero
     (`lib/lowering/tal/bytes.chiral:773`), each fd slot -1 until opened:
     open `parent` by path (`nb-sys-open-ro`), any other failure host; `openat2(parent fd,
     leaf)` for the run fd; read `cgroup.events` fresh through `openat2(run fd, ...,
     O_RDONLY|O_CLOEXEC)` (guard a): `populated` other than 0 is `k` 4096 when
     `unread` is 1 and `8192 + 4096` when it is 0; read `nr_descendants` from
     `cgroup.stat` the same way for the bound, passes allowed `nr_descendants + 1`
     (guard b). One pass: rewind the run fd to 0
     (`nb-sys-lseek`, nr 8, registered; probe P3: an unrewound directory fd lists
     nothing on the second pass, which would reach the run directory's own removal with
     a child left); scan the listing, calling `getdents64` until a record is found or it
     returns 0, for the first record with `d_type` 4 whose name is neither `.` nor `..`;
     copy that name out of the 4096-byte listing cell into a 256-byte name cell, since
     the child's listing overwrites the first; `openat2` it (guard c); and
     descend with the parent's fd kept until a directory lists none; `unlinkat-dir(parent fd, name)`.
     A pass that finds the run directory itself childless removes it with
     `unlinkat-dir(own fd, leaf)` and ends the walk. Over the bound, `k` `8192 + 4097`.
     Every call relative to the run fd or below it, which is the `openat2` of the run
     directory and of any child or interface file, `lseek`, `getdents64`, and
     `unlinkat-dir` of a leaf, answers the run's side for anything outside the two
     readings: `k` = `8192 + errno`, EXDEV (18) and EACCES (13) included, and a
     guard read that yields no `populated` or `nr_descendants` line is `8192 + 5`
     (EIO), since the runner cannot place it. The last `unlinkat-dir(own fd, leaf)`
     answers EBUSY on the run's side (`8192 + 16`), since the run directory was
     found childless, and any other errno on the host's, as `rmdir dir` does. Every fd
     the walk opened is closed on every exit. Each pass is a tail call over the cell.
     `nb-ev-pop` takes the state cell in place of the fd, reads the fd at offset 16,
     and on a read shorter than its line writes 1 at offset 80 and answers 0 as today;
     its two callers (`:1459`, `:1966`) pass the cell. ⚑ *Read one band until
     2026-11-06, every `k` the errno or 4096 or 4097, all read host (design §4 1A).*
  5. `nb-rb-parent`: the end path (`:1973-1998`) calls `nb-cg-remove` after `wait4` in
     place of the discarded `rmdir` at `:1982`, with `unread` read from offset 80, and
     the status word adds `131072·k`.
     The refusal path (`:2013-2020`), when `made` is 1, calls it in place of `:2015`
     with `unread` 0;
     `k` 0 returns `se-nocgroup` as today, any other `k` returns `se-cgroup-kept`
     (tag 4) with the first cause's path and errno and `k`'s `CgKept`.
  6. `nb-wait` (`:2136-2156`): `k = code / 131072`; the inner end decodes from
     `code mod 131072` as today; `k` 0 returns it, otherwise
     `cgroup-kept (why) (end)`, tag 3. For `k` below 8192, `why` is `ck-host n`
     (tag 0), `n` = `k` for `k` ≤ 4095 and 0 for 4096, the form `se-nocgroup`'s errno 0
     already takes (`lib/runtime/proc.chiral:23-24`). For `k` from 8192, `why` is
     `ck-run f` (tag 1) with `j = k - 8192`: `cf-errno j` (tag 0) for `j` ≤ 4095,
     `cf-live` (tag 1) for 4096, `cf-grew` (tag 2) for 4097. `nb-run-elf`
     (`:488-497`) wraps `nb-wait`, so `RunEnd` carries it unchanged. The refusal
     path's `se-cgroup-kept` decodes its `k` the same way.
  7. `proc.chiral`: `(data CgFault () (cf-errno (errno I64)) (cf-live) (cf-grew))`, the
     run's own causes, and `(data CgKept () (ck-host (errno I64)) (ck-run (fault CgFault)))`,
     the side as a constructor, so no reader tells the sides apart by a number,
     both declared before `SpawnErr`; `SpawnErr` gains `(se-cgroup-kept (path Str) (errno I64) (why CgKept))`;
     `ExitStatus` gains `(cgroup-kept (why CgKept) (end ExitStatus))`; `run-filter`
     reads the arm as `none`. `turn.chiral` gains copies of `CgFault` and `CgKept`, in
     that order, before its `SpawnErr`, and its copies gain the same arms in the same
     order, since it shares the layout and not the module (`turn.chiral:24-26`), and its
     `ag-bash` case reads it as `none`. `a5_proc_spawn.prog` returns 5 on it.
     `gate-judge` and `test-floor`: the two `SpawnErr` renderings gain their arm.
     `host-stop.chiral`, the one owner of the cause renderings (§2), gains
     `cg-fault-show`, `CgFault` rendered `a mount in its subtree`
     for `cf-errno 18`, `a busy directory with no child` for 16, `errno <n>` otherwise,
     `a member moved in after it emptied` and `its subtree kept growing`, and
     `exit-status-show` moves there from `test-floor.chiral:153-158` and gains its arm,
     since `gate-judge` renders an end below and holds no `ExitStatus` rendering of its
     own, and imports no `test-floor`; `test-floor` reads it from `host-stop`, which it
     imports from step 1. `host-spawn-cause` reads `se-cgroup-kept` as `some` on either side. `GjRunR` gains
     a fifth arm, `(gj-cg-fault (fault CgFault) (end ExitStatus) (out Bytes) (err Bytes))`,
     and `gj-run-show` renders it `ran, but its cgroup was not removed: <fault>; it
     <end>`. `gj-run-argv` stops on `cgroup-kept (ck-host n)` with the cause
     `cgroup not removed: errno <n>, then <end>`, and returns `gj-cg-fault` on
     `cgroup-kept (ck-run f)`. Every case over `GjRunR` outside `gate-judge` ends in a
     wildcard, so the new arm takes the path a signal or a deadline takes in that
     judge today, most often a failing row with `gj-run-show`'s reason
     (`prog/gate-pin.chiral:436-437`), and no judge is edited (33 cases over `GjRunR`
     in `prog/gate-*.chiral` and `tools/test/samples/`, 30 of them with a `gj-ran`
     arm, every one with a wildcard, measured 2026-11-06 by a parse of each `case`;
     3 of the 30 are in another lane's untracked `prog/gate-peel-index.chiral`, which
     the build recounts if it is committed by then). `run-src`
     stops on `ck-host` the same way and returns `ob-ended (re-ended s)` on `ck-run`,
     as it returns a signal; `end-obs` reads `cgroup-kept` as its inner end.
     ⚑ *Read `CgKept` as `(ck-errno) (ck-live) (ck-bound)` with every arm stopping
     the judge until 2026-11-06.*
- **Build rule:** compiler source. `docs/definitions/working-discipline.md:14-50`:
  build-new from the blob, generations from the same blob until two consecutive
  agree, `[ -s ]` before every `cmp`, `(ulimit -s unlimited; …)` on every build, a
  stop at `C4`. Every image carries the native library (`compile-emit.chiral:349`),
  so emission changes and the first agreement is predicted at `C2 == C3`, as `E241`
  measured at `e4257f04`, `526cab94` and `34af25cc`. Test, then promote. The root
  census (`grep -rl '^(def compile-main' lib prog`, `E256`'s) is predicted to move
  every root's bytes with 0 new refusals and every sample's run unchanged; a root
  whose bytes hold is a finding. Starts only under §2's ordering with `E39`.
- **Size:** about 310 TAL lines, 50 chirality lines, six manifest rows. L, kept as one
  commit because the sums and their producer move together (`E241` step 2's rule).

### Step 3: the byte-identity pins the promotion moved

- **Target:** Phase 25's R6 pin (`tools/test/apply-word.sh:31-38`) and any pin the
  census of step 2 names.
- **Change:** re-pinned under the step 2 binary, each with the old and new value in
  the commit message, the precedent at `c8e7bc24`, `1e62c68f`, `b21e2e53`.
- **Size:** S.

### Step 4: the gate, Phase 59, the host rows

- **Target:** new `tools/test/run-cgroup.sh` (front end), new `prog/gate-run-cgroup.chiral`
  (judge), new `tools/test/samples/e257/` (fixtures); one line in `run-tests.sh`,
  `run_phase 59 "a run's cgroup removed on every path, and HOST its own verdict (E257)" run-cgroup.sh`,
  after `E39`'s Phase 58 line. Phase 58 is `E39`'s
  (`docs/elements/specs/E39-effect-row-SPEC.md:93`) and 59 is claimed nowhere in
  `docs/`, `records/`, `.planning/` or `tools/`.
- **Change:** §4's rows C6 to C13, C15 and M0, with their mutants, and the four host
  precondition probes of §4, in the `E255` and `E256`
  form: the front end builds and judges nothing, the judge is built by `judge_build`,
  inputs reach it on stdin, every deadline is the judge's (`tools/test/zero-contract.sh:1-25`).
  The front end places itself in a cgroup of its own, `<own>/e257gate-<pid>`, before
  building, so the judge's runs and their counts are its own; it moves back and
  removes that tree leaf first in an EXIT trap, unmounting only a tmpfs whose source
  is `e257` inside it, and the trap prints nothing, so a stop's line stays the last
  line `run_phase` reads. A placement the host refuses ends the front end with the
  reserved line and 99.
- **`run-tests.sh`:** the same holding rule as step 1, one line.
- **Size:** about 300 lines with fixtures. M.

### Step 5: the gate, the native rows, and the tree reads the change

- **Target:** the judge and fixtures of step 4; `docs/definitions/status-ledger.md`;
  `records/lenses/problems.md` PRB-126; `records/lenses/gaps.md` GAP-33;
  `docs/banks/verification.md`, a shard for the HOST verdict (design §2, Bank).
- **Change:** §4's rows C1 to C5 and C14 and their six mutant compilers, each a `C1` build of
  a mutated blob by the promoted binary, which carries the mutated native library
  into what it compiles. PRB-126 and GAP-33 read fixed, E257 reads built.
- **Size:** about 300 lines with fixtures. M.

## 4. Conformance gate

- **Baseline:** no phase removes a nested run's subtree, names a run past its pid, or
  reads a host stop. On 2026-11-06 a stale `chirality-run-<pid>` reddened Phase 57
  (PRB-126, `records/lenses/problems.md:1767`).
- **Named phase:** Phase 59, `tools/test/run-cgroup.sh`, judged by
  `prog/gate-run-cgroup.chiral`.
- **Expected:** every row below green, every mutant run and killed on its pinned red
  set (`prog/gate-closure-dispatch.chiral:363-380`, `:401-421`), every earlier phase green, the
  manifest at 50 rows with Phase 5 green.

Fixtures F1 to F5 and F8 are chirality programs compiled by each compiler handed in (the base
and the six mutant compilers), run by the judge through `gj-run-argv`, each printing
its typed observation as one line; their nested paths are baked constants, the
`e208-baked` form (`e208_floor_judge.chiral:34-39`), since a child reads no argv
(zero-python/Z3). Each uses `proc-spawn` and `wait` directly, so a refusal or a
`cgroup-kept` is observed as a value and never stops the fixture. F6 and F7 are C13's
and C15's, the same form compiled by the base compiler alone, since their mutants are a
judge library's. H1 to H6 are small judges built by `judge_build`, over the live `lib/`
or a scratch `lib/` with one edit.

| # | rule | fixture | mutant that must redden it |
|---|---|---|---|
| C1 | a killed nested runner's subtree is removed | F1 runs F1-inner (`proc-spawn /bin/sleep 1000`, `dl-unbounded`) under `dl-ms 300`, `gr-none`; prints its end and its own `cgroup.stat` `nr_descendants`; want `timed-out`, `0` | MW: `nb-cg-remove` returns EBUSY's `k`, 16 on the host's side, without walking |
| C2 | a name a later run of the pid cannot meet | F2 plants `chirality-run-<n>` for the 64 pids after the last pid allocated in its namespace (the last field of `/proc/loadavg`; `/proc/sys/kernel/ns_last_pid` does not exist on this host, measured 2026-11-07) in its own cgroup with one `mkdir`, runs `/bin/true` 8 times, removes the plants; want 8 `exited 0` | MN: the name back to `chirality-run-<pid>` |
| C3 | the id is the pidfd's, distinct per run | F3 runs `/bin/cat /proc/self/cgroup` twice; want both `-i<digits>` present and the two different (FD-150: ordering holds only through 6.19; from 7.0 ids come in per-CPU blocks, unique and unordered), each the digits `nb-i64s` writes (step 2.3) | MI: `<ino>` replaced by 0 |
| C4 | a run directory removed from under the runner reads removed | F5's child shell moves itself to its parent cgroup and removes its own run directory; want `exited 0`, no `cgroup-kept` | ME: ENOENT read as host |
| C5 | a mount in the subtree stops the walk on the run's side and keeps its files | F4's child makes `m` in its own run cgroup (`/sys/fs/cgroup` and the path `/proc/self/cgroup` names), mounts a tmpfs named `e257` on it, makes `m/foreign/a`, sleeps; under `dl-ms 500`; want `cgroup-kept (ck-run (cf-errno 18))` and `foreign/a` present, then F4 unmounts and removes. A refused mount is the precondition probe's (below) | MX: `RESOLVE_NO_XDEV` dropped: the walk enters the tmpfs, its first pass removes `foreign/a` and its second `foreign`, and `nr_descendants` 1 allows no third, so it ends `ck-run cf-grew` with `foreign/a` gone |
| C6 | a refusal through `gj-run` stops a judge with 99 and the line | H1, a judge whose one `gj-run` meets `se-nocgroup`, run by the main judge under `/bin/sh -c` writing `0` to `cgroup.max.descendants` of the shell's own run cgroup (read from `/proc/self/cgroup`) `&& exec H1`, so H1's `mkdirat` under that cgroup meets EAGAIN; want exit 99, last line `HOST: not run for a host reason: no cgroup of its own: <path>, errno 11` | MF: `gj-run-argv` returns `gj-spawn-err` as today (H1 exits 1). MP: `host-stop` exits 0 |
| C7 | the floor's `run-src` stops the same way | H2, a program over `observe` placed the same way; want exit 99 and the line | MO: `run-src` returns `ob-ended (re-refused e)` as today |
| C8 | a program under test that prints the line and exits 99 reads as its own exit, and a judge's own fixture fault reads as its own row | H3, a judge whose first row runs `/bin/sh -c 'printf "HOST: not run for a host reason: e257 forged\n"; exit 99'` through `gj-run-argv` and wants `gj-ran (ob-exit 99)`, and whose second runs a path that does not exist and wants `gj-spawn-err` of `se-noexec`, `E208`'s F5 (`e208_floor_judge.chiral:167-169`); want H3's tally, 2 passed, and exit 0 | MB: `gj-run-argv` reads `host-stopped?` over its child: H3 stops with the forged line. MH: `host-spawn-cause` reads `se-noexec` as `some`: H3 stops at its second row |
| C9 | a judge whose child judge stopped for the host stops the same way | H4, run by the main judge under C6's shell writing `1` in place of `0`, runs H1 through `gj-run-judge`; H1's run directory is the one descendant H4's run cgroup admits, so H1's own `gj-run` meets errno 11; want exit 99 and H1's line | MV: `gj-run-judge` returns the child's `gj-ran`, so H4 scores it and exits 1 |
| C10 | the shell reads HOST on the code and the line together, and HOST is never green | `host_stopped` over three logs (99 with the line last; 1 with it; 99 without it), want 0, 1, 1; `suite_verdict` over (0,0), (0,1), (1,0), (1,1), want PASSED/0, NOT RUN/99, FAILED/1, FAILED then NOT RUN/1, each run by `bash` through `gj-run-argv` | MS1: `host_stopped` tests the code alone. MS2: `suite_verdict` ignores `host` |
| C11 | every shell reader calls it | the live `run-tests.sh`: `run_phase`'s body and Phase 2's block each call `host_stopped`, and the file's last command is `suite_verdict`; the live `mutant.sh`: `mutant_red` calls it; read by line, the `dispatch-table` form (`e208_floor_judge.chiral` D5) | MR: a scratch `run-tests.sh` with `run_phase`'s call removed |
| C12 | the matrix reads a HOST leg as void | `mutant_red` over two scratch phase scripts, one printing the line and exiting 99, one exiting 1; want `VOID`, `RED` | MM: `mutant_red` without the read (`RED`, `RED`) |
| C13 | a program under test that keeps its own run's cgroup reads red at its row, attributed, and never stops its judge | F6 runs H5 by `proc-spawn` and `wait`; H5 is a judge whose one row runs `/bin/sh -c` making `m` in the shell's own run cgroup and mounting a tmpfs `e257` on it, through `gj-run-argv`, wanting `gj-ran (ob-exit 0)`; F6 prints H5's end and its output, then unmounts every `e257` tmpfs under its own cgroup and removes the kept directories leaf first; want `cgroup-kept (ck-run (cf-errno 18)) (exited 1)`, since the mount is in H5's subtree too, H5's last line its tally `0 passed, 1 failed`, its `FAIL` line naming `a mount in its subtree`, and no line starting `HOST: ` | MK: `gj-run-argv` reads `cgroup-kept` as its inner end: H5 scores its row and exits 0 with its tally. MA: `gj-run-argv` stops on `ck-run` as on `ck-host`, the reading until 2026-11-06: H5 exits 99 with the line |
| C14 | a cause outside the run after the child ran is the host's side | F8's child runs `/bin/sh -c 'cd "/sys/fs/cgroup$(cut -d: -f3 /proc/self/cgroup)" && mkdir c && prlimit --pid $PPID --nofile=3:3'`, so `c` is a child cgroup of its own run directory (the bare `mkdir c` lands in the cwd, and F8's first `rmdir` then answers 0: re-audit probe `c14.py`, beside P4's); then F8's first `rmdir` of the run directory is EBUSY and its walk's open of its own directory is EMFILE (design probe 14), the stated route of a root program acting outside its run (design §4 3B); F8 prints its end, which needs no new descriptor; want `cgroup-kept (ck-host 24) (exited 0)`, and the main judge's own walk then removes F8's run directory with the `c` it kept | MD: `nb-cg-remove` answers a failed open of the runner's own directory on the run's side: F8 prints `cgroup-kept (ck-run (cf-errno 24)) (exited 0)` |
| C15 | a host cause after the child ran stops a judge with 99 and the line | F7 runs H6 by `proc-spawn` and `wait`; H6 is a judge whose one row runs C14's shell through `gj-run-argv`; F7 prints H6's end and last line; want `exited 99`, no `cgroup-kept`, since F7's walk removes the directories H6 kept, and a last line `HOST: not run for a host reason: cgroup not removed: errno 24, then exited 0` | MC: `gj-run-argv` returns `gj-cg-fault` on `ck-host`, the host's side read as the run's: H6 scores its row red and exits 1 |
| M0 | every mutant handed in once, in order | the labels MW MN MI ME MX MD MF MP MO MB MH MV MS1 MS2 MR MM MK MA MC | |

A mutant judge whose own run meets a host cause stops HOST through `gj-run-judge`'s
reading only where the main judge runs it as a judge (C9's form). H1 to H6 are run as
programs under test, so their stops are observations, and a stop with any cause
other than the fixture's pinned one fails the row by name.

- **Host precondition.** C4 writes `cgroup.procs` of a common ancestor, C6, C7 and C9
  write `cgroup.max.descendants`, C5 and C13 mount a tmpfs, and C14 and C15 lower a
  runner's `RLIMIT_NOFILE` by `prlimit`, all of which this host permits as root. Each
  write is made by a child shell whose failure a row would read
  as its own red, so before any row the judge runs four probes through
  `gj-run-argv`, each a `/bin/sh -c` of one write inside the probe's own run cgroup:
  moving itself into its runner's cgroup by `cgroup.procs`; writing its own
  `cgroup.max.descendants`; making `m`, mounting a tmpfs `e257` on it, unmounting it
  and removing `m`; `prlimit --pid $$ --nofile=64:64` on the shell itself, never on
  its runner. A probe that does not exit 0 stops the judge HOST through
  `host-stop`, naming the write and the probe's stderr, the 3B reading (§2, the mount
  row). A fixture's write refused after its probe passed reads red, since only a
  change of host between the two separates them.
- **What a program under test can reach.** Its exit code and its output stay its
  own observation (C8). Its run's cgroup reaches its own red and never HOST. A
  program run as root can leave a mount in its run directory (C5's and C13's form)
  or move a member back in after `populated 0` (design probe 15), and its run then
  ends `cgroup-kept (ck-run …)`. Its judge's row reads that red with the cause
  named (C13). What it can still reach is the host outside its run: as root it can
  lower its runner's descriptor limit (design probe 14) or write an ancestor's
  files, and that cause reads HOST (C14, C15). That is never green, and it
  misattributes. No cgroup holds that route. Running a program under test without
  root is `tool-authority/TA18` (`docs/arcs/tool-authority-arc.md:222`), open and
  unminted, which the design's §5 row 9 predates.
  ⚑ *Read until 2026-11-06 that a kept cgroup always reads HOST, so a program's own
  fault read NOT RUN through its run's cgroup. The design's two sides (§4 1A) close
  that route.*
- **Ungated, stated:** ENODEV's arm in `nb-cg-remove` (K2), guard (a)'s re-read and
  guard (b)'s bound (design probe 9), each needing a race between the walk and a
  remover or writer that no fixture can place deterministically. Each is one
  comparison beside a gated one (ENOENT's for ENODEV, C5's walk for the other two).
  Three more: the pidfs check of step 2.3 and its EOPNOTSUPP arm, since no host this
  tree runs on lacks pidfs (6.12.109); `se-cgroup-kept` on the refusal path, since the
  child never ran there and only a concurrent remover or writer can make the empty
  directory resist its removal; and `run-src`'s two readings of `cgroup-kept`, since a
  program the floor compiles from source holds no mount crossing, the arms beside C7's.
  Four from the two sides: `unread`'s host reading of a live member, since the kernel
  gives `cgroup.events` no short read to place; the re-entry after `populated 0`
  (`cf-live`), which needs a process outside the run that moves back in during the
  walk's window, a race; EACCES on the run's side, which a root runner never meets
  (design probe 13; probe P4 places it at the run's sites alone); and the two host
  readings each apart from the other. C14's EMFILE meets the runner's own directory,
  where the resource reading and the own-directory reading agree, so a mutant that
  drops either alone survives it. That leaves ENOMEM, ENFILE or EMFILE at a call at or
  below the run directory, and an errno other than EBUSY or a resource one at the
  runner's own directory, which a root runner never meets, both ungated. Each is one
  comparison beside a gated one: C14's EMFILE for the two host readings together, C5's
  EXDEV for the run's side.
  The pidfd id's crossing of namespaces rests on LXPIDC612109:71, :280 and probe P1;
  C3 distinguishes it from a constant and C2 from the pid alone, and no row can
  distinguish it from a clock reading.
- **Done when:** Phase 59 prints sixteen green rows and nineteen killed mutants on
  `E208`'s floor, Phase 2 and every `run_phase` read HOST on a judge that stops, the
  suite's last line reads `gate PASSED` with 0 host phases, and every earlier phase
  stays green with the manifest at 50 rows.

## 5. Residue and links

- **Owed before step 2 is built:**
  - a `revisit` of `docs/arcs/parts/enforcement-N68.md` against this SPEC as trigger,
    for §2 row N1. What it changes in the design: 2B's form becomes
    `chirality-run-p<pid>-i<pidfd inode>`, its argument rests on the kernel counter
    in place of the reap-and-clock premises, a meeting across namespaces no longer
    exists and EEXIST means only a directory no runner of this boot names; 2B's cost
    becomes three crossings (434, 5, 138) and the manifest 50 rows (design §6 said 46);
    §6 step 3's naming row gains C3; the mount row reads HOST (§2); the catalog row's
    clause "the run's name chirality-run-<pid>-<ns> cannot be met by a later run of
    its pid and time namespace and a meeting across them is refused"
    (`docs/elements/catalog.md`, E257) and the ledger row's "a name a later run of its
    namespaces cannot meet" are amended with it. ⚑ *Paid at `0ac60db7`: EN-70
    (`records/enforcement-arc.md:723`), AMEND, the design's 2B and the catalog row now
    name `chirality-run-p<pid>-i<ino>`;*
  - a `research` run pinning `PID_FS_MAGIC` (`include/uapi/linux/magic.h` at `v6.12.109`)
    and the kernel version from which pidfs numbers pidfds by the 64-bit counter of
    LXPIDC612109:71, with an `FD` row; the constant in step 2 is probe P1's until then. ⚑ *Paid by FD-150: `PID_FS_MAGIC` is `0x50494446` (`LXMAGIC612109:105`), and pidfs with its 64-bit counter is in every release from 6.9 (`LXPIDFSADD`). On a 32-bit target pidfs passes the magic and repeats numbers, so such a target would owe systemd's refusal too; the emitted target is x86-64 only.*
- **Owed, already named:** the revisit of `docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md`
  for its R8 and host precondition (design §5 row 8).
- **Owed, not blocking:** a `revisit` of `docs/arcs/parts/enforcement-N68.md` §4 3B
  against this SPEC's audit, for its sentence "The program under test cannot reach the
  reading" (`:367`): a root program reaches HOST through its run's cgroup (§4, What a
  program under test can reach). The verdict it gets is the design's own, row 5, so
  nothing in §3 changes. ⚑ *Paid by EN-71 (`records/enforcement-arc.md:732`), AMEND. The
  design's row 5 now gives a kept cgroup its side: a cause inside the run's subtree
  is that run's red, and one outside reads host. §3 step 2.4 to 2.7 and §4's C5,
  C13 to C15 and mutants MA, MC and MD changed with it, so this SPEC reads `draft`
  and owes a SPEC-level re-audit of those parts.* ⚑ *Re-audited at `b2386127`: PASS
  with fixes to C5's and C14's paths, `turn.chiral`'s `CgFault`, the end's rendering,
  the walk cell's start, the ungated host readings, and `TA18` as the owning row.*
- **Owed, owned by an open row:** a root program under test acting on the host outside
  its run reads HOST (C14, C15). Running it without root is `tool-authority/TA18`
  (`docs/arcs/tool-authority-arc.md:222`), open and unminted; the design's §5 row 9
  still reads the route unowned.
- **Deliberately unbuilt:** the runner's own death, `tool-authority/TA17`
  (`docs/arcs/tool-authority-arc.md:221`); a pidfd held for waiting or kill-on-close,
  the same row's design question; a sweep, rejected (design §4 1B); the stale
  directories on the host (design §5 row 7); the ungated arms of §4, whose home is
  this SPEC's §4 until a fixture can place a kernel race; a host without pidfs, which
  reads HOST on every run by step 2.3 and has no fallback name, since a fallback
  would need gate rows of its own for kernels the tree does not run on; a fallback to the bare pid would reopen PRB-126, while the old clock name would hold within one pid and one time namespace (EN-70).
- **Follow-on:** `E241` step 4, which inherits C1's `nr_descendants` reading for its R8.
- **Related:** [[arcs/parts/enforcement-N68]], [[arcs/enforcement-arc]],
  [[elements/specs/E241-bounded-run-one-core-sys-SPEC]],
  [[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
  [[elements/specs/E39-effect-row-SPEC]], [[arcs/tool-authority-arc]],
  [[records/findings]], [[banks/verification]].

## Build notes, steps 4 and 5, 2026-11-08

Built on `2ff41167` with the promoted binary, 2,048,376 B; no step builds a
compiler that promotes, and no image moved. Phase 59 reads 35 passed, 0 failed:
C1 to C15, M0, and the nineteen mutants, each killed on a red set pinned over
its family's rows. Drift from the plan, measured by the implement run:

- **Families.** A mutant runs only the rows its edit can reach: the native
  library's six (MW MN MI ME MX MD) run C1 to C5 and C14 under the compiler they
  build; the judge floor's nine run C6 to C9, C13 and C15 over H1 to H6 rebuilt
  on their scratch `lib/`; the shell's four run C10 to C12. An H judge whose blob
  over the scratch `lib/` equals its live blob keeps its live build.
- **Red sets wider than §4's column, each measured; the reason read off the
  edit.** MW C1 C5 C14: its EBUSY answer is `k` 16 on the host's side, which is
  F4's and F8's first `rmdir` too. MN C2 C3: the old name carries no `-i`. MF C6
  C9: H4's child H1 returns its refusal as a row and exits 1. MP C6 C7 C9 C15:
  every stop exits 0. MM C11 C12: C11 reads `mutant_red`'s call too. Every other
  pin is §4's one row.
- **Deadlines.** F1 and F4 run their child under 1000 ms, where §4 says 300 and
  500, so the nested run directory and the mount stand before the kill on a
  loaded host. A run killed before them would read C1 vacuously green, and MW's
  pin would then fail by name.
- **C7.** H2 calls `run-src`, the primitive `observe` is made of, on a source
  whose `main` returns 7, so no file or working directory enters the row.
- **The fixtures' shared module.** `tools/test/samples/e257/e257-show.chiral`,
  resolved as the key `e257-show` under that directory, renders each end in
  constructor form. A linear `Reap` is consumed only as a case scrutinee there:
  passing `(wait r)` to a function, or binding it with `let`, is a use at ω and
  is refused as `load: field binder usage mismatch`.
- **MD** adds two registers to `nb-cg-remove`'s frame for the sum `8192 +
  errno`; MN takes five edits inside `nb-rb-cg`, the prefix `chirality-run-`
  and the leaf without `-i<ino>`.
