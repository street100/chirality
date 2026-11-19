---
node: decision-seal-pid-namespace
layer: decision
related: [records/author-calls, records/findings, lowering-and-emit-LE58, decisions/decision-seal-entry-window, decisions/decision-seal-user-namespace, decisions/decision-profiles, decisions/decision-deployment-custody, trust-boundary, arcs/unknown-program-arc]
status: settled
updated: 2026-11-19
---

# Decision: a pid namespace is not refused; the tracer above it is kept off the image by the set-group-id launcher, the option `:790` holds for the author

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:792`, opened from the reconcile of `:789` and
`:790`. The adversarial check the protocol requires ran 2026-11-18 and holds
(§7): no eliminated option revives, (g) holds on three build and install
conditions the check names, and one cost line is corrected. §7 stands over §0
to §6. The author keeps a veto. Outside sources are pinned in `records/findings.md` FD-207,
FD-208 and FD-211.

**Bound to `:790`.** The surviving option is (g), the set-group-id launcher
that `:790`'s adversarial check brought back
(`decision-seal-entry-window.md` §7). `:790` is `NARROWED` between (f) and
(f) with (g), and the author decides it. This call has one survivor and it
is that same (g), so the two calls take one answer: taking (f) with (g) at
`:790` settles this row, and a veto of (g) there vetoes this note. The author
ruled `:790` (f) with (g) on 2026-11-19 (`decision-seal-entry-window.md` §8),
so this note stands.

## 0. The fork

A same-uid party seizes the process that will execute a sealed image, before
its `execve`, from a pid namespace above the image's. The image enters at
dumpable 0, so `:790`'s step 0 passes; `TracerPid` reads 0 inside, so PG6
step 2 passes; and the tracer keeps the registers (FD-208 P6). The tracer is
unprivileged: an unprivileged party makes a pid namespace only inside a user
namespace it owns (FD-208, LXUSERNS7:345-348), which `:789` refuses, so the
namespace here was made by root. What does the canonical seal do?

| option | what it is | source |
|---|---|---|
| (a) | refuse every pid namespace but the initial one (`seal-pidns`, by `PIDFD_GET_PID_NAMESPACE`, LXPIDFDH:25), a profile that runs in one admitting the namespace by name | the register row |
| (b) | the seal runs and the leg is a named limit in the report, observed from outside by a launcher where one is trusted | the register row |
| (c) | a trusted launcher, installed undumpable and started from the initial namespace, starts sealed programs and holds the only handle | the register row |
| (d) | detect the tracer from inside by some other read: `PTRACE_TRACEME`'s refusal, the Yama level, a `/proc` of an ancestor namespace | unlisted |
| (g) | the image is executable only by a group that one installed set-group-id launcher confers, and unreadable to that group | unlisted here; `:790`'s check |

## 1. The measurement

`decision-seal-entry-window.md` §7, 2026-11-18, all in one pid namespace: a
tracer attached before `execve` keeps register write on an image entered at
0, steers it past step 2 (A2) and makes it write a secret from `.data` (A3);
under (g) the kernel withholds the group from an `execve` under that tracer,
under `no_new_privs` and under a seccomp notifier, and the image's `execve`
fails `EACCES` (C2 to C4).

FD-211, 2026-11-18, kernel 6.12.109, under `tools/contain/contain.sh -m 1024
-t 900`, a pid namespace root made inside contain's own, the tracer at uid
65534 in contain's namespace seizing the launching shell before `execve`:

- **G0**, the image executed directly: dumpable 0 at entry, `TracerPid 0`,
  and the body runs. This is the row's leg.
- **G1**, the launcher untraced: egid 4242, dumpable 0; the image enters at
  0 and runs, two pid namespaces deep under contain.
- **G2**, the launcher traced: egid 65534, and its `execve` of the image
  fails `Permission denied`. The kernel's test reads the tracer's capability
  and no pid namespace (LXCOMMONCAP:916-925).
- **E1**, an image entered through the launcher that sets itself dumpable
  1: a uid-65534 sibling's attach fails `EPERM`, since the access check
  compares gids before dumpable (LXPTRACEC:317-322).

## 2. The principle test

- **P1, express everything** (`PRINCIPLES.md:26-29`). (d) reads through the
  process the tracer controls: the image cannot see a tracer above its pid
  namespace at all (LXPIDNS7:127-140, `:295`), `PTRACE_TRACEME` makes the real
  parent a tracer when none exists (LXPTRACEC:493-502), and every read is
  steerable once a tracer holds the registers (A2). That is the reason that
  removed `:790`'s (d). (a) restores step 2's view of the tracer and leaves
  step 2 a check run under the control of the party it checks for: A2 steered
  past it in the image's own pid namespace. So (a) closes a tracer that writes
  no register, and the leg stays open to one that does. (g) names the entry
  path, and its refusal is the kernel's at `execve`, before the tracer acts.
- **P4, the safe path is the cheap path** (`PRINCIPLES.md:126-129`). (b)
  makes the exposure the default. Under (a) every sealed run in a container,
  in a `PrivatePIDs=` service and under `contain.sh:145` carries an admission
  that buys nothing against a register-writing tracer: the honest limit
  (`:135-142`), a tax on safe code with no protection behind it. Under (g)
  G1 ran inside contain's namespace with no admission.
- **P5, do what you can, and name it** (`PRINCIPLES.md:192-198`). (b) takes
  the lower rung while (g) closes the leg (G2), so nothing forces it. (g) is
  prevention, where step 2 is detection (`:160-163`).
- **P6, every rule earns its keep** (`PRINCIPLES.md:222-224`). (a) adds a
  refusal, a detector and a 6.11 floor that (g) makes redundant, since G2
  refuses the same leg inside a non-initial pid namespace. (c) as written
  carries two parts (g) shows are unneeded: a place in the initial namespace
  (G2 was measured below it) and a held handle. A resident privileged
  launcher that starts sealed programs on request closes the leg only if the
  image is executable by nothing else, which is (g)'s group gate, and adds a
  long-running privileged process with a request channel; one set-group-id
  file does the same job. What (c) needs, read from the kernel, is (g).
- **P2 and P3** do not separate the options.

## 3. The standing constraints

- **The standing rule**, `records/author-calls.md:605` ("canonical is going
  to go most hardened basically"), restated at `:612` ("configurable and
  canonical carries most harded which would be full handling"). It governs
  what the canonical carries. (b) as the canonical is weaker than (g); (a)
  as the canonical refuses without closing (§2). (g) closes the leg and keeps
  the configurable half through `:790`'s admission for a readable install,
  which a development build declares.
- **`:608`**: the choice rides the profile. The admission is a declaration.
- **`:758`**: the battery's sealed-build gate (LE58 §5e row 13). Under (a) a
  gate under `contain.sh`, or in `unknown-program/UP2`'s cell with "its own
  pid namespace" (`docs/arcs/unknown-program-arc.md:153`), runs the build
  admitted and cannot test the canonical. Under (g) root installs the
  launcher in the gate and the canonical runs (G1). `UP2`'s syscall filter
  must then be installed with privilege, since a cell under `no_new_privs`
  refuses a sealed build (C3). Conditional on `UP2`'s runner, as `:789`'s
  check found.
- **`:776`**, through LE58's adoption of its words
  (`lowering-and-emit-LE58.md:44-46`): supporting only, as `:789`'s check
  ruled for that note.
- **`docs/definitions/trust-boundary.md:123-129`**: rung 1 trusts the kernel
  and root. The tracer here is neither; root only made the namespace. Under
  (g) a tracer that survives to entry holds `CAP_SYS_PTRACE` in the image's
  namespace (LXCOMMONCAP:919), which rung 1 trusts.

## 4. The inspiration test

From FD-211 and FD-208:

- **The kernel** makes a pid namespace visible from every ancestor and blind
  to them (LXPIDNS7:127-134), and `/proc` follows its mounter (LXPIDNS7:295).
  A pid namespace is an observer boundary for what runs inside, looking out.
- **systemd** `PrivatePIDs=` defaults off and limits what the service sees
  (SDEXEC:2129-2131), under the manager above it.
- **Chromium** clones the sandboxed process into a new pid namespace from its
  set-user-id helper (CRSUIDSB:245) and names the namespace as what keeps
  renderers apart (CRSBLINUX:49-50), with the browser above as the trusted
  launcher. Both assume the party above is trusted; the canonical seal's
  adversary is a same-uid party above, so that assumption does not transfer.
- **OpenSSH**: its pinned files name no pid namespace. Its comment naming a
  set-group-id install as the way to an untraceable agent (SSHPLATTRACE:60)
  is (g)'s mechanism.
- **dbus** installs its activation helper `root:dbus` at 4750 so that only
  the bus daemon's group executes it (DBUSSYSACT:26-28): execution gated to a
  group, the half of (g) that keeps every other party off the image.
- **No surveyed system refuses or detects a pid namespace.** (a) has no
  precedent; (g) is assembled from the kernel's set-id rule and two published
  install patterns.

## 5. The verdict

**`DISSOLVED` to (g).** The canonical seal does not refuse a pid namespace.
A sealed image is executable only by a group that one installed set-group-id
launcher confers, and is unreadable to that group; the kernel withholds the
group from an `execve` made under an unprivileged tracer, so a tracer that
seized the launching process from any pid namespace never reaches the image.
`:790`'s admission for a readable install covers a profile that cannot use
the launcher. The two calls take one answer (head of this note).

| option | removed by |
|---|---|
| (a) | P1: step 2 is steerable by the tracer it looks for (A2), so the refusal closes only a tracer that writes no register; P6: (g) refuses the leg inside a non-initial pid namespace (G2); P4's limit, a tax with no protection behind it |
| (b) | `:605` and `:612`, the canonical carries the most hardened handling; P5, nothing forces the shortfall (G2); rung 1 does not name the tracer |
| (c) as written | P6: the initial-namespace position and the held handle are unneeded (G2); its working part is (g), and a resident launcher adds a privileged process over (g) |
| (d) | P1: no read inside names a tracer above (LXPIDNS7:127-140), `PTRACE_TRACEME` creates the observer it tests for (LXPTRACEC:493-502), and every read is steerable (A2) |

## 6. What it leaves open

- **`:790`'s pick.** This verdict holds only with (g) required under the
  canonical; the author's answer at `:790` decides both rows.
- **The leg is wider than this row.** A tracer attached before `execve`
  writes registers in every pid namespace (A2), so this row's subject is a
  case of `:790`'s; (g) closes both.
- **(g)'s costs**, from `decision-seal-entry-window.md` §7: a privileged
  binary on every host that runs a sealed program, its set-id inputs owed a
  position sweep in LE58 §5f, root at install, and no sealed run under
  `no_new_privs`. One line there reads that at `suid_dumpable` 1 a same-uid
  attach to the launcher reopens A2; E1 measured the gid comparison refusing
  a same-uid party outside the group with the image at dumpable 1, for that
  check to re-read.
- **PG6 step 2.** Under (g) a tracer present at entry holds `CAP_SYS_PTRACE`
  in the image's namespace. What step 2 still guards, and whether it keeps a
  seat, is LE58's when it returns to its audit.
- **LE58's text.** §5b, §5c and §5e take (g), the launcher's crossing and
  gate rows for G0 to G2 and E1.

## 7. The adversarial check, 2026-11-18: holds

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
at `a0e9d87f`, on this note and `records/author-calls.md:792`. Verdict:
**holds**. No eliminated option revives and no unlisted option beats (g). The
check found three conditions (g) holds only under, and corrects one cost line
of `decision-seal-entry-window.md` §7. Probes ran 2026-11-18 on kernel
6.12.109, `suid_dumpable` 0, no Yama, `perf_event_paranoid` 2, `core_pattern`
`core`, as root under `tools/contain/contain.sh -m 1024 -t 900` in a private
mount namespace, each actor at uid 65534 through `setpriv` with its groups
cleared. The image is a static build of steps 0 to 2 with a 17-byte secret in
`.data` and a body; the launcher is `root:4242` at 2755 and executes
`/mnt/img`, `root:4242` at 0710, by a fixed path. Sources (`chk792/src/*.c`,
`run.sh` to `run4.sh`) sit in the check's session scratch, unarchived.

| probe | what ran | result |
|---|---|---|
| H1 | the launcher, asleep before its `execve`; a same-uid party outside the group tries `PTRACE_ATTACH`, `PTRACE_SEIZE`, `/proc/<pid>/mem`, `environ`, `maps`, `process_vm_readv`, `pidfd_getfd` and a per-task perf event | every one refused, `EPERM` or `EACCES`; `pidfd_open` alone succeeds |
| H2 | the same against the image after its entry through the launcher | every one refused |
| H0 | control: the same party against a readable program of its own uid and group at dumpable 1 | every one succeeds |
| H3 | the party opens its own child's `/proc/<pid>/mem` read-write and a task-clock perf event on it, then the child executes the launcher | the count is frozen through the image's body, 202752 at both reads 0.5 s apart; `pread` of the old descriptor at the secret's address returns 0 bytes |
| H4 | `RLIMIT_CORE` unlimited, the launcher killed by `SIGSEGV` before its `execve`, cwd the party's | no core |
| H5 | an image entered through the launcher that sets itself dumpable 1, killed by `SIGSEGV` | a core, `nobody:4242` at 0600, in the party's directory; the party reads the secret from it |
| N1 | the party runs the launcher inside `unshare -U -r`, where it holds `CAP_SYS_ADMIN` and could install a filter without `no_new_privs` | the launcher reads egid 0, the party's own; the image's `execve` fails `EACCES` |
| F1 | root installs a log-mode seccomp filter without `no_new_privs`, drops to uid 65534 and executes the launcher | egid 4242; the image enters at 0 and runs |
| L1 | `LD_PRELOAD` and `LD_LIBRARY_PATH` set, a dynamic glibc launcher executes a dynamic image | the image reads `AT_SECURE` 1 and `LD_PRELOAD` unset; the library's constructor runs nowhere |
| L2 | L1 through a launcher built with no C runtime, which passes its environment verbatim | the same |
| K0 | K1's holder run by the party without the group | the traced child's `execve` of the image fails `EACCES` |
| K1 | a set-group-id launcher that executes the path its caller names, given the party's own program, which forks a `PTRACE_TRACEME` child that executes the sealed image | the party's program runs at egid 4242; the image enters at dumpable 0 under its tracer and `GETREGS` succeeds. Step 2 refuses on `TracerPid` only because tracer and image share a pid namespace |
| U1 | root extends the gid map of a user namespace uid 65534 made to hold 4242, as `newgidmap` does from an `/etc/subgid` range; inside, the party takes gid 4242 and runs K1's holder | the image enters at dumpable 0 under the party's tracer and `GETREGS` succeeds |
| D1 | an image entered through the launcher gives up the group after step 1, `setresgid` to its real gid | egid 65534, dumpable 0; every H1 reach refused |

| attempt | result |
|---|---|
| a same-uid party at the launcher itself: ptrace, `/proc/<pid>/mem`, `process_vm_readv`, `pidfd_getfd`, perf, `environ` | Refused at every reach, before and after the image's entry (H1, H2 against H0). Each passes the access check that compares the caller's gid with the target's real, effective and saved gids (LXPTRACEC:317-322), and the launcher and the image hold egid and saved gid 4242. Nothing revives |
| handles taken before the launcher's `execve` | A perf event is removed at an `execve` whose result is not dumpable (LXEXECC:1375-1376), and a `/proc/<pid>/mem` descriptor keeps the address space it was opened on (H3). Closed |
| `LD_PRELOAD` and the environment | The image's `execve` from egid 4242 counts as set-id, since the test compares the new egid with the caller's real gid (LXCOMMONCAP:834), so the image runs with `AT_SECURE` 1 (LXCOMMONCAP:967-971) whatever the launcher does with the environment (L2), and a dynamic image's loader drops the unsafe variables. What a static image does with `AT_SECURE` 1 and an environment its caller wrote is owed to LE58 §5f with descriptors, limits and signals, as §6 says |
| a seccomp filter without `no_new_privs` | It needs `CAP_SYS_ADMIN` in the caller's user namespace. The party holds that only in a user namespace it owns, where the launcher's group has no mapping and the set-group-id grants nothing (N1, LXEXECC:1649-1650). Under `no_new_privs`, C3 and C4 |
| a swap of the image path by a bind or FUSE mount | A mount over the launcher's fixed path needs `CAP_SYS_ADMIN` over the mount namespace or ownership of the mount point. The party has the first only in a user namespace of its own (N1) and lacks the second over a root-owned directory. The probe launcher executes a fixed path, so no gap opens between a check and the `execve`; a launcher that takes its path from the caller is K1 |
| core dump and signals | No core at `suid_dumpable` 0 (H4). A signal stops or kills the launcher or the image, a denial the party can always cause, and opens no reach: H1 ran with the launcher asleep |
| an option nobody listed: whatever already holds the group | The kernel withholds the group from an `execve` under an unprivileged tracer and does not stop a process that already holds it. K1: the image's `execve` tests permission at egid 4242 and downgrades the ids afterwards (LXCOMMONCAP:917-925), so the image enters at dumpable 0 with its tracer holding the registers, the state A2 and A3 steered. U1: a user namespace whose map holds the group gives its owner the group outright. So (g) holds on three conditions this note did not state. **(i)** The launcher executes only the sealed images fixed at install, and never a path, file, interpreter or argument its caller names that selects code (K1). **(ii)** A sealed image gives up the group before it executes or loads any other program; giving it up keeps the image non-dumpable and refused (D1). **(iii)** The group lies outside every subordinate gid range a user may map (`/etc/subgid` through `newgidmap`), and no user namespace an unprivileged party owns maps it (U1). Each is a property of (g)'s build and install and joins the position sweep LE58 §5f owes. None revives (a) to (d): (a) refuses nothing K1 or U1 needs, (b) and (c) fall as §5 says, and (d) reads through the process the tracer holds |
| an option nobody listed: a set-user-id launcher to a dedicated uid | The same kernel rule at `execve` (LXCOMMONCAP:910-925) with K1's property, plus an identity change that cuts the program off from its user's files. P6 removes it against (g) |
| does (g) need root to install | Yes. A group the executing uid is not in, and a set-group-id bit on a file of that group, need root or that group's own account, which root makes. Rung 1 trusts root (`docs/definitions/trust-boundary.md:123-129`), so no constraint is read too strongly |
| `:758` and `UP2` | `:758` rules the bound forms, fuel and the battery, and names no run-cell mechanism. `UP2`'s row (`docs/arcs/unknown-program-arc.md:153`) names a pid namespace, an empty environment, no inherited descriptor and a default-deny filter in log mode, and names neither `no_new_privs` nor a user namespace. A cell whose filter root installs without `no_new_privs` admits the launcher (F1); a cell built unprivileged needs `no_new_privs` (C3) or a user namespace (N1), and either refuses a sealed build. `UP2` runs the canonical when its runner is privileged, as `contain.sh` is. §3's line stands, now measured, and is a requirement on `UP2`'s design with no contradiction of `:758` |
| E1 against `decision-seal-entry-window.md` §7's cost line | That line read that at `suid_dumpable` 1 the launcher is dumpable and a same-uid attach after its `execve` reopens A. The attach is refused by the gid comparison at any dumpable value (E1 at dumpable 1; H1 and H2 at 0), and at `suid_dumpable` 1 the image enters dumpable 1 because its ids differ (LXEXECC:1342-1345), so step 0 refuses it. What `suid_dumpable` 1 leaves is a core: an image at dumpable 1 killed by the party's signal writes a core the party reads (H5). At that setting this is possible only in the interval before step 0 exits, a race left unmeasured, and the same under (f) alone. Corrected in that note |

**Corrections, standing over §3 and §6.** §6's "(g)'s costs" gains (i) to
(iii) and loses the attach at `suid_dumpable` 1: at that setting step 0
refuses every image and a core taken before the refusal remains (H5). §3's
`:758` line is measured (F1, N1).
