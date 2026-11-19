---
node: decision-seal-entry-window
layer: decision
related: [records/author-calls, records/findings, lowering-and-emit-LE58, decisions/decision-seal-user-namespace, decisions/decision-profiles, decisions/decision-ceremony, decisions/decision-deployment-custody, trust-boundary]
status: draft
updated: 2026-11-18
---

# Decision: the canonical seal refuses an image the kernel started dumpable, and a profile admits its starting party by name and keeps every other step

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:790`, opened 2026-11-18 from the DESIGN audit of
`lowering-and-emit/LE58` (`docs/arcs/parts/lowering-and-emit-LE58.md` §5e row
17, §8). The adversarial check the protocol requires is the next serial
dispatch and has not run; the note reads `draft` until it does. The author
keeps a veto. The outside sources are pinned in `records/findings.md` FD-207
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
