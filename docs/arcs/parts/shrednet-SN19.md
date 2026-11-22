---
row: shrednet/SN19
arc: shrednet
title: forwarding; whether a heard hop is forwarded, the bounded replay cache with expiry, and the refused forward discarded and counted per inbound link; the slot read, the re-pad and the put already held by `E358` and `E357`
kind: primitive
origin: new
req: 4
status: audited
updated: 2026-11-22
---

# shrednet/SN19: forwarding

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a node that hears a parcel whose first slot names a next link
  sends what is left on that link, at most once per distinct parcel within a
  bounded window, and a node's code learns from the parcel its next link and
  nothing else of the route. A refused forward is discarded and counted per
  inbound link, with nothing signalled upstream. Gate: a parcel crosses three
  local instances and each hop's log shows only its next link.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], "**Reach by identity,
  under rules.** A party is reached by its identity through hops and by no
  global name", observed across three local instances
  (`docs/arcs/shrednet-arc.md`, §2 requirement 4). It also carries
  [[bug-classes]]'s route-amplification row, "forwards one parcel per parcel"
  (`docs/definitions/bug-classes.md:664`).
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 against the SPECs and designs named below. No shrednet
module is built: `lib/protocol/shrednet/` does not exist, and `E354`, `E357`,
`E358` and `E381` read `design` in the ledger (`docs/elements/ledger.md:607`,
`:610`, `:611`, `:634`).

- **Bank:** [[banks/wire]]. Its §1 says almost none of the wire is built
  (`docs/banks/wire.md:96`). Forwarding is REACH-MODEL §7's dumb hop, two
  operations, *"open its own layer, and send what is left on the link that
  layer named"* (`.planning/REACH-MODEL.md:280-282`), and the hop's per-packet
  table: open, peel, re-pad, check replay, re-encrypt on the return leg
  (`:589-597`), holding *"a bounded replay cache"* (`:600`). The position bank
  is [[banks/attack-position]] Shard 11, a lookup keyed by input nobody
  trusted (`docs/banks/attack-position.md:311-324`), swept; its table is
  carried in §The position below.

### What forwarding already is, part by part

