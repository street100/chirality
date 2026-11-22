---
row: unknown-program/UP24
arc: unknown-program
title: a battery gate for the sealed build. A program nobody trusted whose canonical build seals (stated by `(placement … (observer sealed))` or defaulted by `E360`) runs that build inside `E359`'s stage 2 floor, entered through the root-installed set-group-id launcher `:790` (g) requires, and the cell's supervisor reads the sealed process's state from outside, as root, at the points where the process's own calls stop in the notifier. The gate answers one `UP3` verdict per program, kind gate, over the runs it observed. **Blocking condition**: `LE58` minted, met as `E360` (SPEC audited, not built)
kind: tool
origin: new
req: 2, 4
status: draft
updated: 2026-11-22
---

# unknown-program/UP24: a battery gate for the sealed build

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row** (`docs/arcs/unknown-program-arc.md:186`): the gate runs a
  program's sealed build and asserts the seal's rows X1 to X5 (dumpable 0, no
  tracer, `perf_event_paranoid` at least 1, `/proc` present, a `memfd_secret`
  page held), so a program nobody trusted that declares sealed is observed
  sealed. Its ⚑ note: under `records/author-calls.md:790`'s (g) the gate
  installs the launcher and runs the canonical build through it, and the row
  owes the launcher's rows.
- **What must become true.** On the canonical profile, a program in stage 2
  whose build seals carries in its battery record a verdict that its sealed
  build, entered the way (g) enters it, held the seal through every run the
  battery made of it, read by a party the program cannot answer for. A program
  that tries to undo the seal fails the gate.
- **Requirements served.** Requirement 2 (`unknown-program-arc.md:122`): a
  gate with a hostile fixture, a benign fixture and a run mutant, for the
  [[banks/attack-position]] Shard 10 classes a program nobody trusted can reach
  from inside its own sealed process. Requirement 4 (`:131`): the verdict is a
  `UP3` record with its inputs and a kind. Requirement 5 (`:135`) fixes where
  the runs happen: inside the envelope, in stage 2, battery runs only
  (`records/author-calls.md:797`).
- **Not this row.** The seal's own refusal paths (a tracer before entry, a
  readable install, `no_new_privs` at the launcher, an unmapped namespace, a
  bad install chain) are `E360`'s Phase 158 rows X4, X6 to X12, X14, X15 and
  V1 to V5 (`docs/elements/specs/E360-program-states-where-secrets-may-SPEC.md:405-426`).
  They exercise compiler-emitted code that runs before the program's first
  instruction and reads nothing the program wrote, so their result is the
  same for every program, and running them once per program repeats Phase
  158.

## 2. What the tree holds

Measured 2026-11-19 at `49e55918`, bank first. The `E359` and `E360` rows
were re-read at `b4998b9d` by the audit of 2026-11-22, after `E359`'s revisit
(`records/unknown-program.md` UP-04) and `E360`'s (`records/lowering-and-emit.md`
LE-30).

### The banks

- [[banks/attack-position]] Shard 10 (`docs/banks/attack-position.md:286-304`)
  and "Shard 10, continued" (`:367-413`) hold the position of the sealed
  process read and written from outside. Shard 8 (`:142-173`) holds the
  program nobody trusted; its 26 rows hold no row for a program that declares
  a protection and is not observed holding it. "Shard 3, the gate log"
  (`:351-366`) holds a result line a subject can forge.
- [[banks/evidence-and-split]] holds the evidence kind a sampled observation
  would carry; this design takes none (§5).

### The seal and the launcher, `E360`

| shard | where | state |
|---|---|---|
| `nb-seal`, steps 0, 0b, 0c, 1, 1b, 2, 3, 4, run by `seal-entry` before the program's first instruction | `docs/arcs/parts/lowering-and-emit-LE58.md:576-663`; SPEC step 1, `E360 SPEC:211-261` | SPEC `audited`, ledger `design` (`docs/elements/ledger.md:613`) |
| the launcher: walks its fixed path on `O_PATH` descriptors, checks root's install, `execveat`s the descriptor it checked | `LE58.md:671-735`; SPEC step 2, `E360 SPEC:263-295` | the same |
| PG5 (c): a sealed image calls only crossings in `seal-safe-crossings`, hand code reaches only rows in `seal-safe-rows`; no crossing changes a credential, sets dumpable, or unmaps or replaces the seal's page | `E360 SPEC:112-114` | the same |
| the battery's sealed gate named as this row, a non-goal of `E360` | `E360 SPEC:98`, `:465`; `LE58.md:811` (§5e row 13) | `UP24` open |
| §5e row 13: the canonical requirement applies to a program nobody trusted as to any program; root installs the launcher in the gate's cell; a cell whose filter root installs without `no_new_privs` runs the canonical, and a cell under `no_new_privs` or in an unprivileged user namespace refuses a sealed build | `LE58.md:811`; probes F1, N1 at `docs/decisions/decision-seal-pid-namespace.md:212-213`, C1 to C4 at `docs/decisions/decision-seal-entry-window.md:204-207` | settled |
| Phase 158's harness: every row inside the phase's own mount and pid namespaces (`unshare --mount --propagation private --pid --fork --kill-child --mount-proc`), the install on a tmpfs over `/mnt` under `/mnt/chirality-e360/`, each file staged and renamed; gid 4242 checked absent from `/etc/group` and `/etc/subgid`; subjects started through a capless shell; attach legs in `observe.py`. Row I1 kills the holder and reads nothing left; IM1 (no `mount`) and IM2 (no pid namespace, so a surviving subject keeps the mount namespace and its tmpfs) each redden it | `E360 SPEC:121-124`, `:370-378`, `:427-439`; LE-30 | specced |
| exit codes 80 to 92, one cause each | `E360 SPEC:120` | specced |

### The admission and the floor, `E359`

