---
row: shrednet/SN43
arc: shrednet
title: the peer-credential crossing: `getsockopt(SO_PEERCRED)` on any connected unix `Sock` (from connect, accept or a socketpair), returning the peer's pid, uid and gid as a value, the local party fact `SN23`'s insecure identity can carry on one machine. A tether has no kernel credential, so it never stands alone as identity. Its own crossing sweep: a cell the kernel writes (`memory-discipline/M16`), a pid that can be reused before it is read, and `SO_PASSCRED` refused because it autobinds an abstract name (`docs/arcs/parts/sys-face-SF5.md` §5 question 13, which ruled it a separate row, 2026-11-18)
kind: port
origin: new
req: 4
status: audited
updated: 2026-11-22
---

# shrednet/SN43: the peer-credential crossing

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22 at `HEAD` `c882d82b`. No probe was run: every kernel
reading below is a line of a source pinned under `records/findings.md` FD-206,
read in place, or is named as owed research.

## 1. The obligation

- **The row:** one crossing on `Sock` answers, for a connected unix stream
  socket however it was acquired (`sock-connect`, `sock-accept`, `socketpair`),
  the peer's pid, uid and gid as the kernel recorded them, and the pidfs inode
  of the peer's `struct pid`, as values. The same
  crossing handed a `Sock` that is no unix socket (a tether's, from
  `nb-sock-connect-in`) answers that as its own arm and never as a credential.
  It reads `SO_PEERPIDFD` and `SO_PEERCRED` and sets no option; `SO_PASSCRED`
  stays unreachable. The cells the kernel writes are the crossing's own, and
  so is the pidfd, closed before it returns. The `Sock` comes back on every arm.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]] (`docs/arcs/shrednet-arc.md:151`),
  "**Reach by identity, under rules.** A party is reached by its identity through
  hops and by no global name". On one machine the kernel's credential is the one
  party fact nobody self-asserts; the party's identity stays its mark
  (`records/author-calls.md:793`, ruled (a)), and this row supplies the local fact
  beside it.
- **Goal:** [[goals/own-web]], condition 3 (`docs/goals/own-web.md:43`).

## 2. What the tree holds

- **Bank:** [[banks/port]] Shard 8 holds `Sock` and `LSock` as one wire in two
  protocol states (`lib/ports/sock.port:3-4`, `:19-20`); [[banks/wire]] lists
  the crossings group the arc measured (`docs/arcs/shrednet-arc.md`, the
  "What the arc says the tree already holds" table). The position is a
  crossing: [[banks/attack-position]] Shard 7, swept 2026-11-08
  (`docs/banks/attack-position.md:224-259`), is carried in the sweep section
  after §5. Before this run no bank named a peer credential: a grep of `docs/banks/`
  for `PEERCRED`, `ucred` and `peer cred` returned nothing.

