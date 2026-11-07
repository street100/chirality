---
row: enforcement/N52
arc: enforcement
title: the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56)
kind: primitive
origin: new
req: 5, 6
status: draft
updated: 2026-10-05
---

# enforcement/N52: the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56)

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a child that `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`)
  starts ends by its deadline, every descendant with it, and the caller reads
  one of three outcomes (exited, signaled, timed out) with stdout and stderr
  returned apart.
- **Rulings it carries:** option (B) at `records/author-calls.md:703` seats the
  row here, requirements 5 and 6. The grace is typed at `:730`, and a child the
  tree cannot type takes a configurable grace whose default is the strongest
  common published default. The kill is cgroup v2 `cgroup.kill` at `:731`, and a
  host with no writable cgroup v2 hierarchy gets a named refusal under `:553`.
- **Serves:** requirement 5 of [[arcs/enforcement-arc]], "Chirality's own
  tooling is chirality's" (`docs/arcs/enforcement-arc.md:319`). `gj-run` judges
  a mutant natively only if the native spawn can stop it. Requirement 6, "Every
  gate row names a mutant that is actually run" (`:376`), is served because a
  mutant that loops goes red at its deadline instead of hanging the gate.
- **Goal:** [[goals/enforcement]] conditions 5 and 4. Condition 5 is
  "Chirality's own tooling is chirality's" (`docs/goals/enforcement.md:61`).
  Condition 4 is "A passing gate means the property holds" (`:52`).
