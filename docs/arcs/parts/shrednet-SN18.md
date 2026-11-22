---
row: shrednet/SN18
arc: shrednet
title: the router over `SN42`'s route primitive; `Hop`, `Way`, the fields `HopTable` gains, the read from a `.manifest`, and two routers, open and gated, each answering a route or `none`
kind: primitive
origin: new
req: 4, 5
status: blocked
updated: 2026-11-22
---

# shrednet/SN18: the router over `SN42`'s route primitive

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
> `pack.py --start` scaffolded it and moved the roster row to `designed`
> (`docs/arcs/shrednet-arc.md:186`).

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
- **The ruling it builds on, 2026-11-22.** This is the author's answer to the
  question at `records/author-calls.md:793`, relayed in session by the
  coordinator and scoped to that question alone. The author chose (a): *a party
  is the K5 mark of its key, and a socket is the mark of (party, service)*.
  REACH-MODEL's `Seal` as a party's address retires and the seal stays
  `E258`'s. `SN16` and `SN23` merge. That row still reads `unreviewed`. The
  orchestrating session records the ruling in it (residue 1).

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
| `HopTable`, generic in its `buses` type `B`, holding the link vector, the heard queue, unsent parcels and the id counters. Its comment reads *"SN18 adds its other fields"* | `docs/arcs/parts/shrednet-SN7.md:331-334`; `B` from `docs/arcs/parts/shrednet-SN13.md:369` (decision 8) | DESIGNED; E357's SPEC is `blocked` (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:8`) | |
| what SN7 fixes for this row: `SN18` adds *"the peers heard, the marks held, the routes joined and the read from its `.manifest`"* to the same data in the same module, and the router is generic in `B` | `docs/arcs/parts/shrednet-SN7.md:370`, `:402-409` | DESIGNED | |
| the table is linear: `links` and `buses` are `1` fields, and every def over it threads the table on every arm | `docs/arcs/parts/shrednet-SN7.md:331-334`; `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:164` | DESIGNED | |
| the three link arms, each fixing its pair: `nl-stream (2048 8)`, `nl-bus (2048 8)`, `nl-tether (1024 8)` | `docs/arcs/parts/shrednet-SN7.md:320-323`; `:371` (decision 2) | DESIGNED | |
| `connection-open` takes a `(Route I64)` of link ids and refuses an absent link, an arm whose pair is not `(n, h)`, an onward id outside 1 to 65534, and more than `h - 1` onward steps | `docs/arcs/parts/shrednet-SN7.md:337-341`; E357 SPEC `:166` | DESIGNED | |
| a bus hop that is not last makes every member of the bus forward, *"unless the router refuses such a route or the forwarder drops `slot-next` frames heard on a bus"* | `docs/arcs/parts/shrednet-SN7.md:410-415` (constraint 2) | DESIGNED | |
| a hop between two pairs re-makes the payload through `payload-make`, which refuses a length change. Whether a narrower pair rides a wider link, or the asker splits per route, is deferred to this row | `docs/arcs/parts/shrednet-SN8.md:253` (decision 11) | DESIGNED | |
| the router holds a `Mark`, a `HopTable` and the ways, with no payload field. The sender alone holds the `Route` | `docs/arcs/parts/shrednet-SN12.md:324-326` | DESIGNED | |
| the mark record, insecure, `fnv1a-64` | `docs/arcs/shrednet-arc.md:184` (`SN16`), open; FNV-1a-64 at `lib/protocol/apc.chiral:126-130` | none; the hash IMPLEMENTED | |
| the unsigned grant, bearer bytes the endpoint issued, checked at route formation | `docs/arcs/shrednet-arc.md:193` (`SN25`), open | none | |
| the holdings summary, which `route` reads out of `Table` | `docs/arcs/shrednet-arc.md:188` (`SN20`), open | none | |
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
   is the mark of its key, so resolving a party is routing by a mark, which is
   this router's own request type.
6. **A tether and a bus differ in pair.** Payload 1024 B against 2048 B, both
   at `H` 8 (`docs/arcs/parts/shrednet-SN7.md:371`). A hop cannot resize a
   payload: re-making refuses a length change
   (`docs/arcs/parts/shrednet-SN8.md:253`), and the hop's view holds no payload
   field (`.planning/REACH-MODEL.md:493`). Under the settled designs, then, a
   route that crosses from a bus to a tether cannot be followed. REACH-MODEL's
   *"mixed"* deployment is exactly that crossing, *"buses joined by tethers …
   the full model"* (`:191`).

