---
row: shrednet/SN17
arc: shrednet
title: the verbs as parcel kinds over a connection: `ask M` out, `give M bytes` back, the asker checks the bytes against `M` (`.planning/REACH-MODEL.md:35`). Whether `have` exists, R5 (`.planning/REACH-MODEL.md:755`), is settled in its design
kind: primitive
origin: new
req: 4, 5
status: audited
updated: 2026-11-23
---

# shrednet/SN17: the verbs as parcel kinds, ask and give between adjacent nodes, and R5

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a destination's payload reads as one of two verbs. An asker
  puts `ask M` at one part's offset on a connection; a holder that hears it and holds
  the value answers that one part of `give M bytes`, one ask per parcel the value needs; the asker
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
| the mark: `(Mark l)`, `mark-of`, `mark-size`, `mark-digest-get`, `mark-digest-bytes` (24 B), `mark-digest-of` (parses exactly 24 B with a zero tail, else `none`), `mark-digest-same`, and `mark-check` answering `mc-held` with the bytes, `mc-short`, `mc-over` or `mc-mismatch`, size tested first | `docs/arcs/parts/shrednet-SN16.md:354-369`; `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md` | SPEC (`E385`), audited, then back to draft by revisit SN-25; unbuilt | this row |
| two questions `SN16` handed here: the write bound across parcels, *"Its sink reads `mark-size` before accepting and bounds every write at it"*, and what of a mark crosses the wire; `SN16` supplies the 24 B form, its parse *"and the comparison a holder needs (`mark-digest-same`)"* | `docs/arcs/parts/shrednet-SN16.md:390`, `:391` | audited | this row |
| no total order over `MarkDigest` or `Mark`: `E385`'s face as audited had equality alone, while `SN18` listed *"`Mark` and its comparator"* among its inputs. ⚑ Revisit SN-25 added `mark-digest-cmp` to `E385`'s SPEC (decision 9), and SN-24 left `SN18` no comparator over `Mark`, its inputs naming `mark-digest-cmp` | `E385` SPEC §7 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:610`); `docs/arcs/parts/shrednet-SN18.md:448` | SPEC (`E385`, draft), unbuilt | `SN18`, this row |
| the payload: `(Payload f n h)` at the three rows `(2048 8)`, `(1024 8)`, `(256 3)`, `payload-make` its one introduction (row first, length second), `payload-bytes` its one reader | `docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:19-24`, `:60`, `:62` | SPEC audited (`E351`), unbuilt | this row |
| the destination's slice: `pa-destination` holds the `Payload` alone; `HolderView` and `AskerView` are *"the two readings of `pa-destination`'s payload by verb"*, built by this row's decode and never from bytes or a `Parcel`; the holder's view holds what the ask carries of the mark *"and no field naming the asker or its route"*, the asker's *"the bytes and the verdict of the check against the mark it asked"*. A give spans parcels, so each part's reading is the `reach-give` arm and `AskerView` is built when the assembly completes, from decoded parts and never from bytes or a `Parcel` | `docs/arcs/parts/shrednet-SN12.md:248` (decision 2) | SPEC audited (`E358`) | this row |
| `SN12`'s ordering note: the way a give returns is `SN49`, and *"`SN17`'s holder view needs it to answer, so it is designed before `SN17`"* | `docs/arcs/parts/shrednet-SN12.md:262` (decision 16) | audited | §5 question 7 |
| the connection: `connection-open` over a `(Route I64)` at a pair no wider than the first link's, `connection-put` of a `(Payload p n h)` answering `connection-queued`, `connection-full` or `connection-gone`, `connection-hear`; a destination is heard as `heard-local-destination`, `heard-tether-destination` or `heard-radio-destination` carrying `(link I64) (peer I64)` and the `Payload` at the row its frame's field named | `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189-198` | SPEC (`E357`), re-audited after revisits SN-23 and SN-27 (its §12), audited; unbuilt | this row |
| the outbox: one FIFO per source at depth 16, a room of 256 per link, a round-robin ring of sources; overflow refused at the local put | `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`, `:130`, `:140`; `docs/arcs/parts/shrednet-SN9.md:408` | SPEC audited (`E347`) | this row's puts |
| the fixed schedule is canonical on every medium: every beat emits one parcel, real or idle, so the wire rate is the schedule's whatever is queued | `docs/arcs/parts/shrednet-SN9.md:305` (decision 2), on `records/author-calls.md:605`, `:612`; one parcel a beat, real or idle, is `E347`'s catalog row (`:408`) | SPEC audited (`E347`) | §5 question 1 |
| the router: `hop-table-route` over `(Mark v)`, `HopTable` and the ways, answering `HopTableRouted`, its `answer` a `(Maybe (Route (Hop r)))` and `rest` the ways after; `w-held` serves when the mark's digest finds a held entry of its size; `hop-route-pair` the route's narrowest pair; `hop-route-links` to the `(Route I64)` `connection-open` takes. ⚑ Until revisit SN-24 `held` was `(Map (Mark k) Unit)` and `hop-table-hold` took a mark; it is now the hold, `(Map (MarkDigest v) (Pair (Mark v) Bytes))`, `v` the mark part of `HopTable`'s `r v k g`, and `hop-table-hold` takes bytes (decision 8) | `docs/arcs/parts/shrednet-SN18.md:299-358` (`:309`, `:314-320`, `:348`) | minted (`E381`), design re-audited after SN-24, SPEC drafted (`draft`) | this row |
| the route-size ruling: *"a route runs at its narrowest medium's parcel size, padded inside wider frames"*, ruled (b) | `records/author-calls.md:814` | ruled | §5 question 6 |
| narrowing by import is this row's module layout to offer: *"A def a program does not load is an unknown name at load"* | `docs/arcs/parts/shrednet-SN13.md:377` (question 16) | closed | §5 question 5 |
| the names: `ask`, `give`, `have` hold as words, *"As parcel kinds they are a sum's arms and take its prefix"*; `HolderView`, `AskerView`; a type takes a specific name against a bare generic word (`HopTable`, `ReachRule`); no coined part | `docs/arcs/parts/shrednet-SN41.md:240`, `:241`, `:233`, `:254`; `records/author-calls.md:798` | specced (`E342`), ruled | §5 question 12 |
| the byte region: `Bbuf` with `bbuf-new`, `bbuf-put` refined per index, and `seal-bytes`, which seals at the declared length | `lib/memory/buf.chiral:59-60`, `:68` | IMPLEMENTED | the asker's join |
| the ordered map: AVL keyed by a supplied total comparator, `O(log n)` | `lib/prelude/map.chiral:1-8`; E27 built | IMPLEMENTED | the hold, the asker's entries |
| the deduplication oracle: an asker's candidate checked against holdings that contain the victim's (`CMPHPS:256`, `:259`) | `records/findings.md:3656` (FD-96 §5) | pinned | the position, Shard 11 continued |

### Prior art

FD-241 (`records/findings.md:6827`) pins the three published systems that met
R5's fork, each at a fixed commit: IPFS Bitswap 1.2.0, NDN's packet spec with
NFD and ndn-cxx, and BitTorrent's BEP 3, 10 and 52. In all three one request
draws at most one unit, the precedent §8 takes for one part per ask. R5 rests
on the tree's own statements (§5); the three bear on decisions 1, 2, 4, 10 and
11, point by point in FD-241's last paragraph.

- **IPFS Bitswap**: a want-list of CIDs, each want drawing one whole block of
  at most 2 MiB. Version 1.2.0 added Have and DontHave answers, DontHave sent
  only when the asker sets a flag that is off by default. The spec states the
  purpose as routing among connected peers (BITSWAP12:205) and gives no duplicate-block measurement.
- **NDN**: one Data per Interest, named by the implicit digest, no negative from a non-holder at the packet layer; an
  Interest lives 4000 ms by default, set per Interest and timed at every node; a larger value is segments, one Interest each.
- **BitTorrent**: a request names a piece, an offset and at most 16 kiB, answered by one piece echoing the offset;
  `have` and `bitfield` announce pieces unasked, the gossip reading of R5; BEP 52 adds an explicit reject.

## 3. The delta

1. **No grammar.** A destination's `Payload` has no reading: no kind, no
   layout for an ask or a give, no decode, no encode. `SN12` built the
   destination's whole payload and left both views here (decision 2).
2. **No asker.** Nothing puts an ask, matches a give to it, bounds the
   assembly at `mark-size`, or ends an ask that draws no answer.
3. **No holder.** Nothing answers an ask from a held value, sizes a give into
   parts at the ask's row, or paces the parts against `E347`'s depth.
4. **The hold has no bytes.** `SN18`'s `held` was a set of marks
   (`docs/arcs/parts/shrednet-SN18.md:309` before revisit SN-24); the bytes a holder serves live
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

- **Chosen:** V1, G1 with one part per ask (§8), H1, L2, B1, on the two settled answers above. One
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
| 1 | R5, whether `have` exists | RESOLVED: no; two verbs, silence on a miss. Kinds 3 and 4 are `SN21`'s signpost ask and answer, not `have`, decoded by this codec (§14) | the four statements above; `.planning/REACH-MODEL.md:51`, `:361`, `:390`, `:396-399`, `:752`; `docs/arcs/parts/shrednet-SN9.md:305` |
| 2 | What of a mark crosses in an ask (`SN16` question 13) | RESOLVED: the 24 B digest alone | §4 settled; `.planning/REACH-MODEL.md:64-72`, `:626`; `docs/arcs/parts/shrednet-SN16.md:391` |
| 3 | The payload grammar | RESOLVED: byte 0 the kind, 1 for an ask and 2 for a give, 3 and 4 `SN21`'s signpost ask and answer in its layout (`docs/arcs/parts/shrednet-SN21.md:282`, §14), every other value refused; then the digest's 24 B as `mark-digest-bytes` writes them; then the offset as one 8 B little-endian word, 33 B of header in both kinds. An ask is those 33 B and zeros to `n`. A give part adds `n - 33` bytes of room. Kind 0 is refused so a zero payload never reads as an ask for the all-zero digest, which `mark-digest-of` accepts. ⚑ *Said until 2026-11-22 that an ask is 25 B, the kind and the digest, the offset a give's alone; FD-241 moved it (§8)* ⚑ *Said until 2026-11-22 that 1 and 2 are the only kinds; `SN21`'s kinds 3 and 4 land in this codec at its own build (§14)* | little-endian per `E354`'s decision 2 and `E385`'s byte order; the smallest row's 256 B holds 33 B of header and 223 B of room. The header sits inside the payload's `n` bytes, which `E354`'s frame places between the slots and the 16 B tag (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:151`) and `E355`'s budget holds at `n` per row; the field table's digest row is a `none` row, read by no check (`docs/banks/wire.md:841`, `:863`) |
| 4 | The give across parcels (`SN16` question 12) | RESOLVED: G1, one part per ask (§8). An ask names the offset of the one part it draws; the asker keeps at most 16 asks out per connection from its cursor and puts the next as each part lands. The asker accepts a part only from the link its entry's asks went out on, on a bus the bus link, and only at an offset equal to its cursor, takes `min(n - 33, size - cursor)` bytes, requires the rest zero, and seals the whole at `mark-size` in one `Bbuf` fill when the cursor reaches `size`; a value of size 0 is one part at offset 0. A part from another link, one below the cursor (a duplicate) and one above it (a gap) are each dropped and counted; the asks from the cursor on are put again when the cursor's ask passes the bound (decision 10). ⚑ *Said until 2026-11-22 that one ask draws every part and a lost part fails a whole mark, which re-asks whole; FD-241 found no precedent for one ask drawing a run of parts (§8)* ⚑ *Said until 2026-11-22 that a part at the cursor is accepted from any link (§10)* ⚑ *Said until 2026-11-23 that on a bus a part at the cursor is accepted from any member; on a bus the entry joins one view's parts, its lane, a part from another view dropped and counted and, at offset 0, enrolling that view as a spare (§21)* | `docs/arcs/parts/shrednet-SN16.md:390` (the bound); `.planning/REACH-MODEL.md:76-82` (a whole mark is not resumable across holders; per-part verification is `SN32`'s chunked mark); FD-241 (`records/findings.md:6827`); FD-249 (`records/findings.md:6945`) item 5(a), (b): the link rule is libtorrent's parole mode (LTSETTINGSH:455-456), stricter than its default, which takes an unrequested block from any peer, and than Bitswap's and NFD's, which accept a unit verified alone; drop-and-count, no ban, agrees with all three |
| 5 | The modules | RESOLVED: L2. `lib/protocol/shrednet/reach-verb.chiral`, the codec; `asker.chiral`; `holder.chiral`. Every data `CryptoForm`-first per `E341`; the codec owns `reach-verb-crypto-form` | `docs/arcs/parts/shrednet-SN13.md:377`; Shard 4's one-decoder row (`docs/banks/attack-position.md:347`) |
| 6 | The row of a give | RESOLVED: the row the ask was heard at, carried as the type indices of `HolderView` and the give part, so a give is built at the ask's row by type | `records/author-calls.md:814`; `docs/arcs/parts/shrednet-SN18.md:373`; `E357`'s `Heard` arm per row (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189`) |
| 7 | The boundary with `SN49` | RESOLVED: B1. `asker-put` refuses a route whose `route-next` leaves onward steps, and one whose first hop is `hop-held`, which `hop-route-links` answers `none` for since the value is in the hold (`docs/arcs/parts/shrednet-SN18.md:356-359`); the holder answers over `(route-of link nil)` on the heard link. `SN49` owns the reply block, the field it occupies after the ask's offset (zero and refused nonzero until then, so its design widens the ask's grammar in this codec alone), and the holder's answer over it. `SN12`'s ordering note (`:262`) assumed every give needs a way back; adjacency needs none, so this row designs first | `docs/arcs/shrednet-arc.md:216`; `.planning/REACH-MODEL.md:34` |
| 8 | Where the hold lives | RESOLVED here: H1; carried out as a revisit of `E381`'s design before its SPEC (residue 1), whose trigger is this design; landed as revisit SN-24 (`docs/arcs/parts/shrednet-SN18.md:309`, `:348`) | one account of what is held; `.planning/REACH-MODEL.md:288`'s `Table` holds *"marks it holds"*, and `:286`'s `Hop` names *"the local hold"* |
| 9 | A total order over `MarkDigest` | DEFERRED(`E385`), through a revisit adding `mark-digest-cmp` over the 24 B to the mark module, which alone knows the layout; landed as revisit SN-25 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:610`), and SN-24 left `SN18` no comparator over `Mark`, its inputs naming this one (`docs/arcs/parts/shrednet-SN18.md:448`) | residue 2 |
| 10 | Ending an ask that draws nothing | RESOLVED: each ask records the instant it was put, an ask its own put refuses included, and each entry the instant a part last landed, its put at first; a part lands when it is accepted at the cursor, and a part from another link, a duplicate or a gap dropped lands nothing. `asker-expire` at `now` puts again the asks from the cursor of an entry whose cursor's ask is older than the bound, on the entry's own connection, so its link holds for its life, and ends an entry with no part landed within the bound and answers its mark, so the caller tries its router's next way (`docs/arcs/parts/shrednet-SN18.md:327-328`) as a new entry on that way's link. The values are defs in the modules, as `E347` holds its canonical values (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:67`): the bound 1000 beats of the entry's link and never under 4000 ms, NDN's default Interest lifetime, which is 1000 beats at the canonical local beat of 4 ms, the beat read from the link's plan at the put and a free schedule's taken as that local beat; 16 asks out per connection, `E347`'s canonical depth, which is the holder's queue for that connection's source, past which its put answers `connection-full`; 16 entries per connection, the window shared round robin, so every entry holds an ask out; a mark of at most 2 MiB, Bitswap's block ceiling, a larger value being `SN32`'s chunked mark. The holder keeps no give in progress, so it has no room and nothing to expire. ⚑ *Said until 2026-11-22: the bound, the asker's rooms, its byte budget and the holder's room of gives, one per link, values left to the SPEC (§8)* ⚑ *Said until 2026-11-22 that the bound is 4000 ms on every link, which a tether's ask passes at 4 sources sharing the holder's outbox (§12)* ⚑ *Said until 2026-11-23 that an entry with no part landed within the bound always ends; on a bus, when a spare stands ready, the silent lane's view is shed for the entry and suspected, and the spare re-reads from offset 0 (§21)* | silence on a miss (question 1) makes expiry the asker's only end for a miss; FD-241 (`records/findings.md:6827`): NDN's 4000 ms (NDNINTEREST:109), Bitswap's 2 MiB (BITSWAP12:69-70), no spec-stated count in the three; `E347`'s depth 16 (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:162`) |
| 11 | Duplicate asks at a holder | RESOLVED: each ask draws its one part and the holder keeps nothing between asks; two asks for one part draw two parts, one parcel for one, and an ask heard while the connection's source is full puts nothing, counted. ⚑ *Said until 2026-11-22: one give in progress per (digest, link, row), an ask matching one answered by it, a new give past the room not started (§8)* | the position, Shard 11 continued; FD-241's NFD joins a duplicate Interest at the forwarder's PIT (`NFDFWD:139`), a forwarder's question and `SN49`'s |
| 12 | Names | RESOLVED for the SPEC's gate: `ReachVerb` on `ReachRule`'s pattern (`docs/arcs/parts/shrednet-SN41.md:254`), arms `reach-ask`, `reach-give`, `reach-kind`, `reach-digest`, `reach-offset`, `reach-tail`, and `SN21` decision 20's `reach-ask-signpost`, `reach-give-signpost`, `reach-mark` (§14); `HolderView`, `AskerView` as `SN41` spells them; `Asked` and `Giving`, the asker's and holder's records named by the verbs; the codec `enc-ask`, `enc-give`, `reach-verb`, and §14's encoders of kinds 3 and 4, `enc-ask-signpost` and `enc-give-signpost`. Each is free by `git grep -w` over `.chiral`, `.prog` and `.port` (2026-11-22); `E342`'s gate judges them at the SPEC | `records/author-calls.md:798`: every word is the reach model's or `SN41`'s |
| 13 | Gated holdings | DEFERRED(`shrednet/SN27`, `shrednet/SN22`): the hold serves every value put in it to any adjacent asker, so a value is held only when it is put up open; the rule naming a value's reachability is `SN27`'s, and the gated endpoint never on an open route is `SN22`'s | `.planning/REACH-MODEL.md:111-113` (the gate at route formation); `docs/arcs/shrednet-arc.md:195` |
| 14 | A liar on the entry's link | named limit until `shrednet/SN32`: a holder sending wrong bytes ends the give `mc-mismatch`, never accepted; a whole mark cannot tell which part lied, so one liar denies a whole fetch on the entry's link until the asker's next way: the one holder on a stream or tether, any member on a bus, a part from every other link dropped (decision 4). `SN32`'s chunked mark verifies each part alone. The record that keeps a later fetch off the lying way is DEFERRED(`shrednet/SN18`), the router, which alone chooses ways: the asker keeps nothing past an entry's life, its `AskerView` answers its own mark with the verdict, and the asker, at the join, hands the entry's mark and the route `HopTableRouted` answered for it, the route the entry was put by and keeps beside its link, to the router's `hop-table-fail` over the table it already takes, on an `mc-mismatch` alone, counting a `none` or `full` answer in one counter, after which the three routers answer `none` for a way whose route the record covers and the fold goes on (§16; `docs/arcs/parts/shrednet-SN18.md` §19). ⚑ *Said until 2026-11-22 that the liar's reach is its bus, while decision 4 named no link and let it reach every adjacent link (§10)* ⚑ *Said until 2026-11-22 that nothing is kept against the liar beyond the move to the next way, so a router returning to that way meets it again (FD-249 item 5(f), §16)* ⚑ *Said until 2026-11-22 that the program hands the router the way it routed that mark by; the routed data hands back the route and never the serving way (`docs/arcs/parts/shrednet-SN18.md:313-314`), SN-62, §18* ⚑ *Said until 2026-11-22 that the program, holding the route it put by in a map of its own, makes the call; `docs/arcs/parts/shrednet-SN51.md` Shape B seats it in the asker, whose entry keeps the route (SN-66, SN-67), §19* ⚑ *Said until 2026-11-23 that on a bus any member denies the fetch and that the asker keeps nothing past an entry's life: on a bus the liar is the lane's one view, recorded by its view (`docs/arcs/parts/shrednet-SN18.md` §23), its later parts passed by, and a spare re-reads in the same entry; past an entry the asker keeps its suspects alone, a view id each, ended with the view (§21)* | `.planning/REACH-MODEL.md:76-82`, `:51` (*"a lie costs one retry"*); FD-249 (`records/findings.md:6945`): libtorrent bans the one peer that sent a whole failed piece at the first failure (LTTORRENT:4771-4774, :4850-4851) and a peer of a shared piece by trust points and smart ban (LTTORRENT:4839-4850, LTSMARTBAN:225-248) |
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
  (holder-view (digest (MarkDigest l)) (offset (refine I64 (>= 0)))))
