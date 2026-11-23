---
row: shrednet/SN18
arc: shrednet
title: the router over `SN42`'s route primitive; `Hop`, `Way`, the fields `HopTable` gains, the read from a `.manifest`, and two routers, open and gated, each answering a route or `none`
kind: primitive
origin: new
req: 4, 5
status: audited
updated: 2026-11-23
---

# shrednet/SN18: the router over `SN42`'s route primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
> `pack.py --start` scaffolded it and moved the roster row to `designed`
> (`docs/arcs/shrednet-arc.md:186`). §7 records the design audit, §8 the revisit after it, §9 the re-audit, §10 the revisit after `E381`'s SPEC audit, §11 the re-audit after it, §12 the revisit after `SN29`'s design audit, §13 the revisit after `E402`'s SPEC draft, §14 the re-audit after §12 and §13, §15 the revisit after `SN20` minted `E405`, §16 the re-audit after it, §17 the revisit after FD-247's prior art, §18 the re-audit after it, §19 the revisit after `SN17`'s SN-60, §20 the re-audit after it, §21 the revisit after `E357`'s SN-75, §22 the re-audit after it, §23 the revisit after the ruling at `records/author-calls.md:833` and FD-258, §24 the re-audit after it.

## 1. The obligation

- **The row:** an asker holding a mark gets a route from its own router, or
  `none`. What it routes over is what the instance knows: its links, the marks
  it holds, the peers it has heard and the routes it has joined. That knowledge
  is held in `HopTable`, REACH-MODEL's `Table` (`docs/arcs/parts/shrednet-SN41.md:233`).
  The strategies are a closed sum, `Way`, and the reach policy is their
  order. The deployment declares its part in a `.manifest`. Both signatures of
  `.planning/REACH-MODEL.md:108-109` exist from the first build, and the gated
  one takes `SN25`'s unsigned grant (`docs/arcs/shrednet-arc.md:130`).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules. A party is reached by its identity through hops and by no global
  name, and a rule is what puts a value up"*. Its observation includes *"a
  value with no rule yields no hops"*. It also serves requirement 5, through
  the index on every type this row adds.
- **Goal:** [[goals/own-web]], condition 3.
- **The rulings it builds on, 2026-11-22.** The author answered the question
  at `records/author-calls.md:793` with (a): a party is the `K5` mark of its
  key, and a socket is the mark of (party, service). REACH-MODEL's `Seal` as a
  party's address retires and the seal stays `E258`'s. `SN23` is merged into
  `SN16` and closed (`docs/arcs/shrednet-arc.md:191`), `SN16` carries the
  party mark and stands `specced`, minted `E385` (`:184`), and REACH-MODEL's revisit re-spelled
  the party's address in place (`records/shrednet.md:107`, SN-11). The author
  answered this design's question N1 with (b) at `records/author-calls.md:814`:
  a route runs at its narrowest medium's parcel size, padded inside wider
  frames (§5, decision 6).

## 2. What the tree holds

Measured 2026-11-22 on the working tree at `b4998b9d`, by reading only.

**Bank.** [[banks/wire]] lists `Way` and `route` as absent
(`docs/banks/wire.md:96`), which is still true of `Way`. `route` exists now
as `E350`'s type. That line is residue for the wire bank's `doc-audit` that
`SN42` already named (`docs/arcs/parts/shrednet-SN42.md:383-385`). The bank's
W7 holds amplification by hop count as a limit (`docs/banks/wire.md:761-763`).
[[banks/profile]] has nothing here: the router crosses nothing.
[[banks/capability]] holds the grant as a typed key match, and the ruling at
`records/author-calls.md:620` states it: *"a capability is a yes from a typed
correct key match"*, naming no holder.

| what exists | where | rung | reached by |
|---|---|---|---|
| the route: `Route S`, `route-of (first S) (rest (List S))`, `RouteNext` with `rn-last` and `rn-step`, and `route-next` | `lib/prelude/route.chiral:20-34`; E350, built (`docs/elements/ledger.md:603`) | IMPLEMENTED | its gate; no router yet |
| the call that types this row's router, `(-> Mark HopTable (List Way) (Maybe (Route Hop)))` open and the same with `Grant` gated, with the fold over ways deferred here | `docs/arcs/parts/shrednet-SN42.md:285`, `:301-308` | DESIGNED | |
| `HopTable`, generic in its `buses` type `B`, holding the link vector, the heard queue, unsent parcels and the id counters, and binding `r v k g` after `B`. Its comment reads *"r v k g the parts of the fields SN18 adds (decision 31)"* | `docs/arcs/parts/shrednet-SN7.md:331-334`, decision 31 at `:958`; `B` from `docs/arcs/parts/shrednet-SN13.md:369` (decision 8) | DESIGNED; E357's SPEC is `audited` (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:6`) after SN-27, which declared `r v k g` (`:191`; `records/shrednet.md:251`) | |
| what SN7 fixes for this row: `SN18` adds *"the peers heard, the marks held, the routes joined and the read from its `.manifest`"* to the same data in the same module, and the router is generic in `B` | `docs/arcs/parts/shrednet-SN7.md:370`, `:401-408` | DESIGNED | |
| the table is linear: `links` and `buses` are `1` fields, and every def over it threads the table on every arm | `docs/arcs/parts/shrednet-SN7.md:331-334`; `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:191-192` | DESIGNED | |
| the three link arms, each fixing its pair: `nl-stream (2048 8)`, `nl-bus (2048 8)`, `nl-tether (1024 8)` | `docs/arcs/parts/shrednet-SN7.md:320-323`; `:371` (decision 2) | DESIGNED | |
| `connection-open` takes a `(Route I64)` of link ids and refuses an absent link, an `(n, h)` that is no row or does not fit inside the arm's pair (SN-17), an onward id outside 1 to 65534, and more than `h - 1` onward steps | `docs/arcs/parts/shrednet-SN7.md:337-341`; E357 SPEC `:195` | DESIGNED | |
| the link ids a table issues: two counters, each only rising, so a closed link's id is never issued again: `next-link`, 1 to 65534, for a link another node may name as an onward step, and `next-local`, from 65535, for every other, an accepted link always (SN-33, decision 11 as amended, §12). The SPEC audit had left any reuse rule to this row | E357 SPEC `:191`, `:193`, §5 `:466-474`, §15 `:1443` | DESIGNED | |
| a bus hop that is not last makes every member of the bus forward, *"unless the router refuses such a route or the forwarder drops `slot-next` frames heard on a bus"* | `docs/arcs/parts/shrednet-SN7.md:409-415` (constraint 2) | DESIGNED | |
| a route runs at its narrowest pair: the asker makes the payload there through `payload-make`, no hop re-makes it, and a wider link carries it padded. The crossing was deferred to this row, and SN-13 settled it under ruling (b) (`records/shrednet.md:125`) | `docs/arcs/parts/shrednet-SN8.md:253` (decision 11) | DESIGNED | |
| the router holds a `Mark`, a `HopTable` and the ways, with no payload field. The sender alone holds the `Route` | `docs/arcs/parts/shrednet-SN12.md:324-326` | DESIGNED | |
| the mark record, insecure, `fnv1a-64`, carrying the party mark since `SN23` merged into it: `(Party l)` one field over `(Mark l)`, `mark-of` answering at `mark-crypto-form` and `party-of` at `party-crypto-form` | `docs/arcs/shrednet-arc.md:184` (`SN16`), `specced`, `E385`, its SPEC `audited` after SN-25 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:6`, `:189-191`, `:201`, `:221-224`); `:191` (`SN23`), closed; FNV-1a-64 at `lib/protocol/apc.chiral:126-130` | none; the hash IMPLEMENTED | |
| the unsigned grant, bearer bytes the endpoint issued, checked at route formation | `docs/arcs/shrednet-arc.md:193` (`SN25`), `specced`, `E401`, its design audited and its SPEC `audited` (`docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:6`) | none | |
| the holdings summary, which `route` reads out of `Table` | `docs/arcs/shrednet-arc.md:188` (`SN20`), minted `E405`, no SPEC; `records/author-calls.md:817` ruled (b), no summary published unless a setting turns it on (`docs/arcs/parts/shrednet-SN20.md:315`) | none | `E381` by §15 |
| the gated path: ceremonial route, introduction and splice | `docs/arcs/shrednet-arc.md:190` (`SN22`), open | none | |
| the ordered map: AVL, keyed by a supplied total comparator, with lookups at `O(log n)` and ascending iteration | `lib/prelude/map.chiral:1-8`, `:19-21`, `m-lookup` `:86`, `m-insert` `:99`; E27 built (`docs/elements/ledger.md:170`) | IMPLEMENTED | throughout `lib/` |
| a `.manifest` is an importable module of declared data (`lib/module/resolve.chiral:14-15`, `:230-250`). Two instances exist: `prog/climb.manifest` and `lib/lowering/tal/target-linux.manifest` | the resolver | IMPLEMENTED: the loader type-checks it | importers |
| the literal-only rule for a manifest: *"every `def` body is a literal value … checked by the loader"* | `MAP.md:40-48`. A grep for manifest handling in `lib/module/loader.chiral`, `lib/surface/parse.chiral` and `lib/lowering/compile-front.chiral` finds no check. The kind is `E163`, `design` (`docs/elements/ledger.md:311`) | none | |
| the index: `CryptoForm`, one parameter per part, and fields indexed by those parameters | `docs/arcs/parts/shrednet-SN1.md:258`; E341 (`docs/elements/ledger.md:594`) | DESIGNED | |

Six facts the table rests on:

1. **REACH-MODEL's two route types disagree.** §4 types `route` as `(-> Mark
   Table (List Hop))` (`.planning/REACH-MODEL.md:108-109`). §7 types it as
   `(-> Mark Table (List Way) (List Hop))` (`:289`). `SN42` merged them and
   kept the way list in both signatures (`docs/arcs/parts/shrednet-SN42.md:303-304`).
   The way list is policy, and *"a different reach policy per deployment"* is
   *"reorder the way list"* (`.planning/REACH-MODEL.md:308`).
2. **The table cannot be an unrestricted argument.** `SN42`'s typing passes
   `HopTable` as a plain argument and returns only the route. `HopTable` holds
   linear fields (fact 2 in the table), so a def that reads it and returns
   only a route consumes it. Every def `E357` specs threads the table.
3. **A way list folds into places to try. A route is a path.** `SN42` resolved
   the route as a path of at least one node and deferred to this row the
   choice between one route with re-routing and a ranked list (decision 2,
   `docs/arcs/parts/shrednet-SN42.md:285`).
4. **The gate sits at route formation.** *"An unauthorized party meets no
   refusal. It holds no function that yields hops"*
   (`.planning/REACH-MODEL.md:111-113`). A gated endpoint never appears on a
   ceremonial route (`:232`). §4's open position *is* the ceremonial layer
   (`:205`).
5. **A party's name is a mark (ruling, §1).** Walkthrough step 0, *"a seal
   from a document becomes something reachable"*, has no mechanism
   (`.planning/SHREDNET-WALKTHROUGH.md:84-87`). Under (a) the party's address
   is the mark of its key, `E385`'s `(Party k)`, so resolving a party is routing
   to its mark's digest through a `w-peer` way, this router's own input.
6. **A tether and a bus differ in pair.** Payload 1024 B against 2048 B, both
   at `H` 8 (`docs/arcs/parts/shrednet-SN7.md:371`). A hop cannot resize a
   payload: re-making refuses a length change
   (`docs/arcs/parts/shrednet-SN8.md:253`), and the hop's view holds no payload
   field (`.planning/REACH-MODEL.md:493`). Under the designs as first settled, a
   route that crosses from a bus to a tether cannot be followed. REACH-MODEL's
   *"mixed"* deployment is exactly that crossing, *"buses joined by tethers …
   the full model"* (`:191`). The author's ruling (b) admits the crossing
   (`records/author-calls.md:814`), and SN-13, SN-16 and SN-17 revisited `SN8`,
   `SN10` and `SN7` to carry it (`records/shrednet.md:125`, `:152`, `:161`).

### Prior art

The forks: one route or a ranked list, how a gate sits in a router, and one
payload length along a route or several.

- **Per-hop state and one length along a route.** `FD-53`
  (`records/findings.md:1323`) pins Sphinx, HORNET and TARANET, each
  transforming per-hop state at every hop. `SN8` cites Sphinx and HORNET as
  holding one length along a route (`docs/arcs/parts/shrednet-SN8.md:253`).
  No surveyed system carries two payload lengths on one route.
- **A gate at route formation.** Tor v3 onion services with client
  authorization superencrypt the descriptor to each authorized client's key,
  so an unauthorized client never obtains the route. `FD-46` pins it
  (`records/findings.md:852`, `:881`): `TORRENDV3:465-466` and `:650-652`.
  The same row finds that Tor's gate identifies its clients, each holding a
  keypair the service shares, where `SN25`'s grant names no holder
  (`records/author-calls.md:620`). The precedent carries the gate's place and
  not the holderless grant.
- **The narrowest medium along a path.** IPv6 sizes a packet to the path's
  smallest link MTU at the source, and routers never re-fragment (RFC 8200
  §5, RFC 8201). That is ruling (b)'s shape, without the padding a
  fixed-length frame adds. **Unpinned**, owed beside `E357`'s RFC 8200 row
  (E357 SPEC §5, SN-09).
- **First match with fall-through.** HTTP routers and Elm's URL parser. These
  are `SN42`'s owed row (`docs/arcs/parts/shrednet-SN42.md:390-391`), still
  unpinned.
- **Path tables.** Reticulum keeps a path table per destination. It is Tier P,
  its description read and its code unread (`.planning/REACH-MODEL.md:24-26`).
  **Unpinned.**

Query run: `grep -n` over `records/findings.md` headings for `reticulum`,
`tor`, `onion`, `sphinx`, `mtu`, `route`, `routing`, `loopix`, `mixnet`,
`bloom`, `client auth`, `path`. The audit re-ran it over the rows' bodies for
`tor v3`, `client auth`, `rfc 8200`, `8201`, `path mtu` and `reticulum`, which
found `FD-46`'s Tor pins and nothing for the other four.

## 3. The delta

Once §2 is subtracted:

1. **No `Hop` and no `Way`.** Neither type exists anywhere in the tree.
2. **`HopTable` lacks four fields:** the hold, the peers heard, the open
   routes joined, and the routes joined under a grant; ⚑ §15: and two more, `summaries` and `own-summary`, `E405`'s router side; ⚑ §19: and `failed-links`, the record of ways whose give failed `mark-check`.
3. **No router.** Nothing folds ways into a route, and nothing threads the
   linear table through that fold (fact 2).
4. **No read from a `.manifest`.** Nothing checks declared routes before they
   enter the table.
5. **Re-routing is unspecified** (fact 3).
6. **The gated router's use of the grant is unspecified** (fact 4).
7. **Nothing reports the pair a route runs at** (fact 6). SN8 deferred the
   question here, and the author ruled (b).
8. **Four inputs are owed by other rows:** the mark and its digest order `SN16` (`E385`, one row with
   `SN23`), the grant `SN25`, summaries `SN20`, and the literal-only check
   `E163`. Each is a dependency and none is built here.

**Verdict:** a real delta. One element, which is a router and a table read in
the module `E357` builds.

## 4. The shapes

The row turns on four forks. They are independent, so each is shaped on its
own, and §5 takes one shape per fork.

### Fork R: how the router answers over a linear table

- **R1, the table threaded.** One result data holding the router's decision
  as a `(Maybe (Route Hop))` and the table beside it:
  `(hop-table-routed (answer (Maybe (Route (Hop r)))) (rest (List (Way r))) (1 t (HopTable l p B)))`.
  - *Costs:* one result data, in the tree's own pattern (`ConnectionOpenR`,
    E357 SPEC `:192`). `SN42`'s sketch signature becomes this data.
  - *Forbids:* losing the table; a refusal carrying a reason (`none` stays
    `SN42`'s refusal, decision 3).
- **R2, a separate unrestricted knowledge value.** The routing fields live
  outside `HopTable` and the router is a plain `->` over them.
  - *Costs:* it splits REACH-MODEL's `Table` in two. `SN13` rejected that as
    Shape E (`docs/arcs/parts/shrednet-SN13.md:257-265`). The ruling at
    `records/author-calls.md:798` refuses a coined holder. The router could no
    longer check that a link exists, so an absent link would be refused
    downstream by `connection-open` and downstream would decide.
  - *Forbids:* nothing R1 permits that is wanted.

### Fork F: one route or several

- **F1, first served.** Ways are tried in order, and the first way that
  answers `some` wins. The answer also holds the ways after the one that
  served, so re-routing after a failed give means calling again with `rest`.
  - *Costs:* one more field in R1's data. A chunked fetch drawing from several
    holders calls the router once per parcel, which is REACH-MODEL's own
    account (`.planning/REACH-MODEL.md:314-316`).
  - *Forbids:* the caller choosing among alternatives. The only decision left
    downstream is whether the give verified, and that is a fact about the
    bytes.
- **F2, ranked.** The router answers every serving way's route, in way order,
  as a `(List (Route Hop))`.
  - *Costs:* the answer is no longer `(Maybe …)`, so the empty list becomes
    refusal. That is `SN42`'s rejected B0 again (`docs/arcs/parts/shrednet-SN42.md:228-242`).
    The follower holds alternatives and walks them, so the fold *"continues"*
    downstream. The router builds routes nobody uses.
  - *Forbids:* nothing F1 permits.
- **F3, one route, with the caller re-deriving the serving way** from the
  first hop's arm. Two ways can name the same link kind, so the caller would
  decide. Rejected for that reason.

### Fork G: what the gated router does with the grant

- **G1, the grant selects the routes joined under it.** The table holds the
  routes joined under a grant. They are entered at run time by
  `hop-table-join-gated` (grant, party mark, route), from what `SN25`'s issue
  and `SN22`'s introduction hand over. Only the gated router reads those
  routes, and it serves one only when that route's grant equals the presented
  grant by `SN25`'s equality. In the gated router, `w-held` serves as in the
  open one, `w-peer m` reads only gated routes joined to `m`, and `w-bus` and
  `w-tether` answer `none`.
  - *Costs:* two code paths over one fold. In the insecure form the
    asker-side compare protects nothing against the asker itself. It holds the
    gate at formation and no more, and the endpoint's honouring of a grant is
    `SN25`'s and `SN27`'s.
  - *Forbids:* the open router reaching a gated route, since it holds no grant
    to compare. A gated mark leaking onto a bus or a tether by a one-hop ask,
    which is the level-four disclosure, which value is wanted
    (`.planning/REACH-MODEL.md:429`), and which `:378-381` keeps gated for
    summaries.
    A grant written in a manifest (decision 9).
- **G2, the grant rides out.** The gated router is the open fold, and the
  grant travels in the introduction, so refusal happens at the endpoint.
  - *Costs:* the router never refuses on the grant, so the parameter
    constrains nothing in it. Every unauthorized party holds a function that
    yields hops, against `.planning/REACH-MODEL.md:111-113`.
  - *Forbids:* nothing.

### Fork P: the pair along a route (`SN8` decision 11)

- **P-a, one pair per route.** The router and the read refuse a route whose
  hops' arms carry different pairs.
  - *Costs:* a route cannot cross from a bus or a local stream (2048) to a
    tether (1024), so REACH-MODEL's mixed rung, buses joined by tethers
    (`.planning/REACH-MODEL.md:191`), routes only inside one pair class. It
    builds on the settled designs as they stand.
  - *Forbids:* the mixed rung across classes.
- **P-b, the narrowest pair along the route.** The router reports the route's
  narrowest pair. The asker makes its parcel at that pair, and a wider link
  carries it padded to its own frame length.
  - *Costs:* revisits of three specced designs. `SN8` (`E351`) decision 11:
    a route's links carry one pair, and a hop between pairs re-makes the
    payload (`docs/arcs/parts/shrednet-SN8.md:253`). `SN7` (`E357`) decision 2
    and `connection-open`'s pair refusal
    (`docs/arcs/parts/shrednet-SN7.md:337-341`, `:371`). `SN10`'s frame,
    `E354`, for a narrower parcel inside a wider frame. It also tells each hop,
    through the length it already reads (`.planning/REACH-MODEL.md:493`), that
    the route crosses a narrower medium.
  - *Forbids:* nothing in the model.
- **P-c, the asker splits a value per route,** as a chunked mark does
  (`docs/arcs/parts/shrednet-SN8.md:253`).
  - *Costs:* splitting needs `chunked n`, which `SN16` leaves out
    (`whole` only, `docs/arcs/shrednet-arc.md:184`) and `SN32` adds with the
    secure mark. A part still has to cross from a bus to a tether at one pair,
    so it meets P-b's frame question anyway.
  - *Forbids:* the mixed rung until `SN32`.

The forks differ in cost and in what they forbid. The author's ruling settles
Fork P as P-b (`records/author-calls.md:814`); the tree settles none of the
other three, so the row takes a SPEC (`docs/definitions/working-discipline.md`,
the build rule).

## 5. The call

**R1, F1, G1, and P-b by the author's ruling** (`records/author-calls.md:814`,
question N1). The router never refuses a route for mixing pairs:
`hop-route-pair` reports the narrowest, and the asker makes its parcel there.

### The face

The types go in `lib/protocol/shrednet/hop-table.chiral`, the module `E357`
builds (`docs/arcs/parts/shrednet-SN7.md:401-408`). Every data is
`CryptoForm`-first per E341. `Hop` and `Way` carry the route part's index `r`,
and the module owns one constant for that part. This sketch is for the SPEC
to fix:

```
(data Hop ((r CryptoForm))
  (hop-held)                 ; served here, only ever a one-step route
  (hop-bus    (link I64))    ; an nl-bus link, in the space of the node before it
  (hop-peer   (link I64))    ; an nl-stream link to an adjacent peer
  (hop-tether (link I64)))   ; an nl-tether link
(data Way ((r CryptoForm) (k CryptoForm))
  (w-held)
  (w-bus    (link I64))
  (w-peer   (party (Party k)))  ; E385's party, the mark of its key (ruling, §1)
  (w-tether (link I64)))         ; w-near unbuilt (.planning/REACH-MODEL.md:311-313)
