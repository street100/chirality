---
row: lowering-and-emit/LE58
arc: lowering-and-emit
title: the program grain of `records/author-calls.md:769`: a profile states its placement requirement at the entry, and the image's composed placement facts are checked against it at emit, beside the value grain `LE55` (`E336`), the function grain `LE54` (`E334`) and the block grain `LE56`. The paths the value grain cannot see (a core dump, a tracer, the ptrace-gated proc files, swap, a hibernation image, the kernel's register save area) are each refused, declared or named as a limit at their rung. Under the canonical profile a sealed image is entered only through a root-installed set-group-id launcher that checks the image's install and executes the descriptor it checked (`:790` (f) with (g)), and `LE66`'s provenance folds in. **Blocking condition**: `LE54`, `LE55` designed
kind: law
origin: new
req: 4, 6
status: draft
updated: 2026-11-23
---

# lowering-and-emit/LE58: the program grain, a profile's placement requirement checked at the entry

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `b999cb04`, 2026-11-18. Paths are cited under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and the level
is named chirality lower (`records/author-calls.md:782`). `LE56`'s design is
under audit and is cited read-only. The roster row reads `designed`
(`docs/arcs/lowering-and-emit-arc.md:699`). Probes ran on this sandbox's
kernel, Linux 6.12.109, with `suid_dumpable` 0, `core_pattern` `core`,
`perf_event_paranoid` 2, `RLIMIT_MEMLOCK` 8 MiB and no Yama; their sources
(`probe.c`, `core.c`, `fork.c`, `ms.c`) are archived under `le58/` in
`records/probes/session-5ac3cc62-le58.tar.xz`. The DESIGN audit (§8) re-ran
them and added p8 to p13, archived under `src2/` in
`records/probes/session-5ac3cc62-le58-audit.tar.xz`.

Re-worked 2026-11-19 at `HEAD` `27d32229` by the DESIGN re-audit (§9), after
`records/author-calls.md:789` settled by
`docs/decisions/decision-seal-user-namespace.md`, `:790` ruled by the author
2026-11-19, (f) with (g) (`docs/decisions/decision-seal-entry-window.md` §8),
and `:792` settled with it (`docs/decisions/decision-seal-pid-namespace.md`).
`lowering-and-emit/LE66` (`docs/arcs/parts/lowering-and-emit-LE66.md`) folds
into this element; its question 9 selects its §5a left column. The probes those
runs made are summarized in §2 and archived beside this design's
(`session-5ac3cc62-chk790`, `-chk792`, `-rc789`, `-rc792`, `-le66`).

## 1. The obligation

- **The row:** a program states, at the profile that composes it, what
  placement it requires of its secrets, and the compile refuses an image
  whose composed placement facts do not meet it. Two things are stated. Where
  a secret may reside: in registers alone, or in memory as well, the program
  level of `E336`'s `reg` and `mem` rungs. Who may observe the process image
  from outside: nobody short of the OS, or an observer the profile admits.
  The requirement reads the facts the three finer grains export; the one
  piece of code it adds to an image is the seal routine the entry runs
  before the program's first instruction, present only where the
  requirement asks for it, and beside a sealed image it emits the one other
  image the canonical entry needs, the launcher. Every path by which a register or a page of the
  process reaches an observer outside it is disposed: refused at compile or
  at entry, admitted by a stated declaration, or named as a limit at its
  rung. `records/author-calls.md:769` names this grain ("a program (the
  profile states its requirement at the entry)"). `:776` rules `rd-packed`'s
  shipping default and hands the secret-placement half to `:769` and
  `key-custody/KC95`; its verbatim scope, "we need to cover everything we
  can", is the standard this row holds its paths to. `LE55`'s §5c sends the
  dump and attach paths here
  (`docs/arcs/parts/lowering-and-emit-LE55.md:459`, `:621-625`). Under the
  canonical profile the row also owns how a sealed image is entered, the
  set-group-id launcher `:790` rules, and what makes the entered bytes the
  bytes the compile judged, `LE66`'s provenance, folded here
  (`lowering-and-emit-LE66.md` §6).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says": `:769` claims four grains composing through types, and the program
  grain has no code. Requirement 6, "What the emitter decided is read by a
  second instrument that a phase reaches": the judge of §5b reads the placed
  image and its entry after the emitter built them.
- **Goal:** [[goals/self-hosting]] condition 5, through the arc. The
  guarantee serves [[goals/key-custody]] through `KC95`'s ladder and
  [[goals/enforcement]].

## 2. What the tree holds

- **Bank:** [[banks/profile]] is the concept's bank. A profile is a name, a
  manifest, a frozen port set and a target, with two optional clauses,
  `(memory …)` and `(total)` (`docs/banks/profile.md:28-40`). Shard F, the
  `(total)` clause, is the precedent for a demand judged over the closed
  composite (`:175-191`). Shard D, conformance by subtyping, has no live
  referent (`:146-157`). Shard B now records `E261`'s `port-gate`
  (`:110-113`), and the bank lists this row's clause as designed and unminted
  (`:319-323`). [[banks/register-placement]] holds this row as Shard 6, the
  program grain (`docs/banks/register-placement.md:190-225`), and
  [[banks/attack-position]] holds this row's first sweep as Shard 10, the
  process image read from outside (`docs/banks/attack-position.md:286-304`).
  Both banks cite this file by line and predate the fold (§9).

### The profile carrier

| what exists | where | rung | reached by |
|---|---|---|---|
| the form `(profile name (ports p...) (target t) [(memory d)] [(total)])` | `lib/surface/parse.chiral:822` | IMPLEMENTED | every load |
| the clause whitelist: `ports`, `target`, `memory`, `total`; any other head refused as `mf-clause-unknown` | `lib/surface/parse.chiral:959-962`, `:976-977` | ENFORCED (`tools/test/profile-target.sh`) | every load |
| `Profile := (mk-profile name ports target memory total)` | `lib/typing/kernel.chiral:69-70` | IMPLEMENTED | five match sites: `kernel.chiral:273`, `port-gate.chiral:91`, `totality-check.chiral:134`, `compile-front.chiral:432`, the constructor at `parse.chiral:1089` |
| `(memory d)` read by `mf-memory-of`, `linear` or `region`, else `mf-memory-unknown` | `lib/surface/parse.chiral:1043-1059` | ENFORCED | stored, read by nothing downstream |
| `(total)` read by `mf-has-total`; `tot-gate` demands it over the loaded composite, and a source with no `(total)` profile pays nothing | `lib/surface/parse.chiral:1060-1062`, `lib/typing/totality-check.chiral:152-153`, `lib/lowering/compile-front.chiral:496-503` | ENFORCED | `front-load` (`compile-front.chiral:517-527`) |
| several profiles meet at their intersection, so a second declaration can only narrow; no profile means no narrowing at that layer, with the registry's default deny still governing | `lib/lowering/compile-front.chiral:413-423` | IMPLEMENTED | `ports-manifest`, passed to emit at `:491` |
| H7 at emit: every `ti-sys` in the whole image names a registered function with its number, default deny by absence; H8: the object program's crossings lie inside the profile's port set, the byte runtime's arena machinery exempt as substrate | `lib/lowering/compile-emit.chiral:206-213`, `:214-219`, `:230-234` | ENFORCED | every emit |
| the three classes of whole-assembly property: signature-compositional by subtyping; node-local at single-node stage time, "the only place a *closed* composite exists", where `(total)` sits; a named gap | `docs/decisions/decision-profiles.md:102-111` | settled | |
| the canonical profile is the most hardened: "A person who configures nothing gets the strongest handling" | `docs/decisions/decision-ceremony.md:64-66` | settled | no canonical profile object exists in `lib/` |
| a permission a permissive profile grants "is still a port in the type, flipped from loud opt in to quiet default" | `docs/decisions/decision-profiles.md:42-45` | settled | |

No clause names placement: `placement` is refused today by the whitelist at
`parse.chiral:959-962`.

### What the finer grains export to this one

| grain | the fact it hands up | where | rung |
|---|---|---|---|
| value, `E336` | `sec-census`, per def: whether its labelled set L is non-empty and whether any `rung-mem` label appears, "the export §5d row 11 sends to `LE58`" | `docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:369-371`, `:519-520` | DESIGNED (`E336` SPEC `audited`) |
| value, `E336` | a labelled def has no fallback from `rd-packed` (V7), so every def holding a secret passes through the census | `LE55.md:372`, `docs/elements/specs/E301-rd-packed-SPEC.md:443-449` | DESIGNED |
| value, `E336` | no secret live across a hand call, `fork` included (V3); none live across a duplicating syscall (V4); dirty registers zeroed at every call, syscall and return (V5) | `LE55.md:300-311`, `:312-325`, `:326` | DESIGNED |
| value, `E336` | the rung-1 table: a core dump or a debugger reading registers "does not hold; disabling dumps and attach at the entry is a program-grain requirement, `LE58`'s" | `LE55.md:459` | DESIGNED |
| function, `E334` | C5: the entry def is `cv-own`, the stub calling it under that record and reading `rax` alone; C4 binds a tail call to the caller's record | `docs/arcs/parts/lowering-and-emit-LE54.md:358-362`, `:354-357` | DESIGNED (`E334` SPEC) |
| function, `E334` | question 8: "the entry's record and the composed `kept` sets are what a profile's requirement would read", deferred here | `LE54.md:411` | DESIGNED |
| block, `LE56` | a block's `i-sys` meets its registry row at admission (B4); a block's labelled registers meet `E336`'s walk, so blocks report through the same census (question 11); whether library blocks reach the allocator is its NEEDS-AUTHOR question 5 | `docs/arcs/parts/lowering-and-emit-LE56.md:412`, `:369`, `:363` | designed, under audit |

### The entry and the registry

| what exists | where | rung |
|---|---|---|
| the entry stub, 231 bytes of fixed machine code prepended by emit: mmap the 64 GiB arena reservation, mprotect a 256 KiB prefix, store the four arena cells, call the entry, `exit_group` its result; on failure write "can't allocate arena" and exit 1. Its four syscalls are raw bytes outside H7's `ti-sys` scan | `lib/lowering/compile-emit.chiral:23-137`, `:150` | IMPLEMENTED |
| the Linux registry: one number per registered function, Linux numbers in this file alone so a rung-2 backend replaces it | `lib/lowering/tal/target-linux.manifest:1-8` | ENFORCED (H7) |
| registered and relevant: `nb-sys-send-fd` 46 (`:40`), `nb-sys-execveat` 322 (`:45`), `nb-sys-fork` 57 (`:55`), `nb-sys-execve` 59 (`:58`), `nb-signal` 13 (`:64`), `nb-sys-kill` 62 (`:65`), `nb-sys-openat2` 437 fixed to `RESOLVE_NO_XDEV` (`:70`), `nb-sys-pidfd-open` 434 (`:72`), `nb-sys-fstat-ino` 5 (`:73`); absent: `prctl` 157, `ptrace` 101, every `set*id` and `get*id` call, `getpid` 39, `chmod` and `fchmod`, `mlock` and `mlockall`, `memfd_secret` 447 | `target-linux.manifest` | measured by reading every `sys-row` |
| a program reads no argument and no environment variable: the stub passes neither to the entry, and the one in-tree exec writes a fixed `[path, NULL]` argv and a `[NULL]` envp | `compile-emit.chiral:23-137`; `lib/lowering/tal/sys.chiral:287-299` | IMPLEMENTED |
| `execveat` on a descriptor with `AT_EMPTY_PATH`, and `openat2` and `fstat` crossings that hold a check on the descriptor they return | `sys.chiral:259-262`, `:277-301`; `:655`, `:687`, `:697` (`E257`) | IMPLEMENTED |
| the one signal crossing writes `sa_flags` zero, so no handler frame is ever written | `lib/lowering/tal/sys.chiral` `nb-signal-t`; `LE55.md` §2 | IMPLEMENTED |
| an instrument that traces chirality binaries: `step-count.py` single-steps an emitted ELF under ptrace, the child calling `PTRACE_TRACEME` and the parent reading registers with `PTRACE_GETREGS` | `tools/bench/step-count.py:7`, `:62`, `:141` | a live tool |

### The paths, measured on this kernel

| probe | result |
|---|---|
| p1: a sibling at the same uid, target dumpable 1 | `PTRACE_ATTACH`, open of `/proc/<pid>/mem`, `process_vm_readv` and open of `/proc/<pid>/syscall` all succeed |
| p2: the same, after the target calls `prctl(PR_SET_DUMPABLE, 0)` | all four refused: EPERM, EACCES, EPERM, EACCES |
| p3: a tracer seized before that `prctl` | `TracerPid` reads 4 before and 4 after: the attachment survives the call |
| p4: `SIGQUIT` with `RLIMIT_CORE` unlimited | dumpable 1 writes a core and sets `WCOREDUMP`; dumpable 0 writes none |
| p5: dumpable across `fork` and `execve` | the child of a dumpable-0 process reads 0; after `execve` it reads 1 |
| p6: locking the arena as the stub lays it out | `mlockall(MCL_CURRENT\|MCL_FUTURE)` fails ENOMEM under the 64 GiB reservation; `MCL_FUTURE` alone succeeds and leaves the arena's growth by mprotect unlocked (`VmLck` 132 kB after 16 MiB grown and touched); `mlock` of a 16 MiB prefix fails ENOMEM, of 4 MiB succeeds |
| p7: `memfd_secret(0)` at uid 65534 | succeeds; hibernation itself cannot run in this VM (`/sys/power/state` absent) |
| p8 (audit): the target `execve`d inside a user namespace its uid-65534 launcher created, then `prctl(PR_SET_DUMPABLE, 0)`; the observer a uid-65534 sibling in the initial namespace | `PTRACE_SEIZE` and `process_vm_readv` succeed after the seal; the target then reads `TracerPid` nonzero |
| p9 (audit): a perf event (`task-clock`, sampling `PERF_SAMPLE_REGS_USER`, `enable_on_exec`) opened by the uid-65534 parent on its child before the child's `execve`; the new image seals and holds a marker in `r12` | the image reads dumpable 0 and `TracerPid` 0; 920 of 923 samples taken after the seal carry the marker; a fresh `perf_event_open` or `/proc/<pid>/mem` open after the seal is refused |
| p10 (audit): a `/proc/<pid>/mem` descriptor opened `O_RDWR` before the target's `prctl` | after it, a fresh open is refused, and the early descriptor reads the word the target wrote and writes one the target then reads |
| p11 (audit): p9's perf event and p8's namespace launch against one image installed root-owned, mode 0711, so its executor cannot read it | the image reads dumpable 0 at its first instruction; zero samples; the namespace sibling's seize refused. The same image at mode 0755: dumpable 1 at entry, 1049 of 1049 samples carry the marker, the seize succeeds |
| p12 (audit): a tracer seized before the target's `prctl` | after it, `PTRACE_GETREGS` reads the `r12` marker and `PTRACE_PEEKDATA` fails EIO |
| p13 (audit): `pidfd_open` on itself, `ioctl(PIDFD_GET_USER_NAMESPACE)`, `fstat` of the result, with no `/proc` read | inode `0xeffffffd` (`PROC_USER_INIT_INO`) as started; `0xf0000111` after `unshare(CLONE_NEWUSER)` |

The probes the three reconciles and `LE66` ran, each at uid 65534 through
`setpriv` under `tools/contain/contain.sh -m 1024 -t 900`, kernel 6.12.109,
`suid_dumpable` 0. The launcher is `root:4242` at mode 2755 and executes a
fixed path; the image is `root:4242` at 0710.

| probe | result | where |
|---|---|---|
| A2, A3: a tracer attached before `execve` to an image entered at dumpable 0 | it keeps register write, steers past step 2's `TracerPid` read and makes the image write a secret from `.data` | `decision-seal-entry-window.md` §7 |
| B1, B2: a seccomp user-notification filter installed under `no_new_privs` before `execve` | it answers step 0, step 1 and step 2's calls with values of its choosing | the same |
| C1 to C4: the launcher untraced; under a tracer; under `no_new_privs`; under B1's notifier | runs at egid 4242 and the image enters at 0; in the other three the kernel withholds the group and the image's `execve` fails `EACCES` | the same |
| G1, G2: C1 and C2 two pid namespaces deep, the tracer in the outer one | the same results; the kernel's test reads the tracer's capability and no pid namespace (LXCOMMONCAP:916-925) | `decision-seal-pid-namespace.md` §1 |
| H1 to H4: a same-uid party outside the group at the launcher and the image: attach, seize, `/proc/<pid>/mem`, `environ`, `process_vm_readv`, `pidfd_getfd`, per-task perf; handles taken before the launcher's `execve`; a core on `SIGSEGV` | every reach refused (the gid comparison, LXPTRACEC:317-322); the old perf count frozen and the old `mem` descriptor reads 0 bytes; no core | the same, §7 |
| H5: an image entered through the launcher that sets itself dumpable 1, killed by `SIGSEGV` | a core the party reads | the same |
| N1: the launcher run inside `unshare -U -r` | egid 0, the party's own; the image's `execve` fails `EACCES` (LXEXECC:1649-1650) | the same |
| F1: a log-mode seccomp filter root installs without `no_new_privs` | the launcher keeps 4242 and the image runs | the same |
| L1, L2: `LD_PRELOAD` and `LD_LIBRARY_PATH` set, through a glibc launcher and one with no C runtime | the image reads `AT_SECURE` 1 and `LD_PRELOAD` unset | the same |
| K1: a launcher that executes a path its caller names, given the party's program, which forks a `PTRACE_TRACEME` child that executes the image | the image enters at dumpable 0 under the party's tracer and `GETREGS` succeeds | the same |
| U1: root extends a user namespace's gid map to hold 4242, as `newgidmap` does | the same as K1, inside the namespace | the same |
| D1: an image entered through the launcher gives up the group after step 1, `setresgid` to its real gid | egid 65534, dumpable 0; every H1 reach refused | the same |
| P3, P4: an image unreadable to its executor; the same executed by a launcher that still holds its capabilities | enters at dumpable 0, root-owned 0711 or executor-owned 0111; enters at 1 under the capable launcher | FD-208 (`records/findings.md:6109`) |
| R1c: an executor-owned 0111 image rewritten by its owner between runs | the next run enters at dumpable 0 and runs the rewritten bytes | `lowering-and-emit-LE66.md` §2 |
| R2 to R4: a root-owned 0711 image in a root-owned directory; in a directory the party owns; in a sticky directory | every write, `chmod` and replace refused; the party's rename over it succeeds; refused | the same |
| R5 to R7: a launcher that opens its fixed path `O_PATH`, `fstat`s the descriptor, refuses unless uid 0, gid 4242, mode 0710 and regular, then `execveat`s that descriptor; the image misinstalled at 0770; the directory misinstalled to the party | runs; refused; refused, where without the check it would confer the group on the party's file | the same |
| FD-207 item 3: a tracer in an ancestor pid namespace | the target's own `TracerPid` reads 0 while seized | `records/findings.md:6078` |

