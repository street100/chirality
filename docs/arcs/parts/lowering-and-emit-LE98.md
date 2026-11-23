---
row: lowering-and-emit/LE98
arc: lowering-and-emit
title: the host power seam (`records/author-calls.md:803`, ruled 2026-11-22, (b) full-featured, pluggable): a power transition reaches a sealed program as a crossing on a port it holds, the program closes securely and acknowledges, the host waits; one port, a Linux implementation over logind's delay inhibitor now and a chirality OS later
kind: port
origin: new
req: 8
status: draft
updated: 2026-11-23
---

# lowering-and-emit/LE98: the host power seam

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a sealed program holds, from before its first instruction, a
  port on which every power transition the host can announce arrives as a
  crossing. On that crossing the program closes: every secret dead and zeroed,
  every port holding secret state discharged, each step leaving a declared safe
  state (`records/author-calls.md:821`). It then acknowledges, and the host
  waits for the acknowledgement up to a deadline. A program that does not
  finish by the deadline ends in a state where no secret it wrote is readable.
  The port has one program-side type and two host sides: Linux now, through
  systemd-logind's delay inhibitor (FD-257, `records/findings.md:7060`), and a
  chirality OS later with no program-side change
  (`docs/goals/chirality-os.md:157-166`). Every transition no notice reaches
  is disposed one by one: closed by a mechanism, refused by the seal, or
  stated with its measured exposure and the authority that places it, under
  the arc's two 2026-11-22 directions (`docs/arcs/lowering-and-emit-arc.md:736-740`,
  `:752-756`).
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why", as rostered: every crossing the port
  declares has a native routine and every hand routine it adds is a
  fixed-argument row, so a program holding the port lowers with no
  `prim not in native subset` refusal (the class `LE84` meets for `notify`,
  `docs/arcs/lowering-and-emit-arc.md:725`).
- **Goal:** [[goals/self-hosting]] condition 5 through the arc;
  [[goals/chirality-os]] condition 6 (`docs/goals/chirality-os.md:157-166`),
  whose port this row defines and whose Linux floor this row builds.
- **Authority:** `records/author-calls.md:803` (b), its subject the seal's
  handling of a host's power transitions; `:821`'s direction on resetting to
  safe, its subject the response ladder, applied here because the row quotes
  it. `:612` (canonical most hardened, full handling) where a choice is open.

## 2. What the tree holds

Measured 2026-11-23 at `HEAD` `6f995fd9`.

- **Bank:** no bank names the host power seam. Its shards sit in three:
  [[banks/register-placement]] row 55, "swap and hibernation"
  (`docs/banks/register-placement.md:217`), which holds the hibernation half
  through `E360`; [[banks/port]] Shard 8, the port protocol as distinct
  porttypes per protocol state (`docs/banks/port.md:259-267`), which is the
  form the port's three states take here; [[banks/effect-and-alarm]] Shards 3
  and 4, the alarm as a typed crossing and the counter-effect set
  (`docs/banks/effect-and-alarm.md:154`, `:174`). The bank line owed is row
  55 widened to suspend and power-off, named in the residue. The positions the
  row touches are swept in [[banks/attack-position]]: Shard 4, the parser
  (`docs/banks/attack-position.md:326-354`, `:560-569`), and Shard 7, the
  crossing (`:224-263`, `:472-479`). §5f carries both.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ruling: canonical seal refuses a hibernate-capable host, `(admit hibernation)` the opt-in; power handling a seam with a Linux and an OS side | `records/author-calls.md:803`; `docs/arcs/parts/lowering-and-emit-LE58.md:1347` (revisit owed) | ruled | this row; `E360`'s owed revisit |
