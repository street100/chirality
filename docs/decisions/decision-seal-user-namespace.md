---
node: decision-seal-user-namespace
layer: decision
related: [records/author-calls, records/findings, lowering-and-emit-LE58, decisions/decision-seal-entry-window, decisions/decision-profiles, decisions/decision-ceremony, trust-boundary, arcs/unknown-program-arc]
status: settled
updated: 2026-11-18
---

# Decision: the canonical seal refuses a non-initial user namespace, and a profile that runs in one admits the namespace's owner by name and keeps every other step

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:789`, opened 2026-11-18 from the DESIGN audit of
`lowering-and-emit/LE58` (`docs/arcs/parts/lowering-and-emit-LE58.md` §5e row
16, §8). The adversarial check the protocol requires ran 2026-11-18 and
holds (§8): no eliminated option revives, two removers are demoted, and the
admission is restated as a position whose holders are wider than §2 and §6
say. §8's corrections stand over §0 to §7. The author keeps a veto. The outside sources are pinned in `records/findings.md` FD-207
and FD-208. Its sibling is `decision-seal-entry-window.md` (`:790`).

**Scope.** The call's subject is a user namespace. FD-207 widened the
question to a tracer hidden by an ancestor pid namespace, and FD-208's probe
P6 measured that leg where root made the pid namespace with no user
namespace. That leg is a separate fork, left open in §7 and unsettled here.

## 0. The fork

A program whose image holds a secret takes `(observer sealed)` unless a
profile states otherwise (LE58 §5a). Inside a user namespace, every process
in the parent whose effective uid is the namespace's owner "has all
capabilities in the namespace" (FD-208, LXUSERNS7:233-234), so a same-uid
sibling attaches and reads after the seal (LE58 §2, p8), and it owns the
mount namespace that PG6 steps 2 and 3 read through (LXUSERNS7:279-280). The
process cannot remove that capability: it enters another user namespace only
with `CAP_SYS_ADMIN` there (LXUSERNS7:72-76). What does the canonical seal do
in such a namespace, and how does a profile that must run there say so?

| option | what it is | source |
|---|---|---|
| (a) | the canonical seal refuses a non-initial user namespace (`seal-userns`), detected with no `/proc` read (`pidfd_open`, `PIDFD_GET_USER_NAMESPACE`, the inode against `PROC_USER_INIT_INO`, p13), failing closed on a kernel without the ioctl; `(observer open)` runs there | the register row and LE58 §5e row 16 |
| (b) | the seal runs, and the namespace's owner is named trusted as a limit, as root is at rung 1 | both |
| (c) | a third `observer` value admitting the owner (LE58); the seal not offered in namespaces at all (the register row) | both, two readings under one letter |
| (d) | refuse only where the owner is an unprivileged uid, and run where root made the namespace | unlisted |
| (e) | (a) as the canonical, with the profile's opt-out naming the namespace's owner alone: steps 1, 3 and 4 and the in-namespace refusals stay in force | unlisted as a pair; LE58's (c) is its second half with the canonical unstated |

## 1. What a process can see from inside, measured

FD-208's probes P1 and P2, 2026-11-18, kernel 6.12.109:

- `NS_GET_OWNER_UID` inside `unshare --user --map-root-user` reads 0 when
  root created the namespace and 0 when uid 65534 created it. The owner's uid
  reads in the namespace's own mapping (LXNSOWNER:21).
- `NS_GET_PARENT` fails `EPERM` inside both, since the parent is "outside of
  the caller's namespace scope" (LXNSGETUSERNS:79-81).

From inside, a namespace root made and one an unprivileged uid made cannot be
told apart, so (d) has no test to run. A systemd system service under
`PrivateUsers=` runs in a namespace root made and owns (FD-208, SDEXEC:2154,
`:2179-2180`), and reads the same as a rootless container.

What holds inside a namespace once its owner is admitted, by LE58 §5c: no core
is written at dumpable 0 whoever the observer is (step 1, p4); hibernation
stays inhibited (step 4, a call that ran at uid 65534 in p7); a process inside
the namespace at a uid that holds no capability there is refused by the
access check (`TRCPTRACE:2685-2693`); step 3 refuses a host that opens
CPU-wide sampling, read through the admitted owner's mount namespace. Under
`open` all four go.

## 2. The principle test

- **P1, express everything** (`PRINCIPLES.md:26-29`). (b), and the register's
  (c) read as running unsealed, leave a known observer path ungated by
  default. Under (a) the one opt-out is `open`: a profile that trusts its
  namespace's owner and nothing else cannot say so, and states an admission
  of core files, hibernation images, CPU-wide samplers and unprivileged
  siblings it does not mean. LE58's own obligation states the stance (e)
  writes, "or an observer the profile admits"
  (`docs/arcs/parts/lowering-and-emit-LE58.md:35`). (e) names the one
  observer admitted.
- **P4, the safe path is the cheap path** (`PRINCIPLES.md:126-129`). (a) and
  (e) make the refusal the default and the admission the loud opt-in; (b)
  inverts them. The honest limit (`:135-142`) applies to (a) and (e): the
  refusal falls also where the owner is root and on a kernel before 6.11, a
  conservative check taxing safe deployments. §1 shows no finer check exists
  from inside, so the tax is the price of the decidable test. `:758` is the
  author's ruling on the same tension: its row raised `:137-142` against a
  canonical refusal, and the ruling kept the refusal and carried the rest in
  the census.
- **P5, do what you can, and name it** (`PRINCIPLES.md:192-198`). "Where
  finite resources force a lower rung, the shortfall is a visible fact". (b)
  takes the lower rung while the refusal is available, so nothing forces it.
  (a)'s `open` takes the lowest rung on four paths that still hold inside the
  namespace (§1). (e) holds them and names the one admitted.
- **P6, every rule earns its keep** (`PRINCIPLES.md:222-224`). (e) adds one
  admission to the vocabulary, earning it by §1's four paths and by `:758`'s
  battery (§3). (d) adds a test that cannot decide (§1) and is cut.
- **P2 and P3** do not separate the options: each states the observer stance
  in the profile, and the seal is a stance at the membrane under all of them.

## 3. The standing constraints

- **`:612`**, ruled 2026-10-03, after `:605`: the response "should be
  configurable and canonical carries most harded which would be full
  handling** not just refusal". (b) as the canonical is weaker than (a). The
  register's (c), the seal not offered in a namespace, either runs unsealed,
  weaker than (a), or refuses with no profile able to run there, which the
  configurable half refuses (also `:608`). (a) is configurable, but its one
  configuration drops handling that still works, short of full handling. (e)
  passes.
- **`:608`**: the choice is set per instance by its profile, typed and
  visible. (e) is a profile declaration.
- **`:758`**, unknown programs: fuel plus the N75 battery, gates "for all the
  things you would want to know about a program you dont know about". LE58
  §5e row 13 owes the unknown-program arc a battery gate that runs a sealed
  build and finds the seal holding. `unknown-program/UP2`'s run cell has "its
  own pid namespace" (`docs/arcs/unknown-program-arc.md:153`); a runner
  without root makes one only inside a user namespace it owns (FD-208,
  LXUSERNS7:345-348), and the cell is then the owner. Under (a) such a gate
  runs the build `open` and learns nothing about the seal; under (e) it runs
  the build with its own observer position admitted and tests steps 1, 3 and
  4. `tools/contain/contain.sh:145` runs as root and makes no user namespace
  today, so the consumer is conditional on `UP2`'s runner.
- **`:776`**'s scope, "we need to cover everything we can", is the standard
  LE58 holds its paths to (`lowering-and-emit-LE58.md:45-46`). (e) covers
  the four paths (a)'s opt-out gives up.
- **`docs/definitions/trust-boundary.md:123-129`**: at rung 1 the kernel and
  root are trusted with the secret root. (b) extends that trust to every uid
  that owns a namespace, which rung 1 does not name.
- **`docs/decisions/decision-profiles.md:42-45`**: a permission is a port in
  the type, a loud opt-in. (e)'s admission is one.

## 4. The inspiration test

From FD-208:

- **Chromium.** The namespace sandbox's launcher creates the user namespace
  of what it launches (CRNSSBH:20, `:24`) and owns it; the protection runs
  from the browser toward the renderer, and namespaces are best effort by
  default (CRNSSBH:47). It bakes in a trusted owner. The canonical seal's
  adversary is a same-uid party, so that assumption fails there, and holds
  exactly where a profile declares its launcher trusted, which is (e).
- **systemd.** `PrivateUsers=` leaves a system service with "zero process
  capabilities on the host's user namespace" (SDEXEC:2179) in a namespace
  root owns; under a per-user manager the user owns it (SDEXEC:2184). Every
  hardening option defaults off (SDEXEC:2154, `:2486`). The off default is
  what `:612` refuses for the canonical profile.
- **OpenSSH and GnuPG** name no namespace. OpenSSH's `prctl` is non-strict
  (SSHPLATTRACE:61, SSHAGENTC:2289), the best-effort stance `:612` refuses.
- **No surveyed system refuses or detects a user namespace.** (a) has no
  precedent beyond its parts: Chromium's helper reads its dumpable state back
  and exits with a code per failed stage (CRSUIDSB:337-338, `:490`), the
  pattern of a seal that checks its own state and names the cause.

## 5. The measurement

FD-208 P1 and P2 (§1), commands in its `measured` field, run 2026-11-18 as
root in the session VM. LE58's p8 and p13 stand for the attach and the
detection.

## 6. The verdict

**`DISSOLVED` to (e).** Under the canonical profile the seal refuses to run in
a non-initial user namespace, `seal-userns`, detected with no `/proc` read and
failing closed on a kernel that cannot answer. A profile that runs in a user
namespace states an admission that names the namespace's owner as the one
observer it admits, and every other step of PG6 and every other refusal holds.
`(observer open)` stays the declaration that admits everything, which
`tools/bench/step-count.py` needs.

| option | removed by |
|---|---|
| (b) | `:612`, the canonical carries the most hardened handling; P4; P5, nothing forces the shortfall; trust-boundary rung 1 names no namespace owner |
| (c), no seal in a namespace | `:612` and `:608` whichever reading: running unsealed is weaker than (a), and a refusal with no opt-out leaves nothing to configure |
| (c), a third value alone | it leaves the canonical unstated; with (a) as the canonical it is (e) |
| (d) | §1: the owner cannot be told from inside; P6 |
| (a) with `open` as the only opt-out | P1, the stance cannot be stated; P5 and `:776`, four paths given up that hold; `:612`, short of full handling; `:758`, the battery learns nothing in its own cell |

## 7. What it leaves open

- **The spelling.** A third `observer` value or an admission list, LE58's
  question 3. `decision-seal-entry-window.md` adds a second admission, so two
  exist. The meet over several profiles (LE58 §5e row 5) is then the
  admissions every composing profile states.
- **The admission's limit, named.** Under it, PG6 steps 2 and 3 read through
  a mount namespace the admitted owner controls (LXUSERNS7:279-280), so their
  answers are as honest as the owner the profile trusted.
- **The 6.11 floor.** The canonical fails closed on a kernel without
  `PIDFD_GET_USER_NAMESPACE`, LE58 §5e row 16 (a)'s cost, beside row 7's
  host with no `/proc`.
- **Root-made namespaces** such as a `PrivateUsers=` service are refused under
  the canonical and declare the admission (§1).
- **The pid-namespace leg, unsettled.** FD-207 measured that `TracerPid` reads
  0 for a tracer in an ancestor pid namespace. FD-208's P6 measured it where
  root made the pid namespace and no user namespace exists: a same-uid tracer
  that seized the launching shell before `execve` stays attached to an image
  the kernel started at dumpable 0, reads its registers, and step 2 reads no
  tracer. This verdict covers every pid namespace an unprivileged party can
  make, since it sits in a user namespace that party owns (LXUSERNS7:345-348),
  and `decision-seal-entry-window.md`'s step 0 refuses an attach at or after
  entry. Neither reaches an attachment made before `execve` inside a pid
  namespace root made. Refusing a non-initial pid namespace
  (`PIDFD_GET_PID_NAMESPACE`, LXPIDFDH:25) would refuse every run under
  `tools/contain/contain.sh:145` and `UP2`'s cell; naming it a limit leans on
  root having chosen the deployment. That fork is new and is owed a register
  row.
- **LE58's text.** §5b, §5c, §5d and §6 take the refusal, the admission, the
  detection crossings LE58 §8 lists, and their gate rows when the design
  returns to its audit.

## 8. The adversarial check, 2026-11-18: holds

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
at `968dde4d`, on this note and `records/author-calls.md:789`. Verdict:
**holds**. Probes ran 2026-11-18 on kernel 6.12.109, `suid_dumpable` 0, no
Yama, as root in the session VM under `tools/contain/contain.sh -m 1024 -t
900` in a private mount namespace, each actor at uid 65534 through `setpriv`
with its groups cleared. Sources (`sealee.c`, `trw.c`, `sup.c`, `launch.c`,
`slp.c`, `att.c`, `runA.sh` to `runD.sh`) sit in the check's session scratch,
unarchived; probes A to C are tabled in `decision-seal-entry-window.md` §7.

| attempt | result |
|---|---|
| "admits by name": can the name be spoofed | Any name the seal could read can be. P1 measured it: `NS_GET_OWNER_UID` reads 0 inside a namespace uid 65534 made with `--map-root-user`, so an admission spelled as a uid or label checked at run time admits any unprivileged party that maps itself to that value. The admission names a position, the owner of the namespace the image runs in, and the seal checks nothing about who holds it. (e) claimed no run-time check, so nothing revives; §7's spelling question gains a bound: no value that reads as an identity check |
| who holds the position | More parties than "the one observer". The owner is a uid: every process in the parent whose effective uid is the owner's holds every capability in the namespace (LXUSERNS7:233-234) and in its descendants (LXUSERNS7:220). In a rootless container that is every process of the user's uid on the host, which is the canonical seal's own adversary (§0). Under nesting, the owner of each ancestor namespace and each process privileged in one hold it too |
| who writes the admission | The source that composes the program, at compile time; the meet keeps only admissions every composing profile states (§7), so a library cannot widen it. Nothing binds the build to the deployment it was written for: whoever launches an admission build in a namespace of their own becomes its admitted observer. It does not revive (b), since the canonical build refuses that namespace |
| does `:790`'s kernel rule revive (b) | The namespace move at `execve` (LXEXECC:1271, `:1416-1417`) climbs only while the image's owner or group has no mapping, so it ends the owner's attach for some images and leaves it for others. Probe D: inside `unshare --user --map-current-user` made by uid 65534, a uid-65534 sibling in the parent attached after the seal to an image owned by uid 65534 at mode 0111, and was refused `EPERM` for a root-owned 0711 image. The remount leg stays in both. The refusal keeps its ground |
| an option nobody listed: (f), refuse only where the owner keeps capabilities over the image | The process cannot read its `mm->user_ns`. A stat of its own image, `/proc/self/exe` included, resolves through a mount namespace the owner can remount. No test the owner cannot answer exists, so (f) falls with (d) on §1 |
| a constraint that does not say what the note claims: `:612` against (a) with `open` its only opt-out | `:612`'s "full handling" governs what the canonical carries, and (a)'s canonical refusal meets it. The ruling is silent on what a configured profile keeps. Withdrawn as a remover of that option; P1 and P5 carry it alone, and their predicates hold: the stance cannot be stated, and four paths fall with nothing forcing it |
| a ruling stretched past its subject: `:776` | Its verbatim scope rules `rd-packed`'s default (`emitted-speed/X19`). LE58 adopted the words as its own standard (`lowering-and-emit-LE58.md:44-46`), so they bind LE58's coverage and add nothing beyond P5 here. Demoted to a supporting leg |
| `:758` | Conditional, as §3 says: `contain.sh:145` runs as root with no user namespace, and `UP2` is unbuilt. Supporting only |
| what an admitted owner can do to the steps the admission keeps | Probe B: a same-uid launcher holding a seccomp user-notification filter answers the seal's `prctl` and `openat` with values of its choosing, so it forges what steps 2 to 4 read. Inside an admission the owner is admitted already, and the kept steps guard third parties, so (e) stands; the class belongs to the window and is carried by `:790`'s check |
| composition with `:790`'s check | Its unlisted (g) gates entry on a set-group-id launcher. By LXEXECC:1649-1650 a set-id file whose owner or group has no mapping in the caller's user namespace grants nothing, so under (g) an unmapped namespace refuses a sealed build by the kernel's own rule, ahead of `seal-userns` and without the 6.11 floor (read, unmeasured). It removes no option here |

**Corrections, standing over §2, §6 and §7.** Where §2 and §6 say (e) names
"the one observer admitted", read: (e) names one position, held by every
party the second row lists. §3's `:612` leg against (a) with `open` is
withdrawn and its `:776` leg demoted; §6's table keeps P1 and P5 for that
row. §7's admission limit gains two lines: the position is unbound to any
deployment and spoofable by mapping, so the party that launches an admission
build in its own namespace is the observer it admits; and for an image whose
owner or group is mapped in the namespace, that observer attaches (D).
