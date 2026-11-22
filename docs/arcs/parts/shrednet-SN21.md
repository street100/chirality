---
row: shrednet/SN21
arc: shrednet
title: the fourth verb and the pointer: ask by party mark for a party's pointer `{key, index mark, sequence, expiry, signature}`, the party mark being its key's `K5` mark (`records/author-calls.md:793`, ruled (a)) (`.planning/REACH-MODEL.md:680-691`, `.planning/REACH-MODEL.md:723-726`), the signature slot reserved and empty, the pointer indexed `insecure`; freshness held as expiry plus the highest sequence seen per party mark, which bounds rollback and does not close it (R23, `.planning/REACH-MODEL.md:773`). This is the walkthrough's public steps 0 to 3
kind: primitive
origin: new
req: 4, 5
status: audited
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
  and four Shard 11 continuations from other rows of this arc (`:481-528`),
  this row's own two sections following at `:559-581`; its summary row
  *"an old summary taken as current"* reads *"limit until `shrednet/SN21`
  ... then the signpost's sequence and expiry"* (`:500`). [[banks/time]]
  Shard 1 holds no wall read: `clock.port`'s header refuses one
  (`lib/ports/clock.port:7-8`) and `clock/TI1` is open
  (`docs/arcs/clock-arc.md:146`); the instant is signed seconds from
  0001-01-01 UTC (`docs/banks/time.md:60-62`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the walk, the pointer `{key, index mark, sequence, expiry, signature}`, REACH-MODEL's step 3 as the key's mark against the party mark then the signature against the key | `.planning/REACH-MODEL.md:682-691`, revised by SN-11 (`records/shrednet.md:107-114`) | DESIGNED | this row |
| a signed pointer is a value anyone caches and serves | `.planning/REACH-MODEL.md:693-695` | DESIGNED | this row |
| re-fetch: inside expiry zero network; expired, one ask; changed, only the differing marks | `.planning/REACH-MODEL.md:700-704` | DESIGNED | this row |
| the signature's size, ~3.3 KB, on the pointer layer alone | `.planning/REACH-MODEL.md:522`, `:612`; `crypto-primitives/K9` (`docs/arcs/crypto-primitives-arc.md:210`) | DESIGNED | `SN33` |
| the party is the mark of its key: `Party`, `party-of`, `party-mark`, `mark-check` (size first, then digest), `mark-digest-of` at `mark-crypto-form` only | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:190`, `:201`, `:223-224`, `:232-233`, `:265`, `:273` | specced (`E385`, audited) | `E381`, `E391`, `E394` |
| `mark-digest-cmp`, the one order over digests | E385 SPEC §7 (`:599-680`) | specced | `E381`, `E391` |
| another element appending to `mark.chiral` in its own SPEC and moving `E385`'s exempt literal: `socket-of`, `mark-alg-word`, `mark-chunk-word` | `docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200` | specced (`E394`, audited) | the precedent for the appends of this row's defs, `E391`'s and this row's own |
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
  parsing it (IPNSREC:254-255, :410), takes the key from the record or the name
  (:412-418), compares occurrences by sequence (:296) and requires the
  validity *"bigger than the current time"* (:426-430); an update increases
  sequence and validity both (:389). The fetch is direct by name, one round
  trip. IPNS keeps the TTL, a re-check hint (:165), apart from the validity;
  this design keeps REACH-MODEL's single expiry, inside which a re-fetch costs
  nothing (`.planning/REACH-MODEL.md:702`). The 10 KiB figure is read from the
  pin at `:254-255`; FD-118 registers the pin and its row does not state the
  limit. The one published lifetime the pin carries is IPNS's DHT window,
  *"expiration time set to within 48 hours after publication"*, since DHT
  peers keep records no longer (IPNSREC:154).
- **TUF**, pinned by FD-72 (`records/findings.md:2742`, its freshness surface
  at `:2754`, `TUFSPEC`): fast-forward, freeze and rollback as named attacks
  (TUFSPEC:168-177, :179-180, :189-191); *"Clients MUST NOT replace a metadata
  file with a version number less than the one currently trusted"*
  (:726-727) and *"MUST NOT trust an expired file"* (:732-734); at an equal
  version the new file is discarded, since its content should not differ
  (:1405-1410); a fast-forward is recovered only by rotating the keys
  (:1368-1374). The timestamp file is fetched *"up to X number of bytes
  (because the size is unknown)"* (:1382-1385) and lists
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
- **Lifetimes, pinned by FD-243** (`records/findings.md:6866`): PEP 458 has
  TUF's timestamp and snapshot expire in one day (PEP458:597-599), boxo's IPNS
  default is 48 hours (BOXOIPNSDEF:10), and no surveyed system refuses a record
  for expiring too far ahead. `signpost-life-limit`'s 86400 s is PEP 458's
  figure; the cap and the floor's drop at expiry are this design's own.

## 3. The delta

Nothing of the signpost exists in text or code. Subtracting §2:

1. **The signpost value.** No record, layout, encoder or decoder. Its
   `holdings` field is a whole `Mark` (step 3 asks by it, and `E391`'s asker
   needs its size), and no wire form of a whole `Mark` exists.
2. **The check of REACH-MODEL's step 3.** `mark-check` (`E385`) compares a key with a party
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
  an edit of an audited element's face, not an append: `ReachVerb`'s data
  gains three arms, `reach-verb`'s kind test admits 3 and 4 (E391 SPEC
  `:191`, `:199`), every `case` over `ReachVerb` in `E391`'s caller paths and
  judge reads the new arms, and gate row D1 (`:445`) moves for bytes 3 and 4.
  *Forbids:* a second reader of one payload.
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

- **D-in.** A field `holdings-summary (Maybe (Mark mark-crypto-form))`, `none` until a party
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
  one-step routes. *Costs:* about 25 lines appended after `E381` lands. ⚑ *Since SN-42: `E381` writes it over `hop-table-way-any`, the party selecting `w-peer`, and nothing is appended (§11).*
- **R2. The caller builds the route.** *Costs:* every caller re-reads
  `peers-heard` and `joined`, which only `hop-table.chiral` cases (E381 SPEC
  `:80`); it cannot.

## 5. The call

- **Chosen:** S3, F2, E1, C1, H2, D-in, R1. S3 because Fork A's figure rules
  out S1 under requirement 5, and S3 keeps `E391`'s own-mark bound and its
  mark check where S2 gives both up for one round trip. F2 because the floor
  is the mechanism `SN33` upgrades in place (requirement 5), and only F2
  bounds the fast-forward pin, which `SN33` still meets on a stolen key.
  E1 keeps TUF's outcome and names the refusal (decision 7). C1 by Shard 4's one-decoder rule. H2 because the floors
  are not read by the router. D-in because `:817` does not reach the field.
  R1 because R2 is unwritable.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the fourth verb answers | RESOLVED: S3, the mark of the signpost the holder serves; the bytes come by `E391`'s ask on the link that answered | §4 Fork A's figure; requirement 5 (`docs/arcs/shrednet-arc.md:156-159`); TUFSPEC:466-468, :1428-1439. REACH-MODEL's steps 1 and 2 (`.planning/REACH-MODEL.md:687-688`) become two asks, kind 3 for the mark and then `E391`'s ask for the bytes; step 3 (`:689`) is unchanged, and the re-fetch of an expired signpost (`:703`, *"one ask"*) costs the same two whenever the mark changed |
| 2 | The signpost's layout | RESOLVED: little-endian; `sequence` 8 B below 2^63; `expiry` 8 B signed seconds on the instant's scale; `holdings` a 34 B wire mark; a tag byte (0 or 1) and 34 B, the summary's wire mark or zeros; a 2 B key length, at least 1, and the key; a 2 B signature length and the signature. Length exactly `89 + kl + sl`, at most `signpost-size-limit`. Fixed fields first, the two variable ones last | E354's rule that every field has one encoding and padding is zero (`docs/banks/attack-position.md:335`); the party digest is not carried, since the key determines it (`records/author-calls.md:793`) |
| 3 | The wire mark | RESOLVED: 34 B, byte 0 the algorithm (1, FNV-1a-64), bytes 1 to 24 the digest under `mark-digest-of`'s rule, 25 to 32 the size below 2^63, byte 33 the chunking (1, whole); `enc-mark` and `dec-mark` at `mark-crypto-form`, appended to `mark.chiral` | only `mark.chiral` cases an algorithm or chunking arm (E385 SPEC `:182-183`); E394's append is the precedent (`E394` SPEC `:167-200`) |
| 4 | A digest at the party part | RESOLVED: `party-digest-of`, `mark-digest-of`'s test answered at `party-crypto-form`, appended to `mark.chiral`. No parse generic in the index, which would let a caller read an insecure digest at any index. The appended text repeats no needle of `E385`'s mutants (K2's `(case (mark-tail-zero-from b mark-word-width)` among them), as `E394`'s append carries none (`E394` SPEC `:171-172`); calling `mark-digest-of` and re-wrapping its bytes is one spelling that keeps the test in one place | E385 SPEC `:265`, `:269`, its K2 (`:467`); `E394` SPEC `:68`, the needle count `tools/test/route.sh:46-54`; `CK64` (`docs/arcs/checker-core-arc.md:682`) |
| 5 | The size ceiling | RESOLVED: `signpost-size-limit` 10240, IPNS's record limit, checked on the answered mark's size before any fetch and on the bytes before the decode; `SN33` may raise it in the producer, and must at SLH-DSA's shape, tens of kilobytes (`docs/arcs/crypto-primitives-arc.md:210`) | IPNSREC:254-255, :410, a size IPNS implementations MUST support, records over it MAY be ignored (:257) |
| 6 | The check, REACH-MODEL's step 3 | RESOLVED, in order: decode; `mark-check` of the asker's party mark against the key, any verdict but `mc-held` refused; the signature length 0 at `insecure`, a non-empty one refused, so a signed signpost never reads as an insecure one; `expiry` at or below `now` refused; `expiry - now` above `signpost-life-limit` refused; then the floor (decision 7) | `.planning/REACH-MODEL.md:689`; Shard 4's weaker-form row (`docs/banks/attack-position.md:349`). The far refusal has no published precedent: IPNS, boxo, TUF and DNSSEC refuse only the expired, and IPNS's own vectors run 100 years (IPNSREC:443; FD-243, `records/findings.md:6866`). It stays because decision 7 drops a floor at its signpost's expiry, so without the cap a pin lasts as long as the expiry its forger writes, and in the `insecure` form anyone writes one; likewise a forged signpost an asker meets first stays current only until a capped expiry. None of the four needs a cap: none drops its floor at expiry, and each authenticates the signer. Its cost is that a party that does not republish within the limit is unreachable by its mark, which IPNS's DHT imposes at 48 hours anyway (IPNSREC:154) |
| 7 | The floor | RESOLVED: F2 and E1. Per party digest, the current signpost and its mark; an entry whose expiry is at or below `now` is dropped first. Lower sequence refused (older, naming the floor's); equal sequence with another mark refused (split); equal and same mark answered current; higher replaces. Room `signpost-seen-room` 256; when full, the entry expiring soonest is evicted, a tie to the lower party digest under `mark-digest-cmp` | TUFSPEC:726-727, :732-734, :1405-1410; `peers-heard-room` 256 is the precedent (E381 SPEC `:192`). Weighed against FD-243 (`records/findings.md:6866`), where TUF keeps its floor past the trusted file's expiry, on disk, and clears it only on key rotation (TUFSPEC:1423, :1370): the drop at expiry stays. For a publisher whose expiries never decrease (IPNSREC:389), every signpost older than the dropped one has itself expired, so the drop reopens no rollback, and only eviction and restart do. A floor kept past expiry would let a forged sequence of 2^63-1, which anyone writes at `insecure`, pin the party until eviction, which an asker of fewer than 256 parties never reaches; that is F1, and no rotation recovers it, a new key being a new party (decision 19). Expired entries would also hold the room, and soonest-expiry eviction takes them first, handing the slot back to the same rollback. At a tie, E1 keeps TUF's outcome, the trusted signpost staying (TUFSPEC:1406), and names the refusal split where TUF discards quietly. IPNS's resolve by later validity then bytes (BOXOIPNSREC:699, BOXOIPNSVAL:248) is refused: it hands a tie to whoever writes the later expiry or the larger bytes, which at `insecure` is any forger, and under `SN33` two signatures at one sequence are evidence the key signed both, which a quiet resolve hides |
| 8 | `signpost-life-limit` | RESOLVED: 86400 s, a def. The standing rule makes the canonical value the most hardened (`records/author-calls.md:605`, `:612`), which here is the shorter cap, since the cap bounds the freeze and fast-forward windows (§The position); a profile's override is a def change, as `E347`'s beat values (`docs/arcs/shrednet-arc.md:175`). The figure is PEP 458's one day for TUF's timestamp and snapshot, the online roles re-signed by a program as a signpost is, chosen for daily mirror sync and skewed client clocks (PEP458:597-599), and half of boxo's 48-hour IPNS default (BOXOIPNSDEF:10), inside IPNS's DHT window (IPNSREC:154); FD-243 (`records/findings.md:6866`). DNSSEC's few-day minimum is for human signers (RFC6781:2703), which a profile overrides by this def. ⚑ *Said until 2026-11-22: provisional, derived from no pin; FD-243 pins the one-day figure* | sizing, not a call |
| 9 | The clock | DEFERRED(`clock/TI1`): every def that compares an expiry takes `now`, signed seconds from 0001-01-01 UTC, from the caller, and the gate passes chosen instants. That wall instant is a separate argument from the monotonic milliseconds `E391`'s asker takes for its own bound (E391 SPEC `:85`): the signpost asker's re-ask and expiry of its kind-3 entries read the monotonic one, and only the expiry tests read the wall one. Until `TI1` no program can read a wall instant (`lib/ports/clock.port:8`), so the walk runs on the gate's instants. The read and its trust state are `TI1`'s (`docs/arcs/clock-arc.md:146`; `docs/banks/time.md:122-123`) | the modules stay pure, as `E391`'s take `now` (E391 SPEC §2 row, `:85`) |
| 10 | Who may serve | RESOLVED: `signpost-serve` alone puts a signpost in a node's served floor and its bytes in `held` (`hop-table-hold`); checking one as an asker serves nothing. The party served is `party-of` the signpost's own key, so nothing is served under another party's mark. A party publishes by `signpost-enc` then `signpost-serve` | holding is the program's act, as `hop-table-hold` is (E381 SPEC `:243-248`) |
| 11 | Asking several holders | RESOLVED: the asker keys its entries by party digest and link, so one party may be asked on several routes at once; answers land independently and the floor keeps the highest. This is REACH-MODEL's *"asking several peers bounds it better"* (`:727-729`) as the caller's choice | |
| 12 | The fourth verb's codec | RESOLVED: C1. Kind 3: the party digest, offset and tail zero; `reach-ask-signpost (party (MarkDigest party-crypto-form))`. Kind 4: the party digest, offset zero, the signpost's wire mark at 33 to 66, the rest zero; `reach-give-signpost (party …) (signpost (Mark mark-crypto-form))`. One refusal arm added, `reach-mark`, for a wire mark `dec-mark` refuses. 67 B, inside the radio row's 256 | E391 SPEC `:185-216`, built by `E391` itself (revisit SN-34, `docs/arcs/parts/shrednet-SN17.md` §14, R2; `E391` SPEC §9 at `:726-908`): the two arms and `reach-mark` in `ReachVerb` (`:189-191`), the kind test admitting 1 to 4 (`:199`), the encoders `enc-ask-signpost` and `enc-give-signpost`, and gate row D1 (`:445`) reading kind 3 as `reach-ask-signpost` and kind 4 as `reach-mark` at `E391`'s own landing, with decisions 3 and 4's defs appended to `mark.chiral` in its Step 2a. This element imports `reach-verb.chiral` and `mark.chiral` whole and writes into neither. ⚑ *Said until 2026-11-22: landed at this element's build after `E391`, editing its data and `reach-verb` in place and moving D1 in the same commit, `E391`'s SPEC owing a revisit (residue 6)* |
| 13 | The asker's accept rules | RESOLVED, `E391`'s: an answer only from the entry's link at its row (counted otherwise); the bound `E391`'s formula over the link's span (E391 SPEC `:300-302`); at most `asker-room` entries per connection. An answered mark whose size is below 90 or above `signpost-size-limit` is refused, both bounds read from `signpost.chiral`'s defs and never written as literals in the asker, so a layout change under `SN33` stays in the producing module (requirement 5); one equal to the floor's current mark for that party needs no fetch | E391 SPEC `:283-299` |
| 14 | Joining the two asks | RESOLVED: the asker records each answered mark against its party; `signpost-landed` takes `E391`'s `AskerView`, finds the party by the view's digest, and runs the check; an `asker-expired` mark drops its record. The caller puts the fetch with `E391`'s `asker-put` on the answering link | the caller composes roles, as for `E391` (E391 SPEC `:81`) |
| 15 | The holder | RESOLVED: answers kind 3 from its served floor on the heard link at the ask's row; silent on a miss and on an entry at or past its expiry; never answers from what it checked as an asker | E391 SPEC `:321-330` |
| 16 | Step 0 | RESOLVED: R1, `hop-table-route-party` in `E381`'s module, written by `E381` over `hop-table-way-any`, serving `w-peer` only for the party asked; this element calls it and appends nothing (⚑ said until 2026-11-22: appended to `hop-table.chiral` after `E381` lands; SN-42, §11) | E381 SPEC `:209-228`, §9 `:639-691` |
| 17 | The summary's mark | RESOLVED: D-in, `holdings-summary (Maybe (Mark mark-crypto-form))`, the binder `SN20` named (`docs/arcs/parts/shrednet-SN20.md:314`). `SN20` is no dependency: the field reads `none` until it builds | `records/author-calls.md:817` asks a default, not the field |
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
- Appends: none (⚑ said until 2026-11-22: `hop-table-route-party` to `hop-table.chiral`; it is `E381`'s since SN-42, §11).
  `E391` builds `enc-mark`, `dec-mark` and `party-digest-of` into `mark.chiral`
  (its Step 2a) and kinds 3 and 4, `reach-mark` and their two encoders into
  `reach-verb.chiral` (decision 12); this element imports both and edits neither.

### What the call fixes for other rows

1. `SN33`: fills the signature slot and its check in `signpost.chiral`, raises
   `signpost-size-limit` if the scheme needs it, and moves
   `signpost-crypto-form`; the verb, the roles and the floor do not change.
2. `SN20`: its D1 (`docs/arcs/parts/shrednet-SN20.md:265-270`) lands as the
   `holdings-summary` field; its freshness limit
   (`docs/banks/attack-position.md:501`) becomes this floor.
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
| an index or offset read from the input | 1285 (`:873`) | construction: no signpost field indexes anything; kinds 3 and 4 carry `E391`'s offset bytes and refuse any but zero (decision 12); the two lengths are judged as the length row says |
| a replayed record accepted | 294 (`:254`) | construction while the floor holds the party, limit after: Shard 11's rollback row below |
| decode cost driven by the sender | 400 (`:345`) | construction: decode is linear in at most `signpost-size-limit` bytes, the size refused before the fetch and the bytes before the decode, with no allocation chosen by content; the rate of answers is bounded by the asks the asker chose to put |
| a value read as another kind | 843 (`:678`) | construction: kinds 3 and 4 are their own `ReachVerb` arms; the summary tag selects `none` or `some` of one type, and the signpost's type is fixed by its module, never by a byte |
| a decode branch timed to reveal content | 208 (`:182`) | limit: in the `insecure` form every field is public, the key included, and the digest compared is public; a branch on a secret arrives with `SN33`'s signature check, inside `K9`'s verifier |

### Shard 11, at the asker's floor, the holder's served floor, and the answered-mark record

| class | CWE | held by |
|---|---|---|
| a lookup's cost inflated by chosen keys | 407 (`:352`) | construction: `E27` maps under `mark-digest-cmp`, `O(log n)` with no secret (`:317`) |
| the answer's presence telling the asker what is held | 204 (`:178`), 203 (`:177`) | limit, the reach model's own (`:487`); new here, it tells any adjacent asker which parties this node chose to serve; construction: only `signpost-serve` serves, never a check (decision 10) |
| a rollback to an older, unexpired signpost | 294 (`:254`), 672 (`:573`) | construction while the floor holds the party: refused as older (decision 7); limit after the floor drops the entry, after eviction or after a restart, bounded by `signpost-life-limit`; closed inside the floor's life when a publisher's expiries never decrease (IPNSREC:389), and closed after the drop at expiry too, since every older signpost from such a publisher has itself expired, so eviction and restart are the limit; TUF closes both by a floor persisted past expiry (TUFSPEC:1423), refused here (decision 7). ⚑ *Said until 2026-11-22: the drop at expiry counted among the openings; it opens none for such a publisher* |
| a freeze: a holder serving an old signpost while a newer exists | 672 (`:573`), 613 (`:525`) | limit: undetectable until the old one's expiry, at most `signpost-life-limit` (TUFSPEC:179-180); narrowed by asking several holders (decision 11) |
| a fast-forward: a forged high sequence pinning the party | 1284 (`:872`), 400 (`:345`) | construction: the floor drops at its signpost's expiry and the expiry is capped, so a pin lasts at most `signpost-life-limit`; limit in the `insecure` form, where anyone can forge one; under `SN33` it needs the party's key. TUF recovers a fast-forward by key rotation (TUFSPEC:1370); no party here rotates a key, a new key being a new party (decision 19), so the capped expiry is the one recovery, and no surveyed system has one (FD-243, `records/findings.md:6866`) |
| two signposts at one sequence | 345 (`:303`), 436 (`:376`) | construction: refused as split (decision 7); limit in the `insecure` form, where it proves nothing about the party, and a forgery heard first holds the party until its own expiry while the party's signpost at that sequence is refused as split; under `SN33` it is evidence the key signed both. TUF keeps the trusted file quietly (TUFSPEC:1406) and IPNS resolves by later validity then bytes (BOXOIPNSREC:699, BOXOIPNSVAL:248); this keeps TUF's outcome and names it (decision 7) |
| expiry judged by an untrusted clock | 298 (`:258`), 324 (`:282`) | limit until `clock/TI1`: `now` is the caller's, and a stepped wall clock revives or kills a signpost; the read will carry `err` and `sync` for the consumer that needs trust to match on (`docs/banks/time.md:122-123`) |
| the floor's room exhausted | 770 (`:622`) | construction: 256 entries, the soonest expiry evicted; an asker fills it only with parties it chose to ask; a forged entry at the cap outlasts honest ones in that order, its pin still capped |
| lookup time revealing a key or its presence | 208 (`:182`) | limit: the keys are party digests, public, and `E27`'s map is not constant time; nothing secret keys a floor |
| an order drawn from hash order | none, the determinism debt Shard 11 names (`:320`) | construction: `E27`'s order is `mark-digest-cmp`'s, and eviction's tie goes to the lower digest (decision 7) |
| one answer drawing a fetch many times its size | 406 (`:351`), 405 (`:350`) | construction: the answered size capped at 10240 before the fetch (decision 13); the fetch is `E391`'s, one part per ask |
| a signpost served under another party's mark | 639 (`:544`), 290 (`:251`) | construction: the served party is `party-of` the signpost's key (decision 10), and the asker checks the key against its own party mark (decision 6) |

Classes [[bug-classes]] lacks: the fast-forward pin (a version raised to block
every later one) and equivocation at one sequence; `bug-classes.md:496` holds
replay and stale state only.

## 6. The mint packet

- **Elements:** one. The holder's `signpost-serve` runs the asker's check
  against its served floor, and the walk that gates requirement 4 needs the
  value and both roles over the verb; splitting them would put the check's
  rules under two gates. `hop-table-route-party` lands in `E381`'s module at
  `E381`'s own build (⚑ at this element's build until SN-42, §11); the wire mark, the party digest
  and kinds 3 and 4 land at `E391`'s build (decision 12, revisit SN-34).
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E385`, `E394` and `E391` (each writes `mark.chiral`,
  `E391` also `reach-verb.chiral`), `E341`, `E342`, `E357` and `E381`. `E397` is
  not needed: the walk is adjacent hops only.
- **Catalog row:**
  `| E<NN> | **The signpost and the fourth verb: a party's current signpost asked for by its party mark, answered with the signpost's mark, fetched by mark, checked against the party mark, and held fresh by expiry and the highest sequence seen.** lib/protocol/shrednet/signpost.chiral, CryptoForm first per E341: Signpost (key, holdings, holdings-summary, sequence, expiry, signature), its 89 B fixed layout with the key and signature length-prefixed last and 10240 B at most, signpost-check (key by mark-check, signature empty at insecure, expiry strict, an 86400 s cap, then the floor: older refused, split refused at an equal sequence, higher replaces, entries dropped at their expiry, 256 entries evicting the soonest); signpost-asker.chiral and signpost-holder.chiral on E391's patterns; calls E381's hop-table-route-party; imports kinds 3 and 4, reach-mark and their encoders from E391's reach-verb.chiral, and enc-mark, dec-mark and party-digest-of, which E391 appends to mark.chiral | primitive | FD-118: IPNS's record, named by its key's hash, a 10 KiB limit checked before the parse, sequence and validity (IPNSREC); FD-72: TUF's timestamp naming the snapshot by hash and size, and its rollback, freeze and fast-forward attacks (TUFSPEC); FD-243: 86400 s as PEP 458's one-day timestamp expiry and half of boxo's 48-hour IPNS default (PEP458, BOXOIPNSDEF), the reader-side cap and the floor's drop at expiry SN21's own, with no published precedent | internal | requirements 4 and 5 of the shrednet arc: the public walk of .planning/SHREDNET-WALKTHROUGH.md:84-95, R23 (.planning/REACH-MODEL.md:773), and the pointer layer shrednet/SN33 signs in place | SH |`
- **Ledger row:**
  `| E<NN> | signpost | design | the signpost and the fourth verb: Signpost, signpost-enc, signpost-dec, SignpostSeen, signpost-check, signpost-current and signpost-crypto-form in lib/protocol/shrednet/signpost.chiral; the signpost asker in signpost-asker.chiral and the served floor and signpost-serve in signpost-holder.chiral; E381's hop-table-route-party called; reach-ask-signpost, reach-give-signpost, reach-mark and enc-mark, dec-mark, party-digest-of imported, E391's builds | shrednet/SN21, E385, E394, E391, E381, E357, E354, E347, E341, E342, shrednet/SN20, shrednet/SN22, shrednet/SN33, clock/TI1, enforcement/N54 | SH |`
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
  the soonest, a tie to the lower digest; V1 to V3 none here: kinds 3 and 4's golden bytes and
  refusals are `E391`'s rows C3, C4, D7 and D8, kinds 1 and 2 its base set (decision 12); A1 an answer from
  another link or row counted and not taken; A2 an answered mark above the
  ceiling refused; A3 a mark equal to the current needs no fetch; H1 the
  holder silent on a miss and on an expired entry; H2 a checked signpost not
  served until `signpost-serve`; R1 `E381`'s G16 (⚑ this element's R1 over `w-held`,
  `w-peer`, `w-tether` until SN-42); W1 the walk: three tables over socketpairs, C serves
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
  modules load (⚑ no append since SN-42), each refinement proven or guarded (`E354`'s
  two-guard form, E391 SPEC `:76`); P2 the golden bytes from a script written
  from the layout, never from the codec; P3 W1's timing inside `E391`'s bound
  at the stream and tether spans; P4 none here: kinds 3 and 4 and the mark
  appends are `E391`'s, probed by its P9 to P11 (`E391` SPEC §9), and no
  `E391` needle or red set moves at this element's build; P5 `E381`'s Phase 180
  unmoved, this element appending to neither module (⚑ after its append until SN-42), G16 its party route, and `E385`'s Phase 174 unmoved,
  this element appending nothing to `mark.chiral`, whose N1 exempt literal reads
  12 after `E391`'s Step 2a (6 in `E385`'s SPEC at `:381-382`, 8 after `E394`'s
  append, `E394` SPEC `:195`); P6 Phases 138 and 139 with the new data and names counted.