(data ReachVerb ((l CryptoForm) (p CryptoForm) (n I64) (h I64))
  (reach-ask  (view (HolderView l p n h))) (reach-ask-signpost (party (MarkDigest party-crypto-form)))
  (reach-give (digest (MarkDigest l)) (offset (refine I64 (>= 0))) (room Bytes)) (reach-give-signpost (party (MarkDigest party-crypto-form)) (signpost (Mark mark-crypto-form)))
  (reach-kind (byte I64)) (reach-digest) (reach-offset) (reach-tail) (reach-mark))   ; kinds 3 and 4, reach-mark: SN21 decision 12, §14
reach-verb : (0 p) (w n) (w h) (Payload p n h) -> (ReachVerb mark-crypto-form p n h)
enc-ask    : (0 l) (0 p) (w n) (w h) (MarkDigest l) (refine I64 (>= 0)) -> (Maybe (Payload p n h))
enc-give   : (0 l) (0 p) (w n) (w h) (Mark l) Bytes (refine I64 (>= 0)) -> (Maybe (Payload p n h))   ; enc-ask-signpost, enc-give-signpost: kinds 3 and 4, §14

; asker.chiral
(data AskerView ((l CryptoForm)) (asker-view (mark (Mark l)) (verdict (MarkChecked l))))
Asked     ; linear: entries keyed by digest (E27, mark-digest-cmp), each the mark, the route it was put by (§19), the lane's view, its spares and the views it shed (§21),
          ; the link, its beat, the row, the cursor, the asks out with their instants, the last landing
          ; and the parts so far; one connection per (link, row), opened on first use;
          ; 16 asks out and 16 entries per connection, a mark of at most 2 MiB, the bound of 1000 beats, never under 4000 ms
asker-put    : a mark, its one-step route, the table, Asked -> queued, its first asks put | refused (with reason)
asker-hear   : a Heard destination's ReachVerb at its row, link and view, Asked, the table -> Asked, the entry's next ask put, with an AskerView when a give completes; on mc-mismatch alone, hop-table-fail of the entry's mark, route and the lane's view (§19, §21), then a spare takes the lane on a bus; a recorded view's parts passed by (§21)
asker-expire : now, Asked -> Asked, the asks from a stale cursor put again, with the marks ended; on a bus a silent lane shed for a standing spare and its view suspected (§21)

; holder.chiral
Giving    ; linear: one connection per (link, row), opened on first use; no give
          ; in progress, so no room and no expiry: each ask is answered by one put
holder-hear  : the heard link, a HolderView at its row, the hold, the table, Giving -> Giving
             ; one part at the view's offset by one connection-put, or nothing on a miss
```

`enc-give` answers `none` for an offset outside `[0, size)` or not a multiple
of the room (size 0 takes offset 0), and `enc-ask` for an offset not a multiple of the room;
the holder is silent on either. Every encode writes its zeros from fresh zero bytes.

### What the call fixes for other rows

1. **`SN18` (`E381`):** `held` is the hold, keyed by the digest under
   `mark-digest-cmp`, each entry `(Mark v)` and its bytes; `hop-table-hold`
   takes bytes and computes the mark; `w-held` serves when the request's
   digest finds an entry whose `mark-size` equals the request's. A revisit of
   its design, before the SPEC.
2. **`SN49`:** the reply block sits after the ask's offset, in bytes this
   codec requires zero today, 2015, 991 and 223 B at the three rows; its design widens `reach-verb`'s ask arm and adds
   the holder's answer over the block. The holder's view keeps no field naming
   the asker or its route (`SN12` decision 2); the block reaches the holder as
   a value beside the view, the idiom of `OnwardParcel`.
3. **`SN20`:** a summary is fetched by `asker-put` like any value.
4. **`SN45`, `SN47`:** cover asks are real asks through this face; a packer
   filling beats needs no third kind.
5. **`SN32`:** under `chunked n` a give part carries its sibling path and
   verifies alone; every ask already names its part, so that revisit of this
   codec adds the path alone.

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
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is kind 1, a parseable digest, an offset and zeros to `n`, or kind 2, a parseable digest, an offset and `n - 33` bytes, or `SN21`'s kinds 3 and 4 (its Shard 4 rows, §14); anything else is a named arm |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: no size crosses; the offset depends on the row's room alone, and the count on the asker's own mark |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per field: the digest by `mark-digest-of`'s zero tail, the offset one word that must be a multiple of the room, every tail zero; two payloads never decode to one verb |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: one byte selects among four arms, each arm's types fixed by the module; no byte selects a type |
| uncontrolled recursion, amplification, entity expansion | 674 (`:575`), 409 (`:354`), 776 (`:628`) | construction: no nesting, no compression, no references |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction: the payload's length is `n` by its type (`payload-make` tests it), every header offset is below 33, kind 4's wire mark at 33 to 66 read only after `n` is shown at least 67 (§14), and the smallest row is 256; the room is cut at `[33, n)` |
| a length field inconsistent with the data | 130 (`:113`) | construction: the payload carries no length; a part's count is `min(n - 33, size - cursor)` from the asker's own mark, the row `:341` hands here |
| a quantity read from the input | 1284 (`:872`) | construction: the offset is the one quantity read; tested non-negative and a multiple of the room at decode, equal to the cursor at the asker, before it sizes anything, and below the held size at the holder (offset 0 alone for a value of size 0), before any byte is read |
| an offset read from the input | 1285 (`:873`) | construction: an offset positions nothing unless it equals the cursor at the asker or falls inside the held value at the holder, where `enc-give` answers `none` otherwise |
| offset arithmetic overflow | 190 (`:165`) | construction: the high word is tested before the offset is formed, and `cursor + count <= size`, a refined size under `Bbuf`'s ceiling (`lib/memory/buf.chiral:59`), checked at `asker-put` |
| wrong byte order | 198 (`:173`) | gate: little-endian; golden rows with an offset whose eight bytes differ |
| trailing data accepted | 349 (`:307`) | construction: an ask's bytes after the offset and a part's bytes after its count must be zero |
| two readers of one payload disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder in the codec; the two roles read `ReachVerb` and never the bytes |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | construction for integrity: a give is judged by `mark-check` against the asker's own mark, the address being the proof (`.planning/REACH-MODEL.md:38-40`); a part is accepted only from its entry's link, so no party on another link places a byte at the cursor, and on a bus only from its lane's view, so one sender's bytes are judged (⚑ §21); the holder is never authenticated, which an immutable fetch needs none of; the `insecure` mark is the limit, refused where `secure` is named (`SN44`); limit until `SN18` carries it: a holder whose give failed is asked again on a later fetch, the router's record (decision 14, §16) |
| a payload read at a weaker form than written | 757 (`:610`) | construction: the form is the type's index; `mark-digest-of` refuses a nonzero tail, so a secure name never parses as an insecure one |
| a replayed payload accepted | 294 (`:254`) | construction for gives: a replayed part is a duplicate below the cursor, a replayed give for an ended ask matches no entry. Limit for asks: a replayed ask draws its one part again, one parcel for one (question 11, Shard 11 continued) |
| decode cost driven by the sender | 400 (`:345`) | construction: linear in `n`, at most 2048, with no allocation chosen by content |
| a give read as an ask, or a zero payload as either | 843 (`:678`) | construction: the kind byte, 0 and 5 to 255 refused; 3 and 4 are their own arms (§14) |
| a decode branch timed to reveal content | 208 (`:182`) | limit: the `insecure` form holds no secret |
| padding from memory not cleared | 212 (`:186`), 226 (`:196`) | construction: encode writes every tail from fresh zero bytes; golden rows fix it |
| tails used as a storage channel | 515 (`:441`) | construction: every tail must be zero, refused otherwise |
| a malformed payload crashing the reader | 617 (`:529`), 248 (`:216`) | construction: total, an arm per refusal; the gate feeds every kind byte at every row |

### Shard 1, at the asker's join and the codec's encode

| class | CWE | held by |
|---|---|---|
| size computed by wrapping arithmetic | 680 (`:578`), 190 (`:165`), 131 (`:114`) | type: the join's size is `mark-size`, refined, refused at `asker-put` above 2 MiB, far under `Bbuf`'s ceiling; encode sizes are the row's constants |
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
| memory consumed by inserts | 400 (`:345`) | construction: a digest from the wire is only looked up, never inserted; the hold grows by the instance's own puts (R19, `docs/arcs/parts/shrednet-SN18.md:406`); `Asked` is bounded by its rooms, and `Giving` holds connections alone; ⚑ an entry's spares and the asker's suspects are a view id each, pruned when the view closes, bounded by the bus's live views (§21) |
| lookup time revealing a key or its presence | 208 (`:182`) | limit: not constant time, and the keys are public names |

### Shard 11, continued: a lookup whose answer returns to the party that chose the key

Two classes the holder adds to the position, appended at the bank's end as
"Shard 11, continued" by the bank's convention for a mid-file shard.

| class | CWE | held by |
|---|---|---|
| the answer's presence tells the asker whether a value is held | 204 (`:178`), 203 (`:177`) | limit, the model's own: an answer reveals a holding to whoever can ask, the oracle FD-96 §5 pins for deduplication (`CMPHPS:256`, `:259`) and the disclosure the summary already makes (`.planning/REACH-MODEL.md:418-419`). Held by putting up only open values (question 13); gated holdings are `SN27`'s and `SN22`'s |
| one small ask draws an answer many parcels long | 406 (`:351`), 405 (`:350`) | construction: one ask draws one part, so a give parcel leaves a holder only for an ask parcel, one for one at each holder; on a bus every member holding the value answers, the duplicate gives of §5's statement (2), at most one per member (FD-241, `records/findings.md:6827`: one request, one unit, in Bitswap, NDN and BitTorrent); the holder keeps nothing between asks; the fixed schedule caps every link's rate (`E347`), and the holder's source depth bounds what one link's asks queue. Limit: an ask sent through a forwarder over a route built by hand lands its part on that forwarder (question 7), one parcel for each the asker sends, a reflection with no gain. ⚑ *Said until 2026-11-22: one give per (digest, link, row) in progress and a room of gives per link, an asker able to draw a whole value onto a link with one ask (§8)* |

Neither class is in [[bug-classes]] (grep `amplif`, `406`, `204`, `oracle`,
2026-11-22; the nearest is route amplification at `docs/definitions/bug-classes.md:664`),
named for the register.

## 6. The mint packet

- **Elements:** one. The grammar binds both roles: the asker's count rule is
  the holder's part size, the offset rule is both, and the decode is shared.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E385` (and its comparator revisit), `E357`, `E358`,
  `E351`, `E381` (after its hold revisit), and `E394`, whose `mark.chiral` append lands first (§14).
