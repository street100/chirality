---
row: shrednet/SN7
arc: shrednet
title: the connection type, a linear value naming its first link, over the hop table that owns every link's medium handle, schedule and outbox; three medium arms, connection-put and connection-hear, one poll loop
kind: primitive
origin: new
req: 1
status: audited
updated: 2026-11-22
---

# shrednet/SN7: the connection type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`; the roster row in
> `docs/arcs/shrednet-arc.md:175` reads `designed` since the design's commit
> `5b3da4f1`. Line numbers under `lib/` are at `0b56f63d`, unchanged at
> `5b3da4f1`; `lib/prelude/route.chiral` is `E350`'s build in flight, untracked.
> Audited 2026-11-19 (DESIGN level); the audit's fixes and probes P6 to P9 are
> folded in below.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:175`): the connection type, one
  linear value per connection carrying one `SN1` index per part, holding its
  media as a closed sum over `Way`'s medium arms (`.planning/REACH-MODEL.md:287`):
  a local stream over a unix `Sock`, a local bus over one `(Pool n)` per writer
  with each peer's pool held by the others as a read-only `PoolView` (`SN4`),
  and a tether over an AF_INET `Sock`. Two operations, `connection-put` one
  parcel on one medium and `connection-hear` the next parcel from any medium,
  readiness read by one poll. A new medium is one arm and one `.port`
  (`.planning/REACH-MODEL.md:303-305`). A profile's override of `E347`'s
  canonical beat values is this row's.
- **Serves:** requirement 1, one connection (`docs/arcs/shrednet-arc.md:138`):
  two independently started programs exchange a typed value through a
  connection on one machine, and two devices over IP, with one connection type
  above `Sock` and `LSock`. `E357`'s bus pair observes it, a frame each way and a stream link between its two programs (decisions 32, 33). ⚑ *2026-11-22: was `SN5`'s phase, which closed into that pair while its rows read one way; revisit SN-31.*
- **Handed on, settled.** The audited designs fix these inputs:

| from | what it fixes here | where |
|---|---|---|
| `SN9` (`E347`) | `connection-put` is a pure enqueue with a full arm returning the parcel; a closing connection takes its unsent parcels back by `outbox-drain` | `docs/arcs/parts/shrednet-SN9.md:337-339`, decision 1 at `:304`, decision 17 at `:320` |
| `SN9` | the link owns the medium handle and the outbox; the connection names its first link, and holds no handle | `:340-344` |
| `SN9` | the driver is one loop: `nb-poll` over every link's handle with the time to the earliest due beat; reads, drops idle, hands on the rest; writes at a due beat the frame built before it; a late wake writes once and counts missed beats | `:345-351`, decisions 11 to 13 at `:314-316` |
| `SN9` | a link holds at most one built frame; a short or refused write keeps the remainder, the next due beat finishes it, the covered beats count as missed; a closing link hands its unwritten frame and outbox back | `:352-356` |
| `SN9` | a read budget per link per wake, against a neighbour's unilateral `k` = 0 | `:357-360`, §The position at `:386` |
| `SN9` | the wire-rate gate row over a socketpair | `:361-363` |
| `SN9` | how a parcel carrying a descriptor rides an outbox | decision 16 deferred here, `:319` |
| `E347` SPEC | the canonical values are three defs in `beat.chiral`, read by this row's link constructor; a profile override of them is homed here | `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`, `:160-162`, `:362-366` |
| `SN8` (`E351`) | each medium arm fixes its pair as literals in its field types: stream and bus `(2048 8)`, tether `(1024 8)`; put takes a parcel at any row fitting inside the arm's pair, and hear yields at the pair its frame's field names (decision 11); a porttype handle takes the pair first and no `CryptoForm`; the bus pool a multiple of the frame length | `docs/arcs/parts/shrednet-SN8.md:324-335` |
| `SN10` (`E354`) | the bus pool holds 2404 B frames, a tether link moves 1380 B frames; each arm decodes at its own pair, and again at the pair the frame's field names; slot 0 is read by the two-guard form; `slot-idle` and a pad drop | `docs/arcs/parts/shrednet-SN10.md:340-349`, decisions 3, 10, 12, 13 at `:243`, `:250`, `:252`, `:253` |
| `SN4` (`E349`) | `pool-close` by the creator zeroes what every reader sees; which end closes when is the bus's protocol | question 11, `docs/arcs/parts/shrednet-SN4.md:607` |
| `SN4` | `concurrency/CC4` decides `Pool`'s lent state with this row, whose bus protocol says when a parcel is final | question 25, `:621` |
| `SN4` | one read per parcel and decode from the copy is this row's bus | the double-fetch row, `:672` |
| `SN42` (`E350`) | a route is `route-of first rest`, at least one step; a follower walks it by `route-next` | `docs/arcs/parts/shrednet-SN42.md:288`, `:292` |
| `SN41` (`E342`) | `connection`, `bus`, `tether`, `medium` free; `put` and `hear` spelled `connection-put`, `connection-hear`; a link type is `NodeLink`; a constructor takes its type's short prefix | `docs/arcs/parts/shrednet-SN41.md:215-218`, `:224`, `:231`, `:234`, `:250` |

- **Kernel facts in force** (the dispatch's, measured by `SN4` and `SN8`): a
  porttype installs before any data, so no porttype takes a data-kind index
  (`shrednet-SN4.md:861-862`); `con-with-targs` takes a data's index from the
  expected type (`shrednet-SN8.md:81`, P3); constructors stay callable from any
  importer until `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`).

## 2. What the tree holds

Measured 2026-11-19.

**The bank.** [[banks/wire]] §1 lists `Mark`, `Parcel`, `Bus`, `Way` and
`route` absent (`docs/banks/wire.md:96`), and the arc's census records
*"connection: nothing"* (`docs/arcs/shrednet-arc.md` §3, the `connection` row).
[[banks/port]] Shard 8 holds `Sock` and `LSock` as one wire in two protocol
states (`lib/ports/sock.port:19-20`). [[banks/profile]] defines a profile as
*"a typed conformance contract that stages a runtime, not a knob-set that
configures one"* (`docs/banks/profile.md:26`). No bank names a connection, a
link or the instance's holder of them. The concept is a sum of the shards below; none of them
assembles it.

**The socket face.**

| piece | state | where |
|---|---|---|
| `Sock`, `LSock` porttypes | built | `lib/ports/sock.port:19-20` |
| `sock-send`: sendall over `write(2)` with no flags; `send-err` holds a message only, so the `Sock` is gone on error | built (`E125`) | `lib/ports/sock.port:49-51`, `:72`; `lib/lowering/tal/sys.chiral:949-973`, the write at `:960`; routing `lib/lowering/tal/crossing-wraps.chiral:46` |
| a send to a closed peer raises SIGPIPE before `send-err` is built | open, PRB-229, owner `sys-face/SF15` | `records/lenses/problems.md` PRB-229; FD-206, `records/findings.md:6055` |
| `send-err` and `recv-err` drop the `Sock` with its descriptor open | open, PRB-228, owner `sys-face/SF15` | `lib/ports/sock.port:11`, `:28`, `:51`; `records/lenses/problems.md:2981` |
| `sock-recv`: one `read` into a fresh cell of the asked count | built (`E125`) | `lib/lowering/tal/sys.chiral:993-1020`; `crossing-wraps.chiral:47` |
| `socketpair`, `sock-connect` (unix), `nb-sock-connect-in` (AF_INET client) | built (`E126`, `E127`, `E129`) | `lib/ports/sock.port:65`, `:68`; `crossing-wraps.chiral:48` |
| `sock-listen`, `sock-accept` on a pathname unix address | built (`E338`) | `crossing-wraps.chiral:50-51`; `docs/elements/ledger.md:591` |
| listen-side AF_INET | `native-protocol/N3`, unstarted | `docs/arcs/native-protocol-arc.md:62` |
| `sock-send-fd`, the sender's copy closed on `sfd-ok` and `sfd-cut` | SPEC audited (`E199`), unbuilt | `lib/ports/sock.port:73`; `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:31`, `:83` |
| `nb-sock-send-rest`, `E199`'s worker: the tail of a send over `sendto` under `MSG_NOSIGNAL`, looping to the end on `nb-sock-send-go-t`'s spine; a TAL worker, no crossing key | SPEC audited (`E199`), unbuilt | `E199-…-SPEC.md:35`, `:79`; PRB-229's owner note, `records/lenses/problems.md:2996` |
| `sock-recv-fd`, five arms, the `Sock` on every arm | SPEC audited (`E339`), unbuilt | `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:20-23` |
| `nb-poll` over a raw cell of `pollfd` entries holding integer descriptors | lowered | `lib/ports/sock.port:79`; `crossing-wraps.chiral:33` |
| the pure poll builder: a `(List I64)` of descriptors packed with `POLLIN` alone | built (T3) | `lib/runtime/poll.chiral:43-53` |
| a crossing that yields a `Sock`'s descriptor number | none. `poll2` takes two `Sock`s and no more; `E106`'s `mux-step` is a skeleton whose pollset is a comment | `lib/ports/sock.port:76`; `lib/capability/lincoll.chiral:76-91`; grep of `lib/ports/` |
| `nb-poll`'s cell as a region buffer, `fcntl` cut to `F_GETFD` and `F_SETFD` | design (`E298`) | `docs/elements/catalog.md:729` |
| a crossing that duplicates a descriptor into a fresh `Fd` | none. The built `nb-dup2` is the pty's child wiring: raw integers, `dup2` onto a number the caller names, closing whatever held it, the copy inheritable across `exec`, no `Fd` minted. `E298` makes `fcntl`'s `F_DUPFD` answer `-22` | `lib/ports/pty.port:46`, `lib/lowering/tal/sys.chiral:603-608`, `crossing-wraps.chiral:59`; `docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md:105` |
| the raw floor over integer descriptors: `adopt-fd`, `read`, `write-fd`, `fcntl` | built | `lib/ports/fd.port:32-36` |

**The pool face.** `(Pool n)` with four crossings (`lib/ports/pool.port:13`,
`:26-31`); `pool-write` and `pool-read` are one byte-wise `nb-copy` each
(`lib/lowering/tal/bytes.chiral:59-61`; `nb-pool-read` at
`lib/lowering/tal/sys.chiral:1419`); `pool-close` zeroes the region upward from
offset 0, one byte at a time, then unmaps (`sys.chiral:1424-1456`). `E349`
(SPEC audited, unbuilt) adds `pool-map` answering a `(PoolView n)` with no
store crossing, `pool-view-read` on `nb-pool-read`'s body, and the creator's
seal word 23 (`docs/elements/ledger.md:602`). No crossing loads or stores one
aligned machine word in a pool.

**The time face.** `time-mono` on `Clock` is declared and routed to no floor
(`lib/ports/clock.port:32`); `sys-face/SF4` names its routing as wanted
(`docs/arcs/sys-face-arc.md:181`) on a row closed `built` under `E32`, and
the open row that routes the monotonic read is `clock/TI2`
(`docs/arcs/clock-arc.md:147`), beside `clock/TI1`'s record, whose `mono`
field is nanoseconds (`:146`). `E42`'s `wait-ms` folds the earliest
deadline into poll's timeout (`lib/runtime/supervisor.chiral:59-64`), and the
supervisor module imports `runtime/poll`, `ports/ports` and `capability/lincoll`
and declares a stub extern `notify` (`:25-27`, `:78`), so a composite that
imports it for `wait-ms` names `notify` and `lincoll`'s socket crossings. `E261`
charges every crossing the loaded composite's defs name
(`lib/typing/port-gate.chiral:1-20`).

**The linear collection.** `E106`'s `SockVec`, both cons fields quantity 1,
monomorphic, with `sv-drain` its only end (`lib/capability/lincoll.chiral:26-28`,
`:65-74`). A type variable carries no linearity (`checker-core/CK35`,
`docs/arcs/checker-core-arc.md:235`).

**The shrednet pieces, minted, none built** (`lib/protocol/shrednet/` does not
exist): `E341` `CryptoForm`, `E342` the name check, `E347` the beat and outbox
(face at `E347-…-SPEC.md:120-162`: `Beat`, `Outbox`, `outbox-put`,
`beat-fill`, `outbox-drain`, `beat-due`, `beat-canon-local`,
`beat-canon-tether`, `outbox-canon`), `E351` `Payload` and `payload-make`,
`E354` `Parcel`, `parcel-make`, `parcel-idle`, `enc-parcel`, `dec-parcel`,
`E350` `Route` and `route-next` (building). The profile form takes `ports`,
`target`, `memory` and `total` clauses only (`lib/surface/parse.chiral:822`).

### This run's probes

Source under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn7/`,
outside the repo, each through `tools/contain/contain.sh -- bin/chirality run`
on the promoted binary at `0b56f63d`. Each file declares `(data CryptoForm ()
(insecure))`, a constant `k`, `Payload` and `payload-make` as `E351`'s face
reads, and a stand-in queue `Q`. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| P1 | `NodeLink` with arms `(nl-stream (id I64) (1 s Sock) (box (Q f (Payload f 2048 8))))` and `(nl-tether … (Q f (Payload f 1024 8)))`; a monomorphic `LinkVec` with both cons fields at 1; a put generic in `(0 n) (0 h)` that cases the arm and re-makes the payload through `payload-make` at the arm's literal pair; a 2048 B payload put on each arm over two socketpairs, then every link closed through the vector | loads and runs, exit 31: the stream arm queued it (1), the tether arm refused it as `payload-wrong-length 2048` (30); every `Sock` closed once |
| P1b | the same vector's close written `(+ (link-close l) (lv-close t))` or through `let` | `load: field binder usage mismatch`: a linear binder inside an ω argument is scaled to ω; the close threads a one-field result sum instead |
| P2 | `(Connection k 2048 8)` with a quantity-1 field, taken at ω | `load: function parameter of a linear type at quantity omega`: the q1 field makes the data linear |
| P2b, P2c | put over `(1 c (Connection k n h)) (Payload k n h)` handed a `(Payload k 1024 8)` against a `(2048 8)` connection; a `(2048 8)` payload | `load: type mismatch`; runs, exit 7 |
| P3a, P3b | a linear connection dropped; duplicated into a `Pair` | `load: linear binder usage mismatch`; `load: linear field fst` |
| P3c | a connection whose q1 field is `(1 src I64)`, closed by returning `src` in an ω field | `load: field binder usage mismatch`: a q1 `I64` cannot leave into an ω position, so it can never be released |
| P3d, P3e | the q1 field a `(1 live Unit)`, closed by `(case live (unit …))`; the same connection dropped | runs, exit 6; `load: linear binder usage mismatch` |
| P5 | a socketpair with nobody reading its peer end, `sock-send` of 2400 B frames in a loop printing each count before the send | prints 0 to 49 and never returns from send 49: 117,600 B queued, then `write(2)` blocks; killed at the 15 s deadline, rc 137 |

P5 is the fact the driver's write path turns on: `sock-send` blocks a thread
once the kernel buffer holds 49 frames, so a beat loop over it stops for every
link when one neighbour stops reading.

