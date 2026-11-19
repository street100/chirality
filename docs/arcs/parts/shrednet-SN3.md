---
row: shrednet/SN3
arc: shrednet
title: "`sock-recv-fd` lowers: one `recvmsg` with a one-fd `SCM_RIGHTS` control slot and `MSG_CMSG_CLOEXEC`, a five-arm `RecvFdR` that returns the `Sock` on every arm and closes every descriptor it refuses, with its manifest and `crossing-wraps` rows"
kind: port
origin: new
req: 1
status: audited
updated: 2026-11-18
---

# shrednet/SN3: `sock-recv-fd` lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was written by hand from the bundle `python3 tools/pack/pack.py
shrednet/SN3` prints. `--start` was not run, because it moves the roster row's
state cell in `docs/arcs/shrednet-arc.md` and this run does not edit the arc.
The orchestrator has since flipped the row: it reads `designed`
(`docs/arcs/shrednet-arc.md:171`).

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
(`docs/banks/attack-position.md:224-251`), and its receive-side rows
(`:244-251`) came from this design; its table is answered after §5.

| what exists | where | rung |
|---|---|---|
| the receive-side cap types: `Sock` and the linear `Fd` | `lib/ports/sock.port:16`, `lib/ports/fd.port:16` | IMPLEMENTED (E123 carrier) |
| the send half's face and sum: `SendFdR`, `sfd-err (errno I64) (1 s Sock) (1 f Fd)` returning both caps on error | `lib/ports/sock.port:47-52`, `:68` | IMPLEMENTED |
| the send half's sum as `E199` will leave it: `(sfd-cut (errno I64) (1 s Sock))` appended at tag 2, so `sfd-ok` stays 0 and `sfd-err` 1; the sender's copy closed on `sfd-ok` and `sfd-cut`, and the custody comments at `sock.port:47-49` and `lib/ports/fd.port:18-21` restated | `docs/arcs/parts/native-window-W5.md:326-338`; the revisit `records/native-window.md:16-24` (NW-01) | design (W5 revisited, Shape D) |
| the send half's floor body, `nb-sys-send-fd-t`: msghdr, iovec and a `CMSG_SPACE(4)` = 24-byte control cell built at the ABI offsets, one `ti-sys 46`, flags 0 | `lib/lowering/tal/sys.chiral:396-452` | BUILT, permitted at `lib/lowering/tal/target-linux.manifest:40` |
| the same body as `E199` will leave it: `iov_len` 1, so the descriptor rides the payload's first byte alone; flags `MSG_NOSIGNAL`; an empty payload `-EINVAL` with no syscall. The tail goes bare through a new worker `nb-sock-send-rest` over `sendto` (44) | `docs/arcs/parts/native-window-W5.md:304-325` | design |
| the send half's wrapper and rows: `E199`, SPEC under amendment to W5's Shape D and re-audit, unbuilt. Its §1 and §3 step 2 carry the plan; no line is cited here because the SPEC is moving | `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` §1, §3 | design |
| the hand map from face externs to syscalls: `"sock-send-fd": ["sendmsg"]`, no receive-fd entry; `E199` adds `sendto` to its entry | `tools/syscall-map/syscall-map.py:143-155`; `E199` SPEC §1 | tool, outside the closure |
| the one-read receive wrapper this row mirrors, `nb-sock-recv-t`: fresh n-byte cell, one `read`, a nested three-way `ti-tcase`, `ti-cona` per arm | `lib/lowering/tal/sys.chiral:993-1020`; row `crossing-wraps.chiral:47`; manifest `target-linux.manifest:48` | BUILT (E125) |
| the fused-wrapper rule: a body calling single-syscall helpers by `ti-call` issues no `ti-sys` and owes no E76 row, since one name maps to one number | `lib/lowering/tal/sys.chiral:1022-1029`, the comment above `nb-sock-connect-t`; a `ti-bptr`'d pointer handed to a helper at `:1096` | BUILT (E127) |
| the out-cell readers: `nb-unpack32` (boxed cell, offset) and `nb-get-u64` | `lib/lowering/tal/bytes.chiral:225`, `:483`; used at `sys.chiral:927` | BUILT |
| `recvmsg` = 47, `MSG_CMSG_CLOEXEC` = 1073741824, the msghdr and cmsghdr layouts | `docs/examples/refs/ref-fdpass.md:14`, `:24`, `:26-40`; `LXSYSTBL64:59`; `MSG_CTRUNC` 8 and `MSG_CMSG_CLOEXEC` 0x40000000 at `LXSOCKETH:308`, `:334` (FD-206) | reference, generated; pinned |
| the raw-integer floor a gate can observe a descriptor through: `read`, `fcntl`, and `fd-cloexec?` over `F_GETFD` | `lib/ports/fd.port:34`, `:36`; `lib/protocol/term.chiral:180-192`; rows `crossing-wraps.chiral:28`, `:54` | BUILT |
| the custody precedent for an error arm: a handle returned, never consumed | `sfd-err` at `lib/ports/sock.port:52`; `sys-face/SF5`'s `acc-err` (`docs/arcs/parts/sys-face-SF5.md:309`); PRB-228 against E125's arms (`records/lenses/problems.md:2981-2994`) | ruled in designs |
| receiving a descriptor | `grep -rn 'recvmsg\|recv-fd\|SCM_RIGHTS' lib/ prog/` hits only the send body's comment at `sys.chiral:397`; under `tools/` only the family regex at `tools/syscall-map/syscall-map.py:69` (re-run by the audit at `5442b960`) | none |
| ownership: the arc owns the receive crossing, and `sys-face` adds no row for it | `docs/arcs/shrednet-arc.md:110-118`; `docs/arcs/sys-face-arc.md:262-265`; the fd-passing call at `records/author-calls.md:81`, `ruled` | settled |

### What the kernel does, measured and pinned

The design's branches rest on these readings. They were measured on this
sandbox's kernel (6.12.109) with CPython's `socket.recvmsg`, the same syscall
and control layout, over an `AF_UNIX` `SOCK_STREAM` `socketpair`; probe sources
are outside the repo. FD-206 (`records/findings.md:6049`) has since pinned the
ABI behind them: man pages at `man-pages-6.20`, the kernel at `v6.12.109`, the
version the probes ran on. Its answer is that every measured reading K1 to K12
holds against the pins. The pin column cites into FD-206's pins.

| # | probe | result | pinned at |
|---|---|---|---|
| K1 | two fds sent in one `sendmsg`, received into a 24-byte control buffer | **both installed, `MSG_CTRUNC` clear**, `cmsg_len` 24. `CMSG_SPACE(4)` and `CMSG_SPACE(8)` are both 24, so the one-fd buffer does not by itself refuse a second fd | `LXSCMC:327`, capacity (24 - 16) / 4 = 2; truncation only at `LXSCMC:371` |
| K2 | three fds into 24 bytes | two installed, `MSG_CTRUNC` set; the descriptor table grew by exactly two, so the kernel discards the third | `LXSCMC:371`, `:375`; `LXUNIX7:447` |
| K3 | one fd into a 16-byte or a 0-byte control buffer | none installed, `MSG_CTRUNC` set | `LXSCMC:324-325`, `:371`; `LXUNIX7:572`, `:580` |
| K4 | a zero-length `sendmsg` carrying `SCM_RIGHTS` | returns 0 and queues nothing: the peer reads `EAGAIN`, then EOF with no control | `LXAFUNIXC:2305`, the send loop never entered; `LXUNIX7:533` |
| K5 | plain bytes `AAAA`, then `BBBB` with an fd, one `recvmsg(100)` | `AAAABBBB` with the fd: bytes before an fd-carrying send merge into the read that carries it | `LXUNIX7:541`, `:561` |
| K6 | `BBBB` with an fd, then plain `CCCC` | the first read stops at `BBBB` with the fd; `CCCC` follows bare. Two fd-carrying sends are never merged | `LXAFUNIXC:2944`, a consumed buffer that carried fds ends the read |
| K7 | an 8-byte fd-carrying send read 3 bytes at a time | the fd rides the first 3 bytes; the remaining 5 arrive with no control | `LXAFUNIXC:2933-2936`, the fds detached with the buffer's first chunk |
| K8 | `MSG_CMSG_CLOEXEC` passed, then not passed | `FD_CLOEXEC` reads 1, then 0 | `LXRECV2:95`; `LXSCMC:334` |
| K9 | `msg_flags` on every return | carries `0x40000000`: the kernel echoes `MSG_CMSG_CLOEXEC` into `msg_flags`, so only the `MSG_CTRUNC` bit, value 8, may be tested | `LXSOCKETC:2790`, `:2814`; `LXRECV2:390`, `:419`; `LXSOCKETH:308`, `:334` |
| K10 | peer closed, no data | returns 0, no control | `LXAFUNIXC:2859`, `RCV_SHUTDOWN` with nothing copied |
| K11 | data sent to the peer, the peer closes without reading, then `recvmsg` | `ECONNRESET`, errno 104, with no signal | `LXAFUNIXC:717-718`, read at `:2856-2858` before end of stream; `LXUNIX7:656`. The value 104 is unpinned (FD-206, NOT FOUND) |
| K12 | the sender's own descriptor after a successful `sendmsg` | **still open** (`fstat` succeeds) | `LXSCMC:105`, `:113`, a new reference taken, nothing closed; `LXUNIX7:441` |
| K13 | the number a received fd takes | the lowest free slot | unpinned: `fs/file.c` was not fetched (FD-206, NOT FOUND); measured here and by `E338`'s `F_DUPFD` probes |

Two further readings from the pins bound the decode in §4:

- **The control length returned is what the kernel wrote.** `recvmsg` writes
  `msg_controllen` back as the bytes its headers took (`LXSOCKETC:2821-2823`),
  and `scm_detach_fds` writes a header only when it installed at least one
  descriptor (`LXSCMC:353-367`). So a returned `msg_controllen` of 0 means no
  header and no descriptor, and the cell holds nothing to read. On a negative
  return neither `msg_flags` nor `msg_controllen` is written back
  (`LXSOCKETC:2803-2804`).
- **A full descriptor table is a truncation.** When installing fails, the
  loop stops (`LXSCMC:347-351`), the ones that did not fit are released, and
  `MSG_CTRUNC` is set by the same test (`:371`); `unix(7)` states the
  `RLIMIT_NOFILE` case, the excess *"automatically closed"* (`LXUNIX7:451-456`).

**K12 and K4 landed on `E199`, and `E199` has taken both.** K12: `SCM_RIGHTS`
leaves the sender's descriptor open, so the custody comments at
`lib/ports/sock.port:47-49` (*"the kernel moved it to the peer"*) and
`lib/ports/fd.port:18-21` are wrong about the descriptor. K4: an empty payload
sends nothing and returned `sfd-ok`. W5's revisit (`records/native-window.md:16-24`,
NW-01) took both: the crossing closes the sender's copy on `sfd-ok` and
`sfd-cut`, an empty payload is `sfd-err 22`, and the comments are restated in
`E199`'s plan (`docs/arcs/parts/native-window-W5.md:304-338`). FD-206 confirms
both from source.

### Prior art

`records/findings.md` held no row on `recvmsg`, `SCM_RIGHTS`, `MSG_CTRUNC` or
`MSG_CMSG_CLOEXEC` when this design was written (`grep -n`, 2026-11-18);
FD-185 is the Shard 7 sweep and names none of them. FD-206 now pins the one
published system read, libwayland at commit `f2ecaa61` (`WLCONNC`,
`src/connection.c`, sha256 `a6f8bf44…f622`; `WLOSC`, `src/wayland-os.c`,
`e4110099…bf6`), the hashes this design first cited.

- `wl_os_recvmsg_cloexec` passes `MSG_CMSG_CLOEXEC` on every receive
  (`WLOSC:224`), with a fallback that sets the flag after the fact where the
  flag is broken (`WLOSC:204`).
- `wl_connection_read` sizes its control buffer for 28 fds (`WLCONNC:66-67`,
  `:522`, `:542`) and moves every received fd into a ring separate from the
  bytes (`decode_cmsg`, `WLCONNC:414-444`); the protocol's message signature
  later says how many fds each message consumes. When the ring has no room it
  closes the fds and fails `EOVERFLOW` (`WLCONNC:439`).
- It skips a control of another level or type (`WLCONNC:422-424`) and never
  names `MSG_CTRUNC` (FD-206).

`SCM_MAX_FD`, 253 descriptors per `sendmsg`, is `LXUNIX7:466-467`. Unpinned
residue: K13's lowest-free-slot rule and the errno values 104, 9 and 32, which
FD-206 lists as not fetched. The gate predicts slots by K13 and checks each
predicted slot is free first (§5), so it does not rest on the rule unchecked.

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
   that bound (`E199` SPEC §4, its stated bound).
6. **No map entry.** `tools/syscall-map/syscall-map.py`'s hand map names no
   receive-fd face (`:143-155`).

The roster row's sketch needs three corrections that §2 measured:

- **`rfd-err` returns the `Sock`.** The row writes `rfd-err` (message). PRB-228
  is that shape's defect in E125, and `sfd-err` and SF5's `acc-err` are the
  ruled precedent.
- **A refusal reads the descriptor count, not only `MSG_CTRUNC`.** K1: a second
  fd arrives untruncated in the one-fd buffer.
- **Bytes with no fd is a fourth outcome.** K5 to K7: on a stream the fd rides
  whichever read touches its first byte, so the rest of an fd-carrying message
  arrives bare and is not an error. Under `E199`'s Shape D this is every
  message the tree sends: the descriptor rides a one-byte `sendmsg` and the
  tail follows bare (`docs/arcs/parts/native-window-W5.md:305-325`), so a
  receive takes the fd with that byte (and any bytes queued before it, K5) and
  ends there (K6), and the tail reads as bare data.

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

  Tags in declaration order: `rfd-r` 0, `rfd-bare` 1, `rfd-closed` 2,
  `rfd-refused` 3, `rfd-err` 4. The order is `RecvR`'s (`sock.port:22-25`:
  data, closed, error) with `rfd-bare` after the data arm and `rfd-refused`
  before the error arm. `RecvFdR` is a new sum, so no live caller fixes its
  order, unlike `SendFdR`, where `sfd-cut` is appended at tag 2 to keep
  `sfd-ok` 0 and `sfd-err` 1 (`docs/arcs/parts/native-window-W5.md:326-327`).
  The two sums share one field shape: `rfd-err` and `sfd-cut` are each
  `(errno I64) (1 s Sock)`, the errno positive.

  A floor helper `nb-sys-recvmsg (fd, msghdr-ptr, flags) -> r` issues the one
  `ti-sys 47` and owns the manifest row. The wrapper `nb-sock-recv-fd` builds a
  fresh n-byte data cell, a 16-byte iovec, a 24-byte control cell and a 56-byte
  msghdr with every field written, takes each cell's `ti-bptr`, calls the helper
  with `MSG_CMSG_CLOEXEC`, then decodes. k is the count installed: 0 when the
  returned `msg_controllen` is 0 (no header was written, §2), otherwise
  (`cmsg_len` - 16) / 4 read from a `SOL_SOCKET`/`SCM_RIGHTS` header, and no
  k at all for a header of any other level or type.

  | condition after `r = recvmsg` | arm | closes |
  |---|---|---|
  | `r < 0` | `rfd-err (0 - r)` | nothing: fds are detached only with a copied chunk (`LXAFUNIXC:2933-2936`), so a return with nothing copied carries none |
  | `MSG_CTRUNC` set (a third fd, or a full descriptor table, §2), or a header of another level or type, or k not 0 or 1 | `rfd-refused` | each of the k installed fds, k ≤ 2; nothing for a foreign header (the named limit after §5) |
  | `r = 0`, k = 1 | `rfd-refused` | the one fd |
  | `r = 0`, k = 0 | `rfd-closed` | |
  | `r > 0`, k = 0 | `rfd-bare` (the data truncated to r) | |
  | `r > 0`, k = 1 | `rfd-r` (the data truncated to r, the fd as `Fd`) | |

  The `MSG_CTRUNC` test is a bit test on value 8 (K9). The wrapper issues no `ti-sys`; its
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
  (`SCM_MAX_FD`, `LXUNIX7:466-467`). Every caller discharges a sequence.
- **Forbids.** Nothing at the crossing. The more-fds-than-expected class moves
  into every caller.

### Shape C: the raw count, no sum

- **Form.** A `crossing-wraps` row straight onto the floor helper.
- **Forbids the element.** `native-window/W5` closed it for the send half by
  erase's Unit arm (`docs/arcs/parts/native-window-W5.md:237-255`): the declared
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
  sends exactly one (`sys.chiral:396-452`, and on a one-byte buffer under Shape
  D, `docs/arcs/parts/native-window-W5.md:305-313`), and of `cmsg(3)`'s one-fd
  idiom (`docs/examples/E30-fd-passing.md:52-53`). Shape B buys generality no consumer
  asks for at the price of a linear container the tree does not have; Shape D
  pays a loop to admit descriptors Shape A refuses anyway.

- **The gate.** Native, on `E199`'s SPEC form (its §3 step 3 and §4, under
  amendment): fixtures built by the compiler under test, run by a judge
  declaring no `extern`. Each fixture checks the slot it predicts is free before
  the receive (`fcntl k F_GETFD 0` is -9), since a received fd takes the lowest
  free slot (K13), and observes the received descriptor through the raw floor
  (`lib/ports/fd.port:34-36`) with no new extern. `E199` closes the sender's
  copy on `sfd-ok`, so in a one-process fixture the first fd received takes the
  slot the sent fd vacated; the SPEC pins the numbers. The sender is `E199`'s
  built crossing:
  - **ok.** `socketpair`, `pool-create`, 16 bytes `pool-write`n into the pool,
    `sock-send-fd` of the pool's `Fd` with a 16-byte payload, `sock-recv-fd` on
    the other half: `rfd-r` carrying exactly the payload's first byte, the byte
    `E199` sends with the descriptor (K6), `read k 16` at the predicted slot
    returning the pool's 16 bytes (the same open file), and `fd-cloexec? k` = 1.
    A second `sock-recv-fd`: `rfd-bare` with the other 15 bytes, byte-equal.
  - **merged.** 4 bytes by `sock-send`, then the fd send: `rfd-r` carrying 5
    bytes, the 4 and the first payload byte (K5), so the data cell is truncated
    to r and not to one byte. K7's partial read of a longer fd-carrying buffer
    reaches the same arm and needs a foreign sender; it is not gated.
  - **closed.** Peer closed: `rfd-closed`.
  - **err.** Data sent to the peer, the peer closed unread, then receive (K11):
    `rfd-err 104`, the `Sock` discharged by `sock-close`.
  - **refused, two and three.** The sender built by a mutant compiler whose
    `nb-sys-send-fd-t`, as `E199` leaves it, writes the fd twice (`cmsg_len` 24)
    or three times into a 32-byte control (`cmsg_len` 28). Both read
    `rfd-refused` with the one byte kept, and `fcntl` on each predicted slot
    reads -9: every installed fd closed (K1, K2).
  - **Mutants.** The `MSG_CMSG_CLOEXEC` constant zeroed (ok's cloexec row red);
    the count test dropped (refused-two red, and its slot open); the closes
    dropped (both refused rows' slot checks red); `msg_flags` compared whole
    against 0 (every arm but err reads `rfd-refused`, K9). The SPEC pins the red
    sets and the slot numbers.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the sum holds | RESOLVED: Shape A's five arms | K5 to K7 make bare data a legitimate stream state, and `E199`'s Shape D makes it the tail of every message the tree sends (`docs/arcs/parts/native-window-W5.md:305-325`); Shape B needs a linear container the tree lacks (E242's field rule) |
| 2 | Does every error arm return the `Sock` | RESOLVED: yes, `rfd-err` and `rfd-refused` | `sfd-err` (`lib/ports/sock.port:52`), SF5 question 4 (`docs/arcs/parts/sys-face-SF5.md:309`), PRB-228 (`records/lenses/problems.md:2981-2994`) |
| 3 | `errno` as a positive `I64`, or a `Str` | RESOLVED: positive `I64` | `E199` SPEC §2, the `errno I64` row, pins `sfd-err`'s field as `0 - r`, and W5's `sfd-cut` carries the same (`docs/arcs/parts/native-window-W5.md:325`); the mirror reads alike. If that SPEC moves the sign, this follows |
| 4 | Is a refused control a distinct arm, or an errno | RESOLVED: distinct | Shard 7's class *"one exit code carrying two meanings"* (`docs/banks/attack-position.md:236`); no errno means "the peer sent two fds" |
| 5 | Does `rfd-refused` keep the bytes | RESOLVED: yes | the bytes were consumed from the stream; dropping them would lose data the caller cannot read again, at no saving |
| 6 | Control buffer size | RESOLVED: 24 bytes | K1, K2: at most two installed (`LXSCMC:327`), the rest released by the kernel (`:375`), so two straight-line closes cover every case |
| 7 | Close-on-exec | RESOLVED: `MSG_CMSG_CLOEXEC` on every receive | SF5 question 6 (`docs/arcs/parts/sys-face-SF5.md:311`): every descriptor-creating crossing since E110 sets it; CWE-403 (`CVCWECSV:348`); K8 (`LXRECV2:95`, `LXSCMC:334`) |
| 8 | Does `RecvFdR` carry `SN1`'s index | RESOLVED: no | `SN1`'s index rides shrednet types, *"link, parcel, frame, mark, identity, pairing, grant, pointer"* (`docs/arcs/shrednet-arc.md:169`); `RecvFdR` is a substrate sum beside `SendFdR` on `sock.port` |
| 9 | Tags written as literals in the new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`) | PRB-190; SF5 question 12 takes the same deferral; until it lands, the gate reaches every arm |
| 10 | Readiness and non-blocking receive | DEFERRED: `shrednet/SN7` | the connection reads readiness by `nb-poll` (`docs/arcs/shrednet-arc.md:175`); this crossing blocks like `sock-recv` |
| 11 | Checking the received descriptor's kind (a memfd, its size, its seals) | DEFERRED: `shrednet/SN4` | `pool-map`'s `fstat` and `F_GET_SEALS` checks (`docs/arcs/shrednet-arc.md:172`) |
| 12 | `E199`'s sender leak (K12) and empty-payload `sfd-ok` (K4) | RESOLVED: taken by `E199` | W5's revisit (`records/native-window.md:16-24`, NW-01): the sender's copy closed on `sfd-ok` and `sfd-cut`, an empty payload `sfd-err 22` (`docs/arcs/parts/native-window-W5.md:304-338`); FD-206 confirms both readings from source |
| 13 | The kernel and libwayland readings | RESOLVED: pinned by FD-206 | `records/findings.md:6049`: K1 to K12 and the libwayland readings hold against the pins (§2). K13 and the errno values stay unpinned; the gate checks each predicted slot free before it relies on K13 |