| part of the row | where it is held | rung | what it leaves to `SN19` |
|---|---|---|---|
| a hop reads its own slot | `E358`'s `parcel-audience`, the one reader of slot 0, answering `pa-hop` with a `HopView` of `next`, `key`, `check` and the onward (`docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:18-24`, face `:138-151`); `SN12` decision 1 (`docs/arcs/parts/shrednet-SN12.md:247`) | DESIGNED (specced) | nothing |
| in the clear today | `parcel-audience` answers `pa-unopened` on any nonzero key or check byte in slot 0 (`E358` SPEC `:62`, row V4), so an `insecure` slot is `next`, 32 zero bytes and 8 zero bytes at `E354`'s widths (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:198-203`) | DESIGNED | nothing; the key below follows from it |
| re-pad the header to constant length | `parcel-peel` shifts the header one slot and appends `E354`'s `parcel-slot-zero`, the re-pad slot a named argument for `SN31`'s derived pad (`E358` SPEC `:61`, mutant M2 at `:511`); `SN12` decision 5 (`shrednet-SN12.md:251`) | DESIGNED | nothing |
| the onward's encode | `enc-onward`, `OnwardParcel`'s one eliminator, at the link's pair then the onward's (`E358` SPEC `:217`, `:66`); `onward-make` re-makes the onward at a row (`:250`) | DESIGNED | nothing |
| send the remainder on the link the slot names | `E357`'s `hop-table-forward`: takes the inbound link's id and finds it live, finds the link `hop-view-next` names, tests the pair, re-makes by `onward-make`, puts it as `ob-onward` under the inbound link's source `(- 0 inbound)` (revisit SN-23, §10 `:908-1021`), answering `hop-table-forward-queued`, `-no-link`, `-pair` (counted in that link's `pair-refused`) or `-full`, each refusal with the view (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:199`, result sum `:192`; rows FW1 to FW4 `:349-365`) | DESIGNED (specced, audited 2026-11-22) | what to do with a refused view |
| a heard hop and where it came from | `Heard`'s hop arms carry `(link I64) (peer I64)` and the `HopView`, `peer` the bus view's id and 0 on a stream or tether (`E357` SPEC `:189`); `connection-hear` pops the oldest (`:198`) | DESIGNED | the dispatch of a heard entry |
| a bus hop that is not last | refused at `E381`'s read (`docs/arcs/parts/shrednet-SN18.md:374`, decision 7; catalog `docs/elements/catalog.md:812`); `SN7` constraint 2 offered the read's refusal or a forwarder's drop (`docs/arcs/parts/shrednet-SN7.md:410-415`) | DESIGNED | a crafted `slot-next` frame on a bus still reaches every member |
| the drop on `outbox-full` | `SN9` decision 6: *"`SN19`, forwarding, discards it, counting the drop per inbound link, and signals nothing upstream"* (`docs/arcs/parts/shrednet-SN9.md:309`) | DESIGNED (`E347`) | the counter and the discard |
| the hash | `fnv1a`, FNV-1a-64 over `Bytes` (`lib/protocol/apc.chiral:126-130`), lifted to `prelude/fnv1a` by `E385` Step 1 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:18`, `:127-154`) | IMPLEMENTED; the lift specced | nothing |
| a keyed lookup | `E27`'s ordered map: `m-lookup`, `m-insert-new`, `m-delete` over a comparator (`lib/prelude/map.chiral:19`, `:86`, `:113`, `:146`) | IMPLEMENTED | nothing |
| a FIFO in arrival order | `E347`'s two-list FIFO, `outbox-fifo-push`, `-pop`, `-count`, `-list`, generic in `A` (cited by `E357` SPEC `:93`) | DESIGNED | nothing |
| the beat a link sends at | `beat-canon-local` `k` 2 (4 ms), `beat-canon-tether` `k` 6 (64 ms), depth 16 (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`, `:160`); `heard-room` 256 per link plan (`E357` SPEC `:185`); a link's arm and plan read outside `E357` only through `hop-table-link`, which answers `hop-table-link-stream`, `-tether`, `-bus` with the plan or `hop-table-link-none`, the table handed back, and no module outside `E357`'s three names the constructor `hop-table` (census C3; `E357` SPEC `:198`, §11 `:1046-1069`, `:1094-1097`) | DESIGNED (specced, re-audited 2026-11-22) | the window and share sizes below read these |
| an asker's re-put | `E391`'s `asker-expire` puts the cursor's asks again once the cursor's ask is older than its bound, 1000 beats of the entry's link and never under 4000 ms (`docs/arcs/parts/shrednet-SN17.md:242`, decision 10; the bound's derivation `:576-611`, §12 `:883-1036`); `enc-ask` is a function of the digest and the offset alone (`:267`) and the connection keeps its route | DESIGNED (minted) | a re-put ask is byte-identical to its first put, so the cache window must let it through |

Every minted element defers the same residue here, in the same words:
*"whether to forward, the replay cache, a refused view (`shrednet/SN19`)"*
(`E357` SPEC `:55-56`, `:457`; `E358` SPEC `:36-37`, `:594-595`), and
`SN12` narrowed the row to *"whether to forward and the cache"*
(`shrednet-SN12.md:310-318`, its residue 3 at `:440`). `SN10` left the
replay class to this row (`docs/arcs/parts/shrednet-SN10.md:259`, `:386`),
and the slot-0 id's lookup (`:379`), which `E357`'s walk now answers as
`hop-table-forward-no-link`.

### The measurement that moves the row's key

The row says the cache is *"keyed by the slot's FNV-1a-64"*. In the
`insecure` form the slot carries no per-parcel byte: its key and check are
zero by `parcel-audience`'s test, so every parcel toward link `L` has slot 0
equal to `L ‖ 0^32 ‖ 0^8`. A cache keyed on the slot alone holds one entry per
next link and drops every second distinct parcel toward that link within the
window. In Sphinx the replay tag is a hash of the per-packet shared secret
(`SPHINXOAK09:763-765`, `:771`), which a fresh send renews; the slot here
gains per-packet material only when `SN31` opens it. The row's own clause
from `E358`'s SPEC adds a second fact: an open-built view can hold a key or
check of the wrong width (`E358` SPEC `:615-627`, residue 2), so a key read
from the view must pass `E354`'s widths first.

### Prior art

| system | what it does at a duplicate | pinned |
|---|---|---|
| Sphinx | a table of seen tags, the tag a hash of the per-packet secret; a seen tag discards the message, a new one is stored once the MAC passes; *"this table can be flushed whenever the node rotates its private key"* | `SPHINXOAK09:763-765`, `:771` |
| HORNET | replay held by session expiry carried in each hop's state (`EXP`), *"Replay of packets whose sessions are not yet expired is possible"*, and end hosts recognise replays by counters in the payload | `HORNET:543`, `HORNET:2806-2812` |
| Kerberos V5 | *"the server MUST utilize a replay cache"*, bounded by a clock-skew window; a server that lost it *"MUST reject all requests until the clock"* window passes | FD-115 (`records/findings.md:4044`), `RFC4120:1708`, `:1723` |
| this tree's flood rule | *"a budget per peer carried in the session's type, and admission refused past it"* | `docs/definitions/bug-classes.md:508` |

Owed research, unpinned: how Katzenpost and Nym size their replay filters
(an exact set against a Bloom filter, flushed per key epoch), which bears on
the false-positive line in §4. No pinned system forwards in a keyless mode,
so none faces the slot collapse above.

## 3. The delta

The slot read, the re-pad, the onward's encode and the put on the next link
are held, in `E358` and `E357`. Five things are not:

1. **The decision.** No def takes a heard entry and decides: a destination
   goes to `E391`, a hop is forwarded or dropped. `E357`'s step only queues
   `Heard`, and until this row builds *"a caller drops it or forwards it
   unchecked"* (`shrednet-SN7.md:417-418`).
2. **The replay cache.** Its key (the slot alone collapses, as measured), its
   window, its bound, and what happens at the bound.
3. **A refused forward.** `hop-table-forward` hands the view back on
   `no-link`, `pair` and `full`; nothing discards it or counts it per inbound
   link as `SN9` decision 6 requires.
4. **A crafted bus hop.** `E381` refuses the route at the read, and a frame
   built by hand still makes every bus member forward.
5. **The gate.** Three instances, each hop's log naming only its next link.
   The programs link over `E379`'s `stream-link-listen`, `stream-link-accept`
   and `stream-link-connect` (`docs/elements/catalog.md:810`), specced and
   unbuilt, above `E29`, built (`docs/elements/ledger.md:193`).

**Verdict:** a real delta, smaller than the row. The re-pad needs nothing
new. One element.

## 4. The shapes

Two forks: what the cache keys on, and what it does when full.

### Shape A: the row as written
- **Form:** key FNV-1a-64 of slot 0 (`next`, `key`, `check`); one global
  cache; past its bound, evict the oldest entry.
- **Costs:** one hash over 42 bytes.
- **Forbids:** forwarding two distinct parcels toward one link inside a
  window in the `insecure` form (§2's measurement), which breaks the gate's
  own route. Eviction lets one neighbour's flood evict every other link's
  entries and reopen their replays. Refused.

### Shape B: the key from the view, a share per inbound link, refused past it
- **Form:** key FNV-1a-64 over `next` (2 B), `hop-view-key` and
  `hop-view-check` each tested at `E354`'s width first, then `enc-onward` of
  the onward at its own pair. Those bytes determine the received parcel
  exactly: slot 0 plus the peeled rest, the pad slot a constant. The cache
  lives in a new module beside the hop table, threaded with it. Each inbound
  link has a share; a hop arriving on a link whose share is full of unexpired
  entries is dropped and counted.
- **Costs:** one extra `enc-onward` per forwarded hop (at most 2404 B) and
  one FNV pass over it. No change to any minted element.
- **Forbids:** one neighbour filling another's share. A legitimate
  byte-identical re-send inside the window, which the window's size answers
  (§5 decision 3). Bloom-filter false positives, since the map is exact; the
  remaining false drop is a 64-bit hash collision, chance or aimed (§5
  decision 12). Named limit: the key carries no origin, so two parcels from
  different senders that are byte-identical from this hop on are one parcel
  here, and the second inside `W` is dropped.

### Shape C: the key from the received bytes, carried in `Heard`
- **Form:** `hop-table-step` hashes each decoded hop frame as received and
  `Heard`'s hop arms gain the hash; the forwarder reads it.
- **Costs:** a revisit of `E357` (its SPEC audited 2026-11-22), `fnv1a` in
  `hop-table.chiral`, and a hash on every hop frame whether forwarded or not.
- **Forbids:** nothing B allows. It does not close the open-constructor gap,
  since `Heard` is as open as `HopView` until `enforcement/N54`.

On the second fork, evict-oldest-of-the-same-link was weighed beside
refuse. It keeps honest bursts flowing, and lets a neighbour flood its own
share and then replay at once the parcels it delivered. Refuse is the tree's
written rule for a flood (`bug-classes.md:508`), and Kerberos fails closed
too (`RFC4120:1723`).

## 5. The call

- **Chosen:** Shape B. It keys on what identifies the parcel, through the
  four accessors `E358` decision 17 exports, with `E354`'s widths enforced on
  the key. It changes no minted element. It answers the flood by the tree's
  own rule.

### The face

In `lib/protocol/shrednet/forwarding.chiral`, `(cat A)`, `CryptoForm` first
per `E341`, importing `protocol/shrednet/hop-table`, `protocol/shrednet/parcel`,
`prelude/fnv1a` and `prelude/map`. It names no crossing: the caller passes
`now`, read where `E357`'s wake already reads the monotonic clock.

```
(data ReplayCache ((l CryptoForm))
  (replay-cache (seen (Map I64 I64))              ; key to arrival, E27
                (order (Pair (List (Pair I64 (Pair I64 I64))) (List …)))  ; (arrival, (key, link)), E347's FIFO
                (held (Map I64 I64))              ; inbound link to unexpired entries, a closed link's gone at its next insert of an absent link (decision 8)
                (dropped (Map I64 ForwardingDrops))))  ; inbound link to its counts, a closed link's folded under 0 (decision 8)

(data ForwardingDrops ()
  (forwarding-drops (replayed I64) (share I64) (bus I64) (width I64)
                    (encode I64) (no-link I64) (pair I64) (full I64)))

(data ForwardingR ((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))
  (forwarding-sent (next I64) (cache …) (1 t (HopTable l p B r v k g)))   ; E357 decision 31
  (forwarding-dropped (next I64) (cache …) (1 t …))
  (forwarding-mine (entry (Heard l p)) (cache …) (1 t …)))

forwarding-heard : now, a (Heard l p), the cache, the table -> ForwardingR
```

`forwarding-heard` cases the entry. A destination arm answers
`forwarding-mine` untouched, for `E391`. A hop arm runs, in order: drop if `hop-table-link` of its
arm's `link` answers none (`no-link`) or a bus; drop if `key` or `check` is not `E354`'s width; encode the
onward at its own pair, drop on a refusal; compute the key; sweep entries
older than `now - W` from the FIFO's head, decrementing `held`; drop if the
key is in `seen`; drop if the inbound link's `held` equals its share; call
`hop-table-forward` with the arm's `link` as `inbound` and, on `queued`, record the key and answer
`forwarding-sent`. Each drop increments one field of that inbound link's
`ForwardingDrops` (an insert for a link not yet held first clearing closed links, decision 8) and answers `forwarding-dropped` with `next`, so the
caller's log can print the next link and nothing else. Names are SN41's to
check (`E342`); a re-grep at `9cfe2db8` finds `ReplayCache`,
`replay-cache`, `forwarding` and `ForwardingR` unused in any `.chiral`,
`.prog` or `.port`.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | what the key hashes | RESOLVED: `next` as 2 B little-endian, `key` and `check` each tested equal to `parcel-width` of `pf-key` and `pf-check` before hashing, then `enc-onward n h n h` of `hop-view-onward`; FNV-1a-64 chained across the pieces by `fnv1a-go`'s accumulator, so no concatenation is built | §2's measurement (the slot alone collapses); the row's `E358` clause (*"keys on the decoded slot's widths as `E354` checks them"*); `E358` SPEC `:615-627`; `enc-onward` re-checks every onward field (`:622-623`) |
| 2 | the hash | RESOLVED: FNV-1a-64 from `prelude/fnv1a`, as the row names; the cache stores the 64-bit key alone, as Sphinx stores a tag | the row; `SPHINXOAK09:771`; `E385` Step 1 |
| 3 | the window `W` | RESOLVED: a def, `W` = 2000 ms, half `asker-bound`, 4000 ms, the floor of `E391`'s ask bound of 1000 beats of the entry's link. A re-put ask arrives at a hop at least that bound, so at least 4000 ms, after its first put, less the difference in upstream queueing; the room for that difference is the bound less `W`, 2000 ms on a local entry link and 62,000 ms on a tether one. At the canonical beats one source alone on a link waits at most 16 beats (64 ms local, 1024 ms tether), so every all-local route of `h - 1` = 7 steps and a route with one tether step keep that difference under 2000 ms and pass the re-put. A judge row holds `2W` at or below the ask bound's floor, so the two defs cannot drift | `shrednet-SN17.md:242`, `:602-605`, §12 `:897-905`, `:976-992`; `E347` SPEC `:67`, `:160`. Named limit: past that room (on a local entry link, two or more tether steps, or a round robin shared by many sources) a re-put inside `W` of its forwarded original is dropped; that matters only when the original was itself lost downstream; when the original is still queued, `E391`'s slow-link regime (`:608-611`), at 63 sources or more on the entry's link (§12 `:953-958`), the dropped re-put loses nothing |
| 4 | the share per inbound link | RESOLVED: `floor(W / 2^k) + 1 + heard-room`, `k` the inbound link's beat and `heard-room` its plan's (256), the plan `hop-table-link` answers for the hop arm's `link`; `beat-free` takes `beat-canon-local`'s `k`. At the canonical plans 757 entries on a stream link and 288 on a tether; a bus link's share is never filled, since decision 7 drops every hop heard on a bus | a neighbour at its beat sends at most `floor(W / 2^k) + 1` parcels inside a closed window of `W`, the sweep keeping an entry exactly `W` old (500 + 1 at `k` 2, 31 + 1 at `k` 6), and the heard room covers frames read late after a stall; `E357` SPEC `:185`. The backlog after a stall is measured by probe P4 |
| 5 | a full share | RESOLVED: drop the new hop and count it in `share`; never evict | `bug-classes.md:508`; `RFC4120:1723` fails closed; §4's weighing |
| 6 | when the key is recorded | RESOLVED: on `hop-table-forward-queued` alone, so the cache means "forwarded within `W`" and a parcel dropped as `full` does not block its honest re-send | Sphinx stores the tag once the message is accepted (`SPHINXOAK09:771`) |
| 7 | a `slot-next` frame heard on a bus | RESOLVED: dropped and counted in `bus`. No route `E381` reads names a bus hop that is not last, so the drop removes nothing from any honest route, and it stops a crafted frame making every member forward | `SN7` constraint 2 (`shrednet-SN7.md:410-415`); `SN18` decision 7 (`shrednet-SN18.md:374`); `bug-classes.md:664`; CWE 406 (`CVCWECSV:351`). The bus test reads the arm `hop-table-link` answers for the hop arm's `link` (`E357` SPEC `:198`), so `peer` is unread. ⚑ *Said until 2026-11-22: whether `peer` nonzero marks a bus or the forwarder walks to the inbound link's arm is probe P5's (§8)* |
| 8 | a refused forward | RESOLVED: `no-link`, `pair` and `full` each discard the view and count it per inbound link; nothing is signalled upstream and nothing retries. `pair` stays counted on the outbound link by `E357` too. Neither `held` nor `dropped` keeps a closed link past its next insert for a link it does not hold: that insert first takes out every entry whose link `hop-table-link` answers none, `held`'s removed and `dropped`'s folded field by field into the counts at key 0. Key 0 is no link's id, both ranges starting at 1 or above, and the prune passes over it, though `hop-table-link` answers none for 0. A swept FIFO entry whose link `held` no longer holds changes nothing. A closed id is never issued again in either range (`SN18` decision 11), so no fold takes a live link's count and no swept entry a newer link's, and each map holds at most the links live at its last such insert, the newest key and, in `dropped`, key 0. ⚑ *Said until 2026-11-22: nothing; `dropped` kept one entry per link that ever dropped, bounded by the 65534 ids alone, and SN-32's local range from 65535 unbounds it* | `SN9` decision 6 (`shrednet-SN9.md:309`); `SN18`'s `peers-heard` drops its absent links' entries before an insert (`shrednet-SN18.md:351-356`), and SN-32 (`:1029-1037`, residue 4); a count folded, not deleted, so no drop goes uncounted |
| 9 | a destination entry | RESOLVED: answered back as `forwarding-mine`, so one dispatch point serves both; its reading is `E391`'s | `SN12` decision 2 (`shrednet-SN12.md:248`); `E391` (`docs/elements/catalog.md:822`) |
| 10 | the clock | RESOLVED: `now` is an argument; the module names no crossing and joins no protocol's port set | `E357`'s split, `hop-table.chiral` naming no crossing by census (`docs/elements/ledger.md:610`); `SN13` (`docs/arcs/shrednet-arc.md`, the `SN13` row) |
| 11 | a replay after `W` | DEFERRED(`shrednet/SN31`): accepted in the `insecure` form, as HORNET accepts one inside its session (`HORNET:2808-2809`). `SN31` inherits the obligation that a replay older than `W` fails at the hop, met either by an expiry carried in the authenticated slot and tested against `now` (HORNET's `EXP` in each hop's state, `HORNET:543`) or by a per-hop key rotated within `W` so an older replay fails to open (Sphinx's flush on rotation, `SPHINXOAK09:764-765`); which one is `SN31`'s call | obligation handed to `SN31` in §6's residue |
| 12 | a collision aimed at a victim's parcel | DEFERRED(`shrednet/SN31`), a named limit in the `insecure` form. A party adjacent to the hop that knows a victim's hashed bytes before the victim arrives sends a different parcel with the same FNV-1a-64; it is forwarded and recorded, and the victim inside `W` is dropped as replayed. FNV-1a-64 resists none of this: each step, a byte xored in and then a multiply by an odd prime mod 2^64 (FD-238, `records/findings.md:6762`), is a bijection of the 64-bit state, so the state runs backward from any target, and a meet in the middle over two 4-byte spans of the payload a sender chooses reaches a chosen value in about 2^33 steps and 2^32 stored states (derived, not measured; probe P7). In the `insecure` form the victim's bytes are known ahead to anyone reading a link it crossed upstream, and to anyone who saw an ask once, a re-put being byte-identical (§2), so one colliding parcel re-sent each `W` keeps a re-put out. Since `E357`'s revisit SN-23 each inbound link forwards under its own source, so filling the outbound queue suppresses only the filler's own forwards (§The position), and any hop on the route drops outright, so the collision adds a targeted drop and no reach the form lacks. Under `SN31` the hashed `key` and `check` are what the hop reads after opening its layer, which no third party computes, so no target can be aimed at without the hop's key | Shard 11's last row (`attack-position.md:322`) gives a keyed seat to the compiler's map; `records/author-calls.md:791` asks which keyed function fills that seat (`E340`) and does not cover this cache |
| 13 | a view or `Heard` built by an open constructor | DEFERRED(`enforcement/N54`): decision 1's width test holds the key's widths until then; a forged view naming a link the parcel did not is `SN12` decision 10's limit | `shrednet-SN12.md:256`; `E358` SPEC `:615-627` |
| 14 | the three-instance gate | RESOLVED as a build dependency: the gate's ring row runs three compiled programs started independently, linked over `E379`'s `stream-link-listen`, `stream-link-accept` and `stream-link-connect` (`docs/elements/catalog.md:810`), which stand on `E29`, built; the element reads `built` only when that row passes. `SN5` is not a prerequisite: its phase is the two-program case with a pool passed by fd (`docs/arcs/shrednet-arc.md:173`), and a ring of streams uses neither the pool nor `E199`, so the front end spawns its three programs itself. Its other rows run in one judge over socketpairs, as `E357`'s FW rows do | `records/author-calls.md:81` ruled `E29` and `E199` onto the build list, both built (`docs/elements/ledger.md:193`, `:218`); working-discipline's build rule |

No NEEDS-AUTHOR.

## The position

The forwarder looks up a key derived from a neighbour's bytes in a bounded
table, and sends on a link a neighbour's bytes name. That is Shard 11, swept
(`docs/banks/attack-position.md:311-324`), with the two classes of its
first continuation (`:481-488`, an answer's presence and amplification), two
from bug-classes rows the shard lacks, and the two its continuation for this
row adds (the bank's third "Shard 11, continued", `:503-510`). The second
continuation (`:490-501`) covers a filter a party publishes; the forwarder
publishes nothing. Every class the sweep reaches is answered.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a key set chosen to collide, degrading the lookup | 407 (`:352`) | no cache exists | construction: `E27`'s map is a balanced tree, `O(log k)` for any key set (Shard 11 row 1) |
| keys sharing long hash prefixes; an order drawn from hash order | 407 (`:352`); none | no cache exists | construction: `E27`'s map is a balanced tree, not a trie, so its depth is `O(log k)` whatever the prefixes; the module exports no walk of `seen`, and the FIFO's order is arrival (Shard 11 rows 2 and 4) |
| memory consumed by inserts | 400 (`:345`), 770 (`:622`) | no cache exists | construction: at most one entry per forwarded hop, a share per inbound link, every entry gone after `W`; the share's refusal is decision 5; `held` and `dropped`, keyed by inbound link, hold at most the links live at their last insert for a link they lacked, that link and key 0, a closed link's counts folded under key 0 (decision 8), so a stranger cycling accepts on local ids adds no entry that stays |
| one source's inserts filling a table every source shares | 770 (`:622`) | absent | construction: the share is per inbound link, so a flood fills its own share and loses its own hops (`bug-classes.md:508`) |
| one inbound link's forwards filling the outbound queue every inbound link shares, so a neighbour starves other links' forwards toward a slower link | 770 (`:622`), 400 (`:345`) | `E357`'s SPEC puts each onward under its inbound link's source `(- 0 inbound)` (`E357` SPEC `:199`, revisit SN-23 at `:908-1021`), `SN9` decision 6's source per inbound link (`shrednet-SN9.md:309`) | construction: a neighbour on a 4 ms stream forwarding toward a 64 ms tether fills its own source at depth 16, its own forwards past it answering `full`, dropped and counted here (decision 8), and the round robin serves every other inbound link's source (`SN9` decision 7, `:310`); `E357`'s FW6 (`:963-968`), probe P8, residue 4. ⚑ *Said until 2026-11-22: a limit, every onward under source 0, so that neighbour starved every other inbound link's forward toward the tether* |
| a replayed parcel accepted | 294 (`:254`) | `SN10`'s named limit, *"until `SN19`'s replay cache"* (`shrednet-SN10.md:386`) | gate: inside `W`, rows F2 and F3; limit after `W`, decision 11 |
| a collision aimed at a victim's parcel, so its own copy is dropped as a replay | 328 (`:286`), 407 (`:352`) | no cache exists | limit in the `insecure` form, decision 12: FNV-1a-64 is reversible step by step (FD-238), the victim's bytes are readable upstream and a re-put is byte-identical; closed under `SN31`, whose hashed fields no third party computes; probe P7 |
| the forward or the drop telling whoever watches the outbound link whether a parcel crossed within `W` | 204 (`:178`), 203 (`:177`) | absent | limit: only a party holding the parcel's bytes can ask, by sending them, and it learns only that the same bytes crossed this hop inside `W`; in the `insecure` form the link already shows it; under `SN31` the bytes it replays are its own capture |
| lookup time revealing presence | 208 (`:182`) | no cache exists | limit: the map is not constant time and the keys are hashes of bytes the wire carried in the clear; under `SN31` the timing reveals whether a parcel repeats, which a replaying party already knows |
| a node sending more than it heard (amplification, a bus fan-out) | 406 (`:351`) | `E381` refuses the route at the read; a crafted bus frame is unrefused | construction: one heard hop yields at most one `hop-table-forward` call, and a bus `slot-next` is dropped (decision 7); `bug-classes.md:664` |
| an index read from the input | 129 (`:112`) | `E357`'s walk answers an absent id as `no-link` | type and construction: `next` refined 1 to 65534 (`E358` SPEC `:151`), the lookup a walk with a refusal arm; `SN10`'s CWE 1285 row (`shrednet-SN10.md:379`) |
| a hop's code reading what its audience may not | 200 (`:174`) | `E358`'s C1 and L1 | census: `forwarding.chiral` calls `hop-view-next`, `hop-view-key`, `hop-view-check`, `hop-view-onward` and `enc-onward` alone, never `dec-parcel`, `parcel-audience` or a `Parcel` case, and of the table's module `hop-table-link` and `hop-table-forward`, never the constructor `hop-table` (`E357`'s C3); the key's hash reads the onward's bytes without decoding them, decision 17's accepted limit (`shrednet-SN12.md:263`) |

Replay is [[bug-classes]] `:496`, the flood and the outbound queue `:508`,
amplification `:664`. A collision aimed to make a seen-table drop a victim is
absent from it (residue 6). The two classes this row adds sit in the bank's
third "Shard 11, continued" (`:503-510`).

## 6. The mint packet

- **Elements:** one. The decision, the cache and the refused forward
  constrain each other (the record point waits on the forward's answer, the
  share on the inbound link the decision reads), so one element covers all
  three.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/shrednet-arc.md`, the arc header).