- **Consumers, each another row's work:** `E208`'s `gj-run`, whose step 3 waits
  on this row (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`),
  and `concurrency/CC6`'s fixture child, which completes "under a timeout"
  (`docs/arcs/concurrency-arc.md:152`).

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/port]], "a typed crossing in a process's membrane"
  (`docs/banks/INDEX.md:29`). A child run is the crossing `raw-proc-spawn`, and
  `docs/banks/port.md:357` names `spawn-in-pty` as the other spawning crossing in
  the live registries. [[banks/runtime]] places `poll.chiral` and `proc.chiral` among what
  `lib/runtime/` holds (`docs/banks/runtime.md:81`). Neither bank names a
  deadline, a kill or a cgroup, so no shard of this row's new half is banked.
- **Ledger:** `E33` reads `built`, "Process model: spawn (fork/execve/clone)"
  (`docs/elements/ledger.md:197`). `E208` reads `design` (`:479`).

Measured 2026-10-05 at the cited lines.

**The spawn path.**

| what exists | where | rung | reached by |
|---|---|---|---|
| `nb-run-cmd`: two `pipe2`, one `fork`, the child arm into `nb-cmd-child`, the parent closing both write ends, reading an 8-byte exec-error word, then `nb-drain` on the stdout fd to EOF and `nb-sys-wait4` | `lib/lowering/tal/sys.chiral:1142-1220`; `fork` at `:1183`, drain at `:1201`, reap at `:1205` (and `:1217` on the exec-error arm) | IMPLEMENTED | `raw-proc-spawn` through `crossing-wraps.chiral:54` |
| `nb-cmd-child`: `dup2` of the stdout pipe onto fd 1 only, three `close`s, `execve`, and on failure the errno written to the error pipe and exit 127. It calls neither `setsid` nor any rlimit | `sys.chiral:1221-1237`; the `dup2` at `:1224`, `execve` at `:1228` | IMPLEMENTED | `nb-run-cmd`'s child arm |
| `nb-sys-wait4`: `wait4(pid, *status, 0, NULL)`, options a constant 0, so it blocks until the child exits | `sys.chiral:433-439`, the constant at `:436`, the syscall at `:438` | IMPLEMENTED | `:465`, `:1205`, `:1217` |
| `nb-sys-poll`: `poll` nr 7 over a pollfd cell with a timeout | `sys.chiral:302-306`, registered at `target-linux.manifest:38` | IMPLEMENTED | no call site in `sys.chiral`, where it appears only in the `sys-lib` list at `:1339`. Above the membrane `poll-fds` (`lib/runtime/poll.chiral:81-92`) reaches it through the `nb-poll` wrap (`crossing-wraps.chiral:24`), with a `revents` decode at `poll.chiral:32`. No spawn path calls either |
| `nb-sys-setsid`, nr 112 | `sys.chiral:569-572`, manifest `:58` | IMPLEMENTED | `nb-spawn-in-pty`'s child only (`:700`) |
| `nb-wait`: decodes the status word the spawn already reaped | `sys.chiral:1301-1306` | IMPLEMENTED | `wait` through `crossing-wraps.chiral:55` |
| `nb-signal`: `rt_sigaction` nr 13 with a handler of 0 (`SIG_DFL`) or 1 (`SIG_IGN`) | `sys.chiral:581-595`, manifest `:61` | IMPLEMENTED | `signal` through `crossing-wraps.chiral:56` |

**The other `fork` sites.** `nb-sys-fork` is defined at `sys.chiral:423-426`
and called at three sites: `nb-run-elf` (`:452`), `nb-spawn-in-pty` (`:696`)
and `nb-run-cmd` (`:1183`). `nb-run-elf` (`:450-470`) forks, runs
`nb-sys-exec-elf` in the child, and reaps with the same blocking
`nb-sys-wait4` (`:465`), returning byte 1 of the status. A child killed by a
signal carries the signal in the low byte and 0 in byte 1, so it reads as exit 0
there. It is reached as `run-elf`
(`crossing-wraps.chiral:22`), declared once at `lib/evidence/test-floor.chiral:85`
and called at `:120`.

**The surface the caller sees.** `Child` holds one stream, "io: captured stdout
bytes (not linear)" (`lib/runtime/proc.chiral:33`). `ExitStatus` is `exited` or
`signaled` (`:42-43`), with no third arm. `wait` takes no deadline (`:117`).
`raw-proc-spawn` is the extern at `:110`, and `:108-109` still name a Python
binding and `sys-tal.chiral`, both stale ([[decisions/decision-child-run-deadline]]
§8 lists them).

**Callers of the spawn** (`grep -rn` over `lib`, `prog`, `tools`, 2026-10-05):

| caller | where |
|---|---|
| `proc-spawn` over `raw-proc-spawn` | `lib/runtime/proc.chiral:124-129` |
| `run-filter` over `proc-spawn` | `proc.chiral:136-148` |
| a `python3 -m unittest` harness | `lib/evidence/harness.chiral:12` |
| the sample | `prog/samples/a5_proc_spawn.prog:11` |
| `shilpa`'s own copy of the extern, run as `/bin/sh -c` | `prog/shilpa/turn.chiral:46`, `:63` |

`tools/` holds no caller.

**The registered set.** `target-linux.manifest:22-61` holds 40 rows. `poll` 7
(`:38`), `fork` 57 (`:52`), `wait4` 61 (`:53`), `setsid` 112 (`:58`),
`clock_gettime` 228 (`:42`) and `rt_sigaction` 13 (`:61`) are present. `kill`
62, `rmdir` 84, `setpgid` 109, `waitid` 247, `mkdirat` 258, `unlinkat` 263 and
`pidfd_open` 434 are absent: a `grep -nE` for each number over the manifest
matches only `13` and `228`. The set is enforced on every compile by
`ck-tiprog linux-syscalls image` (`lib/lowering/compile-emit.chiral:353`),
which refuses emit with "E76 chokepoint REFUSED emit".

**The build closure.** `sys.chiral` is imported by
`lib/lowering/tal/sys-linkage.chiral:22`, which `compile-emit.chiral:17`
imports, which `lib/lowering/compile-all.chiral:15` imports, which
`prog/compiler.prog:13` imports. Editing `sys.chiral` changes the compiler's
closure, so the build rule's C4 rebuild applies to the implement stage.

**Signal dispositions.** One program sets one: `(signal 1 1)`, `SIG_IGN` on
SIGHUP (`prog/scriba/scriba-main.prog:20`). A `grep -rn` for `nb-signal`,
`sigaction`, `SIG_IGN` and `SIGCHLD` over `lib` and `prog` finds only that call,
the definition and its wrap.

**The host.** Measured 2026-10-05 in this sandbox: kernel `6.12.109`,
`/sys/fs/cgroup` is `cgroup2fs`, `/proc/self/cgroup` reads `0::/`, and a `mkdir`
under the root produced a directory holding a `cgroup.kill` file, removed again
with `rmdir`. This repeats the 2026-10-04 measurement at
`records/author-calls.md:731`. No file under `lib` or `prog` names `cgroup`.

**Prior art, pinned.** FD-100 (`records/findings.md:3714`) finds six runners
agree on one shape: a deadline held in the parent, a group kill, a reap that
tells exited from signaled, and both pipes drained together by `poll` or one
reader per pipe. It leaves the deadline clock, the pidfd source and the grace
unsettled (its §7). FD-114 (`:4007`) answers each of those with its conditions.
`cgroup.kill` reaches a descendant that left the group (its §2, `LXCGROUPV2:1055-1059`).
A `pidfd_open` after `fork` is race-free only while SIGCHLD is not `SIG_IGN`
(its §4, `LXPIDFDOPEN:143-162`). The published graces run from 0 to 90 s (its
§5): coreutils none, nextest 10 s, Go 5 s or a tenth of the timeout, Kubernetes
30 s, systemd 90 s. No pinned runner uses `cgroup.kill` for a test child (its
§7). That half has no outside precedent beyond the kernel document and
systemd's `control-group` mode.

## 3. The delta

§2 finds the fork, the pipe, the exec-error channel, the reap, `poll`, `setsid`
and `clock_gettime` built and registered. What they do not yet do:

| # | missing | where §2 shows the gap |
|---|---|---|
| 1 | **A deadline.** Nothing on the spawn path reads a clock or passes a timeout. The parent blocks in `nb-drain`, then in a `wait4` whose options are a constant 0 | `sys.chiral:1201`, `:436-438` |
| 2 | **A stderr stream.** The child redirects fd 1 only, so the spawn needs a third pipe and a second `dup2`, and `Child` needs a second field | `sys.chiral:1224`, `proc.chiral:33` |
| 3 | **One loop over both pipes.** `nb-sys-poll` is built and no spawn path calls it. Its one caller, `poll-fds`, sits above the membrane, and the core is TAL, so the core calls `nb-sys-poll` directly and `poll-fds` is unchanged; its `revents` decode is the precedent for the loop's bit tests. The drain must become a `poll` loop that returns stdout and stderr apart and recomputes the remaining time each pass | `sys.chiral:302-306`, `:1339`; `lib/runtime/poll.chiral:32`, `:81-92` |
| 4 | **A cgroup per child.** Nothing names a cgroup. The run must find its own cgroup, create a child cgroup, place the child in it before `execve`, write `1` to `cgroup.kill` at the deadline, and remove the directory after the reap | no match for `cgroup` under `lib`, `prog` |
| 5 | **The refusal.** A host with no writable cgroup v2 hierarchy must get an outcome that names the missing hierarchy. No fallback to a group kill, per `records/author-calls.md:731` | none today |
| 6 | **The first signal and the typed grace.** No call sends a signal to a child. The type `:730` reads, whether a child holds a handler for the first signal, has no carrier in the tree, so the grace parameter, its default and the place the type lives are all new | `kill` 62 absent from the manifest |
| 7 | **A third outcome.** `ExitStatus` has `exited` and `signaled` only, and `nb-wait` decodes a status the spawn already took. Timed out becomes its own arm, distinct from a child that died of `SIGKILL` for another reason | `proc.chiral:42-43`, `sys.chiral:1301-1306` |
| 8 | **The `nb-run-elf` path** (answer 1 below). The same unbounded reap, plus a decode that reads a signaled child as exit 0 | `sys.chiral:450-470`, `:465` |
| 9 | **Registry rows.** At least `kill` 62, `mkdirat` 258, and one of `rmdir` 84 or `unlinkat` 263, added by this row to the registry `syscall-custody/SC1` holds (answer 3 below) | `target-linux.manifest:22-61` |
| 10 | **Copies and comments.** `turn.chiral` holds its own copy of the extern and the layout, and `proc.chiral:108-109` names a Python binding | `prog/shilpa/turn.chiral:46`, `proc.chiral:108-109` |

The grace default is also new. FD-114 §5 gives five published numbers and no
rationale except Go's, and this design owes the derivation `:730` asks for.

**Verdict:** a real delta. The new half is items 1 and 3 to 7, none of them
partly built. Items 2, 8, 9 and 10 change shards that exist.

> An empty delta is a real result and the most valuable one this stage produces.
> If §2 finds the work built, say so here, write `closed by §3` into §4 and §5,
> mint nothing, and name the shards that cover it.

## 4. The shapes

**Preface: four of the row's open questions, answered from §2.** Questions (5)
to (7) are left for the shapes.

1. **`nb-run-elf`'s reach. The bound reaches it.** It is the tree's other
   fork-and-reap, and it has the same blocking `wait4` (`sys.chiral:465`)
   under the test floor's `run-elf` (`lib/evidence/test-floor.chiral:85`,
   `:120`). Its decode reads byte 1 of the status (`sys.chiral:466-468`), so a
   child killed by a signal returns 0, the code a clean exit returns. A
   deadline added to `nb-run-cmd` alone would leave the floor that runs every
   test ELF unbounded, with a signal death that reads as success. The deadline,
   cgroup, kill and reap belong in one core that both runners call. Whether
   `run-elf`'s `(=> Bytes I64)` gains timed-out and signaled arms in this row
   is a cost each shape states. A shape that leaves it out names the roster
   row that takes it.
2. **`RLIMIT_STACK`. Kept, by not touching it.** The E208 SPEC measures the
   limit inherited across `fork` and `execve` and the spawn path setting none
   (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:531-542`).
   This row adds no `setrlimit` or `prlimit` call. Moving the child into a
   cgroup changes its cgroup membership only, so the inherited stack limit
   still reaches the child and its descendants. The cgroup gets no `memory.*`
   or `pids.*` limit either. A limit the gate sets is a separate row's.