**The audit's probes, the bus ring on x86-64.** The word crossings do not
exist, so the ring is modelled in C: one `ring.c` under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn7a/`,
`gcc -O2`, two processes over one `MAP_SHARED` memfd, the reader's map
`PROT_READ`, every frame byte a plain byte store or load as `nb-copy`'s loop
emits (`lib/lowering/tal/bytes.chiral:59-61`), the cursor one aligned 8-byte
`mov`, compiler barriers only and no fence instruction (`objdump`: no
`mfence`). Each run 4 s through `tools/contain/contain.sh -m 256`, writer flat
out unless paced. 2400 B frames, 32 ring slots after the header, budget 8.
**Measured on this host, a libkrun guest on x86-64, unpinned.**

| # | form | result |
|---|---|---|
| P6 | decision 13's reader as amended: window `[max(seen, c1 − 31), min(c1, start + 8))`, second load `c2`, frame `j` kept only when `c2 < j + 32`; every kept frame checked byte for byte against frame `j`'s pattern | flat out: 2,851,840 frames written, 9,312 kept, 2,842,528 lapped, **0 torn kept**; paced at 50 µs a frame: 77,504 written, 77,499 kept, 5 lapped, **0 torn kept** |
| P6m | the same reader with the second load skipped | flat out: **618,358 torn frames kept** of 722,884; paced: 0 of 63,788 |
| P7 | the window as first written, upper bound `min(c1, seen + budget)` | the reader stops for good at `seen` 8, `c1` 62: the window start passes the bound, nothing is copied, `seen` never moves |
| P8 | the cursor stored and loaded byte by byte, against one aligned word, a reader loading it in a loop | byte-wise: the cursor read going backwards 25 times in 4 s; aligned word: 0 |
| P9 | the close: `−1` stored as one word, then the cursor's eight bytes zeroed one at a time, 200,000 cycles, the reader classifying each load | zeroed upward from byte 0: every load negative, zero or a live value, **0** positive values outside the live range; zeroed downward from byte 7: **129,926** loads read a positive value such as `0x0000000000FFFFFF` as a live cursor |

P6m shows the probe sees tears, and P6 that the second load removes them. P7
is a defect the audit fixed in decision 13. P9 shows a `−1` marker resting on
the zeroing's direction; decision 16 clears the cursor by one word store first,
and P10 (the ⚑ at this file's end) measures that order.

### Prior art

- **A partial non-blocking send that keeps its remainder.** libwayland's flush
  sends with `MSG_NOSIGNAL | MSG_DONTWAIT` and advances its buffer by the
  count returned (FD-206, `records/findings.md:6069`, `WLCONNC:495`, `:503`);
  the kernel raises SIGPIPE only when nothing was sent and the flag is absent
  (`LXAFUNIXC:2390`, `LXSEND2:214-217`).
- **A sequence-cursor ring in shared memory** (FD-219, `records/findings.md:6393`).
  The Linux seqlock is the precedent for decision 13: its writer bumps the
  count before it rewrites, and its reader loads the count, copies, loads it
  again and ignores a copy the second load invalidates (`LXSEQLOCKH:211`,
  `:368`, `:377`). io_uring's rings, perf's ring buffer and the LMAX Disruptor
  publish by a counter stored after the data and never overwrite a slot the
  reader has not released, so they are precedent for publication alone. The
  x86-64 facts are the Intel SDM Vol. 3 at 325384-093US: 11.1.1 "Guaranteed
  Atomic Operations" (an aligned quadword is one access, NISDM3:18286) and
  11.2.2 "Memory Ordering in P6 and More Recent Processor Families" (stores
  seen in order by every processor, loads not reordered with loads,
  NISDM3:18174, :18204); on x86-64 the second load needs a compiler barrier
  and no fence (`LXX86BARH:50`, `:55`). The AMD manual, x86-TSO and Aeron
  were not read. The frame copy is plain byte moves, so fast strings do not arise.
- **A descriptor shared with several receivers.** `SCM_RIGHTS` is
  *"equivalent to duplicating"* the descriptor into the receiver
  (`LXUNIX7:441`, FD-206) and leaves the sender's open; `E199` closes the
  sender's copy by custody choice (`E199-…-SPEC.md:83`), so one copy reaches
  one peer.

## 3. The delta

Nothing of the connection layer exists. Against §2:

1. **The connection value** and its four operations: open against a link,
   put, close (draining its source), and hear, the next parcel heard on any link.
2. **The link**: the closed medium sum, each arm owning its handle, its
   outbox at its pair, its schedule, its one built frame, its stream tail and
   its counters; a linear vector of links; the plan that sizes it.
3. **The hop table** (REACH-MODEL's `Table`, `.planning/REACH-MODEL.md:288`):
   the instance's links, its heard queue, a closed link's unsent parcels and
   its id counters, and the buses it is on as a `buses` field typed by a parameter, one linear value, and its one-wake step.
4. **Crossings no row owns:**
   - a send that writes what the kernel takes now, keeps the `Sock` on every
     arm and never raises SIGPIPE; `sock-send` blocks (P5) and drops the `Sock`
     on error (PRB-228);
   - a receive that keeps the `Sock` on every arm, without waiting; `recv-err`
     drops it;
   - a poll whose cell is built at the floor from any number of handles, which nothing builds past `poll2`'s two ⚑ *said until 2026-11-22: a `Sock`'s descriptor number for the poll cell, which nothing yields; `records/author-calls.md:755` keeps the number at the floor (SN-43)*;
   - one aligned word stored into a `(Pool n)` and loaded from a `(PoolView n)`;
     `pool-write` and `pool-read` copy byte by byte, so a multi-byte cursor
     reads torn under a concurrent writer;
   - a second `Fd` for one open file, since one copy reaches one peer.
5. **The bus protocol**: the ring layout in a writer's pool, publication,
   torn and lapped reads, join and departure, the writer's close, and when a
   parcel is final (`SN4` questions 11 and 25).
6. **The profile override** of `E347`'s canonical values.
7. **`SN9` decision 16**, a descriptor and the outbox.

Not in the delta: the frame codec (`E354`), the audience views (`E358`), the schedule and the outbox
(`E347`), the router and its `Way` (`SN18`), forwarding's choice and its replay cache (`SN19`), the tether's
establishment and its greppable sites (`SN29`, `docs/arcs/shrednet-arc.md:197`),
the connection's remaining fields, its ends, socket and protocol, and their
printed form (`SN40`, `:208`), the stream establishment module and the protocol forms (`SN14`,
`:182`), and `time-mono`'s routing (`sys-face/SF4`).

## 4. The shapes

The tree does not settle the shape: `SN9` moved the handle out of the
connection, and `SN8` left open whether a link carries its pair in its type
or in its arm.

### Shape A: the connection holds its medium

- **Form:** the row's first text. Each `Connection` holds its own `Sock` or
  pool, and put and hear act on it.
- **Costs:** a handle per connection; one tether flow per connection.
- **Forbids:** sharing a link among connections, so the per-link schedule and
  the per-link seal `SN9` decided (`shrednet-SN9.md:290`, `:306`) have no
  owner. `SN9`'s audited call refuses it (`:340-344`), and `SN40`'s socket is
  an address with no handle part (`docs/arcs/shrednet-arc.md:208`).

### Shape B: one link sum whose arms fix their pair; a linear connection naming its first link

- **Form:** `NodeLink` is one closed sum, an arm per medium, each arm's
  outbox, built frame and tail typed at its literal pair (P1, `SN8`'s P5). The
  hop table holds every link in one monomorphic linear vector. `Connection`
  carries its link's `CryptoForm` and the pair as indices; open checks the
  first link's arm against the pair at run time; put re-makes the payload at
  the arm's literal pair through `payload-make`, the bridge from the erased
  pair to the literal one.
- **Costs:** one run-time re-make per put; a hear result with an arm per pair.
- **Forbids:** a tether link at `(2048 8)` and a stream link at `(1024 8)`, by
  construction with no maker; a caller's payload at another pair than its
  connection's, at check (P2b).

### Shape C: a link indexed by its pair, a link set per pair

- **Form:** `(NodeLink l n h)` holding a medium sum; the hop table holds one
  link set per pair as a field at its literal pair; a maker checks that the
  medium's row matches the pair.
- **Costs:** the medium against the pair held by a maker, open until `N54`
  (`SN8` decision 10's limit), since a data field cannot fix a constructor's
  index (`shrednet-SN8.md:83`, P5); two loops over two link sets; every new
  pair a new hop table field.
- **Forbids:** nothing B does not, and it admits a tether medium at `(2048 8)`
  through the open constructor.

### Shape D: a type and a set per medium

- **Form:** `StreamLink`, `BusLink`, `TetherLink`, each with its own set in
  the hop table.
- **Costs:** three copies of the wire state and the step; the stream and the
  tether share every operation.
- **Forbids:** nothing B does not.

## 5. The call

**Shape B.** It is the one shape where the medium and its pair agree by
construction, which P1 measured loading and running, and the driver walks one
vector. C and D buy nothing B lacks; C reopens a hold `N54` has not closed.

### The face

In `lib/protocol/shrednet/hop-table.chiral` (`(cat A)`, no crossing), `lib/protocol/shrednet/sock-link.chiral` (the `Sock` links' crossings) and
`lib/protocol/shrednet/pool-bus.chiral` (the bus's crossings), split along `SN13`'s protocols (decision 24), each data `CryptoForm`-first per E341, one `CryptoForm` per part (`SN1` decision 6): `l` the link's, and `p` the parcel's on every data holding a parcel, a payload or a view, each def instantiating `p` at `parcel-crypto-form` (decision 25). `HopTable` takes a third parameter `B`, the type of its linear `buses` field: `Unit` in a table with no bus, `(BusHandlesVec l)` in a bus program's; every def in `hop-table.chiral` over the table is generic in `B` and hands `buses` through untouched (decision 24). After `B` it takes `r`, `v`, `k` and `g`, the route, mark, party and grant parts the fields `SN18` adds are indexed by; no field of this element names them, and every def here is generic in them and hands them through (decision 31).
Sketch, for the SPEC to fix:

```
(data NodeLinkPlan ((l CryptoForm))
  (node-link-plan (beat (Beat l)) (depth I64) (room I64) (budget I64) (heard-room I64)))
(data LinkWire ((l CryptoForm) (p CryptoForm) (n I64) (h I64))   ; the wire state of one link, (n h) its frames' pair
  (link-wire (box (Outbox l (OutboxParcel p)))   ; a connection's parcels and forwarded onwards, an arm per row (decisions 21, 28)
             (built (BuiltFrame l p n h))            ; at most one frame, whole or its remainder
             (tail Bytes) (t0 I64) (last I64)        ; stream bytes short of a frame; start; last beat written
             (missed I64) (refused I64) (lapped I64) (dropped I64) (unopened I64) (pair-refused I64)))   ; pair-refused: forwards whose onward does not fit this link (decision 21)
(data NodeLink ((l CryptoForm) (p CryptoForm))
  (nl-stream (id I64) (plan (NodeLinkPlan l)) (1 s Sock) (wire (LinkWire l p 2048 8)))
  (nl-bus    (id I64) (plan (NodeLinkPlan l)) (wire (LinkWire l p 2048 8)))   ; its handles in the table's buses (decision 24)
  (nl-tether (id I64) (plan (NodeLinkPlan l)) (1 s Sock) (wire (LinkWire l p 1024 8))))
(data BusHandles ((l CryptoForm)) (bus-handles (id I64) (1 own (Pool 79332)) (1 fd Fd) (1 peers (PeerViewVec l))))   ; one bus link's handles, keyed by its id
(data PeerView ((l CryptoForm))
  (pv-pending (id I64) (1 s Sock))
  (pv-live    (id I64) (seen I64) (1 s Sock) (1 view (PoolView 79332))))
(data Connection ((l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64))   ; k the party part, s the socket part (decision 26)
  (connection (link I64) (source I64) (onward (List (refine I64 (>= 1) (<= 65534))))
              (client (SkeletonField l (Party k))) (destination (SkeletonField l (Party k))) (socket (SkeletonField l (Socket s))) (protocol (Protocol l)) (1 live Unit)))