- **Catalog row:**
  `| E<NN> | **Forwarding: a heard hop sent on at most once within a window, every refusal discarded and counted per inbound link, and a hop's code naming its next link alone.** lib/protocol/shrednet/forwarding.chiral, CryptoForm first per E341, naming no crossing: ReplayCache (an E27 map from key to arrival, E347's FIFO in arrival order, unexpired entries and drop counts per inbound link), ForwardingDrops, ForwardingR (forwarding-sent, forwarding-dropped, forwarding-mine) and forwarding-heard over a Heard, now, the cache and the table: a destination answered back for E391; a hop dropped when heard on a bus, when its key or check is not E354's width, or when its onward does not encode; the key FNV-1a-64 over next, key, check and enc-onward of the onward at its own pair; entries older than W = 2000 ms swept; a seen key dropped as replayed; a full share (floor(W / 2^k) + 1 + heard-room per inbound link) dropped, never evicting; then E357's hop-table-forward, the key recorded on queued alone; no-link, pair and full discarded and counted, nothing signalled upstream | primitive | REACH-MODEL §7's dumb hop (.planning/REACH-MODEL.md:280-282, :589-600); Sphinx's seen-tag table (SPHINXOAK09:763-771); HORNET's session expiry (HORNET:2806-2812); Kerberos's replay cache, failing closed (FD-115, RFC4120:1708, :1723) | OURS | shrednet/SN19: the slot read, re-pad and onward are E358's and the put E357's; what is left is whether to forward, the cache whose key the insecure slot alone cannot be, and SN9 decision 6's counted drop | SH |`