3. **The syscalls owed to `syscall-custody/SC1`, and the order.**

   | number | name | why | needed |
   |---|---|---|---|
   | 62 | `kill` | the first signal, whenever the grace is above 0, which the untyped default always is | always |
   | 258 | `mkdirat` | the child's cgroup | always |
   | 84 or 263 | `rmdir`, or `unlinkat` with `AT_REMOVEDIR` | removing the cgroup after the reap. One of the two, picked in the shapes | always |
   | 434 | `pidfd_open` | an exit event `poll` can wait on after both pipes close while the child lives (FD-100 §4) | on one branch |
   | 247 | `waitid` | a `P_PIDFD` reap. `wait4` 61 on the pid serves the same reap | optional on that branch |
   | 109 | `setpgid` | not needed: `setsid` 112 is registered (`target-linux.manifest:58`) and the cgroup carries the kill | no |

   The cgroup files themselves (`/proc/self/cgroup`, `cgroup.procs`,
   `cgroup.kill`) are read and written through `openat` 257, `read` 0 and
   `write` 1, all registered (`target-linux.manifest:22-47`). A non-blocking
   reap is a second crossing on number 61 with `WNOHANG` as its options
   constant, a sibling row on an existing number, the pattern `nb-sys-open-rw`
   and `nb-sys-open-create` already follow on 257 (`:36-37`).
   No wait is owed. `syscall-custody/SC1` is `built` as `E76`, and its row
   carries no work item for these numbers (`docs/arcs/syscall-custody-arc.md:176`),
   so a wait on it would wait on nothing. The ruling puts the rows in this row:
   `N52`'s design "adds `mkdirat` and the cleanup syscalls to
   `syscall-custody/SC1`'s rows" (`records/author-calls.md:731`). The
   manifest's annotated rows name the element each came in with: `E121` at
   `target-linux.manifest:25`, A2's `pipe2` at `:54`, T1 at `:58-60`. The
   implement adds the three `sys-row`s in the commit that adds their
   crossings, and the compiler holds the pairing: every compile runs
   `ck-tiprog linux-syscalls image` and refuses an image whose crossing issues
   an unregistered number, "E76 chokepoint REFUSED emit"
   (`lib/lowering/compile-emit.chiral:353`). Who may widen the set is
   `syscall-custody/SC4`'s open question (`docs/arcs/syscall-custody-arc.md:179`),
   so the commit names the widening. [[decisions/decision-child-run-deadline]]
   refuses the substitute, a kill left in shell, as a stand-in (`:74-79`).