No NEEDS-AUTHOR. `records/author-calls.md` earns no row.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-251`),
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
| a socket file left on disk, an abstract name with no access control, one failed accept ending the listener (`:240-242`) | 459, 284, 400 | | not reached: this crossing takes a connected `Sock`, binds no name and accepts nothing. `sys-face/SF5`'s |

**Receive-side classes, found by this design.** Shard 7 now carries all but
the full-table row (`docs/banks/attack-position.md:244-251`);
`docs/definitions/bug-classes.md` carries none of them.

| class | CWE | held by |
|---|---|---|
| a truncated control (`MSG_CTRUNC`): descriptors installed before the truncation leak, or the read is taken as whole | 772, 775 | the bit tested alone (K9); the installed k ≤ 2 closed; `rfd-refused`. Gate: refused-three |
| the receiver's descriptor table full: the kernel installs what fits, closes the rest and flags the truncation | 770, 775 | the same `MSG_CTRUNC` arm (`LXSCMC:347-351`, `:371`; `LXUNIX7:451-456`): `rfd-refused`, k read from the header the kernel wrote, 0 when it wrote none. Gate: refused-three reaches the arm; the full-table cause is not staged |
| more descriptors than the protocol expects, installed untruncated into the receiver's table | 770, 400 | the count read from `cmsg_len`, which K1 shows `MSG_CTRUNC` does not catch; each closed; `rfd-refused`. Gate: refused-two |
| descriptors with no data, read as end of stream and leaked | 772 | the control is decoded before `r = 0` is read as EOF, so an fd at `r = 0` is refused and closed. K4 shows a stream send of zero bytes carries none on Linux, so the class is unreachable here and held anyway |
| a received descriptor inherited across `exec` | 403 | `MSG_CMSG_CLOEXEC` on every receive (question 7). Gate: ok's cloexec row and its mutant |
| `msg_flags` compared whole, so the kernel's echoed `MSG_CMSG_CLOEXEC` reads as a fault | 393 | the `MSG_CTRUNC` bit tested alone (K9). Gate: the whole-compare mutant |
| a control of another level or type that carries a descriptor (`SCM_PIDFD`) skipped and leaked | 775 | named limit: it is refused without a close. Such a control reaches a receiver only after it sets `SO_PASSCRED` or `SO_PASSPIDFD`, and the tree has no `setsockopt` crossing. A row that adds one reopens this class |
| a received descriptor of an unexpected kind (a directory, a device, a socket where a memfd is wanted) | 843 | named limit: `Fd` carries no kind. The pool consumer checks size and seals (`SN4`, question 11) |
| the sender's descriptor left open after a successful send | 775 | `E199`'s: the crossing closes it on `sfd-ok` and `sfd-cut` (question 12, NW-01) |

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
- **Mechanics.** The row reads `designed` (`docs/arcs/shrednet-arc.md:171`);
  `pack.py shrednet/SN3 --mint` writes the two rows below.
- **Catalog row** (beside `E199` at `docs/elements/catalog.md:460`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `sock-recv-fd` lowers: one `recvmsg` (47) with a 24-byte `SCM_RIGHTS` control and `MSG_CMSG_CLOEXEC`, decoded into `RecvFdR` (`rfd-r` bytes, one `Fd` and the `Sock`; `rfd-bare`; `rfd-closed`; `rfd-refused` on a truncated control, a count other than one, a control of another type, or an fd with no data, every `SCM_RIGHTS` fd it received closed; `rfd-err` positive errno), the `Sock` returned on every arm, plus its manifest and `crossing-wraps` rows. The receive mirror of E199 | Not built: no receive-fd extern on `lib/ports/sock.port`, no `recvmsg` body, no manifest row for 47, no table row. Design `docs/arcs/parts/shrednet-SN3.md` | `recvmsg(2)`, `cmsg(3)`, `unix(7)` (`SPEC`), via `docs/examples/refs/ref-fdpass.md` | SH |`

