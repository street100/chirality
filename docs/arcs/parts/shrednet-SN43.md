---
row: shrednet/SN43
arc: shrednet
title: the peer-credential crossing: `getsockopt(SO_PEERCRED)` on any connected unix `Sock` (from connect, accept or a socketpair), returning the peer's pid, uid and gid as a value, the local party fact `SN23`'s insecure identity can carry on one machine. A tether has no kernel credential, so it never stands alone as identity. Its own crossing sweep: a cell the kernel writes (`memory-discipline/M16`), a pid that can be reused before it is read, and `SO_PASSCRED` refused because it autobinds an abstract name (`docs/arcs/parts/sys-face-SF5.md` §5 question 13, which ruled it a separate row, 2026-11-18)
kind: port
origin: new
req: 4
status: draft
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
  the peer's pid, uid and gid as the kernel recorded them, as a value. The same
  crossing handed a `Sock` that is no unix socket (a tether's, from
  `nb-sock-connect-in`) answers that as its own arm and never as a credential.
  It reads `SO_PEERCRED` alone; `SO_PASSCRED` stays unreachable. The cells the
  kernel writes are the crossing's own. The `Sock` comes back on every arm.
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
| the identity: a party is the mark of its self-asserted key; `SN23` merged into `SN16` | `records/author-calls.md:793`; `docs/arcs/parts/shrednet-SN16.md:270` (q10) | DESIGNED | |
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

Both use the uid as the gate and treat the pid as a report. Queries run in
`records/findings.md` with no match: `PEERPIDFD`, `sk_getsockopt`, `SO_DOMAIN`,
`getpeereid`.

## 3. The delta

The tree holds the socket's three acquisitions, the out-cell primitives, the
kernel-cell law and the protocol columns that will list the crossing. Missing:

1. the extern and its result sum on `lib/ports/sock.port`;
2. the TAL body: a family read through `getsockname` into a fresh cell, then
   `getsockopt(SOL_SOCKET, SO_PEERCRED)` into a fresh twelve-byte cell, each
   result decoded into its own arm with the `Sock` re-threaded;
3. two single-syscall helpers (`getsockname` 51, `getsockopt` 55), their
   manifest rows and one `crossing-wraps` row;
4. a gate that observes the credential against the harness's own pid, uid and
   gid across the three acquisitions, the tether refusal, and the length
   refusal;
5. the crossing's name added to three protocol columns' `(ports …)` clauses,
   whichever of this element and `E379` lands second.

**Verdict:** a real delta, one crossing.

## 4. The shapes

The fork the tree does not settle: `Sock` is one porttype for unix and IP
sockets (§2 row 1), and `SO_PEERCRED`'s answer on an IP socket is in
`sk_getsockopt`, unpinned. Something must stop a tether's `Sock` from yielding
a credential.

### Shape A: family-blind read
- **Form:** `getsockopt(SO_PEERCRED)` alone; whatever the kernel answers on any
  `Sock` becomes `pcr-r` or `pcr-err`.
- **Costs:** one syscall.
- **Forbids:** nothing at the tether. What a tether yields rests on unpinned
  kernel behaviour, and if the kernel answers success with filler values, a
  tether produces a credential, which the row forbids.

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
- **Form:** `SO_PEERPIDFD`, which the floor kernel names (LXAFUNIXC:987).
- **Costs and forbids:** unknown. What it returns, when, and whether it
  closes reuse rest on `sk_getsockopt`, unpinned (owed research R2 below).
  A design cannot choose it on what the tree holds.

Folding the read into `AccR`, `ConnR` and `SockPairR` is refused already by
`docs/arcs/parts/sys-face-SF5.md:318`.

## 5. The call

- **Chosen:** Shape B, because it holds the row's tether clause as a value on
  every path with facts the tree has pinned, and adds no type the rest of the
  socket face must follow. Shape C's check-time refusal is already held per
  protocol by `E261` (SN13 q15); inside the union, B's arm holds it.

The extern and its sum, on `lib/ports/sock.port` (spellings follow the file's
`-r`/`-err` pattern):

```
(data PeerCredR ()
  (pcr-r       (pid I64) (uid I64) (gid I64) (1 s Sock))
  (pcr-not-unix (family I64) (1 s Sock))
  (pcr-len     (len I64) (1 s Sock))
  (pcr-err     (errno I64) (1 s Sock)))
(extern sock-peer-cred (=> (1 s Sock) PeerCredR))
```

