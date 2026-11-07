---
row: enforcement/N68
arc: enforcement
title: a run's cgroup is removed on every path, and a phase reads red only for a fault in what it tests
kind: law
origin: new
req: 5, 6
status: draft
updated: 2026-11-06
---

# enforcement/N68: a run's cgroup is removed on every path, and a phase reads red only for a fault in what it tests

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every cgroup a bounded run makes is removed on every path where
  some process of the run's chain survives to act. A run refused or ended for a
  host reason reads as its own verdict, which is never ok and never green and
  which voids any mutant comparison it enters. It never reads as red. A run
  whose cgroup something inside its own subtree kept reads as that run's red,
  attributed, and never as host.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]], "Every gate row names
  a mutant that is actually run" (`docs/arcs/enforcement-arc.md:376`), in its
  2026-10-01 widening, "the gates themselves are gated, so a phase's tally
  reaches the headline, its verdict holds at any checkout depth"
  (`:377-379`). A verdict that a recycled pid can flip does not hold. It also
  serves requirement 5, "Chirality's own tooling is chirality's" (`:319`),
  since the repair is in the compiler's own native library.
- **Goal:** [[goals/enforcement]] condition 4, "A passing gate means the
  property holds" (`docs/goals/enforcement.md:52`), read both ways: a red has
  to mean a fault as well.

## 2. What the tree holds

Measured 2026-11-06 at `7338cc08`, compiler sha256 `cde20b964f733c40…`. Audited at `9f382575`: no file §2 cites from `lib/`, `prog/`, `tools/` or the specs changed between the two.

- **Bank:** none of the twelve banks names a cgroup, a host verdict or a
  bounded run (`grep -n -i 'cgroup\|deadline\|host reason'` over
  `docs/banks/*.md`, no hits). The concept refracts into two banks that exist:
  [[banks/port]], where the spawn crossing is `E33`'s (`docs/banks/port.md:495`),
  and [[banks/verification]], the instruments and what their verdicts mean
  (`docs/banks/verification.md:76-97`). Neither has a shard for the verdict of a
  run the host refused. That is a missing shard in an existing bank, which the
  element's build adds to [[banks/verification]]. No new bank is owed.

| what exists | where | rung | reached by |
|---|---|---|---|
| the run's cgroup named `<root><own>/chirality-run-<pid>`, made by `mkdirat` after the fork | `lib/lowering/tal/sys.chiral:1664-1685` (`nb-rb-cg`) | IMPLEMENTED (`E241` steps 1-3, `526cab94`, `34af25cc`) | `nb-rb-parent`, so every `nb-run-cmd` and `nb-run-elf` |
| `EEXIST` on that name is a refusal, `se-nocgroup`, and the met directory is never swept (`made` 0) | `sys.chiral:1660-1663`, `:1998-2020` | IMPLEMENTED | the same |
| the end path: close the events and kill fds, `wait4`, `rmdir` | `sys.chiral:1973-1982` | IMPLEMENTED, **result discarded**: register 92 is written at `:1982` and read nowhere in `nb-rb-parent` (`:1921-2023`) | every run |
| the refusal path's `rmdir` when this run made the directory | `sys.chiral:2015` | IMPLEMENTED, **result discarded** the same way (register 47) | every refused run |
| `cgroup.kill` reaches every live descendant cgroup | kernel: LXCGROUPC:4314 "cgroup_for_each_live_descendant_pre(dsct, css, cgrp)"; FD-125 §6 (`records/findings.md:4201`) | kernel | the outer run's deadline |
| `populated` covers descendants, so the outer's `populated 0` means the whole subtree is dead | LXCGROUPS7:672 "meaning that the cgroup (and its descendants) contain no" | kernel | `nb-ev-pop`, `sys.chiral:1309` |
| `rmdir` is EBUSY while an online child cgroup remains, and a child just removed does not block its parent | LXCGROUPC:6316 "Return 0 on success, -EBUSY if a userspace-visible task or an online child", :6341 "if (css_has_online_children(&cgrp->self))", :6339 "drained; otherwise, \"rmdir parent/child parent\" may fail."; LXCGROUPV2:288 "A cgroup which doesn't have any children or live processes can be". LXCGROUPC is a later tree than the 6.12.109 kernel measured here; v6.12's `kernel/cgroup/cgroup.c` (fetched by the audit, sha256 `7442351a48fc3daf…`, unpinned) has the populated test at :5979 "if (cgroup_is_populated(cgrp))" and the same online-child check and comment at :5985-5987 | kernel | nothing in the tree walks a subtree |
| `getdents64` is 217 and is not in the manifest | LXSYSTBL64:229 "217	common	getdents64		sys_getdents64"; `lib/lowering/tal/target-linux.manifest`, 44 `sys-row`s, none 217 | absent | nothing |
| `clock_gettime` 228 is registered and has a reader | `target-linux.manifest:42`; `nb-now-ms`, `sys.chiral:1292` | IMPLEMENTED | the deadline |
| the judge floor turns a refusal into a row's text: `gj-spawn-err e`, shown as `not run: no cgroup of its own: <path>, errno <n>` | `lib/evidence/gate-judge.chiral:129-133`, `:160`, `:176`, `:184` | IMPLEMENTED (`E208`) | 8 judges under `prog/gate-*.chiral` |
| each judge builds its red set from those strings, so a host refusal is a red row like any other | `prog/gate-closure-dispatch.chiral:306-334` (`gcd-red`, its comment naming PRB-126 at `:309`); `red set` in 7 tracked judges (`grep -c`: shamir 6, pin 5, linear-record 4, shamir-refresh 4, user-refusal 4, closure-dispatch 4, zero-contract 1; registration 0) and in `prog/gate-peel-index.chiral` (5), which is untracked at `9f382575`, another build's work in progress | IMPLEMENTED | Phases 41 to 57 |
| a third mutant state already exists at the floor: a mutant that could not be run reads `mu-unbuilt (why MutFail)`, "instead of scoring it as a survival" | `lib/evidence/test-floor.chiral:520-524`, `mf-mutant-ended` at `:505-509` | IMPLEMENTED (`E241` step 3) | `mut-run` |
| the suite reads a phase as its exit code and its last `N passed, M failed` | `tools/test/run-tests.sh:125-141` at `HEAD` | IMPLEMENTED | every phase |
| `E241`'s SPEC names the leak and schedules nothing | `docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md:370-376`; GAP-33 (`records/lenses/gaps.md:453`) | DESIGNED gap | none |
| `E241`'s unbuilt step 4 derives a run's path from the `Reap` pid (R8) and reads a host without the hierarchy as red | `E241` SPEC `:339`, `:344-347` | DESIGNED | nothing yet |

