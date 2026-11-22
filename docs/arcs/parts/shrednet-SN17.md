---
row: shrednet/SN17
arc: shrednet
title: the verbs as parcel kinds over a connection: `ask M` out, `give M bytes` back, the asker checks the bytes against `M` (`.planning/REACH-MODEL.md:35`). Whether `have` exists, R5 (`.planning/REACH-MODEL.md:755`), is settled in its design
kind: primitive
origin: new
req: 4, 5
status: audited
updated: 2026-11-22
---

# shrednet/SN17: the verbs as parcel kinds, ask and give between adjacent nodes, and R5

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a destination's payload reads as one of two verbs. An asker
  puts `ask M` on a connection; a holder that hears it and holds the value
  answers `give M bytes` in as many parcels as the value needs; the asker
  assembles the parts, bounded by `M`'s own `size`, and judges the whole by
  `E385`'s `mark-check` (`.planning/REACH-MODEL.md:35`). R5, whether a third
  verb `have` exists (`:755`), is settled here. The give's way back over a
  route of more than one node is `shrednet/SN49` (`docs/arcs/shrednet-arc.md:216`);
  this row names that boundary exactly.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules. A party is reached by its identity through hops and by no
  global name"* (`docs/arcs/shrednet-arc.md:151-155`): the walk's steps are
  asks and gives, and a value is reached by its mark. Requirement 5,
  *"Insecure says so in its type, and the upgrade changes only the index"*
  (`:156-159`): the verbs ride `SN30`'s sealed payload and `SN32`'s secure mark
  with no change to their callers.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 against the working tree, reading. No probe was run:
`lib/protocol/shrednet/` does not exist, and every face this row consumes is
an audited SPEC or a minted design, cited below.

- **Bank:** [[banks/wire]]. §1 lists the verbs absent (`docs/banks/wire.md:96`),
  and the arc's census row for the verbs reads DESIGNED only in
  `.planning/REACH-MODEL.md` (`docs/arcs/shrednet-arc.md:75`). No bank holds ask and give as a shard of
  their own. [[banks/attack-position]] holds the three positions this row
  takes, each swept: Shard 4's parcel decoder (`docs/banks/attack-position.md:326-354`),
  whose length row hands *"the content length inside the payload"* to this
  row (`:341`); Shard 1's byte builder (`:60-88`); Shard 11's lookup keyed
  by input nobody trusted (`:311-324`). The sweep is the section after §5.