4. **SIGCHLD set to `SIG_IGN`. Never, today.** The one disposition any program
   sets is `SIG_IGN` on SIGHUP (`prog/scriba/scriba-main.prog:20`), and a
   `grep -rn` for `nb-signal`, `sigaction`, `SIG_IGN` and `SIGCHLD` over `lib`
   and `prog` finds nothing else (§2). `nb-signal` zeroes `sa_flags`
   (`sys.chiral:581-584`), so `SA_NOCLDWAIT` is never set either. The runner is
   the only waiter for its child's pid. So the three conditions FD-114 §4 names
   for a race-free `pidfd_open` after `fork` hold in every program the tree
   compiles today. Nothing keeps them holding: `signal` is a general crossing
   (`crossing-wraps.chiral:56`), and one `(signal 17 1)` in a program that also
   spawns would break the guarantee. The pidfd branch therefore owes a guard,
   either a refusal at the spawn or `CLONE_PIDFD` through `clone3` 435. The
   shapes price both.

The tree does not settle the shape. Preface answer 1 says the bound belongs in
one core, and [[decisions/decision-child-run-deadline]] §7 says in place makes
the bounded run the only routine (`:102-106`), yet `:261` of that decision
records that `E` left `nb-run-elf` unbounded and the ruling at
`records/author-calls.md:703` names `nb-run-cmd` alone. Two structures stand,
and inside them three mechanism choices that questions (5) to (7) name.

### Shape A: one bounded core, both runners call it

