---
row: shrednet/SN3
arc: shrednet
title: "`sock-recv-fd` lowers: one `recvmsg` with a one-fd `SCM_RIGHTS` control slot and `MSG_CMSG_CLOEXEC`, a five-arm `RecvFdR` that returns the `Sock` on every arm and closes every descriptor it refuses, with its manifest and `crossing-wraps` rows"
kind: port
origin: new
req: 1
status: draft
updated: 2026-11-18
---

# shrednet/SN3: `sock-recv-fd` lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was written by hand from the bundle `python3 tools/pack/pack.py
shrednet/SN3` prints. `--start` was not run, because it moves the roster row's
state cell in `docs/arcs/shrednet-arc.md` and this run does not edit the arc.
The row still reads `open`; the `open -> designed` flip is owed by the
orchestrator.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:171`): a program receives an open
  descriptor over a connected unix stream socket as a linear `Fd`, through a new
  extern `sock-recv-fd` on `lib/ports/sock.port` lowered by a TAL body over
  `recvmsg(2)`. A message whose control is truncated or carries more than one
  descriptor is refused with every received descriptor closed. It is the mirror
  of `E199`'s `sock-send-fd`.
- **Serves:** requirement 1, *"One connection. Two independently started
  programs exchange a typed value through a connection on one machine"*
  (`docs/arcs/shrednet-arc.md:138-141`). `SN5`'s two-process gate hands a pool's
  memfd across by fd and names this row (`:173`), and `SN7`'s local bus over a
  `(Pool n)` needs the receiving end to hold the pool's descriptor (`:175`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-18 at `b999cb04` unless a line dates
itself otherwise.

**Banks.** [[banks/port]] Shard 8 holds `Sock` and `LSock` as one wire in two
protocol states (`lib/ports/sock.port:3-4`, `:16-17`). [[banks/capability]]
carries the fd-passing crossing as a shard of capability, the cross-node half
of moving authority (`docs/banks/capability.md:216`, cited by
`docs/arcs/parts/native-window-W5.md:36-38`). [[banks/wire]] lists the wire as
almost wholly unbuilt (`docs/banks/wire.md:96`). [[banks/attack-position]]
Shard 7 is the position this row's primitive occupies, swept 2026-11-08
(`docs/banks/attack-position.md:224-243`); its table is answered after §5.

| what exists | where | rung |
|---|---|---|
| the receive-side cap types: `Sock` and the linear `Fd` | `lib/ports/sock.port:16`, `lib/ports/fd.port:16` | IMPLEMENTED (E123 carrier) |
| the send half's face and sum: `SendFdR`, `sfd-err (errno I64) (1 s Sock) (1 f Fd)` returning both caps on error | `lib/ports/sock.port:47-52`, `:68` | IMPLEMENTED |
| the send half's floor body, `nb-sys-send-fd-t`: msghdr, iovec and a `CMSG_SPACE(4)` = 24-byte control cell built at the ABI offsets, one `ti-sys 46`, flags 0 | `lib/lowering/tal/sys.chiral:396-452` | BUILT, permitted at `lib/lowering/tal/target-linux.manifest:40` |
| the send half's wrapper and row: `E199`, SPEC in audit, unbuilt | `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:142-173` | design |
| the one-read receive wrapper this row mirrors, `nb-sock-recv-t`: fresh n-byte cell, one `read`, a nested three-way `ti-tcase`, `ti-cona` per arm | `lib/lowering/tal/sys.chiral:993-1020`; row `crossing-wraps.chiral:47`; manifest `target-linux.manifest:48` | BUILT (E125) |
| the fused-wrapper rule: a body calling single-syscall helpers by `ti-call` issues no `ti-sys` and owes no E76 row, since one name maps to one number | `lib/lowering/tal/sys.chiral` comment above `nb-sock-connect-t`; a `ti-bptr`'d pointer handed to a helper at `:1096` | BUILT (E127) |
| the out-cell readers: `nb-unpack32` (boxed cell, offset) and `nb-get-u64` | `lib/lowering/tal/bytes.chiral:225`, `:483`; used at `sys.chiral:927` | BUILT |
| `recvmsg` = 47, `MSG_CMSG_CLOEXEC` = 1073741824, the msghdr and cmsghdr layouts | `docs/examples/refs/ref-fdpass.md:14`, `:24`, `:26-40`; `.planning/sources/LXSYSTBL64.txt:59` | reference, generated |
| the raw-integer floor a gate can observe a descriptor through: `read`, `fcntl`, and `fd-cloexec?` over `F_GETFD` | `lib/ports/fd.port:34`, `:36`; `lib/protocol/term.chiral:180-192`; rows `crossing-wraps.chiral:28`, `:54` | BUILT |
| the custody precedent for an error arm: a handle returned, never consumed | `sfd-err` at `lib/ports/sock.port:52`; `sys-face/SF5`'s `acc-err` (`docs/arcs/parts/sys-face-SF5.md:309`); PRB-228 against E125's arms (`records/lenses/problems.md:2981-2994`) | ruled in designs |
| receiving a descriptor | `grep -rn 'recvmsg\|recv-fd\|SCM_RIGHTS' lib/ prog/` hits only the send body's comment at `sys.chiral:397` | none |
| ownership: the arc owns the receive crossing, and `sys-face` adds no row for it | `docs/arcs/shrednet-arc.md:110-118`; `docs/arcs/sys-face-arc.md:262-265`; the fd-passing call at `records/author-calls.md:81`, `ruled` | settled |

