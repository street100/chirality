---
row: shrednet/SN21
arc: shrednet
title: the fourth verb and the pointer: ask by party mark for a party's pointer `{key, index mark, sequence, expiry, signature}`, the party mark being its key's `K5` mark (`records/author-calls.md:793`, ruled (a)) (`.planning/REACH-MODEL.md:680-691`, `.planning/REACH-MODEL.md:723-726`), the signature slot reserved and empty, the pointer indexed `insecure`; freshness held as expiry plus the highest sequence seen per party mark, which bounds rollback and does not close it (R23, `.planning/REACH-MODEL.md:773`). This is the walkthrough's public steps 0 to 3
kind: primitive
origin: new
req: 4, 5
status: draft
updated: 2026-11-22
---

# shrednet/SN21: the signpost and the fourth verb, a party's current signpost asked for by its party mark, checked against that mark, and held fresh by expiry and the highest sequence seen

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** an asker holding only a party's mark, from a document, can
  learn that party's current signpost and its `holdings` mark, and can refuse
  a signpost whose key is not that party's, one past its expiry, and one older
  than the newest it has seen for that party. A party can publish its
  signpost, and any node that has taken one can serve it. Every value carries
  `insecure`: the key is self-asserted bytes, the signature slot is present and
  empty, and the asker refuses a non-empty one. This is the walkthrough's
  public steps 0 to 3 (`.planning/SHREDNET-WALKTHROUGH.md:84-95`): resolve the
  party mark to a route, ask for the signpost, check it, then ask for the
  index by mark. The pointer is spelled `Signpost` and its index mark field
  `holdings` by `SN41`'s name table (`docs/arcs/parts/shrednet-SN41.md:245-246`),
  so the word is tree vocabulary and no part is coined
  (`records/author-calls.md:798`).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules"* (`docs/arcs/shrednet-arc.md:151-155`), whose observation is
  *"the public walk of `.planning/SHREDNET-WALKTHROUGH.md:84-95`, steps 0 to 3,
  runs across three local instances with a self-asserted identity"*.
  Requirement 5, *"Insecure says so in its type, and the upgrade changes only
  the index"* (`:156-159`): `SN33` (`docs/arcs/shrednet-arc.md:201`) fills the
  signature slot and changes nothing outside the producing modules.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 at `d86212b1`, working tree. `lib/protocol/shrednet/`
does not exist (`ls`), so every shrednet face below is an audited SPEC's text
and none is built.

