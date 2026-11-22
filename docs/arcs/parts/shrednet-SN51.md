---
row: shrednet/SN51
arc: shrednet
title: the program's failure report: on `mc-mismatch` the program looks up the route it handed `asker-put` from the asker view's mark and calls `E381`'s `hop-table-fail` with the mark and that route; no row covers that lookup or the call site (`SN-62`, `SN-64`; `docs/arcs/parts/shrednet-SN17.md` §18). Found 2026-11-22 by `SN-64` as unhomed residue
kind: law
origin: connect
req: 4
status: draft
updated: 2026-11-22
---

# shrednet/SN51: the program's failure report: on `mc-mismatch` the program looks up the route it handed `asker-put` from the asker view's mark and calls `E381`'s `hop-table-fail` with the mark and that route; no row covers that lookup or the call site (`SN-62`, `SN-64`; `docs/arcs/parts/shrednet-SN17.md` §18). Found 2026-11-22 by `SN-64` as unhomed residue

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every give the asker joins and judges `mc-mismatch` reaches
  `E381`'s `hop-table-fail` with the entry's mark and the route that entry was
  put by, at the one place every fetch passes, so no lie leaves the router's
  record unwritten and no record falls on a route the parts did not come over.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], "**Reach by identity,
  under rules.** A party is reached by its identity through hops and by no
  global name, and a rule is what puts a value up" (`docs/arcs/shrednet-arc.md:151-152`).
  The record keeps a later fetch off a lying way; the report is what writes it.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 at `9f7add21` with the working tree, text-level. No
`lib/protocol/shrednet/` directory exists (`ls lib/protocol/`), so every shard
below is an audited SPEC or a design, unbuilt.

- **Bank:** [[banks/wire]] lists the reach shards absent (`docs/banks/wire.md:96`).
  The position is [[banks/attack-position]] Shard 11, swept twice for this
  record: *"a holder whose give failed the check asked again"*
  (`docs/banks/attack-position.md:632`), whose retry is held *"by design and
  not built: the program hands the router the route it followed"*, and the
  four classes of the record itself (`:634-643`). The call site those rows
  lean on is the delta. §The position copies the rows that touch it.