| what exists | where | rung | reached by |
|---|---|---|---|
| the verbs: *"`ask M` goes out, `give M bytes` comes back, and the bytes are checked against `M`"*; a fetch of an immutable value needs *"no handshake, no session, no identity and no cipher"* | `.planning/REACH-MODEL.md:35`, `:38-40` | DESIGNED | this row |
| who reads which mark field: `alg` the verifier, `digest` after the parcel lands, `size` *"the receiver, before accepting anything"*, `chunk` the asker's own router; what crosses the wire is separate | `.planning/REACH-MODEL.md:64-72`, `:88-90` | DESIGNED | this row |
| the wire budget names the field the holder reads: *"a mark's digest … the holder"*, now 24 B | `.planning/REACH-MODEL.md:626`; `docs/arcs/parts/shrednet-SN16.md:57` | DESIGNED | this row |
| the chain: *"a holdings summary says who has it, and the ask goes to them"*; the content question, *"who holds mark `M`"*, is the summary's; the summary is a document fetched by the verbs | `.planning/REACH-MODEL.md:51`, `:357-361`, `:375-376` | DESIGNED | `SN20` (`docs/arcs/shrednet-arc.md:188`), open |
| cover is discovery: *"a summary fetch **is** a fetch"*, and *"a holder that serves some asks and never others separates real from cover"* | `.planning/REACH-MODEL.md:383-394`, `:396-399` | DESIGNED | `SN45`, `SN47`, open |
| a hop never reads an ask to decide whether it could serve it; R2 narrowed: *"§8's summary replaces gossip"*; R16 unruled | `.planning/REACH-MODEL.md:42-44`, `:752`, `:766` | DESIGNED | |
| the receiver's cost: *"answer an ask … 1 lookup, 1 read … one give"*; the sender's: *"verify a parcel … the sibling path rides the give"* under a chunk tree | `.planning/REACH-MODEL.md:609`, `:584` | DESIGNED | |
| a whole mark is not resumable; the chunked case *"makes a fetch resumable, splittable across peers and verifiable one parcel at a time"* | `.planning/REACH-MODEL.md:76-82` | DESIGNED | `SN32` (`docs/arcs/shrednet-arc.md:200`), open |
| the mark: `(Mark l)`, `mark-of`, `mark-size`, `mark-digest-get`, `mark-digest-bytes` (24 B), `mark-digest-of` (parses exactly 24 B with a zero tail, else `none`), `mark-digest-same`, and `mark-check` answering `mc-held` with the bytes, `mc-short`, `mc-over` or `mc-mismatch`, size tested first | `docs/arcs/parts/shrednet-SN16.md:354-369`; `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md` | SPEC audited (`E385`), unbuilt | this row |
| two questions `SN16` handed here: the write bound across parcels, *"Its sink reads `mark-size` before accepting and bounds every write at it"*, and what of a mark crosses the wire; `SN16` supplies the 24 B form, its parse *"and the comparison a holder needs (`mark-digest-same`)"* | `docs/arcs/parts/shrednet-SN16.md:390`, `:391` | audited | this row |
| no total order over `MarkDigest` or `Mark`: `E385`'s face has equality alone, while `SN18` lists *"`Mark` and its comparator"* among its inputs | `E385` SPEC (grep `cmp`, `compar`, `Ord`: no face entry); `docs/arcs/parts/shrednet-SN18.md:448` | absent | `SN18`, this row |
| the payload: `(Payload f n h)` at the three rows `(2048 8)`, `(1024 8)`, `(256 3)`, `payload-make` its one introduction (row first, length second), `payload-bytes` its one reader | `docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:19-24`, `:60`, `:62` | SPEC audited (`E351`), unbuilt | this row |
| the destination's slice: `pa-destination` holds the `Payload` alone; `HolderView` and `AskerView` are *"the two readings of `pa-destination`'s payload by verb"*, built by this row's decode and never from bytes or a `Parcel`; the holder's view holds what the ask carries of the mark *"and no field naming the asker or its route"*, the asker's *"the bytes and the verdict of the check against the mark it asked"*. A give spans parcels, so each part's reading is the `reach-give` arm and `AskerView` is built when the assembly completes, from decoded parts and never from bytes or a `Parcel` | `docs/arcs/parts/shrednet-SN12.md:248` (decision 2) | SPEC audited (`E358`) | this row |
| `SN12`'s ordering note: the way a give returns is `SN49`, and *"`SN17`'s holder view needs it to answer, so it is designed before `SN17`"* | `docs/arcs/parts/shrednet-SN12.md:262` (decision 16) | audited | §5 question 7 |
| the connection: `connection-open` over a `(Route I64)` at a pair no wider than the first link's, `connection-put` of a `(Payload p n h)` answering `connection-queued`, `connection-full` or `connection-gone`, `connection-hear`; a destination is heard as `heard-local-destination`, `heard-tether-destination` or `heard-radio-destination` carrying `(link I64) (peer I64)` and the `Payload` at the row its frame's field named | `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189-198` | SPEC re-audited (`E357`), unbuilt | this row |
| the outbox: one FIFO per source at depth 16, a room of 256 per link, a round-robin ring of sources; overflow refused at the local put | `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`, `:130`, `:140`; `docs/arcs/parts/shrednet-SN9.md:408` | SPEC audited (`E347`) | this row's puts |
| the fixed schedule is canonical on every medium: every beat emits one parcel, real or idle, so the wire rate is the schedule's whatever is queued | `docs/arcs/parts/shrednet-SN9.md:305` (decision 2), on `records/author-calls.md:605`, `:612`; one parcel a beat, real or idle, is `E347`'s catalog row (`:408`) | SPEC audited (`E347`) | §5 question 1 |
| the router: `hop-table-route` over `(Mark k)`, `HopTable` and the ways, answering `(Maybe (Route (Hop r)))`; `w-held` serves when the mark is in `held (Map (Mark k) Unit)`; `hop-table-hold (mark)`; `hop-route-pair` the route's narrowest pair; `hop-route-links` to the `(Route I64)` `connection-open` takes | `docs/arcs/parts/shrednet-SN18.md:299-358` | minted (`E381`), no SPEC | this row |
| the route-size ruling: *"a route runs at its narrowest medium's parcel size, padded inside wider frames"*, ruled (b) | `records/author-calls.md:814` | ruled | §5 question 6 |
| narrowing by import is this row's module layout to offer: *"A def a program does not load is an unknown name at load"* | `docs/arcs/parts/shrednet-SN13.md:377` (question 16) | closed | §5 question 5 |
| the names: `ask`, `give`, `have` hold as words, *"As parcel kinds they are a sum's arms and take its prefix"*; `HolderView`, `AskerView`; a type takes a specific name against a bare generic word (`HopTable`, `ReachRule`); no coined part | `docs/arcs/parts/shrednet-SN41.md:240`, `:241`, `:233`, `:254`; `records/author-calls.md:798` | specced (`E342`), ruled | §5 question 12 |
| the byte region: `Bbuf` with `bbuf-new`, `bbuf-put` refined per index, and `seal-bytes`, which seals at the declared length | `lib/memory/buf.chiral:59-60`, `:68` | IMPLEMENTED | the asker's join |
| the ordered map: AVL keyed by a supplied total comparator, `O(log n)` | `lib/prelude/map.chiral:1-8`; E27 built | IMPLEMENTED | the hold, the asker's entries |
| the deduplication oracle: an asker's candidate checked against holdings that contain the victim's (`CMPHPS:256`, `:259`) | `records/findings.md:3656` (FD-96 §5) | pinned | the position, Shard 11 continued |

### Prior art

A grep of `records/findings.md` and `.planning/sources/` for `bitswap`,
`want-have`, `named data`, `bittorrent` and `interest packet` (2026-11-22)
matches nothing on the protocol: NDN appears only as a related-work line in
`HORNET15` (`:2273`) and `CMPDEDUP` mentions no fetch protocol. Three
published systems met R5's fork and none is pinned; the research is owed
before the SPEC, and this design rests on none of them.

- **IPFS Bitswap**: a want-list exchange that, by the session's reading,
  added a have and a dont-have answer so a broadcast want does not draw a full
  block from every peer. That is R5's *"saves everyone answering"* in a
  deployed system, owed as a pin with its measured duplicate rate.
- **NDN**: an Interest answered by Data with the same name, no have, an
  unanswered Interest timing out at the requester. Owed as a pin.
- **BitTorrent**: `have` and `bitfield` as unsolicited announcements of
  pieces held, the gossip reading of R5. Owed as a pin.

## 3. The delta

1. **No grammar.** A destination's `Payload` has no reading: no kind, no
   layout for an ask or a give, no decode, no encode. `SN12` built the
   destination's whole payload and left both views here (decision 2).
2. **No asker.** Nothing puts an ask, matches a give to it, bounds the
   assembly at `mark-size`, or ends an ask that draws no answer.
3. **No holder.** Nothing answers an ask from a held value, sizes a give into
   parts at the ask's row, or paces the parts against `E347`'s depth.
4. **The hold has no bytes.** `SN18`'s `held` is a set of marks
   (`docs/arcs/parts/shrednet-SN18.md:309`); the bytes a holder serves live
   nowhere, and a second structure holding them would be a second account of
   what is held.
5. **No order over a digest**, which both lookups need (`E27`'s map takes a
   comparator, `E385` exports equality).