- **Form:** a new TAL routine in `sys.chiral`, here called `nb-run-bounded`,
  owns the whole run. It takes an exec mode (an argv packet for `execve`, as
  `nb-run-cmd` builds at `:1142-1180`, or ELF bytes for `nb-sys-exec-elf`, as
  `nb-run-elf` runs at `:459`), a deadline, a grace, a capture flag and the
  cgroup mount root. In order:
  1. read `/proc/self/cgroup`, refuse unless the line opens `0::`, and
     `mkdirat` a child cgroup `<root><own>/run-<n>` beside nothing else. A
     failed read or `mkdirat` is the `refused` outcome naming the path and the
     errno, under `records/author-calls.md:731`;
  2. three `pipe2` (stdout, stderr, the existing exec-error word) and a fourth,
     the go pipe; `fork`;
  3. the child reads one byte from the go pipe, `dup2`s stdout and stderr when
     capturing, closes the rest and execs by mode. A read that returns no byte,
     because the parent closed the pipe, is `exit_group` 127 with no exec;
  4. the parent writes the child's pid to the new cgroup's `cgroup.procs`
     (`LXCGROUPV2:275`), then writes the go byte. A failed write is `refused`.
     The held child is then still in the runner's own cgroup, so a
     `cgroup.kill` on the new one would reach nothing and one on the runner's
     would kill the runner. The parent closes the go pipe instead, the child
     reads no byte and exits without exec, and the parent reaps it and removes
     the empty cgroup before it returns;
  5. one `poll` loop over stdout, stderr and the open `cgroup.events` fd. Each
     wake reads `clock_gettime` 228 and recomputes the remaining time, as
     CPython's `endtime` loop does (FD-114 §3, `PYSUBPSRC:2242-2262`). The loop
     ends when `cgroup.events` reads `populated 0` (`LXCGROUPV2:422-427`) or the
     deadline passes;
  6. at the deadline, with a grace above 0, `kill(pid, SIGTERM)` and a second
     `poll` on `cgroup.events` bounded by the grace; then `1` to `cgroup.kill`
     (`LXCGROUPV2:1055-1059`) and a wait for `populated 0`. No event marks the
     direct child's own exit while a descendant lives: `populated` reports the
     whole sub-hierarchy (`LXCGROUPV2:422-427`) and a pipe stays open while any
     holder lives, so that run ends at its deadline as `timed-out`, the cost
     below;
  7. `wait4` with options 0 on a pid that is already a zombie, `rmdir` 84 on
     the cgroup (the document's own removal, `LXCGROUPV2:293`), and one outcome
     word: `exited c`, `signaled s`, `timed-out` carrying the direct child's
     status read after the kill, or `refused`, with both streams. `refused`
     is a new `SpawnErr` arm, `se-nocgroup (path Str) (errno I64)`, beside
     `se-noexec` (`lib/runtime/proc.chiral:20-23`), so it returns through
     `sp-err` as an exec failure does, and an exec failure stays `se-noexec`.
     `E208`'s `gj-run` sum (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:58-61`)
     then meets the four one to one: `exited` is `gj-ran`, `signaled` is
     `gj-signaled`, `timed-out` is `gj-timed-out`, and `refused` arrives in
     `gj-spawn-err (e SpawnErr)`, the arm that SPEC gives a failed spawn
     (`:367-368`).
  `nb-run-cmd` becomes a wrapper passing mode argv and capture on.
  `nb-run-elf` becomes a wrapper passing mode ELF and capture off, and its
  extern `run-elf` (`lib/evidence/test-floor.chiral:85`) returns that sum in
  place of `I64`. Its one call site, `run-src` (`:120`), maps `signaled` and
  `timed-out` onto `ObsR` (`:106-110`) as arms of their own.
- **Mechanism choices inside A:**

  | choice | taken | refused, and why |
  |---|---|---|
  | placement | the parent writes `cgroup.procs` while the child waits on the go pipe | `clone3` with `CLONE_INTO_CGROUP` (`LXCLONE:384-392`): number 435, a `struct clone_args`, a cgroup directory fd, and a fourth fork form for `concurrency/CC2`'s child-arm check (`docs/arcs/concurrency-arc.md:148`) to meet |
  | exit event | `cgroup.events` in the `poll` set: `read` 0, `openat` 257 and `poll` 7, all registered | `pidfd_open` 434 and `waitid` 247: two numbers, and preface answer 4's SIGCHLD guard. A pidfd reports the direct child only, and a descendant holding a pipe would still keep the drain open (FD-114 §2, `GOEXEC:311-312`) |
  | removal | `rmdir` 84 | `unlinkat` 263 with `AT_REMOVEDIR`: the same effect with a flag word to get wrong |
  | first signal | `kill` 62 on the direct child's pid, safe from reuse because the runner is its only waiter and reaps after the kill (preface answer 4) | a signal to every pid read from `cgroup.procs`: each read races a fork, and `cgroup.kill` already reaches them |

- **Costs:** three registry rows, 62, 258 and 84, added by this row. One
  routine of about four times `nb-run-cmd`'s 79 lines (`sys.chiral:1142-1220`).
  `run-elf`'s type and `ObsR` change, so `E168`'s floor
  (`lib/evidence/test-floor.chiral`) is edited by this row. Every run spends a
  `mkdirat`, two `cgroup` file writes and an `rmdir`. The run is the tree of
  processes: a child that leaves a background process behind runs to its
  deadline and reads `timed-out`, with its own exit status carried.
- **Forbids:** an unbounded fork-and-reap anywhere in `sys.chiral` other than
  `nb-spawn-in-pty` (`:696`), whose child is a terminal session and outside this
  row. A signal death read as exit 0. A run on a host with no writable cgroup v2
  hierarchy. All three are wanted: the first two are the row's obligation and
  the third is `:731`.

### Shape B: `nb-run-cmd` alone, `nb-run-elf` owed to a named row

- **Form:** the steps of A built into `nb-run-cmd` itself. `nb-run-elf`
  (`sys.chiral:450-470`) keeps its blocking `wait4` and its byte-1 decode, and
  a new roster row on [[arcs/enforcement-arc]] takes them, written by a
  `revisit` of the arc before this row mints.
- **Costs:** fewer files now: `test-floor.chiral` and `ObsR` are untouched, and
  `run-elf` keeps `(=> Bytes I64)`. The second runner later repeats the cgroup,
  `poll` and kill code or factors it out then, which is A's work done twice with
  a second `C4` rebuild of the compiler's closure.
- **Forbids:** nothing the row asks for. It leaves allowed what preface answer 1
  measured: every test ELF the floor runs (`lib/evidence/test-floor.chiral:120`)
  stays unbounded, and a child killed by a signal still reads 0, the code of a
  clean exit. `gj-run` would judge mutants under a deadline while the floor
  beneath it runs without one.

### What both shapes share

- **The build rule.** `sys.chiral` is in the compiler's closure (§2, the chain
  ending at `prog/compiler.prog:13`). The implement builds `C1` from
  `bin/chirality-bin`, `C2` from `C1`, compares, promotes, and stops at `C4`
  (`docs/definitions/working-discipline.md:15-50`). The routine names and the
  new wrapper labels sit in the native library every output carries, and `C1`'s
  copy was emitted by the old compiler, so the first agreement may be
  `C2 == C3`. The commit names which held.
- **The registry rows.** The `sys-row`s for 62, 258 and 84 land in
  `target-linux.manifest` in the commit that adds their crossings. Without
  them every compile refuses the image with "E76 chokepoint REFUSED emit"
  (`lib/lowering/compile-emit.chiral:353`), and nothing stands in.

### The three open questions the shapes turn on

5. **Where the typed "answers the first signal" fact is carried. A field on the
   run, filled from the tree.** The run takes a closed sum `Grace`: `g-none`, a
   child known to hold no handler for SIGTERM; `g-cleans ms`, a child typed as
   cleaning up; `g-untyped`, a child the tree cannot type, which the core reads
   as the run's grace parameter at its default. Neither other carrier holds the
   fact. `nb-signal` installs only `SIG_DFL` or `SIG_IGN`
   (`sys.chiral:581-595`), so no program the tree compiles can hold a handler:
   it dies at SIGTERM, or ignores it and dies at `cgroup.kill`, and a grace
   helps neither. So a tree-built child is `g-none` whether or not its port set
   holds `signal`, and the port set adds no information a run could use. The
   caller that compiled the child fills the field: `run-src` passes `g-none`.
   An external ELF, and `/bin/sh -c` in `prog/shilpa/turn.chiral:63`, is
   `g-untyped`. `g-cleans` has no inhabitant among compiled programs until
   `nb-signal` installs a real handler; the row that adds one owes this
   derivation a revisit.
