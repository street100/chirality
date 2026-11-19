---
row: shrednet/SN9
arc: shrednet
title: the emission discipline, settled before SN7 is specced; `connection-put` enqueues, and each beat of a link's schedule fills one parcel, real or idle
kind: decision
origin: new
req: 1, 4
status: audited
updated: 2026-11-18
---

# shrednet/SN9: the emission discipline

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`; the orchestrating session moved the roster
> row in `docs/arcs/shrednet-arc.md` from `open` to `designed`.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:177`): decide, before `SN7` is
  specced, whether `connection-put` (the name `docs/arcs/parts/shrednet-SN41.md:234`
  gives `put`) sends at once, or enqueues while every beat of a fixed schedule
  emits one parcel, real or idle, with emission a total function of the
  schedule and the queue (`.planning/REACH-MODEL.md:439-456`). It settles R8,
  *"the cadence's home ... per link, per medium or per deployment, and what the
  queue does when it exceeds the slot rate"* (`.planning/REACH-MODEL.md:758`).
- **Why it runs first:** the arc's edge table says the discipline *"decides
  whether `put` sends or enqueues for a slot, which changes `put`'s type"*
  (`docs/arcs/shrednet-arc.md:128`).
- **Serves:** requirement 1, one connection (`docs/arcs/shrednet-arc.md:138`),
  since it fixes the send half of the connection's interface, and requirement
  4, reach through hops (`:151`), since forwarded parcels leave through the
  same queues. It constrains requirement 3's frame (`:146`) through the idle
  parcel, which `SN10` lays out.
- **Scope ruling in force:** every shrednet part is built now in an insecure
  form shaped like the secure one, and the upgrade changes no shape
  (`docs/goals/own-web.md:121-129`). Requirement 5 states the test: an upgrade
  lands with zero edits outside its producing module (`docs/arcs/shrednet-arc.md:156`).
- **The question the dispatch put:** whether the fixed schedule is part of
  the shape the insecure build needs now, or matters only once crypto hides
  idle parcels. §5 answers it.

## 2. What the tree holds

Measured 2026-11-18. Line numbers under `lib/` are at `c70595ae`.

**The bank.** [[banks/wire]] Shard 5 holds the observer ladder and the three
defences (`docs/banks/wire.md:218-243`): level 2, *"size, timing, rate"*, is
defended by *"a cadence"*, and *"because a schedule is a value and emission a
total function of the schedule and the queue, 'this link leaks no timing' is
checkable"*. Its build-state line: *"Nothing. The cover mix and the cadence's
home are R7 and R8"*, and *"Queue overflow, where the timing leak returns, is
unworked"* (`:240-243`).

**The design source.** `.planning/REACH-MODEL.md` §9:

| claim | where |
|---|---|
| the timing defence is a constant rate; timing leak *"zero by construction, and statable and gateable"*; latency *"at most one slot"*; bandwidth *"the slot rate, always, idle or busy"* | `.planning/REACH-MODEL.md:439-447` |
| 20 KB/s per link at a 100 ms slot with a 2048 B packet; 200 KB/s at 10 ms | `:449-452` |
| a schedule is a value; standing bandwidth scales with degree; cover fills idle slots | `:454-456` |
| against a hop or on-path observer, cover is *"solved. Under per-link encryption and §9's cadence every slot is opaque and identical"* | `:409` |
| *"choose what fills a slot"* is a per-slot step that reads summaries and the queue; *"emit"* runs every slot, busy or idle, and decides nothing | `:582-583` |
| entropy is drawn per identity, through one crossing, absent today | `:523` |
| over a tether the cadence works identically, and turns IP's leak from a flow disclosure into a topology disclosure | `:172`, `:180-184` |
| the slot interval dials latency against standing bandwidth | `:676` |
| the notes owed: queue overflow, backpressure without signalling load, negotiated against unilateral, a value spanning many slots, a stopped instance against a departed one, which clock | `:796-800` |
| R7, the cover mix, and R8, the cadence's home | `:757-758` |

**The per-medium sizes.** pool 2048 B payload at about 2.4 KB a frame, tether
1024 B at about 1.3 KB, radio 256 B at about 390 B (`.planning/REACH-MODEL.md:628-633`).
`SN8` makes size and `H` erased indices on the medium arm
(`docs/arcs/shrednet-arc.md:176`).

**The connection rows this constrains.** `SN7` today reads: *"one linear value
per connection ... holding its media as a closed sum"*, a local stream over a
unix `Sock`, a bus over one `(Pool n)` per writer, a tether over an AF_INET
`Sock`, with `put` and `hear`, readiness by `nb-poll` (`docs/arcs/shrednet-arc.md:175`).
`SN40` makes a connection's fields its two ends, the socket, the route of
nodes, the protocol and one `SN1` index per part, the socket being the
destination's address and no handle (*"No per-program handle part exists"*), and names the media a hop
crosses as `Hop`s reached by a `Way` (`:208`). `SN10`'s header is `H` slots of
link id, per-hop key material and per-hop check, padded to constant length,
key and tag slots zero in the insecure form (`:178`).

**The names.** `SN41` re-spells `put` and `hear` as `connection-put` and
`connection-hear` (`docs/arcs/parts/shrednet-SN41.md:234`), and fails `slot`
and emission for this row by regularity, naming the schedule's unit `beat`,
with `emit` and `tick` taken (`:255`, measured sites at `:96`).

**The security index.** `E341` (`shrednet/SN1`, specced) puts `CryptoForm`
first on every data under `lib/protocol/shrednet/`, one constructor
`insecure`, with a census judging it (`docs/arcs/shrednet-arc.md:169`;
`docs/elements/ledger.md:594`).