6. **R5 open**, and `SN16`'s question 13 (what of the mark crosses) open.
7. **The boundary with `SN49`** undrawn: `SN12`'s ordering note assumed every
   give needs a way back.

**Verdict:** a real delta, one element.

## 4. The shapes

The tree settles two questions outright and leaves four.

**Settled.** *What of the mark crosses in an ask:* the digest alone.
`.planning/REACH-MODEL.md:64-72` gives the holder no reader of `alg`, `size`
or `chunk`, `:626` names the digest as the holder's field, and `SN16`
supplied exactly the digest's form, parse and equality for it
(`docs/arcs/parts/shrednet-SN16.md:391`). Carrying the whole mark would need a
wire parse of `(Mark l)` that `E385` does not have and would hand the holder
`size` and `chunk`, which no reader there asks for. *The row a give rides:*
the row the ask was heard at, by the route-size ruling
(`records/author-calls.md:814`): the asker made its payload at its route's
narrowest pair (`docs/arcs/parts/shrednet-SN18.md:373`), and an answer on the
link the ask arrived on fits that link at that row.

### Fork V: R5, whether `have` exists

- **V1. Two verbs.** Ask and give only. A holder answers what it holds and is
  silent on a miss; who holds `M` is the holdings summary's (`SN20`). *Costs:*
  on a bus, every member holding `M` answers one ask, so duplicate gives occupy
  beats in each holder's queue. *Forbids:* a probe of one peer's holdings
  cheaper than a give.
- **V2. A have query.** A third kind, `have M?`, answered `have M` by each
  holder before the asker picks one and asks. *Costs:* a round trip of at
  least two beats per hop before any byte moves; a kind cover traffic must also
  mimic, since cover is discovery fetched by the verbs (`:383-394`); a second
  mechanism for the content question `:361` already assigns; a cheaper holdings
  oracle for any asker (FD-96 §5). *Forbids:* nothing V1 allows.
- **V3. A have announcement.** Holders push `have M` unasked. *Costs:* gossip,
  which R2's narrowing replaces with the summary (`:752`) and R16 leaves to the
  author (`:766`). *Forbids:* blindness of what a peer holds to non-askers.

### Fork G: the give's grammar across parcels

- **G1. Every part names its mark and its offset; the count is derived.** A
  give part is the kind, the 24 B digest, an 8 B offset and the room
  `n - 33`; its content length is `min(n - 33, size - offset)`, computed by the
  asker from its own mark, and every byte past it must be zero. *Costs:* 33 B
  of header per part. *Forbids:* any length chosen by the sender.
- **G2. G1 plus a count field.** *Costs:* a second statement of a length the
  mark already fixes, the inconsistency class CWE 130 at a new seat.
  *Forbids:* nothing G1 allows.
- **G3. A stream.** The digest in the first part only, the rest raw. *Costs:*
  on a bus two holders answering one ask interleave, and nothing tells their
  parts apart without a source field the medium does not carry
  (`.planning/REACH-MODEL.md:34`). *Forbids:* a bus with two holders.

### Fork H: where the hold lives

- **H1. The hold is `SN18`'s `held`, widened.** Keyed by the digest, each
  entry the held value's mark and bytes; `hop-table-hold` takes the bytes and
  computes the mark by `mark-of`; `w-held` looks up the requested mark's digest
  and serves when the held mark's size agrees. *Costs:* a revisit of `E381`'s
  design before its SPEC. *Forbids:* a held mark with no bytes, and a value held
  under a mark its bytes do not make.
- **H2. A hold in the holder module, `held` unchanged.** *Costs:* two
  accounts of what is held, which drift: a mark in `held` with no bytes routes
  `w-held` to a holder that cannot serve. *Forbids:* nothing H1 allows.

### Fork L: the module layout

- **L1. One module.** *Costs:* a program that only asks loads the holder.
- **L2. A codec and two roles.** One codec module holds the one decoder and
  both encoders; an asker module and a holder module each import it. A
  program that only reads values imports the asker and cannot answer an ask,
  the narrowing by import `SN13` left here. *Costs:* three files.
  *Forbids:* a second decoder, since both roles read the codec's one sum.

### Fork B: the boundary with `SN49`

- **B1. Adjacent in this row.** The asker refuses a route of more than one
  node; the holder answers on the link the ask was heard on, at its row, over a
  one-step route. A stream, a bus and a tether between adjacent nodes all
  work, and on a bus every member hears the give, as the medium carries
  parcels *"to whoever is on it"* (`:34`). `SN49` adds the reply the asker
  supplies and the holder's answer over it. *Costs:* no multi-hop fetch until
  `SN49`. *Forbids:* a multi-hop ask from the asker module. The holder cannot tell
  how far an ask came, so an ask a program sends over a longer route by
  `connection-open` directly draws its give to the last forwarder, which
  drops it as a give matching no entry (gate A3); the cost to that link is
  Shard 11 continued's second row.
- **B2. Wait for `SN49`.** *Costs:* the verbs, the assembly and the check wait
  on an undesigned row though none of them depends on it.

## 5. The call

- **Chosen:** V1, G1, H1, L2, B1, on the two settled answers above. One
  element.