What the kernel documents for these paths, pinned in FD-207
(`records/findings.md:6078`) at `man-pages-6.20` and kernel `v6.12` since this
design's first audit; FD-210 (`:6166`) pins which register notes a core dump
writes. Lines below are the pinned files', corrected where FD-207 found them
moved:

- the ptrace access check denies a caller without `CAP_SYS_PTRACE` when the
  target's dumpable attribute is not 1 (`TRCPTRACE:2685-2693`, pinned under
  FD-169, `records/findings.md:5429`); it governs opening `/proc/<pid>` files
  (`:2640-2648`), and a caller in the target's own thread group always passes
  (`:2649-2650`); Yama narrows it further where configured (`:2742`), for the
  attach modes only (LXYAMALSMC:362), so no Yama level refuses a per-task perf
  event, which takes a read mode (FD-207 item 2). The access check compares the
  caller's uid and gid with the target's real, effective and saved ids before
  it reads dumpable (LXPTRACEC:317-322). The
  capability that step reads is held "in the user namespace of the target
  process" (`:2693`), and "a process in the parent user namespace whose
  effective UID matches the UID of the creator of a child namespace has all
  capabilities (including `CAP_SYS_PTRACE`)" there (`:2831-2838`).
- From the kernel's own source at tag `v6.12`, read by the DESIGN audit and
  pinned by FD-207 under the `LX` ids, whose lines these are: the dumpable test reads the
  capability in `mm->user_ns`, the namespace the image was executed in
  (`kernel/ptrace.c:340-343`); a tracer already attached reads no memory of a
  non-dumpable image without that capability (`:53-57`); a dumpable of 0 ends
  a core dump before `suid_dumpable` is consulted (`fs/coredump.c:557`), the
  root-only dump being for a dumpable of 2 (`:569`); `commit_creds` writes
  `suid_dumpable` when the effective or filesystem ids change
  (`kernel/cred.c:406-412`); an `execve` of an image its caller cannot read
  sets dumpable to `suid_dumpable` and moves `mm->user_ns` up to a namespace
  privileged over the file (`fs/exec.c:1405-1424`, `:1341-1347`), and removes
  every perf event on the task when the result is not dumpable
  (`:1375-1376`); the `secretmem` user count drops only when the file is
  released (`mm/secretmem.c:117-119`, `:261`), and while it is nonzero
  `hibernation_available()` is false and `hibernate()` returns `EPERM`
  (`kernel/power/hibernate.c:92-97`, `:742-745`).
- `PR_SET_DUMPABLE`: 0 or 1; reset to `suid_dumpable` when the effective or
  filesystem ids change or a set-id or file-capability program is executed;
  a process that is not dumpable cannot be attached (`PR_SET_DUMPABLE.2const`,
  lines 22-66).
- `suid_dumpable` 2 dumps a non-dumpable process "readable by root only"
  (`proc_sys_fs.5`, lines 436-439); `RLIMIT_CORE` "will be ignored if the
  system is configured to pipe core dumps to a program" (`core.5`, lines
  76-77).
- `/proc/<pid>/mem` and `/proc/<pid>/syscall` take a
  `PTRACE_MODE_ATTACH_FSCREDS` check (`proc_pid_mem.5`, 19-21;
  `proc_pid_syscall.5`, LXPROCSYS5:28-30); `/proc/<pid>/syscall` exposes all six
  argument registers, the stack pointer and the program counter (LXPROCSYS5:14-17);
  `process_vm_readv` takes `PTRACE_MODE_ATTACH_REALCREDS`
  (`process_vm_readv.2`, 183).
- `perf_event_open` on a pid takes `CAP_PERFMON` or a
  `PTRACE_MODE_READ_REALCREDS` check (LXPERFOPEN2:103-111);
  sampling every process on a CPU needs `CAP_PERFMON`, `CAP_SYS_ADMIN` or
  `perf_event_paranoid` below 1 (LXPERFOPEN2:89-98); the file's existence is the
  official test for perf support (LXPERFOPEN2:3629-3631).
- suspend "will save a copy of the system's RAM to disk, regardless of memory
  locks" (`mlock.2`, 369-371); locks are not inherited across `fork` (386-387).
- `memfd_secret` pages are locked and kept out of swap, "and hibernation is
  inhibited for as long as any `memfd_secret()` descriptions exist"
  (LXMEMFDSEC2:88-93); Linux 5.14, disabled by default before 6.5
  (LXMEMFDSEC2:138-143).

From pinned rows: the kernel saves every general register into `pt_regs` at
each entry (FD-190, `records/findings.md:5811`); an NMI and an SMI save
registers whatever the interrupt flag says, and a crash dump stops every core
by NMI and copies its frame (FD-131 (a) and §2, `:4340`); Mimosa names "swap,
core dump, hibernation and crash" as the passive routes (FD-131 §1);
TRESOR patched `ptrace` to guard its registers (FD-191, `:5820`).

### Prior art

- OpenSSH's `ssh-agent` calls `platform_disable_tracing(0)` at start
  (SSHAGENTC:2289), which is `prctl(PR_SET_DUMPABLE, 0)` on Linux,
  `procctl(PROC_TRACE_CTL)` on FreeBSD and `PT_DENY_ATTACH` on macOS, fatal
  only when `strict` (`platform-tracing.c:42-71`). It does not look for a
  tracer already attached.
- GnuPG's `disable_core_dumps` sets `RLIMIT_CORE` to 0 (`common/sysutils.c:162-174`),
  which a piped `core_pattern` ignores (`core.5`, 76-77).
- Jasmin zeroizes at an export function's exit and has no process grain
  (FD-202, `records/findings.md:5961`); TRESOR and Mimosa work at ring 0
  (FD-131, FD-191).
- Both are pinned in FD-207 (`SSHPLATTRACE`, `SSHAGENTC`, `GPGSYSUTILS`).
  Query run against FD-131, FD-169, FD-175, FD-190, FD-191 and FD-202 for a
  published program that refuses to run when a tracer is already attached
  after it makes itself undumpable, or that inhibits hibernation for its
  lifetime: NOT FOUND, so §5b's PG6 has no precedent beyond its parts.
- **The entry path, (g).** OpenSSH names a set-group-id install as the way to
  an untraceable process, SSHPLATTRACE:60 "Disable ptrace on Linux without
  sgid bit"; dbus installs its activation helper `root:dbus` at 4750 so only
  the bus's group executes it (DBUSSYSACT:26-28); Chromium installs a
  set-user-id helper (CRSBLINUX:39) that reads its dumpable state back and
  exits with a code per failed stage (CRSUIDSB:337-338, `:490`). Pinned in
  FD-208 and FD-211. No surveyed system refuses or detects a user or pid
  namespace (`decision-seal-user-namespace.md` §4,
  `decision-seal-pid-namespace.md` §4).
- **The image's bytes.** IMA appraises what root owns (IMAPOLICY:224,
  IMAPOLABI:119), OpenSSH's `safe_path` holds a file to a root-only chain
  (SSHMISCC:2319-2321), and IMA, fs-verity, IPE, Apple and systemd each check
  a program's bytes from outside it (`lowering-and-emit-LE66.md` §2, pinned in
  FD-215, `records/findings.md:6291`).
- **A set-id program's inputs.** The kernel does part of the hygiene at a
  set-id `execve` itself: it clears the dangerous personality flags
  (LXEXECC:1308, `:1654-1659`), resets the parent-death signal, clamps
  `RLIMIT_STACK` (LXEXECC:1320-1333) and the alternate signal stack (`:1335`),
  closes close-on-exec descriptors before dumpable changes (`:1312-1317`), and
  turns an empty argv into one empty string, "to ensure confused userspace
  programs don't start processing from argv[1]" (LXEXECC:545-548,
  `:1910-1912`). It keeps ignored signal dispositions (LXKSIGNALC:533-547,
  LXEXECC:1355), resource limits (LXRLIMIT:404) and interval timers
  (LXSETITIMER:202), and lets any process of the same uid signal the result
  (LXKSIGNALC:814-824).

**Ledger rung:** [[status-ledger]] names secret custody "type-level"
(`docs/definitions/status-ledger.md:253`) and holds no program-placement row.
On the four rungs this grain is absent.

## 3. The delta

Subtracting §2:

1. **No carrier.** No profile clause states placement; `placement` is an
   unknown clause today (`parse.chiral:959-962`).
2. **No composition.** `sec-census` is specced to export per-def facts
   (`E336` SPEC:369-371) and nothing reads it. No step joins it over the
   image, and nothing decides what the requirement is when no profile states
   one.
3. **No seal.** Nothing makes a process undumpable, checks for a tracer,
   reads the host's perf setting or inhibits hibernation; the registry holds
   none of the crossings that would (`target-linux.manifest`), and the stub's
   bytes are outside the registry's scan.
4. **No guard against undoing it.** A future registry row for `prctl`, a
   `set*id` call or `ptrace` would let a program relax a seal silently.
5. **No disposition** of the paths the value grain sends here: dumps, attach,
   the proc files, swap, hibernation, the kernel's save area, the host's perf
   sampling, an already-attached tracer.
6. **No entry path.** Nothing enters an image through a set-group-id
   transition: no launcher exists, no install step writes one, and no crossing
   reads the process's group ids or gives a group up (`target-linux.manifest`).
7. **No provenance.** The compile hands the user a file the user owns
   (`bin/chirality:137`), and nothing checks, outside the image or inside it,
   that the bytes entered are the bytes root installed (`LE66` §3).

**Verdict:** a real delta.

## 4. The shapes

Two forks: where the requirement is stated, and how the seal reaches the
process. A third, how a sealed image is entered and what names its bytes, was
weighed outside this file and is settled: the entry path by `:790`'s ruling,
(f) with (g) (`decision-seal-entry-window.md` §2, §7, §8, its options (a) to
(g)), with `:789` and `:792` (`decision-seal-user-namespace.md` §6,
`decision-seal-pid-namespace.md` §5); the root of trust for the bytes by
`LE66`'s shapes A to E (`lowering-and-emit-LE66.md` §4, §5), Shape C in the
launcher and Shape B's step 0b under (g)'s predicate. They are not reopened
here.

### Where the requirement is stated

#### Shape A: a placement clause on the profile, judged at emit over the closed image

- **Form:** `(placement (secrets registers|memory) (observer sealed|open))` beside
  `(memory …)` and `(total)`, stored on `Profile`, projected through the
  front half as the ports are, judged at emit against the image's census.
  Class 2 of `decision-profiles.md:105-108`, the place `(total)` sits.
- **Costs:** a clause parser, one `Profile` field across five match sites, a
  projection, a judge at emit.
- **Forbids:** an image whose facts fall short of what any of its profiles
  states. It requires nothing of the target or of conformance.

#### Shape B: a requirement row in the target, discharged by conformance

- **Form:** the target's `(require …)` rows gain placement atoms, and the
  composite's placement is checked against them by `subtype`, class 1.
- **Costs:** conformance has no live referent (`docs/banks/profile.md:146-157`),
  so this builds whole-assembly conformance first; and the facts are not in
  upper types: per-def residency and the entry live in the lowered image, and
  `LE54` found that a convention on the upper arrow constrains nothing
  (`LE54.md` §5.3 row 4). An upper spelling of placement would have no
  consumer.
- **Forbids:** the same images as A, a year of conformance later.

#### Shape C: no statement, derived from labels

- **Form:** any image holding a secret is sealed and held to registers alone;
  no profile can say otherwise.
- **Costs:** smallest.
- **Forbids:** every observer, the tree's own included: a sealed binary
  refuses `step-count.py`'s `PTRACE_TRACEME` start (`tools/bench/step-count.py:62`),
  and a debugging build of a labelled program cannot be traced. It fails the
  row, which has the profile state the requirement.

### How the seal reaches the process

#### M1: seal bytes in the entry stub

- **Form:** a second stub variant with the seal's syscalls inline.
- **Costs:** raw bytes outside H7's scan and outside every judge
  (`compile-emit.chiral:23-137`); the stub's length moves with the variant;
  a requirement clause would toggle code paths in one artifact, the thing
  [[banks/profile]] says a profile is not (`docs/banks/profile.md:58-63`).
- **Forbids:** nothing M2 does not.

#### M2: a registered seal routine, run first by a generated entry wrapper

- **Form:** `nb-seal`, a hand function in `sys.chiral` built from registered
  crossings, and a wrapper label `seal-entry` whose code calls `nb-seal` and
  tail-calls the program's entry. Under a sealed requirement the image's
  entry is the wrapper; the stub is unchanged. The seal is a module the
  requirement selects, which is what a profile does
  (`docs/decisions/decision-profiles.md` §"The decision"), and the judge
  reads the wrapper as lower-level code.
- **Costs:** one hand function, two registry rows, a generated `TIFn`.
- **Forbids:** any program instruction before the seal, since the wrapper is
  the entry the stub calls.

#### M3: the program calls a seal crossing itself, checked first

- **Form:** `main`'s first effect is a `seal` crossing, and the judge checks
  that it is first.
- **Costs:** every sealed program writes it; the crossing is charged to the
  port set under H8 (`compile-emit.chiral:214-219`); "first" is fragile across
  the passes that reorder pure code.
- **Forbids:** less than M2: pure code on a secret can run before the
  crossing, inside a tracer's view.

## 5. The call

- **Chosen:** Shape A with M2. A states the requirement where `(total)`
  already states one, judged where the composite is closed
  (`decision-profiles.md:105-108`), and reads the facts the finer grains
  export. B waits on conformance and wants an upper spelling with no
  consumer. C removes the declared stance the row and `:769` need for
  measurement and debugging. M2 puts the seal before the program's first
  instruction as checked lower-level code under H7, where M1 hides it in
  bytes no judge reads and M3 lets code run before it. `:769` refused a
  `(regs …)` knob, a clause that selects how code is generated; this clause
  selects no discipline and no pass: it states a requirement the judge
  checks, and the one module it adds is the seal its own requirement names.
- **The entry, settled.** Under the canonical value a sealed image is entered
  only through a root-installed set-group-id launcher whose group alone may
  execute the image, unreadable to that group (`:790` (g)); step 0
  (`seal-window`) stays as the witness to an honest install; a profile that
  runs from a readable install states (f)'s admission naming its starting
  party (`decision-seal-entry-window.md` §8). The canonical seal refuses a
  non-initial user namespace (`seal-userns`), and a profile that runs in one
  states (e)'s admission naming the namespace's owner
  (`decision-seal-user-namespace.md` §6). A pid namespace is not refused; (g)
  keeps the tracer above it off the image (`decision-seal-pid-namespace.md`
  §5). The launcher checks the install on the descriptor it executes, and the
  seal witnesses it inside the image (`LE66` §5a, left column).

### 5a. The clause, specified

```
(placement (secrets registers)          ; or memory
           (observer sealed             ; or open
             (admit namespace-owner     ; optional, under sealed only
                    starting-party hibernation unannounced-power)))
```

- Each axis appears at most once, in either order, and either may be
  omitted. `(admit …)` appears at most once, only inside `(observer sealed …)`,
  and holds one to four atoms, each once. Refusals at parse, each with its own
  message beside `mf-memory-unknown`: `mf-placement-shape` (a malformed clause,
  `admit` under `open` included), `mf-placement-axis` (an unknown axis),
  `mf-placement-value` (an unknown value or admission), `mf-placement-repeat`
  (an axis, an `admit` or an atom twice).
- `Profile` gains `(placement PlaceDecl)`, with
  `PlaceDecl := (place-decl (secrets (Maybe SecAx)) (observer (Maybe ObsAx)))`,
  `SecAx := sx-registers | sx-memory`,
  `ObsAx := (ob-sealed (admits (List Admit))) | ob-open`,
  `Admit := ad-namespace-owner | ad-starting-party | ad-hibernation | ad-unannounced-power`, the last two §10b.
- **The admissions.** Each names a position, never an identity: the seal
  checks nothing about who holds it, since any name it could read is
  spoofable by mapping (`decision-seal-user-namespace.md` §8, first row).
  `namespace-owner` admits the owner of the user namespace the image runs in:
  PG6 step 1b does not run. `starting-party` admits the party that starts the
  program and the window before step 1, and so a readable install: steps 0 and
  0b do not run. `hibernation` and `unannounced-power` skip steps 3b and 3c (§10b). Every other step and refusal holds under each. Two atoms
  in a list over two more `observer` values, since the two compose
  (a rootless container states both) and P6 (`PRINCIPLES.md:222-224`) cuts
  the four-value spelling that enumerates their products.
