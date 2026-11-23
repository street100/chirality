---
row: shrednet/SN29
arc: shrednet
title: the tether medium in the `insecure` form: the `w-tether` arm over the built AF_INET client (`E129`, `lib/lowering/tal/crossing-wraps.chiral:50`) and `native-protocol/N3`'s listen side, each tether site greppable as `E40` counts reveal sites (`.planning/REACH-MODEL.md:148-160`). IP routers never appear in a route
kind: port
origin: connect
req: 1, 4
status: audited
updated: 2026-11-22
---

# shrednet/SN29: the tether medium in the `insecure` form

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22 at `HEAD` `90b70eff`. No probe was run: every kernel
reading below is a line of a pinned source under `.planning/sources/`, read in
place, or is named as owed. The row's citation `crossing-wraps.chiral:50` now
names `sock-connect`; `E129`'s row is `:53`.

## 1. The obligation

- **The row:** a deployment declares its tethers as rows of data, and one
  module opens each, keeps it open across drops, and hands the hop table an
  `nl-tether` link at every (re)open. A tether row names a foreign address (a
  dotted quad and a port) to connect to or to listen at, and that address stops
  at the module: no `Hop`, `Way` or `Route` holds it, so no IP router is a hop.
  Every def that names a tether crossing sits in that module, counted by a
  census the way `secret-reveal` is the one greppable exit of `E40`
  (`lib/capability/secret.chiral:6-7`). The socket is reachable from any host
  on the network, so the row carries that position's sweep.
- **Serves:** requirement 1 of [[arcs/shrednet-arc]], "Two independently
  started programs exchange a typed value through a connection on one machine,
  and two devices exchange one over IP" (the over-IP half, `SN5`'s second run);
  and requirement 4, "A party is reached by its identity through hops and by no
  global name".
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

- **Bank:** [[banks/wire]]. Almost none of the wire is built
  (`docs/banks/wire.md:96`); its Case 14 places a tether as one edge between
  adjacent hops with the IP routers under it outside every route
  (`docs/banks/wire.md:705-712`), and Shard 6 sizes the tether's frame at
  `(1024 8)`, 1380 B (`:846`). [[banks/port]] Shard 8 reads `Sock` and `LSock`
  as one wire in two protocol states, each a porttype
  (`docs/banks/port.md:259-267`), the precedent for a third state.
  [[banks/attack-position]] Shard 7 is swept for the crossing
  (`docs/banks/attack-position.md:224-263`); its socket rows are unix-local,
  each held by a socket file's permission (`:240-242`, `:259`), and no row
  covers a socket any network host can reach. §The position below sweeps it
  and appends the rows at the bank's end.

