---
row: shrednet/SN50
arc: shrednet
title: a dialed stream relinks after a drop: a joined route whose first hop is a dialed stream (a slot-range `nl-stream`) stays down once the stream drops, because `SN29`'s Shape M2 relinks tethers at every open and nothing relinks streams; since `SN-55` (`docs/arcs/parts/shrednet-SN18.md` §17) a joined party is never served from `peers-heard`, so its way answers `none` until a relink. Found 2026-11-22 by `SN-55` as unhomed residue
kind: law
origin: connect
req: 1, 4
status: draft
updated: 2026-11-23
---

# shrednet/SN50: a dialed stream relinks after a drop

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22 at `HEAD` `a5c4f36c`, text-level. No probe, no compiler:
every kernel reading is a line of a pinned source under `.planning/sources/`,
read in place, and every SPEC reading is the audited text.
`lib/protocol/shrednet/` does not exist, so every shrednet def named below is
SPEC text.

## 1. The obligation

- **The row:** a deployment declares the unix streams it dials as rows of data,
  and one module opens each, keeps it open across drops, and at every (re)open
  rewrites the row's previous link id to the new one in the first hop of the
  table's `joined` and `joined-gated` routes, so a joined party whose first hop
  is a dialed stream is served again once its stream is back, as `SN29`'s
  relink does for a tether (`docs/arcs/parts/shrednet-SN29.md:191-202`). A
  reconnect is a path the peer, or whoever holds the path while the peer is
  down, can drive, so the row carries that position's sweep.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], "A party is reached by
  its identity through hops and by no global name": a joined party stays
  reachable across a drop of its first stream. Requirement 1, "Two
  independently started programs exchange a typed value through a connection
  on one machine", across one of them restarting.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

- **Bank:** [[banks/wire]] holds no reconnect shard; almost none of the wire
  is built (`docs/banks/wire.md:96`). [[banks/port]] Shard 8 reads `Sock` and
  `LSock` as one wire in two protocol states (`docs/banks/port.md:259-267`).
  [[banks/attack-position]] holds the reconnect classes the tether swept
  (Shard 7 continued, `docs/banks/attack-position.md:531-558`), the local
  socket rows gated by a socket file's permission (`:241`, `:259`), and the
  routing-table classes of `SN-55` (`:612-621`), whose eclipse row names this
  row's gap as its limit (`:618`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the AF_UNIX client: guard, `socket(1, 1, 0)`, a blocking `connect`, the fd closed on failure, `ConnR` whose `conn-err` carries an empty message | `lib/lowering/tal/sys.chiral:1398-1442`, `SOCK_STREAM` without `SOCK_CLOEXEC` at `:1410`; extern `lib/ports/sock.port:82`; route `lib/lowering/tal/crossing-wraps.chiral:51` | IMPLEMENTED (`E127`, `sys-face/SF17`, `docs/arcs/sys-face-arc.md:194`) | `stream-link-connect` (`E379`, SPEC) |
| a blocking unix connect waits while the listener's queue is full: `timeo` from the socket's send timeout (`LXAFUNIXC:1574`), `-EAGAIN` and, when `timeo` is nonzero, `unix_wait_for_peer` then a restart (`:1620-1626`); full means more queued than `sk_max_ack_backlog` (`:299-302`) | `.planning/sources/LXAFUNIXC.txt`, `v6.12.109` | kernel | |
| a nonblocking unix connect completes inside the call: `-ECONNREFUSED` for a socket not listening or shut (`:1614-1618`), `-EAGAIN` on a full queue with `timeo` 0 (`:1620-1622`), else the socket connected before return (`:1694-1697`); no pending state exists, and a self-connect is eliminated by refusing a listening socket (`:1634-1635`) | the same | kernel | |
| `stream-link-connect`: `sock-connect`, then `node-link-stream` at `slot` `true`, the slot range | E379 SPEC `:192-194`; `docs/arcs/parts/shrednet-SN14.md:283` | DESIGNED (`E379`, blocked on `syscall-custody/SC10`) | nothing built |
| `node-link-stream` at `slot` `true` takes `next-link`, 1 to 65534; at `false` `next-local`, from 65535; neither range issues a closed link's id again | E357 SPEC `:193` | DESIGNED (`E357`) | |
| the wake closes a link only on `rs-closed`, `ss-closed` or an error; no silence bound on `nl-stream` | E357 SPEC `:214`; `docs/arcs/parts/shrednet-SN29.md:300` (question 8, L1 on `nl-tether` alone) | DESIGNED | |
| link ids in two ranges: the slot range for a link another node's declared route may name as an onward step, the local range for every other link; a link re-opened after a drop takes a new id, so a declared route naming the old one stops serving | `docs/arcs/parts/shrednet-SN18.md:378` (decision 11) | DESIGNED, ruled by design | |
| a joined party never served from `peers-heard`: while its route's first link is absent its `w-peer` way answers `none` and the fold goes on | `docs/arcs/parts/shrednet-SN18.md:324-326`, decision 4 `:371`; E381 SPEC §13 `:957-965` | DESIGNED (`E381`) | |
| the hear admits a party only on a stream this node dialed, tested as a present `nl-stream` whose id is in the slot range, one party per link, the first live entry standing | `docs/arcs/parts/shrednet-SN18.md:348`, §17 `:1417-1428`; E381 SPEC `:239-240`, §13 `:973-990` | DESIGNED | |
| `SN-55`'s residue 1: a joined route over a dialed stream stays down until the table is rebuilt; G3's and G16's readings pin the denial | `docs/arcs/parts/shrednet-SN18.md:1474-1477`; E381 SPEC `:1040-1042` | the gap | |
| the tether's relink: `hop-table-relink (old) (new)` rewrites a first hop `hop-tether old` to `hop-tether new` in `joined` and `joined-gated`, structurally, no comparator called; `tether-relink-ways` rewrites `w-tether old` | E403 SPEC `:533-536`, `:579-580`, §2 `:97-99` | DESIGNED (`E403`, SPEC audited) | `tether-step`'s connecting arm (`:597-600`) |
| reconnect pacing: a wait in beats from one beat doubling to a cap of 1024, halved once per whole cap span a link stayed up before the doubling, each try put off by a per-row constant share from byte 0 of the node's own party digest and the row's declared id | `docs/arcs/parts/shrednet-SN29.md:299` (question 7), §12 `:739-797`; E403 SPEC `:577-578` (`tether-wait-after`, `tether-share-of`, `tether-put-off`), `:556-557` (`tether-backoff-cap` in `tether.chiral`) | DESIGNED | |
| the silence bound's def in `hop-table.chiral`, moved there because `port-gate` judges every global a composite loads, so a module the wake reads must cross nothing | E403 SPEC `:103`; E379 SPEC row C `:88` | DESIGNED | |
| the local beat: `beat-canon-local` is `beat-fixed 2`, 4 ms, for stream and bus | E347 SPEC `:67`, `:160` | DESIGNED | |
| the peer credential: `sock-peer-cred` on any `Sock`, `pcr-r pid ino uid gid` or `pcr-gone uid gid` for a unix peer; on a client the credential is the listener's, copied at connect (`LXAFUNIXC:1694`) | E386 SPEC `:18-30`; non-goal "no carrier of the credential into a connection" (`:40-41`) | DESIGNED (`E386`) | nothing |
| the path guard: an empty path, 108 bytes or more, or a NUL refused before a socket opens | `nb-sa-un-ok-t`, `lib/lowering/tal/sys.chiral:1521`, called first at `:1400` (`E338`) | IMPLEMENTED | `nb-sock-connect-t`, `nb-sock-listen-t` |
| the canonical profile is the most hardened | `records/author-calls.md:605`, `:612` | ruled | |

**Prior art.** libp2p keeps a disconnected peer in its table and reconnects,
the fix that `SN-55` took as the joined entry standing (FD-247,
`records/findings.md:6920`, PRUNSTER22:1253-1254). Reconnect pacing is FD-248
(`records/findings.md:6932`: gRPC, grpc-go, Kubernetes, go-libp2p, WireGuard,
AWS) and FD-250 (`:6958`, route flap damping, RFC 2439, RFC 7196, RIPE-580),
which `SN29` question 7 already leans on; this row reuses that rule at the
local beat and adds no pacing claim. A reconnect that checks the peer is the
one it reached before is SSH's trust on first use and libp2p's dial verifying
the remote peer's key; neither is pinned. A grep of `records/findings.md` for
"trust on first use", "TOFU", "known_hosts", "redial" and "unix ... reconnect"
found no row (2026-11-22). That survey is owed `research`; decision 10 leans
on `E386`'s reading and the canonical ruling, never on it. ⚑ *Audit
2026-11-22, unpinned:* OpenSSH's `ssh_config(5)` (man.openbsd.org, read
2026-11-22) gives `StrictHostKeyChecking` four settings that map onto Fork P:
`yes` never adds a key and refuses a changed one, *"maximum protection
against man-in-the-middle (MITM) attacks"*, forcing *"the user to manually
add all new hosts"* (P3); `accept-new` adds a new key and refuses a changed
one (P2); `no` adds and lets a changed key proceed (P1); `ask`, the default,
asks before adding and refuses a changed one. Every setting but `no` refuses
a changed peer. The pin is owed with the survey. ⚑ *Pinned 2026-11-22, `records/findings.md` FD-251, which corrects the reading of line 77: libp2p's dial checks a peer id the dialer names in advance (P2PTLS:78, GOP2PUPG:23), no pinned source checks a server against the identity its first connect saw, and PostgreSQL's `requirepeer` (PGLIBPQ:2137-2146) is a client checking a declared server uid on a unix socket for this row's attack, a spoof listener while the real one is down (PGRUNTIME:1975-1980). Trust on first use is the fallback where nothing is known beforehand, at the cost of a hijacked first contact locking the honest peer out (RFC7435:122-123, RFC7469:1169). Question 10 was ruled on it, §7.*