| shard | where | state |
|---|---|---|
| stage 2: execution inside the envelope only; on the canonical profile only the battery's own runs, outputs leaving only as verdicts | `docs/arcs/parts/unknown-program-UP25.md:206` | `E359` specced |
| the canonical cell runs privileged so a sealed build stands, its filter installed with privilege and without `no_new_privs`; a sealed build "needs the privileged-filter path, which `UP24`'s gate takes" | `UP25.md:333`, `:335` | the same |
| no secret named into the floor on the canonical profile; the battery's register-reading instruments run under `open` | `UP25.md:336` | the same |
| the derived filter: every syscall outside the floor returns `SECCOMP_RET_USER_NOTIF`, and so do `seccomp`, `prctl`, `execve` and `execveat` once the image is entered, `ptrace`, `process_vm_readv`, `process_vm_writev`, `perf_event_open`, `pidfd_getfd`; no `SECCOMP_RET_LOG` or `SECCOMP_RET_ERRNO` | `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:480-489` | specced, step 5 |
| the supervisor appends each attempt, answers an errno, and never sets `SECCOMP_USER_NOTIF_FLAG_CONTINUE` on a call the program made, "save `exit_group` on a sealed build"; for a build that does not seal the cell's entry is `UP2`'s, "an image loaded without `execve`, or the one call answered before any program code exists" | `E359 SPEC:490-501` | the same |
| **the sealed variant**, added by UP-04 from this design's first version: `prctl` admitted at `PR_GET_DUMPABLE` and at `PR_SET_DUMPABLE` with 0, `setresgid` at the cell's gid three times, `mmap` at address 0 with `MAP_FIXED` and `MAP_FIXED_NOREPLACE` masked out, `memfd_secret`, `pidfd_open` and the `ioctl` at their constants, every test on both 32-bit halves (FD-226 item 6); `execve` and `execveat` notified always, the supervisor continuing exactly the cell's entry of the installed launcher and the launcher's one `execveat`, the latter after reading through a `/proc/<pid>` descriptor the launcher's `exe`, `Gid:`, `Threads:` 1, owner 0, `AT_EMPTY_PATH`, the descriptor's inode, and through `mem` the empty path, the fixed argv and the empty envp, then `SECCOMP_IOCTL_NOTIF_ID_VALID`; `exit_group` notified, read by its consumer, continued; the race closed by four named closures; rows F1b, F7 to F11 and nine mutants. LE-31 (`1c85fcd5`) owes it a `memfd_secret` row, notified with the seal's one continue, where it now admits flags 0 (`:523`) | `E359 SPEC:502-581`, `:606-641` | the same |
| the start refuses when the Landlock ABI reads below 6; row F2 expects that refusal on this rung | `E359 SPEC:587-589`, `:594-595`; measured `ENOSYS` at `:113` | the same |
| stage 2's move: the record covers every Shard 8 class, no failing verdict, no evidence verdict alone | `E359 SPEC:681-689` | the same, step 7 |

### The rows around it

| row | holds | state |
|---|---|---|
| `UP2` the run cell (`unknown-program-arc.md:164`) | the cell, its filter, its supervisor, how the image is entered | open, unminted |
| `UP3` the verdict record (`:165`) | the `Judg`/`Reason` value with inputs, fuel, trace digest and kind, its constructor kept | open, unminted; no design file exists |
| `UP5` the attempt log (`:167`) | every attempt outside the row, a verdict | open |
| `UP15` escapes (`:177`) | a write to code stays a named limit while the image is one RWX segment (`lib/lowering/x64/elf.chiral:59-64`, `records/memory-discipline.md:162`, MD-17); `E20` splits it | open |
| `UP23` the battery phase (`:185`) | the corpora, a fixture pair per class, the count per class | open |

### The host, measured

Probes this run, as root under `tools/contain/contain.sh -m 256 -t 60`,
kernel 6.12.109; sources archived at
`records/probes/session-5ac3cc62-up24.tar.xz` (`up24probe/`). u8 is the
audit's, 2026-11-22, its source unarchived (§7 item 9).

- **u1, a root-installed notifier keeps the launcher's transition.** A root
  process installs a seccomp filter with `SECCOMP_FILTER_FLAG_NEW_LISTENER`
  and without `no_new_privs`, its parent holding the listener; the filter
  allows `prctl` only at `PR_GET_DUMPABLE` and at `PR_SET_DUMPABLE` with
  argument 0 and notifies every other option, and notifies `getppid` and
  `exit_group`. The process drops to uid and gid 65534 with no groups and
  runs `/bin/sh -c 'exec LAUNCHER'`. A C launcher `root:4242` 2755 read
  `egid=4242 dumpable=0` and `execveat`ed an image `root:4242` 0710, which
  entered at dumpable 0, gave up the group with `setresgid`, set dumpable 0,
  took a `memfd_secret` page and closed its descriptor. F1 measured a log-mode
  filter (`decision-seal-pid-namespace.md:213`); u1 extends it to a notifier
  filter whose supervisor is root.
- **u2, the root-side reads.** At each notification the supervisor read
  `/proc/<pid>/mem`'s owner, `TracerPid:` and `Gid:` from `/proc/<pid>/status`,
  and the `secretmem` lines of `/proc/<pid>/maps`. After the seal, at the
  sentinel call and at `exit_group`: owner 0, `TracerPid: 0`, `Gid:` 65534
  four times, one `secretmem` line. The shell before the launcher, at
  dumpable 1, read owner 65534. The kernel gives a task whose dumpable is not
  `SUID_DUMP_USER` a root owner for its `/proc/<pid>` files
  (LXPROCBASEC:1906-1911, LXPROCFS5:408), so owner 0 for a subject at a
  nonzero uid reads dumpable other than 1 from outside without an attach.
- **u3, an undo attempt is stopped and seen.** The image's
  `prctl(PR_SET_DUMPABLE, 1)` after the seal was notified, observed and
  answered `EPERM`; dumpable stayed 0.
- **u4, the readable image is told apart only at entry.** The same image
  installed `root:root` 0755 and run directly entered at dumpable 1, and after
  its own `prctl` read the same post-seal state as u2. The post-seal reads
  cannot tell a (g) entry from a readable one; step 0 and 0b tell them apart
  (X8, X9 in Phase 158), before program code.
- **u5, `/proc/<pid>/status` under a hostile name.** A process writing
  `a\nTracerPid:\t9` to `/proc/self/comm` shows `Name:\ta\\nTracerPid:\t9` on
  one line and one `TracerPid:\t0` line: the kernel escapes the name
  (LXPROCARRAYC:444-445) and truncates it to 15 bytes.
- **u6, a `/proc/<pid>` directory descriptor after exit.** Opening `status`
  through it after the task was reaped fails `ESRCH`.
- **u8, the `maps` path field.** One process mapped a `memfd_secret` page, a
  `memfd_create("secretmem")` file and a scratch file named `secretmem`.
  `/proc/self/maps` showed three lines holding `secretmem`: the real page's
  path field exactly `/secretmem (deleted)`, the memfd's
  `/memfd:secretmem (deleted)`, the file's its own absolute path. A substring
  read of U4 passes a forged page; a whole-field read does not.
- **u7, the host.** `suid_dumpable` 0, `perf_event_paranoid` 2,
  `/sys/power/disk` absent (hibernation compiled out, FD-225's reading at
  `records/author-calls.md:803`), `/sys/kernel/security/lsm` absent,
  `landlock_create_ruleset` with the version flag returns `ENOSYS`, gid 4242
  absent from `/etc/group`, `/etc/subgid` holds `node:100000:65536`.

### Ledger rung

Nothing of this row exists; the seal it observes is `design`
(`ledger.md:613`), and so is the admission (`ledger.md:612`).

## 3. The delta

Subtracting §2 leaves four things no shard holds. A fifth, found by this
design's first version, is now `E359`'s and leaves the delta.