(data HopTable ((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))   ; REACH-MODEL's Table; B is Unit or (BusHandlesVec l); r v k g the parts of the fields SN18 adds (decision 31)
  (hop-table (1 links (NodeLinkVec l p)) (heard <FIFO of (Heard l p)>)   ; a HopView or a Payload with its arrival, never a Parcel
             (unsent <a closed link's parcels by source, an arm per row>)
             (next-link I64) (next-source I64) (1 buses B)))   ; the buses it is on (.planning/REACH-MODEL.md:288); next-link the slot range, and the local range a second counter from 65535, its name the SPEC's (decision 29)
```

`connection-open` `(w n) (w h)`, a `(Route I64)` of link ids, the client and the destination each a `(SkeletonField l (Party k))`, the service a `(Maybe Bytes)`, and the hop table:
the route's first step is the first link, its rest the onward ids; answers
the connection, or a refusal: no such link, `(n, h)` no row or not fitting
inside the arm's pair, an onward id outside 1 to 65534, a route longer than `h - 1` onward
steps (`SN10` decision 12); the hop table returned on every arm. The opened connection holds the ends as passed, the socket `(sf-held (socket-of k d v))` when the destination is `(sf-held d)` and the service `(some v)` and `sf-opaque` otherwise, so its `s` is `socket-crypto-form`, and the protocol from the first link's arm (`nl-stream` to `pr-stream`, `nl-tether` to `pr-tether`, `nl-bus` to `pr-pool-bus`); `connection-skeleton-of` reads it into `E394`'s `ConnectionSkeleton` and hands it back (decision 26).
`connection-put`, pure, a `(1 c (Connection l k s n h))`,
a `(Payload parcel-crypto-form n h)` and the hop table: tests that `(n, h)` fits the arm's
pair, retypes the payload at its own row, `parcel-make`s there with the stored onward ids, `outbox-put`s it as that row's `ob-parcel` arm under the
connection's source; answers queued, or full with the payload, or the link
gone with the payload, the connection and the hop table returned on every arm.
`connection-close`: `outbox-drain` of its source, the built frame if its
parcel is this source's and none of it is written yet (the link then builds
another from `beat-fill` before its next due beat), and whatever `unsent`
holds for the source; answers the unsent parcels in the arm of the connection's row; an `ob-onward` arm under a connection's source does not arise, since `hop-table-forward` alone puts one and puts it under its inbound link's source `(- 0 inbound)`, below 0 where every connection's is 1 or above, and one met is dropped and counted in `dropped`. A frame
partly written stays and is finished at the next due beat, since dropping its
remainder would misframe the peer's stream. `connection-hear`: the oldest
heard entry, a `(Heard l p)`, with the hop table, or none with it. `Heard` holds a view and never a `Parcel`, one arm per audience and row, the row the frame's field named, each with its arrival (link id, peer id): `(heard-local-hop (link I64) (peer I64) (view (HopView p 2048 8)))`, `(heard-local-destination (link I64) (peer I64) (body (Payload p 2048 8)))`, `heard-tether-hop` and `heard-tether-destination` at `(1024 8)`, and `heard-radio-hop` and `heard-radio-destination` at `(256 3)`, each row named for the medium whose pair it is (decision 28); a hop arm is `E358`'s `pa-hop`, a destination arm its `pa-destination` (decision 10), so a delivered parcel is heard as its `Payload` and an onward one as its `HopView`.
`hop-table-forward`, pure, `(w n) (w h)`, `inbound`, the id of the link the view was heard on, a `(HopView parcel-crypto-form n h)` and the hop table: answers no such link when `inbound` names no live link; finds the link `hop-view-next` names, takes the view's onward by `hop-view-onward`, tests that `(n, h)` fits that link's pair (`(2048 8)` on `nl-stream` and `nl-bus`, `(1024 8)` on `nl-tether`), retypes the onward at its own row by `E358`'s `onward-make` at that row's literals, never at the link's pair, and puts it, as that row's `ob-onward` arm, on that link's outbox under the inbound link's own source `(- 0 inbound)` (`SN9` decision 6), which `next-source`, counting up from 1, never hands a connection, so each inbound link is bounded by the outbox's depth apart from every other and served in its turn of the round robin (`SN9` decisions 6, 7); answers queued, or the view back with no such link, or the view back with the pair refused when the onward is wider than that link or `onward-make` answers `none`, that link's `pair-refused` counted one and nothing queued, or the view back with full when that source is at the depth or the link at its room, the hop table returned on every arm (decision 21). The beat writer encodes an `ob-parcel` arm by `enc-parcel` and an `ob-onward` arm by `enc-onward`, each at the link's pair then the entry's row (decisions 21, 28). Whether to forward a heard hop, its replay cache and a refused view are `SN19`'s (decision 20). `hop-table-link`, pure, generic in `B`, a link id and the hop table: answers that link's arm with its plan, `hop-table-link-stream`, `hop-table-link-tether` or `hop-table-link-bus`, or `hop-table-link-none` when no live link holds the id, the hop table returned on every arm; it is how a module outside this element reads a link, and no such module cases `hop-table` (decision 30).
`hop-table-wake` (`=>`), in `sock-link.chiral` and generic in `B`: one wake at an instant its caller read from the monotonic clock, over `nl-stream` and `nl-tether` (decision 10's due beats, poll and reads), passing over `nl-bus`, whose beats and views `pool-bus-step` serves; the poll's timeout is the earliest due instant over every arm, and its one `sock-poll` holds every stream and tether `Sock` and the handles its caller lends it, each handed back with its ready mark, the cell built at the floor, and its timeout takes its caller's next instant too ⚑ *said until 2026-11-22: its cell holds, beside every stream and tether `Sock`, the descriptor numbers its caller hands it, whose readiness it answers; SN-43, SN-44*. `hop-table-step` (`=>`), in `sock-link.chiral` at `(HopTable l p Unit)`: one wake, threading the clock handle its caller holds
for the monotonic read (decision 11), then `hop-table-wake`; a table holding an `nl-bus` arm is refused and answered untouched, an arm only the open constructor builds at `Unit` until `enforcement/N54`; a link whose peer hung up is closed
inside the wake, its handle closed, its outbox drained and its unwritten frame
taken back into `unsent` by source, a forwarder's parcels discarded and counted
(`SN9` decision 17), and every other link's entries under the closed link's source `(- 0 id)` drained by `outbox-drain`, discarded and counted alike; a frame another link already built is written at its beat. `hop-table-close`, in `sock-link.chiral` and generic in `B`: every link drained and every `Sock` closed, the unsent parcels returned by source and `buses` answered back, so the module owning the handles ends them (`SN13` F4) and a table at `Unit` ends by one `case`. In `pool-bus.chiral`, at `(HopTable l p (BusHandlesVec l))`: `pool-bus-open` creates the writer's pool by `pool-create` and hands the pool and its `Fd` to `node-link-bus`, the arm's maker in `hop-table.chiral`, which adds the `nl-bus` arm to the links and its `BusHandles` to `buses`, and hands both handles back on refusal; `pool-bus-step` reads the clock, writes each bus arm's due beat into its pool and scans its live views at that instant, then calls `hop-table-wake` with every peer's join `Sock` lent in a `PollSocks`, so one `sock-poll` covers both, puts each back and runs the joins and departures whose marks read ready (SN-44; ⚑ *said until 2026-11-22: every peer's join `Sock` number from `sock-fd-number`, one `nb-poll`*); `bus-offer` (decision 18); `pool-bus-close`: `hop-table-close`, then for each `BusHandles` the
bus link's cursor cleared by one word store of 0, its pool closed, its `Fd` closed, each
view closed by `pool-view-close` and its join `Sock` by `sock-close`; the unsent parcels returned by
source. The types order the ends: a `Connection` is consumed only by
`connection-close`, which takes the table, so every connection closes before
`hop-table-close` can run.

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the linear holder of every link is `HopTable`, REACH-MODEL's `Table`, *"what this instance knows: buses it is on, tethers it holds, peers it has heard, marks it holds, routes it has joined"* (`.planning/REACH-MODEL.md:288`), spelled by `SN41`'s check (`docs/arcs/parts/shrednet-SN41.md:233`). It is no new part: this row gives it the fields REACH-MODEL's first two clauses name, the buses it is on and the tethers it holds, as the link vector holding every link's wire state with the local streams beside them and the `buses` field holding each bus's handles at a type the table takes as a parameter (decision 24), and the heard queue and id counters those links need; `SN18` adds the peers heard, the marks held, the routes joined and the manifest read. The connection names its first link and its outbox source, and holds no handle | RESOLVED | `SN9` item 2 (`shrednet-SN9.md:340-344`); `SN40`, no per-program handle part (`docs/arcs/shrednet-arc.md:208`); the socket ruling, under which the socket is an address, the handle question dissolves, and no name may conflict with one the tree assigned (`records/author-calls.md:785`); the naming ruling, a program-level type named for what it is (`:786`); the author's refusal in session on 2026-11-18 of a coined name for the instance's holder has no row yet (residue 6); `SN42` already types `SN18`'s router over `HopTable` (`docs/arcs/parts/shrednet-SN42.md:303-304`), so the router reads the table these links live in; `SN13` decision 8 keeps the bus's handles in this one holder (`docs/arcs/parts/shrednet-SN13.md:369`). ⚑ *2026-11-19: the bus arm held its pool, kept `Fd` and peer views inside `NodeLink`; revisit SN-10 against `SN13`.* |
| 2 | the medium is one closed sum, `nl-stream`, `nl-bus`, `nl-tether`, each arm fixing its pair in its field types: `(2048 8)`, `(2048 8)`, `(1024 8)`, the pair of every frame the link writes and reads; the parcels it carries sit at any row fitting inside it (decision 28). These three literals are the one statement of the arms' pairs, which `SN18`'s `hop-route-pair` reads for its hop arms (`docs/arcs/parts/shrednet-SN18.md:340-347`) | RESOLVED | Shape B; P1; `SN8` items 1 and 2 (`shrednet-SN8.md:326-331`), decision 4 (`:246`, two media at one pair are one type). A radio arm, when `w-near`'s medium exists, is one arm at `(256 3)` and one `.port` (`.planning/REACH-MODEL.md:303-305`) |
| 3 | the connection is linear by a `(1 live Unit)` field, released only by `connection-close`'s `case` | RESOLVED | the row's *"one linear value per connection"*; P2 to P3e: a q1 field makes a data linear, a q1 `I64` can never be released (P3c), a q1 `Unit` is released by one `case` (P3d). Linear now so that a part the connection gains at the upgrade with a quantity of its own (an end-to-end key under `K36`, `SN30`, `docs/arcs/shrednet-arc.md:198`) changes no caller: requirement 5 (`:156`). Close is where unsent parcels come back (`SN9` decision 17), so no connection's parcels are forgotten. Unrestricted was the other form: a dropped connection's parcels still go out, and nothing is lost, but the quantity would change at the upgrade. Named limit: until `enforcement/N54` an importer can build a `Connection` by its constructor, naming another connection's source, or case one open and release the token without `connection-close`; the parcels such a connection queued still go out, and the hold is `N54`'s (`docs/arcs/enforcement-arc.md:608`), as `SN8` decision 10's is |
| 4 | put tests that `(n, h)` fits the arm's pair, as open already tested, and retypes the payload at its own row by `payload-make` over `payload-bytes`, the row chosen by comparing `(n, h)` with each row's literals, so the length never changes; never at the arm's pair. A refusal of the test, the retype or `parcel-make` maps to put's refusal, never a truncation. ⚑ *2026-11-22: put re-made the payload at the arm's literal pair and open checked the arm equal to `(n, h)`; revisit SN-17 against ruling (b), `records/author-calls.md:814`.* | RESOLVED | P1, P2b; `SN8` decision 10, the constructor open until `N54` (`shrednet-SN8.md:252`); `SN8` decision 11, no hop re-makes (`:253`); the checker carries no index equation into a branch (`E357` SPEC §2 row F, Q3b), so a payload at a pair read at run time reaches a literal row only by a retype; probe Q7 at this file's end |
| 5 | the write: a new crossing `sock-send-some`, one `send(2)` under `MSG_DONTWAIT \| MSG_NOSIGNAL`, answering `ss-sent` with the count, `ss-again` (`EAGAIN`), `ss-closed` (`EPIPE`, `ECONNRESET`), `ss-err` with the errno, the `Sock` on every arm. A partial count keeps the frame's remainder as the link's built frame | RESOLVED | P5: `sock-send` blocks the loop; `SN9` item 4 (`:352-356`); libwayland's flush (FD-206, `records/findings.md:6069`); SIGPIPE only without the flag (`LXAFUNIXC:2390`). The body issues `sendto` as `E199`'s `nb-sock-send-rest` does (`E199-…-SPEC.md:35`, `:79`), once, where that worker loops to the end and so blocks on a full buffer. Refused: `SOCK_NONBLOCK` at creation, which changes `E126`'s, `E127`'s and `E338`'s every caller; `O_NONBLOCK` by `fcntl`, which `E298` refuses (`docs/elements/catalog.md:729`); writing on `POLLOUT` with the sendall, which blocks when the frame exceeds the free space |
| 6 | a remainder is finished at the next due beat, never on writability, and the beats it covers count as missed; the poll asks `POLLIN` alone | RESOLVED | `SN9` item 4: every write instant stays a beat instant, so write timing never follows the kernel buffer |
| 7 | the read: a new crossing `sock-recv-some`, one `recv(2)` under `MSG_DONTWAIT` of at most `budget × L` bytes into a fresh cell, answering `rs-bytes`, `rs-again`, `rs-closed`, `rs-err` with the errno, the `Sock` on every arm. Bytes join the link's tail, whole frames of `L` (2404 B on a stream, 1380 B on a tether) are cut from its front and decoded by `dec-parcel` at the arm's pair, and on `parcel-dec-pair` again at the row the frame's field names (decision 28), the remainder (under `L`) kept | RESOLVED | `SN9` item 5 (`:357-360`); `SN10` item 1 (`shrednet-SN10.md:342-344`). The custody of `sock-recv`'s error arm is PRB-228's, `sys-face/SF15`'s; a new crossing leaves that row unblocked and lets `SF15` re-point onto this body, as PRB-229 already proposes for `sock-send`. Refused: `E339`'s `sock-recv-fd`, which keeps the `Sock` on every arm but would put the descriptor-receiving crossing in every stream and tether read, so no protocol reading a stream could leave it out of its port set, against requirement 2 (`docs/arcs/shrednet-arc.md:142`); `recv(2)` with no control buffer installs nothing a peer attaches (FD-206: `LXUNIX7:572`, `:580`; `SN3` K3) |
| 8 | the read budget: at most `budget` frames per link per wake, `budget` a plan field, 8 canonical; on a bus the budget is per peer view. The heard queue holds at most `heard-room` entries per link, each a `Heard`, a view and never a `Parcel` (decision 10), a plan field, 256 canonical (`E347`'s `r`): a stream or tether link whose share is full is not read that wake, so its bytes wait in the kernel buffer and its sender's writes stall; a bus view reads on, and a frame past the share is dropped and counted in `dropped`, as a lapped frame is | RESOLVED by this design as sizing values | `SN9` item 5: a neighbour that picks `k` = 0 fills its own kernel buffer and stalls its own writes (`shrednet-SN9.md:357-360`). The driver wakes at least once per due beat, 4 ms at the canonical local `k` = 2 (`SN9` decision 14, `:317`), and a peer on that schedule sends one frame per beat, so a budget of 8 drains in one wake the backlog of a wake up to 8 beats (32 ms) late, and bounds one wake's decode at 8 frames of 2404 B per link, two decodes each at most (attack-position Shard 4, the decode-cost row). Without `heard-room` a neighbour flooding real parcels grows the heard queue without bound while the program is not hearing (CWE 400, 770); `E347`'s depth and room hold a parcel only once it is in an outbox |
| 9 | the poll: a new crossing `sock-poll`, `(=> (1 v PollSocks) (1 w PollLSocks) I64 SockPollR)`, a linear vector of `Sock`s and one of `LSock`s lent to it, the pollfd cell built at the floor from the handles' words, `poll(2)` once, both vectors handed back in order with a ready mark per entry; no descriptor number leaves the floor (`records/author-calls.md:755`, ruled (b)); `E356` SPEC §6 ⚑ *said until 2026-11-22: a new crossing `sock-fd-number`, `(=> (1 s Sock) SockNumberR)`, the number and the `Sock` back, an identity body; the hop table packs the numbers into the `nb-poll` cell in the pure builder's form; revisit SN-43* | RESOLVED | nothing yields a `Sock`'s number (§2); `poll2` stops at two. The number is no authority: the mint over it is `adopt-fd`, and the raw floor over it is `read` and `write-fd` (`lib/ports/fd.port:32-35`); a shrednet protocol's port set leaves all three out and `E261` refuses a program naming them, and `E262` holds the mint. Refused until 2026-11-22: a typed poll over a linear vector, a TAL walk over a linked structure for no guarantee the profile gate does not already give, a refusal `:755` reverses, since the guarantee it buys is the stale-descriptor class its option (a) names, which no profile gate holds; a crossing writing the number into `E298`'s region-buffer cell, which ties this row to `E298`'s unbuilt cell type |
| 10 | one wake of `hop-table-step`: read the monotonic clock; for each link whose beat is due, finish the remainder or write the built frame, count missed beats, then build the next frame from `beat-fill` (idle encoded once per link); poll every stream and tether `Sock` and every bus peer's join `Sock` for `POLLIN`, the timeout the earliest due instant; read each ready link within its budget and its heard share; scan every live bus view; read each decoded parcel by `E358`'s `parcel-audience` at the literal row its frame's field named, the one reader of slot 0: `pa-idle` drops, `pa-unopened` drops and counts in the link's `unopened`, `pa-hop`'s `HopView` and `pa-destination`'s `Payload` join the heard queue as a `Heard` with the arrival, and the decoded `Parcel` is held no further; the next frame's encode is `enc-parcel` for an `ob-parcel` arm and `enc-onward` for an `ob-onward` arm, at the link's pair then the entry's row; a link whose read answers closed is closed (the face, `hop-table-wake`). Under decision 24 the wake divides by module: `hop-table-wake` serves the stream and tether links and polls, and `pool-bus-step` writes the bus arms' due beats and scans their views at the same instant before calling it, lending it the join `Sock`s, so one `sock-poll` per wake still covers every `Sock` (SN-44) and every arm's writes precede the poll | RESOLVED | `SN9` items 3 to 5 and decisions 11 to 13 (`:314-316`, `:345-360`). The fold of the earliest instant is written here: importing `E42`'s supervisor for `wait-ms` names its stub `notify` and `lincoll`'s socket crossings in the composite (`lib/runtime/supervisor.chiral:25-27`, `:78`; `lib/typing/port-gate.chiral:17-20`), which every shrednet protocol would then have to admit. The arithmetic is `wait-ms`'s (`:59-64`). The read is `E358`'s (`docs/arcs/parts/shrednet-SN12.md:247`, decision 1, and its §5 item 1, `:298-309`): a node holds no heard `Parcel` past one step, the parcel-side twin of `SN42` decision 9 (`shrednet-SN42.md:292`). In the `insecure` form `dec-parcel` refuses a nonzero key, check or tag byte first (`shrednet-SN10.md:248`) and the step counts it in `refused`, so `unopened` stays 0 from the wire until `SN30` and `SN31` fill the arm (`shrednet-SN12.md:253`). ⚑ *2026-11-19: was a split on slot 0 written in the step, idle and pad dropped and whole parcels queued for `slot-deliver` and `slot-next`; revisit SN-05 against `E358`.* ⚑ *2026-11-19: was one step in one module serving every arm; revisit SN-10 against `SN13`.* |
| 11 | the clock is the monotonic read `clock/TI2` routes, through the porttype that row names (today `Clock`'s `time-mono`, milliseconds); the handle is the caller's, threaded through `hop-table-step` or `pool-bus-step`, and the step reads it once per wake | DEFERRED(`clock/TI2`) | `docs/arcs/clock-arc.md:147`, the open row routing the monotonic read; `sys-face/SF4` records the same want on a row closed `built` (`docs/arcs/sys-face-arc.md:181`), the home `SN9` decision 13 named (`shrednet-SN9.md:316`). `clock/TI1`'s record carries `mono` in nanoseconds (`clock-arc.md:146`), so the unit is fixed by whichever read `TI2` routes, and the beat arithmetic converts once at the read |
| 12 | the bus: each member owns one `(Pool 79332)` it created by `pool-create`, the most hardened kind, sealed 23 (`E349`): 33 slots of 2404 B, slot 0 the header whose first 8 bytes are the cursor, slots 1 to 32 a ring of `R = 32` frames. Frame `j` goes in slot `1 + j mod 32`; the writer copies the frame with `pool-write`, then stores `j + 1` into the cursor with one aligned word store. ⚑ *2026-11-22: was `(Pool 79200)`, 33 slots of 2400 B, before `SN10`'s frame gained its pair field (`records/shrednet.md` SN-16); revisit SN-17.* | RESOLVED | `SN8` item 4, a multiple of the frame length (`shrednet-SN8.md:334-335`); `SN10` item 1; `SN4`'s receiver kind (`shrednet-SN4.md:453-472`). While the writer fills frame `c` it may be overwriting frame `c − 32`'s slot, so a reader that loaded cursor `c` can take 31 frames, 124 ms of slack at the canonical `k` = 2; the size is a fixed literal in the arm's type since a pool's size is its type's (`lib/ports/pool.port:13`) |
| 13 | a reader of a live view, each wake: load the cursor `c1`; `c1 < 0` or `c1 < seen` is the writer's close; else let `start = max(seen, c1 − 31)` and copy frames `start` up to `min(c1, start + budget)`, one `pool-view-read` each; load the cursor again as `c2`; `c2 < c1` discards the batch and closes the view; any frame `j` with `c2 ≥ j + 32` was lapped and is discarded and counted; the rest decode; `seen` becomes the batch's end. Frames below `start` count as lapped | RESOLVED | the writer starts rewriting frame `j`'s slot only after storing cursor `j + 32`; frame bytes are stored before their cursor, and a later load cannot see an older store than an earlier load saw, so a copy that met any byte of frame `j + 32` is followed by a `c2 ≥ j + 32`. Measured: P6 kept 0 torn frames of 2,851,840 written flat out and of 77,504 paced, and P6m, the second load skipped, kept 618,358 torn. The upper bound runs from `start`; bounded from `seen`, a reader more than `budget` behind the window copies nothing and never advances (P7). Each frame is copied once and decoded from the copy (`SN4`'s double-fetch row, `shrednet-SN4.md:672`). The ordering is the SDM's at 325384-093US (FD-219, `records/findings.md:6397`): stores are seen in program order by every processor and loads are not reordered with loads (NISDM3:18174, :18204), Example 11-1 (NISDM3:18322-18334) applied once for publication and once for validation; P6 and P8 measure it on one host. The Linux seqlock's read side is the precedent (§2), and on x86-64 its read barrier is a compiler barrier alone (`LXX86BARH:50`, `:55`), so the second load needs no fence instruction, only to be emitted after every copied byte as a fresh load; a target with weaker ordering needs fences in the two word crossings, a property of the target's floor. Each access is its own crossing call and the optimizer merges no loads (`lib/lowering/upper/optimize.chiral:1`, FD-219); the SPEC confirms `optimize` moves no load or store across one on an effectful def |
| 14 | the cursor is one aligned 8-byte access: new crossings `pool-write-word` on `(Pool n)` and `pool-view-read-word` on `(PoolView n)`, each at an offset bounded `0 ≤ off`, `off + 8 ≤ n`, `off mod 8 = 0` | RESOLVED | `pool-write` and `pool-read` are byte-wise (`bytes.chiral:59-61`), and a cursor read byte by byte while it moves from `255` to `256` can read `0`: P8 read a byte-wise cursor going backwards 25 times in 4 s and an aligned word never; an aligned quadword is one access (NISDM3:17879, :18286, FD-219). Each body is one `ti-sput` or `ti-sget` at `sw64`, one `mov` (`lib/lowering/x64/mach.chiral:730-748`), slot `i` at `base + 8i` by the pool's `base − 8` idiom (`lib/lowering/tal/sys.chiral:1319-1321`); `nb-get-u64` and `nb-put-u64` are eight byte loads and eight byte stores (`lib/lowering/tal/bytes.chiral:483-520`, `:534-566`), so a body built on them is P8's torn cursor. The pool's base is an `mmap` address, page-aligned, so offset 0 is aligned. The offset check follows `pool-read`'s exit on an out-of-range offset (`sys.chiral:1419`), whose refined surface is `memory-discipline/M15`'s (`docs/arcs/memory-discipline-arc.md:238`); the offsets here are this module's constants. Refused: a one-byte cursor modulo 256 over the existing byte crossings, which needs no new crossing and misnumbers every frame for a reader more than 255 frames behind, so it delivers the wrong frames as the right ones |
| 15 | when a bus parcel is final (`SN4` question 11's protocol, question 25's half for `Pool`): at its cursor's publication, and it stays untorn until the cursor reaches `j + 32`, which the reader's second load detects. No lent state on `Pool` is needed on the bus's account | RESOLVED for this row; `concurrency/CC4` keeps `PoolRw`'s and any other caller's | `shrednet-SN4.md:621`; decision 13 |
| 16 | the writer's close: one word store of `0` into the cursor by `pool-write-word`, then `pool-close`, then `fd-close` of the kept `Fd`; a reader reads a cursor below `seen`, or negative, as closed | RESOLVED | `SN4` question 11 (`:607`). Every value a reader loads from the cursor is one a word store wrote. The word store precedes every zeroing store (NISDM3:18176, :18204), so a reader whose copy met a zero byte loads `c2` = 0, below `c1`. `pool-close`'s byte stores then reach the cursor's eight bytes (`sys.chiral:1424-1456`), each writing the 0 the word already holds: a load returning a byte older than the word store and one written after it would split one aligned word store (NISDM3:18286) or see two stores out of order (NISDM3:18204), so no loaded value turns on how a quadword load combines with byte stores, for which the SDM states no rule and on a signalling word advises against (NISDM3:17976-17978, FD-219). The types fix the order: `pool-close` consumes the `(Pool n)`, so no word store follows it. The zeroing's direction is free: P10 loaded no mixed value with the word store and 4,619,634 without it. The hop table's gate reads the cursor through a peer's view between the word store and `pool-close`. A reader with `seen` 0 that loads 0 sees no close by the cursor and learns it from the join `Sock` (decision 17). ⚑ *2026-11-19: was a word store of `−1` then `pool-close`, the marker surviving the byte zeroing of its own word only because the zeroing runs upward (P9), which read byte stores and a word load on one location (FD-219, `records/findings.md:6397`).* |
| 17 | a member that dies unclosed: each live view keeps the join `Sock` it was admitted over, polled for `POLLIN`; `rs-closed` there, or any bytes after the join, closes the view and the `Sock` | RESOLVED | silence on a fixed link reads the same whether the writer stopped or left (`shrednet-SN9.md:330-331`), so the kernel's hang-up is the only departure signal; without it a departed writer's mapping is held for the hop table's life |
| 18 | join: `bus-offer` duplicates the bus link's kept `Fd` and sends the copy over a connected unix `Sock` with `sock-send-fd` and an 8-byte header naming 79332, and adds `pv-pending` with that `Sock` to that bus's `BusHandles`; when it reads ready, `pool-bus-step` runs `sock-recv-fd`, checks the header, `pool-map`s at 79332, closes the `Fd` that `pool-map` hands back on its success arm (the mapping outlives it), and makes `pv-live`. Every refusal (`rfd-refused`, `pm-size`, `pm-unsealed`, a wrong header) closes what it received and the `Sock` and is counted | RESOLVED | `E199` closes the sender's copy on `sfd-ok` (`E199-…-SPEC.md:31`), so one `Fd` reaches one peer; `pool-map` answers every arm with the `Fd` (`docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md:28`; `docs/elements/ledger.md:602`) |
| 19 | a new crossing `fd-dup`, `F_DUPFD_CLOEXEC` at a constant command in its own body, issuing `fcntl` (72) in its own body, outside `nb-sys-fcntl`, answering both `Fd`s, or the errno with the original | RESOLVED | decision 18; no crossing duplicates into a fresh `Fd` (§2). The built `nb-dup2` (`lib/ports/pty.port:46`) cannot serve: it writes onto a number the caller names, closing what held it, leaves the copy inheritable, and mints no `Fd`, so a typed caller would need `adopt-fd`, which a shrednet protocol's port set leaves out (decision 9). `E298`'s cut of `fcntl`'s commands is about pointer seats and the generic command word; a dedicated key with a constant command and no pointer seat sits outside that refusal, as `E298`'s own `F_GETFD` and `F_SETFD` bodies do. Refused: a chain where each holder forwards its only copy, whose last holder is a single point the bus's membership depends on |
| 20 | a bus frame reaches every member: the medium has put and hear and no address (`.planning/REACH-MODEL.md:136-140`), and `SN9`'s bus link is the writer's pool (`shrednet-SN9.md:306`). Every member hears it and reads it by `parcel-audience` like any frame, so a `slot-deliver` frame is a `pa-destination` at every member and a `slot-next` frame a `pa-hop` at every member, read in each member's own link-id space. What a member does with a `slot-next` frame heard on a bus, and whether a route may name a bus hop that is not the last, is the router's and the forwarder's, and so is whether any heard hop is forwarded; the put, once chosen, is decision 21's `hop-table-forward`; telling the addressee apart among the members who receive a delivered frame is the end-to-end seal's | DEFERRED(`shrednet/SN18`), DEFERRED(`shrednet/SN19`) | `docs/arcs/shrednet-arc.md:186-187`; in the insecure form no member is told apart, and after `SN30` the members holding the bus link's key are (`SN34`, `:202`), and only the addressee opens the end-to-end tag (`SN30`, `:198`). The medium cannot address one member, so no form of this row could; handed on as constraint 2 below |
| 21 | `SN9` decision 16: no parcel carries a descriptor. A descriptor crosses only at a bus join, over the join `Sock`, before the view's first read; the outbox stays generic at ω. What rides a link's outbox is an `OutboxParcel`, an arm per kind and row (decision 28): an `ob-parcel` arm, a connection's `Parcel` from `connection-put`, or an `ob-onward` arm, a forwarded `OnwardParcel` from `hop-table-forward`, which takes it from a `HopView` by `hop-view-onward` and puts it on the link `hop-view-next` names and no other, under the source `(- 0 inbound)` of the link it was heard on (`SN9` decision 6); the beat writer encodes an `ob-onward` arm by `enc-onward`, and no `Parcel` is held for it. The view's onward is typed at the view's erased pair `(n h)` and each entry arm at a literal row, so the forward tests that `(n h)` fits the next link's pair and retypes the onward at its own row by `E358`'s `onward-make` before the put, as `connection-put` retypes a payload by `payload-make` (decision 4); the length never changes and no hop re-makes at its link's pair (`SN8` decision 11). `onward-make` answers `none` when the view's pair is no row, and, until `enforcement/N54`, for an open-built onward whose body does not fit its pair; the forward answers an onward wider than its next link, and that `none`, as its own outcome, the view back with the pair refused, apart from no such link and full, and counts it in the link's `pair-refused`. A route read at its narrowest never makes a wider onward; a forged frame can. It is never a throw, and never a drop without that count. So a forwarded parcel keeps its pair. ⚑ *2026-11-22: every onward went under source 0, so one inbound link at depth refused every other link's forward toward the same next link; revisit SN-23 against `SN9` decision 6, found by `SN19`'s audit (`shrednet-SN19.md:259`).* ⚑ *2026-11-22: the forward re-made the onward at the next link's literal pair and refused every other pair; revisit SN-17 against ruling (b), `records/author-calls.md:814`.* ⚑ *2026-11-19: the outbox held `(Parcel parcel-crypto-form n h)` alone and no def put an onward on a link; revisit SN-05 against `E358`.* ⚑ *2026-11-19: the forward checked the link's arm against `(n, h)` at run time and put the view's onward on the outbox as it was, which the checker refuses, since a run-time test does not retype (`E357`'s SPEC, §2 row F, probe Q2); revisit SN-09 against `E358`'s `onward-make` (SN-08).* | RESOLVED | a descriptor rides only a unix socket's `SCM_RIGHTS` ancillary message (`LXUNIX7:441`, FD-206), so it crosses no tether, which is an AF_INET `Sock` (`docs/arcs/shrednet-arc.md:197`), and no bus, which is bytes in a region; a parcel kind carrying one would exist on the local stream alone; a linear element in a generic outbox is unchecked (`checker-core/CK35`). `SN13` decision 4 settled the fd-handoff kind beyond the join: it collapses into `pool-bus-protocol`, and the tree's one descriptor send outside a join is the window path's (`docs/arcs/parts/shrednet-SN13.md:365`). The sum: after `enforcement/N54` no def outside `parcel.chiral` cases `OnwardParcel`, whose one eliminator is `enc-onward` (`E358` decision 17, `shrednet-SN12.md:263`), so an onward never becomes a `Parcel` here; holding `enc-onward`'s bytes instead takes the pair out of the outbox's type and hands `connection-close` bytes (`shrednet-SN12.md:209-215`, Shape C's cost). The forward takes the view, never a link id beside an onward, so the hop does not choose where to send (`.planning/REACH-MODEL.md:320-325`); a forged view is `N54`'s (`shrednet-SN12.md:256`, Q9). The re-make: `onward-make` tests `n = m` and `h = g` at run time and rebuilds every indexed part at the target, sharing only parts with no pair in their type, so nothing is retyped (`shrednet-SN12.md`, the second ⚑ at its end, probe Q13: the forward's generic def through it loads and queues at `(2048 8)`, refused at `(1024 8)` and `(256 3)`; Q13b, the same def with no re-make, `load: type mismatch`). The pair refusal is counted where the link's other drops are, so a route that names a link narrower than its parcel shows in the link's counts and is not lost silently (CWE 390, 778). The onward leaves the view by `hop-view-onward` (SN-06), so no def here cases `HopView` or `OnwardParcel` |
| 22 | the profile override: the schedule, depth, room and budget are a `NodeLinkPlan` value each link is made from. `node-link-plan-local` and `node-link-plan-tether` are defs in `hop-table.chiral` built from `E347`'s `beat-canon-local`, `beat-canon-tether` and `outbox-canon` with budget 8 and heard room 256; a program staged by another profile passes another plan, from a module that profile composes. A free schedule is visible in the link's plan, where route formation reads it | RESOLVED | a profile is a manifest of modules over a frozen port set (`lib/surface/parse.chiral:822-826`; `docs/banks/profile.md:26`); the canonical is the most hardened (`records/author-calls.md:605`, `:612`), which `E347`'s defs carry. Refused: a `(profile …)` clause carrying values, a change to the parser, the kernel's `Profile` and [[decisions/decision-profiles]] for a knob the bank says a profile is not; a `.manifest` row, a loader schema for four numbers no loader check needs. The free arm's refusal at route formation stays `SN9` decision 15's, `SN27` and `SN42` |
| 23 | the tether arm takes any connected `Sock`; making the `Sock` (the AF_INET client, `N3`'s listener) and keeping each tether site greppable are `SN29`'s; a stream link's `Sock` over a pathname unix socket is opened by `SN14`'s stream establishment module (`SN13`'s split, `docs/arcs/parts/shrednet-SN13.md:353`) | DEFERRED(`shrednet/SN29`), DEFERRED(`shrednet/SN14`) | `docs/arcs/shrednet-arc.md:197`; this element's gate runs the arm's 1380 B framing over a socketpair, since the arm reads only a `Sock` |
| 24 | the module layout, along `SN13`'s three protocols: `hop-table.chiral`, `(cat A)`, every data (`BusHandles` and `BusHandlesVec` among them, types alone) and every pure transition, with `node-link-bus`, the bus arm's maker at `(HopTable l p (BusHandlesVec l))`, taking the writer's `(Pool 79332)` and kept `Fd` and handing both back on refusal; `sock-link.chiral`, the `Sock` links' write, read, close, poll and clock read, `hop-table-wake` and `hop-table-close` generic in `B` and `hop-table-step` at `Unit`, naming `sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close` and the monotonic read (SN-44); `pool-bus.chiral`, importing `sock-link.chiral`, with `pool-bus-open`, `pool-bus-step`, `bus-offer`, the join, the ring and `pool-bus-close`, naming the pool bus's twelve (`pool-create`, `pool-write`, `pool-write-word`, `pool-close`, `pool-map`, `pool-view-read`, `pool-view-read-word`, `pool-view-close`, `fd-dup`, `fd-close`, `sock-send-fd`, `sock-recv-fd`) beside the `Sock` crossings its join `Sock`s need. `nl-bus` holds its id, plan and wire state and no handle; `HopTable`'s linear `buses` field, typed by its parameter `B`, holds each bus link's `BusHandles` (its pool, kept `Fd` and peer views) keyed by link id, and is `Unit` in a table with no bus. No module of this element declares a `(profile …)` form; the stream establishment module and the four protocol forms are `SN14`'s, the tether's establishment `SN29`'s | RESOLVED by `shrednet/SN13` | `SN13`'s call, Shape F, decisions 8 to 11 and its split table (`docs/arcs/parts/shrednet-SN13.md:349-356`, `:369-372`): `E261` charges every crossing a loaded def names (K1), and ending a sum one of whose arms holds a pool names a pool crossing (K3), so a bus handle inside `NodeLink` charged pool and descriptor crossings to every program holding a connection; a table generic in its linear `buses` field lowers and runs at `Unit` naming one crossing (F1), a bus step calling the generic service at its own type compiles (F2), a stream root importing the bus module is refused (F3), and a close dropping `buses` is refused at load (F4). One holder, REACH-MODEL's `Table` with the buses it is on (`.planning/REACH-MODEL.md:288`), so `hop-table-forward` and `SN18`'s router read one table, generic in `B`; a second holder of media handles is a part the vocabulary lacks (`records/author-calls.md:798`). A bus arm in a table at `Unit` has no handles to serve, so `hop-table-step` refuses one, which only the open constructor builds until `enforcement/N54` (`SN13` decision 10). A join's own `Sock`, where the bus opens one, comes from `SN14`'s stream establishment module, which `SN13`'s split has the bus module import (`:355`). F1 measured a table whose one parameter is `B`; a table indexed by two `CryptoForm`s first and `B` after is the SPEC's to probe. ⚑ *2026-11-19: was DEFERRED(`shrednet/SN14`), the pure state in `hop-table.chiral` and every crossing's caller in `hop-table-io.chiral`, the bus arm holding its own handles; revisit SN-10 against `SN13`.* |
| 25 | the index: `hop-table.chiral` owns one constant for the link part and is generic in the connection's; every data holding a parcel, a payload or a view (`LinkWire`, `NodeLink`, `NodeLinkVec`, `Heard`, `HopTable` and the result sums carrying them) takes its own `(p CryptoForm)` for the parcel part beside `(l CryptoForm)`, and the defs instantiate `p` at `parcel-crypto-form`, the codec's | RESOLVED | `E341`'s producer constants (`docs/arcs/parts/shrednet-SN1.md:177-179`); `SN1` decision 6, *"one `CryptoForm` parameter per part, fields indexed by those parameters"*, a field naming a concrete index not loading (`shrednet-SN1.md:258`); a data field naming `parcel-crypto-form` fails `load: data-group: unknown name parcel-crypto-form`, since data are elaborated before any `def` (`E357`'s SPEC, probe Q1a), and the per-part form loads and runs (its Q1); `SN10` decision 15, the codec typed at its constant (`shrednet-SN10.md:255`); `SN30` moves links to `secure` (`docs/arcs/shrednet-arc.md:198`) by this module's constant. ⚑ *2026-11-19: the parcels inside were typed at `parcel-crypto-form` in the data fields themselves; revisit SN-09 against `E357`'s SPEC run.* |
| 26 | the connection's other parts (ends, socket, protocol) and its printed form: `Connection` takes the party part `k` and the socket part `s` and holds `client` and `destination` as `(SkeletonField l (Party k))`, `socket` as `(SkeletonField l (Socket s))` and `protocol` as `(Protocol l)` before its token, each end and the socket held or opaque as the opener knows them; `connection-open` takes the two ends and a `(Maybe Bytes)` service and makes the socket and the protocol; `connection-skeleton-of` reads the connection into `E394`'s unrestricted `ConnectionSkeleton`, the route `(sf-held (route-of link onward))`, and hands it back in `ConnectionSkeletonR`. The printed form is `E394`'s `skeleton-print.chiral`, which this element does not import | RESOLVED by `shrednet/SN40` (`E394`) | `docs/arcs/shrednet-arc.md:208`; `SN40` decision 1, K1 (`docs/arcs/parts/shrednet-SN40.md:326`): the token is linear, so the connection cannot be told, and the route read from link and onward is held once; the ends are held or opaque in the connection because `E391` opens connections naming no party (`shrednet-SN17.md:272-274`, `:281-282`) and `E379`'s subject holds none; the socket from a held destination and a present service (decision 4, `:329`); the protocol a copy of the first link's arm written once at open, link ids never repeating (decision 5, `:330`; decision 29 here); the face at `:304-320`; the printers apart so a connection program that never prints loads no surface module (decision 9, `:334`). ⚑ *2026-11-22: was DEFERRED(`shrednet/SN40`), "`SN40` settles the closed record; it reads this row's fields (link, source, onward ids, the token) as its route and its link part"; revisit SN-22 against `SN40`.* |
| 27 | names | RESOLVED | every name in the face and the crossings below was `git grep -w` free over tracked `.chiral`, `.prog` and `.port` files on 2026-11-19 (`Connection` and `connection` occur only in strings and comments: `lib/protocol/http.chiral:149`, `:751`, `lib/ports/sock.port:31`); none carries a reserved component word or equals a reserved bare word (`shrednet-SN41.md:270`); `NodeLink` is `SN41`'s spelling (`:250`), and `HopTable` is its spelling of REACH-MODEL's `Table` (`:233`); the defs `hop-table-step` and `hop-table-close` and the constructor `hop-table` carry `table` as one component, which the reserved bare word fails only as a whole name (`:270`), and each was `git grep -w` free on 2026-11-19; the crossings defined outside `lib/protocol/shrednet/` go in `E342`'s outside file through this element's SPEC (`:268`). Added by revisit SN-05: `Heard` with `heard-local-hop`, `heard-local-destination`, `heard-tether-hop`, `heard-tether-destination`; `OutboxParcel` with `ob-parcel`, `ob-onward`; `hop-table-forward`; each `git grep -w` free on 2026-11-19 and each built from words the tree holds (the heard queue and `connection-hear`, `E347`'s outbox, `E354`'s parcel, `E358`'s onward and destination, the reach model's forwarding, `.planning/REACH-MODEL.md:280`, `E347`'s local and tether split), none coined (`records/author-calls.md:798`); the arms take a short prefix of their type; `ob-` occurs only as `ob-stderr` and `ob-bytes` under `.planning/lessons/`, outside `E342`'s subject root; `unopened` is a field binder. Added by revisit SN-09: the field binder `pair-refused`, built from the tree's `pair` (`connection-open`'s refusal of an arm at another pair) and the wire's `refused`, no coined part and no reserved component (`shrednet-SN41.md:270`), `git grep -w` free on 2026-11-19; the forward's re-make uses `E358`'s `onward-make` and `hop-view-onward` as `SN12` spells them. Added by revisit SN-10: `BusHandles` with `bus-handles`, `BusHandlesVec` with `bus-handles-nil` and `bus-handles-cons`, the field binder `buses` and the type parameter `B`, the defs `hop-table-wake`, `pool-bus-open`, `pool-bus-step` and `pool-bus-close`, and the modules `protocol/shrednet/sock-link` and `protocol/shrednet/pool-bus`; each `git grep -w` free over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` files on 2026-11-19, none carrying a reserved component word or equal to a reserved bare word (`shrednet-SN41.md:270`). Each is built from words the tree holds: `buses` is REACH-MODEL's *"buses it is on"* (`.planning/REACH-MODEL.md:288`); `BusHandles` names the handles a link owns (`SN9`, `shrednet-SN9.md:340-344`) for the settled medium `bus` (`shrednet-SN41.md:231`), its vector on `NodeLinkVec`'s pattern; `pool-bus` is `SN13`'s protocol word (`pool-bus-protocol`) and `sock-link` its `Sock` link module; `hop-table-wake` is the `E357` SPEC's own name for one wake at a given instant (its row P). No part is coined (`records/author-calls.md:798`): `BusHandles` is the type of REACH-MODEL's `Table`'s *"buses it is on"*, and a bare `Bus` stays clear, REACH-MODEL holding it as an open word (R6, `.planning/REACH-MODEL.md:756`). Added by revisit SN-17: the arms `ob-parcel-local`, `ob-parcel-tether`, `ob-parcel-radio`, `ob-onward-local`, `ob-onward-tether`, `ob-onward-radio`, `heard-radio-hop`, `heard-radio-destination`, `connection-closed-radio` and the field binder `unsent-radio`, each `git grep -w` free over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` files on 2026-11-22, none carrying a reserved component word or equal to a reserved bare word (`shrednet-SN41.md:270`); `radio` is REACH-MODEL's and the wire bank's name for the `(256 3)` row (`.planning/REACH-MODEL.md:632`, `docs/banks/wire.md:253`), `local` and `tether` the names `Heard` already gives the other two, and each arm takes its type's short prefix; no part is coined. Added by revisit SN-22: `connection-skeleton-of`, `ConnectionSkeletonR` and `connection-skeleton-read`, `SN40`'s names (`shrednet-SN40.md:338`), each `git grep -w` free over the same file kinds at `bfe1ff2c`; the field binders `client`, `destination`, `socket` and `protocol` make no global, and `socket` loads beside `E385`'s constructor (`SN40` probe P1); client, destination, socket and protocol are the settled parts (`shrednet-SN41.md:224-231`), none coined |

No question is left for the author.

### What the call fixes for other rows

1. **`SN18`:** `HopTable` is REACH-MODEL's `Table` (`.planning/REACH-MODEL.md:288`)
   and lives in `lib/protocol/shrednet/hop-table.chiral` with the links in it;
   `SN18` adds the peers heard, the marks held, the routes joined and the
   read from its `.manifest` to the same data in the same module, so its
   router, `(-> Mark HopTable (List Way) (Maybe (Route Hop)))` as `SN42` types
   it (`docs/arcs/parts/shrednet-SN42.md:303-304`), reads the links this row
   puts there. Each `Way` medium arm (`w-bus`, `w-tether`, a local stream as
   `w-peer`) names a `NodeLink` by its id (decision 1); the router is generic in the table's `buses` type, as every pure def over the table is (decision 24). The fields `SN18` adds join `hop-table-link`'s walk in this module, and no module outside the element cases the table (decision 30).
2. **`SN18`, `SN19`:** a bus frame reaches every member of the bus; in the
   insecure form none is told apart. A route naming a bus hop that is not its
   last makes every member forward, each reading slot 0 in its own link-id
   space, unless the router refuses such a route or the forwarder drops
   `slot-next` frames heard on a bus; a frame delivered over a bus is
   delivered at every member, and after `SN30` only the addressee opens its
   end-to-end tag (decision 20).
3. **`SN19`:** a heard hop arrives through `connection-hear` as a `Heard` holding `E358`'s `HopView` with its
   arrival; `SN19` chooses whether to forward (its replay cache, decision 20's bus hops) and puts it on by `hop-table-forward` (decision 21); until `SN19` builds, a caller drops it or forwards it unchecked. It reads the inbound link's arm and plan by `hop-table-link` and cases no `hop-table` (decision 30).
4. **`SN27`, `SN42`:** a link's schedule is its plan's `beat` field (decision 22).
5. **`SN5`:** closed into `E357`'s bus pair: two programs over one listening address, each writing its own pool and mapping the other's through one mutual join, a frame heard each way, and a stream link between them served by `pool-bus-step`'s wake (decisions 32, 33). ⚑ *2026-11-22: was a gate over `hop-table-step` on each side, or `pool-bus-step` for a bus, which the SPEC read writer to reader alone; revisit SN-31 against `SN5`'s closure.*
6. **`SN40`:** the connection's fields are link, source, onward ids, client, destination, socket, protocol and
   the token, and `E394`'s skeleton is read from them by `connection-skeleton-of` (decision 26).
7. **`concurrency/CC4`:** the bus needs no lent state on `Pool` (decision 15).
8. **`sys-face/SF15`:** `sock-send` and `sock-recv` can re-point onto
   `sock-send-some`'s and `sock-recv-some`'s bodies for PRB-228 and PRB-229.
9. **`clock/TI2`:** the hop table's step reads the monotonic clock it routes,
   once per wake, through a handle the step's caller threads (decision 11).
10. **`nb-pool-close`'s order:** free. The bus's close stores 0 into the cursor
    by one word store before `pool-close` (decision 16), so no direction of the
    zeroing reaches it.

## The position

This row crosses (six new crossings), indexes (a ring slot chosen by a
cursor its writer stores) and splits peer bytes into frames (the stream
tail). Each position is swept in [[banks/attack-position]]: Shard 7, the
crossing (`docs/banks/attack-position.md:224-258`); Shard 6, the index
(`:131-134`); Shard 4 for the parcel decoder (`:321-349`), which `E354` holds
and this row feeds.

**Shard 7, the crossing**, for `sock-send-some`, `sock-recv-some`,
`sock-poll`, `pool-write-word`, `pool-view-read-word` and `fd-dup`:

| class | CWE | how this shape holds it |
|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | construction: `sock-recv-some` reads into a fresh cell of the count it asks, as `nb-sock-recv` does (`sys.chiral:993-1020`); `pool-view-read-word` writes one register; `fd-dup` passes no cell |
| the kernel writes into an immutable or shared cell | 471 | construction: no caller `Bytes` reaches a written seat; `sock-send-some` only reads |
| an extern declared at a type other than its routine | 686, 843 | each wrapper assembles exactly its declared sum and the gate reaches every arm; `enforcement/N70` for the table |
| a handle forged from an integer | 822, 843 | no crossing exposes a number: `sock-poll` reads each handle's word at the floor and answers marks (`records/author-calls.md:755`, decision 9); the forge over an integer is `adopt-fd`, refused to every shrednet protocol by `E261` and held by `E262`. All six thread their handles |
| an argument truncated at the crossing | 197, 681 | gate: each descriptor bounded to `[0, 2^31 − 1]`, the count to `(0, budget × L]`, offsets as decision 14, before the syscall |
| a string without its terminator | 170, 158 | not reached: no string crosses |
| a kernel error read as a value, one code two meanings | 393, 252 | each errno class its own arm: `EAGAIN` again, `EPIPE` and `ECONNRESET` closed, every other errno err with its value; `fd-dup`'s errno on its error arm |
| a value read from shared memory twice, changed between reads | 367 | construction: the cursor is read twice by design, the first to choose frames and the second to validate them (decision 13); each frame is copied once and decoded from the copy |
| a call the effect row did not grant | 862 | `E261`: a profile names each new crossing or its program is refused at check; under decision 24 `sock-send-some`, `sock-recv-some` and `sock-poll` sit in every shrednet protocol's set and `pool-write-word`, `pool-view-read-word` and `fd-dup` in `pool-bus-protocol`'s alone, named only by `pool-bus.chiral` (`SN13`'s sets, `docs/arcs/parts/shrednet-SN13.md:329-337`) |
| a far-side routine building its result at the wrong tag | 843 | `E300` (`lowering-and-emit/LE41`), as `SN3` and `SN4` defer it |
| an error arm consuming a handle without closing it | 772, 775 | type: the `Sock` on every arm of both socket sums; `fd-dup`'s error arm returns the original; the pool word crossings return the pool or view |
| the receive-side descriptor rows | 772, 775, 770, 403, 393 | `E339`'s, reached at a bus join (decision 18) |
| a received descriptor of an unexpected kind | 843 | `E349`'s `pool-map`, which admits a sealed shmem memfd alone; a wrong one is a counted refusal (decision 18) |
| the sender's descriptor left open | 775 | `E199` closes it; `fd-dup`'s copy is the one sent |
| a duplicated descriptor inherited across `exec` | 403 | construction: `F_DUPFD_CLOEXEC` |

**Shard 6, the index**, for the ring slot:

| class | CWE | how this shape holds it |
|---|---|---|
| an index not validated | 129 | construction: the slot is `1 + j mod 32` over the reader's own `j ≥ 0`; the cursor chooses which `j`, never the offset; every offset is below 79332 |
| a range compared without its minimum | 839 | construction: a cursor below `seen` or negative is the close (decision 16), tested before any arithmetic |
| an offset plus a length wrapping | 190, 680 | construction: `c1 − seen` with `seen ≥ 0` and `c1 ≤ 2^63 − 1` does not wrap; counters saturate |
| a secret index as an address | 208 | not reached in the insecure form, which holds no secret; the cursor is public |

**Shard 4**, the classes `E354`'s table lists hold in `dec-parcel`
(`docs/banks/attack-position.md:321-349`). This row adds two of its own:
decode cost driven by the sender is held by the read budget per link per
wake (decision 8), which that table already names as this row's (`:346`);
trailing data is held by cutting the tail at exact multiples of `L` and
decoding exactly `L` bytes each time.

**The traffic classes** `SN9` named (`shrednet-SN9.md:383-388`): a flood
filling an outbox is `E347`'s depth per source, each inbound link forwarding through a link its own source (decision 21), and its room, and a flood of real parcels
filling the heard queue before an outbox is this row's `heard-room`
(decision 8); a neighbour's unilateral `k` = 0 is this row's budget; the traffic shape is the schedule's; a hop's load read
by a participant stays `SN9`'s named limit.

**Classes [[bug-classes]] lacks**, for the register: a send to a closed peer
ending the sender by signal (PRB-229's class, held here by `MSG_NOSIGNAL`); a
multi-byte shared word read torn by a concurrent writer (held by decision 14);
a ring reader lapped by its writer, reading a slot mid-rewrite (held by
decision 13).

## 6. The mint packet

- **Elements:** two. The crossings land in `lib/ports/` and
  `lib/lowering/tal/`, gate alone, and serialize with every lib-touching build;
  the hop table consumes their arms and constrains nothing in them. The hop table's
  parts, the link sum, the bus protocol, the connection and the step, constrain
  each other (the step reads every arm, the bus is scanned on every wake, the
  connection's put reads the arm's pair), so they are one element.
- **Band:** `UNASSIGNED` for both; the arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** the crossings element after nothing new. The hop table after
  the crossings element, `E341`, `E342`, `E347`, `E350`, `E351`, `E354`, `E358`, `E385`, `E394`, `E349`,
  `E199`, `E339`, and `clock/TI2`'s routing of the monotonic read. Its
  poll is `E356`'s `sock-poll`, its cell built at the floor (SN-43), never
  `nb-poll`'s raw cell or `E298`'s region buffer.

**Element 1, the hop table's crossings.**

- **Catalog row:**
  `| E<NN> | **The hop table's crossings: a send and a receive that never wait and keep the Sock on every arm, a poll built at the floor from handles, one aligned word in a pool, and a duplicated Fd.** lib/ports/sock.port: sock-send-some, one send(2) under MSG_DONTWAIT and MSG_NOSIGNAL, SendSomeR (ss-sent count, ss-again, ss-closed, ss-err errno, the Sock on every arm); sock-recv-some, one recv(2) under MSG_DONTWAIT into a fresh cell of at most the asked count, RecvSomeR (rs-bytes, rs-again, rs-closed, rs-err errno, the Sock on every arm); sock-poll over a linear vector of Socks and one of LSocks (PollSocks: ps-nil, ps-cons; PollLSocks: pl-nil, pl-cons; each entry with its ready mark), SockPollR (sock-poll-r both vectors back in order, each mark true on a nonzero revents or a descriptor outside 32 bits; sock-poll-err errno, both back), the pollfd cell built at the floor from the handles' words so no descriptor number leaves it (records/author-calls.md:755). lib/ports/pool.port: pool-write-word on (Pool n) and pool-view-read-word on (PoolView n), PoolViewWordR (pvw-r word, the view), one aligned 8-byte store or load, a ti-sput or ti-sget at sw64 (one mov) and never nb-put-u64 or nb-get-u64, which are byte-wise, at an offset checked 0 <= off, off + 8 <= n, off mod 8 = 0. lib/ports/fd.port: fd-dup, F_DUPFD_CLOEXEC at a constant command, FdDupR (fd-dup-r both Fds, fd-dup-err errno and the original). TAL bodies, manifest rows, crossing-wraps rows; every descriptor bounded to [0, 2^31 - 1] before its syscall | port | send(2), recv(2), unix(7), poll(2), fcntl(2) F_DUPFD_CLOEXEC; FD-206: libwayland's flush under MSG_NOSIGNAL and MSG_DONTWAIT advancing by the count returned (WLCONNC:495, :503), SIGPIPE only when nothing was sent without the flag (LXAFUNIXC:2390, LXSEND2:214-217); FD-219: Intel SDM Vol. 3 at 325384-093US, 11.1.1 for the aligned word and 11.2.2 for the store and load order | SPEC | shrednet/SN7's hop table: sock-send blocks a loop once the kernel buffer holds 49 frames of 2400 B (probe P5) and drops the Sock on error (PRB-228); no crossing polls more than two handles with the cell built at the floor (poll2), and records/author-calls.md:755 keeps every descriptor integer there; pool-write and pool-read copy byte by byte, so a cursor read under a concurrent writer tears; E199 closes the sender's copy, so one Fd reaches one bus peer; shrednet/SN13 places sock-send-some, sock-recv-some and the poll in every shrednet protocol's set and pool-write-word, pool-view-read-word and fd-dup in pool-bus-protocol's alone | SH |`
- **Ledger row:**
  `| E<NN> | sys-net | design | the hop table's crossings: sock-send-some (SendSomeR, MSG_DONTWAIT and MSG_NOSIGNAL, the Sock on every arm), sock-recv-some (RecvSomeR, MSG_DONTWAIT, the Sock on every arm), sock-poll (PollSocks, PollLSocks, SockPollR, the cell built at the floor from the handles, no descriptor number out), pool-write-word and pool-view-read-word (PoolViewWordR, one aligned 8-byte access by ti-sput or ti-sget at sw64, offset checked), fd-dup (FdDupR, F_DUPFD_CLOEXEC); TAL bodies, manifest and crossing-wraps rows; a native judge: partial send over a full socketpair keeping the count, again on a full buffer, closed with no SIGPIPE, the Sock threaded on every arm; recv again on an empty buffer, closed, bytes; a poll over two socketpairs and a listener marking each entry in order and handing every handle back, a descriptor past 32 bits read ready; a word stored and loaded across a pool and its view, each body one ti-sput or ti-sget at sw64 and no nb-put-u64 or nb-get-u64 by census; dup giving two open descriptors, both close-on-exec; every arm reached, a mutant per arm | shrednet/SN7, shrednet/SN13, E199, E339, E349, E298, E261, E262, enforcement/N70, memory-discipline/M15, sys-face/SF15 | SH |`
- **Size:** about eight files and 750 lines. TAL about 300 across six bodies
  on `nb-sock-recv-t`'s and `nb-sys-fcntl-t`'s patterns (`sys.chiral:993-1020`,
  `:214`) and `E199`'s `sendto` worker; port declarations about 40; six manifest and six `crossing-wraps`
  rows; a judge about 280 and a front end about 100 on `E339`'s form; fixtures
  about 120. One phase line. A compiler generation: the native lib changes.

**Element 2, the hop table.**

- **Catalog row:**
  `| E<NN> | **The connection type over the hop table: one linear connection naming its first link, REACH-MODEL's Table as HopTable owning every link's medium handle, schedule and outbox, three medium arms, connection-put and connection-hear, and one poll loop.** lib/protocol/shrednet/hop-table.chiral, CryptoForm-first per E341, one CryptoForm per part (shrednet/SN1 decision 6), the link's and, on every data holding a parcel, a payload or a view, the parcel's, instantiated at parcel-crypto-form by the defs, category A: NodeLink, a closed sum nl-stream (a unix Sock, (2048 8)), nl-bus (no handle, (2048 8)), nl-tether (a Sock, (1024 8)), each arm fixing its frames' pair in its LinkWire (E347's outbox holding OutboxParcel, an arm per row fitting the link's pair, ob-parcel arms a connection's Parcel and ob-onward arms a forwarded OnwardParcel, each at its row, one built frame or its remainder, the stream tail, the beat start, missed, refused, lapped, dropped, unopened and pair-refused counts); PeerView (pv-pending, pv-live with the join Sock); BusHandles (one bus link's own (Pool 79332), its kept Fd and the peers' PeerViews, by link id) and BusHandlesVec, linear and monomorphic; NodeLinkVec, linear and monomorphic; NodeLinkPlan (schedule, depth, room, read budget, heard room) with node-link-plan-local and node-link-plan-tether from E347's canonical defs; Connection (link, source, onward ids, client and destination each a SkeletonField of a Party, socket a SkeletonField of a Socket, protocol, a (1 live Unit) token; shrednet/SN40); HopTable, REACH-MODEL's Table (the links, the heard queue bounded per link and holding Heard, a HopView or a Payload with its arrival at the row its frame's field named (local, tether or radio) and never a Parcel, a closed link's unsent parcels by source and row, id counters, and a linear buses field typed by HopTable's third parameter, Unit in a table with no bus and BusHandlesVec in a bus program's, and four parameters after it, the route, mark, party and grant parts, which no field here names; shrednet/SN18 adds peers heard, marks held, routes joined and its manifest read, indexed by them); connection-open (the connection's pair a row fitting inside the first link's; the ends as the opener passes them, the socket socket-of of a held destination and a present service or else opaque, the protocol from the first link's arm), connection-skeleton-of (E394's ConnectionSkeleton read from the connection, which it hands back), connection-put (the fit test, the payload retyped at its own row and never at the arm's pair, parcel-make, outbox-put), connection-close (outbox-drain, a frame none of whose bytes are written, and a closed link's unsent parcels), connection-hear (the oldest Heard), hop-table-link (a link's arm, stream, tether or bus, with its plan, by id, or none, the table handed back: how a module outside this element reads a link, and no such module cases HopTable), hop-table-forward (a HopView's onward, taken by hop-view-onward, tested to fit the pair of the link hop-view-next names and retyped by E358's onward-make at its own row, never at the link's pair, put as that row's ob-onward arm on that link's outbox under the source of the inbound link it was heard on, each inbound link bounded by the depth apart; an onward wider than the link, or onward-make's none, answered as its own refusal with the view and counted in the link's pair-refused, never thrown and never dropped uncounted; whether to forward and the replay cache are shrednet/SN19's); node-link-bus, the bus arm's maker, taking the writer's pool and kept Fd and handing both back on refusal; every def over the table generic in the buses type and handing it through. lib/protocol/shrednet/sock-link.chiral, naming sock-send-some, sock-recv-some, sock-poll, sock-close and the monotonic read alone: hop-table-wake, generic in the buses type (at the caller's instant, due beats written or finished on the stream and tether links, the next frame built, one sock-poll over every link's Sock lent at the floor and the Socks and LSocks its caller lends, for POLLIN, the timeout the least of the links' next beats and the caller's next instant, reads within budget, each frame decoded at the link's pair and again at the row its field names, each decoded parcel read once by E358's parcel-audience at that row: idle and unopened dropped, unopened counted, a hop's HopView and a destination's Payload queued and the Parcel held no further; ob-parcel arms encoded by enc-parcel, ob-onward arms by enc-onward, each at the link's pair then the entry's row), hop-table-step at Unit (the monotonic read clock/TI2 routes, then hop-table-wake; a table holding a bus arm refused untouched), hop-table-close, generic in the buses type and answering it back. lib/protocol/shrednet/pool-bus.chiral, naming the pool bus's twelve crossings: pool-bus-open, pool-bus-step (the bus arms' due beats written and views scanned by cursor, then hop-table-wake with the join Socks lent), bus-offer, pool-bus-close. A stream or tether program loads no def naming a pool or descriptor crossing (shrednet/SN13). The bus ring: 32 slots after a header slot, 31 readable at a cursor, the cursor stored after its frame by one aligned word, read before and after the copy, the window bounded from its start, the close one word store of 0 before pool-close, so every cursor value a reader loads is one a word store wrote. A route runs at its narrowest pair (records/author-calls.md:814, ruled (b)): no hop re-makes a parcel, and no closed link's id is issued again (shrednet/SN18). No parcel carries a descriptor | primitive | FD-206: libwayland's non-blocking flush; FD-94's fixed-interval send through E347; FD-219: the Linux seqlock the precedent for the second cursor load, io_uring's rings, perf's ring buffer and the LMAX Disruptor for publication alone, none overwriting an unread slot; the x86-64 order at Intel SDM 325384-093US 11.2.2; the ring measured on one x86-64 host by probes P6 to P10 | PAPER | requirement 1 of the shrednet arc: one connection type above Sock and LSock; requirement 2's narrowing, the bus handles held in HopTable's buses field so each protocol's modules name its own crossings (shrednet/SN13, probes F1 to F4); the link owns the handle and the outbox (shrednet/SN9), each medium arm fixes its pair (shrednet/SN8), the linear connection and the pair checks measured by probes P1 to P3e; SN4's questions 11 and 25 answered by the cursor protocol | SH |`
- **Ledger row:**
  `| E<NN> | hop-table | design | the connection type over the hop table: NodeLink (nl-stream, nl-bus, nl-tether, each at its pair), OutboxParcel, Heard, PeerView, NodeLinkVec, BusHandles, BusHandlesVec, NodeLinkPlan and its two canonical plans, Connection with its client, destination, socket and protocol and a q1 Unit token, HopTable generic in its buses type and in the router's r, v, k, g, connection-open, connection-skeleton-of, connection-put, connection-close, connection-hear, hop-table-link, hop-table-forward, node-link-bus in lib/protocol/shrednet/hop-table.chiral; hop-table-wake, hop-table-step, hop-table-close in lib/protocol/shrednet/sock-link.chiral; pool-bus-open, pool-bus-step, bus-offer, pool-bus-close in lib/protocol/shrednet/pool-bus.chiral; a native judge and front end: the wire-rate row (parcels per window of w beats equal w within one, outbox empty and full, over a socketpair and over a bus link), a remainder finished at the next beat with missed beats counted and every frame decoding at the peer, the read budget, the heard room (a stream link not read past its share, a bus frame past it dropped and counted), idle never heard, an unopened parcel dropped and counted (the pure transition handed a parcel built by the open constructor, since dec-parcel refuses those bytes first in the insecure form), a delivery heard as its Payload and a hop as its HopView by parcel-audience, Heard naming no Parcel, ParcelSlot or Route by census, a heard hop forwarded by hop-table-forward, its onward retyped by onward-make at its own row, written at that link's due beat equal to enc-onward of the view's onward and read at its peer by parcel-audience as the route's next slot, a forward refused with the view on an unknown link or inbound link and at its inbound link's full source while another inbound link's forward queues, a view wider than the next link (a (2048 8) view toward a tether link) answered as the pair refusal with the view, that link's pair-refused counted one and its outbox unchanged, a narrower view (a (1024 8) view toward a stream link, a (256 3) view toward a tether link) queued and framed at the link's length naming its own row, an open-built onward whose body does not fit its pair answered the same until enforcement/N54, a forward written without onward-make refused at check, close returning the outbox and a frame none of whose bytes are written, a partly written frame finished at the next beat and never taken back, a link whose peer hung up closed in the step with its parcels returned at connection-close and its forwarded entries discarded and counted, a (1024 8) payload at a (2048 8) connection refused at check, a dropped connection refused at check, open wider than its arm refused, a narrower parcel (a (1024 8) or (256 3) connection on a stream link, a (256 3) one on a tether link) put, framed at the link's length naming its row, decoded twice at the peer and heard at its row with its payload byte-equal, and returned at close in its row's arm, a closed link's id never issued again, the bus: frames heard by a second member, a reader lapped counting and never decoding a torn frame, a reader behind by more than the budget advancing, the writer's close mid-batch discarding it, the writer's close: the cursor read through a peer's view between its word store of 0 and pool-close is 0 and read as the close, a join Sock's hang-up closing the view, a refused join closing what it received; the split: by census hop-table.chiral names no crossing, sock-link.chiral names sock-send-some, sock-recv-some, sock-poll, sock-close and the monotonic read alone, and pool-bus.chiral adds only the pool bus's twelve, a stream program over hop-table.chiral and sock-link.chiral at a Unit buses type compiling under a fixture form listing that column and the same root importing pool-bus.chiral refused at check naming a pool crossing, hop-table-step handed an open-built bus arm at Unit answering the table untouched, a table at Unit closed by hop-table-close and one case, a close dropping buses refused at load, node-link-bus refused handing the pool and Fd back, a join Sock's hang-up found by hop-table-wake's one sock-poll, the wake bounded by its caller's next instant with no link, a listener lent to the wake read ready; the skeleton read from a connection (its route the link and onward, its protocol the first link's arm on each medium, its socket socket-of of destination and service or else opaque, its ends as passed, the connection handed back), the destination party at the socket field refused at load; hop-table-link answering each arm with the plan its link was made with and none for an absent or closed id, the table handed back, and by census no module under lib/protocol/shrednet/ outside the three naming the hop-table constructor; mutants per row | shrednet/SN7, shrednet/SN13, E341, E342, E347, E349, E350, E351, E354, E358, E385, E394, E199, E339, E298, the hop table's crossings, clock/TI2, shrednet/SN14, shrednet/SN18, shrednet/SN19, shrednet/SN29, shrednet/SN40, concurrency/CC4, checker-core/CK35, enforcement/N54 | SH |`
- **Mutants**, for the SPEC to pin: the remainder dropped on a partial send
  (the remainder row red); the budget ignored (the budget row red); idle
  handed to hear (the idle row red); the second cursor load skipped (the lapped
  row decodes a torn frame); the close's word store of 0 skipped (the close row reads the last live cursor before `pool-close`, red); a cursor below `seen` read as live (the close row
  red); `connection-close` dropping the built frame (the close row red);
  `connection-close` taking back a partly written frame (the partial row's
  peer misframes); the late wake bursting (the wire-rate row red); the
  window's upper bound taken from `seen` (the behind-reader row stalls, P7);
  the heard room ignored (the heard-room row red); `pa-unopened` queued as heard (the unopened row red); `hop-table-forward` putting the onward on the arriving link (the forward row's peer hears nothing); an `ob-onward` written as the idle frame (the forward row's peer reads `pa-idle`); a forward under a connection's source (the close row returns or counts a forwarded entry, red); every forward under one source (the starvation row's second inbound link answers full, red); a closed link's forwards left on the other links (the starvation row's count stays, red); `onward-make`'s `none` answered without the count (the pair row's `pair-refused` stays 0, red); `none` answered as queued, a silent drop (the pair row reads queued with the outbox unchanged, red); `none` answered as full (the pair row reads full, red); a pool or descriptor crossing named in `sock-link.chiral` (the census row red, the stream fixture refused at check); `hop-table-step` serving an `nl-bus` arm at `Unit` instead of refusing it (the refusal row red); `pool-bus-step` leaving the join `Sock`s' numbers out of the poll (the hang-up row never closes the view, red); `pool-bus-step` writing a bus beat after the poll (the wire-rate row over a bus link red); `hop-table-link` answering a bus link as a stream (the query row red); `hop-table-link` answering the vector's first link whatever its id (the query row red).