## 3. The delta

Once §2 is subtracted:

1. **A dial the wake can call.** `E127`'s connect blocks while the peer's
   queue is full (`LXAFUNIXC:1620-1626`), so a redial from inside the loop
   stalls every link's beat while a peer stops accepting. It also opens
   without `SOCK_CLOEXEC` and drops the errno (`sys.chiral:1410`). No
   nonblocking unix connect exists.
2. **Declared dial rows and their state.** Nothing declares a stream dial,
   keeps it, notices its drop, paces its retries, or maps a row to the id it
   opens at. `E379`'s `stream-link-connect` is one call that answers one id.
3. **The relink for a stream.** `hop-table-relink` rewrites `hop-tether`
   alone, and `tether-relink-ways` the way list's `w-tether`. A stream's
   joined route names its first link as `hop-peer`; a `w-peer` way names a
   party, so the way list needs no rewrite.
4. **The heard adjacency after a relink.** The hear's dialed test reads the
   slot range. If a relinked stream takes the local range (§4 Fork R), the
   test refuses a party heard on a stream this node dialed.
5. **The pacing helpers' home.** They sit in `tether.chiral`, which names the
   tether crossings, so a stream module importing them would load those
   crossings into every stream program and `port-gate` would refuse it
   (E379 SPEC row C `:88`).
6. **The reconnect's peer.** A redial reaches whoever holds the path at that
   moment, and so does a first dial; nothing checks it is the peer the row declares. ⚑ *Said until 2026-11-22: "the peer the row reached before"; the ruling at `records/author-calls.md:827` makes the first connect a checked one too (§7).* ⚑ *2026-11-23, by `records/author-calls.md:834`: every unix dial, `E379`'s `stream-link-connect` included, goes through one checked connect whose result type carries the check (§8).*

**Verdict:** a real delta. `SN29`'s relink, the joined entry standing
(`SN-55`) and the pacing rule are built in design and are reused; what is
missing is the stream side of each.

## 4. The shapes

Five forks, each decided against the tree.

### Fork H: where the dial state lives, and in which element

- **Shape H1, folded into `E403`'s `tether.chiral`.** A third `Tether` arm
  names a path. Costs: the module names the tether crossings, so a stream
  program loading it fails `port-gate` under `stream-protocol` (E379 SPEC row
  C `:88`, P7 `:80`), which `SN13`'s narrowing forbids
  (`docs/arcs/shrednet-arc.md:181`). Forbids nothing H3 needs.
- **Shape H2, folded into `E379`'s `stream-link.chiral`.** Costs: `E379` is
  the protocols element, blocked on `syscall-custody/SC10`; a state machine,
  a new crossing and a credential check land in an element whose gate judges
  the narrowing alone. Forbids building the relink before `SC10`.
- **Shape H3, a new module in the stream column, its own element.**
  `lib/protocol/shrednet/stream-dial.chiral`, `SN29` Shape T2's place for
  establishment state (`docs/arcs/parts/shrednet-SN29.md:226-232`), a linear
  value beside the table. Costs: one module, one gate, `E379`'s stream
  column gaining two crossings. Forbids a tether program carrying stream
  state, and a stream program loading tether crossings.

### Fork C: the connect

- **Shape C1, `E127` as built.** Fails §3 item 1: a peer that stops accepting
  holds the wake.
- **Shape C2, one nonblocking call.** `socket(1, SOCK_STREAM | SOCK_NONBLOCK |
  SOCK_CLOEXEC, 0)`, the path guard first, one `connect`: `0` answers a
  connected `Sock`; any negative return closes the socket and answers the
  errno. A unix connect has no pending state (`LXAFUNIXC:1620-1622`,
  `:1694-1697`), so no finish call and no deadline. Costs: one TAL body, one
  sum, one extern; syscalls 41 and 42 exist.

### Fork R: the id a relink takes

- **Shape R-slot, every open in the slot range.** Keeps the hear's dialed
  test as written. Costs: each reconnect spends one of 65534 ids for the
  table's life; a peer at the path that accepts and drops each link ends the
  slot range, and with it every later dialed stream and bus, in about 75
  hours at the fastest connect question 7 allows (65534 × 1025 beats × 4 ms
  = 268,689 s, 74.6 hours; recomputed by the audit), for one row; `N` rows
  at hostile paths end it `N` times sooner.
  `SN29` question 19 refused the same for a dialed tether at about 50 days
  (`docs/arcs/parts/shrednet-SN29.md:311`). The new id buys no onward step:
  no declared route can name an id fixed by drop timing.
- **Shape R-local, the first open in the slot range, every relink in the
  local range.** Decision 11's own test: the slot range is for a link another
  node's declared route may name, and a relinked id is named by none, since a
  declared route names this node's ids by open order and a relinked id
  depends on when the peer dropped (`docs/arcs/parts/shrednet-SN18.md:378`).
  The first open stays nameable, as `stream-link-connect` is, under decision
  11's own condition that ids are stable across runs only when links open in
  the same order: a row whose peer is down at start opens later, at whatever
  slot id is next. Costs: §3 item 4, the hear's dialed test refusing a
  relinked stream. ⚑ *Audit 2026-11-22:* this is `SN29` Shape M4's stream
  analogue, which `SN29` question 6 declined for tethers
  (`docs/arcs/parts/shrednet-SN29.md:298`) because under M2 no other node's
  route names a tether at all (question 16, `:308`); decision 11 gives a
  dialed stream the slot range so that one may, which is the difference.

### Fork A: the heard adjacency on a relinked stream

- **Shape A1, the limit.** A relinked stream serves joined routes alone; its
  party is refused at the hear. Costs: a denial for a party nothing joined,
  on a stream this node chose; it contradicts §17's own reason for the test,
  that the node chose the peer and the dial completed
  (`docs/arcs/parts/shrednet-SN18.md:1417-1422`).
- **Shape A2, the link records that this node dialed it.** `nl-stream`
  carries the fact, set by its maker from its origin (a first dial in the slot
  range, a redial in the local range, an accept in the local range), and the
  hear's dialed test reads it in place of the id's range. Costs: one field at
  every `nl-stream` pattern in `E357`'s three modules and samples, and the
  maker's `slot Bool` widened to an origin for streams; all SPEC text, nothing
  built. Forbids a slot-range id on an accepted stream and a dialed fact on an
  accept, by the origin's three arms.

### Fork P: what a redial checks of its peer

- **Shape P1, nothing.** A redial trusts whoever holds the path, as the first
  dial does. Costs: the class of §3 item 6: while the honest listener is down,
  a process of another uid that binds the path, in a shared directory between
  the honest peer's unlink and its bind, takes the joined route's traffic, and
  the `insecure` party is self-asserted, so the party in the route checks
  nothing until `shrednet/SN33`.
- **Shape P2, the peer's uid equal to the row's first connect's.** After each
  connect `sock-peer-cred` reads the listener's credential (`LXAFUNIXC:1694`,
  `E386`); the first success records the uid, a later one with another uid is
  refused, its socket closed, a failure. Costs: `E386` before this element,
  `sock-peer-cred` in the stream column. Forbids a reconnect reaching a peer
  of another uid. A same-uid process passes, and on Linux a same-uid process
  can already read and trace the peer, so the check stops at the trust
  domain's edge. ⚑ *Audit 2026-11-22:* a squatter already at the path at the
  row's first connect is the uid recorded, and the honest peer is refused
  after it until the dialer restarts. ⚑ *Withdrawn 2026-11-22 by the author's ruling of (b) at `records/author-calls.md:827`: no first connect records a uid. No pinned source checks a server against the identity its first connect saw (FD-251).*