**The failure, read against the live tree.** Eleven stale directories stood
on 2026-11-06: `chirality-run-{2792, 3077, 4618, 5595, 5758, 6205, 7097, 8501,
10506, 10928, 11389}`. Each holds exactly one child named after a pid 5 above
its own (one is 33 above), every one at `populated 0 frozen 0` with an empty
`cgroup.procs`. Own cgroup `0::/`, `pid_max` 12288, kernel 6.12.109,
`cgroup.subtree_control` empty at the root. With 11 of 12,288 names stale, a
phase of about 900 spawns meets one with probability 1 − (1 − 11/12288)^900 ≈
0.55, which is PRB-126's "about half its runs" (`records/lenses/problems.md:1774`).

**Probe, a measurement, not a pin.** `cgprobe.py` in this run's scratch
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n68/probe/`),
every cgroup named `n68probe-*`, all removed, the final listing empty. No
`chirality-run-*` directory was made or touched.

1. **The leak reproduces.** An outer makes A and places a judge in it; the
   judge makes A/B and puts `sleep 1000` in B. Outer writes `1` to A's
   `cgroup.kill`: `rmdir A` at once is EBUSY; A reads `populated 0` after
   2.7 ms and B reads `populated 0` too; after the reap `rmdir A` is still
   **EBUSY**, `cgroup.stat` shows `nr_descendants 1`, `nr_dying_descendants 0`.
   That is the live directories' shape exactly, and it is the result
   `sys.chiral:1982` discards.
2. **`getdents64` on cgroupfs** (raw syscall 217 through `ctypes`, a 4096-byte
   buffer): A lists 20 entries in two calls (the second returns 0), 720 bytes,
   largest record 48. The interface files are `d_type` 8, the child cgroup is
   `d_type` 4. The kernel sets the type from the node's mode
   (KFSDIR:1991 below), so a child cgroup is always `DT_DIR`.
3. **Depth first works at once.** `rmdir B` then `rmdir A` with no wait: both 0.
4. **A tree.** `T` with `a/x/deep`, `b`, `c/y`: `rmdir T` EBUSY. A leaf-first
   loop (descend by the first `DT_DIR` to a leaf, remove it, restart from `T`)
   removed all seven in 7 passes, 13 `rmdir`s, 32 `getdents64` calls.
5. **A live member stops the loop by name.** With a live process in `L`, the
   loop's first pass finds EBUSY and no child directory, and returns "a live
   member" rather than looping. After `cgroup.kill` and `populated 0`, one
   `rmdir`.
6. **Names.** `mkdir` on an existing name EEXIST. A name carrying a pid and a
   `CLOCK_MONOTONIC` nanosecond reading, `n68probe-12287-20126588499488`, is 29
   bytes. `clock_getres(CLOCK_MONOTONIC)` 1 ns, clocksource `tsc`.

**Audit probes, 2026-11-06, a measurement, not a pin.** Rebuilt in the audit's
scratch (`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n68-audit/probe/`), every cgroup named `n68audit-*`, all
removed and every mount undone, the final listing empty. The walk is probe 4's,
written in Python over `os.scandir`.

7. **The walk crosses a mount.** A tmpfs mounted on `R/x`, holding `foreign/a`
   and `foreign/b`: the walk removed all three foreign directories and then
   stopped at `R/x` on EBUSY, which it reads as "a live member". It is a
   mountpoint.
8. **`openat2` 437 with `RESOLVE_NO_XDEV`** from `R`'s fd: a plain child
   opens; the tmpfs mountpoint and a bind mount of another cgroup directory
   both refuse EXDEV. The bind mount has `R`'s own `st_dev`, so a device
   comparison would not catch it.
9. **The walk against a live writer.** A live member of `R/L` re-making
   `R/L/c` in a loop: the walk removed `c` 280 times and ended only when it won
   a race; with a bound of 100 passes it stopped at the bound. The run had one
   descendant.
10. **Namespaces.** Two `unshare -p -f` runners, both in `0::/`, each forked a
    child with pid 2. Under `unshare -T --monotonic=-3600`, `CLOCK_MONOTONIC`
    read `1013407186290` where the root time namespace read `4613387396720`.

**Revisit probes, 2026-11-06, a measurement, not a pin.** In
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n68-rev/probe/`,
one cgroup `n68rev-1`, removed with both mounts undone, the final listing empty.
The SPEC's probes P1 and P2 (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:102-127`)
are the others this design now leans on.

11. **The pidfd inode against a reused pid** (`reuse2.py`, `reuse2.out`). In a
    fresh `unshare -pfm` namespace a blocked child at pid 401 read pidfd inode
    448108, the same from a second `pidfd_open` and from a third taken after it
    exited unreaped; after the reap `pidfd_open` is ESRCH. After 11,987 forks the
    pid 401 came back with inode 460567. The counter moved 12,459 over those
    11,988 allocations, so processes outside the namespace drew from the same
    counter meanwhile.
12. **Fd-relative removal against a mount** (`unlinkat.py`, `unlinkat.out`).
    `unlinkat(R fd, "m", AT_REMOVEDIR)` with a tmpfs on `m` is EBUSY and the
    tmpfs keeps its directory. With an fd on `k` taken first and a tmpfs then
    mounted on `k` holding its own `x`, `unlinkat(k fd, "x")` removed the
    cgroup's `k/x` and left the tmpfs's; `rmdir` of the path `R/k/x` removed the
    tmpfs's.