- **Size:** about eleven files and 1,900 lines. `hop-table.chiral` about 600
  (eleven data, `hop-table-forward`, `node-link-bus`, the pure transitions, the FIFO, two plans); `sock-link.chiral` and `pool-bus.chiral`
  about 190 each, the joined module's 330 plus the step's refusal arm, the generic close and the bus step's call into the wake; the judge about 520 and its front end about 150 on `E347`'s
  subject-and-judge form (`E347-…-SPEC.md:71`); subjects and fixtures about
  220. One phase line, one `MAP.md` line. No compiler generation: a leaf
  imported by nothing the compiler reaches.

Every `E#` named is minted: `E32`, `E42`, `E106`, `E125`, `E126`, `E127`,
`E129`, `E199`, `E261`, `E262`, `E298`, `E300`, `E338`, `E339`, `E341`, `E342`,
`E347`, `E349`, `E350`, `E351`, `E354`, and by revisit SN-22 `E379`, `E385`, `E391`, `E394`. Every roster row named exists at the
line cited.

### Residue for the orchestrating session

This run writes only this file.

1. **Owed research:** FD-219 (`records/findings.md:6393`) pins the SDM edition
   and three of the ring precedents (§2). The AMD manual, x86-TSO and Aeron
   stay unread, so decisions 13 and 14 rest on Intel's manual; the SPEC still
   confirms `optimize` on effectful defs (decision 13).