| what exists | where | rung | reached by |
|---|---|---|---|
| `Sock`, one porttype for every family: `sock-connect` (AF_UNIX path), `nb-sock-connect-in` (AF_INET) and `socketpair` return it, `sock-accept` threads it | `lib/ports/sock.port:19`, `:33-45`, `:63`, `:69`, `:72`, `:74` | IMPLEMENTED (E29, E126, E127, E129, E338) | every socket caller |
| the custody law: an operand the kernel leaves valid comes back on the error arm (`acc-err`'s `LSock`); `send-err` and `recv-err` still drop the `Sock`, PRB-228 | `lib/ports/sock.port:5-11` | IMPLEMENTED | E338's `AccR` |
| the server half: `nb-sys-accept4-t` passes `accept4(fd, 0, 0, SOCK_CLOEXEC)`, so the kernel writes no caller cell | `lib/lowering/tal/sys.chiral:1289-1293`, `:1386-1392` | IMPLEMENTED (E338) | `sock-accept` |
| fresh out-cells built inside a body: `ti-bnew` does not zero its payload, so a body writes every word before the call | `lib/lowering/tal/bytes.chiral:772`; `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:54` | IMPLEMENTED (the primitive), DESIGNED (E339) | `nb-sys-openat2-t`, E339's body |
| the out-cell readers: `nb-unpack32 (cell, off)` reads four bytes unsigned; `nb-put-u32` writes them | `lib/lowering/tal/bytes.chiral:225`, `:534` | IMPLEMENTED | `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:55` |
| the kernel-written cell law: "A cell the kernel writes is a region buffer or the crossing's own" | `docs/elements/catalog.md:729` (E298); `docs/arcs/sys-face-arc.md:75` (G2, alloc-inside) | DESIGNED (E298, `memory-discipline/M16`) | |
| routing rows for the socket crossings; manifest rows 49, 50, 288 | `lib/lowering/tal/crossing-wraps.chiral:49-53`; `lib/lowering/tal/target-linux.manifest:53-55` | IMPLEMENTED | the emitter |
| `getsockname` is nr 51 and `getsockopt` nr 55; neither has a manifest row, TAL body or extern, and no `setsockopt` crossing exists | `.planning/sources/LXSYSTBL64.txt:63`, `:67`, `:66`; grep of `lib/` and `prog/` for `getsockopt`, `setsockopt`, `peercred`, `ucred`, empty | none | |
| the reuse-proof name of a process: a pidfd's inode, one boot-wide id per `struct pid` from Linux 6.9 | `lib/lowering/tal/target-linux.manifest:73-75` (E257); `records/findings.md` FD-150 | IMPLEMENTED (E257) | the bounded run |
| no extern acts on a process by number: `lib/ports/*.port` holds no `kill`, `wait` or `pidfd` extern; `spawn-in-pty` returns a pid and nothing takes one | `lib/ports/pty.port:47`; `lib/ports/process.port:18` (`signal` sets the caller's own handler) | | |
| the protocol columns: this crossing joins `stream-protocol`, `pool-bus-protocol` and `connection-protocol`, never `tether-protocol` | `docs/arcs/parts/shrednet-SN13.md:376` (q15); `docs/arcs/parts/shrednet-SN14.md:305` (q6, `DEFERRED(shrednet/SN43)`); `docs/arcs/parts/shrednet-SN15.md:141` | DESIGNED (E379 specced) | |
| the identity: a party is the mark of its self-asserted key; `SN23` merged into `SN16` | `records/author-calls.md:793`; `docs/arcs/parts/shrednet-SN16.md:4`, `:388` (q10) | DESIGNED (E385) | |
| the ruling that set this row apart: a separate crossing on `Sock`, folded into no acquisition | `docs/arcs/parts/sys-face-SF5.md:318` (q13), `:164` | RESOLVED there | |

**The kernel, from FD-206's pins, read in place 2026-11-22.**

- The value is three 32-bit words: LXSOCKETH:183-187, `struct ucred { __u32 pid;
  __u32 uid; __u32 gid; }`, twelve bytes. LXUNIX7:483-487 gives the same order.
- When it is captured: LXUNIX7:325 "The returned credentials are those that were
  in effect at the time" of `connect`, `listen` or `socketpair`; LXUNIX7:342-347,
  possible "only for connected" `AF_UNIX` stream sockets and socket pairs. In
  source, `init_peercred` takes a reference to the caller's thread-group
  `struct pid` and its `cred` (LXAFUNIXC:760-764); `listen` records the
  listener's (`:812`), `connect` records the connector's on the server's socket
  (`:1663`) and copies the listener's to the client (`:1694`), and `socketpair`
  records the creating process on both ends (`:1736-1737`).
- Where the read goes: `SOL_SOCKET` options reach `sk_getsockopt`
  (LXSOCKETC:2363-2364), after an LSM hook that can refuse (`:2355-2357`) and
  before a cgroup BPF program that runs on the result (`:2376-2379`). The unix
  protocol's bypass of that program names `SO_PEERPIDFD` alone
  (LXAFUNIXC:983-993, wired at `:1002`, `:1014`).
- The family, through `getsockname`: `__sys_getsockname` calls the socket's
  `getname` and `move_addr_to_user` (LXSOCKETC:2086-2110), which copies the
  smaller of the caller's length and the address's, and writes the address's
  full length back (`:274-298`). `unix_getname` writes `AF_UNIX` for an unbound
  socket and copies the bound name otherwise (LXAFUNIXC:1803-1840); a bound name
  carries `AF_UNIX`, since bind refuses any other family (`:352`) and autobind
  sets it (`:1226`). `AF_UNIX` is 1 and `AF_INET` 2 (LXSOCKETH:191, `:193`).
- `SO_PASSCRED` and autobind: LXUNIX7:289, and the autobind section
  LXUNIX7:349-361; FD-206 measures three autobind call sites
  (`records/findings.md:6067`).

**Prior art.** Two published systems read the credential, both pinned:

- libwayland's `wl_client_get_credentials` returns pid, uid and gid from
  `SO_PEERCRED` and warns that "process IDs are subject to race conditions and are
  not a reliable way to identify a client", and that a socketpair's credentials
  "are set at creation time in the compositor" (WLSERVERC:646-655; FD-206's pin).
- OpenSSH's `ssh-agent` reads the peer's euid and egid at accept and closes the
  connection when the euid is neither 0 nor its own uid (SSHAGENTC:1995-2004;
  pinned under FD-208, `records/findings.md:6128`). It reads no pid.

Both use the uid as the gate and treat the pid as a report. systemd names a
process by its pidfd's inode, refusing without pidfs (SDPIDFDUTIL:288-300,
pinned under FD-150), which `E257` follows. Queries run in
`records/findings.md` with no match before FD-237: `PEERPIDFD`,
`sk_getsockopt`, `SO_DOMAIN`, `getpeereid`; R4 holds the unpinned peer-pidfd
prior art.

## 3. The delta

The tree holds the socket's three acquisitions, the out-cell primitives, the
kernel-cell law and the protocol columns that will list the crossing. Missing:

1. the extern and its result sum on `lib/ports/sock.port`;
2. the TAL body: a family read through `getsockname` into a fresh cell, then
   `getsockopt(SOL_SOCKET, SO_PEERPIDFD)` into a fresh four-byte cell, the
   pidfd's inode read and the pidfd closed, then
   `getsockopt(SOL_SOCKET, SO_PEERCRED)` into a fresh twelve-byte cell, each
   result decoded into its own arm with the `Sock` re-threaded;
3. two single-syscall helpers (`getsockname` 51, `getsockopt` 55), their
   manifest rows and one `crossing-wraps` row; the inode read reuses `E257`'s
   `nb-sys-fstatfs-type` and `nb-sys-fstat-ino` (`lib/lowering/tal/sys.chiral:713`,
   `:727`) and `nb-sys-close` (`:206`);
4. a gate that observes the credential against the harness's own pid, uid and
   gid across the three acquisitions, the peer's inode, a peer gone before the
   read, the tether refusal, and the length refusal;
5. the crossing's name added to three protocol columns' `(ports …)` clauses,
   whichever of this element and `E379` lands second.

**Verdict:** a real delta, one crossing.

## 4. The shapes

The fork the tree does not settle: `Sock` is one porttype for unix and IP
sockets (§2 row 1), and `SO_PEERCRED` answers an IP socket with success,
pid 0 and uid and gid 0xffffffff (FD-237, LXSOCKCOREC:1848-1861). Something must stop a tether's `Sock` from yielding
a credential. The second fork is the pid: the number is freed for reuse once the peer is reaped while the socket still reports it (FD-237), and Shapes A to C carry it as a number; Shape D is that fork's alternative, and it combines with any of them.

### Shape A: family-blind read
- **Form:** `getsockopt(SO_PEERCRED)` alone; whatever the kernel answers on any
  `Sock` becomes `pcr-r` or `pcr-err`.
- **Costs:** one syscall.
- **Forbids:** nothing at the tether. The kernel answers success with filler
  values (FD-237), so a tether produces a credential, which the row forbids.

### Shape B: the family read first, in the body
- **Form:** the body reads the socket's family through `getsockname` into a
  fresh four-byte cell with a requested length of 2, answers any family but
  `AF_UNIX` as `pcr-not-unix` with the `Sock`, and only then reads
  `SO_PEERCRED`.
- **Costs:** two syscalls per call; every fact the family read rests on is
  pinned (§2).
- **Forbids:** a credential from any socket but a unix one, as a value, on
  every caller's path, whatever the protocol columns hold.

### Shape C: a unix `Sock` in the type
- **Form:** `sock.port` splits `Sock` by family, so the extern's seat refuses a
  tether's socket at check.
- **Costs:** re-types the built acquisitions and every crossing on `Sock`
  (E29, E126, E127, E129, E199, E338) and the designed E339, E356 and E357,
  across sys-face and shrednet, for one crossing. E129 typed its AF_INET
  connect to the same `ConnR` as the unix connect (`lib/ports/sock.port:63`,
  `:69`), and no row asks for the split.
- **Forbids:** the call on a tether's socket at check. Under a single protocol
  this already holds: `tether-protocol` never lists the crossing (SN13 q15), and
  `E261` refuses a program reaching it there. Shape C adds the refusal only
  inside `connection-protocol`, the union.

### Shape D: a pidfd beside or instead of the pid
- **Form:** `SO_PEERPIDFD` (77, first in 6.5), which installs a close-on-exec
  pidfd on the `struct pid` the socket has held since `connect`, `listen` or
  `socketpair`; it refuses with `EINVAL` once that pid has no thread-group
  task and with `ENODATA` when no peer is stored (`records/findings.md`
  FD-237, LXSOCKCOREC:1863-1893, LXFORKC109:2097). A recycled number is a
  different object, so the pidfd cannot meet it, and under pidfs its inode is
  one boot-wide id per `struct pid` (FD-150).
- **D1, the pidfd returned:** a linear handle on every success arm. It is the
  handle `pidfd_send_signal` takes (LXPIDFDSEND:200, FD-114), authority over
  the peer the row does not grant, and no extern in the tree consumes it
  (§2), so every caller, the uid gate included, holds a descriptor whose only
  use is its close.
- **D2, the pidfd's inode returned:** the body reads the inode as `E257` does
  (pidfs checked by `fstatfs`, `st_ino` by `fstat`) and closes the pidfd; the
  arm carries the inode as a value beside the pid. It names the connect-time
  process for the rest of the boot in every namespace, grants nothing, and
  costs four syscalls more than Shape B.
- **Forbids:** D2 forbids a report that names a process which reused the
  number, as a value; D1 forbids the same and hands out authority. Neither
  loses a later act on the peer: the `Sock` holds the same `struct pid`, so a
  row that needs the handle reads `SO_PEERPIDFD` again and meets the object
  whose inode this crossing returned.

Folding the read into `AccR`, `ConnR` and `SockPairR` is refused already by
`docs/arcs/parts/sys-face-SF5.md:318`.

## 5. The call

- **Chosen:** Shape B with Shape D2, because B holds the row's tether clause as
  a value on every path with facts the tree has pinned and adds no type the
  rest of the socket face must follow, and D2 closes the reuse window as a
  value without handing out a pidfd. Shape C's check-time refusal is already
  held per protocol by `E261` (SN13 q15); inside the union, B's arm holds it.

The extern and its sum, on `lib/ports/sock.port` (spellings follow the file's
`-r`/`-err` pattern):

```
(data PeerCredR ()
  (pcr-r        (pid I64) (ino I64) (uid I64) (gid I64) (1 s Sock))
  (pcr-gone     (uid I64) (gid I64) (1 s Sock))
  (pcr-no-peer  (1 s Sock))
  (pcr-not-unix (family I64) (1 s Sock))
  (pcr-len      (len I64) (1 s Sock))
  (pcr-err      (errno I64) (1 s Sock)))
(extern sock-peer-cred (=> (1 s Sock) PeerCredR))
```

What each arm means, for the extern's comment: `pcr-r` is the peer whose
process was not yet reaped when the crossing read it, a zombie included, since it keeps its number (measured by this design's audit, §7); `ino` is its pidfs inode, the
name that holds for the rest of the boot, and `pid` the number it had in the
reader's pid namespace at that read, 0 when it has none there. `pcr-gone` is
a peer whose process had no task left: the effective ids it connected with,
and no pid, since the number may already name another process. `pcr-no-peer`
is the kernel's answer for a socket with no stored peer. `uid` and `gid` are
effective ids in the reader's user namespace; an id with no mapping there
reads as the overflow id (65534 by default) and cannot be told from a real
one. The crossing names no peer below Linux 6.9: before 6.5 the kernel has no `SO_PEERPIDFD` (FD-237) and step 2 is `pcr-err`, and from 6.5 to 6.8 step 3 is `pcr-err` 95, as `E257` runs nothing without pidfs.

The body, in order:

1. a four-byte cell zeroed and a length cell holding 2; `getsockname`; a
   negative return is `pcr-err`; the family read by `nb-unpack32`, and
   anything but 1 is `pcr-not-unix`;
2. a four-byte cell zeroed and a length cell holding 4;
   `getsockopt(fd, SOL_SOCKET, SO_PEERPIDFD, cell, lencell)`; `-ENODATA` (61)
   is `pcr-no-peer`; `-EINVAL` (22) goes to step 4 with no inode; any other
   negative return is `pcr-err`; a returned length other than 4 is `pcr-len`
   after the descriptor is closed, a guard only a mutant reaches, since the kernel writes back the smaller of its four bytes and the body's four (LXSOCKCOREC:1869-1870, `:1885`);
3. on the pidfd: `nb-sys-fstatfs-type`, and anything but `PID_FS_MAGIC`
   0x50494446 is `pcr-err` 95, `E257`'s answer for a kernel without pidfs
   (`lib/lowering/tal/sys.chiral:2009-2012`); `nb-sys-fstat-ino` gives the
   inode; a negative return from either is `pcr-err`; the pidfd is closed on
   every path out of this step;
4. a twelve-byte cell zeroed and a length cell holding 12;
   `getsockopt(fd, SOL_SOCKET, SO_PEERCRED, cell, lencell)`; a negative return
   is `pcr-err`; a returned length other than 12 is `pcr-len`; a uid or gid of
   0xffffffff is `pcr-no-peer`; otherwise three `nb-unpack32` reads at 0, 4
   and 8 make `pcr-r` with the inode, or `pcr-gone` with the uid and gid when
   step 2 answered `-EINVAL`.

The constants: `SOL_SOCKET` 1, `SO_PEERCRED` 17, `SO_PEERPIDFD` 77
(LXASMSOCKETH:9, `:30`, `:136`, FD-237).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | A separate crossing, or a field of each acquisition's result | RESOLVED: separate, on `Sock` | `docs/arcs/parts/sys-face-SF5.md:318` (q13): folded into `AccR` it serves one acquisition of three and leaves a client unable to ask who listens |
| 2 | What stops a tether's `Sock` yielding a credential | RESOLVED: Shape B, the family read in the body | `sock-connect` and E129's AF_INET connect return the same `ConnR` and `Sock` (`lib/ports/sock.port:63`, `:69`); the per-protocol refusal is `docs/arcs/parts/shrednet-SN13.md:376`; §4 |
| 3 | The family through `getsockname` or `SO_DOMAIN` | RESOLVED: `getsockname` with a requested length of 2 | LXSOCKETC:274-298, `:2086-2110`, LXAFUNIXC:352, `:1226`, `:1803-1840`, LXSOCKETH:191 pin every step; `SO_DOMAIN` is read in `sk_getsockopt`, unpinned |
| 4 | Whose cells the kernel writes | RESOLVED: the body's own, each fresh, every byte written before the call; no caller `Bytes` at any seat | E298's law (`docs/elements/catalog.md:729`); sys-face G2 (`docs/arcs/sys-face-arc.md:75`); `lib/lowering/tal/bytes.chiral:772` |
| 5 | The `Sock` on the refusal arms | RESOLVED: on every arm, six since FD-237 | the custody law (`lib/ports/sock.port:5-10`); the getsockopt read leaves the socket valid, so the arm returns it; `docs/banks/attack-position.md:243` (772, 775) |
| 6 | A short returned length as an errno or its own arm | RESOLVED: its own arm, `pcr-len` | one code, one meaning (`docs/banks/attack-position.md:236`, 393 and 252); a length is no errno |
| 7 | The pid, given reuse | RESOLVED: the pidfd's pidfs inode is the name, carried on `pcr-r` beside the pid; the pid is the number the peer had in the reader's namespace while the crossing read it, a report, and `pcr-gone` carries none | `SO_PEERPIDFD` binds the connect-time `struct pid` and refuses once it has no task (FD-237, LXSOCKCOREC:1863-1893, LXFORKC109:2097); the inode is one per `struct pid` per boot under pidfs (FD-150), read as systemd reads it (SDPIDFDUTIL:288-300) and as `E257` names a run; WLSERVERC:646-655; SSHAGENTC:1995-2004 reads no pid. The ⚑ at this file's end records the limit this replaces |
| 8 | Which ids the kernel reports (effective or real) and how they read across user and pid namespaces | RESOLVED: effective uid and gid, translated through the reader's user namespace, an unmapped id reading as the overflow id; the pid through the reader's pid namespace, 0 when the peer has no number there. The value carries each as delivered and the extern's comment states it | FD-237: LXSOCKCOREC:1665-1671, LXUSERNS7:997, LXPIDC109:485-501 |
| 9 | `SO_PASSCRED` | RESOLVED: unreachable. The body names one option constant, takes no option argument, and no `setsockopt` crossing exists; a row adding one reopens the autobind and `SCM_PIDFD` classes | `docs/arcs/parts/sys-face-SF5.md:318`; FD-206 (`records/findings.md:6067`); `docs/banks/attack-position.md:249` |
| 10 | The `SN1` index on `PeerCredR` | RESOLVED: none | `E341` indexes the data under `lib/protocol/shrednet/` (`docs/elements/catalog.md:772`); `sock.port`'s sums carry none, E339's `RecvFdR` included. The credential is a kernel fact, carried as delivered in both forms |
| 11 | Who carries the credential into a connection, beside the party's mark | DEFERRED(`shrednet/SN40`) | the skeleton's "two ends" (`docs/arcs/shrednet-arc.md:208`); the mark stays the identity (`records/author-calls.md:793`). No consumer is owed for this crossing to be complete: it is correct and gated alone |
| 12 | The protocol columns | RESOLVED: `stream-protocol`, `pool-bus-protocol`, `connection-protocol`; never `tether-protocol` | `docs/arcs/parts/shrednet-SN13.md:376`; `docs/arcs/parts/shrednet-SN14.md:305`; the edit lands with whichever of this element and `E379` builds second |
| 13 | The pidfd returned, or its inode | RESOLVED: the inode, as a value; the body closes the pidfd on every path | §4 Shape D. A returned pidfd is authority over the peer (LXPIDFDSEND:200) that no extern consumes; the `Sock` keeps the same `struct pid` (LXAFUNIXC:762, `:1663`, `:1694`, `:1736-1737`), so a row that acts on the peer reads `SO_PEERPIDFD` itself and checks the inode against this one |
| 14 | How "connected" is held, since the kernel answers any socket | RESOLVED: by the porttype. `Sock` is minted only on `conn-r`, `acc-r` and `sp-ok`, each a connected socket; a listening socket is `LSock`, which the seat refuses; a received descriptor is an `Fd` and `adopt-fd` mints an `Fd`. The kernel's no-peer answer keeps its own arm, `pcr-no-peer`, for a seat added later | `lib/ports/sock.port:19-20`, `:34`, `:37`, `:44`, `:63`, `:69`, `:72`, `:74`; `lib/ports/fd.port:33`; a handle forged from an integer is `E262`'s (the sweep). FD-237: the `SO_PEERCRED` arm tests no family or state and a listener answers its own `listen`-time credentials (LXSOCKCOREC:1848-1861, LXAFUNIXC:811-812) |
| 15 | The kernel's sentinels: pid 0, uid and gid 0xffffffff, the overflow id, `ENODATA`, `EINVAL` | RESOLVED: `ENODATA` and a uid or gid of 0xffffffff are `pcr-no-peer`; `EINVAL` from `SO_PEERPIDFD` is `pcr-gone`; pid 0 stays a field value on `pcr-r`, where a stored peer makes it mean only "no number in this namespace"; the overflow id stays a field value, named in the extern's comment, because no read tells it from a real id | FD-237: LXSOCKCOREC:1666, `:1876-1877`; LXFORKC109:2097-2098; `cred_to_ucred` writes -1 only with no `cred`, and `init_peercred` stores the pid and the `cred` together (LXAFUNIXC:762-763). One meaning per arm, `docs/banks/attack-position.md:236` |

No NEEDS-AUTHOR.

**Owed research, before the SPEC.** Each is a question about the outside world
for a `research` run; none changes the shape, and none blocks the SPEC (§7).

- **R1.** `net/core/sock.c` at `v6.12.109`, `sk_getsockopt`'s `SO_PEERCRED` arm:
  which ids it reports, how a uid or gid with no mapping in the reader's user
  namespace reads, how a pid invisible in the reader's pid namespace reads, what
  it writes for a length below or above twelve, and what it answers on an
  `AF_INET` socket. Also `include/uapi/asm-generic/socket.h` for the numbers of
  `SOL_SOCKET` and `SO_PEERCRED`, which the body needs as constants and the tree
  has not pinned.
- **R2.** `SO_PEERPIDFD` (and `SCM_PIDFD`, LXSOCKETH:181): what it returns, its
  first kernel, whether the pidfd names the connect-time `struct pid` so a
  reused number cannot meet it, and whether FD-150's inode applies to it.
- **R3.** `include/linux/bpf-cgroup.h`'s `BPF_CGROUP_RUN_PROG_GETSOCKOPT`: what
  a cgroup program may change in the result, and how `bpf_bypass_getsockopt`
  exempts `SO_PEERPIDFD`.
- **R1 and R2 answered** by `records/findings.md` FD-237 (2026-11-22); R2's
  `SCM_PIDFD` half was not read and this crossing does not reach it. R3 stays
  owed and changes no arm: on `AF_UNIX` a cgroup program is bypassed for
  `SO_PEERPIDFD` (LXAFUNIXC:983-987) and runs on `SO_PEERCRED`, so what it may
  rewrite reaches the pid, uid and gid and not the inode.
- **R4.** Prior art, unpinned: systemd's peer-pidfd read in
  `src/basic/socket-util.c` and its users, and the D-Bus
  `GetConnectionCredentials` `ProcessFD` key in dbus-broker and dbus-daemon:
  whether each carries the pidfd, its inode, or both beside the pid. Queries
  run in `records/findings.md` with no match: `getpeerpidfd`, `ProcessFD`,
  `PidRef`.
- **R5.** `kernel/exit.c` at `v6.12.109`: whether `SO_PEERPIDFD` succeeds on a
  peer that has exited and is not yet reaped (FD-237 leaves it unsettled).
  Either answer is a correct arm, since a zombie keeps its number. Measured by this design's audit on the sandbox's 6.12.115 (§7): it succeeds, with the inode it answered while the peer ran, and fails `EINVAL` once the peer is reaped; the source reading in `kernel/exit.c` stays owed as an `FD` row.
  G1 reaps its peer before the read, so it answers `pcr-gone` under either reading; the SPEC may add an unreaped row answering `pcr-r`.

## The position sweep: Shard 7, the crossing

Every class of `docs/banks/attack-position.md:228-259`, as it reaches this
crossing. The four classes this crossing adds are appended to the shard's
table at `:260-263`. Two classes the revisit adds are not in the bank yet, the sentinel id (CWE-289) and the descriptor a read installs (775, 403): the shard sits mid-file, and the bank's convention for a mid-file shard puts new classes in a "continued" section at its end (§7). Three have no row in [[bug-classes]]: the reused
pid (CWE-386), a credential from a medium that has none (CWE-290) and the sentinel id (CWE-289); CWE-346
is there (`docs/definitions/bug-classes.md:495`).

| class | CWE | today | how this shape holds it |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | `nb-poll`'s count (PRB-177) | construction: each cell is the body's own, at the length the body passes (4 with a request of 2, 4 with 4, and 12), never a caller's argument |
| the kernel writes into a cell held as immutable, or a shared copy | 471 | PRB-195 | construction: no `Bytes` reaches a written seat; the extern takes only the `Sock` |
| an extern declared at a type that differs from the routine | 686, 843 | `E262`, `N70` | `enforcement/N70`'s extern table takes the new row; the gate's rows read each arm the body builds |
| a value forged from an integer at a handle type | 822, 843 | `E262`'s probe P1 | the `Sock` is linear and threaded; the pid comes back as `I64` and is no handle |
| an argument truncated at the crossing | 197, 681 | | the fd and four constants; each returned word read unsigned at 32 bits into `I64` |
| a string without its terminator | 170, 158 | | does not reach: no string crosses |
| a kernel error read as a value, or one code with two meanings | 393, 252 | | type: `pcr-err` carries the errno, `pcr-len` the length, `pcr-not-unix` the family; each meaning its own arm |
| a shared value read twice | 367 | | does not reach: the cells are private to the body |
| a call the effect row did not grant | 862 | | the effect row (`E39`); per protocol, `E261` over SN13's columns |
| a far-side result built at the wrong tag or field order | 843 | PRB-190 | `lowering-and-emit/LE41`; until it lands, the gate reads every arm by its fields |
| a socket file left on disk; an abstract name reachable by any local process | 459, 284 | | `sys-face/SF5`'s path guard; this crossing binds nothing |
| one failed call ends the endpoint | 400 | | every arm returns the `Sock` |
| an error arm consuming a handle without closing it | 772, 775 | PRB-228 | every arm returns the `Sock` |
| a control of another type carrying a descriptor (`SCM_PIDFD`) | 775 | named limit in `shrednet/SN3` | unchanged: this row adds `getsockopt` alone, so the tree still has no `setsockopt` |
| **added:** a pid read after the process it named has exited, so the number names another process | 386, 367 | | construction: `pcr-r` carries the pidfd's pidfs inode, one per `struct pid` per boot (FD-150), read from a pidfd bound to the connect-time object (FD-237); `pcr-gone` carries no pid; `pcr-r`'s pid is a report of the number at the read |
| **added:** an id the kernel translates to one placeholder for every principal it cannot name (the overflow id for an unmapped uid or gid, pid 0 for a process outside the reader's pid namespace), read as one party | 289 | | named limit: each id is carried as delivered and the extern's comment states that the overflow id cannot be told from a real one; a pid of 0 still has its inode |
| **added:** a descriptor the kernel installs as a side effect of a read (`SO_PEERPIDFD` installs the pidfd whatever length it copies) | 775, 403 | | construction: the body passes a length of 4, the kernel installs it close-on-exec (LXFORKC109:2048), and the body closes it on every path; a full descriptor table is `pcr-err` with the `Sock` |
| **added:** a credential taken as the current holder's, when it names who connected: a socket passed by descriptor or across `fork` keeps the connector's, and a socketpair's names its creator on both ends | 367, 346 | WLSERVERC:646-655 | named limit, stated in the extern's comment and gated by the socketpair row: the value is the connect-time fact (LXUNIX7:325, LXAFUNIXC:1663, `:1694`, `:1736-1737`), and a client's names whoever called `listen`, as of that call (LXAFUNIXC:812, `:1694`) |
| **added:** a credential read from a socket that has none (an IP socket) and taken as identity | 290, 1390 | | construction: `pcr-not-unix` before any credential read; per protocol, `tether-protocol` never lists the crossing (SN13 q15); the party's mark stays the identity (`records/author-calls.md:793`) |
| **added:** an option that autobinds an unbound unix socket to an abstract name (`SO_PASSCRED`) | 284 | | construction: one option constant, no option argument, no `setsockopt` crossing; a row adding one reopens this class |
| a credential refused or rewritten by a hook above the process (an LSM, a cgroup getsockopt program) | | LXSOCKETC:2355-2357, `:2376-2379` | named limit: the host kernel and its administrator are trusted at rung 1 (`docs/definitions/trust-boundary.md:122-128`); a refusal arrives as `pcr-err`; what a program may rewrite is R3, and on `AF_UNIX` it is bypassed for `SO_PEERPIDFD` (LXAFUNIXC:983-987), so it reaches the pid, uid and gid and not the inode |

The last row names a trust rung and no CWE, so it stays in this design and out
of the bank. The shard's rows at `:244-248` and `:250-258` (`SN3`'s received controls and descriptors, `SN4`'s pool) and `:259` (links opened without bound) do not reach: this crossing receives no control, maps no memory and accepts nothing; the one descriptor it gets is the row above, close-on-exec, which answers `:247`.

## 6. The mint packet

- **Elements:** one. The family read, the pidfd read, the credential read and
  the arms constrain each other (the not-unix arm exists because the family
  read precedes the credential reads, and `pcr-gone` because the pidfd read
  precedes `SO_PEERCRED`), so one element covers them.
- **Band:** `UNASSIGNED` (the arc holds no reserved block, `docs/arcs/shrednet-arc.md:16`;
  E338 and E339 drew the same).
- **Catalog row:**
  `| E<NN> | **The peer-credential crossing: sock-peer-cred reads the family through getsockname, then SO_PEERPIDFD and SO_PEERCRED, on any Sock.** lib/ports/sock.port gains PeerCredR (pcr-r pid ino uid gid, pcr-gone uid gid, pcr-no-peer, pcr-not-unix family, pcr-len len, pcr-err errno, the Sock on every arm) and the extern; nb-sock-peer-cred-t in lib/lowering/tal/sys.chiral builds a fresh 4-byte family cell with a requested length of 2, a fresh 4-byte pidfd cell with 4 and a fresh 12-byte ucred cell with 12, each zeroed, over nb-sys-getsockname (51) and nb-sys-getsockopt (55), reads the pidfd's pidfs inode through E257's nb-sys-fstatfs-type and nb-sys-fstat-ino and closes it on every path; manifest rows 51 and 55, one crossing-wraps row; no setsockopt row. The value is the connect-time credential: a passed or inherited socket keeps the connector's, a client's names who called listen, a socketpair names its creator, the inode names the peer's process for the boot, and nothing returned grants authority over it | DESIGN | Linux unix(7) SO_PEERCRED, struct ucred, getsockname, SO_PEERPIDFD, pidfs (SPEC); pinned under records/findings.md FD-206, FD-237, FD-150; numbers at .planning/sources/LXSYSTBL64.txt:63, :67 | SH |`
- **Ledger row:**
  `| E<NN> | sys-net | design | sock-peer-cred lowers: getsockname into a fresh cell, any family but AF_UNIX pcr-not-unix; getsockopt(SOL_SOCKET, SO_PEERPIDFD) into a fresh 4-byte cell, ENODATA pcr-no-peer, EINVAL pcr-gone, the pidfd's inode read under PID_FS_MAGIC and the pidfd closed on every path; getsockopt(SOL_SOCKET, SO_PEERCRED) into a fresh 12-byte cell, a returned length other than 12 pcr-len, a uid or gid of 0xffffffff pcr-no-peer, an error pcr-err, the Sock on every arm. Gate: S1 a socketpair answering the program's own pid, uid and gid and the same inode on both ends; S2 a pathname connect and accept between two processes, each side naming the other's pid and the inode of the other's own pidfd; G1 a peer that has exited and been reaped before the read answering pcr-gone with its uid and gid; F1 a full descriptor table answering pcr-err 24 with the Sock; R1 a tether Sock to the harness's loopback listener answering pcr-not-unix 2; R2 a mutant requesting 8 bytes answering pcr-len 8; a census that the getsockopt row is reached from nb-sock-peer-cred alone, no setsockopt row exists, and the program's descriptor count is unchanged across every arm; mutants: the family read removed (R1 answers pcr-no-peer), the length check removed (R2 red), the uid and gid offsets swapped (S1 red under a uid unequal to its gid), the EINVAL decode removed (G1 red), the pidfd close removed (the census red) | →shrednet/SN43 | SH |`
- **Size:** about 12 files and 850 lines, most of it gate; the pidfd read adds about 40 lines of body and 60 of gate to the figures below. Basis: E338's build
  `c0cdbb64`, 14 files and 965 insertions for two crossings (`sys.chiral` 170,
  `sock.port` 17, manifest 5, `crossing-wraps` 4, a judge of 333, a front end of
  146, three samples of 80 to 108, the E39 corpus and the region-buffer census
  touched). This row is one crossing with two helpers: `sys.chiral` about 110,
  `sock.port` about 14, manifest 2, `crossing-wraps` 1, a judge about 250, a front
  end about 120, three samples about 240, `run-tests.sh` 1, the E39 corpus row,
  and three protocol columns 3 lines if `E379` has landed.
- **Build notes for the SPEC.** R1 is answered (FD-237); G1 reaps its peer before the read, which R5's
  measurement (§7) shows answers `pcr-gone`, and an unreaped peer answers `pcr-r`. S1's mutant row needs a run whose uid differs from
  its gid; the sandbox runs as uid 0 and gid 0, so the SPEC names how the gate
  gets one. One lib-touching build at a time.
- **Doc residue:** `docs/arcs/parts/sys-face-SF5.md:164` reads "owed a row,
  unrostered" and `:399` homes the crossing "where `SN23` or `SN7` can consume
  it"; both now point at this row.
- **Related:** [[arcs/shrednet-arc]], [[banks/port]], [[banks/attack-position]],
  `sys-face/SF5`, `shrednet/SN3`, `shrednet/SN13`, `shrednet/SN14`,
  `shrednet/SN16`, `shrednet/SN40`, `memory-discipline/M16`.

Every `E#` named here is minted. Owed work names a roster row or research
question R3 to R5.

## ⚑ Revisit against FD-237, 2026-11-22

⚑ Question 7 read *"carried as the kernel's connect-time number, which grants
nothing … A misattributed report is the named limit"*, and Shape D read
*"Costs and forbids: unknown … A design cannot choose it on what the tree
holds"*. `records/findings.md` FD-237 (commit `7a38e4fb`) answers R1 and R2 on
`v6.12.109`: `SO_PEERCRED` never refuses (a socket with no stored peer answers
pid 0 and uid and gid 0xffffffff, a listener its own `listen`-time
credentials), the ids are effective and translated per reader namespace, and
`SO_PEERPIDFD` (77, since 6.5) returns a pidfd on the held `struct pid`,
refusing with `EINVAL` once it has no task and `ENODATA` with no peer. That
met question 7's named trigger. The call is now Shape B with Shape D2: the
body reads the pidfd, takes its pidfs inode as `E257` does and closes it;
`pcr-r` carries the inode beside the pid, and `pcr-gone` and `pcr-no-peer`
join the sum. §1, §3, §4 Shape D, §5's sum and body, questions 7 and 8, the
sweep's reused-pid and hook rows, and §6's catalog and ledger rows follow,
each in place; questions 13 to 15, R4, R5 and two sweep rows are new
(`records/shrednet.md` SN-14).

**What holds.** Shape B and its family read: with `SO_PEERCRED` alone an
`AF_INET` socket answers success, so FD-237 confirms the read is needed, and
its R2 gate (8 bytes answering length 8) matches the code. Questions 1 to 6
and 9 to 12, the custody law on every arm, and the protocol columns.

**Gate row S3 dropped.** It passed a socket by `E199` to a third process. A
received descriptor is an `Fd` (`E339`'s `rfd-r`) and no seat makes an `Fd` a
`Sock` (question 14), so the row cannot be built. The kernel fact it tested
stays a named limit in the sweep and the extern's comment.

**Residue, for the audit and the owners.**

1. `docs/banks/attack-position.md:260` read *"`SO_PEERPIDFD` is owed
   research"* and named the pid as unclosed; the audit rewrote it in place to this design's
   inode, and `:261`'s dropped passed-socket row with it (§7). The sentinel-id class (CWE-289) and the installed-descriptor class (775, 403) go in a
   "Shard 7, continued" section at the bank's end, with a pointer in Shard 7's head at `:136`, as Shards 4, 8 and 10 carry theirs;
   appending moves no cited line. That is a `doc-audit` of the bank.
2. R3, R4 and R5 stay owed as `FD` rows; none blocks the SPEC (§7).
3. This crossing now needs one free descriptor slot for the length of the
   call; at the limit it answers `pcr-err` 24 (gate F1).

## 7. Design audit, 2026-11-22

**PASS** after twelve FIXes, ten here and two in [[banks/attack-position]].
No author-tier FLAG. Not minted, by the dispatch. Read at `0bdeff1c` against
`records/findings.md` FD-237's pins, the built crossings `E338` and `E199`,
and the pack bundle for `shrednet/SN43`.

- **Citation truth.** The revisit's kernel lines hold in their pins:
  LXSOCKCOREC:1665-1671 (effective ids, -1 with no `cred`), `:1848-1861` (no
  family or state test), `:1863-1893` (`ENODATA` with no peer, the install
  after the copy-out); LXFORKC109:2048 (close-on-exec), `:2097-2098`
  (`EINVAL` with no thread-group task); LXASMSOCKETH:9, `:30`, `:136`;
  LXAFUNIXC:762-763, `:811-812`, `:983-993`, `:1663`, `:1694`, `:1736-1737`;
  LXSOCKETC:2355-2357, `:2363-2364`, `:2376-2379`; WLSERVERC:646-655;
  SSHAGENTC:1995-2004; SDPIDFDUTIL:288-300. The tree's lines hold:
  `sock.port:5-11`, `:19-20`, `:33-45`, `:63`, `:69`, `:72`, `:74`;
  `fd.port:33`; `sys.chiral:206`, `:713`, `:727`, `:1289-1293`,
  `:1386-1392`, `:2009-2012`; manifest `:53-55`, `:73-75`; `crossing-wraps`
  `:49-53`; `bytes.chiral:225`, `:534`, `:772`. FIX: §2's identity row cited
  `shrednet-SN16.md:270`, which holds neither the merge nor question 10; the merge is the
  title at `:4` and question 10 is `:388`, now minted as `E385`.
- **Phantom feature.** None. No `getsockopt`, `getsockname`, `setsockopt` or
  peer-credential name is in `lib/` or `prog/`; `tools/syscall-map` names
  them only in a classifying pattern.
- **Shape honesty.** A to C answer the tether fork and D the pid fork; §4
  named one fork. FIX: its head now names both, and that D combines with
  any of A to C.
- **The revisit's shape.** `SO_PEERPIDFD` before `SO_PEERCRED` holds: the
  pid `SO_PEERCRED` reports is `pid_vnr` of the same held `struct pid` whose
  inode step 3 read, so a peer that exits between the two reads still pairs
  the two values. The pidfd is closed on every path out of step 3, and the
  only paths that hold none are the kernel's (`ENODATA`, `EINVAL`, a failed
  install or copy-out, which releases it, LXSOCKCOREC:1884-1890). FIX: a
  short returned length cannot occur while the body passes 4, now said at
  step 2. "Connected" held by the porttype holds against the built code:
  `Sock` is minted only by `conn-r`, `acc-r` and `sp-ok`; `E338`'s accept
  returns an `LSock` on `acc-err` and a fresh `Sock` on `acc-r`; `E199`
  sends an `Fd`, never a `Sock`; `adopt-fd` mints an `Fd`; every other
  `Sock` in `lib/` is threaded, none built from an integer. FIX: the
  connect-time limit missed that a client reads the listener's `listen`-time
  credentials (LXAFUNIXC:812, `:1694`); the sweep row and the catalog row
  now say so. FIX: the arms' comment now states the kernel floor, 6.9, and
  `pcr-r` covers an unreaped zombie (below).
- **Probe, one run through `tools/contain/contain.sh`** (cap 256 MB, peak
  10 MB, exit 0), Python over raw `getsockopt` on the sandbox's 6.12.115, a
  later stable than FD-237's `v6.12.109`. A live connected peer: the
  `SO_PEERPIDFD` pidfd is on pidfs (`0x50494446`) and its inode equals that
  of `pidfd_open` on the peer's pid, as gate S2 assumes. The same peer exited
  and unreaped (state `Z`): `SO_PEERPIDFD` succeeds with the same inode.
  Reaped: `EINVAL`, while `SO_PEERCRED` still reports the old pid. A
  socketpair: both ends the creator's inode. `AF_INET` both ends and an
  unconnected unix socket: `SO_PEERPIDFD` `ENODATA`, `SO_PEERCRED` pid 0 and
  uid and gid `0xffffffff`. A listener answers its own. A request of 8 bytes
  returns 8. These measure FD-237's four readings it marked "read from the
  code and not measured", on a nearby kernel; FD-237 is not edited.
- **Owed research, which blocks the SPEC.** None. R5 is answered by the
  probe for the shape and the gate: a zombie answers `pcr-r` with an inode
  that cannot be reused while it is unreaped, and G1 reaps first; the
  `kernel/exit.c` reading is owed as an `FD` row and changes no arm. R3
  touches no arm: on `AF_UNIX` a cgroup program is bypassed for
  `SO_PEERPIDFD` by the unix protocol's own hook (LXAFUNIXC:983-993), and
  what it may write over `SO_PEERCRED` sits under the rung-1 trust in the
  host kernel and its administrator; how the macro honours the bypass is
  the unread `bpf-cgroup.h`. R4 is prior art for the inode-beside-pid
  choice; question 13 rests on the tree's own authority argument.
- **Decision discipline.** Every RESOLVED cites a settled doc or a pin;
  question 11's DEFERRED names a roster row. No NEEDS-AUTHOR was answered.
- **Mint packet.** Band `UNASSIGNED` (`docs/arcs/shrednet-arc.md:16`);
  every `E#` named is minted (`E257`, `E199`, `E338`, `E339`, `E379`,
  `E385`, `E261`, `E262`, `E298`, `E341`); the roster row reads
  `designed`. The catalog row matches its sibling `E339`'s columns. One
  element holds: the arms constrain each other as §6 says.
- **Position sweep.** FIX: the shard's rows the table did not list
  (`:244-248`, `:250-258`, `:259`) are now answered as unreached. FIX: the
  installed-descriptor row is marked added, and the intro names the two
  classes not yet in the bank. FIX in the bank: `:260` rewritten in place to
  the inode and `pcr-gone`, `:261`'s passed-socket gate row dropped as S3
  was, with the client clause; the line count holds at 471. The bank's
  convention for a mid-file shard is a "continued" section at its end
  (Shards 4, 8, 10), and the last table is Shard 4's, so the two new classes
  are listed for its `doc-audit` (§6 residue 1) and not written:
  the sentinel id, CWE-289 (`CVCWECSV:250`), and a descriptor a read
  installs as a side effect, 775 (`:627`) and 403.
- **Prior art.** `SO_PEERCRED` readers pinned: libwayland (FD-206) and
  `ssh-agent` (FD-208) gate on the uid and report the pid; systemd names a
  process by its pidfd's inode (FD-150). The peer-pidfd readers, systemd's
  `socket-util.c` and the D-Bus `ProcessFD` key, are R4, unpinned.

Next: mint (`python3 tools/pack/pack.py shrednet/SN43 --mint`), then
`design-to-spec`.