- **Ledger row:**
  `| E<NN> | hop-table | design | forwarding: ReplayCache, ForwardingDrops, ForwardingR, forwarding-heard in lib/protocol/shrednet/forwarding.chiral; a native judge prog/gate-forwarding.chiral and front end tools/test/forwarding.sh: F1 a hop forwarded once and its key recorded, F2 the same parcel inside W dropped as replayed and passed after W, F3 two parcels toward one link differing in payload both forwarded, F4 a bus slot-next dropped, F5 a full share dropped and freed by expiry, F6 no-link, pair and full discarded and counted per inbound link with nothing recorded, F7 an open-built view of the wrong key width dropped until enforcement/N54, F8 a destination answered back, W1 2W at or below E391's ask bound, C1 the census of the module's calls, R1 the ring: three programs A to B to C to A over E379's stream links, B's and C's logs naming only their next link and A delivering the payload; run mutants | shrednet/SN19, E354, E357, E358, E347, E385, E391, E381, E27, E341, E342, E379, E29, shrednet/SN31, enforcement/N54 | SH |`
- **Size:** about 750 lines over five files: the module near 220 lines, the
  judge near 350, the ring's three-role program near 120, the front end near
  60, one `run_phase` line. Estimated by analogy to `E357`'s and `E358`'s
  SPEC plans (`E358` SPEC `:443`, *"L, about 350 lines"* for its judge); no
  shrednet module exists to measure.