1. **The seal and the floor did not compose; `E359` now holds the fix.** As
   first specced, `E359`'s filter refused every `prctl` and every `execve` and
   `execveat` after the image was entered, so a sealed build exited
   `seal-window` at step 0 in the cell. The seal calls `prctl` at steps 0 and 1
   (`LE58.md:580`, `:614`), `setresgid` at 0c, `memfd_secret`, `ftruncate`,
   `mmap` at 4, `pidfd_open` and an `ioctl` at 1b; the launcher enters the
   image by a second exec, `execveat` on a descriptor (`LE58.md:701-706`).
   `E359`'s revisit (UP-04) added the sealed variant of step 5 with its rows
   and mutants (`E359 SPEC:502-581`, `:606-641`): the filter's sealed rows, the
   two continued execs and the supervisor's reads before the `execveat` are
   specced there, and this element builds none of them. What stays here is the
   reading of that floor's record into a verdict (items 2 to 4) and the
   install it enters through (item 5).
2. **No observer reads a program's sealed process.** Phase 158 reads its own
   probe and its own fixtures (`E360 SPEC:405-421`), started by a harness
   outside any floor.
3. **No reading of the observations into a verdict.** What counts as observed
   sealed, when a run counts, and what a run that ends unobserved means.
4. **No hostile fixture or run mutant** for a sealed program that undoes its
   seal at run time, and no row in Shard 8 for that class.
5. **No cell install that leaves nothing behind on a kill.** Phase 158's
   `EXIT` trap did not run when `contain.sh` ended a run, which writes
   `cgroup.kill`, a SIGKILL to every process in the cgroup
   (`tools/contain/contain.sh:128`). `E360`'s revisit (LE-30) moved Phase
   158's install onto a tmpfs inside its own mount and pid namespaces, row I1
   (`E360 SPEC:121`, `:427-439`). That covers Phase 158's harness alone; the
   battery cell's install of a program's sealed build is this row's, in the
   same shape (§5c).

What the program can affect is item 2's whole scope: everything after
`seal-entry` hands control to the program's entry. Before that point the code
is the compiler's and the install is the gate's own.

## 4. The shapes

Two choices differ: where the sealed build runs, and who reads it.

### Shape A: inside the canonical floor, read as root by the cell's supervisor at notification points

The sealed build runs in `E359`'s stage 2 cell. The cell's filter, for a
sealed build, admits the seal's and launcher's rows at their fixed argument
shapes and notifies everything else, the two execs and `exit_group`
included (`E359 SPEC:502-581`). The supervisor,
root, reads the process's state through a `/proc/<pid>` directory descriptor
at each notification, then checks `SECCOMP_IOCTL_NOTIF_ID_VALID`
(SECUNOT2MP69:417-440) before it trusts what it read. A run passes when its
`exit_group` reads sealed and no notified call during it tried to undo the
seal.

- **Costs.** The sealed-build variant of the filter and of the entry, now
  specced in `E359` step 5 (§5b); `CONTINUE` on four calls, the cell's
  `execve` of the launcher and the launcher's one `execveat`, each after
  `E359`'s reads, the seal's one `memfd_secret` (LE-31), and `exit_group`; the observations ride the supervisor `UP2`
  already builds.
- **Forbids.** A pass for a run that ends without `exit_group`. Any reading
  of the program's stdout, stderr or exit code as evidence.
- **Kind.** gate: deterministic reads at points the program's own calls fix.

### Shape B: Phase 158's harness per program, outside the floor

The gate installs the launcher as Phase 158 does, starts the sealed build
through `setpriv … /bin/sh -c 'exec …'`, and runs `observe.py`'s attach and
`/proc` legs from a same-uid observer.

- **Costs.** Least new code: `E360`'s step 1 and 2 harness reused.
- **Forbids.** Nothing the program does: no filter is around it, so its
  network, files and every call are open for the run.
- **Refused.** `UP25.md:206` admits execution in stage 2 inside the envelope
  only, and requirement 5 holds the battery's runs there.

### Shape C: inside the floor, the supervisor answering the seal's calls

Every seal call is notified, and the supervisor answers or continues each,
so `E359`'s "every call outside the floor notified" holds unchanged.

- **Costs.** `CONTINUE` on the seal's calls, some with pointer arguments
  (`openat2`'s `struct open_how`, `fstat`'s buffer), which
  SECUNOT2MP69:955-958 names a time-of-check race; the supervisor's answers
  decide what the seal reads.
- **Refused.** The party that answers the seal's calls is the party that then
  asserts the seal held: B1's position (`decision-seal-entry-window.md:212`,
  a notifier forging what step 2 reads), held here by the gate itself. A
  witness that writes what it reads is one source, where P5 asks for two that
  agree (`PRINCIPLES.md:150-158`).

### Shape D: inside the floor, a same-uid observer outside the cell probing on a timer

An observer at the cell's uid, outside its pid namespace, attempts
`PTRACE_ATTACH` and `/proc/<pid>/mem` on a timer.

- **Costs.** A timer racing the program; `python3` in the battery.
- **Forbids.** Nothing between samples.
- **Kind.** evidence: a sampled silence. Requirement 4 lets no evidence
  verdict admit alone, so D needs A beside it, and A already reads the state
  D infers. What D adds, that dumpable 0 refuses a same-uid attach, is the
  kernel's rule (`TRCPTRACE:2685-2693`, Shard 10's second row) and Phase
  158's X1, X2 and X13, the same for every program.

Another language's shape enters at one line: Chromium's and OpenSSH's
sandboxes are tested by their own suites against their own helper (FD-208's
pins), the Phase 158 analogue; no pinned source runs a third party's program
and reads its protection from outside (§Prior art).

## 5. The call

**Shape A.** B leaves the program unconfined during the runs that are meant
to judge it, against `UP25.md:206`. C makes the gate the forger of what it
asserts. D is evidence and duplicates A's read. A reads the state at points
the program's own calls fix, through a root the program cannot answer, and
every change to that state needs a call the filter stops (§5b).

### 5a. What the gate asserts

Per run of the sealed build, over `UP23`'s benign corpus inputs:

| id | asserts | read |
|---|---|---|
| U1 | dumpable other than 1 | `/proc/<pid>/mem` owned by uid 0 while the subject runs at the cell's nonzero uid (u2) |
| U2 | no tracer | `TracerPid:` reads 0, the first line with that key, the line count of that key exactly 1 (u5) |
| U3 | the launcher's group given up | `Gid:` reads the cell's gid four times (Phase 158's X13 reading, `E360 SPEC:418`) |
| U4 | the seal's page held | at least one line in `/proc/<pid>/maps` whose path field is exactly `/secretmem (deleted)`, read as a whole field from its column, never as a substring. A memfd the program names `secretmem` reads `/memfd:secretmem (deleted)` and a scratch file of that name reads its own path (u8), so a substring match passes a forged page. No later page can be made (§5b), so the line is the seal's |
| U5 | no undo attempted | no notified call in the undo set (§5b) during the run; each one a failing verdict naming the call and its arguments |
| U6 | the read is the subject's | every read made through a `/proc/<pid>` descriptor opened at the notification, then `SECCOMP_IOCTL_NOTIF_ID_VALID` checked; a read whose check fails is discarded (u6, SECUNOT2MP69:417-440) |

U1 to U4 are read at `exit_group`. A run that ends without `exit_group`
(a signal, a cap) gives no pass for that run, and the run is recorded with its
end. U5 reads every notification of the run. The verdict passes when at least
one run ended at an observed `exit_group` with U1 to U4 holding, and no run
showed U5. The row's X3 and X4, `perf_event_paranoid` at least 1 and `/proc`
present, are host preconditions read before any run (§5c); the seal reads
the same two files at steps 2 and 3.

### 5b. The floor for a sealed build

The floor a sealed build runs in is `E359` step 5's sealed variant
(`E359 SPEC:502-581`), which `E359`'s revisit took from this section's first
version (UP-04) and which this element consumes and does not build. Its
filter tests are exact constants restated from `E360`'s crossings
(`E360 SPEC:218-234`) for the rows `E360`'s lists name (`:235-239`); the lists
hold names only, so the seal and the filter share the constants by
restatement, checked by `E359`'s F1b, not by one source. Every argument test
reads both 32-bit halves of the register (FD-226 item 6). Summarised, with
what this gate reads from each:

| call | `E359` admits | this gate reads |
|---|---|---|
| `prctl` | option `PR_GET_DUMPABLE`, or `PR_SET_DUMPABLE` with argument 0, both halves compared; every other option notified and refused. Any other option, `PR_SET_SECCOMP` and `PR_SET_NO_NEW_PRIVS` among them, could install a filter of higher precedence than the notifier (SECUNOT2MP69:960-967); the probe filter held it (u1, u3) | a notified `prctl`: U5 |
| `setresgid` | all three arguments the cell's gid (step 0c); every other credential call notified and refused (`setuid`, `setgid`, `setreuid`, `setregid`, `setresuid`, `setgroups`, `setfsuid`, `setfsgid`, `capset`) | a notified credential call: U5 |
| `mmap` | address 0, both halves, and the flags word's low half masked against `MAP_FIXED\|MAP_FIXED_NOREPLACE` with its high half 0: the stub's `MAP_PRIVATE\|MAP_ANONYMOUS` reservation (`lib/lowering/compile-emit.chiral:74-85`), the pools' and step 4's `MAP_SHARED` page. `MAP_FIXED` over the page removes it (m4, `E360 SPEC:162-164`); `mremap`, `remap_file_pages`, `shmat` notified and refused | an `mmap` refused by its address or flags, and each of the three: U5 |
| `memfd_secret` | notified always; the supervisor continues only the first after the launcher's `execveat` is spent, which is seal step 4, since `seal-entry` runs `nb-seal` before the entry (`E360 SPEC:23-24`); every later one refused. Its one argument is a scalar flags word (LXMEMFDSEC2:21), so SECUNOT2MP69:955's race has nothing to rewrite. ⚑ LE-31 (`1c85fcd5`) owes this row to `E359`, whose committed text still admits it at flags 0 (`E359 SPEC:523`); this design reads it as LE-31 states it | a later one: U5 |
| `pidfd_open`, `ioctl` | the run's pid with flags 0; `PIDFD_GET_USER_NAMESPACE` (step 1b) | nothing |
| `getpid`, `getresgid`, `fstat`, `ftruncate`, `openat`, `openat2`, `read`, `write`, `close` | by number; the paths are pointers and `SC9`'s rules hold them (steps 0, 0b, 2, 3 and the launcher's walk, PG8 (b)) | nothing |
| `execve` | notified always; the supervisor continues one, the cell's own entry of the installed launcher, before any program code | any other: U5 |
| `execveat` | notified always; the supervisor continues one, the launcher's, after reading through a `/proc/<pid>` descriptor `exe` (the launcher's device and inode), `Gid:` at the run's group effective, `Threads:` 1, owner 0, `args[4] == AT_EMPTY_PATH`, `fd/<args[0]>` the image's device and inode, and through `mem` an empty path (an absolute one makes `execveat` ignore the descriptor, EXECVEAT2:58-62), argv `[path, NULL]` and envp `[NULL]`, then `SECCOMP_IOCTL_NOTIF_ID_VALID`; a count spent only by a successful send; every later `execve` or `execveat` refused | any other: U5 |
| `exit_group` | notified, read by its consumer, continued; its one argument is a value and the call widens nothing | U1 to U4 |

The supervisor's memory reads at the `execveat` race only against a party
that can write the launcher's memory, registers or descriptor table while it
blocks (SECUNOT2MP69:955-958, `:1768-1769`); `E359` step 5 closes another
thread, a sharer of its memory or table, a same-uid writer and the target
itself, and states that a rewritten argv or envp rests on those four
(`E359 SPEC:530-570`). This gate's own reads at every notification go through
the same descriptor and check (U6), and it continues nothing beyond `E359`'s
four: the two execs, the seal's `memfd_secret` and `exit_group`.

The undo set U5 reads: a notified `prctl` or credential call; an `execve` or
`execveat` other than the two `E359` continues; a `memfd_secret` after the
seal's; a notified `ptrace` or `seccomp`; `mremap`, `remap_file_pages`, `shmat`; and an `mmap` refused by its
address or flags. `munmap` stays as `E359` derives it, reached
only by `pool-close` on its own range (`E360 SPEC:113`); a hand `munmap` of
the page is reachable only by writing code, the limit in §5d.

### 5c. Install, entry and host