| the seal routine: steps 0 to 4 before the program's first instruction, each failure its own exit, none falling through; step 4's `memfd_secret` page inhibits a hibernation checked after it | `docs/arcs/parts/lowering-and-emit-LE58.md:576-662`, step 4 at `:642-660` | DESIGNED, `E360` minted, `docs/elements/ledger.md:613` | nothing built |
| a forked child inherits dumpable 0, the secretmem mapping and the gids; no secret live across `fork` | `lowering-and-emit-LE58.md:664-670` (PG7) | DESIGNED | `E360` |
| the seal-preserving crossing lists, default deny; a general `prctl` kept out; the seal's own crossings fixed-argument siblings | `lowering-and-emit-LE58.md:520-558` (PG5 (c)) | DESIGNED | `E360` |
| the hibernation row, the root row and the interrupt row of the path table: root OS-trusted at rung 1; the register save area at an interrupt a rung-1 limit, rung 2 by `ownership-and-trust/O14` | `lowering-and-emit-LE58.md:760`, `:762`, `:763` | DESIGNED | `E360` |
| rung 1 trusts the kernel and root with the secret root; keys spill to RAM on a context switch | `docs/definitions/trust-boundary.md:123-130`; rung 2 `:131-135` | settled | every seal row |
| cold boot and direct physical dump out of scope at rung 1, owed to memory encryption silicon; the class a named limit below the language, remanence measured at seconds (MFCOLDBOOT:15) | `docs/definitions/secure-datum-model.md:51-52`, `:156-158`; `docs/definitions/bug-classes.md:477`; FD-78 `records/findings.md:3231` | settled | no element |
| V3: a member of L live across a call sits only in the callee's `kept`; every hand crossing is `cv-own`, `kept` empty, so no secret is live across any crossing call. V4: a syscall that duplicates the process admits none live across it. V5: every dirty register zeroed at a leak step (call, return, syscall) | `docs/arcs/parts/lowering-and-emit-LE55.md:300-311`, `:312-325`, `:326-361` | DESIGNED, `E336` (`docs/elements/ledger.md:589`) | nothing built |
| an alarm is a typed crossing; its handler is the process at the other end of the port; loudness is port-graph reachability | `docs/definitions/error-and-alarm.md:17-23`, `:66-74`, `:83-88` | DESIGNED | `E26` PARTIAL |
| the response ladder: rotate (`AR11`), halt reached after the reset-to-safe state (`AR14`), the reset-to-safe law (`AR16`) | `docs/arcs/alarm-response-arc.md:199`, `:202`, `:204` | open rows | none |
| `socketpair` | `lib/ports/sock.port:92`; `E126` | IMPLEMENTED | Phase gate |
| `sock-send-fd`: the wrapper closes the sender's copy after `sfd-ok` | `lib/ports/sock.port:55-63`, `:98`; `E199` | IMPLEMENTED | shrednet |
| `sock-recv-fd`: one `SCM_RIGHTS` slot, `MSG_CMSG_CLOEXEC`, truncation and extra descriptors refused and closed | `lib/ports/sock.port:65-82`, `:99`; `E339`, Phase 136 | ENFORCED | shrednet |
| the checked unix dial: every dial checks a declared uid in the dialed link's type | `records/author-calls.md:834`; `E408` (`docs/elements/ledger.md:661`); `E386` peer credential | ruled; DESIGNED | none |
| `fork` 57, `wait4` 61, `kill` 62, `pidfd_open` 434, `clock_gettime` 228 taking the clock id as an argument | `lib/lowering/tal/target-linux.manifest:42`, `:57-58`, `:67`, `:74`; `lib/lowering/tal/sys.chiral:223-227`, `:476`, `:627`, `:703` | IMPLEMENTED | `E241`, `E257`, `time-mono` |
| the clock face reads monotonic time only | `lib/ports/clock.port:21-31` | IMPLEMENTED | `E32` |
| no D-Bus code: a grep for `dbus` over `lib/` and `prog/` returns nothing | measured 2026-11-23 | absent | |

### Probes, measured on shredtower

Run through `tools/contain/remote.sh` (user namespace, pid namespace, 512 MB
cap), sources and logs in `records/probes/session-5ac3cc62-le98.tar.xz`. The
host: kernel 7.3.5, systemd-logind on the system bus.

| # | what | result |
|---|---|---|
| P1 | host readouts | `/sys/power/state` `freeze mem disk`; `/sys/power/disk` `[platform] …`; `mem_sleep` `s2idle [deep]`; lockdown `[none]`; no `nohibernate`, `init_on_free` or `lockdown` token on the command line. The host can hibernate, so the canonical seal refuses it under `:803` (b) |
| P2 | firmware memory-overwrite request | `MemoryOverwriteRequestControl` and its lock present in efivarfs, both `07000000 00`: attributes 7, value 0, not set |
| P3 | the raw D-Bus wire with no client library: `socket`, `connect`, `sendmsg`, `recvmsg` with `SCM_RIGHTS` only | `AUTH EXTERNAL` with no initial response answered `OK`, `NEGOTIATE_UNIX_FD` answered `AGREE_UNIX_FD`; `Hello`; `GetNameOwner(org.freedesktop.login1)` `:1.6`; `InhibitDelayMaxUSec` `t 5000000` (5 s); `Inhibit("sleep:shutdown", …, "delay")` returned signature `h`, `UNIX_FDS` 1, one descriptor, a FIFO, in 4.6 ms, sender `:1.6`; `ListInhibitors` listed it (`shutdown:sleep`, `delay`, uid 1001, the host pid) and stopped listing it after the descriptor closed |
| P4 | system bus round trip, 300 `Properties.Get` to logind | p50 0.035 ms, p99 0.046 ms, max 0.062 ms (idle host) |
| P5 | the bus listener's credential from inside the contained namespace | pid 0, uid 65534: the listener's uid is unmapped there, so its value is unread; the canonical seal runs in the initial user namespace (`LE58` step 1b), where it reads |
| P6 | `SIGKILL` through a pidfd to a holder of the inhibitor descriptor, 15 runs | kill to exit 0.121 / 0.177 / 0.188 ms (min / median / max); kill to logind no longer listing the lock 0.193 / 0.256 / 0.305 ms (a small process; mm teardown grows with resident size) |
| P7 | the warden chain: a parent forks a holder that sets `PR_SET_PDEATHSIG` to `SIGKILL` and checks `getppid`, the holder alone keeps the descriptor, the parent exits, 5 runs | the lock held while the parent lived each time; the holder dead 0.16 to 0.18 ms after the parent's exit; logind released 0.28 to 0.31 ms after it |

### Prior art

- systemd's own interface for this: a delay lock and the `PrepareForSleep`
  signal, watching without a lock racy (FD-257 §1, SDINHIBITMD:20, :41-43,
  :103-105). GNOME Shell takes a delay lock to lock the screen and wipes
  nothing (GSLOGINMGR:218); KeePassXC locks on the signal with no lock
  (KPXCSLLDBUS:61, :112). Key wiping before sleep exists only as root inside
  the transition: systemd-homed's synchronous `LockAllHomes` (SDSLEEPC:210),
  Debian's `luksSuspend` wrapper against cold boot (DEBCRSUSP7:45-52). No
  published tool found wipes its own keys under a delay lock (FD-257 §7).