2. **The register:** three classes for [[bug-classes]] (§The position).
3. **`sys-face/SF15`** may re-point `sock-send` and `sock-recv` onto this
   row's bodies (constraint 8).
4. **`SN18`** carries constraint 1, the fields it adds to `HopTable`, and
   with `SN19` constraint 2, the bus as a broadcast hop, forwarding and
   delivery both.
5. **The roster row's text** reads *"holding its media"*; under this call the
   hop table holds them and the connection names its first link. A revisit of
   the row's wording is clerical.
6. **The author's refusal of a coined holder name**, given in session on
   2026-11-18 and relayed by the dispatch, has no row in
   `records/author-calls.md`; decision 1 rests on `:785`, `:786` and `SN41`'s
   spelling, and registering the refusal is clerical.
7. **`clock/TI2`** owns the monotonic read the step needs (decision 11);
   `SN9` decision 13's deferral to `sys-face/SF4` names a row closed `built`,
   and a revisit of that deferral is clerical.
8. **`E349`, `nb-pool-close`:** decision 16 no longer relies on the zeroing's
   direction (constraint 10).

⚑ *2026-11-19: amended in place against FD-219 (`records/findings.md:6393`),
revisit SN-04 (`records/shrednet.md`); lines 1 to 570 keep their count, so
citations into them by line still hold. §2 numbered the SDM sections 9.1.1
and 9.2.2 "in recent editions" and the mint packet's `E356` row repeated
them; at 325384-093US they are 11.1.1 and 11.2.2 (NISDM3:17871, :18165). §2
counted four ring precedents for decision 13; only the seqlock lets the
writer overwrite what a reader copies. Decision 14 named no lowering; the
word crossings are one `ti-sput` or `ti-sget` at `sw64`, since `nb-get-u64`
and `nb-put-u64` are byte-wise. Decision 16 marked the close with `−1` and
held only because `pool-close` zeroes upward; it now stores 0 by one word
store before `pool-close`, and constraint 10, residues 1 and 8, the face,
Shard 6, the mutants and the `E356` and `E357` rows follow.*