**R5 is settled by principle: `have` does not exist.** Four of the tree's own
statements decide it. (1) The chain assigns *"find who has it"* to the
holdings summary (`.planning/REACH-MODEL.md:51`) and the table of what wears
the name assigns *"who holds mark `M`"* to it (`:361`); a `have` verb is a
second mechanism for that question, against one account
(requirement 6, `docs/arcs/shrednet-arc.md:160`) and regularity
(`docs/definitions/design-principles.md:21-27`, as `SN41` applied it). (2) The
saving `have` buys is answering bytes. Under the canonical fixed schedule the
wire rate is the schedule's whatever is queued (`docs/arcs/parts/shrednet-SN9.md:305`, `:408`,
on the rulings at `records/author-calls.md:605`, `:612`), so duplicate gives
add no byte to any wire; they take queue turns from a holder's other sources,
bounded by `E347`'s round robin. Only point-to-point media make one answer,
and only a bus makes several; the summary sends a real ask to one peer
(`:376`). (3) Cover is discovery fetched by the same verbs (`:390`); a third
kind is one more shape cover must mimic, and its no-answers would separate hits
from misses at the asked peer (`:396-399`). (4) The announcement reading is
gossip, which R2's narrowing replaces (`:752`); R16, gossip against
blindness, is the author's (`:766`) and V1 takes no side in it. A profile on
the free schedule pays duplicate bytes on a bus; the free arm is a profile's
choice off the canonical one (`docs/arcs/parts/shrednet-SN9.md:305`), and no
profile line restores `have`.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | R5, whether `have` exists | RESOLVED: no; two verbs, silence on a miss | the four statements above; `.planning/REACH-MODEL.md:51`, `:361`, `:390`, `:396-399`, `:752`; `docs/arcs/parts/shrednet-SN9.md:305` |
| 2 | What of a mark crosses in an ask (`SN16` question 13) | RESOLVED: the 24 B digest alone | §4 settled; `.planning/REACH-MODEL.md:64-72`, `:626`; `docs/arcs/parts/shrednet-SN16.md:391` |
| 3 | The payload grammar | RESOLVED: byte 0 the kind, 1 for an ask and 2 for a give, every other value refused; then the digest's 24 B as `mark-digest-bytes` writes them. An ask is those 25 B and zeros to `n`. A give part adds the offset as one 8 B little-endian word, then `n - 33` bytes of room. Kind 0 is refused so a zero payload never reads as an ask for the all-zero digest, which `mark-digest-of` accepts | little-endian per `E354`'s decision 2 and `E385`'s byte order; the smallest row's 256 B holds 33 B of header and 223 B of room. The header sits inside the payload's `n` bytes, which `E354`'s frame places between the slots and the 16 B tag (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:151`) and `E355`'s budget holds at `n` per row; the field table's digest row is a `none` row, read by no check (`docs/banks/wire.md:841`, `:863`) |
| 4 | The give across parcels (`SN16` question 12) | RESOLVED: G1. The asker accepts a part only at an offset equal to its cursor, takes `min(n - 33, size - cursor)` bytes, requires the rest zero, and seals the whole at `mark-size` in one `Bbuf` fill when the cursor reaches `size`; a value of size 0 is one part at offset 0. A part below the cursor is a duplicate, one above it a gap, each dropped and counted. A lost part fails a whole mark, which re-asks whole | `docs/arcs/parts/shrednet-SN16.md:390` (the bound); `.planning/REACH-MODEL.md:76-82` (a whole mark is not resumable; resumption and per-part verification are `SN32`'s chunked mark) |
| 5 | The modules | RESOLVED: L2. `lib/protocol/shrednet/reach-verb.chiral`, the codec; `asker.chiral`; `holder.chiral`. Every data `CryptoForm`-first per `E341`; the codec owns `reach-verb-crypto-form` | `docs/arcs/parts/shrednet-SN13.md:377`; Shard 4's one-decoder row (`docs/banks/attack-position.md:347`) |
| 6 | The row of a give | RESOLVED: the row the ask was heard at, carried as the type indices of `HolderView` and the give part, so a give is built at the ask's row by type | `records/author-calls.md:814`; `docs/arcs/parts/shrednet-SN18.md:373`; `E357`'s `Heard` arm per row (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189`) |
| 7 | The boundary with `SN49` | RESOLVED: B1. `asker-put` refuses a route whose `route-next` leaves onward steps, and one whose first hop is `hop-held`, which `hop-route-links` answers `none` for since the value is in the hold (`docs/arcs/parts/shrednet-SN18.md:356-359`); the holder answers over `(route-of link nil)` on the heard link. `SN49` owns the reply block, the field it occupies after the ask's digest (zero and refused nonzero until then, so its design widens the ask's grammar in this codec alone), and the holder's answer over it. `SN12`'s ordering note (`:262`) assumed every give needs a way back; adjacency needs none, so this row designs first | `docs/arcs/shrednet-arc.md:216`; `.planning/REACH-MODEL.md:34` |
| 8 | Where the hold lives | RESOLVED here: H1; carried out as a revisit of `E381`'s design before its SPEC (residue 1), whose trigger is this design | one account of what is held; `.planning/REACH-MODEL.md:288`'s `Table` holds *"marks it holds"*, and `:286`'s `Hop` names *"the local hold"* |
| 9 | A total order over `MarkDigest` | DEFERRED(`E385`), through a revisit adding `mark-digest-cmp` over the 24 B to the mark module, which alone knows the layout; `SN18` names a comparator over `Mark` (`docs/arcs/parts/shrednet-SN18.md:448`), which the same revisit states over this one | residue 2 |
| 10 | Ending an ask that draws nothing | RESOLVED: each entry records the instant it was put; `asker-expire` at `now` ends entries older than a bound and answers their marks, so the caller tries its router's next way (`docs/arcs/parts/shrednet-SN18.md:327-328`). The bound, the asker's room of entries and its byte budget, and the holder's room of gives in progress, one per link, are defs in the modules, as `E347` holds its canonical values (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`); the SPEC fixes the values | silence on a miss (question 1) makes expiry the asker's only end for a miss |
| 11 | Duplicate asks at a holder | RESOLVED: one give in progress per (digest, link, row); an ask matching one is answered by it. A new give past the room is not started, counted | the position, Shard 11 continued |
| 12 | Names | RESOLVED for the SPEC's gate: `ReachVerb` on `ReachRule`'s pattern (`docs/arcs/parts/shrednet-SN41.md:254`), arms `reach-ask`, `reach-give`, `reach-kind`, `reach-digest`, `reach-offset`, `reach-tail`; `HolderView`, `AskerView` as `SN41` spells them; `Asked` and `Giving`, the asker's and holder's records named by the verbs; the codec `enc-ask`, `enc-give`, `reach-verb`. Each is free by `git grep -w` over `.chiral`, `.prog` and `.port` (2026-11-22); `E342`'s gate judges them at the SPEC | `records/author-calls.md:798`: every word is the reach model's or `SN41`'s |
| 13 | Gated holdings | DEFERRED(`shrednet/SN27`, `shrednet/SN22`): the hold serves every value put in it to any adjacent asker, so a value is held only when it is put up open; the rule naming a value's reachability is `SN27`'s, and the gated endpoint never on an open route is `SN22`'s | `.planning/REACH-MODEL.md:111-113` (the gate at route formation); `docs/arcs/shrednet-arc.md:195` |
| 14 | A liar on a bus | named limit until `shrednet/SN32`: a holder sending wrong bytes ends the give `mc-mismatch`, never accepted; a whole mark cannot tell which part lied, so one liar denies a whole fetch on its bus until the asker's next way. `SN32`'s chunked mark verifies each part alone | `.planning/REACH-MODEL.md:76-82`, `:51` (*"a lie costs one retry"*) |
| 15 | The `insecure` form | named limit, carried in the type: the payload is readable on the wire until `SN30` seals the end-to-end slot; the grammar is inside the payload, so the seal wraps it unchanged. The digest is FNV-1a-64 until `SN32`, both widths 24 B (`docs/arcs/parts/shrednet-SN16.md:57`), so the grammar holds across it; `SN32`'s chunked mark adds the sibling path a give carries (`.planning/REACH-MODEL.md:584`) as its own revisit of this codec | requirement 5 |
| 16 | Constructors open until `enforcement/N54` | named limit, `E357`'s and `E358`'s: an importer can build a `HolderView` or a give part by hand; after `N54` the codec keeps both constructors | `docs/arcs/parts/shrednet-SN12.md:256` |