- The monitor-parent shape: coreutils `timeout(1)` forks the monitored
  program, the child sets `PR_SET_PDEATHSIG` and refuses to run if already
  reparented, and the parent signals it at the deadline (CUTIMEOUTC:600-617).
- The wire: the D-Bus specification is pinned (DBUSSPEC): a message at most
  2^27 B (:1532-1533), unknown header fields ignored but well-formed
  (:2460-2461), `NEGOTIATE_UNIX_FD` (:2745-2777), `AUTH EXTERNAL` with no
  initial response (:2845). Client libraries written without libdbus exist
  (sd-bus, zbus, godbus, jeepney); none is pinned and nothing here rests on
  one.
- Ack-and-wait on other systems: macOS's `IOAllowPowerChange` and Windows'
  `WM_POWERBROADCAST` are the published shapes of a host waiting on a
  program. Unpinned; owed research for the chirality OS side (residue R4).

## 3. The delta

Subtracting §2: the hibernation half of the ruling is `E360`'s (its revisit
owed). Every Linux syscall the Linux side needs exists as a row except four,
the descriptor transfer both ways is built, and V3 with V5 already keep every
secret dead and zeroed at every crossing call. Missing:

1. **The port.** No porttype, no crossing, no protocol state for a power
   transition, on either host.
2. **The released state's rule.** Nothing stops a program from deriving a
   secret after it acknowledged and before the host side holds the transition
   again, and V4's no-live-secret list covers only process duplication.
3. **The Linux host side.** No D-Bus client, no inhibitor, no deadline, no
   overrun handling; the seal's entry has no step that takes the hold before
   the program's first instruction.
4. **The unannounced paths.** Nothing detects a suspend no notice preceded,
   and the paths FD-257 lists have no disposition beyond hibernation's.
5. **Four rows:** `prctl(PR_SET_PDEATHSIG, SIGKILL)`, `getppid`,
   `pidfd_send_signal(…, SIGKILL)`, and a boottime reading sibling of
   `clock_gettime`.

**Verdict:** a real delta.

## 4. The shapes

Three choices the tree does not settle.

### Axis 1: who speaks to logind and who holds the inhibitor descriptor

#### Shape A1: the program process does both
- **Form:** the sealed process dials the bus, parses D-Bus, holds the
  descriptor, and arms an `ITIMER_REAL` heartbeat each loop turn whose
  default action ends it if a turn outlasts the window.
- **Costs:** one process. The D-Bus parser runs in the process that holds
  secrets. The heartbeat kills a program whose turn runs long with no
  transition pending. A loop that never turns has no notice delivered at all.
- **Forbids:** nothing wanted; it keeps the attack surface beside the secrets.

#### Shape A2: a warden parent, the program its child
- **Form:** after the seal, the image forks. The parent, the warden, holds the
  bus connection, parses D-Bus and holds no secret. The child is the program;
  it holds the inhibitor descriptor, the only copy, and a socket link to the
  warden, and sets `PR_SET_PDEATHSIG` to `SIGKILL`. The warden forwards a
  notice and kills the child through its pidfd if no acknowledgement arrives
  by the deadline.
- **Costs:** a second process per sealed image, four new rows, the warden's
  exit propagating the child's status.
- **Forbids:** a parser of host input in the secret-holding process; a kill
  when no transition is pending; and, by the descriptor's placement, logind
  proceeding while the program lives: the lock is released only by the
  program's close or the program's death (P6, P7), the warden's death
  included.

#### Shape A3: a helper the host ships
- **Form:** run `systemd-inhibit`, `busctl` or `gdbus` and read its output.
- **Costs:** a C program and its library below the type checker, against the
  arc's direction (`docs/arcs/lowering-and-emit-arc.md:752-756`);
  `systemd-inhibit` holds a lock around a command and forwards no signal
  (FD-257 §1), so the close would need a second helper.
- **Forbids:** checking the hold in chirality at all.

### Axis 2: what happens when the close overruns the deadline

#### Shape B1: the program is ended before the host proceeds
- **Form:** at the deadline the warden sends `SIGKILL` through the pidfd; the
  child's exit frees its pages, the kernel zeroes the secretmem page on free
  (LXSECRETMEMC:155-158), and only then does the descriptor close and logind
  proceed (P6).
- **Costs:** the program's peers see a dropped channel, which their ladders
  answer.
- **Forbids:** a frozen program holding live state through the sleep.

#### Shape B2: the program is left to be frozen
- **Form:** logind's timer passes and the freezer stops the program wherever
  it is.
- **Costs:** every secret live at that instant sits in powered RAM for the
  whole sleep, the secretmem page included.
- **Forbids:** nothing; it is the failure the row exists to close.

#### Shape B3: the close is proved to fit
- **Form:** a static cost bound over the close and over every stretch between
  two observations of the port.
- **Costs:** a cost certificate the tree has no checker for; the observation
  bound over arbitrary program code is the hard half.
- **Forbids:** an overrun, where it can be proved; it still needs B1 for a
  program stopped by another party.

### Axis 3: how the released state keeps secrets out

#### Shape C1: a rule in `E336`'s walk
- **Form:** V6, at every step where a value of the released porttype is live,
  no member of L is live; and the acknowledging crossing joins V4's list of
  syscalls no secret may be live across, under every future convention.
- **Costs:** one clause in a walk that already tracks every vreg's label.
- **Forbids:** a secret born, received or kept while the transition is not
  held.