### Prior art

The forks: one route or a ranked list, how a gate sits in a router, and one
payload length along a route or several.

- **Per-hop state and one length along a route.** `FD-53`
  (`records/findings.md:1323`) pins Sphinx, HORNET and TARANET, each
  transforming per-hop state at every hop. `SN8` cites Sphinx and HORNET as
  holding one length along a route (`docs/arcs/parts/shrednet-SN8.md:253`).
  No surveyed system carries two payload lengths on one route.
- **A gate at route formation.** Tor v3 onion services with client
  authorization encrypt the descriptor to credential holders, so an
  unauthorized client never obtains the route (`.planning/REACH-MODEL.md:129-132`).
  **Unpinned**, owed as one `research` row.
- **First match with fall-through.** HTTP routers and Elm's URL parser. These
  are `SN42`'s owed row (`docs/arcs/parts/shrednet-SN42.md:390-391`), still
  unpinned.
- **Path tables.** Reticulum keeps a path table per destination. It is Tier P,
  its description read and its code unread (`.planning/REACH-MODEL.md:24-26`).
  **Unpinned.**

Query run: `grep -n` over `records/findings.md` headings for `reticulum`,
`tor`, `onion`, `sphinx`, `mtu`, `route`, `routing`, `loopix`, `mixnet`,
`bloom`, `client auth`, `path`. `FD-53` is the only row that bears on the
forks.

## 3. The delta

Once §2 is subtracted:

1. **No `Hop` and no `Way`.** Neither type exists anywhere in the tree.
2. **`HopTable` lacks four fields:** the marks held, the peers heard, the open
   routes joined, and the routes joined under a grant.
3. **No router.** Nothing folds ways into a route, and nothing threads the
   linear table through that fold (fact 2).
4. **No read from a `.manifest`.** Nothing checks declared routes before they
   enter the table.
5. **Re-routing is unspecified** (fact 3).
6. **The gated router's use of the grant is unspecified** (fact 4).
7. **The pair along a route is unspecified** (fact 6). SN8 deferred it here.
8. **Four inputs are owed by other rows:** the mark `SN16` (now one row with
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
    E357 SPEC `:164`). `SN42`'s sketch signature becomes this data.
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
    which is the level-four disclosure of `.planning/REACH-MODEL.md:378-380`.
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
  - *Costs:* revisits of three specced elements. `SN8` decision 4: a link
    carries parcels of one pair (`docs/arcs/parts/shrednet-SN8.md:246`).
    `SN7` decision 2 and `connection-open`'s pair refusal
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

The forks differ in cost and in what they forbid, and the tree settles none of
them, so the row takes a SPEC (`docs/definitions/working-discipline.md`, the
build rule).

## 5. The call

**R1, F1, G1. Fork P goes to the author** (question N1). Every other part of
the design holds under either answer: the router's code differs by one check,
P-a's refusal or P-b's narrowest-pair report.

### The face

The types go in `lib/protocol/shrednet/hop-table.chiral`, the module `E357`
builds (`docs/arcs/parts/shrednet-SN7.md:402-409`). Every data is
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
  (w-peer   (party (Mark k)))   ; a party is the mark of its key (ruling, §1)
  (w-tether (link I64)))         ; w-near unbuilt (.planning/REACH-MODEL.md:311-313)
; HopTable gains (all unrestricted):
;   held   (Map (Mark k) Unit)                         the marks held
;   heard  (Map (Mark k) I64)                          a peer heard, by its mark, to its stream link
;   joined (Map (Mark k) (Route (Hop r)))              open routes joined, by destination party
;   joined-gated (Map (Mark k) (List (Pair (Grant g) (Route (Hop r)))))
(data HopTableRouted (… l p B r k)
  (hop-table-routed (answer (Maybe (Route (Hop r)))) (rest (List (Way r k))) (1 t (HopTable l p B))))