**Second revisit probes, 2026-11-06, a measurement, not a pin.** In
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/n68-rev2/probe/`,
cgroups `n68rev2-1` to `n68rev2-3`, each removed, the final listing empty.

13. **A program of the runner's uid blocks a removal by mode** (`chmod.py`,
    `chmod.out`). In a cgroup owned by uid 65534, a process of that uid made
    `run/c` and set `run` to mode 0555. Its `rmdir run/c` and its
    `unlinkat(run fd, "c", AT_REMOVEDIR)` both answer EACCES. As root the same
    `rmdir` is 0, so a root runner never meets it.
14. **A root child reaches its runner outside its own cgroup** (`prlimit.py`,
    `prlimit.out`). The runner made `R/c`; its child ran
    `prlimit --pid $PPID --nofile=3:3` and exited 0. The runner's `rmdir R` is
    EBUSY and its next `open` of its own cgroup directory is EMFILE.
15. **Re-entry after `populated 0`** (`reenter.py`, `reenter.out`). A member left
    `R` by a `cgroup.procs` write and `R` read `populated 0`; the same process
    then wrote itself back. `R` read `populated 1` with no child directory, and
    `rmdir R` was EBUSY. The kernel's own comment says that is the only way:
    LXCG612109:6035 "Only migration can raise populated from zero and we're already".

**Prior art, fetched 2026-11-06 into the scratch `src/` beside the probe and
read there. These are not pinned in `.planning/sources/`, since this run writes
one file; pinning them is owed (§6).**

- runc's cgroup library removes a path depth first: CGRUTILS:252-253 "// RemovePath aims to remove cgroup path. It does so recursively," "// by removing any subdirectories (sub-cgroups) first.", treats a vanished one as done, :236 "case nil, unix.ENOENT:", and retries EBUSY only because it does not wait for emptiness, :262 "// 2. cgroup (still) have some processes (that are about to vanish);". `opencontainers/cgroups` at `9858796fcc1e214edfa7df521567080aedc1a71d`, `utils.go`, sha256 `4eaa7b4e4ed8ab4d…`.
- systemd trims the same way, removing each directory on the way out of a recursive walk: SDCGSETUP:68 "if (event == RECURSE_DIR_LEAVE &&", :70 "unlinkat(dir_fd, de->d_name, AT_REMOVEDIR) < 0 &&". `systemd/systemd` at `3e38798c3519fc780ac3dc2532f7860751255bf9`, `src/shared/cgroup-setup.c`, sha256 `318e9df29419f584…`.
- systemd-run does not name a transient unit by pid alone: SDRUN:1594 "/* Preferably use our PID + pidfd ID as identifier, if available. It's a boot time unique identifier", formatted at :1615 as `run-p<pid>-i<id>`, with a random id as the fallback. Same commit, `src/run/run.c`, sha256 `ecdc640f7215c925…`. The id is the kernel's pidfd id, which the same comment calls "a boot time unique identifier", so it holds across namespaces by construction.
- systemd's own recursive walk to change a cgroup tree's access stays on one mount: SDCGSETUP:309 "RECURSE_DIR_SAME_MOUNT|RECURSE_DIR_INODE_FD|RECURSE_DIR_TOPLEVEL,". Its trim at :85-92 passes only `RECURSE_DIR_ENSURE_TYPE`.
- openat2(2): "Disallow traversal of mount points during path resolution (including all bind mounts)" under `RESOLVE_NO_XDEV`, Linux 5.6, man7 fetched by the audit, sha256 `c80f85bca4a6babd…`; LXSYSTBL64:364 "437	common	openat2			sys_openat2".
- kernfs fills `d_type` from the mode: KFSDIR:1991 "unsigned int type = fs_umode_to_dtype(pos->mode);". torvalds/linux at `a90ee4305c4a5df72c11b31dacfdc76e00fcf78a` (LXCGROUPC's commit), `fs/kernfs/dir.c`, sha256 `5528993060edba70…`. The record layout is getdents(2) at man7, sha256 `72b7ce906bdadbd2…`: `d_ino` 8, `d_off` 8, `d_reclen` 2, `d_type` 1, then the NUL-terminated name, so the name starts at byte 19.
- A hard error is a verdict of its own in Automake: AUTOMAKE:9735 "error} happens when e.g., the set-up of a test case scenario fails, or when", and AUTOMAKE:9777 "a hard error, and any other exit status will denote a failure.". TAP stops a run outright: TAP14:615-616 "As an emergency measure a test script can decide that further tests are" "useless (e.g. missing dependencies) and testing should stop immediately. In". FD-32 (`records/findings.md:505`) surveys fourteen harnesses and records the GDB testsuite's split of a known failure into the project's own (`KFAIL`) and the environment's (`XFAIL`). Those three are pinned.

## 3. The delta

Subtracting §2 leaves four things, and all four are small.

1. **Nothing removes a subtree.** The kernel's own rule (online child, EBUSY)
   plus a killed inner runner means the outer's single `rmdir` cannot succeed,
   and its result is thrown away twice (`:1982`, `:2015`). Missing: a
   leaf-first removal by the surviving runner after `populated 0`, its
   `getdents64` crossing and manifest row, an `openat2` crossing that keeps it
   on its own mount, an `unlinkat` crossing that removes a leaf relative to
   the directory `openat2` checked, a bound on its passes, and a checked
   result.
2. **The name collides on pid reuse.** `pid` is unique among live processes
   only; the stale directory belongs to a dead one. Missing: a name no other
   run of this boot can meet.
3. **A host refusal has no verdict of its own.** It reaches a judge as
   `gj-spawn-err`, is flattened to text, and joins a red set
   (`gate-closure-dispatch.chiral:306-334`). The floor has a third mutant state
   (`mu-unbuilt`) and the judges and the suite have none. Missing: a verdict
   that is never ok and never green, given at one shared site so no judge can
   flatten it, carried across a child boundary so a mutant judge's host stop
   voids the outer's comparison, and read by `run_phase`, the suite's last
   line, and the hand-run matrix's `mutant_red`, which today scores any
   non-zero phase exit as `RED`, a kill (`tools/test/mutant.sh:167-172`).
4. **A removal that fails after the child ran has nowhere to go.** Missing: a
   mark on the run's end, since the child ran and its effects happened. The mark
   carries which side kept the cgroup. If something inside the run's own subtree
   kept it, it is the run's own red at its row. If something outside kept it, it
   reads host (§4 1A, the two sides).
   ⚑ *Read "which the judges read as host", for every failed removal, until
   2026-11-06. With that reading a root program under test could make its own
   judge stop HOST, and a real fault read NOT RUN
   (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md` §4).*