- **Catalog row:**
  `| E<NN> | **The verbs: a destination's payload reads as an ask or a give, an asker assembles a give bounded by its own mark and judges it by mark-check, and a holder answers from its hold; no have verb.** lib/protocol/shrednet/reach-verb.chiral, CryptoForm first per E341: ReachVerb at the row (n h) with reach-ask (a HolderView holding the 24 B digest alone), reach-give (digest, offset, room), shrednet/SN21's kinds 3 and 4 as reach-ask-signpost (a party digest) and reach-give-signpost (a party digest and a whole mark), and refusal arms reach-kind, reach-digest, reach-offset, reach-tail, reach-mark, from one decoder reach-verb; enc-ask and enc-give writing kind 1 or 2, the digest, an 8 B little-endian offset, and zero tails; enc-mark, dec-mark (SN21's 34 B wire mark) and party-digest-of appended to E385's mark.chiral (records/shrednet.md SN-34). lib/protocol/shrednet/asker.chiral: asker-put on a one-step route at its narrowest row, one entry per digest, one part per ask with at most 16 asks out and 16 entries per connection and a mark of at most 2 MiB, asker-hear accepting a part only at the cursor, its count min(n - 33, size - cursor) from the asker's own mark, joined once into one Bbuf of mark-size and answered as an AskerView (the mark and E385's mark-check verdict), asker-expire putting the asks from a cursor older than its link's ask bound (1000 beats of the link, never under 4000 ms; records/shrednet.md SN-28) again and ending an entry with no part landed in that bound. lib/protocol/shrednet/holder.chiral: holder-hear answering each ask with the one part at its offset from the hold, over the heard link at the ask's row, silent on a miss, keeping no give in progress. Gives over more than one node are shrednet/SN49's; R5 settled, no have | primitive | FD-241: Bitswap 1.2.0, NDN and BitTorrent each draw one unit per request; NDN's 4000 ms Interest lifetime; Bitswap's 2 MiB block | internal | requirements 4 and 5 of the shrednet arc; .planning/REACH-MODEL.md:35, the chain's summary at :51 and :361, the fixed schedule of shrednet/SN9 decision 2; shrednet/SN16 questions 12 and 13, shrednet/SN12 decision 2 | SH |`
- **Ledger row:**
  `| E<NN> | reach-verb | design | the verbs: ReachVerb, HolderView, reach-verb, enc-ask, enc-give and reach-verb-crypto-form in lib/protocol/shrednet/reach-verb.chiral, kinds 1 to 4 with reach-ask-signpost, reach-give-signpost and reach-mark for shrednet/SN21; enc-mark, dec-mark and party-digest-of appended to mark.chiral; Asked, AskerView, asker-put, asker-hear, asker-expire in asker.chiral; Giving and holder-hear in holder.chiral; the judge prog/gate-reach-verb.chiral and front end tools/test/reach-verb.sh | shrednet/SN17, shrednet/SN21, E385, E394, E357, E358, E351, E381, E347, E341, E342, shrednet/SN49, shrednet/SN32, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: C1 `enc-ask` then `reach-verb` round-trips
  at each row at offsets 0 and one room, golden bytes; C2 `enc-give` at offsets 0, one room and the last
  part, golden bytes with an asymmetric offset. D1 every kind byte 0 to 255 at
  each row lands its arm; D2 a digest with a nonzero tail is `reach-digest`;
  D3 an offset not a multiple of the room, and one with the high bit set, are
  `reach-offset` in both kinds; D4 a nonzero byte after an ask's offset is `reach-tail`; kinds 3 and 4's rows and the mark appends' are `E391` SPEC §9's, C3, C4, D7, D8, E3 and M1 to M3 (§14).
  A1 a value of size 0, of one room, of one byte over, and of seven rooms
  assemble to `mc-held`; A2 a duplicate part and a gap part are dropped and
  counted; A3 a give for a digest with no entry is dropped; A4 a part at
  another row is dropped; A5 a nonzero byte past a part's count is dropped;
  A6 one wrong content byte ends `mc-mismatch`; A7 on a stream at `k` 2 and a tether at `k` 6, a cursor's ask past the bound (4000 ms, 64,000 ms) with a part landed inside it puts the asks from the cursor again,
  and an entry with none landed within the bound is ended by `asker-expire`, the tether's entry still live at 4001 ms, and on a link at `k` 0 the bound still 4000 ms; A8 `asker-put` refuses a two-step route, a `hop-held` route, a mark
  above 2 MiB, a second ask for one digest, and a seventeenth entry on a connection; A9 a value of 40 parts puts 16 asks, then one per part landed, and two entries on one connection share the 16 with an ask out each; A10 a part at the cursor heard on a link other than its entry's is dropped and counted, before and after a re-put, and the entry completes from its own link. S1 an ask for
  an absent digest, and one at an offset at or past the held size (a value of size 0 answers offset 0), puts nothing; S2 two asks for one part on one link put
  two parts, and an ask heard while the connection's source holds 16 puts nothing, counted; S3 asks at offsets 0 to 39, heard 16 at a time as the source drains, put 40 parts in ask order,
  one each, and `Giving` holds connections alone. W1 two hop tables in memory over a stream: ask, give,
  `mc-held` at each row; W2 a bus with two holders answering each ask: one
  `mc-held`, the parts accepted equal to the value's part count and every
  other part counted a duplicate; W3 a bus with
  one holder sending a wrong byte: `mc-mismatch`. N1 a program importing the
  asker alone loads, and a call to `holder-hear` without the holder's import is
  an unknown name. Mutants: the kind-0 refusal dropped (D1 red), the ask-tail
  test dropped (D4), the count taken from the room without `size` (A1's
  short-last-part row), the cursor test dropped (A2, W2), the link test dropped (A10), the zero-tail test
  on parts dropped (A5), the holder answering one ask with every part from its offset (S2, S3), the window test dropped (A9), the bound's span dropped (A7's tether case), its floor dropped (A7's `k` 0 case), a `bcat` join in place
  of the `Bbuf` fill (a census row on the asker).
- **Size:** about fourteen new files, two edited, and 950 lines. The codec about 155 with kinds 3 and 4 and their encoders, the append to `E385`'s `mark.chiral` about 45 (§14; `E391` SPEC `:228`, `:805`), the asker
  about 210, the holder about 70, on `E385`'s face of 105 for comparison; the
  judge about 300 and the front end about 50 on `E354`'s and `E385`'s gate
  pattern; about eight fixtures of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`. No compiler generation.
- **Opened rows:** none.
- **Residue for the orchestrating session:**
  1. A `revisit` of `E381`'s design (`shrednet/SN18`) with this design as
     trigger: `held` becomes the hold (§5 "What the call fixes", item 1),
     before its SPEC. Landed as SN-24 (`records/shrednet.md`).
  2. A `revisit` of `E385`'s SPEC adding `mark-digest-cmp`, a total order over
     the 24 B, which this row needs for both lookups. `SN18` named a
     comparator over `Mark` as an input (`docs/arcs/parts/shrednet-SN18.md:448`);
     the same revisit states it over `mark-digest-cmp`. Landed as SN-25, and SN-24 re-spelled `SN18`'s input as `mark-digest-cmp`.
  3. `SN12` decision 16's ordering note (`docs/arcs/parts/shrednet-SN12.md:262`)
     is answered by question 7: `SN49` follows this row.
  4. Landed as FD-241 (`records/findings.md:6827`), taken by §8. Owed from it:
     a design-level `pipeline-audit` of §8 before the SPEC; Bitswap's
     duplicate-block measurement stays unpinned, the spec stating none.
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

## 8. Revisit SN-21, 2026-11-22: one part per ask

⚑ Before this revisit one ask drew every part of a value. The ask carried the
kind and the digest alone, 25 B; the holder kept a give in progress per
(digest, link, row), paced its parts by `holder-step` within a room of gives
per link, and nothing expired it. FD-241 (`records/findings.md:6827`) found
that in Bitswap 1.2.0, NDN and BitTorrent one request draws at most one unit:
a whole block of at most 2 MiB (BITSWAP12:69-70), one Data packet (NDNDATA:101, a
larger value a run of segments each fetched by its own Interest, NDNDATA:89),
or one range the asker sizes at most 16 kiB (BEP3:321, BEP3:324). None sends a
run of parts for one request. An ask now names the offset of the one part it
draws, the asker keeps a window of asks out, and the holder keeps nothing
between asks. V1, H1, L2, B1, the two settled answers, the names, the modules,
the cursor rule and decisions 1, 2, 5, 6, 8, 9 and 12 to 16 are unchanged.

### The fork: what one ask draws

- **A1. Every part** (the design as minted). *Costs:* one ask parcel draws
  ⌈size / (n - 33)⌉ give parcels; a 2 MiB value is 1,041 parts at `(2048 8)`,
  2,117 at `(1024 8)` and 9,405 at `(256 3)`. Sent through a forwarder over a
  route built by hand, those parts land on the forwarder's link (question 7),
  so one parcel spends that many beats of a link the asker does not pay for:
  CWE 406, which Shard 11 continued carried as a limit. The holder holds a
  give per (digest, link, row) with no expiry, bounded by its room alone
  (FD-241, point 4). No precedent in the three. *Forbids:* nothing A2 allows.
- **A2. One part.** The ask carries the offset, the give's own 8 B field.
  *Costs:* one ask parcel per part in the asker's direction. Under the
  canonical fixed schedule every beat emits a parcel, real or idle, so an ask
  fills a beat that would have carried idle and adds no byte to any wire
  (`docs/arcs/parts/shrednet-SN9.md:305`, `:408`), the argument §5's statement
  (2) makes for duplicate gives; it takes the asker's queue turns. A window
  of asks out pays the round trip once per window of up to 16 parts. A
  dropped ask costs one bound before the window is put again. *Forbids:* an
  ask drawing more than one parcel.
- **A3. A range, offset and count.** *Costs:* a count read from the wire
  sizes the holder's work, G2's class moved to the holder (CWE 1284), and the
  amplification stays, bounded by the count. BitTorrent's length sizes one
  unit, at most 16 kiB (BEP3:324).
  *Forbids:* nothing A2 allows.

### The call

A2. It removes the amplification class by construction: a give parcel leaves a
holder only for an ask parcel, so an asker reaching a third party's link
through a forwarder pays one parcel for each it draws there. The holder's work
per ask is the reach model's receiver row, *"1 lookup, 1 read"* and *"one
give"* (`.planning/REACH-MODEL.md:609`). It holds no give in progress, so
FD-241's point 4, holder state with no expiry, has nothing left to bound.
`SN32`'s re-ask naming a part (§5, item 5) is in the grammar from the start.
The shape is FD-241's precedent in all three.

Under a whole mark, asking by part paces the transport and verifies nothing
until the whole lands (`.planning/REACH-MODEL.md:76-82`). One link serves an
entry, as before; resuming at another holder and verifying a part alone stay
`SN32`'s. The asker accepts at its cursor only and, on a stale cursor, puts
the asks from the cursor again, so §5's cursor rows (CWE 1284, 1285, 908)
stand. A single holder's parts arrive in ask order through one source of its
outbox (`E347`), and a lost part costs one bound whether later parts are kept
or asked again.

### The values

