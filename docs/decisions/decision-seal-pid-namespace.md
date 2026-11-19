---
node: decision-seal-pid-namespace
layer: decision
related: [records/author-calls, records/findings, lowering-and-emit-LE58, decisions/decision-seal-entry-window, decisions/decision-seal-user-namespace, decisions/decision-profiles, decisions/decision-deployment-custody, trust-boundary, arcs/unknown-program-arc]
status: draft
updated: 2026-11-18
---

# Decision: a pid namespace is not refused; the tracer above it is kept off the image by the set-group-id launcher, the option `:790` holds for the author

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:792`, opened from the reconcile of `:789` and
`:790`. The adversarial check the protocol requires is the next serial
dispatch and has not run; the note reads `draft` until it does. The author
keeps a veto. Outside sources are pinned in `records/findings.md` FD-207,
FD-208 and FD-211.

**Bound to `:790`.** The surviving option is (g), the set-group-id launcher
that `:790`'s adversarial check brought back
(`decision-seal-entry-window.md` §7). `:790` is `NARROWED` between (f) and
(f) with (g), and the author decides it. This call has one survivor and it
is that same (g), so the two calls take one answer: taking (f) with (g) at
`:790` settles this row, and a veto of (g) there vetoes this note.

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