- **Build order:** after `E385` (`prelude/fnv1a`), `E354`, `E358`, `E347`,
  `E356`, `E357`; row W1 after `E391`, whose `asker-bound` it reads; the ring
  row after `E379`'s stream links (`E29` beneath them is built).
- **Related:** [[arcs/shrednet-arc]], [[arcs/parts/shrednet-SN12]],
  [[arcs/parts/shrednet-SN7]], [[arcs/parts/shrednet-SN9]],
  [[arcs/parts/shrednet-SN18]], [[arcs/parts/shrednet-SN17]],
  [[banks/wire]], [[banks/attack-position]], [[bug-classes]].

### Probes the SPEC owes

Probes are on hold on this VM, so none was run; each is named for the SPEC.

- **P1** the collapse: two `parcel-make` parcels toward one link with
  different payloads, their slot 0 encoded equal (Shape A's refusal, measured).
- **P2** the module loads over the face: `forwarding-heard` generic in
  `(w n) (w h)` and `B r v k g`, `hop-table-forward` threaded on every arm,
  `enc-onward n h n h` refused at a wrong width.
- **P3** chained `fnv1a-go` across the four pieces equals `fnv1a` of their
  concatenation.
- **P4** the backlog: frames a hop reads inside `W` after stalling over a
  socketpair, against the share of decision 4 (`E356`'s probe P5 saw 49
  frames of 2400 B fill a kernel buffer).
- **P5** closed: the bus test reads the arm `hop-table-link` answers
  (decision 7), so `peer` is unread and nothing is probed.
- **P6** the ring over `E379`'s stream links, once built.
- **P7** the aimed collision: a parcel whose key equals a forwarded one's,
  built by the meet in the middle of decision 12, dropped as `replayed`.
  Slice-measure its cost first: 2^32 stored states is about 32 GiB at 8 B
  each, past the fixed cap, so the SPEC either finds a cheaper reversal
  through FNV's low bits (the low `j` bits of the state depend only on the
  low `j` bits before it) or records the class as derived only.