No NEEDS-AUTHOR question opens.

### The face

For the SPEC to fix. `l` is the mark's form, `p` the payload's, `(n h)` the
row.

```
; reach-verb.chiral (the codec)
(def reach-verb-crypto-form CryptoForm insecure)
(data HolderView ((l CryptoForm) (p CryptoForm) (n I64) (h I64))
  (holder-view (digest (MarkDigest l))))
(data ReachVerb ((l CryptoForm) (p CryptoForm) (n I64) (h I64))
  (reach-ask  (view (HolderView l p n h)))
  (reach-give (digest (MarkDigest l)) (offset (refine I64 (>= 0))) (room Bytes))
  (reach-kind (byte I64)) (reach-digest) (reach-offset) (reach-tail))
reach-verb : (0 p) (w n) (w h) (Payload p n h) -> (ReachVerb mark-crypto-form p n h)
enc-ask    : (0 l) (0 p) (w n) (w h) (MarkDigest l) -> (Maybe (Payload p n h))
enc-give   : (0 l) (0 p) (w n) (w h) (Mark l) Bytes (refine I64 (>= 0)) -> (Maybe (Payload p n h))

; asker.chiral
(data AskerView ((l CryptoForm)) (asker-view (mark (Mark l)) (verdict (MarkChecked l))))
Asked     ; linear: entries keyed by digest (E27, mark-digest-cmp), each the mark,
          ; the row, the instant put, the cursor and the parts so far; one
          ; connection per (link, row), opened on first use; the room, the
          ; byte budget and the expiry bound
asker-put    : a mark, its one-step route, the table, Asked -> queued | refused (with reason)
asker-hear   : a Heard destination's ReachVerb at its row, Asked -> Asked, with an AskerView when a give completes
asker-expire : now, Asked -> Asked, with the marks ended

; holder.chiral
Giving    ; linear: gives in progress, each the held mark and bytes and the next
          ; offset, under one connection per (link, row); a room per link
holder-hear  : the heard link, a HolderView at its row, the hold, the table, Giving -> Giving
holder-step  : the table, Giving -> Giving  ; puts parts until connection-full, round robin over gives
```

`enc-give` answers `none` for an offset outside `[0, size)` or not a multiple
of the room (size 0 takes offset 0). Every encode writes its zeros from fresh
zero bytes.

### What the call fixes for other rows

1. **`SN18` (`E381`):** `held` is the hold, keyed by the digest under
   `mark-digest-cmp`, each entry `(Mark k)` and its bytes; `hop-table-hold`
   takes bytes and computes the mark; `w-held` serves when the request's
   digest finds an entry whose `mark-size` equals the request's. A revisit of
   its design, before the SPEC.
2. **`SN49`:** the reply block sits after the ask's digest, in bytes this
   codec requires zero today, 2023, 999 and 231 B at the three rows; its design widens `reach-verb`'s ask arm and adds
   the holder's answer over the block. The holder's view keeps no field naming
   the asker or its route (`SN12` decision 2); the block reaches the holder as
   a value beside the view, the idiom of `OnwardParcel`.
3. **`SN20`:** a summary is fetched by `asker-put` like any value.
4. **`SN45`, `SN47`:** cover asks are real asks through this face; a packer
   filling beats needs no third kind.
5. **`SN32`:** under `chunked n` a give part carries its sibling path and
   verifies alone, and a re-ask may name a part; both are revisits of this
   codec.

## The position: Shards 4, 1 and 11, at the payload's decode, the give's assembly and the two lookups

[[banks/attack-position]]'s three shards are swept (`docs/banks/attack-position.md:326-354`,
`:60-88`, `:311-324`). This section copies their classes at this row's
sites: `reach-verb` decoding a payload from a neighbour, the asker's join of a
give's parts, and two lookups keyed by a digest from the wire (the hold at the
holder, `Asked` at the asker). `lib/protocol/shrednet/` does not exist, so
today's state is absent for every class. CWE lines are `CVCWECSV`'s.

### Shard 4, at `reach-verb`