- **Install.** The cell mounts a tmpfs, `root:root` 0755, in its private
  mount namespace, and installs the image `root:G` 0710 and the launcher
  `root:G` 2755 there, each staged and renamed into place. Each run of the
  sealed build holds the cell's mount namespace and its own pid namespace, as
  Phase 158's install does (`E360 SPEC:372-378`, row I1 at `:427-439`): the end
  of the namespace's init kills every process of the run (LXPIDNS7:49-51), the
  last reference to the mount namespace drops and its tmpfs goes with it
  (LXNAMESPACEC:5551-5556), so a SIGKILL leaves no set-group-id file on a
  persistent filesystem and no process of one run survives into the next.
  The pid namespace is what holds it: without it a surviving subject keeps the
  mount namespace and the installed launcher alive (LE-30's IM2). The gate reads both modes and owners before the run.
  The launcher's walk from `/` resolves in the same namespace, every held
  directory root-owned with no group or other write bit (PG8 (b)). E360's m1
  ran the transition on a fresh tmpfs (`E360 SPEC:152-156`).
- **The group G.** Read absent from `/etc/group` and every `/etc/subgid` range
  before the first run, as Phase 158 reads 4242 (`E360 SPEC:121`); otherwise
  the gate host-stops.
- **Host preconditions**, read before any run, each a host stop with its
  cause and no verdict: root; kernel 6.11 or later; `memfd_secret` available;
  `suid_dumpable` other than 1; `perf_event_paranoid` at least 1 or absent;
  `/proc` mounted; the cell in the initial user namespace; Landlock ABI 6 or
  more, `E359`'s own start condition (`E359 SPEC:587-589`).
- **A seal that refuses at entry.** With every precondition read true, a
  sealed run that exits 80 to 92 never reached program code. It is an
  envelope alarm in the cell's record, the program's coverage for this gate
  stays open, and no verdict on the program is written: the program did
  nothing to answer for. The exit code itself is never read as a verdict,
  since a program that did run can exit with any code (`E360 SPEC:120`).

### 5d. Named limits

| limit | reason | holder |
|---|---|---|
| between notifications, a program that writes code into its RWX segment can make any call the floor admits for the seal, `munmap` of the page among them. It cannot re-make the page, since every `memfd_secret` after the seal's is notified (§5b, LE-31), and the admitted `prctl` shapes only read or lower dumpable, so what it undoes stays undone and U4 reads it at `exit_group`. What it does with the secret in between is its own effect through its classified crossings | the filter cannot tell the seal's calls from the program's, since both run in one image; a program reaches its own crossings alone once code is not writable, and PG5 (c) judged those | `UP15`, `E20` (MD-17) |
| a run that ends by a signal is unobserved after its last notification | the kernel releases the address space before the supervisor can read `maps` | U-rows give that run no pass; fail closed |
| the hibernation inhibit is not exercised | hibernation cannot run in this VM (Shard 10, p7) and is compiled out here (u7); the gate asserts the page the inhibit rests on (LXSECRETMEMC:261 via `LE58.md:642-663`) | `records/author-calls.md:803`, open |
| the Landlock leg of the floor is unmeasured: whether the cell's Landlock domain, applied by root without `no_new_privs`, keeps the launcher's transition and grants execute on the image's path | `landlock_create_ruleset` is `ENOSYS` on 6.12.109 (u7); inference: Landlock gates file access and adds no condition to a set-id `execve`, the conditions being `no_new_privs` and an unprivileged tracer (C2, C3) | a measurement owed on a Landlock host (§7) |
| root reads the state; the same-uid refusal is inferred from it | rung 1 trusts root (`docs/definitions/trust-boundary.md:123-129`); dumpable 0 refuses a same-uid attach by the kernel's rule (`TRCPTRACE:2685-2693`), measured by Phase 158's X1, X2, X13 | `E360` |

### 5e. Decisions

| # | decision | disposition |
|---|---|---|
| 1 | Shape A | RESOLVED, §5: `UP25.md:206` and requirement 5 for where; P5 for who reads; requirement 4 against D |
| 2 | Which programs the gate runs | RESOLVED: a program whose canonical build seals, stated or defaulted by PG2 (`E360 SPEC:309-312`, `:346-348`). A program whose build does not seal gets a `not applicable` entry, which counts as no pass and no failure. On the canonical profile no secret is named into the floor (`UP25.md:336`), so the default seals only where a profile states it |
| 3 | Whether the battery route requires this verdict for a program whose build seals | RESOLVED by `LE58.md:811` (the canonical requirement applies to a program nobody trusted as to any program) and requirement 5's coverage rule: a class the program can reach is a class its record covers. Neither the arc's requirement 2, which counts Shard 8's classes, nor `E359`'s step 7 predicate (`E359 SPEC:672-674`) names it yet; both owe the words (§7) |
| 4 | `CONTINUE` beyond `E359`'s "never on a call the program made" (`E359 SPEC:490-492`) | RESOLVED by `E359` step 5 as revisited (UP-04; `E359 SPEC:525-528`, `:530-570`): the cell's `execve` of the launcher and the launcher's `execveat`, each once and after the supervisor's reads, and `exit_group`, whose one argument is a value. The seal's one `memfd_secret`, a scalar flags word, is the fourth, stated by LE-31 and owed to `E359`'s text (§7) |
| 5 | Where the gate installs | RESOLVED: a tmpfs in the cell's mount namespace, inside a pid namespace per run, by §3 item 5, CWE-459 (`CVCWECSV:393`) and `E360`'s Phase 158 in the same shape (LE-30, row I1) |
| 6 | A seal refusing at entry with preconditions held | RESOLVED, §5c: an envelope alarm, no verdict, coverage open; the program never ran (requirement 4 asks a verdict to carry its evidence, and there is none about the program) |
| 7 | `records/author-calls.md:803`, the hibernating host | OPEN, the author's. Under (a) nothing here changes. Under (b) the seal gains a host-state check before step 4 and `(admit hibernation)`; this gate then reads the same host state as a precondition and gains a row that a hibernate-capable host without the admission exits the new cause before program code. This host has `/sys/power/disk` absent, which under FD-225's reading passes (b)'s check |
| 8 | `records/author-calls.md:802`, who besides the cell may bar a digest | OPEN, the author's, and it does not reach this gate: under every option the cell's own failing verdicts bar the digest, and this gate's failing verdict is one |

No NEEDS-AUTHOR question is raised by this row.

## Position sweep: the sealed process read from outside, by a gate that runs it

The gate stands on both sides of [[banks/attack-position]] Shard 10
(`docs/banks/attack-position.md:286-304`): it asserts each class is refused for
a program nobody trusted, and as the reader of a hostile process it is itself
in an exposed position. The first table answers Shard 10's rows for what the
program can reach after `seal-entry`. The second answers "Shard 10,
continued" (`:367-413`). The third carries "Shard 3, the gate log"
(`:351-366`) and the classes the reader's position adds.

**Shard 10, from inside the program.**

| class | CWE (`CVCWECSV`) | today | held by, for a program nobody trusted |
|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | no seal built | gate: U1 at `exit_group`; a dump at dumpable 0 stops before `suid_dumpable` is read (LXCOREDUMPC:557). What sets dumpable back is `prctl(PR_SET_DUMPABLE, 1)`, a credential call or an `execve`, each in the undo set (U5) |
| a debugger reads a running process | 200 (`:174`), 668 (`:569`) | the same | gate: U1, U3; `ptrace` in the undo set; the same-uid refusal is Phase 158's X1, X13 |
| a tracer attached before the process protects itself | 668 (`:569`) | the same | before program code: `E360`'s X10, X4. After it: `PTRACE_TRACEME` is in the undo set, and U2 |
| a proc file or `process_vm_readv` reads another process | 200 (`:174`), 497 (`:427`) | the same | gate: U1; the program's own `process_vm_*` refused by `E359`'s filter |
| a performance sampler reads user registers | 200 (`:174`) | the same | precondition: `perf_event_paranoid` at least 1; `perf_event_open` refused by `E359`'s filter |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | the same | not reached: no secret is named into the canonical floor (`UP25.md:336`); `E336` and PG4 for a program that holds one |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | the same | gate: U4 for the page the inhibit rests on; the inhibit itself a named limit (§5d), `:803` open |
| a process undoes its own protection by a credential or `prctl` call, or by replacing or unmapping the page | 270 (`:232`) | no seal built | gate: §5b's argument shapes and U5, every attempt a failing verdict; U3, U4 at `exit_group`, U4 on the exact path field; a page re-made after an unmap refused, since only the seal's `memfd_secret` is continued (LE-31); through written code, the limit of §5d, `UP15` and `E20` |
| a process hands its own memory out by a descriptor | 669 (`:570`) | `nb-sys-send-fd` registered | limit for the program's own effect, as Shard 10 holds it; `UP5` logs the crossing |
| a privileged observer, firmware, a probe on the die | 1300 (`:888`), 1191 (`:809`), 1239 (`:827`) | below the language | limit, `KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`), 636 (`:541`) | none | construction: every precondition read before the run and a host stop with its cause; a seal refusal is an alarm and never a pass (§5c) |
| one exit code carrying two causes | 393 (`:340`), 252 (`:218`) | Shard 7's row | construction: the gate reads no exit code as a verdict; the program can forge any code once it runs |