- **Size:** about 930 lines (⚑ 950 until SN-42, the append's 25 now `E381`'s), the files less `mark.chiral`, `reach-verb.chiral` and their judges. `signpost.chiral` about 190 (the
  layout's codec 100, the check and floor 90); the asker about 150 and the
  holder about 90 on `E391`'s 220 and 80; no append, the 90 of the mark appends `E391`'s;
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
     seal"); `docs/banks/wire.md:618` ("verifies the signature against the
     seal"); `docs/banks/attack-position.md:501` can cite this element once
     minted.
  3. Answered by FD-243 (`records/findings.md:6866`), revisit SN-35 (§8).
  4. For [[bug-classes]]: the fast-forward pin and equivocation at one
     sequence (§The position).
  5. The bank sections "Shard 4, continued: a length-prefixed record a
     stranger served" and "Shard 11, continued: a freshness floor per party"
     are appended by this run.
  6. Owner SPECs this row's defs land in, each owed a `revisit` before this
     element's SPEC, as `E385`'s revisit SN-25 named `E394`'s appends in its
     §7 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:599`,
     `:708-719`). Revisit SN-34 settled `E391`: it builds kinds 3 and 4,
     `reach-mark` and their encoders, and appends `enc-mark`, `dec-mark` and
     `party-digest-of` to `mark.chiral`, the exempt literal 8 to 12, in its own
     Step 2a. `E385`'s SPEC names `E391` as that appender by its own revisit
     against SN-34. `E381` settled by SN-42: it writes `hop-table-route-party` and its
     Phase 180 rows itself, §11 (⚑ owed until then as this element's append). ⚑ *Said until 2026-11-22: this element wrote the three
     defs and edited `E391`'s data, or `E391` built them, the session's call.*
- **Related:** [[arcs/shrednet-arc]] `SN16` (`E385`), `SN17` (`E391`), `SN18`
  (`E381`), `SN40` (`E394`), `SN1` (`E341`), `SN41` (`E342`), `SN20`, `SN22`,
  `SN28`, `SN33`, `SN44`; [[arcs/clock-arc]] `TI1`.

Every `E#` named here is already minted.

## 7. The DESIGN audit, 2026-11-22

**PASS, 22 fixes, no FLAG.** Run at `f557d0b0` on the bundle of
`pack.py shrednet/SN21 --audit design`, text-level, no compiler and no
`contain.sh`. Not minted here: the session runs the flip.

- **Citation truth.** Every `file:line` in §2 and §5 was read in place, every
  CWE line against `CVCWECSV`, every IPNSREC and TUFSPEC line against its pin.
  FIX: FD-72 opens at `records/findings.md:2742`, `:2754` being its freshness
  row. FIX: TUF's three attacks listed in their lines' order; the
  timestamp fetch at TUFSPEC:1382-1385, the equal-version discard at
  :1405-1410 (in §2, decision 7 and the bank). FIX: the 10 KiB limit at
  IPNSREC:254-255. FIX: §2's bank bullet counts the four Shard 11
  continuations as other rows', this row's own two at `:559-581`. FIX: "step
  3" named as REACH-MODEL's where it means the check, the walkthrough's step
  3 being the index (§2, §3 item 2, decision 6). FIX: the clock row's
  citation, `docs/banks/time.md:122-123`, carries `err` and `sync`, not the
  stepped clock, and now reads so.
- **The two outside figures.** 10240 is read from the IPNSREC pin, which
  FD-118 registers, and no FD row states it; the citation resolves. 86400 is
  pinned nowhere. FIX: the pin does carry one lifetime, IPNS's DHT window of
  48 hours (IPNSREC:154), which §2 said was absent; §2, decision 8 and the
  catalog row now call 86400 provisional, inside that window and derived
  from no pin, implementation defaults owed research (residue 3).
- **Phantom feature.** None. No text under `docs/` or `records/` designs a
  signpost, a fourth verb or a floor; `SN16`, `SN39` and `SN41` name it as
  this row's, and `lib/protocol/shrednet/` does not exist.
- **Shape honesty.** Fork A's S3 checked against SN-11's walk
  (`.planning/REACH-MODEL.md:682-691`): REACH-MODEL's steps 1 and 2 become
  two asks and step 3 stands; `E391`'s asker fetches any size up to its
  2 MiB limit by parts bounded by the asker's own mark (E391 SPEC `:28-32`),
  so `SN33`'s larger signpost changes no verb. FIX: decision 1 states the
  cost against `:703`'s *"one ask"*. FIX: C1 is an edit of `E391`'s
  `ReachVerb` and `reach-verb`, not an append, with every `case` over the data
  and gate row D1 moving. FIX: D-in and decision 17 typed the summary
  `(Mark l)` against the face's `(Mark mark-crypto-form)`; both read the
  face's now.
- **Decision discipline.** Every DEFERRED names an existing roster row
  (`clock/TI1`, `shrednet/SN33`). FIX: decision 8 quoted the `:605`, `:612`
  ruling as "the shorter bound"; it reads "canonical most hardened", which
  the cap's bound on freeze and fast-forward makes the shorter one. FIX:
  decision 9 separates the wall instant from `E391`'s monotonic milliseconds
  and says no program reads a wall instant until `TI1`. FIX: decision 13 reads
  the size bounds from `signpost.chiral`, so a layout change under `SN33`
  stays in the producer (requirement 5). FIX: decision 5 says `SN33` must raise
  the ceiling at SLH-DSA's shape. FIX: decision 7's eviction breaks ties by
  `mark-digest-cmp`, with gate row F5.
- **The appends and `E394`'s precedent.** `E394` appends new defs to
  `mark.chiral` after `E385` lands, moves `E385`'s exempt literal in the same
  commit and repeats none of its mutants' needles; `E385`'s revisit SN-25
  then named those appends in its §7. That covers this row's appends to
  `mark.chiral` and `hop-table.chiral` and the two encoders, and does not cover
  the edit to `E391`'s data and decoder. FIX: decision 4 forbids a repeated
  needle, which `tools/test/route.sh:46-54` refuses, `party-digest-of`
  as drafted copying K2's. FIX: P5's exempt literal starts from `E394`'s 8, not
  `E385`'s 6. FIX: residue 6 names the three owner revisits owed before this
  element's SPEC, `E391`'s returning its SPEC to draft.
- **Mint packet.** Band UNASSIGNED. FIX: the catalog and ledger rows had the
  wrong columns; both now follow `E391`'s and `E394`'s rows (prior art with
  its FD rows, `internal`, the serves column, track `SH`; module key
  `signpost`, title, cites). FIX: the elements note and the face say which
  writes are appends and which an edit.
- **Position sweep.** Shards 4 and 11 checked class by class against the
  bank. FIX: Shard 4 lacked five of the parcel table's classes (1285, 294,
  400, 843, 208), now answered. FIX: Shard 11 gains lookup time and order,
  and two named limits: a forgery at the floor's sequence heard first holds
  the party until its expiry, and a forged entry at the cap outlasts honest
  ones in eviction order. FIX, in the bank's SN21 sections only: Shard 4's
  intro claimed the parcel table answers every other class by the same
  constructions, which three rows do not; the FD-72 line; the split row's
  limit.