| class | CWE | held by |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `reach-verb` is the one way from a `Payload` to a verb; the kind, the digest, the offset's form and an ask's tail are judged before the value exists; a give's content tail is judged by the asker against its own mark before any byte is accepted |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is kind 1, a parseable digest and zeros to `n`, or kind 2, a parseable digest, an offset and `n - 33` bytes; anything else is a named arm |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: no size crosses; the offset depends on the row's room alone, and the count on the asker's own mark |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per field: the digest by `mark-digest-of`'s zero tail, the offset one word that must be a multiple of the room, every tail zero; two payloads never decode to one verb |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: one byte selects between two arms; no byte selects a type |
| uncontrolled recursion, amplification, entity expansion | 674 (`:575`), 409 (`:354`), 776 (`:628`) | construction: no nesting, no compression, no references |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction: the payload's length is `n` by its type (`payload-make` tests it), every header offset is below 33 and the smallest row is 256; the room is cut at `[33, n)` |
| a length field inconsistent with the data | 130 (`:113`) | construction: the payload carries no length; a part's count is `min(n - 33, size - cursor)` from the asker's own mark, the row `:341` hands here |
| a quantity read from the input | 1284 (`:872`) | construction: the offset is the one quantity read; tested non-negative and a multiple of the room at decode, equal to the cursor at the asker, before it sizes anything |
| an offset read from the input | 1285 (`:873`) | construction: an offset positions nothing unless it equals the cursor |
| offset arithmetic overflow | 190 (`:165`) | construction: the high word is tested before the offset is formed, and `cursor + count <= size`, a refined size under `Bbuf`'s ceiling (`lib/memory/buf.chiral:59`), checked at `asker-put` |
| wrong byte order | 198 (`:173`) | gate: little-endian; golden rows with an offset whose eight bytes differ |
| trailing data accepted | 349 (`:307`) | construction: an ask's bytes after the digest and a part's bytes after its count must be zero |
| two readers of one payload disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder in the codec; the two roles read `ReachVerb` and never the bytes |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | construction for integrity: a give is judged by `mark-check` against the asker's own mark, the address being the proof (`.planning/REACH-MODEL.md:38-40`); the holder is never authenticated, which an immutable fetch needs none of; the `insecure` mark is the limit, refused where `secure` is named (`SN44`) |
| a payload read at a weaker form than written | 757 (`:610`) | construction: the form is the type's index; `mark-digest-of` refuses a nonzero tail, so a secure name never parses as an insecure one |
| a replayed payload accepted | 294 (`:254`) | construction for gives: a replayed part is a duplicate below the cursor, a replayed give for an ended ask matches no entry. Limit for asks: a replayed ask is answered again; the cost is question 11's and Shard 11 continued's |
| decode cost driven by the sender | 400 (`:345`) | construction: linear in `n`, at most 2048, with no allocation chosen by content |
| a give read as an ask, or a zero payload as either | 843 (`:678`) | construction: the kind byte, 0 and 3 to 255 refused |
| a decode branch timed to reveal content | 208 (`:182`) | limit: the `insecure` form holds no secret |
| padding from memory not cleared | 212 (`:186`), 226 (`:196`) | construction: encode writes every tail from fresh zero bytes; golden rows fix it |
| tails used as a storage channel | 515 (`:441`) | construction: every tail must be zero, refused otherwise |
| a malformed payload crashing the reader | 617 (`:529`), 248 (`:216`) | construction: total, an arm per refusal; the gate feeds every kind byte at every row |

### Shard 1, at the asker's join and the codec's encode

| class | CWE | held by |
|---|---|---|
| size computed by wrapping arithmetic | 680 (`:578`), 190 (`:165`), 131 (`:114`) | type: the join's size is `mark-size`, refined, refused at `asker-put` above `Bbuf`'s ceiling and the asker's byte budget; encode sizes are the row's constants |
| write past either end, off by one | 787 (`:639`), 125 (`:108`), 786 (`:638`), 193 (`:168`) | type: `bbuf-put` is refined per index (`lib/memory/buf.chiral:60`); a part's count is at most `size - cursor` |
| a length taken from input and trusted | 130 (`:113`), 126 (`:109`) | construction: the sealed length is the mark's size, never a wire number |
| a byte nobody wrote | 908 (`:681`) | construction: the join seals only when the cursor reaches `size`, each byte written once, in order |
| unbounded growth, quadratic building | 407 (`:352`), 789 (`:641`), 1325 (`:907`) | construction: the parts are kept as a list and joined once into one `Bbuf` of `mark-size`; no `bcat` over parts |
| the handle used after the seal | 416 (`:360`), 415 (`:359`) | type: `seal-bytes` consumes the region (`lib/memory/buf.chiral:68`) |
| a failed allocation | 789 (`:641`) | limit: the arena traps today, `errors-as-values/EV19`'s |
| secret bytes left in released memory | 226 (`:196`), 244 (`:213`) | limit: an open value is public; `E82`'s reset owns release |
| a linear handle dropped through a `(_ …)` arm | 404 (`:349`) | type, owned by `checker-core/CK32`; `Asked` and `Giving` hold connections linear |

### Shard 11, at the hold and at `Asked`

| class | CWE | held by |
|---|---|---|
| a key set chosen to collide | 407 (`:352`) | construction: both are `E27` maps under `mark-digest-cmp`, `O(log k)` with no hash |
| memory consumed by inserts | 400 (`:345`) | construction: a digest from the wire is only looked up, never inserted; the hold grows by the instance's own puts (R19, `docs/arcs/parts/shrednet-SN18.md:406`); `Asked` and `Giving` are bounded by their rooms |
| lookup time revealing a key or its presence | 208 (`:182`) | limit: not constant time, and the keys are public names |

### Shard 11, continued: a lookup whose answer returns to the party that chose the key

Two classes the holder adds to the position, appended at the bank's end as
"Shard 11, continued" by the bank's convention for a mid-file shard.