; HopTable ((l) (p) (B) (r) (v) (k) (g)) gains (all unrestricted), each an E27 map keyed by a digest under E385's mark-digest-cmp:
;   held   (Map (MarkDigest v) (Pair (Mark v) Bytes))  the hold: each held value's mark and bytes
;   peers-heard (Map (MarkDigest k) I64)               a peer heard, by its party's digest, to its stream link
;   joined (Map (MarkDigest k) (Route (Hop r)))        open routes joined, by destination party's digest
;   joined-gated (Map (MarkDigest k) (List (Pair (Grant g) (Route (Hop r)))))   ; ⚑ §15: and summaries (Map (MarkDigest k) (HoldingsSummary v k)), own-summary (Maybe (Mark v)); ⚑ §19: and failed-links (Map I64 (HopFailed v)); ⚑ §23: a bus link's entry the answering views, hop-failed-views
(data HopTableRouted (… l p B r v k g)
  (hop-table-routed (answer (Maybe (Route (Hop r)))) (rest (List (Way r k))) (1 t (HopTable l p B r v k g))))
```

- `hop-table-route`, open, `->`, generic in `l p B r v k g`:
  `(Mark v) (1 (HopTable l p B r v k g)) (List (Way r k))` to `HopTableRouted`. Each
  arm works as follows:
  - `w-held`: `some (route-of hop-held nil)` when the mark's digest (`mark-digest-get`) finds an entry in `held` whose mark's `mark-size` equals the request's (`shrednet-SN17.md:293-296`).
  - `w-bus b`: a one-step route on `b` when `links` holds an `nl-bus` with id
    `b`.
  - `w-tether t`: likewise, for an `nl-tether`.
  - `w-peer m`: the route in `joined` at the digest of `m`'s `party-mark`, when its first hop's link is
    present with that arm, and `none` when `joined` holds `m` and that link is absent (§17); otherwise, `m` not joined, `(route-of (hop-peer L) nil)` when `peers-heard`
    maps `m`'s digest to a present stream link `L`; otherwise `none`. ⚑ §15: first, a summary held at `m`'s digest that does not claim the request's digest answers `none` (decision 8), ⚑ §17: read only when `joined` holds no entry at `m`'s digest. ⚑ *Said until 2026-11-22: a joined party whose first link was absent fell through to `peers-heard`, and the summary check ran ahead of a joined route; FD-247 item 4(b), 4(f) (`records/findings.md:6920`)*

  The first way that serves wins, and `rest` holds the ways after it. If none
  serves, the answer is `none` and `rest` is `nil`. ⚑ §19: in all three routers a way whose answered route `failed-links` records answers `none`, and the fold goes on. ⚑ §23: no router denies a bus by a view record; the asker passes a recorded view's parts by, through `hop-table-view-failed`.
- `hop-table-route-gated`: the same request with `(Grant g)` added, per G1. ⚑ §13: `hop-table-route-party`, a `(Party k)` in place of the mark, `w-held` serving nothing and `w-peer m` only when `m`'s digest equals the party's; it and `hop-table-route` share the bus, tether and peer arms through `hop-table-way-any`.
- `hop-table-read`: reads declared open routes, rows the program builds while no manifest spells a party (the last item below), and puts them into
  `joined`. It threads the table and either answers it read, or refuses the
  whole read, naming the first refused row and why. A route mixing pairs is
  read, by ruling (b). A row is refused when:
  - `hop-held` appears in it;
  - a `hop-bus` hop is not the last hop (`SN7` constraint 2);
  - it has more than `h - 1` onward steps at the pair `hop-route-pair`
    answers for it, seven at `H` 8, which every medium built today carries
    (`connection-open` re-checks). Apart from those three, a row is refused, by a refusal of its own, when its party is already joined, by an earlier row of the read or before it (decision 15).
- `hop-route-pair`: a route's narrowest pair, `(Maybe (Pair I64 I64))`. Each
  hop arm stands for its medium's pair as `E357`'s link arms fix them
  (`SN7` decision 2): `hop-bus` and `hop-peer` `(2048 8)`, `hop-tether`
  `(1024 8)`. The answer is the pair of least payload length among the route's
  hops, and `none` for a route whose first hop is `hop-held`, which makes no
  parcel. The SPEC takes the pair values from the one place `E357` states
  them. The asker makes its payload at this pair and opens the connection
  at it; a wider link carries the parcel padded to its own frame.
- `hop-table-hear-peer` (party, stream link) inserts into `peers-heard` at the digest of the party's mark. ⚑ §17: only from a stream this node dialed, a present `nl-stream` recording that this node dialed it, at its first open or a relink, as `hop-table-dialed` answers (decision 11; E357 SPEC `:198`, §17) ⚑ §21, *said until 2026-11-22: a present `nl-stream` in the slot range*, one party per link, and the first live entry stands: a hear on any other link, on a link a live entry for another party names, or for a party live on another link, is refused and the table answered unchanged. ⚑ *Said until 2026-11-22: any stream link, any number of parties per link, a party heard again replacing its entry (E381 SPEC `:239-242`); FD-247 item 4(d)* `hop-table-hold` (bytes) computes the mark by `E385`'s `mark-of` and inserts the mark and the bytes into `held` at its digest, so no mark is held without its bytes and none under a mark its bytes do not make (`shrednet-SN17.md:167-172`, decision 8 at `:240`); bytes whose digest is already held under other bytes are refused, the table answered unchanged, so a held entry never changes and a crafted collision displaces none (§The position), and the same bytes again leave the table as it is. The table takes one index per part (`SN1` decision 6, `shrednet-SN1.md:258`): `r` the route part, `v` the mark part the hold and the request take, `k` the party part the three party maps take, `g` the grant part. `mark-of` answers at `mark-crypto-form` and `party-of` at `party-crypto-form` (`E385` SPEC `:189-191`, `:221-224`), and a global never unfolds (`SN1` decision 3, `shrednet-SN1.md:255`), so one index would make a held mark and a party's mark two types at one seat; a data field naming a constant fails in the data group (`shrednet-SN40.md:336`), so `HopTable` binds all four as parameters
  (E357 SPEC `:79`, Q1a). `peers-heard` is bounded by a room the SPEC fixes,
  `NodeLinkPlan`'s `heard-room` 256 being the precedent (E357 SPEC `:185`).
  Before the room is checked, `hop-table-hear-peer` drops every `peers-heard` entry
  whose link is absent from `links`; an insertion past the room of live
  entries is refused. Since a closed link's id is never issued again
  (decision 11), an entry naming one can never serve, and without the drop
  closed links would fill the room. `hop-table-join-gated` inserts per G1, and refuses a route on the read's three refusals above (decision 7). ⚑ §19: `hop-table-fail` records, on an `mc-mismatch`, the route the asker followed, into `failed-links`. ⚑ §23: it takes the answering view too, on a bus the record's key beside the link.
- `hop-route-links`: the follower's map from a `(Route (Hop r))` to the
  `(Route I64)` that `connection-open` takes. It walks with `route-next` and
  builds with `route-of`, and answers `none` for a route whose first hop is
  `hop-held`. That route is served locally and is no connection.
- A deployment's manifest declares `(List (Way r k))`, its reach policy, which the program passes to the router, every body a constructor application or literal (`MAP.md:40-43`), so its ways are `w-held`, `w-bus` and `w-tether`.
  A `w-peer` way and the joined rows, `(List (Pair (Party k) (Route (Hop r))))`, name a `Party`, which no manifest literal spells (decision 10): the program builds them by `party-of` and hands the rows to `hop-table-read`. Declaring them in a manifest waits on `E163` admitting a `Bytes` literal.
  ⚑ *Said until 2026-11-22: the manifest also declared `(List (Pair (Party k) (Route (Hop r))))`, its open routes joined; `E381`'s SPEC audit found no manifest literal spells a `Party` (E381 SPEC row K)*

### Decisions

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | How the router answers over a linear table | RESOLVED: R1. The decision is still a `(Maybe (Route Hop))` value, and the table rides beside it | §2 fact 2; E357's pattern (SPEC `:192`); `SN42` decision 3 keeps `none` without a reason (`docs/arcs/parts/shrednet-SN42.md:286`); R2's split is refused by `SN13` Shape E and by `records/author-calls.md:798` |
| 2 | One route or several (`SN42` decision 2, deferred here) | RESOLVED: F1, first served, with `rest` returned for re-routing. ⚑ §19: a failed give is also recorded by `hop-table-fail`, so a later call over the whole way list passes the failed route by | the way list is the order (`.planning/REACH-MODEL.md:294`); F2 is `SN42`'s rejected B0; a failed give costs one retry (`:51`) |
| 3 | What names a peer in `w-peer` | RESOLVED: the party, `(Party k)`, `E385`'s one field over the mark of its key (`SN16` decision 1, `shrednet-SN16.md:379`), by the 2026-11-22 ruling (a). It is the type `SN7`'s connection ends and `SN40`'s `socket-of` take (`shrednet-SN7.md:328-330`; `shrednet-SN40.md:328`), so the party a route reaches is the one `connection-open` is handed, and a value's mark at the seat is `E385`'s kind refusal (E385 SPEC `:71`). `Hop`'s `hop-peer` carries the stream link's id, which is how `SN7` read `w-peer` (`docs/arcs/parts/shrednet-SN7.md:408`). That line holds of the hop, and the way names the party | the ruling, §1; requirement 4, *"reached by its identity through hops"*; under (a), resolving walkthrough step 0 (`.planning/SHREDNET-WALKTHROUGH.md:84-87`) is a `w-peer` way naming the party, so `SN21`'s resolution is this router with no second request type. Every map here is keyed by a `MarkDigest` under `mark-digest-cmp`, the party maps by the digest of `party-mark`; it is the one total order, over the 24 B, which `E385`'s revisit adds to the mark module that alone knows the layout (`shrednet-SN17.md:241`, residue 2 at `:431-434`); `E391`'s `Asked` and the hold share it (`:272`), and no comparator over `Mark` is asked for. An ask carries the digest alone (`:121-127`). A socket, the mark of (party, service), is no way's key and no `Hop`'s: the router reaches the party, and `connection-open` makes the connection's socket from its destination and service (`shrednet-SN40.md:326-329`, decisions 1 to 4; `E394`). ⚑ *Said until 2026-11-22: "`SN16`'s `Mark` is the one key type, comparator included"; `E385`'s face has equality alone and `SN17`'s audit found a `Mark` comparator a different face from `mark-digest-cmp`* ⚑ *Said until the re-audit of 2026-11-22: `w-peer` named `(Mark k)`, a seat a value's mark fits* |
| 4 | Which wins for one party: a declared route joined or a heard peer | RESOLVED: the joined route, then the heard adjacency for a party nothing joined. A joined party is never served from `peers-heard` or skipped by a summary: while its route's first link is absent the `w-peer` way answers `none` and the fold goes on, and `SN29`'s relink brings the route back at the re-opened tether's id (`shrednet-SN29.md:191-201`). ⚑ §19: a joined route a record of a failed give denies answers `none` alike, `peers-heard` unread ⚑ *Said until 2026-11-22: "the joined route, then the heard adjacency", the adjacency serving a joined party whose first link was absent (FD-247 item 4(b), `records/findings.md:6920`)* | a joined route is the deployment's declared policy (`.planning/REACH-MODEL.md:306-308`), built by its program until a manifest can spell a party (decision 10). A heard name is self-asserted in the insecure form (`SN16`, `SN23`), so letting observation override declaration would let any neighbour that announces a party's mark capture traffic declared for that party. Hearing never replaces a joined entry, and a second declaration never replaces the first (decision 15). The same holds when the first link drops, which a peer, a partition, the silence bound or, once `SN30` seals frames, a stranger's forgeries reaching the count can cause (`docs/banks/attack-position.md:539`; `records/author-calls.md:822`): falling through there is the displacement the IPFS eclipse attack used, and libp2p's fix keeps a disconnected entry and reconnects (FD-247 item 3, PRUNSTER22:1253-1254), which here is the joined entry standing and `SN29`'s relink. A denial while the link is down is the price, and capture for the table's life is what it refuses (§17) |
| 5 | How the gated router uses the grant | RESOLVED: G1 | the gate is at formation (`.planning/REACH-MODEL.md:111-113`); a gated endpoint is never on a ceremonial route (`:232`); a grant names no holder (`records/author-calls.md:620`), so the table keys gated routes by destination and grant, never by holder. What a grant opens, and the endpoint's check, are DEFERRED(`shrednet/SN25`); the introduction the route carries is DEFERRED(`shrednet/SN22`) |
| 6 | The pair along a route (`SN8` decision 11) | RESOLVED: P-b. A route may mix pairs; `hop-route-pair` answers its narrowest, the asker makes its parcel and opens its connection at that pair, and a wider link carries the parcel padded inside its own frame. The read refuses no route for mixing pairs. The revisits it cost `SN8` (`E351`), `SN10` (`E354`), `SN7` (`E357`) and `SN12` (`E358`), §6's residue 1 to 3, are made: SN-13, SN-16, SN-17 and SN-18 (`records/shrednet.md:125`, `:152`, `:161`, `:170`); this row's own gate holds without them | the author's ruling, `records/author-calls.md:814`, option (b); §4 Fork P. Each hop learning from the length that the route crosses a narrower medium is the cost the ruling accepts (§The position) |
| 7 | A bus hop that is not last | RESOLVED: refused at the read and at `hop-table-join-gated`, and the one-step bus route is always last, so no route any of the three routers answers names a bus hop that is not last. Forwarding consults no router: `E397`'s `forwarding-heard` answers a destination entry back for `E391`, sends a hop on the link its own slot names through `E357`'s `hop-table-forward`, and drops every `slot-next` heard on a bus, a drop that removes nothing from an honest route only because of this refusal (`shrednet-SN19.md:207-215`, decision 7 at `:231`). The router is called where a route is formed, by the program that puts an ask (`shrednet-SN17.md:276`). ⚑ *Said until 2026-11-22: refused at the read alone; `hop-table-join-gated` inserted a gated route unchecked* | `SN7` constraint 2 offers this refusal or a forwarder drop; `E397` takes both, the drop holding a crafted frame. Refusing at formation leaves downstream nothing to decide and stops every member of the bus forwarding (W7, `docs/banks/wire.md:761`) |
| 8 | Holdings: which holder serves | RESOLVED: a medium or peer way serves whenever its link or route exists, but for one check, `SN20`'s (`E405`) decision 11: in `hop-table-way`'s `w-peer m` arm, the one per-way helper holding the request, a summary held in `summaries` at `m`'s digest that does not claim the request's digest answers `none`, and the fold goes on; with none held the arm calls `hop-table-way-any` as before. ⚑ §17: the check reads `summaries` only when `joined` holds no entry at `m`'s digest, so a summary skips a heard adjacency and never a declared route; a summary's party is self-asserted until `SN33` signs it (`shrednet-SN20.md:486`), and `SN33`'s upgrade may extend the check to joined parties in place. ⚑ *Said until 2026-11-22: the check ran ahead of a joined route, so a heard summary could skip a declaration (FD-247 item 4(f))* No other arm and no other router reads a summary: `w-held`, `w-bus` and `w-tether` (`SN20` decision 11), the route by party, which asks for no value, and the gated router (decision 5). On the canonical setting no node publishes (`records/author-calls.md:817`, ruled (b)), so with no summary heard the arm reads `summaries` and finds nothing. `summaries`, `own-summary`, `hop-table-hear-summary`, `hop-table-publish-summary` and `hop-table-own-summary` are §15's. ⚑ *Said until 2026-11-22: the filter DEFERRED(`shrednet/SN20`), blocked on `:817`, and "SN20 adds one check per arm"* | a wasted ask costs one retry (`.planning/REACH-MODEL.md:51`, `:374`), and F1's `rest` makes the retry mechanical. A summary only skips a way and never moves one ahead (`SN20` R-a), so the way list stays the one order, decision 4's stance. `hop-table-way-any` takes no request (§13), so the check cannot sit there |
| 9 | Where gated routes come from | RESOLVED: at run time only, through `hop-table-join-gated`. A manifest declares the way list, and open routes once `E163` admits a `Bytes` literal (decision 10), never a grant | a bearer grant is a credential, and a manifest is a module a program imports (`lib/module/resolve.chiral:14-15`; `MAP.md:13`), so it is source compiled into the blob, so a grant in it would be a credential stored in source. The grant's issue is DEFERRED(`shrednet/SN25`) |
| 10 | The manifest's literal-only check, and what a manifest can spell | DEFERRED(`E163`), the check and the `Bytes` literal a declared party needs. Until it lands a manifest declares the way list alone, and the program builds every `w-peer` way and every joined row by `party-of` and hands the rows to `hop-table-read`. ⚑ *Said until 2026-11-22: the check alone, with the joined rows declared in the manifest* | today the loader type-checks a manifest and does not check its kind (§2). `MAP.md:40-43` holds a manifest's bodies to constructor applications and literals; the literals are `I64` and `Str` (`lib/surface/syntax.chiral:34`); a `Party` holds a `Mark` whose digest is over `Bytes` (E385 SPEC `:195-201`), and only `party-of`, a call that hashes, ties it to a key (`:223-224`). So the dependency for declaring joined routes later is a `Bytes` literal in `E163`: a row then names the party's key bytes and the party is made by `party-of` on the read's side, never in the manifest. `hop-table-read` validates every route row whatever produced it |
| 11 | Link ids in declared routes, and their reuse | RESOLVED: **no id is reused**, and ids come from two ranges. An id another node's declared route may name as an onward step comes from the slot range, `next-link`, 1 to 65534, the frame slot's range (E357 SPEC `:191`, `:193`): a stream this node dials, at its first open, and a bus it opens. Every other link takes its id from the local range, a second counter in the table starting at 65535 and only rising: a link a listener accepts is always in it, and so is a dialed stream relinked after a drop (`SN50` question 3, `shrednet-SN50.md:277`). No slot carries an id that large, so neither an onward id (`connection-open` refuses one outside 1 to 65534) nor `hop-view-next` (refined to 1 to 65534, `E358` SPEC `:205`) can name a local link. The maker takes the range from its caller: the stream maker an origin of three arms, dial (slot range), redial (local range) and accept (local range), which also sets the stream's record of whether this node dialed it, `true` at dial and redial, the record the hear reads (§17 test 1; E357 SPEC `:193`, §17). ⚑ §21, *said until 2026-11-22: the slot range took "a stream this node dials", and the maker a range alone*. A declared route names its first link by the id its counter gives it, and onward ids are as the next nodes declare them. Ids are stable across runs only when links open in the same order, and the program that opens a deployment's tethers from its rows is DEFERRED(`shrednet/SN29`), which applies this rule to its tether opens (§12 residue 6). The router checks the first link's presence and arm at each call. A closed link's id is never issued again in either range, so a joined route, a heard entry, a connection or an asker's entry naming it stops serving and never reaches a newer link; a link re-opened after a drop takes a new id, so a declared route naming the old one stops serving, and mapping a deployment's declared links to the ids they open at is `SN29`'s. The slot range is spent by this node's own opens alone, 65534 for the table's life; the local range refuses only past `I64`'s largest value, about 1.17 billion years at one accept per 4 ms wake (§12). ⚑ §19: a record of a failed give is keyed by link id and ends with its link; a relink rewrites no record. ⚑ §23: on a bus it is keyed by the link id and the answering view's id and ends with that view, so a view id too must never be issued twice, owed by `E357`. ⚑ *Said until 2026-11-22: one counter for every link, so a table that had made 65534 links of any origin made no more for its life; `SN29`'s audit found a stranger connecting and closing on a tether listener drains it in about 70 minutes (`shrednet-SN29.md:311`, question 19)* | onward ids live in other nodes' spaces and the router cannot check them locally; `connection-open` range-checks them. Reuse is refused because the ids that would go stale are not all here: another node's declared route names this node's link ids as its onward steps, and the frame's slot carries the id alone, 1 to 65534 (E357 SPEC §5 `:471-474`; `SN7` `:329-330`), so a reused id would carry that node's traffic to a different neighbour, and no local check can see it. Recycling the accepted links' ids alone is refused too: a closed link's id stays held by values the table cannot reach, a `Connection`'s `link` (`shrednet-SN7.md:329`), on which `connection-put` answers the link gone (`:345-346`), and `E391`'s asker entry (`shrednet-SN17.md:236`, `:854`), so a recycled id would put a local connection's parcels on a stranger's link (§12). An accepted link's id is fixed by the order peers and strangers connect, which no deployment controls, so no declaration could rely on one; the cost is that no route takes an onward step onto a link this node accepted, and a node a route passes through dials its next step, as `E397`'s ring does (E397 SPEC `:215-220`) |
| 12 | The index | RESOLVED: `Hop`, `Way` and the result data are `CryptoForm`-first; one constant for the route part, owned by this module; `HopTable` takes four parameters beside `l p B`: `r`, `v` the mark part, `k` the party part and `g` the grant part, two for marks because `mark-of` and `party-of` answer at two constants (§The face, the hold); consumers stay polymorphic | `docs/arcs/parts/shrednet-SN1.md:258`, decision 3 at `:255`; `shrednet-SN40.md:336`; `SN31`'s per-hop keys on joined routes are the route part's upgrade (`docs/arcs/shrednet-arc.md:199`) |
| 13 | Names | RESOLVED: `Hop`, `Way` and the four `w-` arms HOLD (`docs/arcs/parts/shrednet-SN41.md:232`); `HopTable` per `:233`. The routers take `E357`'s prefix, `hop-table-route`, `hop-table-route-gated` and, by §13, `hop-table-route-party` over `hop-table-way-any`, so the bare `route` stays the primitive's (`records/author-calls.md:786`; `docs/arcs/parts/shrednet-SN42.md:297`). The hop arms take `hop-`. The field for the peers heard is `peers-heard`, REACH-MODEL's *"peers it has heard"* (`.planning/REACH-MODEL.md:288`), since `heard` is already `E357`'s queue field in the same data (E357 SPEC `:191`). Every other name is grepped against `E342`'s rules at SPEC time | |
| 14 | Purity and totality | RESOLVED: every def here is `->`, and each recurses on a list or walks a route by `route-next`. The gate holds no `(total)` profile: `fnv1a-go` is refused under one (`shrednet-SN16.md:134`, probe F1t), and this module imports `mark`, which imports the hash, so G11 is the census alone and the module's totality is a named limit homed at `checker-core/CK22`, as `E350` homed its router's (E350 SPEC `:335`). A `route-next` walk recurses on the onward `route-next` rebuilds (`lib/prelude/route.chiral:30-34`), no case-bound field, and E381 SPEC P8 is the measure that settles it, on a root without the hash: proven, the walk is total as written and only the hash holds the module from `(total)`; refused, the walk joins `CK22`'s limit, whose named promotion is `CK29`'s sized types. ⚑ *Said until 2026-11-22: "Totality is held by `E11`'s classifier under a `(total)` profile in the gate"; `E381`'s SPEC audit found no blob importing `mark` passes one (E381 SPEC row M)* | `SN42` decision 6 leaves a router's arrow to its own declaration; termination checking and sized types, FD-80 (`records/findings.md:3271`) |
| 15 | A second row for a party already joined | RESOLVED: refused. A read row whose party's digest is already in `joined`, put there by an earlier row of the same read or by an earlier read, refuses the whole read by a refusal of its own naming its row, and nothing is joined; the first declaration stands for the table's life. `joined-gated` is untouched: it keeps a list per party, each `hop-table-join-gated` consing its pair at the head, so the gated router tries the latest join under an equal grant first and an earlier one when the latest's first link is gone. ⚑ *Said until 2026-11-22: nothing; `m-insert` left the last row joined (E381 SPEC §5 item 5)* | the hardened default, as the hold keeps the first value at a digest (§9, For the author): a later row silently replacing a declared route overrides a declaration by its place in a list, and two rows for one party in one declaration is a defect the read can name. RFC 8259 leaves duplicate names a `SHOULD` and reports that many implementations keep the last (FD-67, `records/findings.md:2330`), the differential this refuses. Changing a party's joined route takes a new table, the default's cost |
### The author's ruling, N1

**N1, the pair along a route**, registered at `records/author-calls.md:814`
and ruled 2026-11-22: **(b)**, a route runs at its narrowest medium's parcel
size, padded inside wider frames. Decision 6 applies it. Options (a), one
size per route, and (c), the asker splitting per route, are not built. The
revisits it costs other designs are §6's residue, not edits here.

## The position

The router performs a lookup keyed by input nobody trusted
([[banks/attack-position]] Shard 11, swept by `LE53`,
`docs/banks/attack-position.md:311-324`). The requested mark and a `w-peer`
party may come from a fetched document (walkthrough step 0), and the keys of
`peers-heard` are announced by neighbours. Shard 6 (`:131-134`) is not reached: no
link id, mark or party computes an offset. Links are found by comparing ids
over `NodeLinkVec`, and ids reach the frame only through `connection-open`'s
range check and `SN10`'s encoder.

| class | CWE | today | held by |
|---|---|---|---|
| a key set chosen to collide, the bucket degenerating to a list | 407 | nothing built | construction: every keyed field is an E27 AVL map (`lib/prelude/map.chiral:1-8`), `O(log n)` for any key set, with no hash table: a digest is a key compared whole under `mark-digest-cmp`, never a bucket index |
| keys sharing long hash prefixes, deepening the trie | 407 | | not reachable: no trie; a digest key is compared whole |
| memory consumed by inserts | 400 | | `peers-heard` is bounded by its room of live entries, entries naming a closed link dropped first, and an insertion past it is refused (G9, G13), and by §17 only a stream this node dialed admits an entry, one per link; `joined` is bounded by the rows the program reads, one per party (decision 15); `held` and `joined-gated` grow from the instance's own stores and grants, `held` by each value's bytes beside its mark, and a digest from the wire is only looked up, never inserted (`shrednet-SN17.md:366`), R19's unbounded holder storage, a W7 limit (`docs/banks/wire.md:761-763`); ⚑ §19: `failed-links` by `hop-fail-room`, closed links' records dropped first and a record past it refused, every standing record kept; ⚑ §23: a recorded view counts one, views no longer live are dropped with closed links, and a view not live is never recorded |
| output order drawn from hash order | none | | construction: the router never iterates a map; order is the way list alone. By §15 the publish walks `held` and the hear walks `summaries` by `m-fold`, ascending under `mark-digest-cmp` (`lib/prelude/map.chiral:160-168`), an order fixed by the key set alone |
| lookup time revealing a key or its presence | 208 | | limit: the lookups are not constant time. They run in the asker's own process, and an ask leaves only on `E347`'s fixed beat (`SN9`), so lookup time does not reach the wire. The grant compare in G1 is the asker's own grant against its own table; the endpoint's compare is `SN25`'s |
| recovering the hash or its key to aim the collision | 407, 328 | | not reachable for the map, which has no bucket. The keys are FNV-1a-64 digests, public, and a meet in the middle reaches a chosen digest (FD-238, `records/findings.md:6762`): a crafted value at a held digest is refused by `hop-table-hold`, so it never displaces a held one (G1); a holder elsewhere serving crafted bytes at an asked digest and size passes the asker's check, the insecure mark's limit, `SN32`'s upgrade (`docs/arcs/shrednet-arc.md:200`) |

Three classes outside the shard, and ⚑ §19's four and ⚑ §23's six at their positions:

- **Route amplification, a route naming one node more than once** (RFC 5095,
  unpinned per `SN42`'s residue). It is bounded by the seven onward steps the
  read and `connection-open` enforce, and by refusing a bus hop that is not
  last. A repeat among onward ids sits in foreign id spaces and cannot be seen
  locally. That is a limit under W7.
- **Peer capture by a self-asserted mark.** In the insecure form any neighbour
  can announce any party's mark. Decision 4 keeps a declared route ahead of a
  heard one, and a joined party is never served from `peers-heard`, its first link present or not (§17).
  Filling `peers-heard`'s room to refuse honest peers is Sybil, which key binding does not stop (FD-247 item 3, PRUNSTER22:1176, :1188-1194);
  it is held by construction: an entry is admitted only from a stream this node dialed, one party per link, the first live entry standing, so the room fills only as far as this node's own dials and each dialed peer holds one entry (§17). The limit left: a peer this node dialed can claim one party not declared here, until `SN33` binds it. ⚑ *Said until 2026-11-22: "A neighbour announcing many marks can also fill `peers-heard`'s room and refuse honest peers its later announcements; the room bounds memory and not that, a limit of the insecure form" (FD-247 item 4(d))*
  Binding the mark to a key is `SN33`'s upgrade (`docs/arcs/shrednet-arc.md:201`). [[bug-classes]] has no
  row for this class, which is named for the register.
- **The route's narrowest medium told to each hop.** Under ruling (b) a
  parcel made at a tether's pair rides a bus or a stream padded, and each hop
  reads its length (`.planning/REACH-MODEL.md:493`) and the frame's `pf-pair` (`shrednet-SN10.md:249`), so a hop on a wide link
  learns that the route crosses a narrow one, a size leak at the ladder's
  second level (`:427`). It is a limit the ruling accepts
  (`records/author-calls.md:814`); the frame's own length stays its medium's,
  and in the insecure form `pf-pair` is in the clear like every field, so an
  observer of the link reads it too; SN-16 settled the field (`records/shrednet.md:152`).

The manifest is the deployment's own source, read by the loader like any
module. It holds no grant (decision 9). Who may change it is `E162`'s custody
question (`docs/elements/catalog.md:479`).

## 6. The mint packet

- **Elements:** one. Each part constrains the others: `Way`'s arms are the
  router's cases, `Hop`'s arms are what the read validates and what
  `hop-route-links` and `hop-route-pair` map, the table's four fields, and by §15 `summaries` at the `w-peer` check, are what
  each arm reads, and the three routers share one fold, the open and party routers one arm set (§13).
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Depends on:** `E350` (built); `E357` (its module and `HopTable` binding `r v k g`, SPEC
  `audited`); `shrednet/SN16` (`E385`), which carries `SN23`'s party mark by the ruling
  (`Mark`, `Party`, `mark-of`, `party-mark`, the constants, and `mark-digest-cmp` by `E385`'s revisit); `shrednet/SN25` (`E401`: `Grant`, `grant-crypto-form` and its equality `grant-same`);
  `E341`; `E27` (built); `E405` (`SN20`, ⚑ §15: a dependency since the ruling, the module imported). It builds after all of them. `SN22`, `SN29`
  and `E163` are consumers or follow-ons, not build dependencies; `E163`'s `Bytes` literal is what a manifest needs to declare a joined route (decision 10). `E351`,
  `E354` and `E357`'s revisits under ruling (b) are what a mixed route needs to
  be followed, not what this element needs to build.
- **Catalog row:**
  `| E<NN> | **The router: Hop and Way, the fields HopTable gains, the read from a .manifest, and two routers, open and gated, each answering a route or none.** In lib/protocol/shrednet/hop-table.chiral, CryptoForm-first per E341: Hop (hop-held, hop-bus, hop-peer, hop-tether, each but held naming a link id); Way (w-held, w-bus, w-peer naming a party by the mark of its key, w-tether; w-near unbuilt); HopTable gains held, the hold of each value's mark and bytes, and peers-heard, joined and joined-gated, each an E27 map keyed by the mark's digest under E385's mark-digest-cmp; hop-table-hold takes a value's bytes and holds them under the mark mark-of makes, and w-held serves a requested mark whose digest is held at its size; hop-table-route and hop-table-route-gated thread the linear table and answer (Maybe (Route Hop)) with the ways after the one that served, first served wins, none carrying no reason; hop-table-route-party routes by a party in place of a mark, w-held serving nothing and w-peer only at that party, sharing the bus, tether and peer arms with hop-table-route through hop-table-way-any; the gated router reads only routes joined under an equal grant, and w-bus and w-tether answer none in it; hop-table-read takes declared open routes, rows the program builds by party-of since no manifest literal spells a party until E163 admits a Bytes literal, and refuses held hops, a bus hop that is not last, and more than h - 1 onward steps at the route's pair, and hop-table-join-gated refuses the same, so no route either router answers names a bus hop that is not last; the read also refuses a second row for a party already joined, so the first declaration stands; hop-route-links maps a route to connection-open's link ids; hop-route-pair answers a route's narrowest pair, at which the asker makes its parcel, a wider link carrying it padded (records/author-calls.md:814, ruled (b)). A manifest declares the way list alone; no grant in it; no link id reused | primitive | shrednet/SN42's route (E350); FD-53 (per-hop state along a route); FD-46 (Tor v3 client authorization, the gate at descriptor formation); IPv6's path MTU (RFC 8200, RFC 8201) for the narrowest pair, owed research | OURS | the router of shrednet/SN18, REACH-MODEL's route over Way, so an asker decides once and everything downstream follows | SH |`
- **Ledger row,** appended after the ledger's last row (`E380` at
  `docs/elements/ledger.md:633` on 2026-11-22):
  `| E<NN> | hop-table | design | the router: Hop, Way, HopTable's held (each value's mark and bytes), peers-heard, joined, joined-gated, each keyed by a digest under mark-digest-cmp, hop-table-route, hop-table-route-gated, hop-table-route-party (HopTableRouted; the bus, tether and peer arms one def, hop-table-way-any), hop-table-read, hop-table-hold, hop-table-hear-peer, hop-table-join-gated, hop-route-links, hop-route-pair in lib/protocol/shrednet/hop-table.chiral; a native judge and its phase: each way's arm served and refused, a held digest at another size refused, a digest held under other bytes refused at the hold, first served with rest, the party route selecting w-peer by its party and serving no w-held, the gated router refusing a wrong grant and every bus and tether way, the read's three refusals and the gated join's, a second row for a joined party refused at the read, a mixed route read, the narrowest pair, the heard room with closed links dropped, the module's CryptoForm census, totality homed at checker-core/CK22; run mutants | shrednet/SN18, shrednet/SN42, E350, E357, shrednet/SN16, E385, shrednet/SN25, shrednet/SN20, shrednet/SN22, shrednet/SN29, E163, checker-core/CK22, E341, E351, E354, E391, E394, E397 | SH |`
- **Gate rows,** for the SPEC to fix:
  - G1: `w-held` serves a value held by `hop-table-hold`, its mark computed from its bytes, refuses a mark not held, and refuses a request whose digest is held at another size; `hop-table-hold` refuses bytes whose digest is held under other bytes, the entry unchanged, and leaves the table as it is for the same bytes again.
  - G2: `w-bus` and `w-tether` serve a present link of their arm and refuse an
    absent id or an id of another arm.
  - G3: `w-peer` serves a joined route ahead of a heard adjacency for the same
    party, and serves the adjacency when nothing is joined.
  - G4: first served. For ways `[w-tether absent, w-held, w-bus]` the answer
    is `hop-held` with `rest = [w-bus]`, and calling again with `rest` serves
    the bus.
  - G5: no way serves, so the answer is `none` with `rest = nil`.
  - G6: the gated router serves a gated route only under an equal grant,
    answers `none` under an unequal one, and answers `none` for `w-bus` and
    `w-tether`.
  - G7: the open router never answers a route that exists only in
    `joined-gated`.
  - G8: the read and `hop-table-join-gated` each refuse a held hop, a bus hop that is not last, and eight
    onward steps, each naming its row, and reads a route that crosses from a
    stream to a tether; the read refuses a second row for a party already joined, in the read or before it, by its own refusal, nothing joined (decision 15).
  - G9: a `peers-heard` insertion past the room is refused.
  - G10: `hop-route-links` maps hops to ids in order and answers `none` for
    `hop-held`.
  - G11: every data carries a `CryptoForm`, and no def is `=>`; the module's totality is `CK22`'s limit, P8 the measure of a `route-next` walk (decision 14).
    ⚑ *Said until 2026-11-22: the module compiles under `(total)`*
  - G12: `hop-route-pair` answers `(2048 8)` for a route of streams and a bus,
    `(1024 8)` for a stream then a tether and for a tether then a bus, and
    `none` for `hop-held`.
  - G13: with the room full, closing one heard peer's link and hearing a new
    peer admits the new one; with every entry live, the insertion is refused.
    A link closed and a new one made never share an id. By §13, the SPEC's G16: `hop-table-route-party` serves no `w-held`, serves `w-peer` only for its own party, a joined route ahead of the adjacency, and the bus and tether ways as `hop-table-route` does. By §15, the SPEC's G17 to G20, `SN20`'s R1 to R7. By §17: G3 and G16 gain a joined party whose first link is absent answering `none` with that party heard on a present dialed stream, the fold going on to the next way; G9 and G13 gain a hear on an accepted stream refused, a second party on a link holding a live entry refused, a party live on one link heard on another refused with its entry unchanged, and that party admitted on a new link once its first closed; the summary rows gain a denying summary held for a joined party leaving its joined route served. By §19: G21 to G25, the record of a failed give (§19, its gate rows). By §23: G22's bus half keyed by view, and G26, a view record's end and refusals.

  Mutants: the fold taking the last serving way (G4 red); `rest` keeping the
  way that served (G4 red); the gated compare dropped (G6 red); the open
  router reading `joined-gated` (G7 red); heard ahead of joined (G3 red); the
  bus-last check dropped (G8 red); `hop-route-pair` taking the widest pair
  (G12 red); the read refusing a mixed route (G8 red); the drop of closed
  links' entries skipped (G13 red); the size test dropped from `w-held` (G1 red); the gated join's refusals dropped (G8 red); the hold replacing a held digest (G1 red); the read's joined test dropped, so the last row for a party stands (G8 red). By §13: the party router serving `w-held`, and its party match dropped (G16 red); heard ahead of joined, now in `hop-table-way-any`, reds G3 and G16. By §15: M25 to M30, the check placed in `hop-table-way-any` (M27) reddening the party route's row. By §17: the fall-through to `peers-heard` restored for a joined party (G3, G16 red); the slot-range test dropped from the hear (G9 red); the one-party-per-link test dropped (G9 red); a party heard again replacing its live entry (G13 red); the summary check reading a joined party (the summary row red). By §19: eleven, listed with its gate rows. By §23: one re-read and five added, listed with its gate rows.
- **Size:** about eight files and 770 lines. In `hop-table.chiral`, about 345:
  two data and the result data (~45), four fields at the parameters `E357` declares (~10), three routers and the
  per-way arms, `hop-table-way-any` shared (~120), the read (~65), three inserts with the drop and the hold's and join's refusals (~65),
  `hop-route-links` (~20) and `hop-route-pair` (~20). The judge is about 250
  lines and its shell about 110, against `E350`'s 150 and 90 for seven rows
  (`docs/arcs/parts/shrednet-SN42.md:352-358`), scaled to thirteen. Add a sample
  manifest (~30), two refusal fixtures (~15 each), one phase line, and the
  names in `E342`'s file. It is a leaf, with no compiler generation. `E357`'s SPEC declares `HopTable`'s four parameters (`:191`, SN-27), so this build adds fields and re-types no def naming the table (§11). §15 adds about 180: 80 in `hop-table.chiral`, 60 in the subject, 40 in the judge. §17 adds about 45: 20 in `hop-table.chiral` (the hear's three tests and its refusal arm, the joined test in two arms), 15 in the subject, 10 in the judge. §19 adds about 165: 70 in `hop-table.chiral`, 60 in the subject, 35 in the judge. §23 adds about 95: 35 in `hop-table.chiral`, 40 in the subject (a bus with two live views), 20 in the judge.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]],
  [[banks/attack-position]], [[banks/capability]], `E27`, `E163`, `E341`,
  `E342`, `E350`, `E351`, `E354`, `E357`, `shrednet/SN7`, `shrednet/SN8`,
  `shrednet/SN10`, `shrednet/SN12`, `shrednet/SN16`, `shrednet/SN20`,
  `shrednet/SN21`, `shrednet/SN22`, `shrednet/SN23`, `shrednet/SN25`,
  `shrednet/SN29`, `shrednet/SN31`, `shrednet/SN33`, `shrednet/SN42`.

Every `E#` named is minted. Every roster row named exists in its arc.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing. The draft's
first two items are discharged: `records/author-calls.md:793` reads ruled
(a), `SN23`'s arc row reads merged and closed (`docs/arcs/shrednet-arc.md:191`),
`SN41`'s `seal` and `identity` lines read ruled (`SN41` `:242-243`, by SN-11),
and N1 is registered and ruled at `records/author-calls.md:814`. The draft's
third is discharged but for one word, item 3 below.