**Shard 10, continued.** Every class of its "image written from outside" and
"hostile caller at the launcher" tables is met before program code, by
compiler-emitted code reading nothing the program wrote, so it is the same for
every program and held by `E360`'s Phase 158 rows (§1, Not this row). The cell
is the launcher's caller here and is the gate's own code. Two classes reach
this gate's position, in four classes.

| class | CWE (`CVCWECSV`) | held by, here |
|---|---|---|
| an observer acquiring before the protection and keeping after it: a perf event, a memory descriptor, a seccomp notifier | 367 (`:322`), 696 (`:594`) | the cell's notifier is such an observer by design, root and rung-1 trusted (§5d); it continues four calls with no value it chooses and answers none of the seal's admitted calls (B1, Shape C refused). The program holds no earlier event: `perf_event_open` refused, and the launcher's `execve` at `suid_dumpable` removes any inherited one (H3) |
| a tracer, `no_new_privs` or a seccomp filter around the launcher | 269 (`:231`) | the cell's filter is installed by root without `no_new_privs`, the case the shard holds as root's (F1, u1); a traced or `no_new_privs` cell exits 92, a seal refusal and an alarm (§5c), never a pass |
| a user, mount or chroot namespace that swaps the path or the group | 59 (`:50`), 269 (`:231`) | the cell's mount namespace is root's, made before the run, the cell in the initial user namespace (§5c precondition); the launcher's walk resolves in it under PG8 (b) |
| the image's bytes rewritten or replaced at its path between runs | 732 (`:604`) | the tmpfs is `root:root` 0755 and both files root-owned; no process of an earlier run survives its pid namespace (§5c) |

**The gate's own position.**

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a forged result line: the program prints text that spells a verdict or a seal line | 117 (`:100`) | Shard 3, the gate log | construction: the verdict is built by the supervisor from its own reads into a `UP3` record; the program's stdout and stderr are never parsed |
| a forged host stop | 117 (`:100`) | Shard 3's second row | construction: host stops come from the gate's own precondition reads, before any run |
| a field in a file the subject partly writes read as another field | 20 (`:12`), 1286 (`:874`) | the program can write its name through `/proc/self/comm`, an `open-rw` it holds, and names every mapping's path field in `maps` by what it maps | construction: the name is escaped and truncated by the kernel (u5); the reader takes each key from its line start, refuses a key seen twice, and reads no `Name:`; in `maps` U4 compares the whole path field to `/secretmem (deleted)`, which a memfd (`/memfd:` prefix) or a scratch file (its own path) cannot spell (u8) |
| a pid reused between the notification and the read, so another process's state is read | 386 (`:336`), 367 (`:322`) | none | construction: reads through a `/proc/<pid>` descriptor opened at the notification, which fails `ESRCH` once the task is gone (u6), then `SECCOMP_IOCTL_NOTIF_ID_VALID` (SECUNOT2MP69:431-440); U6 |
| a decision taken on the target's memory after a check | 367 (`:322`) | none | construction: of the four continued calls, `exit_group` and `memfd_secret` carry scalars alone; the cell's `execve` is bounded by `SC9`'s execute rule; the launcher's `execveat` path, argv and envp are read from `mem`, then `SECCOMP_IOCTL_NOTIF_ID_VALID` (SECUNOT2MP69:1045-1048), with every writer closed by `E359` step 5's four closures (`E359 SPEC:530-570`) |
| the program flooding the notifier so the record or the reader runs out | 400 (`:345`) | none | `UP2`'s time and memory caps and `UP1`'s fuel bound the run; the gate stops at the first undo attempt, which is already a failing verdict |
| no observation read as a pass | 754 (`:607`), 390 (`:337`) | none | construction: a pass needs an observed `exit_group`; a run ending otherwise counts for nothing; a dead supervisor answers `ENOSYS` and the run stops (`E359` F5, `E359 SPEC:598-599`) |
| a set-group-id file left behind by a killed gate | 459 (`:393`) | Phase 158 moved to a namespaced tmpfs (LE-30, row I1) | construction: the install lives in the cell's mount namespace on a tmpfs, inside a pid namespace per run (§5c) |
| the gate's group held by a user | 250 (`:217`), 269 (`:231`) | none | a precondition read of `/etc/group` and `/etc/subgid`; `O15` and PG8 (e) for a real install |
| the gate answering what it then asserts | 345 (`:303`) | B1 | construction: the supervisor answers none of the seal's admitted calls and continues the seal's `memfd_secret` with no value of its own; Shape C refused |
| a program that behaves differently when observed | 693 (`:591`) | Shard 8's split-personality row | the notifier is present in every stage 2 and 3 run (`UP25.md:208`), so there is no unobserved run to differ from; `UP16`'s replay for the rest |

For the register: Shard 8 lacks a row for a program that declares a
protection and does not hold it at run time (CWE-270, CWE-693), and
[[bug-classes]] lacks a pid reused under a reader of another process's state
(CWE-386) and an observer's install left behind by a kill (CWE-459). Each is
named in §7.

## Prior art

- **The seal's own forks** are `LE58`'s, with their pins: FD-207 (dumpable,
  `TracerPid`, the proc access mode), FD-208 (OpenSSH's set-group-id note,
  Chromium's helper), FD-211 (a tracer across pid namespaces), FD-215 (an
  image changed under its path), FD-223 (hibernation). This design adds no
  fork there.