- **The meet, over every profile in the source:** per axis, the strongest
  value any profile states, `registers` over `memory` and `sealed` over
  `open`, which is `compile-front.chiral:413-418`'s narrowing. Between two
  `sealed` values the meet keeps the admissions every one of them states,
  their intersection, so a composing library cannot widen what the program's
  own profile admits (`decision-seal-user-namespace.md` §7, §8;
  `decision-seal-entry-window.md` §6).
- **The default, for an axis no profile states:** the strongest value when
  the image holds a secret (PG3's census), `sealed` with no admission, and no requirement when it holds
  none. A source with no profile and no label emits today's bytes. The
  authority is `PRINCIPLES.md` §4, the safe shape "the easy, default,
  low-ceremony thing, and the risky shape the one you opt into loudly"
  (`:126-129`). `decision-ceremony.md:64-66` states it for the canonical
  profile, under a ruling whose subject is a ceremony's asks
  (`records/author-calls.md:605`); `:758`, ruled, applies the same rule to a
  canonical-profile refusal outside any ceremony. Both axes govern secrets,
  so an image holding none has nothing the requirement reaches.
- `memory`, `open` and each admission are declarations: a profile writes them
  to admit what the canonical requirement refuses, the loud opt-in of
  `decision-profiles.md:42-45`. Each is admitted, visible in the source that
  composes the program. Nothing binds an admission build to the deployment it
  was written for: whoever launches it in a namespace of their own is the
  owner it admits (`decision-seal-user-namespace.md` §8, corrections).

### 5b. The obligations, PG1 to PG8

Named PG to stay clear of `E301`'s O, `E334`'s C, `E336`'s V and `LE56`'s B
and J.

- **PG1, the clause.** §5a, at parse, through `handle-profile-body`
  (`parse.chiral:1064-1092`) and the whitelist (`:959-962`).
- **PG2, the projection.** `placement-manifest`, the meet of §5a over
  `sig-profiles`, built in the front half beside `ports-manifest`
  (`compile-front.chiral:431-439`) and carried to emit as the ports are
  (`:491`).
- **PG3, the census.** At emit, after placement, `sec-census` over every def
  the allocator placed gives the image's summary: `secret`, true when any
  def's L is non-empty, and `mem`, the first def carrying a `rung-mem` label.
  A def off the allocator holds no label, since `E336`'s V7 refuses a
  labelled def on any other discipline; a hand or library block holding a
  secret is on the allocator under `LE56`'s question 11 and reports through
  the census, and off it V3 refuses every labelled argument into it. The
  requirement takes its defaults from `secret` (§5a).
- **PG4, secrets in registers.** Under `(secrets registers)`, `mem` is
  empty, else the compile is refused with `pg-mem`, naming the def. The
  census `E336` specifies gives a def's name and two flags
  (`E336 SPEC:369-371`), so a binder in the reason needs that export widened,
  owed to `E336` (§7).
- **PG5, the sealed entry.** Under `(observer sealed …)`:
  - (a) emit builds `seal-entry`, a `TIFn` at `cv-own` of arity one whose
    code loads the meet's four admission flags as constants, calls
    `nb-seal` on them and tail-calls the program's entry, and makes it the
    image's entry label; the stub is unchanged, and `E334`'s C4 and C5 and
    `E263`'s rule 5 hold for it as for any entry;
  - (b) the judge refuses an image under a sealed requirement whose entry
    label is not `seal-entry`, or whose `seal-entry` code is other than those
    constants, that call and that tail call (`pg-unsealed`), so an admission
    the meet did not produce cannot reach the seal;
  - (c) the judge refuses an image under a sealed requirement that can reach
    a crossing or a registry row outside the seal-preserving set (`pg-relax`,
    naming the crossing, or the row and its number, and the function that
    reaches it). The set is two lists of names in `target-linux.manifest`
    beside the rows, so the trusted mechanism stays number-free (`:1-8`):
    `seal-safe-crossings`, the crossings a sealed object may call, keyed by
    the entry label H8 compares (`compile-emit.chiral:276`), and
    `seal-safe-rows`, the rows that hand code reached outside a crossing may
    hold: the seal, the substrate and the runtime helpers. The judge walks
    `ti-callee` edges from the image's entry, seeded with `x64-self-calls`
    (`lib/lowering/x64/mach.chiral:618`); at a crossing's entry it checks the
    crossing against the first list and stops, the crossing's own routine
    judged with the crossing; an object call straight to a crossing's
    wrapper is refused, H8's `h8-around` (`compile-emit.chiral:300-307`)
    made independent of the profile under `sealed`; every other function the
    walk reaches that holds a `ti-sys` has its row checked against the second
    list. A crossing enters the first list once it is judged unable to undo
    the seal under every argument the program can pass it, and a row enters
    the second once it is judged unable to undo it under every argument at
    all. Either added without that judgment is refused under `sealed` by its
    absence. That is the registry's own default deny (H7,
    `compile-emit.chiral:206-213`), and `PRINCIPLES.md:126-127` refuses the
    alternative, a list of the bad rows, as "fragile and never complete".
    Kept out on the kernel's own rules: `ptrace` 101, since `PTRACE_TRACEME`
    hands the parent an attachment; a general `prctl` 157, which could set
    dumpable back to 1; `setuid` 105, `setgid` 106, `setreuid` 113,
    `setregid` 114, `setresuid` 117, `setresgid` 119 in any general form,
    `setfsuid` 122, `setfsgid` 123, each of which resets dumpable to
    `suid_dumpable` (LXDUMPABLE2C:42-58; LXCREDC:406-412); and a general
    `mmap` 9 and `munmap` 11, since `MAP_FIXED` over the seal's secretmem
    page replaces it (E360 SPEC probe m4) and `munmap` removes it (m4b),
    either releasing the file and the hibernation inhibit with it
    (LXSECRETMEMC:117-119, `:261`). None of the first ten is registered,
    nor is `chmod` or `fchmod`. `mmap` and `munmap` are (rows 9 and 11,
    `target-linux.manifest:27`, `:29`): the `mmap` crossing stays out of
    `seal-safe-crossings`, so a sealed program does not have it, and both
    rows stay out of `seal-safe-rows`. The pools keep them through
    `pool-create` and `pool-close`, classified in at SPEC: the first fixes
    the address at 0, the protection and `MAP_SHARED` (`sys.chiral:1354-1358`),
    so the kernel places the pool where no mapping is, and the second unmaps
    only the range its linear `Pool` cell holds (`:1444-1455`). `mprotect`
    unmaps nothing (m4b) and stays in both lists. The seal's own crossings
    are fixed-argument siblings on the pattern of `nb-sys-open-ro`'s hardcoded
    `O_RDONLY` (`sys.chiral:30-37`) and the `ioctl` siblings
    (`target-linux.manifest:30-35`), each in `seal-safe-rows` by construction:
    `nb-sys-get-dumpable` and `nb-sys-set-undumpable` (157, writing
    `PR_GET_DUMPABLE`, or `PR_SET_DUMPABLE` and 0, themselves, so no row can
    hand the kernel a 1); `nb-sys-open-self-exe` (257: `AT_FDCWD`,
    `/proc/self/exe`, `O_PATH|O_CLOEXEC`); `nb-sys-fstat-own` (5, returning
    the mode, uid and gid where `nb-sys-fstat-ino` returns `st_ino`);
    `nb-sys-getresgid` (120); `nb-sys-drop-group` (119, arity 0: it reads the
    real gid through `nb-sys-getresgid` and passes it as all three ids, so it
    can only lower the group to the real one, resets dumpable only on the call
    that changes an id, which step 0c makes before step 1, and is a no-op
    after); `nb-sys-getpid` (39); `nb-sys-pidfd-userns` (16,
    `PIDFD_GET_USER_NAMESPACE`, LXPIDFDH:29); `nb-sys-memfd-secret` (447);
    `nb-sys-mmap-shared-page` (9: address 0, one page, `PROT_READ|PROT_WRITE`,
    `MAP_SHARED`, offset 0, the descriptor its one argument, so no caller can
    hand the kernel `MAP_FIXED` or an address). Each of today's crossings is
    classified at SPEC into or out of `seal-safe-crossings`, `execve` and
    `execveat` against PG7, and a crossing added later is out until a commit
    classifies it.
- **PG6, the seal routine.** `nb-seal`, a hand function in `sys.chiral` until
  `LE56`'s blocks type it, then a block at `(cat B) (alt lower)`. It takes the
  four admission flags, runs on the arena the stub initialized, calls only
  registered crossings, and in this order:
  0. unless `starting-party` is admitted: read `PR_GET_DUMPABLE` through
     `nb-sys-get-dumpable` and refuse 1, `seal-window`. The kernel starts at
     `suid_dumpable` an image its executor cannot read or that it enters by a
     set-id transition (LXEXECC:1342-1345), which closes the window: perf
     events are removed (`:1375-1376`), a `/proc/<pid>/mem` descriptor names
     the old image (H3) and an attach at or after entry is refused (p11). Step
     0 witnesses that this ran; against a hostile starting party it is
     answerable (B2), and (g) is what holds there (`decision-seal-entry-window.md`
     §7, corrections). A host with `suid_dumpable` 1 runs no sealed program.
  0b. unless `starting-party` is admitted: open `/proc/self/exe` through
     `nb-sys-open-self-exe`, `fstat` it through `nb-sys-fstat-own`, read the
     process's gids through `nb-sys-getresgid`, and refuse unless the image is
     a regular file, uid 0, mode exactly 0710, its gid equal to the effective
     gid and different from the real gid, `seal-provenance`; an open that fails
     exits `seal-proc`, step 2's cause. The comparison
     shows the image was entered through a set-group-id transition, the
     launcher's, so (g) cannot silently degrade to (f); the launcher walked the
     chain (PG8). `LE66`'s (g) predicate (`lowering-and-emit-LE66.md` §5a). Like
     step 0 it witnesses an honest install, and a party that rewrites the image
     writes it out (`LE66` Shape B); a root install refuses that party (R2).
  0c. give up the group: `nb-sys-drop-group`. Failure exits `seal-group`. The
     image needs the group only to be entered; after 0b nothing in it reads
     the group, so holding it is unnecessary privilege (CWE-250,
     `CVCWECSV:217`) and P6 cuts it. Giving it up here makes `:790`'s
     condition (ii), the group gone before any other program executes or
     loads, a construction for every later `execve`, `execveat` and
     `nb-sys-exec-elf` (`sys.chiral:277`), and for any file the program creates.
     The id change resets dumpable to `suid_dumpable` (LXCREDC:406-412), 0 or 2
     on a host step 0 admitted, and step 1 then writes 0; D1 measured the
     result, every same-uid reach refused at dumpable 0 once the gid
     comparison no longer refuses (LXPTRACEC:317-322). With no transition
     (a readable install under `starting-party`) it changes no id and is a
     no-op. The group's other possible use, a secret released to the
     launcher's group (`LE66` §5a), is given up: no row asks for it.
  1. `prctl(PR_SET_DUMPABLE, 0)` through `nb-sys-set-undumpable`. Failure exits
     `seal-dumpable`.
  1b. unless `namespace-owner` is admitted: refuse a non-initial user
     namespace, `seal-userns`: `nb-sys-getpid`, `nb-sys-pidfd-open` on it,
     `nb-sys-pidfd-userns`, `nb-sys-fstat-ino` on the result, and refuse
     unless the inode is `PROC_USER_INIT_INO`, `0xEFFFFFFD` (LXPROCNSH:45;
     p13), with no `/proc` read. A kernel without the ioctl (before 6.11)
     fails the call and the step exits `seal-userns-unread`, a cause of its
     own, failing closed
     (`decision-seal-user-namespace.md` §6, §7). Under (g) a namespace that
     does not map the launcher's group refuses first, by the kernel's rule
     (LXEXECC:1649-1650, N1).
  2. read `/proc/self/status` through `nb-sys-open-ro`, `nb-sys-read` and
     `nb-sys-close`, and parse `TracerPid`. An open that fails exits
     `seal-proc`; a nonzero value exits `seal-traced`. Under (g) an
     unprivileged tracer present at entry means the kernel withheld the group
     and the image was never entered (G2, C2), so this step is a witness to an
     honest install, as steps 0 and 0b are: it catches a misinstall that
     breaks `:790`'s conditions (i) or (iii) in one pid namespace (K1, U1). It
     is load-bearing under `starting-party`, where a tracer that stays is the
     one window member the admission does not admit. It cannot see a tracer in
     an ancestor pid namespace (FD-207 item 3) or one that steers past it
     (A2). Every file this routine reads is as honest as the mount namespace
     it resolves in, which only root, or an admitted namespace owner, can
     remount.
  3. read `/proc/sys/kernel/perf_event_paranoid`; an absent file means no
     perf support (LXPERFOPEN2:3629-3631) and passes; a value below 1 exits
     `seal-perf`. Then step 3b, hibernation ruled out for the boot, and step 3c, the firmware memory-overwrite request in force (§10a).
  4. `memfd_secret(0)` through `nb-sys-memfd-secret`, then
     `nb-sys-ftruncate` to one page, map it through
     `nb-sys-mmap-shared-page`, and `nb-sys-close` the descriptor. The mapping
     keeps the description alive for the life of the process and of every
     forked child, which inhibits hibernation (LXMEMFDSEC2:90-91;
     LXSECRETMEMC:119, `:261`; LXHIBERNATEC:96), no descriptor number exists
     for the program to close, and PG5 (c) leaves the program no crossing that
     unmaps or replaces the page. Failure exits `seal-hibernate`, a
     `RLIMIT_MEMLOCK` below one page included (LXSECRETMEMC:130-131). The
     inhibit reaches a hibernation whose check runs after the `memfd_secret`
     call. The kernel checks once, at `hibernate()` entry and at
     `/dev/snapshot` open, before it syncs and freezes, and `memfd_secret`
     does not test for a hibernation in progress, so one already past its
     check when this step runs freezes the process and writes it; no step can
     see that (FD-223 §3, `records/findings.md:6473`). Step 3b closes that
     window by refusing a host that can hibernate (question 25, §10a).
  Each exit writes one line to fd 2 naming the step and calls
  `nb-sys-exit-group` with a code distinct from every code the stub, the
  runtime, the arena and the launcher already use, each meaning one cause,
  chosen at SPEC against [[banks/attack-position]] Shard 7's unique-code rule.
  A step that fails never falls through to the next. The routine returns 0 on
  success, and the wrapper discards it.
- **PG7, what crosses a process boundary later.** A forked child inherits
  dumpable 0 (p5), the secretmem mapping and the gids step 0c left, so the
  seal holds in it; a secret is never live across the `fork` call (`E336` V3).
  After `execve` the new image is dumpable (p5), holds none of the old pages
  and none of the launcher's group (step 0c); `E336`'s V3 and V5 leave no
  secret in a register across the hand `nb-sys-execve` call. Neither needs a
  rule here.