1. **Discharged, SN-13:** a revisit of `SN8` (`E351`) under ruling (b). Decision 11
   (`docs/arcs/parts/shrednet-SN8.md:253`) holds a route's links at one pair
   and deferred the crossing here; the ruling answers it. A narrower payload
   rides a wider link padded, and a hop never re-makes it at another pair.
2. **Discharged, SN-17 and SN-18:** a revisit of `SN7` (`E357`) under ruling (b), before `E357` builds.
   Decision 2 (`docs/arcs/parts/shrednet-SN7.md:371`) and `connection-open`'s
   refusal of an arm whose pair is not `(n, h)` (`:337-341`; E357 SPEC `:195`)
   meet a parcel narrower than its first link; `connection-put`'s re-make at
   the arm's literal pair and `hop-table-forward`'s `onward-make n h 2048 8`
   with its `pair-refused` count (E357 SPEC `:196`, `:199`) meet one onward.
   If that revisit finds `E358`'s `onward-make` must change, `SN12` joins it.
3. **Discharged, SN-16:** a revisit of `SN10` (`E354`) under ruling (b): a frame at its medium's
   length carrying a parcel of a narrower pair, padded, and how the receiving
   hop reads that parcel's pair from the length it already reads
   (`.planning/REACH-MODEL.md:493`).
4. **`SN18`'s roster row** (`docs/arcs/shrednet-arc.md:186`) still names the
   router `route`; decision 13 names it `hop-table-route` and
   `hop-table-route-gated`, keeping the bare word the primitive's.
5. **A revisit of `SN42`'s sketch** at `docs/arcs/parts/shrednet-SN42.md:303-304`,
   which types the table as an unrestricted argument. Under decision 1 the
   router threads it. The decision is still `(Maybe (Route Hop))`.
6. **`SN7`'s lines `:407-408`** read *"a local stream as `w-peer`"* naming a
   link id. Under decision 3 it holds of `hop-peer`, and `w-peer` names a
   party.
7. **One `research` row** pinning Reticulum's path table and RFC 8201 beside
   `E357`'s owed RFC 8200 row and `SN42`'s owed RFC row. Tor v3 client
   authorization is pinned already, by `FD-46`.
8. **For the register:** peer capture by a self-asserted name, and a room
   filled by announced names, have no [[bug-classes]] row.

## 7. Design audit, 2026-11-22

**PASS.** No author-tier FLAG. Not minted, by the dispatch; the session runs
`pack.py shrednet/SN18 --mint`. Re-measured at `0f58d5ac`. Eighteen FIXes.

- **Citation truth.** FIX: `E357`'s SPEC was re-run and now reads `audited`
  (`:6`), and its lines moved: the table is `:191`, the result sums `:192`,
  the makers and `next-link` `:193`, `connection-open` `:195`, `heard-room`
  `:185`. FIX: `SN7`'s call for this row is `:401-408` and constraint 2
  `:409-415`. FIX: `SN16` stands `designed` and `SN23` closed, merged into it
  (`shrednet-arc.md:184`, `:191`). FIX: `SN31` is the arc's `:199` and `SN33`
  its `:201`. FIX: Shard 11 is `attack-position.md:307-320`. FIX: the
  level-four disclosure is REACH-MODEL's `:428`; `:378-381` is the gated
  summary. FIX: the ledger's last row is `E380` at `:633`. FIX: Fork P cited
  `SN8` decision 4 for a link's one pair; that is decision 11 (`:253`). FIX:
  decision 9 now cites the resolver for a manifest being an imported module.
  Every other citation was read in place and holds.
- **Phantom feature.** None. No `Hop`, `Way`, router or route read exists;
  the `manifest` hits in the parser and front end are the composition
  manifest, not the `.manifest` kind.
- **Shape honesty.** Four forks, each with distinct shapes. FIX, a face
  defect: the draft gave `HopTable` a second field named `heard` beside
  `E357`'s queue of that name; the field is `peers-heard` (decision 13). FIX,
  a bound that did not hold: with ids never reused, a heard entry naming a
  closed link could never serve and still held room, so closed links would
  fill `peers-heard` and refuse every later peer. `hop-table-hear-peer` now
  drops those entries first (G13).