- **Prior art.** IPNS and TUF pinned (FD-118, FD-72); implementation
  lifetimes owed and unpinned, moving no call.
- **Tier.** The design cites `.planning/REACH-MODEL.md` and
  `.planning/SHREDNET-WALKTHROUGH.md` as requirement 4 itself does
  (`docs/arcs/shrednet-arc.md:153`); `docs/banks/wire.md` Case 7 and
  `records/shrednet.md` SN-11 stand beside them in §2. Left as found.

## 8. ⚑ Revisit SN-35, 2026-11-22: the lifetimes FD-243 pins

**AMEND**, the shape holding: S3, F2, E1, C1, H2, D-in and R1 stand, and no
def, field, gate row or mutant moves. Trigger: FD-243
(`records/findings.md:6866`), the research residue 3 owed. Status stays
`audited`.

1. **The figure.** 86400 s is PEP 458's one day for TUF's timestamp and
   snapshot (PEP458:597-599) and half of boxo's 48-hour IPNS default
   (BOXOIPNSDEF:10). Decision 8 drops "provisional" and cites both; §2's
   owed-research bullet (`:123-127`) now states the pins; the catalog row's
   prior-art cell, here (`:410`) and in `docs/elements/catalog.md`, names
   FD-243. The ledger row carries no figure and does not move.