| what exists | where | rung | reached by |
|---|---|---|---|
| the record's write: `hop-table-fail` over a `(Mark v)`, a `(Route (Hop r))` and the table, answering `HopTableFailR`; a `hop-held` first hop, an absent first link or one of another arm answer `hop-table-fail-none`; closed links' records dropped; the kind by the route; the room | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:1172-1196`; design `docs/arcs/parts/shrednet-SN18.md:1569-1585`, `:1673-1706` | SPEC re-audited PASS (`:1303-1365`), unbuilt | nothing: no def or SPEC step calls it outside `E381`'s own G21 to G25 (`:1215-1248`) |
| the record's read: `hop-route-failed`, in the three per-way helpers | E381 SPEC `:1153-1171` | as above | the three routers |
| the verdict: `AskerView` holds `mark` and `verdict`; `asker-hear` joins the parts and answers `(asker-view mark (mark-check mark-crypto-form mark bytes))`, the mark the entry's own | `docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:241`, `:283-299` (`:295`) | SPEC re-audited PASS (`:1108-1139`), unbuilt | the caller, through `AskerHeardR`'s `done` (`:255-256`) |
| the entry: `AskedEntry ((l CryptoForm))` holds `mark`, `link`, `span`, `n`, `h`, `seq`, `cursor`, `next`, `out`, `landed`, `parts`; no route. `Asked ((l) (p))` | E391 SPEC `:242-251` | as above | `asker-put`, `asker-hear`, `asker-expire` |
| the table threaded: `asker-put` and `asker-hear` take it at `(HopTable node-link-crypto-form parcel-crypto-form B r v party-crypto-form g)`, `asker-put` generic in `r` and taking the route; the asker imports `protocol/shrednet/hop-table` and calls `hop-table-link` | E391 SPEC `:232-235`, `:260-267`, `:283-284` | as above | |
| the link rule: a part only from the entry's `link`, the route's first link | E391 SPEC `:272`, `:287`; `docs/arcs/parts/shrednet-SN17.md:236` | as above | A10 |
| one step only: `asker-put` refuses a `hop-held` first hop and a route with onward steps | E391 SPEC `:262-263`; SN17 decision 7 (`:239`) | as above | A8 |
| the duty as written: *"the program, holding the route `HopTableRouted` answered for that mark, the route it put by, hands that mark and that route to the router's `hop-table-fail` on an `mc-mismatch`"*; the caller keeps its copy keyed by the mark's digest; a route in the entry and the view *"weighed and not taken"* | SN17 decision 14 (`:246`), §18 (`:1444-1452`); E391 SPEC §13 (`:1071-1079`) | words only: no row, no gate row (E391 SPEC `:1097-1099` adds none), no def | nothing |
| the placement argument SN17 made for the record: the program skipping a way itself *"puts the rule in every caller"* | SN17 `:1320-1321` | settled | |
| the caller composes roles: it pops `connection-hear`, decodes once and hands a `reach-give` to `asker-hear` | E391 SPEC `:81`; `docs/arcs/parts/shrednet-SN21.md:284` (decision 14) | settled | |
| an asker entry already holding its route: `SignpostAskedEntry ((r CryptoForm))` with `route (Route (Hop r))` beside `link`, `SignpostAsked ((l) (p) (r))`, the route handed back in `signpost-heard-fetch` | `docs/elements/specs/E402-signpost-fourth-verb-partys-current-SPEC.md:285-289`, `:322-337` | SPEC, unbuilt | `E402`'s caller |
| `v` at the caller: the router's request and `asker-put` both take the mark's form, so the view's mark passes as `hop-table-fail`'s `(Mark v)` | SN17 `:1439-1443`; E391 SPEC `:1067-1070` | settled | |
| who composes: no element is a node program; `E403` rewrites *"the program's way list"* and owns no fetch | `docs/elements/specs/E403-tether-deployments-declared-rows-opened-SPEC.md:39` | | |

### Prior art

libtorrent's seam is the fork this row decides. The hash verdict arrives in
`torrent::on_piece_verified` (LTTORRENT:4195-4197), which calls
`piece_failed(piece)` itself on a failed check (:4287-4290); `piece_failed`
(:4685) penalizes the peers that sent the piece (:4755-4774) and only
notifies extensions (:4764-4769). The component that judges the hash makes the
report, and the application is told. Pinned by FD-249
(`records/findings.md:6945`); this run read the pin further at those lines.
No query was run for Bitswap's or NFD's seam; nothing here leans on them.

## 3. The delta

The record, its read, the verdict and the route all exist in audited SPECs.
Three things are missing:

1. **The route at the verdict.** The entry keeps the route's link alone
   (E391 SPEC `:242`, `:272`), so at `mc-mismatch` nothing beside the asker's
   own entry names what the fetch was put by, and the only holder of the route
   is a caller map that no row, def or gate carries.
2. **The call.** No def calls `hop-table-fail` on a verdict. A program
   composing `E391` and `E381` as their SPECs read today leaves the record
   unwritten and loses nothing it can observe: the view still says
   `mc-mismatch` and the next way still serves.
3. **The gate.** `E381`'s G21 to G25 call `hop-table-fail` by hand. `E391`'s
   A6 and W3 read the verdict and the view's mark; K39's *breaks* cell names a
   missed record "through the caller" (`:1005`), and no row observes a record.

**Verdict:** a real delta, small, inside one element's face.

## 4. The shapes

The tree does not settle the seat: SN17 put the duty in "the program"
(`:246`) and no element is that program (§2). Four seats differ. A fifth,
`E403`'s tether module, holds the way list's rewrite and no fetch, so it
carries no verdict and is not a candidate.

### Shape A: the caller's duty, as SN17 §18 left it
- **Form:** no def. Each composing program keeps a map from a mark's digest to
  the route it handed `asker-put`, updates it on every put the asker accepts
  and on every `asker-expired` mark, and on an `mc-mismatch` view calls
  `hop-table-fail`. Each program's own gate checks it. The row closes onto its
  consumers.
- **Costs:** a second map keyed by the asker's own digests, kept in step with
  `entries` from outside: a put the asker refuses (`asker-put-asked`,
  `asker-put-full`, `:262-271`) must leave it untouched, and an expiry must
  clear it, or a later fetch of that mark on another route reports against
  the first. Every program carries the same thirty lines and the same gate.
- **Forbids:** nothing. A program that forgets the call loses the record and
  sees no difference (§3 item 2), the rule in every caller that SN17
  `:1320-1321` refused for the skip.

### Shape B: the asker reports (a fold into `E391`)
- **Form:** `AskedEntry` gains `route (Route (Hop r))` beside `link`, and
  `Asked` gains `r`, `E402`'s `SignpostAskedEntry` and `SignpostAsked` form
  (E402 SPEC `:285-289`). `asker-put` stores the route it was handed.
  `asker-hear`, at the join, cases the verdict: on `mc-mismatch` it calls
  `hop-table-fail` with the entry's mark and route over the table it already
  threads, cases `HopTableFailR`'s three arms back to the table, counts
  `hop-table-fail-none` and `hop-table-fail-full` in one new counter
  `unrecorded`, and answers the view unchanged. Every other verdict, and every
  expiry, calls nothing.
- **Costs:** one field, one type parameter on two records, one arm, one
  counter, three gate rows and four mutants in `E391`. `asker-hear`'s table
  is fixed at `v` = `mark-crypto-form`, which every caller's already is (SN17
  `:1439-1443`). SN17 §18's weighing of the route in the entry (`:1450-1452`)
  turns: its reason, that decision 4 needs the link alone, held while the
  link was the entry's only reader of the route, and the report is a second.
  The view's half of that weighing holds.
- **Forbids:** a fetch ending in a lie with no record written; a record on a
  route other than the one the parts came over, since the route and the link
  test are one entry's; a record on an expiry or on a verdict the asker's own
  guard produced. A program wanting a threshold cannot get one by skipping
  the call; a threshold is `hop-table-fail`'s value (SN18 §19 item 5).

### Shape C: a fetch module (a new element)
- **Form:** `lib/protocol/shrednet/fetch.chiral` composes the router, `asker-put`
  and `asker-hear`, holding the digest-to-route map and making the call.
- **Costs:** a new face, record and gate; Shape A's second map, kept in step
  with `entries` from one module in place of many; a program calling
  `asker-hear` directly still bypasses it.
- **Forbids:** what Shape B forbids, for programs that go through it.

### Shape D: the router remembers what it answered (a fold into `E381`)
- **Form:** each routing call records the route it answered by digest, and
  `hop-table-fail` takes the mark alone.
- **Costs:** state per routing call in a fold that is stateless across calls
  (F1, `docs/arcs/parts/shrednet-SN18.md:202-204`); routes answered and never
  put (`asker-put` refuses seven ways, E391 SPEC `:253-255`) need their own end and room;
  the router learns the asker's lifecycle.
- **Forbids:** what Shape B forbids, at the cost of a second bounded table.

## 5. The call

- **Chosen:** Shape B. The asker is the one place every fetch passes between
  its put and its verdict; it already holds the entry, the link the parts were
  accepted from, and the table, threaded. The record stays the router's
  (SN17 §16, `:1317-1324`), and the asker still keeps nothing past an entry's
  life: it writes into the router's table at the moment the entry leaves.
  libtorrent's verifier reports the failed piece itself and tells the
  application after (§2, prior art). Shapes A and C keep a second map in step
  with the asker's entries from outside it; Shape D grows the router a table
  of answers never put.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the call lives | RESOLVED: in `asker-hear`, Shape B | SN17 `:1320-1321` refused a rule in every caller for the skip, and the report is its other half; `records/author-calls.md:605`, `:612`: the canonical setting is the most hardened, and a report that cannot be forgotten is it |
| 2 | Whether this breaks decision 14's "the asker keeps nothing past an entry's life" | RESOLVED: no | the route lives in the entry and leaves with it; the record lives in `E381`'s table (SN17 `:246`, `:1317-1324`) |
| 3 | SN17 §18's route in the entry, weighed and not taken (`:1450-1452`) | RESOLVED: taken for the entry, the view unchanged; carried out as a `revisit` of `shrednet/SN17` against this design | the entry gains a second reader of the route; E402 SPEC `:285-289` holds the same pair, route and link, in a sibling asker entry |
| 4 | Which verdicts report | RESOLVED: `mc-mismatch` alone | `mc-short` arises only from the asker's own size guard, unreachable after `asker-put`'s ceiling (E391 SPEC `:296-298`); the join writes exactly `size` bytes, so `mc-over` does not arise; an expiry failed no check (SN17 `:1461-1462`, decision 10) |
| 5 | `v` at `asker-hear` | RESOLVED: `mark-crypto-form` | the router's request and `asker-put` already take the mark's form at every caller (SN17 `:1439-1443`; E391 SPEC `:1067-1070`) |
| 6 | What the asker does with `hop-table-fail-none` and `hop-table-fail-full` | RESOLVED: counts both in `unrecorded`, answers the view unchanged | `none` is a first link closed or relinked since the put, whose record could serve nothing (E381 SPEC `:1176-1179`; SN-65); `full` costs one retry (`docs/arcs/parts/shrednet-SN18.md:1646-1659`) |
| 7 | A threshold or a lapse before a record | DEFERRED(`E381`) | a profile's value inside `hop-table-fail` off the canonical, unbuilt (SN18 §19 item 5, `:1660-1664`); the call stays unconditional |
| 8 | A route of several hops | DEFERRED(`shrednet/SN49`) | `asker-put-long` refuses it today (E391 SPEC `:263`); the entry holds the whole route, so the per-mark key (`:1586-1601`) applies when `SN49` lifts the refusal |
| 9 | The gate | RESOLVED for `E391`'s SPEC revisit to carry: rows R1 to R3 and mutants U1 to U4 below, numbered there | §3 item 3 |

**Gate, for `E391`'s SPEC.** Two tables over a dialed stream, as W1 and W3.

- **R1:** the holder sends one wrong byte (W3's relay): the view answers
  `mc-mismatch`; `hop-table-route` over `[w-peer P]` then answers `none` for
  that mark and for another (a one-step stream route, link-wide), and
  `unrecorded` is 0.
- **R2:** the same over `w-bus`: `none` for that mark, the bus for another.
- **R3:** nothing recorded: a value ending `mc-held` (A1) and an entry ended by
  `asker-expire` (A7) each leave `[w-peer P]` serving; a fetch whose first
  link closed between put and verdict answers `mc-mismatch` with `unrecorded 1`.

| # | edit | breaks | red set |
|---|---|---|---|
| U1 | the call dropped | a liar asked again | R1, R2 |
| U2 | the call on every verdict | a held value records against an honest holder | R3 |
| U3 | the call handed `(route-of (hop-peer link) nil)` rebuilt from the entry's link | a bus fetch records link-wide | R2 |
| U4 | the call on each `asker-expired` mark | a silent holder recorded as a liar | R3 |

## The position: Shard 11, at the report

The report writes a denial record, so a report is a position. The bank's
rows for the record (`docs/banks/attack-position.md:632`, `:634-643`) hold
the record once written; the classes below are the call site's. Copied from
the bank where it already answers, new where the call site opens one.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a lie detected and never reported, the liar asked again | 390 (`:337`), 799 (`:651`) | the bank's row `:632` holds it *"by design and not built"* through a call no row carries | construction: `asker-hear`'s `mc-mismatch` arm makes the call; no caller path runs between the verdict and the record; gate R1, R2, U1 |
| a report against a route the parts did not come over: a caller map stale after an expiry or a refused put | 706 (`:600`) | Shape A's map | construction: the route is the entry's own, and the parts were accepted only from that route's first link (decision 4, E391 SPEC `:287`); no second map exists; gate U3 |
| the route moved between the put and the verdict: a relink, a heard entry dropped and heard again | 367 (`:322`) | | construction: the record takes the route followed, and `hop-table-fail` records nothing when its first link is gone or of another arm (E381 SPEC `:1176-1179`); a relinked tether's new id serves unrecorded (`docs/arcs/parts/shrednet-SN18.md:1622-1640`); gate R3 |
| a forged mismatch: a part from another link, or a give for a mark not asked | 345 (`:303`), 346 (`:304`) | | construction: dropped and counted before any byte is kept (A10, A3; bank `:629`) |
| a forged mismatch on the entry's own link, unsealed | 924 (`:696`), 345 (`:303`) | | limit until `shrednet/SN30` seals frames, the bank's row `:641`: the forger places a record against an honest neighbour that outlasts it for the link's life |
| a record for the node's own fault: an expiry, or the asker's own guard | 754 (`:607`) | | construction: `mc-mismatch` alone reports (question 4); gate R3, U2, U4 |
| one failure reported twice | 837 (`:673`) | | construction: an entry leaves at its join, so one verdict per entry; a second report of a held record answers recorded with nothing added (E381 SPEC `:1187-1188`) |
| reports filling the record room | 770 (`:622`) | | the bank's row `:640`: closed links first, a record past the room refused and counted here in `unrecorded` |

[[bug-classes]] names neither CWE 390, an error detected and not acted on,
nor CWE 706, a stale or wrong reference resolved at use (grep of
`docs/definitions/bug-classes.md` for both, 2026-11-22): named for the
register.

## 6. The mint packet

- **Elements:** none new. The row folds into `E391` (`shrednet/SN17`): the
  route field, the call and its gate change one face that `E381`'s face
  constrains, and every other part of the composition is already minted.
  The roster row's element field reads `E391` once the SPEC revisit lands.
- **Band:** none drawn.
- **Catalog row:** none written. `E391`'s row (`docs/elements/catalog.md:822`)
  names no liar and stands.
- **Ledger row:** none written. `E391`'s row (`docs/elements/ledger.md:644`)
  stands.
- **Size:** in `asker.chiral` about 25 lines beside Step 3's 220
  (E391 SPEC `:307`): the field, the parameter on two records and their
  vector walks, the stored route, the mismatch arm casing three result arms,
  the counter. About 30 lines of fixture and 15 of judge for R1 to R3, inside
  Steps 5 and 6. Step 0 already waits on `E381`'s build (E391 SPEC `:72`).
- **Owed, in order:**
  1. `pipeline-audit` at DESIGN level of this file.
  2. `revisit` of `shrednet/SN17` against it: decision 14 (`:246`), §16's
     view paragraph (`:1326-1331`), §18's route weighing (`:1444-1452`) and
     its residue 1 (`:1491-1493`).
  3. `revisit` of `E391`'s SPEC: Step 3's entry, record and `asker-hear`,
     R1 to R3, U1 to U4, §13's caller paragraph and residue (`:1071-1079`,
     `:1103-1105`); then its SPEC re-audit.
  4. Words only, at each next revisit: `E381`'s SPEC residue 3
     (`:1286-1290`) and `SN18` §19 residue 1 (`:1771-1775`) name *"the
     asker's caller"*, which becomes the asker.
- **Residue, named for homing:**
  1. `E402`'s key check: a signpost whose key fails its party mark
     (`signpost-checked-key mc-mismatch`, E402 SPEC `:537`) is a lie by the
     answering link that no record reaches; `E402`'s fetch of the signpost
     itself records through `E391` under this shape. No row covers the key
     liar.
  2. The bank gains this section's rows when the design passes audit.
  3. Nothing under `lib/` or `prog/` changed.
- **Related:** [[arcs/shrednet-arc]], [[banks/attack-position]],
  `docs/arcs/parts/shrednet-SN17.md`, `docs/arcs/parts/shrednet-SN18.md`.

Every `E#` named here is minted.