- **Decision discipline.** FIX: N1 was ruled (b) at
  `records/author-calls.md:814`; decision 6 is RESOLVED, the call and §4
  record it, `hop-route-pair` reports the narrowest pair, and the read no
  longer refuses a mixed route. The revisits it costs `SN8` (`E351`), `SN7`
  (`E357`) and `SN10` (`E354`) are residue 1 to 3, not edits. FIX: decision
  11 takes the reuse question `E357`'s SPEC audit left here (§5 `:471-474`):
  no id is reused, because another node's declared routes name this node's
  ids as onward steps and the slot carries the id alone; the 65534-link life
  is kept as `E357`'s named limit. FIX: decision 3 under the party/socket
  ruling (`:793`, (a)): the socket is no way's key and stays the connection's
  field. FIX: §1 restated the rulings in force, `:793` and SN-11 among them.
- **Mint packet.** Band `UNASSIGNED`, correct. FIX: catalog and ledger rows carry
  `hop-route-pair`, the read's three refusals, no id reused and `FD-46`; gate
  rows G12 and G13 and three mutants added; size re-stated. Every `E#` named
  is minted.
- **Position sweep.** Shard 11's six classes answered; Shard 6 not reached.
  FIX: the memory row now names the drop of closed links' entries, the peer
  capture class names the room a neighbour can fill, and a third class
  outside the shard records the narrowest medium told to each hop, the cost
  ruling (b) accepts. No `attack-position` row is owed.
- **Prior art.** FIX: Tor v3 client authorization was called unpinned; `FD-46`
  pins it, and finds Tor's gate identifies its clients, so it carries the
  gate's place and not `SN25`'s holderless grant. IPv6's path MTU added for
  ruling (b), unpinned. Reticulum, RFC 8201 and `SN42`'s RFC row remain owed
  (residue 7).
- **For the author.** Decision 11 keeps `E357`'s limit: a table that has made
  65534 links makes no more until the instance restarts, closed links
  counted. It is a named limit, not a question; a reuse rule would need the
  id slot to carry more than the id.

## 8. ⚑ Revisit SN-24, 2026-11-22: the hold and the digest order (`SN17`, `E391`)

⚑ `HopTable`'s `held` was `(Map (Mark k) Unit)`, a set of marks, and
`hop-table-hold` took a mark. `SN17`'s audited design, minted `E391`
(`docs/arcs/parts/shrednet-SN17.md` Fork H at `:167-175`, decision 8 at
`:240`, §5 item 1 at `:293-296`), takes H1: the hold is `held`, keyed by the
digest, each entry the held value's mark and its bytes. The face at `:308-312`,
`w-held` at `:320` and the inserts at `:348-349` carry it: `hop-table-hold`
takes bytes and computes the mark by `E385`'s `mark-of`, and `w-held` serves
when the request's digest finds an entry whose `mark-size` equals the
request's. One account of what is held: `E391`'s holder answers from this map,
and a mark in it always has the bytes a holder serves. `mark-of` answers at
`mark-crypto-form`, so the hold is called on a table at that index; whether the
hold and the party maps take one index or two, `SN1` decision 6's one per part,
is the SPEC's against `E385`'s three constants (`E385` SPEC `:189-191`).

⚑ §6 named *"`Mark` and its comparator"* as an input and decision 3 called
`Mark` the one key type, *"comparator included"*. `E385`'s face has equality
alone, and `SN17`'s audit found a comparator over `Mark` a different face from
the `mark-digest-cmp` its two lookups need (`shrednet-SN17.md:467-469`). The
two are reconciled to one order: every map here is keyed by `MarkDigest` under
`mark-digest-cmp`, which `E385`'s revisit adds over the 24 B
(`shrednet-SN17.md:241`, residue 2 at `:431-434`); no comparator over `Mark`
is asked for, so that revisit owes one order. The router takes the request's
digest by `mark-digest-get`. Two party marks of one digest at different sizes
share an entry in `peers-heard`, `joined` and `joined-gated`; in the insecure
form any neighbour can announce any party's mark already (§The position, peer
capture), so the key adds no capture the form lacks, and the hold checks the
size. Prior art: FD-241 finds Bitswap asking by CID and NDN by the implicit
digest, each a lookup by the hash (`records/findings.md:6831`, `:6842`).

⚑ `hop-table-join-gated` inserted a gated route unchecked, so the claim
`E397` rests on, *"No route `E381` reads names a bus hop that is not last"*
(`shrednet-SN19.md:231`), held for joined routes alone. The join now refuses
on the read's three refusals (`:355`, decision 7, G8 and a mutant); its
refusal's result is the SPEC's, as the read's is. Forwarding consults no
router: `forwarding-heard` answers a destination entry back for `E391` and
sends a hop on the link its own slot names (`shrednet-SN19.md:207-215`).

`SN40` (`E394`) moves nothing here: a socket is no way's key and no `Hop`'s,
`connection-open` makes the connection's socket from its destination and
service (`shrednet-SN40.md:326-329`), and the skeleton's route is the
`(Route I64)` `hop-route-links` answers (`:337`). Decision 3 now cites them.

**Taken by §15:** `SN20`'s change to this design, `HopTable`'s
`summaries`, `hop-table-hear-summary`, `hop-table-publish-summary` and the
`w-peer` skip of a peer whose held summary denies the mark, waited on
`records/author-calls.md:817`, ruled (b) on 2026-11-22; the revisit SN-49
carries it with `SN20`, minted `E405`, as its trigger
(`shrednet-SN20.md:323-325`, residue 1 and 8 at `:545-548`, `:567-570`).

**Owed before the SPEC:** the design re-audit (status `draft`), which restates
the size (the hold and the join's refusals add about fifteen lines to
`hop-table.chiral`); `E385`'s SPEC revisit adding `mark-digest-cmp`
(`shrednet-SN17.md:431-434`). Lines 1 to 605 still number 605, each edit in
place, so every citation into them holds its line.

## 9. Design re-audit, 2026-11-22, after SN-24

**PASS.** No author-tier FLAG. `E381` is minted, so nothing is minted and the
roster row stays `minted`. Text-level: no probe, no compiler. Seventeen FIXes,
each in place, so lines 1 to 662 keep their numbers and every citation into them
holds its line.

- **The earlier audit's fixes (§7).** Hold: the `E357` SPEC lines (`:185`,
  `:191`, `:192`, `:193`, `:195`, §5 `:470-474`), `SN7` `:401-408` and
  `:409-415`, `SN31` `:199`, `SN33` `:201`, `peers-heard`, the drop of closed
  links, decision 11's no reuse, decision 3's socket and N1. Moved since,
  FIXed: the `E357` SPEC is `draft`, returned by SN-22 and SN-23 (`:64`,
  `:447`); `SN16` is `specced`, `E385` (`:40`, `:73`); Shard 11 is
  `attack-position.md:311-324` (`:395`); the level-four disclosure is
  REACH-MODEL `:429`, not `:428` (`:239`).
- **Citation truth.** The SN-24 citations read in place and hold: `SN17`
  `:121-127`, `:167-175`, `:240-241`, `:272`, `:276`, `:293-296`, `:366`,
  `:431-434`, `:467-469`; `SN19` `:207-215`, `:231`; `SN40` `:326-329`, `:337`;
  `SN20` `:311-312`, `:379-380`; `records/author-calls.md:817`, still
  `unreviewed`; FD-241 `records/findings.md:6831`, `:6842`; `E385` SPEC
  `:189-191`. FIXed against SN-13, SN-16 and SN-17, which made the revisits
  ruling (b) cost: `connection-open` refuses an `(n, h)` that is no row or does
  not fit inside the arm's pair (`:68`); `SN8` decision 11 is settled (`:71`);
  fact 6 (`:112`, `:116-117`); decision 6 (`:373`); residue 1 to 3 read
  discharged (`:520`, `:524`, `:531`).
- **Phantom feature.** None. No `Hop`, `Way`, router, hold or read exists in
  `lib/`; `lib/prelude/fnv1a.chiral` (SN-15) is not built either, so
  `apc.chiral:126-130` still holds the hash.
- **Shape honesty.** The forks and the call are unchanged. FIX, a face
  defect: `w-peer` named `(Mark k)`, a seat a value's mark fits. `E385` makes a
  party `(Party l)`, one field over its key's mark (`SN16` decision 1,
  `shrednet-SN16.md:379`), and `SN7`'s connection ends and `SN40`'s `socket-of`
  take it, so the way, the manifest's joined pairs and `hop-table-hear-peer` now
  take `(Party k)` and key by the digest of `party-mark` (`:306`, `:310`,
  `:324`, `:348`, `:362`; fact 5 `:106-107`; decision 3 `:370`; G3 `:462-463`).
  FIX, a face defect: the new fields named `k`, `r` and `g`, which
  `HopTable ((l) (p) (B))` does not bind, and a field naming a constant fails in
  the data group (`shrednet-SN40.md:336`; E357 SPEC `:79`, Q1a). `HopTable`
  now binds `r`, `v`, `k` and `g` (`:308`, `:313-314`, `:317-318`, `:348`;
  decision 12 `:379`).
- **The open question, settled.** One index or two on the hold and the party
  maps: two, `v` the mark part and `k` the party part. The tree decides it:
  `mark-of` answers at `mark-crypto-form` and `party-of` at
  `party-crypto-form` (`E385` SPEC `:189-191`, `:221-224`), a global never
  unfolds (`SN1` decision 3, `shrednet-SN1.md:255`; `lib/typing/kernel.chiral:785`),
  so one index would make a held mark and a party's mark two types at one seat,
  and `SN1` decision 6 gives one parameter per part (`:258`). Stated at `:348`
  and decision 12; §8's *"is the SPEC's"* (`:619-621`) is answered here.
- **Decision discipline.** Every RESOLVED cites a settled doc; the DEFERREDs
  (`SN20`, `SN22`, `SN25`, `SN29`, `E163`) are roster rows or minted. `SN20`'s
  router change stays pending on `records/author-calls.md:817` (§8).
- **Mint packet.** Band `UNASSIGNED`, correct; every `E#` named is minted.
  FIX: the dependencies name `E357`'s SPEC `draft` and `E385`'s `Party`,
  `party-mark` and constants (`:447-448`). FIX: the size restated, about 325
  lines in `hop-table.chiral` and 750 in all, with the parameter ripple named
  (`:494-496`, `:501`).
- **Position sweep.** Shard 11's six rows answered; the three continued Shard
  11 tables (`attack-position.md:481`, `:490`, `:503`) belong to `SN17`, `SN20`
  and `SN19`, whose lookups answer a remote party, and this router answers its
  own asker. FIX: two rows said *"no hash"*, but every key is an FNV-1a-64
  digest, public, and a meet in the middle reaches a chosen one (FD-238,
  `records/findings.md:6762`). `hop-table-hold` now refuses bytes whose digest
  is held under other bytes, so a crafted value displaces no held one, and a
  holder elsewhere serving crafted bytes at an asked digest and size is the
  insecure mark's limit, `SN32`'s upgrade (`:348`, `:405`, `:409`; G1 `:459`, a
  mutant `:493`, the ledger row `:457`). FIX: the narrowest-medium class said a
  link observer learns nothing new; SN-16's `pf-pair` names the parcel's pair
  in the frame, in the clear in the insecure form (`:427`, `:431-432`).
- **Prior art.** Unchanged for the four forks. For the hold's refusal of a
  present digest, no row pins how a content-addressed store treats a put at a
  key it holds; `grep -i` of `records/findings.md` for `blockstore`,
  `first writer`, `duplicate key` and `already held` found none. Owed beside
  residue 7.

**Residue for the session, new.** (1) `E357`'s SPEC, `draft`, can declare
`HopTable ((l) (p) (B) (r) (v) (k) (g))` before it builds, so this element adds
fields and not parameters; otherwise this build re-types every def naming the
table, in `E357`'s three modules, `E391`'s asker and `E397`'s walk. (2) The
ledger row at `docs/elements/ledger.md:634` gains §6's *"a digest held under
other bytes refused at the hold"*; the catalog row (`catalog.md:812`) still
reads true. (3) Tier: REACH-MODEL and the walkthrough are `.planning/`, cited
here as across the arc; hoisting them is the session's. Residue 4 to 8 stand.

**For the author.** The hold refuses a second value at a digest it already
holds, so the first value stays. Replacing it instead would let a crafted
collision evict a held value. This is a default, not a ruling.

## 10. ⚑ Revisit SN-30, 2026-11-22: E381's SPEC audit (the manifest, a second row, totality)

**Trigger.** `E381`'s SPEC, audited PASS text-level at `a72bdcc3`: §5 items 1,
2 and 5 with §2 rows K and M and its audit's notes on them
(`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:74`, `:76`,
`:416-432`, `:481-496`). Verdict **AMEND**. The forks, the call, the face's
types and decisions 1 to 3, 5 to 8 and 11 to 13 stand.

- **The manifest.** ⚑ `:360-362` had a deployment's manifest declare the way
  list and `(List (Pair (Party k) (Route (Hop r))))`. `MAP.md:40-43` holds a
  manifest's bodies to constructor applications and literals; the literals
  are `t-lit-i` and `t-lit-s` (`lib/surface/syntax.chiral:34`); a `Party`
  holds a digest over `Bytes` that only `party-of`, a call, ties to a key
  (E385 SPEC `:196-201`, `:223-224`). So neither a joined row nor a `w-peer`
  way has a manifest spelling, and a `party-of` call would load today only
  because `E163` is unbuilt. The manifest declares the way list alone, its
  ways `w-held`, `w-bus` and `w-tether`; the program builds the joined rows
  and every `w-peer` way by `party-of` and hands the rows to `hop-table-read`,
  which validates any producer (decision 10). The dependency for declaring
  joined routes later is a `Bytes` literal in `E163`: a row then names the
  key's bytes and the party is made on the read's side. The SPEC's other
  form, a `Str` key converted at the read, is not taken: one `Bytes` literal
  lets a manifest declare any bytes field as data, where a `Str` key needs a
  decoding rule the read owns for one field.
- **A second row for one party.** ⚑ The read put rows by `m-insert`, last
  write wins (`lib/prelude/map.chiral:97`), so two rows for one party left the
  last joined and a second read replaced an earlier read's route; the design
  named no refusal (E381 SPEC §5 item 5). Decision 15 makes the hardened
  default explicit: a row whose party is already joined, by an earlier row or
  an earlier read, refuses the whole read by its own refusal naming the row,
  and nothing is joined, so the first declaration stands, as the hold keeps
  the first value at a digest (§9). The read folds its rows into an
  accumulator from `joined` by `m-insert-new` (`map.chiral:113`), whose `none`
  is the refusal; the SPEC names it `hop-table-read-twice`. G8 gains both
  cases (`:475`) and a mutant drops the test (`:493`). The three route
  refusals are unchanged, and `hop-table-join-gated` gains nothing:
  `joined-gated` holds a list per party, one pair per grant.
- **Totality.** ⚑ Decision 14 held totality under a `(total)` profile in the
  gate, and G11 had the module compile under one. `fnv1a-go` is refused under
  `(total)` (`shrednet-SN16.md:134`), and the module imports `mark`, which
  imports the hash, so no blob holding this module passes. Decision 14 now
  homes the module's totality at `checker-core/CK22`, as `E350` homed its
  router's (E350 SPEC `:335`), and G11 is the census (`:479-480`). Its
  recursion on a route meets a `route-next` walk, whose recursive call is on
  the onward `route-next` rebuilds (`lib/prelude/route.chiral:30-34`), no
  case-bound field. The SPEC's P8 is the measure that settles it: a scratch
  root of `prelude/prelude` and `prelude/route` alone under `(total)`.
  Proven, the walk is total as written; refused, it joins `CK22`'s limit,
  whose promotion is `CK29`'s sized types (`docs/arcs/checker-core-arc.md:222`,
  `:229`).
- **Prior art.** Duplicate keys in declared data: RFC 8259 leaves duplicate
  names a `SHOULD` and reports that many implementations keep the last pair
  (FD-67, `records/findings.md:2330`), the silent last-wins this refuses, and
  FD-67 states refusal over repair as a reader's rule (`:2379`). TOML's and
  YAML's duplicate-key rules are unpinned: `grep -i` of `records/findings.md`
  for `toml` found no row on keys, and `duplicate key` only FD-67's lines.
  Owed. A bytes literal in a data-only config language stays owed, as the
  SPEC audit left it (`dhall`, `bytes literal`, `literal-only` matched
  nothing). Termination through an eliminator's rebuilt result: FD-80
  (`:3271`) pins Agda's termination checker, its sized-types page a stub,
  the class `CK29` names.
- **Written.** In place, 749 lines held through `:749`: status `:8`, `:17`,
  `:331`, `:339`, `:360-362`, decisions 4, 9, 10 and 14 (`:371`, `:376-377`,
  `:381`), decision 15 on the table's closing blank line (`:382`), `:406`,
  `:450`, the packet's catalog and ledger rows `:454`, `:457` (and
  `docs/elements/catalog.md:812`, `docs/elements/ledger.md:634`), G8 `:475`,
  G11 `:479-480`, the mutants `:493`; this section appended. `E381`'s SPEC
  moves with it (its §7). Text-level: no probe, no compiler.

**Owed:** a `pipeline-audit` re-audit of this design and of `E381`'s SPEC,
both `draft`; P1 to P8.

**For the author.** The read refuses a second row for a party already joined,
so a party's first declared route stands for the table's life and changing it
takes a new table. Letting the last row win would let a later row override a
declaration by its place in a list. This is a default, not a ruling.

## 11. Design re-audit, 2026-11-22, after SN-30

**PASS.** No author-tier FLAG. `E381` is minted, so nothing is minted and the
roster row stays `specced`. Text-level: no probe, no compiler. Nine FIXes,
each in place, so lines 1 to 826 keep their numbers and every citation into
them holds its line.

- **SN-30's amendments.** They read in place and hold: `MAP.md:40-43` holds a
  manifest to constructor applications and literals; the literals are
  `t-lit-i` and `t-lit-s` (`lib/surface/syntax.chiral:34`); `party-of` is the
  one maker tying a party to a key (E385 SPEC `:223-224`); `m-insert` is last
  write wins (`lib/prelude/map.chiral:97`) and `m-insert-new` answers `none` at
  a present key (`:113`); `fnv1a-go` is refused under `(total)`
  (`shrednet-SN16.md:134`, F1t); `E350` homed its router's totality at `CK22`
  (E350 SPEC `:335`); a `route-next` walk recurses on the onward it rebuilds
  (`lib/prelude/route.chiral:30-34`); `CK22` and `CK29` are
  `checker-core-arc.md:222`, `:229`; FD-67's lines `records/findings.md:2330`
  and `:2379` sit in that row; FD-80 is `:3271`; `E381`'s SPEC rows K and M,
  §5 items 1 to 5 and its audit notes are `:74`, `:76`, `:416-432`,
  `:481-496`. The packet's catalog row equals `docs/elements/catalog.md:812`.
- **Citation truth.** FIX: `E357`'s SPEC reads `audited` after SN-27, which
  declared `r v k g` (`:191`), and `SN7`'s comment now reads *"r v k g the
  parts of the fields SN18 adds (decision 31)"*; §2's row said `draft` and
  quoted the retired comment (`:64`). FIX: `SN25` stands `specced`, `E401`,
  its design audited (`:74`); `SN20` stands `designed`, blocked on
  `records/author-calls.md:817` (`:75`). FIX: a `MarkDigest`'s `Bytes` field is
  E385 SPEC `:195`, so decision 10 cites `:195-201` (`:377`).
- **The earlier audits' fixes (§7, §9).** Hold: `E357` SPEC `:79`, `:185`,
  `:191-195`, §5 `:470-474`; `SN7` `:320-323`, `:337-341`, `:370-371`,
  `:401-415`; Shard 11 `attack-position.md:311-324`, Shard 6 `:131-134`; the
  arc's `:184`, `:186`, `:191`, `:193`, `:199`, `:200`, `:201`;
  `records/author-calls.md:620`, `:786`, `:793`, `:798`, `:814`, `:817`;
  `records/shrednet.md:107`, `:125`, `:152`, `:161`, `:170`; `SN17` `:121`,
  `:167`, `:240-241`, `:272`, `:276`, `:293-296`, `:366`, `:431-434`,
  `:467-469`; `SN19` `:207-215`, `:231`; `SN40` `:326-329`, `:336-337`; `SN1`
  `:255`, `:258`; `SN41` `:232-233`, `:242-243`; `SN42` `:285-286`, `:297`,
  `:301-308`; `SN16` `:379`; `SN8` `:253`; `SN10` `:249`; `SN12` `:324-326`;
  `SN13` `:257`, `:369`; FD-46, FD-53, FD-238, FD-241 at their lines; ledger
  `:170`, `:311`, `:594`, `:603`, `:634`; `kernel.chiral:785`.
- **Phantom feature.** None. No `Hop`, `Way`, router, hold or read exists in
  `lib/`, and `lib/protocol/shrednet/` does not exist yet.
- **Shape honesty.** The forks and the call stand. FIX, a claim the face does
  not make: decision 15 said `joined-gated` keeps *"one pair per grant"*;
  `hop-table-join-gated` conses its pair at the head and nothing refuses a
  second pair under an equal grant (E381 SPEC `:235-238`), so the gated router
  tries the latest join first and an earlier one when the latest's first link
  is gone. Decision 15 now says so (`:382`). No refusal is added: a gated
  route's first link can close, and with no removal a refused re-join would
  leave the dead route standing.
- **Decision discipline.** Decisions 10, 14 and 15 cite settled docs; the
  DEFERREDs (`SN20`, `SN22`, `SN25`, `SN29`, `E163`) are roster rows or minted.
  `SN20`'s router change stays pending on `:817` (§8).
- **Mint packet.** Band `UNASSIGNED`, correct; every `E#` named is minted.
  FIX: the dependencies name `E357`'s SPEC `audited` with `HopTable` binding
  `r v k g` (`:446-447`) and `SN25` as `E401` with `grant-crypto-form` and
  `grant-same` (`:448`; `shrednet-SN25.md:122-128`). FIX: the size no longer
  counts the four parameters or the re-typing ripple, which `E357` carries
  (`:495`, `:501`; §9 residue 1 discharged). The ledger row at
  `docs/elements/ledger.md:634` adds a parenthesis to `hop-table-hold` and
  omits §6's *"a digest held under other bytes refused at the hold"*; both are
  true, and the ledger is the session's.
- **Position sweep.** Shard 11's six rows and the three outside it hold.
  `joined` is bounded one row per party (decision 15). The grant compare the
  gated router calls is `E401`'s `grant-same` over `tag-eq`, constant in form
  (`shrednet-SN25.md:199`), and runs in the asker's own process as the
  timing row says.