- **Bank:** [[banks/wire]] Case 7, *"a publication fetched from a stranger,
  then re-fetched"* (`docs/banks/wire.md:616-633`), states the walk, the 24 B
  name carried after first taking, and *"ask-by-party-mark is a fourth verb
  the model does not have, and freshness against rollback is unaddressed"*
  (`:631-633`); residue 16 holds R23 (`:792-793`). The bank names no shard
  that builds any of it. [[banks/attack-position]] holds the parser position
  swept for `dec-parcel` (`docs/banks/attack-position.md:326-354`, `:463-470`)
  and four Shard 11 continuations from this arc (`:481-528`); its summary row
  *"an old summary taken as current"* reads *"limit until `shrednet/SN21`
  ... then the signpost's sequence and expiry"* (`:500`). [[banks/time]]
  Shard 1 holds no wall read: `clock.port`'s header refuses one
  (`lib/ports/clock.port:7-8`) and `clock/TI1` is open
  (`docs/arcs/clock-arc.md:146`); the instant is signed seconds from
  0001-01-01 UTC (`docs/banks/time.md:60-62`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the walk, the pointer `{key, index mark, sequence, expiry, signature}`, step 3 as the key's mark against the party mark then the signature against the key | `.planning/REACH-MODEL.md:682-691`, revised by SN-11 (`records/shrednet.md:107-114`) | DESIGNED | this row |
| a signed pointer is a value anyone caches and serves | `.planning/REACH-MODEL.md:693-695` | DESIGNED | this row |
| re-fetch: inside expiry zero network; expired, one ask; changed, only the differing marks | `.planning/REACH-MODEL.md:700-704` | DESIGNED | this row |
| the signature's size, ~3.3 KB, on the pointer layer alone | `.planning/REACH-MODEL.md:522`, `:612`; `crypto-primitives/K9` (`docs/arcs/crypto-primitives-arc.md:210`) | DESIGNED | `SN33` |
| the party is the mark of its key: `Party`, `party-of`, `party-mark`, `mark-check` (size first, then digest), `mark-digest-of` at `mark-crypto-form` only | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:190`, `:201`, `:223-224`, `:232-233`, `:265`, `:273` | specced (`E385`, audited) | `E381`, `E391`, `E394` |
| `mark-digest-cmp`, the one order over digests | E385 SPEC §7 (`:599-680`) | specced | `E381`, `E391` |
| another element appending to `mark.chiral` in its own SPEC and moving `E385`'s exempt literal: `socket-of`, `mark-alg-word`, `mark-chunk-word` | `docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200` | specced (`E394`, audited) | the precedent for this row's appends |
| no wire form of a whole `Mark`: only its 24 B digest crosses (`E391` decision 2) | grep of `docs/elements/specs`, `docs/arcs/parts` for `enc-mark`, `dec-mark`, `mark-enc`, `mark-dec`: none; `docs/arcs/parts/shrednet-SN17.md:234` | none | |
| the verbs' codec: byte 0 the kind (1 ask, 2 give), bytes 1 to 24 the digest, 25 to 32 the offset, the room from 33; any other kind byte answers `reach-kind`; total, no byte selects a type | `docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:185-216` | specced (`E391`, audited) | its asker and holder |
| the asker: a route the caller's router answered, one step only (B1), an entry per mark, accept from the entry's link at its row, the bound `(* (/ asker-bound s0) (max span s0))`, `AskerView` with `mark-check`'s verdict | E391 SPEC `:237-305`; SN17 decision 7 (`docs/arcs/parts/shrednet-SN17.md:239`) | specced | the caller |
| the holder: answers from the hold on the heard link at the ask's row, silent on a miss, a `GivingVec` of connections | E391 SPEC `:312-330` | specced | the caller |
| `Way`'s `w-peer (Party k)`; `HopTable`'s `held`, `peers-heard`, `joined` keyed by digests; `hop-table-way` and `hop-table-route` route a `(Mark v)` request; `hop-table-hold` puts bytes in `held` under their mark | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:166-171`, `:209-228`, `:243-248` | specced (`E381`, audited) | `E391`'s holder |
| no router entry for a party request: `hop-table-way`'s request is a `(Mark v)` at the table's `v`, and top-level defs never unfold, so a `(Mark party-crypto-form)` is no `(Mark mark-crypto-form)` | E381 SPEC `:209`; `checker-core/CK64` (`docs/arcs/checker-core-arc.md:682`) | none | |
| the summary's lean: the signpost names the current holdings summary's mark beside `holdings` (D1, decision 14) | `docs/arcs/parts/shrednet-SN20.md:265-270`, `:314`, `:528-529` | designed, `blocked` on `records/author-calls.md:817` | this row, as an option |
| the per-part constant and the census: one `(def <part>-crypto-form CryptoForm insecure)` per producing module | `docs/arcs/parts/shrednet-SN1.md:254`; E391 SPEC `:91` | specced (`E341`) | every shrednet module |
| the wall instant and its read | `docs/banks/time.md:47-62`; `docs/arcs/clock-arc.md:146` (`TI1`, open, waits on `records/author-calls.md:754`) | none | |
| a replayed message or stale state accepted, as a class | `docs/definitions/bug-classes.md:496` | register row, none built | |

The walkthrough at `.planning/SHREDNET-WALKTHROUGH.md:84`, `:89`, `:92` still
reads "seal" for the party's address; `records/author-calls.md:793` (a) reads
it as the party mark, and SN-11 did not list the file (`records/shrednet.md:111`).

### Prior art

- **IPNS**, pinned by FD-118 (`records/findings.md:4087`, `IPNSREC`): the name
  is *"a hash of the public key used to sign the record"* (IPNSREC:286); the
  record carries a validity (an end of life), a sequence and a TTL
  (IPNSREC:144-166); a reader confirms the record is at most 10 KiB before
  parsing it (IPNSREC:255, :410), takes the key from the record or the name
  (:412-418), compares occurrences by sequence (:296) and requires the
  validity *"bigger than the current time"* (:426-430); an update increases
  sequence and validity both (:389). The fetch is direct by name, one round
  trip.
- **TUF**, pinned by FD-72 (`records/findings.md:2754`, `TUFSPEC`): rollback,
  freeze and fast-forward as named attacks (TUFSPEC:168-177, :179-180,
  :189-191); *"Clients MUST NOT replace a metadata file with a version number
  less than the one currently trusted"* (:726-727) and *"MUST NOT trust an
  expired file"* (:732-734); at an equal version the new file is discarded,
  since its content cannot differ (:1406-1410); a fast-forward is recovered
  only by rotating the keys (:1368-1374). The timestamp file is fetched *"up
  to X number of bytes (because the size is unknown)"* (:1384-1388) and lists
  the snapshot's hashes, size and version (:466-468); the snapshot is then
  fetched up to that size and checked against that hash (:1428-1439). That
  split, a small record naming a larger one by hash and size, is Shape S3's
  below.
- **Signing what a name serves**: every pinned self-certifying scheme signs
  the record served under the name (FD-118 §2, `records/findings.md:4092`),
  which is the slot `SN33` fills.
- Queries of `records/findings.md` this stage for `TUF`, `freeze`,
  `rollback attack`, `IPNS` and `sequence number` matched FD-72 (`:2754`,
  `:2766-2775`) and FD-118 (`:4087-4097`) and nothing else on point.
- **Owed research, unpinned:** a published default lifetime for a signed
  name record (IPNS's default validity and TTL in an implementation, TUF's
  timestamp expiry in a deployment). `signpost-life-limit` below rests on no
  pin.

## 3. The delta

Nothing of the signpost exists in text or code. Subtracting §2:

1. **The signpost value.** No record, layout, encoder or decoder. Its
   `holdings` field is a whole `Mark` (step 3 asks by it, and `E391`'s asker
   needs its size), and no wire form of a whole `Mark` exists.
2. **The check of step 3.** `mark-check` (`E385`) compares a key with a party
   mark; nothing composes it with a decode, an empty signature slot, an
   expiry and a sequence.
3. **The freshness floor.** No per-party record of the highest sequence
   seen, no rule for an equal sequence, no bound on how long a forged high
   sequence pins a party.
4. **The fourth verb on the wire.** `E391`'s codec answers `reach-kind` for
   every byte past 2; no kind asks by a party's digest, and no parse yields a
   digest at `party-crypto-form`.
5. **The fourth verb's two roles.** No asker keyed by a party, no holder
   answering from what a node serves.
6. **Step 0.** The router routes a value's mark; a party request has no entry.
7. **The walk.** No gate runs steps 0 to 3 across three local instances.

**Verdict:** a real delta, seven pieces, all new; every substrate under them
is an audited SPEC.

## 4. The shapes

### The figure that decides Fork A

The secure signpost carries a signature of about 3.3 KB
(`.planning/REACH-MODEL.md:522`, `:612`), or tens of kilobytes at SLH-DSA's
shape (`docs/arcs/crypto-primitives-arc.md:210`), beside a key. The largest
room in one part is 2015 B, the pool row's 2048 less `E391`'s 33 B header
(E391 SPEC `:192-193`); the tether's is 991 B and the radio's 223 B. A signed
signpost fits one part at no row.

### Fork A: what the fourth verb's answer carries

- **S1. The signpost in one part.** Kind 4 carries the signpost's bytes.
  *Costs:* the least wire, one round trip. *Forbids:* a signpost over 223 B at
  the radio row, so the insecure key is capped near 130 B, and `SN33`'s signed
  signpost at every row: the upgrade would rewrite the verb, which
  requirement 5 forbids.
- **S2. The signpost in parts, its length the holder's.** Kind 4 carries parts
  keyed by the party digest and an offset, the first naming the total, capped
  by a ceiling (TUF's timestamp fetch, TUFSPEC:1384-1388). *Costs:* a second
  multi-part machinery beside `E391`'s, whose asker bounds every give by the
  asker's own mark (E391 SPEC `:28-32`); parts from two holders or two versions
  join with no mark to refuse the join. *Forbids:* nothing the walk needs.
- **S3. The signpost's mark, then a fetch by mark.** Kind 4 carries the mark of
  the signpost the holder serves, 34 B in one part at every row; the asker
  fetches those bytes with `E391`'s ask, bounded by that mark's size and
  judged by `mark-check`. TUF's timestamp-then-snapshot split
  (TUFSPEC:466-468, :1428-1439). *Costs:* a second round trip on every taking
  whose mark changed; the size in the answer is a holder's claim, so a
  ceiling is checked before the fetch. *Forbids:* nothing; the signpost grows
  under `SN33` with no change to the verb.

### Fork F: the freshness floor

- **F1. Highest sequence seen, kept forever.** *Costs:* nothing. *Forbids:*
  recovery from a forged high sequence. In the `insecure` form the key is in
  every signpost and there is no signature, so any holder can serve sequence
  2^63-1 and pin the party for the process's life (TUF's fast-forward,
  TUFSPEC:168-177).
- **F2. The floor lives until the expiry of the signpost that set it, and an
  expiry more than `signpost-life-limit` ahead is refused.** *Costs:* a party
  republishes within the limit; rollback inside an asker's memory stays closed
  while a party's expiries never decrease, and is bounded by the limit after
  a restart. *Forbids:* a pin longer than the limit.
- **F3. No floor until `SN33`.** *Costs:* freshness by expiry alone, and the
  mechanism arrives with the upgrade. *Forbids:* requirement 5's form, where
  the upgrade changes the index and not the logic.

### Fork E: two signposts at one sequence

- **E1. Equal sequence and equal bytes is the current one; equal sequence and
  other bytes is refused as split.** A publisher increases the sequence on
  every republish (IPNSREC:389; TUFSPEC:1406-1410). REACH-MODEL's *"expired,
  sequence unchanged"* (`:703`) reads as holdings unchanged: the new signpost's
  `holdings` equals the old, so no index is fetched.
- **E2. At an equal sequence, the same holdings with a later expiry replace
  the current one.** *Costs:* a second ordering rule inside a sequence, and a
  split is then only a holdings difference. *Forbids:* nothing E1 allows.

### Fork C: where kinds 3 and 4 are decoded

- **C1. Two arms in `E391`'s `ReachVerb`, decoded by `reach-verb`.** *Costs:*
  an append to an audited element's module and its kind rows. *Forbids:* a
  second reader of one payload.
- **C2. A decoder of its own, run when `reach-verb` answers `reach-kind 3` or
  `4`.** *Costs:* two readers of one payload, which Shard 4 holds to one by
  construction (*"one decoder"*, `docs/banks/attack-position.md:347`), and a
  refusal arm used as a dispatch.

### Fork H: where the floors live

- **H1. A field of `HopTable`.** *Costs:* every case of the table breaks
  (E381 SPEC `:65`), `E381`'s audited SPEC re-opens, beside `SN20`'s pending
  field. *Forbids:* a served name drifting from `held`.
- **H2. Records of the signpost modules, threaded by the caller with the
  table.** *Costs:* a served entry can name a mark later gone from `held`,
  costing the asker one ask that expires; nothing removes from the hold
  today (R19, `.planning/REACH-MODEL.md:769`). *Forbids:* nothing.

### Fork D: the holdings summary's mark (`SN20`'s D1)

- **D-in.** A field `holdings-summary (Maybe (Mark l))`, `none` until a party
  publishes one. *Costs:* 35 B fixed in the layout. *Forbids:* nothing. The
  field exists under either answer to `records/author-calls.md:817`, which
  asks whether a node publishes by default and leaves publishing configurable
  either way.
- **D-out.** Left to a revisit when `SN20` builds. *Costs:* a layout change in
  a built producer.

### Fork R: step 0, from a party to a route

- **R1. `hop-table-route-party` in `E381`'s module**, a `(Party k)` and the ways:
  `w-held` skipped (a signpost a node already holds is read from its floor,
  no route), `w-peer` as `hop-table-way`'s peer arm, `w-bus` and `w-tether` as
  one-step routes. *Costs:* about 25 lines appended after `E381` lands.
- **R2. The caller builds the route.** *Costs:* every caller re-reads
  `peers-heard` and `joined`, which only `hop-table.chiral` cases (E381 SPEC
  `:80`); it cannot.

## 5. The call

- **Chosen:** S3, F2, E1, C1, H2, D-in, R1. S3 because Fork A's figure rules
  out S1 under requirement 5, and S3 keeps `E391`'s own-mark bound and its
  mark check where S2 gives both up for one round trip. F2 because the floor
  is the mechanism `SN33` upgrades in place (requirement 5), and only F2
  bounds the fast-forward pin, which `SN33` still meets on a stolen key.
  E1 by IPNS and TUF. C1 by Shard 4's one-decoder rule. H2 because the floors
  are not read by the router. D-in because `:817` does not reach the field.
  R1 because R2 is unwritable.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the fourth verb answers | RESOLVED: S3, the mark of the signpost the holder serves; the bytes come by `E391`'s ask on the link that answered | §4 Fork A's figure; requirement 5 (`docs/arcs/shrednet-arc.md:156-159`); TUFSPEC:466-468, :1428-1439. REACH-MODEL's step 2 (`:688`) becomes two asks |
| 2 | The signpost's layout | RESOLVED: little-endian; `sequence` 8 B below 2^63; `expiry` 8 B signed seconds on the instant's scale; `holdings` a 34 B wire mark; a tag byte (0 or 1) and 34 B, the summary's wire mark or zeros; a 2 B key length, at least 1, and the key; a 2 B signature length and the signature. Length exactly `89 + kl + sl`, at most `signpost-size-limit`. Fixed fields first, the two variable ones last | E354's rule that every field has one encoding and padding is zero (`docs/banks/attack-position.md:335`); the party digest is not carried, since the key determines it (`records/author-calls.md:793`) |
| 3 | The wire mark | RESOLVED: 34 B, byte 0 the algorithm (1, FNV-1a-64), bytes 1 to 24 the digest under `mark-digest-of`'s rule, 25 to 32 the size below 2^63, byte 33 the chunking (1, whole); `enc-mark` and `dec-mark` at `mark-crypto-form`, appended to `mark.chiral` | only `mark.chiral` cases an algorithm or chunking arm (E385 SPEC `:182-183`); E394's append is the precedent (`E394` SPEC `:167-200`) |
| 4 | A digest at the party part | RESOLVED: `party-digest-of`, `mark-digest-of`'s body at `party-crypto-form`, appended to `mark.chiral`. No parse generic in the index, which would let a caller read an insecure digest at any index | E385 SPEC `:265`; `CK64` (`docs/arcs/checker-core-arc.md:682`) |
| 5 | The size ceiling | RESOLVED: `signpost-size-limit` 10240, IPNS's record limit, checked on the answered mark's size before any fetch and on the bytes before the decode; `SN33` may raise it in the producer | IPNSREC:255, :410 |
| 6 | The check, step 3 | RESOLVED, in order: decode; `mark-check` of the asker's party mark against the key, any verdict but `mc-held` refused; the signature length 0 at `insecure`, a non-empty one refused, so a signed signpost never reads as an insecure one; `expiry` at or below `now` refused; `expiry - now` above `signpost-life-limit` refused; then the floor (decision 7) | `.planning/REACH-MODEL.md:689`; Shard 4's weaker-form row (`docs/banks/attack-position.md:349`) |
| 7 | The floor | RESOLVED: F2 and E1. Per party digest, the current signpost and its mark; an entry whose expiry is at or below `now` is dropped first. Lower sequence refused (older, naming the floor's); equal sequence with another mark refused (split); equal and same mark answered current; higher replaces. Room `signpost-seen-room` 256; when full, the entry expiring soonest is evicted | TUFSPEC:726-727, :732-734, :1406-1410; `peers-heard-room` 256 is the precedent (E381 SPEC `:192`) |
| 8 | `signpost-life-limit` | RESOLVED: 86400 s, a def. The standing rule takes the shorter bound as canonical (`records/author-calls.md:605`, `:612`); a profile's override is a def change, as `E347`'s beat values (`docs/arcs/shrednet-arc.md:175`). The value rests on no pin (§2, owed research) | sizing, not a call |
| 9 | The clock | DEFERRED(`clock/TI1`): every def that compares an expiry takes `now`, signed seconds from 0001-01-01 UTC, from the caller, and the gate passes chosen instants. The read and its trust state are `TI1`'s (`docs/arcs/clock-arc.md:146`; `docs/banks/time.md:122-123`) | the modules stay pure, as `E391`'s take `now` (E391 SPEC §2 row, `:85`) |
| 10 | Who may serve | RESOLVED: `signpost-serve` alone puts a signpost in a node's served floor and its bytes in `held` (`hop-table-hold`); checking one as an asker serves nothing. The party served is `party-of` the signpost's own key, so nothing is served under another party's mark. A party publishes by `signpost-enc` then `signpost-serve` | holding is the program's act, as `hop-table-hold` is (E381 SPEC `:243-248`) |
| 11 | Asking several holders | RESOLVED: the asker keys its entries by party digest and link, so one party may be asked on several routes at once; answers land independently and the floor keeps the highest. This is REACH-MODEL's *"asking several peers bounds it better"* (`:727-729`) as the caller's choice | |
| 12 | The fourth verb's codec | RESOLVED: C1. Kind 3: the party digest, offset and tail zero; `reach-ask-signpost (party (MarkDigest party-crypto-form))`. Kind 4: the party digest, offset zero, the signpost's wire mark at 33 to 66, the rest zero; `reach-give-signpost (party …) (signpost (Mark mark-crypto-form))`. One refusal arm added, `reach-mark`, for a wire mark `dec-mark` refuses. 67 B, inside the radio row's 256 | E391 SPEC `:185-216`, appended at this element's build after `E391` lands, its kind rows for bytes 3 and 4 moved in the same commit, `E394`'s precedent |
| 13 | The asker's accept rules | RESOLVED, `E391`'s: an answer only from the entry's link at its row (counted otherwise); the bound `E391`'s formula over the link's span (E391 SPEC `:300-302`); at most `asker-room` entries per connection. An answered mark whose size is below 90 or above `signpost-size-limit` is refused; one equal to the floor's current mark for that party needs no fetch | E391 SPEC `:283-299` |
| 14 | Joining the two asks | RESOLVED: the asker records each answered mark against its party; `signpost-landed` takes `E391`'s `AskerView`, finds the party by the view's digest, and runs the check; an `asker-expired` mark drops its record. The caller puts the fetch with `E391`'s `asker-put` on the answering link | the caller composes roles, as for `E391` (E391 SPEC `:81`) |
| 15 | The holder | RESOLVED: answers kind 3 from its served floor on the heard link at the ask's row; silent on a miss and on an entry at or past its expiry; never answers from what it checked as an asker | E391 SPEC `:321-330` |
| 16 | Step 0 | RESOLVED: R1, `hop-table-route-party` appended to `hop-table.chiral` after `E381` lands | E381 SPEC `:209-228` |
| 17 | The summary's mark | RESOLVED: D-in, `holdings-summary (Maybe (Mark l))`, the binder `SN20` named (`docs/arcs/parts/shrednet-SN20.md:314`). `SN20` is no dependency: the field reads `none` until it builds | `records/author-calls.md:817` asks a default, not the field |
| 18 | Step 3 of the walkthrough, the index | RESOLVED: the walk asks `holdings` with `E391` and then each mark the fetched index carries. A document carrying marks needs no new mechanism (`.planning/REACH-MODEL.md:363-367`); the gate writes its index as wire marks end to end, a fixture, and claims no document format | residue 1 |
| 19 | Key change | DEFERRED(`shrednet/SN33`): the party is the mark of its key, so a new key is a new party; succession is signed in every pinned scheme (FD-118 §5, `records/findings.md:4095`), `crypto-primitives/K42`'s and `SN33`'s | |
| 20 | Names | RESOLVED: `Signpost`, `holdings` (`docs/arcs/parts/shrednet-SN41.md:245-246`), `holdings-summary` (`docs/arcs/parts/shrednet-SN20.md:314`); `signpost-` for every def, `enc-mark`, `dec-mark`, `party-digest-of`, `hop-table-route-party`, the three verb arms. `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh` and `.manifest` finds no `signpost` or `Signpost` token; `E342` re-judges at build | `E342` |

No NEEDS-AUTHOR.

### The face

Sketch for the SPEC; spellings beyond decision 20's are the SPEC's.

- `lib/protocol/shrednet/signpost.chiral`: `signpost-crypto-form`;
  `(data Signpost ((l CryptoForm)) (signpost (key Bytes) (holdings (Mark mark-crypto-form)) (holdings-summary (Maybe (Mark mark-crypto-form))) (sequence (refine I64 (>= 0))) (expiry I64) (signature Bytes)))`;
  `signpost-enc` (`none` past the ceiling, an empty key, a key over 65535 B,
  or a signature at `insecure`); `signpost-dec` to a read sum with one arm
  per refusal; `SignpostSeen` (the floor); `signpost-check` (a
  `(Party party-crypto-form)`, bytes, `now`, the floor) answering the verdict
  and the floor, the verdict's arms current, key, signed, expired, far,
  older, split and the decode refusals; `signpost-current` (party, `now`,
  floor) for the re-fetch at zero network; the three constants.
- `lib/protocol/shrednet/signpost-asker.chiral`: entries by party digest and
  link, a connection vector per row on `E391`'s `AskedVec` pattern, the
  answered-mark record; `signpost-asker-new`, `-close`, `signpost-ask`,
  `signpost-asker-hear`, `signpost-asker-expire`, `signpost-landed`. Never
  imports the holder.
- `lib/protocol/shrednet/signpost-holder.chiral`: the served floor and a
  `GivingVec`-pattern vector; `signpost-holder-new`, `-close`,
  `signpost-serve`, `signpost-holder-hear`. Never imports the asker.
- Appends: `enc-mark`, `dec-mark`, `party-digest-of` to `mark.chiral`; the
  two arms, `reach-mark` and two encoders to `reach-verb.chiral`;
  `hop-table-route-party` to `hop-table.chiral`.

### What the call fixes for other rows

1. `SN33`: fills the signature slot and its check in `signpost.chiral`, raises
   `signpost-size-limit` if the scheme needs it, and moves
   `signpost-crypto-form`; the verb, the roles and the floor do not change.
2. `SN20`: its D1 (`docs/arcs/parts/shrednet-SN20.md:265-270`) lands as the
   `holdings-summary` field; its freshness limit
   (`docs/banks/attack-position.md:500`) becomes this floor.
3. `SN28` (`docs/arcs/shrednet-arc.md:196`) reads "reaches it by seal through
   `SN21`"; it reaches it by party mark.
4. `SN22`: the standing route the walk's step 1 names
   (`.planning/REACH-MODEL.md:687`) is its; until then the fourth verb rides
   `E391`'s one step.

## The position: Shards 4 and 11, at the signpost's decode, the fourth verb's arms, and the two floors

[[banks/attack-position]]'s Shard 4 is swept for a fixed-length frame
(`docs/banks/attack-position.md:326-354`, `:463-470`) and Shard 11 for
lookups keyed by untrusted input (`:311-324`, `:481-528`). This row decodes a
length-prefixed record a stranger served, decodes two payload kinds from a
neighbour, and keeps two maps keyed by a party digest whose values records
from strangers raise. The record decode differs from the frame's on four
classes, and the floor adds classes the bank lacks; both are appended to the
bank by this run as "Shard 4, continued" and "Shard 11, continued" sections.
`lib/protocol/shrednet/` does not exist, so today's state is absent for every
class. CWE lines are `CVCWECSV`'s.

### Shard 4, at `signpost-dec`, `dec-mark` and kinds 3 and 4

| class | CWE | held by |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `signpost-dec` is the one way from bytes to a `Signpost`, every field judged before the value exists; the bytes reach it only after `E391`'s `mark-check` (decision 14); gate |
| syntactically invalid input accepted | 1286 (`:874`) | construction: two fixed lengths, one tag byte of two values, zero padding; anything else is a named arm, never a trap |
| fields inconsistent with each other | 1288 (`:876`) | construction: the total must equal `89 + kl + sl`; a summary tag 0 needs 34 zero bytes; gate per arm |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per field, zero padding, so two byte strings never decode to one signpost; round-trip gate |
| deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type; the tag selects `none` or `some` of one type |
| uncontrolled recursion, entity expansion | 674 (`:575`), 776 (`:628`) | construction: no nesting, no references |
| data amplification | 409 (`:354`) | construction: no compression; the value holds the input's bytes |
| read past the input | 125 (`:108`), 126 (`:109`) | construction by order: the total against the ceiling and against 90 first, then each length against what remains before any read of what it covers; gate at every length from 0 to 91 and at the ceiling plus one, a mutant dropping the order |
| a length field inconsistent with the data | 130 (`:113`) | construction: two length fields, each tested against the bytes that remain, and their sum against the total; where the frame's one field names a pair (`:341`), here a length is real, so this is new to the position |
| offset arithmetic overflow | 190 (`:165`) | construction: each length is a u16 and the total is at most 10240 before any sum, so no offset exceeds 10240 |
| memory allocated from a length the input names | 789 (`:641`), 770 (`:622`) | construction: no allocation from a decoded length; the key and signature are copied by `parcel-copy`-style spans of bytes already held, bounded by the ceiling |
| trailing data accepted | 349 (`:307`) | construction: length equality; gate at `89 + kl + sl + 1` |
| a quantity read from the input | 1284 (`:872`) | construction: `sequence` and the wire mark's size refused at or above 2^63; `expiry` any signed value, judged against `now` |
| two readers of one payload | 436 (`:376`), 115 (`:98`) | construction: C1, kinds 3 and 4 in `reach-verb` alone (decision 12) |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | limit, carried in the type: `signpost-crypto-form` is `insecure`; the key check catches a mismatch and no forger, since FNV-1a-64 is public and every signpost carries its key; `SN33` |
| read at a weaker form than written | 757 (`:610`) | construction: a non-empty signature is refused at `insecure`, so a signed signpost never reads as an unsigned one (decision 6); `SN33`'s decoder refuses an empty one |
| a malformed record crashing the reader | 617 (`:529`), 248 (`:216`) | construction: every decode total, an arm per refusal |
| wrong byte order | 198 (`:173`) | gate: golden files with asymmetric values in every multi-byte field |

### Shard 11, at the asker's floor, the holder's served floor, and the answered-mark record

| class | CWE | held by |
|---|---|---|
| a lookup's cost inflated by chosen keys | 407 (`:352`) | construction: `E27` maps under `mark-digest-cmp`, `O(log n)` with no secret (`:317`) |
| the answer's presence telling the asker what is held | 204 (`:178`), 203 (`:177`) | limit, the reach model's own (`:487`); new here, it tells any adjacent asker which parties this node chose to serve; construction: only `signpost-serve` serves, never a check (decision 10) |
| a rollback to an older, unexpired signpost | 294 (`:254`), 672 (`:573`) | construction while the floor holds the party: refused as older (decision 7); limit after the floor drops the entry, after eviction or after a restart, bounded by `signpost-life-limit`; closed inside the floor's life when a publisher's expiries never decrease (IPNSREC:389) |
| a freeze: a holder serving an old signpost while a newer exists | 672 (`:573`), 613 (`:525`) | limit: undetectable until the old one's expiry, at most `signpost-life-limit` (TUFSPEC:179-180); narrowed by asking several holders (decision 11) |
| a fast-forward: a forged high sequence pinning the party | 1284 (`:872`), 400 (`:345`) | construction: the floor drops at its signpost's expiry and the expiry is capped, so a pin lasts at most `signpost-life-limit`; limit in the `insecure` form, where anyone can forge one; under `SN33` it needs the party's key |
| two signposts at one sequence | 345 (`:303`), 436 (`:376`) | construction: refused as split (decision 7); limit in the `insecure` form, where it proves nothing about the party; under `SN33` it is evidence the key signed both |
| expiry judged by an untrusted clock | 298 (`:258`), 324 (`:282`) | limit until `clock/TI1`: `now` is the caller's; a stepped wall clock revives or kills a signpost (`docs/banks/time.md:122-123`) |
| the floor's room exhausted | 770 (`:622`) | construction: 256 entries, the soonest expiry evicted; an asker fills it only with parties it chose to ask |
| one answer drawing a fetch many times its size | 406 (`:351`), 405 (`:350`) | construction: the answered size capped at 10240 before the fetch (decision 13); the fetch is `E391`'s, one part per ask |
| a signpost served under another party's mark | 639 (`:544`), 290 (`:251`) | construction: the served party is `party-of` the signpost's key (decision 10), and the asker checks the key against its own party mark (decision 6) |

Classes [[bug-classes]] lacks: the fast-forward pin (a version raised to block
every later one) and equivocation at one sequence; `bug-classes.md:496` holds
replay and stale state only.

## 6. The mint packet

- **Elements:** one. The holder's `signpost-serve` runs the asker's check
  against its served floor, and the walk that gates requirement 4 needs the
  value, the verb and both roles; splitting them would put the check's rules
  under two gates. The three appends land in their owners' modules at this
  element's build, `E394`'s precedent.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E385` and `E394` (both edit `mark.chiral` first),
  `E341`, `E342`, `E357`, `E381` and `E391`. `E397` is not needed: the walk is
  adjacent hops only.
- **Catalog row:**
  `| E<NN> | **The signpost and the fourth verb: a party's current signpost asked for by its party mark, answered with the signpost's mark, fetched by mark, checked against the party mark, and held fresh by expiry and the highest sequence seen.** lib/protocol/shrednet/signpost.chiral, CryptoForm first per E341: Signpost (key, holdings, holdings-summary, sequence, expiry, signature), its 89 B fixed layout with the key and signature length-prefixed last and 10240 B at most, signpost-check (key by mark-check, signature empty at insecure, expiry strict, a 86400 s cap, then the floor: older refused, split refused at an equal sequence, higher replaces, entries dropped at their expiry, 256 entries evicting the soonest); signpost-asker.chiral and signpost-holder.chiral on E391's patterns; appends enc-mark, dec-mark, party-digest-of (mark.chiral), kinds 3 and 4 and reach-mark (reach-verb.chiral), hop-table-route-party (hop-table.chiral) | primitive | IPNS record (IPNSREC); TUF timestamp and snapshot (TUFSPEC) | FD-118, FD-72 | requirement 4's public walk and R23, the pointer layer SN33 signs in place | shrednet |`
- **Ledger row:**
  `| E<NN> | primitive | lib/protocol/shrednet/signpost | design | shrednet |`
- **The gate's rows**, for the SPEC: G1 `signpost-enc` golden bytes, with and
  without a summary, asymmetric values in every field; G2 enc then dec
  round-trips; D1 every length 0 to 91 and the ceiling plus one; D2 each
  refusal arm (summary tag 2, tag 0 with a nonzero byte, a key length past the
  end, a signature length past the end, trailing byte, sequence 2^63, a wire
  mark with algorithm 0 or chunk 0 or a nonzero digest tail); D3 a non-empty
  signature refused; K1 a key whose mark differs refused, and a key of the
  right digest with another length (`mc-short`, `mc-over`); E1 expiry equal
  to `now` refused, `now + 1` accepted; E2 `now + 86400` accepted, `+ 86401`
  refused; F1 a lower sequence refused naming the floor's; F2 equal and same
  accepted, equal and other bytes refused; F3 higher replaces; F4 the floor
  dropped at its expiry, then the lower accepted; F5 the 257th party evicts
  the soonest; V1 kinds 3 and 4 golden at the three rows; V2 each kind's
  refusals; V3 `E391`'s rows for kinds 1 and 2 unchanged; A1 an answer from
  another link or row counted and not taken; A2 an answered mark above the
  ceiling refused; A3 a mark equal to the current needs no fetch; H1 the
  holder silent on a miss and on an expired entry; H2 a checked signpost not
  served until `signpost-serve`; R1 `hop-table-route-party` over `w-held`,
  `w-peer`, `w-tether`; W1 the walk: three tables over socketpairs, C serves
  its own signpost, B resolves C and serves it, A resolves C through B, the
  key checked against A's copy of C's party mark, then `holdings` and one
  index mark fetched by `E391`; W2 B then serves an older signpost of C and A
  refuses it; W3 a narrowing row: a program importing the asker alone
  refused a holder call. A run mutant per class: the order of length tests
  dropped (D1), the key check dropped (K1), the empty-signature rule dropped
  (D3), `>` for `>=` at expiry (E1), the cap dropped (E2), the older test
  dropped (F1, W2), the split test dropped (F2), the drop at expiry dropped
  (F4), eviction of the latest (F5), the answered-size ceiling dropped (A2),
  the holder serving checked signposts (H2).
- **Probes the SPEC owes**, none run here (contain.sh on hold): P1 the three
  modules and the appends load, each refinement proven or guarded (`E354`'s
  two-guard form, E391 SPEC `:76`); P2 the golden bytes from a script written
  from the layout, never from the codec; P3 W1's timing inside `E391`'s bound
  at the stream and tether spans; P4 `E391`'s mutants re-run after the
  append, each red set unchanged; P5 `E381`'s Phase 180 and `E385`'s Phase 174
  after their appends, the exempt literal of `E385`'s N1 moved by the arm atoms
  `enc-mark` and `dec-mark` add (`E385` SPEC `:381-382`); P6 Phases 138 and
  139 with the new data and names counted.
- **Size:** about 16 files and 1,000 lines. `signpost.chiral` about 190 (the
  layout's codec 100, the check and floor 90); the asker about 150 and the
  holder about 90 on `E391`'s 220 and 80; the appends about 45, 45 and 25;
  the judge about 330 and the front end about 50 on `E391`'s gate pattern;
  about eight fixtures of 15 lines; one phase line. Basis: `E391`'s and
  `E385`'s SPEC sizes for the same patterns. No compiler generation.
- **Opened rows:** none.
- **Residue for the orchestrating session:**
  1. A document form carrying marks, which the walk's step 3 reads
     (`.planning/SHREDNET-WALKTHROUGH.md:95`), has no owning row; the gate's
     index is a fixture until one exists.
  2. Stale text outside this file: `.planning/SHREDNET-WALKTHROUGH.md:84`,
     `:89`, `:92` ("seal"); `docs/arcs/shrednet-arc.md:196` (`SN28`, "by
     seal"); `docs/banks/attack-position.md:500` can cite this element once
     minted.
  3. One `research` run for the owed lifetime defaults (§2 Prior art).
  4. For [[bug-classes]]: the fast-forward pin and equivocation at one
     sequence (§The position).
  5. The bank sections "Shard 4, continued: a length-prefixed record a
     stranger served" and "Shard 11, continued: a freshness floor per party"
     are appended by this run.
- **Related:** [[arcs/shrednet-arc]] `SN16` (`E385`), `SN17` (`E391`), `SN18`
  (`E381`), `SN40` (`E394`), `SN1` (`E341`), `SN41` (`E342`), `SN20`, `SN22`,
  `SN28`, `SN33`, `SN44`; [[arcs/clock-arc]] `TI1`.

Every `E#` named here is already minted.