| what exists | where | rung | reached by |
|---|---|---|---|
| the AF_INET client: `socket(2,1,0)` then a blocking `connect(fd, sa, 16)`, closing the fd on failure, `ConnR` | `lib/lowering/tal/sys.chiral:1227-1260`; extern `lib/ports/sock.port:69`; route `crossing-wraps.chiral:53` | IMPLEMENTED (`E129`, ledger `built`, `docs/elements/ledger.md:214`) | `sock-connect-in` (`lib/protocol/inet.chiral:109-114`), called by `lib/protocol/http.chiral:441`; Phase 20 asserts its refused arm (`docs/arcs/sys-face-arc.md:195`) |
| its socket opened without `SOCK_CLOEXEC` (type 1 at `sys.chiral:1230`); both error arms carry an empty message and drop the errno (`:1238`, `:1251`); `addrlen` the constant 16 whatever the argument's length (`:1243`) | the same | IMPLEMENTED | the same |
| the pure translator: `Quad`, `parse-quad`, `pack-sa-in`; `byte` keeps the low 8 bits, so an octet or a port byte above 255 wraps silently | `lib/protocol/inet.chiral:17-22`, `:33-46`, `:99-101` | IMPLEMENTED | `inet.chiral`, `http.chiral` and five samples, the whole census of `Quad` and `pack-sa-in` (grep, 2026-11-22) |
| the server half for unix sockets: `nb-sock-listen` (guard, `socket(1, SOCK_STREAM \| SOCK_CLOEXEC)`, bind, `listen(128)`, close on each failure), `nb-sock-accept` (`accept4(fd, 0, 0, SOCK_CLOEXEC)`, the `LSock` back on `acc-err`, the message empty) | `sys.chiral:1262-1402`; externs `sock.port:73-75`; routes `crossing-wraps.chiral:51-52`, `:55` | IMPLEMENTED (`E338`, `docs/elements/ledger.md:591`) | `stream-link` (`E379`, SPEC) |
| `accept4` with a null address (`sys.chiral:1388-1390`): it reads no peer address, so it serves an `LSock` of any family | the same | IMPLEMENTED | the same |
| the syscall rows the client and listener use: socket 41, connect 42, bind 49, listen 50, accept4 288 | `lib/lowering/tal/target-linux.manifest:51-55` | IMPLEMENTED | the fused wrappers above, which issue no `ti-sys` themselves |
| listen-side AF_INET: no body, no extern | `docs/arcs/native-protocol-arc.md:62` (`N3`, open, "not started") | none | nothing |
| the tether link: `nl-tether (id) (plan) (1 s Sock) (wire (LinkWire l p 1024 8))`, its maker `node-link-tether` refusing outside ids 1 to 65534 with the `Sock` back, `node-link-plan-tether` on `beat-canon-tether`; the makers' range moves to the caller's in `E357`'s revisit (`docs/arcs/parts/shrednet-SN18.md` §12 residue 1, `:1013-1022`) | `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:185-186`, `:193` | DESIGNED (`E357`, SPEC audited) | nothing built |
| the wake: writes due frames, polls every `Sock` link's number with `POLLIN` alone, reads under a per-link budget and heard room, and closes a link only on `rs-closed` or an error, moving its unsent parcels to `unsent-tether` | E357 SPEC `:214`; `POLLIN` alone at `docs/arcs/parts/shrednet-SN7.md:96` | DESIGNED | nothing built |
| `LinkWire` records writes (`t0`, `last`, `missed`) and no instant of the last frame heard | E357 SPEC `:184` | DESIGNED | |
| link ids in two ranges, each only rising and never reused: the slot range 1 to 65534, `next-link`, for a link another node's declared route may name as an onward step, the local range from 65535 for every other link, an accepted one always; the maker takes the range from its caller; a link re-opened after a drop takes a new id; "mapping a deployment's declared links to the ids they open at is `SN29`'s" | `docs/arcs/parts/shrednet-SN18.md:378` (decision 11); `docs/arcs/parts/shrednet-SN7.md:662` | DESIGNED, ruled by design | |
| `Way`'s `w-tether (link I64)`, `Hop`'s `hop-tether (link I64)`, `hop-table-way` serving `w-tether t` as a one-step route when `hop-table-link t` answers the tether arm; the heard fallback answers only a link on the stream arm | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:165-166`, `:212-217` | DESIGNED (`E381`, SPEC audited) | |
| `E381` leaves "the program that opens a deployment's tethers from its rows" to this row | E381 SPEC `:53`, `:411-412` | DESIGNED | |
| the beat: `beat-canon-tether` is `beat-fixed 6`, 64 ms | `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:160`; `records/shrednet.md` SN-28 (`:264`, "4000 / 64") | DESIGNED | |
| the link crossings that never wait: `sock-send-some` under `MSG_DONTWAIT \| MSG_NOSIGNAL`, `sock-recv-some` under `MSG_DONTWAIT`; the wake's one wait is `sock-poll` over `PollSocks` and `PollLSocks`, each entry a handle and its ready mark (E356 SPEC `:695`, `:1065-1070`) ⚑ *said until 2026-11-22: `sock-fd-number`* | `docs/elements/specs/E356-hop-tables-crossings-send-receive-SPEC.md:19-26` | DESIGNED (`E356`) | |
| the tether column: `nb-sock-connect-in` and `N3`'s listen-side crossings; if `N3` yields an `LSock`, `sock-accept` and `lsock-close` join it | `docs/arcs/parts/shrednet-SN13.md:334`, `:338-342`; the establishment module is this row's (`:354`) | DESIGNED, `SN13` closed | |
| `tether-protocol.chiral` lists `nb-sock-connect-in` with no def naming it, "`SN29`'s module joins its imports" | `docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:93`, `:214` | DESIGNED (`E379`, blocked on `syscall-custody/SC10`) | |
| the stream establishment module this row mirrors: `stream-link-listen`, `-accept`, `-connect`, `stream-listener-close`, a refused arm handing the `Sock` back | E379 SPEC `:89`, `:170-196` | DESIGNED | |
| what a tether's peer is: no kernel credential, `SN43`'s crossing never in the tether column; a party is the mark of its key | `docs/banks/attack-position.md:262`; `records/author-calls.md:793` (ruled (a)) | ruled | |
| `getsockname` (51) as a floor helper | E386 SPEC `:25`, `:58` | DESIGNED (`E386`) | |
| a declared manifest: every `def` body constructor applications and literals | `MAP.md:40-43` | IMPLEMENTED (two instances, `docs/arcs/shrednet-arc.md` §3) | |

The kernel, read in place at `v6.12.109`:

- A blocking `connect` waits in `inet_wait_for_connect` for the socket's send
  timeout (`LXAFINETC:694-704`). On a nonblocking socket the first call
  returns `-EINPROGRESS` once the SYN is queued (`:681-690`) and does not wait
  (`:703-704`, `timeo` 0). A second call on the same socket answers `-EALREADY` while the
  handshake runs (set at `:659-663`, returned through `:694` and `:703-704`),
  `0` once it is established (`:719-728`), and the pending error once it
  failed, `-ECONNABORTED` when none is pending (`:733`), the socket reset to
  unconnected (`:719-720`, `:732-737`). A third call on a connected socket answers
  `-EISCONN` (`:656-657`). An address whose family field is `AF_UNSPEC`
  disconnects the socket in any state (`:640-649`). `inet_stream_connect`
  holds the socket lock across the whole call (`:747-749`). `sock_sndtimeo`
  (the `timeo` 0 reading) and `sock_error` (the pending error, read once) are
  `include/net/sock.h`, unpinned.
- Two sockets conflict at bind unless both carry `SO_REUSEADDR` and the bound
  one is not listening (`LXINETCSKC:169-175`, called relaxed from the bind path
  at `:568-569`, skipped at `:541-546` only when every owner already allows
  reuse), so a restarted listener without it is refused its port while any
  socket of the old one stays bound, and `SO_REUSEADDR` never admits a second
  listener.
- A SYN arriving at a listener whose accept queue is full is dropped
  (`LXTCPINPUTC:7272-7275`); a full request queue answers with cookies or a
  drop (`:7264-7268`). Both lines are `tcp_conn_request`, one of the functions
  FD-239's diff found changed between `v6.12.109` and the sandbox's
  `v6.12.115` (`records/findings.md:6798`), so the reading holds at the pin
  and K10 reads it on the measured kernel.
- A loopback `connect` to a port with no listener can land on the socket itself
  as a simultaneous open (FD-239, `records/findings.md:6783`).

**Prior art.** The kernel source is this fork's authority for reading a
nonblocking connect's completion, and it is pinned. How published event loops
complete a nonblocking connect and pace reconnects (libuv, Go's poller,
WireGuard's handshake retry) is pinned nowhere: a grep of `records/findings.md`
for nonblocking connect, backoff, reconnect, keepalive, `SO_REUSEADDR`, SYN
flood and slowloris found no row (2026-11-22). That survey is owed research, a
`research` run before the SPEC, and no decision below leans on it. ⚑ *Its pacing half is FD-248 (`records/findings.md:6932`: gRPC, Kubernetes, go-libp2p, WireGuard, AWS), which questions 7 and 8 now lean on (§12); how event loops complete a nonblocking connect stays owed. Said until 2026-11-22: the whole survey owed*

## 3. The delta

Once §2 is subtracted:

1. **A client the wake can call.** `E129` blocks inside `connect`
   (`sys.chiral:1244`, `LXAFINETC:694-704`), and the wake is one loop of fixed
   beats (`SN9`; E357 SPEC `:214`), so one unreachable tether host stops every
   link's schedule. It also leaks its descriptor across `exec` and drops the
   errno. The tree holds no nonblocking connect and no state for a connect in
   progress.
2. **The listener.** `N3`'s TCP half is one fused wrapper: `socket(AF_INET)`,
   bind to a 16-byte `sockaddr_in`, listen, answering `LisR` with an `LSock`.
   Accept and close are built and family-free (`sys.chiral:1388-1390`). It is
   `N3`'s row, unstarted.
3. **Declared rows and their ids.** Nothing declares a tether, opens it, or
   maps its row to the id it opens at, and decision 11 of `SN18` leaves that
   mapping here.
4. **Reconnect.** Nothing re-opens a dropped tether, paces the attempts, or
   brings the declared ways and joined routes back to the new id.
5. **Liveness.** A tether peer that stops sending without a reset keeps its
   link: `LinkWire` holds no last-heard instant and the wake closes only on
   `rs-closed` or an error.
6. **Exposure.** Nothing bounds how many links strangers open on a listener,
   refuses a self-connect, checks the octets packed into an address, or
   counts the tether sites.
7. **The column.** `tether-protocol` lists `E129`'s crossing, which this row
   stops using.

**Verdict:** a real delta. The `w-tether` arm itself (`E381`) and the tether
link (`E357`) are specced elsewhere and stay theirs.

## 4. The shapes

Four forks, each decided against the tree.

### Fork 1: the client

- **Shape A, over `E129` as built.** Cost: none in `lib/lowering/`. Forbids
  nothing, and breaks `SN9`: a connect to a host behind a drop holds the wake
  for the kernel's SYN retries, every link misses beats, and the timing of a
  stall is observable on every other link. Fails rows 5 and 17 of the sweep.
- **Shape B, one crossing with a bounded wait.** Nonblocking socket, connect,
  `poll` for writability with a timeout, connect again. Cost: one TAL body.
  Forbids an unbounded stall and still stalls the wake up to its timeout; any
  timeout above zero misses beats on the other links.
- **Shape C, start and finish.** `start` opens `socket(AF_INET, SOCK_STREAM |
  SOCK_NONBLOCK | SOCK_CLOEXEC, 0)` and calls connect once, answering the
  socket in its connecting state or the errno (closing the socket). `finish`
  calls connect again on that socket: `-EALREADY` hands it back still
  connecting, `0` or `-EISCONN` answers it as a `Sock`, any other errno closes
  it and answers the errno. The module calls `finish` once per wake per pending
  tether, so the wake never waits and no poll event beyond `POLLIN` is needed.
  Cost: two TAL bodies and two externs; 41 and 42 exist, and `finish`'s
  `getsockname` (51) row is `E386`'s, landed by whichever builds first
  (question 10); `tether-protocol`'s column swaps `nb-sock-connect-in` for the two. Forbids a
  wait inside the wake and a `Sock` that is not connected.

The completion read is the kernel's own (`LXAFINETC:659-663`, `:719-737`), so no
`getsockopt(SO_ERROR)` crossing is added. The connecting socket is a third
porttype beside `Sock` and `LSock` in `lib/ports/sock.port`, Linux's
`SS_CONNECTING` state (`LXAFINETC:659`) on port Shard 8's precedent, so no
send, receive or link maker accepts it. Each body first checks its address is
16 bytes with family 2, so a short cell is never read past its end and an
`AF_UNSPEC` address never disconnects a pending connect (`:640-649`).

### Fork 2: a declared row and the link ids

`w-tether` names a link id; ids come from the slot or the local range and are never reused.

- **Shape M1, the row named in its own type.** Declared ways and routes name a
  tether by row index in a second `Way`-like type, and the module renders the
  router's `(List (Way r k))` at each wake. Cost: a second type for ways and
  routes, a render at every wake, a manifest that cannot spell `E381`'s `Way`.
  Forbids a declared id confused with a live one.
- **Shape M2, a declared id no live tether takes, relinked at every open.**
  Each connect row carries a declared id in 1..65534, distinct across rows, and
  every tether link takes the local range from 65535 (question 19), so no live
  tether takes a declared id. Every open of a row (the first and each
  reconnect) takes a fresh local id and rewrites the row's previous id (its
  declared id the first time) to the new one: in the program's way list
  (`w-tether`) and in the first hop of the table's `joined` and `joined-gated`
  routes (`hop-tether`). While the row is down its id names no live tether, so
  `hop-table-way` answers `none` and the fold continues; a stream or bus at the
  declared number is another arm, served for no tether way or hop (E381 SPEC
  `:212-215`). Cost: one relink over a way list, one over the two maps. Forbids
  a declared id reaching a live link and any id issued twice.
- **Shape M4, the declared id live at the first open, fresh ids after.** Each
  connect row's declared id, in the slot range, is the id its first open takes,
  and each reconnect takes a fresh local id and relinks as M2 does. Cost: a
  second maker beside `node-link-tether` taking an explicit id, and "no id
  issued twice" held for the band by the tether module's state (a row opens at
  its declared id once) rather than by `next-link` alone. Gives what M2 lacks:
  a live id another node can declare as an onward step until the row's first
  drop, `SN18` decision 11's limit unchanged (question 16).
- **Shape M3, the declared id reused on reconnect.** Refused by `SN18` decision
  11: another node's route names this node's ids as its onward steps, so a
  reused id would carry its traffic to a different neighbour
  (`docs/arcs/parts/shrednet-SN18.md:378`).

Pending connects finish in any order, so an id assigned by open order (decision
11's named limit) never holds for tethers; M1, M2 and M4 each remove it for
this node's own ways.

### Fork 3: where a tether's state lives

- **Shape T1, a `HopTable` field.** REACH-MODEL's `Table` lists "tethers it
  holds" (`.planning/REACH-MODEL.md:288`). Cost: a binder at every `hop-table`
  pattern site in three modules (E381 SPEC step 1 measured the same cost for
  four fields), and the pure module naming a tether-only porttype. ⚑ *E381 step 1 states that cost, unmeasured, for seven fields since SN-62 added `failed-links` (six since SN-49), E381 SPEC `:162-174`; said until 2026-11-22: "measured the same cost for four fields". The relink (M2, `:201`, `:287`) rewrites `joined` and `joined-gated` alone and passes the seventh through, a record ending with its link (`E403` SPEC §11).*
- **Shape T2, the tether module's linear value beside the table.** The table
  already holds the tethers it has, as `nl-tether` links; what is added is
  establishment state (declared rows, connecting sockets, listeners, backoff),
  which `E357` leaves to its caller (`docs/arcs/parts/shrednet-SN7.md:392`,
  decision 23) and `stream-link` keeps out of the table (E379 SPEC `:170-196`).
  Cost: one more linear value a tether program threads. Forbids a stream or bus
  program carrying tether state.

### Fork 4: when a link is dead

- **Shape L1, a silence bound on the tether arm.** `LinkWire` gains the instant
  of the last whole frame decoded on the link, idle frames included, set where
  the wake hears; the wake closes an `nl-tether` whose instant is older than a
  bound by the same path it closes a hung-up link. Every peer emits a fixed
  frame every beat (`SN9`), so silence is evidence. The instant starts at the
  link's first wake, as `t0` does (E357 SPEC `:193`), so a link just made is
  not silent; and a wake that withholds the link's read because its heard
  share is at the room (E357 SPEC `:214`) sets the instant, since a link this
  node does not read is not heard to be silent and the peer's own sends then
  stop at `ss-again`. Catches a peer that sends nothing, one that stops
  mid-frame, and a peer behind a partition.
- **Shape L2, TCP keepalive.** `setsockopt` of `SO_KEEPALIVE` and three
  `TCP_KEEP*` values. Cost: an option crossing, which reopens the
  `setsockopt` rows of Shard 7 (`docs/banks/attack-position.md:249`, `:263`);
  detection in seconds by the kernel's probes. Forbids nothing a live TCP peer
  that sends no frame can do, so it misses the slow peer entirely.

## 5. The call

- **Chosen:** C, M2, T2, L1, because each is the one the tree's settled
  decisions leave standing: the wake never waits (`SN9`, one `nb-poll` loop at
  `POLLIN`), no id is issued twice (`SN18` decision 11), establishment belongs to
  the caller (`SN7` decision 23), and the fixed schedule makes silence a fact
  the tree already has.

The module, `lib/protocol/shrednet/tether.chiral` (`SN13`'s "tether
establishment module", `docs/arcs/parts/shrednet-SN13.md:354`), holds:

- `Tether ((t CryptoForm))`, the wire bank's `Tether` (`docs/banks/wire.md:77-78`)
  as declared data: an arm to connect (a `Quad`, a port refined to 1..65535, a
  declared id refined to 1..65534) and an arm to listen (a `Quad`, a port);
  `tether-crypto-form` `insecure`, per `E341`. A manifest declares a
  deployment's tethers as a `(List (Tether t))` of literals.
- the tethers held, a linear vector, one entry per row, each down (its
  previous id, the instant of its next try, its wait), connecting
  (the connecting socket, its previous id, its deadline, its wait), up (its link id, the instant it came
  up, its wait) or listening (the ids it accepted, and the `LSock` itself only while the listener is at its room); beside the vector, the listeners below their room as `LSock` handles in a linear vector in row order, lent to the wake (§9). Each entry holds its row's share (question 7). ⚑ *Said until 2026-11-22: a failure count where each state now holds its wait, and no share*
- `tether-open`, the node's own `(Party party-crypto-form)` and the rows to the vector, each row's octets checked to 0..255
  before `pack-sa-in` and a connect row at `0.0.0.0` refused (question 10), a
  row out of range, repeating a declared id, or whose listen fails refused by index, every listener opened before it closed first; `tether-step`,
  at `now` and with the program's way list, the table, and the lent listeners the last wake handed back with a ready mark each: `finish` on each
  connecting entry, a connected `Sock` to `node-link-tether` and the relink, a
  deadline passed closing the socket and counting a failure; a down entry whose
  instant has come starting again; a listener the wake marked ready
  accepting once, below the room; an up entry whose id the table no longer
  holds (closed by the wake) going down; answering the new way list, the
  table, the listeners below their room lent for the next wake, and the module's next instant (§9). ⚑ *Said until 2026-11-22: a listener "whose number read ready", and "the listeners' numbers are handed to the wake as its caller's numbers". No crossing gives an `LSock`'s number and `records/author-calls.md:755`, ruled (b), keeps every descriptor integer at the TAL floor (`E403` SPEC R1); the wake takes the handles and builds its cell there, an `E357` follow-on (§9)*
  A listener at its room is kept out of the lent vector, so the cell never holds it. `tether-close` closes every handle, the lent ones included.
- `tether-link-connect` and `tether-link-accept`, on `stream-link`'s pattern
  with a refused arm handing the `Sock` back, each passing the local range.

`hop-table.chiral` gains the relink over `joined` and `joined-gated`, the
`LinkWire` instant and the silence bound's def, and `sock-link.chiral`'s wake gains the silence close, after `E357` and `E381`
build, as `E381` step 1 extends `E357`'s module. ⚑ *Said until 2026-11-22: the silence close in `hop-table.chiral`; `hop-table-wake` is in `sock-link.chiral` (E357 SPEC `:206`), and the bound's def sits in `hop-table.chiral`, which crosses nothing, so the wake reads it without loading the tether crossings (`E403` SPEC §2)*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The client's shape | RESOLVED: C | `SN9`'s fixed schedule and `E357`'s one wake (E357 SPEC `:214`) forbid a wait inside the wake; `POLLIN` alone (`docs/arcs/parts/shrednet-SN7.md:96`) is met by calling `finish` per wake, and the wake's timeout is the least of its links' next beats and the tether module's next instant, so a node with no link yet still wakes for a next try and calls `finish` at least once per tether beat (§9). ⚑ *Said until 2026-11-22: `finish` per wake alone, while the wake's timeout reads its links' beats only (E357 SPEC `:214`), so a node with no link had no instant of the module's in its poll (`E403` SPEC R2)* |
| 2 | How completion is read | RESOLVED: connect again | `LXAFINETC:659-663`, `:719-737`; no option crossing added |
| 3 | The connecting state's type | RESOLVED: a third porttype in `sock.port` | port Shard 8 (`docs/banks/port.md:259-267`), `sock.port:20`; its spelling goes through `E342`'s name check at the SPEC |
| 4 | Whether `start` has a connected arm | RESOLVED: none | a nonblocking TCP connect returns `-EINPROGRESS` after queuing the SYN (`LXAFINETC:681-690`, `:703-704`), the socket lock held across the call (`:747-749`); probe K1 confirms, and a measured `0` adds the arm at the SPEC |
| 5 | The listen side | DEFERRED(`native-protocol/N3`) | the arc's ownership call (`docs/arcs/shrednet-arc.md:110-117`) keeps it there. What this row needs of it: an extern answering `LisR` over a 16-byte `sockaddr_in` guarded as in Fork 1; `SOCK_STREAM \| SOCK_NONBLOCK \| SOCK_CLOEXEC`, so an accept after a ready poll never waits; `SO_REUSEADDR` set as a constant inside the body, no option argument and no `SO_REUSEPORT` (`LXINETCSKC:169-175`); the address the caller's, with no default; a backlog constant. Accept and close are `E338`'s. `SN5`'s second run and this row's gate wait on it: every gate row with a listener in it. `native-protocol` is another lane's arc; this row neither designs nor dispatches `N3`, whose row (open, "not started", `docs/arcs/native-protocol-arc.md:62`) names none of these needs today, so they are reported for that lane |
| 6 | A declared row's link id | RESOLVED: M2 | `docs/arcs/parts/shrednet-SN18.md:378` places the mapping here and refuses reuse; M1's second type buys nothing M2 lacks; M4 holds never-twice for the band in the tether module's state where M2 holds it in the ranges (a declared id in the slot range, every live tether id in the local range), and what M2 costs other nodes is question 16. Which range a tether open takes is question 19. ⚑ *Said until 2026-11-22: a declared band `1..D` with `next-link` starting at `D + 1`, every open spending one of the table's 65534 ids* |
| 7 | Reconnect pacing | RESOLVED: a row's wait starts at one tether beat and doubles per consecutive failure, capped at 1024 beats (65,536 ms at `k` 6); a drop after the link was up first halves the wait once per whole cap span the link stayed up, then doubles it, so eleven cap spans up forgive every failure; each try is put off by a constant share of its wait, 0 to 255/1024, the share `(d + 37 · declared) mod 256` from byte 0 `d` of the node's own party digest (`E385`'s `party-mark`, `mark-digest-get`, `mark-digest-bytes`) and the row's declared id | a peer that accepts and drops at once would otherwise draw a connect per beat. The halving is keyed to the cap, so no pattern of holds and drops draws more than one connect per 1025 beats, the cap's own rate (§12); a reset after the 64-beat bound let a peer draw one per about 20 beats by holding a link 64 beats and then dropping each of the next four as soon as it opens, and Kubernetes, the one source that forgives on uptime, waits twice its cap (K8SPODLC:388, FD-248). The share disperses backoffs started together, as gRPC requires (GRPCCONNBACKOFF:45), by a per-host constant, as Amazon jitters scheduled work (AWSBLTIMEOUTS:133), so it needs no entropy crossing and waits for no `E215`; it only lengthens a wait, and it is predictable, which costs nothing when the aim is load. ⚑ *Said until 2026-11-22: "the count resets after a link has stayed up the silence bound", and "No jitter: the tree has no entropy crossing (`docs/banks/attack-position.md:521`), a named limit until `E215`"* |
| 8 | Liveness | RESOLVED: L1, bound 64 tether beats (4,096 ms at `k` 6); a connect's deadline is the larger of the bound and the row's wait before that try, so it grows with the backoff to 65,536 ms | a few TCP retransmits fit inside the bound; the SPEC measures it on a loaded loopback (K11). The deadline grows as gRPC's does (a 20 s floor, GRPCCONNBACKOFF:35; the dial given the backoff, GRPCGOCC:1372-1373; FD-248), so a lossy path whose connect needs a later SYN retransmit is reached once the wait has grown, at the cost of one connecting socket per row held longer while that row tries less often. ⚑ *Said until 2026-11-22: "the same bound as a connect's deadline"* The instant starts at the link's first wake and a wake withholding the read at the heard room sets it (Fork 4). L1 applies to `nl-tether`; a stalled local stream peer is gated by the socket file (`docs/banks/attack-position.md:259`) and stays `E357`'s |
| 9 | Links strangers open on a listener | RESOLVED: 16 accepted links per listener, the listener left out of the poll at its room: below the room its `LSock` is lent to the wake, at the room the entry keeps it (§9) | the kernel then drops SYNs past the full accept queue (`LXTCPINPUTC:7272-7275`); one accept per listener per wake, as `E338` takes one per call. The SPEC measures peak memory at the room |
| 10 | A self-connect | RESOLVED: `finish` reads the local address through `getsockname` and refuses equality with the row's address and port, closing the socket | FD-239; the helper is `E386`'s (E386 SPEC `:58`), added by whichever element builds first. The compare is against the row, so `tether-open` refuses a connect row at `0.0.0.0`, which Linux routes to the loopback with a local address unequal to the row's (`net/ipv4/route.c`, unpinned, owed with the errno pins) |
| 11 | Where tether state lives | RESOLVED: T2 | `docs/arcs/parts/shrednet-SN7.md:392`; E379 SPEC `:170-196` |
| 12 | The canonical values (bound, cap, room) | RESOLVED: defs, the cap and the room in `tether.chiral`, the bound in `hop-table.chiral` ⚑ *Since SN-74 (E403 SPEC §15):* the cap and the three pacing helpers sit in `hop-table.chiral` (`node-link-backoff-cap`, `-wait-after`, `-share-of`, `-put-off`) so `E408`'s stream dial uses them without the tether's crossings; the room stays in `tether.chiral` ⚑ *Said until 2026-11-22: all three in `tether.chiral`; the wake that reads the bound imports no module that crosses, since `port-gate` judges every global a composite loads (E379 SPEC row C, `:88`; `E403` SPEC §2)* | `SN7`'s row: no `(profile …)` clause carries a value, so canonical values are defs (`docs/arcs/shrednet-arc.md:175`) |
| 13 | The tether column | DEFERRED(`E379`) | `nb-sock-connect-in` leaves `tether-protocol` and `connection-protocol`; `start`, `finish`, `csock-close`, `N3`'s listen, `sock-accept` and `lsock-close` join (`docs/arcs/parts/shrednet-SN13.md:338-342`). A revisit of `E379`'s tether clause and its fixtures P5, P6 and the drop-one pin when this row mints. ⚑ *Said until 2026-11-22: the column without `csock-close`; a connecting socket abandoned at its deadline is linear and owes a close, the third extern (`E403` SPEC §2)* |
| 14 | `E129`'s own classes: no `SOCK_CLOEXEC`, the errno dropped, the length trusted | DEFERRED(`sys-face/SF18`) | `E129` stays the blocking HTTP client (`http.chiral:441`) and leaves the tether column; `SF18` is `E129`'s row (`docs/arcs/sys-face-arc.md:195`), and that row, at `built`, wants only the two pure roots under a phase and names none of the three, so they are reported for it and the deferral holds only once its row carries them |
| 15 | A party heard on a tether | RESOLVED: reached only by a declared route | `E381`'s heard fallback answers only a link on the stream arm (E381 SPEC `:217`), and a joined route wins over a heard one (`docs/arcs/parts/shrednet-SN18.md:371`), so a stranger announcing a party's mark on a tether captures nothing declared |
| 16 | Other nodes' onward ids through this node's tethers | RESOLVED as `SN18`'s named limit | the frame's slot carries the id alone and no local check reaches another node (`docs/arcs/parts/shrednet-SN18.md:378`). Under M2 no live tether id is a declared one, so another node cannot declare an onward step through this node's tether at any open, the first included, where decision 11's limit begins at a drop (M4 would keep it there). Every tether id is local (question 19) and fits no slot, so no route learned at run time names one either: a tether is a route's first edge from this node. If `shrednet/SN22`'s introduction needs an onward step onto a tether, its design revisits question 19. ⚑ *Said until 2026-11-22: "their learning is `shrednet/SN22`'s introduction"* |
| 17 | What a tether's peer is | RESOLVED | no credential: `SN43` never in the tether column (`docs/banks/attack-position.md:262`); no address: `accept4` reads none (`sys.chiral:1388-1390`) and no type carries one; identity is the party mark (`records/author-calls.md:793`) |
| 18 | A wildcard bind | RESOLVED: no default | the row writes its address; `0.0.0.0` is a literal a deployment chooses and the census lists |
| 19 | The link-id range a tether takes, against a network listener and reconnects | RESOLVED: every tether link, accepted or dialled, takes the local range | `SN18` decision 11 as amended (`docs/arcs/parts/shrednet-SN18.md:378`, §12 at `:913-1054`; `docs/arcs/parts/shrednet-SN7.md:662`) gives the slot range, 1 to 65534, only to a link another node's declared route may name as an onward step, and the local range, from 65535 and refused only past `I64`'s largest value (9,223,372,036,854,710,273 ids, `shrednet-SN18.md:937-939`), to every other link, an accepted one always. An accepted tether is local by that rule, and a dialled tether by the same test: under M2 no other node's declared route names a tether id (question 16). So a stranger cycling a listener, one id per accept, and a peer dropping each link spend the local range alone, and the slot range stays this node's dialled streams and opened buses. Weighed: a dialled tether in the slot range would let whoever answers at its address end the slot range, and with it every dialled stream and bus, in about 50 days at the fastest connect question 7 allows (65534 × 1025 beats × 64 ms) ⚑ *said until 2026-11-22: "about 76 hours by dropping each link just past the silence bound, the backoff then resetting (question 7; 65534 × 65 beats × 64 ms)", where that reset in fact allowed about 23 hours, one connect per about 20 beats (§12)*; M4, the declared id a slot id live at the first open and local ids after, spends one slot id per row and keeps the tether nameable until its first drop, which question 6 declines. Cost: no route takes an onward step onto a tether at this node (question 16). The flood (`docs/definitions/bug-classes.md:508`) is held by construction. ⚑ *Said until 2026-11-22: NEEDS-AUTHOR, one counter of 65534 ids for every link, a stranger draining it in about 70 minutes; answered by `SN18`'s revisit SN-32 (`records/shrednet.md:296`)* |

No question needs the author.

## The position: Shard 7, a socket any host on the network reaches

The tether is the most exposed position in shrednet: a listener any host can
connect to, and a client whose peer is whoever answers at an address. Shard 7's
socket rows assume a socket file's permission gates who connects
(`docs/banks/attack-position.md:241`, `:259`); here nothing gates it. The
classes are appended to the bank as "Shard 7, continued: a socket any host on
the network reaches", each cited into `CVCWECSV`.

| class | today | held by |
|---|---|---|
| strangers opening connections without bound, each holding a descriptor and an outbox (770, 400) | nothing listens on AF_INET | construction: 16 accepted links per listener, the listener out of the poll at its room, the kernel dropping SYNs past the queue (`LXTCPINPUTC:7272-7275`); question 9 |
| a SYN flood below accept (400, 410) | the kernel's | limit: no tree code runs before accept; cookies or a drop are the host's (`LXTCPINPUTC:7264-7268`) |
| a peer that connects and sends nothing, or stops mid-frame, holding a link (400, 770) | E357 closes only on a reset or an error (E357 SPEC `:214`) | gate: the silence bound closes `nl-tether` (question 8), against a mutant that drops it; a link held at its heard room is not counted silent (Fork 4) |
| a dead peer behind a partition, its link kept with frames waiting (404, 772) | the same | the same bound; the outbox keeps its room (`E347`) and `ss-again` keeps the frame (`E356`) |
| a blocking connect stalling every link's schedule (1088) | `E129` blocks (`sys.chiral:1244`, `LXAFINETC:694-704`) | construction: start and finish never wait (question 1); gate: beats on a stream link counted while a tether connects to a listener whose queue is full |
| a listener bound to every interface by default (1327) | none | construction: the row writes the address, no default (question 18) |
| a second socket binding the tether's port to take its connections (605) | none | construction: no `SO_REUSEPORT`; `SO_REUSEADDR` admits no bind beside a listener (`LXINETCSKC:169-170`) |
| a restarted listener refused its port while old connections hold it (400) | none | `N3`: `SO_REUSEADDR` as a constant (`LXINETCSKC:169-175`, `:568-569`); question 5 |
| the peer's IP address taken as identity (291, 290) | `accept4` reads no address (`sys.chiral:1388-1390`) | construction: no type carries a peer address; identity is the party mark (question 17) |
| a party mark announced on a tether capturing traffic declared for that party (346, 290) | the heard fallback serves the stream arm alone (E381 SPEC `:217`) | construction (question 15); limit: the `insecure` mark is self-asserted, `shrednet/SN33` |
| the frame read or altered on the path (319, 300, 924) | `insecure` frames carry zero seal slots (`SN10`) | limit, said in the type; `shrednet/SN30` |
| a destination chosen by bytes a peer sent (941) | none | construction: a `Tether` comes from declared rows; routes carry link ids and no address (`docs/banks/wire.md:77-78`, `:705-707`); gate: a census that `Quad` and the tether crossings appear only in `inet.chiral`, `http.chiral`, `tether.chiral` and manifests; limit: the constructor stays open until `enforcement/N54` |
| an octet or port out of range packed into another address (1284, 941) | `byte` wraps silently (`inet.chiral:33-34`) | type for the port (refined 1..65535); the module checks octets before packing, refusing the row |
| an address of the wrong length or family handed to connect: a short cell read past its end, `AF_UNSPEC` disconnecting a pending connect (130, 125) | `addrlen` 16 whatever the cell (`sys.chiral:1243`) | construction: each body checks 16 bytes and family 2 first (`LXAFINETC:640-649`); gate: a mutant without the check |
| a loopback tether connecting to itself, then holding the port a restarting listener needs (940, 941) | none | gate: `finish` refuses local equal to remote (question 10), against FD-239's script |
| a flapping peer drawing a connect per beat (799, 406) | none | construction: doubling backoff, halved once per cap span a link stays up, so no hold-and-drop pattern beats one connect per 1025 beats, and a per-row constant share disperses rows dropped together (question 7); gate: T3, against mutants MB and MJ. ⚑ *Said until 2026-11-22: "reset only after a link stays up (question 7); limit: no jitter until `E215`"* |
| a connection's descriptor inherited across `exec` (403) | `E129` opens without `SOCK_CLOEXEC` (`sys.chiral:1230`) | construction: `start` passes `SOCK_CLOEXEC`; `E129`'s own is `sys-face/SF18` |
| a connecting socket's descriptor leaked when abandoned or refused (775) | none | construction: the module closes it at the deadline, `finish` closes it on every error; the failed socket stays open after the kernel resets it (`LXAFINETC:732-737`), so the close is the tree's |
| a refused and an unreachable peer read alike (252) | `E129` drops the errno (`sys.chiral:1238`, `:1251`) | construction: the errno on every error arm; `E129`'s is `sys-face/SF18` |
| a stranger's connection drawing a frame every beat (406) | none | construction: TCP's handshake refuses a spoofed source, the room bounds the count, and a peer that does not read sees `ss-again` stop its frames |
| strangers holding the room so a declared peer connecting in waits in the kernel's queue (400, 410) | none | limit in the `insecure` form: an accept tells no declared peer from a stranger, and a stranger sending idle frames passes the silence bound; a connect row on the declared side does not meet the room; `shrednet/SN34`'s pairing gives a link a key a stranger lacks |
| strangers spending the table's never-reused link ids, one per accept, or a peer dropping each link to spend one per reconnect, until it makes no link (770, 410) | none | construction: every tether link, accepted or dialled, takes the local range, refused only past `I64`'s top (question 19; `docs/arcs/parts/shrednet-SN18.md:378`); the replay cache's key per accepted link is `E397`'s revisit (`shrednet-SN18.md` §12 residue 4) |

Classes already held elsewhere and unchanged by a network peer: a malformed or
padded frame (Shard 4, `dec-parcel`, `docs/banks/attack-position.md:326`,
`:463`), a replayed frame (`SN19`, `:503`), and one peer's reads starving the
others (`E357`'s per-link budget and heard room, E357 SPEC `:214`). No class
the sweep found is missing from [[bug-classes]] by name; none is reported for
the register.

## 6. The mint packet

- **Elements:** one. The client crossings exist for the module (the connecting
  porttype has no other consumer), and the relink and the silence close are
  constrained by the module's rows and bound, so one element covers all of it.
  `native-protocol/N3` stays its own row in its own arc.
- **Band:** `UNASSIGNED`; the allocator takes the next number free tree-wide
  (`docs/decisions/decision-lane-split.md`, the 2026-09-06 ruling).
- **Catalog row:**
  `| E<NN> | **The tether: a deployment's declared rows opened, kept open and counted, over a nonblocking AF_INET client.** lib/ports/sock.port gains a porttype for a socket in its connecting state, a start sum (pending with that socket, err with the errno) and a finish sum (connected with a Sock, pending with the socket back, err with the errno), and three externs (the third, csock-close, routed to nb-sys-close as lsock-close is); lib/lowering/compile-front.chiral's porttype-word? gains the porttype, a compiler generation; lib/lowering/tal/sys.chiral gains their fused bodies over nb-sys-socket (41) and nb-sys-connect (42): each checks a 16-byte address of family 2, start opens SOCK_STREAM, SOCK_NONBLOCK and SOCK_CLOEXEC and connects once, finish connects again (EALREADY pending, 0 or EISCONN connected after getsockname refuses a local address equal to the remote, else the errno with the socket closed); three crossing-wraps rows, no new syscall row (getsockname's 51 shared with E386). lib/protocol/shrednet/tether.chiral, CryptoForm-first per E341: Tether (connect to a Quad and port with a declared id, listen at a Quad and port), the tethers held (down, connecting, up, listening), tether-open checking octets before pack-sa-in and refusing a connect row at 0.0.0.0 or a declared id repeated across rows, tether-step finishing connects, accepting below a room of 16 on a listener the wake marked ready, its LSock lent to the wake and its pollfd cell built at the TAL floor (records/author-calls.md:755), answering its next instant for the wake's timeout, reconnecting on a backoff from one tether beat doubling to 1024 beats, every tether link, accepted or dialled, taking an id from the local range, relinking each row's previous id to its new one in the way list, tether-close; tether-link-connect and tether-link-accept on stream-link's pattern. hop-table.chiral: the relink over joined and joined-gated, LinkWire's instant of the last frame heard (starting at the link's first wake, set by a wake that withholds its read at the heard room), and the wake closing an nl-tether silent for 64 tether beats. tether-protocol and connection-protocol name the three crossings, N3's listen, sock-accept and lsock-close in place of nb-sock-connect-in. Gate: two programs over a loopback tether (after N3), a value byte-equal both ways; the listener restarted and the row relinked, its declared way serving again at a new id, the old id never issued, every tether id in the local range and next-link unmoved; the backoff's intervals measured; a silent peer and a peer stopped mid-frame closed at the bound, an idle peer and a link held at its heard room kept; the room holding the seventeenth stranger in the kernel's queue; a self-connect refused; a stream link's beats unbroken while a tether connects to a listener whose queue is full; a census that every def naming a tether crossing is in tether.chiral and that Quad appears only in inet.chiral, http.chiral, tether.chiral and manifests; mutants: the address check, the self-connect check, the silence close, the room, the backoff reset, the relink each removed, and a tether open taking next-link | DESIGN | Linux net/ipv4/af_inet.c __inet_stream_connect, inet_connection_sock.c inet_bind_conflict, tcp_input.c tcp_conn_request, pinned at v6.12.109 (LXAFINETC, LXINETCSKC, LXTCPINPUTC) under records/findings.md FD-237, FD-239; docs/banks/wire.md:77-78, :705-712; .planning/REACH-MODEL.md:306 | SH |`
- **Ledger row:**
  `| E<NN> | sys-net, shrednet-tether | design | the tether: two nonblocking AF_INET client crossings (start, finish) with a connecting porttype, address check and self-connect refusal; tether.chiral's declared rows, held tethers, open, step, close, backoff, relink and room; every tether link in the local range; hop-table.chiral's relink, last-heard instant and silence close; the tether column re-pointed. Gate as the catalog row | →shrednet/SN29 | SH |`
- **Size:** about 930 lines over 12 files, basis the precedents: two fused
  bodies and a guard of about 110 lines (`nb-sock-connect-in-t` is 34 lines,
  `sys.chiral:1227-1260`, and `finish` adds the getsockname compare);
  `sock.port` about 20; `crossing-wraps` 2; `tether.chiral` about 250 (E379's
  `stream-link` is about 70, and this adds rows, state, backoff and relink);
  `hop-table.chiral` and the wake about 60 plus one binder per `link-wire`
  pattern site, counted at the SPEC's step 0; two protocol files about 6; the
  gate's phase script, judge and subjects about 450 (E386's and E357's gates
  the scale). Size L. No `lib/typing/` change; `compile-front.chiral`'s `porttype-word?` gains the porttype, so the floor owes compiler generations. ⚑ *Said until 2026-11-22: no compiler generation; the list is closed and in `prog/compiler.prog`'s closure (`lib/lowering/compile-front.chiral:38-50`, `E403` SPEC §2)*
- **Order:** after `E357` with `SN18` §12 residue 1's local counter and its two follow-ons from §9 (the cell built from handles at the floor, the caller's instant), `E381`,
  `E379`, `E356`, `E347`, `clock/TI2`'s monotonic read, and
  `native-protocol/N3` (another lane's row, open and not started); `E386`
  before or after, the getsockname helper landing with the first.
- **Probes the SPEC owes:** K1 a nonblocking AF_INET connect to a loopback
  listener answers `-EINPROGRESS` (question 4); K2 `finish` against a listener
  whose accept queue is full answers `-EALREADY` until the deadline; K3 `finish`
  after a refused connect answers `-ECONNREFUSED` and the socket stays open
  until closed; K4 `finish` on an established socket answers 0, again
  `-EISCONN`; K5 a family-0 address to `finish` on a pending socket,
  unguarded, disconnects it (the guard's mutant); K6 FD-239's self-connect
  script refused; K7 the start socket absent from an `exec`'d child's
  descriptors; K8 a stream link's missed-beat count unchanged across K2; K9 `N3`'s
  listener rebinding beside its old connections in `TIME_WAIT`, and refused
  without `SO_REUSEADDR`; K10 the seventeenth stranger pending in the kernel
  queue and `LISTENOVERFLOWS` rising past the backlog; K11 the silence bound on
  a loaded loopback with an idle peer kept; K12 a relinked row's way serving at
  its new id; K13 the backoff's intervals. The errno values (`EINPROGRESS`,
  `EALREADY`, `EISCONN`, `ECONNREFUSED`, `ECONNABORTED`) and `SOCK_NONBLOCK`'s
  value (equal to `O_NONBLOCK`, `LXASMFCNTLH:39`, by `include/linux/net.h`) are
  owed pins, with `include/net/sock.h` (`sock_sndtimeo`, `sock_error`) and
  `net/ipv4/route.c` (a connect to `0.0.0.0` reaching the loopback);
  K14 reads that last on this kernel.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/port]],
  [[banks/attack-position]], `docs/arcs/parts/shrednet-SN13.md`,
  `docs/arcs/parts/shrednet-SN18.md`, `docs/arcs/parts/shrednet-SN43.md`.

Every `E#` named here is minted. `native-protocol/N3`, `sys-face/SF18`,
`shrednet/SN22`, `SN30`, `SN33` and `enforcement/N54` are existing rows.