| class | CWE | held by |
|---|---|---|
| the answer's presence tells the asker whether a value is held | 204 (`:178`), 203 (`:177`) | limit, the model's own: an answer reveals a holding to whoever can ask, the oracle FD-96 §5 pins for deduplication (`CMPHPS:256`, `:259`) and the disclosure the summary already makes (`.planning/REACH-MODEL.md:418-419`). Held by putting up only open values (question 13); gated holdings are `SN27`'s and `SN22`'s |
| one small ask draws an answer many parcels long | 406 (`:351`), 405 (`:350`) | construction: the fixed schedule caps every link's rate (`E347`); one give per (digest, link, row) in progress; `Giving`'s room, held per link as `E347` holds its room per link, so asks on one link never take another link's gives; the round robin keeps the holder's other sources served. Limit: an asker can keep one of a holder's links busy with gives that link carries back, whether it is adjacent or sends its ask through a forwarder over a route it built by hand, whose gives land on the forwarder (question 7) |

Neither class is in [[bug-classes]] (grep `amplif`, `406`, `204`, `oracle`,
2026-11-22; the nearest is route amplification at `docs/definitions/bug-classes.md:664`),
named for the register.

## 6. The mint packet

- **Elements:** one. The grammar binds both roles: the asker's count rule is
  the holder's part size, the offset rule is both, and the decode is shared.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E385` (and its comparator revisit), `E357`, `E358`,
  `E351`, and `E381` (after its hold revisit).
- **Catalog row:**
  `| E<NN> | **The verbs: a destination's payload reads as an ask or a give, an asker assembles a give bounded by its own mark and judges it by mark-check, and a holder answers from its hold; no third verb.** lib/protocol/shrednet/reach-verb.chiral, CryptoForm first per E341: ReachVerb at the row (n h) with reach-ask (a HolderView holding the 24 B digest alone), reach-give (digest, offset, room) and refusal arms reach-kind, reach-digest, reach-offset, reach-tail, from one decoder reach-verb; enc-ask and enc-give writing kind 1 or 2, the digest, an 8 B little-endian offset on a give, and zero tails. lib/protocol/shrednet/asker.chiral: asker-put on a one-step route at its narrowest row, one entry per digest, asker-hear accepting a part only at the cursor, its count min(n - 33, size - cursor) from the asker's own mark, joined once into one Bbuf of mark-size and answered as an AskerView (the mark and E385's mark-check verdict), asker-expire. lib/protocol/shrednet/holder.chiral: holder-hear answering from the hold over the heard link at the ask's row, silent on a miss, one give per digest, link and row in progress, holder-step putting parts until connection-full. Gives over more than one node are shrednet/SN49's; R5 settled, no have | primitive | none pinned; IPFS Bitswap's have and dont-have, NDN's Interest and Data, BitTorrent's have, owed research | internal | requirements 4 and 5 of the shrednet arc; .planning/REACH-MODEL.md:35, the chain's summary at :51 and :361, the fixed schedule of shrednet/SN9 decision 2; shrednet/SN16 questions 12 and 13, shrednet/SN12 decision 2 | SH |`
- **Ledger row:**
  `| E<NN> | reach-verb | design | the verbs: ReachVerb, HolderView, reach-verb, enc-ask, enc-give and reach-verb-crypto-form in lib/protocol/shrednet/reach-verb.chiral; Asked, AskerView, asker-put, asker-hear, asker-expire in asker.chiral; Giving, holder-hear, holder-step in holder.chiral; the judge prog/gate-reach-verb.chiral and front end tools/test/reach-verb.sh | shrednet/SN17, E385, E357, E358, E351, E381, E347, E341, E342, shrednet/SN49, shrednet/SN32, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: C1 `enc-ask` then `reach-verb` round-trips
  at each row, golden bytes; C2 `enc-give` at offsets 0, one room and the last
  part, golden bytes with an asymmetric offset. D1 every kind byte 0 to 255 at
  each row lands its arm; D2 a digest with a nonzero tail is `reach-digest`;
  D3 an offset not a multiple of the room, and one with the high bit set, are
  `reach-offset`; D4 a nonzero byte after an ask's digest is `reach-tail`.
  A1 a value of size 0, of one room, of one byte over, and of seven rooms
  assemble to `mc-held`; A2 a duplicate part and a gap part are dropped and
  counted; A3 a give for a digest with no entry is dropped; A4 a part at
  another row is dropped; A5 a nonzero byte past a part's count is dropped;
  A6 one wrong content byte ends `mc-mismatch`; A7 an entry past the bound is
  ended by `asker-expire`; A8 `asker-put` refuses a two-step route, a `hop-held` route, a mark
  above the budget, a second ask for one digest, and a full room. S1 an ask for
  an absent digest puts nothing; S2 two asks for one digest on one link start
  one give; S3 a give of 40 parts paces against depth 16 and every part is
  emitted in order. W1 two hop tables in memory over a stream: ask, give,
  `mc-held` at each row; W2 a bus with two holders answering one ask: one
  `mc-held`, the parts accepted equal to the value's part count and every
  other part counted a duplicate; W3 a bus with
  one holder sending a wrong byte: `mc-mismatch`. N1 a program importing the
  asker alone loads, and a call to `holder-hear` without the holder's import is
  an unknown name. Mutants: the kind-0 refusal dropped (D1 red), the ask-tail
  test dropped (D4), the count taken from the room without `size` (A1's
  short-last-part row), the cursor test dropped (A2, W2), the zero-tail test
  on parts dropped (A5), the one-give rule dropped (S2), a `bcat` join in place
  of the `Bbuf` fill (a census row on the asker).
- **Size:** about fourteen files and 880 lines. The codec about 110, the asker
  about 170, the holder about 130, on `E385`'s face of 105 for comparison; the
  judge about 300 and the front end about 50 on `E354`'s and `E385`'s gate
  pattern; about eight fixtures of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`. No compiler generation.
