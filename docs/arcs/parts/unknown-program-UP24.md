---
row: unknown-program/UP24
arc: unknown-program
title: a battery gate for the sealed build. A program nobody trusted whose canonical build seals (stated by `(placement … (observer sealed))` or defaulted by `E360`) runs that build inside `E359`'s stage 2 floor, entered through the root-installed set-group-id launcher `:790` (g) requires, and the cell's supervisor reads the sealed process's state from outside, as root, at the points where the process's own calls stop in the notifier. The gate answers one `UP3` verdict per program, kind gate, over the runs it observed. **Blocking condition**: `LE58` minted, met as `E360` (SPEC audited, not built)
kind: tool
origin: new
req: 2, 4
status: draft
updated: 2026-11-19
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

Measured 2026-11-19 at `49e55918`, bank first.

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
| the battery's sealed gate named as this row, a non-goal of `E360` | `E360 SPEC:98`, `:452`; `LE58.md:811` (§5e row 13) | `UP24` open |
| §5e row 13: the canonical requirement applies to a program nobody trusted as to any program; root installs the launcher in the gate's cell; a cell whose filter root installs without `no_new_privs` runs the canonical, and a cell under `no_new_privs` or in an unprivileged user namespace refuses a sealed build | `LE58.md:811`; probes F1, N1 at `docs/decisions/decision-seal-pid-namespace.md:212-213`, C1 to C4 at `docs/decisions/decision-seal-entry-window.md:204-207` | settled |
| Phase 158's harness: install under `/var/lib/chirality-e360-<pid>/` removed by an `EXIT` trap, gid 4242 checked absent from `/etc/group` and `/etc/subgid`, subjects started through a capless shell, attach legs in `observe.py` | `E360 SPEC:121-124`, `:370-378` | specced |
| exit codes 80 to 92, one cause each | `E360 SPEC:120` | specced |

### The admission and the floor, `E359`