- **PG8, the launcher.** The entry path `:790` (g) requires, built by this
  element:
  - (a) **What it is.** A chirality image emitted from one input, the sealed
    image's absolute install path, which emit refuses unless it is absolute
    and made of plain components (`pg-launch-path`). Its entry is a generated
    `launch-entry` whose code calls `nb-launch` on that path constant, and
    `nb-launch` is a hand function in `sys.chiral`. One launcher per sealed
    image: the path is fixed at emit, so the launcher executes only the image
    fixed at install and never a path, file, interpreter or argument its
    caller names (`:790` condition (i), `decision-seal-pid-namespace.md` §7,
    K1). The install step, `ownership-and-trust/O15`, runs the emit and writes
    the launcher `root:G` at mode 2755 beside the image at `root:G` 0710.
  - (b) **What it does** (`LE66` Shape C). Walks the fixed path from `/` one
    component at a time through `nb-sys-openat2-path`, a fixed sibling of row
    437 (`O_PATH|O_NOFOLLOW|O_CLOEXEC`, `RESOLVE_NO_SYMLINKS|RESOLVE_NO_MAGICLINKS`),
    `fstat`ing each held directory through `nb-sys-fstat-own` and refusing
    unless it is uid 0 with no group or other write bit; opens the image the
    same way and refuses unless it is a regular file, uid 0, mode exactly
    0710 and its gid the launcher's effective gid (`nb-sys-getresgid`); then
    `execveat`s that descriptor with `AT_EMPTY_PATH`, a `[path, NULL]` argv
    and a `[NULL]` envp written in its own frame, the pattern of
    `nb-sys-exec-elf` (`sys.chiral:287-301`). The inode checked is the inode
    entered (CWE-367, `CVCWECSV:322`; FD-215 §5). Exits: `launch-open` (a
    component or the image cannot be opened), `launch-provenance` (the
    predicate fails, R6, R7), `launch-exec` (the `execveat` returned: the
    kernel withheld the group under a tracer, `no_new_privs` or a notifier,
    C2 to C4, or an unmapped namespace, N1), each its own code under Shard 7's
    rule. `LE66`'s mount test is dropped: under (g) a `nosuid` mount, or one
    whose superblock the caller's namespace owns, confers no group on the
    launcher, and the image's `execve` then fails by mode (LXEXECC:1649-1650;
    LXNAMESPACEC:5722-5723, FD-215), so the kernel's own test governs and
    `ST_NOSUID`, which reports one of its three conditions, adds nothing (P6).
  - (c) **What it reads.** Nothing its caller wrote: no argument, no
    environment variable, no descriptor it did not open; its own descriptors
    are close-on-exec. §5f's second table sweeps what a hostile caller
    controls.
  - (d) **The judge** refuses a launcher image whose entry label is not
    `launch-entry`, whose `launch-entry` code is other than the call to
    `nb-launch` on the path constant, or that calls a crossing outside the
    launcher set (`nb-sys-openat2-path`, `nb-sys-fstat-own`,
    `nb-sys-getresgid`, `nb-sys-close`, `nb-sys-execveat`, `nb-sys-write`,
    `nb-sys-exit-group`), `pg-launch`. `nb-sys-execve` by path is outside it.
  - (e) **What the install owes, and the seal cannot check.** `:790`'s
    condition (iii): the group lies outside every subordinate gid range a user
    may map (`/etc/subgid` through `newgidmap`) and no user namespace an
    unprivileged party owns maps it (U1). The same reasoning reaches the
    group database, which the condition does not name: a user holding the
    group as a primary or supplementary group, or through a group password
    and `newgrp`, holds it outright and executes the image under a tracer of
    its own, the K1 and U1 class (`decision-seal-pid-namespace.md` §7, "an
    option nobody listed"). Step 0b refuses such a user's direct `execve`
    while it runs honestly (its gid equals the effective gid only through a
    transition), and a tracer steers past it (A2). Both are checks at install,
    `O15`'s, and a named limit of the seal at rung 1, where root's install is
    trusted (`trust-boundary.md:123-129`). The install also stages the files
    and renames them into place, since changing a live path's mode is a race
    (FD-215), `O15`'s as well.

⚑ *2026-11-19, from E360's SPEC audit, probes m4 and m4b
(`records/probes/session-5ac3cc62-e360-sgid.tar.xz`,
`session-5ac3cc62-e360-audit-m4b.tar.xz`): PG5 (c) read the set as one list
of registry rows, a row in once it cannot undo the seal, with step 4 calling
the general `nb-sys-mmap`. m4 measured `mmap` with `MAP_FIXED` replacing a
secretmem mapping and m4b `munmap` removing one, so that rule kept row 9 out
and refused step 4 and every pool, and neither the kept-out list nor the
self-undo row named `mmap`. The set is now two lists judged by a walk from the
entry, rows 9 and 11 are kept out, step 4 maps through a fixed sibling, and
row C8 gates it. `sys.chiral` cites at §2's descriptor row and PG5 (c)
re-taken at `HEAD`.*

### 5c. Every path, disposed

At trust rung 1 the kernel and root are trusted with the secret root
(`docs/definitions/trust-boundary.md:123-129`); rung 2 is chirality on metal
(`:131-135`). "Sealed" and "registers" are the canonical values; the last
column names what a profile's declaration changes.

| path | rung 1, canonical | rung 2 | under a declaration |
|---|---|---|---|
| a core dump on a fatal signal, one any same-uid sender raises included (LXKSIGNALC:814-824): every page and the registers | refused: the image enters at 0 under (g) and step 1 writes 0, so no core is written (p4, H4), whatever `suid_dumpable` says: the kernel stops at a dumpable of 0 before it reads that setting (LXCOREDUMPC:557), and the root-only dump `suid_dumpable` 2 writes (LXPROCFS5:439) is for a dumpable of 2 (LXCOREDUMPC:569), which only an `execve` or a credential change sets (LXCREDC:406-412), the second refused by PG5 (c) after step 0c. On a host at `suid_dumpable` 1 the image enters at 1 and step 0 refuses it; a core the party's signal takes in the interval before that refusal holds the image's memory (H5), a race left unmeasured and a named limit of a host step 0 refuses | `KC62`'s register root (`docs/arcs/key-custody-arc.md:343`) | `open`: a core is written as the host's settings say |
| a debugger or tracer attaching after the entry | refused: until step 0c the image's egid and saved gid are the launcher's group, and the access check refuses a same-uid caller outside it at any dumpable (LXPTRACEC:317-322, H1, H2); after it, dumpable 0 refuses a caller without `CAP_SYS_PTRACE` in the image's user namespace (`TRCPTRACE:2685-2693`, p2, D1). Root holds it, a limit at rung 1. A user namespace whose owner holds it is refused by step 1b, and under (g) first by the kernel when the namespace does not map the group (N1) | the kernel is chirality's | `namespace-owner`: the owner position admitted; `open`: admitted |
| a tracer present before the entry, from any pid namespace: started under one, or seized before the launcher's `execve` | refused by the kernel: it withholds the group from a launcher whose `execve` an unprivileged tracer watches, and the image's `execve` fails `EACCES` (C2, G2 two pid namespaces deep, `launch-exec`). Step 2 stays as a witness against a misinstall (K1, U1). A tracer with `CAP_SYS_PTRACE` in the image's namespace is rung-1 trusted (LXCOMMONCAP:919) | | `starting-party`: a tracer attached before `execve` keeps register write and steers past step 2 (A2, A3), so the admission admits it; one that stays is refused by step 2 in the image's pid namespace (p3) and unseen from an ancestor's (FD-207 item 3). `open`: admitted, which `step-count.py` needs |
| `/proc/<pid>/mem`, `/proc/<pid>/syscall` and the other ptrace-gated proc files; `process_vm_readv`; `perf_event_open` on the pid | refused by the same check, opened at any time after the launcher's `execve` (H1, H2; p2; p9; the man pages of §2). Opened before it: a perf event is removed at an `execve` whose result is not dumpable (LXEXECC:1375-1376) and a `mem` descriptor names the old address space (H3) | | `starting-party`: an early descriptor keeps reading and writing (p10) and an early event keeps sampling (p9), admitted; `open`: admitted |
| sampling every process on a CPU with registers, open to a user without `CAP_PERFMON` when `perf_event_paranoid` is below 1, a cgroup-scoped event included, which is CPU-wide (LXPERFOPEN2:193-194) | refused: PG6 step 3 exits `seal-perf`. The value is read once; lowering it later is root's act, a limit at rung 1 | | `open`: admitted |
| what a party set up before the seal and keeps without an attachment: a perf event (p9), a `/proc/<pid>/mem` descriptor that also writes code (p10), code written by a tracer since detached, a seccomp notifier that answers the seal's calls (B1, B2) | refused: the kernel closes the window at an `execve` that enters at `suid_dumpable` (LXEXECC:1342-1345, `:1375-1376`; p11, H3), and step 0 witnesses it. A notifier needs `no_new_privs`, under which the kernel withholds the group (C3, C4); a filter installed with privilege is root's (F1) | the kernel is chirality's | `starting-party`: admitted, the one exposure that admission names; `open`: admitted |
| an observer that owns the user namespace the image runs in, which any process of the uid that created it does (LXUSERNS7:233-234) | refused: step 1b exits `seal-userns`, and `seal-userns-unread` before 6.11, failing closed; under (g) a namespace that does not map the group refuses first (N1) | the kernel is chirality's | `namespace-owner`: admitted as a position, held by every process of the owner's uid and of each ancestor namespace's owner, spoofable by mapping and unbound to a deployment; steps 2 and 3 read through a mount namespace it controls, and for an image whose owner or group the namespace maps it attaches (`decision-seal-user-namespace.md` §8, probe D). `open`: admitted |
| a party that writes the image's file or its directory, between entries or while it runs (R1c, R3; overlay's lower layer, LXOVLRST:570-571) | refused: root's install in a root-only chain refuses every write, replace and `chmod` (R2); the launcher refuses bytes root did not install, on the descriptor it executes (R6, R7, PG8); the image's mode refuses its `execve` to anything without the group (G2, C2 to C4). An overlay or other tree whose lower layer a non-root party writes is root's deployment, a limit at rung 1 | `ownership-and-trust/O16`'s measured stage | `starting-party`: the admitted party already holds code write in the window (p10, A2), so its rewrite of the file admits nothing more (`LE66` §5e question 6) |
| an image changed at rest while the host is down, or rolled back to an older install | limit at rung 1, where root and the boot are trusted | `O16` | |
| a caller who controls the launcher's process state: environment, arguments, descriptors, limits, signals, timers, namespaces | §5f's second table, class by class | | |
| an observer holding `CAP_SYS_PTRACE`, `CAP_PERFMON` or root; a crash dump; `/proc/kcore` | limit: OS-trusted at rung 1 | ring 0 is chirality's; firmware and the die remain `KC95`'s | |
| swap: pages written to disk, a cgroup's memory pressure included | `reg` words: none in any page (`E336` V2, `E301` O10). `mem` content: refused by PG4. The secretmem page is locked (LXSECRETMEMC:133) | the same | `memory`: admitted; that content's custody is `key-custody/KC89`'s masked window (`key-custody-arc.md:615`); a locked arena is infeasible as the stub lays it out (p6) |
| a hibernation image: every saveable page of RAM, each frozen task's kernel stack and the secretmem pages included, where that task's user registers sit by FD-190, written in plaintext with an unkeyed CRC32 at most (FD-223 §1, §2; the registers an inference across FD-190 and the selector) | refused: PG6 step 3b runs the image only on a host where hibernation cannot run for the boot (§10a), so neither a hibernation checked after step 4 nor one already past its check when step 4 runs (in `hibernate()`'s notifier or sync phase, or through a `/dev/snapshot` a root tool holds open, LXPWRUSERC:266; FD-223 §3) reaches the process; step 4's inhibit stays, and a kernel that refuses `memfd_secret` exits `seal-hibernate`. Root can forge the readouts through the mount namespace, inside rung 1. The warm reset that carries RAM into the next boot is §10f's | the same | `hibernation`: the window FD-223 §3 names, admitted (§10b); `open`: a limit |
| the kernel's register save area at a syscall, an interrupt, an NMI or an SMI | limit: `E336` V5 zeroes the dead secrets before each syscall; an interrupt is unpredictable (FD-190, FD-131, FD-210) | `ownership-and-trust/O14`'s critical sections, the NMI and SMI excepted (FD-131 (a)) | |
| a signal handler frame written to the user stack | holds: no handler is ever entered (`sys.chiral` `nb-signal-t`, `LE55.md` §2) | | |
| a program that undoes its own seal: dumpable set back, credentials changed, `PTRACE_TRACEME`, the secretmem page replaced by `mmap` with `MAP_FIXED` (m4) or unmapped (m4b), either of which releases the file and the hibernation inhibit (LXSECRETMEMC:117-119) | refused at compile: PG5 (c). The `mmap` crossing is outside `seal-safe-crossings` and rows 9 and 11 outside `seal-safe-rows`; the pools' crossings place a pool by the kernel and unmap only its own range | | |
| a program that hands out its own memory: it opens `/proc/self/mem`, which its own thread group may (`TRCPTRACE:2649-2650`), and sends the descriptor (`nb-sys-send-fd`, `target-linux.manifest:40`) | `reg` words are in no page; `mem` content is refused by PG4. Limit: the descriptor is the program's own effect, inside its port set | | `memory`: the program's acknowledged disclosure |
| a host with no `/proc` | refused: PG6 step 0b or step 2 exits, failing closed | | `open`: runs |
| an observer of every CPU happening, registers included | limit, `key-custody/KC95` (`key-custody-arc.md:692`) | limit, `KC95` | |

Nothing reaches an observer silently: each row is a refusal, a stated
declaration or a named limit.

⚑ *2026-11-19, from FD-223 (`records/findings.md:6473`): the hibernation row,
PG6 step 4, question 9 and the catalog row said the inhibit keeps the host
from hibernating a sealed process while it lives. FD-223 read `hibernate()`
and `/dev/snapshot` at v6.12 testing `hibernation_available()` once, before
the sync and the freeze, and `memfd_secret` with no test for a hibernation
in progress, so a hibernation already past its check writes the process's
registers, memory and secretmem page in plaintext. That window is now a named
limit at rung 1, and question 25 asks the author whether the canonical
refuses a host that can hibernate.*

### 5d. The refusals

| reason | raised by | names |
|---|---|---|
| `mf-placement-shape`, `-axis`, `-value`, `-repeat` | PG1, at load | the profile and the clause |
| `pg-mem` | PG4, at emit | the def the census flags |
| `pg-unsealed` | PG5 (b), at emit | the entry label found |
| `pg-relax` | PG5 (c), at emit | the crossing outside `seal-safe-crossings`, or the row outside `seal-safe-rows` and its number, and the function that reaches it |
| `pg-launch-path`, `pg-launch` | PG8 (a) and (d), at the launcher's emit | the path; the entry label or the crossing outside the launcher set |
| `seal-window`, `seal-provenance`, `seal-group`, `seal-dumpable`, `seal-userns`, `seal-userns-unread`, `seal-proc`, `seal-traced`, `seal-perf`, `seal-hibernate-host`, `seal-hibernate-unread`, `seal-power-mor`, `seal-power-mor-autodetect`, `seal-power-mor-unlocked`, `seal-power-mor-unread` (§10c), `seal-hibernate` | PG6, at run, before the program's first instruction | the step, on fd 2, and an exit code per cause |
| `launch-open`, `launch-provenance`, `launch-exec` | PG8 (b), at run, before the image's `execve` | the cause, on fd 2, and an exit code per cause |

### 5e. Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the requirement is stated | RESOLVED: Shape A | class 2 of `decision-profiles.md:105-108`, `(total)`'s precedent; B waits on conformance (`docs/banks/profile.md:146-157`) |
| 2 | How the seal reaches the process | RESOLVED: M2 | the seal precedes the program's first instruction, under H7, as code a judge reads; a profile selects modules (`decision-profiles.md` §"The decision") |
| 3 | The vocabulary | RESOLVED: two axes, `secrets` and `observer`, two values each, and under `sealed` an admission list of four positions, `namespace-owner`, `starting-party`, `hibernation` and `unannounced-power` (the last two §10b) | the program level of `E336`'s `reg` and `mem` rungs (`LE55.md` §5d row 1), and the observer paths of §5c; "A requirement names the minimum rung per axis it needs" (`PRINCIPLES.md:194-196`). The admissions are `decision-seal-user-namespace.md` §6 (e) and `decision-seal-entry-window.md` §5 (f), which leave the spelling here (§7 and §6 of each); a list over enumerated values by P6, since the two compose; no atom reads as an identity check (`decision-seal-user-namespace.md` §8) |
| 4 | The default where no profile states an axis | RESOLVED: the strongest value when the image holds a secret, `sealed` with no admission; none when it holds none | `PRINCIPLES.md:126-129`, stated for the canonical profile at `docs/decisions/decision-ceremony.md:64-66` and applied outside a ceremony by `records/author-calls.md:758` (§5a); no image changes until `crypto-primitives/K68` makes a label |
| 5 | Several profiles | RESOLVED: the strongest stated value per axis; between `sealed` values, the admissions all of them state | `compile-front.chiral:413-418`; `decision-seal-user-namespace.md` §7 |
| 6 | `open`, `memory` or an admission beside a secret | RESOLVED: admitted as declarations | `decision-profiles.md:42-45`; the stance measurement and debugging need (`step-count.py:62`); the two admissions by the decisions of question 3 |
| 7 | A host with no `/proc` | RESOLVED: the seal fails closed | `PRINCIPLES.md:126-129`, `decision-ceremony.md:64-66`; the tracer check has no other source; `open` is the declaration that runs there |
| 8 | A host whose `perf_event_paranoid` admits unprivileged CPU-wide sampling | RESOLVED: the seal refuses to run | such a sampler is an unprivileged observer of the registers, inside the rung-1 claim |
| 9 | Hibernation | RESOLVED for every hibernation whose check runs after PG6 step 4: inhibited for the life of a sealed process through `memfd_secret`, failing closed on a kernel that refuses it. One already past its check is closed by step 3b, question 25 | `PRINCIPLES.md:126-129`, `decision-ceremony.md:64-66`. The cost lands on the host: it cannot hibernate while a sealed program runs, and a kernel before 6.5 without `secretmem.enable` cannot run one (LXMEMFDSEC2:138-143) |
| 10 | `mem` content in swap and hibernation under `memory` | DEFERRED(`key-custody/KC89`) | its masked window keeps memory content under a register-held keystream (`key-custody-arc.md:615`); p6 measures the lock infeasible as the arena stands |
| 11 | The kernel's register copy, the privileged observer, the full observer | DEFERRED(`ownership-and-trust/O14`, `key-custody/KC62`, `key-custody/KC95`) | rung 2 and the hardware observer are theirs (§5c) |
| 12 | What the entry's record and the composed `kept` sets give a requirement (`LE54.md:411`) | RESOLVED: nothing beyond C5 | C5 fixes the entry at `cv-own` (`LE54.md:358-362`); `kept` is internal to C3's composition, and no observer path of §5c reads it |
| 13 | A program nobody trusted (`records/author-calls.md:758`) | RESOLVED: the canonical requirement applies as to any program; the battery's own instruments that read registers run the program under a profile that declares `open` | the battery is `enforcement/N75` (`docs/arcs/enforcement-arc.md:1666`) realized by `unknown-program` (`docs/arcs/unknown-program-arc.md:153`, `:170`, `:173`); its sealed-build gate is `unknown-program/UP24` (`:175`). Under (g) root installs the launcher in the gate's cell, and a cell whose filter root installs without `no_new_privs` runs the canonical (F1); a cell under `no_new_privs` or in an unprivileged user namespace refuses a sealed build (C3, N1), a requirement on `UP2`'s runner (`decision-seal-pid-namespace.md` §3, §7) |
| 14 | The seal on a rung-2 target | DEFERRED(`key-custody/KC62`) | the routine is Linux's, homed with the registry its target replaces (`target-linux.manifest:1-8`) |
| 15 | Hand blocks holding secrets | RESOLVED: reported through the census | `LE56.md:369`; settled either way `LE56`'s question 5 is answered |
| 16 | A sealed image run inside a user namespace that an unprivileged uid created | RESOLVED: under the canonical the seal refuses a non-initial user namespace, PG6 step 1b, `seal-userns`, detected with no `/proc` read and failing closed before 6.11; `(admit namespace-owner)` runs there with every other step | `docs/decisions/decision-seal-user-namespace.md` §6 (e), with §8's corrections, settling `records/author-calls.md:789`; asked by this design's first audit (§8) |
| 17 | What a party sets up between `execve` and PG6 step 1 | RESOLVED: (f) with (g). Under the canonical a sealed image is entered only through the root-installed set-group-id launcher (PG8), step 0 refuses an image entered at dumpable 1 (`seal-window`), and `(admit starting-party)` runs from a readable install with every other step | ruled by the author 2026-11-19, `records/author-calls.md:790` (`docs/decisions/decision-seal-entry-window.md` §8), with (g)'s three conditions (`decision-seal-pid-namespace.md` §7) |
| 18 | A tracer that seized the starting process from an ancestor pid namespace, invisible to step 2 (FD-207 item 3) | RESOLVED: no pid namespace is refused; under (g) the kernel withholds the group from a launcher an unprivileged tracer watches, from any pid namespace (G2) | `docs/decisions/decision-seal-pid-namespace.md` §5, settled with `:790` (`records/author-calls.md:792`) |
| 19 | Whether step 2 keeps its seat under (g) (`decision-seal-pid-namespace.md` §6) | RESOLVED: kept | under the canonical it witnesses an honest install as steps 0 and 0b do, catching a misinstall that breaks condition (i) or (iii) in one pid namespace (K1, U1); under `starting-party` it is the one check against a tracer that stays (p3). P6 holds: it earns its place under the admission, at the cost of one `/proc` read the seal already makes |
| 20 | How long the image holds the launcher's group | RESOLVED: until PG6 step 0c, after the provenance witness and before step 1 | `:790`'s condition (ii) as a construction; CWE-250 and P6, since nothing after 0b reads the group; D1 measured the result. The release of a secret to the launcher's group, which `LE66` §5a lists as (g)'s by-product, is given up: no row asks for it, and a group held for the program's life would carry into every file it creates |
| 21 | The launcher's form | RESOLVED: one compiler-emitted image per sealed image, its path a constant fixed at emit, judged at emit (PG8) | `:790`'s condition (i); `decision-seal-pid-namespace.md` §2 P6 removes a resident launcher; a chirality image reads no argument or environment variable, so the launcher has no input to parse |
| 22 | The sealed image's provenance (`LE66`) | RESOLVED: root's install in a root-only chain, checked by the launcher on the descriptor it executes, witnessed by step 0b under (g)'s predicate | `lowering-and-emit-LE66.md` §5, question 9 selecting §5a's left column; Shapes A, D and E stay as `LE66` disposed them (its questions 3 to 5) |
| 23 | The group database and subordinate ranges the install must keep the launcher's group out of | DEFERRED(`ownership-and-trust/O15`) | `:790`'s condition (iii), extended to the group database (PG8 (e)); the seal cannot read either honestly, and the install step is the one party that writes them |
| 24 | The launcher's `nosuid` mount test (`LE66` Shape C) | RESOLVED: dropped | the kernel's own three-part test governs under (g) (LXNAMESPACEC:5722-5723, FD-215), and `ST_NOSUID` reports one part; P6 |
| 25 | A hibernation already past the kernel's check when PG6 step 4 runs (FD-223 §3) | RESOLVED: the canonical seal refuses, before step 4, a host that can hibernate (step 3b, `seal-hibernate-host`, `seal-hibernate-unread`) and a host whose firmware memory-overwrite request is not in force (step 3c, `seal-power-mor`, `seal-power-mor-unread`); `(admit hibernation)` and `(admit unannounced-power)` skip one each, every other step kept; the `login1` requirement is `LE98`'s step 5e under the second atom (§10) | ruled 2026-11-22, `records/author-calls.md:803` (b) full-featured, with FD-225's readings; `lowering-and-emit-LE98.md` §5e question 9, settled 2026-11-23 by `:605`, `:612` and `:803` (`LE98.md:518`). Host states read correctly (§10a): hibernation compiled out (`/sys/power/state` present, `/sys/power/disk` absent), `nohibernate` or `hibernate=no` before the first `--` under the kernel's quote rule, lockdown at integrity or above with `lockdown` in `lsm`; `ClearMemory` set in `MemoryOverwriteRequestControl`. Every check resets to safe (`:821`, §10d). Cost, measured: shredtower refuses at both steps (probe m5) |

16, 17 and 25 are settled by rulings (25 by `:803` with `LE98`'s question 9),
and 18 to 24 follow from settled documents and the principles cited.

### 5f. Position sweep: the process image read from outside

This design's first sweep is [[banks/attack-position]] Shard 10
(`docs/banks/attack-position.md:286-304`). The nearest other shards are Shard
7, the crossing (`:224-251`), and Shard 8, a program nobody trusted
(`:142-173`). The tables are assembled from the pinned CWE view (`CVCWECSV`),
FD-131, FD-169, FD-175, FD-190, FD-191, FD-207, FD-208, FD-210, FD-211,
FD-215, probes p1 to p13, and the reconciles' and `LE66`'s probes of §2. What
moved since Shard 10 was written is owed to it (§7).

**The process image read from outside.**

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | dumpable 1, a core written (p4) | gate: entry at 0 under (g) and PG6 step 1, row X3 with its mutant; `suid_dumpable` does not reach a dumpable of 0 (LXCOREDUMPC:557); the race at `suid_dumpable` 1 before step 0 refuses (H5), a named limit |
| a debugger reads the registers and memory of a running process | 200 (`:174`), 668 (`:569`) | attach succeeds at the same uid (p1) | gate: the gid comparison until step 0c, PG6 step 1 after it, rows X1, X13 |
| a tracer attached before the process protects itself | 668 (`:569`) | survives the `prctl` and keeps register read and write (p3, p12, A2) | gate: the kernel withholds the launcher's group under an unprivileged tracer from any pid namespace, row X10; PG6 step 2 as witness and under `starting-party`, row X4 |
| what an observer acquires before the protection is applied, kept after it: a perf event, a memory descriptor, a seccomp notifier | 367 (`:322`), 696 (`:594`) | the event samples registers, the descriptor reads and writes and the notifier answers the seal's calls after it (p9, p10, B1, B2) | construction: the kernel's `execve` at `suid_dumpable` removes events and leaves the descriptor on the old image (p11, H3); `no_new_privs` withholds the group (C3, C4); gate: step 0, row X8 |
| an observer holding every capability in the user namespace the process runs in | 269 (`:231`) | attach after the seal succeeds (p8) | gate: PG6 step 1b, row X11; under (g) the kernel's mapping rule first (N1), row X12; admitted by name under `namespace-owner`, its holders named |
| a proc file or `process_vm_readv` reads another process's memory or registers | 200 (`:174`), 497 (`:427`) | open (p1) | gate: the gid comparison and PG6 step 1, row X2 |
| a performance sampler reads user registers | 200 (`:174`) | per-pid by the access check; CPU-wide, cgroup-scoped included, by `perf_event_paranoid`; an event opened before the seal keeps sampling (p9) | gate: PG6 steps 1 and 3, row X6; the earlier event by construction, as above |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | every vreg has a slot today (`lib/lowering/x64/mach.chiral:7-9`) | type: `E336` keeps `reg` words out of pages; gate: PG4 refuses `mem`; `KC89` under `memory` |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | no inhibition; the image plaintext, an unkeyed CRC32 at most (FD-223 §2) | gate: PG6 step 3b, rows H1 to H5 (§10g), refusing a host that can hibernate, and step 4, row X5, for a hibernation checked after it; admitted under `hibernation`; a limit where the declaration is `open` |
| the kernel's register copy at an entry | 316 (`:275`) | FD-190, FD-210 | limit at rung 1; `O14` at rung 2 |
| a process undoes its own protection by a credential or `prctl` call, or by replacing or unmapping the mapping that holds its hibernation inhibit | 270 (`:232`) | no credential or `prctl` crossing registered; the `mmap` crossing and rows 9 and 11 are (`target-linux.manifest:27`, `:29`), and `MAP_FIXED` over a secretmem page removes it (m4) | gate: PG5 (c), refused by absence from the two seal-preserving lists, rows C3 and C8 |
| a process hands its own memory out by a descriptor | 669 (`:570`) | `nb-sys-send-fd` registered (`target-linux.manifest:40`) | type for `reg` words; PG4 for `mem`; limit for the program's own effect |
| one exit code carrying two causes | 393 (`:340`), 252 (`:218`) | the stub exits 1 on arena failure (`compile-emit.chiral:23`) | gate: one code per seal and launcher cause, chosen at SPEC against the census Shard 7 asks for |
| a privileged observer, firmware, a probe on the die | 1300 (`:888`), 1191 (`:809`) | below the language | limit, `KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`), 636 (`:541`) | none | gate: every PG6 step fails closed and none falls through, rows X4, X7, X11 |

**The image written from outside** (`LE66` §5f, its nine rows):

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| the image's bytes rewritten by a party that owns or can write the file, between entries | 732 (`:604`), 276 (`:237`) | every image is its compiler's user's (`bin/chirality:137`); R1c rewrote one and it passed step 0 | construction: root's install (R2), `O15`; gate: PG8's predicate, rows V4, V5; the kernel's group gate |
| the image replaced at its path by a party that can write its directory | 732 (`:604`) | open (R3) | gate: PG8 walks the chain, row V5; step 0b's witness, rows V1, V2 |
| the image's file written while it runs | 732 (`:604`) | `ETXTBSY` on 6.12.109 from a stable revert absent at `v6.12` (R1, FD-215); an overlay's lower layer is not denied (LXOVLRST:570-571) | construction: root's install refuses the open on any kernel (R2); an overlay a non-root party writes is root's deployment, a limit |
| a check of one file followed by the entry of another, by path | 367 (`:322`) | no launcher exists | construction: PG8 enters the descriptor it checked; gate: PG8 (d), row C7 |
| a launcher conferring its group on code its caller selects | 829 (`:665`) | K1 | construction: the path fixed at emit, PG8 (a); gate: row V5 |
| the image's pages served by a filesystem its observer controls | 345 (`:303`) | an unprivileged mount reports any owner (FD-215) | construction: the kernel withholds set-id on such a mount (LXNAMESPACEC:5722-5723), and the fixed path lies in root's tree |
| an image's authenticity read from the image itself | 345 (`:303`), 693 (`:591`) | none built | construction: every holding check sits outside the image, and steps 0, 0b and 2 are witnesses to honest error alone (`LE66` Shape A refused) |
| the human starts a different program than the sealed one: `PATH`, an alias, a shell file the same uid writes | 426 (`:367`), 427 (`:368`) | open | limit, `key-custody/KC75`, the trusted path (`docs/definitions/bug-classes.md:497`) |
| an image changed at rest while the host is down, or rolled back to an older install | 494 (`:424`), 353 (`:311`), 1329 (`:911`) | open | limit at rung 1; `ownership-and-trust/O16` at rung 2 |

**What a hostile caller controls at the launcher**, a set-group-id program,
and so at the image it enters. The caller is a same-uid party outside the
group; root and a holder of the group are rung-1 trusted or the install's to
exclude (PG8 (e)).

| class | CWE (`CVCWECSV`) | what the caller controls | held by |
|---|---|---|---|
| environment variables steer a privileged program: a loader path, a search path, a locale | 454 (`:389`), 15 (`:11`), 427 (`:368`) | the whole environment, preserved across `execve` | construction: neither image has a loader or a C runtime, a chirality program reads no environment variable (§2), the launcher passes a `[NULL]` envp (PG8 (b)); the kernel also sets `AT_SECURE` on the image's `execve` from the group (LXCOMMONCAP:834, `:971`; L1, L2); gate: row X14 |
| arguments steer a privileged program, an empty argv shifting `argv[1]` onto the environment included | 20 (`:12`) | argv, argc 0 included | construction: neither image reads an argument, and the launcher passes `[path, NULL]` (PG8 (b)); the kernel turns argc 0 into one empty string (LXEXECC:545-548, `:1910-1912`) |
| a descriptor the caller left open or closed: a standard descriptor closed so a privileged open lands on it, or one inherited into the privileged program | 403 (`:348`) | every descriptor, 0 to 2 closed included | construction: the launcher's descriptors are `O_PATH` and close-on-exec and it writes nothing but its exit line, so no privileged file exists to land on a standard number; the image gives the group up at step 0c, before its first `open`, so a descriptor that lands on 0 to 2 names only what its user could open; an inherited perf event is removed and an inherited `mem` descriptor names the old address space (H3). The seal's error line on a closed fd 2 is lost and its exit code stands |
| a resource limit set to make a privileged step fail: `RLIMIT_NOFILE`, `RLIMIT_MEMLOCK`, `RLIMIT_AS`, `RLIMIT_STACK`, `RLIMIT_FSIZE`, `RLIMIT_CPU`, `RLIMIT_CORE` | 636 (`:541`), 400 (`:345`) | every limit, preserved across `execve` (LXRLIMIT:404) | construction: a failed crossing in PG6 or PG8 exits with its cause and never falls through, so a limit refuses the run (step 4 under `RLIMIT_MEMLOCK`, LXSECRETMEMC:130-131); the kernel clamps `RLIMIT_STACK` at a set-id `execve` (LXEXECC:1320-1333); `RLIMIT_CORE` reaches no core at dumpable 0 (H4). What remains is a denial, which the same uid holds anyway: a limit at rung 1 |
| signals sent to the privileged program: stop it between a check and a use, kill it mid-step, raise a core | 364 (`:320`), 367 (`:322`) | any signal, since the kill check reads uids alone and the group changes none (LXKSIGNALC:814-824) | construction: PG8 executes the descriptor it checked in a root-only chain, so a stop between check and `execve` changes nothing; no handler is ever entered (`sys.chiral` `nb-signal-t`); no core at dumpable 0 (H4), H5's race a limit above. Stop and kill are a denial, a limit at rung 1 (H1 ran with the launcher asleep) |
| signal dispositions, the blocked mask and interval timers set before `execve` | 705 (`:599`) | `SIG_IGN` dispositions survive (LXKSIGNALC:533-547, LXEXECC:1355), so do interval timers (LXSETITIMER:202) and the blocked mask | construction: the image installs no handler and takes every crossing's error as a value, so an ignored or blocked asynchronous signal changes only which signals end it, and a timer's signal ends it, a denial; a synchronous fault takes its default action whatever the caller set. A limit at rung 1 for the denial |
| process personality and the parent-death signal | 15 (`:11`) | `personality` flags and `PR_SET_PDEATHSIG` | construction: the kernel clears the flags `PER_CLEAR_ON_SETID` names at the launcher's set-group-id `execve` (LXEXECC:1308, `:1657-1659`), neither image registers a personality crossing, and a set-id `execve` resets the parent-death signal (LXEXECC:1321-1322) |
| a tracer, `no_new_privs` or a seccomp filter around the launcher | 269 (`:231`) | any of the three, unprivileged | construction: the kernel withholds the group and the image's `execve` fails (C2 to C4, G2), `launch-exec`, rows X10 and X15; a filter installed with privilege is root's (F1) |
| a user, mount or chroot namespace that swaps the path or the group | 59 (`:50`), 269 (`:231`) | an unprivileged user namespace and what it permits | construction: a set-id file whose owner or group the namespace does not map grants nothing (LXEXECC:1649-1650, N1); a mount over the fixed path or a changed root needs a capability the party holds only there; `RESOLVE_NO_SYMLINKS` refuses a link in the walk (PG8 (b)); row X12 |
| a party that holds the group already: a subordinate gid range, a user namespace map, the group database, a group password | 269 (`:231`), 250 (`:217`) | whatever the host's files grant | the install's, `O15`, PG8 (e): K1 and U1 measured it; step 0b refuses a direct `execve` while it runs honestly; a named limit of the seal at rung 1 |
| the privileged image keeps the group past its need | 250 (`:217`), 271 (`:233`), 273 (`:235`) | the program's later effects: an `execve`, a created file | gate: PG6 step 0c gives it up before step 1 and the program's first instruction, row X13; its failure exits `seal-group` rather than continuing (CWE-273) |
| a resource controller the caller holds over the process: a delegated cgroup that freezes, throttles or presses its memory | 400 (`:345`) | the caller may move the process inside its own delegated subtree (LXCGROUPV2:578-590) | construction: pressure pushes pages, not registers, to swap (`E336` V2) and the secretmem page is locked (LXSECRETMEMC:133); a cgroup perf event is CPU-wide, step 3. Freezing and throttling are a denial, a limit at rung 1 |
| a co-resident process times the image through a shared core or cache, its scheduling and affinity set by the caller | 1300 (`:888`) | `nice`, affinity, the CPU it shares | limit: `docs/definitions/bug-classes.md:409`'s covert and timing channels and `KC95` |
| the launcher's link kept after an upgrade, by a hard link the caller made | 1329 (`:911`), 62 (`:52`) | a hard link where the host allows one to a file the caller cannot write | limit at rung 1: the rolled-back install of the table above; the old launcher still executes only its fixed path, checked (PG8) |
| a trusted-path prompt posed by a look-alike the caller starts | 426 (`:367`) | the user's `PATH`, aliases and terminal | limit, `KC75` (`bug-classes.md:497`) |

Classes here absent from [[bug-classes]] by name, for the register: from the
first table, an observer's acquisition kept past the protection and a
namespace owner's capability over the process (the other three of the first
sweep are at `docs/definitions/bug-classes.md:578-580`); from the second,
`LE66`'s four, an image rewritten or replaced between entries by a party that
can write it or its directory, a launcher's check raced against its exec, an
image served by a filesystem its observer controls, and an image's
authenticity read from the image itself; from the third, a set-id program
steered by process state its caller set, and a party that already holds the
privileged group.