2. **The cap.** No surveyed system refuses a record for expiring too far
   ahead. Decision 6 states the gap and keeps the cap on its own argument: the
   floor drops at its signpost's expiry, so a pin lasts as long as the expiry
   a forger writes, and the four systems need no cap because none drops its
   floor at expiry and each authenticates the signer.
3. **The floor past expiry.** TUF's persisted floor, cleared only on key
   rotation (TUFSPEC:1423, :1370), weighed in decision 7 and refused. For a
   publisher whose expiries never decrease the drop at expiry reopens no
   rollback, since every older signpost has itself expired; keeping the floor
   would turn a forged sequence at `insecure` into a pin bounded by room, not
   time, with no rotation to recover it (decision 19), and would spend the 256
   entries on expired floors. The Shard 11 rollback row (`:381`) said the drop
   opened a rollback; it now says eviction and restart are the limit.
4. **The tie.** E1 stays: TUF keeps the trusted file quietly (TUFSPEC:1406),
   IPNS resolves by later validity then bytes (BOXOIPNSREC:699,
   BOXOIPNSVAL:248). SN21 keeps TUF's outcome and names it split; the IPNS
   order is refused because it gives a tie to whoever writes the later expiry
   or larger bytes, and under `SN33` a tie is evidence the key signed both.
   §5's "E1 by IPNS and TUF" (`:263`) and the split row (`:384`) read so.