The runner's own death is outside this delta (§5, row 6).

**Verdict:** a real delta, about 310 TAL lines, six manifest rows, about 120
chirality lines and about 40 shell lines, plus its gate (the SPEC's §3 sizes,
`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:215`, `:285`).
⚑ *Read about 170 TAL lines, two manifest rows, 100 chirality and 30 shell
lines until 2026-11-06; the SPEC's six crossings and its sizing replace them.*

## 4. The shapes

Each of the three parts has its own fork.

### Part 1: who removes a subtree whose runner was killed

#### 1A: the nearest surviving ancestor runner, leaf first, after `populated 0`
- **Form:** at the end path and at the refusal path, `rmdir` the run's
  directory. On EBUSY, walk: open the runner's own cgroup directory by path and
  the run directory by `openat2` relative to its fd, `getdents64`, take the
  first `DT_DIR` that is not `.` or `..`, descend until a directory has none,
  remove that leaf with `unlinkat(parent fd, name, AT_REMOVEDIR)` 263, restart
  from the run's directory. Stop at success; stop with the errno on any other
  failure, or on EBUSY at a directory with no child directory (a live member,
  probe 5). A removal answering 0, ENOENT or ENODEV counts as removed, since a
  directory another remover is taking down answers any of the three
  (CGRUTILS:236; KFSDIR612109:1261-1262, LXCG612109:6102-6104, FD-148 §1).
  Three parts of that form are forced by the code
  (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:71-73`).
  The run directory cannot be opened by its absolute path under
  `RESOLVE_NO_XDEV`, which refuses EXDEV at `/sys/fs/cgroup`'s own mount (SPEC
  probe P2). A leaf removed by path re-resolves every component, so a mount
  placed on an inner directory after `openat2` checked it is crossed and the
  other filesystem's directory is removed; relative to the checked fd the
  cgroup's own leaf is removed and the mount's is left (probe 12), the form
  systemd's trim uses (SDCGSETUP:70). The `..` test is load-bearing:
  `openat2(fd, "..", RESOLVE_NO_XDEV)` succeeds (SPEC probe P2), so a scan that
  took it would walk out of the subtree on the same mount.
  ⚑ *Read "open the directory" and "`rmdir` that leaf", with ENOENT alone as
  removed, until 2026-11-06.*
  The walk runs only after `populated 0`, so no process is alive anywhere in
  the subtree (LXCGROUPS7:672) and nothing in it can add to it. Restarting from
  the top keeps the walk a loop of tail calls with no stack, the form
  `nb-rb-loop` already takes.
- **Three guards, from the audit's probes.** The end path does not prove
  `populated 0`: `nb-ev-pop` reads an error as 0 and ends the loop on it
  (`sys.chiral:1309-1313`), and a process that left the subtree by a
  `cgroup.procs` write can still `mkdir` into it by path. Against a live
  writer the walk ends only by winning a race (probe 9). So the walk (a) reads
  `populated` itself from a fresh open of `cgroup.events` and stops on
  anything but `populated 0`, an error included; (b) reads `nr_descendants`
  from the run's `cgroup.stat` before the first pass and stops once
  its passes exceed that count plus one, since each pass that does not stop
  removes one directory; (c) opens every directory below the run's own with
  `openat2` 437 relative to the run directory's fd under `RESOLVE_NO_XDEV`, and
  stops on EXDEV. Without (c) the walk follows a mount a privileged
  contained process left inside the subtree and removes empty directories of
  another filesystem, or of another cgroup through a bind mount (probes 7, 8;
  openat2(2) above). A `fstat` device check does not catch the bind mount
  (probe 8). Guard (c) is this tree's own: neither runc's removal walk
  (CGRUTILS:279) nor systemd's trim (SDCGSETUP:90) tests for a mount, and
  systemd's access walk, which stays on one mount (SDCGSETUP:309), is a
  different walk (FD-148 §4, §5). With all three, the walk ends in at most
  `nr_descendants + 1` passes and touches only directories on the run
  directory's own mount below it.
  ⚑ *Each of the three stops read "as host" until 2026-11-06; the two sides
  below replace that reading.*
- **The two sides of a stop.** The runner can always tell where a failing call
  acted. Every call of the removal acts either on the runner's own cgroup
  directory or relative to an fd at or below the run directory. That location
  and the errno class decide the side, so each cause lands on one side by a
  check the runner already holds.
  - **Removed:** 0, ENOENT or ENODEV from any removal, open or listing.
  - **The host's,** read as host: ENOMEM, EMFILE or ENFILE wherever they arise,
    since they describe the runner's process or the kernel's memory; any errno
    other than EBUSY from a call on the runner's own directory, which is the
    opening of it, the first `rmdir` of the run directory's path, and the last
    `unlinkat` of the run directory from it (EACCES, EPERM, EROFS among them), since the run
    directory's parent is outside the run; and guard (a)'s `populated` other
    than 0 when the end path never read its own `populated 0`. `nb-ev-pop`
    reads a short read as 0 and ends the loop on it (`sys.chiral:1309-1313`),
    so it marks the run's state cell when it does. With that mark set, a member
    still alive may be one the runner's own wait missed, and the miss is the
    runner's.
  - **The run's own,** read as that run's red at its row: everything else at or
    below the run directory. That is EXDEV from any `openat2` there, a mount on
    the run directory, on a directory below it or on an interface file
    (probes 7, 8); EBUSY at a directory the scan found childless, which is a
    member, a mount placed after its check, or a child made after the scan;
    guard (a)'s `populated` other than 0 after the end path read 0, since only
    a migration raises it from zero (LXCG612109:6035, probe 15), so a process
    was moved into the run's subtree; guard (b)'s bound passed, since the
    subtree kept growing (probe 9); and every other errno there, EACCES
    included, since a program of the runner's uid can change its own
    directories' modes (probe 13).
  - **An ambiguous cause** falls by the principle. Something in the run's
    subtree that the runner cannot attribute could be the program's or another
    root process's. Either way the run is not trusted, so it reads red. A
    re-entry by a process the run had moved out, and one by an
    unrelated root process, read alike for that reason.
  - **The refusal path** has no run's side. The child never ran there, so
    nothing in the subtree is a program's, and every failed removal reads host
    (§5 row 5).
- **What a kept cgroup costs a later run.** Nothing collides. Under 2B no later
  run of this boot names it, so it reaches no later verdict through its name.
  It stays until a hand removal or a reboot, with whatever kept it: a mount and
  its contents, or a live process outside any deadline. That process escaped
  its run, which is `tool-authority/TA17`'s case (`docs/arcs/tool-authority-arc.md:221`).
  It is one descendant of the runner's own cgroup, so every ancestor runner
  meets it in its own subtree. A mount stops that ancestor's walk the same way
  and reads its run red, which is right by containment. A live member keeps the
  ancestor's run populated until the ancestor's deadline kills it. It also counts against any ancestor's
  `cgroup.max.descendants`, where one is set: on a host with a tight limit, a
  later run can meet EAGAIN at `mkdirat` and read host. That later refusal is
  outside the later run, so host is the right reading there, and the earlier
  run's red at its own row is where the fault was reported.
- **Costs:** three manifest rows, 217, 437 and 263, and their crossings; the
  dirent scan, the two reads and the loop, in the walk's own cell. One extra `rmdir` per
  run on the common path is none: the walk runs only on EBUSY.
- **Forbids:** nothing wanted. It removes whatever a contained process made
  under the run's own directory on the run's own mount, which is this run's by
  containment. By the same containment, whatever it cannot remove there is
  this run's fault.

#### 1B: a sweep of stale `chirality-run-*` at spawn (GAP-33's suggestion)
- **Costs:** the same walk plus a staleness test.
- **Forbids:** correctness. A concurrent runner's directory between its
  `mkdirat` and its `cgroup.procs` write reads `populated 0` and would be swept
  from under it, and the name's pid says nothing about ownership once the pid
  is reused. Rejected.

#### 1C: no walk, the leaf named so the ancestor can predict it
- **Costs:** none at the kernel interface.
- **Forbids:** depth. Any descendant at any depth may be a runner, and a name
  the ancestor can predict collides between two runners sharing one parent
  cgroup (the root is shared by every top-level runner, `0::/`). Rejected.

### Part 2: what a later run does about a name a dead run left

#### 2A: a bounded next name on EEXIST (PRB-126's proposal)
- **Costs:** a retry loop over `mkdirat`, a name a judge cannot derive.
- **Forbids:** nothing, and it still refuses at the bound, so a host with
  enough stale names still reads that refusal.

#### 2B: a name no other run of this boot can meet: `chirality-run-p<pid>-i<ino>`
- **Form:** after `fork` and before `mkdirat`, while the child blocks on the go
  pipe and is unreaped (`sys.chiral:1770-1785`), the parent takes
  `pidfd_open(pid)`, checks `fstatfs(pidfd).f_type` against pidfs's
  `0x50494446`, reads `st_ino` by `fstat`, and closes the pidfd. `<ino>` is that
  inode. The kernel numbers every `struct pid` from one counter, LXPIDC612109:71
  "static u64 pidfs_ino = RESERVED_PIDS;", incremented once per allocation at
  any namespace depth, LXPIDC612109:280 "pid->ino = ++pidfs_ino;", and on
  64-bit the pidfd's inode is that number (LXPIDFS612109:270, :363; FD-148 §6).
  A reused pid is a new `struct pid` and reads a new inode (probe 11). Children
  in two pid namespaces with pid 2, and one under a time namespace, read three
  distinct inodes (SPEC probe P1). cgroupfs does not outlive the boot that
  numbered them, so two directories of any runners of this boot cannot share a
  name, across pid and time namespaces included. EEXIST stays a refusal,
  `made` 0, the directory neither shared nor swept, and now means only a
  directory no runner of this boot names, a host fault (part 3). The pid stays
  in the name for a reader, as systemd-run keeps it (SDRUN:1594, :1615).
- **Precondition, refused when absent.** Before pidfs a pidfd is an anonymous
  inode and every pidfd shares one `st_ino` (LXPIDFDOPEN:120), and on 32-bit
  pidfs numbers by an IDA that frees and reuses (LXPIDFS612109:242, :265). The
  emitted target is x86-64 alone (`lib/lowering/tal/target-linux.manifest:1`),
  so the `f_type` check is the whole test: on a mismatch, or on a failed
  `pidfd_open`, `fstatfs` or `fstat` (a seccomp profile that refuses
  `pidfd_open` included), `nb-rb-cg` refuses as `se-nocgroup` with `made` 0
  and the run reads host. On such a host every run reads host,
  deterministically. There is no fallback name. A fallback to the pid alone
  would meet PRB-126 again. A fallback to the clock reading this row read until
  now would hold within one pid and one time namespace. It would be a second
  naming path with gate rows of its own, for kernels the tree does not run on:
  the one it runs on has pidfs (SPEC probe P1).
- **Costs:** three crossings, `pidfd_open` 434, `fstat` 5 and `fstatfs` 138
  (LXSYSTBL64:361, :17, :150), about 30 TAL lines in `nb-rb-cg`; its ok result
  gains the parent path and the leaf name the walk opens by (1A). `E241`'s R8
  can no longer derive the path from the pid alone; it reads its own cgroup's
  `cgroup.stat` `nr_descendants` instead, which needs no name and no listing.
- **Forbids:** finding a run's directory from its pid. Nothing in the tree
  does that today (`grep -rn 'chirality-run'` over `prog`, `tools`, `lib` finds
  only `sys.chiral`). A run on a kernel without pidfs, or under a profile that
  refuses `pidfd_open`.
- ⚑ *Read `chirality-run-<pid>-<ns>` until 2026-11-06: one `CLOCK_MONOTONIC`
  reading, unique within one pid and one time namespace from two premises no
  source pinned (FD-148 §7), with a meeting across them refused as host. The
  SPEC chose the pidfd inode (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:86-118`)
  and probe 11 tested it against a reused pid.*