- **Shape P3, a uid declared in the row.** Checks the first dial too. Costs:
  the deployment writes a number it may not know before the peer runs, and a
  peer reinstalled under a new uid is refused until the row changes. ⚑
  *Audit 2026-11-22: said until now, "the first dial's trust is `E379`'s,
  outside the reconnect this row adds"; this module makes its own first
  dial (`stream-dial-step`'s down arm at the declared id), so that cost does
  not hold.* **Chosen 2026-11-22 by the author, (b) at `records/author-calls.md:827`.** The first cost is answered by who writes the row: a local unix dial's deployer writes both ends' rows, so the peer's uid is known (FD-251 measured §6), and the uid is the one the peer holds at `listen` (§7). PostgreSQL's `requirepeer` is this shape (PGLIBPQ:2137-2146).

## 5. The call

**Chosen:** H3, C2, R-local, A2, and P3 by the author's ruling (question 10, `records/author-calls.md:827`; ⚑ *said until 2026-11-22: "P2 pending the author"*). Each is the one the tree's settled
decisions leave standing: `SN13`'s narrowing keeps stream establishment out of
the tether module; the wake never waits (`SN9`; E357 SPEC `:214`); decision
11's own test places a relinked id in the local range; §17's reason for the
dialed test holds of a redial; and the canonical profile is the most hardened
(`records/author-calls.md:605`, `:612`), so the reconnect does not re-trust the
path.

The module, `lib/protocol/shrednet/stream-dial.chiral`, holds this sketch, for
the SPEC to fix with `E342`'s names:

- `StreamDial ((t CryptoForm))`: `(stream-dial (path Str) (declared (refine
  I64 (<= 0))) (peer-uid (refine I64 (>= 0))))`, `peer-uid` the uid the peer holds at its `listen` (§7; ⚑ *field added 2026-11-22 by `records/author-calls.md:827`*) (⚑ *audit 2026-11-22: said `(<= -1)`, against question 4's
  and §6's "below 1"; no link takes 0, since `next-link` starts at 1*), `stream-dial-crypto-form` `insecure` per `E341`. A
  deployment declares its dials as a `(List (StreamDial t))` of literals; a
  `Str` is a manifest literal (`lib/surface/syntax.chiral:34`).
- the dials held, a linear vector, one entry per row, each holding its path,
  declared id, declared peer uid and share (⚑ *said until 2026-11-22: "recorded uid (`none` until the first connect)"*), and a
  state: down (its previous id, the instant of its next try, its wait, and its last failure as a `(Maybe DialFail)`, §7) or up
  (its link id, the instant it came up, its wait).
- `stream-dial-open`: the node's own `(Party party-crypto-form)` and the rows
  to the vector, each row down at its declared id, next try 0, wait 0; a row
  whose path the guard would refuse, whose declared id repeats, or whose peer uid is above 4294967295 (no credential carries one: `E386` reads the uid as 32 bits, E386 SPEC `:339`), refused by
  index, nothing opened.
- `stream-dial-step`, at `now`, the vector and the table, each entry in order,
  `s` the local plan's span:
  - down, `now >= next-try`: `sock-connect-now path`; an errno is a failure `df-errno`;
    a `Sock` goes to `sock-peer-cred`, and a uid on `pcr-r` or `pcr-gone` equal to the row's `peer-uid` passes, the first connect included; another uid closes the `Sock`, the failure `df-wrong-uid` carrying the uid seen; every other arm closes it, the failure `df-no-cred` (⚑ *2026-11-23, §8: the connect and the uid check are one crossing, `sock-connect-now path peer-uid` answering a `DialedSock` only on the uid-equal arm; `sock-peer-cred` and `df-no-cred` leave the step*) (⚑ *said until 2026-11-22: "a uid equal to the
    recorded one, or the first, passes, and any other answer closes the `Sock`, a failure"*); a passing
    `Sock` goes to `node-link-stream` at origin dial (slot range) when `prev`
    is still the declared id, else at origin redial (local range); made, the
    relink rewrites `hop-peer prev` to `hop-peer id` and the entry goes up
    with `since now`; refused, the `Sock` is closed, the failure `df-link`. A failure, recorded as the entry's last:
    `wait' = wait-after(wait, 0)`, `next-try now + put-off(wait', share) · s`.
  - up: `hop-table-link link` answering none (the wake closed it) goes down
    with `prev link`, `wait' = wait-after(wait, (now - since) / (cap · s))`,
    `next-try now + put-off(wait', share) · s`.
  - answering the vector, the table, and the least `next-try` over down
    entries as `(Maybe I64)`.
- `stream-dial-close`: nothing to close but the vector; up links are the
  table's.

`hop-table.chiral` gains the stream arm of the relink and, by `E403`'s
revisit, the pacing helpers and the cap. `E357`'s `nl-stream` gains the dialed
fact and `E381`'s hear reads it. `lib/ports/sock.port` gains `sock-connect-now`
and its sum; `sys.chiral` its body. ⚑ *2026-11-23, §8: and the porttype `DialedSock` with `sock-of-dialed`; `E357`'s stream maker moves to `sock-link.chiral`, its dial origins carrying the `DialedSock`.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where dial state lives | RESOLVED: H3, `stream-dial.chiral`, a linear value beside the table, its own element | `SN13`'s narrowing (`docs/arcs/shrednet-arc.md:181`), enforced by `port-gate` over every loaded global (E379 SPEC row C `:88`, P7 `:80`); establishment is the caller's (`docs/arcs/parts/shrednet-SN7.md:392`, decision 23; `SN29` Shape T2, `shrednet-SN29.md:226-232`) |
| 2 | The connect | RESOLVED: C2, `sock-connect-now (=> Str ConnNowR)`, `ConnNowR` `(cn-sock (1 s Sock))`, `(cn-err (errno I64))`, the errno positive as `SendFdR`'s; `SOCK_STREAM \| SOCK_NONBLOCK \| SOCK_CLOEXEC` (526337, E403 SPEC `:363`); the guard `nb-sa-un-ok` first, a refused path `cn-err 22` with nothing opened; every negative connect closes the socket | a unix connect completes inside the call or fails (`LXAFUNIXC:1614-1622`, `:1694-1697`), so `SN29`'s start and finish collapse to one call; `-EAGAIN` on a full queue is a failure paced like any other, never a wait. The resulting `Sock` is nonblocking, which `E356`'s link crossings already assume (`MSG_DONTWAIT`, E356 SPEC `:19-26`). `E127` keeps the blocking path for its callers. ⚑ *2026-11-23, §8 (`records/author-calls.md:834`): `sock-connect-now (=> Str I64 ConnNowR)` takes the declared uid, reads `SO_PEERCRED` after the connect, and `ConnNowR` is `(cn-sock (1 d DialedSock))`, `(cn-err (errno I64))`, `(cn-wrong-uid (seen I64))`; `E127`'s path leaves every shrednet column* |
| 3 | The id a relink takes | RESOLVED: R-local; the first open of a row takes the slot range, every later open the local range | `docs/arcs/parts/shrednet-SN18.md:378`, decision 11's test; `SN29` question 19 refused a slot-range reconnect for the drain (`shrednet-SN29.md:311`), here about 75 hours at the cap and the local beat |
| 4 | Joined routes before the first open | RESOLVED: each row declares an id below 1, distinct across rows, which no link ever takes; the program builds the joined route's first hop as `hop-peer` at it, and the first open relinks it | `SN29` Shape M2 (`shrednet-SN29.md:191-202`) with its declared ids moved below the slot range: a tether's declared id may equal a live stream's, harmless because `w-tether` serves only the tether arm (E381 SPEC `:212-215`), while a stream's would share the `hop-peer` arm with a live dialed stream and route to it. The router answers `none` for an absent first link (`docs/arcs/parts/shrednet-SN18.md:324-326`), so a row not yet up denies and never misroutes. `hop-table-read` checks no first link's presence (`:331-339`) |
| 5 | The relink | RESOLVED: keyed by arm and id: `hop-peer old` to `hop-peer new` for a stream, `hop-tether old` to `hop-tether new` for a tether, every other hop and field passed through | ids are table-wide and never reused, but a tether's declared id (1 to 65534) may equal a live stream's slot id, so a relink matching the id alone would rewrite a tether route at a stream's relink. `E403`'s def (E403 SPEC `:533-536`) gains the arm; owed by `E403`'s SPEC revisit, since nothing is built |
| 6 | The heard adjacency on a relinked stream | RESOLVED: A2. `nl-stream` records whether this node dialed it; `node-link-stream` takes an origin of three arms (dial: slot range, dialed; redial: local range, dialed; accept: local range, not dialed); the hear's dialed test reads the record and the arm, the slot-range test retired | §17's reason, the node chose the peer and the dial completed (`docs/arcs/parts/shrednet-SN18.md:1417-1422`), holds of a redial; A1 would refuse a stream this node chose. Owed: revisits of `E357`'s SPEC (the field and the origin, E357 SPEC `:193`), of `SN18` §17 and decision 11's wording, and of `E381`'s SPEC (the test at `:239-240`, §13 `:973-977`, G9's readings) |
| 7 | Pacing | RESOLVED: question 7's rule at the local plan's beat, its share taken over `\|declared\|` since a stream row's id is below 1 (`tether-share-of` multiplies the signed id, E403 SPEC `:578`): one beat (4 ms) doubling to 1024 beats (4,096 ms), halved once per whole cap span up, the share `(d + 37 · \|declared\|) mod 256`; one cap def for both media | `docs/arcs/parts/shrednet-SN29.md:299`, §12; FD-248, FD-250. The helpers and `tether-backoff-cap` move to `hop-table.chiral` under link names, the reason question 12 moved the bound there (E403 SPEC `:103`); owed by `E403`'s SPEC revisit. A local peer draws at most one connect per 1025 local beats, about 4.1 s |
| 8 | A connect deadline | RESOLVED: none | a unix connect has no pending state (question 2); `SN29` question 8's deadline exists for a TCP handshake |
| 9 | When a stream counts as dropped | RESOLVED: when the wake has closed it, on `rs-closed`, `ss-closed` or an error (E357 SPEC `:214`); the step reads the link's absence through `hop-table-link` | the tether's up arm (E403 SPEC `:601-603`) |
| 10 | What a redial checks of its peer | RESOLVED by the author, 2026-11-22: P3, (b) at `records/author-calls.md:827`. Each row declares `peer-uid`, the uid the peer holds at `listen`, and every connect, the first included, passes only on `pcr-r` or `pcr-gone` carrying that uid; another uid is refused on its own arm, `df-wrong-uid` with the uid seen, every other arm on `df-no-cred`; each refusal closes the `Sock` and is paced as a failure. P2 is withdrawn; the socket directory is deployment practice and the design does not check it (§7). ⚑ *Said until 2026-11-22: "NEEDS-AUTHOR: P2, the uid the row's first connect recorded, or P3, a uid the row declares"*. ⚑ *Said until the audit of 2026-11-22: "RESOLVED: P2 … P3 is weighed and declined: the first dial's trust is `E379`'s and outside the reconnect"* | the ruling at `records/author-calls.md:827`, on FD-251 (PostgreSQL's `requirepeer`, PGLIBPQ:2137-2146; go-libp2p's expected peer id, GOP2PUPG:23; SSH `yes`, SSHCFG5:2041-2044). Below, as written for the call: refusing a changed uid is settled by the canonical profile (`records/author-calls.md:605`, `:612`), and every `StrictHostKeyChecking` setting but `no` agrees (§2 prior art, unpinned). Between P2 and P3 the cited rulings point at the more hardened P3, the decline's one ground is false (this module dials its own first connect), and P3 costs the deployment a number, so the choice is the author's. A client's credential is the listener's at connect (`LXAFUNIXC:1694`; `docs/banks/attack-position.md:261`). `E386`'s non-goal (no carrier into a connection, E386 SPEC `:40-41`) holds under either: the uid stays in the dial entry or its row. ⚑ *2026-11-23, §8: the comparison moves into `sock-connect-now`'s body, whose `DialedSock` exists only on the uid-equal arm; `E386`'s floor helper is read, its `sock-peer-cred` is not called, and `DialedSock` carries no credential, so the non-goal holds* |
| 11 | A stream whose peer stops sending without closing | DEFERRED(`E357`) | not a drop, so no relink; `SN29` question 8 keeps the silence bound on `nl-tether` and leaves a stalled local stream to `E357` and the socket file (`shrednet-SN29.md:300`); the asker's retry moves to the next way (`docs/arcs/parts/shrednet-SN18.md:369`, F1) |
| 12 | Other nodes' onward steps through a relinked stream | RESOLVED as decision 11's named limit | a declared onward id names the first open's slot id, which never returns (`docs/arcs/parts/shrednet-SN18.md:378`); a step learned at run time would be `shrednet/SN22`'s introduction, which revisits this question if it needs one |
| 13 | The wake's timeout beside a tether module | RESOLVED: the program hands the wake the least of `stream-dial-step`'s and `tether-step`'s instants | the wake takes one `(Maybe I64)` (E357 SPEC `:214`; E403 SPEC §7) |
| 14 | `E127`'s and `E379`'s own exposure | DEFERRED(`E379`, `sys-face/SF17`), reported to each | `stream-link-connect` blocks at a full queue (`LXAFUNIXC:1620-1626`) wherever a program calls it in its loop: `E379`'s revisit names it or routes its connect through question 2's crossing. `E127` opens without `SOCK_CLOEXEC` and drops the errno (`sys.chiral:1410`), `sys-face/SF17`'s (`docs/arcs/sys-face-arc.md:194`), the classes `SN29` question 14 reported for `E129`. ⚑ *2026-11-23: `E379`'s half RESOLVED by `records/author-calls.md:834` (§8): `stream-link-connect` dials through `sock-connect-now` with a declared uid and never waits; SN-78's named limit ends* |
| 15 | The stream column | DEFERRED(`E379`) | `stream-protocol` and `connection-protocol` gain `sock-connect-now` and `sock-peer-cred`, and `stream-dial.chiral` joins their imports, as `SN29` question 13 did for the tether column; `E379`'s revisit of its stream clause. ⚑ *2026-11-23, §8: `sock-connect-now` and `sock-of-dialed` join the columns at `E379`'s own build and `sock-connect` leaves them; `sock-peer-cred` never joins; `E408`'s build adds the `stream-dial` import alone* |

No question needs the author: question 10 was ruled (b) at `records/author-calls.md:827`. ⚑ *Said until 2026-11-22: "One question needs the author: question 10".*
⚑ *Said until the audit of 2026-11-22: "No question needs the author."*

## The position: Shard 7, a reconnect to a path whoever holds it answers

The redial is `SN29`'s reconnect path at a unix path. Shard 7's local rows
assume a socket file's permission gates who connects (`:241`, `:259`); here the
dialer is the one connecting, and its peer is whoever holds the path when the
redial fires, which is exactly when the honest peer is down. The tether's
reconnect rows (`:552`, `:558`) and `SN-55`'s routing-table rows (`:618-619`)
apply. Each is cited into `CVCWECSV`.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a flapping peer drawing a connect per beat | 799 (`:651`), 406 (`:351`) | no stream redial | construction: question 7's rule at the local beat, so no hold-and-drop pattern beats one connect per 1025 beats (`shrednet-SN29.md` §12), and rows dropped together dispersed by the per-row share; gate: the backoff rows against mutants dropping the halving and the share |
| a peer dropping each link to spend the slot range, until no stream or bus can be dialed | 770 (`:622`), 410 (`:355`) | the slot range holds 65534 ids for the table's life (`docs/arcs/parts/shrednet-SN18.md:378`) | construction: every relink takes the local range, so a row spends one slot id at its first open alone (question 3); gate: a relinked id at or above 65535 and `next-link` unmoved, against a mutant passing origin dial |
| a blocking connect stalling every link's schedule | 1088 (`:761`) | `E127` waits while the queue is full (`LXAFUNIXC:1620-1626`) | construction: one nonblocking call, `-EAGAIN` a failure (question 2); gate: a stream link's missed beats unchanged while a row dials a listener whose queue is full, against a mutant without `SOCK_NONBLOCK` |
| a squatter binding the path while the honest listener is down, taking the joined route's traffic | 923 (`:695`), 290 (`:251`) | nothing checks a reconnect's peer | construction: the peer's uid equal to the row's declared `peer-uid` at every connect, the first included, a mismatch refused on `df-wrong-uid` (question 10, ruled at `records/author-calls.md:827`); gate: a squatter of another uid refused at the first connect and at a redial, against a mutant checking the first connect's uid in place of the declared one and a mutant dropping the check; limit: a same-uid process passes, at the trust domain's edge; a squatter of another uid that holds the path keeps the row down, a denial and never a capture; a uid 0 declaration admits every uid-0 process that reaches the path (§7); the `insecure` party is self-asserted until `shrednet/SN33`. ⚑ *2026-11-23, §8: held by type, the dial origins taking a `DialedSock` that only the uid-equal arm of `sock-connect-now` mints.* ⚑ *Said until 2026-11-22: "the peer's uid equal to the first connect's … under P2 the first dial trusts the path's permission as `E379` does, and a squatter present at it is the uid recorded, the honest peer refused after"* |
| a joined party captured through `peers-heard` while its stream is down | 346 (`:304`), 290 (`:251`) | held by `SN-55` | construction, unchanged: a joined party is never served from `peers-heard` (`docs/arcs/parts/shrednet-SN18.md:371`); the denial now ends at the relink, bounded by the row's wait; limit: whoever holds the path can keep it down, a denial and never a capture |
| the heard room filled through relinks | 770 (`:622`), 410 (`:355`) | the hear admits one party per dialed link (`:348`) | construction: a relink replaces a closed link, whose entry the hear's drop removes first (`:351-355`), and the dialed record is set only by this module's and `E379`'s dials (question 6), so the room fills only as far as this node's own live dials; gate: an accepted stream still refused, a relinked one admitted |
| a dialer's descriptor inherited across `exec` | 403 (`:348`) | `E127` opens without `SOCK_CLOEXEC` (`sys.chiral:1410`) | construction: question 2's socket passes `SOCK_CLOEXEC`; `E127`'s own is `sys-face/SF17` |
| a socket leaked on a refused connect or a refused peer | 775 (`:627`) | | construction: every negative connect and every uid refusal closes the socket |
| a missing path, a peer not listening and a full queue read alike | 252 (`:218`) | `E127`'s `conn-err` carries an empty message | construction: the errno on `cn-err` (`ENOENT`, `ECONNREFUSED`, `EAGAIN`); each paces the same, and the gate reads them apart |
| a path chosen by bytes a peer sent | 941 (`:702`) | | construction: a dial's path comes from declared rows alone; gate: a census that `sock-connect-now` is named only in `stream-dial.chiral`; limit: the constructor stays open until `enforcement/N54`. ⚑ *2026-11-23, §8: the census names two defs, `stream-dial-try` and `E379`'s `stream-link-connect`, whose path is its caller's argument* |
| a path the kernel reads past its end, or an abstract name no permission gates | 130 (`:113`), 284 (`:245`) | | construction: `nb-sa-un-ok` before the socket (`E338`), and `stream-dial-open` refusing the row by index so a bad row is never retried |
| a peer that stops sending without closing, holding a dead joined route | 400 (`:345`), 404 (`:349`) | E357 SPEC `:214` | limit: no drop, no relink (question 11); `E357`'s, the socket file gating who the peer is |

No class the sweep found is missing from [[bug-classes]] by name. The squatter
row's CWE 923 is new to the bank, which gains these rows at its end.

## 6. The mint packet

- **Elements:** one. The crossing exists for the module (no other consumer
  needs a nonblocking unix dial), and the credential check, the relink's
  stream arm and the dial rows constrain each other through one step. The
  pieces in other elements are revisits of SPECs nothing has built: `E403`
  (the helpers' home and the relink's arm), `E357` (the dialed record and the
  maker's origin), `E381` with `SN18` (the hear's test), `E379` (the stream
  column). Each is owed before this element's SPEC, and none folds this row
  into its element: `E403` is AF_INET under `tether-protocol`, `E381` crosses
  nothing, `E379` is blocked on `SC10`.
- **Band:** `UNASSIGNED`; the arc holds none
  (`docs/decisions/decision-lane-split.md`).
- **Depends on:** `E357`, `E381`, `E403` (each with its revisit above), `E379`,
  `E356`, `E347`, `E385` (the party digest for the share), `E386` (the
  credential), `E338` (the guard, built), `E341`. It builds after all of them. ⚑ *2026-11-23, §8: it builds in two stages, the floor after `E386` and before `E357`, the module after `E403`.*
- **Catalog row:** (⚑ *2026-11-22, by `records/author-calls.md:827`: the row and the ledger row said "refusing a uid unequal to the row's first connect's" and "the peer's uid against the first connect's"; both now carry the declared uid, the gate the first-connect squatter and its mutant*) (⚑ *2026-11-23, by `records/author-calls.md:834`: the row below predates §8; the catalog and ledger rows owe its re-spelling, `sock-connect-now` taking the uid and answering `DialedSock`, `sock-of-dialed`, the check in the body, two stages*)
  `| E<NN> | **The stream dial: a deployment's declared unix dials opened, kept open across drops and relinked, over a nonblocking AF_UNIX connect.** lib/ports/sock.port gains ConnNowR (cn-sock with a Sock, cn-err with the errno) and sock-connect-now; lib/lowering/tal/sys.chiral its fused body over nb-sys-socket (41) and nb-sys-connect (42): the path guard first, socket(1, SOCK_STREAM, SOCK_NONBLOCK and SOCK_CLOEXEC), one connect, the socket closed on every error; one crossing-wraps row, no syscall row. lib/protocol/shrednet/stream-dial.chiral, CryptoForm-first per E341: StreamDial (a path, a declared id below 1, distinct across rows, and the peer's declared uid at listen), the dials held (down with its last failure, up), stream-dial-open refusing a guarded path, a repeated id or a uid above 32 bits by index, stream-dial-step dialing a due row, reading the peer's uid through sock-peer-cred at every connect, the first included, and refusing a uid unequal to the row's declared one on its own failure arm, making the first open's link in the slot range and every later one in the local range, relinking hop-peer from the row's previous id to its new one in joined and joined-gated, and pacing on SN29 question 7's rule at the local beat; stream-dial-close. hop-table.chiral: the relink keyed by arm and id. Gate: a joined route served at a dial's first id, then after the peer restarts at a relinked id at or above 65535, next-link unmoved, the old id never issued; the backoff's intervals at shares 0 and 128 and the halving after cap spans up; a stream link's beats unbroken while a row dials a full queue; a peer at the declared uid admitted at the first connect, and a squatter of another uid refused at the first connect and at a redial, each read on the wrong-uid arm with the uid seen; a party heard on a relinked stream admitted and one on an accepted stream refused; guarded paths and a repeated id refused by index; descriptors back to base; the start descriptor's FD_CLOEXEC; a census that sock-connect-now is named only in stream-dial.chiral; mutants: the relink removed, the relink taking the slot range, the relink matching an id on any arm, the halving and the share each removed, SOCK_NONBLOCK dropped, the uid check removed, the check made against the first connect's uid in place of the declared one, the dialed record ignored, the guard removed | DESIGN | Linux net/unix/af_unix.c unix_stream_connect, pinned at v6.12.109 (LXAFUNIXC:1574, :1614-1635, :1694); docs/arcs/parts/shrednet-SN29.md Shape M2 and question 7; FD-247, FD-248, FD-250, FD-251 under records/findings.md; unix(7) SO_PEERCRED (LXUNIX7:325); records/author-calls.md:827 | SH |`
- **Ledger row,** appended after the ledger's last row:
  `| E<NN> | sys-net, shrednet-stream-dial | design | the stream dial: one nonblocking AF_UNIX connect crossing (sock-connect-now, ConnNowR) with the path guard; stream-dial.chiral's declared rows, held dials, open, step, close, backoff at the local beat, the peer's uid against the row's declared uid at every connect, the first included, a mismatch on its own arm, the first open in the slot range and every relink in the local range, the relink of hop-peer first hops; hop-table.chiral's relink keyed by arm. Gate as the catalog row | →shrednet/SN50 | SH |`
- **Size:** about 650 lines over 10 files, basis the precedents. The body
  and sum about 70 (`nb-sock-connect-t` is 45 lines, `sys.chiral:1398-1442`,
  and this adds the flags and the errno); `sock.port` about 10;
  `crossing-wraps` 1; `stream-dial.chiral` about 170 (`E403`'s
  `tether.chiral` is about 300 with a connecting state, listeners and a room
  this module lacks); the relink's arm about 10; the gate's phase script,
  judge and subjects about 380 (`E403`'s 450 for more rows). The floor edit
  is in `prog/compiler.prog`'s closure, so generations are owed as `E386`'s
  are (E386 SPEC `:507-509`). Size L.
- **Probes the SPEC owes:** K1 a nonblocking connect to a listening path
  answers 0 and the `Sock` sends; K2 to a missing path `ENOENT`, to a closed
  listener's stale file `ECONNREFUSED`, each socket closed; K3 to a listener
  whose queue is full (`listen(128)`, 129 pending, `LXAFUNIXC:299-302`)
  `EAGAIN` with no wait; K4 the socket's `F_GETFD` and `F_GETFL`; K5 whether
  the suite can bind a listener under a second uid (root in the VM,
  `setpriv`), which question 10's gate row needs; K6 `sock-peer-cred` on the
  client end naming the listener's uid. The errno values are owed pins. ⚑ *2026-11-23, §8: K6 reads `SO_PEERCRED` inside the crossing's body, and the floor fixtures read the uid check on its own (F6).*
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/port]],
  [[banks/attack-position]], `docs/arcs/parts/shrednet-SN18.md`,
  `docs/arcs/parts/shrednet-SN29.md`, `docs/arcs/parts/shrednet-SN43.md`.