The probe that measures decision 16's order, in C as P6 to P9 are:
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn7r/p10.c`,
outside the repo, `gcc -O2` (`objdump`: no `mfence`), writer and reader in two
processes over one `MAP_SHARED` memfd, the reader's map `PROT_READ`, run
through `tools/contain/contain.sh -m 256`. **Measured on this host, a libkrun
guest on x86-64, unpinned.**

| # | form | result |
|---|---|---|
| P10 | a live cursor whose eight bytes are all nonzero, stored as one word; one word store of 0; the eight bytes zeroed one at a time from byte 7 down, P9's harmful direction; 200,000 cycles, every load classified zero, live or mixed | about 100 million loads, **0** mixed; the word store of 0 skipped, **4,619,634** loads mixed live and zero bytes |

⚑ *2026-11-19: amended in place against `shrednet/SN12`'s audited design
(`E358`, `docs/arcs/parts/shrednet-SN12.md:298-309`, residue 1 at `:425-430`),
revisit SN-05 (`records/shrednet.md`); lines 1 to 594 keep their count, so
citations into them by line still hold, though `:316`, `:332`, `:352-354` and
`:379` now read the amended text. The step split each decoded parcel on slot 0
itself and queued whole parcels, `connection-hear` answered a parcel split into
delivered and onward, and each outbox held `Parcel` alone. Now `E358`'s
`parcel-audience` is the step's one reader of slot 0, `pa-unopened` is dropped
and counted in `unopened`, the heard queue holds `Heard` (a `HopView` or a
`Payload` with its arrival, at the local or tether pair) and no `Parcel`,
`heard-room` counts those entries, and an outbox entry is an `OutboxParcel`
whose `ob-onward` arm `hop-table-forward` puts on the link the view names and the
beat writer encodes by `enc-onward` (decisions 8, 10, 20, 21, 27; the face, the
§5 prose, constraint 3, the build order, the mutants, the size and the `E357`
rows follow). §2 stays as measured before `E358` minted.*

⚑ *2026-11-19: amended in place against `E357`'s SPEC run
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md`, status
blocked; §2 rows A and F, probes Q1a, Q1 and Q2) and `E358`'s `onward-make`
(revisit SN-08), revisit SN-09 (`records/shrednet.md`); lines 1 to 610 keep
their count, so citations into them by line still hold, though `:309-310`,
`:315-324`, `:331-332`, `:353-354`, `:390`, `:394`, `:396`, `:521`, `:523` and
`:532` now read the amended text. `hop-table-forward` checked the next link's
arm against the view's pair and put the onward on the outbox as it was, which
the checker refuses; now it re-makes the onward at the arm's literal pair by
`onward-make`, and a `none` is the forward's own refusal with the view, counted
in the link's new `pair-refused`. The data named `parcel-crypto-form` in their
fields, which fails in the data group; now each data holding a parcel, a
payload or a view takes `(p CryptoForm)` for the parcel part (decision 25).
The forward's gate rows and three mutants for the pair arm follow in the
mint packet and the `E357` rows.*

⚑ *2026-11-19: amended in place against `shrednet/SN13`'s audited decision (`docs/arcs/parts/shrednet-SN13.md`, Shape F; decisions 8 to 11 at `:369-372`; the split table at `:349-356`; probes F1 to F4 at `:108-111`), revisit SN-10 (`records/shrednet.md`); lines 1 to 626 keep their count, so citations into them by line still hold, though `:225`, `:247`, `:308-309`, `:322-324`, `:331`, `:334`, `:355-361`, `:370`, `:379-380`, `:387`, `:390`, `:392-393`, `:396`, `:409`, `:420`, `:454`, `:509`, `:511`, `:521`, `:523` and `:532-535` now read the amended text. `nl-bus` held its writer's `(Pool 79200)`, kept `Fd` and peer views, so every def ending a link named pool and descriptor crossings and every program holding a connection was charged them; now `nl-bus` holds its id, plan and wire state, and `HopTable` holds each bus link's `BusHandles` in its own linear `buses` field, typed by a third parameter `B`, `Unit` in a table with no bus. The joined `hop-table-io.chiral` is now `sock-link.chiral` (`hop-table-wake` and `hop-table-close` generic in `B`, `hop-table-step` at `Unit` refusing a bus arm) and `pool-bus.chiral` (`pool-bus-open`, `pool-bus-step`, `bus-offer`, `pool-bus-close`), and the bus arm's maker `node-link-bus`, now pure, is in `hop-table.chiral`. Decision 24 is resolved by `SN13`; `E356`'s crossings stay as minted, each in the sets `SN13` places it. §2 stays as measured.*

## ⚑ Ruling (b), 2026-11-22: a route runs at its narrowest pair

⚑ The design held every parcel on a link at the link's own pair: each arm's
outbox, built frame and heard entries were typed at its literal pair,
`connection-open` refused an arm whose pair was not `(n, h)`, `connection-put`
re-made the payload at the arm's literal pair (decision 4), and
`hop-table-forward` re-made the onward at the next link's literal pair and
refused every other pair (decision 21); a frame was the parcel alone, 2400 B
and 1376 B, the bus pool 33 slots of 2400 B, `(Pool 79200)` (decision 12). The
author ruled (b) at `records/author-calls.md:814`: a route runs at its
narrowest medium's parcel size, padded inside wider frames. `SN8`'s revisit
settled that no hop re-makes and that a wider link carries the parcel padded
(`records/shrednet.md` SN-13; `docs/arcs/parts/shrednet-SN8.md` decision 11 at
`:253`, its residue for this row at `:419-494`); `SN10`'s gave the frame a 4 B
field naming the parcel's pair and zero padding to the link's length, 2404,
1380 and 402 B, and `enc-parcel` and `dec-parcel` the link's pair first
(SN-16; `docs/arcs/parts/shrednet-SN10.md`, the ⚑ at its end; E354 SPEC §7);
`SN18` answers a route's narrowest pair by `hop-route-pair` and reuses no link
id (`docs/arcs/parts/shrednet-SN18.md:340-347`, decisions 6 and 11 at `:373`,
`:378`). Shape B holds: each arm still fixes the pair of every frame its link
writes and reads, and the connection stays linear and names its first link.
What moved is where a parcel's own pair lives, decision 28 below. Written in
place, line counts held through every cited range: §1's `SN8` and `SN10` rows,
the face's `LinkWire` comment, box and counter note and the `unsent`
placeholder, the prose for `connection-open`, `connection-put`,
`connection-close`, `Heard` and `hop-table-forward`, decisions 2, 4, 7, 8, 10,
12, 18, 21, 23, 24 and 27, Shard 6's offset row, and the element's catalog and
ledger rows (`records/shrednet.md` SN-17).

| # | decision | disposition | basis |
|---|---|---|---|
| 28 | a parcel rides at its own row, any of the rows fitting inside its link's pair, and every place that holds one past the frame holds it at that row's literals: `OutboxParcel` takes `(f CryptoForm)` alone and has an arm per kind and row, `ob-parcel-local`, `ob-parcel-tether`, `ob-parcel-radio` (each a source and a `Parcel` at `(2048 8)`, `(1024 8)`, `(256 3)`) and `ob-onward-local`, `ob-onward-tether`, `ob-onward-radio`; `Heard` has an arm per audience and row, the row its frame's field named; `unsent` and `connection-close`'s answer have an arm per row, chosen by the connection's pair. A value whose pair is read at run time reaches its row by comparing the pair with each row's literals: `connection-put` and `hop-table-forward` retype by `payload-make` and `onward-make` at the value's own row, and the hear decodes a second time at the row the field names, called at that row's literals, so no typed parcel sits at a pair read at run time. The fit test is `n ≤ m` and `h ≤ g` against the link's `(m g)`, the pair a row by `medium-pair?` | RESOLVED | ruling (b), `SN8` decision 11; `SN8` item 2 (`shrednet-SN8.md:329-330`): put takes any row fitting inside the arm's pair, hear yields at the field's pair. A dependent pair, the published form for a value whose index is not known in advance (FD-26 §4: Idris's dependent pairs, DML's weak dependent sum, ATS's existential typedefs, `records/findings.md:369`), is refused by this loader: a constructor whose field types name an earlier field fails `load: data-group: unknown name n` (`SN10`'s probe Q1, E354 SPEC §7). Over a closed set of three rows a dependent pair is exactly a sum with an arm per row, and the rows are closed by construction (`SN8` decision 9). The checker carries no index equation into a branch (E357 SPEC §2 row F, Q3b), so the comparison chooses the arm and the maker or the decoder retypes; neither changes a length. Probe Q7 below loads and runs every form. Refused: an outbox per row on each link, which splits `E347`'s one outbox and its byte-fair order; the encoded frame held in place of the parcel, which takes the pair out of the outbox's type and hands `connection-close` bytes (`shrednet-SN12.md:209-215`, Shape C's cost); an entry type per link pair, so a tether's outbox has no `(2048 8)` arm, since only an open-built entry could put one there and `enc-parcel` refuses it as `parcel-enc-wide` (E354 SPEC §7), two more names for a case the codec already refuses; a closure holding the parcel, which hides its pair from every reader as the bytes do |
| 29 | no link id is issued twice, and ids come from two ranges: the slot range, `next-link`, 1 to 65534, only rising, for a link another node's declared route may name as an onward step (a stream this node dials, a bus it opens); the local range, a second counter in the table starting at 65535 and only rising, refused only past `I64`'s largest value, for every other link, a link a listener accepts always among them. The maker takes the range from its caller. A closed link's id is never issued again in either range, and a link re-opened after a drop takes a new id. A table that has made 65534 slot-range links makes no more of them for its life; strangers cycling a listener spend the local range alone. ⚑ *Said until 2026-11-22: one counter for every link, so a table that had made 65534 links of any origin made no more for its life (`shrednet-SN29.md:311`, question 19)* | RESOLVED by `shrednet/SN18` decision 11 | `docs/arcs/parts/shrednet-SN18.md:378`: another node's declared route names this node's link ids as its onward steps and the slot carries the id alone, so a reused id would carry that node's traffic to a different neighbour, and no local check can see it; a local id fits no slot, so no onward step names it (`:329-330`; `E358` SPEC `:205`), and recycling one is refused because a `Connection` holds its link past the close (`:329`, `:345-346`). E357 SPEC §5 had left any reuse rule to `SN18` |