- **The bound, 4000 ms per ask** (⚑ 1000 beats of the entry's link, never under 4000 ms, since §12): NDN's default Interest lifetime
  (NDNINTEREST:109), the only expiry the three state. The tree's instant is
  monotonic ms (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:69`).
  NDN times an Interest at every node (NDNINTEREST:104); here the asker alone
  times, since the holder keeps nothing. An entry ends when no part lands
  within one bound; a stale cursor alone puts its asks again.
- **16 asks out per connection:** `E347`'s canonical depth (`outbox-canon`,
  E347 SPEC `:67`, `:162`). The holder answers on one connection per (link,
  row), one source of its outbox, so a seventeenth ask out from one asker
  finds that source full and draws nothing. The three state no count;
  BitTorrent's reqq default of 250 is an implementation's, per peer
  (BEP10:109-111), the order of `E347`'s room of 256 per link.
- **16 entries per connection:** the window is shared round robin, so every
  live entry holds an ask out and the no-progress end measures the entry's
  own asks.
- **A mark of at most 2 MiB:** Bitswap's block ceiling (BITSWAP12:69-70), the
  largest unit of the three moved whole under one hash. A larger value is
  `SN32`'s chunked mark. The figure sits far under `Bbuf`'s ceiling
  (`lib/memory/buf.chiral:59`).

On a bus several askers share a holder's source. An ask that finds it full is
silent and is put again at the bound.

⚑ The bound is counted from an ask's put, so it covers the ask's wait in the
asker's outbox and its part's wait in the holder's. Said here until 2026-11-22:
a tether's ask ages out near 63 sources sharing the holder's outbox (4000 / 64),
which counts one turn per ask where a full window waits 16. With `s` sources
sharing the slower outbox an ask's part lands about `16s + 2` beats after its
put, 18 at one source (72 ms at `k` 2, 1,152 ms at `k` 6; `docs/arcs/parts/shrednet-SN9.md:317`),
so 4000 ms failed at 4 sources on a tether (4,224 ms) and at one source at `k` 8
(4,608 ms). Revisit SN-28 (§12) counts the bound in the link's beats, 1000
beats and never under 4000 ms, so an ask ages out only at 63 sources or more,
on every link. Named limit, past that: the cursor's asks are put again, the
extra parts dropped below the cursor and counted, and an entry can end on a
link that is slow, not silent, so its caller tries the next way. Expiry is
never a loss of accepted bytes.

### What moved

Each edit was made in place with the line count held at 512, so the lines
`SN40` cites (`:65`, `:239`, `:272-274`, `:281-282`, `:300-301`), `SN7` cites
(`:272-274`, `docs/arcs/parts/shrednet-SN7.md:395`, `:838`) and FD-241 cites
(`:234`, `:242`, `:437-439`, `:504-508`, `records/findings.md:6830-6850`)
still hold what they held:
- the status, now `draft` for a re-audit;
- §1's row sentence, the prior-art paragraph (`:80-94`), §5's chosen line;
- decisions 3, 4, 10 and 11, each with a ⚑, and decision 7's "after the ask's
  offset";
- the face: `HolderView`'s offset, `enc-ask`'s offset, `Asked`, `asker-put`,
  `asker-hear`, `asker-expire`, `Giving`, `holder-hear`; `holder-step` is gone;
- the encode note, and §5's items 2 (`SN49`'s room now 2015, 991 and 223 B)
  and 5;
- Shard 4's rows for CWE 1286, 1284, 1285, 349 and 294; Shard 11's for CWE
  400 and 406, the latter with a ⚑, and the same row in
  [[banks/attack-position]]'s "Shard 11, continued";
- the catalog and ledger rows; the gate's C1, D3, D4, A7, A8, S1 to S3, W2
  and the mutants, and the new A9; the size; residue 4.

§7's audit reads as it did before this revisit.

### Prior art

FD-241 (`records/findings.md:6827`), pinned at fixed commits. Decision 1 holds.
Silence on a miss matches Bitswap before 1.2.0 and 1.2.0's default, and NDN's
packet layer. The explicit negatives that Bitswap 1.2.0 and BEP 52 added do
not move it: §5's statement (3) rests on a no-answer separating hits from
misses at the asked peer. Bitswap states DontHave's purpose as routing
(BITSWAP12:205), which the holdings summary carries here
(`.planning/REACH-MODEL.md:51`). Decision 2 holds: a CID and NDN's implicit
digest name the value by its hash. The joining of duplicate asks that FD-241
point 5 cites is NFD's PIT at a forwarder (`NFDFWD:139`), a question for
`SN49`. Queries of `records/findings.md` for `go-back`, `selective repeat`,
`sliding window`, `reqq` and `flow balance` matched only FD-241 and a
sealed-memory line (`:3488`). The precedent for the asker's in-order window,
in ARQ, is owed research.

### Residue

1. A design-level `pipeline-audit` of this section and the rows it moved,
   before `E391`'s SPEC. The status stays `draft` until it passes.
2. `SN49`: the ask's tail is now 2015, 991 and 223 B, and NFD's PIT joining
   duplicates at a forwarder (FD-241 point 5) is the precedent for a
   forwarder's state.
3. Bitswap's duplicate-block measurement stays unpinned; the spec states none.
4. Nothing under `lib/` or `prog/` changed.

## 9. Design re-audit of §8, 2026-11-22

**PASS** after eleven FIXes, all in this design. No author-tier FLAG. `E391`
is already minted, so nothing mints; the status moves to `audited`. Read at
`6ed10aee` against the pack bundle for `shrednet/SN17`. No probe was run:
memory on the VM is short and builds are on hold, so every check is a citation,
a pin line or arithmetic, and the probes the SPEC owes are listed below.

- **Figures against FD-241's pins.** Each pin line was read in
  `.planning/sources/`: NDN's default lifetime is NDNINTEREST:109, timed at
  each node per :104; one Data's content is NDNDATA:101, segments end at :89;
  BitTorrent's request is BEP3:321, its 16 kiB at :324; reqq's 250 is
  BEP10:109-111, an implementation's default; NFD's PIT join is NFDFWD:139;
  Bitswap's routing purpose is BITSWAP12:205. FIX: the 2 MiB figure sits on
  BITSWAP12:70, its sentence opening at :69, so the three cites read `:69-70`.
- **Frame and budget.** 1 B kind, 24 B digest and 8 B offset make 33 B in both
  kinds. The rooms `n - 33` are 2015, 991 and 223 B, the figures decision 3,
  item 2 and §8's residue give `SN49`. The header sits inside the `n` payload
  bytes that `E354`'s frame places between the slots and the 16 B tag
  (`E354` SPEC `:151`) and that `E355`'s budget holds at `n` per row (B5). §8's
  part counts for 2 MiB, ⌈2,097,152 / room⌉, are 1,041, 2,117 and 9,405.
- **Depth.** `outbox-canon` is depth 16, room 256 (`E347` SPEC `:67`, `:162`),
  one FIFO per source (`:128-129`), and each connection is its own source
  (`E357` SPEC `:190`, `:195`) whose full put answers `connection-full`
  (`:196`). A holder's connection per (link, row) is one source, so 16 asks out
  matches the holder's queue as decision 10 says. FIX: S3 fed 40 asks at once,
  which S2's depth rule answers with 24 silences; it now feeds them 16 at a
  time as the source drains.
- **The bound.** FIX, a named limit in §8's values: the bound runs from the
  put, so it covers both outbox waits. At the canonical beats (`SN9` `:317`)
  a window drains in about 18 beats, 72 ms on a stream and 1,152 ms on a
  tether, under 4000 ms; at `k` 8 or wider, or on a tether whose holder's
  source is served once in 63 beats or less, asks age out with parts still
  queued, which re-puts and can end an entry on a slow link. FIX: decision 10
  never said what "landed" counts; a part lands when accepted at the cursor,
  so a dropped duplicate or gap does not keep a stalled entry alive.
- **The mark cap.** FIX: the face's comment and Shard 1's CWE 680 row still
  named a byte budget, which §8 replaced by a mark of at most 2 MiB; both now
  say so. The asker holds at most 16 entries of 2 MiB per connection.
- **Size 0.** FIX: Shard 4's CWE 1284 row and gate S1 refused an offset at the
  held size, which refuses the one part a value of size 0 has (decision 4,
  `enc-give`'s note, A1); both except offset 0 at size 0.
- **Amplification.** FIX: Shard 11 continued's CWE 406 row said one for one; it
  is one for one at each holder, and on a bus every holding member answers,
  §5's statement (2). [[banks/attack-position]]'s copy of the row (`:488`)
  owes the same clause, and its shard header still reads "not minted".
- **Gate.** FIX: decision 10's shared window (16 entries, an ask out each) had
  no row; A9 now pins two entries sharing the 16.
- **§7's fixes.** Each re-read in place and held: `SN41` `:254`, REACH-MODEL
  `:76-82`, `SN9` `:305` beside `:408`, `SN18` `:327-328`, the comparator over
  `Mark` (decision 9, residue 2), B1's *Forbids* on the asker module, the
  `hop-held` refusal (decision 7, A8), the part read as `reach-give`, 223 B in
  decision 3, the gate's letters, W2's accepted count, residue 6. `Giving`'s room
  per link and §7's room figures 2023, 999 and 231 B are superseded by §8, as
  §8 records. The size, about 860 lines, sums from its parts.
- **Cited lines.** Lines 1 to 512 still number 512 after these FIXes, each an
  in-line edit. FIX: §8's list of held citations named `SN40` alone; it now
  names `SN7`'s and FD-241's too, each checked.
- **Catalog and ledger.** `docs/elements/catalog.md:822` and
  `docs/elements/ledger.md:644` match §6 word for word.
- **Tier.** §8 cites `.planning/REACH-MODEL.md` as the rest of the design
  does: §7's tier note for the arc stands.

**Probes the SPEC owes**, each under `tools/contain/contain.sh` when builds
resume: (1) the window against the bound at `k` 2 and `k` 6 over a socketpair,
the last of 16 parts' age at landing, and the number of sources sharing a
tether that first ages an ask past 4000 ms; (2) one entry's peak at 2 MiB,
the parts' list beside the join's `Bbuf`, about twice the mark, and 16 entries
on one connection; (3) ask order through `E347`'s FIFO on a stream, under S3
and W1; (4) C1 and C2's golden bytes at the three rows, the 33 B header inside
`E355`'s `n`. The ARQ precedent for the in-order window stays owed research
(§8's prior art).

## 10. Revisit SN-26, 2026-11-22: a part accepted only from its entry's link

⚑ Before this revisit decision 4's accept rule named the digest, the row and
the cursor and no link. `E391`'s SPEC found it while drafting
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md` §5):
a part at the cursor heard on any adjacent link joined an entry another link
serves. `mark-check` kept a wrong part from being accepted as the value, but a
whole mark verifies only at the end, so a neighbour on any link who knew a
digest, a public name, could land a part at the cursor ahead of the holder's,
turn the holder's part into a duplicate and end the fetch `mc-mismatch`.
Decision 14 named that liar's reach as its bus; it reached every adjacent
link.

### The call

A part is accepted only from the link its entry's asks went out on. On a bus
that is the bus link, where every member's part is heard, so W2 holds as
written. A part from another link is dropped and counted in `link`, lands
nothing (decision 10), and leaves its entry's ask out. The test follows the
row test and precedes the cursor test. Decision 14's reach narrows to the
entry's link: the one holder on a stream or tether, any member on a bus.

### What it could break

- **A re-put after the bound.** `asker-expire` puts the asks from the cursor
  again on the entry's own connection (decision 10), and a connection is one
  (link, row) (`E357` SPEC `:190`), so a re-put never leaves the link. The entry's link
  is fixed at `asker-put` and holds for the entry's life; nothing moves it.
- **The router's next way.** It starts after the entry ends, by a new
  `asker-put`, since a second put of one digest is refused while an entry
  lives (A8). The new entry records its own link. A part from the old link
  arriving late is dropped and counted, where without the test a part at the
  cursor would have joined the new entry. A next way on the old link is the same link, and a late part there is judged as any part on it.
- **The give's way back.** The holder answers on the link it heard the ask
  on (decision 7). Every link in `E357` carries both directions under one id,
  a stream and a tether one `Sock` each and a bus one pool, and `Heard` names
  the arriving link (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:186`,
  `:188`, `:189`). An honest part arrives on its entry's link in every case B1 admits.
- **Several holders.** On a bus they share the link and stay admitted. A
  holder on a second point-to-point link is never asked for the same entry,
  since one link serves an entry (§8); parts from two links at once are
  resuming across holders, `SN32`'s.

No case breaks. The narrower acceptance is the canonical default, and no
profile widens it, since the wider rule's one use is `SN32`'s.

### Prior art

FD-241's pins, re-read for this question. NFD matches an incoming Data to its
PIT entries by name alone and then deletes the ingress face's out-record
(NFDFWD:314-315, :345), testing no out-record before it accepts; NDN can,
since a Data is named by the digest of its whole packet (NDNNAME:104) and
verifies alone. Bitswap sends wants to several peers and takes a block from
whichever answers (BITSWAP12:86-88, :96-97), the block verified whole by its
CID. BEP 3 ties a piece to a request by position, *"correlated with request
messages implicitly"* (BEP3:339), but libtorrent writes an unrequested block
from any peer into its piece (LTPEERCONN:2733, :2749, :3001) and finds the
faulty peer after the piece fails its hash, by trust points and smart ban
(FD-249, `records/findings.md:6945`). Every wide acceptance rests on a unit
verified alone or on blame after a whole check fails. A part here verifies only
with its whole mark until `SN32`, so the narrow rule's precedent is libtorrent's
parole mode, a suspect peer held to whole pieces of its own (LTSETTINGSH:455-456).
⚑ *Said until 2026-11-22 that BitTorrent's connection-bound reading is the one whose unit matches, its clients' handling owed research; FD-249 item 5(a) (§16)*

### What moved

Each edit in place, lines 1 to 733 still numbering 733, so every citation into
them holds:
- the status, now `draft` for a re-audit;
- decision 4, with a ⚑; decision 10's landing clause and its re-put on the
  entry's own connection; decision 14's question and disposition, with a ⚑;
- the face's `asker-hear` line; Shard 4's CWE 345 row;
- the gate's rows, A10 and the link-test mutant.

The catalog and ledger rows (`docs/elements/catalog.md:822`,
`docs/elements/ledger.md:644`) still match §6 word for word: *"accepting a
part only at the cursor"* stays true and names no link, and any re-spell
goes to all three at once. [[banks/attack-position]]'s "Shard 11, continued"
holds no liar row, so the bank is unchanged. `E391`'s SPEC carries the test:
the `link` counter, row A10, mutant K16.

### Residue

1. A design-level `pipeline-audit` of this section and the rows it moved,
   with `E391`'s SPEC audit. The status stays `draft` until it passes.
2. BitTorrent clients' handling of a block no request asked of that peer:
   owed `research`. Landed as FD-249 (`records/findings.md:6945`), carried by SN-60 (§16).
3. Nothing under `lib/` or `prog/` changed.

## 11. Design re-audit of §10, 2026-11-22

**PASS** after fifteen FIXes, all in this design. No author-tier FLAG. `E391`
is already minted, so nothing mints; the status moves to `audited`. Read at
`bcc9521c` against the pack bundle for `shrednet/SN17`. Text-level: builds are
on hold on this VM, so every check is a citation, a pin line or a reading of
`E357`'s and `E391`'s faces. Lines 1 to 822 still number 822, each FIX an
in-line edit, so the ranges `SN-24`, `SN-25`, `SN-26` and `E391`'s SPEC cite
(`:735-822` among them) hold.

- **The four cases.** Each holds against `E357`'s SPEC and `E391`'s.
  (1) A re-put stays on the entry's connection: a `Connection` carries one
  `link` at one row (`E357` SPEC `:190`), and `E391`'s `asker-expire` puts
  again *"on the entry's own connection, its `link` unchanged"*. FIX: the cite
  `:190` added. (2) The router's next way is a new `asker-put`, refused while
  the entry lives (A8), and records its own `link`. FIX: a next way on the old
  link is that link, where a late part is judged as any part on it; the case
  had named only a different link. (3) The holder answers on the heard link:
  a stream and a tether hold one `Sock` (`:186`), a bus one pool keyed by its
  link's id (`:188`), and `Heard` carries the arriving `link` (`:189`). FIX:
  the cite `:188` added, since `:186`'s `nl-bus` holds no pool. (4) W2 on a
  bus: both holders' parts arrive on the bus link, which `E391`'s relay
  fixture models by handing every holder's frames to the asker's one link;
  the link test drops none of them, and in-order answers per holder leave
  every part past the value's count a duplicate and none a gap.
- **Prior art.** NFDFWD:314-315 and :345, NDNNAME:104 and BEP3:339 read as
  §10 states. FIX: Bitswap's cancel sentence runs to BITSWAP12:88. FIX: BEP 3
  says an unexpected piece can arrive (BEP3:339-341) and states no handling,
  which residue 2's owed research now names.
- **The face.** FIX: `Asked`'s comment listed no link for an entry, which the
  link test reads; it now lists it, as `E391`'s `AskedEntry` holds `link`.
- **§7 to §9's fixes.** Re-read in place and held, `SN41` `:254`, REACH-MODEL
  `:76-82`, `SN9` `:305`, `:317`, `:408`, `SN18` `:327-328`, `:356-359`,
  BITSWAP12:69-70, `E347` SPEC `:67`, `:162`, the size-0 exceptions, A9, S3's
  draining, the bound's named limit, save the comparator: revisits SN-24 and
  SN-25 landed residues 1 and 2 after §9. FIX, seven in-line edits: §2's
  comparator row now records `mark-digest-cmp` in `E385`'s SPEC (`:610`) and
  `SN18`'s inputs naming it at `:448`, where *"`Mark` and its comparator"* no
  longer stands; §2's router row records the hold and `HopTableRouted`;
  §3 item 4 reads in the past; decisions 8 and 9 and residues 1 and 2 record
  the landing. FIX: §2's rungs for `E385` and `E357`, each SPEC back to draft
  by SN-25 and SN-23.
- **Catalog and ledger.** `docs/elements/catalog.md:822` and
  `docs/elements/ledger.md:644` match §6 word for word.
- **`E391`'s SPEC against this design.** It agrees: `AskedEntry` holds
  `link`, set to the route's link at `asker-put`; `asker-hear` tests the row,
  then the link into the `link` counter, then the cursor; the re-put keeps
  the link; the holder answers at (heard link, row); A10 and K16 hold the
  test. One defect for its SPEC audit: Step 5's `asker.chiral` fixture lists
  rows A1 to A9 and X1 and omits A10, so as written nothing runs A10 or K16's
  catch. A10's link 2 needs no second link in the table, since `asker-hear`
  takes the heard link as an `I64`.
- **Tier.** §10 cites no `.planning/` file beyond REACH-MODEL's arc-wide use,
  which §7's tier note covers.

Residue: the SPEC's A10 fixture line above; residue 2 of §10, BitTorrent
clients' handling of an unrequested block, stays owed `research` (landed as FD-249, §16). Nothing
under `lib/` or `prog/` changed.

## 12. Revisit SN-28, 2026-11-22: the bound in the link's beats

⚑ Before this revisit the bound was 4000 ms from an ask's put on every link
(decision 10, §8). `E391`'s SPEC audit found §8's arithmetic wrong
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:161`,
`:581-584`): a full window waits 16 turns of the holder's source, so a
tether's first age-out comes at about 4 sources sharing that outbox, 16 parts
queued per source landing the last at about 4,224 ms, where §8 read about 63.
§8 named a bound in the link's beats as the revisit owed if the limit fell at
the canonical beats. No probe was run, builds being on hold; the arithmetic
alone places it at the canonical tether beat.

### The model

An entry holds 16 asks out (decision 10). The asker's connection and the
holder's are one source each in their outboxes, served round robin, and a
source holding parcels is served within as many beats as there are such
sources (`docs/arcs/parts/shrednet-SN9.md:310`, decision 7). With `s` sources
holding parcels at the slower of the two outboxes the entry moves one part
each `s` beats, and with 16 in flight each ask's part lands about `16s + 2`
beats after its put, the two its own frame and its part's. The first window
and the steady state, one ask put per part landed, read alike, since the
queue stands at the slower outbox.

### The fork: what the bound is counted in

- **T1. Milliseconds from the put** (the design as audited). An ask ages out
  when `(16s + 2) · 2^k` passes 4000: at `s` 63 at `k` 2, at `s` 4 at `k` 6,
  at `s` 1 at `k` 8. *Costs:* a tether's asks age out at ordinary load and
  are put again while their parts wait, and an entry can end on a link that is
  only shared. *Forbids:* nothing T3 allows.
- **T2. Milliseconds from the frame written.** *Costs:* it removes the asker's
  own wait alone, and the queue stands at the holder's outbox when that one is
  slower: with the asker's source alone each ask waits one beat there, so its
  age from the write is about `16s + 1` beats, past 4000 ms still at `s` 4 on
  a tether (4,160 ms) and at one source at `k` 8 (4,352 ms). The write instant
  is the driver's, the frame built before its beat (`SN9` decision 12,
  `:315`), and the asker is pure, handed `now` by its caller (`E391` SPEC
  `:85`), so this base needs a new reading carried from `E357`'s driver into
  the asker. *Forbids:* nothing T3 allows.