The body, in order: a four-byte cell zeroed and a length cell holding 2;
`getsockname`; a negative return is `pcr-err`; the family read by `nb-unpack32`
and anything but 1 is `pcr-not-unix`; a twelve-byte cell zeroed and a length
cell holding 12; `getsockopt(fd, SOL_SOCKET, SO_PEERCRED, cell, lencell)`; a
negative return is `pcr-err`; a returned length other than 12 is `pcr-len`;
otherwise three `nb-unpack32` reads at 0, 4 and 8 make `pcr-r`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | A separate crossing, or a field of each acquisition's result | RESOLVED: separate, on `Sock` | `docs/arcs/parts/sys-face-SF5.md:318` (q13): folded into `AccR` it serves one acquisition of three and leaves a client unable to ask who listens |
| 2 | What stops a tether's `Sock` yielding a credential | RESOLVED: Shape B, the family read in the body | `sock-connect` and E129's AF_INET connect return the same `ConnR` and `Sock` (`lib/ports/sock.port:63`, `:69`); the per-protocol refusal is `docs/arcs/parts/shrednet-SN13.md:376`; §4 |
| 3 | The family through `getsockname` or `SO_DOMAIN` | RESOLVED: `getsockname` with a requested length of 2 | LXSOCKETC:274-298, `:2086-2110`, LXAFUNIXC:352, `:1226`, `:1803-1840`, LXSOCKETH:191 pin every step; `SO_DOMAIN` is read in `sk_getsockopt`, unpinned |
| 4 | Whose cells the kernel writes | RESOLVED: the body's own, each fresh, every byte written before the call; no caller `Bytes` at any seat | E298's law (`docs/elements/catalog.md:729`); sys-face G2 (`docs/arcs/sys-face-arc.md:75`); `lib/lowering/tal/bytes.chiral:772` |
| 5 | The `Sock` on the refusal arms | RESOLVED: on all four arms | the custody law (`lib/ports/sock.port:5-10`); the getsockopt read leaves the socket valid, so the arm returns it; `docs/banks/attack-position.md:243` (772, 775) |
| 6 | A short returned length as an errno or its own arm | RESOLVED: its own arm, `pcr-len` | one code, one meaning (`docs/banks/attack-position.md:236`, 393 and 252); a length is no errno |
| 7 | The pid, given reuse | RESOLVED: carried as the kernel's connect-time number, which grants nothing: no extern in the tree acts on a process by number (§2), and a row adding one takes a pidfd, E257's route (FD-150). A misattributed report is the named limit | the row (`docs/arcs/shrednet-arc.md:211`); WLSERVERC:646-655; SSHAGENTC:1995-2004 reads no pid. If R2 pins `SO_PEERPIDFD` as a reuse-free handle on the floor kernel, that is a revisit trigger for this element |
| 8 | Which ids the kernel reports (effective or real) and how they read across user and pid namespaces | RESOLVED for the shape: the value carries the numbers as delivered, so the answer changes no arm; the meaning is owed research R1, read by the SPEC and stated in the extern's comment | LXUNIX7:325 says "credentials" and the read is `sk_getsockopt`'s, unpinned (FD-206, `records/findings.md:6073`) |
| 9 | `SO_PASSCRED` | RESOLVED: unreachable. The body names one option constant, takes no option argument, and no `setsockopt` crossing exists; a row adding one reopens the autobind and `SCM_PIDFD` classes | `docs/arcs/parts/sys-face-SF5.md:318`; FD-206 (`records/findings.md:6067`); `docs/banks/attack-position.md:249` |
| 10 | The `SN1` index on `PeerCredR` | RESOLVED: none | `E341` indexes the data under `lib/protocol/shrednet/` (`docs/elements/catalog.md:772`); `sock.port`'s sums carry none, E339's `RecvFdR` included. The credential is a kernel fact, carried as delivered in both forms |
| 11 | Who carries the credential into a connection, beside the party's mark | DEFERRED(`shrednet/SN40`) | the skeleton's "two ends" (`docs/arcs/shrednet-arc.md:208`); the mark stays the identity (`records/author-calls.md:793`). No consumer is owed for this crossing to be complete: it is correct and gated alone |
| 12 | The protocol columns | RESOLVED: `stream-protocol`, `pool-bus-protocol`, `connection-protocol`; never `tether-protocol` | `docs/arcs/parts/shrednet-SN13.md:376`; `docs/arcs/parts/shrednet-SN14.md:305`; the edit lands with whichever of this element and `E379` builds second |

No NEEDS-AUTHOR.

**Owed research, before the SPEC.** Each is a question about the outside world
for a `research` run; none changes the shape.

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

## The position sweep: Shard 7, the crossing

Every class of `docs/banks/attack-position.md:228-259`, as it reaches this
crossing. The four classes this crossing adds are appended to the shard's
table at `:260-263`. Two of them have no row in [[bug-classes]]: the reused
pid (CWE-386) and a credential from a medium that has none (CWE-290); CWE-346
is there (`docs/definitions/bug-classes.md:495`).