**The forms, for the SPEC.** `connection-open` refuses `(n, h)` that is no row
or does not fit inside the first link's arm, under the arm it had,
`connection-open-pair`. A connection over a stream whose route crosses a
tether is a `(Connection l 1024 8)` opened on an `nl-stream` link: the asker
takes the pair from `hop-route-pair` and makes its payload there, and every
link it rides holds the parcel as `ob-parcel-tether`. The frame writer
encodes an entry at the link's pair then its row, `enc-parcel m g n h` for an
`ob-parcel` arm and `enc-onward m g n h` for an `ob-onward` arm, so a
`(1024 8)` parcel on a stream link is a 2404 B frame naming `(1024 8)`; an
encode refusal, reachable only by an open-built entry until `enforcement/N54`,
drops the entry, counts it in `refused`, and the beat writes the idle frame.
The idle frame is `enc-parcel m g m g` of `parcel-idle m g`. The hear decodes
at `(m g m g)`; on `parcel-dec-pair pn ph` it compares `(pn ph)` with each row
fitting inside `(m g)` and decodes again at that row's literals, then reads
the parcel by `parcel-audience` at the row; every other refusal, among them
`parcel-dec-wide` and `parcel-dec-pad`, counts in `refused`. A frame costs at
most two decodes, each linear in the frame, so decision 8's budget bounds a
wake's decode at 16 per link.

**`SN12`'s `onward-make` stays.** Its face and body are unchanged: it tests
`n = m` and `h = g` and rebuilds the onward at the literal target, and the
forward now calls it at the onward's own row, never at the next link's pair,
so it re-makes nothing in the ruling's sense and no length changes. Without
it the forward's put does not load (Q3b). Its `none` now arises only for a
view at a pair that is no row or, until `N54`, an open-built onward whose body
does not fit. What `SN12` owes is text, listed in the residue below.

**Probe Q7**, on the promoted `bin/chirality-bin` (sha256 prefix `7aa1941e`) at
`2a1e7793`, through `tools/contain/contain.sh -m 1024`, peak 31 MB, over a
scratch overlay holding `E351`'s Step 1 text, `E354`'s Step 1 text as SN-16
amends it, and `E358`'s Step 1 text and re-make with `enc-onward` taking the
link's pair first; source at
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn7-revisit/q7.chiral`,
outside the tree. It declares the six-arm `OutboxParcel` and the six-arm
`Heard`, a put generic in `(w n) (w h)` and the link's `(w m) (w g)`, a
forward over a `(HopView parcel-crypto-form n h)`, the frame writer and the
two-decode hear, each payload made at a pair computed at run time.
**Measured, unpinned.**

| row | result |
|---|---|
| a `(1024 8)` payload put on a `(2048 8)` link, route `(2 5)` | `entry parcel-tether frame 2404 heard tether-hop next 2` |
| `(256 3)` on `(1024 8)`; `(256 3)` on `(2048 8)` | `entry parcel-radio frame 1380 heard radio-hop next 3`; `entry parcel-radio frame 2404 heard radio-hop next 4` |
| `(2048 8)` on `(2048 8)`; `(2048 8)` on `(1024 8)` | `entry parcel-local frame 2404 heard local-hop next 3`; `pair` |
| the heard `(1024 8)` hop forwarded toward a `(1024 8)` link, its frame heard at the next peer | `entry onward-tether`; `frame 1380 heard tether-hop next 5` |
| the same view toward a `(256 3)` link; toward a `(2048 8)` link | `pair`; `entry onward-tether` |

The program exits 5, its last line. The refusals the forms lean on are
measured already: the run-time test without a retype, `load: type mismatch`
(E357 SPEC Q3b); a constructor carrying its own pair, `load: data-group:
unknown name n` (`SN10`'s Q1).

**What the gate gains, for the SPEC to pin.** Rows: open's fit test (a
`(1024 8)` and a `(256 3)` connection on a stream link and a `(256 3)` one on a
tether link open, a `(2048 8)` one on a tether link and a `(2048 3)` one
refused); a narrower parcel put, framed at its link's length naming its row,
decoded twice and heard at its row with its payload byte-equal, and returned
at close in its row's arm; a narrower view forwarded and framed the same way,
a wider one refused and counted; a frame whose field is wider than its link,
or whose padding is not zero, counted in `refused` and never heard; a closed
link's id never issued again, and a route or view naming it answering no such
link. Mutants: open's fit test written as equality (the narrower opens red);
the forward's fit test written as equality (the narrower forward red); the
hear counting `parcel-dec-pair` as refused with no second decode (the
narrower hears red); the frame writer encoding an entry at its row as the
link's pair, so a narrower frame is short and the peer refuses its length
(the narrower frames red); a closed link's id issued again (the id row red);
the hear's `parcel-dec-wide` or `parcel-dec-pad` uncounted (the refusal row
red).

**Residue.**

1. `shrednet/SN12` (`E358`), for its own revisit: `onward-make` keeps its face
   and body; its comment, *"at a pair its holder names as literals, the
   outbox's"* (E358 SPEC `:231-232`), and the design's *"re-made at the link's
   pair by `onward-make`"* (`docs/arcs/parts/shrednet-SN12.md:306`) and the
   second ⚑ at its end now read the onward's own row. SN-16's items stand:
   `enc-onward` takes the link's pair first (E358 SPEC `:217-218`), M6's
   needle, the fixtures' lengths and the needle count move.
2. `shrednet/SN13` and the session: `(Pool 79200)` and 2400 B wherever they
   name this row's bus; the catalog (`docs/elements/catalog.md`) and ledger
   rows for `E357` take this file's amended rows.
3. `shrednet/SN18` (`E381`): `hop-route-pair` reads the arm pairs from
   decision 2's three literals, and `connection-open`'s fit test admits every
   pair it answers for a route whose first hop is that link, since the
   narrowest pair fits every link of the route. `SN18`'s residue 6 (this
   file's `:407-408`, *"a local stream as `w-peer`"*) is that row's trigger,
   not this one, and stays open.
4. Owed research: RFC 8200 §5 and RFC 8201, the path's smallest MTU chosen at
   the source, unpinned (`SN18` residue 7); a fixed-cell network whose queues
   hold packets of several size classes was not found (queries below).

**Prior art.** FD-26 §4 pins the dependent pair as the published form for a
value whose index is not known in advance, and Idris's `fromList` as computing
the index from the value (`records/findings.md:369`); here the index set is
three rows, so the sum per row is that pair, and the retype is `fromList`'s
move at a known row. FD-94 pins Tor's fixed cell carrying a shorter message
with a length field (`records/findings.md:3600`), the frame `SN10` adopted.
IPv6 sizes a packet once, at the source, to its path's smallest link (RFC 8200
§5, RFC 8201), unpinned. Queries of `records/findings.md` for `8201`,
`Packet Too Big` and `path MTU` matched nothing; `size class` matched three
lines, none a queue holding several packet sizes.

## ⚑ Revisit SN-22, 2026-11-22: the connection's parts (`SN40`, `E394`)

⚑ Decision 26 deferred the connection's ends, socket and protocol, and its
printed form, to `SN40`, and constraint 6 gave `SN40` link, source, onward ids
and the token as the connection's fields. `SN40`'s audited design, minted
`E394` (`docs/arcs/parts/shrednet-SN40.md`, decision 1 at `:326`, the face at
`:304-320`, residue 1 at `:410-419`), settled K1: the connection gains the
parts it lacks, each end and the socket held or opaque as the opener knows
them, and the skeleton is read from it. Shape B holds: the connection stays
linear, names its first link and holds no handle, and the table, the arms,
the ring and the crossings are unchanged. Written in place, line counts held
through every cited range: the face's `Connection` (`:328-330`), the
`connection-open` and `connection-put` prose (`:337-342`), decisions 26 and
27, constraint 6 (`:421-422`), the build order (`:501`), the minted list
(`:542`), and the element's catalog and ledger rows (`:521`, `:523`)
(`records/shrednet.md` SN-22).

**The forms, for the SPEC.**

- `Connection ((l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64))`,
  `k` the party part and `s` the socket part (`SN1` decision 6), the four
  fields before the token. `ConnectionOpenR` and `ConnectionPutR` carry the
  connection and gain `k` and `s`. `ConnectionCloseR` holds no connection,
  since close consumes it, so it gains neither, though `SN40`'s residue 1
  lists it; `connection-close` is generic in `k` and `s`.
- `connection-open` takes `(0 k CryptoForm)`, then after the route the client
  and the destination as `(SkeletonField l (Party k))` and the service as
  `(Maybe Bytes)`. Its refusals are as before and read none of the three. On
  the opened arm the connection's `s` is `socket-crypto-form`, `socket-of`'s
  codomain. A caller naming no party passes `sf-opaque`, `sf-opaque` and
  `none`.
- `connection-skeleton-of`, generic in `l k s` with `(w n) (w h)`, takes
  `(1 c (Connection l k s n h))` and answers
  `(connection-skeleton-read (skeleton (ConnectionSkeleton l k s)) (1 c …))`,
  the data `ConnectionSkeletonR ((l CryptoForm) (k CryptoForm) (s CryptoForm)
  (n I64) (h I64))` in `hop-table.chiral`; it takes no table.
- `hop-table.chiral` imports `E385`'s `protocol/shrednet/mark` and `E394`'s
  `protocol/shrednet/skeleton` and never `skeleton-print`. `SN40`'s P4
  measured those modules crossing nothing under an empty port set; the stream
  column over `hop-table.chiral` importing them is unmeasured.

**What the gate gains, for the SPEC to pin.** Rows: the skeleton's route is
`(route-of link onward)`; its protocol is the first link's arm on a stream, a
tether and a bus link; its socket, from a held destination and a present
service, equals `socket-of` of the two computed directly and differs from
`socket-of` of the client; an opaque destination, or a held one with service
`none`, gives an opaque socket; the ends read back as passed, `E391`'s and
`E379`'s all-opaque form included; the connection handed back still puts and
closes. A load fixture places the destination party at the connection's
socket field, `load: type mismatch`, with its twin (`SN40` P2b). Mutants: the
socket made from the client; the protocol fixed at `pr-stream`; the route
read from the link alone; a `none` service read as the empty service; the
socket read opaque always. Every fixture and subject that names or opens a
connection moves.

**Probes owed.** Not run by this revisit. The SPEC's measure-first step owes
four, each a reading or loading of the forms above: `SN40`'s P2 at the
`SkeletonField` form with the round trip through `connection-skeleton-of`;
P2b at that form; `connection-open` making the socket and the protocol over
every combination of a held or opaque destination and a present or absent
service, on each arm; and `l5-stream`'s accepted form with `hop-table.chiral`
importing `mark` and `skeleton` under `SN13`'s stream column.

**Residue.**

1. `SN40`'s residue 6, listed for the rows that own it and not edited here:
   `E379`'s SPEC (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:231`,
   `spt-round-trip`'s `connection-open` on the connect's link) passes
   `sf-opaque`, `sf-opaque` and `none`; its `base-connection` rows copy each
   type from `E357`'s landed head (`:162-163`), as `SN14` decision 2 writes
   them (`docs/arcs/parts/shrednet-SN14.md:301`), so they move with no text.
   `E391`'s design (`docs/arcs/parts/shrednet-SN17.md:272-274`, `Asked`'s
   connection opened on first use; `:281-282`, `Giving`'s; decision 7 at
   `:239`, the holder over `(route-of link nil)`) passes the same three.
2. `E394`'s SPEC: `SN40`'s gate row K2, *"a `Connection`'s parts at another
   index refused"*, names `E357`'s data, which lands after `E394`
   (`SN40` decision 14); this element's load fixture X6 is K1's connection form, not K2's,
   so K2 has no connection home here and its refusal holds only until `checker-core/CK64` lands.
3. Owed research, unchanged from `SN40`: RFC 9293's socket pair, the
   conventional record a TCP connection holds its ends in.

**Prior art.** `SN40` §2 pins the socket's shape (FD-118,
`records/findings.md:4087`, `:4091`). Queries of `records/findings.md` for
`control block`, `getpeername` and `RFC 9293` matched nothing; `TCB` matched
only a trusted code base and a benchmark's name.

## ⚑ Revisit SN-23, 2026-11-22: a source per inbound link (`SN9` decision 6)

⚑ Decision 21 and the face put every forwarded onward under source 0.
`SN9` decision 6 gives each source a depth `d`, a source being *"a local
connection, or an inbound link forwarding through this one"*
(`docs/arcs/parts/shrednet-SN9.md:309`), and decision 7 serves the sources
holding parcels round robin (`:310`). Under one source, a neighbour on a 4 ms
stream forwarding toward a 64 ms tether holds that source at its depth of 16,
and every other inbound link's forward toward the tether answers full.
`SN19`'s design audit found it (`docs/arcs/parts/shrednet-SN19.md:259`,
residue 4 at `:339-344`, probe P8 at `:321-323`). Shape B, the arms, the
outbox's type and every refusal hold (`records/shrednet.md` SN-23).

**The call.**

1. The source is the inbound link's id negated, `(- 0 inbound)`.
   `hop-table-forward` takes `inbound`, the id of the link the view was heard
   on, which `Heard`'s hop arms carry as `link` (`:353`). Link ids are 1 or above (decision 29: 1 to
   65534, then 65535 up) and `next-source` counts up from 1 (E357 SPEC `:191`), so the two
   kinds of source never meet, source 0 is no one's, and no second counter or
   map is kept. A mapped index was weighed and refused: `E347`'s sources are
   keys of an `E27` map under `i64-cmp`, any `I64` (E347 SPEC `:48`, `:64`),
   so there is no bounded index to map into, and a map from inbound link to
   index would key the same thing twice. The link id taken as it is would
   collide with a connection's source; M21 holds that.
2. `inbound` must name a live link, else no such link with the view. That
   keeps a negative source the only kind a forward makes, and since no id is
   issued twice (decision 29, `SN18` decision 11 at
   `docs/arcs/parts/shrednet-SN18.md:378`) a heard entry of a closed link
   cannot remake its source after the drain of item 4.
3. The per-source bound is `E347`'s depth, unchanged: one depth for every
   source alike (`SN9` decision 6), 16 canonical, and the room, 256, over all
   of them (E347 SPEC `:140-143`). A neighbour at depth toward a link fills
   its own source and loses its own forwards; another inbound link's forward
   toward the same link queues while the room holds, and is served within as
   many beats as there are sources holding parcels (`SN9` decision 7). The
   room refuses every source alike only once 16 sources sit at depth, which
   is `SN9`'s bound. No separate depth for forwarders is taken: `E347` holds
   one depth per outbox, and nothing in `SN9` asks for two.
4. A closed link takes its forwards back (`SN9` decision 17, `:320`): the
   wake that closes link `id` drains `(- 0 id)` from every other link's
   outbox, each entry discarded and counted in the table's `dropped`. A frame
   another link already built from one of them carries no source, an
   `ob-onward` arm holding none, and is written at its beat. Decision 17's
   purpose, no queued parcel vanishing uncounted, holds: that parcel is sent.
5. A bus link forwarding would put every member's hops under the bus link's
   one source. `SN19` decision 7 drops every hop heard on a bus before the
   forward (`shrednet-SN19.md:231`), so the case does not arise.

**Written in place,** line counts held through `:851`: the face's
`connection-close` and `hop-table-forward` prose and the hung-up close
(`:350`, `:354`, `:359`), decision 21 with its ⚑ (`:390`), the traffic
classes (`:479`), the catalog and ledger rows (`:521`, `:523`) and the mutant
list (`:532`).

**For the SPEC.** A gate row for `SN19`'s P8, one inbound link at depth and
another's forward toward the same link queued and served in turn, then the
close's drain; mutants for every forward under one source, the closed link's
forwards left on the other links, their drain uncounted, and the inbound
link's live test skipped. Probes owed, none run (builds and probes are on
hold on this VM): the forward with `inbound` and a negative source over
`E347`'s map, and the hung-up close draining the other links inside the
vector's walk.

**Prior art.** `SN9` decision 7's: DRR per flow approximates fair queueing
(`WPDRFC8290:409`, FD-94 at `records/findings.md:3614`), with its starvation
guard (`WPDRFC8290:567-571`); a flow here is an inbound link, one queue each.
Tor's relay scheduling of circuits onto a channel is the published
per-input analogue at an onion relay, unpinned and owed; queries of
`records/findings.md` for `circuitmux`, `EWMA` and `per-circuit` matched nothing on scheduling,
`EWMA` hitting only `newMArray` (`records/findings.md:4632`).

**Residue.**

1. `SN19` (`E397`): `forwarding-heard` passes the `Heard` hop arm's `link` as
   `inbound`, its face otherwise unchanged. Its position row on the outbound
   queue (`shrednet-SN19.md:259`) and decision 12's sentence on source 0
   (`:236`) describe the limit this closes, and retire when `E357` lands.
2. The session: `E357`'s catalog row (`docs/elements/catalog.md:788`,
   *"under the forwarder source"*) and ledger row
   (`docs/elements/ledger.md:610`, *"a full forwarder source"*) take the
   wording of `:521` and `:523`.

## ⚑ Revisit SN-27, 2026-11-22: a link read through one query, and the table's parameters declared whole (`E397`, `SN18`)