6. **Whether an unbounded run stays expressible. Yes, as a value the caller
   writes.** The deadline is a sum, `dl-ms n` or `dl-unbounded`, with no
   default. [[decisions/decision-child-run-deadline]] `:105-106` reads "An
   unbounded run, if a caller is owed one, is a value that caller writes", and
   P4 has the risky shape opted into loudly (`PRINCIPLES.md:123-130`). An
   unbounded run still runs in its own cgroup and ends when `cgroup.events`
   reads `populated 0`, so it waits for every descendant. Only the deadline
   is waived, and a child that leaves a background process behind holds the
   run open until that process exits.
7. **Placement and the no-internal-process rule.** Placement is by
   `cgroup.procs`, for the reasons in A's table. The no-internal-process rule
   does not reach the runner's own cgroup. It binds only a non-root cgroup with
   domain controllers enabled in its `cgroup.subtree_control`
   (`LXCGROUPV2:510-513`), the root is exempt (`:520`), and "the restriction
   doesn't get in the way if there is no enabled controller" (`:528-529`).
   Preface answer 2 enables no controller, so a child cgroup under a populated
   runner cgroup is legal. The real bound is the delegation rule: the writer
   needs write access to `cgroup.procs` of the common ancestor of source and
   destination (`LXCGROUPV2:583-586`), which is the runner's own cgroup. A host
   that does not delegate it gets the `refused` outcome of step 1 or 4, naming
   the file.

## 5. The call

- **Chosen:** Shape A, one bounded core that `nb-run-cmd` and `nb-run-elf`
  both call. B leaves the floor that runs every test ELF unbounded and reading a
  signal death as 0 (preface answer 1), and P4 asks the bounded run to be the
  only routine ([[decisions/decision-child-run-deadline]] `:102-106`). B's
  saving is one file now, paid back with a second rebuild of the compiler's
  closure later.

**The grace default for an untyped child: 10 s, fixed.** `:730` asks for the
strongest common published default, derived from FD-114 §5. The derivation,
read against that table (`records/findings.md:4025-4033`):

| step | reads | leaves |
|---|---|---|
| a default exists | coreutils sends no KILL unless given `-k` (`CUTIMEOUT1:87`), so it publishes no grace | nextest, `go test`, Kubernetes, systemd |
| the same class of child | FD-114 §5 notes that every source serves "daemons or tests that are expected to clean up". This runner's untyped children are a test's or a gate's: an external ELF, `/bin/sh -c` (`prog/shilpa/turn.chiral:63`). Kubernetes 30 s and systemd 90 s are service managers stopping daemons | nextest 10 s, `go test` max(timeout/10, 5 s) |
| fixed or proportional | Go's one stated reason is time to write a goroutine dump (`GOTESTCMD:830-835`), which no untyped child here produces | nextest's fixed 10 s, against Go's 5 s floor |
| strongest | the larger grace is the stronger promise to a child that cleans up, and 10 s is the larger of the two for any deadline up to 100 s | **10 s** |

The cost is a bound on a hung judge: a mutant whose external child ignores
SIGTERM costs its deadline plus 10 s before `cgroup.kill`. A tree-built child
pays none of it, since `run-src` passes `g-none` (answer 5).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the bound reach `nb-run-elf`? | RESOLVED: yes, Shape A | preface answer 1; [[decisions/decision-child-run-deadline]] `:102-106`. `run-elf`'s type and `run-src`'s mapping change in this row |
| 2 | `RLIMIT_STACK` | RESOLVED: untouched | preface answer 2; `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:531-542` |
| 3 | Syscall rows and their order | RESOLVED: this row adds `kill` 62, `mkdirat` 258 and `rmdir` 84 to `target-linux.manifest`, in the commit that adds their crossings | `records/author-calls.md:731`; preface answer 3. A needs none of `pidfd_open`, `waitid`, `clone3` and `setpgid`. `SC1` is `built` and carries no item for them (`docs/arcs/syscall-custody-arc.md:176`); who may widen the set is `SC4`'s (`:179`) |
| 4 | SIGCHLD set to `SIG_IGN` | RESOLVED: moot for A | A takes no pidfd, and the exit event is `cgroup.events`. The `wait4` after `populated 0` reaps a zombie that only the runner waits on (preface answer 4) |
| 5 | Where "answers the first signal" is carried | RESOLVED: a `Grace` field on the run | §4 answer 5. `nb-signal` can install no handler (`sys.chiral:581-595`), so a tree-built child is `g-none` |
| 6 | Unbounded run expressible | RESOLVED: `dl-unbounded`, written by the caller, no default | §4 answer 6; [[decisions/decision-child-run-deadline]] `:105-106`; `PRINCIPLES.md:123-130` |
| 7 | Placement; the no-internal-process rule | RESOLVED: `cgroup.procs` write before a go byte; the rule does not apply | §4 answer 7; `LXCGROUPV2:510-513`, `:528-529`, `:583-586` |
| 8 | The grace default | RESOLVED: 10 s fixed, open to veto as `:730` is | the derivation above, from FD-114 §5 |
| 9 | Deadline clock | RESOLVED: `poll` timeout recomputed from `clock_gettime` | FD-114 §3: no new number and no fd, against two numbers for `timerfd` |
| 10 | The deadline values `gj-run` and `CC6` pass | DEFERRED(`E208`, `concurrency/CC6`) | each consumer sets its own deadline. This row sets none |
| 11 | `nb-spawn-in-pty` (`sys.chiral:696`), the third fork site, stays unbounded | DEFERRED(`tool-authority/TA17`) | a terminal session has no deadline by nature. Its containment is the typed process tree `TA17` owns (`docs/arcs/tool-authority-arc.md:221`) |
| 12 | Containment carried by the type system, `:731`'s second clause | DEFERRED(`tool-authority/TA17`) | [[records/enforcement-arc]] EN-56; `docs/arcs/tool-authority-arc.md:332-337` |