- **Prior art.** SN-30's stand. For decision 15's refusal of a second
  declaration, FD-163 (`records/findings.md:5315`) pins GNU `as` and LLVM's
  MC refusing a label defined twice in one file, the same refusal over
  declared names. For the gated list's latest-first order no row was found:
  `grep` of `records/findings.md` headings for `shadow`, `most recent`,
  `newest`, `fallback` and `duplicate` matched FD-163 alone. Owed beside
  residue 7.

**Residue for the session, new.** (1) Phase 181 is claimed twice: `E387`'s
SPEC (`docs/elements/specs/E387-every-lambda-literal-lifted-global-SPEC.md:164`)
and `E401`'s SPEC (`:79`) each take `run_phase 181`. (2) The ledger row
`:634`, above. (3) Tier: REACH-MODEL and the walkthrough stay cited from
`.planning/`, as §9 named.

**For the author.** A second gated join for one party under an equal grant
shadows the first: the gated router tries the latest, and the earlier one
serves only once the latest's first link is gone. The open read refuses a
second row instead (decision 15). This is a default, not a ruling.

## 12. ⚑ Revisit SN-32, 2026-11-22: link ids against a network listener (`SN29` question 19)

⚑ Decision 11 gave the table one counter, `next-link`, for every link, so a
table that had made 65534 links made no more for its life. `SN29`'s design
audit found that limit reachable from outside once a tether listener faces
the network (`docs/arcs/parts/shrednet-SN29.md:311`, its FLAG at `:470-481`):
a stranger connecting and closing spends one id per accept, one accept per
wake, so the ids run out in about 70 minutes at the 64 ms tether beat
(65534 × 64 ms) and about 4.4 minutes at a 4 ms wake. After that the table
makes no link, declared tethers included, until the instance restarts. The
class is the flood (`docs/definitions/bug-classes.md:508`). Decision 11 was
settled by this row's design and audit and quotes no author, so it is open to
revisit by principle. Its rule, no id reused, holds; the single counter is
what moves (`records/shrednet.md` SN-32).

### The call

Two ranges, neither reused, and the frame's 16-bit slot unchanged.

| range | ids | taken by | named by another node |
|---|---|---|---|
| slot | 1 to 65534, `next-link` | a link another node's declared route may name as an onward step: a stream this node dials, at its first open, a bus it opens (⚑ §21) | yes, as an onward step in a frame's slot (E357 SPEC §5 `:471-474`) |
| local | 65535 up to `I64`'s largest value, a second counter | every other link; a link a listener accepts, stream or tether, is always here, and a dialed stream's relink (⚑ §21, `SN50` question 3) | never: `connection-open` refuses an onward id outside 1 to 65534 (`shrednet-SN7.md:337-341`) and `hop-view-next` answers that range alone (`E358` SPEC `:205`) |

The local range holds 9,223,372,036,854,710,273 ids, about 1.17 billion years
at one accept per 4 ms wake, and its counter refuses past the top, so the
table stays total. A stranger cycling a listener spends the local range alone.
The slot range is spent by this node's own opens. A first link's id still
crosses no wire, so a local id serves every local use: a connection's first
link, a joined route's first hop, a `peers-heard` entry, a `Heard` arrival
and a forward's source `(- 0 inbound)`.

An accepted link's id is fixed by the order peers and strangers connect, and
no deployment controls that order, so no declaration could rely on one under
the single counter either. The cost is that no route takes an onward step
onto a link this node accepted. A node a route passes through dials its next
step, which `E397`'s ring already does: each role accepts from one neighbour
and dials the other, and every onward step of A's route is a dialled link
(E397 SPEC `:215-220`).

### The recycled range, weighed and refused

The shape first weighed kept the slot range never reused and recycled the
accepted links' ids, since no declared route names a stranger's link. Each
path that holds a link id, against it:

| path | what holds the id | a recycled accepted range | the local range |
|---|---|---|---|
| `SN19`'s forwarding (`E397`) | a frame's `slot-next`, read by `hop-view-next` and looked up by `hop-table-link` (`shrednet-SN7.md:354`) | holds only with a forwarder check refusing the recycled ids, since they sit inside the slot's range | holds by type: no slot value reaches 65535 |
| `E381`'s heard peers | `peers-heard`, a party's digest to a stream link (`:310`), whose entries of absent links drop at the next insert (`:351-356`) | fails: a stale entry serves the next link given the id until an insert drops it, so a party heard on one stranger's link routes to another's | holds: an entry naming a closed link never serves |
| `SN17`'s asker's link test (`E391`) | the entry's link, fixed for its life (`shrednet-SN17.md:236`, `:750-754`, `:854`) | fails: a part from the link that takes the id passes the test and ends the fetch `mc-mismatch`, decision 14's liar widened to any stranger | holds |
| a connection | `Connection`'s `link` (`shrednet-SN7.md:329`), held by the program past its link's close; `connection-put` then answers the link gone (`:345-346`) | fails open: a put after the id is issued again queues the connection's parcel on the new link, a stranger's | holds: the put answers the link gone |
| heard entries and forward sources | `Heard`'s `link` in the table's FIFO (`shrednet-SN7.md:353`); a closed link's sources `(- 0 id)` drained at its close (`:892-897`) | fails without a purge of the FIFO at the close: a forward from an entry heard on the closed link takes the new link's source past item 2's live test (`:878-882`) | holds: item 2 answers no such link |
| `E397`'s replay cache | `held` and `dropped`, maps keyed by inbound link (`shrednet-SN19.md:189-193`; E397 SPEC `:172`) | merges two links' counts under one key | holds for naming; the maps' bound moves (residue 4) |

The table could purge the entries it owns at a close. A connection and an
asker's entry are linear values the program holds, which no close reaches, so
a recycled id needs a generation beside it to stay safe, and an id with a
generation no slot carries is an id in the local range.

### Against the three options of question 19

- **(a) Keep the limit, restart to recover.** Leaves a stranger a permanent
  denial in about 70 minutes, and a restart drops every link.
  The hardened default refuses it.
- **(b) Pace accepts per listener.** Slows the drain and does not stop it, and
  a paced listener delays a declared peer's connect as much as a stranger's,
  since an accept tells the two apart by nothing (`shrednet-SN29.md:346`).
- **(c) A wider slot or a reuse rule.** A wider slot changes the frame
  (`E354`'s codec, `E358`'s refinement) and every other node's onward ids to
  close a drain that only accepted links cause, and no accepted link is ever
  named. A reuse rule is the recycled range above. The local range takes
  (c)'s inexhaustible count for the one class that drains, and the wire is
  unchanged.

**Written in place,** line counts held: the status (`:8`), the section list
(`:17`) and decision 11 (`:378`).

**Prior art.** Tor splits a channel's circuit ids by who opened the channel,
`TORCREATE:77 "whichever node initiated the connection MUST set its MSB to 1,"`
and the other side clears it, so the two ends never pick one id; it reuses
ids, chosen `TORCREATE:84 "from among the available unused values."`, which
is safe there because a CircID is `TORCELLFMT:67 "a channel-local identifier."`
and a circuit is torn down at both of its ends together. No teardown reaches
another node's declared route here, which is why the slot range is never
reused. QUIC numbers a connection's ids in one rising sequence,
`RFC9000:1345 "each newly issued connection ID MUST increase by 1."`, the
never-reused wide counter the local range is. All three pins are FD-53's
(`records/findings.md:1403`). The recycled range's failure is the class
FD-237 found in `SO_PEERCRED`: a number held past its object's end names
another process once the number is reused, and `SO_PEERPIDFD` closes the
window by holding the object (`records/findings.md:6755`). TCP's TIME-WAIT
quarantine before a connection's tuple is reused (RFC 9293) and POSIX's
lowest-numbered descriptor reuse are unpinned and owed. Queries of
`records/findings.md` for `TIME_WAIT` (a kernel pin list alone, `:6798`),
`TIME-WAIT`, `fd reuse`, `descriptor reuse`, `use after close`, `stale handle`
and `incarnation` matched nothing on the question.

**Residue, for each element's revisit.**

1. **Discharged, SN-33** (E357 SPEC §15, `:1443`): `E357`'s SPEC: the table gains the local range's counter beside `next-link`
   (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:191`),
   starting at 65535; the stream and tether makers (`:193`) take the range
   from their caller, the slot range refusing outside 1 to 65534 as now and
   the local range only past the top; §5's named limit (`:466-474`) and the
   sources sentence (`:937`) re-read against it. Gate rows: links accepted
   past 65534 while `next-link` stays where it was and a dialled link is still
   made; a closed local id never issued again. Mutants: an accepted link
   taking `next-link`; a closed local id issued again. `SN7`'s decision 33's
   accepted stream link, in the bus pair, takes a local id.
2. `E381`'s SPEC: no type moves. `Hop`'s and `Way`'s `link` fields are `I64`
   and hold a local id; the `peers-heard` drop stands on decision 11 as
   amended. A grep of the SPEC for `65534`, `next-link` and `reused` finds
   nothing to re-point.
3. `E391`'s SPEC: none. The asker's link test compares ids, and never-reuse
   holds in both ranges.
4. **Discharged, SN-36:** `E397`'s SPEC: `ReplayCache`'s `held` and `dropped` (`:172`) were bounded
   at *"one entry per link id ever made, 65534"* (`:378-379`); a stranger
   cycling accepts and sending one hop that drops on each link now adds a key
   per accept, so the cache removes or folds the entries of links the table
   no longer holds, as `peers-heard` drops entries of absent links
   (`shrednet-SN18.md:351-356`), with a gate row and a mutant. R1's ids
   (`:215-220`, `:324-325`): at A, link 1 to B and 65535 from C; at B, 65535
   from A and 1 to C; at C, 1 to A and 65535 from B, so A's route is
   `(1 1 1)` and B logs `sent 1`.
5. **Discharged, SN-39:** `E379`'s SPEC: `stream-link-accept` takes the local range
   (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:186-192`).
6. **Discharged by `SN29`'s revisit** (`shrednet-SN29.md:311`, question 19 RESOLVED): `SN29`: question 19 is answered by decision 11 as amended, and its
   `pipeline-audit` re-runs. It applies the rule to its tether opens: under
   M2 no other node names a tether's id at any open (question 16,
   `shrednet-SN29.md:308`), so a tether open takes a local id, which takes
   the reconnect drain off the slot range. That drain is about 45 days at one
   drop a minute (`:477-478`) and about 76 hours for a peer that drops each
   link just past the 64-beat silence bound, after which question 7's backoff
   resets (`:299-300`), one id per about 4.2 s. M2's declared band and
   `next-link` starting at `D + 1` (`:191-193`) are its fork's to re-read;
   Fork 2's `:201-202` and the position row `:347` re-point.
7. The session: `E357`'s and `E381`'s catalog and ledger rows carry no 65534
   life (grep of both files), so none moves.

Next step: `pipeline-audit` re-audits this design at DESIGN level, then
`SN7`'s, `E357`'s and `E397`'s revisits take residue 1 and 4; residue 1, 4, 5 and 6 are taken (§14).

## 13. ⚑ Revisit SN-42, 2026-11-22: a route by party for `SN21`'s step 0 (`E402`)

⚑ The design gave the router one request, a `(Mark v)`, and two folds over
it, open and gated (§5, `:317-330`). `E402`'s SPEC draft found that `SN21`'s
step 0, `hop-table-route-party` (`docs/arcs/parts/shrednet-SN21.md:248-252`,
decision 16 at `:286`), cannot call `hop-table-way`: the bus, tether and peer
arms sit in one def whose request is a `(Mark v)` and whose `w-held` arm reads
it, and a top-level def never unfolds (`CK64`), so `E402`'s append to
`hop-table.chiral` would copy those three arms, about 50 lines, and carry a
`(Party k)` that no arm reads
(`docs/elements/specs/E402-signpost-fourth-verb-partys-current-SPEC.md:76-78`,
`:403-418`, residue `:634-642`). Two homes for one arm logic is the defect;
a request read by nothing is a second.

**The amendment.** This element owns the route by party, and the three arms
are one def:

- `hop-table-way-any`: one `(Way r k)` and the table, no request, answering
  `HopTableRouted` with `rest` `nil`. `w-held` answers `none`; `w-bus`,
  `w-tether` and `w-peer` are the arms §5 describes, decision 4 unchanged, no
  `joined-gated` read.
- `hop-table-way`: `w-held` as §5; every other way through `hop-table-way-any`.
- `hop-table-route-party`: a `(Party k)` P, the table and the ways, the fold
  of `hop-table-route` (first served wins, `rest` the ways after it, none
  serving `none` with `rest` `nil`). `w-held` is skipped: a party's current
  value is read from its floor, no route (`SN21` R1). `w-peer m` is skipped
  unless the digests of `party-mark k m` and `party-mark k P` are equal by
  `E385`'s `mark-digest-same` (E385 SPEC `:247`); so the party selects, and a policy that lists
  several peers routes each party only to its own. Every other way, and a
  matching `w-peer`, goes through `hop-table-way-any`.

`hop-table-route-gated` is untouched: its arms differ on every way but
`w-held` (decision 5), so it shares nothing with `hop-table-way-any`.

**Weighed.** (1) `E381` factors the arms and `E402` appends only the fold:
the arm logic has one home, but the fold of `hop-table-route` is then written
twice, once per element, and `E402` still edits another element's module
under `E357`'s C3 census. (2) `E381` owns the route by party over the shared
def: every def that cases `peers-heard` and `joined` stays in this element,
Phase 180 gates the route by party when `E381` lands, and `E402` appends
nothing to `hop-table.chiral`. (2) is taken. The name is `SN21` decision 20's,
grepped free by `E402` (`:82`); `hop-table-way-any` greps free at the working
tree (`git grep -w`), under `E357`'s prefix like its siblings (decision 13).

**What it changes downstream, residue.**

1. `E381`'s SPEC carries the three defs, a gate row and two mutants (its §9).
2. **Discharged, SN-45** (E402 SPEC §6, audited §7): `E402`'s SPEC: Step 5 drops (no append to `hop-table.chiral`); Step 0's
   confirmation reads `E381`'s SPEC §9; its gate rows R1, K28 and K29 move to
   `E381`'s G16, M23 and M5; the §2 rows on `hop-table-way`, the unread party,
   the append against `E381` and C3 re-read; the constraint "the party read
   by no arm" and residue 1 and 2 close. Owed by a `revisit` of `E402`'s SPEC
   with this row as trigger.
3. **Discharged, SN-45:** `SN21`: decision 16 (`:286`), the face's append line (`:315`), the mint
   note (`:401`), the gate note (`:430`) and residue at `:482`, `:624`,
   `:658`, `:678`, `:700` name `hop-table-route-party` as `E402`'s append;
   it is `E381`'s. Owed by `SN21`'s next revisit.
4. The catalog and ledger rows of `E381` name the route by party and the
   shared def (`docs/elements/catalog.md:812`, `docs/elements/ledger.md:634`),
   as does the packet (`:454`, `:457`).

**Prior art.** No `FD` row pins a router whose lookup by key and lookup by
peer share one arm set: a grep of `records/findings.md` for `FindPeer`,
`find_peer`, `peer routing`, `content routing` and `FindProviders` found none
on point. libp2p's split of content routing from peer routing over one table
is the nearest public shape, unpinned; owed `research`.

Next step: `pipeline-audit` re-audits this design at DESIGN level with §12,
then `E381`'s SPEC at §9, then `E402`'s revisit takes residue 2.

## 14. Design re-audit, 2026-11-22, after SN-32 and SN-42

**PASS.** No author-tier FLAG. `E381` is minted, so nothing is minted and the
roster row stays `specced`. Text-level: no probe, no compiler. Eleven FIXes,
each in place, so lines 1 to 1124 keep their numbers and every citation into
them holds its line.

- **Citation truth.** §12 reads in place: `E357` SPEC `:191`, `:193` (the
  makers at `(slot Bool)`, the local range refusing only at `I64`'s top),
  §5's limit `:466-474` and the sources sentence `:937`; `SN7` `:329`,
  `:337-341`, `:345-346`, `:353-354`, `:878-882`, `:892-897`; `E358` SPEC
  `:205`, `hop-view-next` refined to 1 to 65534; `SN29` `:191-193`,
  `:201-202`, `:299-300`, `:308`, `:311`, `:346-347`, FLAG `:470-481`;
  `bug-classes.md:508`; `SN17` `:236`, `:750-754`, `:854`; `SN19` `:189-193`;
  `E397` SPEC `:172`, `:215-220`, `:324-325`, `:378-379`; `E379` SPEC
  `:186-192`; FD-53's Tor and QUIC pins `records/findings.md:1403`, FD-237
  `:6755`, `:6798`. The local range's count, 9,223,372,036,854,710,273, is
  `I64`'s top less 65534, and the four drain figures hold (65534 × 64 ms,
  × 4 ms, × 1 min, × 4.2 s). §13 reads in place: `SN21` `:248-252`, `:286`;
  `CK64` (`checker-core-arc.md:682`); `E357`'s C3 (`:1094`); `E402` `:82`;
  `party-mark` and `mark-digest-same` generic in `l` (E385 SPEC `:232`,
  `:247`). FIX: §13 now cites `mark-digest-same` (`:1083`). FIX: §2's link-id
  row named one counter and the 65534 life; it reads the two counters
  (`:69`). FIX: `E385`'s and `E401`'s SPECs read `audited` (`:73`, `:74`).
- **Phantom feature.** None. `git grep -w` finds no `hop-table-way-any`,
  `hop-table-route-party`, `Hop`, `Way` or router in tracked source, and
  `lib/protocol/shrednet/` holds no router.
- **Shape honesty.** The forks and the call stand. §12's two ranges are one
  shape weighed against the recycled range and question 19's three options,
  each distinct. §13's two placements are distinct, and (2) holds: `E402`'s
  audited SPEC calls `hop-table-route-party` as §13 writes it and appends
  nothing (E402 SPEC `:75-77`, `:410`). FIX: decision 7 and §6's elements
  said *"either router"* and *"the two routers"*; there are three, and the
  bus-last claim holds of the party router, whose routes are `joined`'s, read
  through the same check, or one step (`:374`, `:443`).
- **Decision discipline.** Decision 11 as amended cites settled docs and quotes
  no author, so the revisit was open to it. Every DEFERRED (`SN20`, `SN22`,
  `SN25`, `SN29`, `E163`) is a roster row or minted. `SN20`'s change stays
  pending on `records/author-calls.md:817` (§8).
- **Mint packet.** Band `UNASSIGNED`; every `E#` named is minted. The packet's
  catalog row equals `docs/elements/catalog.md:812`, the route by party and
  the shared def included, and the ledger row `:634` names both. FIX: the gate
  rows and mutants named nothing for the route by party; G13's line and the
  mutants' line now name the SPEC's G16, M23, M24 and M5's move (`:486`,
  `:493`). FIX: the size counts three routers and the shared def, about 345
  lines in `hop-table.chiral` and 770 in all (`:494-496`).
- **Position sweep.** Shard 11's six rows and the three outside it hold. The
  route by party is a lookup keyed by the same party digests under the same
  order; its match compares two digests whole by `mark-digest-same`, so a
  crafted party at a listed peer's digest is the insecure mark's limit already
  named (FD-238), and no class is added. The local range adds none: it is
  never in a slot, and its counter refuses at the top.
- **Residue.** FIX: §12's residue 1, 4, 5 and 6 are taken, by SN-33, SN-36,
  SN-39 and `SN29`'s revisit (`shrednet-SN29.md:311`); they read discharged
  (`:1013`, `:1029`, `:1038`, `:1040`, `:1054`). FIX: §13's residue 2 and 3
  are taken by SN-45 (`records/shrednet.md:413`) and read discharged
  (`:1103`, `:1109`). §12 residue 2 holds: the SPEC names no `65534`,
  `next-link` or reuse, and its subject's makers take the slot argument at
  the SPEC's own re-audit.
- **Prior art.** §12's Tor, QUIC and `SO_PEERCRED` pins hold. TCP's TIME-WAIT
  and POSIX descriptor reuse stay owed (queries in §12). §13's libp2p split of
  content routing from peer routing stays unpinned: a `grep -i` of
  `records/findings.md` for `libp2p` and `kademlia` matched nothing. Owed
  beside residue 7.

**For the author.** Nothing new. The defaults named in §9, §10 and §11 stand.

Next step: `pipeline-audit` re-audits `E381`'s SPEC at §9.

## 15. ⚑ Revisit SN-49, 2026-11-22: `SN20` minted `E405`, the publish default ruled

**AMEND.** Trigger: `SN20` minted `E405` (commit `dd731632`;
`docs/arcs/parts/shrednet-SN20.md`; `records/shrednet.md` SN-48), carrying
`records/author-calls.md:817`, ruled (b): a node publishes no holdings summary
unless a setting turns it on. The ruling's subject is that default alone. It
lifts the block §8 and decision 8 named, so `SN20`'s residue 1 and 8
(`shrednet-SN20.md:545-548`, `:567-570`) land here. The forks R1, F1, G1, P-b,
decisions 1 to 7 and 9 to 15, and every other part of the face stand.

- **Decision 8, the seam.** `SN20` decision 11 (`:323`) puts the check in
  *"`hop-table-route`'s `w-peer m` arm"* and says it is one, in one arm. Since
  §13 that arm's body is `hop-table-way-any`, which takes no request and is
  shared with the route by party, so a check there could not read the
  requested mark and would reach the party route too. The check sits in
  `hop-table-way`'s `w-peer m` branch, before its call of
  `hop-table-way-any`: a summary held at the digest of `party-mark k m` for
  which `holdings-summary-claims` of the request's digest is `false` answers
  `none` with `rest` `nil`, and the fold goes on. One check, one arm, as
  `E405`'s design states; *"one check per arm"* is withdrawn. With no summary
  held the branch calls `hop-table-way-any` as it did, which on the canonical
  setting (`E405` decision 3, `holdings-summary-publish-canon` `false`) is
  every `w-peer` way's path. The route by party asks for a party and no
  value, so it reads none; the gated router reads none (`SN20` decision 11).