- **T3. Beats of the entry's link, never under 4000 ms.** The bound is
  `1000 · 2^k` ms: 4000 ms at the canonical local beat, and 4000 ms on a link
  faster than it and under a free schedule. An ask ages out when `16s + 2`
  passes 1000: at `s` 63 for every `k` from 2 to 10; at `k` 1 and `k` 0 the
  floor holds 2000 and 4000 beats, `s` 125 and 250. *Costs:* a miss, a gone
  holder or a lost ask costs one bound before the next way or the re-put:
  4 s on a stream or bus, 64 s on a tether, 256 s at `k` 8. *Forbids:* an
  age-out the link's own schedule makes below 63 sources.

### The call

T3. Every wait here comes in beats, `16s + 2` of them, and a bound in ms is a
different count of beats on each link (1000 at `k` 2, 62 at `k` 6, 15 at
`k` 8), so T1 puts one load past the bound on a slow link and inside it on a
fast one. T2 moves the base and keeps the unit, and fails the same rows. The
floor keeps NDN's 4000 ms (FD-241, NDNINTEREST:109) where the design anchors
to time at all: at the canonical local beat, on a faster link, and under a
free schedule, which has no beats (`SN9` decision 18, `:321`). It also keeps
`E397`'s `2W` at or below every link's bound (below).

1000 is 4000 ms over the canonical local beat (`beat-canon-local`, `k` 2,
`SN9` decision 14, `:317`), so the code keeps one def, `asker-bound` 4000, and
computes an entry's bound as `asker-bound / s0 · max(span, s0)`, `s0` the
local beat's span and `span` the entry's link's, read at `asker-put` from the
link's plan by `E357`'s `hop-table-link` (`E357` SPEC `:198`, SN-27) and
`E347`'s `beat-span` (`E347` SPEC `:154`). The entry's link holds for its
life (decision 10, §10), and so does its bound. The beat is fixed for the
link's life (`SN9` decision 4, `:307`), so the bound reads the schedule and
adapts to no measurement.

The room bounds the ordinary case. A link's outbox holds 256 parcels (`E347`
SPEC `:67`), so 16 sources at the full depth of 16 fill it, and an ask then
waits 16 · 16 + 2 = 258 beats, about a quarter of the bound. Reaching 63
sources while the entry's own holds 16 needs the other 62 to hold under four
each on average, refilled every round: a link shared that widely ages asks
out, the named limit §8 now states.

### The age-out points

| row | beat | bound | one source, last of 16 | the room's full share, `s` 16 | first age-out |
|---|---|---|---|---|---|
| stream, bus `(2048 8)` | `k` 2, 4 ms, canonical | 4,000 ms | 18 beats, 72 ms | 258 beats, 1,032 ms | `s` 63: 1,010 beats, 4,040 ms |
| tether `(1024 8)` | `k` 6, 64 ms, canonical | 64,000 ms | 1,152 ms | 16,512 ms | `s` 63: 64,640 ms |
| radio `(256 3)` | none canonical | | | | |
| any row | `k` 8, 256 ms | 256,000 ms | 4,608 ms | 66,048 ms | `s` 63: 258,560 ms |

Under T1 the stream, tether and `k` 8 lines aged out at `s` 63 (4,040 ms),
`s` 4 (66 beats, 4,224 ms) and `s` 1 (4,608 ms). No radio link exists to set
(`SN9` decision 14; `w-near` unbuilt, `docs/arcs/shrednet-arc.md:186`), so the
radio row has no canonical beat and reads the `k` 8 line there. Named limit:
a radio loses frames, and each loss costs one bound, 256 s at `k` 8; the
radio's beat and loss are its link's design, with `w-near`.

### What it changes for `E397`

`SN19` decision 3 sets `W` = 2000 ms, half the ask bound, and a judge row
holds `2W` at or below it (`docs/arcs/parts/shrednet-SN19.md:227`); `E397`'s
SPEC reads that bound as `asker-bound` in row W1
(`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:77`,
`:309-310`). `asker-bound` stays 4000, now the floor, and every link's bound
is at least it, so a re-put still reaches a hop no sooner than 4000 ms after
its first put, less the upstream skew, and W1 reads 4000 and 4000 as written.
`W` and W1 hold. Two readings move, named for `SN19`'s and `E397`'s next
revisit and not edited here: decision 3's cites into §8 (`:600-605`,
`:603-608`) now land on the `16s + 2` model, and the slow-link regime it
cites sits at `:608-611`; and that regime, an ask aging out with its part
still queued, now arises only at 63 sources or more on the entry's link, so a
re-put dropped inside `W` with its original still queued is that rarer case.
The skew room, the bound less `W`, grows to 62,000 ms on a tether entry link
and stays 2000 ms on a local one, where decision 3 makes its argument.

### Prior art

FD-241 (`records/findings.md:6827`, `:6837`). NDN's lifetime is the
application's to set (NDNINTEREST:108), 4000 ms the default absent the field
(:109), timed afresh at each node (:104), and NFD clamps it at ten days
(NFDPITENTRY:40): the figure carries no link rate. BEP 3 says timeouts *"can
be done much more quickly when data is"* expected (BEP3:289) and fixes none;
Bitswap sets no expiry. None of the three ties a request's life to a link's
rate. Queries of `records/findings.md` for `6298`, `retransmission timeout`,
`RTO`, `RTT` and `round-trip` matched nothing on point: a retransmission
timer set from a measured round trip (TCP's, RFC 6298) is the published
practice nearest T3 and stays unpinned, owed `research` beside §8's ARQ
precedent.

### What moved

Each edit in place, lines 1 to 881 still numbering 881:
- the status, now `draft` for a re-audit;
- decision 10's bound, with a ⚑;
- the face's `Asked` comment: the link's beat, the bound;
- the gate's A7, a tether case beside the stream's;
- §8's bound value with a ⚑, and its named-limit paragraph (`:599-611`),
  rewritten with a ⚑ in its 13 lines.

§9's audit bullet on the bound (`:690-695`) and its probe (1) read as they
did; this section corrects them. §6's catalog row read *"a cursor older than
4000 ms"*, word for word with `docs/elements/catalog.md:822`, true then at the
canonical local beat alone; the re-spell went to both at once (residue 2).
`E391`'s SPEC carries the change: `span` in its entry, `hop-table-link` at
the put, the bound at `asker-expire`, A7's tether case and a span-1 case for the floor, mutants K25 and K26.

### Residue

1. A design-level `pipeline-audit` of this section and the rows it moved,
   with `E391`'s SPEC re-audit. The status stays `draft` until it passes.
2. §6's catalog row and `docs/elements/catalog.md:822`: *"older than 4000
   ms"* re-spelled together to *"older than its link's ask bound (1000 beats of
   the link, never under 4000 ms"*; landed, the two match word for word (§13).
3. `SN19` decision 3 and `E397`'s SPEC: `W` and W1 hold; the cites into §8
   and the slow-link clause above, for their next revisit.
4. A retransmission timer from a measured round trip (RFC 6298): owed
   `research`.
5. Nothing under `lib/` or `prog/` changed.

## 13. Design re-audit of §12, 2026-11-22

**PASS** after eight FIXes, all in this design. No author-tier FLAG. `E391`
is already minted, so nothing mints; the status moves to `audited`. Read at
`489f2c3b` against the pack bundle for `shrednet/SN17`. Text-level: builds
are on hold, so every check is a citation, a pin line or arithmetic. Lines 1
to 1036 still number 1036, each FIX an in-line edit, so `E391`'s SPEC
(`:883-1036`), `E397`'s (`:576`, `:599-611`) and SN-28's evidence hold.

- **The bound against `E347`.** `beat-span` is `shl 1` of `k` clamped 0 to
  10 (`E347` SPEC `:154`), the beat `2^k` ms fixed for the link's life (`SN9`
  `:307`), so `asker-bound / s0 · max(span, s0)` at `asker-bound` 4000 and
  `s0` 4 is `1000 · max(2^k, 4)` ms: 4,000, 64,000 and 256,000 ms at `k` 2, 6
  and 8, and 4000 ms, 2000 and 4000 beats, at `k` 1 and 0. `beat-canon-local`
  is `beat-fixed 2` (`:160`), so a free schedule's span is 4. Every figure of
  T1, T2, T3 and the age-out table recomputes: `16s + 2` first passes 1000 at
  `s` 63 (1,010), 2000 at 125 and 4000 at 250; T1 at `k` 6 first passes
  4000 ms at `s` 4 (66 · 64 = 4,224), T2 at 65 · 64 = 4,160 and 17 · 256 =
  4,352; 18, 258 and 1,010 beats give the table's ms at 4, 64 and 256 ms a
  beat; 62 other sources under four each is 240 / 62 = 3.87.
- **The link rows.** Stream and bus at `(2048 8)`, tether at `(1024 8)`
  (`E357` SPEC `:186`); `k` 2 and 6 canonical, no radio link (`SN9` `:317`).
  The model's "served within as many beats as there are such sources" is
  `SN9` decision 7 (`:310`). A link's room of 256 caps the sources holding
  parcels, so `s` reaches 63 only with most sources nearly empty, as §12
  says.
- **The frame-written base.** Rightly refused. It keeps the unit, so it fails
  the rows T1 fails, by one beat each; the write instant is the driver's,
  built before its beat (`SN9` decision 12, `:315`), and the asker takes
  `now` from its caller (`E391` SPEC `:85`), so the base would need a reading
  carried across that seam.
- **The face.** `hop-table-link` answers a link's arm with its plan (`E357`
  SPEC `:198`); `E391` reads it once at `asker-put`, records `span` and
  computes the bound at `asker-expire` (`:85`, `:242`, `:267`, `:301`), K25
  and K26 its mutants (`:638-639`). FIX: gate A7 had no case for the floor
  and the mutants no bound row; A7 now holds a link at `k` 0 at 4000 ms, and
  the mutants name the span and the floor dropped, as `E391`'s span-1 case
  and K25, K26 do.
- **§7 to §11's fixes.** Re-read in place and held: `SN41` `:254`,
  REACH-MODEL `:76-82`, `SN9` `:305`, `:408`, `SN18` `:327-328`,
  `:356-359`, `:373`, `:406` (citing `:366` here), `:448`, `E347` SPEC `:67`,
  `:162`, `E357` SPEC `:186`, `:188`, `:189`, `:190`, BITSWAP12:69-70,
  NDNINTEREST:104, :108, :109, NFDPITENTRY:40 and BEP3:289 inside FD-241's
  `:6837`, the size-0 exceptions, A9, A10. FIX, two rungs moved since: `E357`'s
  SPEC is audited again after SN-23 and SN-27 (its §12), and `E381` has a
  SPEC, `draft`. FIX, two index spellings: `SN18`'s re-audit binds the table
  at `r v k g` with `v` the mark part (`shrednet-SN18.md:308-309`, `:317-318`),
  so §2's router row and item 1 of what the call fixes read `(Mark v)` and
  `(MarkDigest v)`, where they read `k`, now the party part.
- **Catalog and ledger.** `docs/elements/catalog.md:822` and
  `docs/elements/ledger.md:644` match §6 word for word; the catalog re-spell
  §12 owed landed with SN-28's commit. FIX: §12's "What moved" read the row
  as still saying 4000 ms, and residue 2 as owed; both now record the landing.
- **Prior art.** §12's reading of FD-241 holds. RFC 6298's measured-RTT timer
  stays owed `research`, beside §8's ARQ precedent.
- **Tier.** §12 cites no `.planning/` file.

Residue: `E391`'s SPEC row at `:90` cites `E397`'s SPEC `:74`, `:298` for
W1, which sits at `:77`, `:309-310`, for its SPEC re-audit. §12's residue 3
for `SN19` is taken by that design's re-audit, which follows this one;
`E397`'s SPEC cites `:576`, `:599-611`, which hold. Nothing under `lib/` or
`prog/` changed.

## 14. Revisit SN-34, 2026-11-22: kinds 3 and 4 in this codec

⚑ Before this revisit decision 3 admitted kinds 1 and 2 and refused every
other byte, and the codec, its data and its gate were this row's alone.
`shrednet/SN21` (`docs/arcs/parts/shrednet-SN21.md`, audited, minted `E402`)
adds the fourth verb by its decision 12 (`:282`): kind 3 asks by a party
digest, offset and tail zero; kind 4 answers with the party digest, offset
zero, the signpost's 34 B wire mark at 33 to 66 and zeros; one refusal arm,
`reach-mark`, for a wire mark `dec-mark` refuses. Its Fork C keeps one
decoder per payload (C1, `:215-220`), Shard 4's rule
(`docs/banks/attack-position.md:347`). Its residue 6 (`:475-484`) leaves to
this revisit whether `E391` builds the kinds or `E402` edits them in after
`E391` lands.

### The fork

- **R1. `E402` edits `reach-verb.chiral` after `E391` lands**, as `SN21`
  decision 12 wrote it. *Costs:* `E391`'s gate row D1 reads 3 and 4 as
  `reach-kind` when it lands and turns red at `E402`'s commit, which
  rewrites it; another element's data and decoder change after their gate
  passed, beyond `E394`'s precedent, which appends defs and moves one
  literal (`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200`).
- **R2. `E391` builds kinds 3 and 4.** *Costs:* the codec reads `SN21`'s
  layout, so `party-digest-of` and `dec-mark` (`SN21` decisions 3 and 4,
  `:273-274`) land at `E391`'s build, `enc-mark` with them, appended to
  `E385`'s `mark.chiral` on `E394`'s precedent, moving `E385`'s exempt
  literal from 8 to 12; `E391` builds after `E394`; its gate gains the kinds'
  rows and the appends'. *Forbids:* an element rewriting another's data or
  gate row after it lands.

### The call

R2. Each element's gate holds as it lands, and no element edits another's
data after the fact. `E391` also builds the two encoders the kinds need,
`enc-ask-signpost` and `enc-give-signpost`, named from the arms' words under
the codec's `enc-` prefix, so `E402` writes nothing into `reach-verb.chiral`
and imports the codec whole. `enc-mark` lands beside `dec-mark` so one wire
form's two directions are judged by one gate. Nothing of `SN21`'s design
moves: the layouts, the names and the refusal are its decisions 3, 4, 12
and 20, cited; which build carries them is what moved.

Decision 1 holds. Kinds 3 and 4 ask for and answer a party's current
signpost by its party mark; neither announces what a holder holds, which is
what R5's `have` would be and what §5's four statements refuse.

### What it could break

- **The asker and the holder.** `asker-hear` counts every arm but
  `reach-give` in `refused` (`E391` SPEC `:284-285`), so kinds 3 and 4
  handed to it are counted and never taken; `holder-hear` takes a
  `HolderView` alone. The caller hands kinds 3 and 4 to `E402`'s roles once
  they are built.
- **Gate row D1.** Over an ask's bytes at offset 0, kind 3 reads
  `reach-ask-signpost` and kind 4 `reach-mark`, its bytes 33 to 66 zero
  holding no wire mark; the row moves at `E391`'s own landing.
- **The position.** Shard 4's rows above now read four arms and kind 4's
  read past 33 (CWE 1286, 502, 125, 843); `SN21`'s Shard 4 section
  (`docs/arcs/parts/shrednet-SN21.md:347-373`) answers the kinds class by
  class and is unchanged.
- **`E385`'s gate.** The appended text repeats none of `E385`'s or `E394`'s
  needles, and the exempt literal moves in the same commit, `E394`'s pairing.

No case breaks.

### Prior art

Bitswap took its new request kinds as a version of the one message: 1.2.0
*"extends the Bitswap 1.1.0 protocol"* with a `Have` ask and `Have` and
`DontHave` answers (BITSWAP12:167, :168-169, :65, FD-241 at
`records/findings.md:6827`), decoded by the one message schema, the reading
R2 takes. glTF goes the other way, extension chunks read beside the core and
a core reader required to ignore *"chunks with unknown types"* (GLTF2:3085,
FD-43 at `records/findings.md:709`, `:722`), the second reader Fork C
refused. Queries of `records/findings.md` for `TLV`, `type registry`,
`message type` and `unknown type` matched those two alone. NDN's TLV-TYPE
registry and protobuf's field evolution are unpinned and owed `research`.

### What moved