```

- `hop-table-route`, open, `->`, generic in `l p B r k`:
  `(Mark k) (1 (HopTable l p B)) (List (Way r k))` to `HopTableRouted`. Each
  arm works as follows:
  - `w-held`: `some (route-of hop-held nil)` when the mark is in `held`.
  - `w-bus b`: a one-step route on `b` when `links` holds an `nl-bus` with id
    `b`.
  - `w-tether t`: likewise, for an `nl-tether`.
  - `w-peer m`: the route in `joined` at `m`, when its first hop's link is
    present with that arm; otherwise `(route-of (hop-peer L) nil)` when `heard`
    maps `m` to a present stream link `L`; otherwise `none`.

  The first way that serves wins, and `rest` holds the ways after it. If none
  serves, the answer is `none` and `rest` is `nil`.
- `hop-table-route-gated`: the same request with `(Grant g)` added, per G1.
- `hop-table-read`: reads a manifest's declared open routes and puts them into
  `joined`. It threads the table and either answers it read, or refuses the
  whole read, naming the first refused row and why. A row is refused when:
  - `hop-held` appears in it;
  - a `hop-bus` hop is not the last hop (`SN7` constraint 2);
  - it has more than seven onward steps (`h - 1` at `H` 8; `connection-open`
    re-checks);
  - it fails N1's pair rule.
- `hop-table-hear-peer` (mark, stream link) and `hop-table-hold` (mark) insert
  into `heard` and `held`. `heard` is bounded by a room the SPEC fixes,
  `NodeLinkPlan`'s `heard-room` 256 being the precedent (E357 SPEC `:158`);
  an insertion past the room is refused. `hop-table-join-gated` inserts
  per G1.
- `hop-route-links`: the follower's map from a `(Route (Hop r))` to the
  `(Route I64)` that `connection-open` takes. It walks with `route-next` and
  builds with `route-of`, and answers `none` for a route whose first hop is
  `hop-held`. That route is served locally and is no connection.
- A deployment's manifest declares `(List (Way r k))`, its reach policy, which
  the program passes to the router, and
  `(List (Pair (Mark k) (Route (Hop r))))`, its open routes joined.

### Decisions

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | How the router answers over a linear table | RESOLVED: R1. The decision is still a `(Maybe (Route Hop))` value, and the table rides beside it | §2 fact 2; E357's pattern (SPEC `:164`); `SN42` decision 3 keeps `none` without a reason (`docs/arcs/parts/shrednet-SN42.md:286`); R2's split is refused by `SN13` Shape E and by `records/author-calls.md:798` |
| 2 | One route or several (`SN42` decision 2, deferred here) | RESOLVED: F1, first served, with `rest` returned for re-routing | the way list is the order (`.planning/REACH-MODEL.md:294`); F2 is `SN42`'s rejected B0; a failed give costs one retry (`:51`) |
| 3 | What names a peer in `w-peer` | RESOLVED: the party's mark, `(Mark k)`, by the 2026-11-22 ruling (a). `Hop`'s `hop-peer` carries the stream link's id, which is how `SN7` read `w-peer` (`docs/arcs/parts/shrednet-SN7.md:408`). That line holds of the hop, and the way names the party | the ruling, §1; requirement 4, *"reached by its identity through hops"*; under (a), resolving walkthrough step 0 (`.planning/SHREDNET-WALKTHROUGH.md:84-87`) is routing by a mark, so `SN21`'s resolution is this router with no second request type. `SN16`'s `Mark` is the one key type, comparator included |
| 4 | Which wins for one party: a declared route joined or a heard peer | RESOLVED: the joined route, then the heard adjacency | the manifest is the deployment's declared policy (`.planning/REACH-MODEL.md:306-308`). A heard name is self-asserted in the insecure form (`SN16`, `SN23`), so letting observation override declaration would let any neighbour that announces a party's mark capture traffic declared for that party. Hearing never replaces a joined entry |
| 5 | How the gated router uses the grant | RESOLVED: G1 | the gate is at formation (`.planning/REACH-MODEL.md:111-113`); a gated endpoint is never on a ceremonial route (`:232`); a grant names no holder (`records/author-calls.md:620`), so the table keys gated routes by destination and grant, never by holder. What a grant opens, and the endpoint's check, are DEFERRED(`shrednet/SN25`); the introduction the route carries is DEFERRED(`shrednet/SN22`) |
| 6 | The pair along a route (`SN8` decision 11) | **NEEDS-AUTHOR, N1** | §4 Fork P; no settled doc rules it |
| 7 | A bus hop that is not last | RESOLVED: refused at the read, and the one-step bus route is always last | `SN7` constraint 2 offers this refusal or a forwarder drop. Refusing at formation leaves downstream nothing to decide and stops every member of the bus forwarding (W7, `docs/banks/wire.md:761`) |
| 8 | Holdings: which holder serves | RESOLVED for now: a medium or peer way serves whenever its link or route exists. The summary filter is DEFERRED(`shrednet/SN20`), whose row places it in `route` | a wasted ask costs one retry (`.planning/REACH-MODEL.md:51`, `:374`), and F1's `rest` makes the retry mechanical. This is not a stand-in: nothing is built in the summary's place, and SN20 adds one check per arm |
| 9 | Where gated routes come from | RESOLVED: at run time only, through `hop-table-join-gated`. A manifest declares open routes and the way list, never a grant | a bearer grant is a credential, and a manifest is source compiled into the blob (`MAP.md:13`), so a grant in it would be a credential stored in source. The grant's issue is DEFERRED(`shrednet/SN25`) |
| 10 | The manifest's literal-only check | DEFERRED(`E163`) | today the loader type-checks a manifest and does not check its kind (§2); `hop-table-read` validates every route row whatever produced it |
| 11 | Link ids in declared routes | RESOLVED as a named limit: a declared route names its first link by the id `E357`'s counter gives it (`next-link`, E357 SPEC `:165`), and onward ids are as the next nodes declare them. Ids are stable across runs only when links open in the same order, and the program that opens a deployment's tethers from its rows is DEFERRED(`shrednet/SN29`). The router checks the first link's presence and arm at each call | onward ids live in other nodes' spaces and the router cannot check them locally; `connection-open` range-checks them |
| 12 | The index | RESOLVED: `Hop`, `Way` and the result data are `CryptoForm`-first; one constant for the route part, owned by this module; consumers stay polymorphic | `docs/arcs/parts/shrednet-SN1.md:258`; `SN31`'s per-hop keys on joined routes are the route part's upgrade (`docs/arcs/shrednet-arc.md:163`) |
| 13 | Names | RESOLVED: `Hop`, `Way` and the four `w-` arms HOLD (`docs/arcs/parts/shrednet-SN41.md:232`); `HopTable` per `:233`. The routers take `E357`'s prefix, `hop-table-route` and `hop-table-route-gated`, so the bare `route` stays the primitive's (`records/author-calls.md:786`; `docs/arcs/parts/shrednet-SN42.md:297`). The hop arms take `hop-`. Every other name is grepped against `E342`'s rules at SPEC time | |
| 14 | Purity and totality | RESOLVED: every def here is `->`, and each recurses only on a list or a route. Totality is held by `E11`'s classifier under a `(total)` profile in the gate | `SN42` decision 6 leaves a router's arrow to its own declaration |

### The question for the author

**N1, the pair along a route.** May one route cross from a bus or local
stream to a tether? Today a tether's parcel carries 1024 B and a bus's 2048 B,
and a hop cannot resize a payload it has no field to read. (a) No: a route
keeps one parcel size. It builds now, but buses joined by tethers, which
REACH-MODEL calls the full model, can route only inside one size class.
(b) Yes: the whole route runs at its narrowest size, padded inside wider
frames. This costs revisits of `SN8`, `SN7` (`E357`) and `SN10` (`E354`), and
each hop learns, through the length it already reads, that the route crosses
a narrower medium. (c) The asker splits the value per route. That waits on
`SN32`'s chunked mark and still meets (b)'s frame question. **Recommended:**
(b), because (a) forbids a deployment the model names as complete and (c)
reduces to (b).

## The position

The router performs a lookup keyed by input nobody trusted
([[banks/attack-position]] Shard 11, swept by `LE53`,
`docs/banks/attack-position.md:306-319`). The requested mark and a `w-peer`
party may come from a fetched document (walkthrough step 0), and the keys of
`heard` are announced by neighbours. Shard 6 (`:131-134`) is not reached: no
link id, mark or party computes an offset. Links are found by comparing ids
over `NodeLinkVec`, and ids reach the frame only through `connection-open`'s
range check and `SN10`'s encoder.

| class | CWE | today | held by |
|---|---|---|---|
| a key set chosen to collide, the bucket degenerating to a list | 407 | nothing built | construction: every keyed field is an E27 AVL map (`lib/prelude/map.chiral:1-8`), `O(log n)` for any key set, with no hash |
| keys sharing long hash prefixes, deepening the trie | 407 | | not reachable: no trie and no hash |
| memory consumed by inserts | 400 | | `heard` is bounded by its room, and an insertion past it is refused (gate row); `joined` is bounded by the manifest's rows; `held` and `joined-gated` grow from the instance's own stores and grants, R19's unbounded holder storage, a W7 limit (`docs/banks/wire.md:761-763`) |
| output order drawn from hash order | none | | construction: the router never iterates a map; order is the way list alone |
| lookup time revealing a key or its presence | 208 | | limit: the lookups are not constant time. They run in the asker's own process, and an ask leaves only on `E347`'s fixed beat (`SN9`), so lookup time does not reach the wire. The grant compare in G1 is the asker's own grant against its own table; the endpoint's compare is `SN25`'s |
| recovering the hash or its key to aim the collision | 407 | | not reachable: no hash |

Two classes outside the shard:

- **Route amplification, a route naming one node more than once** (RFC 5095,
  unpinned per `SN42`'s residue). It is bounded by the seven onward steps the
  read and `connection-open` enforce, and by refusing a bus hop that is not
  last. A repeat among onward ids sits in foreign id spaces and cannot be seen
  locally. That is a limit under W7.
- **Peer capture by a self-asserted mark.** In the insecure form any neighbour
  can announce any party's mark. Decision 4 keeps a declared route ahead of a
  heard one. Binding the mark to a key is `SN33`'s upgrade
  (`docs/arcs/shrednet-arc.md:165`). [[bug-classes]] has no row for this
  class, which is named for the register.

The manifest is the deployment's own source, read by the loader like any
module. It holds no grant (decision 9). Who may change it is `E162`'s custody
question (`docs/elements/catalog.md:479`).

## 6. The mint packet

- **Elements:** one. Each part constrains the others: `Way`'s arms are the
  router's cases, `Hop`'s arms are what the read validates and what
  `hop-route-links` maps, the table's four fields are what each arm reads, and
  the two routers share one fold.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Depends on:** `E350` (built); `E357` (its module and `HopTable`, SPEC
  `blocked`); `shrednet/SN16`, merged with `SN23` by the ruling (`Mark` and its
  comparator); `shrednet/SN25` (`Grant` and its equality); `E341`; `E27`
  (built). It builds after all of them. `SN20`, `SN22`, `SN29` and `E163` are
  consumers or follow-ons, not build dependencies.
- **Catalog row:**
  `| E<NN> | **The router: Hop and Way, the fields HopTable gains, the read from a .manifest, and two routers, open and gated, each answering a route or none.** In lib/protocol/shrednet/hop-table.chiral, CryptoForm-first per E341: Hop (hop-held, hop-bus, hop-peer, hop-tether, each but held naming a link id); Way (w-held, w-bus, w-peer naming a party by the mark of its key, w-tether; w-near unbuilt); HopTable gains held, heard, joined and joined-gated, each an E27 map keyed by the mark; hop-table-route and hop-table-route-gated thread the linear table and answer (Maybe (Route Hop)) with the ways after the one that served, first served wins, none carrying no reason; the gated router reads only routes joined under an equal grant, and w-bus and w-tether answer none in it; hop-table-read takes a manifest's declared open routes and refuses held hops, a bus hop that is not last, and more than seven onward steps; hop-route-links maps a route to connection-open's link ids. No grant in a manifest. The pair along a route waits on the author | primitive | shrednet/SN42's route (E350); FD-53 (one length along a route, per-hop state); Tor v3 client authorization for a gate at route formation, owed research | OURS | the router of shrednet/SN18, REACH-MODEL's route over Way, so an asker decides once and everything downstream follows | SH |`
- **Ledger row,** appended after `E377` (`docs/elements/ledger.md:630`):
  `| E<NN> | hop-table | design | the router: Hop, Way, HopTable's held, heard, joined, joined-gated, hop-table-route, hop-table-route-gated (HopTableRouted), hop-table-read, hop-table-hold, hop-table-hear-peer, hop-table-join-gated, hop-route-links in lib/protocol/shrednet/hop-table.chiral; a native judge and its phase: each way's arm served and refused, first served with rest, the gated router refusing a wrong grant and every bus and tether way, the read's four refusals, the heard room, the module total; run mutants | shrednet/SN18, shrednet/SN42, E350, E357, shrednet/SN16, shrednet/SN25, shrednet/SN20, shrednet/SN22, shrednet/SN29, E163, E341 | SH |`