## 7. Design audit, 2026-11-22

**BLOCKED** on question 19, one author-tier FLAG. Not minted. Text-level: no
probe, no compiler. Eighteen FIXes.

- **Citation truth.** Every kernel line was read in its pin. The two-crossing
  reading holds: a second `connect` on a pending nonblocking socket answers
  `-EALREADY`, `0` once established, the pending error once failed, and
  `-EISCONN` after. FIX: `-EALREADY` is set at `LXAFINETC:659-663` and
  returned through `:694` and `:703-704`; a failure with no pending error
  answers `-ECONNABORTED` (`:733`); `inet_stream_connect` holds the socket lock
  across the call (`:747-749`), which question 4 now cites. FIX: the bind
  conflict is called at `LXINETCSKC:568-569` (`:567` is blank), with the skip at
  `:541-546` named; fixed in §2, the position table and the bank. FIX:
  `tcp_conn_request`, which holds `LXTCPINPUTC:7264-7275`, is one of the
  functions FD-239 found changed between `v6.12.109` and `v6.12.115`; §2 says
  so and K10 reads it on the measured kernel. FIX: `include/net/sock.h`
  (`sock_sndtimeo`, `sock_error`), `include/linux/net.h` (`SOCK_NONBLOCK`) and
  `net/ipv4/route.c` are named as unpinned and owed. FIX: Shape C claimed no
  new syscall row while `finish` calls `getsockname` (51), `E386`'s row.
  FIX, tier: `Tether` and the routes-carry-no-address row cited
  `.planning/REACH-MODEL.md`; both now cite `docs/banks/wire.md:77-78`,
  `:705-707`, which refract it. Residue: Fork 3's `:288`, the catalog's `:306`
  and the title (the roster row's text) still cite `.planning/`, with no
  human-tier statement to re-point to. FIX: the catalog's sources name the
  pins under FD-237 and FD-239. Every other citation was read in place and
  holds.
- **Phantom feature.** None. No nonblocking connect, connecting state,
  AF_INET listener, tether row, relink or silence bound exists.
- **Shape honesty.** FIX: Fork 2 lacked M4, the declared id live at the first
  open and fresh ids after; it is listed with its cost, and question 6 keeps
  M2. FIX: question 16 under-stated M2's cost. With no live tether id equal to
  a declared one, another node can declare no onward step through this
  node's tethers at any open, the first included. FIX: M2 now says every open
  spends one id of the 65534-link life. FIX, Fork 4: the last-heard instant
  had no start (a link just made read silent) and the heard room was not
  counted (a link this node stops reading at `heard-room` would read silent
  and close). It starts at the first wake as `t0` does, and a withheld read
  sets it. Carried into question 8, the catalog, a gate row and the bank.
- **Decision discipline.** FIX: question 14 deferred `E129`'s three defects
  to `sys-face/SF18`, whose row (`built`, wanting only two roots under a
  phase) names none of them. The decision now says so, and the defects are
  reported for that row. FIX: question 5 and the order name `native-protocol`
  as another lane's arc, and `N3`'s row as naming none of this row's needs;
  every gate row with a listener waits on it. FIX: question 10 compared
  against the row, and a connect row at `0.0.0.0` reaches the loopback with a
  local address unequal to the row's, so the self-connect check missed it.
  `tether-open` now refuses that row, with K14 and the `route.c` pin owed.
- **Mint packet.** Band `UNASSIGNED`, correct. One element. Every `E#` named
  is minted, and every row id named exists.
- **Position sweep.** The appended "Shard 7, continued" duplicates no class
  an earlier shard holds. Its descriptor-across-`exec` and leaked-descriptor
  rows are new handles of classes Shard 7 holds for received descriptors and
  error arms (`docs/banks/attack-position.md:243`, `:247`, `:257`), and its
  stranger row is the network case of `:259`. Every CWE line resolves in
  `CVCWECSV`. FIX: two classes added here and in the bank, which now holds
  twenty-two. Strangers holding the room against a declared peer is a named
  limit until `shrednet/SN34`. Strangers spending the never-reused link ids
  is question 19.
- **Prior art.** No `FD` row covers how event loops complete a nonblocking
  connect or pace reconnects. §2 returns that survey as owed research before
  the SPEC, and no decision leans on it.

**FLAG, question 19, verbatim for the author.** A table has 65534 link ids for
its life, none reused (`E357`, `SN18` decision 11), and that limit was named
before any listener faced the network. Over a tether listener, a stranger
spends one id per accept by connecting and closing at once, one accept per
wake. At the 64 ms tether beat the ids run out in about 70 minutes, and
sooner when local links run the wake every 4 ms. After that the table makes
no link, declared tethers included, until the instance restarts. Declared
reconnects spend ids too: a row that drops once a minute uses them up in
about 45 days. Which holds: (a) keep the limit as named, with restart as the
recovery; (b) pace accepts per listener, which slows the drain and does not
stop it; or (c) reopen decision 11 for a wider id slot or a reuse rule, a
change to the frame's 1 to 65534 slot and to other nodes' onward ids?

Next step: the author answers question 19, then `pipeline-audit` re-audits
this design at DESIGN level.

## 8. Design re-audit, 2026-11-22, after SN-32

**AUDITED**, no FLAG. Not minted, by the session's instruction. Text-level: no
probe, no compiler. Nine FIXes, every line count through `:484` held.

Question 19 is answered by `SN18`'s revisit SN-32 (`records/shrednet.md:296`;
`docs/arcs/parts/shrednet-SN18.md` §12, `:913-1054`): no id is reused, and ids
come from two ranges, the slot range 1 to 65534 for a link another node's
declared route may name as an onward step, and the local range from 65535 for
every other link, an accepted one always (decision 11, `:378`; `SN7` decision
29, `docs/arcs/parts/shrednet-SN7.md:662`). Its residue 6 (`:1040-1049`)
leaves this design to apply the rule to tether opens.