**The clock and the wait.**

| piece | state | where |
|---|---|---|
| `time-mono`, monotonic ms, on `Clock` | declared; routes to no floor | `lib/ports/clock.port:32`; [[banks/time]] Shard 1, `docs/banks/time.md:47-58` |
| `nb-sys-clock-gettime` floor | built, reached only by the bounded runner's internal `nb-now-ms` | `lib/lowering/tal/sys.chiral:223-227`; `nb-now-ms` at `:1377-1393` |
| the routing rows for `time-mono` and `sleep-ms` | named as wanted by `sys-face/SF4` (`E32`) | `docs/arcs/sys-face-arc.md:181` |
| the crossing record with `mono` | `clock/TI1`, open | `docs/arcs/clock-arc.md:146` |
| `nb-poll`, a cell, a count and a timeout in ms | lowered | `lib/ports/sock.port:74`; `lib/lowering/tal/crossing-wraps.chiral:33` |
| `nb-poll`'s count unrelated to its cell | open, PRB-177, owned by `memory-discipline/M16` | `records/lenses/problems.md:2453`; `docs/arcs/memory-discipline-arc.md:240` |
| one wait for readiness and the nearest deadline: `wait-ms` folds the earliest of a set of monotonic-ms deadlines into poll's timeout, `-1` with none and `0` when one is past | built (`E42`), reached only from `prog/samples/e42_*` | `lib/runtime/supervisor.chiral:44-64`; `docs/elements/catalog.md:172` |
| a linear collection of `Sock`s threaded through a poll step, `SockVec` with `sv-drain` its only end | built (`E106`), monomorphic | `lib/capability/lincoll.chiral:26-28`, `:65-74`; `docs/elements/catalog.md:439` |

**Containers.** `lib/` holds no FIFO queue: a grep for `(data` names with
`Queue`, `Deque`, `Fifo` or `Ring` in `lib/` and `prog/` finds three, all in
the editor and none a queue: `KillRing` and `MarkRing` are bounded stacks,
most recent first (`prog/scriba/kill-ring.chiral:21`,
`prog/scriba/mark-region.chiral:25`), and `PufRing` is a two-list zipper
over buffers (`prog/scriba/editor-state.chiral:57`), the form this design's
FIFO and ring take, monomorphic and outside `lib/`. `lib/` holds `List` (`lib/prelude/prelude.chiral:27`) and the ordered map `E27`
(`lib/prelude/map.chiral:19`, `m-insert` at `:99`, `m-delete` at `:146`). A
type variable carries no linearity (`docs/definitions/status-ledger.md:199`;
`checker-core/CK35`, `docs/arcs/checker-core-arc.md:235`), and a data's
linearity is by name, not per instantiation (`docs/definitions/status-ledger.md:210`).

**The register.** [[bug-classes]] carries *"a flood: a rate or a pool
exhausted from outside"*, held by *"a budget per peer carried in the session's
type, and admission refused past it"*, unrostered (`docs/definitions/bug-classes.md:508`),
and *"a covert or timing channel"* (`:409`), whose text is about channels
inside one machine.

**The profile rule.** The author ruled the ceremony configurable by profile
with *"canonical is going to go most hardened"* (`records/author-calls.md:605`),
and said it again for a broken record, *"it should be configurable and
canonical carries most harded"* (`:612`); `docs/decisions/decision-ceremony.md:64`
writes it as *"The canonical profile is the most hardened."*

**The agent tier's padding direction.** `CL5`, the author's direction of
2026-10-03 on useful padding, with the owed items *"worked and accepted by the
author the same day, the design the session's"*: latency against fill *"by the
send clock when cover runs, each tick sending what is ready, else a deadline
per traffic class"*, a fair-queuing scheduler with starvation-freedom checked,
and volume *"by geometric rate classes ... constant-rate cover an opt-in"*
(`.planning/DISPATCH-QUEUE.md:599`). The author's direction and the packer
are homed as `shrednet/SN47` (`docs/arcs/shrednet-arc.md:215`); the accepted
summary, its rate classes and its opt-in cover, has no tracked home, and
`docs/arcs/parts/crypto-primitives-K49.md:283` leaves the volume rule to
`CL5`.

### Prior art

`records/findings.md` FD-94 (`:3600`) pinned twenty-two sources for `CL5` on
2026-10-03. What bears on this fork:

| system | what it does at the send side | pin |
|---|---|---|
| BuFLO, Tamaraw | fixed-size packets at fixed intervals, a dummy when nothing is ready; Tamaraw sets separate intervals per direction, `ρout` and `ρin` | `WPDTAMARAW:627-628`, `:1105`, `:1109-1111` |
| the same, measured | 320 to 330% time overhead in the fixed-interval form | `WPDTAMARAW:1144` |
| Loopix | a FIFO buffer; on a Poisson clock one message is popped and sent, or a drop cover message when the buffer is empty; the drop flag sits in the header and the destination provider reads it and drops the message | `LOOPIX:466-485`, `:656-658` |
| Loopix, cost | seconds of latency, called low for a mix | `LOOPIX:36` |
| CS-BuFLO | adapting the rate *"reveals information about the sender"*; it adapts at power-of-two byte counts and rounds every rate up to a power of two | `WPDCSBUFLO:630`, `:635`, `:677` |
| Tor circuit padding | an extension of WTF-PAD, delay-free; Tor *"deliberately"* provides no way to delay user traffic, because *"Tor's end-to-end flow control is not congestion control"*, so no pushback limits a queue and aggregate queuing risks running a relay out of memory | `WPDTORCIRC:5`, `WPDTORCPD:207`, `:221-227`, `:248-249` |
| Tor connection padding | on idle links only, about 52 B/s each way | `WPDTORCONN:172` |
| Deep Fingerprinting | over 98% against undefended Tor, the only attack over 90% against WTF-PAD | `WPDDF:64`, `:66` |
| Vuvuzela | constant-rate rounds; 12 KB/s per client, 30 GB a month, which *"may be high for a mobile phone with metered data service"* | `WPDVUVU:110-112` |
| DRR | byte-fair round robin | `WPDRFC8290:409` |
| strict priority | must be rate-limited | `WPDRFC3246:529-532` |