#### 2C: a per-run or per-session parent directory
- **Form:** the suite, or each top-level runner, makes one directory and every
  run nests under it, so stale names from a dead session sit elsewhere.
- **Costs:** a placement step in `tools/test/run-tests.sh` or a second
  `mkdirat` per run.
- **Forbids:** nothing, and it covers only callers that adopt it: the agent
  turn (`prog/shilpa/turn.chiral`) and every sample spawn would still collide.
  The property belongs in the runtime (PRINCIPLES §4, the safe path the cheap
  one). Rejected as the primary; 2B makes it unneeded.

### Part 3: where the host verdict is given

#### 3A: a typed host count per row, kept to the tally
- **Form:** `GjCount` gains a host count; each judge's red-set builder takes
  the typed result and voids a set that holds a host row; the tally prints
  `p passed, f failed, h host`.
- **Costs:** edits to every judge's red-set builder, the 7 tracked and peel-index's, and to every future one.
- **Forbids:** nothing, and it relies on each judge not flattening a host
  refusal to text, which every judge does today. A judge that forgets reads
  red again.

#### 3B: the shared run primitive stops the judge (TAP's "Bail out!")
- **Form:** `gj-run-argv` (`gate-judge.chiral:157-167`) and the floor's
  `run-src` never return a host outcome. On `se-nocgroup`, `se-nomem`, or an
  end marked "cgroup not removed" on the host's side (1A, the two sides), they
  print one reserved line naming the cause and the errno and exit with one
  reserved code. An end marked on the run's side is no host outcome.
  `gj-run-argv` returns it as an arm of its own beside a signal and a deadline,
  which every judge reads as a failing row with its reason, and `run-src`
  returns it as `ob-ended`, as it returns a signal. A child that ended with
  that code **and** that line is itself a host stop, so the outer stops the same
  way: a mutant judge that stopped for the host voids the comparison and never
  counts as killed. That reading is made only where the floor runs a judge, at
  an entry of its own beside `gj-run-argv`, and never over a program under
  test, whose exit code and output stay its own observation; otherwise any
  program a judge runs could end its phase as HOST. `run_phase` reads HOST on
  the code and the line together, adds no tally, and so does Phase 2's inline
  block, whose test-runner reaches `run-src` (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:81`);
  the suite's last line
  reads `gate NOT RUN for a host reason` and exits non-zero. The matrix's
  `mutant_red` reads it the same way and reports the cell void, neither `RED`
  nor `green` (`tools/test/mutant.sh:167-172`). Automake's exit 99 is the
  precedent for the code (AUTOMAKE:9777).
- **Costs:** two sites in the floor, one in `run-tests.sh`, one in
  `mutant.sh`, about 60 lines. The rest of the phase's rows do not run once the
  host has failed, so they are unreported for that run.
- **Forbids:** a judge reading a host refusal as red, for every judge present
  and future, since none of them can receive one. A judge forging the line and
  the code reads HOST, which is never green, so a forgery cannot pass. What it
  can do is misattribute: a fault in a judge, a mutated judge included, that
  prints the line and exits the code reads as host where red is right, so a mutant
  whose effect is a spurious host stop cannot be scored killed by the floor.
  The program under test cannot reach the reading through its exit code or its
  output, which stay its own observation. Nor can it reach it through its run's
  cgroup, since whatever keeps that cgroup inside its subtree reads as its own
  red (1A). As root it can still act on the host outside its run, for example
  by lowering its runner's descriptor limit (probe 14). A cause placed there
  reads HOST, which is never green, and misattributes. No cgroup holds that
  route, and no row today runs a program under test without root (§5 row 9).
  ⚑ *Read "The program under test cannot reach the reading" until 2026-11-06.
  The SPEC audit found the cgroup route against it, while every failed
  removal read host
  (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md` §4).*
  `proc-spawn` itself keeps returning `se-nocgroup`, so a fixture that asks for
  the refusal (`E241`'s R4) still observes it.

#### 3C: retry the row once
- **Forbids:** seeing the fault. PRB-126 was found because the red was visible.
  Rejected.

#### 3D: none: parts 1 and 2 make the host cause rare and it stays red
- **Forbids:** the row's second clause. A fork EAGAIN, a foreign directory or an
  unwritable hierarchy still reads as a fault in what is tested.

## 5. The call

- **Chosen:** 1A, 2B and 3B, in one element. The three constrain one another:
  2B decides what 1A may meet, 1A's failure is one of 3B's causes, and 3B's
  EEXIST cause exists only because 2B leaves it to the host.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | who removes a killed runner's subtree | RESOLVED: 1A | the kernel blocks a parent on an online child and lets it go once the child is removed (LXCGROUPC:6341, :6339); `cgroup.kill` and `populated` both cover descendants (LXCGROUPC:4314, LXCGROUPS7:672); runc and systemd remove leaf first (CGRUTILS:252-253, SDCGSETUP:68-70); probes 1, 3, 4, 5; the three guards from probes 7, 8, 9 and openat2(2) |
| 2 | adding `getdents64` 217, `openat2` 437, `unlinkat` 263, `pidfd_open` 434, `fstat` 5 and `fstatfs` 138 to the manifest, 44 rows to 50 | RESOLVED | ⚑ *Read 217 and 437 alone until 2026-11-06; 263 is 1A's fd-relative removal and 434, 5 and 138 are 2B's name (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:129-132`).* `E241` widened the set by four rows with the widening named in the commit (`E241` SPEC `:139-142`); who may widen in general stays `syscall-custody/SC4`'s (`docs/arcs/syscall-custody-arc.md:179`) |
| 3 | a bounded next name or a name that cannot collide | RESOLVED: 2B, by the pidfd inode | a name no later run can meet beats a loop with a bound that can still be reached, under PRINCIPLES §4 (`PRINCIPLES.md:124-133`); of two such names, the one no run of this boot can meet beats the one no run of one pid and time namespace can meet: one kernel counter (LXPIDC612109:71, :280), the pidfd's inode on 64-bit (LXPIDFS612109:270, :363), SPEC probe P1, probe 11; systemd-run names by its pid plus that id (SDRUN:1594, :1615) |
| 4 | where the host verdict is given, and whether the suite gets a third end | RESOLVED: 3B | the ruling at `records/author-calls.md:731` reads a host without the hierarchy as a refusal and never a pass; HOST is that refusal, never green, exit non-zero; the shared site keeps every judge from flattening it (§4 3A's failure); TAP14:615-616, AUTOMAKE:9735, :9777 |
| 5 | a removal that fails after the child ran | RESOLVED: a mark on the end carrying its side. Kept inside the run's subtree, it is that run's red at its row. Kept outside it, it reads host (§4 1A, the two sides). ⚑ *Read "a mark on the end, read as host" until 2026-11-06* | the row's own claim, that a phase reads red only for a fault in what it tests, holds only if a cause inside the run's subtree is the run's. The runner tells the sides apart by where the failing call acted, and an ambiguous cause in the subtree reads red, since a run the runner cannot vouch for is not trusted (probes 13 to 15; LXCG612109:6035). GDB's split of a known failure into the project's own (`KFAIL`) and the environment's (`XFAIL`), FD-32 (`records/findings.md:505`), is the precedent for splitting by cause. The child ran and its effects happened, so `se-nocgroup` (a refusal, the child never ran) would invite a retry of a side-effecting command; `E241`'s nested `timed-out (end ExitStatus)` (`E241` SPEC `:216-217`) is the precedent for an arm around an end. On the refusal path a removal that fails carries a second cause and leaves a directory, so `SpawnErr` gains a fifth arm, `se-cgroup-kept`, holding the first cause and the removal's, and the result is read (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:77`) |
| 6 | the runner's own death mid-run: SIGKILL leaves its directory, and its child runs on with no deadline | DEFERRED(`tool-authority/TA17`) | TA17 owns the run's tree as a value the runner holds, with kill-on-close named as its owed research (`docs/arcs/tool-authority-arc.md:221`). Under 2B the directory a dead top-level runner leaves cannot reach any later verdict through its name; nothing removes it until a reboot or a hand `rmdir`, and its child runs on. A nested runner's death is covered by its ancestor under 1A. The case is live in the tree: the matrix runs each phase under `timeout 600` (`tools/test/mutant.sh:169`), whose expiry signals the phase's top-level judges. TA17's row does not yet name this case, so the deferral is recorded there when this design mints |
| 7 | the eleven stale directories on this host | RESOLVED: left alone | they are PRB-126's evidence; under 2B they collide with nothing. Removing them is a hand `rmdir` of the child, then the parent |
| 8 | `E241`'s unbuilt step 4: R8 derives the path from the pid, and the host precondition reads red | owed: a `revisit` of `docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md` against this design once it mints | R8 reads `nr_descendants` of its own cgroup instead; the precondition reads HOST (`E241` SPEC `:339`, `:344-347`) |
| 9 | a root program under test acting on the host outside its run: its runner's limits, an ancestor cgroup's files, the hierarchy's mount | OPEN, owned by `tool-authority/TA18` (`docs/arcs/tool-authority-arc.md:222`, opened 2026-11-07): a `tool-authority` row is owed | a cause placed there reads HOST, never green, and misattributes the program's fault (probe 14). No cgroup holds it, and nothing in the tree runs a program under test without root. A child escaping its run's cgroup by a `cgroup.procs` write, which re-entry needs (probe 15), is `tool-authority/TA17`'s descendant escape (`docs/arcs/tool-authority-arc.md:221`) |

No NEEDS-AUTHOR. Row 9 has no owning row, and §6 names it for the author. Row 4 changes what the suite can print, and §6 lists it for
the author to see.

## 6. The mint packet

- **Elements:** one. The three parts constrain one another (§5). It extends
  `E241` and touches `E208`'s floor at one site; neither is re-minted.
- **Band:** none. Lane A's `E184-E189` is spent; the arc mints the next free
  number tree-wide (`docs/decisions/decision-lane-split.md:60-62`, `:76`).
  `E256` is the last minted at `7338cc08` and still at `9f382575`.
- **Catalog row:**
  `| E<NN> | **A run's cgroup removed on every path, and a host refusal its own verdict.** The surviving runner removes its run's subtree leaf first after populated 0 (getdents64 217), bounded by its descendant count and kept to its own mount (openat2 437, RESOLVE_NO_XDEV), the run's name chirality-run-p<pid>-i<ino>, the child's pidfd inode (pidfd_open 434), cannot be met by any other run of this boot, and a kernel without pidfs refuses the run, and the shared run primitive stops a judge with a reserved code and line on a host refusal, never ok, never green, voiding a mutant's comparison | law | runc RemovePath and systemd cg_trim (leaf-first removal); systemd's RECURSE_DIR_SAME_MOUNT; systemd-run's run-p<pid>-i<id>; Automake's hard error and TAP's Bail out! | published-pattern | Closes PRB-126 and GAP-33. LXCGROUPC:6339-6341 and :4314 make the outer's single rmdir fail after a nested kill, which sys.chiral:1982 discards; FD-32 and AUTOMAKE:9777 give the third verdict. The runner's own death is TA17's | SH |`
- **Ledger row:**
  `| E<NN> | run-bounded | design | **A run's cgroup removed on every path, and a host refusal its own verdict.** Leaf-first removal by the surviving runner, bounded and on its own mount, a name no other run of this boot can meet by the child's pidfd inode, a HOST stop at the shared run primitive | enforcement/N68, E241, E208, PRB-126, GAP-33 | SH |`
- **Size and plan,** basis `E241`'s measured steps (`526cab94`: about 260 TAL
  lines for the core; `e299c0e5`: about 40 for five crossings):
  1. **The core.** `sys.chiral`: `nb-sys-getdents64`, `nb-sys-openat2`,
     `nb-sys-unlinkat-dir`, `nb-sys-pidfd-open`, `nb-sys-fstat-ino` and
     `nb-sys-fstatfs-type` with their `sys-row`s 217, 437, 263, 434, 5 and 138;
     the dirent scan and the leaf-first
     loop with its three guards (§4 1A); both `rmdir` sites (`:1982`,
     `:2015`) call it and check it; `nb-rb-cg`'s name becomes `-p<pid>-i<ino>`,
     refusing without pidfs; `nb-wait` decodes the removal mark.
     `lib/runtime/proc.chiral` gains the end's arm and `SpawnErr`'s fifth, and
     every `case` over those sums gains them in the same commit (`gate-judge`,
     `test-floor`, `prog/shilpa/turn.chiral`'s copy, the samples), the
     discipline `E241` step 2 followed. About 310 TAL lines and 50 chirality
     lines. L.
  2. **The host stop.** `gj-run-argv` and `run-src`, the reserved line and
     code; the child-boundary reading at the floor's judge-running entry only;
     `run_phase` and the last line of `tools/test/run-tests.sh`, after the
     agent now holding that file releases it; `mutant_red` in
     `tools/test/mutant.sh`. About 50 chirality lines and 30 shell lines. S.
  3. **The gate.** A phase of its own on `E208`'s floor, each rule with a run
     mutant: a killed nested run leaves `nr_descendants 0` in the judge's own
     cgroup (mutant: the walk dropped); stale `chirality-run-<pid>` names for
     the next 64 pids, made inside the judge's own cgroup, are not met (mutant:
     the name back to the pid alone); two runs carry distinct ids, the second
     greater (mutant: the id a constant); a host refusal through `gj-run` stops the
     judge with the reserved code and the suite reads HOST (mutants: host read
     as a fail, and as a pass); a mutant judge that stops for the host voids the
     outer's comparison (mutant: its stop counted as a kill); a program under
     test that prints the line and exits the code reads as its own exit (mutant:
     the boundary reading at `gj-run-argv`); a nested run that leaves a tmpfs
     mounted on a directory in its subtree stops the walk on the run's side and
     the tmpfs keeps its directories (mutant: `RESOLVE_NO_XDEV` dropped); a
     judge whose program under test leaves that mount reads the row red and does
     not stop (mutant: the run's side read as host); a cause outside the run
     after the child ran stops the judge HOST (mutant: the host's side read as
     the run's); a mount the host refuses stops the judge HOST.
     ⚑ *Read "stops the walk as host", with no row for either side's reading
     at the judge, until 2026-11-06.* ⚑ *Read "run only where the host lets
     the fixture mount and otherwise reported not run" until 2026-11-06; a row
     not run inside a green phase is what `records/author-calls.md:731` refuses
     (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:84`).*
     About 230 lines and fixtures, beside the size `E241` step 4 estimated. M.
- **What the rebuild and census owe.** Step 1 edits `sys.chiral` and the
  manifest, which reach `prog/compiler.prog` through `sys-linkage.chiral`,
  `compile-emit.chiral` and `compile-all.chiral` (`E241` SPEC §2, the build
  closure row). It owes the C4 recipe (`docs/definitions/working-discipline.md:15-50`)
  with the first agreement predicted at `C2 == C3`, since the native library
  every output carries grows; `E241` measured exactly that at each of its three
  steps (`e4257f04`, `526cab94`, `34af25cc`). Every emitted ELF carries the
  native library (`compile-emit.chiral:349` appends `link-lib`, which holds `sys-lib`, to every image), so the root census (`E256`'s, `grep -rl '^(def compile-main'
  lib prog`) is predicted to move every root's bytes with 0 new refusals and
  every sample run matching; a root that keeps its bytes is a finding. Phase 25's
  R6 byte-identity pin moves in a follow-on commit, the precedent at `c8e7bc24`,
  `1e62c68f`, `b21e2e53`. Phase 5 counts 50 manifest rows. Step 2 is outside the
  compiler's closure (`gate-judge`, `test-floor`, `run-tests.sh`) and owes no
  rebuild unless step 1's arm reaches it.
- **Owed outward:** a `research` run pinning CGRUTILS, SDCGSETUP, SDRUN, KFSDIR,
  getdents(2), openat2(2) and v6.12's `kernel/cgroup/cgroup.c` at the commits
  and hashes in §2 into `.planning/sources/`,
  with an `FD` row, before the SPEC cites them. ⚑ *Paid by FD-148
  (`records/findings.md:4959`). Owed still, before the SPEC's step 2 is
  built: a pin of `PID_FS_MAGIC` and of the first kernel whose pidfs numbers
  by the 64-bit counter (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:395-397`).*
- **The build plan is the SPEC's §3** (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md:159-323`),
  which lands the host stop before the core and gates in Phase 59.
- **For the author, plainly.** The suite gains a third ending. Besides passed
  and failed, a run can end "not run for a host reason", which exits non-zero
  and is never green. Today that case reads as a red test. A program under
  test that leaves its own cgroup behind, for example a mount left inside it,
  reads as its own red test and never as "not run". One route stays open with
  no row to close it. A program under test running as root can act on the
  machine outside its own run, for example by lowering its runner's file
  limit. The result then reads "not run" where red is right. It can never read
  as passed. Closing that route means running programs under test without
  root, and no row owns that yet (§5 row 9).
- **Related:** [[arcs/enforcement-arc]], [[arcs/parts/enforcement-N52]],
  [[elements/specs/E241-bounded-run-one-core-sys-SPEC]],
  [[elements/specs/E208-gate-judge-floor-adopted-native-SPEC]],
  [[arcs/tool-authority-arc]], [[records/findings]], [[banks/verification]].