- **The fields.** `HopTable` gains two, after `joined-gated`, unrestricted:
  `summaries (Map (MarkDigest k) (HoldingsSummary v k))`, keyed as every
  party map is, by the party mark's digest under `mark-digest-cmp`, where
  `SN20`'s face wrote `(Map (Mark k) …)`; and `own-summary (Maybe (Mark v))`,
  the mark `SN20` decision 13 records for the signpost, `none` until a
  publish holds one. An empty table's are `mtip` and `none`. Every `hop-table`
  case and constructor of `E357`'s three modules and samples binds six where
  §10 counted four.
- **The defs**, generic in `l p B r v k g` unless named, the table threaded:
  - `hop-table-hear-summary`, a `(Party k)` P, `Bytes` and the table, to
    `HopTableSummaryR`: `holdings-summary-dec` with P's digest expected; a
    refusal answers `hop-table-summary-refused` with the read and the table
    unchanged (`SN20` decision 12, a summary naming another party among the
    refusals); else the entries whose party is in neither `peers-heard` nor
    `joined` are dropped, then an entry at P's digest is replaced, else
    `hop-table-summary-full` when the count is at `peers-heard-room`, else
    inserted, `hop-table-summary-heard`. `peers-heard` and `joined` are
    fields, so the drop is pure, no `hop-table-link` call. ⚑ *Said until
    SN-57 (`docs/arcs/parts/shrednet-SN20.md` §11) and SN-58 (E381 SPEC §13):*
    the hear now tests the party first, refusing with
    `hop-table-summary-unread` a summary for a joined party or one not in
    `peers-heard`, and drops entries by that same test, so the map is bounded
    by `peers-heard`'s room and `hop-table-summary-full` is withdrawn.
  - `hop-table-publish-summary`, at `v` = `mark-crypto-form` as
    `hop-table-hold` is, a `Bool` the node's setting, a `(Party k)` the
    node's own, and the table, to `HopTablePublishR`: `false` answers
    `hop-table-publish-off` with the table as it was, nothing held and
    `own-summary` untouched (`SN20` decision 13); `true` builds over
    `held`'s digests listed by `m-fold` in ascending order, the hold's order
    for the salt (`SN20` decision 9); a build past the ceiling answers
    `hop-table-publish-none`; else the encoding goes through `hop-table-hold`,
    whose refusal answers `hop-table-publish-refused` with the mark and
    `own-summary` untouched, and whose ok sets `own-summary` and answers
    `hop-table-published` with the mark.
  - `hop-table-own-summary`, the table, to `HopTableOwnR`,
    `hop-table-own (mark (Maybe (Mark v)))`: decision 30's one-query form
    (`docs/arcs/parts/shrednet-SN7.md:957`), since `E357`'s C3 keeps every
    case of the table in its three files and the signpost's maker
    (`E402` decision 17, `holdings-summary`) sits outside them.
- **Where this departs from `SN20`'s face, named for `E405`'s SPEC** (the
  face is *"for the SPEC to fix"*, `shrednet-SN20.md:361`). (1) The publish
  takes the node's own `(Party k)`: `holdings-summary-build` takes a party
  digest and the table holds no party of its own. (2) Decision 13's recorded
  mark needs a field and a reader; the face named neither. (3) The face binds
  one form `l` to the summary's party digest and to the marks it claims. The
  table holds parties at `k` and marks at `v`, two indices that differ in the
  subject (`party-crypto-form`, `mark-crypto-form`; `E381`'s SPEC X2 refuses a hold at `v` = `party-crypto-form`, E381 SPEC `:273-275`), so `holdings-summary-dec` with a `(MarkDigest k)` and
  `holdings-summary-claims` with a `(MarkDigest v)` cannot both hold of one
  `(HoldingsSummary l)`. This design types the field `(HoldingsSummary v k)`:
  the marks at the first index, the party at the second, as `Way` takes
  `r k` (build from a `(MarkDigest k)` and a `(List (MarkDigest v))`, decode
  with a `(MarkDigest k)` to a `(HoldingsSummaryRead v k)`, claims over a
  `(MarkDigest v)`). (1) and (2) are the face's to fix at `E405`'s SPEC; (3) is not: it moves `SN20`'s RESOLVED decision 16 (`shrednet-SN20.md:328`, one index, the module's own constant, `alg` at `(MarkAlg l)`) and decision 10 (`:322`), whose `mark-digest-of` answers at `mark-crypto-form` (E385 SPEC `:265`) where the party sits at `party-crypto-form` (`E391`'s `party-digest-of`, E391 SPEC `:789`).
  A SPEC that re-decides a design's settled shape fails the SPEC charter's check 2, so a revisit of `SN20` with this section as trigger takes (3) before `E405`'s SPEC (§16).
  ⚑ *Said until the re-audit of 2026-11-22: "`E405`'s SPEC takes the second index … or returns the face to a revisit of `SN20`"*
  Nothing else in `E405`'s design moves.
- **Gate, for the SPEC:** `SN20`'s router rows R1 to R7 (`:517-522`) run in
  Phase 180, since they need the table: R1 to R3 a skip by a denying summary,
  a peer with none served, a claiming summary not moved ahead; R4 the gated
  router and the route by party reading none; R5 a summary for another party
  refused, R6 the drop; R7 the publish off and on, `own-summary` read through
  `hop-table-own-summary`. A mutant that puts the check in
  `hop-table-way-any` reddens the party route's row, which holds the check to
  one arm.
- **Build order:** after `E405`; `hop-table.chiral` imports
  `protocol/shrednet/holdings-summary`. `E405` is now a build dependency,
  where §6 listed `SN20` among follow-ons.
- **Size:** about 80 lines more in `hop-table.chiral`, 60 in the subject, 40
  in the judge.
- **Position.** No class added on the router's side. `summaries`' room, the
  drop before it, and the test's timing are `SN20`'s Shard 11 rows at
  `summaries` (`shrednet-SN20.md:462-469`); the asker's want reaching each
  peer with no summary held is the row the ruling accepts, carried into
  `docs/banks/attack-position.md`'s copy by this run.
- **Prior art.** Squid consults a peer's digest per request when it picks a
  neighbour, the request in hand, the one-arm placement; that lookup site in
  Squid's source is unpinned (a grep of the five `SQ*` pins for
  `peerDigestLookup` and `neighborsDigestSelect` matched nothing). FD-242 pins
  the digest's generation and fetch. Owed `research` if the lookup is cited.

Written in place: status `:8` `draft`, `:17`, §2's summary row `:75`, the
face `:312`, the `w-peer` arm `:326`, decision 8 `:375`, §6's dependencies
`:449`, §8's paragraph `:651-656`. Lines 1 to 1193 keep their numbers. Not changed: the mint packet's
rows (`:454`, `:457`), which record the mint; the live rows
`docs/elements/catalog.md:812` and `docs/elements/ledger.md:634` name the
router side.

Next step: `pipeline-audit` re-audits this design at §15, then `E381`'s SPEC
at its §11; a revisit of `SN20` takes (3) above before `E405`'s SPEC (§16).

## 16. Design re-audit, 2026-11-22, after SN-49

**PASS.** No author-tier FLAG. `E381` is minted, so nothing is minted and the
roster row stays `specced`; status `:8` returns to `audited`. Text-level: no
probe, no compiler. Eleven FIXes, each in place, so lines 1 to 1302 keep their
numbers and every citation into them holds its line.

- **Citation truth.** §15 reads in place: `SN20` decision 11 `:323`, 12
  `:324`, 13 `:325`, 9 `:321`, 3 `:315`, the face `:361`, residue 1 and 8
  `:545-548`, `:567-570`; `SN7` decision 30 `:957`; `E402` decision 17 at
  `SN21` `:287`, the signpost's field `(Maybe (Mark mark-crypto-form))` (E402
  SPEC `:188`), which `own-summary` at `v` = `mark-crypto-form` fills;
  `m-fold`, ascending (`lib/prelude/map.chiral:160-168`); `mtip` (`:20`);
  `party-mark` and `mark-digest-cmp` generic in `l` (E385 SPEC `:232`,
  `:658`); the bank's third row (`docs/banks/attack-position.md:498`);
  `records/author-calls.md:817` ruled (b). FIX: `SN20`'s router rows are
  `:517-522`, and its Shard 11 rows `:462-469` (`:1270`, `:1285`). FIX: *"the
  SPEC's X2"* named no SPEC; it is `E381`'s, a hold at `v` =
  `party-crypto-form` refused (E381 SPEC `:273-275`) (`:1260`).
- **Phantom feature.** None. `lib/protocol/shrednet/` holds neither
  `hop-table.chiral` nor `holdings-summary.chiral`; `summaries`,
  `own-summary` and the three defs are unbuilt and `E405` has no SPEC.
- **Shape honesty.** The forks stand. §15's one placement is argued against
  the only other site, `hop-table-way-any`, which takes no request (§13,
  `:1073-1077`; E381 SPEC `:209-218`). FIX: §3 counted four fields and §6's
  elements read *"the table's four fields"*; both now name §15's two
  (`:161`, `:442`).
- **Decision discipline.** Decision 8 cites `SN20` decision 11 and the
  ruling, both settled. FIX: §15 left the second index to *"`E405`'s SPEC
  … or"* a revisit of `SN20`. It moves `SN20`'s RESOLVED decisions 16 and
  10, and a SPEC re-deciding a design's settled shape fails the SPEC
  charter's check 2, so §15 now routes (3) through a revisit of `SN20` before
  that SPEC, and the next step says so (`:1266-1268`, `:1302`).
- **Mint packet.** Band `UNASSIGNED`; every `E#` named is minted; the live
  catalog row `:812` names the summaries. FIX: the gate rows, mutants and size
  named nothing of §15; they now name G17 to G20, M25 to M30 with M27 the
  one-arm mutant, and about 180 lines more (`:486`, `:493`, `:501`).
- **Position sweep.** Shard 11's rows and the three outside it hold, with
  `SN20`'s Shard 11 rows at `summaries` and the bank's third row carrying the
  summary's classes. FIX: the hash-order row said the router never iterates a
  map; the publish and the hear walk maps by `m-fold`, an order fixed by the
  key set (`:407`). No class is added.
- **Prior art.** §15's Squid placement stays unpinned at the lookup site;
  FD-242 (`records/findings.md:6852`) pins generation and fetch. Owed
  `research` only if the lookup is cited.

**For `SN20`, a finding for its revisit.** The two indices conflict with
`SN20` as written. Its face binds one `l` to the party digest and to the
claimed marks (`shrednet-SN20.md:361-386`); decision 16 (`:328`) makes
`HoldingsSummary` one-indexed, its form the module's own
`holdings-summary-crypto-form` and its `alg` a `(MarkAlg l)`; decision 10
(`:322`) reads the party digest by `mark-digest-of`, which answers at
`mark-crypto-form` (E385 SPEC `:265`), while a party digest sits at
`party-crypto-form` and is read by `E391`'s `party-digest-of` (E391 SPEC
`:789`), a def at that constant alone. A two-index face over `v` and `k`
has to say what becomes of `holdings-summary-crypto-form`, which index the
`alg` takes, and how a decoder generic in `k` reads the party bytes, either a
parse generic in the form or a compare against the expected digest's bytes.
`E381`'s SPEC Step 0 already stops on a one-index face (E381 SPEC
`:795-805`).

Next step: a `revisit` of `SN20` with §15 (3) and this finding as trigger,
then `pipeline-audit` re-audits `E381`'s SPEC at its §11. ⚑ The `SN20` revisit has landed: two indices, `HoldingsSummary v k` (`records/shrednet.md` SN-51, `shrednet-SN20.md` §9, §10).

## 17. ⚑ Revisit SN-55, 2026-11-22: FD-247, the prior art on routing tables and their eclipse

**AMEND.** Trigger: FD-247 (`records/findings.md:6920`), the research §13
(`:1117-1121`) and §14 owed: libp2p's Kademlia DHT, circuit relay v2,
Reticulum's path table, and Prünster et al.'s eclipse attack on IPFS. It
agrees with decision 4's order, decision 15, the room's refusal past its bound
with closed links dropped first, and §13's one arm set. It disagrees in two
places and names a third. Each was read against this file before relying on
it: the `w-peer` arm `:324-326`, decision 4 `:371`, decision 11 `:378`,
decision 15 `:382`, the room `:349-355`, the position's line `:420-423`,
decision 8 `:375`. R1, F1, G1, P-b, decisions 1 to 3, 5 to 7 and 9 to 15, and
every other part of the face stand.

- **Decision 4's fall-through (FD-247 item 4(b)).** As written, `w-peer m`
  served the joined route when its first link was present, and otherwise the
  heard adjacency. A first link drops through a peer, a partition, the silence
  bound (`docs/banks/attack-position.md:539`) or, once `SN30` seals frames, a
  stranger's forgeries reaching the count that closes the connection
  (`records/author-calls.md:822`). Decision 11 gives a re-opened link a
  new id and decision 15 refuses a second declaration, so after one drop any
  neighbour announcing `m` took the party's traffic until the table was
  rebuilt, or, for a tether, until `SN29`'s relink (`shrednet-SN29.md:191-201`,
  decision 6 at `:298`) re-pointed the route. That is the displacement the
  eclipse attack used (PRUNSTER22:405, :832), and decision 4's own reason
  refuses it. Weighed: (a) the fall-through, capture by any announcer while the
  link is down; (b) a joined party never served from `peers-heard`, its way
  answering `none` while the first link is absent and the fold going on, which
  is libp2p's shipped fix (PRUNSTER22:1253-1254, disconnected peers remembered
  and reconnected), the joined entry standing and `SN29`'s relink the
  reconnect. (b) is taken: the canonical profile is the most hardened
  (`records/author-calls.md:605`, `:612`) and capture is no hardened option,
  so no author call. No setting restores (a): in the `insecure` form it would
  configure capture. `SN33`'s key binding is the upgrade that may admit a
  heard adjacency for a joined party in place, since a key-bound heard party
  is the party. Written at the arm (`:325-326`) and decision 4 (`:371`).
- **Room-filling (FD-247 item 4(d)).** The position called a neighbour filling
  `peers-heard`'s room a limit of the `insecure` form, closed by `SN33`. The
  prior art says otherwise: binding stops impersonation, and room-filling is
  Sybil, which stays cheap with keys bound (PRUNSTER22:1176, :1188-1194). The
  shipped defences are admission only after an exchange the node started
  (KADDHTGO:608), a per-source cap (PRUNSTER22:1291, three per host;
  KBUCKETDIV:28-29), and the live old entry kept (KADEMLIA02:193). In this
  tree's terms `hop-table-hear-peer` gains three tests, after its drop of
  closed links' entries:
  1. **Dialed only.** `hop-table-dialed` of the link answers `true`: a present
     `nl-stream` whose maker recorded that this node dialed it, at
     `stream-origin-dial` (a first open, slot range) or `stream-origin-redial`
     (a relink, local range), never at `stream-origin-accept` (E357 SPEC
     `:193`, `:198`, §17). The node chose the peer and the dial completed,
     libp2p's queried-peers-only rule. ⚑ §21, *said until 2026-11-22: a present `nl-stream` in the slot range, `node-link-stream` at `slot` `true` (E357 SPEC `:193`), an accept in the local range (`:1536`; `shrednet-SN14.md:283`)*
  2. **One party per link.** A link has one far end. A node speaking for
     several parties is reached by joined routes.
  3. **The first live entry stands.** A party live on one link and heard on
     another keeps its entry, Kademlia's rule and decision 15's stance; once
     its link closes the drop removes the entry and the party is heard on its
     new link. E381 SPEC `:239-242` replaced the entry; that is withdrawn.

  The room then fills only as far as this node's own dials, one entry each,
  and a stranger on a listener enters nothing. The cost: a peer that only
  connects in is reached by no `w-peer` way until this node dials it or
  declares a route to it, libp2p's inbound peers likewise staying out of the
  table until queried. Weighed and refused: admitting accepted streams under a
  per-link cap, since a stream accept has no room (`shrednet-SN14.md:360`, the
  program sets the pace), so a stranger reconnecting bounds nothing and can
  claim any party not declared here. A room split by direction, outbound slots
  the node chooses beside inbound ones (Heilman et al.'s Bitcoin defence, which
  FD-247 lists as not consulted), restores reach to inbound peers and gives
  strangers the inbound share; owed `research` if a profile ever asks for it.
  The hardened option is plain, so no author call. Written at the hear
  (`:348`) and the position (`:420-423`).
- **SN-49's check over a joined route (FD-247 item 4(f)).** The check ran in
  `hop-table-way`'s `w-peer m` branch ahead of the joined route, so a heard
  summary denying `m` skipped `m`'s declared route. A summary's party is
  self-asserted until `SN33` (`shrednet-SN20.md:486`), and the prior art honours
  a negative claim only from the claimant over an authenticated stream
  (BITSWAP12:183, LP2PKAD:339). It was denial and never capture (`SN20` R-a,
  `shrednet-SN20.md:198-205`), the one place a heard input overrode a
  declaration. Taken, FD-247's second option: the check reads `summaries` only
  when `joined` holds no entry at `m`'s digest, so it skips a heard adjacency
  alone. The cost is one wasted ask and its retry for a joined party lacking
  the value, the cost decision 8 already accepts. `SN33`'s signing may extend
  the check to joined parties in place. Written at the arm (`:326`) and
  decision 8 (`:375`).

**What `E381`'s SPEC must carry** (owed by a `revisit` of that SPEC with this
row as trigger; this run does not edit it):

1. Step 2's `hop-table-way-any` `w-peer` arm (E381 SPEC `:214`): a hit in
   `joined` whose first link is absent answers `none`; `peers-heard` is read
   only on a miss in `joined`.
2. `hop-table-way`'s `w-peer` branch (E381 SPEC `:218`, §11 `:760-764`):
   `summaries` read only on a miss in `joined`.
3. `hop-table-hear-peer` (E381 SPEC `:239-242`): after the drop, the
   slot-range stream test, the one-party-per-link test and the live-entry test
   in place of *"an entry already at the digest replaced"*; its sum gains a
   refusal arm, the table unchanged, named against `E342`.
4. The gate rows and mutants §6 now lists (`:486`, `:493`): G3, G16, G9, G13
   and the summary rows, five mutants. About 45 lines (`:501`).

**Residue, named for homing.**

1. A joined route whose first hop is a dialed stream stays down after a drop
   until the table is rebuilt: `SN29`'s relink covers tethers, and no row
   re-opens a stream and relinks it. The denial is the price (b) accepts; a
   stream relink beside the tether's is unhomed.
2. A revisit of `SN20`: decision 11 (`shrednet-SN20.md:323`) reads
   `summaries` at every `w-peer m`; it now reads them for a party nothing
   joined. R1's fixture must take an unjoined party, and R6's drop
   (`:517-522`) keeps summaries for joined parties that no arm reads, so
   whether `hop-table-hear-summary` refuses a joined party's summary is that
   revisit's.
3. `SN33`'s design: the heard adjacency and the summary check may reach a
   joined party once the heard party and its summary are key-bound
   (decisions 4, 8).
4. `SN29` decision 15 (`shrednet-SN29.md:307`) holds, now also while a
   tether is down.

**Position.** The outside-shard line on peer capture is amended in place
(`:418-424`). [[banks/attack-position]] gains the classes at its end and its
tether-capture row (`docs/banks/attack-position.md:546`) is amended in place.

**Prior art.** FD-247, thirteen pins; `BITSWAP12` reused. Not pinned: S/Kademlia
itself and Heilman et al.'s Bitcoin eclipse paper, FD-247's not-consulted
list; neither is cited for a claim here.

Written in place: `:17`, the `w-peer` arm `:325-326`, the hear `:348`,
decision 4 `:371`, decision 8 `:375`, the position `:420-423`, §6's gate rows
`:486`, mutants `:493` and size `:501`. Lines 1 to 1366 keep their numbers.

Next step: `pipeline-audit` re-audits this design at §17, then a `revisit` of
`E381`'s SPEC carries the four items above, then a `revisit` of `SN20` takes
residue 2.

## 18. Design re-audit, 2026-11-22, after SN-55

**PASS.** No author-tier FLAG. `E381` is minted, so nothing is minted and the
roster row stays `specced`; status `:8` stays `audited`. Text-level: no probe,
no compiler. Two FIXes, each in place, so lines 1 to 1366 keep their numbers.

- **Citation truth.** §17 reads in place: FD-247 items 3, 4(b), 4(d), 4(f)
  (`records/findings.md:6920`) and the pins it quotes, PRUNSTER22:405, :832,
  :1176, :1188-1194, :1253-1254, :1291, KADEMLIA02:193, :213-216,
  KADDHTGO:608, KBUCKETDIV:28-29, BITSWAP12:183, LP2PKAD:339; the canonical
  profile rulings `records/author-calls.md:605`, `:612`; the forgery count
  `:822`; the silence bound `docs/banks/attack-position.md:539`; `SN29`'s M2
  relink `shrednet-SN29.md:191-201`, decision 6 `:298`, decision 15 `:307`;
  `node-link-stream` at `slot` `true` (E357 SPEC `:193`) and the accept at
  `false` (`:1536`; `shrednet-SN14.md:283`); the accept's pace
  (`shrednet-SN14.md:360`); `SN20` R-a `:198-205`, decision 11 `:323`, the
  position `:486`, R1 to R7 `:517-522`; E381 SPEC `:214`, `:218`,
  `:239-242`, `:760-764`. FIX: decision 4 and §17 named a forgery count among
  today's drops; the `insecure` frame carries no seal, so the count applies
  once `SN30` seals frames (`docs/arcs/shrednet-arc.md:198`), and both now say
  so (`:371`, `:1384-1386`).
- **Phantom feature.** None. `lib/protocol/shrednet/` holds no
  `hop-table.chiral`; the hear's three tests, the joined test in the `w-peer`
  arm and in the summary branch are unbuilt, and no other design admits
  `peers-heard` entries.
- **Shape honesty.** R1, F1, G1, P-b stand. §17 weighs two options at the
  fall-through and three at the room (any stream under a per-link cap, a room
  split by direction, dialed only), each with what it costs and forbids.
- **Decision discipline.** Decision 4 cites settled `SN29` decision 6 and the
  rulings at `:605`, `:612`; decision 8 cites `SN20` R-a and decision 11.
  `SN33`'s extension is named as that row's upgrade, as the position names its
  others, and defers nothing here. No NEEDS-AUTHOR: each fork had one hardened
  option, and capture or a stranger's entry is none.