- **P8** the outbound queue: one inbound stream link forwarding toward a
  tether at its own beat fills its own source, and a second inbound link's
  forward toward that tether is queued: `E357`'s FW6 (`E357` SPEC `:963-968`).

### Residue for the orchestrating session

1. **The roster row's wording** (`docs/arcs/shrednet-arc.md:187`) reads
   *"keyed by the slot's FNV-1a-64"* and *"re-pads the header"*. Under this
   design the key is the slot and the onward, and the re-pad is `E358`'s. A
   re-spelling is clerical.
2. **`shrednet/SN31`** inherits two obligations: a replay older than `W`
   fails at the hop, by an expiry in the authenticated slot or a per-hop key
   rotated within `W` (decision 11); and the cache's hashed fields stay ones
   only the hop reads after opening its layer, so no third party aims a
   collision (decision 12).
3. **Owed research:** Katzenpost's and Nym's replay filters (§2 Prior art),
   and published FNV-1a-64 second-preimage costs, which would replace
   decision 12's derived figure.
4. **A revisit of `E357` against `SN9` decision 6.** Landed as `E357`'s
   revisit SN-23 (`E357` SPEC §10, `:908-1021`): `hop-table-forward` takes
   the inbound link's id and puts each onward under that link's source
   (`:199`), so one neighbour fills only its own (§The position). This face
   passes the hop arm's `link` as `inbound` and is otherwise unchanged; P8 is
   `E357`'s FW6.
5. **The arc's edges table** (`docs/arcs/shrednet-arc.md:133`) still reads the
   fd-passing ownership call as open; `records/author-calls.md:81` is ruled
   and `E29` and `E199` are built. Clerical.
6. **[[bug-classes]]** lacks a row for a collision aimed to make a
   seen-table drop a victim (CWE 328); the bank's continuation for this row
   carries it. Doc tier.

## 7. Design audit, 2026-11-22

**PASS** after seventeen FIXes, sixteen here and one in
[[banks/attack-position]]. No author-tier FLAG. Not minted, by the dispatch;
the session runs `pack.py shrednet/SN19 --mint`. Read at `4f51834a` against
the pack bundle for `shrednet/SN19`. No probe was run: every claim checked
is a citation, a definition or arithmetic, and the probes owed are P1 to P8.

- **Citation truth.** Every CWE line resolves in `CVCWECSV`; the Sphinx,
  HORNET and RFC 4120 lines read as quoted. FIX: a re-put being
  byte-identical had no citation; it is `enc-ask`'s face, digest and offset
  alone (`shrednet-SN17.md:267`). FIX: `E385`'s module text runs to `:154`.
  FIX: decision 3 read `E391`'s `:603-608` as the lost-original regime; it is
  the slow-link regime, where the original is still queued and the dropped
  re-put loses nothing. FIX: decision 9's two cites, and CWE 200's line.
  FIX: decision 12 named `records/author-calls.md:791` as this cache's keyed
  seat; that call is the compiler map's (`E340`) and does not cover it.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, the
  slot read, re-pad, onward encode and put are `E358`'s and `E357`'s and §3
  claims none of them, and no face name occurs in any `.chiral`, `.prog` or
  `.port` (re-grepped at `4f51834a`).
- **Shape honesty.** Three shapes, distinct, Shape A's refusal resting on
  `E358`'s zero test (SPEC `:62`). The key over `next`, `key`, `check` and
  `enc-onward n h n h` determines the received parcel, every piece at a fixed
  width at its pair, so the chained hash has no boundary ambiguity. FIX: the
  key carries no origin, so two senders' parcels identical from this hop on
  are one parcel; named in Shape B. FIX: decision 11 handed `SN31` one
  mechanism, rotation within `W`; it now hands the obligation, with HORNET's
  expiry in the slot (`HORNET:543`) beside Sphinx's flush.
- **Decision discipline.** FIX: decision 4's formula, `ceil(W / 2^k)`, gives
  756 at `k` 2, not the 757 stated; the figures are `floor(W / 2^k) + 1`, a
  closed window, which the sweep needs since it keeps an entry exactly `W`
  old. A bus's share is never filled, every bus hop being dropped first. The
  2000 ms window holds against `E391`'s 4000 ms bound: an all-local route of
  seven steps queues under 448 ms and one tether step under 1408 ms, both
  under `4000 - W`. FIX: decision 14 made the ring wait on `SN5`'s means,
  `E29` and `E199`; both are built (`docs/elements/ledger.md:193`, `:218`),
  the streams that link three programs are `E379`'s (catalog `:810`,
  specced), and `SN5`, open and undesigned, is not a prerequisite, its phase
  being the two-program case with a pool. The ring row now waits on `E379`.
- **Mint packet.** Band UNASSIGNED, as the arc holds none. Catalog row seven
  columns and ledger row six, as `E391`'s. FIX: the share's formula, the
  ring's dependencies (`E379`, `E29`; `SN5` and `E199` dropped) and the build
  order follow the fixes above.