FD-94's verdict (`records/findings.md:3620`): the clocked form is the
supported one; delay-free adaptive cover is refuted by an attack, so cover
*"has to be of the fixed-rate kind to count"* (`:3603`). FD-212 (`:6210`)
bears on local media: only shares on separate devices and computation on
ciphertext keep a secret from an observer of every CPU event, so a machine's
own observer reads a local link whatever it emits.

**Owed research, unpinned.** How a constant-rate deployment bounds its send
queue and what it does on overflow: Loopix's paper states no queue bound (a
grep of `LOOPIX` for overflow finds none, and for bound only bounds on an
adversary's advantage, `LOOPIX:761`, `:797`, `:895`), and its descendants Nym
and Katzenpost were not read. What a party learns of a hop's load by timing or
counting its own parcels through it: Murdoch and Danezis's congestion probe
against Tor (IEEE S&P 2005), unpinned; it prices decision 6's residual. Whether operating-system scheduling jitter on a
fixed send clock correlates with local load: FD-94 §11 searched no attack on
the clocked forms beyond DF (`records/findings.md:3624`). Tor's KIST
scheduler, unread.

## 3. The delta

Nothing of the discipline exists: no schedule value, no queue, no emission
function, no idle parcel, no driver. Against §2 the missing pieces are:

1. **`connection-put`'s type.** Whether it crosses (writes the medium) or is a
   pure step on queued state. `SN7` cannot be specced until this is fixed.
2. **The schedule as a value**, its arms, and its home (R8): link, medium or
   deployment, per direction or shared, negotiated or unilateral, and how the
   rate is chosen.