- **Decision discipline.** FIX: question 19 RESOLVED. An accepted tether is
  local by decision 11. A dialled tether is local by the same test, since
  under M2 no other node's declared route names a tether id (question 16).
  Weighed and declined: a dialled tether in the slot range lets whoever
  answers at the row's address end the slot range, every dialled stream and
  bus with it, in about 76 hours by dropping each link just past the 64-beat
  silence bound (65534 × 65 beats × 64 ms, question 7's reset); M4's slot id
  at the first open keeps a tether nameable only until its first drop. The
  reconnect drain and the stranger's drain now fall on 9.2 × 10^18 ids. FIX:
  question 16 said learning a route through a tether was `shrednet/SN22`'s; a
  local id fits no slot, so no learned route names one either, and a tether
  is a route's first edge from this node. If `SN22` needs an onward step onto
  a tether, its design revisits question 19.
- **Shape honesty.** FIX: M2's band moved. With every live tether id local, a
  declared id in 1 to 65534 never equals one, so `next-link` no longer starts
  above a band; a stream or bus at a declared number is another arm, served
  for no tether way or hop (E381 SPEC `:212-215`). Question 6, the catalog and
  the ledger rows re-read. FIX: two connect rows sharing a declared id would
  relink both rows' ways to the first open's id; `tether-open` refuses the
  repeat by index. FIX: M4 re-read in two ranges, its declared id a slot id
  and its reopens local.
- **Citation truth.** FIX: §2's link-id row and Fork 2's lead said one
  counter; both name the two ranges, which `:378` says. FIX: §2's `E357` row
  notes the makers' range moves to the caller in `E357`'s revisit (§12
  residue 1, `:1013-1022`), and the order names that revisit. Every other
  citation stands as §7 read it.
- **Mint packet.** FIX: the gate gains every tether id in the local range
  with `next-link` unmoved, and the mutant a tether open taking `next-link`;
  `tether-link-connect` and `tether-link-accept` pass the local range. Band
  `UNASSIGNED`, one element, every `E#` minted.
- **Position sweep.** FIX: the flood row is held by construction, here and
  in the bank's "Shard 7, continued" (`docs/banks/attack-position.md:558`); it
  now names a peer dropping each link, and the replay cache's key per accepted
  link is `E397`'s revisit (§12 residue 4). Twenty-two classes, every one
  answered.
- **Prior art.** SN-32's: Tor's circuit ids split by opener and reused on a
  channel-local id, QUIC's rising connection-id sequence (FD-53,
  `records/findings.md:1323`, pins `:1403`). The event-loop survey §2 names stays owed
  before the SPEC; no decision leans on it.