Each edit in place, lines 1 to 1099 still numbering 1099:
- the status, now `draft` for a re-audit;
- decisions 1, 3 (a ⚑) and 12;
- the face's `ReachVerb`;
- Shard 4's rows for CWE 1286, 502, 125 and 843;
- §6's build order, catalog row, ledger row and the gate's rows' pointer.

The catalog and ledger rows (`docs/elements/catalog.md:822`,
`docs/elements/ledger.md:644`) re-spelled with §6 word for word; the
catalog's *"no third verb"* reads *"no have verb"*. `E391`'s SPEC carries the
build in its §9: Step 2a's appends, the kinds' path in `reach-verb`, rows
C3, C4, D7, D8, E3 and M1 to M3, mutants K27 to K38.

### Residue

1. A design-level `pipeline-audit` of this section and the rows it moved,
   with `E391`'s SPEC re-audit of its §9. The status stays `draft` until it
   passes.
2. `SN21` (`E402`): decision 12's rationale, the sketch's appends and edits
   (`:315-318`), the elements note (`:398-403`), its catalog and ledger rows
   (`docs/elements/catalog.md:833`, `docs/elements/ledger.md:655`), gate rows
   V1 to V3 and probes P4 and P5 read the kinds and the mark appends as
   `E402`'s; a revisit of `SN21` against this one moves them. Landed as SN-37 (`docs/arcs/parts/shrednet-SN21.md` §9).
3. `E385`: the revisit `SN21` residue 6 owes names `E391` as the appender of
   `enc-mark`, `dec-mark` and `party-digest-of` and of the literal's move
   from 8 to 12, as SN-25 named `E394`'s. Landed as SN-38 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md` §8); `E391`'s Step 0 waits on it no longer.
4. NDN's TLV-TYPE registry and protobuf's field evolution: owed `research`.
5. Nothing under `lib/` or `prog/` changed.

## 15. Design re-audit of §14, 2026-11-22

**PASS** after seven FIXes, all in this design. No author-tier FLAG. `E391`
is already minted, so nothing mints; the status moves to `audited`. Read at
`ef1e8ffb` against the pack bundle for `shrednet/SN17`, beside `E391`'s SPEC
§9, `SN21` §9 and `E385`'s SPEC §8, each re-audited in the same pass.
Text-level: builds are on hold, so every check is a citation, a pin line or
arithmetic. Lines 1 to 1207 still number 1207, each FIX an in-line edit, so
SN-34's, SN-37's and SN-38's citations of `:1101-1207` hold.

- **The fork.** R1's cost holds: `E391`'s D1 (SPEC `:445`) reads kinds 3 and
  4 at its own landing, so an edit by `E402` would red it. R2 matches
  `SN21` decisions 3, 4, 12 and 20 (`shrednet-SN21.md:273-274`, `:282`,
  `:290`) field for field: kind 3 the party digest, offset and tail zero;
  kind 4 the wire mark at 33 to 66, 67 B inside the 256 B row; one refusal
  arm. Decision 1 holds: neither kind announces a holding.
- **The exempt count.** `E385` writes six atoms (its SPEC `:381-382`), `E394`
  adds one pattern atom in each of `mark-alg-word` and `mark-chunk-word`, 6
  to 8 (`E394` SPEC `:188-191`, `:195`), and `E391`'s Step 2a adds one in each
  of `enc-mark`'s two cases and two in `dec-mark`'s one construction, 8 to
  12, each move in its appender's commit. `mark-alg-word` answers a `Str`,
  so `enc-mark` cannot reuse it for a wire byte and its own two cases are
  needed. `E402` writes nothing into `mark.chiral` or `reach-verb.chiral`.
- **Face and names.** FIX: the face and decision 12 named no encoder for
  kinds 3 and 4, which §14 has `E391` build; both now name
  `enc-ask-signpost` and `enc-give-signpost`, free by `git grep -w` over
  `.chiral`, `.prog`, `.port`, `.sh` and `.manifest` (re-run at `ef1e8ffb`,
  with `enc-mark`, `dec-mark`, `party-digest-of`, `reach-mark`).
- **Mint packet.** FIX: §6's gate-row pointer read kinds 3 and 4's rows as
  §14's, which names no row; it now points at `E391` SPEC §9's C3, C4, D7,
  D8, E3 and M1 to M3. FIX: the size kept 860 lines with the codec at 110;
  it now reads the codec at 155 with the kinds and their encoders and the
  `mark.chiral` append at 45 (`E391` SPEC `:228`, `:805`), about 950 lines,
  two files edited. `docs/elements/catalog.md:822` and
  `docs/elements/ledger.md:644` match §6 word for word. The ledger row names
  no encoder of kinds 3 and 4; it lists defs loosely beside `E402`'s, which
  names "their encoders", and is left for the session.
- **Position.** Shard 4's rows for CWE 1286, 502, 125 and 843 read four arms
  and kind 4's read past 33 only once `n` is at least 67, as `E391`'s
  `reach-verb` tests it; `SN21`'s Shard 4 (`shrednet-SN21.md:347-373`)
  answers `dec-mark` and the kinds class by class.
- **Prior art.** FIX: the quote *"extends the Bitswap 1.1.0 protocol"* sits
  at BITSWAP12:167, the asks at :168-169, the `Have` and `DontHave` line at
  :65; it cited :65 and :168-171. GLTF2:3085 and FD-43 (`records/findings.md:709`,
  `:722`) read as quoted. NDN's TLV-TYPE registry and protobuf's field
  evolution stay owed `research`.
- **Residue.** FIX, two landings: residue 2 is SN-37 (`SN21` §9) and residue 3
  SN-38 (`E385` SPEC §8), on which `E391`'s Step 0 no longer waits.
- **Earlier fixes.** §13's figures, A7's `k` 0 case, the two index spellings
  and §6's rows re-read and held.
- **Tier.** §14 cites no `.planning/` file but the pins by tag.

Nothing under `lib/` or `prog/` changed. Next: none for this design; `E391`'s
build waits on its Step 0.

## 16. Revisit SN-60, 2026-11-22: unrequested data and a liar's record, against FD-249

The trigger is FD-249 (`records/findings.md:6945`), the research §10's residue
2 owed: how libtorrent, Bitswap and NFD treat data no request asked of a peer,
and what they keep against a peer whose data fails. Every pin line it cites
for items 5(a) to 5(f) reads as quoted. **AMEND**: the shape holds, and two
details moved.

### What holds

- **Decision 4's link rule** (item 5(a)). Stricter than libtorrent's default,
  which writes an unrequested block from any peer into its piece
  (LTPEERCONN:2749, :3001), and than Bitswap's and NFD's, which take a unit
  from any peer because it verifies alone (BOXOBSCLIENT:547, :576;
  NFDFWD:314-315). It equals
  libtorrent's parole mode, on by default, which holds a peer that shared a
  failed piece to whole pieces of its own (LTSETTINGSH:455-456, LTSETTINGS:165).
  A part here verifies only with its whole mark until `SN32`, so the rule
  matches the practice for that case.
- **Drop and count** (item 5(b)). Agrees with boxo (BOXOBSCLIENT:593, :550),
  go-bitswap since 2018 (GOBS24:39) and NFD (NFDFWD:396, NFDUNSOL:148). None
  of the three bans a peer for unrequested data, and nor does this row.
- **The ask by offset** (item 5(d)) agrees with BEP 3's request by position
  (BEP3:321) and libtorrent's block grid (LTPEERCONN:1281), where an off-grid
  piece disconnects (LTPEERCONN:2715) as a malformed part drops here.
- **The ask bound** (item 5(e)). 16 asks per connection is below every pinned
  cap, libtorrent's 2000 at the holder and 500 at the asker (LTSETTINGS:258-259)
  and boxo's 1024 after CVE-2023-25568 (GHSABOXOBS:7); the holder keeping no
  give in progress is the property whose absence the CVE describes.
- **A gap above the cursor** (item 5(c)) is requested data, outside the
  question; its precedent stays §8's owed ARQ research.

### What moved

- **§10's prior art** (item 5(a)). It read BitTorrent's connection-bound
  wording as the narrow rule's precedent. BEP 3's text says so (BEP3:339), but
  libtorrent takes an on-grid block this connection never requested
  (LTPEERCONN:2733, :2749, :2762) and writes it to disk unless the block is had
  (LTPEERCONN:2940-2941, :3001), finding fault only after the piece fails. The
  paragraph now names parole mode as the precedent, with a ⚑.
- **Decision 14** (item 5(f)). It kept nothing against a holder whose give
  failed `mark-check`, so a router returning to that way meets the liar again.
  libtorrent bans the one peer that sent a whole failed piece at the first
  failure (LTTORRENT:4771-4774, :4850-4851), and a peer of a shared piece by
  trust points, two lost per failure and banned at -7 (LTTORRENT:4839-4850),
  or by a smart-ban block CRC that differs between two sends
  (LTSMARTBAN:225-248). Decision 4 fetches a whole mark over one link, so on a
  stream or tether a failure names one holder, libtorrent's sole-sender case;
  on a bus every member shares the link and the asker cannot tell which lied,
  the shared-piece case.

### Where the record lives

Three places could hold it. The asker could refuse a put on a link it holds a
strike against; that keeps state past an entry's life in a module whose state
is bounded by its entries (decision 10), and judges a route after the router
chose it. The program could skip the way itself; that puts the rule in every
caller. The router's table could record the way and answer `none` for it in
its fold; ways are chosen there, first served wins and the caller takes the
ways after it (`docs/arcs/parts/shrednet-SN18.md:202-203`, `:328-329`), so a
recorded way is never offered. The record is the router's.

`E391`'s view changes no face. `AskerView` answers the asker's own mark with the
verdict (`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:241`),
and one entry per digest (`:264-266`) holds that mark to the
route it was put by in the entry itself, the one `HopTableRouted` answered (⚑ *said until 2026-11-22: the way it routed by; SN-62, §18*) (⚑ *said until 2026-11-22 that `E391` changes no face and the program maps the mark to its route; the entry keeps the route since SN51, §19*). A6 and W3 answered the verdict alone, so nothing held the
view's mark to the put mark; `E391`'s SPEC §11 makes A6 read it, with a
mutant building the view over `(mark-of bytes)`.

What `SN18` (`E381`) must carry, through a revisit of `SN18` against SN-60:

1. A record in `HopTable` of ways whose give failed `mark-check`, written by
   one face, `hop-table-fail`, the asker calls with the entry's mark and the route `HopTableRouted` answered for it, the route the entry was put by, on an
   `mc-mismatch`, and read by `hop-table-route`, `hop-table-route-gated` and
   `hop-table-route-party` (link-wide records alone, as it asks for no value), a recorded way answering `none` so the fold goes on. ⚑ *Said until 2026-11-22 that the face takes the mark and the way that served it; the routed data hands back the route and never the serving way (`docs/arcs/parts/shrednet-SN18.md:313-314`), SN-62, §18* ⚑ *Said until 2026-11-22 that the program calls it; SN51, §19*
2. Its key by the route's kind, at the route's first link id. A one-step stream or tether route, for every
   mark: one holder sent every part, libtorrent's sole-sender ban. A bus route, always one step, and a route of more than one hop,
   for the asked mark alone: one member's lie, or one relay's, then denies that value on
   that link and never every value. ⚑ *Said until 2026-11-22: by the link's arm, a stream or tether for every mark whatever the route's length, a bus for its mark; `SN18` §19 item 2 keys a route of several hops by mark, since a far holder must not deny the neighbour every value (SN-62, §18)*
3. Its end. Link ids are never reused (`docs/arcs/parts/shrednet-SN18.md:378`),
   so a link's record ends with its link, and it follows no relink: a relink takes a fresh id
   and the route through it serves again, unrecorded (`docs/arcs/parts/shrednet-SN18.md` §19 item 3). Decision 4's stance (`:371`) holds: a
   recorded joined route answers `none` and is never replaced, a denial and
   never a capture. ⚑ *Said until 2026-11-22 that whether a record follows a party across a relink is `SN18`'s to weigh (SN-62, §18)*
4. A bounded room, records naming a closed link dropped first, since a
   stranger on a bus can fail one fetch per mark (CWE 770).
5. The canonical value most hardened: one failure records
   (`records/author-calls.md:605`, `:612`). A threshold, as libtorrent's trust
   points, or a lapse is a profile's value off the canonical.
6. The `insecure` limit: until `SN30` seals frames, a forger on a stream can
   place a wrong part and so a record against an honest neighbour, a denial the
   forger already holds by dropping.

### Edits

Each in place, lines 1 to 1262 still numbering 1262: the status, `draft` for
a re-audit; decision 4's rationale (FD-249 items 5(a), 5(b)); decision 14's
disposition and rationale, with a ⚑; Shard 4's CWE 345 row; §10's prior-art
paragraph, with a ⚑; §10's residue 2 and §11's residue recording the landing.
§6 names no liar, so `docs/elements/catalog.md:822` and
`docs/elements/ledger.md:644` stand. [[banks/attack-position]] gains a
section at its end. `E391`'s SPEC carries the change in its §11.

### Residue

1. A design-level `pipeline-audit` of this section and the rows it moved,
   with `E391`'s SPEC re-audit. The status stays `draft` until it passes.
2. A `revisit` of `shrednet/SN18` against SN-60, carrying items 1 to 6 above,
   then `E381`'s SPEC.
3. FD-249's unpinned sources, Gasti et al.'s NDN content poisoning and Dhungel
   et al.'s fake-block measurement on BitTorrent: owed `research`.
4. Nothing under `lib/` or `prog/` changed.

## 17. Design re-audit of §16, 2026-11-22

**PASS** after two FIXes, both in §16. No author-tier FLAG. `E391` is already
minted, so nothing mints; the status moves to `audited`. Text-level, read
against FD-249, the pins by tag, `SN18` and `E391`'s SPEC, beside that SPEC's
re-audit of its §11. Lines 1 to 1262 still number 1262.

- **Citation truth.** Every pin line §16, decision 4's and 14's rationale and
  §10's paragraph cite reads as quoted, LTTORRENT:4771-4774 among them, the
  sole-sender test FD-249 did not quote (*"did we receive this piece from a
  single peer?"*). `SN18` `:202-204` (F1, re-routing *"calling again with
  `rest`"*), `:328-329`, `:371`, `:378`; `E391` SPEC `:241`, `:264-266`;
  `records/author-calls.md:605`, `:612` read as used. FIX: Bitswap's and NFD's
  acceptance from any peer cited Bitswap alone; NFDFWD:314-315 added.
- **Phantom feature.** `SN18` holds no record of a failed way: its fold is
  stateless across calls (`:202-204`), and its one liar row (`:963`) is link
  reuse. The record is new work, owed by its revisit.
- **Shapes.** Three placements, each with its cost; the router's taken by
  where ways are chosen.
- **Decision discipline.** Decision 14's DEFERRED names `shrednet/SN18`, a
  minted row (`E381`). No NEEDS-AUTHOR opens: the canonical value is `:605`'s
  and `:612`'s most hardened, a threshold a profile's.
- **Mint packet.** §6 unchanged; `docs/elements/catalog.md:822` names no liar.
- **Position.** The bank's appended section answers FD-249's four classes, the
  last a limit until `SN18`; Shard 4's CWE 345 row carries the same limit.
- **E391 against this design.** FIX: §16 said A6 and W3 already answer the
  mismatch; they read the verdict alone, and the SPEC's §11 adds the view's
  mark to A6 with K39.
- **Tier.** §16 cites no `.planning/` file but the pins by tag.

Nothing under `lib/` or `prog/` changed. Next: a `revisit` of `shrednet/SN18`
against SN-60.

## 18. Revisit SN-64, 2026-11-22: the route the record takes (`SN18`'s SN-62)

**AMEND.** Trigger: SN-62 (`records/shrednet.md:566`), `SN18` §19
(`docs/arcs/parts/shrednet-SN18.md:1553-1795`) and its re-audit §20
(`:1797-1849`). `SN18` carried §16's list with one datum changed and two items
refined. `hop-table-fail` takes the mark and the route `HopTableRouted`
answered: the routed data hands back the route and never the serving way
(`:313-314`). The record's key is the route's first link, for every mark on a
one-step stream or tether route and for the asked mark on a bus route or a
route of more than one hop. It ends with its link and follows no relink.
Decision 14 and §16 said the program hands the router *"the way"*. The shape
holds: the router keeps the record, the program calls it on `mc-mismatch`, the
asker keeps nothing past an entry's life. The words moved.

### What moved

- Decision 14 (`:246`): the program hands that mark and the route it put by
  to `hop-table-fail`, with a ⚑.
- §16's view paragraph (`:1328-1329`): the view's mark maps to the route put
  by, with a ⚑.
- §16's list, items 1 to 3 (`:1335-1347`): the face named and its datum the
  route; the key by the route's kind; the end, following no relink; each with
  a ⚑. Items 4 to 6 read as `SN18` §19 carried them.

### What the program needs, read against `E391`'s view

`hop-table-fail` takes a `(Mark v)`, a `(Route (Hop r))` and the table
(`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:1172-1173`).

- **The mark.** `AskerView` carries the entry's own mark
  (`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:241`,
  `:295`), held to the put mark by A6. At the program's table `v` is the
  mark's form, the one its router's request and `asker-put` both take, so the
  view's mark passes unchanged.
- **The route.** The view does not carry it, and need not. The program had it
  as `HopTableRouted`'s `answer` and handed it to `asker-put` (E391 SPEC
  `:260-273`). `Route` and `Hop` hold no linear field
  (`lib/prelude/route.chiral:21-22`; E381 SPEC `:165`), so the program keeps
  its copy keyed by the mark's digest, and one entry per digest (E391 SPEC
  `:264-266`) makes that key name one route at a time. Carrying the route in
  the entry and the view was weighed and not taken: the entry keeps the
  route's link alone, which decision 4's link rule needs, and a route in the
  view hands back what its caller already holds. ⚑ *Said until 2026-11-22 that the program keeps the route and the entry its link alone; SN51 gives the entry a second reader of the route, the asker's own call, so the entry keeps it beside the link; the view's half holds, §19*