- **Mint packet.** Band `UNASSIGNED`; every `E#` named is minted. The gate
  rows, mutants and size name §17's (`:486`, `:493`, `:501`). The live rows
  `docs/elements/catalog.md:812` and `docs/elements/ledger.md:634` claim
  nothing §17 moved.
- **Position sweep.** The outside-shard line is amended (`:420-423`) and the
  bank gains §17's four classes at its end, with its tether row amended in
  place. FIX: Shard 11's memory row named the room alone; it now names the
  dialed-only, one-per-link admission (`:406`).
- **Prior art.** FD-247 covers each fork. Heilman et al. and S/Kademlia stay
  unpinned, cited for no claim.

Next step: a `revisit` of `E381`'s SPEC carries §17's four items, then a
`revisit` of `SN20` takes §17's residue 2.

## 19. ⚑ Revisit SN-62, 2026-11-22: a record of a way whose give failed `mark-check` (`SN17`'s SN-60)

**AMEND.** Trigger: `SN17`'s revisit SN-60 (`records/shrednet.md:548`),
`docs/arcs/parts/shrednet-SN17.md` §16 (`:1264-1376`), its list of what this
row must carry (`:1333-1355`), and its re-audit §17 (`:1377-1408`), on FD-249
(`records/findings.md:6945`) item 5(f). `SN17` decision 14 (`:246`) defers
here the record that keeps a later fetch off a way whose give ended
`mc-mismatch`. As written the fold is stateless across calls (F1,
`:202-204`) and the one liar row of the position is link reuse (decision 11,
`:378`), so a router handed its whole way list after a failed give offers the
liar's route again. R1, F1, G1, P-b, decisions 1 and 3 to 15, and every other
part of the face stand. Decision 2's re-route gains the record, and decisions
4 and 11 a sentence each.

Each of SN-60's six items, read against this file as §17 and §18 left it:

1. **The face.** Taken, with one datum changed. `hop-table-fail` takes the
   mark asked, the route the router answered for it and the table, threaded,
   and answers `HopTableFailR`. The program calls it on an `mc-mismatch` from
   `E391`'s `AskerView`, whose mark keys the program's map to what it routed
   by (`shrednet-SN17.md:1326-1331`). SN-60 names *"the way that served"*;
   the route is taken in its place. `HopTableRouted` hands the program the
   route and the ways after the server, never the serving way (`:313-314`).
   The route's first link is the link `SN17` decision 4 accepted every part
   from (`shrednet-SN17.md:236`). A way's route can also move between the ask
   and the verdict, a heard entry dropped and heard again or a tether relinked
   (`:371`), while the route the asker followed cannot. The three routers read
   the record through one pure test, `hop-route-failed`, applied to the route a
   way answers: in `hop-table-way-any` with no mark, so link-wide records
   alone, since that def takes no request (§13); in `hop-table-way` and
   `hop-table-way-gated` with the request's digest. A recorded route answers
   `none` with `rest` `nil` and the fold goes on, so the recorded way is never
   offered, the property `SN17` §16 placed here (`shrednet-SN17.md:1317-1324`).
2. **The key.** Taken by the link's arm, refined by the route's length.
   SN-60's stream-or-tether rule reasons from one holder sending every part,
   libtorrent's sole-sender case (LTTORRENT:4771-4774). That holds of a
   one-step `hop-peer` or `hop-tether` route, where the far end of the link is
   the holder. A joined route of more than one hop (up to seven onward steps,
   `:337-338`) also starts on a stream or a tether (decision 7), and its parts
   arrive on that first link through every relay along it, any of which can
   alter a part in the `insecure` form. The asker cannot tell which lied,
   libtorrent's shared-piece case. Recording that first link for
   every mark would let a far holder deny this node's honest neighbour for
   every value, a denial it cannot reach by dropping its own gives. So a
   one-step stream or tether route records its link for every mark,
   `hop-failed-all`; ⚑ §23: a bus route, always one step (decision 7), records the answering member's view for every mark, `hop-failed-views`, and a route of
   more than one hop records its first link for the asked mark alone, in
   `hop-failed-marks`. One entry per link, so a link-wide record takes the
   place of that link's set. ⚑ *Said until 2026-11-23: "as on a bus", and a bus route recorded its link for the asked mark alone; each bus member's frames come from a pool only it writes, so the answering view is known (§23, FD-258 §7)*
3. **Its end, and the relink.** A record is keyed by a link id and no id is
   issued twice (decision 11, `:378`), so a record on a closed link can never
   deny a newer one: it ends with its link. Whether it follows across
   `SN29`'s relink, which re-points a joined route's first hop from the old
   tether id to the new (`shrednet-SN29.md:191-201`, decision 6 at `:298`;
   `hop-table-relink`, E403 SPEC `:533-536`), was weighed.
   - (a) It follows: the relink rewrites the record's key with the route's.
     libtorrent's ban is of this kind. It marks the peer-list entry for the
     address banned (LTTORRENT:4863-4864, :11575-11584), disconnects (:4879),
     and keeps the address banned across a restart through its resume data
     (:7352-7354, :2216-2219). Decision 4's stance holds under it: the recorded
     joined route answers `none` and `peers-heard` never replaces it. Cost:
     the `insecure` form names no party behind a tether (`SN33` binds keys,
     `docs/arcs/shrednet-arc.md:201`), so the relinked far end is the old one
     only by the address the deployment declared, and one forged part (item 6)
     becomes a denial of a declared route for the table's life, which outlasts
     the forger and which dropping never gives it. It also ties the record to
     every relink: `E403`'s `hop-table-relink` and whatever `SN50` builds would
     each rewrite it, and a closed tether's record would have to survive item
     4's drop until its relink.
   - (b) It ends with its link: a relink takes a fresh id and the route through
     it serves again, unrecorded. Cost: a liar at a declared address clears
     its record by closing its own link. It gains one failed fetch per link
     life, each costing the asker one retry (decision 2, `:369`),
     and `SN29`'s pacing holds a tether's relinks to at most one per 1025 beats
     under any pattern of holds and drops (`shrednet-SN29.md:299`). A relink
     is this node's own dial, so the liar cannot connect itself back.

   (b) is taken. Neither option captures. The question is which attacker
   gains more than dropping gives it, and under (a) a forger does, for the
   table's life. The record states what the node observed, a give over this
   link failed, and claims no identity across links that the `insecure` form
   cannot give. libtorrent's address ban is the departure, and the reason is
   the identity: an address is what libtorrent refuses connections from, and
   here what can follow a party across links is the key `SN33` binds, so
   `SN33`'s upgrade may let a record follow a key-bound party in place, as
   decisions 4 and 8 name for theirs. No author call: (b) gives no attacker a
   denial past the link it acted on, and what (a) adds against a liar is one
   retry per relink, paced.

   **The seam with `SN50`,** a dialed stream relinked after a drop, designed
   now by another run: under (b) a relink there, like `SN29`'s, rewrites no
   record and needs nothing of this one, and a stream dialed again takes a
   fresh id and starts unrecorded. This run writes nothing into `SN50`.
4. **The room.** Taken. `hop-fail-room` is 256 records, `peers-heard-room`'s
   value (`:349-350`); a link-wide entry counts one and a set one per mark.
   Before the room is checked `hop-table-fail` drops every entry whose link
   `links` no longer holds, the drop `hop-table-hear-peer` makes (`:351-355`),
   so closed links' records go first, and none of them could serve (item 3).
   Past the room of live records a new record is refused,
   `hop-table-fail-full`, and every standing record is kept: Kademlia's live
   old contact (KADEMLIA02:193, FD-247) and the heard room's rule. Evicting
   the oldest would let a source that fills the room flush a record against a
   liar. A full room refuses a record and no service: a later liar's lie
   costs one retry, the state before this section. A per-link share of sets,
   FD-247's per-source cap (PRUNSTER22:1291), was weighed and refused: those
   caps keep a source from refusing honest peers an entry, and a full room
   here refuses no honest party anything.
5. **Canonical.** One failure records (`records/author-calls.md:605`,
   `:612`: the canonical setting is the most hardened). A threshold, as
   libtorrent's trust points (LTTORRENT:4839-4850), and a lapse are a
   profile's values off the canonical. Neither is built, and no profile
   reaches this module today.
6. **The limit.** Until `SN30` seals frames (`docs/arcs/shrednet-arc.md:198`),
   anyone who can place a frame on an unsealed stream or tether can place a
   wrong part and so a record against an honest neighbour: on a one-step
   route, a link-wide record that denies the neighbour every value until its
   link closes. The forger already denies by dropping while it is on the
   path; the record outlasts it for the link's life. A named limit of the
   `insecure` form, upgraded in place by `SN30`.

### The face, for the SPEC to fix

```
(data HopFailed ((v CryptoForm))
  (hop-failed-all)                                        ; a one-step stream or tether route failed: every mark
  (hop-failed-marks (marks (Map (MarkDigest v) Unit))) (hop-failed-views (views (Map I64 Unit))))   ; ⚑ §23: marks for a route of more than one hop alone; views for a bus, the answering members' view ids, each for every mark (said until 2026-11-23: "a bus, or a route of more than one hop: these marks", and no views arm)
; HopTable gains, after own-summary, unrestricted:
;   failed-links (Map I64 (HopFailed v))   keyed by link id under i64-cmp (lib/prelude/ord.chiral:16)
(data HopTableFailR (… l p B r v k g)
  (hop-table-fail-recorded (1 t …)) (hop-table-fail-none (1 t …)) (hop-table-fail-full (1 t …)))
```

- `hop-table-fail`, generic in `l p B r v k g`, a `(Mark v)`, a
  `(Route (Hop r))` and the table. A first hop `hop-held` answers
  `hop-table-fail-none`: a held value's mark is made from its bytes (`:348`),
  so it cannot fail. The first link is read by `hop-table-link`, and one
  absent or of another arm than the hop's answers `hop-table-fail-none`, the
  table unchanged. Then the drop of closed links' entries, which every later
  arm keeps; then item 2's record. A link already `hop-failed-all`, or a
  mark already in its set, answers `hop-table-fail-recorded` with nothing
  added; else a record that would pass the room answers `hop-table-fail-full`;
  else it is written and answers `hop-table-fail-recorded`. ⚑ §23: it takes the answering view, an `I64`, after the route; on a bus the view must be live there and off a bus it must be 0, else `hop-table-fail-none`; the drop also removes views no longer live; a bus record adds the view to its link's `hop-failed-views`.
- `hop-route-failed`, pure, over `failed-links`, a `(Maybe (MarkDigest v))`
  and a `(Route (Hop r))`, to `Bool`: false for a first hop `hop-held`; at
  the first link, true for `hop-failed-all`, and true for `hop-failed-marks`
  when a digest is given and the set holds it. ⚑ §23: false for `hop-failed-views`; `hop-table-view-failed` reads that arm for the asker.
- `hop-table-way-any` tests the route it would answer with no mark: a
  joined party's route (decision 4: denied, `peers-heard` unread), a heard
  adjacency, `w-bus`, `w-tether`. `hop-table-way` tests what `hop-table-way-any`
  answers with the request's digest; `w-held` is never recorded.
  `hop-table-way-gated` tests its gated route with the request's digest.
  `hop-table-route-party` asks for no value, so a set never reaches it.
- An empty table's `failed-links` is `mtip`, and every `hop-table` case binds
  seven fields where §15 counted six.

### Gate rows, for the SPEC

- **G21** one-step: a failed give over P's heard adjacency on a dialed stream
  records that link for every mark: `[w-peer P]` answers `none` for the asked
  mark and for another; the fold goes on to the next way; a joined route whose
  first hop is that link answers `none`; a second failure answers recorded,
  nothing added. A one-step tether route likewise.
- **G22** per mark: a failed give over `w-bus` records that bus for the asked
  mark alone, and the bus serves another mark; a failed give over a joined
  route of two hops records its first link for that mark, the route serving
  another mark; a link-wide failure on that link then denies every mark. ⚑ §23: the bus half reads instead: a failed give over `w-bus` answered by a live view V records V on that bus, the bus serving the asked mark and another, `hop-table-view-failed` true for V and false for another live view; G26 is added (§23).
- **G23** the joined denial and the other routers: a joined party whose
  one-step route is recorded answers `none` with the party heard on another
  dialed stream, never that adjacency; `hop-table-route-party` passes a
  link-wide record by and is not reached by a set; the gated router passes a
  recorded gated route by.
- **G24** nothing recorded: a `hop-held` route, a route on an absent link, a
  route whose first hop's arm differs from its link's, each answering
  `hop-table-fail-none`, every route served as before.
- **G25** the room: at `hop-fail-room` live records a new one is refused full,
  and the standing record at the least key still denies; once the link holding the
  records closes, the next failure drops them and is recorded; a link made
  after carries no record.

Mutants: the link-wide test dropped from `hop-table-way-any` (G23 red, through
the route by party, since `hop-table-way`'s test with a digest also reads a
link-wide entry);
the set test dropped from `hop-table-way` (G22); a one-step route recorded
for its mark alone (G21); a route of more than one hop recorded link-wide
(G22); a bus recorded link-wide (G22; ⚑ §23: by its link, for every mark or the asked mark, and five more in §23); a recorded joined party falling through
to `peers-heard` (G23); the gated router skipping the test (G23); the drop of
closed links' records skipped (G25); the room test skipped (G25); a full room
evicting its least key (G25); a route on an absent link recorded (G24).

### Position

Four classes, appended to [[banks/attack-position]] at its end, its last row
amended in place:

| class | CWE | held by |
|---|---|---|
| one source filling the record room to crowd out later records | 770 | construction: `hop-fail-room`, closed links dropped first, a record past it refused and every standing one kept; a full room refuses no service, a later lie costing one retry |
| a forged part on an unsealed link causing a record against an honest neighbour | 924, 345 | limit until `SN30` (item 6) |
| a liar clearing its record by closing its link | 799 | limit: one failed fetch per link life, a tether's relinks paced by `SN29` question 7; a record follows a key-bound party only by `SN33`'s upgrade (item 3) |
| a far holder on a route of several hops denying this node's neighbour | 346 | construction: such a route records its first link for the asked mark alone (item 2) |

### Edits, and what this run did not touch

Written in place, lines 1 to 1551 still numbering 1551: `:17`, §3 `:161`,
the face `:312`, the routers `:329`, the inserts `:355`, decisions 2, 4 and
11 (`:369`, `:371`, `:378`), the position's memory row `:406` and its count
of outside classes `:411`, §6's gate rows `:486`, mutants `:493` and size
`:501`. The mint packet's catalog and ledger rows (`:454`, `:457`) record the
mint; the live rows `docs/elements/catalog.md:812` and
`docs/elements/ledger.md:634` name no record.

**What `E381`'s SPEC must carry:** the field, the data, the sum, the room's
constant, `hop-table-fail` and `hop-route-failed` in Step 2, the test in the
three per-way helpers, seven binders in Step 1, G21 to G25 and the eleven
mutants, and the size.

**Residue, named for homing.**

1. `SN17` and `E391`'s SPEC say the program hands the router *"the way"* or
   *"the mark it routed"* (`shrednet-SN17.md:246`, `:1336`; E391 SPEC
   `:986`); the face takes the mark and the route `HopTableRouted` answered.
   The program that calls `hop-table-fail` is the asker's caller, as `SN17`
   §16 says; owed to its next revisit as a word, no shape moving.
2. `E403`'s `hop-table-relink` (E403 SPEC `:533-536`) passes every other field
   through, so it binds the seventh, `failed-links`, untouched; that SPEC's
   binder count moves with `E381`'s landed face, which its step 0 reads.
3. `SN33`: a record that follows a key-bound party across links (item 3).
4. FD-249's unpinned sources (`shrednet-SN17.md:1373-1374`) stand; a
   threshold's prior art, if a profile ever asks for one, is libtorrent's
   trust points, pinned.
5. Nothing under `lib/` or `prog/` changed.

**Prior art.** FD-249 pins libtorrent's sole-sender ban, trust points and
smart ban; this run read its pin further for the ban's persistence
(LTTORRENT:2216-2219, :4863-4864, :4879, :7352-7354, :11575-11584), the
departure item 3 names. FD-247 pins the room's rule (KADEMLIA02:193) and the
per-source cap weighed in item 4 (PRUNSTER22:1291). What Bitswap and NFD keep
against a peer whose data fails verification is not in FD-249's item 5(f),
which reads libtorrent alone; it is cited for no claim here, owed `research`
if a later stage leans on it.

Next step: `pipeline-audit` re-audits this design at §19, then `E381`'s SPEC
carries the list above and is re-audited.

## 20. Design re-audit, 2026-11-22, after SN-62

**PASS.** No author-tier FLAG. `E381` is minted, so nothing mints and the
roster row stays `specced`; status `:8` stays `audited`. Text-level: no probe,
no compiler. Three FIXes, each in §19, so lines 1 to 1551 keep their numbers.