Next step: the session runs `pack.py shrednet/SN29 --mint` when it chooses to
mint; the roster row stays `designed` until then.

## 9. ⚑ Revisit SN-41, 2026-11-22: the listener's readiness and the wake's timeout (`E403` SPEC R1, R2)

⚑ `E403`'s SPEC refused two claims of §5
(`docs/elements/specs/E403-tether-deployments-declared-rows-opened-SPEC.md:107-108`,
`:132-157`). R1: `tether-step` accepted on "a listener whose number read
ready" and handed "the listeners' numbers … to the wake as its caller's
numbers" (`:279-283`, question 9 at `:301`), but no crossing answers an
`LSock`'s number (`lib/ports/sock.port:74-75`; `sock-fd-number` took a
`Sock` until SN-43 removed it; `sock-poll` now sits at E356 SPEC `:695`), and `records/author-calls.md:755`, ruled (b)
2026-11-22, refuses the projection that would: *"the table holds the handles
and no descriptor integer leaves the TAL floor"*. R2: question 1 met `POLLIN`
alone by calling `finish` per wake (`:293`), and the wake's timeout is "the
earliest next instant over every arm less `now`" over links alone (E357 SPEC
`:214`), so a node whose table holds no link has no instant of this module's
in its poll and either spins or sleeps past its next try. Shape C, M2, T2 and
L1 stand; the module's interface to the wake moves.