- **Position sweep.** Shard 11 carried class by class. FIX: the preamble's
  "two classes from its continuation" named neither; they are presence and
  amplification, and presence (204) had no row; it has one. FIX: Shard 11's
  rows 2 and 4, prefixes and hash order, had no row; answered by `E27`'s tree
  and the module exporting no walk. FIX: the outbound queue: `SN9` decision 6
  gives each inbound link forwarding its own source, and `E357`'s SPEC puts
  every onward under source 0, so one neighbour starves the rest toward a
  slower link; a named limit here, residue 4 a revisit of `E357`, probe P8.
  FIX: the aimed collision. FD-238 pins FNV-1a-64's definition and says
  nothing of collisions; from that definition each step is a bijection of the
  state, so a target is reachable by a meet in the middle over sender-chosen
  payload bytes. The class is real: in the `insecure` form the victim's
  bytes are readable upstream, and a re-put ask is predictable from its first
  put, so one colliding parcel re-sent each `W` keeps a re-put out. It adds a
  targeted drop and no reach the form lacks, and `SN31` closes it by hashing
  what only the hop reads; CWE 328 added, probe P7, cost to slice first. Both
  classes are in the bank's new "Shard 11, continued".
- **Prior art.** Sphinx, HORNET and Kerberos are pinned and read. Owed,
  non-blocking: Katzenpost's and Nym's replay filters, and a published
  FNV-1a-64 second-preimage cost (residue 3).
- **Tier.** The design and its catalog row cite `.planning/REACH-MODEL.md`,
  as the roster row and every audited `SN` design do. A tier note for the
  arc, which this row inherits.

Next step: `pack.py shrednet/SN19 --mint` by the session, then
`design-to-spec`.

## 8. Revisit SN-29, 2026-11-22: the inbound link read through `hop-table-link`

