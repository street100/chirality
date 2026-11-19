---
node: decision-seal-entry-window
layer: decision
related: [records/author-calls, records/findings, lowering-and-emit-LE58, decisions/decision-seal-user-namespace, decisions/decision-profiles, decisions/decision-ceremony, decisions/decision-deployment-custody, trust-boundary]
status: settled
updated: 2026-11-19
---

# Decision: the canonical seal refuses an image the kernel started dumpable, and a profile admits its starting party by name and keeps every other step

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:790`, opened 2026-11-18 from the DESIGN audit of
`lowering-and-emit/LE58` (`docs/arcs/parts/lowering-and-emit-LE58.md` §5e row
17, §8). Its adversarial check, §7, ran 2026-11-18 and turned the verdict to
`NARROWED`: two members of the window survive step 0, measured, and an
unlisted shape of (c), (g), survives beside (f). §0 to §6 stand as the
derivation before the check, corrected by §7, and the call is the author's. The outside sources are pinned in `records/findings.md` FD-207
and FD-208. Its sibling is `decision-seal-user-namespace.md` (`:789`).

## 0. The fork

The seal runs after the image starts. What a same-uid party sets up before
PG6 step 1 outlives it: a perf event opened before `execve` samples the
registers for the process's life (LE58 p9, 920 of 923 samples after the seal
carry the marker), an early `/proc/<pid>/mem` descriptor reads and writes
(p10), and a tracer can write the code and detach. The kernel closes that
window itself when the image is unreadable to the uid that executes it
(FD-208, LXEXECC:1271, `:1342-1347`, `:1370-1376`; LE58 p11). Does the
canonical seal require that, and how does a profile that cannot meet it run?

| option | what it is | source |
|---|---|---|
| (a) | a step 0 reads `PR_GET_DUMPABLE` and refuses an image entered at 1, `seal-window`; `(observer open)` runs from any install | the register row and LE58 §5e row 17 |
| (b) | the seal runs from any install, and the window is a named limit | both |
| (c) | a launcher, itself installed that way, starts sealed programs | the register row |
| (d) | the seal detects what was acquired in the window and refuses | unlisted |
| (e) | the install is required and trusted, with no step 0 | unlisted |
| (f) | (a) as the canonical, with the profile's opt-out naming the starting party's window alone: steps 1 to 4 stay in force | unlisted |

## 1. The measurement

FD-208's probes P3 to P6, 2026-11-18, kernel 6.12.109, `fs.suid_dumpable` 0,
with LE58's p9 to p11 and FD-207:

- **What step 0 needs.** A root-owned image at mode 0711 enters at dumpable 0
  on tmpfs and on virtiofs, and so does an image owned by the executing uid
  at mode 0111 (P3). Step 0 needs an image its executor cannot read at
  `execve`. A root-owned install is the usual way to that; the register row's
  "root-owned install" is the common case and the rule is wider.
- **What the install alone does not prove.** The same root-owned 0711 image
  enters at dumpable 1 when its launcher still holds its capabilities at
  `execve` (P4, `setpriv` executing it directly), and a host with
  `suid_dumpable` 1 starts every unreadable image at 1 (LXEXECC:1342-1345).
  The installed mode is one witness and the kernel's state at entry is the
  other.
- **What step 0 closes.** At an entry of 0 or 2 the kernel has removed every
  perf event (LXEXECC:1376), a `/proc/<pid>/mem` descriptor from before names
  the old image's memory, and the access check refuses any attach at or after
  entry from a uid without `CAP_SYS_PTRACE` in the image's namespace (FD-207;
  p11 refuses p8's sibling). Yama tests attach modes only (FD-207,
  LXYAMALSMC:362), so a per-task perf event passes every `ptrace_scope` level
  and dumpable is the one state that stops it.
- **What step 0 leaves.** A tracer attached before `execve` stays attached
  through an image the kernel started at 0, reads its registers and none of
  its memory (P5). Step 2 finds it by `TracerPid` in the image's own pid
  namespace. From a child pid namespace it reads 0 (FD-207), measured with a
  root-made pid namespace and no user namespace (P6).

## 2. The principle test

- **P1, express everything** (`PRINCIPLES.md:26-29`). (b) leaves the window
  ungated by default. (d) has nothing to observe: a perf event or descriptor
  another process holds leaves no trace the image can read (p9 read
  `TracerPid` 0 while 920 samples flowed), and a check of its own code is code
  a tracer that wrote the image can write too. Under (a) the one opt-out is
  `open`, so a development build that trusts whoever started it cannot keep
  the rest. (f) names the one window admitted.
- **P4, the safe path is the cheap path** (`PRINCIPLES.md:126-129`). (a) and
  (f) refuse by default and admit loudly; (b) inverts them. The honest limit
  (`:135-142`) applies: every development build of a secret-holding program
  carries an admission, a tax on safe code. `:758` keeps the canonical refusal
  under the same tension. Under (f) the tax is one declaration that keeps
  steps 1 to 4; under (a) it is the whole seal.
- **P5, split the truth** (`PRINCIPLES.md` §5) and **do what you can**
  (`:192-198`). (e) trusts the install's description with no second witness,
  and §1 shows the two disagree (P4, `suid_dumpable` 1). Step 0 reads the
  kernel's own state. (b) takes the lower rung where an install closes the
  window, so nothing forces it. (a)'s `open` drops steps 1 to 4, which hold in
  a development build; (f) keeps them.
- **P6, every rule earns its keep** (`PRINCIPLES.md:222-224`). (c)'s launcher
  must pass step 0 itself and then either execute the program, which resets
  dumpable to 1 for an image its user can read (LXEXECC:1347, LE58 p5) and
  reopens the window, or load it with no `execve`, a user-space loader nothing
  in the tree has and a new trusted piece that buys nothing (a) lacks. (f)'s
  admission earns its place by the four steps it keeps.
- **P2 and P3** do not separate the options.

## 3. The standing constraints

- **`:612`** with `:605`: configurable per profile, the canonical carrying the
  most hardened handling, "full handling** not just refusal". (b) as the
  canonical is weaker than (a). (a)'s one configuration gives up steps 1 to 4,
  short of full handling. (f) passes.
- **`:608`**: the choice rides the profile. (f)'s admission is a declaration.
- **`:758`**: the battery's sealed-build gate (LE58 §5e row 13) needs step 0 to
  pass. The harness runs as root (`tools/contain/contain.sh:145`) and can
  install a gate's image root-owned at 0711 and run it as an unprivileged uid
  with its capabilities already dropped, which P3 measured. Its instruments
  that read registers declare `open`, as row 13 states.
- **`:776`**'s scope, adopted by LE58 (`lowering-and-emit-LE58.md:45-46`): (f)
  covers what (a)'s opt-out gives up.
- **`docs/definitions/trust-boundary.md:123-129`**: rung 1 trusts the kernel
  and root. (b) trusts any same-uid party that starts the program or reaches
  it in the window.
- **LE58 PG5 (c)**: step 0's crossing is a second fixed-argument sibling of
  row 157 for `PR_GET_DUMPABLE` (LE58 §8, the crossings), inside the
  seal-preserving set by construction.

## 4. The inspiration test

From FD-208:

- **The kernel's `execve` rule** is the published answer to the window
  (LXEXECC:1271, `:1370-1376`, `:1413`). Step 0 is the check that the rule ran.
- **Chromium** installs its helper set-user-id root (CRSBLINUX:39), an install
  by another owner, and reads its dumpable state back and exits with a code
  per failed stage (CRSUIDSB:337-338, `:490`): the nearest precedent for a
  seal that reads its own state and refuses. It only warns when a tracer cost
  it root at launch (CRSUIDSB:481), the best-effort stance `:612` refuses.
- **OpenSSH**'s comment names a set-group-id install as the other way to the
  same state (SSHPLATTRACE:60), and its `prctl` is non-strict.
- **GnuPG** allows an optional set-user-id install for secure memory
  (GPGAGENTC:415, `:566`) and limits only core size (GPGSYSUTILS:174).
- **systemd** sets up the environment of what it spawns from the manager
  (SDEXEC:33), a party other than the service acting first. It transfers
  where the manager is root, which is the install-by-another-owner condition
  again; it is (c)'s shape, and (c) falls in §2.

## 5. The verdict

**`DISSOLVED` to (f).** Under the canonical profile a step 0, before step 1,
reads `PR_GET_DUMPABLE` and refuses an image the kernel started at 1,
`seal-window`. A sealed program is installed unreadable to the uid that runs
it, and a launcher drops its capabilities before the `execve`. A profile that
runs from a readable install states an admission naming the party that starts
it and the window before step 1 as the one exposure it admits, and steps 1 to
4 and every other refusal hold. `(observer open)` stays the declaration that
admits everything.

| option | removed by |
|---|---|
| (b) | `:612`; P4; P5, nothing forces the shortfall; trust-boundary rung 1 |
| (c) | P6 and LXEXECC:1347: an `execve` of a readable image reopens the window, and the other path is a loader the tree lacks that buys nothing over (a) |
| (d) | P1: nothing in the window leaves a trace the image can read, and a self-check is writable by the party it checks for |
| (e) | P5: the install and the entry state disagree (P4, `suid_dumpable` 1) |
| (a) with `open` as the only opt-out | P1; P5 and `:776`, steps 1 to 4 given up; `:612`, short of full handling |

## 6. What it leaves open

- **The spelling**, shared with `decision-seal-user-namespace.md`: two
  admissions, and the meet over composing profiles is the admissions all of
  them state.
- **A tracer attached before `execve`.** Step 0 does not end it (P5), and
  step 2 does not see it from inside a pid namespace root made (P6, FD-207).
  `decision-seal-user-namespace.md` §7 carries that fork, owed a register row.
- **Provenance.** Step 0 shows the kernel closed the window. It does not show
  the image is beyond a same-uid party's write: an image owned by its
  executor at mode 0111 passes step 0 (P3), and its owner can rewrite or
  replace it before the next run. LE58's position sweep (§5f) has no class
  for an image its observer can rewrite. Its home is staging, where an
  instance certifies what it runs (`docs/decisions/decision-deployment-custody.md`);
  whether the seal also refuses an image its executor owns is a fork this run
  did not take.
- **Inside a user namespace.** An image unreadable there has its namespace
  moved up at `execve` (LXEXECC:1413), which ends the owner's attach (p11);
  the remount leg stays, and `decision-seal-user-namespace.md` keeps the
  refusal.
- **Hosts.** A host with `suid_dumpable` 1 runs no sealed program under the
  canonical.
- **LE58's text.** §5b, §5c, §5d and §6 take step 0, the admission, the
  crossing and gate rows for p9 to p11 and P3 to P5 when the design returns to
  its audit.

## 7. The adversarial check, 2026-11-18: `NARROWED`

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
at `968dde4d`, on this note and `records/author-calls.md:790`. Probes ran
2026-11-18 on kernel 6.12.109, `suid_dumpable` 0, no Yama,
`perf_event_paranoid` 2, as root in the session VM under
`tools/contain/contain.sh -m 1024 -t 900` in a private mount namespace; every
actor and the image share one pid namespace, each actor at uid 65534 through
`setpriv` with its groups cleared. The image, `sealee.c`, is a static build
of steps 0 to 2 (`PR_GET_DUMPABLE`, refuse 1; `PR_SET_DUMPABLE` 0; parse
`TracerPid`, refuse nonzero) followed by a body; root-owned at 0711 unless a
row says otherwise. Sources sit in the check's session scratch, unarchived.

| probe | what ran | result |
|---|---|---|
| A1 | a parent's `PTRACE_TRACEME` child executes the image (`trw.c`) | entered at 0; `PTRACE_PEEKDATA` fails `EIO`; step 2 reads `TracerPid: 13` and exits `seal-traced` |
| A2 | the same tracer runs to step 2's `openat` entry, cancels the call and sets `rip` to the body's address, read from the same deterministic build | the body runs with the tracer attached, dumpable 0 |
| A3 | at the `execve` stop the tracer sets `rip` to `write`, `rdi` 1, `rsi` a 17-byte secret's address in `.data`, `rdx` 17 | the image writes `SECRET-0123456789` to stdout while `PEEKDATA` fails |
| B1 | a same-uid launcher sets `no_new_privs`, installs a seccomp filter returning `SECCOMP_RET_USER_NOTIF` for `prctl` and `openat`, and executes the image (`sup.c`); no ptrace | entered at 0 for real (the launcher's open of `/proc/<pid>/mem` is refused). The launcher answers `PR_GET_DUMPABLE` with 0, answers step 1 without running it, and answers step 2's `openat` with an injected descriptor (`SECCOMP_IOCTL_NOTIF_ADDFD`) to a file reading `TracerPid: 0`; the body runs |
| B2 | B1 with the image at 0755 | entered at 1. Step 0 reads the forged 0, step 1 never runs, the launcher's open of `/proc/<pid>/mem` succeeds, and the body runs believing itself sealed |
| C1 | image `root:4242` at 0710; launcher `root:4242` at 2755 executes it (`launch.c`); uid 65534, outside group 4242, runs the launcher from a shell | launcher at egid 4242 and dumpable 0; the image enters at 0 and runs |
| C2 | C1 with the launcher under a `PTRACE_TRACEME` tracer | the kernel withholds the set-group-id (egid 65534); `execve` of the image fails `EACCES` |
| C3 | C1 under `no_new_privs` | egid 65534; `EACCES` |
| C4 | C1 under B1's notifier | egid 65534; `EACCES` |

| attempt | result |
|---|---|
| a measurement that does not show what §1 claims: "What step 0 leaves" | A tracer attached before `execve` keeps register write as well as read on an image entered at 0. In the image's own pid namespace it steers past step 2 (A2) and drives the image to disclose memory (A3). "Reads its registers and none of its memory" holds for direct reads alone, and "step 2 finds it" holds only for a tracer that writes no register. `:792` holds the ancestor-pid-namespace leg; this leg reaches every pid namespace, a same-uid parent's `PTRACE_TRACEME` included, and is new |
| a member of the window nobody listed | A seccomp user-notification filter installed before `execve` under `no_new_privs`, which needs no privilege, survives `execve` and answers any call the seal makes (B1, B2). On a readable image it forges step 0 and voids step 1 (B2); on an unreadable one it forges what steps 2 to 4 read (B1 for step 2; step 3's file read and step 4's `memfd_secret` pass through calls the same filter answers, unmeasured). §2's P5 line holds step 0 as a second witness to the install; that holds against an honest misconfiguration (P4, `suid_dumpable` 1) and fails against a hostile starting party |
| (d) on its stated reason | "Nothing in the window leaves a trace the image can read" is false: a tracer shows in `TracerPid`, a filter in `PR_GET_SECCOMP` and `Seccomp:`. Each trace is read through a call the acquired thing answers or a control flow it steers, so (d) still falls, on that reason |
| (c) removed on a premise the probes refute | §2 removed (c) by P6, buying "nothing (a) lacks", and by LXEXECC:1347, an `execve` of a readable image. Both read (c) as a launcher that executes an image its user can read. An unlisted shape, (g): an installed set-group-id launcher whose group alone may execute the image, unreadable to that group. The kernel withholds the set-group-id from an `execve` made under an unprivileged tracer or under `no_new_privs` (C2 to C4), so in either case the image is never entered; the image enters at 0 (C1), so LXEXECC:1347 does not apply; the launcher is itself non-dumpable from its own `execve` (C1). That is a decision the kernel makes at `execve` and the excluded party cannot answer, which step 0 lacks. P6's predicate fails for (g), so (c)'s removal does not reach it |
| (g) against the principles and the constraints | P1: it names the entry path. P4: the install by another owner (f) already asks for, plus one group and one set-group-id binary; a development build keeps (f)'s admission. P5: the refusal is the kernel's own at `execve`, a witness the starting party cannot forge, and it closes A and B, which (f) leaves. P6: one launcher serves every sealed program. `:612`: more hardened than (f) alone and configurable through the same admission. `:608`: a profile declaration. Precedent pinned in FD-208: OpenSSH names a set-group-id install as the way to this state (SSHPLATTRACE:60), and Chromium installs a set-user-id helper (CRSBLINUX:39). Nothing removes it |
| what (g) costs | A privileged binary on every host that runs a sealed program, with the set-id inputs a hostile caller controls (environment, descriptors, limits, signals) owed a position sweep in LE58 §5f; root at install; a run cell that sets `no_new_privs`, as `unknown-program/UP2`'s syscall filter may (`docs/arcs/unknown-program-arc.md:153`), refuses a sealed build unless its filter is installed with privilege and without `no_new_privs`, which `:758`'s battery gate (LE58 §5e row 13) would need; at `suid_dumpable` 1 the launcher and the image are dumpable 1 and a same-uid attach is still refused, since the access check compares the caller's gid with the target's real, effective and saved gids before it reads dumpable (LXPTRACEC:317-322; FD-211 E1); the image enters at 1 there, so step 0 refuses it, and a core the party's signal takes before that refusal holds the image's memory (`decision-seal-pid-namespace.md` §7, H5), the same under (f) alone (corrected 2026-11-18 by `:792`'s adversarial check). By LXEXECC:1649-1650 a set-id file whose owner or group has no mapping in the caller's user namespace grants nothing, so (g) refuses an unmapped user namespace by the kernel's rule (read, unmeasured). The image is root-owned under (g), which bears on `LE66` without settling it |
| `:792` | By the rule C2 measured, the tracer `:792` names is unprivileged, and a launcher's `execve` under it gains nothing, so (g) would close that leg as well (inference, unmeasured across a pid namespace). `:792`'s option (c) is this shape. Not reopened here; the two calls want one answer |
| does (f) stay in the set | Yes. It removes (a), (b), (d) and (e) as §5 says, and (g) composes with step 0 and the admission. Step 0 keeps catching an honest misconfiguration under (g) |

**Verdict: `NARROWED`.** Two options survive: (f) alone, and (f) with (g)
required under the canonical profile. Both keep step 0 and the admission;
they differ on whether a sealed image may be entered by any `execve` of an
unreadable install or only through the set-group-id launcher, and so on
whether a pre-`execve` tracer and a pre-`execve` seccomp notifier are refused
by the kernel or left open. The session's recommendation, for the author:
(f) with (g), by `:612` and P5 as §2 and §3 applied them, taken together with
`:792`.

**Corrections, standing over §1, §2, §5 and §6.** §1's "What step 0 closes"
omits the seccomp notifier, and "What step 0 leaves" reads: a tracer attached
before `execve` keeps register read and write, steers past step 2 and makes
the image disclose memory (A2, A3). §2's P5 line and §5's row for (e): step 0
witnesses an honest install and is answerable by a hostile starting party
(B2); (e) still falls on FD-208 probe P4 and `suid_dumpable` 1. §5's row for (d) takes the
reason above. §5's row for (c) no longer removes (g). §6's "Inside a user
namespace" reads: the namespace moves up at `execve` while the image's owner
or group has no mapping there (LXEXECC:1416-1417), so a root-owned image ends
the owner's attach and an executor-owned one keeps it
(`decision-seal-user-namespace.md` §8, probe D). §6's "Hosts" line: at
`suid_dumpable` 1, step 0's refusal holds only against an honest starting
party.

## 8. The author's ruling, 2026-11-19: (f) with (g)

The author ruled `records/author-calls.md:790`, in session, verbatim:
*"a is fine with me prob best for now"*, answering the option put as (f)
with (g). Under the canonical profile a sealed image is entered only through
the root-installed set-group-id launcher (§7's (g)), step 0 (`seal-window`)
stays as the witness to an honest install, and a profile that runs from a
readable install states (f)'s admission naming its starting party. (g)'s
three conditions hold with it (`decision-seal-pid-namespace.md` §7): the
launcher executes only an image fixed at install, the group is dropped
before any other program runs, and the gid lies outside every
`/etc/subgid` range. "For now" places the ruling at the Linux floor of the
unchecked boundary (`decision-capability-model.md` item 5); phase 2's native
kernel enforces that boundary itself. `:792` is settled with it.