## 6. The mint packet

- **Elements:** one. The clause, the census join, the judge, the seal and the
  launcher constrain each other: the default reads the census, PG5 reads the
  requirement and the admissions the meet produced, the seal is the module PG5
  checks the entry runs, and step 0b's predicate is the launcher's install
  predicate read from inside. `LE66` folds in with no element of its own
  (`lowering-and-emit-LE66.md` §6), as `LE35` folded into `LE60`
  (`docs/arcs/lowering-and-emit-arc.md:312`).
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` frontmatter).
- **Catalog row:**
  `| E<NN> | **A program states where its secrets may live and who may watch it, and a sealed image is entered only through a launcher that checks its install**: the program grain of placement. A profile clause (placement (secrets registers or memory) (observer sealed or open)) states the requirement, sealed taking an admission list of four positions, namespace-owner, starting-party, hibernation and unannounced-power; several profiles meet at the strongest, keeping the admissions all of them state; an axis no profile states takes the strongest value when the image holds a secret and none otherwise. At emit E336's sec-census is joined over the image: under registers a mem label anywhere is refused (pg-mem); under sealed the image's entry is a generated seal-entry calling nb-seal with the meet's admissions before the program's first instruction (pg-unsealed), and a sealed image reaches no crossing or registry row outside the seal-preserving set, two lists in the target registry judged by a call walk from the entry, which ptrace, a general prctl, the general set*id calls and a general mmap and munmap stay out of, so a sealed program has no mmap crossing and keeps its pools (pg-relax). nb-seal refuses an image the kernel entered dumpable, refuses an image not entered through a set-group-id transition from a root install, gives the launcher's group up, makes the process undumpable, refuses a non-initial user namespace, a tracer already attached, a host whose perf_event_paranoid admits unprivileged CPU-wide sampling or with /proc unreadable, a host that can hibernate unless hibernation is compiled out, nohibernate or hibernate=no precedes the command line's --, or lockdown at integrity or above is active, and a host whose firmware memory-overwrite request is not set, then holds a memfd_secret page for its lifetime so no hibernation the kernel checks after that can start; the admissions skip the namespace step, the two entry steps, the hibernation readout or the overwrite readout. A launcher emitted per sealed image, set-group-id root, walks its fixed path from / on O_PATH descriptors, refuses a chain or image root did not install, and execveats the descriptor it checked with a fixed argv and an empty environment (pg-launch at emit). Each failure exits with its own code. Every path from a process image to an outside observer is refused, declared, or named as a limit | law | Linux's ptrace access mode check and PR_SET_DUMPABLE (TRCPTRACE, FD-169, FD-207); the kernel's set-id rule at execve (LXCOMMONCAP, FD-211); OpenSSH's platform_disable_tracing and its set-group-id note; dbus's group-gated activation helper; Chromium's set-user-id sandbox helper; OpenSSH's safe_path; memfd_secret's hibernation inhibit; the kernel's hibernation states read before the program runs (FD-225); the TCG memory-overwrite request as the kernel's RESET_ATTACK_MITIGATION sets it | IMPL | records/author-calls.md:769's program grain under :776, with :789 and :792 settled and :790 ruled (f) with (g), :803 ruled (b): E336 keeps a secret word out of the program's pages and zeroes what it leaves in registers, and the process image still reached any same-uid observer through a core, a tracer, the proc files, a sampler, a hibernation image and whatever was set up before the program ran. The profile names the requirement, the image's composed facts are checked against it, the kernel refuses a set-group-id entry to a watched launcher, and the entry seals the process before any program code runs. Holds at rung 1 against observers short of the OS, with root's install trusted; the kernel's copy is O14's, the full observer KC95's, the install step O15's. Designed by lowering-and-emit/LE58, folding LE66 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Program placement and the sealed entry: the (placement …) clause with its admission list in parse.chiral and four refusals; Profile's placement field in kernel.chiral and its five match sites; placement-manifest in compile-front.chiral; at emit the census join over E336's sec-census, pg-mem, the seal-entry wrapper, pg-unsealed and pg-relax in compile-emit.chiral; the launcher's emit, launch-entry and pg-launch-path and pg-launch; nb-seal (steps 0, 0b, 0c, 1, 1b, 2, 3, 3b, 3c, 4) and nb-launch with eleven new fixed-argument crossings in sys.chiral; their rows, the two seal-preserving lists (seal-safe-crossings, seal-safe-rows) and the launcher set in target-linux.manifest; the program grain's paragraph in lower.md | SH |`