### R1: the listeners are handles, and the wake's cell is built from them at the floor

`E357` had no floor-built cell to follow. Its wake called `poll-fds` over every
`Sock` link's number from `sock-fd-number` and its caller's `(List I64)`
(E357 SPEC `:214`, row I at `:98`, as they read before SN-44), so `poll-fds` packed integers that left
the floor (`lib/runtime/poll.chiral:43-53`, `:81-92`). That is the projection
`:755` refuses, and `E379`'s SPEC already names it as standing under the
ruling (row J, `docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:95`).
The tree's floor-built cells are `poll2` (`lib/ports/sock.port:80`), whose
`nb-pollfd-fill-t` assembles the pollfd array from two handles' words
(`lib/lowering/tal/sys.chiral:313-317`), and the bounded run's
`nb-pollfd3-fill-t` (`:364-373`). `lib/capability/lincoll.chiral:25-27` is the
linear vector of handles `:755`'s option (b) points at.

- **The call.** The tether module keeps every listener as its `LSock`, never
  a number. A listener below its room is lent to the wake in a linear vector
  of `LSock` in row order, beside the held vector; the wake builds its pollfd
  cell at the floor from its links' `Sock`s and those handles, and hands the
  vector back with a ready mark per entry. The next `tether-step` takes the
  vector and the marks, pairs them with its listen entries by row order,
  accepts once on each marked listener below its room, and answers the
  listeners still below their room as the next lent vector. A listener at its
  room stays in its entry, so the cell never holds it and the kernel's queue
  holds the next stranger (question 9). `tether-open` answers the first lent
  vector; `tether-close` closes the lent handles with the entries'.
- **Weighed and refused.** Accepting once per wake on `N3`'s nonblocking
  listener with no poll entry: a node whose table holds no link then wakes
  only for the module's instant, so a listener-only node would take a
  stranger's first frame up to a tether beat late, every beat, and `acc-err`
  carries a message and no errno (`sock.port:31-35`), so `EAGAIN` reads as a
  failed accept. The hop table holding the listeners: question 11 keeps
  establishment state out of the table, and a listener there is Fork 3's T1
  cost, a tether-only porttype in the pure module.

### R2: the wake's timeout takes the module's next instant

- **The instant, `E403`'s.** `tether-step` answers the module's next instant,
  the least over its entries after the step: a down entry's next try; a
  connecting entry's deadline or one tether beat on, whichever is sooner, so
  `finish` runs at least once per tether beat (question 1); none from an up
  entry, whose beats are its link's, or a listener, which is in the cell. No
  entry giving one answers none. Computed in `tether.chiral`, pure over the
  held vector.
- **The minimum, `E357`'s.** `hop-table-wake` takes the caller's instant
  beside its handles, and its timeout is the least of its links' next beats
  and that instant, less `now`, 0 when either is past, and negative (no bound)
  when neither exists, which `poll` reads as a wait without bound
  (LXSELECT:1071-1074, FD-192 at `records/findings.md:5833`).
  `hop-table-step` and `pool-bus-step` pass none. The wake is the one place
  that holds both halves.

### What `E357` owes

Two follow-ons, for a `revisit` of `E357`'s SPEC with `E356`'s handles (SN-43 removed `sock-fd-number`),
triggered by `records/author-calls.md:755` and this section; `E379`'s row J
asks for the same revisit. `E403`'s step 0 stops until both land. ⚑ *Both taken in text by SN-44 (E357 SPEC §16, `:1544-1681`); §10.*

- **(a)** the wake's poll built at the TAL floor from handles: the links'
  `Sock`s and its caller's `LSock`s in a linear vector, each handed back, a
  ready mark per caller handle; the caller's `(List I64)` leaves, and with it
  `pool-bus-step`'s join numbers (`SN7` decision 17), whose `Sock`s take the
  same path. The vector's type, the crossing and the marks are spelled there.
- **(b)** the caller's instant as a wake argument, the timeout its minimum
  with the links' next beats.

### The SPEC's other findings, folded in place

- `CSock` joins `porttype-word?` in `lib/lowering/compile-front.chiral:42-50`,
  a closed list in `prog/compiler.prog`'s closure, so the floor owes compiler
  generations (`:376`, the packet `:365`).
- `csock-close` is a third extern, routed to `nb-sys-close`: a connecting
  socket abandoned at its deadline is linear and owes a close (question 13 at
  `:305`, the packet `:365`).
- The silence bound's def sits in `hop-table.chiral` and the silence close in
  `sock-link.chiral`'s wake (question 12 at `:304`, `:287-289`).
- A listen row whose listen fails is refused by index, every listener opened
  before it closed first, the open's one refusal path (`:273-275`).
- Connecting holds its previous id and failure count, up its failure count
  (`:269-272`), the transitions question 7 states.

### Prior art