#### Shape C2: the hold threaded through every secret acquisition
- **Form:** each custody crossing that returns a secret takes the `Power`
  hold and returns it.
- **Costs:** every custody signature changes; a secret computed from public
  inputs needs no crossing and escapes it.
- **Forbids:** less than C1, at more cost.

## 5. The call

- **Chosen: A2, B1, C1.** A2 because it is the only shape where the lock's
  release is ordered after the program's death by construction (P7), with
  the parser of host input outside the process that holds secrets
  (`PRINCIPLES.md` §6's cut of unneeded privilege, CWE-250 as `LE58` step 0c
  applies it); `timeout(1)` is its published precedent. B1 because a dead
  process is the safe state `:821` asks for, and B3 still needs it. C1
  because the walk already sees every labelled vreg and the rule constrains
  exactly the released interval.

### 5a. The port, specified

A new registry `lib/ports/power.port`. Three porttypes for three protocol
states, `docs/banks/port.md:259-267`'s form:

```
(porttype Power)        ; held: a transition waits for this program
(porttype PowerNotice)  ; a transition is waiting; ack or be ended at kill-at
(porttype PowerDown)    ; acknowledged; no member of L live while this is (V6)

(data PowerKind () (pk-sleep) (pk-end))
(data PowerTakeR ()
  (pt-r (1 p Power))
  (pt-none))                                   ; taken already
(data PowerEvR ()
  (pw-none        (1 p Power))                 ; nothing pending
  (pw-notice      (kind PowerKind) (kill-at I64) (1 n PowerNotice))
  (pw-unannounced (slept-ms I64) (1 p Power))  ; a sleep no notice preceded
  (pw-lost        (kill-at I64) (1 n PowerNotice)))  ; host side gone: close as for a notice
(data PowerUpR ()
  (pw-up   (slept-ms I64) (1 p Power))         ; held again; the sleep's length
  (pw-gone))                                   ; the host side ended: exit

(extern power-take  (=> Unit PowerTakeR))
(extern power-recv  (=> (1 p Power) PowerEvR))
(extern power-ack   (=> (1 n PowerNotice) PowerDown))
(extern power-await (=> (1 d PowerDown) PowerUpR))
```

- `kill-at` is monotonic milliseconds, the clock `time-mono` reads, so the
  program bounds its own close against it.
- `power-recv` never blocks; the program polls the `Power` word beside its
  other ports. `pw-unannounced` is the alarm the port carries
  (`docs/definitions/error-and-alarm.md:17-23`); the program's loop cases on
  it by totality, and which counter effect answers it is the ladder's
  (`alarm-response/AR11`, `AR15`).
- `power-ack` zeroes the seal's secretmem page, closes the inhibitor, then
  reports the acknowledgement, in that order (§5c, step c4).
- Carrier: `Power` is the link descriptor's word under `E123`'s carrier. The
  inhibitor descriptor sits in one runtime cell the entry writes and only
  `power-ack` and `power-await` touch, so no program code can close or pass
  it. On a chirality OS the carrier is the OS's handle and the cell does not
  exist.
- **V6** joins `E336`'s walk: at a step where a vreg of type `PowerDown` is
  live, a live member of L is refused, `rf-powerdown`, naming the def and the
  labelled value. `power-ack`'s and `power-await`'s syscalls join V4's list
  beside `fork`, `vfork`, `clone` and `clone3`. Today V3 already refuses every
  secret live across a hand crossing; V4's entry keeps that true once
  `LE56`'s typed blocks give syscalls a `kept` set.
- A program that never calls `power-take` is ended at once by any notice, the
  warden having nothing to wait for.

### 5b. The Linux side

**Entry, seal step 5, after `LE58`'s step 4:**

| step | act | failure: exit cause |
|---|---|---|
| 5a | `socketpair` for the link (`E126`) | `seal-power-link` |
| 5b | `fork`. The child is the program: `prctl(PR_SET_PDEATHSIG, SIGKILL)` through a fixed-argument row, then `getppid` against the warden's pid recorded before the fork, then a blocking read of the link for the hold. The parent is the warden | `seal-power-orphan` (child) |
| 5c | warden: `pidfd_open` on the child; dial the system bus through `E408`'s checked dial, the declared uid the bus listener's, measured at SPEC from the initial namespace (P5) | `seal-power-bus` |
| 5d | `AUTH EXTERNAL` with no initial response, `NEGOTIATE_UNIX_FD`, `BEGIN`, `Hello` (P3) | `seal-power-bus` |
| 5e | `GetNameOwner(org.freedesktop.login1)`: the unique name kept as the only sender whose signals count. `NameHasNoOwner` or `ServiceUnknown` means the host offers no negotiation (§5e, question 9) | `seal-power-none` |
| 5f | `Properties.Get(Manager, InhibitDelayMaxUSec)` to D; refuse when D/2 is below F, the floor the SPEC fixes from P6 measured on a sealed image at working size | `seal-power-window` |
| 5g | `AddMatch` for `PrepareForSleep` and `PrepareForShutdown` with `sender='org.freedesktop.login1'`, and for `NameOwnerChanged` with `arg0='org.freedesktop.login1'`, before the lock, so no signal falls between | `seal-power-bus` |
| 5h | `Inhibit("sleep:shutdown", who, why, "delay")`: reply signature `h`, `UNIX_FDS` 1, one descriptor (P3) | `seal-power-hold` |
| 5i | `sock-send-fd` the descriptor to the child with a `held` frame; `E199` closes the warden's copy, so the child holds the only one | `seal-power-hold` |