### What the kernel does, measured

The design's branches rest on these readings, so they were measured on this
sandbox's kernel (6.12.109) with CPython's `socket.recvmsg`, the same syscall
and control layout, over an `AF_UNIX` `SOCK_STREAM` `socketpair`. Probe sources
are outside the repo; the measurement is the output.

| # | probe | result |
|---|---|---|
| K1 | two fds sent in one `sendmsg`, received into a 24-byte control buffer | **both installed, `MSG_CTRUNC` clear**, `cmsg_len` 24. `CMSG_SPACE(4)` and `CMSG_SPACE(8)` are both 24, so the one-fd buffer does not by itself refuse a second fd |
| K2 | three fds into 24 bytes | two installed, `MSG_CTRUNC` set; the descriptor table grew by exactly two, so the kernel discards the third |
| K3 | one fd into a 16-byte or a 0-byte control buffer | none installed, `MSG_CTRUNC` set |
| K4 | a zero-length `sendmsg` carrying `SCM_RIGHTS` | returns 0 and queues nothing: the peer reads `EAGAIN`, then EOF with no control |
| K5 | plain bytes `AAAA`, then `BBBB` with an fd, one `recvmsg(100)` | `AAAABBBB` with the fd: bytes before an fd-carrying send merge into the read that carries it |
| K6 | `BBBB` with an fd, then plain `CCCC` | the first read stops at `BBBB` with the fd; `CCCC` follows bare. Two fd-carrying sends are never merged |
| K7 | an 8-byte fd-carrying send read 3 bytes at a time | the fd rides the first 3 bytes; the remaining 5 arrive with no control |
| K8 | `MSG_CMSG_CLOEXEC` passed, then not passed | `FD_CLOEXEC` reads 1, then 0 |
| K9 | `msg_flags` on every return | carries `0x40000000`: the kernel echoes `MSG_CMSG_CLOEXEC` into `msg_flags`, so only bit 8 (`MSG_CTRUNC`) may be tested |
| K10 | peer closed, no data | returns 0, no control |
| K11 | data sent to the peer, the peer closes without reading, then `recvmsg` | `ECONNRESET`, errno 104, with no signal |
| K12 | the sender's own descriptor after a successful `sendmsg` | **still open** (`fstat` succeeds) |
| K13 | the number a received fd takes | the lowest free slot |