| class | CWE | today | how this shape holds it |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | `nb-poll`'s count (PRB-177) | construction: each cell is the body's own, at the length the body passes (4 with a request of 2, and 12), never a caller's argument |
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
| **added:** a pid read after the process it named has exited, so the number names another process | 386, 367 | | construction: no extern acts on a process by number; a row adding one takes a pidfd (E257, FD-150). Named limit: a log line may name the wrong process; R2 may close it |
| **added:** a credential taken as the current holder's, when it names who connected: a socket passed by descriptor or across `fork` keeps the connector's, and a socketpair's names its creator on both ends | 367, 346 | WLSERVERC:646-655 | named limit, stated in the extern's comment and gated by the socketpair row: the value is the connect-time fact (LXUNIX7:325, LXAFUNIXC:1663, `:1694`, `:1736-1737`) |
| **added:** a credential read from a socket that has none (an IP socket) and taken as identity | 290, 1390 | | construction: `pcr-not-unix` before any credential read; per protocol, `tether-protocol` never lists the crossing (SN13 q15); the party's mark stays the identity (`records/author-calls.md:793`) |
| **added:** an option that autobinds an unbound unix socket to an abstract name (`SO_PASSCRED`) | 284 | | construction: one option constant, no option argument, no `setsockopt` crossing; a row adding one reopens this class |
| a credential refused or rewritten by a hook above the process (an LSM, a cgroup getsockopt program) | | LXSOCKETC:2355-2357, `:2376-2379` | named limit: the host kernel and its administrator are trusted at rung 1 (`docs/definitions/trust-boundary.md:122-128`); a refusal arrives as `pcr-err`; what a program may rewrite is R3 |

The last row names a trust rung and no CWE, so it stays in this design and out
of the bank.

## 6. The mint packet

- **Elements:** one. The family read, the credential read and the arms
  constrain each other (the not-unix arm exists because the family read
  precedes the credential read), so one element covers them.
- **Band:** `UNASSIGNED` (the arc holds no reserved block, `docs/arcs/shrednet-arc.md:16`;
  E338 and E339 drew the same).
- **Catalog row:**
  `| E<NN> | **The peer-credential crossing: sock-peer-cred reads the family through getsockname, then SO_PEERCRED, on any Sock.** lib/ports/sock.port gains PeerCredR (pcr-r pid uid gid, pcr-not-unix family, pcr-len len, pcr-err errno, the Sock on every arm) and the extern; nb-sock-peer-cred-t in lib/lowering/tal/sys.chiral builds a fresh 4-byte family cell with a requested length of 2 and a fresh 12-byte ucred cell with 12, each zeroed, over nb-sys-getsockname (51) and nb-sys-getsockopt (55); manifest rows 51 and 55, one crossing-wraps row; no setsockopt row. The value is the connect-time credential: a passed or inherited socket keeps the connector's, a socketpair names its creator, and the pid grants nothing | DESIGN | Linux unix(7) SO_PEERCRED, struct ucred, getsockname (SPEC); pinned under records/findings.md FD-206; numbers at .planning/sources/LXSYSTBL64.txt:63, :67 | SH |`
- **Ledger row:**
  `| E<NN> | sys-net | design | sock-peer-cred lowers: getsockname into a fresh cell, any family but AF_UNIX pcr-not-unix; getsockopt(SOL_SOCKET, SO_PEERCRED) into a fresh 12-byte cell, a returned length other than 12 pcr-len, an error pcr-err, the Sock on every arm. Gate: S1 a socketpair answering the program's own pid, uid and gid; S2 a pathname connect and accept between two processes, each side naming the other's pid; S3 a socket passed by E199 to a third process still naming the connector; R1 a tether Sock to the harness's loopback listener answering pcr-not-unix 2; R2 a mutant requesting 8 bytes answering pcr-len 8; a census that the getsockopt row is reached from nb-sock-peer-cred alone and no setsockopt row exists; mutants: the family read removed (R1 red), the length check removed (R2 red), the uid and gid offsets swapped (S1 red under a uid unequal to its gid) | →shrednet/SN43 | SH |`
- **Size:** about 12 files and 750 lines, most of it gate. Basis: E338's build
  `c0cdbb64`, 14 files and 965 insertions for two crossings (`sys.chiral` 170,
  `sock.port` 17, manifest 5, `crossing-wraps` 4, a judge of 333, a front end of
  146, three samples of 80 to 108, the E39 corpus and the region-buffer census
  touched). This row is one crossing with two helpers: `sys.chiral` about 110,
  `sock.port` about 14, manifest 2, `crossing-wraps` 1, a judge about 250, a front
  end about 120, three samples about 240, `run-tests.sh` 1, the E39 corpus row,
  and three protocol columns 3 lines if `E379` has landed.
- **Build notes for the SPEC.** R1 before the SPEC (the two option numbers are
  constants the body needs). S1's mutant row needs a run whose uid differs from
  its gid; the sandbox runs as uid 0 and gid 0, so the SPEC names how the gate
  gets one. One lib-touching build at a time.
- **Doc residue:** `docs/arcs/parts/sys-face-SF5.md:164` reads "owed a row,
  unrostered" and `:399` homes the crossing "where `SN23` or `SN7` can consume
  it"; both now point at this row.
- **Related:** [[arcs/shrednet-arc]], [[banks/port]], [[banks/attack-position]],
  `sys-face/SF5`, `shrednet/SN3`, `shrednet/SN13`, `shrednet/SN14`,
  `shrednet/SN16`, `shrednet/SN40`, `memory-discipline/M16`.

Every `E#` named here is minted. Owed work names a roster row or research
question R1 to R3.