On any warden failure it kills the child through the pidfd before exiting, so
no program code has run. The child's first program instruction runs after
5i. The image's pid stays the warden's: it reaps the child with `wait4` and
exits with the child's status, so the starting party and the launcher (`LE58`
PG8) see one program.

**Warden loop.** One `poll` over the bus socket, the link, and the child's
pidfd, timeout at most 1000 ms monotonic.

- *Notice.* A `PrepareForSleep(true)` or `PrepareForShutdown(true)` whose
  `SENDER` is the kept unique name: re-read D (the property is annotated
  `const`, SDLOGIN1DBUS:221-222, so no change signal reports a reload of
  logind's configuration; P4 puts the read at 0.06 ms), set
  `kill-at = now + D/2`, send `notice(kind, kill-at)`. Half the window is the
  margin for bus delivery, which logind's own timer starts before (FD-257 §2,
  SDLOGINDDBUSC:2160 then :2111): delivery may lag by up to D/2, 2.5 s at the
  default, against a measured 0.062 ms worst round trip (P4), and kill to
  release costs 0.31 ms (P6). If the child never took the port, kill at once.
- *Acknowledgement.* On the child's `acked` frame, cancel the kill and wait
  for `PrepareForSleep(false)` or `PrepareForShutdown(false)` from the kept
  name; then take a new lock (5h), send `up(slept-ms)` with the descriptor.
  A lock refused then sends `gone`.
- *Deadline.* At `kill-at` with no acknowledgement: `pidfd_send_signal(SIGKILL)`
  through a fixed-argument row, wait for the pidfd, exit `power-overrun`.
- *Lost.* Bus hangup, a decode refusal, or `NameOwnerChanged` for login1:
  send `lost(kill-at = now + D/2)`. After the child acknowledges, redial and
  re-take (5c to 5h); success sends `up`, failure sends `gone`.
- *Child exit.* Reap and exit with its status.
- *Unannounced sleep.* On every wake, read `CLOCK_MONOTONIC` then
  `CLOCK_BOOTTIME`; the difference grows only by time suspended
  (LXTIMERFD:111-116). A growth above the read jitter J (1 ms) with no
  acknowledged notice since the last read sends `unannounced(slept-ms)`.
  The wake after a resume comes within the 1000 ms timeout, which monotonic
  time does not count while suspended.