- **The link.** Decision 4 accepts a part only from the entry's link, the
  route's first link, and that link is the record's key, so the record falls
  on the link the failed give came over.
- **The kinds that reach it through `E391`.** Decision 7's B1 refuses a route
  with onward steps and a `hop-held` first hop, so a give the asker judges came
  over a one-step `hop-peer` or `hop-tether` route, recorded for every mark,
  or a `hop-bus` route, recorded for its mark. A route of several hops reaches
  `hop-table-fail` once `SN49` gives over more than one node.
- **An expiry records nothing.** A mark `asker-expire` ends failed no
  `mark-check`; the caller tries its next way (decision 10).

### Gate rows and mutants

A6 holds the view's mark to the put mark, the program's key to its route, and
reads right. K39's needle and red set hold; its *breaks* cell said the
router's record *"misses the way"* and now says the caller's map finds no
route, so nothing records. P12 reads right. No row is added: the map and the
call are the caller's, and `E381`'s G21 to G25 gate the record. `E391`'s SPEC
carries the change in its §13, re-audited in its §14. ⚑ *Said until 2026-11-22 that no row is added and the call is the caller's; SN51 adds R1 to R3 and four mutants, and K39 no longer reaches the record, §19*

### Edits

In place, lines 1 to 1408 still numbering 1408: `:246`, `:1328-1329`,
`:1336`, `:1338`, `:1339-1342`, `:1344-1345`, `:1347`, each with a ⚑. The
status stays `audited`: no disposition, shape, question or packet row moved,
and the words follow `SN18` §19, which its §20 passed.
`docs/elements/catalog.md:822` names no record and stands.

### Prior art

The fork is the datum the record takes. libtorrent's sole-sender ban marks the
peer that sent the failed piece (LTTORRENT:4771-4774, :4863-4864, FD-249's pin,
`records/findings.md:6945`), the party at the far end of the link it came
over, which is this record's key. No outside source speaks to the seam between
a fetching caller and its router; no query was run.

### Residue

1. The caller's map from a view's mark to the route it put by, and its call of
   `hop-table-fail` on `mc-mismatch`, are named by no row; owed homing, with a
   composition row over `E391`'s view and `E381`'s face. ⚑ *Homed 2026-11-22 as `shrednet/SN51`, whose Shape B removes the map and folds the call into `E391`'s asker, §19*
2. Nothing under `lib/` or `prog/` changed.

## 19. Revisit SN-68, 2026-11-22: the asker reports its own lie (`SN51`)

**AMEND.** Trigger: `docs/arcs/parts/shrednet-SN51.md`, designed as SN-66
(`records/shrednet.md:602`) and audited PASS as SN-67 (`:611`), its §7. It
chose Shape B for the seat of the report: the asker entry keeps the route it
was put by, and on `mc-mismatch` alone `asker-hear` calls `E381`'s
`hop-table-fail` with the entry's mark and that route through the table it
already takes, counting the `none` and `full` outcomes in one new counter,
`unrecorded`. Decision 14 and §16 put the call in "the program" (`:246`,
`:1336`), and §18 weighed the route in the entry and did not take it
(`:1450-1452`). The record stays the router's, and the asker still keeps nothing
past an entry's life. Who calls moved, and so did where the route lives. The
fold lands in `E391`, already minted.

### What the trigger reaches

| claim | where | now |
|---|---|---|
| the program, holding the route it put by, calls `hop-table-fail` | decision 14 (`:246`) | the asker calls it at the join, from the entry's mark and route, on `mc-mismatch` alone; ⚑ |
| the face: `Asked`'s entry holds the mark and the link; `asker-hear` answers a view | `:272`, `:277` | the entry holds the route beside the link; `asker-hear` takes the table and makes the call |
| `E391` changes no face; the program maps the view's mark to its route | §16 (`:1326-1329`) | the view changes no face; the entry holds mark and route together; ⚑ |
| the program calls `hop-table-fail` | §16 list item 1 (`:1336`) | the asker calls it; ⚑ at `:1338` |
| the route in the entry weighed and not taken | §18 (`:1444-1452`) | taken for the entry, since the asker's call reads the route as well as decision 4's link test; the view half holds, since the view still hands back nothing its caller holds; ⚑ |
| no row added, the call the caller's | §18 (`:1466-1471`) | `E391` gains R1 to R3 and four mutants; ⚑ |
| the caller's map and call homed by no row | §18 residue 1 (`:1491-1493`) | homed by `SN51`, folded here; ⚑ |

Each of these claims was checked against SN51 and against the SPECs as they
stand. Nothing else moves.

- **Decision 14's "the asker keeps nothing past an entry's life"** holds. The
  route is a field of the entry and leaves with it at the join or the expiry.
  The record lives in `E381`'s table (§16, `:1317-1324`).
- **§16's placement argument** holds and gets stronger. The program skipping
  a way itself *"puts the rule in every caller"* (`:1320-1321`). A report
  that each caller had to remember was that rule's other half, and Shape B
  removes it.
- **Decision 4's link rule** is unchanged. The route's first link is the
  entry's `link`, set at the put (E391 SPEC `:272`), so the record falls on
  the only link the parts were accepted from (`:287`).
- **Decision 7's B1** still restricts what reaches the call. It refuses
  `hop-held` routes and routes with onward steps (E391 SPEC `:262-263`), so
  the stored route is a one-step `hop-peer`, `hop-tether` or `hop-bus` route.
  `hop-table-fail` records link-wide for the first two and per mark for the
  bus (E381 SPEC `:1184-1186`). A route of several hops reaches it once
  `SN49` lifts `asker-put-long`, and the entry already holds the whole route
  then (SN51 question 8).
- **Which verdicts report.** Only `mc-mismatch`. The join writes exactly
  `size` bytes, so `mc-over` cannot arise. `mc-short` comes only from the
  asker's own size guard, which is unreachable after `asker-put`'s ceiling
  (E391 SPEC `:296-298`). An expiry failed no check (decision 10, `:1461-1462`).
- **`v` at `asker-hear`** is fixed at `mark-crypto-form`. That is already the
  form of every caller's router request and of `asker-put` (`:1439-1443`), so
  the entry's `(Mark mark-crypto-form)` passes as `hop-table-fail`'s
  `(Mark v)`. The asker's other defs stay generic in `v`.
- **`r`.** The entry's route is `(Route (Hop r))` at the table's `r`.
  `asker-put` already takes it at that `r` (E391 SPEC `:260`), so `Asked`
  takes `r` as a parameter, in the same form as `E402`'s `SignpostAsked`
  (E402 SPEC `:285-289`). `Route` and `Hop` hold no linear field
  (`lib/prelude/route.chiral:21-22`, E381 SPEC `:165`), so the entry keeps
  the route as an unrestricted field.
- **`none` and `full`.** `hop-table-fail-none` means a first link closed or
  relinked since the put, or one of another arm (E381 SPEC `:1174-1179`), and
  a record on such a link would serve nothing. `hop-table-fail-full` means
  the room is spent (`:1189-1194`) and costs one retry. Both add to
  `unrecorded` and leave the view unchanged.
- **The position.** SN51's eight classes at the call site
  (`shrednet-SN51.md:202-211`) answer it. Each holds by construction, by a
  gate row, or by the `SN30` limit carried from the bank's `:641`. This
  design's Shard 11 rows are not re-derived here.

### What `E391` must carry

Its SPEC carries this through its own revisit, filed as the same record row
(SN-68): the route field, `r` on `AskedEntry` and `Asked`, `unrecorded`, the
mismatch arm in `asker-hear` at `v` = `mark-crypto-form`, gate rows R1 to R3,
and SN51's mutants U1 to U4, numbered K40 to K43 there. §11's and §13's
sentences about the program, and K39's *breaks* cell, each get a ⚑.

### Prior art

The fork is who makes the report, the component that judges the hash or the
application above it. In libtorrent, `torrent::on_piece_verified` hears the
hash verdict (LTTORRENT:4195-4197) and calls `piece_failed` itself on a
failure (:4287-4290). `piece_failed` penalizes the peers that sent the piece
(:4755-4774), and the application hears of it afterward through
`hash_failed_alert` (:4913-4914). These are FD-249's pin
(`records/findings.md:6945`), read at those lines by SN51 and re-read here.
Shape B follows that seam. No query was run for Bitswap's or NFD's seam, and
no claim here leans on either.

### Edits

All in place, and lines 1 to 1494 still number 1494: `:246` (the disposition
and a ⚑), `:272` and `:277` (the face), `:1326` and `:1328-1329` (a ⚑),
`:1336` and `:1338` (a ⚑), `:1452` (a ⚑), `:1471` (a ⚑), and `:1493` (a ⚑).
No disposition changes kind and no shape is chosen anew. Decision 14 stays a
named limit until `SN32`, and its record stays DEFERRED to `SN18`. §6 is
unchanged: `docs/elements/catalog.md:822` and `docs/elements/ledger.md:644`
name no report and stand. The status stays `audited`, pending §20.

### Residue

1. `E381`'s SPEC residue 3 (`:1286-1290`) and `SN18` §19 residue 1
   (`:1771-1775`) name *"the asker's caller"*, which is now the asker. That
   is words only, owed at each one's next revisit (SN51 owed item 4).
2. The bank's Shard 11 gains SN51's position rows once its fold lands (SN51
   residue 2). That is owed to [[banks/attack-position]].
3. Nothing under `lib/` or `prog/` changed.

## 20. Design re-audit of §19, 2026-11-22

**PASS**, no FIX, no author-tier FLAG. `E391` is already minted, so nothing
mints and `pack.py --mint` is not run. The status stays `audited`. The audit
read §19 and the lines it moved, text-level, beside `SN51` §5 to §7,
`E391`'s SPEC §15 and its re-audit §16, and `E381`'s SPEC §15. Lines 1 to
1494 still number 1494.

- **Citation truth.** These read as §19 uses them: `records/shrednet.md:602`
  and `:611`; this file's `:246`, `:272`, `:277`, `:1317-1324`,
  `:1320-1321`, `:1326-1329`, `:1336`, `:1338`, `:1439-1443`, `:1444-1452`,
  `:1461-1462`, `:1466-1471` and `:1491-1493`; E391 SPEC `:260`, `:262-263`,
  `:272`, `:287` and `:296-298`; E381 SPEC `:165`, `:1174-1179`,
  `:1184-1186`, `:1189-1194` and `:1286-1290`; E402 SPEC `:285-289`;
  `lib/prelude/route.chiral:21-22`; `shrednet-SN51.md:202-211`; `SN18`
  `:1771-1775`; LTTORRENT:4195-4197, :4287-4290 and :4913-4914 under FD-249
  (`records/findings.md:6945`); catalog `:822` and ledger `:644`.
- **Phantom feature.** `lib/protocol/` holds no `shrednet/` directory. Of the
  files that name `hop-table-fail`, only `E381`'s G21 to G25 and `E403`'s
  T11 call it, and they call it by hand. No def calls it on a verdict before
  §19, so the asker's call is new work, which `E391`'s SPEC §15 carries.
- **Shape honesty.** No shape moves in this design. The seat was weighed in
  `SN51` §4 across four shapes, and its audit passed it. §19 carries the
  result and re-derives none of it.
- **Decision discipline.** Decision 14 stays a named limit until `SN32`, and
  its record stays DEFERRED to `shrednet/SN18`, minted as `E381`. §18's
  weighing of the route in the entry was a session's and quotes no author,
  so turning it moves no ruling. No NEEDS-AUTHOR opens.
- **Mint packet.** §6 is unchanged. `docs/elements/catalog.md:822` and
  `docs/elements/ledger.md:644` name no report, and both stand.
- **Position.** `SN51`'s eight classes at the call site cover the report.
  Each is answered by construction, by `E391`'s rows R1 to R3 and K40 to
  K43, or by the `SN30` limit at the bank's `:641`. The Shard 11 rows in
  this design hold as written.
- **Tier.** §19 cites pins by tag only, and no `.planning/` path.

Nothing under `lib/` or `prog/` changed. Next: `E391`'s implementation, once
its Step 0 base has landed.

## 21. ⚑ Revisit SN-82, 2026-11-23: on a bus, one view's parts per entry, and a spare for a lying or silent lane (`records/author-calls.md:833`)