The trigger is `E357`'s revisit SN-27 and its re-audit
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md` §11
`:1023-1153`, §12 `:1155-1234`; `docs/arcs/parts/shrednet-SN7.md`, the ⚑
section SN-27 at `:936-999`). `E357` exports `hop-table-link`, a link's arm
with its plan or none, the table handed back, lets no module outside its
three name the constructor `hop-table` (census C3), and types `HopTable` at
`l p B r v k g`. Verdict **AMEND**: the shapes, the call, decisions 1 to 6
and 8 to 14, the position and the mint packet hold.

⚑ Decision 7 left to probe P5 whether `Heard`'s `peer` marks a bus or the
forwarder walks to the inbound link's arm, and decision 4 read the inbound
link's beat and heard room without saying how. Both now read the arm and
plan `hop-table-link` answers for the hop arm's `link`; `peer` is unread and
P5 is closed. An inbound id the query answers none for is a `no-link` drop,
counted per inbound link as decision 8's are. ⚑ The face typed the table
`(HopTable l p B)` in `ForwardingR`; it is `(HopTable l p B r v k g)`,
`E357`'s decision 31, the module generic in the four and instantiating none.

**What moved**, each in place, 421 lines numbering 421: the status `:8`, now
`draft` for a re-audit; §2's beat row `:65`; the face `:199-200` and its
prose `:208-209`; decisions 4 and 7 (`:228`, `:231`); the position's census
row `:266`; P5 `:312-313`. The catalog and ledger rows
(`docs/elements/catalog.md:828`, `docs/elements/ledger.md:650`) name neither
the walk nor the table's parameters and stand. The SPEC's revisit of the same
id carries the rest: its walk replaced, the build-after-`E381` order retired,
C1 and mutant M23.

**`SN17`'s bound.** `SN17`'s revisit SN-28, in the working tree and not yet
audited, counts the ask bound in 1000 beats of the entry's link, never under
4000 ms (`docs/arcs/parts/shrednet-SN17.md:242`, §12). The floor keeps
`asker-bound` 4000, so decision 3's `W` = 2000 ms and its judge row hold.
Decision 3's cites into `SN17` §8 (`:600-605`, `:603-608`) now land on that
revisit's `16s + 2` model, and the slow-link regime it names sits at
`:608-611` and arises only at 63 sources or more on the entry's link. Residue
for this design's next revisit once SN-28 is audited; unedited here.

Residue: a design-level `pipeline-audit` of this section with the SPEC's
re-audit; the `SN17` cites above. Prior art: `E358`'s views read through their
module's queries (`docs/arcs/parts/shrednet-SN12.md:263`); Parnas's
information hiding owed, unpinned. Nothing under `lib/` or `prog/` changed.

## 9. Design re-audit of §8, 2026-11-22

**PASS** after twelve FIXes, all in this design. No author-tier FLAG. `E397`
is already minted, so nothing mints; the status moves to `audited`. Read at
`489f2c3b` against the pack bundle for `shrednet/SN19`, after `SN17` §12
passed its own re-audit (`shrednet-SN17.md` §13). Text-level: builds are on
hold. Lines 1 to 464 still number 464, each FIX an in-line edit.

- **The link read.** `hop-table-link` answers `hop-table-link-stream`,
  `-tether` or `-bus` with the link's plan, or `hop-table-link-none`, the
  table handed back (`E357` SPEC `:198`, `:1046-1056`); census C3 keeps the
  constructor `hop-table` in `E357`'s three modules (`:1066-1069`,
  `:1094-1097`). Decisions 4 and 7, the face prose and the census row read
  through it, and the module names no `hop-table`, which `E397`'s C1 and M23
  hold. Decision 4's share recomputes: 500 + 1 + 256 = 757 at `k` 2, 31 + 1 +
  256 = 288 at `k` 6. FIX: P2 still read the module generic in `B` alone; it
  is generic in `B r v k g`, as the face and `E397`'s P2 have it.
- **The table's parameters.** `HopTable` is `l p B r v k g` (`E357` SPEC
  `:191`), and `ForwardingR` carries all seven.
- **The `E381` order.** The build order names no `E381`: `E381`'s fields join
  behind the query in `E357`'s three modules (`E357` SPEC `:1140-1143`). FIX:
  the build order omitted `E391`, whose `asker-bound` row W1 reads, as
  `E397`'s row K found (`E397` SPEC `:77`); W1 now builds after `E391`.
- **`SN17`'s bound.** `SN17` §12 passed, so decision 3's residue from §8 is
  taken here. FIX: decision 3 read `W` as half a 4000 ms ask bound; it is
  half `asker-bound`, the floor of a bound of 1000 beats of the entry's link,
  the room for upstream skew the bound less `W`, 2000 ms on a local entry link
  and 62,000 ms on a tether (`shrednet-SN17.md:976-992`). Its cites into §8
  move from `:600-605` and `:603-608` to the `16s + 2` model at `:602-605`
  with §12's model `:897-905`, and the slow-link regime to `:608-611`,
  arising at 63 sources or more (`:953-958`). `W` = 2000 ms, `2W` at or below
  4000 and W1's 4000 and 4000 hold. FIX: §2's re-put row read the bound as
  4000 ms; it now reads 1000 beats of the entry's link, never under 4000 ms.
- **The source per inbound link.** `E357`'s revisit SN-23 landed after §7:
  `hop-table-forward` takes `(inbound I64)` and puts each onward under source
  `(- 0 inbound)` (`E357` SPEC `:199`, §10 `:908-1021`), re-audited in its
  §12. FIX, six rows read the earlier source 0: §2's forward row (with FW1
  to FW4 now at `:349-365`), the face prose (the arm's `link` passed as
  `inbound`), decision 12's sentence, the position's outbound-queue row (a
  construction now, with a ⚑), P8 (now `E357`'s FW6, `:963-968`) and residue
  4 (landed).
- **The bank.** FIX: the position's preamble and closing line placed this
  row's continuation at the bank's end; a fourth, `SN25`'s, follows it, and
  the cites read `docs/banks/attack-position.md:504-511`.
- **§7's fixes.** Re-read in place and held: `shrednet-SN17.md:267` for
  `enc-ask`, `E385` SPEC `:154`, decision 9's cites, `author-calls.md:791`,
  the share's `floor(W / 2^k) + 1`, `E379` and `E29` for the ring, Shape B's
  origin limit, decision 11's two mechanisms.
- **Catalog and ledger.** `docs/elements/catalog.md:828` and
  `docs/elements/ledger.md:650` name neither the source nor the bound's
  count and stand.
- **Tier.** §8 cites no `.planning/` file.

Residue: [[banks/attack-position]]'s row at `:510` still reads every onward
under source 0, for the doc tier. Nothing under `lib/` or `prog/` changed.

## 10. Revisit SN-36, 2026-11-22: the cache's per-link maps bounded by live links (`SN18` decision 11)

⚑ `held` and `dropped` are keyed by inbound link, and `dropped` never lost a
key: its bound was the 65534 link ids a table could make, which `E397`'s §5
named. `SN18`'s revisit SN-32 gives every accepted link an id from a second
counter from 65535 that only rises (`docs/arcs/parts/shrednet-SN18.md:378`,
§12 residue 4 at `:1029-1037`), so a stranger cycling accepts, sending one
hop that drops on each link, adds a key per accept for ever. Decision 8 now
clears closed links from both maps, in place at `:232`, with the face's two
comments (`:192-193`), the prose (`:215`), the position row on memory
(`:257`) and the status (`:8`, now `draft` for a re-audit); 520 lines held
through `:520`. Shape B, the key, the window, the share and decisions 1 to 7
and 9 to 14 hold.

**The call.** Before an insert for a link a map does not hold, every entry
but `dropped`'s key 0 whose link `hop-table-link` answers none leaves: `held`'s removed, since a
closed link hears nothing again; `dropped`'s folded, field by field, into the
counts at key 0, no link's id, so no drop goes uncounted. It is `SN18`'s
`peers-heard` rule (`shrednet-SN18.md:351-356`). Removing `dropped`'s entries
outright was weighed and refused: a drop would then leave no count, which
decision 8's *"discard the view and count it"* forbids. Each map then holds
at most the links live at its last insert for a link it lacked, that newest key
and key 0. Never-reuse makes it safe: a swept FIFO entry of a closed id touches
no newer link, and a fold takes no live link's count.

**Prior art.** The tree's own `peers-heard` drop; SN-32's never-reuse pins.
A published per-flow table keeping a total past its flows' ends is unpinned
and owed (`E397` SPEC §9).

**Residue.** `E397`'s SPEC takes the prune, row F10, mutants M24 to M27 and
R1's ids `(1 1 1)` in its §9.

## 11. Design re-audit of §10, 2026-11-22

**PASS** after six FIXes, all in this design. No author-tier FLAG. `E397` is
already minted, so nothing mints; the status moves to `audited`. Read against
the pack bundle for `shrednet/SN19`, `SN18` decision 11 (`:378`) and §12
residue 4 (`:1029-1037`), `E357`'s SPEC after SN-33 (`:191`, `:193`,
`:198`, `:214`) and `records/shrednet.md` SN-36. Text-level: builds are on
hold. Lines 1 to 552 still number 552, each FIX an in-line edit.

- **The bound against SN-32's two ranges.** A map gains a key only at an
  insert for a link it lacks, and that insert prunes first, so between two
  such inserts its size is fixed. A stranger's accepted link closing and a
  fresh local id opening every wake: the fresh link's first drop is an insert
  `dropped` lacks, which folds the closed id under key 0 before the new key
  goes in; its first forward does the same in `held`. A drop on an inbound
  link already closed (step (1)'s `no-link`, a `Heard` queued before its link
  closed) inserts a closed key, which the next such insert folds. So
  `dropped` holds at most the live links, the newest key and key 0, and
  `held` the live links and the newest key, whatever the counter's value:
  the bound is the table's live links plus two, the brief's figure. `seen`
  and the FIFO name a link only inside an entry that leaves after `W`. No
  slot-range id is affected: both ranges are never reused, and 0 is in
  neither.
- **The prune's statement.** FIX: decision 8 read *"first removes each
  `held` entry"*, every entry, with the test *"whose link `hop-table-link`
  answers none"* trailing after key 0 as if it described 0; the test now
  governs both maps. FIX: `hop-table-link` answers none for 0
  (`E357` SPEC `:198`, row F), so a prune by that test alone would take key
  0; decision 8 and §10's call now pass over it, as `E397`'s Step 2 does
  (SPEC `:178`). FIX: a FIFO entry of a pruned link, swept later, changes
  nothing, which decision 8 did not say and the SPEC's M27 tests. FIX: each
  map holds *at most* that set, and key 0 sits in `dropped` alone.
- **The face and the position.** FIX: the `held` comment read *"live links
  alone"*; a closed link's entry stays until the next insert of an absent
  link. FIX: the position's memory row and §10 said *"insert of a new
  link"*; the trigger is any insert for a link the map lacks, a live link's
  `held` entry emptied by the sweep included.
- **§7 to §9's fixes.** Re-read in place and held: decision 3's cites into
  `SN17` (`:242`, `:602-605`, `:608-611`, `:897-905`, `:953-958`,
  `:976-992`), `enc-ask` at `:267`; `E357` SPEC `:198`, `:199`,
  `:349-365`, `:908-1021`, `:963-968`, `:1046-1069`, `:1094-1097`, under
  the 1441 lines SN-33 held; the share's 757 and 288; the bank's
  `:311-324`, `:481-488`, `:490-501`, `:503-510`; the ledger's `:193`,
  `:218`, `:607`, `:610`, `:611`, `:634`, `:650` and the catalog's `:810`,
  `:812`, `:822`, `:828`; `E379` and `E29` for the ring; the build order
  with `E391` before W1.
- **Catalog and ledger.** `docs/elements/catalog.md:828` and
  `docs/elements/ledger.md:650` name no link id and no prune and stand.
- **Prior art.** `SN18`'s `peers-heard` drop and SN-32's never-reuse pins.
  A published per-flow table keeping a total past its flows' ends stays
  owed, unpinned. Tier: §10 and this section cite no `.planning/` file.

Residue: none new. Nothing under `lib/` or `prog/` changed.