nix builds each `pollfd` entry from a borrowed handle, never from an integer
the caller holds (NIXPOLL:18-21, `PollFd::new` at :48), and its comment names
the class `:755`'s option (a) carries, a structure "referencing a closed file
descriptor" (:38-47); FD-192 pins it (`records/findings.md:5829`). A loop that
wakes for one event and recomputes its deadline less the time passed is
CPython's (FD-114 §3, `records/findings.md:4021`). How an event loop takes its
poll timeout as the least over every timer its modules hold (libuv, Go's
poller, tokio's driver) is pinned nowhere: a grep of `records/findings.md` for
`libuv`, `next_timeout`, `timer wheel`, `event loop`, `poll timeout` and
`kqueue` found none, and that survey joins §2's owed event-loop research. No
decision leans on it.

Next step: `pipeline-audit` re-audits §5's module and this section at DESIGN
level (status `draft`); the session dispatches `E357`'s revisit for (a) and (b).

## 10. ⚑ Revisit SN-46, 2026-11-22: the listeners ride `PollLSocks`, `next` is the wake's `(Maybe I64)`

⚑ §9's follow-ons are taken in text. SN-43 removed `sock-fd-number` and built
`sock-poll (=> (1 v PollSocks) (1 w PollLSocks) I64 SockPollR)`, each vector
entry a handle and its `ready` mark, the pollfd cell built at the TAL floor
on `poll2`'s model (E356 SPEC `:695`, `:1065-1070`). SN-44 gave
`hop-table-wake` the caller's next instant `(Maybe I64)` and `(1 j PollSocks)
(1 c PollLSocks)` beside `now` and the table; the wake lends its links'
`Sock`s onto the front of `j`, calls `sock-poll` once with `c`, restores the
`Sock`s last lent first, and answers `j` and `c` with their marks (E357 SPEC
`:214`, §16 `:1566-1593`). §2's row of link crossings (`:71`) read
`sock-fd-number`; §9 read the wake as it stood before SN-44 (`:549`,
`:561-563`, `:612-614`). Those lines are corrected in place; §5's module and
§9's calls stand.

- **The listeners.** The vector §9 names is `PollLSocks`: `tether-open`
  answers each listener as a `pl-cons` marked `false` in row order, the wake
  hands the vector back with each `ready` set by `poll`, and `tether-step`
  reads each listening entry's handle and mark from the vector's head. A
  listener at its room is held in its entry and never enters the vector, as
  §9 states.
- **The instant.** `tether-step`'s `next` is the wake's `(Maybe I64)`. The
  timeout is the wake's: the least of its links' next beats and `next` when
  `some`, less `now`; 0 when late or past; -1 with neither (E357 SPEC
  `:1590-1593`).
- **The caller.** `hop-table-step` passes `none` (E357 SPEC `:1595`), so a
  tether program calls `hop-table-wake` itself with its clock read, `next`,
  `ps-nil`, its `PollLSocks` and the table; §5 already has the module and the
  wake both take `now` as an `I64` (E403 SPEC `:111`). The `PollSocks` the
  wake answers is `ps-nil` for this caller; its `ps-cons` arm, which
  `sock-poll` never answers here, closes each `Sock` by `sock-close`, as
  `hop-table-step` does (`:1595-1602`).
- **The profile.** The tether program names `sock-poll` through the wake's
  module and `lsock-close` in its own column (SN13 `:333`); `sock-link.chiral`
  names no `LSock` crossing (SN-44).

Prior art: SN-43's nix `PollFd` built from a borrowed handle (NIXPOLL:18-21,
:38-48, FD-192 at `records/findings.md:5829`); the least-timer timeout's survey
stays owed as §9 records. No new source leans here.

Next step: `pipeline-audit` re-audits §9 and this section at DESIGN level
(status `draft`), beside `E403`'s SPEC-level re-audit of its §7.

## 11. Design re-audit, 2026-11-22, after SN-41 and SN-46

**AUDITED**, no FLAG. `E403` is minted; nothing minted here. Text-level: no
probe, no compiler. Four FIXes, line counts held.

- **Citation truth.** §9 and §10 were read against `E356`'s SPEC after SN-43
  and `E357`'s §16 after SN-44. The face `(Maybe I64) (1 j PollSocks) (1 c
  PollLSocks)`, the lending onto the front of `j` restored last lent first,
  the timeout (least of the links' next beats and `next` when `some`, 0 when
  late or past, -1 with neither, E357 SPEC `:1590-1593`), `hop-table-step`
  passing `none` (`:1595`) and the `ps-cons` arm closed by `sock-close`
  (`:1595-1602`) all hold as §10 states them. FIX: `PollSocks` opens at E356
  SPEC `:1065`, so the vectors are `:1065-1070` (§2 and §10, which read
  `:1068-1070`, `PollLSocks` alone); FIX: `sock-poll`'s face in E356's §1 runs
  to `:26`, so §2's row cites `:19-26`; FIX: §16 opens its face at `:1566`;
  FIX: §10 called §2's link-crossing row §3's.
- **Phantom feature.** None. §9 and §10 move the module's interface to the
  wake; the vectors and the timeout are `E356`'s and `E357`'s, cited as
  theirs, and the module builds neither.
- **Shape honesty.** §9's refused shape (accept per wake with no poll entry)
  and its kept one (handles lent, marks handed back) are two shapes, the
  refusal cited to `sock.port:31-35` and question 11.
- **Decision discipline.** §9's two follow-ons are taken in text by SN-44
  and marked so. The id ranges stand on SN-32: every tether link, accepted
  or dialled, from the local range, `SN18`'s second counter
  (`docs/arcs/parts/shrednet-SN18.md:935`), question 19 and §6 agreeing.
- **Mint packet.** Every `E#` named is minted. Residue for the catalog's
  minted row: it still reads "hop-table.chiral: … the wake closing an
  nl-tether silent", where §5 now puts the close in `sock-link.chiral`'s wake
  and the bound's def in `hop-table.chiral`; this run does not write the
  catalog.
- **Position sweep.** Unchanged by §9 and §10: a listener at its room stays
  out of the vector (question 9), and no descriptor integer leaves the floor
  (`records/author-calls.md:755`).
- **Prior art.** As §9 and §10: nix's `PollFd` from a borrowed handle and
  CPython's recomputed deadline (FD-192, FD-114); the least-timer survey
  stays owed and no decision leans on it.

Next step: `E403`'s SPEC-level re-audit of its §6 and §7.

## 12. ⚑ Revisit SN-59, 2026-11-22: reconnect pacing against FD-248

Trigger: FD-248 (`records/findings.md:6932`), items 5(b), 5(c) and 5(d) of
its `measured` field, read before this design. Every pin it cites was read
at the line it names. Questions 7 and 8 are corrected in place; the shape
stands: doubling to a cap, retried without limit, an early drop counted as a
failure, all of which FD-248 finds agreeing (item 5(a)).

- **What forgives a failure.** The reset after 64 beats up was looser than
  FD-248 measured. Its one connect per 65 beats is the plainest pattern; a
  peer that holds a link 64 beats, then drops each of the next four as soon
  as it opens, draws five connects in 99 beats, one per about 20, fifty times the
  cap's rate. Moving the reset out does not close it, because every reset
  buys back the whole ramp, eleven connects in 2,047 beats: a reset after
  one cap span still allows one connect per about 161 beats, after two (the
  Kubernetes proportion, K8SPODLC:387-388) one per about 285, and only after
  about nine does it reach the cap's rate. Halving the wait once per whole
  cap span of uptime holds every pattern at one connect per 1025 beats, the
  cap's own: each halving costs a cap span up and saves less than a cap span
  of later waiting.
  These are minimum mean cycles over the twelve waits (0, 1, 2 … 1024) and
  holds of 0 to 12 cap spans, computed by
  `records/probes/session-74287982-sn29-rate.py`.
  The halving is keyed to the cap's def, so a value that moves the cap moves
  the forgiveness with it, and a long-lived link (eleven cap spans, about 12
  minutes at `k` 6) is forgiven entirely, as Kubernetes forgives after ten
  minutes. Held as a wait in beats, not a count, so no second def bounds it.
- **The spread.** FD-248's item 5(c) holds: dispersal needs no entropy.
  The per-host bytes the tree already gives a node are its own party mark,
  `E385`'s `(Party party-crypto-form)` (E385 SPEC `:201`, `:232`), which a
  node's program already hands `hop-table-publish-summary`
  (`docs/arcs/parts/shrednet-SN18.md:1238-1239`); byte 0 of its digest is
  FNV-1a-64's low byte (E385 SPEC `:177`). The declared id, times 37, odd,
  separates one node's rows dropped together by one hub, 256 consecutive ids
  taking 256 shares. The share only lengthens a wait, by under a quarter, so
  it never tries sooner than the unspread schedule, which is gRPC's second
  requirement (GRPCCONNBACKOFF:45-46). The `insecure` party is self-asserted
  (`shrednet/SN33`), so a node may pick its share, which picks only its own
  delay. `E403` now builds after `E385` (`shrednet/SN16`, `specced`).
  FD-248's unsourced reading that each node's beat grid already spreads
  attempts by up to a beat is not leaned on.
- **The connect deadline.** FD-248 item 5(d): the deadline is the larger of
  the bound and the row's wait before the try, as grpc-go gives the dial
  the backoff (GRPCGOCC:1372-1373). A row holds at most one connecting
  socket, so the cost is bounded by the rows.
- **Where else it was said.** Question 19's weighed figure rested on the
  old reset and is corrected in place; §8 (`:504-505`) keeps the figure as
  that audit read it. The bank's row (`docs/banks/attack-position.md:552`)
  now matches the position row.

Prior art: FD-248's ten pins (gRPC, grpc-go, go-libp2p, WireGuard,
Kubernetes, AWS). A decaying count is in none of them (FD-248, "No source
publishes a decaying backoff count"); route flap damping, which decays a
flap penalty by a half-life (RFC 2439), is the nearest published rule known
to this run, unpinned and owed research, and no decision leans on it beyond
the computed bound above. ⚑ *Since pinned:* FD-250 (`records/findings.md:6958`)
agrees on halving per fixed span up, no forgiveness while down, the cap and a
fast first few failures; is silent on a worst-case rate; and finds no analogue
here of the over-eager suppression RFC 7196 corrected.

Next step: `pipeline-audit` re-audits questions 7 and 8 and this section at
DESIGN level, then `E403`'s SPEC carries them and is re-audited.

## 13. Design re-audit, 2026-11-22, after SN-59

**AUDITED**, no FLAG. `E403` is minted; nothing minted here. Text-level: no
probe, no compiler. One FIX, line counts through `:737` held.

- **Citation truth.** Each pin line §12 and questions 7 and 8 cite was read
  in `.planning/sources/`: GRPCCONNBACKOFF:35, :45-46; GRPCGOCC:1372-1373;
  K8SPODLC:387-388; AWSBLTIMEOUTS:133, which Amazon says of scheduled work,
  as question 7 states. E385 SPEC `:177`, `:201`, `:228-232` carry the byte
  order, `Party` and the three readers; `docs/arcs/parts/shrednet-SN18.md:1238-1239`
  hands the node's own `(Party k)` to the publish. FIX: question 7 and §12
  said a peer dropped four links "at once"; the pattern drops each of the
  next four as it opens, which is what the computation models.
- **Phantom feature.** None. No backoff, spread or connect deadline is built
  (`lib/` holds no shrednet module), and `E215` is unbuilt.
- **Shape honesty.** Three forgiveness rules are weighed by their computed
  worst case (a reset after 64 beats, after 1 to 10 cap spans, a halving
  per cap span), each a different rule; the spread's source is the one
  per-node value the tree designs, the party mark.
- **Decision discipline.** Questions 7 and 8 RESOLVED on FD-248's pins, the
  computed bound and `E385`'s minted SPEC. The `E215` deferral is withdrawn,
  since the spread needs no entropy; no NEEDS-AUTHOR opened or answered.
  The canonical values stay defs (question 12) and the forgiveness is keyed
  to the cap's def, so no value can loosen it apart from the cap.
- **Mint packet.** Every `E#` named is minted (`E385`, `E403`). Residue
  for the catalog's minted row, which this run does not write: its gate
  names "the backoff reset" among the mutants, now the halving (MB), and
  says nothing of the spread (MJ) or the grown deadline (MD).
- **Position sweep.** The flapping-peer row (`:341`) is held by
  construction with its gate, and the bank row (`docs/banks/attack-position.md:552`)
  agrees. The self-asserted party lets a node pick only its own share.
- **Prior art.** FD-248; the decay rule's nearest published kin, route flap
  damping, stays owed as §12 says. ⚑ *Since pinned:* FD-250.

Next step: `E403`'s SPEC carries questions 7 and 8 and is re-audited at
SPEC level.

## 14. ⚑ Revisit SN-70, 2026-11-22: the two-device half, observed by a step that starts the far end

Trigger: `records/author-calls.md:818`, ruled (b) 2026-11-22: *"a recurring
step of `SN29`'s phase that starts the far end on shredtower over SSH and
exchanges a value with it from this machine, deferring when shredtower does
not answer."* Its subject is how requirement 1's two-device half is observed,
and nothing else. Shape C, M2, T2, L1, questions 1 to 19 and every gate row
stand; the gate gains one step. `SN5`'s question 9
(`docs/arcs/parts/shrednet-SN5.md:197`) said this design's gate is loopback
alone, which was true when written and is the gap the ruling closes.

**This machine is often shredtower.** Builds and suites run on shredtower
through `tools/contain/remote.sh` (its header, `:6-9`), so the near end of a
suite run is often the host the ruling names as the far one. A step that took
shredtower as given would exchange over loopback on those runs and call it two
devices. So the far host is a setting, never a default, and the step checks it
names another machine before it counts anything.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 20 | How the gate observes two devices over IP | RESOLVED by the author's ruling (`records/author-calls.md:818`): a step of this row's phase, row T12 of `E403`'s gate, under the setting `CHIRALITY_TETHER_FAR` | follows Phase 20, the tree's one run that reaches another device: a named setting (`CHIRALITY_TRANSPORT_HOST`, `tools/test/transport.sh:70`), a reachability check before anything runs (`:176-177`), and a deferral that counts as neither pass nor failure and says so (`:188-199`, ruling `prog/samples/e130_http_get.prog:8-9`). It departs from Phase 20 twice: no default host, since a default of shredtower reads as this machine on every remote run; and the far program is started by the step, as the ruling's (b) asks, where Phase 20 calls a server it did not start |

- **The setting.** `CHIRALITY_TETHER_FAR` holds an SSH destination
  `user@a.b.c.d`, for shredtower `shea@100.64.0.5`. The address is a dotted
  quad: it is both the SSH address and the far listen row's `Quad`, the tree
  has no resolver, and `shredtower.shrednet` is in no `known_hosts`. SSH runs
  with `BatchMode=yes` and `ConnectTimeout=15`, as `remote.sh` does
  (`tools/contain/remote.sh:73`), so an unknown host key refuses and is never
  accepted on first use.
- **When it defers, and which it says.** The step reads, in order, and stops
  at the first that holds:
  1. the setting unset or empty: `DEFER T12 unset`;
  2. the setting not `user@` and four octets each 0 to 255: `FAIL T12
     setting`, since a far host named wrong is a configuration fault and not
     a silent one;
  3. the quad in `127.0.0.0/8`, `0.0.0.0`, or among this host's own
     addresses (the `/32 host LOCAL` entries of `/proc/net/fib_trie`, which
     the kernel writes and no tool is needed to read): `DEFER T12 same
     machine`, naming the address;
  4. `ssh` to the setting running `cat /etc/machine-id` failing: `DEFER T12
     silent`, with ssh's exit and its last stderr line, so a refused host key
     reads apart from a timeout;
  5. the far `machine-id` read and equal to this host's, both non-empty:
     `DEFER T12 same machine`, naming the id.
  Checks 1 to 3 run before any `ssh`, so an unset or local setting never
  leaves the host. A DEFER is never a pass. Past check 5 the far host has
  answered, and every later failure is `FAIL`, the reason printed, since a
  deferral there would let a broken tether read as merely unobserved; the
  one exception is `remote.sh`'s own `cannot reach` refusal
  (`tools/contain/remote.sh:76`), a far host gone silent between the check
  and the start, which reads `DEFER T12 silent` as check 4 does.
- **What the far end runs.** The listen half of T1's pair, the same program
  bytes T1 runs, compiled on this machine by the compiler under test and
  shipped: a `tether-listen` row at the far quad and a port `P`, never
  `0.0.0.0` (question 18), so the listener is reachable only on the
  interface the setting names. The near end runs T1's connect half with a
  `tether-connect` row to that quad and `P`. The value crosses `E403`'s
  tether: `sock-connect-start` and `sock-connect-finish` over `AF_INET`,
  `N3`'s listen, `node-link-tether`, never an `AF_UNIX` socket and never an
  SSH channel. SSH carries the program, its row file and its printed lines.
- **How it is started and stopped.** `remote.sh` gains a mode that ships named
  files and no tree (`E403` SPEC §13): the far program runs in a fresh
  directory under the same cgroup leaf, user namespace and `contain.sh` a
  remote build gets (`tools/contain/remote.sh:93-100`), under a memory cap
  and a deadline. `contain.sh` makes pid and mount namespaces and no network
  namespace (`tools/contain/contain.sh:148`), and `unshare -Ur` a user
  namespace alone, so the far program binds the host's own quad. The run ends when the far program exits after its exchange,
  or at the deadline, when `contain.sh` kills and removes its group
  (`tools/contain/contain.sh:17-22`, `:131`); either way the directory is
  removed and `contain.sh`'s line comes back on the step's output. A near end
  killed mid-run leaves the far run to its deadline, so nothing outlives it.
  The far host must admit a contained run as shredtower does
  (`tools/contain/shredtower-cgroup.sh`); a reachable far host that does not
  is `FAIL T12 far not contained`, never a bare run.
- **Exposure.** For its deadline the far listener is reachable by any host
  routed to the quad, the tailnet for shredtower. A stranger connecting
  first is a tether peer like any other (§The position, "strangers holding
  the room"): it can turn T12 red by taking the far program's exchange, and
  cannot turn it green, since T12 passes only when the near received the far
  program's value and the far program received the near's, and only the far
  host can listen at the far quad. A listener at `0.0.0.0` is refused by
  check: the far row writes the quad.
- **Mutant runs.** T12 runs once per phase run on the base tree and in no
  mutant run: it observes devices and discriminates nothing T1 does not. Its
  guards are gated every run without a network (`E403` SPEC §13, row T12g).

Prior art: Phase 20 (`tools/test/transport.sh:176-199`) is the in-tree
precedent and is followed. How published suites run a network test across two
hosts, and skip it when the second is absent (Go's `testenv`, Linux
kselftest's `net/` scripts, which put two network namespaces on one kernel and
so one machine), is pinned nowhere: a grep of `records/findings.md` for
`MustHaveExternalNetwork`, `testenv`, `multi-host`, `two hosts`, `two
machines` and `t.Skip(` found none (2026-11-22). That survey is owed research;
no decision here leans on it.

Size: the step adds about 90 lines over two files to §6's estimate (the step's
script about 70, `remote.sh`'s mode about 20). The catalog's minted row
(`:365`) names the loopback pair alone; this run does not write the catalog.

Next step: `pipeline-audit` re-audits question 20 and this section at DESIGN
level, then `E403`'s SPEC carries T12 and is re-audited at SPEC level.

## 15. Design re-audit, 2026-11-22, after SN-70

**AUDITED**, no FLAG. `E403` is minted; nothing minted here. Text-level: no
probe, no compiler, no `ssh`. Two FIXes, line counts through `:837` held.

- **Citation truth.** Read in place: `records/author-calls.md:818`, the
  ruling quoted whole and scoped to how requirement 1's two-device half is
  observed; `tools/test/transport.sh:70` (`CHIRALITY_TRANSPORT_HOST`, a
  default of `100.64.0.5`), `:176-177` (the `/dev/tcp` probe), `:189-199`
  (the DEFER block and its count); `prog/samples/e130_http_get.prog:8-9`;
  `tools/contain/remote.sh:6-9` (builds on shredtower, reached as `shea`),
  `:73` (`BatchMode=yes`, `ConnectTimeout=15`), `:93-100` (the cgroup entry,
  `unshare -Ur`, `contain.sh`); `tools/contain/contain.sh:17-22` (the group
  killed and removed at exit) and `:131` (`cgroup.kill`);
  `docs/arcs/parts/shrednet-SN5.md:197` (question 9). FIX: question 20 cited
  the DEFER block as `:189-199`; its banner opens at `:188`. FIX: §14 read
  every failure past check 5 as `FAIL`, but `remote.sh` exits 125 both when
  it cannot reach the host (`:76`) and when the far host has no leaf
  (`:96`), so a far host gone silent between the check and the start read as
  uncontained; its `cannot reach` line now reads `DEFER T12 silent`. Added
  on reading `contain.sh:148`: it makes no network namespace, so the far
  listener binds the host's quad, which §14 now says.
- **Phantom feature.** None. No `remote.sh` mode ships files without a tree
  (its `getopts` is `m:t:n:c:wo:`, `:54`), no phase reads
  `CHIRALITY_TETHER_FAR` (grep of every `.sh` and `.md`, 2026-11-22), and T1's pair is
  unbuilt; §14 says each is `E403`'s to add.
- **Shape honesty.** The ruling chose (b) over a recorded run (a); §14
  re-decides neither. Inside (b), Phase 20's default host is weighed and
  declined for a stated reason (this machine is often shredtower), and
  building on the far host is declined by shipping T1's bytes, so both ends
  run the compiler under test.
- **Decision discipline.** Question 20 is RESOLVED by the ruling, cited. The
  deferral covers silence and sameness, which the ruling and the brief name;
  a malformed setting and a far host without containment are FAILs with
  reasons, never deferrals, so no fault hides as unobserved. No NEEDS-AUTHOR
  opened.
- **Mint packet.** Every `E#` named is minted (`E403`). Residue for the
  catalog's minted row: it names the loopback pair alone and not T12; this
  run does not write the catalog. `SN5`'s question 9 still reads that no
  suite phase starts a program on a second device; `SN5` is reported, not
  edited here.
- **Position sweep.** The far listener is the network listener §The position
  sweeps, at the far quad for a deadline; its one new reading, that a
  stranger can turn T12 red and not green, is in §14. No class added.
- **Prior art.** Phase 20 followed; the two-host survey is owed, queries
  named, nothing leans on it.

Next step: `E403`'s SPEC carries T12 and is re-audited at SPEC level.