- **The gate**, a new phase numbered at SPEC. Every executed row runs the
  program and its observer at one unprivileged uid through `setpriv` with its
  groups cleared, the image and launcher installed by the suite as root in a
  root-only chain (`root:G` 0710 and 2755, `G` a gid outside every range the
  host maps). The suite runs as root, root passes the access check, and an
  observer at a uid other than the program's is refused by the uid half before
  dumpable is read (LXPTRACEC:316-322), which would leave X1 and X2 green with
  step 1 removed.
  - **Parse rows P1 to P6**, in `tools/test/profile-target.sh`'s pattern, each
    with a run mutant: the clause accepted with both axes, with one, in either
    order, with one to four admissions; each of the four refusals, `admit`
    under `open` among the shape refusals.
  - **Compile rows C1 to C8**, each with a mutant that removes its check and
    reddens it: a hand-set `rung-mem` label refused under a default
    requirement and under `(secrets registers)` (`pg-mem`), and admitted
    under `(secrets memory)`; an image under `(observer sealed)` whose emitter
    is mutated to skip the wrapper (`pg-unsealed`); a fixture registry
    carrying a `setuid` row and its crossing, outside both seal-preserving
    lists, called by an image under `(observer sealed)` (`pg-relax`); a source with no profile and
    no label, its image byte-identical to the build without this element;
    C5, two profiles admitting `namespace-owner` and `starting-party` meet to
    `seal-entry` constants admitting neither; C6, a launcher path with a `..`
    component refused (`pg-launch-path`); C7, a launcher emitter mutated to
    call `nb-sys-execve` by path, refused (`pg-launch`), `LE66`'s V7;
    C8, under `(observer sealed)` an image calling the `mmap` crossing
    refused (`pg-relax`), the same image calling `pool-create` and
    `pool-close` instead admitted, and a fixture hand function reached from
    the entry outside any crossing that calls `nb-sys-munmap` refused.
  - **Executed rows X1 to X15**, on the canonical build through the launcher
    unless the row names another, each seal and launcher step with a mutant
    that drops it and reddens its row:
    X1, attach refused; X2, `/proc/<pid>/mem` and `/proc/<pid>/syscall`
    refused; X3, `kill -QUIT` leaves no core where the same program under
    `open` leaves one; X4, the `(admit starting-party)` build started from a
    readable install under `step-count.py`'s tracer exits `seal-traced` and
    prints its line; X5, `/proc/<pid>/maps` holds the `secretmem` mapping, in
    a forked child too; X6, `perf_event_paranoid` read as 0 through a bind
    mount in a private mount namespace exits `seal-perf`; X7, `/proc` hidden
    the same way exits `seal-proc`;
    X8, the canonical build installed readable at 0755 and executed directly
    exits `seal-window` (p11 against its 0755 run), and the same build under
    `(admit starting-party)` runs with X1 holding;
    X9, the canonical build installed `root:root` 0711 and executed directly
    enters at dumpable 0 and exits `seal-provenance` (step 0b; `LE66` V6,
    G0);
    X10, the launcher started under a `PTRACE_TRACEME` tracer exits
    `launch-exec` and the image never runs (C2), the tracer in the same pid
    namespace and in an ancestor one (G2);
    X11, the `(admit starting-party)` build run inside `unshare -U` exits
    `seal-userns`, and with `(admit namespace-owner starting-party)` runs;
    X12, the launcher run inside `unshare -U -r` exits `launch-exec` (N1);
    X13, after the seal `/proc/<pid>/status` reads the real gid four times on
    its `Gid:` line and dumpable 0, and a same-uid attach is refused (D1);
    X14, the launcher run with `LD_PRELOAD`, `PATH` and a long argv set
    leaves the image an empty `/proc/<pid>/environ` and a `cmdline` of the
    fixed path, read as root;
    X15, the launcher run under `no_new_privs` exits `launch-exec` (C3). H1 to H5, M1, M2 and R2 (§10g) gate the host readouts.
  - **Provenance rows V1 to V5**, from `LE66` §6, each with its mutant: V1,
    an image owned by the running uid at 0111 in the launcher's place is
    refused `launch-provenance`, and executed directly exits
    `seal-provenance` where step 0 alone passes (R1c's precondition); V2, a
    root-owned image in a directory the running uid owns is refused
    `launch-provenance` (R3's precondition); V3, the root-owned image in a
    root-only chain runs through the launcher (R2); V4, the image at 0770
    refused `launch-provenance` (R6); V5, the launcher's directory owned by
    the running uid refused before any rename and, with the party's own file
    renamed over the path, refused again (R7). `LE66`'s V6 is X9 and its V7
    is C7.
  - **A1:** the compiler rebuilt converges `C1 == C2`, equal to the
    committed binary, since no compiler source declares a placement clause.
- **Size:** about 910 lines of compiler and library code: the clause with its
  admission list 80, `Profile` and its match sites 10, the projection and meet
  40, the census join, the walk and the three judges 120, the wrapper 30,
  `nb-seal` 360 (eight steps, the `TracerPid` and integer parses, nine failure
  lines), the eleven crossings 140 (`E257`'s at 15 lines each,
  `sys.chiral:649-721`), the registry rows, the two seal-preserving lists and
  the launcher set 30, the launcher's emit, `nb-launch` and its
  judge 100 (`LE66` Shape C, R5's launcher 30 lines of C for one component).
  The gate about 640: script 380, fixtures 260. Basis: `mf-memory-of`
  (`parse.chiral:1043-1059`) and `port-gate` for the front half, the hand
  functions of `sys.chiral` for the seal and the launcher. At SPEC the build
  may split into commit-sized steps, the clause and judges, the seal, the
  launcher; it stays one element by the constraints above.
- **Order:** after `E330`, `E301`, `E334` and `E336`, whose census this reads;
  `nb-seal` and `nb-launch` move to blocks when `LE56` builds. PG4 and the
  secret default reach a compiled program after `crypto-primitives/K68`; until
  then C1 runs over hand-set labels in `E336`'s K19 pattern, and the seal
  engages by an explicit `(observer sealed)`. The gate installs as root
  itself; a user's sealed program needs `ownership-and-trust/O15`'s install
  step, which consumes the launcher's emit.
- **Owed rows**, for the session to open, since this run writes one file:
  the battery gate of §5e row 13 is open as `unknown-program/UP24`
  (`docs/arcs/unknown-program-arc.md:175`), and its row names X1 to X5 only:
  under (g) it also installs the launcher and runs the canonical build through
  it. **(1)** in [[bug-classes]], the eight classes §5f names absent.
  **(2)** in `ownership-and-trust/O15`'s row, PG8 (e): the launcher's group
  kept out of the group database and group passwords as well as the
  subordinate ranges, and the files staged and renamed into place.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE54`
  (`E334`), `LE55` (`E336`), `LE56`, `LE66`; [[arcs/emitted-speed-arc]] `X19`
  (`E301`); [[arcs/crypto-primitives-arc]] `K68`;
  [[arcs/key-custody-arc]] `KC62`, `KC75`, `KC89`, `KC95`;
  [[arcs/ownership-and-trust-arc]] `O14`, `O15`, `O16`;
  [[arcs/enforcement-arc]] `N75`; [[arcs/unknown-program-arc]] `UP2`, `UP24`;
  [[banks/profile]], [[banks/register-placement]], [[banks/attack-position]];
  [[decisions/decision-profiles]], [[decisions/decision-ceremony]],
  [[decisions/decision-seal-user-namespace]],
  [[decisions/decision-seal-entry-window]],
  [[decisions/decision-seal-pid-namespace]]; `records/author-calls.md:758`,
  `:769`, `:776`, `:782`, `:789`, `:790`, `:792`; FD-131, FD-169, FD-175,
  FD-190, FD-191, FD-202, FD-207, FD-208, FD-210, FD-211, FD-215.

Every `E#` named here is minted. `LE56`, `LE66`, `K68`, `KC62`, `KC75`,
`KC89`, `KC95`, `O14`, `O15`, `O16`, `N75`, `UP2` and `UP24` are roster rows.

## 7. Residue for the session

- **The roster state.** The row (`docs/arcs/lowering-and-emit-arc.md:699`)
  moves by the audit's `--mint`. `LE66`'s row (`:707`) moves to `closed` now
  that this design carries its §6 text (`lowering-and-emit-LE66.md` §6, §7),
  a write outside this run.
- **Owed research.** FD-207 and FD-210 pinned what this design first read
  unpinned, FD-215 pins `LE66`'s sources, and FD-223
  (`records/findings.md:6473`) pins the hibernation image and the blocked
  mask surviving `execve` (§5f's second table). OpenSSH's seccomp argument
  masks, pinned 2026-11-19 in FD-226: published masks admit `MAP_FIXED`, none
  filters `munmap`, so the eleventh sibling stays the carrier and a filter is
  only a second check. FD-225 pinned question 25's three host states,
  logind's default policy and the published secret holders; the overwrite
  request, the kernel's command-line splitting and efivarfs are owed one
  `FD` row (§10h).
- **Question 25** is settled by `:803` with `LE98`'s question 9; §10 holds
  the readouts, the admissions and the boundary with `LE98`.
- **Owed to banks, a `doc-audit` each.** [[banks/attack-position]] Shard 10
  (`:279-297`) predates the fold: its tracer, acquisition and namespace rows,
  `LE66`'s nine rows and §5f's third table. [[banks/register-placement]]
  Shard 6 (`:190-207`) cites this file by line, and the lines moved; its row
  54 reads blocked on `:792`, settled. [[banks/profile]] (`:319-323`) spells
  the clause without its admission list.
- **[[bug-classes]]** lacks the eight classes §5f names absent; three of the
  first sweep are in (`docs/definitions/bug-classes.md:578-580`).
- **`O15`'s row** carries condition (iii) and the staged rename; PG8 (e) adds
  the group database and group passwords (§6, owed row 2).
- **`UP24`'s row** names X1 to X5 only; under (g) the gate installs the
  launcher and runs the canonical build through it (§6).
- **The probes.** p1 to p7 are archived
  (`records/probes/session-5ac3cc62-le58.tar.xz`, `le58/`), p8 to p13 beside
  them (`session-5ac3cc62-le58-audit.tar.xz`, `src2/`), and the reconciles' and
  `LE66`'s under `session-5ac3cc62-chk790`, `-chk792`, `-rc789`, `-rc792` and
  `-le66`.
- **`E336`'s census names no binder** (`E336 SPEC:369-371`); `pg-mem`
  names the def until a `revisit` of `E336` widens the export.

## 8. DESIGN audit, 2026-11-18

Run by `pipeline-audit` at HEAD `a35ba058` against the bundle of
`tools/pack/pack.py lowering-and-emit/LE58 --audit design`. Verdict:
**BLOCKED** on two NEEDS-AUTHOR questions, 16 and 17 of §5e. Nothing minted.
The audit's write surface was this file. Probes were compiled and run one at
a time under `tools/contain/contain.sh -m 1024 -t 900`, from sources outside
the repository.

**What held.**

- **The probes reproduce.** p1 to p7, rebuilt from the archived sources on
  this kernel (6.12.109): every figure of §2's table read the same, `TracerPid`
  reading 4 inside the wrapper's pid namespace.
- **The crossings.** Every crossing `nb-seal` calls besides its two new rows
  is registered: `nb-sys-open-ro` 257 (`target-linux.manifest:46`),
  `nb-sys-read` 0 (`:22`), `nb-sys-write` 1 (`:23`), `nb-sys-close` 3 (`:24`),
  `nb-sys-mmap` 9 (`:27`), whose six arguments carry a descriptor and
  `MAP_SHARED` (`sys.chiral:93-102`), `nb-sys-ftruncate` 77 (`:41`) and
  `nb-sys-exit-group` 231 (`:43`). The two new rows, 157 fixed to
  `PR_SET_DUMPABLE` and 0 and 447, are this element's own and land with it.
  Under question 16 (a) the namespace test adds `nb-sys-pidfd-open` 434,
  registered (`:69`), and an `ioctl` sibling of row 16 on the pattern of
  `:30-35`; under question 17 (a) step 0 adds a second fixed-argument sibling
  of 157 for `PR_GET_DUMPABLE`. Each is owned by this element's SPEC.
- **The default's citation.** `decision-ceremony.md:64-66` says what §5a
  says, under a ruling whose subject is a ceremony's asks (`:605`); the
  general rule is `PRINCIPLES.md` §4, and `:758` is the ruled precedent for
  a canonical-profile refusal outside a ceremony. Sound once scoped (FIX 6).
- **The siblings agree.** `E336`'s census is a def's name and two flags, so
  `pg-mem` names the def (FIX 7). `seal-entry` and the program's entry are
  both `cv-own`, so `E334`'s C4 binds the tail call to one record and C5
  holds (`LE54.md:354-362`). `LE56`'s B4 meets `nb-seal`'s rows when it
  becomes a block (`LE56.md:412`), its question 11 puts a block's secrets
  through the census (`:369`), and question 15 holds whichever way its
  NEEDS-AUTHOR question 5 is answered (`:363`).
- **Phantom feature.** None: `sec-census`, a placement clause, a dumpable
  crossing and `memfd_secret` appear nowhere under `lib/` or `tools/test/`.
- **Shapes.** A, B and C differ in where the requirement lives; M1, M2 and
  M3 in where the seal's code lives. The tree settles neither fork.
- **Citations.** Every `file:line` was opened; the defects are FIXes 3, 6,
  7 and 10 below, and the pins (`TRCPTRACE`, `CVCWECSV`) resolve to the
  quoted text.
- **Prior art for the two new forks.** The kernel's own `execve` rule is the
  published answer to the window: it removes perf monitoring and sets
  dumpable for an image its caller cannot read, its comment reading "Disable
  monitoring for regular users when executing setuid binaries"
  (`fs/exec.c:1368-1376`, unpinned). `TRCPTRACE:2831-2840`, pinned, states
  the namespace caveat for Yama. Queried against `records/findings.md` for
  "user namespace", `perf_event` beyond FD-169, `enable_on_exec`,
  `/proc/<pid>/mem` and `would_dump`: NOT FOUND. OpenSSH and GnuPG (§2)
  handle neither.

**The two FLAGs.** Each is §5e's row in full; the questions, plainly:

- **Question 16.** A program sealed under the canonical value can be run
  inside a user namespace its own uid created, as a rootless container, a
  Flatpak or bubblewrap sandbox, or `unshare -U` does. Every process of that
  uid outside the namespace then holds `CAP_SYS_PTRACE` over it, attaches
  and reads it after the seal (p8), and the namespace's owner can remount
  the files the seal reads. Should the canonical seal refuse to run in such
  a namespace, with `open` the declaration that runs there (the audit's
  recommendation), or should the namespace's owner be named trusted as a
  limit, or should `observer` gain a value admitting the owner?
- **Question 17.** Anything a same-uid party sets up between the program's
  `execve` and the seal's first step survives the seal unseen: a perf event
  opened before `execve` keeps sampling the program's registers for its
  whole life (p9), a `/proc/<pid>/mem` descriptor keeps reading and writing
  its memory (p10), and a tracer can rewrite its code and leave. The kernel
  closes that window by itself when the installed image is unreadable to the
  user who runs it (p11). Should the canonical seal refuse an image the
  kernel did not seal at `execve`, so a sealed program must be installed by
  another owner, root in practice, unreadable to its user, with `open` for
  development builds (the audit's recommendation), or should the party that
  starts the program be named trusted as a limit?

**FIXes made in place.**

1. Header: the probes were said to sit in a scratchpad; they are archived,
   and the audit's p8 to p13 are named.
2. §1: `:776` was read as asking that nothing be left uncovered; its subject
   is `rd-packed`'s default, and its verbatim scope is now quoted as the
   standard this row adopts, with the secret-placement hand-off it names.
3. §2 and §5c: `sys.chiral:728` is the definition line; the `sa_flags`
   statement is `:724-728`.
4. §2: the access check's capability is held in the target's user
   namespace, which the namespace's creator holds from the parent
   (`TRCPTRACE:2693`, `:2831-2838`); the kernel source the audit read is
   listed, unpinned.
5. §2: p8 to p13 added to the measured table.
6. §5a and §5e rows 4, 7 and 9: the default's authority is `PRINCIPLES.md`
   §4, with `decision-ceremony.md:64-66` scoped to its ruling and `:758` as
   the precedent outside a ceremony.
7. PG4 and §5d: `pg-mem` named a binder the census does not export; it
   names the def, and the widening is residue on `E336`.
8. PG5 (c), PG6 step 1, §5d, §5f, §6: the relaxing set was a denylist,
   which `PRINCIPLES.md:126-127` refuses; it is now the seal-preserving set,
   refusal by absence on H7's pattern (`compile-emit.chiral:194-200`), and
   step 1's crossing is `nb-sys-set-undumpable` with its arguments fixed, so
   no row can pass the kernel a 1.
9. PG6 step 2: it claimed a tracer can attach only before the read; that
   holds for an unprivileged tracer outside the image's namespace, and the
   step now says what it cannot see (p8 to p10, p12) and that its reads
   trust the mount namespace.
10. §5c and §5f, the core dump: `suid_dumpable` 2 was named as a residue; a
    dumpable of 0 ends the dump before that setting is read
    (`fs/coredump.c:557`), and the root-only dump needs a dumpable of 2
    (`:569`), which PG5 (c) keeps a credential change from writing.
11. §5c, attach after the entry: the namespace exception added (p8),
    question 16.
12. §5c, a tracer before the entry: refused only while it stays attached,
    which it must to read registers (p12); one that detached is question 17.
13. §5c, the proc files and per-pid perf: refused when opened after step 1;
    a descriptor or event from before survives (p9, p10), question 17.
14. §5c, CPU-wide sampling: the value is read once, a later change root's.
15. §5c: two rows added, the window and the namespace owner, and the closing
    sentence made conditional on questions 16 and 17.
16. §5f: two classes added (CWE 367 and 696, CWE 269), the tracer and
    sampler rows widened, and the count of classes absent from
    [[bug-classes]] raised to five, here and in §6's owed row (2).
17. §6, rows X1 to X7: the observer alone was dropped to an unprivileged
    uid, and an observer at another uid is refused before dumpable is read
    (`kernel/ptrace.c:316-325`), so X1 and X2 would pass with step 1
    removed; both now run at one uid.
18. §7: the kernel sources join the owed `FD` row, the `secretmem` question
    is answered from source (unpinned), and the audit's probes and `E336`'s
    binder are residue.

**Next step.** The author answers questions 16 and 17; the answers go into
§5b, §5c and §6 (a step 0, a namespace step, their refusals, gate rows for
p8 to p11, the size), and the design returns to this gate. On PASS the gate
runs `python3 tools/pack/pack.py lowering-and-emit/LE58 --mint`.

⚑ *2026-11-18, from FD-207 (`records/findings.md`), for the design's next touch:
(1) PG6 step 2 cannot see a tracer in an ancestor pid namespace, because the
kernel writes `TracerPid` as `task_pid_nr_ns(tracer, ns)`, which reads 0 there
(LXPROCARRAYC:165, LXPIDC:485-496). Measured on 6.12.109: a process inside
`unshare -Urpf --mount-proc`, seized from the parent namespace, read
`TracerPid: 0` while the outside view read the tracer's pid. Question 16
widens from the user namespace to the pid namespace, and question 17's option
(a) closes it. Both are under reconcile at `records/author-calls.md:789` and
`:790`. (2) §2's "Yama narrows it further" holds for attach-mode access only.
A per-task perf event uses read mode, which no `ptrace_scope` level refuses,
so only dumpable 0 stops it. (3) Three citations do not resolve at the pinned
versions: `proc_pid_syscall.5` 53-55 and 39-43 are 28-30 and 14-17 in
man-pages-6.20, and `ssh-agent.c:2356` is 2289 at V_10_6_P2. FD-207 pins the
kernel at v6.12, so every kernel line this design cites resolves.*

*Folded 2026-11-19 by §9: (1) is §5e question 18 and §5c's tracer row, (2)
and (3) are FIXes 10 and 11.*

## 9. DESIGN re-audit, 2026-11-19

Run by `pipeline-audit` at HEAD `27d32229` against the bundle of
`tools/pack/pack.py lowering-and-emit/LE58 --audit design`. Verdict:
**PASS**; the gate runs `--mint`. The write surface was this file and the
row's roster line. No probe ran: every measurement the fold leans on is the
reconciles', `LE66`'s or FD-207's, archived (§7). The kernel lines the new
text cites were opened in the pinned sources (`LXEXECC`, `LXCOMMONCAP`,
`LXPTRACEC`, `LXKSIGNALC`, `LXCREDC`, `LXSECRETMEMC`, `LXNAMESPACEC`,
`LXPERFOPEN2`, `LXSETITIMER`, `LXRLIMIT`, `LXCGROUPV2`, `EXECVEAT2`).

**What it gated.** Questions 16 and 17 settled (`:789` by
`decision-seal-user-namespace.md`; `:790` ruled (f) with (g), §8 of
`decision-seal-entry-window.md`; `:792` with it), folded with `LE66` whose
question 9 selects its §5a left column. The result: an admission list on
`sealed` (§5a), the seal's steps 0, 0b, 0c and 1b (PG6), the launcher (PG8),
§5c without an open row, §5f with the provenance rows and a sweep of what a
hostile caller controls at the launcher, and the mint packet.

**The checks.**

1. **Citation truth.** Every `file:line` in §2 re-opened. Moved since
   `b999cb04`: the entry stub (231 bytes, `compile-emit.chiral:23-137`,
   `:150`), H7 and H8 (`:206-219`), three registry rows, the man-page lines
   FD-207 corrected, and the profile bank, now current. FIXes below.
2. **Phantom feature.** None: no launcher, no `getresgid` or `setresgid`
   crossing, no `PR_GET_DUMPABLE`, no seal, census or placement code under
   `lib/`, `prog/`, `tools/test/` or `bin/`.
3. **Shape honesty.** The entry path and the root of trust were weighed
   outside this file, in the three decision notes and `LE66` §4; §4 now cites
   them as settled.
4. **Decision discipline.** Questions 16 and 17 cite the settled notes and
   the ruling; 18 to 24 cite settled documents and the principles; every
   DEFERRED names a roster row (`KC89`, `O14`, `KC62`, `KC95`, `O15`). No
   question was answered for the author: question 20, the group's lifetime,
   follows from condition (ii), CWE-250 and P6, and gives up only a by-product
   no row asks for.
5. **Mint packet soundness.** Band `UNASSIGNED`, as the bundle requires. The
   catalog row carried `registers|memory` and `sealed|open` inside a cell, so
   the row split into nine columns where the catalog holds seven: FIX 24.
   Both rows now count seven and five cells, the `E#`s named are minted, and
   the one-element reason holds with `LE66` folded.
6. **Position sweep.** The launcher's set-id inputs a hostile caller controls
   (environment, arguments, descriptors, limits, signals, timers,
   personality, tracer and filter, namespaces, a party already holding the
   group, the group kept past its need, cgroups, co-residence, a kept link,
   the trusted path) are swept in §5f's third table, each answered by
   construction, a gate row or a named limit. `LE66`'s nine rows are the
   second table.

**Prior art.** Stated in §2: (g) is OpenSSH's set-group-id note
(SSHPLATTRACE:60), dbus's group-gated helper (DBUSSYSACT:26-28) and
Chromium's set-id helper (CRSBLINUX:39, CRSUIDSB:337-338), pinned in FD-208
and FD-211; the bytes' root of trust is FD-215's survey; the set-id input
hygiene is the kernel's own at a secure `execve` (LXEXECC:1308-1355). Queried
against `records/findings.md` for a published launcher that executes a
descriptor it checked and also drops its group at the child's entry: NOT
FOUND beyond R5 and the parts named.

**FIXes made in place.**

1. Header: the re-audit, the settled calls and the fold stated; p8 to p13
   cited at their archive.
2. Frontmatter: the title names the launcher and the fold; `updated`.
3. §1: the entry path and provenance in the obligation, and the launcher as
   the one other image emitted.
4. §2, bank: the profile bank is current (`:110-113`, `:319-323`);
   [[banks/register-placement]] Shard 6 and [[banks/attack-position]] Shard
   10 hold this row, where the design said no bank and no shard did.
5. §2: the stub is 231 bytes at `compile-emit.chiral:23-137` and `:150`.
6. §2, §4, PG5 (c): H7 and H8 at `:206-213`, `:214-219`, the arena exemption
   at `:230-234`.
7. §2, the registry: `fork` `:55`, `execve` `:58`, `pidfd_open` `:72`, and
   the rows and absences the fold reads.
8. §2: a program reads no argument or environment variable, and the
   `execveat`, `openat2` and `fstat` crossings the launcher builds on.
9. §2: the reconciles' and `LE66`'s probes tabled.
10. §2: the kernel's pages and source are pinned by FD-207 and FD-210, owed no
    longer; Yama narrows attach modes only (LXYAMALSMC:362); the gid
    comparison precedes dumpable (LXPTRACEC:317-322).
11. §2: `proc_pid_syscall.5` at LXPROCSYS5:28-30 and `:14-17`,
    `ssh-agent.c:2356` at SSHAGENTC:2289, `perf_event_open.2` and
    `memfd_secret.2` at their pinned lines.
12. §2, prior art: the pins named, and the entry path, the bytes' root of
    trust and set-id input precedents added.
13. §3: no entry path and no provenance, delta items 6 and 7.
14. §4: the third fork cited as settled.
15. §5: the entry settled, with its sources.
16. §5a: the admission list, its types, its meet and its standing as a
    declaration bound to no deployment.
17. PG5: `seal-entry` carries the meet's admissions, and the seal's
    fixed-argument crossings are named with the reason each is in the
    seal-preserving set.
18. PG6: steps 0, 0b, 0c and 1b; step 2's seat under (g); step 4 under
    `RLIMIT_MEMLOCK`; no step falls through; each cause its own code
    (`seal-proc` for step 0b's open, `seal-userns-unread` for 1b's query).
19. PG7: the group gone before any later `execve`.
20. PG8: the launcher, its check, its inputs, its judge and what its install
    owes.
21. §5c: rows rewritten for (g), the namespace admission, provenance and
    the caller's process state; the closing sentence is no longer
    conditional.
22. §5d: the seal's and launcher's new refusals.
23. §5e: questions 3 to 6, 9 and 13 updated; 16 and 17 resolved; 18 to 24
    added.
24. §6: the catalog row's in-cell pipes removed (check 5).
25. §6: rows, the gate (P1 to P6, C1 to C7, X1 to X15, V1 to V5), size, order,
    owed rows and related brought to the fold; owed row (1) of the first
    design is open as `UP24`.
26. §5f: Shard 10 exists; three tables; the absent classes counted.
27. §7: residue rewritten; the probes archived.

**Owed outside this file, for the session.** `LE66`'s roster row to `closed`
(its §6); `O15`'s row gains PG8 (e), the group database and group passwords;
`UP24`'s row names the launcher; [[bug-classes]] the eight classes of §5f;
`doc-audit`s of [[banks/attack-position]] Shard 10,
[[banks/register-placement]] Shard 6 (it cites this file by line) and
[[banks/profile]] `:319-323`; one `FD` row for §7's two unread items. ⚑ All landed 2026-11-19: `e72b5912` (bug-classes), `70a04c95` (attack-position), `366498d7` (register-placement), `085b870e` (profile), FD-223.

**Next step.** Minted `E360`. `python3 tools/pack/pack.py E360 --spec --start`, a
`design-to-spec` run on the minted element.

⚑ *2026-11-22: question 25 ruled by the author: (b) full-featured, the host power handling pluggable (`records/author-calls.md:803`). The canonical refuses a host that can hibernate, `(admit hibernation)` the opt-in; the power negotiation seam is `lowering-and-emit/LE98`. A revisit of this design against the ruling is owed.*

## 10. The host's power readouts, question 25 resolved

⚑ *2026-11-23, `revisit` against `records/author-calls.md:803` (ruled
2026-11-22, (b) full-featured) with `lowering-and-emit-LE98.md` §5e question
9 (settled 2026-11-23, `LE98.md:518`): question 25 read NEEDS-AUTHOR, the
window a named limit at rung 1; question 3 read two admission atoms; question
9, PG6 step 4, §5c's hibernation row and §5f's power row sent the window to
question 25; PG5 (a) and PG6 carried two flags; §5d listed ten seal causes;
§6 gated no host readout. Measured and ruled: the canonical seal refuses,
before step 4, a host that can hibernate (step 3b) and a host whose firmware
memory-overwrite request is not in force (step 3c); `(admit hibernation)` and
`(admit unannounced-power)` skip one each; four causes; four atoms and four
flags; the `login1` requirement is `LE98`'s step 5e under the second atom.
Each changed line above keeps its number.*

### 10a. The readouts, host states read correctly

Steps 3b and 3c run after step 3 and before step 4, through the crossings
step 2 already calls (`nb-sys-open-ro`, `nb-sys-read`, `nb-sys-close`), so no
row is added and PG5 (c)'s lists stand. Each readout answers *pass*, *no*
(the file read cleanly and does not show the state) or *unread* (any other
open error, a read that fills its cell, a malformed field). Only *pass* lets
the seal go on.

**3b, hibernation ruled out for the boot.** Unless `hibernation` is admitted.
Three routes, each a state fixed for the boot (FD-225 §3: compile time,
boot-only parsers, a level that only rises); the host passes when any route
passes.

- (i) *Compiled out*: `/sys/power/state` opens and `/sys/power/disk` fails
  `ENOENT`. `disk` exists only with `CONFIG_HIBERNATION` (LXPWRMAKE:17;
  LXHIBERNATEC:1341, `:1357`) and `state` whenever the power core is built
  (LXPWRMAKE:12, LXPWRMAINC:966), so `state` present makes the absence the
  kernel's and not a missing or covered `/sys`. `HIBERNATION` selects the
  callbacks `PM_SLEEP` depends on (v6.12 `kernel/power/Kconfig:38-41`,
  `:139-142`, read, pin owed). `disk` present counts nothing, whatever it
  reads: `[disabled]` follows any live secretmem file (LXHIBERNATEC:96,
  `:1130`). `state` absent too, or `disk` failing any other way: *unread*.
  Neither file's content is read.
- (ii) *The command line*: `/proc/cmdline` read whole into one 4096-byte
  cell, split as the kernel's `next_arg` splits it, at white space outside
  double quotes with every `"` toggling the quote (v6.12 `lib/cmdline.c:238-247`,
  read, pin owed). The scan stops at the first token that reads `--` once its
  quotes are dropped (LXKPARAMSRST:12; `kernel/params.c:182-184`, read, pin
  owed). The route passes on a token exactly `nohibernate` or exactly
  `hibernate=no` (LXHIBERNATEC:1391-1393, `:1425`, `:1486`). The kernel takes
  more spellings: `hibernate=` with any value starting `no` other than
  `noresume` and `nocompress` (FD-225 §3), a quoted `"nohibernate"`
  (`lib/cmdline.c:263-264`), and `nohibernate` with more characters after it
  by `__setup`'s prefix match (`init/main.c:203`, `:215`, read, pin owed).
  Each reads *no* here. The seal's set is a subset of the kernel's, so a
  refused host is at worst one the kernel would not hibernate, and no host
  passes that the kernel would hibernate; stopping at a quoted `--` errs the
  same way.
- (iii) *Lockdown*: `/sys/kernel/security/lsm`, split at commas, holds the
  element `lockdown`, and `/sys/kernel/security/lockdown` brackets
  `integrity` or `confidentiality` (LXLOCKDOWNC:109, LXSECINODEC:370; FD-225
  §2, the inactive-LSM gap). Either file missing or unreadable: *unread*.

No route passing exits `seal-hibernate-unread` when any route answered
*unread*, else `seal-hibernate-host`. An *unread* route never refuses a host
another route passes.

**3c, the firmware memory-overwrite request in force and locked.** Unless
`unannounced-power` is admitted. The seal reads two variables of the TCG
Platform Reset Attack Mitigation specification, which the firmware creates
(EDK2MORCTLH:8): the request,
`/sys/firmware/efi/efivars/MemoryOverwriteRequestControl-e20939be-32d4-41be-a150-897f85d49829`
(EDK2MORCTLH:20), and its lock,
`MemoryOverwriteRequestControlLock-bb983ccf-151d-40e1-a07b-4a17be168292`.
efivarfs serves a 4-byte attribute word, then the data (LXEFIVARFILEC:100,
`:102`), at mode 0644 (LXEFIVARSUPERC:232), and slows every reader but global
uid 0 by sleeping, never refusing it (LXEFIVARFILEC:76, LXKUSERC:115, `:223`).
The step passes only when both read exactly 5 bytes, the request's fifth byte
has bit 0, `ClearMemory`, and bit 4, `DisableAutoDetect`, set
(EDK2MORCTLH:36, `:42`), and the lock's fifth byte is 1 or 2, locked without
or with a key. That is the state Windows leaves under BitLocker, `0x11`
locked (MSMORLOCK2:15): bit 0 asks the firmware to clear RAM at the next
boot (TCGPRAMS110:273); bit 4 forbids it to drop the request on a clean
shutdown it detects (TCGPRAMS110:243), which some firmware detects at ACPI
`_PTS` (MSSECUREMOR:50) and which v6.12 runs on every `kernel_restart`
(LXACPISLEEPC:1120, LXKREBOOTC:278); the lock makes both variables read-only
until the next boot (TCGPRAMS110:301), so neither root nor anything else can
clear the request after step 3c passes. Bit 0 set alone, the kernel stub's
`0x01` (LXEFISTUBTPMC:31), leaves both of those doors open, and refuses.

The answers, closed: the request `ENOENT` or 0 bytes (no EFI, no efivarfs at
that path, a firmware without the variable, or an uncommitted variable,
LXEFIVARFILEC:82) or bit 0 clear exits `seal-power-mor`; bit 0 set and bit 4
clear exits `seal-power-mor-autodetect`; the request at both bits and the
lock `ENOENT`, 0 bytes or reading 0 exits `seal-power-mor-unlocked`; any
other open error on either, a length other than 0 or 5, or a lock byte above
2 exits `seal-power-mor-unread`. Telling an unmounted efivarfs from a
firmware without the variable takes `fstatfs`, a crossing the seal does not
hold; both refuse, and the fd-2 line names both. The whole GUID is read: a
name under a wrong GUID fails `ENOENT`, which refuses.

**The seal reads and never writes.** Making the host pass is a root act once
per boot, before any sealed program starts: the request is non-volatile and
the lock lasts one boot (TCGPRAMS110:301). The seal does not take it on, for
three reasons. It runs at the invoking user's uid behind a set-group-id
launcher (PG8) and has given up the group by step 0c, so on the hosts it is
built for it holds none of what the write needs: efivarfs marks every
variable outside its short removable list immutable (LXEFIVARSUPERC:220;
v6.12 `fs/efivarfs/inode.c:33`, `vars.c:169-185`, the list naming neither), clearing
that flag takes `CAP_LINUX_IMMUTABLE` in the initial namespace
(v6.12 `fs/ioctl.c:595-597`), the file is root's at 0644, and the mount may be
read-only (probe m7). The write is four host mutations (the flag cleared, the
request written, the lock written, the flag restored), and a process killed
between them leaves the host changed and part done, which `:821` forbids a
checker that is meant to leave nothing behind. And it keeps step 3c the same
kind of step as 3b, which reads `nohibernate` and lockdown and never sets
them. The setter writes, with plain `open`, `ioctl(FS_IOC_SETFLAGS)` and
`write`, no C library: the request as `07 00 00 00 11` (attributes
`NON_VOLATILE | BOOTSERVICE_ACCESS | RUNTIME_ACCESS` little-endian, then the
byte; efivarfs takes the first 4 bytes as attributes and the rest as data,
LXEFIVARFILEC:22-35), then the lock as `07 00 00 00 01`, restores the flag,
and reads both back. It is not this element's: the per-boot root step is
owed as a row of the install's arc beside `ownership-and-trust/O15` (§10e).

**What it costs.** Once a host is set, every reboot wipes RAM before the
next OS starts, for as long as the request stays set: the lock forbids
clearing it during the boot it was set in, and nothing clears it at a clean
shutdown, since bit 4 is the order not to (§10e). The wipe's length is the
firmware's and was not measured; Microsoft calls the always-wipe state a
performance penalty (MSMORLOCK2:15). A host whose kernel carries
`CONFIG_RESET_ATTACK_MITIGATION` rewrites `0x01` at each boot
(LXEFISTUBTPMC:31), and the setter then rewrites `0x11` and locks.

**What root can still do, with the request at `0x11` and locked.** Clear it,
no: the firmware refuses both variables until the next reset (TCGPRAMS110:301;
read from the specification, not measured, since no probe writes a real
variable). `reboot(2)`, a reset button, a watchdog, an emergency restart and a
power loss followed by a boot on the same host all reach a firmware that
clears RAM first. Left to root: `kexec`, which skips the firmware and carries
RAM into the next kernel, open to `CAP_SYS_BOOT` unless `kexec_load_disabled`
is set (v6.12 `kernel/kexec_core.c:969`), measured set on shredtower (probe m7) and default
clear; a live read of RAM while the program runs, a module or `/dev/mem`
outside lockdown, measured `[none]` on shredtower (probe m5); a forged
readout through the mount namespace, as for step 3b. Outside software: a
firmware that ignores the request (`KC95`) and RAM moved to another machine
(MFCOLDBOOT:15). Each is a rung-1 limit at root or the hardware, stated in
§10f.

### 10b. The admissions

`(admit hibernation)`: step 3b does not run. The image may be hibernated by
any path, logind's included, registers, memory and secretmem page in
plaintext (FD-223 §1, §2); step 4 still inhibits every hibernation checked
after it, and the window before that is the exposure the atom names.
`(admit unannounced-power)`: step 3c does not run, and `LE98`'s step 5e does
not refuse a host with no `login1` owner (§10e); a warm reset may carry RAM
into the next boot, and a transition no mediator announces reaches the
program unclosed. Each atom is a position, as `namespace-owner` and
`starting-party` are (§5a). The four compose in one list, each once; the
meet intersects them; `admit` under `open` stays `mf-placement-shape`. P6
holds over four atoms: each skips steps of its own and none implies another.

### 10c. Causes

| cause | step | means |
|---|---|---|
| `seal-hibernate-host` | 3b | every route read cleanly and none shows hibernation ruled out |
| `seal-hibernate-unread` | 3b | no route passed and at least one was unread |
| `seal-power-mor` | 3c | the request absent, empty, or `ClearMemory` clear |
| `seal-power-mor-autodetect` | 3c | `ClearMemory` set and `DisableAutoDetect` clear, the stub's `0x01` |
| `seal-power-mor-unlocked` | 3c | the request at both bits and the lock absent, empty or 0 |
| `seal-power-mor-unread` | 3c | either variable present and unreadable, or malformed, or the lock above 2 |

Each takes its own code under Shard 7's rule; the fd-2 line names the step
and, for 3b, each route's answer. `seal-hibernate` stays step 4's.

### 10d. Every check resets to safe (`:821`)

`:821` asks that a failure land a safe state. Here that state is the process
ended before the program's first instruction: no secret derived (PG6 runs
first), no secretmem page held (step 4 follows), every descriptor the step
opened closed by the exit. Each readout's answers are closed: *unread*
refuses as surely as *no*, a step never falls through (PG6), and one route's
error never becomes another's pass. A partial read refuses: a cell
`/proc/cmdline` fills, a variable of the wrong length. Nothing read lapses to
an unsafe value while the process runs: lockdown only rises, `nohibernate`
has no run-time writer, the configuration is compiled (FD-225 §3), and the
locked request cannot be written until the next reset (TCGPRAMS110:301). The
seal writes no host state (§10a), so a seal killed at any point leaves the
host as it found it.

### 10e. The boundary with `LE98`

`E360` holds what keeps the process image from outliving the boot it ran in,
read from host state before the program starts: the vocabulary (both atoms,
their parse, the meet, the four `seal-entry` constants), step 3b, which
refuses hibernation by every path, logind's and root's alike, and step 3c,
which refuses a host where a warm reset leaves RAM to the next boot unless
the request is set, autodetect forbidden and the lock engaged. Setting and
locking it is a root act once per boot, before any sealed program starts,
and belongs to neither element: it is owed as a row of the install's arc
beside `ownership-and-trust/O15`. Clearing the request at a close is not
built in either: under the lock no write takes until the next reset, and a
clear by one sealed program would drop the request under another still
running; MOR lock version 2's keyed unlock (MSMORLOCK2:17) has the same
second fault. `LE98`'s element holds the transitions inside the boot: seal step 5 after
step 4, the warden, the delay inhibitor, notice, close and acknowledgement,
the boottime detector, and the `login1` requirement at its step 5e
(`seal-power-none`), reading the `unannounced-power` constant `seal-entry`
already carries; what step 5 does on an admitted host with no `login1` is
that design's to state. `LE98` §5d's hibernation row (`LE98.md:392`) reads
`E360`'s refusal. Until `LE98`'s element is built, a sealed image on a host
with `login1` is suspended by a logind sleep with no notice, its secrets in
powered RAM, readable by root or a physical read, both rung-1 limits
(`LE98.md:393`): the gap `LE98`'s catalog row names as its own.

### 10f. Paths, beside §5c

| path | rung 1, canonical | under a declaration |
|---|---|---|
| a hibernation by any path, one already past its check when step 4 runs included | refused: step 3b runs the image only where hibernation cannot run for the boot, else `seal-hibernate-host` or `seal-hibernate-unread`. Root can forge each readout through the mount namespace, inside rung 1 (FD-225's bears-on paragraph); an admitted namespace owner can too | `hibernation`: the window FD-223 §3 names, admitted |
| a warm reset with no close (`reboot(2)` by root on a firmware that autodetects at `_PTS` included, a reset button, a watchdog, an emergency restart), the next boot reading RAM | refused: step 3c runs the image only where the request reads `0x11` and is locked, so every such reset reaches a firmware asked to clear RAM, and nothing can clear the request before it (§10a). A firmware that ignores the request is `KC95`'s; `kexec`, which skips the firmware, is root's at rung 1, closed where `kexec_load_disabled` is set (shredtower, probe m7); RAM moved to another machine is physical | `unannounced-power`: admitted |
| a power transition inside the boot | `LE98` | `unannounced-power` widens `LE98`'s step 5e |

### 10g. The gate, rows added to §6

Every executed row's mount namespace carries passing readouts by default: a
tmpfs over `/sys/power` holding only `state`, and a tmpfs over
`/sys/firmware/efi/efivars` holding the request at `07 00 00 00 11` and the
lock at `07 00 00 00 01`. Probe
m5 measured both forgeries take and the unforged gate host refusing at both
steps, so without them X1 to X15 would read the two refusals.

- **H1**: the canonical build where all three routes read *no* (`disk`
  present, no token, `[none]` with `lockdown` in `lsm`) exits
  `seal-hibernate-host`; the `(admit hibernation)` build runs there, X5
  holding.
- **H2**, route (i): `state` without `disk` runs; `disk` present reading
  `[disabled]` exits `seal-hibernate-host`.
- **H3**, route (ii): `nohibernate` runs, `hibernate=no` runs; `--
  nohibernate`, `x="a nohibernate b"`, `"nohibernate"` and `nohibernatefoo`
  each exit `seal-hibernate-host`.
- **H4**, route (iii): `[integrity]` and `[confidentiality]` with `lockdown`
  in `lsm` run; `[integrity]` with `lsm` lacking it exits
  `seal-hibernate-host`.
- **H5**, unread: `/sys/power` empty, `/proc/cmdline` at mode 000 and no
  securityfs exits `seal-hibernate-unread`; the same with a readable
  `nohibernate` runs.
- **M1**: the request at `07 00 00 00 00`, at `10`, absent, empty, or only
  under another GUID, each exits `seal-power-mor`; the `(admit
  unannounced-power)` build runs at `00` with no lock.
- **M2**: the request at 4 bytes, or mode 000, exits `seal-power-mor-unread`;
  so does the lock at 4 bytes, mode 000, or reading 3.
- **M3**: the request at `07 00 00 00 01`, the lock at 1, exits
  `seal-power-mor-autodetect`.
- **M4**: the request at `11` with the lock absent, empty, or reading 0, each
  exits `seal-power-mor-unlocked`; the request at `11` or `13` with the lock
  at 2 runs.
- **R2**: on the unforged host, the canonical build's exit and its line's
  per-route answers equal `observe.py host`'s, an independent reader of the
  same files.
- P1, P2 and P6 take the four atoms; C5's two profiles admitting
  `hibernation` and `unannounced-power` meet to neither and exit
  `seal-hibernate-host` on H1's host.

Mutants, each run and pinned: step 3b dropped (H1); step 3c dropped (M1);
route (i) passing a `disk` that reads `[disabled]` (H2); route (ii) without
the `--` stop, splitting inside quotes, or matching a prefix (H3, one each);
route (iii) without the `lsm` test (H4); an unread route counted as a pass
(H5) and as *no* (H5's cause); the bit test dropped (M1); an unread variable
counted as set (M2); the `DisableAutoDetect` test dropped (M3); the lock
read dropped, and a lock of 0 counted as engaged (M4, one each); the two new
`seal-entry` constants swapped (H1's and M1's admission legs).

**Size.** `nb-seal` about 125 lines more (the tokenizer 45, the lockdown and
`lsm` parse 30, route (i) 10, step 3c 40 with the lock read); the gate about 160 more (the
forging front end and fixtures 90, rows 80); the parse and meet two arms.

### 10h. Prior art, probe, owed research

FD-225 pins the three hibernation states and their readouts and found no
published secret holder that refuses a hibernating host: BitLocker, FileVault
and systemd-homed protect the image and authenticate at resume. FD-257 pins
logind's mediation, `LE98`'s. The overwrite request's precedent is the
kernel's `CONFIG_RESET_ATTACK_MITIGATION` and the TCG specification it
implements. The owed `FD` row is FD-260 (`records/findings.md:7110`): it
pins the v6.12 sources, EDK2 and the specification, and finds Windows the
one published holder that sets the request, at `0x11` under its lock, before
BitLocker's keys reach memory (MSBLCOUNTER:758, MSMORLOCK2:15); no Linux
userland sets or clears it. Step 3c requires the Windows state and leaves
the setting to root.

**Probe m5**, on shredtower through `tools/contain/remote.sh` (kernel 7.3.5,
an unprivileged user inside `contain.sh`'s user namespace, rc 0, 8 MB peak
under 256): `/sys/power/state` reads `freeze mem disk` and `/sys/power/disk`
`[platform] shutdown reboot suspend test_resume`, every power file at 0644 or
0444; `/proc/cmdline` holds neither token; `lockdown` reads `[none]` and
`lsm` `capability,landlock,lockdown,yama,bpf`; the variable is present at
0644, `07 00 00 00 00`. The reference reader answers *no* on every route and
finds bit 0 clear, so the canonical refuses this host at 3b and at 3c, the
cost `:803` and `LE98` question 9 stated. In a private mount namespace a
tmpfs over `/sys/power` hid `disk`, and a bind over `/proc/cmdline`, a tmpfs
over securityfs and one over efivarfs each took, the outer view unchanged.

**Probe m7**, on shredtower through `tools/contain/remote.sh -m 64 -t 60`
(kernel 7.3.5, rc 0, 4 MB peak under 64), read-only: the request and the
lock each read `07 00 00 00 00` at 0644, both flagged immutable by
`lsattr`; efivarfs mounted with its superblock read-only;
`CONFIG_RESET_ATTACK_MITIGATION` not set and `CONFIG_KEXEC=y` in
`/proc/config.gz`; `kexec_load_disabled` 1. No variable was written.
Script, log and the v6.12 sources read in
`records/probes/session-5ac3cc62-le58-3c.tar.xz`. The canonical refuses
shredtower at 3c with `seal-power-mor`, as before.

⚑ *2026-11-23, `revisit` against FD-260 (`records/findings.md:7110`;
`records/lowering-and-emit.md` LE-54): step 3c passed on bit 0 of the
request alone, bit 4 unread, and §10a said the throttle spared a reader with
`CAP_SYS_ADMIN`; §10f counted root's `reboot(2)` as refused. Measured: with
bit 4 clear a firmware may drop the request at `_PTS`, which v6.12 runs on
every restart, and the throttle spares global uid 0. Step 3c now requires the
request at bits 0 and 4 and the lock engaged, reads only, and names two more
causes; the per-boot setter is root's, owed beside `O15`.*

**Next step.** `E360`'s SPEC carries the step 3c rule and rows (its §8 and
§10); a bounded `pipeline-audit` at SPEC level of those parts, its Phase 158
FLAG left as it stands; the per-boot setter's row opened beside `O15`.