The link carries 16-byte frames, a tag byte, seven zero bytes and one
little-endian word, fixed in length so the child's decoder judges every byte
(`docs/banks/attack-position.md:326-354`'s construction). Warden to child:
`held`, `notice-sleep`, `notice-end`, `unannounced`, `up`, `lost`, `gone`.
Child to warden: `taken`, `acked`.

**The D-Bus subset.** The warden's codec builds the seven calls of 5d to 5h
and decodes method returns, errors and the three signals; it is private to
the warden module and decodes no other shape. Every other message is checked
well-formed and skipped, as the specification requires (DBUSSPEC:2460-2461).
§5f holds each parser class.

### 5c. The secure close, step by step

The program's close after `pw-notice` or `pw-lost`. Each step's failure
lands a declared safe state, so no instant of the close is partial in a way
that leaves a secret reachable.

| step | act | if it fails or runs out of time | safe state |
|---|---|---|---|
| c0 | stop admitting input on every port | n/a | as before the notice |
| c1 | per port whose state holds a key: one non-blocking protocol close, bounded by `kill-at` | the send fails or would block | the port closed without the frame; the peer sees a dropped channel (its ladder) |
| c2 | the key's last use ends its liveness; the descriptor closes | `close` releases the descriptor whatever it returns | port closed, key dead; V5 zeroes its registers at the next leak step |
| c3 | admitted `mem` content wiped, only under `(admit memory)` | owed by `E82`'s clear (`docs/arcs/parts/memory-discipline-M4.md:730`) | the admission's named content (`LE58.md:761`) |
| c4 | `power-ack`: V3 and V5 hold no secret in any register at the call; the routine zeroes the secretmem page, closes the inhibitor, then sends `acked` | the frame's send fails | the lock is already released and L is empty; the warden's kill at `kill-at` ends a process that holds nothing |
| any | `kill-at` passes before c4 | the warden's `SIGKILL` | the process dead: pages freed, the secretmem page zeroed on free (LXSECRETMEMC:155-158), the lock released after the mm teardown (P6) |
| any | the warden dies | `PR_SET_PDEATHSIG` | the same, ordered by the descriptor living in the child alone (P7) |

Ports with no secret state may stay open across a sleep: closing them hides
nothing. A `pk-end` notice is a close before the program exits.

After c4 the program waits in `power-await` with no member of L live (V6)
and every dirty register zeroed (V5). The pt_regs a freeze writes is the one
that call's syscall entry wrote, so it holds no secret bit. The one remainder
is the overrun kill: `SIGKILL` interrupts the program wherever it is, and
the register file saved at that interrupt stays in the freed kernel stack
until the page is reused. That is `LE58`'s interrupt row (`:763`), a rung-1
limit with `O14` its rung-2 answer, now reached only by a program that
overran.

### 5d. Every power path, disposed

Who can start each path is FD-257's; the rung-1 trust is
`docs/definitions/trust-boundary.md:123-130`; the physical read is
`docs/definitions/secure-datum-model.md:51-52` and
`docs/definitions/bug-classes.md:477`.

| path | started by | exposure | disposition |
|---|---|---|---|
| a sleep, hibernation, power-off, reboot, kexec or soft-reboot logind mediates: lid, keys, a desktop, `systemctl` without `--force` | any active local session (FD-225) | none after c4; on overrun, §5c's remainder | closed by the seam |
| hibernation by any path that skips logind: `/sys/power/state` `disk`, `/sys/power/disk`, `/dev/snapshot` | root, `CAP_SYS_ADMIN` | the image on disk in plaintext (FD-223) | refused by `E360`'s host readouts under `:803` (b); under `(admit hibernation)` the window that admission names |
| suspend to RAM that skips logind: root writing `/sys/power/state`, `systemctl suspend --force` falling back to the target, the sleep service started by hand, a root ACPI script | root | for the sleep's length, in powered RAM and on no disk: the program's live registers in its saved register file and the secretmem page. The kernel's freezer tells no process (FD-257 §4) | detected at resume by the boottime gap, delivered as `pw-unannounced` with the slept length, answered by rotation (`AR11`): exposed keys are retired for later use; traffic already sealed under them stays exposed to whoever read the RAM. Reading that RAM needs root or a physical read, both rung-1 limits. A sleep shorter than the persistent clock's resolution on a host with no suspend-nonstop clocksource injects no sleep time (Linux v6.12 `kernel/time/timekeeping.c:1936-1947`, read, pin owed, residue R2), so it goes undetected; that bound is 1 s on a CMOS clock |
| power-off or reboot that skips logind: `reboot(2)`, `systemctl poweroff --force --force`, the kernel's emergency power-off | `CAP_SYS_BOOT` in the initial user namespace; in a child pid namespace the call ends only that namespace (LXKREBOOTC:723, :736-739) | the program ends with no close; peers see a dropped channel. Power-off: RAM keeps content for seconds (MFCOLDBOOT:15). Warm reboot: RAM survives into the next boot unless the firmware overwrites it on request, and P2 measured that request unset on shredtower | stated: a root act and a physical read at rung 1. Whether the canonical seal requires the overwrite request is §5e question 9 |
| power lost: battery, cord, the power button held | physical | as the line above, with no software involved | the physical limit at rung 1; no program mechanism exists |
| kexec that skips logind | root, `CAP_SYS_BOOT`; signed images only under lockdown | RAM carried into the new kernel | root's act at rung 1 |
| the program kept from closing: `SIGSTOP` from a same-uid party | same uid | none: `SIGKILL` reaches a stopped task, so the warden's kill lands | closed by B1 |
| both processes frozen through a cgroup the user owns, then a sleep requested | same uid, then any session | the frozen program's live state through the sleep; a frozen task dies only on a fatal signal someone sends (LXCGROUPV2:1041), and the warden is frozen too | stated: reading the RAM is the physical limit at rung 1; the same-uid act alone reads nothing |
| the system bus slower than D/2 | load on the bus | the kill lands after logind proceeds | stated with P4's idle figure; the SPEC measures delivery under a flooding client |
| logind's window lowered by root at run time | root | a deadline later than logind's | closed: D is re-read at every notice |
| a forged `PrepareForSleep(false)` from another bus client, making the program re-derive secrets while a real sleep waits | any bus client | secrets live through the real sleep | closed: login1's name is ownable by root alone under the bus policy, the match names the sender, the warden checks `SENDER` against the unique name kept at 5e, and an owner change is `lost` |

### 5e. Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Who speaks to logind, who holds the lock | RESOLVED: A2 | §4; the lock released only by the program's close or death (P7); `timeout(1)`'s shape (CUTIMEOUTC:600-617) |
| 2 | The overrun | RESOLVED: B1 | `:821`'s safe state; P6 orders the release after the teardown |
| 3 | The released state | RESOLVED: C1, V6 and the V4 entry | the walk already carries every label (`LE55.md:326-361`) |
| 4 | A helper the host ships | RESOLVED: refused | the arc's direction (`lowering-and-emit-arc.md:752-756`); FD-257 §1 |
| 5 | A host where login1 is present and the lock or the window fails | RESOLVED: the seal refuses, `seal-power-hold`, `seal-power-window` | `:803` (b) builds the negotiation in full where the host offers it; `LE58` PG6, a failing step never falls through |
| 6 | Which ports close for a sleep | RESOLVED: every port holding secret state; V6 forces the key's death, and with it the channel | `:803`'s purpose, a secure close; a port with no secret holds nothing to wipe |
| 7 | The margin | RESOLVED: half of D, D re-read at each notice | P4, P6; logind's timer starts at the send (FD-257 §2) |
| 8 | The response to an unannounced sleep | DEFERRED(`alarm-response/AR11`, `AR15`) | the port delivers the alarm; the rung is the ladder's |
| 9 | What the canonical seal requires of a host's power paths beyond `:803`: a login1 to mediate them, and a firmware memory-overwrite request set for a warm reboot | DEFERRED(`E360`, its owed revisit, `lowering-and-emit-LE58.md:1347`), the author's call | `:803`'s subject was hibernation; neither host requirement is in it, and each adds to the admission vocabulary, the cost `:803`'s own analysis named as uncovered by any ruling. Recommended by `:612`'s most hardened canonical and `:803`'s precedent: the seal refuses a host with no login1 owner (`seal-power-none`) or with the request unset, both admitted by one fourth atom, `(admit unannounced-power)`. Cost, measured: shredtower has login1 and the request unset (P2), so it would refuse; most Linux hosts leave the request unset. Until ruled, `LE98`'s element carries the refusal for no login1 (5e) and reads the request without refusing |
| 10 | An unsealed program holding a secret | DEFERRED(`lowering-and-emit/LE97`) | that row owns secret-holding programs outside the seal; whether it takes this port is its design's |
| 11 | The chirality OS side | RESOLVED: out of scope by the row; this design fixes the contract | `docs/goals/chirality-os.md:157-166`; its arc is unopened |

### 5f. Position sweep

**The warden's D-Bus decoder** against Shard 4 (`attack-position.md:326-354`,
`:560-569`), the parser of a message from the bus daemon.