- **A supervisor reading a target's `/proc` safely.** seccomp_unotify(2), pinned
  as SECUNOT2MP69 (FD-152's table, `records/findings.md:5105-5106`): a pid
  read from a notification can be reused, and `SECCOMP_IOCTL_NOTIF_ID_VALID`
  after opening the target's files closes it (`:417-440`); `CONTINUE` races on
  rewritten arguments (`:955-958`); a filter that allows `seccomp` or `prctl`
  lets the target bypass the notifier (`:961-967`). The design follows all
  three.
- **A filter admitting a call by its arguments.** FD-226 (`records/findings.md:6532`)
  pins Chromium and Firefox admitting `PR_SET_DUMPABLE` at any argument and
  OpenSSH's half-word tests, which `E359`'s sealed variant follows; no pinned
  source continues an `execve` from a notifier (UP-04's grep). OpenSSH's
  preauth child installs its own filter after setup (OSSHSBSECCOMP:565-570),
  the shape LE-31 weighed for §7 item 11 and set aside for the cell's
  `memfd_secret` rule.
- **Ownership of `/proc/<pid>` as the dumpable readout.** proc(5) states it
  (LXPROCFS5:408) and the kernel computes it (LXPROCBASEC:1906-1911); u2
  measured it.
- **Queries that matched nothing**, `records/findings.md` grepped 2026-11-19:
  `systemd-analyze`, `about:support`, `sandbox_linux`, `NOTIF_ID_VALID`,
  `observ.*from outside`, `seccomp-bpf.*test`. No pinned source runs a third
  party's program and reads its process protection from outside.
- **Owed research**, unpinned: Chromium's `sandbox_linux_unittests` and
  Firefox's sandbox status report, how each reads a sandboxed process's state;
  `systemd-analyze security`, a static exposure read of a unit's settings,
  the nearest published form of §5b's filter read.

## 6. The mint packet

- **Elements:** one. The observation, the install and the verdict constrain
  each other: U5's undo set is the notified complement of `E359`'s sealed
  shapes (§5b), U1 to U4 are read where `E359` continues `exit_group`, and U4
  holds only because no page can be re-made after the seal's. The filter and
  the exec checks are `E359` step 5's and are not in this element.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/unknown-program-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **A program nobody trusted whose build seals is observed sealed: the battery runs its sealed build inside the stage 2 floor, entered through the launcher, and reads the process from outside as root.** The cell installs the image and the launcher on a tmpfs in its own mount namespace, reads the host preconditions (root, 6.11 or later, memfd_secret, suid_dumpable other than 1, perf_event_paranoid at least 1, /proc, the initial user namespace, Landlock ABI 6, the group absent from /etc/group and /etc/subgid), and runs the build in its own pid namespace inside E359 step 5's sealed floor, which admits the seal's and launcher's calls at fixed argument shapes and continues only the cell's execve of the launcher, the launcher's one execveat, the seal's one memfd_secret and exit_group. At each notification the supervisor reads /proc/<pid>/mem's owner, TracerPid, Gid and the mapping whose path field is exactly /secretmem (deleted) through a /proc/<pid> descriptor checked by SECCOMP_IOCTL_NOTIF_ID_VALID; a run passes at an observed exit_group with dumpable other than 1, no tracer, the group given up and the page held, and any notified undo call fails the program. A seal refusing at entry is an envelope alarm and no verdict; the program's output and exit code are never evidence. The verdict is one unknown-program/UP3 record, kind gate. | tool | Linux's dumpable-to-ownership rule for /proc/<pid> (LXPROCBASEC, LXPROCFS5); seccomp user notification and its ID_VALID, CONTINUE and bypass rules (SECUNOT2MP69); E360's seal and launcher; E359's sealed floor | IMPL | records/author-calls.md:790 (f) with (g) and docs/arcs/parts/lowering-and-emit-LE58.md:811 put a program nobody trusted under the canonical seal; records/author-calls.md:797 and :758 run it only for gates in stage 2, inside the envelope; the seal's refusal paths are program-independent and Phase 158's, so this gate reads only what the program's own code can change, at points its own calls fix, by a root it cannot answer | SH |`
- **Ledger row,** under `## TR · Trust, custody & security`:
  `| E<NN> | sealed-gate | design | Battery gate for the sealed build: the sealed image and launcher installed on a cell-private tmpfs in a pid namespace per run, run in E359's sealed floor, /proc owner, TracerPid, Gid and the exact /secretmem (deleted) mapping read at each notification under ID_VALID, every notified undo call a failure, one UP3 verdict of kind gate | SH |`
- **Arc edits the mint makes:** `UP24`'s element cell to the `E#`.
- **Size:** four to six files, 430 to 600 lines, by analogue (the filter's
  sealed rows and the exec checks are `E359` step 5's, 90 to 130 lines there):
  the observation and its reading in `UP2`'s supervisor, 100 to
  150; the verdict's assembly into `UP3`'s record, 30 to 50; hostile fixtures
  in `E360`'s probe pattern (`prog/e360-seal-probe.prog`, 120 lines at
  `E360 SPEC:257`): one calling `prctl(PR_SET_DUMPABLE, 1)` after the seal,
  one unmapping the page through a hand `nb-sys-munmap`, one built without
  `seal-entry` and declared sealed, one calling `PTRACE_TRACEME`, one
  unmapping the page and then faulting, 150 to 200 together; the phase script
  and its mutants, the namespaced install included, 150 to 200 (`E360`'s front
  end with its namespaced install 200, `E360 SPEC:257-259`).
  Estimated by analogue; nothing was measured but the probes.
- **Rows the gate's phase carries,** for the SPEC. The filter's own rows are
  `E359`'s F1b and F7 to F11 and are not repeated here. U1 to U6 on the
  benign fixture through the launcher; H1 to H5, one per hostile fixture, each
  failing its pinned U-row; L1 no file with the set-group-id bit and group G
  on any persistent filesystem and no surviving process after a run and after
  a SIGKILL of the cell, in `E360`'s I1 pattern; H6 a fixture that, after the
  seal, maps a memfd named `secretmem` and a scratch file of that name, then
  calls a second `memfd_secret`: the second refused and recorded (U5), and
  only one `/secretmem (deleted)` line read; E1 a seal refusal with preconditions held (a fixture install at 0755) writes
  an alarm and no verdict. Mutants, each run: U4 dropped (H2 passes), U3
  dropped (H3 passes), the undo set read as benign (H1, H4 pass), a run
  without `exit_group` counted as a pass (H5 passes), U4 read as a substring
  (H6's look-alikes pass U4 after H2's unmap), a second `memfd_secret`
  continued (H6), the install on a persistent directory (L1), the pid
  namespace dropped (L1, a survivor holds the tmpfs).
- **Where the rows run.** In `UP23`'s battery phase once it exists, a phase of
  its own until then, its number chosen at SPEC (`records/author-calls.md:73`).
  On this VM: U1 to U6, H1 to H6, L1 and E1 run against a cell fixture with
  the filter, the supervisor and the mount and pid namespaces and no Landlock;
  a run through `E359`'s own start host-stops with cause Landlock ABI 0, as
  `E359`'s F2 expects. The hibernation inhibit runs nowhere here.
- **Builds after:** `E360` steps 1 and 2 (the seal and the launcher), `UP2`,
  `UP3`, `E359` step 5's sealed variant with LE-31's `memfd_secret` row,
  `syscall-custody/SC3` (`E77`).
- **Related:** [[arcs/unknown-program-arc]], [[arcs/lowering-and-emit-arc]]
  (`LE58`), [[arcs/syscall-custody-arc]], [[decisions/decision-seal-entry-window]],
  [[decisions/decision-seal-pid-namespace]], [[banks/attack-position]].

Every `E#` named here is already minted (`E20`, `E77`, `E336`, `E359`,
`E360`). Every follow-on is a roster row.

## 7. Residue for the session

Eleven items, none written by this run. Items 1, 3, 4 and 11 closed after
it, as each notes.

1. **`E359` step 5 and `UP2`**: closed by `E359`'s revisit (UP-04, `3349689e`)
   and audit (`b4998b9d`), the sealed variant at `E359 SPEC:502-581`. Still
   owed to `E359`'s text: LE-31's `memfd_secret` row, notified with one
   continue, the seal's (§5b); being written into `E359` by another stage.
2. **`E359` step 7 and requirement 2's text:** a program whose build seals
   carries this gate's verdict in its record before the battery route moves it
   (§5e row 3).
3. **`E360`'s Phase 158 install**: closed by LE-30 (`1804d3f9`), the tmpfs in
   the phase's own mount and pid namespaces, row I1 (`E360 SPEC:121`,
   `:427-439`).
4. **`UP2`'s row** (`unknown-program-arc.md:164`): its ⚑ notes now carry the
   sealed path (UP-04).
5. **The arc's `UP24` row** names X1 to X5; this design reads X3 and X4 as host
   preconditions, adds the launcher's install, the group, the undo set and the
   no-residue row, and names Shape A. The row text is the orchestrator's.
6. **[[banks/attack-position]] Shard 8:** a row for a program that declares a
   protection and does not hold it at run time (CWE-270, CWE-693), held by
   this gate.
7. **[[bug-classes]]:** a pid reused under a reader of another process's
   state (CWE-386), and an observer's set-id install left behind by a kill
   (CWE-459).
8. **A measurement owed on a Landlock host:** a root-applied Landlock domain
   without `no_new_privs` around the launcher keeps the transition, and its
   rules grant execute on the image's path; unmeasurable on 6.12.109 (u7).
9. **The probes** u1 to u7 are archived at
   `records/probes/session-5ac3cc62-up24.tar.xz`. The audit's u8 is owed
   there; its source is at
   `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/session-5ac3cc62-up24-u8.tar.xz`.
10. **Owed research,** §Prior art: Chromium's and Firefox's readouts of a
    sandboxed process, `systemd-analyze security`; an `FD` row.
11. **A candidate for `E360`'s revisit**, noted and not taken here: the seal
    could close its own door after step 4, installing a filter of its own that
    refuses the seal's rows for the rest of the process, which would shrink the
    limit of §5d without waiting for `E20`. It needs `prctl` and `seccomp`
    once, which §5b refuses today, so it is a design question for `E360`.
    Closed by LE-31 (`1c85fcd5`, HOLDS): the one leg it closes, a page re-made
    between notifications, is closed in the cell by the `memfd_secret` row of
    §5b, without `no_new_privs`.

⚑ *2026-11-19, from `E359`'s revisit (UP-04), for this design's audit: §5b's `mmap` row would refuse the entry stub's MAP_PRIVATE|ANON arena, and its `execveat` row reads no path; an absolute path makes `execveat` ignore the descriptor, so the row reads the empty path, fixed argv and empty envp from `/proc/<pid>/mem` as `E359` step 5 now does.*

## Audit 2026-11-22

The DESIGN audit, at `1c85fcd5`, against `E359`'s SPEC as revisited (UP-04,
`3349689e`) and audited (`b4998b9d`), `E360`'s as revisited (LE-30,
`1804d3f9`; LE-31, `1c85fcd5`, HOLDS), and Shard 10 with its continuation.
Verdict **PASS**. Fourteen fixes are made above; the ⚑ note before this
section is applied (fixes 4 and 5).