⚑ The face exported no query of a link, so a module outside `hop-table.chiral`
that needed a link's arm or plan cased `hop-table` and walked `links` itself.
`E397`'s SPEC audit found the cost (`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:72`,
`:429-437`, `:478-481`): `forwarding.chiral` reads the inbound link's plan for
its share and its arm for the bus test, its one walk names every `HopTable`
field, and `E381`'s four fields (`docs/arcs/parts/shrednet-SN18.md:308-312`)
and `SN20`'s pending `summaries` (`shrednet-SN18.md:652`, waiting on
`records/author-calls.md:817`) would each force an edit of that element's file
after it lands. ⚑ The table took `((l) (p) (B))`, and `SN18`'s re-audit gives
its added fields four parts, `r`, `v`, `k` and `g` (`shrednet-SN18.md:308`,
`:313-318`; its §9 residue 1), so `E381`'s build would re-type every def naming
the table, in this element's three modules, `E391`'s asker and `E397`'s
forwarding. Shape B, the table's fields, the walks' form (decision 24) and every
refusal hold (`records/shrednet.md` SN-27).

**Decisions.**

| # | decision | disposition | basis |
|---|---|---|---|
| 30 | a link is read from outside this element by one query, `hop-table-link`, in `hop-table.chiral`: pure, generic in `B r v k g`, a link id and the table, answering `HopTableLinkR`, one arm per medium arm with the link's plan, `(hop-table-link-stream (plan (NodeLinkPlan l)) (1 t …))`, `hop-table-link-tether` and `hop-table-link-bus` alike, or `(hop-table-link-none (1 t …))` when no live link holds the id, the table handed back on every arm. It walks `links` as the forward's walk does, a one-field result sum per step. No module outside the element cases `hop-table`. The answer holds the arm and the plan and nothing else, and its fields stay fixed: a case binds every field, so a field added to an arm would break each consumer as a field added to the table does; a consumer needing more of a link takes a new query | RESOLVED | `E397` decisions 4 and 7 read the plan's beat and heard room and the arm alone (its SPEC §2 row F); the arm fixes the pair (decision 2). A case dropping a field binder is `load: field binder usage mismatch` (E357 SPEC Q4b; `E397` SPEC P2). The tree's own precedent: no def here cases `HopView` or `OnwardParcel`, read through `E358`'s `hop-view-next` and `hop-view-onward` (decision 21's basis; `shrednet-SN12.md:263`). Inside the element `sock-link.chiral` and `pool-bus.chiral` still case the table, since the crossings' callers sit outside the `(cat A)` module (decision 24); they are this element's files, and the census of the SPEC's §11 draws the boundary at the three |
| 31 | `HopTable ((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))`: `r` the route part (`Hop r`), `v` the mark part, `k` the party part, `g` the grant part, as `SN18` binds them. No field of this element names one; every def over the table, `hop-table-link` among them, is generic in all four and hands them through, and every sum carrying the table takes them after `B`. A sum carrying a connection beside the table binds the connection's party part as that same `k`, one parameter per part | RESOLVED | `SN18` §9 settles two indices on its maps, `v` and `k` (`mark-of` at `mark-crypto-form`, `party-of` at `party-crypto-form`, E385 SPEC `:189-191`), and residue 1 asks this declaration before the build; `SN1` decision 6, one `CryptoForm` per part (`shrednet-SN1.md:258`); a field naming a constant fails in the data group (E357 SPEC Q1a), so the defs cannot instantiate `r` or `g` before `E381` and `SN25` define them; a parameter no field reads loads, as `PeerView ((l CryptoForm))` did in Q3's probe module. `Connection`'s `k` is the party part already (decision 26) |

**For the SPEC.** A gate row reading each arm and its plan and the none arm,
the table handed back; a census row holding the constructor `hop-table` to the
element's three modules; mutants for a bus link answered as a stream, the
vector's first link answered whatever its id, and a fourth module casing the
table. Probes owed, none run (builds and probes are on hold on this VM): the
query's walk at `Unit` and at a bus vector, a caller outside the module casing
each arm, and the table loading with four parameters no field names.

**Written in place,** line counts held: the face's `HopTable` paragraph
(`:309`), sketch (`:331`) and forward prose (`:354`); constraints 1 and 3
(`:409`, `:418`); the catalog and ledger rows (`:521`, `:523`); the mutant list
(`:532`).

**Prior art.** In tree, `E358`'s views: a value read only through its own
module's queries. Information hiding as a module's contract (Parnas 1972) and
an abstract type whose constructors a module does not export (ML signatures,
Haskell export lists) are the published form, unpinned and owed. Queries of
`records/findings.md` for `abstract data`, `smart constructor`,
`information hiding`, `Parnas`, `accessor` and `opaque type` matched nothing;
`encapsulat` matched KEM rows, `runST`'s state (`records/findings.md:1970`) and
CWE 710's maintainability bucket (`:3341`), none on a module's data.

**Residue.**

1. `E397`: its walk is replaced by `hop-table-link` of the hop arm's `link`:
   `hop-table-link-none` the `no-link` drop, `hop-table-link-bus` the bus drop,
   a stream or tether arm `forwarding-share` of its plan. P2's field-binder
   form and row F's reason to build steps 2 to 4 after `E381` retire; W1 still
   waits on `E391`, which waits on `E381`. Every type naming the table gains
   `r v k g`. A revisit of its SPEC, not written here.
2. `E381`: its fields join `HopTable` in this module and take the parameters
   already declared; `hop-table-link`'s walk and every case in the three
   modules gain their binders in its build, and no file of another element
   moves. `SN20`'s `summaries`, once ruled, the same.
3. `E379` and `E391`: every type naming the table gains `r v k g` in their
   SPECs' text before their builds.
4. The session: the direction read literally, every case of the table inside
   `hop-table.chiral` alone, reaches this element's two crossing modules; held
   there it moves the wake's and the bus step's handling of the table into the
   `(cat A)` module, a change to decision 24 this trigger does not reach.

## ⚑ Revisit SN-31, 2026-11-22: the bus pair both ways, and a stream link between its two programs (`SN5`)

⚑ The two-process gate was `SN5`'s phase (`:39`, constraint 5 at `:420`), and
`E357`'s SPEC wrote it as a bus pair whose rows B1 to B5 read frames writer to
reader alone (E357 SPEC `:240`, `:381-390`). `SN5` closed into that pair and
found requirement 1 asks an exchange (`docs/arcs/shrednet-arc.md:138-141`):
its §5 question 5 hands this row a reverse row, and question 6 asks whether a
stream parcel crosses two processes before `E379` lands
(`docs/arcs/parts/shrednet-SN5.md:193-194`; its audit, §7 at `:224-333`).
Shape B, the face, every def and every earlier decision hold
(`records/shrednet.md` SN-31).

**What the design already gives.** A view enters a table only as `bus-offer`'s
`pv-pending`, and `bus-offer` sends the offering member's own copy of its pool
(decision 18); the same join `Sock` then carries the peer's copy back, mapped
by `pool-map`. So the join is mutual: each member writes the `(Pool 79332)` it
created, its one writer (decision 12; `E349` SPEC `:20-21`), and reads the
other's through a `PROT_READ` view (`:24`). The reverse direction needs no
crossing, def or field, only a member that puts on its own bus link while the
other reads it.

**Decisions.**

| # | decision | disposition | basis |
|---|---|---|---|
| 32 | the bus pair reads a frame each way: the member that read the writer's frame puts a parcel on its own bus link, into its own pool, and the writer hears it through its view of that pool within a bounded window, while every frame the writer writes there is not idle; each heard payload is compared byte for byte with the pattern the other member put, by no hash. A member's wake both writes its due beat and scans its views, so a step that serves one of the two per wake fails the row | RESOLVED | requirement 1's *"exchange"* (`docs/arcs/shrednet-arc.md:138-139`); decision 10, one wake writes then polls and reads; decision 13, a view is scanned every wake; decision 18, the join is mutual; `SN5` question 7 on a hash compare where the row asks byte-equal (`shrednet-SN5.md:195`) |
| 33 | a stream parcel crosses the bus pair's two processes when this element builds: after the join, the connecting member opens a second connection to the same listening address and the listening member accepts it (`E338`), each hands its `Sock` to `node-link-stream` in its own table beside its bus link, the listening member's accepted link at the local range and the connecting member's dialled one at the slot range (decision 29; ⚑ *said until 2026-11-22 with no range named*), and a payload crosses each way, served by `pool-bus-step`'s call into the wake. The join `Sock` carries no stream, since bytes after the join close the view (decision 17). Opening the `Sock` in a gate subject leaves decision 23 standing: `SN14`'s establishment module stays the library's opener | RESOLVED | decision 23, the arm reads only a `Sock`; the makers and `hop-table-wake` are generic in `B` (decision 24), and a stream link and a bus link share one table at a bus vector in the SPEC's Q4; the bus pair's join `Sock` is already a subject's `sock-connect` and `sock-accept` (E357 SPEC `:254-256`); `E379`'s establishment defs wrap the same crossings (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:74`) |

**For the SPEC.** Two rows in the bus pair, the reverse frame and the stream
link, and one mutant: the bus step skipping its view scan on a wake that wrote
a frame not idle, which reddens the reverse row alone, the reader putting
nothing before it has read the writer's frame. The stream row takes no mutant
of its own: no def tells an accepted `Sock` from a socketpair's, and its wire
is the wire rows'. No probe run (builds and probes are on hold on this VM).

**Written in place,** line counts held: the obligation's observation (`:39`)
and constraint 5 (`:420`).

**Prior art.** io_uring's *"submission and completion ring pairs"*
(`LXIOURINGC:3-4`, pinned by FD-219 at `records/findings.md:6393`): an exchange
over shared rings is a ring per direction, each with one producer, the
application storing the SQ tail and the kernel the CQ tail (`LXIOURINGC:9-11`,
`:18-19`). The bus takes the same split, a pool per writer, and differs in that
no reader writes back: io_uring's application stores the CQ head (`:12-13`),
where a view here is read-only and the writer laps (decision 13). Virtio's
split virtqueue, an available ring the driver writes and a used ring the device
writes, is the same shape, unpinned and owed. Queries of `records/findings.md`
for `half duplex`, `half-duplex`, `full-duplex`, `SPSC`, `single-producer` and
`virtqueue` matched nothing; `full duplex` hit BuFLO's padding of both traffic
directions (`:3606`), off the question.

**Residue.**

1. The arc: requirement 1's one-way limit (`docs/arcs/shrednet-arc.md:141`)
   retires once the SPEC's rows land in its text; the replacement line is in
   `records/shrednet.md` SN-31, for the session to apply.
2. `E397`: `SN5` question 6 read requirement 1's stream half as observed only
   when `E397`'s R1 passes. Decision 33 observes a stream parcel across two
   processes when `E357` builds, behind its own build order (`syscall-custody/SC10`
   and `clock/TI2` among it) and waiting on neither `E379` nor `E397`; R1's
   three-program ring stays `E397`'s row.
3. The session: `E357`'s catalog and ledger rows (`docs/elements/catalog.md:788`,
   `docs/elements/ledger.md:610`) read the bus as *"frames heard by a second
   member"*; a re-spell naming both ways and the stream link is theirs.

## ⚑ Revisit SN-32, 2026-11-22: link ids in two ranges (`SN29` question 19, `SN18` decision 11)

⚑ Decision 29 gave the table one counter for every link, so 65534 links of
any origin ended its links for its life, and `SN29`'s design audit found a
stranger connecting and closing on a tether listener drains it in about 70
minutes (`docs/arcs/parts/shrednet-SN29.md:311`). `SN18`'s decision 11,
which decision 29 follows, now gives ids two ranges, neither reused
(`docs/arcs/parts/shrednet-SN18.md:378`); its §12 (`:913-1054`) weighs the
recycled range and question 19's three options. Shape B, the face's types
apart from the counter, and every other decision hold (`records/shrednet.md`
SN-32).

**What moves here.** The table holds a second counter beside `next-link`,
starting at 65535, for the local range; the stream and tether makers take the
range from their caller; `next-link` stays 1 to 65534 for a link another
node's declared route may name as an onward step. Nothing else in the face
reads the range. `Connection`'s `link`, `Heard`'s `link` and a forward's
source `(- 0 inbound)` are `I64` and hold a local id; the onward ids stay
refined to 1 to 65534 (`:329`), so a local id, fitting no slot, is no onward
step.

**For the SPEC.** The rows and mutants are `SN18` §12's residue 1
(`docs/arcs/parts/shrednet-SN18.md:1013-1022`). Probes owed, none run (builds
and probes are on hold on this VM): a table at `next-link` 65534 making a
stream link, then refusing a dialled one while an accepted link is made at
65535.

**Written in place,** line counts held: the face's `HopTable` sketch comment
(`:334`), decision 29 (`:662`) and SN-23's item 1 (`:870-871`).

**Prior art.** `SN18` §12's: Tor's circuit ids split by who opened the
channel, QUIC's rising connection-id sequence, and the reused pid FD-237
found (`records/findings.md:1403`, `:6755`).

**Residue.** `E357`'s SPEC takes `SN18` §12's residue 1 in its revisit.

## ⚑ Revisit SN-33, 2026-11-22: the SPEC's two ranges, and decision 33's accepted link

⚑ Decision 33's two stream links in the bus pair named no range; under
decision 29 as SN-32 amended it, the listening member's link, made from its
second `sock-accept`, is an accepted link and takes a local id, and the
connecting member's, made from its `sock-connect`, is a link this node dials
and takes the slot range (`docs/arcs/parts/shrednet-SN18.md:1013-1022`,
residue 1). Decision 33 now says so, in place at `:1027`, 1100 lines held
through `:1100`. Shape B, the face and every other decision hold.

**The SPEC's spellings.** `E357`'s revisit SN-33 (its SPEC §15) names the
local range's counter `next-local`, the name this design left to it (`:334`),
and gives `node-link-stream` and `node-link-tether` a `(slot Bool)` first, the
caller's range; `node-link-bus` always takes the slot range. The local maker
refuses when `next-local` is `I64`'s largest value, so no add passes the top,
one id fewer than decision 29's *"refused only past `I64`'s largest value"*.

**Prior art.** SN-32's, unchanged (`records/shrednet.md` SN-32).

**Residue.** None here; the rows and mutants are the SPEC's §15.

## ⚑ Revisit SN-43 and SN-44, 2026-11-22: the poll built from handles at the floor, and the wake's caller instant (`records/author-calls.md:755`, `SN29` §9)

⚑ Decision 9 built `sock-fd-number`, the number and the `Sock` back, and had
the hop table pack the numbers into `nb-poll`'s cell; it refused a typed poll
over a linear vector as a TAL walk buying nothing the profile gate does not
give. `records/author-calls.md:755`, ruled (b) on 2026-11-22: *"the table
holds the handles and no descriptor integer leaves the TAL floor"*. The
guarantee the refused walk buys is the one the ruling asks for: a number held
past its `Sock`'s close is polled as whatever descriptor takes its slot, the
class nix's `PollFd` comment names (NIXPOLL:38-48, FD-192 at
`records/findings.md:5829`), and no profile gate sees it, since the number is
an `I64`. `SN29`'s revisit SN-41 found the same refusal from the tether side
and left two follow-ons for `E357` (`docs/arcs/parts/shrednet-SN29.md:612-621`).
Shape B, every other decision and the mint packet's shape hold.

**What moved, in place with line counts held:** the title and status
(`draft`); §1 `:33`; the delta `:232`; the face `:355`, `:359`; decision 9
`:378`; decision 10 `:379`; decision 24 `:393`; Shard 7 `:442`, `:449`,
`:454`; the build order `:503-504`; the packet rows `:509`, `:511`, `:521`,
`:523`. §2's rows `:95-98` are the tree as measured and stand.

- **Decision 9, the crossing (SN-43).** `sock-poll (=> (1 v PollSocks) (1 w
  PollLSocks) I64 SockPollR)` in `sock.port`: two linear vectors, each entry a
  handle and a ready mark; the cell built at the floor from each handle's
  word, `POLLIN` on every entry, `poll(2)` once; both vectors handed back in
  order, a mark true on a nonzero `revents` or a descriptor outside 32 bits;
  `sock-poll-err` with the errno and both vectors. The model is `poll2`
  (`lib/ports/sock.port:80`) and its fill (`lib/lowering/tal/sys.chiral:313-317`),
  widened from two `Sock`s to vectors; `poll2`'s own routine is `E392`'s,
  unbuilt. The vectors live in `sock.port`: `lincoll`'s `SockVec`
  (`lib/capability/lincoll.chiral:25-27`) sits in a module whose defs name
  `sock-recv`, `sock-send` and `sock-close`, which `E261` would charge to
  every protocol importing it (decision 10's reason for leaving the
  supervisor out). `E356` SPEC §6 holds the face, the four bodies' contract,
  the rows and the mutants.
- **Decisions 10 and 24, the wake (SN-44).** `hop-table-wake` lends each
  stream and tether `Sock` into the vector ahead of its caller's lent `Sock`s,
  with its caller's `LSock`s, calls `sock-poll` once, restores each `Sock` to
  its arm, the last lent first, and answers the caller's two vectors with their
  marks; it takes the caller's next instant as `(Maybe I64)`, its timeout the
  least of that and its links' next beats, less `now`. `hop-table-step` passes
  `none` and `ps-nil` and lends its own caller's `LSock`s; `pool-bus-step`
  passes `none`, holds `buses` aside with `bus-handles-nil` in its place for
  the call, and lends every view's join `Sock`. `sock-link.chiral` names
  `sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close` and the
  monotonic read, and imports no `runtime/poll`. `E357` SPEC §16 holds the
  rows W6 and W7 and mutants M55 to M57.

**Prior art.** nix's `PollFd::new` takes a `BorrowedFd`, so an entry is built
from a live handle and never from an integer the caller keeps
(NIXPOLL:18-21, :48); Linux reads `fd` and the timeout as `int` and skips a
negative `fd` (LXPOLL:97, LXSELECT:862-863, :1069, :1074). Go's netpoller and
tokio's registry, which keep the descriptor inside a runtime object, are
unpinned; `records/findings.md` matches nothing for `netpoll`, `pollDesc`,
`mio` or `Registry`, owed `research`. No decision leans on them.

**Residue.**

1. `SN13`'s sets table (`docs/arcs/parts/shrednet-SN13.md:135`, `:331-332`,
   `:352`), `SN14` (`:140`), `SN29` (`:71`, `:549`, `:562`), `E379`'s row J
   and `:573`, and `E403`'s `lent` and `marks` read `sock-poll`; each at its
   own revisit.
2. A `pipeline-audit` DESIGN re-audit of decisions 9, 10 and 24, the face and
   this section, then the SPEC re-audits of `E356` §6 and `E357` §16.