| class | CWE | held by |
|---|---|---|
| input not validated before use; syntactically invalid input accepted | 20, 1286, 228 | construction: one total decoder from bytes to a message, each refusal an arm; a refusal is `lost` |
| fields inconsistent | 1288, 240 | construction: the header's body length, field-array length and `UNIX_FDS` checked against the bytes and the received descriptors before any read |
| validated before canonicalized | 180 | construction: no canonicalization; each value has one encoding, padding required zero |
| input selecting types (the signature) | 502, 1287 | construction: each accepted message has one fixed signature (`s`, `v` of `t`, `h`, `b`, `sss`); any other is skipped as unneeded, and no signature selects a constructor |
| uncontrolled recursion in a skipped variant | 674 | construction: the skipper walks a skipped header field's signature with depth at most the specification's own limit of 32 arrays and 32 structs, bounded again by the message ceiling |
| amplification, entity expansion | 409, 776 | construction: no compression, no references |
| read past the input | 125, 126, 805 | gate: every length tested against the bytes held before the read |
| a length field inconsistent with the data | 130 | construction: SN21's form (`:560-569`), each length tested against what remains, the total against the ceiling |
| offset overflow summing lengths | 190 | construction: a ceiling of 64 KiB, far under the specification's 2^27 (DBUSSPEC:1532-1533), tested before any sum |
| allocation sized by input | 789, 770 | construction: the receive buffer is fixed at the ceiling; a message above it is a refusal |
| byte order chosen by the input | 198 | construction: the flag byte selects one of two fixed readers, `l` or `B`, any other byte refused |
| trailing data, two readers | 349, 436 | construction: messages are framed by their own lengths on the stream; one decoder |
| authenticity not verified | 345, 347, 290 | construction: a signal counts only from the unique name 5e kept; replies matched by `REPLY_SERIAL` to a call the warden made |
| decode cost driven by the sender | 400 | construction: linear in a message bounded by the ceiling; the bus daemon is root's service at rung 1 |
| a descriptor attached to an unexpected message | 772, 775 | `E339`'s classes (`:472-479` with `:224-263`): one slot, extras closed; a descriptor on a message whose `UNIX_FDS` is not 1 is closed and the message refused |
| a malformed message crashing the warden | 617, 248 | construction: total decoder; and the warden's crash ends the program by `PR_SET_PDEATHSIG` (P7), a safe state |

**The new rows** against Shard 7 (`:224-263`).

| class | CWE | held by |
|---|---|---|
| a general `prctl` that could set dumpable back | 250 | fixed-argument row, `PR_SET_PDEATHSIG` and `SIGKILL` constants, no argument (`LE58` PG5 (c)'s rule) |
| a signal sender aimed at any process | 862 | `pidfd_send_signal` with `SIGKILL` constant on the child's pidfd alone; the pidfd from `pidfd_open` on a child not yet reaped, so the pid cannot be reused |
| a pid read after the process it named exited | 386 | the warden acts through the pidfd only; `getppid` is compared once, right after `PR_SET_PDEATHSIG` |
| an argument truncated at the crossing | 197, 681 | the boottime sibling fixes the clock id at 7; no argument |
| exit codes with two meanings | 393 | each `seal-power-*` cause and `power-overrun` takes its own code at SPEC, Shard 7's unique-code rule |
| a received descriptor inherited across exec | 403 | `MSG_CMSG_CLOEXEC` on the child's receive (`E339`) |

No class found here is missing from [[bug-classes]]: the forged-resume row
of §5d is CWE 290 and 345, both in Shard 4's table.

## 6. The mint packet

- **Elements:** one. The port, V6, the entry step and the warden constrain
  each other: the descriptor's placement in the child is what orders the
  release after the program's death, the deadline in the notice is what the
  close bounds itself by, and V6 is what makes the acknowledgement mean that
  no secret survives. Split, no part is complete alone.
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block).
- **Catalog row:**
  `| E<NN> | **A power transition reaches a sealed program as a crossing on a port it holds, the program closes and acknowledges, and the host waits or ends it before proceeding**: lib/ports/power.port gains Power, PowerNotice and PowerDown, one per protocol state, with PowerKind, PowerTakeR, PowerEvR and PowerUpR and four crossings, power-take, power-recv, power-ack and power-await; E336's walk gains V6, no member of L live while a PowerDown is, refused as rf-powerdown, and power-ack's and power-await's syscalls join V4's no-live-secret list; on Linux the seal's entry gains step 5: a socketpair, a fork whose child is the program under PR_SET_PDEATHSIG SIGKILL with its parent checked, and a warden parent that dials the system bus through E408's checked dial, authenticates with AUTH EXTERNAL, keeps login1's unique name, reads InhibitDelayMaxUSec, matches PrepareForSleep, PrepareForShutdown and login1's owner change, takes a delay inhibitor on sleep:shutdown and passes the descriptor, its only copy, to the program, refusing at entry with seal-power-link, -orphan, -bus, -none, -window and -hold; the warden forwards each notice with kill-at half the window ahead, re-takes the lock after an acknowledged transition, kills the program through its pidfd at kill-at as power-overrun, detects a suspend no notice preceded from the boottime gap, and exits with the program's status; power-ack zeroes the seal's secretmem page, closes the inhibitor and reports; four fixed-argument rows (prctl PR_SET_PDEATHSIG, getppid, pidfd_send_signal SIGKILL, clock_gettime CLOCK_BOOTTIME) classified into E360's seal-preserving lists | law | systemd-logind's delay inhibitor and PrepareForSleep, InhibitDelayMaxSec (SDINHIBITMD, SDLOGIN1DBUS, SDLOGINDCONF5, SDLOGINDDBUSC, FD-257); the D-Bus specification 1.16.2 (DBUSSPEC); coreutils timeout(1)'s monitor parent (CUTIMEOUTC); Linux secretmem's zeroing free (LXSECRETMEMC), CLOCK_BOOTTIME (LXTIMERFD), reboot(2)'s namespace rule (LXKREBOOTC), the cgroup v2 freezer (LXCGROUPV2) | IMPL | records/author-calls.md:803 (b): the seal refuses a hibernating host and a power transition is negotiated through a pluggable seam; E360 holds the refusal and nothing announces a transition to a sealed program, so a lid closed under any session suspends it with its secrets in powered RAM; :821's reset-to-safe direction on every close step | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | The host power seam: lib/ports/power.port (three porttypes, four sums, four crossings); V6 and the V4 entry in E336's placement walk; seal step 5 in the seal-entry wrapper of compile-emit.chiral; the warden and its private D-Bus codec in lib/runtime/power-warden.chiral; nb-power-* routines and four fixed-argument rows in sys.chiral and target-linux.manifest; E360's seal-preserving lists; gate tools/test/power-seam.sh over a private bus with a fake login1 | SH |`