**AMEND.** Trigger: the ruling at `records/author-calls.md:833`, *"Do
everything we can to kill the lie and let system run normal but take no
shortcuts to not leave holes"*, read as (b) carried in full, as SN-80 carries
it (`records/shrednet.md`; `docs/arcs/parts/shrednet-SN18.md` §23 and §24,
`:1982-2239`; `E381`'s SPEC §19 and §20) and SN-81 carries it into `E357`
(its SPEC §19 and §20), with FD-258 (`records/findings.md:7076`). A bus record
is keyed by the bus link and the answering view and is read at the asker's
hear. `SN18` §23's owed item 2 (`:2118-2127`) names what this row owes: the
judged view handed to `hop-table-fail`, 0 off a bus; one view's parts per
entry, since attribution needs a sole sender; a recorded view's parts passed
by through `hop-table-view-failed`, counted; and a weighing of the stall that
a view fixed at the entry's first part allows. SN-81 supplies what the
weighing leans on. A view's id is issued once in the table's life, so
`Heard`'s `peer` names one member alone (E357 SPEC `:187`, `:189`, `:2033-2034`),
and `hop-table-view-live` reads whether a view still lives (`:2010-2018`).
The shape, R5, G1, H1, L2, B1, decisions 1 to 3, 5 to 9, 11 to 13, 15 and 16,
and every stream and tether reading stand.

**Read against `E391`'s SPEC as SN-68 left it.** Each item SN-80 names is
absent there, and the stall is real.

1. `asker-hear` takes the heard link and no view (E391 SPEC `:283`) and calls
   `hop-table-fail` over the mark, the route and the table (`:298`). `E381`'s
   face now takes the view after the route and refuses a bus route at a view
   not live (E381 SPEC `:1505-1509`).
2. An entry accepts a part at its cursor from any member of its bus link
   (`:285-292`, decision 4 at `:236`), so its parts may be two members' and an
   `mc-mismatch` names no sender.
3. Nothing reads a recorded view.
4. R2 (`:1238`) reads `[w-bus B]` `none` for `R`'s mark after the lie.
   `hop-route-failed` now answers `false` for a views entry and the bus serves
   (E381 SPEC `:1502-1504`). K42 (`:1245`) still reds R2, for a reason
   `E391`'s SPEC §17 re-reads.
5. With the view fixed at the entry's first part and every other view's part
   dropped, a member that sends one part and stops holds the entry to its
   bound. The entry then ends (decision 10) with nothing recorded, since
   silence writes nothing (`SN18` §23 item 4), and the caller's retry meets
   the same race. The hole is open in every shape that keeps one view and
   ends at the bound.

### The fork: how many views' parts an entry keeps

Asks on a bus are not addressed. Every member hears each ask and each give
(B1, `:190-192`), and every member holding the value answers.

- **S1. Every view's parts kept apart, a lane each, each judged as it
  completes.** A lane holds up to `mark-size` of rooms, 2 MiB and one room, so
  an entry holds that much per answering view. No room bounds a bus's views
  (E357 SPEC `:2009`, its residue 3 at `:2170-2178`). At the 1024 descriptors
  that residue reads, that is 2 GiB per entry and 32 GiB for one connection's
  16 entries. Refused: the joiners would choose the asker's memory.
- **S2. A fixed number of lanes, two, sharing the entry's one ask stream.**
  Twice the mark per entry. Everything turns on when an ask leaves the window.
  (a) When any lane lands it: a member answering at once moves the window past
  an honest member's source depth of 16 (decision 10). That member's holder
  drops parts (`connection-full`, decision 11), and its lane holds gaps that no
  re-put fills, since another lane landed those asks. When the fast lane stops
  one part short, the entry ends at its bound with nothing recorded, which is
  item 5 again by another road. (b) When every lane lands it: no honest source
  overflows, but an all-honest bus is paced by its slower lane, at worst the
  bound's floor of 16 parts per bound (§12), where today the first arrival
  lands. Refused: (a) reopens the hole and (b) slows honest buses.
- **S3. One lane, and spares.** The entry joins one view's parts, its lane.
  Every other view whose part at offset 0 arrives becomes a spare, kept as its
  view id alone. A lane that lies is recorded, and a spare re-reads from offset
  0 in the same entry. A lane silent for the bound is shed for the entry and
  suspected, and a spare takes its place. The memory is today's plus a view id
  per spare, and the window follows one member, as on a stream. Taken.

S3 costs a lie one re-read by the next spare, where S1 and S2 (b) cost none.
It costs silence one bound per view that took the lane ahead of an honest one,
where S2 (b) costs at most one bound and nothing for a value of 16 parts or
fewer. It keeps a stream's memory and a stream's pace.

### The call: S3

(a) **The lane.** `AskedEntry` gains `view`. It is 0 off a bus, set at the
put, since `Heard` carries `peer` 0 on a stream or tether (E357 SPEC `:189`).
On a bus it is -1 until a lane opens, below every view id, since view ids
start at 65535 (`:191`). Decision 4's rules hold for the lane's view: the
cursor, the count, the zero tail, the link, the window and the re-put.

(b) **Opening.** On a bus with no lane, a part at offset 0 opens the lane on
its view and lands, if the view is not recorded, not shed in this entry and
not a suspect. The first such part wins, which is the race decision 4's
cursor already runs.

(c) **Spares.** A part from any view but the lane's is dropped and counted.
At offset 0 it enrolls its view at the tail of the entry's spares, once, and
none of its bytes are kept. A suspect's part at offset 0 enrolls it whether or
not a lane is held.

(d) **Passed by.** After the digest, row and link tests, a part is dropped
and counted before any other test if its view is one `hop-table-view-failed`
answers recorded on the entry's link (`SN18` §23 item 2) or one shed in this
entry. Off a bus the view is 0 and the test is skipped.

(e) **Judged.** At the cursor's end the join and `mark-check` run as today.
On `mc-mismatch`, `hop-table-fail` runs over the entry's mark, its route and
the lane's view, its outcomes counted as §19 counts them. Then the first
promotable spare takes the lane: one that `hop-table-view-live` answers live
on the entry's link and `hop-table-view-failed` answers unrecorded. The lane
restarts at cursor 0, with no parts, no asks out, `next` 0 and `landed` now,
so the asks from offset 0 go out again. The spares before it are dropped, and
no view is answered. With no promotable spare the entry ends and its view is
answered, as today. On `mc-held` the view is answered and the lane's view
leaves the suspects.

(f) **Silence.** At `asker-expire`, an entry with no part landed within its
bound that holds a promotable spare sheds the lane's view, if one is set. The
view is shed for the entry and added to the suspects, and the shedding is
counted. The spare is then promoted as in (e). With no promotable spare the
entry ends, as decision 10 states. The re-put holds.

(g) **Suspects.** `Asked` keeps the (bus link, view) pairs shed for silence
past an entry's life. A suspect never opens a lane (b). It enrolls as a spare
(c), so it holds no later entry while another view answers, and it still
serves when it alone answers, promoted at the bound. It leaves the list when a
lane on its view passes, and `asker-expire` prunes it when
`hop-table-view-live` answers its view closed. This is PeerReview's suspicion
of a node that has not answered, withdrawn once it does (PEERREVIEW07:46,
:117; FD-258), and it is not a record. It is written only on silence while a
spare stood ready, it orders lanes and never refuses one, and no router reads
it (`SN18` §23 item 4).

(h) **Off a bus** every part carries view 0. No spare enrolls, no suspect is
written, and every rule reads as decisions 4 and 10 state.

### What it bounds, and what stays a limit

- **The stall** SN-80 named costs one bound per view that took the lane ahead
  of an honest one, and never again while that view lives. The entry goes on
  to the spare, so no caller retry meets the race. A fresh view costs one more
  bound, at the join pace `E357` fixes, one view per 4,096 ms after the first
  eleven (E357 SPEC `:1972-1977`). That is the rejoin limit of `SN18` §23 item
  6 (ii), which `SN33`'s key lifts.
- **A lie** costs one re-read from offset 0 by the next spare in the same
  entry, the retry `SN18` §23 item 6 (ii) accepts. Its view's later parts are
  passed by.
- **The floor.** A member that answers each ask just inside the bound paces
  its lane at 16 parts per bound, the slowest pace §12 admits for an honest
  holder (`:883-1036`). It is not shed, and it is judged only when its parts
  complete. A named limit until `SN32`, whose per-part check lets the first
  verified part at each offset land from any view.
- **Spares ahead of an honest one.** Views whose part at offset 0 arrives
  first are promoted first. Each that stalls costs a bound, and each that lies
  costs a re-read. Their number is the views whose part at offset 0 arrived
  before the honest one's, since a later view enrolls at the tail, and it is
  bounded only by the bus's view room, which is `E357`'s residue 3
  (`:2170-2178`), a fork for `records/author-calls.md`.
- **A spare's member** hears the lane's asks too and may drop answers when its
  source is full. That costs nothing, since a promoted spare re-reads from
  offset 0 at its own pace.

### Memory, under the 2 MiB mark

| shape | parts kept per entry | per entry at 1024 views | per connection, 16 entries, counted as `E391`'s P2 counts |
|---|---|---|---|
| S1 | one lane per answering view, each up to `mark-size` and one room | 2 GiB | 32 GiB |
| S2 | two lanes | 4 MiB, and a join | about 96 MiB |
| S3, taken | one lane, as today, and 8 B per spare | 2 MiB and 8 KiB, and a join | about 64 MiB, unchanged, and 128 KiB of spares |

P2 (E391 SPEC `:162`) counts each entry at its join, the parts beside one
`Bbuf` of `mark-size`. The suspects are 16 B per pair, kept by the asker and
not per entry, and are pruned when their view closes. Spares and suspects are
therefore bounded by the live views of the asker's buses, 24 B each where S1
costs 2 MiB each. Those views have no room of their own (residue 5).

### The face, for the SPEC

`asker-hear` takes `(view I64)` after the heard link, `Heard`'s `peer`.
`AskedEntry` gains `view`, `spares (List I64)` and `shed (List I64)`. `Asked`
gains `suspects (List (Pair I64 I64))` and three counters, `passed`, `spare`
and `stalled`. `asker-hear` and `asker-expire` call `hop-table-view-failed`
(E381 SPEC `:1518-1521`) and `hop-table-view-live` (E357 SPEC `:2010-2018`).
One helper finds the promotable spare. The new names are free by `git grep -w`
over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest`
at `d6c189e0`.

### Gate rows and mutants, for the SPEC

R2 moves onto a bus with a joined member, since `hop-table-fail` refuses a
bus route at a view not live (E381 SPEC `:1505-1509`), and reads `(B, V)`
recorded with the bus still serving `R`'s mark. R4: a lying lane recorded and
an honest spare promoted, re-reading from offset 0, then the liar's parts
passed by. R5: a silent lane shed at its bound for a spare, its view
suspected, a suspect's part at offset 0 enrolled as a spare, and the suspect
pruned when its view closes. R6: a closed spare skipped at promotion. R7: a
suspect promoted when it alone answers, then withdrawn. Mutants: the view
passed as 0, the recorded-view test dropped, promotion on a lie dropped,
promotion at silence dropped, suspicion dropped, withdrawal dropped, the live
test at promotion dropped, the lane's view test dropped, pruning dropped.
`E391`'s SPEC §17 fixes the rows' forms and their red sets.

### Position

[[banks/attack-position]]'s last row, *"a member holding an asker's entry
with one part"*, moves from owed to construction, in place. Five classes are
appended at the bank's end: a fast member's answers moving an entry's window
past an honest member's source depth (S2 (a), held by the one lane); spares
and suspects held per view (CWE 770, bounded by the live views, which no room
bounds); a suspicion holding an honest member back (CWE 346, written only on
silence while a spare stood ready, ordering and never refusing, withdrawn on a
pass, ended with the view); the floor (a limit until `SN32`); and views racing
for an entry's lane to stall or lie (CWE 799, one bound once per view life or
one re-read per recorded lie, at `E357`'s join pace, `SN33`'s key).

### Prior art

libtorrent's parole mode holds a peer that shared a failed piece to whole
pieces of its own, so a failure names it alone (LTSETTINGSH:453-458, FD-249,
`records/findings.md:6945`). That is S3's lane. Its smart ban keeps, per block,
a digest of what each peer sent, never the bytes, to find which peer lied
(LTSMARTBAN:225-248), and S3 keeps a spare as its id alone. PeerReview
suspects a node that has not answered and withdraws the suspicion once it
does (PEERREVIEW07:46, :117, FD-258), which is (g). No pin speaks to pacing
one unaddressed ask stream across several senders. Queries of
`records/findings.md` on 2026-11-23 for `endgame`, `content poisoning`,
`multi-access` and `slowloris` matched nothing. NDN's content poisoning
(Gasti et al.) stays owed research (§16 residue 3), as does the ARQ
precedent (§8).

### Edits

In place, lines 1 to 1642 still numbering 1642: the frontmatter `:9`,
decision 4 `:236`, decision 10 `:242` and decision 14 `:246` (each a ⚑), the
face `:272`, `:277` and `:278`, Shard 4's CWE 345 row `:337`, and Shard 11's
CWE 400 row `:366`. §6 is unchanged.

### Residue

1. `E391`'s SPEC carries the call, the rows and the mutants through its own
   revisit, filed as the same record row (SN-82), its §17.
2. `E402`'s signpost asker is `SN18` §23's owed item 3, its own revisit.
   `E402`'s fetch puts through `asker-put` (E391 SPEC §15), so it inherits
   this asker unchanged.
3. `docs/elements/catalog.md:822` reads *"asker-hear accepting a part only at
   the cursor"*. On a bus it now accepts only from the lane's view. This is for
   the session's next catalog pass.
4. The floor is a named limit until `SN32`.
5. The views ahead of an honest one, and the memory of spares and suspects,
   are bounded by the bus's view room, `E357`'s residue 3 (`:2170-2178`), a
   fork the session registers in `records/author-calls.md`.
6. Nothing under `lib/` or `prog/` changed.

Next: `pipeline-audit` at DESIGN level on this section, then `E391`'s SPEC §17
and its re-audit.

## 22. Design re-audit of §21, 2026-11-23

**PASS**, one FIX, no author-tier FLAG. `E391` is already minted, so nothing
mints and `pack.py --mint` is not run. The status `:8` stays `audited`.
Text-level: the audit read §21 and the lines it moved beside `SN18` §23 and
§24, `E381`'s SPEC §19, `E357`'s SPEC §19 and residue 3, and `E391`'s SPEC as
SN-68 left it. No `pack.py` bundle was built and nothing was compiled or run.
Lines 1 to 1642 still number 1642.

- **Citation truth.** Each of these reads as §21 uses it:
  `records/author-calls.md:833`; `SN18` `:1982-2239` and `:2118-2127`, and its
  item 4 and item 6 (ii); E357 SPEC `:187` and `:191` (view ids from
  `next-local`, 65535 up), `:189` (`peer` 0 off a bus), `:1972-1977` (the join
  pace), `:2009`, `:2010-2018` (`hop-table-view-live`), `:2033-2034` (a view
  unique across the table) and `:2170-2178` (no room bounds a bus's views, the
  1024 descriptors); E381 SPEC `:1502-1504`, `:1505-1509` and `:1518-1521`;
  E391 SPEC `:162`, `:283`, `:285-292`, `:298`, `:1238` and `:1245`; this
  file's `:190-192`, `:236`, `:242`, `:246` and `:883-1036`; LTSETTINGSH:453-458
  and LTSMARTBAN:225-248 under FD-249 (`records/findings.md:6945`);
  PEERREVIEW07:46 and :117 under FD-258 (`:7076`); `docs/elements/catalog.md:822`.
  The memory table recomputes: 1024 × 2 MiB = 2 GiB, and 16 × 2 GiB = 32 GiB;
  16 × (2 × 2 + 2) MiB = 96 MiB; 1024 × 8 B = 8 KiB, and 16 × 8 KiB = 128 KiB.
  FIX: item 4 said K42's reason is *"re-read below"*, but no later paragraph of
  §21 re-reads it. It now names `E391`'s SPEC §17, which does.
- **Phantom feature.** No asker exists in the tree: `lib/protocol/` holds no
  `shrednet/` directory, and `hop-table-view-failed` and `hop-table-view-live`
  are SPEC text, named in no source file and called by no SPEC but `E381`'s
  and `E357`'s before §21. The
  lane, the spares and the suspects are new work, which `E391`'s SPEC §17
  carries.
- **Shape honesty.** Three shapes, each with its cost and its memory at 1024
  views. S1 and S2 are not one shape twice: S2 bounds the lanes and has to
  pick a pacing rule, and both of its readings are weighed. S3's two new costs,
  a re-read per lie and a bound per stalling view, are stated beside the
  costs S2 (b) would carry.
- **Decision discipline.** Decisions 4, 10 and 14 change by ⚑, each citing
  §21. Decision 14 stays a named limit until `SN32`, and its record stays
  DEFERRED to `shrednet/SN18`, minted as `E381`. No NEEDS-AUTHOR opens. The
  suspects are a choice made by principle and pinned precedent (PeerReview's
  withdrawable suspicion), never a record of silence, which `SN18` §23 item 4
  forbids. The bus's view room is `E357`'s registered residue, cited and not
  answered here.
- **Mint packet.** §6 is unchanged. `docs/elements/catalog.md:822` still reads
  the cursor rule alone, a doc-tier follow-on named in residue 3.
- **Position.** The bank's SN-80 row on an entry held with one part moves to
  construction in place with a ⚑, and five classes are appended at its end.
  Each is answered by construction or by a named limit: the floor until
  `SN32`, the view room at `E357`'s residue 3, and the race at the join pace
  and `SN33`'s key.
- **Tier.** §21 cites pins by tag only, and no `.planning/` path.

**Prior art**, as §21 states it: libtorrent's parole mode and smart ban under
FD-249, and PeerReview's suspicion under FD-258. The pacing of one unaddressed
ask stream across several senders has no pin, and the queries are recorded.

Nothing under `lib/` or `prog/` changed. Next: `E391`'s SPEC §17 re-audit,
then its implementation once its Step 0 base has landed.