| # | check | finding |
|---|---|---|
| 1 | Citation truth | `E359`'s step 5 grew by the sealed variant, so every `E359 SPEC` line past 474 had moved (fix 1); `E360 SPEC:452` is `:465` and the front end's size reads 200 (fix 2); §2's Phase 158 harness still read the `/var/lib` install and its `EXIT` trap (fix 3); the probes are archived, which §2 and §7 item 9 said were not (fix 14). The `SECUNOT2MP69` lines cited were opened and hold |
| 2 | Phantom feature | §3 item 1 and §6 built the filter's sealed rows and checked them with F1, now `E359` step 5's sealed variant with F1b and F7 to F11. Moved out of the delta, the size and the rows (fix 6); §3 item 5 narrowed to the cell's install, Phase 158's being LE-30's (fix 7) |
| 3 | Shape honesty | Four distinct shapes; Shape A's costs restated at four continues (fix 8) |
| 4 | Decision discipline | Row 4 rested on exceptions `E359` owed and now states; re-cited (fix 9). Row 5 cites LE-30. No NEEDS-AUTHOR answered inside the run |
| 5 | Mint packet | Band `UNASSIGNED` as the arc holds none; the catalog and ledger rows read "E360's manifest lists" as one source, which UP-04 found false, and two continues; both restated (fix 10). Every `E#` named is minted |
| 6 | Position sweep | Shard 10's first table answered; "Shard 10, continued" carried no table, and four of its classes reach the cell (fix 11). The memory-read row said the supervisor reads no memory, false since `E359` reads the `execveat`'s path, argv and envp (fix 12). The `maps` path field is subject-named, so U4 as a substring match passed a forged page (u8, fix 13) |

Fixes. (1) `E359 SPEC` cites re-pointed in §2, §5c, §5e and the sweep. (2)
`E360 SPEC:465` and the front end's 200. (3) §2's Phase 158 harness row. (4)
§5b's `mmap` row: address 0 with `MAP_FIXED` and `MAP_FIXED_NOREPLACE` masked
out, the stub's private anonymous reservation admitted. (5) §5b's `execveat`
row: `E359`'s reads, the empty path, argv and envp through `mem`, then
`ID_VALID`, and the race's four closures. (6) The filter derivation and F1
out of §3, §6's size and rows, `E359` named as the floor's holder. (7) §3
item 5 against LE-30. (8) Shape A's costs. (9) §5e row 4. (10) The catalog and
ledger rows. (11) A "Shard 10, continued" table. (12) The memory-read row.
(13) U4 read on the exact path field `/secretmem (deleted)`, with probe u8,
fixture H6 and its two mutants. (14) The probe archive cited. Beside them,
from LE-31 by the coordinator's direction: `memfd_secret` notified with the
seal's one continue in §5b, a later one in U5, §5d's first limit narrowed,
§5c's pid namespace per run (LE-30's IM2), and §7 items 1, 3, 4 and 11 marked
closed.

Prior art: FD-226 for argument admission and OpenSSH's self-installed filter
(LE-31's pin) added to §Prior art. Still owed, unchanged: Chromium's and
Firefox's readouts, `systemd-analyze security`, bubblewrap's `--tmpfs` and
`PrivateTmp=` (LE-30).

Blocking the mint: nothing in this design. `E359`'s text does not yet carry
LE-31's `memfd_secret` row, which §5b reads as LE-31 states it and §6's
"Builds after" names; the build waits on it, the mint does not.


⚑ *2026-11-22, from `E359`'s revisit (`records/unknown-program.md` UP-06): the `/proc/<pid>` directory always shows the effective uid, so "owner 0" there refused every launch (measured, `fs.suid_dumpable` 0, 1, 2). E359 step 5 now checks the `exe` inode, `Gid:` effective, `Threads:` 1, and `/proc/<pid>/mem`'s owner 0 for dumpable other than 1. Every "owner 0" in this file means `mem`'s owner.*
