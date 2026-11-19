---
row: shrednet/SN9
arc: shrednet
title: the emission discipline, settled before SN7 is specced; `connection-put` enqueues, and each beat of a link's schedule fills one parcel, real or idle
kind: decision
origin: new
req: 1, 4
status: draft
updated: 2026-11-18
---

# shrednet/SN9: the emission discipline

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, which would move the roster row in
> `docs/arcs/shrednet-arc.md` from `open` to `designed`; this run leaves the
> arc file unchanged, so that move is the orchestrating session's.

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

Measured 2026-11-18.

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
| against a hop or on-path observer, cover is *"solved. Under per-link encryption and §9's cadence every slot is opaque and identical"* | `:408` |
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
nodes, the protocol and one `SN1` index per part, and names the media a hop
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
| `nb-sys-clock-gettime` floor | built, reached only by the bounded runner's internal `nb-now-ms` | `lib/lowering/tal/sys.chiral:1377-1393` |
| the routing rows for `time-mono` and `sleep-ms` | named as wanted by `sys-face/SF4` (`E32`) | `docs/arcs/sys-face-arc.md:181` |
| the crossing record with `mono` | `clock/TI1`, open | `docs/arcs/clock-arc.md:146` |
| `nb-poll`, a cell, a count and a timeout in ms | lowered | `lib/ports/sock.port:74`; `lib/lowering/tal/crossing-wraps.chiral:33` |
| `nb-poll`'s count unrelated to its cell | open, PRB-177 | `docs/arcs/memory-discipline-arc.md:240` (`M16`) |

**Containers.** `lib/` holds no FIFO queue: a grep for `(data` names with
`Queue`, `Deque`, `Fifo` or `Ring` in `lib/` and `prog/` returns nothing. It
holds `List` (`lib/prelude/prelude.chiral:27`) and the ordered map `E27`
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
(`.planning/DISPATCH-QUEUE.md:599`). No tracked file homes `CL5`: a grep of
`docs/` for `CL5`, `send clock`, `rate class` and `traffic class` finds only
`docs/arcs/parts/crypto-primitives-K49.md:283`, which leaves the volume rule to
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
| CS-BuFLO | adapting the rate *"reveals information about the sender"*; it adapts at power-of-two byte counts and rounds every rate up to a power of two | `WPDCSBUFLO:630`, `:677` |
| Tor circuit padding | an extension of WTF-PAD, delay-free; Tor *"deliberately"* provides no way to delay user traffic, because *"Tor's end-to-end flow control is not congestion control"* and queues cannot be bounded | `WPDTORCIRC:5`, `WPDTORCPD:207`, `:221`, `:248-249` |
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
queue and what it does on overflow: Loopix's paper states no bound (a grep of
`LOOPIX` for overflow and bound finds none), and its descendants Nym and
Katzenpost were not read. Whether operating-system scheduling jitter on a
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
7. **The gate**: emission timing independent of the queue's history,
   starvation-freedom, the overflow refusal.