3. **The queue**: its owner, its bound, what a full queue does for a local
   caller and for a forwarded parcel (R8's second half), and the pick when
   several connections and forwarders share one link.
4. **The emission function**, total over the schedule and the queue, with an
   idle arm.
5. **The idle parcel's place in the frame**, which `SN10` has to reserve.
6. **The driver's clock**, which needs `time-mono` routed (`sys-face/SF4`).
   The wait itself is built: `E42`'s `wait-ms` folds the nearest deadline
   into poll's timeout, so `SN7`'s driver composes it and builds no
   multiplex.
7. **The gate**: emission timing independent of the queue's history,
   starvation-freedom, the overflow refusal.

Not in the delta: the frame codec (`SN10`), the medium handles and the
receive path (`SN7`), cover content (R7, `shrednet/SN45`), the packer that
joins small messages into one parcel (`CL5`, `shrednet/SN47`), and the seal that makes
idle and real look alike (`SN30`, `SN31`).

## 4. The shapes

The tree does not settle this: REACH-MODEL's constant rate and `CL5`'s opt-in
cover read differently, and three published lineages take three forms.

### Shape A: `connection-put` writes at once

- **Form:** `connection-put` crosses (`=>`), writes the parcel on its medium
  and returns the kernel's result, as `sock-send` does (`lib/ports/sock.port:67`).
  No queue, no clock.
- **Costs:** none at run time; least latency. This is Tor's choice, made
  because its flow control cannot bound a queue (`WPDTORCPD:207`, `:221`).
- **Forbids:** hiding timing later without changing `connection-put`'s type
  and when its errors arrive, which rewrites every caller and breaks
  requirement 5 (`docs/arcs/shrednet-arc.md:156`). A connection owning its
  `Sock` gives one tether flow per connection, so the flow count shows the
  connection count. Delay-free padding added on top is the WTF-PAD lineage
  DF breaks at over 90% (`WPDDF:66`).

### Shape B: enqueue, and every link emits at a fixed beat, always

- **Form:** `connection-put` enqueues; each link emits one parcel per beat,
  real or idle, on every medium with no other mode.
- **Costs:** standing bandwidth on every link, local ones included; up to one
  beat of latency per hop; the driver needs a monotonic clock.
- **Forbids:** any link without cover, even on one machine where FD-212's
  observer reads the link regardless; the no-cover branch `CL5` accepted.

### Shape C: enqueue always; a schedule value per link, fixed canonical, free by profile

- **Form:** `connection-put` is a pure enqueue into the outbox of the route's
  first link. Each link holds a schedule value with two arms: fixed (one
  parcel per beat, real or idle) and free (a parcel the moment the outbox
  holds one, none otherwise). One total function fills each beat from the
  schedule and the outbox. The canonical profile sets fixed on every medium;
  a profile may set free on a link.
- **Costs:** Shape B's costs under the canonical profile; a second arm with
  its own gate rows; a free link leaks timing, which its schedule value
  states.
- **Forbids:** any send path that bypasses the outbox; any change of rate
  without a new link; a burst after a late wake.

### Shape D: enqueue, emission on a Poisson clock (Loopix)

- **Form:** Shape C with exponential gaps between beats (`LOOPIX:466-485`).
- **Costs:** an entropy draw per beat, against REACH-MODEL's one draw per
  identity (`.planning/REACH-MODEL.md:523`), and no entropy crossing exists
  (`E215` unbuilt, `docs/elements/catalog.md:664`). Timing hiding becomes a
  statistical claim; Loopix needs it for its mix analysis, which this model's
  link layer has no counterpart for.
- **Forbids:** building it now, and the gate *"zero by construction"* (`:444`).

### Shape E: enqueue, rate adapting to load in geometric classes (CS-BuFLO)

- **Form:** Shape C whose beat moves between power-of-two classes as the
  outbox fills.
- **Costs:** each change reveals the sender's rate (`WPDCSBUFLO:630`); the
  number of changes enters the profile (FD-94 §9(4), `records/findings.md:3620`).
- **Forbids:** a timing leak of zero by construction.

## 5. The call

**Shape C.** `connection-put` enqueues and never crosses; each link holds a
schedule value, fixed by default; one total function fills each beat; the
emission rate never moves with the outbox.

### Does the insecure build need the fixed schedule now

Yes, for every part of its shape. In the insecure form an observer reads the
first slot and tells idle from real, so the fixed schedule hides nothing from
an on-path observer until `SN30` and `SN31` seal the per-hop slot. That
indistinguishability is the only thing that waits for crypto, and it changes
no type. Everything else is shape, and an insecure build without it would be
rewritten at the upgrade:

| part | why the insecure build carries it |
|---|---|
| `connection-put` as a pure enqueue with a refusal arm | requirement 5: the type callers write against cannot change at the upgrade (`docs/arcs/shrednet-arc.md:156`, `:128`) |
| the link as owner of the medium handle and the outbox | one link per neighbour per medium is what the per-link seal keys (`.planning/REACH-MODEL.md:409`; `SN30`'s link keys from `SN34`, `docs/arcs/shrednet-arc.md:198`); a connection-owned `Sock` would move to the link at the upgrade, and that touches `SN7`'s type |
| the idle parcel and its marker in the first slot | `SN10` fixes the layout once (requirement 3, `:146`); a marker added later moves a field |
| the driver loop on a monotonic clock | the send path is timer-driven under fixed and readiness-driven under Shape A; the loop's structure is the producing module's, and switching it later changes when errors and latency arrive |
| the gate on emission timing | it measures a property of the schedule, true in the clear: the count and instants of parcels on the wire are a function of the schedule alone |

The canonical profile runs fixed in the insecure build too. The cost is the
standing bandwidth below, and the return is that every gate, every latency
figure and every overflow path is measured on the discipline the secure form
ships with.

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | `connection-put` is a pure step (`->`) that enqueues a parcel into the outbox of the route's first link and returns a sum: `outbox-queued`, with the outbox, or `outbox-full`, with the parcel and the outbox unchanged. Only the link's beat step crosses | RESOLVED | requirement 5 (`docs/arcs/shrednet-arc.md:156`) and the edge at `:128`; *"choose what fills a slot"* reads the queue and *"emit"* decides nothing (`.planning/REACH-MODEL.md:582-583`) |
| 2 | the schedule is a value with two arms, fixed and free; the canonical profile sets fixed on every medium, and a profile may set free on a link | RESOLVED | the constant rate of `.planning/REACH-MODEL.md:439-447`, [[banks/wire]] Shard 5 (`docs/banks/wire.md:230-233`); canonical most hardened, `records/author-calls.md:605`, `:612`, `docs/decisions/decision-ceremony.md:64`. Those two rulings were made on the ceremony and on a broken record; the author's widest wording is *"most hardened for canonical but coded so confgurable flexibly"* (`:625`, on residue keys), and the tree applies the rule beyond ceremony as its profile rule (`docs/decisions/decision-seal-pid-namespace.md:163`, `docs/decisions/decision-pool-seal-kind.md:142-143`). Fixed is the more hardened arm on every medium: free leaks send time and volume, and fixed leaks neither; FD-94's verdict that cover counts only in the fixed-rate kind (`records/findings.md:3603`). `CL5`'s *"constant-rate cover an opt-in"* is the session's design accepted in summary on the agent tier and quotes no author word for it (`.planning/DISPATCH-QUEUE.md:599`); Shape C keeps its no-cover branch as the free arm, and its default is the one these rulings set |
| 3 | R8's home: **per link, per direction, unilateral.** A link is one neighbour on one medium; on a bus it is the writer's pool, one writer per pool (`SN4`). Each node owns the schedule of what it sends on a link; the two directions need not match, and nothing is negotiated | RESOLVED | the per-link encryption that makes a slot opaque (`.planning/REACH-MODEL.md:409`); standing bandwidth *"per link"* scaling with degree (`:451-456`). Per medium and per deployment both fail on the sizes: a radio frame is about 390 B and a pool frame about 2.4 KB (`:628-633`; [[banks/wire]] Shard 6), so one rate cannot fit both. Tamaraw's separate `ρout` and `ρin` (`WPDTAMARAW:1109-1111`) |
| 4 | the beat is `2^k` ms with `k` from 0 to 10, fixed for the link's life; another rate is another link, an event on the wire | RESOLVED | adaptation reveals the rate (`WPDCSBUFLO:630`); power-of-two rounding (`WPDCSBUFLO:677`) bounds what a chosen rate fingerprints; `CL5`'s geometric classes without the adaptation FD-94 §9(4) prices |
| 5 | the schedule is deterministic | RESOLVED | entropy per identity only (`.planning/REACH-MODEL.md:523`); a timing leak of zero by construction (`:444`); Shape D |
| 6 | overflow: each source (a local connection, or an inbound link forwarding through this one) has a depth `d`, and the link a room `r`. Past either, `outbox-put` answers `outbox-full` with the parcel, for every source alike. A local caller keeps its parcel; `SN19`, forwarding, discards it, counting the drop per inbound link, and signals nothing upstream. No overflow changes what the wire carries. **The cost, named:** a forwarded drop is a loss end to end, on stream media that lose nothing otherwise, and nothing in the arc asks again (residue); a route whose inbound beat is faster than its next link's drops at steady state, which route formation can read from the schedule (decision 15); and a party timing or counting its own parcels through a hop still reads that hop's load, through queueing delay (the sources holding parcels, decision 7) and through drops, the congestion probe named in §2's owed research. The fixed rate hides load from a link observer, never from a participant | RESOLVED | a hop cannot refuse an inbound frame, since the upstream's own beat sent it, so with no wire signal (`.planning/REACH-MODEL.md:796-797`'s *"backpressure without signalling load"*) its bounded choices are to queue or to drop; the flood class's budget per peer with admission refused (`docs/definitions/bug-classes.md:508`); a bounded queue is what Tor could not build without pushback (`WPDTORCPD:221-227`). The leak REACH-MODEL locates at overflow (`:796`) is a change in what the wire carries, and the beat rate is untouched, so it does not return on the wire |
| 7 | the pick: round robin over the sources that hold parcels, FIFO within a source. A source holding parcels is served within as many beats as there are such sources | RESOLVED | byte-fair DRR (`WPDRFC8290:409`) reduces to round robin when every parcel on a medium has one size (`SN8`, `docs/arcs/shrednet-arc.md:176`); starvation-freedom as a checked property, FD-94 §9(3) |
| 8 | priority classes in the pick, not taken now | DEFERRED(`shrednet/SN46`, `docs/arcs/shrednet-arc.md:214`) | no traffic class exists to read: protocols are `SN13`'s, open (`docs/arcs/shrednet-arc.md:181`), and strict priority needs a rate bound (`WPDRFC3246:529-532`). Round robin is complete without them, and a class changes which source fills a beat, never the rate |
| 9 | the idle parcel is a full medium-length frame whose first slot carries a reserved link id read by the receiving neighbour, which drops it; the rest is zero filler in the insecure form | RESOLVED for the marker's place; the layout is `SN10`'s | Loopix's drop flag, read and dropped by the node it is addressed to (`LOOPIX:484-485`); the per-hop slot is the one the neighbour opens (`.planning/REACH-MODEL.md:409`) |
| 10 | what fills an idle beat beyond filler: discovery cover, summary fetches that are real work (`.planning/REACH-MODEL.md:385-394`, `:582`) | DEFERRED(`shrednet/SN45`, R7, `docs/arcs/shrednet-arc.md:213`) | cover asks enter the outbox as real parcels from a cover source, so they change no part of this shape, and the idle arm stays for an instance with no peer to fetch from (`.planning/REACH-MODEL.md:794`) |
| 11 | a late wake emits for the current beat only and counts the beats it missed; it never bursts | RESOLVED | a catch-up burst makes the wire depend on local load, against `:444` |
| 12 | the frame for a beat is built before the beat is due, so the write instant does not depend on which arm filled it | RESOLVED, a construction rule for the driver | `:444`. Scheduler jitter correlating with local load stays a named limit, unmeasured, with its research owed (§2) |
| 13 | the clock: the driver reads `time-mono` and waits in `nb-poll` with the time to the next due beat as its timeout, so one wait serves the beat and `connection-hear`'s readiness; the fold is `E42`'s `wait-ms` (`lib/runtime/supervisor.chiral:59-64`), composed | DEFERRED(`sys-face/SF4`), whose routing row for `time-mono` is named as wanted (`docs/arcs/sys-face-arc.md:181`); `nb-poll`'s cell defect is `memory-discipline/M16`'s (`docs/arcs/memory-discipline-arc.md:240`) | answers `.planning/REACH-MODEL.md:799-800`: `lib/ports/clock.port:32` declares the clock, and nothing lowers it yet |
| 14 | canonical values: `k` = 2 (4 ms) on a local stream and a bus, `k` = 6 (64 ms) on a tether; `d` = 16 parcels, `r` = 256 parcels; no radio link exists to set (`w-near` unbuilt, `docs/arcs/shrednet-arc.md:186`) | RESOLVED by this design as sizing values, each a profile line | a local stream or bus frame at the pool's 2.4 KB every 4 ms is about 600 KB/s each way, a memory copy, and 250 driver wakes a second; a tether frame of about 1.3 KB every 64 ms is about 21 KB/s each way, near REACH-MODEL's 20 KB/s figure (`.planning/REACH-MODEL.md:451`) and above Vuvuzela's 12 KB/s, which its authors call possibly high for a metered phone (`WPDVUVU:110-112`); latency and throughput are the knob (`:447`, `:676`) |
| 15 | a free link's timing exposure is refused where it matters at route formation: the link's schedule is a field a rule or router reads | DEFERRED(`shrednet/SN27`), whose rule names the ways a value answers on (`docs/arcs/shrednet-arc.md:195`), and `shrednet/SN42`'s router, whose refusal is an empty route (`:210`) | timing hiding is not crypto, so `SN1`'s index does not carry it |
| 16 | how a parcel carrying a descriptor (fd handoff) rides an outbox: a generic outbox at a linear element is unchecked, since a type variable carries no linearity | DEFERRED(`shrednet/SN7`), which owns the media and the fd handoff arm; the limit is `checker-core/CK35`'s | `docs/definitions/status-ledger.md:199`, `:210`; the tree's linear collection is monomorphic for this reason among others (`lib/capability/lincoll.chiral:15-18`) |
| 17 | a source leaving (its connection closed, its inbound link gone) or the link closing takes its parcels back: `outbox-drain` removes a source and answers its queued parcels, oldest first, with the outbox; the driver hands back with them the frame it built and has not written (decision 12). A local connection gets its unsent parcels; a forwarder's are discarded and counted, as at overflow | RESOLVED | a parcel at ω carries no linearity, so without a drain a queued parcel vanishes with its outbox and nothing refuses it (`docs/definitions/status-ledger.md:199`); `E106`'s `sv-drain`, the only end of a linear collection (`lib/capability/lincoll.chiral:65-74`) |
| 18 | `beat-due` is total over `Beat`: `beat-at` with an instant under fixed, computed from the schedule and the link's start alone, and `beat-on-put` under free, where the driver fills after each put and on writability | RESOLVED | a free schedule has no instants, and a partial `beat-due` would leave the free arm's driver unspecified |
| 19 | `beat.chiral` owns no index constant: `Beat` and `Outbox` take the link's `CryptoForm` as their first parameter and every def is generic in it, so `SN30`'s move of links to `secure` reaches the outbox with no edit to this module | RESOLVED | requirement 5, zero edits outside the producing module (`docs/arcs/shrednet-arc.md:156`); a consumer generic in the index (`docs/arcs/parts/shrednet-SN1.md:179`), which lowers (`:66`); timing is not crypto, so no arm of this module waits on the index (decision 15) |

**The answers to REACH-MODEL's notes** (`.planning/REACH-MODEL.md:796-800`):
overflow is decision 6; backpressure is the local refusal, never a wire
signal; emission is unilateral (decision 3); a value spanning many beats shows
its span only to whoever tells real from idle, so in the clear to anyone and
after the seal only to its neighbour, and `K70` pads the length that remains
(`docs/arcs/crypto-primitives-arc.md:1348`); a node that stops emitting on a
fixed link is silent, and silence reads the same whether it stopped or left;
the clock is decision 13.

### What the call fixes for `SN7`

These enter `SN7`'s design as inputs:

1. `connection-put` has the outbox's type, a pure enqueue whose result has a
   full arm returning the parcel. It writes no medium. A closing connection
   takes its unsent parcels back through `outbox-drain` (decision 17).
2. The medium handle on a link belongs to the link, held with the outbox and
   the schedule by the node's driver. Connections whose routes start on one
   link share it. The row's *"holding its media"* (`docs/arcs/shrednet-arc.md:175`)
   becomes naming the first link, which agrees with `SN40`, whose socket is an
   address and whose connection holds no handle (`:208`).
3. The driver is one loop: `nb-poll` over every link's handle with the time to
   the earliest due beat, the fold `E42`'s `wait-ms` already makes; on
   readiness it reads, drops idle parcels and hands the rest to
   `connection-hear` or forwarding (`SN19`); at a due beat it calls the fill
   function and writes the frame it built before the beat (decision 12). A
   late wake writes for the current beat only and counts the beats it missed
   (decision 11).
4. Nothing popped is lost at the write. A link holds at most one built frame;
   a short or refused write (`EAGAIN` on a full kernel buffer) keeps the
   frame's remainder, the next due beat finishes it before filling another,
   and the beats it covered count as missed. A link that closes hands its
   unwritten frame and its outbox back through `outbox-drain`.
5. Reading is bounded per link: the driver reads at most a stated number of
   frames from one link per wake, so a neighbour that picks `k` = 0
   unilaterally (decision 3) fills its own kernel buffer and stalls its own
   writes, and never takes the receiver's loop.
6. `SN7`'s gate carries the wire-rate row: over a socketpair under fixed, the
   parcels counted in each window of `w` beats equal `w`, within one, with the
   outbox empty and with it full.

### What the call fixes for `SN10`

One reserved link id value in the first slot meaning idle, distinct from
every link id a hop can name and from whatever value `SN19` reads as delivery
here; the frame at the medium's full length; zero filler in the insecure form
(decision 9). After `SN30` the idle frame carries a valid per-hop check under
the link key like any other, since the neighbour opens the slot before it
reads the marker.

## The position

Not an exposed position in [[banks/attack-position]]'s sense: this row adds
no crossing (the write is `SN7`'s, over crossings Shard 7 sweeps,
`docs/banks/attack-position.md:224-258`), parses nothing (decoding is
`SN10`'s), and indexes nothing by a key from outside: the source map is keyed
by local connection and link ids, and `E27` is a balanced tree, so Shard 11's
collision class does not reach it. Four classes reach it anyway:

| class | how the shape holds it |
|---|---|
| a flood from a neighbour filling another link's outbox (`docs/definitions/bug-classes.md:508`) | construction: depth `d` per source and room `r` per link, admission refused past either (decision 6); round robin keeps one source from starving the rest (decision 7) |
| a neighbour sending at a rate it picked alone, `k` = 0 at the extreme, to spend the receiver's reads | construction in `SN7`'s driver: a read budget per link per wake (§What the call fixes for `SN7`, item 5); its forwarded parcels still meet depth `d` |
| traffic shape (send time, volume, rate) read by an on-path observer | construction under fixed: one parcel per beat whatever the outbox holds (decisions 2, 4, 11); idle against real hidden only after `SN30` and `SN31`; a free link exposes it, stated in its value and refusable at route formation (decision 15); jitter a named limit (decision 12) |
| a hop's load read by a party timing or counting its own parcels through it | named limit: queueing delay grows with the sources holding parcels and drops begin at `d` and `r` (decision 6); the fixed rate does not hide it from a participant. Its research is owed (§2) |

For the register: the traffic-shape class is absent from [[bug-classes]] as its own
row. `:409`'s covert or timing channel speaks of channels inside one machine,
and FD-94's DF figures (`WPDDF:64`) put the network form beside it.

## 6. The mint packet

- **Elements:** one. The schedule, the outbox, the enqueue and the fill
  function constrain each other: the enqueue's refusal is defined by the
  outbox's bounds, the fill's arms by the schedule's, and the gate's timing
  row needs all four. The driver and its medium handles are `SN7`'s; the idle
  frame's bytes are `SN10`'s. This element is pure, generic in the parcel type
  and in the link's `CryptoForm`, and needs neither to build or to gate.
- **Band:** `UNASSIGNED`. The arc holds no band ([[decisions/decision-lane-split]]).
- **Depends on:** `E341` built, for the `CryptoForm` parameter its census
  demands of every data under `lib/protocol/shrednet/`. Names pass `E342`'s
  name check. `SN7`'s build, which drives this module, also waits on
  `sys-face/SF4`'s `time-mono` routing.
- **Catalog row:**
  `| E<NN> | **The emission discipline: connection-put enqueues, and each beat of a link's schedule fills one parcel, real or idle.** lib/protocol/shrednet/beat.chiral, every data CryptoForm-first per E341 and every def generic in it, no index constant of its own: Beat, a schedule with two arms, beat-fixed (one parcel every 2^k ms, k from 0 to 10, real or idle) and beat-free (a parcel when one is queued); Outbox, generic in its parcel type, one FIFO per source (a local connection or an inbound link) in an E27 map, a round-robin ring of sources holding parcels, a depth per source and a room per link; outbox-put, a pure enqueue answering outbox-queued or outbox-full with the parcel returned; outbox-drain, a source removed and its parcels answered oldest first; beat-fill, total over the schedule and the outbox, answering fill-parcel, fill-idle (fixed, empty) or fill-none (free, empty); beat-due, total over Beat, beat-at an instant from the schedule and the start alone, beat-on-put under free. The canonical profile is fixed on every medium (k 2 on a local stream or bus, 6 on a tether, depth 16, room 256). The driver, the medium handles and the idle frame are shrednet/SN7's and SN10's | primitive | FD-94: BuFLO and Tamaraw's fixed-interval send with dummies (WPDTAMARAW:627-628, :1105), Loopix's buffer with drop cover (LOOPIX:466-485), CS-BuFLO's rate rounding and its adaptation leak (WPDCSBUFLO:630, :635, :677), DRR (WPDRFC8290:409), Tor's unbounded queue (WPDTORCPD:221-227); overflow handling in Nym and Katzenpost, and the congestion probe of Murdoch and Danezis, owed | PAPER | the emission discipline of shrednet/SN9, settling R8 (.planning/REACH-MODEL.md:758): per link, per direction, unilateral; overflow refused at the local put and dropped for a forwarder, the wire rate untouched, the drop a named end-to-end loss. Requirement 5 of the shrednet arc forces connection-put's final type now, so the insecure build carries the whole discipline and only idle-against-real indistinguishability waits on SN30 and SN31 | SH |`
- **Ledger row:**
  `| E<NN> | beat | design | the emission discipline: Beat (beat-fixed 2^k ms, beat-free), Outbox (per-source FIFOs in an E27 map, round-robin ring, depth and room), outbox-put, outbox-drain, beat-fill, beat-due in lib/protocol/shrednet/beat.chiral, generic in CryptoForm; a native judge prog/gate-beat.chiral and tools/test/beat.sh: fill timing independent of outbox history, free never idle, round-robin bound, FIFO per source, refusal at depth and room returning the parcel byte-equal, drain returning every queued parcel, beat-due free of the outbox; six run mutants | shrednet/SN9, E341, E342, E27, E42, shrednet/SN7, shrednet/SN10, sys-face/SF4 | SH |`
- **Gate rows,** for the SPEC to fix: B1, under beat-fixed, over an empty, a full
  and an alternating outbox history, every call fills (a parcel or idle) and
  none answers none; B2, under beat-free, none exactly when the outbox is
  empty and idle never; B3, with `s` sources holding parcels, each is served
  within `s` fills; B4, FIFO within a source; B5, put at depth `d` and at room
  `r` answers full with the parcel byte-equal and the outbox unchanged; B6,
  `beat-due`'s signature names no outbox, its instants under fixed are
  `t0 + i·2^k`, and under free it answers `beat-on-put`; B7, `outbox-drain`
  answers every parcel queued for the source, oldest first, and the outbox
  after it holds the other sources' parcels unchanged.
  Mutants: M1, the fixed arm answering none on empty (B1 red); M2, the ring
  cursor not advanced (B3 red); M3, put past depth accepted (B5 red); M4, the
  free arm answering idle (B2 red); M5, a source popped last-in first-out
  (B4 red); M6, the drain dropping its source's newest parcel (B7 red).
- **Size:** about five files and 690 lines. `beat.chiral` about 250: five
  data (the schedule, the outbox and three result sums), a two-list FIFO over
  `List`, the source map over `E27`, the ring, five defs, no index constant.
  The judge about 320 and its shell about 120,
  on `E341`'s estimate of 350 and 150 for a judge and its front end
  (`docs/arcs/parts/shrednet-SN1.md:281-287`). One phase line in
  `tools/test/run-tests.sh`, one `MAP.md` line. No `lib/typing/` change, no
  crossing.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/time]],
  [[bug-classes]], `E27`, `E32`, `E42`, `E106`, `E341`, `E342`, `shrednet/SN7`,
  `shrednet/SN8`, `shrednet/SN10`, `shrednet/SN19`, `shrednet/SN27`,
  `shrednet/SN30`, `shrednet/SN31`, `shrednet/SN40`, `shrednet/SN42`,
  `shrednet/SN45`, `shrednet/SN46`, `shrednet/SN47`, `sys-face/SF4`,
  `memory-discipline/M16`, `checker-core/CK35`.

Every `E#` named is minted: `E27`, `E32`, `E42`, `E106`, `E341`, `E342`,
`E215`. Every roster row named exists in its arc at the line cited. Every name
this element defines (`Beat`, `beat-fixed`, `beat-free`, `Outbox`,
`outbox-put`, `outbox-queued`, `outbox-full`, `outbox-drain`, `beat-fill`,
`fill-parcel`, `fill-idle`, `fill-none`, `beat-due`, `beat-at`,
`beat-on-put`) occurs as no word in any `.chiral`, `.prog` or `.port` file,
measured 2026-11-18, and none carries a component or bare word of `E342`'s
reserved file. `DueR` and `none` are taken (`lib/runtime/supervisor.chiral:41`,
`lib/prelude/prelude.chiral:23-24`), which is why the sums are spelled as above.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **R7, the cover mix,** **priority classes** (decision 8) and **the packer**
   are homed as `shrednet/SN45`, `SN46` and `SN47`
   (`docs/arcs/shrednet-arc.md:213-215`); `SN47` carries the note that `CL5`
   reads cover as opt-in and decision 2 makes the fixed schedule canonical.
2. **The asker's re-ask on silence.** Decision 6 makes a forwarded drop the
   first loss on a stream medium, and no row states what an asker does when
   no give comes back. Its natural home is beside `SN19`.
3. **Owed research:** overflow in Nym and Katzenpost, and the congestion
   probe of Murdoch and Danezis, for decision 6's named limit (§2).
4. **The register** may want the network traffic-shape class as its own row
   (§The position).

## 7. Design audit, 2026-11-18

**PASS.** No author-tier FLAG. Not minted: the dispatch forbade an edit to the
arc file, and `--mint` moves its roster row; the session runs the flip.

- **Citation truth.** FIX: the on-path row of REACH-MODEL is `:409`, not
  `:408` (three sites); the clock floor is `sys.chiral:223-227` and `:1377-1393`
  is `nb-now-ms`; PRB-177 sits at `records/lenses/problems.md:2453`; the grep
  for queue-like data finds three editor rings, none a queue, where the design
  said it found nothing; Loopix's grep for bound finds bounds on an adversary's
  advantage and none on a queue; CS-BuFLO's power-of-two byte counts are `:635`; Tor's
  pin is `:221-227` and says no pushback limits a queue. Every FD-94 pin
  quoted was read in place and holds. `lib/` lines are stated at `c70595ae`,
  since three cited files carry uncommitted edits.
- **Phantom feature.** None in the element. FIX: §2 missed `E42`'s `wait-ms`,
  the fold of the nearest deadline into poll's timeout, and `E106`'s linear
  collection; the driver `SN7` builds composes them, and §3 and the `SN7`
  inputs now say so.
- **Shape honesty.** Five distinct shapes; D and E differ from C in the
  emission rule, which is the fork.
- **Decision discipline.** FIX: decisions 8 and 10 now defer to `SN46` and
  `SN45`, opened from this design's residue, and the residue names `SN47`.
  Decision 2 holds against `records/author-calls.md:605` and `:612`: those
  rulings were made on the ceremony and a broken record, and the basis now
  says so, adds the author's widest wording at `:625`, and cites the tree's two
  uses of the rule outside ceremony. `CL5`'s opt-in reading is a session
  summary the author accepted with no word on the default; the shape is the
  same either way, so an author who prefers opt-in changes one profile line.
  The fixed schedule is needed now for its mechanism (the timer-driven
  driver, the idle frame, the late-wake and overflow paths, the timing gate)
  and only idle-against-real waits on `SN30` and `SN31`; that holds.
- **Totality and loss.** FIX: a queued parcel vanished with its outbox, since
  a parcel at ω carries no linearity, so decision 17 adds `outbox-drain`, with
  gate row B7 and mutant M6; `beat-due` was partial over the free arm, so
  decision 18 makes it a sum; the `SN7` inputs now keep a frame across a short
  or refused write, so nothing popped is lost at the write. FIX: decision 19,
  `beat.chiral` held index constants, which `SN30`'s upgrade of links would
  have had to edit against requirement 5; it is now generic in the link's
  `CryptoForm`.
- **Overflow.** Dropping a forwarded parcel is sound against
  `.planning/REACH-MODEL.md:439-456` and R8 at `:758`: a hop cannot refuse a
  frame its upstream's beat already sent, and with no wire signal its bounded
  choices are queue or drop. FIX: the cost is now named, a loss end to end on
  stream media, steady drops on a route whose inbound beat outruns its next
  link, and the hop's load readable to a participant through delay and drops;
  the drop is `SN19`'s act on `outbox-full`, counted per inbound link. The
  asker's re-ask is residue 2; the congestion probe is owed research.
- **Constraints on `SN7` and `SN10`.** FIX: `SN7` gains the drain on close,
  the late-wake count, the held frame across a short write, and a read budget
  per link against a neighbour's unilateral `k` = 0, which the position table
  now carries; `SN10`'s idle id is distinct from every link id and from the
  delivery value, and the idle frame carries a valid check after `SN30`.
- **Mint packet.** Band `UNASSIGNED`, correct. Depends on `E341`; every name
  the element defines was grepped free and none carries a reserved word of
  `E342`'s file, the sums respelled where `DueR` and `none` are taken. Rows,
  gate and size re-stated for decisions 17 to 19. Every `E#` named is minted.
- **Position sweep.** Not an exposed position; four classes answered, two of
  them added by this audit.
- **Prior art.** FD-94's pins stand. Owed, unpinned: overflow in Nym and
  Katzenpost, Murdoch and Danezis's congestion probe, Tor's KIST scheduler,
  and scheduler jitter on a fixed send clock.