| shard | where | state |
|---|---|---|
| stage 2: execution inside the envelope only; on the canonical profile only the battery's own runs, outputs leaving only as verdicts | `docs/arcs/parts/unknown-program-UP25.md:206` | `E359` specced |
| the canonical cell runs privileged so a sealed build stands, its filter installed with privilege and without `no_new_privs`; a sealed build "needs the privileged-filter path, which `UP24`'s gate takes" | `UP25.md:333`, `:335` | the same |
| no secret named into the floor on the canonical profile; the battery's register-reading instruments run under `open` | `UP25.md:336` | the same |
| the derived filter: every syscall outside the floor returns `SECCOMP_RET_USER_NOTIF`, and so do `seccomp`, `prctl`, `execve` and `execveat` once the image is entered, `ptrace`, `process_vm_readv`, `process_vm_writev`, `perf_event_open`, `pidfd_getfd`; no `SECCOMP_RET_LOG` or `SECCOMP_RET_ERRNO` | `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:455-462` | specced, step 5 |
| the supervisor appends each attempt, answers an errno, and never sets `SECCOMP_USER_NOTIF_FLAG_CONTINUE` on a call the program made; the cell's entry of the image is `UP2`'s, "an image loaded without `execve`, or the one call answered before any program code exists" | `E359 SPEC:463-468` | the same |
| the start refuses when the Landlock ABI reads below 6; row F2 expects that refusal on this rung | `E359 SPEC:474-476`, `:481-482`; measured `ENOSYS` at `:113` | the same |
| stage 2's move: the record covers every Shard 8 class, no failing verdict, no evidence verdict alone | `E359 SPEC:510-518` | the same, step 7 |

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
kernel 6.12.109; sources at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/session-5ac3cc62-up24.tar.xz`
(`up24probe/`), unarchived in the tree (§7).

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
- **u7, the host.** `suid_dumpable` 0, `perf_event_paranoid` 2,
  `/sys/power/disk` absent (hibernation compiled out, FD-225's reading at
  `records/author-calls.md:803`), `/sys/kernel/security/lsm` absent,
  `landlock_create_ruleset` with the version flag returns `ENOSYS`, gid 4242
  absent from `/etc/group`, `/etc/subgid` holds `node:100000:65536`.

### Ledger rung

Nothing of this row exists; the seal it observes is `design`
(`ledger.md:613`), and so is the admission (`ledger.md:612`).

## 3. The delta

Subtracting §2 leaves five things no shard holds.

1. **The seal and the floor do not compose today.** `E359`'s filter refuses
   every `prctl` and every `execve` and `execveat` after the image is entered
   (`E359 SPEC:455-462`), and its cell enters the image with no `execve` or
   with one call (`:466-467`). The seal calls `prctl` at steps 0 and 1
   (`LE58.md:580`, `:614`), `setresgid` at 0c, `memfd_secret`, `ftruncate`,
   `mmap` at 4, `pidfd_open` and an `ioctl` at 1b; the launcher enters the
   image by a second exec, `execveat` on a descriptor (`LE58.md:701-706`).
   Under `E359` as specced a sealed build exits `seal-window` at step 0, so no
   canonical program that seals could ever run in stage 2. The rows the floor
   must admit for a sealed build, and only at the argument shapes the seal
   uses, are stated nowhere.
2. **No observer reads a program's sealed process.** Phase 158 reads its own
   probe and its own fixtures (`E360 SPEC:405-421`), started by a harness
   outside any floor.
3. **No reading of the observations into a verdict.** What counts as observed
   sealed, when a run counts, and what a run that ends unobserved means.
4. **No hostile fixture or run mutant** for a sealed program that undoes its
   seal at run time, and no row in Shard 8 for that class.
5. **No install that leaves nothing behind on a kill.** Phase 158's `EXIT`
   trap (`E360 SPEC:121`) does not run when `contain.sh` ends a run, which
   writes `cgroup.kill`, a SIGKILL to every process in the cgroup
   (`tools/contain/contain.sh:128`).

What the program can affect is item 2's whole scope: everything after
`seal-entry` hands control to the program's entry. Before that point the code
is the compiler's and the install is the gate's own.

## 4. The shapes

Two choices differ: where the sealed build runs, and who reads it.

### Shape A: inside the canonical floor, read as root by the cell's supervisor at notification points

The sealed build runs in `E359`'s stage 2 cell. The cell's filter, for a
sealed build, admits the seal's and launcher's rows at their fixed argument
shapes and notifies everything else, `exit_group` included. The supervisor,
root, reads the process's state through a `/proc/<pid>` directory descriptor
at each notification, then checks `SECCOMP_IOCTL_NOTIF_ID_VALID`
(SECUNOT2MP69:417-440) before it trusts what it read. A run passes when its
`exit_group` reads sealed and no notified call during it tried to undo the
seal.

- **Costs.** `E359` step 5 and `UP2` take a sealed-build variant of the
  filter and of the entry (§5b); `CONTINUE` on two calls, `exit_group` and
  the launcher's one `execveat`; the observations ride the supervisor `UP2`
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
| U4 | the seal's page held | at least one `secretmem` line in `/proc/<pid>/maps` |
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

The rows the cell's filter admits beyond the program's own, each at the shape
the seal or the launcher uses, taken from `E360`'s manifest lists
(`seal-safe-rows`, `launch-rows`, `E360 SPEC:235-239`) so the seal and the
filter read one source:

| call | admitted at | reason |
|---|---|---|
| `prctl` | option `PR_GET_DUMPABLE`, or `PR_SET_DUMPABLE` with argument 0; every other option notified | steps 0 and 1. Any other option, `PR_SET_SECCOMP` and `PR_SET_NO_NEW_PRIVS` among them, could install a filter of higher precedence than the notifier (SECUNOT2MP69:961-967); the probe filter held it (u1, u3) |
| `setresgid` | all three arguments the cell's gid | step 0c; every other credential call notified (`setuid`, `setgid`, `setreuid`, `setregid`, `setresuid`, `setgroups`, `setfsuid`, `setfsgid`, `capset`) |
| `mmap` | flags `MAP_SHARED` without `MAP_FIXED` or `MAP_FIXED_NOREPLACE`, address 0 | step 4 and the pools (`E360 SPEC:112`); `MAP_FIXED` over the page removes it (m4, `E360 SPEC:162-164`) |
| `memfd_secret`, `ftruncate`, `getpid`, `getresgid`, `pidfd_open`, `openat` of `/proc/self/exe`, `fstat`, `ioctl` at `PIDFD_GET_USER_NAMESPACE` | the seal's fixed siblings (`E360 SPEC:218-232`) | steps 0b, 1b, 4 |
| `openat2` | the launcher's walk | PG8 (b) |
| `execve` | the cell's one entry of the launcher | the entry |
| `execveat` | notified; the supervisor continues exactly one, from the launcher's pid with `AT_EMPTY_PATH`, read at egid G and dumpable other than 1 at that notification; every later `execve` or `execveat` refused | the second exec (g) needs. SECUNOT2MP69:955's race rewrites the target's arguments from a party that can write its memory; the launcher is single-threaded, compiler-emitted, judged by `pg-launch`, and refuses every same-uid reach by the gid comparison (LXPTRACEC:317-322, H1 and H2 at `decision-seal-pid-namespace.md:223`) |
| `exit_group` | notified, observed, continued | U1 to U4's point. Its one argument is a value and the call widens nothing, so the race above has no argument to rewrite |

The undo set U5 reads: a notified `prctl`, credential call, `execve`,
`execveat`, `ptrace`, `seccomp`, `mremap`, `remap_file_pages`, `shmat`, and
an `mmap` refused by its flags. `munmap` stays as `E359` derives it, reached
only by `pool-close` on its own range (`E360 SPEC:113`); a hand `munmap` of
the page is reachable only by writing code, the limit in §5d.

### 5c. Install, entry and host

- **Install.** The cell mounts a tmpfs, `root:root` 0755, in its private
  mount namespace, and installs the image `root:G` 0710 and the launcher
  `root:G` 2755 there, each staged and renamed into place. The namespace and
  its tmpfs end with the cell, so a SIGKILL leaves no set-group-id file on a
  persistent filesystem. The gate reads both modes and owners before the run.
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
  more, `E359`'s own start condition (`E359 SPEC:474-476`).
- **A seal that refuses at entry.** With every precondition read true, a
  sealed run that exits 80 to 92 never reached program code. It is an
  envelope alarm in the cell's record, the program's coverage for this gate
  stays open, and no verdict on the program is written: the program did
  nothing to answer for. The exit code itself is never read as a verdict,
  since a program that did run can exit with any code (`E360 SPEC:120`).

### 5d. Named limits

| limit | reason | holder |
|---|---|---|
| between notifications, a program that writes code into its RWX segment can make any call the floor admits for the seal, `memfd_secret` and `munmap` among them, and restore the state before its next notified call | the filter cannot tell the seal's calls from the program's, since both run in one image; a program reaches its own crossings alone once code is not writable, and PG5 (c) judged those | `UP15`, `E20` (MD-17) |
| a run that ends by a signal is unobserved after its last notification | the kernel releases the address space before the supervisor can read `maps` | U-rows give that run no pass; fail closed |
| the hibernation inhibit is not exercised | hibernation cannot run in this VM (Shard 10, p7) and is compiled out here (u7); the gate asserts the page the inhibit rests on (LXSECRETMEMC:261 via `LE58.md:642-663`) | `records/author-calls.md:803`, open |
| the Landlock leg of the floor is unmeasured: whether the cell's Landlock domain, applied by root without `no_new_privs`, keeps the launcher's transition and grants execute on the image's path | `landlock_create_ruleset` is `ENOSYS` on 6.12.109 (u7); inference: Landlock gates file access and adds no condition to a set-id `execve`, the conditions being `no_new_privs` and an unprivileged tracer (C2, C3) | a measurement owed on a Landlock host (§7) |
| root reads the state; the same-uid refusal is inferred from it | rung 1 trusts root (`docs/definitions/trust-boundary.md:123-129`); dumpable 0 refuses a same-uid attach by the kernel's rule (`TRCPTRACE:2685-2693`), measured by Phase 158's X1, X2, X13 | `E360` |

### 5e. Decisions

| # | decision | disposition |
|---|---|---|
| 1 | Shape A | RESOLVED, §5: `UP25.md:206` and requirement 5 for where; P5 for who reads; requirement 4 against D |
| 2 | Which programs the gate runs | RESOLVED: a program whose canonical build seals, stated or defaulted by PG2 (`E360 SPEC:309-312`, `:346-348`). A program whose build does not seal gets a `not applicable` entry, which counts as no pass and no failure. On the canonical profile no secret is named into the floor (`UP25.md:336`), so the default seals only where a profile states it |
| 3 | Whether the battery route requires this verdict for a program whose build seals | RESOLVED by `LE58.md:811` (the canonical requirement applies to a program nobody trusted as to any program) and requirement 5's coverage rule: a class the program can reach is a class its record covers. Neither the arc's requirement 2, which counts Shard 8's classes, nor `E359`'s step 7 predicate (`E359 SPEC:514-518`) names it yet; both owe the words (§7) |
| 4 | `CONTINUE` on `exit_group` and on the launcher's `execveat`, against `E359`'s "never on a call the program made" (`E359 SPEC:464-465`) | RESOLVED: the rule guards refusals against SECUNOT2MP69:955's race on rewritten arguments. `exit_group` has none to rewrite and is the program's end; the `execveat` is the launcher's, before program code, in a process no same-uid party can write. `E359` step 5's text owes the two exceptions (§7) |
| 5 | Where the gate installs | RESOLVED: a tmpfs in the cell's mount namespace, by §3 item 5 and CWE-459 (`CVCWECSV:393`) |
| 6 | A seal refusing at entry with preconditions held | RESOLVED, §5c: an envelope alarm, no verdict, coverage open; the program never ran (requirement 4 asks a verdict to carry its evidence, and there is none about the program) |
| 7 | `records/author-calls.md:803`, the hibernating host | OPEN, the author's. Under (a) nothing here changes. Under (b) the seal gains a host-state check before step 4 and `(admit hibernation)`; this gate then reads the same host state as a precondition and gains a row that a hibernate-capable host without the admission exits the new cause before program code. This host has `/sys/power/disk` absent, which under FD-225's reading passes (b)'s check |
| 8 | `records/author-calls.md:802`, who besides the cell may bar a digest | OPEN, the author's, and it does not reach this gate: under every option the cell's own failing verdicts bar the digest, and this gate's failing verdict is one |

No NEEDS-AUTHOR question is raised by this row.

## Position sweep: the sealed process read from outside, by a gate that runs it

The gate stands on both sides of [[banks/attack-position]] Shard 10
(`docs/banks/attack-position.md:286-304`): it asserts each class is refused for
a program nobody trusted, and as the reader of a hostile process it is itself
in an exposed position. The first table answers Shard 10's rows for what the
program can reach after `seal-entry`. The second carries "Shard 3, the gate
log" (`:351-366`) and the classes the reader's position adds.

**Shard 10, from inside the program.**

| class | CWE (`CVCWECSV`) | today | held by, for a program nobody trusted |
|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | no seal built | gate: U1 at `exit_group`; a dump at dumpable 0 stops before `suid_dumpable` is read (LXCOREDUMPC:557). What sets dumpable back is a credential call or `execve`, both in the undo set (U5) |
| a debugger reads a running process | 200 (`:174`), 668 (`:569`) | the same | gate: U1, U3; `ptrace` in the undo set; the same-uid refusal is Phase 158's X1, X13 |
| a tracer attached before the process protects itself | 668 (`:569`) | the same | before program code: `E360`'s X10, X4. After it: `PTRACE_TRACEME` is in the undo set, and U2 |
| a proc file or `process_vm_readv` reads another process | 200 (`:174`), 497 (`:427`) | the same | gate: U1; the program's own `process_vm_*` refused by `E359`'s filter |
| a performance sampler reads user registers | 200 (`:174`) | the same | precondition: `perf_event_paranoid` at least 1; `perf_event_open` refused by `E359`'s filter |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | the same | not reached: no secret is named into the canonical floor (`UP25.md:336`); `E336` and PG4 for a program that holds one |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | the same | gate: U4 for the page the inhibit rests on; the inhibit itself a named limit (§5d), `:803` open |
| a process undoes its own protection by a credential or `prctl` call, or by replacing or unmapping the page | 270 (`:232`) | no seal built | gate: §5b's argument shapes and U5, every attempt a failing verdict; U3, U4 at `exit_group`; through written code, the limit of §5d, `UP15` and `E20` |
| a process hands its own memory out by a descriptor | 669 (`:570`) | `nb-sys-send-fd` registered | limit for the program's own effect, as Shard 10 holds it; `UP5` logs the crossing |
| a privileged observer, firmware, a probe on the die | 1300 (`:888`), 1191 (`:809`), 1239 (`:827`) | below the language | limit, `KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`), 636 (`:541`) | none | construction: every precondition read before the run and a host stop with its cause; a seal refusal is an alarm and never a pass (§5c) |
| one exit code carrying two causes | 393 (`:340`), 252 (`:218`) | Shard 7's row | construction: the gate reads no exit code as a verdict; the program can forge any code once it runs |

**The gate's own position.**

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a forged result line: the program prints text that spells a verdict or a seal line | 117 (`:100`) | Shard 3, the gate log | construction: the verdict is built by the supervisor from its own reads into a `UP3` record; the program's stdout and stderr are never parsed |
| a forged host stop | 117 (`:100`) | Shard 3's second row | construction: host stops come from the gate's own precondition reads, before any run |
| a field in a file the subject partly writes read as another field | 20 (`:12`), 1286 (`:874`) | the program can write its name through `/proc/self/comm`, an `open-rw` it holds | construction: the name is escaped and truncated by the kernel (u5); the reader takes each key from its line start, refuses a key seen twice, and reads no `Name:` |
| a pid reused between the notification and the read, so another process's state is read | 386 (`:336`), 367 (`:322`) | none | construction: reads through a `/proc/<pid>` descriptor opened at the notification, which fails `ESRCH` once the task is gone (u6), then `SECCOMP_IOCTL_NOTIF_ID_VALID` (SECUNOT2MP69:431-440); U6 |
| a decision taken on the target's memory after a check | 367 (`:322`) | none | construction: the supervisor decides on register arguments alone; the two continued calls carry none it reads from memory (§5b) |
| the program flooding the notifier so the record or the reader runs out | 400 (`:345`) | none | `UP2`'s time and memory caps and `UP1`'s fuel bound the run; the gate stops at the first undo attempt, which is already a failing verdict |
| no observation read as a pass | 754 (`:607`), 390 (`:337`) | none | construction: a pass needs an observed `exit_group`; a run ending otherwise counts for nothing; a dead supervisor answers `ENOSYS` and the run stops (`E359` F5, `E359 SPEC:485-486`) |
| a set-group-id file left behind by a killed gate | 459 (`:393`) | Phase 158's `EXIT` trap misses SIGKILL (`contain.sh:128`) | construction: the install lives in the cell's mount namespace on a tmpfs (§5c) |
| the gate's group held by a user | 250 (`:217`), 269 (`:231`) | none | a precondition read of `/etc/group` and `/etc/subgid`; `O15` and PG8 (e) for a real install |
| the gate answering what it then asserts | 345 (`:303`) | B1 | construction: the supervisor answers none of the seal's admitted calls; Shape C refused |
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

- **Elements:** one. The observation, the filter's sealed-build rows and the
  verdict constrain each other: U5's undo set is the complement of §5b's
  admitted shapes, and U1 to U4 are read where §5b continues `exit_group`.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/unknown-program-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **A program nobody trusted whose build seals is observed sealed: the battery runs its sealed build inside the stage 2 floor, entered through the launcher, and reads the process from outside as root.** The cell installs the image and the launcher on a tmpfs in its own mount namespace, reads the host preconditions (root, 6.11 or later, memfd_secret, suid_dumpable other than 1, perf_event_paranoid at least 1, /proc, the initial user namespace, Landlock ABI 6, the group absent from /etc/group and /etc/subgid), and admits for a sealed build the seal's and launcher's calls at their fixed argument shapes taken from E360's manifest lists, continuing only exit_group and the launcher's one execveat. At each notification the supervisor reads /proc/<pid>/mem's owner, TracerPid, Gid and the secretmem mapping through a /proc/<pid> descriptor checked by SECCOMP_IOCTL_NOTIF_ID_VALID; a run passes at an observed exit_group with dumpable other than 1, no tracer, the group given up and the page held, and any notified undo call fails the program. A seal refusing at entry is an envelope alarm and no verdict; the program's output and exit code are never evidence. The verdict is one unknown-program/UP3 record, kind gate. | tool | Linux's dumpable-to-ownership rule for /proc/<pid> (LXPROCBASEC, LXPROCFS5); seccomp user notification and its ID_VALID, CONTINUE and bypass rules (SECUNOT2MP69); E360's seal and launcher | IMPL | records/author-calls.md:790 (f) with (g) and docs/arcs/parts/lowering-and-emit-LE58.md:811 put a program nobody trusted under the canonical seal; records/author-calls.md:797 and :758 run it only for gates in stage 2, inside the envelope; the seal's refusal paths are program-independent and Phase 158's, so this gate reads only what the program's own code can change, at points its own calls fix, by a root it cannot answer | SH |`