Not in the delta: the frame codec (`SN10`), the medium handles and the
receive path (`SN7`), cover content (R7, §5 residue), the packer that joins
small messages into one parcel (`CL5`, §5 residue), and the seal that makes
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
| the link as owner of the medium handle and the outbox | one link per neighbour per medium is what the per-link seal keys (`.planning/REACH-MODEL.md:408`; `SN30`'s link keys from `SN34`, `docs/arcs/shrednet-arc.md:198`); a connection-owned `Sock` would move to the link at the upgrade, and that touches `SN7`'s type |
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
| 1 | `connection-put` is a pure step (`->`) that enqueues a parcel into the outbox of the route's first link and returns a sum: queued, with the outbox, or full, with the parcel and the outbox unchanged. Only the link's beat step crosses | RESOLVED | requirement 5 (`docs/arcs/shrednet-arc.md:156`) and the edge at `:128`; *"choose what fills a slot"* reads the queue and *"emit"* decides nothing (`.planning/REACH-MODEL.md:582-583`) |
| 2 | the schedule is a value with two arms, fixed and free; the canonical profile sets fixed on every medium, and a profile may set free on a link | RESOLVED | the constant rate of `.planning/REACH-MODEL.md:439-447`; canonical most hardened, `records/author-calls.md:605`, `:612`, `docs/decisions/decision-ceremony.md:64`; FD-94's verdict that cover counts only in the fixed-rate kind (`records/findings.md:3603`). `CL5`'s *"constant-rate cover an opt-in"* is the session's design accepted in summary on the agent tier and quotes no author word for it (`.planning/DISPATCH-QUEUE.md:599`); Shape C keeps its no-cover branch as the free arm, and its default is the one these rulings set |
| 3 | R8's home: **per link, per direction, unilateral.** A link is one neighbour on one medium; on a bus it is the writer's pool, one writer per pool (`SN4`). Each node owns the schedule of what it sends on a link; the two directions need not match, and nothing is negotiated | RESOLVED | the per-link encryption that makes a slot opaque (`.planning/REACH-MODEL.md:408`); standing bandwidth *"per link"* scaling with degree (`:451-456`). Per medium and per deployment both fail on the sizes: a radio frame is about 390 B and a pool frame about 2.4 KB (`:628-633`), so one rate cannot fit both. Tamaraw's separate `ρout` and `ρin` (`WPDTAMARAW:1109-1111`) |
| 4 | the beat is `2^k` ms with `k` from 0 to 10, fixed for the link's life; another rate is another link, an event on the wire | RESOLVED | adaptation reveals the rate (`WPDCSBUFLO:630`); power-of-two rounding (`WPDCSBUFLO:677`) bounds what a chosen rate fingerprints; `CL5`'s geometric classes without the adaptation FD-94 §9(4) prices |
| 5 | the schedule is deterministic | RESOLVED | entropy per identity only (`.planning/REACH-MODEL.md:523`); a timing leak of zero by construction (`:444`); Shape D |
| 6 | overflow: each source (a local connection, or an inbound link forwarding through this one) has a depth `d`, and the link a room `r`. A local put past either returns full with the parcel; a forwarded parcel past either is dropped, the upstream link unsignalled. No overflow changes what the wire carries | RESOLVED | the flood class's budget per peer with admission refused (`docs/definitions/bug-classes.md:508`); a bounded queue is what Tor lacked (`WPDTORCPD:221`); `.planning/REACH-MODEL.md:796-797`'s *"backpressure without signalling load"*: the refusal is a value for the local caller, and the beat rate is untouched, so the leak REACH-MODEL locates at overflow does not return on the wire |
| 7 | the pick: round robin over the sources that hold parcels, FIFO within a source. A source holding parcels is served within as many beats as there are such sources | RESOLVED | byte-fair DRR (`WPDRFC8290:409`) reduces to round robin when every parcel on a medium has one size (`SN8`, `docs/arcs/shrednet-arc.md:176`); starvation-freedom as a checked property, FD-94 §9(3) |
| 8 | priority classes in the pick | not taken. No traffic class exists to read: protocols are `SN13`'s, open (`docs/arcs/shrednet-arc.md:181`), and strict priority needs a rate bound (`WPDRFC3246:529-532`). Round robin is complete without them. A row is owed; see the residue | residue |
| 9 | the idle parcel is a full medium-length frame whose first slot carries a reserved link id read by the receiving neighbour, which drops it; the rest is zero filler in the insecure form | RESOLVED for the marker's place; the layout is `SN10`'s | Loopix's drop flag, read and dropped by the node it is addressed to (`LOOPIX:484-485`); the per-hop slot is the one the neighbour opens (`.planning/REACH-MODEL.md:408`) |
| 10 | what fills an idle beat beyond filler: discovery cover, summary fetches that are real work (`.planning/REACH-MODEL.md:385-394`, `:582`) | DEFERRED, and unhomed: R7 (`:757`) has no roster row. Cover asks enter the outbox as real parcels from a cover source, so they change no part of this shape, and the idle arm stays for an instance with nothing to fetch (`:794`). A row is owed; see the residue | residue |
| 11 | a late wake emits for the current beat only and counts the beats it missed; it never bursts | RESOLVED | a catch-up burst makes the wire depend on local load, against `:444` |
| 12 | the frame for a beat is built before the beat is due, so the write instant does not depend on which arm filled it | RESOLVED, a construction rule for the driver | `:444`. Scheduler jitter correlating with local load stays a named limit, unmeasured, with its research owed (§2) |
| 13 | the clock: the driver reads `time-mono` and waits in `nb-poll` with the time to the next due beat as its timeout, so one wait serves the beat and `connection-hear`'s readiness | DEFERRED(`sys-face/SF4`), whose routing row for `time-mono` is named as wanted (`docs/arcs/sys-face-arc.md:181`); `nb-poll`'s cell defect is `memory-discipline/M16`'s (`docs/arcs/memory-discipline-arc.md:240`) | answers `.planning/REACH-MODEL.md:799-800`: `lib/ports/clock.port:32` declares the clock, and nothing lowers it yet |
| 14 | canonical values: `k` = 2 (4 ms) on a local stream and a bus, `k` = 6 (64 ms) on a tether; `d` = 16 parcels, `r` = 256 parcels; no radio link exists to set (`w-near` unbuilt, `docs/arcs/shrednet-arc.md:186`) | RESOLVED by this design as sizing values, each a profile line | a tether frame of about 1.3 KB every 64 ms is about 21 KB/s each way, near REACH-MODEL's 20 KB/s figure (`.planning/REACH-MODEL.md:451`) and above Vuvuzela's 12 KB/s, which its authors call possibly high for a metered phone (`WPDVUVU:110-112`); latency and throughput are the knob (`:447`, `:676`) |
| 15 | a free link's timing exposure is refused where it matters at route formation: the link's schedule is a field a rule or router reads | DEFERRED(`shrednet/SN27`), whose rule names the ways a value answers on (`docs/arcs/shrednet-arc.md:195`), and `shrednet/SN42`'s router, whose refusal is an empty route (`:210`) | timing hiding is not crypto, so `SN1`'s index does not carry it |
| 16 | how a parcel carrying a descriptor (fd handoff) rides an outbox: a generic outbox at a linear element is unchecked, since a type variable carries no linearity | DEFERRED(`shrednet/SN7`), which owns the media and the fd handoff arm; the limit is `checker-core/CK35`'s | `docs/definitions/status-ledger.md:199`, `:210` |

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
   full arm returning the parcel. It writes no medium.
2. The medium handle on a link belongs to the link, held with the outbox and
   the schedule by the node's driver. Connections whose routes start on one
   link share it. The row's *"holding its media"* (`docs/arcs/shrednet-arc.md:175`)
   becomes naming the first link.
3. The driver is one loop: `nb-poll` over every link's handle with the time to
   the earliest due beat; on readiness it reads, drops idle parcels and hands
   the rest to `connection-hear` or forwarding (`SN19`); at a due beat it calls
   the fill function and writes the frame it built before the beat (decision 12).
4. `SN7`'s gate carries the wire-rate row: over a socketpair under fixed, the
   parcels counted in each window of `w` beats equal `w`, within one, with the
   outbox empty and with it full.

### What the call fixes for `SN10`

One reserved link id value in the first slot meaning idle, the frame at the
medium's full length, and zero filler in the insecure form (decision 9).

## The position

Not an exposed position in [[banks/attack-position]]'s sense: this row adds
no crossing (the write is `SN7`'s, over crossings Shard 7 sweeps,
`docs/banks/attack-position.md:224-252`), parses nothing (decoding is
`SN10`'s), and indexes nothing by a key from outside. Two classes reach it
anyway, and the shape answers both:

| class | how the shape holds it |
|---|---|
| a flood from a neighbour filling another link's outbox (`docs/definitions/bug-classes.md:508`) | construction: depth `d` per source and room `r` per link, admission refused past either (decision 6); round robin keeps one source from starving the rest (decision 7) |
| traffic shape (send time, volume, rate) read by an on-path observer | construction under fixed: one parcel per beat whatever the outbox holds (decisions 2, 4, 11); idle against real hidden only after `SN30` and `SN31`; a free link exposes it, stated in its value and refusable at route formation (decision 15); jitter a named limit (decision 12) |

For the register: the second class is absent from [[bug-classes]] as its own
row. `:409`'s covert or timing channel speaks of channels inside one machine,
and FD-94's DF figures (`WPDDF:64`) put the network form beside it.

## 6. The mint packet

- **Elements:** one. The schedule, the outbox, the enqueue and the fill
  function constrain each other: the enqueue's refusal is defined by the
  outbox's bounds, the fill's arms by the schedule's, and the gate's timing
  row needs all four. The driver and its medium handles are `SN7`'s; the idle
  frame's bytes are `SN10`'s. This element is pure, generic in the parcel type,
  and needs neither to build or to gate.
- **Band:** `UNASSIGNED`. The arc holds no band ([[decisions/decision-lane-split]]).
- **Depends on:** `E341` built, for the `CryptoForm` parameter its census
  demands of every data under `lib/protocol/shrednet/`. Names pass `E342`'s
  name check. `SN7`'s build, which drives this module, also waits on
  `sys-face/SF4`'s `time-mono` routing.
- **Catalog row:**
  `| E<NN> | **The emission discipline: connection-put enqueues, and each beat of a link's schedule fills one parcel, real or idle.** lib/protocol/shrednet/beat.chiral, every data CryptoForm-first per E341: Beat, a schedule with two arms, beat-fixed (one parcel every 2^k ms, k from 0 to 10, real or idle) and beat-free (a parcel when one is queued); Outbox, generic in its parcel type, one FIFO per source (a local connection or an inbound link) in an E27 map, a round-robin ring of sources holding parcels, a depth per source and a room per link; outbox-put, a pure enqueue answering queued or full with the parcel returned; beat-fill, total over the schedule and the outbox, answering a parcel, idle (fixed, empty) or none (free, empty); beat-due, a beat's instant from the schedule and the start alone. The canonical profile is fixed on every medium (k 2 on a local stream or bus, 6 on a tether, depth 16, room 256). The driver, the medium handles and the idle frame are shrednet/SN7's and SN10's | primitive | FD-94: BuFLO and Tamaraw's fixed-interval send with dummies (WPDTAMARAW:627-628, :1105), Loopix's buffer with drop cover (LOOPIX:466-485), CS-BuFLO's rate rounding and its adaptation leak (WPDCSBUFLO:630, :677), DRR (WPDRFC8290:409); overflow handling in Nym and Katzenpost owed | PAPER | the emission discipline of shrednet/SN9, settling R8 (.planning/REACH-MODEL.md:758): per link, per direction, unilateral; overflow refused at the local put and dropped for a forwarder, the wire rate untouched. Requirement 5 of the shrednet arc forces connection-put's final type now, so the insecure build carries the whole discipline and only idle-against-real indistinguishability waits on SN30 and SN31 | SH |`
- **Ledger row:**
  `| E<NN> | beat | design | the emission discipline: Beat (beat-fixed 2^k ms, beat-free), Outbox (per-source FIFOs in an E27 map, round-robin ring, depth and room), outbox-put, beat-fill, beat-due in lib/protocol/shrednet/beat.chiral; a native judge prog/gate-beat.chiral and tools/test/beat.sh: fill timing independent of outbox history, free never idle, round-robin bound, FIFO per source, refusal at depth and room returning the parcel byte-equal, beat-due free of the outbox; five run mutants | shrednet/SN9, E341, E342, E27, shrednet/SN7, shrednet/SN10, sys-face/SF4 | SH |`
- **Gate rows,** for the SPEC to fix: B1, under beat-fixed, over an empty, a full
  and an alternating outbox history, every call fills (a parcel or idle) and
  none answers none; B2, under beat-free, none exactly when the outbox is
  empty and idle never; B3, with `s` sources holding parcels, each is served
  within `s` fills; B4, FIFO within a source; B5, put at depth `d` and at room
  `r` answers full with the parcel byte-equal and the outbox unchanged; B6,
  `beat-due`'s signature names no outbox, and its instants are `t0 + i·2^k`.
  Mutants: M1, the fixed arm answering none on empty (B1 red); M2, the ring
  cursor not advanced (B3 red); M3, put past depth accepted (B5 red); M4, the
  free arm answering idle (B2 red); M5, a source popped last-in first-out
  (B4 red).
- **Size:** about five files and 650 lines. `beat.chiral` about 220: three
  data, a two-list FIFO over `List`, the source map over `E27`, the ring, four
  defs and the index constants. The judge about 300 and its shell about 120,
  on `E341`'s estimate of 350 and 150 for a judge and its front end
  (`docs/arcs/parts/shrednet-SN1.md:281-287`). One phase line in
  `tools/test/run-tests.sh`, one `MAP.md` line. No `lib/typing/` change, no
  crossing.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/time]],
  [[bug-classes]], `E27`, `E32`, `E341`, `E342`, `shrednet/SN7`,
  `shrednet/SN8`, `shrednet/SN10`, `shrednet/SN19`, `shrednet/SN27`,
  `shrednet/SN30`, `shrednet/SN31`, `shrednet/SN42`, `sys-face/SF4`,
  `memory-discipline/M16`, `checker-core/CK35`.

Every `E#` named is minted: `E27`, `E32`, `E341`, `E342`, `E215`. Every roster
row named exists in its arc at the line cited.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **R7, the cover mix,** has no roster row (`.planning/REACH-MODEL.md:757`):
   what a cover source enqueues on a fixed link, from summary fetches
   (`:385-394`), and its satisfiability floor. Its natural home is beside
   `SN20` in the reach group.
2. **Priority classes in the pick** (decision 8), once `SN13` gives a kind of
   sending a class: a class order with a rate bound per class.
3. **The packer** that joins small messages into one parcel (`CL5`'s useful
   padding, `.planning/DISPATCH-QUEUE.md:599`), upstream of the outbox; no
   shrednet row holds it.
4. **`CL5`'s accepted wording** reads cover as opt-in, and decision 2 makes
   it canonical. The shape is the same either way; only the canonical
   profile's value differs. The agent-tier row wants a revisit note.
5. **The register** may want the network traffic-shape class as its own row
   (§The position).