- **Opened rows:** none.
- **Residue for the orchestrating session:**
  1. A `revisit` of `E381`'s design (`shrednet/SN18`) with this design as
     trigger: `held` becomes the hold (§5 "What the call fixes", item 1),
     before its SPEC.
  2. A `revisit` of `E385`'s SPEC adding `mark-digest-cmp`, a total order over
     the 24 B, which this row needs for both lookups. `SN18` names a
     comparator over `Mark` as an input (`docs/arcs/parts/shrednet-SN18.md:448`);
     the same revisit states it over `mark-digest-cmp`.
  3. `SN12` decision 16's ordering note (`docs/arcs/parts/shrednet-SN12.md:262`)
     is answered by question 7: `SN49` follows this row.
  4. `research` owed before the SPEC: IPFS Bitswap's have and dont-have and
     its duplicate-block measurement, NDN's Interest and Data with its
     timeout, BitTorrent's `have`.
  5. CWE 204 and CWE 406 for [[bug-classes]]; the bank's "Shard 11,
     continued" is appended by this run.
  6. For the doc tier: [[banks/wire]] Shard 6's digest row
     (`docs/banks/wire.md:841`) reads 32 B and names `shrednet/SN16` its
     owner, while `SN16` fixed the name at 24 B (`docs/arcs/parts/shrednet-SN16.md:57`)
     and this row places it in the ask and the give part. The row is a `none`
     row and `E355` reads no figure from it.
- **Related:** [[arcs/shrednet-arc]] `SN12` (`E358`), `SN16` (`E385`), `SN18`
  (`E381`), `SN7` (`E357`), `SN8` (`E351`), `SN9` (`E347`), `SN20`, `SN22`,
  `SN27`, `SN30`, `SN32`, `SN45`, `SN47`, `SN49`, `SN41` (`E342`).

Every `E#` named here is already minted.

## 7. Design audit, 2026-11-22

**PASS** after sixteen FIXes, fifteen here and one in [[banks/attack-position]].
No author-tier FLAG. Not minted, by the dispatch; the session runs
`pack.py shrednet/SN17 --mint`. Read at `585a309d` against the pack bundle for
`shrednet/SN17`. No probe was run: every claim checked is a citation or
arithmetic.

- **Citation truth.** Every CWE line resolves in `CVCWECSV`. FIX: `ReachRule`
  is `SN41`'s `:254`; the draft cited `:259`. FIX: a whole mark's single verification is
  REACH-MODEL's `:76`, so the resumability cites read `:76-82`. FIX: one
  parcel a beat, real or idle, is `SN9`'s `:408`, cited beside `:305`; and
  `:305` states the free arm's leak and no duplicate-byte price, so §5 now
  calls the free arm a profile's choice off the canonical one. FIX: the
  router's next way is `SN18`'s `:327-328`. FIX: `SN18`'s comparator is over
  `Mark`, a different face from `mark-digest-cmp`; decision 9 and residue 2
  now say the `E385` revisit states it over the digest order. Every other
  citation was read in place and holds.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, and no
  name of the face occurs in any `.chiral`, `.prog` or `.port` (`git grep -w`).
- **Shape honesty.** Five forks with distinct shapes; the two settled answers
  cite the tree. FIX: B1's *Forbids* claimed the holder answers on the heard
  link only when the ask came over one step. The holder cannot tell how far
  an ask came, so a hand-built multi-hop ask draws its give to the last
  forwarder, which drops it (A3); the claim is now the asker module's. FIX:
  `asker-put` refuses a `hop-held` route, which `hop-route-links` answers
  `none` for (decision 7, gate A8). FIX: `SN12` decision 2 calls the asker's
  view a give's reading; since a give spans parcels, §2 now states that each
  part reads as `reach-give` and `AskerView` is built at the assembly's end.
- **Decision discipline.** R5 is delegated to this design by its roster row
  (`docs/arcs/shrednet-arc.md:185`) and resolved on four tree statements, each
  read in place. Every DEFERRED names a minted `E#` or an arc row. The weighed
  points hold: no length crosses, the 33 B header sits inside the payload's
  `n` bytes between `E354`'s slots and tag, `E355` reads no figure from the
  digest row, and the narrowest row leaves 223 B of room (FIX: decision 3
  now says so). The `SN49` boundary holds, the ask's tail zero and refused
  nonzero (D4); FIX: item 2 of what the call fixes gives the room it leaves,
  2023, 999 and 231 B. `SN12` decision 16's order is a session note that
  quotes no author, and question 7 reverses it with its reason.
- **Mint packet.** Band UNASSIGNED, as the arc holds none. Catalog and ledger
  rows match `E385`'s nine and eight columns. FIX: the gate's rows V1, V2,
  H1 to H3 and E1 to E3 collided with Forks V and H and read as element
  numbers; they are C1, C2, S1 to S3 and W1 to W3. FIX: W2 no longer assumes
  one holder's parts all arrive first; it pins the accepted count. FIX: the
  size counts fourteen files and about 880 lines. FIX: residue 6 names the
  wire bank's digest row, 32 B under `SN16`'s name, for the doc tier.
- **Position sweep.** Shards 4, 1 and 11 are carried class by class. FIX, in
  both this design and the bank's "Shard 11, continued": `Giving`'s room is
  held per link, as `E347` holds its room, so asks on one link cannot take
  another's gives; and the amplification limit now names an asker reaching
  the holder through a forwarder, whose gives land on that forwarder.
- **Prior art.** Bitswap, NDN and BitTorrent are cited only: R5
  rests on the tree's own statements, and the three readings match the
  auditor's, unpinned. The research run does not block the mint. It should
  land before the SPEC is accepted, since the SPEC fixes the expiry bound and
  the rooms, where NDN's Interest lifetime and Bitswap's duplicate
  measurements are the precedent (residue 4).
- **Tier.** The design cites `.planning/REACH-MODEL.md` throughout, as the
  roster row and every audited `SN` design do. That is a tier note for the
  arc, which this row inherits.