- **Citation truth.** §19 reads in place: SN-60 `records/shrednet.md:548`;
  `SN17` §16 `:1264-1376`, its list `:1333-1355` (*"the mark and the way that
  served it"*, `:1336`), the placement `:1317-1324`, the view `:1326-1331`,
  decision 4 `:236`, decision 14 `:246`, §17 `:1377-1408`, the unpinned
  sources `:1373-1374`; E391 SPEC `:986`; this file's F1 `:202-204`, the
  routed data `:313-314`, the seven onward steps `:337-338`, the hold `:348`,
  the room and its drop `:349-355`, decisions 2, 4, 7, 11; `SN29` M2
  `:191-201`, decision 6 `:298`, question 7 `:299` (*"no pattern of holds and
  drops draws more than one connect per 1025 beats"*); E403 SPEC `:533-536`;
  LTTORRENT:4771-4774 (*"did we receive this piece from a single peer?"*),
  :4839-4850, :4863-4864 (*"mark the peer as banned"*), :4879, :7352-7354,
  :2216-2219, :11575-11584; KADEMLIA02:193 and PRUNSTER22:1291 through
  FD-247; `records/author-calls.md:605`, `:612`; the arc's `SN30` `:198` and
  `SN33` `:201`; `i64-cmp` (`lib/prelude/ord.chiral:16`). FIX: item 3(b) cited
  `.planning/REACH-MODEL.md:51` for the one retry, an agent-tier file; it now
  cites decision 2 (`:369`), which carries it. FIX: the prior-art paragraph
  said FD-249 found Bitswap and NFD keep no record of a failed peer; item 5(f)
  reads libtorrent alone, so the claim is withdrawn and the question named as
  owed if leaned on.
- **Phantom feature.** None. No `.chiral` file holds `hop-table-fail`,
  `HopFailed`, `failed-links` or `hop-fail-room` (grepped at `a5c4f36c`);
  `lib/protocol/shrednet/` holds no `hop-table.chiral`; `E403`'s relink passes
  other fields through and keeps no record.
- **Shape honesty.** Four forks, each with what it costs and forbids: the
  datum (way or route), the key (link-wide by arm, or refined by length), the
  relink ((a) or (b)), the room (refuse, evict, per-link share).
- **Decision discipline.** The record's rules sit in §19 and in decisions 2,
  4 and 11 in place, each citing settled text: `SN17` decision 14's DEFERRED
  names this row; `:605` and `:612` fix the canonical. `SN30`, `SN33` and
  `SN50` exist as rows. No NEEDS-AUTHOR: the relink fork is settled by the
  principle that no attacker gains a denial past the link it acted on, and a
  threshold or a lapse is a profile's, not built.
- **Mint packet.** Band `UNASSIGNED`; every `E#` named is minted. The gate
  rows, mutants and size name §19's (`:486`, `:493`, `:501`). FIX: the first
  mutant's red set read G21 and G23; `hop-table-way`'s test with a digest
  also reads a link-wide entry, so the open router still denies G21's way and
  only the route by party turns red: G23. FIX: G25's eviction reading named
  *"the first standing record"*; a mutant evicting the least key reddens only
  a reading of that key, which G25 now names.
- **Position sweep.** Four classes, appended to the bank at its end, its last
  row amended from a limit to construction; each answered by construction or
  a named limit with its upgrading row.
- **Prior art.** FD-249 and FD-247 cover the forks; libtorrent's ban
  persistence is read from FD-249's pin. Bitswap's and NFD's handling of a
  failed peer stays unsought, cited for no claim.

Next step: `E381`'s SPEC carries §19's list, then its SPEC-level re-audit.

## 21. ⚑ Revisit SN-75, 2026-11-22: the hear reads a stream's dialed record (`E357` SPEC §17)

**AMEND.** Trigger: `E357`'s revisit SN-75 (`records/shrednet.md:683`),
E357 SPEC §17 and its re-audit §18
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:1683-1884`),
on `E408` minted from `docs/arcs/parts/shrednet-SN50.md`. SN50 chose that a
row's first open takes the slot range and every relink the local range
(question 3, `:277`), so §17's test 1 as written refused a party heard on a
stream this node redialed (SN50 §3 item 4, `:108-110`), against the test's own
reason, that the node chose the peer and the dial completed. SN50 took A2
(Fork A `:182-196`, question 6 `:280`): the stream records that this node
dialed it. E357 SPEC §17 now gives `nl-stream` a `(dialed Bool)`, gives
`node-link-stream` a `StreamOrigin` of three nullary arms in place of
`slot` (`stream-origin-dial`: slot range, `true`; `stream-origin-redial`:
local range, `true`; `stream-origin-accept`: local range, `false`; `:193`),
and adds `hop-table-dialed`, which answers `true` only for a live `nl-stream`
recording `true` and reads no id's range (`:198`). The fourth pairing, a
slot-range id on an accept, has no arm.

What SN-75 says this row carries, each read against this file first:

1. **The hear's face, `:348`.** It read *"a present `nl-stream` in the slot
   range (decision 11)"*. It now reads the record, at a first open or a
   relink, through `hop-table-dialed`. One party per link and the first live
   entry standing are untouched.
2. **§17 test 1, `:1417-1422`.** The test is `hop-table-dialed` of the link
   answering `true`. The slot-range test and the stream-arm test retire
   together: `hop-table-dialed` answers `false` for a tether, a bus, an
   accepted stream, an id 0 or below and a closed link, so no second read of
   the arm is needed. The six lines hold.
3. **Decision 11, `:378`.** The slot range is a stream's first open and a
   bus; a dialed stream relinked after a drop takes the local range, beside
   every accept; the stream maker takes an origin that fixes both its range
   and its record. §12's range table (`:934-935`) states the same rule and
   carries the same change. The rest of the decision holds: no id is reused,
   the slot range is spent by this node's own first opens and buses, and a
   relink takes a fresh id, so a declared route naming the old id stops
   serving, which `E408`'s relink of `hop-peer` and `SN29`'s tether relink
   rewrite (E403 SPEC §15).

Nothing else in this file reads the range as the dialed test. The face's
routers, the read, the joins, the hold, the summaries, §19's record, R1, F1,
G1, P-b and decisions 1 to 10 and 12 to 15 stand. §17's residue 1, a joined
route over a dialed stream down after a drop, is `SN50`'s, built as `E408`'s
relink. A record of a failed give still ends with its link (§19 item 3), and
a relinked stream starts unrecorded (`:1642-1645`).

### Position

No class is added. The record is set only through the maker's origin, since
no module outside `E357`'s three names the constructor `hop-table` (E357 SPEC
§17, C3), so the class *a stranger's stream read as dialed* rests on the
origin each caller passes. The maker cannot tell a connected `Sock` from an
accepted one, and that is `E357`'s named limit; it is held at the callers by
`E379`'s M9 at its revisit and a census at `E408`'s SPEC of the files naming
the two dial origins (E357 SPEC §17, *"Who sets it"*). A redial admits no
stranger the first dial would refuse: `E408` refuses a peer of another uid at
the first connect and at every redial (`docs/elements/catalog.md:839`), so the
room still fills only as far as this node's own dials, one entry each
(§The position, `:422`).

### Edits, and what this run did not touch

Written in place, lines 1 to 1849 still numbering 1849: the hear `:348`,
decision 11 `:378`, §12's range table `:934`, `:935`, §17 test 1
`:1417-1422`. §18's citation list (`:1519-1520`) records what that re-audit
read and stays as it was.

**What `E381`'s SPEC must carry:** the hear's dialed test (E381 SPEC `:240`)
as `hop-table-dialed L` answering `true`; §13's reason (`:973-977`)
re-pointed; G9 (`:350`) gaining a party heard on a stream made at
`stream-origin-redial`, its id from the local range, admitted; its subject
(`:262`) making that stream, its dialed streams at `stream-origin-dial` and
its accepted one at `stream-origin-accept`; a mutant reading the slot range
again; M32 holding.

**Residue.** `E379`'s and `E397`'s SPECs took the origins by SN-76
(`records/shrednet.md:692`); `E408`'s takes them by its own (E357 SPEC §17
items 3 to 5). Nothing under `lib/` or `prog/` changed.

**Prior art.** go-libp2p keeps each connection's direction on the
connection, passed by the caller that made it (LP2PSWARM:367, :378;
LP2PSWDIAL:616; FD-248), and its upgrader branches on that argument
(GOP2PUPG:146-147, :168; FD-251); its DHT admits only peers it queried
(KADDHTGO:608-609; FD-247), the rule test 1 has carried since §17. The record
is that shape: the maker takes the origin from its caller and the link keeps
it. Tor's per-channel record of which side opened it stays unpinned and owed,
cited for no claim.

Next step: `pipeline-audit` re-audits this design at §21, then `E381`'s SPEC
carries the list above and is re-audited.

## 22. Design re-audit, 2026-11-22, after SN-75

**PASS.** No author-tier FLAG. `E381` is minted, so nothing mints and the
roster row stays where it is; status `:8` stays `audited`. Text-level: no
probe, no compiler, no `pack.py` bundle.

- **Citation truth.** §21 reads in place: SN-75 `records/shrednet.md:683`;
  E357 SPEC §17 and §18 `:1683-1884`, the maker `:193`, `hop-table-dialed`
  `:198`; SN50 §3 item 4 `:108-110`, Fork A `:182-196`, questions 3 and 6
  `:277`, `:280`; this file's `:348`, `:378`, `:422`, `:934-935`,
  `:1417-1422`, `:1519-1520`, `:1642-1645`; E381 SPEC `:240`, `:262`, `:350`,
  `:973-977`; the `E408` catalog row `docs/elements/catalog.md:839`
  (*"a party heard on a relinked stream admitted and one on an accepted stream
  refused"*, and a squatter *"refused at the first connect and at a
  redial"*); LP2PSWARM:367 (`addConn` taking `dir`), :378 (`stat.Direction =
  dir`), LP2PSWDIAL:616 (`network.DirOutbound`), KADDHTGO:608-609 (*"we only
  try to add queried peers"*). No FIX.
- **Phantom feature.** None. `hop-table-dialed`, `StreamOrigin` and the
  `dialed` field are E357 SPEC text, not built: `lib/protocol/shrednet/`
  holds no `hop-table.chiral`, and no `.chiral` file names
  `hop-table-dialed` or `stream-origin-` (grepped).
- **Shape honesty.** No fork is re-opened. A1 and A2 are SN50's, with what
  each costs and forbids (`:184-196`); A2's three arms and the query in place
  of a field are E357 SPEC §17's, read here and not re-decided.
- **Decision discipline.** Decision 11 stays RESOLVED, citing E357 SPEC
  `:193` and §17, and SN50 question 3, each settled; the hear's test cites
  `:198`. No NEEDS-AUTHOR: A2 was SN50's call by principle, re-audited PASS
  and minted.
- **Mint packet.** Unchanged: band `UNASSIGNED`, every `E#` named minted
  (`E357`, `E379`, `E381`, `E397`, `E408`). The gate row and mutant SN-75
  names are the SPEC's to number.
- **Position sweep.** No class added; the one SN-75 reaches, a stranger's
  stream read as dialed, is answered by construction (the origin's three
  arms) and a named limit with its holders at the callers (§21 Position).
- **Prior art.** FD-248, FD-251 and FD-247 cover the shape; Tor's channel
  direction stays owed, cited for no claim.

Next step: `E381`'s SPEC carries §21's list, then its SPEC-level re-audit.

## 23. ⚑ Revisit SN-80, 2026-11-23: a bus record keyed by the answering member's view (`records/author-calls.md:833`, FD-258)

**AMEND.** Trigger: the author's ruling at `records/author-calls.md:833`,
*"Do everything we can to kill the lie and let system run normal but take no
shortcuts to not leave holes"*, read as (b) carried in full: every bus record
is keyed by the member that answered and ends with that member's view, so the
liar alone is cut off and honest members serve as normal. And FD-258
(`records/findings.md:7076`), whose §7 reads the bus. §19 item 2 recorded a
bus link for the asked mark on the premise that the asker cannot tell which
member lied (`:1593-1594` as written then). The premise is false of the bus.
Each member writes only a pool it created and sealed, its one writer (`E349`
SPEC `:20-21`), and reads every other member's pool through a read-only view
keyed to the join `Sock` that offered it (E357 SPEC `:1257-1260`, `:231-232`).
`Heard` names that view in `peer` (E357 SPEC `:189`), the `PeerView`'s `id`
(`:187`). That is seL4's badge (FD-258 §1): an attribution the receiving table
chose and the sender cannot forge, present under the `insecure` form. The
premise is withdrawn. R1, F1, G1, P-b, decisions 1 to 10 and 12 to 15, §19
items 1 and 3 to 6 for a stream or tether route, the room's rule and every
router's fold stand.

What moves, each read against this file as §22 left it:

1. **The key.** A bus record is keyed by the bus link's id and the answering
   view's id. The bus link alone would charge every honest member, the key
   Bitcoin Core refuses to discourage because honest peers share it
   (BTCNETPROC29:4916-4917, FD-258 §4); a member's uid is shared by honest
   programs of one user and is refused for the same reason. Keyed by the view,
   a bus route is one step (decision 7) and its holder is the one member whose
   pool served every part judged, libtorrent's sole sender (LTTORRENT:4847,
   FD-258 §5). So item 2's stream-or-tether rule carries over to the view: one
   record for every mark. A bus link's entry is the set of its recorded views,
   `hop-failed-views`; `hop-failed-marks` stays for a route of more than one
   hop alone, whose first link is a stream or a tether (decision 7). The
   party-keyed record `SN52` designs (`docs/arcs/parts/shrednet-SN52.md` §4
   Shape D, decision 16 at `:238`) is a bus record too: on a bus it lands on
   the same view entry, which already covers every ask, so no set keyed by
   mark or party is kept on a bus. Which signpost verdicts are lies that write
   it is `SN52`'s revisit (FD-258 §7 (iii)).
2. **Who reads it.** A bus route names no member. The member that answers is
   known only from the `Heard` that carries its part, after the route is
   formed. So no router denies a bus by a view record: `hop-route-failed`
   answers `false` for a `hop-failed-views` entry and `w-bus b` serves as
   before, every honest member reachable. The record is read where the view
   is known, at the asker's hear: `hop-table-view-failed` answers whether bus
   link `b` holds a record of view `w`, and `E391`'s and `E402`'s askers pass a
   recorded view's parts by, counted, before they join any entry. The liar's
   later answers are dropped, an honest member's are taken, and the retry
   reaches the bus whole. A bus on which only a recorded member holds a value
   answers that ask as a bus that holds nothing does: the entry ends at its
   bound and the caller tries its next way (E391 SPEC `:1089-1090`).
3. **Its end.** A view record ends when that view closes, by decision 17 (its
   join `Sock` reads bytes or `rs-closed`) or decision 13 (its cursor
   misbehaves), both in `pool-bus-step` (E357 SPEC `:231`), or with the bus
   link at `pool-bus-close` (`:233`). `hop-table-fail` drops every recorded
   view no longer live on its bus, beside closed links' entries, before the
   room is checked, and refuses a record of a view not live,
   `hop-table-fail-none`. A member that lies and leaves before the asker
   judges therefore leaves no record to fill the room, and its id names no
   live member. This holds only while no view id is issued twice, as decision
   11 holds for link ids: under reuse a departed member's record, or a frame
   in flight from it, falls on a newcomer, the hazard seL4's
   `CancelBadgedSends` exists for (SEL4MAN:3929-3930, FD-258 §1). E357's SPEC
   gives `pv-pending` an `id` (`:187`) and states no issue rule. Owed by
   `E357`, below, with the liveness reader the drop needs: `hop-table.chiral`
   is generic in `B` and no def there cases `buses` (E357 SPEC `:188`).
4. **Written only on a check no honest member can fail.** A record is written
   on `mc-mismatch` of parts all served by the one view judged: bytes that
   member served itself failing `mark-check`. Never on silence, delay or an
   expiry, which an honest member can cause and for which E391 records
   nothing (`:1089-1090`), PeerReview's withdrawable suspicion
   (PEERREVIEW07:117, FD-258 §6); never on staleness, gossipsub's Ignore
   (GOSSIPSUB11:536). A member that keeps another's pool `Fd` and offers it as
   its own moves that member's frames under its own view, and only the
   relayer is charged. No honest member is framed, PeerReview's accuracy
   (PEERREVIEW07:64).
5. **The face.** `HopFailed` gains `(hop-failed-views (views (Map I64 Unit)))`,
   view ids under `i64-cmp`. `hop-table-fail` takes the answering view as an
   `I64` after the route, `Heard`'s `peer`: on a bus route the view must be
   live on that bus, else `hop-table-fail-none`; off a bus it must be 0, as
   `Heard` carries it there, else `hop-table-fail-none`, so a caller's view
   from another link records nothing. A bus record adds the view to its
   link's set. `hop-table-view-failed`, generic in the seven, a bus link id, a
   view id and the table, answers `HopTableViewFailedR`'s one arm, `true` only
   when that link's entry is `hop-failed-views` holding the view. The room
   counts one per recorded view.
6. **The three attacks** (FD-258 §7). (i) A member forging another's pool:
   closed by `E349`'s seal and `pool-map`'s seal check under every form. It
   stays closed under `SN30` (`docs/arcs/shrednet-arc.md:198`) only while
   attribution on a bus stays per member: one key for the bus link proves
   only that some member sent a frame (RFC9750:1607-1608; RFC9420:5494, set
   against :5502-5503). Owed by `SN30`. (ii) Leaving and rejoining under a
   fresh view: one lie per view life, each costing the asker one retry, the
   cost §19 item 3 (b) accepted for a relink. A relink is this node's own dial
   and paced (`shrednet-SN29.md:299`); a join is the member's, and `bus-offer`
   (E357 SPEC `:232`) names no pace. The pace is owed by `E357`; a record that
   follows a member across views is `SN33`'s key (`docs/arcs/shrednet-arc.md:201`),
   upgraded in place as §19 item 3 names for links. (iii) A forger framing an
   honest member: closed by item 4.

### The face, for the SPEC to fix

```
(data HopFailed ((v CryptoForm))
  (hop-failed-all)                                        ; a one-step stream or tether route: every mark
  (hop-failed-marks (marks (Map (MarkDigest v) Unit)))    ; a route of more than one hop: these marks
  (hop-failed-views (views (Map I64 Unit))))              ; a bus: these answering views, each for every mark
(data HopTableViewFailedR (… l p B r v k g)
  (hop-table-view-failed-read (failed Bool) (1 t …)))
; hop-table-fail: (Mark v) (Route (Hop r)) (view I64) (1 t (HopTable l p B r v k g)) to HopTableFailR
```

- `hop-table-fail` keeps §19's order and adds two tests. After the arm test, a
  `hop-bus` first hop takes the view only when `hop-table-view-live` (owed by
  `E357`) answers it live on that link, and a `hop-peer` or `hop-tether` first
  hop only when the view is 0; else `hop-table-fail-none`, the table
  unchanged. The drop removes closed links' entries and, in each
  `hop-failed-views` entry, every view `hop-table-view-live` answers closed,
  an emptied entry deleted. A view already in its link's set answers
  `hop-table-fail-recorded`, nothing added; else the room test; else the view
  is added.
- `hop-route-failed` answers `false` for `hop-failed-views`.
- `hop-table-view-failed`: `m-lookup` of the link in `failed-links`, `true`
  only for `hop-failed-views` holding the view; the table rebuilt.

### Owed, with their owners

1. **`E357`** (its SPEC; not edited here). (a) A view id is never issued twice
   in the table's life, as link ids are not (decision 11; E357 SPEC `:193`):
   one rising counter, so no record or frame in flight from a departed member
   falls on a newcomer. (b) A pace on joins: `bus-offer` (`:232`) admits a
   view at most at a rate the SPEC fixes, so the rejoin of item 6 (ii) gains
   one lie per paced view life, as `SN29` paces a relink. (c) A reader at any
   `B`, `hop-table-view-live`, a bus link id, a view id and the table,
   answering `true` only for a `pv-live` view of that id on a live `nl-bus` of
   that id, as `hop-table-dialed` reads `dialed` (`:198`); `hop-table-fail`'s
   refusal and drop call it.
2. **`E391`.** The asker carries the view of the parts it judged and passes it
   to `hop-table-fail`, 0 off a bus. On a bus it joins to one entry only the
   parts of one view, since attribution needs a sole sender (item 4), and it
   passes a recorded view's parts by through `hop-table-view-failed`, counted.
   Weighed and owed to its revisit: a view fixed at an entry's first part lets
   a member that sends one part and stops hold the entry to its bound while
   honest members' parts are dropped, a stall that dropping alone does not
   give a bus member; keeping each view's parts apart until one view's parts
   complete and pass does not. Its R2 and K42 readings move with the key
   (E391 SPEC `:1238`, `:1245`).
3. **`E402`.** The signpost asker the same: the heard view beside the heard
   link (E402 SPEC `:322`), a recorded view passed by, and the view handed to
   whatever write `SN52` settles.
4. **`SN30`.** Seals kept per member on a bus, or the pool's one writer left
   as the attribution; one key for the bus link never stands in for it.
5. **`SN52`.** Its decision 16 is answered by `:833` (b). Its revisit takes the
   view entry on a bus in place of a party set (item 1).
6. **`SN33`.** A record that follows a key-bound member across views.

### Gate rows, for the SPEC

- **G22**, its bus half re-read: a failed give over `w-bus` answered by a live
  view V records V on that bus; `w-bus` serves the asked mark and another;
  `hop-table-view-failed` answers `true` for V and `false` for another live
  view V2 and for V on another link; a second failure with V answers
  recorded, nothing added.
- **G26** the view's end and the refusals: V closed by `pool-bus-step`, the
  next failure on that bus with V2 drops V's record and records V2,
  `hop-table-view-failed` for V then `false`; a failure with V once closed,
  with view 0 over the bus route, and with V2 over a one-step stream route,
  each `hop-table-fail-none`; a recorded view counts one toward the room.

Mutants: a bus route recorded by its link, for every mark or for the asked
mark (G22); `hop-route-failed` answering `true` for a views entry, the bus
denied (G22); `hop-table-view-failed` ignoring the view, an honest member's
parts passed by (G22); the drop of closed views skipped (G26); a view not
live recorded (G26); the view ignored off a bus (G26).

### Position

Six classes, appended to [[banks/attack-position]] at its end, its rows at
`:636` and `:643` amended in place:

| class | CWE | held by |
|---|---|---|
| one member's lie charged to every member of a bus | 346 | construction: the record keyed by the answering view, read at the asker's hear; no router denies the bus (items 1, 2) |
| an honest member framed: a record on silence, delay, staleness or another member's parts | 345, 346 | construction: written only on `mc-mismatch` of parts one view served, attribution from the pool's one writer (item 4) |
| a departed member's record falling on a newcomer under a reissued view id | 672 | owed: `E357` issues no view id twice; `E381`'s Step 0 stops without it (item 3) |
| a lie and a leave filling the room with records of closed views | 770 | construction: a view not live is never recorded, closed views dropped before the room test (item 3) |
| a liar shedding its record by rejoining under a fresh view | 799 | limit: one lie per view life, each a retry, paced by `E357`'s owed join pace; a record follows a member only by `SN33`'s key (item 6) |
| a member holding an asker's entry with one part to keep honest answers out | 400 | owed to `E391`'s revisit: parts kept per view until one completes (owed item 2) |

### Edits, and what this run did not touch

Written in place, lines 1 to 1980 still numbering 1980: the frontmatter `:9`, `:17`, the face
`:312`, the routers `:329`, the inserts `:355`, decision 11 `:378`, the
memory row `:406`, the count of outside classes `:411`, §6's gate rows
`:486`, mutants `:493` and size `:501`, §19 item 2 `:1594`, `:1598-1601`,
§19's face `:1678`, `:1694`, `:1698`, G22 `:1718`, the mutants `:1737`. The
mint packet's catalog and ledger rows record the mint and name no record.

**What `E381`'s SPEC must carry:** the third arm, the reader and its sum, the
view argument with its two refusals, the drop of closed views, the router
test's `false` for views, Step 0's confirmation of `E357`'s owed (a) and (c),
G22's bus half, G26, the six mutants, and a subject bus with two live views.

**Residue.** The owed list above. Nothing under `lib/` or `prog/` changed.

**Prior art.** FD-258 pins it: seL4's badge and its reuse step, MLS and RFC
9750 on group keys, gossipsub's per-peer score and Ignore, Bitcoin Core's
refusal to charge a shared address, libtorrent's sole sender, PeerReview's
accuracy and CometBFT's signed evidence. Its §8 names what stays unsought,
and no claim here leans on it: a shared-memory bus with one writer per
region in a published system, and Linux socket credentials as a cross-view
key.

Next step: `pipeline-audit` re-audits this design at §23, then `E381`'s SPEC
carries the list above and is re-audited.

## 24. Design re-audit, 2026-11-23, after SN-80

**PASS.** No author-tier FLAG. `E381` is minted, so nothing mints and the
roster row stays where it is; status `:8` stays `audited`. Text-level: no
probe, no compiler, no `pack.py` bundle.

- **Citation truth.** §23 reads in place: `records/author-calls.md:833`
  (the ruling, quoted verbatim); FD-258 `records/findings.md:7076`; `E349`
  SPEC `:20-21` (*"so its creator is its one writer"*); E357 SPEC `:187`
  (`pv-pending (id I64)`), `:188` (*"no def in this module cases them but
  `node-link-bus`'s cons"*), `:189` (*"`peer` the bus view's id, 0 on a
  stream or tether"*), `:193`, `:198`, `:231` (decisions 13 and 17),
  `:232` (`bus-offer`), `:233`, `:1257-1260`; E391 SPEC `:1089-1090`
  (*"An expiry records nothing"*), `:1238`, `:1245`; E402 SPEC `:322`;
  `shrednet-SN52.md:238`; `shrednet-SN29.md:299`; the arc's `:198`, `:201`;
  SEL4MAN:3929-3930, BTCNETPROC29:4916-4917, LTTORRENT:4847,
  PEERREVIEW07:64, :117, GOSSIPSUB11:536, RFC9750:1607-1608,
  RFC9420:5494, :5502-5503, each line read in its pin. FIX: `:17` listed
  sections to §20; it now names §21 to §24.
- **Phantom feature.** None. No tracked file outside this design names
  `hop-failed-views`, `hop-table-view-failed` or `hop-table-view-live`
  (grepped at `f0d54484`); `lib/protocol/shrednet/` does not exist.
- **Shape honesty.** Three forks, each with what it costs and forbids: the
  key (the bus link, the uid, the view); where the record is read (the
  router, which cannot see the answering member, or the asker's hear); how
  the record ends (a reader of liveness at the drop and the write, or a hook
  at the view's close, which leaves a record written after the close standing
  and the room open to a lie and a leave). The per-view assembly fork is
  `E391`'s and is named as owed, not settled here.
- **Decision discipline.** The key and its end are the ruling's
  (`:833`, ruled); the reader's place and the refusal of a closed view follow
  from item 3's room argument, settled by principle. Every owed item names a
  minted element (`E357`, `E391`, `E402`) or a roster row (`SN30`, `SN33`,
  `SN52`, `docs/arcs/shrednet-arc.md:198`, `:201`, `:220`). No NEEDS-AUTHOR.
- **Mint packet.** Unchanged: band `UNASSIGNED`, every `E#` named minted.
  §6's gate rows, mutants and size name §23's (`:486`, `:493`, `:501`).
- **Position sweep.** Six classes, each answered by construction, an owed
  item with its owner, or a named limit with its upgrading row; appended to
  the bank at its end, two rows amended in place.
- **Prior art.** FD-258 covers every fork; its §8's unsought items carry no
  claim here.

Next step: `E381`'s SPEC carries §23's list, then its SPEC-level re-audit.