No NEEDS-AUTHOR. The rulings at `records/author-calls.md:703`, `:730` and
`:731` leave one value open, the grace default, and `:730` hands its derivation
to this design.

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** one. The core, its two wrappers, the outcome sum, `run-elf`'s
  type and `run-src`'s mapping constrain each other: the sum's arms are what
  both wrappers return and what `ObsR` must read. The gate is this element's.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:72-76`). The mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The bounded run: one core in sys.chiral that nb-run-cmd and nb-run-elf both call.** Every child runs under a deadline in a cgroup v2 cgroup of its own, placed by a cgroup.procs write before a go byte; at the deadline a SIGTERM, a typed grace (Grace: g-none, g-cleans ms, g-untyped at a 10 s default derived from FD-114 §5), then 1 to cgroup.kill, so a setsid-escaped descendant dies too; one poll loop over stdout, stderr and cgroup.events; outcomes exited, signaled, timed-out and refused, the last a SpawnErr arm naming the missing writable hierarchy with no fallback; dl-unbounded a value the caller writes | primitive | FD-100 (six runners), FD-114 §2 (cgroup.kill, LXCGROUPV2:1055-1059), §5 (graces) | IMPL | enforcement req 5 and 6; author-calls :703, :730, :731; nb-run-elf reads a signal death as exit 0 (sys.chiral:465-468); consumers E208 gj-run step 3, concurrency/CC6 | SH |`
- **Ledger row:**
  `| E<NN> | run-bounded | design | **The bounded run.** One core under nb-run-cmd and nb-run-elf: deadline, typed grace, cgroup.kill, stderr apart, timed-out and refused arms | enforcement/N52, E208, E33 | SH |`
  The ledger's columns are `E# | Module | State | Title | Cites | Track`, and
  the row belongs under `## SYS · Syscall crossings` (`docs/elements/ledger.md:188-190`).