- **Gate rows,** for the SPEC to fix:
  - G1: `w-held` serves a held mark and refuses one not held.
  - G2: `w-bus` and `w-tether` serve a present link of their arm and refuse an
    absent id or an id of another arm.
  - G3: `w-peer` serves a joined route ahead of a heard adjacency for the same
    mark, and serves the adjacency when nothing is joined.
  - G4: first served. For ways `[w-tether absent, w-held, w-bus]` the answer
    is `hop-held` with `rest = [w-bus]`, and calling again with `rest` serves
    the bus.
  - G5: no way serves, so the answer is `none` with `rest = nil`.
  - G6: the gated router serves a gated route only under an equal grant,
    answers `none` under an unequal one, and answers `none` for `w-bus` and
    `w-tether`.
  - G7: the open router never answers a route that exists only in
    `joined-gated`.
  - G8: the read refuses a held hop, a bus hop that is not last, and eight
    onward steps, each naming its row.
  - G9: a `heard` insertion past the room is refused.
  - G10: `hop-route-links` maps hops to ids in order and answers `none` for
    `hop-held`.
  - G11: the module compiles under `(total)`, and every data carries a
    `CryptoForm`.

  Mutants: the fold taking the last serving way (G4 red); `rest` keeping the
  way that served (G4 red); the gated compare dropped (G6 red); the open
  router reading `joined-gated` (G7 red); heard ahead of joined (G3 red); the
  bus-last check dropped (G8 red).
