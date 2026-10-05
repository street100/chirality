---
row: enforcement/N52
arc: enforcement
title: the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56)
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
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
  the live registries. [[banks/runtime]] places `proc.chiral` among what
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
| `nb-sys-poll`: `poll` nr 7 over a pollfd cell with a timeout | `sys.chiral:302-306`, registered at `target-linux.manifest:38` | IMPLEMENTED | no call site in `sys.chiral`; it appears only in the `sys-lib` list at `:1339` |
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
| 3 | **One loop over both pipes.** `nb-sys-poll` is built with no caller. The drain must become a `poll` loop that returns stdout and stderr apart and recomputes the remaining time each pass | `sys.chiral:302-306`, `:1339` |
| 4 | **A cgroup per child.** Nothing names a cgroup. The run must find its own cgroup, create a child cgroup, place the child in it before `execve`, write `1` to `cgroup.kill` at the deadline, and remove the directory after the reap | no match for `cgroup` under `lib`, `prog` |
| 5 | **The refusal.** A host with no writable cgroup v2 hierarchy must get an outcome that names the missing hierarchy. No fallback to a group kill, per `records/author-calls.md:731` | none today |
| 6 | **The first signal and the typed grace.** No call sends a signal to a child. The type `:730` reads, whether a child holds a handler for the first signal, has no carrier in the tree, so the grace parameter, its default and the place the type lives are all new | `kill` 62 absent from the manifest |
| 7 | **A third outcome.** `ExitStatus` has `exited` and `signaled` only, and `nb-wait` decodes a status the spawn already took. Timed out becomes its own arm, distinct from a child that died of `SIGKILL` for another reason | `proc.chiral:42-43`, `sys.chiral:1301-1306` |
| 8 | **The `nb-run-elf` path** (answer 1 below). The same unbounded reap, plus a decode that reads a signaled child as exit 0 | `sys.chiral:450-470`, `:465` |
| 9 | **Registry rows.** At least `kill` 62, `mkdirat` 258, and one of `rmdir` 84 or `unlinkat` 263, as `syscall-custody/SC1`'s rows (answer 3 below) | `target-linux.manifest:22-61` |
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
   The order needs no stand-in because the compiler enforces it. Every compile
   runs `ck-tiprog linux-syscalls image` and refuses an image whose crossing
   issues an unregistered number, "E76 chokepoint REFUSED emit"
   (`lib/lowering/compile-emit.chiral:353`). An implement that ran before
   `SC1`'s rows landed would fail to build. It could not ship a substitute.
   [[decisions/decision-child-run-deadline]] already refuses the substitute
   that would fill the gap, a kill left in shell, as the stand-in (`:74-79`).
   The mint packet therefore names `SC1`'s rows as a wait, and the implement
   dispatch goes out after them.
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

<At least two candidate forms, unless the tree settles it.>

### Shape A: <name>
- **Form:** <what it looks like>
- **Costs:** <what it spends>
- **Forbids:** <what it makes impossible, and whether that is wanted>

### Shape B: <name>
- …

**Or, the tree settles it:** <the citation showing the shape is forced. The row
is `direct`: it mints and goes to implement with no SPEC, because the defect is
the blueprint.>

## 5. The call

- **Chosen:** <Shape X>, because <the reason>.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | <q> | RESOLVED / DEFERRED(row or minted E#) / NEEDS-AUTHOR | <the settled doc cited, the row it waits on, or the author call owed> |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** <one, or several with the reason they split. Where two parts
  constrain each other, one element covers both>.
- **Band:** <`E<a>-E<b>` per [[decisions/decision-lane-split]], or `UNASSIGNED`>.
- **Catalog row:**
  `| E<NN> | <title> | <kind> | <ref> | <refclass> | <rationale> | <track> |`
- **Ledger row:**
  `| E<NN> | <category> | <module> | design | <track> |`
- **Size:** <files touched, lines, and the basis for the estimate>.
- **Related:** [[links]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