- **Ledger row** (`SYS · Syscall crossings`, beside `E199` at
  `docs/elements/ledger.md:218`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | sys-net | design | `sock-recv-fd` lowers: `nb-sock-recv-fd` builds the msghdr, iovec and 24-byte control cells, calls `nb-sys-recvmsg` (47) with `MSG_CMSG_CLOEXEC`, tests `MSG_CTRUNC` as a bit, reads the fd count from `cmsg_len`, closes every fd it refuses, and assembles the five-arm `RecvFdR` via `ti-cona` with the `Sock` re-threaded on every arm; manifest row `nb-sys-recvmsg -> 47`; `crossing-wraps` row. Gate over E199's sender: ok (the fd with the first byte, the tail bare), merged, closed, err (ECONNRESET), refused-two and refused-three from a mutant sender, observed through the raw floor at predicted slots | →`shrednet/SN3` | SH |`

- **Size.** Six files and one generated doc in the element, the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/sock.port` | `RecvFdR` with a custody comment stating its tags, after `SendFdR` as `E199` leaves it; the extern after `sock-send-fd` (`:68`); `rfd-err` and `rfd-refused` named in the header's list of error arms that return their operand, the text `E338` restates at `:3-8`; `sock-recv-fd` beside `sock-send-fd` in the `ports/fd` dependency note (`:10-11`) | about 15 | `SendFdR` and its comment are 6 lines (`:47-52`) |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-recvmsg-t`, `nb-sock-recv-fd-t` with a header comment, two `sys-lib` entries | about 95 | `nb-sys-connect-t` is 4 lines; the cell building of `nb-sys-send-fd-t` is 50 (`:403-452`); the decode is `nb-sock-recv-t`'s 28 lines (`:993-1020`) two levels deeper with two closes |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-recvmsg -> 47` | 1 | |
  | `lib/lowering/tal/crossing-wraps.chiral` | one row | 1 | |
  | `tools/syscall-map/syscall-map.py`, and `docs/definitions/syscall-map.md` regenerated with `--md` | `"sock-recv-fd": ["recvmsg"]` in `FACE_TO_SYSCALL`; row 47 (`syscall-map.md:77`, `-` today) then reads the crossing | 1, and the generated doc | `E199`'s entry edit and regeneration (SPEC §1, §2 the syscall-map row) |
  | gate | fixtures under `tools/test/samples/e<NN>/`, judge `prog/gate-recv-fd.chiral`, front end `tools/test/recv-fd.sh`, one `run_phase` line at the next free phase (`E199` claims 132, `E338` 133) | about 520 | `E199`'s step 3 is about 490 (judge and front end, its SPEC §3 as amended); this adds two rows and a mutant sender |

  `sys.chiral`, the manifest, the table and `sock.port` sit in
  `prog/compiler.prog`'s closure, so the build rule runs: generations from one
  blob until two consecutive agree, each through `tools/contain/contain.sh`, a
  stop at `C4`. One lib-touching build in flight at a time.

  **Build order.** After `E199`, as a dependency: the gate's sender is
  `E199`'s wrapper, the refused rows' mutant edits `nb-sys-send-fd-t` as
  `E199` leaves it, and `RecvFdR` is declared after `SendFdR`'s `sfd-cut`.
  Against `E338` there is no dependency, only shared text: the `sys-lib` run
  (`E338` inserts after `nb-sa-un-len-t`, `E199` after `nb-sock-recv-t`), the
  manifest and table closing runs, and `sock.port`'s header, which `E338`
  rewrites. Whichever of the two lands second rebases onto the first, and if
  this lands before `E338`, `E338`'s header text names `rfd-err` and
  `rfd-refused`. A build on an older base is re-run on HEAD before it lands.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN4`, `SN5`,
  `SN7`; `native-window/W5` (`E199`); `sys-face/SF5`, `SF15` (PRB-228);
  `lowering-and-emit/LE41` (`E300`); [[banks/attack-position]] Shard 7;
  [[banks/port]]; [[banks/capability]].

**Owed by the orchestrator, none of it this run's:** the receive-side classes
above to `docs/definitions/bug-classes.md`, and the full-table row to Shard 7;
the pin of `fs/file.c`'s lowest-free-slot rule and the errno values, which
FD-206 left unfetched (question 13).

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `HEAD` `5442b960`, from the bundle
`pack.py shrednet/SN3 --audit design`. **Verdict: PASS, not minted.** The mint
is the orchestrator's; the next step is `pack.py shrednet/SN3 --mint`.

**Check 1, citations.** Every `file:line` in §2 to §6 was opened. The live
tree's cites held: `sock.port`, `fd.port`, `sys.chiral` (`:396-452`,
`:993-1020`, `:1096`, `:927`), `bytes.chiral`, the manifest, the table,
`term.chiral`, `ref-fdpass.md`, the arc, `SF5`, PRB-228, `E30`, the catalog and
ledger anchors. FIXes below. **Check 2, phantom feature.** No `recvmsg`,
receive-fd extern, `RecvFdR` or control decode exists in `lib/`, `prog/` or
`tools/` (grep above); the delta is real. **Check 3, shapes.** A to D differ in
the sum (A, B), the carrier (C) and the bound on closes (A, D); none is
another described twice, and §4 states the tree settles none. **Check 4.**
Every RESOLVED cites a settled doc, a pin or a ruled precedent; questions 9 to
11 defer to `E300` (minted) and to `SN7` and `SN4`, roster rows of this arc;
no NEEDS-AUTHOR. **Check 5.** The arc reserves no band and the lane rule takes
the next free number, E339 at this HEAD; both rows are complete, and the one
element's reason holds. **Check 6.** Shard 7's every class is answered,
including three `SF5` classes the table had not listed.

**FIXes made here.**
- The kernel and man-page readings repointed to FD-206's pins
  (`records/findings.md:6049`): a pin column on K1 to K13; the two bounds
  behind the decode (the returned `msg_controllen`, the full table) read off
  `LXSOCKETC` and `LXSCMC`; the libwayland cites to `WLCONNC` and `WLOSC` at
  `f2ecaa61`; `SCM_MAX_FD` to `LXUNIX7:466-467`; the two `.planning/sources/`
  paths, a tier violation, to the `LXSYSTBL64` and `CVCWECSV` tags. Question 13
  is resolved; K13 and the errno values stay unpinned, as FD-206 lists.
- K9 read *"bit 8"*; `MSG_CTRUNC` is the bit of value 8 (`LXSOCKETH:308`).
- The decode read k from the header whenever `MSG_CTRUNC` or a count was in
  play. With a header of another type that closes integers that are not
  descriptors, and with `msg_controllen` 0 there is no header to read. k is
  now 0 when no header was written and read only from an `SCM_RIGHTS` one; a
  full descriptor table is named as the same truncation arm.
- W5's revisit (NW-01) moved the send half to Shape D: the descriptor rides a
  one-byte `sendmsg`, the tail goes bare, `SendFdR` gains `sfd-cut` at tag 2,
  and the sender's copy is closed. §2 carries the send half as `E199` will
  leave it; question 12 is resolved, `E199` having taken K12 and K4. The gate
  followed: the ok row now reads `rfd-r` with one byte and then `rfd-bare`, a
  merged row (K5) replaces K7's partial read, which the tree's sender can no
  longer produce, and the slot prediction states that `E199`'s close on
  `sfd-ok` frees the sent fd's slot first.
- `RecvFdR`'s tags were unstated while its bodies write them as literals
  (question 9); they are now stated, against `RecvR`'s order and `SendFdR`'s
  appended `sfd-cut`.
- The `sock.port` edit now places `RecvFdR` and the extern after `E199`'s, and
  names its two error arms in the header `E338` rewrites. The build order
  read *"`SF5`'s element"* and no dependency: it now runs after `E199` as a
  dependency, and against `E338` on shared text alone.
- `tools/syscall-map/syscall-map.py`'s hand map and its generated doc were
  missing from the delta and the size, which `E199` edits for its own entry.
- Stale state: the row reads `designed`; Shard 7 spans `:224-251` and holds
  the receive-side rows; W5's Shape B moved to `:237-255`; the `E199` SPEC
  cites, which moved under its amendment, now name sections.

**Prior art.** Published practice for this fork is libwayland's, now pinned
by FD-206: `MSG_CMSG_CLOEXEC` on every receive, a 28-fd buffer, foreign
controls skipped, `MSG_CTRUNC` never read. Shape A departs from it on purpose,
by refusing more than one fd and reading the truncation bit. No other
receive-side system was read; none is owed for the mint.