- **Size:** about eight files and 650 lines. In `hop-table.chiral`, about 280:
  two data and the result data (~45), four fields (~10), two routers and the
  per-way arms (~100), the read (~70), three inserts (~35), and
  `hop-route-links` (~20). The judge is about 220 lines and its shell about
  100, against `E350`'s 150 and 90 for seven rows
  (`docs/arcs/parts/shrednet-SN42.md:352-358`), scaled to eleven. Add a sample
  manifest (~30), two refusal fixtures (~15 each), one phase line, and the
  names in `E342`'s file. It is a leaf, with no compiler generation.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]],
  [[banks/attack-position]], [[banks/capability]], `E27`, `E163`, `E341`,
  `E342`, `E350`, `E354`, `E357`, `shrednet/SN7`, `shrednet/SN8`,
  `shrednet/SN10`, `shrednet/SN12`, `shrednet/SN16`, `shrednet/SN20`,
  `shrednet/SN21`, `shrednet/SN22`, `shrednet/SN23`, `shrednet/SN25`,
  `shrednet/SN29`, `shrednet/SN31`, `shrednet/SN33`, `shrednet/SN42`.

Every `E#` named is minted. Every roster row named exists in its arc.

### Residue for the orchestrating session

This run writes only this file, so these are named for homing:

1. **Record the 2026-11-22 ruling** in `records/author-calls.md:793`. It is
   now (a), with `SN16` and `SN23` merged, and REACH-MODEL's `Seal` as a
   party's address retired. Re-spell `SN23`'s arc row and `SN41`'s
   `seal`/`identity` lines (`docs/arcs/parts/shrednet-SN41.md:242-243`), which
   defer to the open question.
2. **Register N1** as an author-call row and set this design's audit to wait
   on it.
3. **Re-spell `SN18`'s roster row** (`docs/arcs/shrednet-arc.md:186`), which
   still reads *"refusal as an empty hop list"* and *"`Table`"*. `SN42`'s
   residue 1 named the first.
4. **A revisit of `SN42`'s sketch** at `docs/arcs/parts/shrednet-SN42.md:303-304`,
   which types the table as an unrestricted argument. Under decision 1 the
   router threads it. The decision is still `(Maybe (Route Hop))`.
5. **`SN7`'s line `:408`** reads *"a local stream as `w-peer`"* naming a link
   id. Under decision 3 it holds of `hop-peer`, and `w-peer` names a party.
6. **One `research` row** pinning Tor v3 client authorization and Reticulum's
   path table, beside `SN42`'s owed RFC row.
7. **For the register:** peer capture by a self-asserted name has no
   [[bug-classes]] row.