- **Waits on:** for the gate only, `E208`'s step 2, the floor its judge runs on
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:337`).
  `E208`'s step 3 waits on this row and step 2 does not, so the two do not
  wait on each other. The three `sys-row`s ride the implement's own commit
  (§4 answer 3).

### The build

1. `lib/lowering/tal/sys.chiral`: `nb-run-bounded` and its helpers (cgroup
   path from `/proc/self/cgroup`, whose `0::$PATH` form is `LXCGROUPV2:295-302`;
   the go-pipe hold; the `poll` loop; the kill sequence; the decode). Three new
   crossings, `nb-sys-kill`, `nb-sys-mkdirat`, `nb-sys-rmdir`, each a bare
   integer or path crossing in the pattern of `nb-sys-dup2` (`:575-579`).
   `nb-cmd-child` (`:1221-1237`) gains the go-pipe read and the fd 2 `dup2`.
   `nb-run-cmd` (`:1142`) and `nb-run-elf` (`:450`) become wrappers. The
   `sys-lib` list (`:1339`) gains the new names, and
   `lib/lowering/tal/target-linux.manifest` gains the three `sys-row`s.
2. `lib/lowering/tal/crossing-wraps.chiral`: `raw-proc-spawn` (`:54`) and
   `run-elf` (`:22`) carry the deadline and grace arguments.
3. `lib/runtime/proc.chiral`: `Child` gains `err` beside `io` (`:33`),
   `ExitStatus` gains `timed-out` (`:42-43`), `SpawnErr` gains `se-nocgroup`
   (`:20-23`), `Deadline` and
   `Grace` declared, and the stale comments at `:3-7`, `:108-109`, `:116`
   corrected.
4. `lib/evidence/test-floor.chiral`: `run-elf` (`:85`) returns the outcome sum;
   `run-src` (`:116-120`) passes `dl-ms` and `g-none` and maps `signaled` and
   `timed-out` onto `ObsR` arms of their own.
5. `prog/shilpa/turn.chiral:35-36`, `:46`: the copy of `Child` and of the
   extern, unless `tool-authority/TA2` retired it first; `ag-bash` passes
   `g-untyped`. `prog/samples/a5_proc_spawn.prog:11` and
   `lib/evidence/harness.chiral:12` pass a deadline.
6. The build rule, as §4 states: stop at `C4`, first agreement possibly
   `C2 == C3`, the commit names which held.

### The gate

A native judge on `E208`'s floor, a phase of its own, with one run mutant per
rule. It takes the floor through `E208`'s step 2 and calls the bounded run
itself, since `gj-run`'s body is step 3, which waits on this row
(`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`). Each mutant is a scratch `lib/` with the named edit, built, and its
fixture must go red. The edit sits in the native library every output carries,
so a mutant judge's own runner is mutated too: it is never run bare, and the
floor's unmutated judge runs it under an outer deadline, as `E208`'s M-T does
(`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:511-517`), so a
mutant that hangs reads red at the outer `gj-timed-out`:

| rule | fixture | mutant that must redden it |
|---|---|---|
| a child that never exits is timed out | a compiled child looping forever, deadline 200 ms | the deadline check removed from the `poll` loop |
| stderr returns apart | a child writing `o` to fd 1 and `e` to fd 2 | `nb-cmd-child`'s fd 2 `dup2` onto the stdout pipe |
| an escaped grandchild dies with the run | `/bin/sh -c` starting a background `setsid` grandchild that sleeps 1 s and then writes a marker file, the shell exiting at once; deadline 200 ms. The run reads `timed-out`, since a live descendant holds `populated 1`, and 2 s after it the marker is absent. The marker, not `kill(pid, 0)`, is the observation, because a killed grandchild reparented to a pid 1 that does not reap stays a zombie and `kill` still finds it (`LXKILL:127-130`) | the `cgroup.kill` write replaced by `kill` on the direct child |
| no writable cgroup is a refusal | the cgroup root argument pointed at a read-only path; the run reads `refused` naming it | the `mkdirat` failure arm routed to the unconfined run: fork, exec and reap with no cgroup step |
| the grace is honoured for a cleaning child | an external child under `g-cleans 2000`, deadline 200 ms, whose SIGTERM trap sleeps 100 ms, then writes a marker and exits, so a kill sent at the first signal lands before the marker; the shell waits in `wait` on a background `sleep`, since a shell runs a trap only once its foreground command ends, a behaviour the SPEC pins; the marker exists after the run | the grace wait skipped, `cgroup.kill` sent at the deadline |
| `g-none` waits no grace | a compiled child that sets SIGTERM to `SIG_IGN` with `(signal 15 1)`, then loops; `g-none`, deadline 200 ms; the run returns in under the deadline plus 1 s. A child that kept `SIG_DFL` would die at the mutant's SIGTERM and end the grace wait early, and the mutant would survive | `g-none` read as the 10 s default |
| a signal death no longer reads 0 | a compiled child that divides by zero, which traps on `ud2` (`docs/elements/catalog.md:130`), run through `run-elf` | `nb-run-elf`'s decode restored to byte 1 of the status |
| the cgroup is removed | after every fixture, an `openat` on the run's cgroup path answers `ENOENT`; the SPEC fixes how `run-<n>` is named so the judge can derive it | the `rmdir` call removed |

The `g-cleans` fixture needs an external child because no compiled program can
hold a handler (§4 answer 5); `/bin/sh` with `trap` serves, the same binary
`turn.chiral:63` already runs.

### Consumers and residue

- **Consumers:** `E208`'s `gj-run` (its step 3,
  `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`)
  and `concurrency/CC6` (`docs/arcs/concurrency-arc.md:152`), whose fixture
  completes under a timeout and whose drain-order law is restated over the
  `poll` loop by the revisit `records/author-calls.md:703` owes.
- **Residue, each to an existing row:** `tool-authority/TA17`, containment
  carried by the type system and `nb-spawn-in-pty`'s child
  (`docs/arcs/tool-authority-arc.md:221`); `concurrency/CC6`'s revisit;
  `syscall-custody/SC4`, who may widen the registry these three rows widen
  (`docs/arcs/syscall-custody-arc.md:179`);
  `concurrency/CC2`'s child-arm check, which meets a child that reads a pipe and
  `dup2`s fd 2 before exec (`docs/arcs/concurrency-arc.md:148`).
- **Owed research,** one `research` run before the SPEC: the `poll` event bits
  `cgroup.events` raises and whether it needs a re-read from offset 0 per wake
  (`LXCGROUPV2:424` says only that "poll and [id]notify events are triggered");
  `mkdirat(2)` and `rmdir(2)`, unpinned, for the errno set the `refused`
  outcome names, `EBUSY` on a populated cgroup among them; `cgroups(7)`, which
  FD-114 §7 records as fetched and unpinned. These bind the SPEC and not the
  shape: that `cgroup.events` raises a `poll` event at all is pinned
  (`LXCGROUPV2:424`), as are removal of a zombie-only cgroup (`:288-291`) and
  the kill (`:1055-1059`). Should the event bits prove unusable, the loop
  re-reads `populated` at each wake under a short `poll` timeout, which keeps
  the shape.

### Size

Eight files and one fixture set. About 300 lines of TAL in `sys.chiral`: the
core at roughly four times `nb-run-cmd`'s 79 lines, three crossings of 4 to 5
lines each as at `:575-579`. About 40 lines across `proc.chiral`,
`crossing-wraps.chiral`, `test-floor.chiral` and `turn.chiral`. A gate of about
200 lines of chirality, against `E208`'s step sizes. The basis is the existing
routine's length and the step list in A. Nothing was built to measure it.

- **Related:** [[decisions/decision-child-run-deadline]],
  [[records/findings]] FD-100, FD-114, [[arcs/enforcement-arc]],
  [[arcs/concurrency-arc]], [[arcs/tool-authority-arc]],
  [[arcs/syscall-custody-arc]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