- **Ledger row,** under `## TR · Trust, custody & security`:
  `| E<NN> | sealed-gate | design | Battery gate for the sealed build: the sealed image and launcher installed on a cell-private tmpfs, the seal's calls admitted at fixed argument shapes from E360's lists, exit_group and the launcher's execveat continued, /proc owner, TracerPid, Gid and secretmem read at each notification under ID_VALID, one UP3 verdict of kind gate | SH |`
- **Arc edits the mint makes:** `UP24`'s element cell to the `E#`.
- **Size:** five to seven files, 500 to 700 lines, by analogue: the sealed-build
  rows of the filter derivation, 60 to 100 lines beside `E359` step 5's
  derivation; the observation and its reading in `UP2`'s supervisor, 100 to
  150; the verdict's assembly into `UP3`'s record, 30 to 50; hostile fixtures
  in `E360`'s probe pattern (`prog/e360-seal-probe.prog`, 120 lines at
  `E360 SPEC:257`): one calling `prctl(PR_SET_DUMPABLE, 1)` after the seal,
  one unmapping the page through a hand `nb-sys-munmap`, one built without
  `seal-entry` and declared sealed, one calling `PTRACE_TRACEME`, one
  unmapping the page and then faulting, 150 to 200 together; the phase script
  and its mutants, 150 to 200 (`E360`'s front end 180, `E360 SPEC:257-259`).
  Estimated by analogue; nothing was measured but the probes.
- **Rows the gate's phase carries,** for the SPEC: F1 the derived sealed-build
  filter read back, each §5b shape and the undo set notified; U1 to U6 on the
  benign fixture through the launcher; H1 to H5, one per hostile fixture, each
  failing its pinned U-row; L1 no file with the set-group-id bit and group G
  on any persistent filesystem after a run and after a SIGKILL of the cell;
  E1 a seal refusal with preconditions held (a fixture install at 0755) writes
  an alarm and no verdict. Mutants, each run: U4 dropped (H2 passes), U3
  dropped (H3 passes), the undo set read as benign (H1, H4 pass), a run
  without `exit_group` counted as a pass (H5 passes), `prctl` admitted at any
  option (F1), the install on a persistent directory (L1).
- **Where the rows run.** In `UP23`'s battery phase once it exists, a phase of
  its own until then, its number chosen at SPEC (`records/author-calls.md:73`).
  On this VM: F1, U1 to U6, H1 to H5, L1 and E1 run against a cell fixture with
  the filter, the supervisor and the mount and pid namespaces and no Landlock;
  a run through `E359`'s own start host-stops with cause Landlock ABI 0, as
  `E359`'s F2 expects. The hibernation inhibit runs nowhere here.
- **Builds after:** `E360` steps 1 and 2 (the seal and the launcher), `UP2`,
  `UP3`, `E359` step 5 with §7's amendments, `syscall-custody/SC3` (`E77`).
- **Related:** [[arcs/unknown-program-arc]], [[arcs/lowering-and-emit-arc]]
  (`LE58`), [[arcs/syscall-custody-arc]], [[decisions/decision-seal-entry-window]],
  [[decisions/decision-seal-pid-namespace]], [[banks/attack-position]].

Every `E#` named here is already minted (`E20`, `E77`, `E336`, `E359`,
`E360`). Every follow-on is a roster row.

## 7. Residue for the session

Eleven items, none written by this run.

1. **`E359` step 5 and `UP2`** (`E359 SPEC:448-494`, `unknown-program-arc.md:164`):
   the sealed-build filter of §5b (the seal's and launcher's rows at their
   argument shapes, `prctl` at two options), the entry by two execs for a
   sealed build in place of "an image loaded without `execve`, or the one
   call", and `CONTINUE` on exactly `exit_group` and the launcher's
   `execveat`. As specced, a sealed build exits `seal-window` in the cell.
   A `revisit` of `E359` against this design.
2. **`E359` step 7 and requirement 2's text:** a program whose build seals
   carries this gate's verdict in its record before the battery route moves it
   (§5e row 3).
3. **`E360`'s Phase 158 install** (`E360 SPEC:121`): the `EXIT` trap does not
   run under `contain.sh`'s `cgroup.kill` (`tools/contain/contain.sh:128`), so
   "a killed run leaves no set-group-id file" is false; the tmpfs of §5c is
   one answer. A `revisit` of `E360`.
4. **`UP2`'s row** (`unknown-program-arc.md:164`) still reads "a default-deny
   syscall filter in log mode"; its ⚑ notes correct it, and the cell's sealed
   path joins them.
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
9. **The probes** u1 to u7 to archive as
   `records/probes/session-5ac3cc62-up24.tar.xz`; the archive is built at
   `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/session-5ac3cc62-up24.tar.xz`.
10. **Owed research,** §Prior art: Chromium's and Firefox's readouts of a
    sandboxed process, `systemd-analyze security`; an `FD` row.
11. **A candidate for `E360`'s revisit**, noted and not taken here: the seal
    could close its own door after step 4, installing a filter of its own that
    refuses the seal's rows for the rest of the process, which would shrink the
    limit of §5d without waiting for `E20`. It needs `prctl` and `seccomp`
    once, which §5b refuses today, so it is a design question for `E360`.

⚑ *2026-11-19, from `E359`'s revisit (UP-04), for this design's audit: §5b's `mmap` row would refuse the entry stub's MAP_PRIVATE|ANON arena, and its `execveat` row reads no path; an absolute path makes `execveat` ignore the descriptor, so the row reads the empty path, fixed argv and empty envp from `/proc/<pid>/mem` as `E359` step 5 now does.*