Every `E#` named here is minted. `sys-face/SF17`, `syscall-custody/SC10`,
`shrednet/SN22`, `SN33` and `enforcement/N54` are existing rows.

### Residue for the orchestrating session

1. Owed revisits, each triggered by this design and each of a SPEC or design
   nothing has built: `E403`'s SPEC (questions 5 and 7: the relink keyed by
   arm, the pacing helpers and the cap in `hop-table.chiral`), with `SN29`
   question 12's line; `E357`'s SPEC (question 6: `nl-stream`'s dialed record
   and the maker's origin); `SN18` §17 and decision 11's wording, then
   `E381`'s SPEC (question 6: the hear's test and G9's readings); `E379`'s
   SPEC (questions 14 and 15: the stream column and its own blocking connect).
2. `sys-face/SF17` gains `E127`'s two classes, reported (question 14).
3. The bank gains the position's rows at its end, and its eclipse row's limit
   (`docs/banks/attack-position.md:618`) names this row in place of "no
   stream relink being homed".
4. Owed `research`: trust on first use for a reconnect's peer (SSH
   `known_hosts`, libp2p's dial check), unpinned. ⚑ *Discharged 2026-11-22 by `records/findings.md` FD-251.* A check of the socket directory at the listener's bind, if one is wanted, is the listen crossing's (`sys-face/SF5`), not this row's (§7).
5. `SN-60`'s record of failed ways (`records/shrednet.md:552`, item (iii))
   is keyed by link id and ends with its link, so a relinked stream starts
   with no record; that weighing is `SN18`'s when it carries the record.

## 7. The declared peer uid

The author ruled question 10 on 2026-11-22, (b) at
`records/author-calls.md:827`: each dial row declares the peer's uid, and
every connect, the first included, must match it. The ruling rests on
`records/findings.md` FD-251. Where a client can name its server in advance,
the prior art checks the answer against that name and refuses a mismatch:
PostgreSQL's `requirepeer` on a unix socket (PGLIBPQ:2137-2146), go-libp2p's
outbound dial (GOP2PUPG:23, P2PTLS:78) and SSH `yes` (SSHCFG5:2041-2044). No
pinned source checks a server against the identity its first connect saw.

**The row and the check.** `StreamDial` carries `peer-uid`, a
`(refine I64 (>= 0))`. `stream-dial-open` refuses a row whose `peer-uid` is
above 4294967295 by index, since `E386` reads the uid as 32 bits (E386 SPEC
`:339`) and such a row could never connect. After every connect that answers
a `Sock`, `stream-dial-step` calls `sock-peer-cred` (`E386`). The connect
passes only on `pcr-r` or `pcr-gone` whose uid equals `peer-uid`. Both arms
carry the connect-time credential, and `pcr-gone` differs only in that the
listener's tasks have since gone (E386 SPEC `:21-22`). The first connect of a
row is checked like every later one, and the entry records no uid of its own. ⚑ *2026-11-23, §8: the comparison is inside `sock-connect-now`, over `SO_PEERCRED`'s uid, and `stream-dial-step` calls no `sock-peer-cred`.*

**The failure arms.** A down entry keeps its last failure as a
`(Maybe DialFail)`, `none` before its first try. `DialFail` has four arms:
`(df-errno (errno I64))`, the connect's errno; `(df-wrong-uid (seen I64))`,
a listener under another uid, carrying the uid it showed; `df-no-cred`,
`sock-peer-cred` on any other arm; and `df-link`, `node-link-stream`
refused. Every arm closes the `Sock` and is paced by question 7's rule. ⚑ *2026-11-23, §8: three arms; `df-no-cred` is retired, a credential read that fails being an errno on `df-errno`.* A
mismatch therefore never reaches `node-link-stream` and spends no link id,
in either range. It is retried at the row's wait, because a squatter can
leave and the honest peer return. The mismatch has its own arm so that the
program and the gate tell a squatter apart from an absent peer without
reading an errno. Whether a mismatch climbs the response ladder of
`records/author-calls.md:819` to `:822` is for
`docs/arcs/alarm-response-arc.md` to decide; this row supplies the arm it
would read. The SPEC fixes the names with `E342`'s.

**P2 withdrawn.** No first connect records a uid. The call's recommendation
kept (a) as a possible second row form once a profile can admit one
(`records/author-calls.md:827`). The ruling took (b) alone, and this design
carries no second form.

**The uid is the listener's at `listen`.** The kernel stores the credential
when the peer calls `listen` (LXAFUNIXC:812) and copies it to the client at
connect (`:1694`). unix(7) states the same: the credentials are those *"in
effect at the time of the call to"* `connect`, `listen` or `socketpair`
(LXUNIX7:325). `peer-uid` is therefore the uid the peer held when it called
`listen`, and a peer that drops to another uid afterwards is still seen at
the first. The bank already names this reading as a limit
(`docs/banks/attack-position.md:261`). It has two consequences, and the
deployment writes the row knowing both. A peer that must listen before it
drops privileges is declared at its uid before the drop. A supervisor that
binds the socket and keeps it across the peer's restarts closes the squatting
window (FD-251 measured §4 (iii), SDSOCKET5:478), but the uid that called
`listen` is then the supervisor's, so such a row declares the supervisor's
uid.

**One uid, several parties (CVE-2020-15257).** containerd-shim checked that a
caller had effective uid 0. Its socket was abstract, so containers sharing
the host's network namespace reached it, and a container's root with reduced
privileges passed the check (GHSA15257:8). The fix denied abstract sockets.
This design is already in that shape: the path guard refuses an abstract name
before a socket opens (`nb-sa-un-ok-t`, `E338`;
`docs/banks/attack-position.md:241`). Every dial therefore reaches a
pathname, and which processes can bind it is decided by the mount namespace
and the directory's modes. What the case still teaches holds here: a uid
names one party only where one uid is one party. A row declaring 0 admits
every uid-0 process that can reach the path, a container's reduced-privilege
root included. The design does not refuse a declared 0, and the reason is a
principle. The check governs the crossing (`PRINCIPLES.md:84-86`), and the
kernel attests nothing finer there than the listener's uid at `listen`.
Refusing 0 would not make that attestation finer. It would forbid every peer
that a root process or a root supervisor listens for. The canonical profile's
hardening (`records/author-calls.md:605`, `:612`) comes from declaring a
dedicated uid: the row form makes that possible and the deployer writes it.
The declared-0 breadth is a named limit beside the same-uid one. An identity
finer than a uid is the party's mark, `shrednet/SN33`.

**The check's own code.** snapd's owner check was itself the vulnerability
(CVE-2019-7304, GHSA7304:8). The gate answers with two mutants, the check
removed and the check made against the first connect's uid in place of the
declared one, which the first-connect squatter row (read on `df-wrong-uid`)
and the declared peer admitted at the first connect convict. ⚑ *2026-11-23, §8: the check-removed mutant edits the crossing's body; the first-connect mutant becomes the step retrying with the uid a `df-wrong-uid` showed.*

**The fourth shape: a socket directory only the trusted uid can write.**
PostgreSQL's first remedy is a socket directory with *"write permission only
for a trusted local user"* (PGRUNTIME:1986-1988). XDG holds the runtime
directory to the same rule (XDGBASEDIR:224-225), and Linux enforces it for
pathname sockets (LXUNIX7:220). The design names this as deployment practice
and does not check it, on three grounds.

1. The dial's port is the connect, and what is governed there is who
   answered (`PRINCIPLES.md:84-86`). Any uid that a writable directory would
   let bind the path is already refused at the crossing by `peer-uid`.
   Checking the directory from the dial side would refuse no peer that the
   uid check passes, except an honest peer at the declared uid whose
   directory is too open, and refusing that peer stops no capture.
2. What the directory buys is availability: a squatter under another uid
   cannot hold the path, so the honest peer can bind it. Binding is the
   listener's crossing, where the directory is chosen. A check there, if one
   is wanted, belongs to `sys-face/SF5`.
3. A dialer can read the directory's modes only on a path it resolves again
   at connect, which is the check-before-use form (CWE 367, `CVCWECSV:322`).
   The uid read is a fact about the connected socket itself.

PostgreSQL offers the two remedies separately (PGRUNTIME:1998-2000), and
neither excludes the other.

**The position, continued.** These classes extend §The position's table,
each cited into `CVCWECSV`.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a squatter already at the path at the first connect, recorded as the peer, the honest peer then locked out (trust on first use's hijacked first contact, RFC7435:122-123, RFC7469:1169) | 923 (`:695`), 290 (`:251`) | P2 as designed recorded it | construction: `peer-uid` checked at the first connect; gate: a first-connect squatter refused on `df-wrong-uid`, against a mutant checking the first connect's uid |
| a squatter of another uid holding the path while the honest peer is down | 400 (`:345`), 923 (`:695`) | | construction: refused on `df-wrong-uid` at each try, paced at the row's wait, no link id spent; limit: a denial until the path is freed, never a capture; the directory that would keep it out is deployment practice and `sys-face/SF5`'s |
| one uid standing for several parties, uid 0 across containers (GHSA15257:8) | 290 (`:251`) | | construction: no abstract name (`E338`'s guard), so reach is by pathname; limit: a declared 0 admits every uid-0 process that reaches the path |
| a listener's uid changed after `listen`, read as its current uid | 367 (`:322`) | the bank's limit (`docs/banks/attack-position.md:261`) | limit: `peer-uid` is the uid at `listen` (LXUNIX7:325, LXAFUNIXC:812); the row is declared at that uid, a supervisor's when one listens; a listening socket handed to another process keeps its creator's uid, the bank's same limit |
| the credential check itself wrong (GHSA7304:8) | 290 (`:251`) | | gate: the check-removed and first-connect-uid mutants, the declared uid admitted at the first connect |

## 8. One checked dial, carried in the link's type

The author ruled on 2026-11-23 at `records/author-calls.md:834`: one checked
unix dial that every dial goes through; `:827`'s declared-uid check carried in
the dialed link's type, so an unchecked dialed link cannot be built; `E379`'s
`stream-link-connect` rewritten on that dial with no unchecked path left, tests
included; the build order between `E379` and `E408` reordered to fit.

**What the language holds.** Measured on shredtower at `6ef8c27c` and
`0e8130c7`, probes T1 to T5 (`records/probes/session-74287982-sn50dial.tar.xz`).

- A porttype is an opaque linear atom with no constructor
  (`lib/surface/parse.chiral:36`). No pure def makes one from another value:
  T1 (an `I64` returned as a `Sock`) and T5 (a `Sock` given where the field is
  another porttype) are each refused `load: type mismatch`.
- A pure `->` extern may not return a linear porttype: *"a minted capability
  must cross (`=>`)"* (`lib/typing/diag.chiral:442`, T3). An unwrap from one
  porttype to another is therefore a crossing.
- A `(cat A)` module binds no crossing (`lib/module/loader.chiral:283-303`;
  E357 SPEC `:80` Q1f, row C `:92`). `hop-table.chiral` is one, so its stream
  maker cannot unwrap.
- A data whose open constructor has a linear porttype field is built only from
  a value of that porttype (T4b runs, T5 is refused).

**What it does not hold.**

1. Signature agreement, `enforcement/N28` (`docs/arcs/enforcement-arc.md:582`,
   open). A program that re-types an extern name `erase.chiral` lowers to
   `nb-id` mints any porttype from an integer: T2c,
   `(extern backend-open (=> I64 Sock))`, compiles and runs. `N46`, which
   would refuse an `extern` in a `.chiral` or `.prog` (`:600`), is specced as
   `E335` and unbuilt. The re-typed name is a crossing in no protocol column,
   so under every `(profile …)` form `port-gate` refuses it (E379 SPEC row C,
   `:88`). Outside a form it stays `N28`'s.
2. Kept constructors, `enforcement/N54` (`:608`, open). `nl-stream` and
   `hop-table` can be built by any module. E357's C3 census holds the second
   today (E357 SPEC `:1094-1097`).
3. Where a number came from. No type says a uid is a deployment's literal.

**The axis.** The body that connects and reads the credential is B: bare
system calls the language cannot type. The crossing's declared result is where
A governs it, a `DialedSock` only on the arm where the uid matched, and the
floor's mutants are the evidence that the body does what the type says, which
is C's job (`docs/definitions/axis-typeability.md`, "C, the supervisory
bridge"). The kernel makes one crossing enough. A nonblocking unix connect
completes inside the call or fails (LXAFUNIXC:1620-1622, `:1694-1697`), and
the credential it copies is the listener's at `listen` (`:812`, `:1694`;
LXUNIX7:325). That is a fact about the connected socket, read without
resolving the path again.

### Fork T: what carries the check

- **T-witness.** The crossing answers a `Sock` beside a linear witness, and the
  dial origins take the witness. Fails: the witness is not bound to its
  socket, so one checked dial's witness pairs with an accepted `Sock`.
- **T-seal.** The check stays in `stream-dial.chiral` over `E386`'s
  `sock-peer-cred`, and a sealing crossing mints the carrier from a `Sock`.
  Fails: the seal admits any `Sock` unless it checks, and a check on an
  accepted socket reads the connecting client's uid (LXAFUNIXC:1663), so an
  accepted stream from a client of the declared uid seals as dialed.
- **T-connect.** One crossing connects, checks and mints. `sock-connect-now`
  takes the path and the declared uid and answers a `DialedSock`, a new
  porttype, only when the listener's uid equals it. Taken.

The link holds a `Sock`, which every link crossing takes, so the `DialedSock`
is unwrapped once:

- **U-maker.** In `hop-table.chiral`'s maker. Refused by the `(cat A)` fence.
- **U-link.** `nl-stream` holds a sum of the two and the wake unwraps at its
  first touch. Every `nl-stream` pattern in `E357`'s three modules, `E381`,
  `E403` and the samples changes, and `hop-table-close` must also unwrap.
- **U-move.** The stream maker moves to `sock-link.chiral`, which already
  crosses and is one of the three modules that may build the table (E357 C3).
  Its dial and redial arms unwrap with `sock-of-dialed`, a `=>` crossing
  lowered to `nb-id` as `adopt-fd` is (`lib/ports/fd.port:33`,
  `lib/lowering/tal/erase.chiral:166`), and record `dialed` `true`. The accept
  arm takes a `Sock`. Taken: one def moves, no pattern changes, and no def
  anywhere takes a plain `Sock` and records it dialed.

### The shape

- **`lib/ports/sock.port`:** `(porttype DialedSock)`, a connected,
  nonblocking, close-on-exec unix stream whose listener held the declared uid
  at `listen`; `ConnNowR`: `(cn-sock (1 d DialedSock))`,
  `(cn-err (errno I64))`, `(cn-wrong-uid (seen I64))`;
  `(extern sock-connect-now (=> Str I64 ConnNowR))`;
  `(extern sock-of-dialed (=> (1 d DialedSock) Sock))`. The names are free at
  `0e8130c7`; the SPEC fixes them with `E342`'s.
- **The body:** the path guard; the uid in 0 to 4294967294, else `cn-err 22`
  with nothing opened (4294967295 is the reading `E386` treats as no
  credential stored, E386 SPEC `:341`); `socket(1, 526337, 0)`; one
  `connect`; `getsockopt(SOL_SOCKET, SO_PEERCRED)` through `E386`'s
  `nb-sys-getsockopt` (E386 SPEC `:273`) into a 12-byte cell, the uid the
  `u32` at offset 4. A negative connect or credential read closes the socket
  and answers `cn-err` with the errno. A uid unequal to the declared one closes
  it and answers `cn-wrong-uid` with the uid seen. Otherwise `cn-sock`. No
  `sock-peer-cred` call: the dial needs the uid alone, and a connected unix
  client always holds the listener's credential (LXAFUNIXC:1694), so the arms
  §7 sent to `df-no-cred` do not arise.
- **`E357`:** `StreamOrigin`'s arms carry the handle:
  `(stream-origin-dial (1 d DialedSock))`,
  `(stream-origin-redial (1 d DialedSock))`, `(stream-origin-accept (1 s Sock))`.
  `node-link-stream` takes the origin, a plan and the table, lives in
  `sock-link.chiral`, and hands the origin back on refusal. The local range's
  take stays in `hop-table.chiral`, called by both makers.
- **`E408`:** `stream-dial-try` calls `sock-connect-now path peer-uid`.
  `cn-err e` is `df-errno e` and `cn-wrong-uid u` is `df-wrong-uid u`.
  `cn-sock d` goes to `node-link-stream (stream-dial-origin prev declared d)`;
  on refusal the origin's handle goes through `sock-of-dialed` to
  `sock-close`, and the failure is `df-link`. `stream-dial-uid-pass` and
  `df-no-cred` are retired, and `stream-dial-open` refuses a uid above
  4294967294. `stream-dial.chiral` names no `sock-peer-cred`.
- **`E379`:** `stream-link-connect` takes the declared uid after the path and
  calls `sock-connect-now`. `cn-sock d` goes to
  `node-link-stream (stream-origin-dial d)`: made answers
  `stream-link-connected`, refused answers `stream-link-connect-refused` with
  the `DialedSock`. `cn-err` answers `stream-link-connect-err` with the errno
  and `cn-wrong-uid` answers `stream-link-connect-wrong-uid` with the uid
  seen, each with the table. This is a first open with no redial: the
  crossing and the dial origin `E408`'s step uses, without the declared id,
  the relink and the pacing, which wait on `E403`. It never waits (E408 SPEC
  §2, K3), so SN-78's named limit ends and a program may call it in its loop.
  `stream-link.chiral` names `sock-listen`, `sock-accept`, `sock-connect-now`
  and `lsock-close`. `sock-connect` leaves every shrednet column, so under
  every protocol form the checked connect is the only unix connect a program
  can name.

### What cannot be built, and where that stops

- **By type:** a link recorded dialed, from any def. The one maker that records
  it takes a `DialedSock`, and only `cn-sock` holds one (T1, T3, T5).
- **By port set:** under every protocol form, the re-typed minting extern (T2c)
  and the unchecked `sock-connect`, neither in any column.
- **By census until `N54`:** the raw `nl-stream` and `hop-table` constructors
  (E357 C3).
- **Not held by type.** Outside a protocol form, `N28`'s forge (T2c). A uid
  learned from one connect and declared for the next, trust on first use by a
  longer road: held by construction (the step passes the held row's uid,
  `stream-link-connect` its caller's argument) and by E408's census C1 naming
  `sock-connect-now` in `stream-dial-try` and `stream-link-connect` alone,
  with MP restated as the step retrying with the uid `df-wrong-uid` showed. A
  connected `Sock` passed at `stream-origin-accept`: recorded not dialed, so
  the hear admits no party (SN-77), though a joined route may name its id. No
  protocol form can name a plain connect any longer, so this is reachable only
  outside one, where it is E357 §17's named limit. Closing it by type wants an
  accepted-socket porttype from `sock-accept`, a change to `E338`'s built
  crossing (residue 4).

### The build order

`E408`'s dependency on `E403` is not the pacing helpers alone. `E403`'s step 3
writes into `hop-table.chiral` the four pacing defs (E403 SPEC `:526`) and
`hop-table-relink` over `(Hop r)`, keyed by arm (`:533-536`), which
`stream-dial-try` calls and `E408`'s MK edits. `E357`'s SPEC names none of the
five (grep, 2026-11-23). `E403`'s step 0 waits on `E379` (`:225-227`), `E379`
now needs `E408`'s floor, and `E357`'s `StreamOrigin` names `DialedSock`. So
`E408` builds in two stages:

1. `E386`, for `nb-sys-getsockopt` and the manifest row for 55.
2. `E408` stage 1, steps 0 to 2: the floor fixtures and the floor, compiler
   source under the build rule, with Phase 198 registered on the floor's rows
   and mutants so the floor never lands ungated. Nothing else in `E408`'s
   depends list is needed.
3. `E357`, then `E381`, on row T's order as before.
4. `E379`, after `syscall-custody/SC10`.
5. `E403`.
6. `E408` stage 2, steps 3 to 6: the module, the `stream-dial` import in two
   protocol files with `E379`'s gate edits, the S rows and censuses joining
   Phase 198, the land.

`E397` follows `E379` as before. Weighed and not taken: moving the five defs
into `E357` lets `E408` build whole before `E379` and `stream-link-connect`
call a `stream-dial` def, but it reaches `E357`, `E403`'s step 3, T11, T13 and
MK, and buys nothing the crossing does not, since the check lives there.
Folding the floor into `E386` turns a read on any `Sock` into a dial.

### What the gate owes

- **`E408` stage 1:** F6: `sock-connect-now` to the run's own listener at `U`
  answers `cn-sock`; at `U + 1`, `cn-wrong-uid U` with the descriptor back;
  to `./foreign` at `U`, `cn-wrong-uid V`; at -1, 4294967295 and 4294967296,
  `cn-err 22` with nothing opened. MU becomes a floor mutant, the comparison's
  branch forced to pass, red at F6 and S4.
- **`E357` and `E379`:** a load row each, a socketpair `Sock` given at
  `stream-origin-dial`, refused `load: type mismatch`. `E379`'s E1 reads the
  errno arm; a wrong-uid row at `U + 1` is hermetic; E2's refused arm hands
  back the `DialedSock`; a mutant restoring `sock-connect` in
  `stream-link-connect` is refused at load.
- **Fixtures that made dialed streams from socketpairs** (`E357`'s P10,
  E381 SPEC `:262`, `:1207`, `:1402`, E397 SPEC `:869`, E403 SPEC `:1303`,
  E408's S1 (c) and S4 (b)): each dials a listener its subject opens, at the
  run's uid. A nonblocking connect to a listening socket in the same process
  completes inside the call (E408 SPEC §2, K1).

### The position, continued

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a dialed link made from an unchecked socket: a plain connect, a socketpair or an accepted socket given at a dial origin | 923 (`:695`), 290 (`:251`) | `E357`'s maker takes any `Sock` at `stream-origin-dial` (E357 SPEC `:193`) | type: the dial origins carry a `DialedSock` only `cn-sock` holds; gate: the socketpair load rows; limit: `N28`'s forge outside a protocol form (T2c) |
| an unchecked unix connect beside the checked one | 923 (`:695`) | `stream-link-connect` over `sock-connect` (E379 SPEC `:192-194`) | construction: `stream-link-connect` over `sock-connect-now`, `sock-connect` in no shrednet column; gate: the mutant restoring it, refused at load |
| a uid read from one connect and declared for the next | 923 (`:695`), 290 (`:251`) | | construction: the uid from the held row or the caller's argument; gate: MP restated; limit: no type says a number is a literal |
| a declared overflow uid: every peer whose uid is unmapped in the dialer's user namespace reads 65534 (E386 SPEC `:240-244`), so a row declaring it admits them all | 290 (`:251`) | | limit, beside §7's declared 0 (residue 4) |
| the one-shot dial blocking a program's loop | 1088 (`:761`) | SN-78's named limit (E379 SPEC `:363`) | construction: `stream-link-connect` over the nonblocking crossing |

**Prior art.** The fork is the shape rustc's `ErrorGuaranteed` takes: a value
nothing outside its crate can build, returned only by the function that
reported the error (FD-25 item 6, `records/findings.md:344`; RUSTSPANLIB:2842-2846,
RUSTERRGUAR:7). Here only the crossing that compared the uid returns the value
the maker takes. libpq aborts a connection during establishment when
`requirepeer` fails (PGLIBPQ:2137-2141), so a usable connection is one the
check passed. go-libp2p's upgrade refuses an outbound connection with no peer
id and hands the swarm only the upgraded connection (GOP2PUPG:146-148), both
under FD-251 (`:6971`). FD-71 (`:2667`) is the unforgeable reference this
leans on. A query of `records/findings.md` for "smart constructor",
"unforgeable", "abstract type" and "newtype" found FD-25, FD-71 and FD-156,
the last a representation result that does not bear here. Haskell 2010's
export-list abstraction stays unpinned, owed by `N54`'s design.

### Residue for the orchestrating session

1. SPEC revisits, each against this section. `E408`: two stages, the floor's
   uid argument, porttype and `sock-of-dialed`, the retired def and arm, C1 at
   two defs, C2's base set with the maker in `sock-link.chiral`, F6, MU in the
   floor, MP restated, S6's 4294967295 refused, S1 (c) and S4 (b) dialed, §5's
   order. `E357`: `StreamOrigin`'s fields, the maker moved with the origin
   handed back, `sock-link.chiral`'s crossing set, the load row, P10's
   fixtures, §17's limit narrowed to the accept half. `E379`:
   `stream-link-connect` and its result sum; at its own build `sock-connect`
   out of the columns, `sock-connect-now` in stream and connection,
   `sock-of-dialed` in every column whose composite loads `sock-link.chiral`;
   C2; `:363`'s limit retired; §13 re-read (`sock-peer-cred` never joins,
   F3's call moved off the retired def, M16 without its two NC1 rows); E1,
   E2, the wrong-uid row, the load row, the mutant. `E381`, `E397`, `E403`:
   their dialed fixtures, and `E397`'s R1 gaining the uid. `E386`: none, its
   helper read and its non-goal holding.
2. The catalog and ledger rows of `E408` (§6) and `E379`'s catalog row
   (`docs/elements/catalog.md:810`) re-spelled.
3. `SN13`'s columns and `SN14`'s file table name `sock-connect`: clerical, for
   their revisits.
4. Two forks for `records/author-calls.md`, opened by the session: an
   accepted-socket porttype from `sock-accept`, closing the accept half by
   type; and whether `stream-dial-open` and `sock-connect-now` refuse a
   declared overflow uid.
5. This design leans on `port-gate` under the forms where `N28` and `N46` are
   open: a consumer note for the enforcement lane, not dispatched from here.

## 9. DESIGN re-audit, 2026-11-23: §8

`pipeline-audit` at DESIGN level over §8 and the lines it marks ⚑, against
`records/author-calls.md:834` and `:827`, the SPECs it cites and the probe
archive. No `pack.py` bundle; nothing compiled on this VM.

- **Citation truth.** Each `file:line` re-read: `parse.chiral:36`,
  `diag.chiral:442`, `loader.chiral:283-303`, `fd.port:33`, `erase.chiral:166`;
  E357 SPEC `:80`, `:92`, `:193`, `:1094-1097`; E386 SPEC `:240-244`, `:273`;
  E403 SPEC `:225-227`, `:526`, `:533-536`, `:1303`; E379 SPEC `:88`,
  `:192-194`, `:363`; E381 SPEC `:262`, `:1207`, `:1402`; E397 SPEC `:869`;
  enforcement arc `:582`, `:600`, `:608`; LXAFUNIXC `:812`, `:1694`;
  GOP2PUPG:146-148, PGLIBPQ:2137-2141, RUSTSPANLIB:2842-2846; FD-25 item 6 at
  `:344`, FD-71 at `:2667`, FD-251 at `:6971`. The probe readings match
  `results.txt` in the archive, which also records T2's two refused forms.
  FIX: T-seal cited LXAFUNIXC `:1694` for the accepted socket's credential;
  that line is the client's copy, and the accepted socket's is `:1663`
  (`init_peercred(newsk)`). FIX: the no-credential constant was cited at
  E386 SPEC `:340-341`; it is `:341`, `:340` reading the gid.
- **Phantom feature.** No `DialedSock`, `sock-of-dialed` or `cn-wrong-uid`
  exists in code (`git grep -w`, `0e8130c7`). `adopt-fd` is the precedent for
  an `nb-id` crossing, reused and not rebuilt. `E386`'s `nb-sys-getsockopt` is
  reused.
- **Shape honesty.** Fork T's three shapes and the unwrap's three differ in
  what they bind and where they cross, each refused on a cited ground (the
  fence, the kernel's credential on each end, the pattern count), and none is
  one shape described twice.
- **Decision discipline.** Questions 2, 10, 14 and 15 carry ⚑ lines citing
  `:834`. Question 14's `E379` half is now RESOLVED by the ruling. Every
  DEFERRED names a minted element. The two new forks go to the session as
  residue 4 and are not taken here.
- **Mint packet.** `E408` is minted; the packet's catalog row is marked as
  owing its re-spelling, residue 2. Every `E#` named is minted, and `N28`,
  `N46`, `N54` and `SC10` are existing rows.
- **Position sweep.** The connect, the credential read, the mint and the maker
  are the positions §8 changes. Each class it adds has an answer (type,
  construction, gate or named limit), and the classes in §The position and §7
  keep theirs, re-pointed by ⚑ where they moved.

Two FIXes, no FLAG. **PASS.** The row stays `specced`: its SPEC owes the
revisit residue 1 names before `E408`'s step 0.