**Two of these land on `E199`, not on this row.** K12: `SCM_RIGHTS` installs a
second reference in the receiver and leaves the sender's descriptor open, so the
custody comment at `lib/ports/sock.port:47-49` (*"the Fd is consumed on success
(the kernel moved it to the peer)"*) and `lib/ports/fd.port:18-21` are wrong
about the descriptor, and `E199`'s SPEC body (`:149-163`) consumes the `Fd` on
`sfd-ok` without closing it: one leaked descriptor per successful send.
libwayland closes the sent fds after each successful `sendmsg` for this reason
(`src/connection.c:501`, `close_fds`), which `E199`'s SPEC cites at `:79-88` as
a reading that the descriptors moved. K4: an empty payload makes `sendmsg`
return 0 with nothing sent, and `E199`'s `r >= 0` arm reports `sfd-ok`. Both are
named for `E199`'s audit, which is running; this run edits neither file.

### Prior art

`records/findings.md` holds no row on `recvmsg`, `SCM_RIGHTS`, `MSG_CTRUNC` or
`MSG_CMSG_CLOEXEC` (`grep -n`, 2026-11-18); FD-185 is the Shard 7 sweep and
names none of them. One published system was read in this run, unpinned:
libwayland, fetched 2026-11-18 from `gitlab.freedesktop.org/wayland/wayland`
`main`, `src/connection.c` (sha256 `a6f8bf44…f622`) and `src/wayland-os.c`
(sha256 `e4110099…bf6`).

- `wl_os_recvmsg_cloexec` passes `MSG_CMSG_CLOEXEC` on every receive
  (`wayland-os.c:221-224`), with a fallback that sets the flag after the fact
  where the flag is broken.
- `wl_connection_read` sizes its control buffer for 28 fds
  (`connection.c:66-67`, `:522`) and moves every received fd into a ring
  separate from the bytes (`decode_cmsg`, `:414-444`); the protocol's message
  signature later says how many fds each message consumes. When the ring has no
  room it closes the fds and fails `EOVERFLOW`.
- It skips a control of another level or type (`:422-424`) and never reads
  `MSG_CTRUNC`.

Owed research, one `FD` row: pin `recvmsg(2)`, `cmsg(3)`, `unix(7)`, the kernel
paths behind K1 to K4, K6, K11 and K13 (`net/core/scm.c`'s descriptor detach,
`net/unix/af_unix.c`'s stream send and read), and the two libwayland files
above, so §5 and the gate stand on pinned text. They rest on this run's
measurement until then.

## 3. The delta

Every piece the send half has, the receive half lacks. Concretely:

1. **No face.** `lib/ports/sock.port` declares no receive-fd extern and no
   result sum for one (`:22-74`).
2. **No body.** No `recvmsg` crossing exists, no TAL builds a receive msghdr,
   and nothing decodes a received control.
3. **No permit.** `target-linux.manifest` carries no row for syscall 47
   (`:20-72`).
4. **No route.** `crossing-wraps.chiral` carries no row for it (`:22-67`).
5. **No gate.** Nothing observes a received descriptor; `E199`'s own gate states
   that bound (`E199` SPEC `:259-261`).

The roster row's sketch needs three corrections that §2 measured:

- **`rfd-err` returns the `Sock`.** The row writes `rfd-err` (message). PRB-228
  is that shape's defect in E125, and `sfd-err` and SF5's `acc-err` are the
  ruled precedent.
- **A refusal reads the descriptor count, not only `MSG_CTRUNC`.** K1: a second
  fd arrives untruncated in the one-fd buffer.
- **Bytes with no fd is a fourth outcome.** K5 to K7: on a stream the fd rides
  whichever read touches its first byte, so the rest of an fd-carrying message
  arrives bare and is not an error.

**Verdict:** a real delta, one element wide.

## 4. The shapes

Two axes are open: what the result sum holds, and how the body bounds the
descriptors it may have to close.

### Shape A: one fd per receive, five arms

- **Form.** `(extern sock-recv-fd (=> (1 s Sock) (refine I64 (> 0)) RecvFdR))`
  and

  ```
  (data RecvFdR ()
    (rfd-r       (bs Bytes) (1 f Fd) (1 s Sock))   ; data and exactly one fd
    (rfd-bare    (bs Bytes) (1 s Sock))            ; data, no fd
    (rfd-closed  (1 s Sock))                       ; EOF, no fd
    (rfd-refused (bs Bytes) (1 s Sock))            ; a control outside the contract; every fd it carried closed
    (rfd-err     (errno I64) (1 s Sock)))          ; recvmsg failed; errno positive
  ```

  A floor helper `nb-sys-recvmsg (fd, msghdr-ptr, flags) -> r` issues the one
  `ti-sys 47` and owns the manifest row. The wrapper `nb-sock-recv-fd` builds a
  fresh n-byte data cell, a 16-byte iovec, a 24-byte control cell and a 56-byte
  msghdr with every field written, takes each cell's `ti-bptr`, calls the helper
  with `MSG_CMSG_CLOEXEC`, then decodes:

  | condition after `r = recvmsg` | arm | closes |
  |---|---|---|
  | `r < 0` | `rfd-err (0 - r)` | nothing (the kernel installs none on failure) |
  | `MSG_CTRUNC` set, or `msg_controllen > 0` with level or type other than `SOL_SOCKET`/`SCM_RIGHTS`, or k = (`cmsg_len` - 16) / 4 not 0 or 1 | `rfd-refused` | each of the k installed fds, k ≤ 2 |
  | `r = 0`, k = 1 | `rfd-refused` | the one fd |
  | `r = 0`, k = 0 | `rfd-closed` | |
  | `r > 0`, k = 0 | `rfd-bare` (the data truncated to r) | |
  | `r > 0`, k = 1 | `rfd-r` (the data truncated to r, the fd as `Fd`) | |

  The `MSG_CTRUNC` test is a bit test (K9). The wrapper issues no `ti-sys`; its
  closes are `ti-call`s to `nb-sys-close`, the E127 rule.
- **Costs.** One sum on `sock.port`, two TAL functions (the helper about 4
  lines, the wrapper about 80, `nb-sock-recv-t`'s two levels grown to four), one
  manifest row, one table row. Every caller cases five arms.
- **Forbids.** A message carrying two or more fds is unreceivable through this
  crossing: it is refused and its fds closed. A protocol that hands several
  descriptors at once sends several messages. The bound on what the body closes
  is the buffer: at most two fds are installed (K1, K2) and the kernel discards
  the rest, so the close path is two straight-line calls and holds no loop.

### Shape B: a descriptor queue apart from the bytes

- **Form.** libwayland's (§2 prior art): the receive returns the bytes and every
  fd the read carried, `(rfd-r (bs Bytes) (fds FdSeq) (1 s Sock))`, with a large
  control buffer, and the caller's protocol decides which message owns which fd.
- **Costs.** A linear sequence of `Fd`s, which the tree lacks: `List`'s fields
  are unrestricted, and a field of linear type is refused at ω
  (`jg-linear-field-decl`, the E242 row of the status ledger). That container is
  its own element. The close path becomes a loop over up to 253 fds
  (`SCM_MAX_FD`, owed to the research row). Every caller discharges a sequence.
- **Forbids.** Nothing at the crossing. The more-fds-than-expected class moves
  into every caller.

### Shape C: the raw count, no sum

- **Form.** A `crossing-wraps` row straight onto the floor helper.
- **Forbids the element.** `native-window/W5` closed it for the send half by
  erase's Unit arm (`docs/arcs/parts/native-window-W5.md:232-250`): the declared
  result is a boxed sum and the raw integer returns neither cap.

### Shape D: Shape A with a 1028-byte control buffer

- **Form.** `CMSG_SPACE(4 * 253)`, so `MSG_CTRUNC` never fires for one
  `sendmsg`'s rights and k is exact up to 253.
- **Costs.** The refusal closes up to 253 fds, so the body carries a recursive
  close helper. The k = 2 case Shape A already refuses by count; a larger buffer
  only lets more descriptors into the table before they are closed.
- **Forbids.** Nothing Shape A allows.

The tree does not settle the sum: no receive sum exists, and `RecvR`'s three
arms (`lib/ports/sock.port:22-25`) drop the handle on error, the shape PRB-228
convicts. So this row is not `direct`; it takes a SPEC.

## 5. The call

- **Chosen: Shape A, with the 24-byte buffer.** One fd per receive is what both
  consumers carry: `SN5` hands one pool memfd per message and `SN4` maps one
  `Fd` (`docs/arcs/shrednet-arc.md:172-173`). It is the mirror of `E199`, which
  sends exactly one (`sys.chiral:396-452`), and of `cmsg(3)`'s one-fd idiom
  (`docs/examples/E30-fd-passing.md:52-53`). Shape B buys generality no consumer
  asks for at the price of a linear container the tree does not have; Shape D
  pays a loop to admit descriptors Shape A refuses anyway.

- **The gate.** Native, on `E199`'s SPEC form (`:198-217`): fixtures built by
  the compiler under test, run by a judge declaring no `extern`. Each fixture
  checks the slot it predicts is free before the receive (`fcntl k F_GETFD 0` is
  -9), since a received fd takes the lowest free slot (K13), and observes the
  received descriptor through the raw floor (`lib/ports/fd.port:34-36`) with no
  new extern:
  - **ok.** `socketpair`, `pool-create`, 16 bytes `pool-write`n into the pool,
    `sock-send-fd` of the pool's `Fd` with a payload, `sock-recv-fd` on the other
    half: `rfd-r` with the payload byte-equal, `read k 16` at the predicted slot
    returning the pool's 16 bytes (the same open file), and `fd-cloexec? k` = 1.
  - **bare.** An 8-byte fd-carrying send read as 3 then 5 (K7): `rfd-r` then
    `rfd-bare`.
  - **closed.** Peer closed: `rfd-closed`.
  - **err.** Data sent to the peer, the peer closed unread, then receive (K11):
    `rfd-err 104`, the `Sock` discharged by `sock-close`.
  - **refused, two and three.** The sender built by a mutant compiler whose
    `nb-sys-send-fd-t` writes the fd twice (`cmsg_len` 24) or three times into a
    32-byte control (`cmsg_len` 28). Both read `rfd-refused`, and `fcntl` on each
    predicted slot reads -9: every installed fd closed (K1, K2).
  - **Mutants.** The `MSG_CMSG_CLOEXEC` constant zeroed (ok's cloexec row red);
    the count test dropped (refused-two red, and its slot open); the closes
    dropped (both refused rows' slot checks red); `msg_flags` compared whole
    against 0 (every arm but err reads `rfd-refused`, K9). The SPEC pins the red
    sets and the slot numbers.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the sum holds | RESOLVED: Shape A's five arms | K5 to K7 make bare data a legitimate stream state; Shape B needs a linear container the tree lacks (E242's field rule) |
| 2 | Does every error arm return the `Sock` | RESOLVED: yes, `rfd-err` and `rfd-refused` | `sfd-err` (`lib/ports/sock.port:52`), SF5 question 4 (`docs/arcs/parts/sys-face-SF5.md:309`), PRB-228 (`records/lenses/problems.md:2981-2994`) |
| 3 | `errno` as a positive `I64`, or a `Str` | RESOLVED: positive `I64` | `E199` SPEC `:50` pins `sfd-err`'s field as `0 - r`; the mirror reads alike. If that audit moves the sign, this follows |
| 4 | Is a refused control a distinct arm, or an errno | RESOLVED: distinct | Shard 7's class *"one exit code carrying two meanings"* (`docs/banks/attack-position.md:236`); no errno means "the peer sent two fds" |
| 5 | Does `rfd-refused` keep the bytes | RESOLVED: yes | the bytes were consumed from the stream; dropping them would lose data the caller cannot read again, at no saving |
| 6 | Control buffer size | RESOLVED: 24 bytes | K1, K2: at most two installed, the rest discarded by the kernel, so two straight-line closes cover every case |
| 7 | Close-on-exec | RESOLVED: `MSG_CMSG_CLOEXEC` on every receive | SF5 question 6 (`docs/arcs/parts/sys-face-SF5.md:311`): every descriptor-creating crossing since E110 sets it; CWE-403 (`.planning/sources/CVCWECSV.txt:348`); K8 |
| 8 | Does `RecvFdR` carry `SN1`'s index | RESOLVED: no | `SN1`'s index rides shrednet types, *"link, parcel, frame, mark, identity, pairing, grant, pointer"* (`docs/arcs/shrednet-arc.md:169`); `RecvFdR` is a substrate sum beside `SendFdR` on `sock.port` |
| 9 | Tags written as literals in the new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`) | PRB-190; SF5 question 12 takes the same deferral; until it lands, the gate reaches every arm |
| 10 | Readiness and non-blocking receive | DEFERRED: `shrednet/SN7` | the connection reads readiness by `nb-poll` (`docs/arcs/shrednet-arc.md:175`); this crossing blocks like `sock-recv` |
| 11 | Checking the received descriptor's kind (a memfd, its size, its seals) | DEFERRED: `shrednet/SN4` | `pool-map`'s `fstat` and `F_GET_SEALS` checks (`docs/arcs/shrednet-arc.md:172`) |
| 12 | `E199`'s sender leak (K12) and empty-payload `sfd-ok` (K4) | DEFERRED: `E199` (`native-window/W5`), in audit | measured here, owned there; `SN5`'s round trip runs over both halves |
| 13 | The kernel and libwayland readings | DEFERRED: a `research` run's `FD` row, owed before the SPEC's gate rests on them | `records/findings.md:23-24`: *"A citation nobody can open is not evidence."* |

No NEEDS-AUTHOR. `records/author-calls.md` earns no row.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-243`),
each class against this element, then the receive-side classes the sweep found.

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | no receive crossing exists | construction: `iov_len` is the data cell's own n and `msg_controllen` the control cell's own 24, each written from the `ti-bnew` that made the cell |
| the kernel writes into an immutable or shared cell | 471 | | construction: all four cells are fresh `ti-bnew` cells inside the wrapper; no caller `Bytes` reaches a written seat |
| an extern declared at a type that differs from the routine | 686, 843 | | the wrapper builds exactly `RecvFdR` and the gate reaches all five arms; `enforcement/N70` for the extern table |
| a handle forged from an integer | 822, 843 | | the `Fd` is minted only from the kernel's control inside the wrapper, and the `Sock` is the argument threaded back; linear handles (`E260`) |
| an argument truncated at the crossing | 197, 681 | | construction: the one program integer, n, fills a 64-bit `iov_len`; flags are a constant |
| a string without its terminator, or with an interior NUL | 170, 158 | | not reached: no string crosses |
| a kernel error read as a value, one code two meanings | 393, 252 | | `rfd-err` carries the positive errno alone; a refused control is its own arm (question 4) |
| a double fetch from shared memory | 367 | | not reached here: no shared mapping crosses. A received memfd mapped shared is `SN4`'s and `memory-discipline/M15`'s |
| a call the effect row did not grant | 862 | | the port gate `E261`: a profile names `sock-recv-fd` or its program is refused at check |
| a far-side routine builds its result at the wrong tag or field order | 843 | PRB-190 | `E300` (question 9); the gate reaches every arm built |
| an error arm that consumes a handle without closing it | 772, 775 | PRB-228 | type: `rfd-err` and `rfd-refused` return the `Sock` (question 2) |

**Receive-side classes, absent from Shard 7 and from
`docs/definitions/bug-classes.md`, named for the register:**

| class | CWE | held by |
|---|---|---|
| a truncated control (`MSG_CTRUNC`): descriptors installed before the truncation leak, or the read is taken as whole | 772, 775 | the bit tested alone (K9); the installed k ≤ 2 closed; `rfd-refused`. Gate: refused-three |
| more descriptors than the protocol expects, installed untruncated into the receiver's table | 770, 400 | the count read from `cmsg_len`, which K1 shows `MSG_CTRUNC` does not catch; each closed; `rfd-refused`. Gate: refused-two |
| descriptors with no data, read as end of stream and leaked | 772 | the control is decoded before `r = 0` is read as EOF, so an fd at `r = 0` is refused and closed. K4 shows a stream send of zero bytes carries none on Linux, so the class is unreachable here and held anyway |
| a received descriptor inherited across `exec` | 403 | `MSG_CMSG_CLOEXEC` on every receive (question 7). Gate: ok's cloexec row and its mutant |
| `msg_flags` compared whole, so the kernel's echoed `MSG_CMSG_CLOEXEC` reads as a fault | 393 | the `MSG_CTRUNC` bit tested alone (K9). Gate: the whole-compare mutant |
| a control of another level or type that carries a descriptor (`SCM_PIDFD`) skipped and leaked | 775 | named limit: it is refused without a close. Such a control reaches a receiver only after it sets `SO_PASSCRED` or `SO_PASSPIDFD`, and the tree has no `setsockopt` crossing. A row that adds one reopens this class |
| a received descriptor of an unexpected kind (a directory, a device, a socket where a memfd is wanted) | 843 | named limit: `Fd` carries no kind. The pool consumer checks size and seals (`SN4`, question 11) |
| the sender's descriptor left open after a successful send | 775 | `E199`'s, measured K12 (question 12) |

## 6. The mint packet

- **Elements:** **one.** The sum, the extern, the helper, the wrapper, the
  manifest row and the table row constrain each other: the wrapper's tags and
  fields are the sum's declaration order, the table row names the wrapper, and
  the helper's E76 row is what lets the wrapper's `ti-call` pass H8. The gate
  rides inside, on the `E125` and `E199` precedent.
- **Band:** `UNASSIGNED`. [[arcs/shrednet-arc]] reserves none
  (`docs/arcs/shrednet-arc.md:16-19`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-18, the highest in the catalog
  and ledger is **E338**.
- **Mechanics.** The row reads `open` (this run skipped `--start`), so the
  orchestrator moves it to `designed` before the audit; after the audit's PASS,
  `pack.py shrednet/SN3 --mint` writes the two rows below.
- **Catalog row** (beside `E199` at `docs/elements/catalog.md:460`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `sock-recv-fd` lowers: one `recvmsg` (47) with a 24-byte `SCM_RIGHTS` control and `MSG_CMSG_CLOEXEC`, decoded into `RecvFdR` (`rfd-r` bytes, one `Fd` and the `Sock`; `rfd-bare`; `rfd-closed`; `rfd-refused` with every received fd closed on a truncated control, a count other than one, or an fd with no data; `rfd-err` positive errno), the `Sock` returned on every arm, plus its manifest and `crossing-wraps` rows. The receive mirror of E199 | Not built: no receive-fd extern on `lib/ports/sock.port`, no `recvmsg` body, no manifest row for 47, no table row. Design `docs/arcs/parts/shrednet-SN3.md` | `recvmsg(2)`, `cmsg(3)`, `unix(7)` (`SPEC`), via `docs/examples/refs/ref-fdpass.md` | SH |`

- **Ledger row** (`SYS · Syscall crossings`, beside `E199` at
  `docs/elements/ledger.md:218`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | sys-net | design | `sock-recv-fd` lowers: `nb-sock-recv-fd` builds the msghdr, iovec and 24-byte control cells, calls `nb-sys-recvmsg` (47) with `MSG_CMSG_CLOEXEC`, tests `MSG_CTRUNC` as a bit, reads the fd count from `cmsg_len`, closes every fd it refuses, and assembles the five-arm `RecvFdR` via `ti-cona` with the `Sock` re-threaded on every arm; manifest row `nb-sys-recvmsg -> 47`; `crossing-wraps` row. Gate: ok, bare, closed, err (ECONNRESET), refused-two and refused-three from a mutant sender, observed through the raw floor at predicted slots | →`shrednet/SN3` | SH |`

- **Size.** Five files in the element, the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/sock.port` | `RecvFdR` with a custody comment, the extern | about 12 | `SendFdR` and its comment are 6 lines (`:47-52`) |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-recvmsg-t`, `nb-sock-recv-fd-t` with a header comment, two `sys-lib` entries | about 95 | `nb-sys-connect-t` is 4 lines; the cell building of `nb-sys-send-fd-t` is 50 (`:403-452`); the decode is `nb-sock-recv-t`'s 28 lines (`:993-1020`) two levels deeper with two closes |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-recvmsg -> 47` | 1 | |
  | `lib/lowering/tal/crossing-wraps.chiral` | one row | 1 | |
  | gate | fixtures under `tools/test/samples/e<NN>/`, judge `prog/gate-recv-fd.chiral`, front end `tools/test/recv-fd.sh`, one `run_phase` line | about 450 | `E199`'s step 3 is about 400 (`E199` SPEC `:198-217`); this adds two rows and a mutant sender |

  `sys.chiral`, the manifest and the table sit in `prog/compiler.prog`'s closure,
  so the build rule runs: generations from one blob until two consecutive agree,
  each through `tools/contain/contain.sh`, a stop at `C4`. One lib-touching
  build in flight at a time: `E199` and `SF5`'s element edit the same three
  files and `sock.port`, so this build follows theirs and is re-run on HEAD.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN4`, `SN5`,
  `SN7`; `native-window/W5` (`E199`); `sys-face/SF5`, `SF15` (PRB-228);
  `lowering-and-emit/LE41` (`E300`); [[banks/attack-position]] Shard 7;
  [[banks/port]]; [[banks/capability]].

**Owed by the orchestrator, none of it this run's:** the roster row's
`open -> designed` flip; the `E199` findings K12 and K4 to its audit, and a
`PRB-` row for each if the audit does not take them; the receive-side classes
above to Shard 7 and the register; the `research` row of question 13.