Prior art: FD-243's four systems, all pinned; its not-consulted list
(Sigstore's and PyPI's deployed expiries, python-tuf, the Mercury paper on
fast-forward) moves no call here. Next step: none owed by this revisit;
`SN33`, when it designs succession under decision 19, meets TUF's
rotation-cleared floor as the published alternative to decision 7's drop.

## 9. ⚑ Revisit SN-37, 2026-11-22: kinds 3 and 4 and the mark appends at `E391`'s build

**AMEND**, the shape holding: S3, F2, E1, C1, H2, D-in and R1 stand, and no
layout, name, refusal, floor rule or role moves. Trigger: SN-34
(`records/shrednet.md`), `shrednet/SN17` §14 (`docs/arcs/parts/shrednet-SN17.md:1101-1207`)
and `E391`'s SPEC §9
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:726-908`).
Status `draft` for a design re-audit of decision 12 and §6.

1. **Who builds the verb's codec.** Residue 6 left open whether this element
   edits kinds 3 and 4 into `E391`'s data after it lands or `E391` builds
   them. SN-34 took R2: `E391` builds `reach-ask-signpost`,
   `reach-give-signpost`, `reach-mark`, the kind test admitting 1 to 4 and
   the encoders `enc-ask-signpost` and `enc-give-signpost`, and its gate row
   D1 reads kinds 3 and 4 at its own landing. Decision 12 (`:282`) keeps C1
   and its layouts and now names that build; the face's appends (`:315-318`)
   read `hop-table-route-party` alone (⚑ none since SN-42, §11).
2. **Who appends to `mark.chiral`.** Decisions 3 and 4 (`:273-274`) stand as
   this design's: the wire mark's layout and the party parse. `E391`'s Step 2a
   appends `enc-mark`, `dec-mark` and `party-digest-of` after `E394`'s text,
   moving `E385`'s N1 exempt literal from 8 to 12 in that commit, since kind
   4's mark test is `dec-mark` and kind 3's digest test `party-digest-of`.
3. **The mint packet.** The elements note (`:398-403`) and build order
   (`:406-408`) read `E391` as the writer of both modules; the catalog and
   ledger rows here (`:410`, `:412`) and in `docs/elements/catalog.md:833` and
   `docs/elements/ledger.md:655` read the kinds and the three defs as
   imported. Gate rows V1 to V3 (`:425-426`) leave this gate: `E391`'s C3, C4,
   D7 and D8 carry kinds 3 and 4's golden bytes and refusals and its base set
   kinds 1 and 2; W1 still drives both kinds end to end. P4 (`:446-448`) is
   `E391`'s P9 to P11; P5 (`:448-452`) keeps `E381`'s Phase 180 and reads
   `E385`'s Phase 174 as unmoved by this element. The size (`:453-455`) loses
   the 90 lines of the two moved appends. Residue 6 (`:475-484`) leaves `E381`
   owed.

Fork C's costs (`:215-220`) and the audit's §7 (`:523-552`) are the fork as
weighed at the audit, an edit of `E391`'s face, and stand as that record.
§2's rows (`:72-73`) are the measurement at `d86212b1`, before `E391`'s SPEC
named the wire mark.

Prior art: SN-34's. Bitswap 1.2.0 took its new kinds into the one message
schema (BITSWAP12:65, :168-171, FD-241 at `records/findings.md:6827`), the
reading `E391`'s build takes; glTF's extension chunks read beside the core
(GLTF2:3085, FD-43 at `records/findings.md:709`) are the second reader C1
refuses. `E394`'s append to `mark.chiral` with its literal move in one commit
(`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200`)
is the tree's precedent for `E391`'s Step 2a. NDN's TLV-TYPE registry and
protobuf's field evolution stay owed `research` (SN17 §14 residue 4).

Lines 1 to 606 still number 606, each edit in place. Next: a `pipeline-audit`
DESIGN re-audit of decision 12 and §6; `E381`'s revisit for
`hop-table-route-party` before this element's SPEC.

## 10. The DESIGN re-audit of §9, 2026-11-22

**PASS, two fixes, no FLAG.** `E402` is already minted, so nothing mints; the
status moves to `audited`. Run at `ef1e8ffb` on the bundle of
`pack.py shrednet/SN21 --audit design`, beside `SN17` §14, `E391`'s SPEC §9
and `E385`'s SPEC §8, each re-audited in the same pass. Text-level, no
compiler and no `contain.sh`. Lines 1 to 658 still number 658, each FIX in
place, so SN-37's citations of `:608-658` hold.

- **Decision 12 against `E391`.** The layouts, the arms and the refusal read
  as `E391` builds them: `ReachVerb`'s two arms and `reach-mark` (its SPEC
  `:189-191`), the kind test 1 to 4 (`:199`), D1 reading kind 3 as
  `reach-ask-signpost` and kind 4 as `reach-mark` (`:445`), the encoders and
  Step 2a in its §9 (`:726-908`). C1 stands as chosen; Fork C's costs and §7
  are the record of the fork as weighed then, as §9 says.
- **The appends.** Decisions 3 and 4 stay this design's, built by `E391`'s
  Step 2a after `E394`'s text: `E385` 6, `E394` 8, `E391` 12, each literal
  move in its appender's commit, none in this element's. The face's appends
  read `hop-table-route-party` alone (⚑ none since SN-42, §11) and the elements note and build order
  agree. Residue 6 leaves `E381` owed, `E385`'s naming of `E391` landed as
  SN-38.
- **Gate and probes.** V1 to V3 map onto `E391`'s C3, C4, D7 and D8 and its
  base set; the wire mark's refusals inside the signpost decode stay D2 here.
  P4 is `E391`'s P9 to P11; P5's literal reads 12 after `E391`, from 6 at
  `E385` SPEC `:381-382` and 8 at `E394` SPEC `:195`. FIX: P1 read "the
  appends load"; one append remains (⚑ none since SN-42, §11).
- **Size.** FIX: the parts listed sum to about 955 lines (190, 150, 90, the
  append 25, the judge 330, the front end 50, eight fixtures of 15, a phase
  line), the 1,045 of the minted packet less the two 45-line appends that
  moved to `E391`; it read 910, which subtracted 90 from the rounded 1,000.
  It now reads about 950.
- **Mint packet.** `docs/elements/catalog.md:833` and
  `docs/elements/ledger.md:655` match §6 word for word.
- **Earlier fixes.** §7's 22 and §8's held where re-read: FD-72 at
  `records/findings.md:2742`, TUFSPEC:1405-1410, IPNSREC:254-255, decision
  4's ban on K2's needle (honoured by `E391` Step 2a, which calls
  `mark-digest-of`), P5 from `E394`'s 8, decision 8's 86400 s on FD-243.
- **Prior art.** SN-34's, pinned: BITSWAP12 and FD-241, GLTF2:3085 and FD-43;
  NDN's TLV-TYPE registry and protobuf's field evolution owed `research`.

Next: `E381`'s revisit for `hop-table-route-party`, then this element's SPEC.

## 11. ⚑ Revisit SN-45, 2026-11-22: step 0 is `E381`'s (SN-42)

⚑ Decision 16 chose R1 and wrote `hop-table-route-party` as this element's
append to `hop-table.chiral`, about 25 lines, after `E381` lands. SN-42
(`records/shrednet.md:386`; `docs/arcs/parts/shrednet-SN18.md` §13
`:1056-1124`; `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md`
§9 `:639-691`) moved it: `E381` writes the bus, tether and peer arms once, in
`hop-table-way-any`, and `hop-table-route-party` folds the ways over it,
skipping `w-held` and serving `w-peer m` only when `mark-digest-same` holds of
the digests of `party-mark k m` and `party-mark k P` (E381 SPEC `:228`).

- **Verdict AMEND**, the artifact side moved. R1 stands as the fork's choice,
  its route in `E381`'s module; the party now selects `w-peer`, where R1's
  text read no request. S3, F2, E1, C1, H2, D-in, every layout, rule,
  refusal and floor, and decision 20's name hold.
- **Written in place**, 700 lines held through `:700`: status `:8` `draft`;
  Fork R's cost `:251`; decision 16 `:286`; the face `:315`; the elements
  note `:402`; the catalog and ledger rows `:410`, `:412`; the gate note
  `:430-431` (R1 is `E381`'s G16); P1 `:443`; P5 `:448-449`; the size
  `:453`, `:455`, about 930 lines; residue 6 `:482-483`; the inline marks in
  §9 `:624` and §10 `:678`, `:685`. §7's audit (`:538-547`) and the "Next"
  lines `:658`, `:700` stand as the record of their runs.
- **The mint packet.** `docs/elements/catalog.md:833` and
  `docs/elements/ledger.md:655` re-spelled with `:410` and `:412`: the row
  calls `E381`'s `hop-table-route-party`. The build order already sets
  `E381` before this element.
- **Gate.** This element's R1, K28 and K29 leave its gate for `E381`'s G16,
  M23 and M5 (M5 now in `hop-table-way-any`, red at G3 and G16); `E381`'s M24
  holds the party match. W1 still walks over the route.
- **Prior art.** SN-42's: none pinned; `records/findings.md` holds no
  `libp2p` or `kademlia` row; libp2p's content and peer routing over one
  table owed `research`.

Next: a `pipeline-audit` DESIGN re-audit of decision 16 and §6 (status
`draft`), after `SN18` §13's.

## 12. The DESIGN re-audit of §11, 2026-11-22

**PASS, no fix, no FLAG.** `E402` is already minted, so nothing mints; the
status moves to `audited`. Run at `7efff067` on the bundle of
`pack.py shrednet/SN21 --audit design`, read against `SN18` §13 and `E381`'s
SPEC §9, both `draft` with their re-audits owed.
Text-level, no compiler and no `contain.sh`. Lines 1 to 736 hold.

- **Citation truth.** SN-42 at `records/shrednet.md:386`; `SN18` §13 at
  `:1056-1124`; `E381` SPEC §9 at `:639-691`, `hop-table-way-any` at `:209`
  and `hop-table-route-party` at `:228`, skipping `w-held` and matching the
  party by `mark-digest-same`; G16 at `:664`, M23 and M24 at `:671-674`, M5 at
  `:382`, red at G3 and G16. Every self-citation in §11's written-in-place
  list (`:8` to `:685`) carries its ⚑.
- **The mint packet.** `:410` and `:412`, with `E402` for `E<NN>`, equal
  `docs/elements/catalog.md:833` and `docs/elements/ledger.md:655` byte for
  byte. P1 counts three modules and P5 no append; the size, 950 less the 25
  now `E381`'s, reads about 930.
- **Shape and decision.** Fork R keeps R1 with its ⚑ (`:251`); decision 16
  cites `E381`'s SPEC, which settles the route. No NEEDS-AUTHOR opened.
- **Position sweep.** Step 0 is no longer a position of this element; the
  route's party match is `E381`'s M24. Shards 4 and 11 stand as swept.
- **Prior art.** SN-42's: `records/findings.md` holds no `libp2p` or
  `kademlia` row, re-grepped; libp2p's content and peer routing over one table
  stays owed `research`.

Next: `pipeline-audit` at SPEC level on `E402`'s SPEC §6.