- **Size:** about 1,300 lines over nine files, plus the gate. `power.port`
  60; the warden and codec 650, from P3's wire subset at 120 lines of Python
  scaled by the tree's density for a byte codec (`E339`'s receive routine
  and decoder as the reference); `sys.chiral` 200 for the four rows and the
  four routines; the manifest 6; the seal-entry wrapper 80; V6 and the V4
  entry 50; the seal-preserving lists 10; the gate and its fixtures 250.
  The SPEC re-sizes against the live files.
- **Gate (for the SPEC):** a private `dbus-daemon` with a fake login1 the
  gate owns. Rows: notice, close, acknowledgement before `kill-at`; an
  acknowledgement withheld, the program dead and the lock released before
  the fake's own timer; the warden killed, the program dead before the
  release (P7's order); a `PrepareForSleep(false)` from a second client
  ignored; resume re-holds and `pw-up` carries the length; the owner change
  is `lost`; V6's refusal on a fixture deriving a secret after `power-ack`;
  each `seal-power-*` cause on its fault. Each row with a run mutant. The
  boottime detector runs on recorded readings, and its kernel claim in a
  guest whose kernel suspends to idle under the gate's control on shredtower,
  measured at SPEC.
- **Blocking condition:** `E360` built (the seal entry this extends), `E336`
  built (the walk V6 joins), `E408` built (the checked dial).
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/alarm-response-arc]],
  [[goals/chirality-os]], [[banks/register-placement]], [[banks/port]],
  [[banks/attack-position]], `docs/arcs/parts/lowering-and-emit-LE58.md`.

## Residue

- **R1, roster.** None opened. `E360`'s revisit against `:803`, owed at
  `lowering-and-emit-LE58.md:1347`, now also carries §5e question 9 and the
  classification of step 5's rows; `alarm-response/AR4`'s supervisor rewrite
  holds the `Power` word in its poll set when a sealed resident runs under it.
- **R2, research owed.** One `FD` row pinning Linux v6.12
  `kernel/time/timekeeping.c` (`:1936-1947`, the sleep-time injection) and
  `kernel/time/tick-common.c` (`:523-534`, `tick_freeze` suspending
  timekeeping on suspend to idle), and the x86 persistent clock's resolution;
  read for this design, sources in the probe archive, unpinned. FD-257 §7's
  open question, whether an unprivileged or physical path reaches a
  transition logind does not mediate on a stock host, stays open and bears on
  question 9.
- **R3, bank.** [[banks/register-placement]] row 55 widened from swap and
  hibernation to every power transition, citing this design.
- **R4, research owed for the OS side.** macOS `IOAllowPowerChange` and
  Windows `WM_POWERBROADCAST`, pinned, before the chirality OS arc designs
  its half.
- **R5, author call.** §5e question 9, for `records/author-calls.md` when
  `E360`'s revisit runs or sooner.

**Next step.** `pipeline-audit` at DESIGN level on this artifact.

⚑ *2026-11-23, orchestrating session: §5e question 9 is settled by the standing rulings, not opened as an author call. `records/author-calls.md:605` and `:612` make the canonical profile the most hardened with other handling a profile's choice, and `:803` applied exactly that shape to hibernation (refuse, one named admission). So the canonical seal also refuses a host with no `login1` or with the firmware memory-overwrite-on-reset flag unset, and `(admit unannounced-power)` is the one named admission covering both; the measured cost (most Linux hosts, shredtower among them, leave the flag unset and refuse without the admission) is stated, as `:803`'s was. Carried into `E360`'s owed revisit against `:803`.*
