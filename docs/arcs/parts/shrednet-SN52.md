---
row: shrednet/SN52
arc: shrednet
title: a signpost liar recorded: `E402`'s signpost whose key fails its party mark is a lie no failed-route record reaches (`SN-62`'s record is written only on a give's `mc-mismatch`, `SN-66`); the signpost path owes the same record or a stated reason it needs none. Found 2026-11-22 by `SN-66` as unhomed residue
kind: law
origin: connect
req: 4
status: draft
updated: 2026-11-22
---

# shrednet/SN52: a signpost liar recorded: `E402`'s signpost whose key fails its party mark is a lie no failed-route record reaches (`SN-62`'s record is written only on a give's `mc-mismatch`, `SN-66`); the signpost path owes the same record or a stated reason it needs none. Found 2026-11-22 by `SN-66` as unhomed residue

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every answer on the signpost path that the asker can prove no
  honest holder of the same build gives reaches the router's failed-route
  record, keyed by what the asker chose to ask, so the route by party stops
  offering that way for that party; and every refusal an honest holder can
  cause stays unrecorded, with the reason stated. A lie the asker cannot
  prove records nothing and is a named limit (§The position).
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], "**Reach by identity,
  under rules.** A party is reached by its identity through hops and by no
  global name" (`docs/arcs/shrednet-arc.md:151-152`). Step 0 of the public walk
  routes a party (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:228`);
  a liar that the route by party offers again on every retry denies the party
  by lying, where `SN18`'s record exists to move the fold past a liar
  (`docs/arcs/parts/shrednet-SN18.md:1558-1563`).
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 on the working tree, text-level, no probe.
`lib/protocol/shrednet/` does not exist, so every shard below is an audited
SPEC or a design, unbuilt.

- **Bank:** [[banks/attack-position]] Shard 11 is swept for this record twice:
  *"a holder whose give failed the check asked again"*
  (`docs/banks/attack-position.md:632`) and the record's own four classes
  (`:634-643`), the forged-part limit among them (`:641`). The signpost's
  floor is swept at `:571-582` and its decode at `:560-569`. `SN51`'s
  call-site classes (`docs/arcs/parts/shrednet-SN51.md:195-217`) are owed to
  the bank and not yet in it (SN51 residue 2). [[banks/wire]] lists the reach
  shards absent (`docs/banks/wire.md:96`). No bank shard holds a record on
  the signpost path.

| what exists | where | rung | reached by |
|---|---|---|---|
| the record: `failed-links (Map I64 (HopFailed v))`, `(data HopFailed ((v CryptoForm)) (hop-failed-all) (hop-failed-marks (marks (Map (MarkDigest v) Unit))))`, room 256, ends with its link, one failure records | E381 SPEC `:171`, `:1145-1152`; `docs/arcs/parts/shrednet-SN18.md:1569-1671` | SPEC re-audited, unbuilt | the three value routers, the route by party |
| the write: `hop-table-fail`, a `(Mark v)`, a `(Route (Hop r))`, the table; link-wide for a one-step `hop-peer` or `hop-tether` route, the asked mark's digest for a bus or a route with onward hops | E381 SPEC `:1172-1196`, the kind at `:1184-1186` | as above | `E391`'s `asker-hear` on `mc-mismatch` (SN-68, `docs/arcs/parts/shrednet-SN17.md:1496-1603`) |
| the read: `hop-route-failed` over a `(Maybe (MarkDigest v))`; `hop-table-route-party` calls `hop-table-way-any` alone, so it reads link-wide records and no set | E381 SPEC `:1153-1160`, `:1169-1171`; design `docs/arcs/parts/shrednet-SN18.md:1704` (*"asks for no value, so a set never reaches it"*) | as above | step 0 |
| the route by party: `w-held` skipped, `w-peer m` only for the party asked, `w-bus` and `w-tether` through `hop-table-way-any` for any party | E381 SPEC `:228` | as above | `E402`'s caller |
| the signpost asker entry holds its route: `SignpostAskedEntry ((r CryptoForm))` with `party`, `route`, `link` | E402 SPEC `:285` | SPEC audited, unbuilt | `signpost-ask`, `signpost-asker-hear` |
| one step only: `signpost-ask` refuses a `hop-held` route and one with onward steps | E402 SPEC `:306-307`; gate A8 `:553` | as above | until `shrednet/SN22` (`docs/arcs/parts/shrednet-SN21.md:330-332`) |
| the answer: `signpost-asker-hear` accepts kind 4 only from the entry's link at its row; an answered mark outside `[signpost-size-least, signpost-size-limit]` adds to `size` and is dropped (A2); else the mark is recorded in `answered (Map (MarkDigest mark-crypto-form) (Party party-crypto-form))` and `signpost-heard-fetch` hands the caller the party, the mark and the entry's route | E402 SPEC `:289`, `:322-337`; gate A2 `:547` | as above | the caller, which puts the fetch with `E391`'s `asker-put` on that route (`:336-337`) |
| the fetch's own lie: bytes that fail the answered mark end `mc-mismatch` in `E391`'s asker, which reports to `hop-table-fail` with the entry's mark and route | `docs/arcs/parts/shrednet-SN17.md:1514-1560`; `docs/arcs/parts/shrednet-SN51.md:153-193` | designed, carried into E391's SPEC | covered: SN52 does not re-home it |
| the verdict: `signpost-landed` takes the `AskerView`, the floor and the record, no table and no route; `mc-held` runs `signpost-check` and answers `signpost-landed-checked` with the verdict | E402 SPEC `:343-348` | as above | the caller |
| the verdict's arms: `current`, `key (MarkChecked party-crypto-form)`, `signed`, `expired`, `far`, `older`, `split`, `unread (SignpostRefused l)`; the key test is `mark-check` of the asked party's mark against the key, size first, then the digest | E402 SPEC `:198-204`, `:251-256`; E385's order cited at E402 SPEC §2 row 1 | as above | gate K1 `:537` already builds both a differing digest and a same-digest key of another length |
| what an honest holder serves: `signpost-serve` alone, the party `party-of` the decoded key, the judge's verdict current, the bytes held by `hop-table-hold`; `signpost-holder-hear` answers kind 3 from `served` at the asked digest, silent on a miss and on an expired entry | E402 SPEC `:376-394`; design decisions 10 and 15 (`docs/arcs/parts/shrednet-SN21.md:280`, `:285`) | as above | |
| the placement rule: the record is the router's, a caller skipping a way itself *"puts the rule in every caller"* | `docs/arcs/parts/shrednet-SN17.md:1317-1324` | settled | |
| the canonical setting is the most hardened | `records/author-calls.md:605`, `:612` | ruled | |
| unrequested data: dropped and counted, no ban, as in all three surveyed systems | `docs/banks/attack-position.md:629-630` | settled | |

### Prior art

The fork is what a client does when a small record names a larger one by
hash, the larger one passes that hash, and it is still wrong. TUF fetches the
snapshot by the hash the timestamp listed and on a mismatch discards it,
aborts and reports (TUFSPEC:1439-1446), and requires that *"A repository mirror
cannot prevent updates from good mirrors"* (TUFSPEC:182-183), pinned by FD-72
(`records/findings.md:2742`). TUF signs the timestamp, so a mirror cannot
name the wrong snapshot; the `insecure` signpost answer is unsigned until
`SN33`, so the holder's answer itself carries the lie. libtorrent penalizes
the peers that sent a piece that failed its hash, banning a sole sender
(LTTORRENT:4755-4774), pinned by FD-249 (`records/findings.md:6945`), the
precedent `SN18` §19 already follows. A query of `records/findings.md` for
`lame deleg`, `bad mirror`, `malicious mirror` and `penaliz` matched nothing
on point (FD-250 at `:6958` is route flap damping, a penalty on withdrawals,
not on lies). How IPNS resolvers treat a peer that served a record whose key
does not hash to the name is unsought; no claim leans on it.

## 3. The delta

Subtracting §2: the fetch of the signpost's bytes already records through
`E391` (SN-68). Missing:

1. **A lie that passes the fetch.** The holder answers kind 4 with a mark of
   bytes that are no valid signpost of the asked party, and those bytes pass
   `mark-check` against that mark. `signpost-landed` judges them and writes
   nothing: it holds no route and no table (E402 SPEC `:343-348`).
2. **A lie before any fetch.** An answered mark outside the signpost's size
   bounds (A2) is dropped and counted (E402 SPEC `:327-329`), and nothing
   records it.
3. **A key for the record.** On a bus the record is per key
   (`docs/arcs/parts/shrednet-SN18.md:1597-1601`). The only mark on hand is
   the answered one, which the liar chose, and `hop-table-route-party` reads
   no set (E381 SPEC `:1169-1171`). No key the asker chose, the party, has a
   place in `HopFailed`.
4. **Which refusals are lies.** No text sorts `SignpostChecked`'s arms into
   those an honest holder can and cannot cause. In particular the `key` arm
   holds two cases: a key whose party digest differs from the asked one, and
   a key of the asked digest at another length, an FNV-1a-64 collision (gate
   K1's second and third cases, E402 SPEC `:537`).

**Verdict:** a real delta of four. Every substrate is an audited SPEC.

**Which refusals an honest holder of the same build can cause**, read from
§2's serve path:

| answer or verdict | an honest holder | so |
|---|---|---|
| answered size below 90 or above 10240 (A2) | never: it answers the mark of bytes `signpost-dec` accepted (E402 SPEC `:376-384`, `:222-238`) | a lie |
| `unread` | never: `signpost-serve` decodes first | a lie |
| `signed` at `insecure` | never: `signpost-enc` and the judge refuse one (E402 SPEC `:213-215`, `:254-255`) | a lie |
| `key`, the key's party digest differing from the asked digest | never: `served` is keyed by `party-of` the key's digest and answered at the asked digest | a lie |
| `key`, the same party digest at another key length | yes: a third party publishes a key colliding with the asked party's digest, an honest node serves it and its entry takes that digest; FNV-1a-64 is public and weak | not a lie by the holder |
| `expired`, `far` | yes: the holder judges by its own wall clock and the asker by its own (design decision 9, `docs/arcs/parts/shrednet-SN21.md:279`) | not a lie |
| `older` | yes: an honest cache serves what it took until that expires (the freeze row, `docs/arcs/parts/shrednet-SN21.md:382`) | not a lie |
| `split` | yes: a forgery heard first from elsewhere holds the floor, and the party's own signpost at that sequence is then refused (`docs/arcs/parts/shrednet-SN21.md:384`) | not a lie by the holder |
| an answer from another link or row, a malformed kind 4 (`reach-mark`) | no entry ties it to an ask | unrequested data, counted (bank `:629`) |

## 4. The shapes

Two forks. Fork S is where the record comes from and how it is keyed; the
tree does not settle it, since `E381`'s face takes a mark and a signpost is
about a party. Fork K is which of the `key` arm's two cases record.

### Fork S, Shape A: no record
- **Form:** the signpost path writes nothing; the lie is counted where it is
  refused, as A2 counts today.
- **Costs:** the fold is stateless (`docs/arcs/parts/shrednet-SN18.md:1560-1563`),
  so the route by party offers the liar's way first on every retry, and each
  retry can cost the asker a fetch up to `signpost-size-limit` and a decode,
  where a dropping holder costs a kind-3 exchange and a timeout. The liar
  gains a denial of the party and a cost on the asker that dropping does not
  give it.
- **Forbids:** nothing. The stated reason the row asks for does not exist:
  every lie in §3's table is provable at the asker.

### Fork S, Shape B: `E381`'s face as it stands, the answered mark passed
- **Form:** `signpost-landed` and `signpost-asker-hear` call `hop-table-fail`
  with the answered mark and the entry's route.
- **Costs:** on a one-step stream or tether route the record is link-wide and
  right. On a bus it is per mark, and the mark is the liar's choice: a liar
  answering a fresh mark each time leaves one dead record per lie, none ever
  matching again, each spending the room
  (`docs/arcs/parts/shrednet-SN18.md:1646-1659`), while
  `hop-table-route-party` reads no set and offers the bus for the party on
  the next retry. A liar answering the mark of a real value the bus serves
  makes the record deny the bus for that value. That denial is inside a bus
  liar's reach already, since it can poison that value's own fetch (SN18
  §19 item 2), so it adds no reach; it adds no protection either.
- **Forbids:** nothing; the bus half is overhead.

### Fork S, Shape C: the face as it stands, one-step stream and tether only
- **Form:** Shape B for `hop-peer` and `hop-tether` routes; a bus route
  records nothing, the reason stated.
- **Costs:** no change to `E381`. A bus liar stays first for the party on
  every retry, the denial Shape A leaves, on one arm.
- **Forbids:** a record on the bus, which SN18 §19 gives every other bus lie
  for the asked key.

### Fork S, Shape D: a record keyed by the party, in `E381`, called from `E402`'s asker
- **Form:** `HopFailed`'s set arm holds a second set, party digests at the
  table's `k`; a new write, `hop-table-fail-party`, takes a `(Party k)` in
  place of the mark and keeps every other rule of `hop-table-fail` (the
  held hop, the link and arm test, the drop, the kind by the route, the
  room); a pure read, `hop-route-failed-party`, which `hop-table-route-party`
  applies to each route it would answer. The value routers read no party
  set. `E402`'s asker calls the write at both lie points with the entry's
  route.
- **Costs:** an addition to `E381`'s audited face: a type parameter on
  `HopFailed`, one field on its set arm, two defs, one test in the route by
  party, its gate rows. A revisit of `SN18` and of `E381`'s SPEC.
- **Forbids:** a record keyed by anything the answering holder chose. The
  key is the party, which the asker chose, so the room holds at most one
  party entry per party the asker asked over that bus.

### Fork S, Shape E: a deny list in the signpost asker
- **Form:** `SignpostAsked` keeps the parties and links that lied, and the
  asker or its caller skips those routes.
- **Costs:** a second record beside the router's, read by a caller rule.
  `SN17` §16 placed the record in the router for this reason
  (`docs/arcs/parts/shrednet-SN17.md:1317-1324`), and the asker keeps nothing
  past an entry's life (`:1525-1527`).
- **Forbids:** nothing it should.

### Fork K: the `key` arm
- **K1.** Every `key` verdict records. *Costs:* a third party that publishes
  a key colliding with the asked party's FNV-1a-64 digest, at another
  length, gets an honest holder that serves it recorded: a denial of an
  honest neighbour by a far party, the class `SN18` §19 item 2 refused for a
  route of several hops (CWE 346).
- **K2.** Record only a `key` verdict whose key's party digest differs from
  the asked digest; a same-digest key of another length is a collision and
  records nothing. *Costs:* the judge computes the key's party digest on the
  refusal path and answers the collision as its own arm, one arm added to
  `SignpostChecked`. *Forbids:* a liar escaping by length: any key whose
  digest differs records, whatever its length.
- **K3.** Record only `mc-mismatch`. *Costs:* a liar picks a key of another
  length and is never recorded, since `mark-check` tests the size first.
  *Forbids:* the record, for any liar who reads E385.

## 5. The call

- **Chosen:** Shape D and K2. The record is the router's (SN17 §16), so
  the signpost path writes into `E381`'s table; its key is the party because
  the asker chose the party and the holder chose the mark, and SN18 §19
  keys a bus record by what was asked (`docs/arcs/parts/shrednet-SN18.md:1597-1601`).
  On a one-step stream or tether the party write records link-wide exactly
  as `hop-table-fail` does, so the two writes differ only on the set arm.
  K2 records every lie an honest holder cannot tell and nothing a third
  party can plant. The call is `SN51`'s Shape B carried to the second asker:
  the asker that judges is the asker that reports, at the one place every
  signpost answer passes, as libtorrent's verifier reports its own failed
  piece (`docs/arcs/parts/shrednet-SN17.md:1576-1583`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the signpost path owe a record | RESOLVED: yes, for four answers: A2, `unread`, `signed`, and `key` with a differing digest | §3's table: an honest holder of the same build gives none of them; Shape A leaves the liar first in a stateless fold (`docs/arcs/parts/shrednet-SN18.md:1560-1563`); `records/author-calls.md:605`, `:612`, the canonical setting the most hardened |
| 2 | Which refusals stay unrecorded | RESOLVED: `expired`, `far`, `older`, `split`, the collision, answers no entry claims, and an entry ended by `signpost-asker-expire` | §3's table: each can come from an honest holder (clocks, caches, a forgery elsewhere, a planted collision) or from no attributable ask; a silent holder failed no check, `SN17` decision 10 (`docs/arcs/parts/shrednet-SN17.md:1545`) |
| 3 | The key | RESOLVED: the asked party's digest, a `(MarkDigest k)` at the table's `k`, which `E402`'s tables fix at `party-crypto-form` (E402 SPEC `:303`, `:374`) | the asker's own choice; the answered mark is the holder's and makes Shape B's dead records. The two digests stay in two typed sets, since the party mark is the mark of the key's bytes (`records/author-calls.md:793`) and one set would deny the key's bytes as a value |
| 4 | The kind by the route | RESOLVED: `hop-table-fail`'s step 4 unchanged: a one-step `hop-peer` or `hop-tether` route link-wide, a `hop-bus` route or one with onward hops in the party set | `docs/arcs/parts/shrednet-SN18.md:1586-1601`; E381 SPEC `:1184-1186`. `signpost-ask` refuses onward hops today (E402 SPEC `:307`), so the several-hop case waits on `shrednet/SN22` and needs nothing new then |
| 5 | Who reads the party set | RESOLVED: `hop-table-route-party` alone, testing each route it would answer, a recorded one answering `none` with the fold going on | a party lie says nothing about the bus's values; the value routers keep reading link-wide records and mark sets (E381 SPEC `:1161-1171`) |
| 6 | The room, the drop, the end, the relink | RESOLVED: `hop-table-fail`'s: a party entry counts one in `hop-fail-room`; a link-wide record over a link holding sets frees both sets' sizes; closed links dropped first; a record ends with its link and does not follow a relink | `docs/arcs/parts/shrednet-SN18.md:1602-1659` |
| 7 | Where the calls sit | RESOLVED: `signpost-asker-hear`'s A2 arm, with the entry's route; `signpost-landed`'s `signpost-landed-checked` arm on the three lie verdicts, with the route the answer came on | the route is the kind-3 entry's, whose first link is the link the answer was accepted from (E402 SPEC `:325-326`); the fetch may come from any holder of those bytes, and the lie is in the answer, so the record falls on the answer's route |
| 8 | The route at `signpost-landed` | RESOLVED: `answered` holds the route beside the party, `(Map (MarkDigest mark-crypto-form) (Pair (Party party-crypto-form) (Route (Hop r))))`; it leaves with the record at the landing or at `signpost-asker-ended` | E402 SPEC `:289`, `:349-351`; `SignpostAsked` already takes `r`; `Route` and `Hop` hold no linear field (`docs/arcs/parts/shrednet-SN17.md:1550-1555`) |
| 9 | The table at the two defs | RESOLVED: `signpost-asker-hear` and `signpost-landed` take the table, threaded, at `signpost-ask`'s type, and every result arm carries it back | E402 SPEC `:303`; `E391`'s `asker-hear` takes it the same way (`docs/arcs/parts/shrednet-SN17.md:1515`) |
| 10 | `none` and `full` | RESOLVED: both add to a new counter `unrecorded` on `SignpostAsked`, and the answer to the caller is unchanged | `docs/arcs/parts/shrednet-SN17.md:1556-1560`, `SN51` decision 6 |
| 11 | The collision arm | RESOLVED: K2. `signpost-judge`, when `mark-check` of the asked party's mark against the key answers anything but `mc-held`, compares the digest of `party-of` the key with the asked party's by `mark-digest-same`: equal answers a new arm, `signpost-checked-collides`, and differing answers `signpost-checked-key` as now. The holder's own judge never reaches either, its party being `party-of` the key | E402 SPEC `:251-256`, `:378-379`; gate K1 already builds both cases (`:537`) |
| 12 | A2 on the record | RESOLVED: recorded. The answer dropped stays dropped and the entry still ends at its bound; the record is added | E402 SPEC `:327-329`; `signpost-size-least` and `signpost-size-limit` are read from `signpost.chiral` (design decision 13, `docs/arcs/parts/shrednet-SN21.md:283`) |
| 13 | A threshold or a lapse | DEFERRED(`E381`) | a profile's value inside the write, unbuilt (`docs/arcs/parts/shrednet-SN18.md:1660-1664`) |
| 14 | The lie set after `SN33` | DEFERRED(`shrednet/SN33`) | `SN33` moves `signpost-crypto-form` in place, fills the signature and may raise `signpost-size-limit` (`docs/arcs/parts/shrednet-SN21.md:322-324`): `signed` stops being a lie and an empty signature becomes one, and a key-bound party may let a record follow it across links (`docs/arcs/parts/shrednet-SN18.md:1635-1638`). ⚑ Audit 2026-11-22: `SN33` also owes the transition. The frame names no form and no version (`docs/arcs/parts/shrednet-SN10.md:249`), so while two ends differ an upgraded honest holder's signed signpost, or one above the old limit, is recorded by an asker not yet upgraded, for its link's life (§The position, the skew row) |
| 15 | The collision after `SN32` | DEFERRED(`shrednet/SN32`) | a collision-resistant mark (`docs/arcs/shrednet-arc.md:200`) makes the collides arm unreachable in practice; the arm stays and records nothing |
| 16 | ⚑ Audit 2026-11-22: how long a bus record lives | NEEDS-AUTHOR (`records/author-calls.md:833`) | `E357`'s wake passes over `nl-bus` and a bus link closes only with the table (E357 SPEC `:214`, `:233`), so a party record on the bus lives for the table's life: one member's lie denies P over the bus to every member, past the liar's own view closing. `SN18` §19 item 3 refused a record of that reach for the relink (`docs/arcs/parts/shrednet-SN18.md:1616-1618`, *"a denial of a declared route for the table's life, which outlasts the forger"*). Each member writes only its own pool and reads the others' read-only (E357 SPEC `:1257-1260`), so the answering member is attributable, against `SN18` item 2's premise that a bus cannot tell which member lied (`:1593-1594`); libtorrent penalizes each sending peer and picks the piece again (LTTORRENT:4776, :4812-4854, FD-249) |

⚑ Said until the audit of 2026-11-22: *"No NEEDS-AUTHOR."* Decisions 1 and 2
rest on one principle already applied by `SN18` §19 item 3: a record is right
when it gives no attacker a denial past the link it acted on, and every
recorded answer here is one only the answering link could have sent, short
of a forger on an unsealed link (`SN30`'s limit, carried). On a one-step
stream or tether that holds. On a bus the link outlives every member, so the
principle's two readings part: decision 16.

### The face, for the two SPECs

`E381`, in `hop-table.chiral` (spellings beyond these are the SPEC's, judged
by `E342`):

```
(data HopFailed ((v CryptoForm) (k CryptoForm))
  (hop-failed-all)
  (hop-failed-marks (marks (Map (MarkDigest v) Unit)) (parties (Map (MarkDigest k) Unit))))
; HopTable's field becomes failed-links (Map I64 (HopFailed v k))
```

- `hop-table-fail` unchanged in rule; a new set starts with both maps `mtip`,
  and its count step sums both sets' sizes.
- `hop-table-fail-party`, generic in the seven, a `(Party k)`, a
  `(Route (Hop r))` and the table, answering `HopTableFailR`: `hop-table-fail`'s
  steps 1 to 7 with the key `mark-digest-get k (party-mark k P)` and the
  party set in place of the mark set. One shared inner def over the key's
  kind is the SPEC's choice.
- `hop-route-failed-party`, pure, `failed-links`, a `(MarkDigest k)`, a
  route, to `Bool`: false for a `hop-held` first hop; at the first link true
  for `hop-failed-all` and true when the party set holds the digest.
- `hop-table-route-party` tests each route `hop-table-way-any` answers it
  with `hop-route-failed-party` at P's digest; a recorded route answers
  `none` and the fold goes on.

`E402`, in `signpost-asker.chiral` and `signpost.chiral`:

- `answered` holds `(Pair (Party party-crypto-form) (Route (Hop r)))`;
  `SignpostAsked` gains `unrecorded I64`.
- `signpost-asker-hear` takes the table; its A2 arm calls
  `hop-table-fail-party` with the entry's party and route.
- `signpost-landed` takes the table; on `signpost-landed-checked` with
  `signpost-checked-unread`, `signpost-checked-signed` or
  `signpost-checked-key` it calls `hop-table-fail-party` with the recorded
  party and route; every other verdict and `signpost-landed-refused` call
  nothing.
- `SignpostChecked` gains `(signpost-checked-collides)`, answered by
  `signpost-judge` per decision 11.

### Gate rows, for the two SPECs

`E381` (numbers the SPEC's):

- **P1** a party record over `w-bus`: `hop-table-route-party` for P passes
  the bus by and serves the next way; for Q it serves the bus;
  `hop-table-way` for any mark serves the bus.
- **P2** a party record over a one-step stream or tether route: link-wide;
  the route by party for P and for Q, and `hop-table-way` for any mark,
  answer `none` on that way.
- **P3** a link holding a mark set and a party set takes a link-wide record,
  freeing both; the room counts party entries; a closed link's party entries
  drop first.

Mutants: the party set read by `hop-table-way` (P1, a value denied by a
party lie); the route by party skipping the party test (P1); a bus party
record written link-wide (P1); a one-step party record written to the set
(P2); a party entry left out of the count (P3).

`E402`, two tables over a dialed stream and over a bus, as W1:

- **L1** a fixture holder answers kind 4 with the mark of a signpost whose
  key's party digest differs from P's, the bytes passing the fetch:
  `signpost-checked-key`; `hop-table-route-party` for P then answers `none`
  on that stream way (link-wide); `unrecorded` 0.
- **L2** the same over `w-bus`: the route by party for P passes the bus by,
  for Q serves it, and `hop-table-way` for the answered mark serves it.
- **L3** each other lie records: an answered mark of size 89 and of 10241
  (A2); a mark of bytes that do not decode (`unread`); a signed signpost.
- **L4** nothing recorded: `current`, `expired`, `far`, `older`, `split`;
  a same-digest key at another length answering `signpost-checked-collides`;
  a kind-3 entry ended by its bound; a lie whose answering link closed before
  the landing, answering `unrecorded` 1.

Mutants: the landing call dropped (L1, L2, L3's decode and signed cases);
the A2 call dropped (L3); the call on every verdict (L4); the collision
recorded (L4); `hop-table-fail` with the answered mark in place of the party
(L2: the route by party still serves the bus for P); the route rebuilt from
the entry's link as `hop-peer` (L2: a bus route of another arm answers
`none`, counted).

## The position: Shard 11, at the second asker's report

The position is swept: [[banks/attack-position]] Shard 11 holds the record
(`docs/banks/attack-position.md:634-643`), and `SN51` swept the call site
(`docs/arcs/parts/shrednet-SN51.md:195-217`). This report writes the same
record from a second asker, keyed by a party, on an answer that passed one
check and failed another. Copied rows answer as the source answers; rows
marked new are opened by this path. `lib/protocol/shrednet/` does not exist,
so today's state is absent for every class. CWE lines are `CVCWECSV`'s.

| class | CWE | held by |
|---|---|---|
| a lie detected and never reported, the liar offered again | 390 (`:337`), 799 (`:651`) | construction: the A2 arm and the landing's three lie verdicts make the call; no caller path runs between the verdict and the record; gate L1 to L3 |
| new: a record keyed by a value the liar chose | 807 (`:655`), 639 (`:544`) | construction: the key is the asked party's digest, the asker's choice; the answered mark never reaches the record; gate L2 and its mutant |
| new: a far party planting a colliding key so an honest holder is recorded | 346 (`:304`), 328 (`:286`) | construction: K2, a same-digest key records nothing (`signpost-checked-collides`); gate L4. Limit: the asker still cannot reach the party through that holder while the collision stands, a denial the weak digest gives until `shrednet/SN32` |
| new: an honest refusal recorded: a clock difference, a cache, a forgery heard first from elsewhere | 754 (`:607`), 346 (`:304`) | construction: `expired`, `far`, `older` and `split` record nothing (decision 2); gate L4 |
| a report against a route the answer did not come over | 706 (`:600`) | construction: the route is the kind-3 entry's own, kept in `answered` beside the party, and the answer was accepted only from that route's first link (E402 SPEC `:325-326`); no second map; gate L2's rebuilt-route mutant |
| the route moved between the answer and the landing | 367 (`:322`) | construction: the write records nothing on a first link gone or of another arm (E381 SPEC `:1176-1179`), counted in `unrecorded`; a relinked tether serves unrecorded (`docs/arcs/parts/shrednet-SN18.md:1622-1640`); gate L4 |
| a forged answer from another link or for a party not asked | 345 (`:303`), 346 (`:304`) | construction: dropped and counted before any record (E402 SPEC `:325-326`; bank `:629`) |
| a forged answer on the entry's own link, unsealed | 924 (`:696`), 345 (`:303`) | limit until `shrednet/SN30` seals frames, the bank's row `:641`: on a one-step route the record denies the neighbour every value until its link closes. ⚑ Audit 2026-11-22: on a bus the party record lives as long as the bus link, which is the table's life; NEEDS-AUTHOR, decision 16 |
| ⚑ new, audit 2026-11-22: one bus member's lie denying the party through every honest member, past that member's view | 346 (`:304`), 799 (`:651`) | NEEDS-AUTHOR, decision 16: the record is keyed by the bus link, which closes only with the table (E357 SPEC `:214`, `:233`), while the answering member is attributable by its pool (E357 SPEC `:1257-1260`) |
| ⚑ new, audit 2026-11-22: a lie the asker cannot prove: a signpost forged under the asked party's own key, or a genuine expired or older one replayed | 345 (`:303`), 294 (`:254`) | limit until `shrednet/SN33` signs the signpost: in the `insecure` form anyone can build an unsigned signpost carrying P's key, which judges current, and a replay lands in `expired` or `older`, which an honest holder also gives; nothing records either (`docs/arcs/parts/shrednet-SN21.md:383-384`). The record catches only the lies §3's table proves |
| ⚑ new, audit 2026-11-22: a liar escaping the record by a second preimage of the party's digest at another key length | 328 (`:286`), 346 (`:304`) | limit until `shrednet/SN32`: such a key answers `signpost-checked-collides`, which K2 leaves unrecorded because an honest holder serving a planted collision gives the same answer; FNV-1a-64 is not built to resist a chosen second preimage |
| ⚑ new, audit 2026-11-22: an honest holder of another build recorded as a liar | 436 (`:376`), 754 (`:607`) | limit: the frame names no form and no version (`docs/arcs/parts/shrednet-SN10.md:249`), so the lie set holds only between two ends of one signpost layout. A holder whose `signpost-dec` tests, size bounds or form differ, `SN33`'s in-place upgrade among them (`docs/arcs/parts/shrednet-SN21.md:322-324`), answers `unread`, `signed` or an A2 size honestly and is recorded: link-wide on a one-step route, for that link's life, cleared by a relink. Decision 14 owes `SN33`'s transition |
| one lie reported twice: the fetch's `mc-mismatch` and the landing | 837 (`:673`) | construction: one fetch ends in one view, either `mc-mismatch` (reported by `E391`) or `mc-held` (judged here); a second write of a held record answers recorded, nothing added |
| new: a bus liar steering the asker's fetch to a value's mark, then poisoning it | 345 (`:303`), 807 (`:655`) | limit, no reach added: the fetch's `mc-mismatch` records that mark on the bus through `E391`, a denial the bus liar reaches by poisoning that value's own fetch (`docs/arcs/parts/shrednet-SN18.md:1586-1601`); the signpost record itself never takes the mark |
| reports filling the record room | 770 (`:622`) | the bank's row `:640`; and construction for this path: one party entry per party asked over a link, so a liar cannot grow the room by answering fresh marks |

[[bug-classes]] names neither CWE 807 (a security decision on an input the
attacker controls) nor CWE 328 (a weak hash): grep of
`docs/definitions/bug-classes.md`, 2026-11-22. Named for the register.

## 6. The mint packet

- **Elements:** none new. The row folds into two minted elements: the party
  write and read into `E381` (`shrednet/SN18`), the call sites, the route in
  `answered`, the counter and the collision arm into `E402`
  (`shrednet/SN21`). The two halves constrain each other through one face,
  and both owners are minted; `E402` already builds after `E381` (E402 SPEC
  Step 0, `:119-143`). The roster row's element field names both once the
  revisits land.
- **Band:** none drawn.
- **Catalog rows:** none written. `E381`'s row (`docs/elements/catalog.md:812`)
  and `E402`'s (`:833`) name no record and stand.
- **Ledger rows:** none written. `E381`'s (`docs/elements/ledger.md:634`)
  and `E402`'s (`:655`) stand.
- **Size:** `E381` about 40 lines in `hop-table.chiral` (the type parameter,
  the field, `hop-table-fail-party` sharing `hop-table-fail`'s steps,
  `hop-route-failed-party`, the test in the route by party) and about 50 of
  fixture and judge for P1 to P3 and five mutants. `E402` about 35 lines
  (the pair in `answered`, the table on two defs and their arms, two call
  sites casing three result arms, the counter, the collision arm in the
  judge) and about 60 of fixture and judge for L1 to L4 and six mutants.
  Basis: `SN51`'s 25 lines for one call site and one field in `E391`
  (`docs/arcs/parts/shrednet-SN51.md` §6), and SN18 §19's face for the
  record.
- **Owed, in order:**
  1. `pipeline-audit` at DESIGN level of this file.
  2. `revisit` of `shrednet/SN18` against it: §19's face (`:1673-1706`), the
     route-by-party line (`:1704`), its gate rows and mutants
     (`:1708-1740`); then `E381`'s SPEC §15 (`:1145-1196`) and its re-audit.
  3. `revisit` of `shrednet/SN21` against it: decisions 13 and 14
     (`:283-284`), the face (`:298-310`), the Shard 11 table (`:375-390`);
     then `E402`'s SPEC Steps 2 and 3 (`:198-204`, `:251-256`, `:289`,
     `:322-351`), gate rows K1 (`:537`) and A2 (`:547`), and its re-audit.
  4. The bank gains every row §The position marks new, and `SN51`'s rows,
     at its end once both audits pass. ⚑ Said *"this section's four new
     rows"* until the audit of 2026-11-22 added four.
- **Residue, named for homing:**
  1. `E391`'s fetch on a bus records the answered mark through SN-68, which
     a liar can steer; no reach is added (§The position), so nothing is
     owed, and the row is named for the bank.
  2. The `SN30` limit carried: a forged answer on an unsealed one-step link
     records the honest neighbour link-wide.
  3. For [[bug-classes]]: CWE 807 and CWE 328.
  4. Nothing under `lib/` or `prog/` changed.
  5. ⚑ Audit 2026-11-22: `SN18` §19 item 2 records a bus per mark on the
     premise that the asker cannot tell which member lied
     (`docs/arcs/parts/shrednet-SN18.md:1593-1594`), and E357 SPEC
     `:1257-1260` attributes every bus frame to the member whose pool it
     came from. The mark set on the bus then has decision 16's reach too, and
     residue 1's "no reach added" holds only while the bus record stands as
     written. Owed to `SN18`'s next revisit whichever way decision 16 goes.
- **Related:** [[arcs/shrednet-arc]], [[banks/attack-position]],
  `docs/arcs/parts/shrednet-SN18.md`, `docs/arcs/parts/shrednet-SN21.md`,
  `docs/arcs/parts/shrednet-SN51.md`, `docs/arcs/parts/shrednet-SN17.md`.

Every `E#` named here is minted: `E381`, `E385`, `E391`, `E402`. Rows named
are `SN22`, `SN30`, `SN32`, `SN33`.

## 7. Design audit, 2026-11-22

**BLOCKED.** One author-tier FLAG, decision 16. Five FIXes, each in place
and marked ⚑. The row folds into minted elements, so a PASS would mint
nothing; none of the revisits §6 names is cleared until the FLAG is ruled.
Text-level, read from the working tree; no probe, no compiler, no `pack.py`.
Status stays `draft`.

- **Citation truth.** Every `file:line` in §1, §2, §4, §5 and the position
  reads as claimed: the arc `:151-152`, `:200`; E381 SPEC `:171`, `:228`,
  `:1145-1196` with step 2 at `:1176-1179` and step 4 at `:1184-1186`,
  `:1169-1171`; E402 SPEC `:119-143`, `:198-204`, `:213-215`, `:222-238`,
  `:251-256`, `:285`, `:289`, `:303`, `:306-307`, `:322-351`, `:374`,
  `:376-394`, gate rows K1 `:537`, A2 `:547`, A8 `:553`; `SN18` `:1558-1563`,
  `:1569-1671`, `:1586-1601`, `:1602-1659`, `:1660-1664`, `:1673-1706`,
  `:1704`, `:1708-1740`; `SN17` `:1317-1324`, `:1496-1603`, `:1514-1560`,
  `:1525-1527`, `:1545`, `:1550-1555`, `:1576-1583`; `SN21` `:279-285`,
  `:298-310`, `:322-332`, `:375-390`; `SN51` `:153-193`, `:195-217`; the bank
  `:560-582`, `:629-643`; `docs/banks/wire.md:96`; `records/author-calls.md:605`,
  `:612`, `:793`; FD-72 `:2742`, FD-249 `:6945`, FD-250 `:6958`; TUFSPEC:182-183,
  :1439-1446 and LTTORRENT:4755-4774 in their pins; the catalog `:812`,
  `:833` and the ledger `:634`, `:655`.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, and
  `git grep -w` over `.chiral` and `.prog` finds `hop-table-fail-party`,
  `hop-route-failed-party` and `signpost-checked-collides` nowhere. §2's
  subtraction is right: the fetch's lie records through `E391` (SN-68),
  and nothing reaches the landing or A2.
- **Shape honesty.** Five shapes for fork S and three for fork K, each with
  what it costs and forbids, none the same shape twice.
- **Decision discipline.** Decisions 1 to 12 cite settled text; 13 defers to
  `E381`, minted; 14 and 15 to roster rows. FIX: §1 claimed every answer an
  honest holder cannot give records. In the `insecure` form an unsigned
  signpost carrying P's key judges current and a replay lands in an
  unrecorded verdict, so the obligation now reads as the answers the asker
  can prove, with the rest a named limit. FIX: decision 14 now owes `SN33`'s
  transition (the skew row below).
- **The weighed question: are `signed` and `unread` lies.** Between two ends
  of one build in the `insecure` form, yes, by construction: `signpost-serve`
  decodes first and judges before it holds anything, so it never serves an
  unreadable signpost (E402 SPEC `:376-384`). The judge refuses a nonzero
  signature, and `signpost-enc` builds none (`:213-215`, `:254-255`). Across
  builds no: the frame names no form and no version
  (`docs/arcs/parts/shrednet-SN10.md:249`), and `SN33` changes the form in
  place, fills the signature and may raise the size limit
  (`docs/arcs/parts/shrednet-SN21.md:322-324`). An honest holder already
  upgraded is then recorded by an asker not yet upgraded. FIX: a skew row in
  the position. The record ends with the link and a relink clears it, so
  the skew denies nothing past the link, and it is a limit, not a FLAG.
- **The weighed question: does a party record outlive its link.** No. It sits
  in `failed-links` under the link's id, no id is issued twice
  (`docs/arcs/parts/shrednet-SN18.md:1602-1604`), and the drop removes
  closed links (`:1648-1650`), so it
  ends exactly as SN-62's record does. On a one-step stream or tether the
  party write is link-wide, the same record SN-62 writes, and SN-62's limit
  carries unchanged. On a bus the link is the table's life: `E357`'s wake
  never closes an `nl-bus` link, only `pool-bus-close` does with the table
  (E357 SPEC `:214`, `:233`). So one member's lie denies P over the bus to
  every honest member for the table's life. That outlasts the liar and goes further than dropping could,
  which is the cost `SN18` §19 item 3 refused for the relink. **FLAG,
  decision 16**, registered at `records/author-calls.md:833`. `SN18`'s bus mark
  set shares the reach (§6 residue 5).
- **Mint packet.** Nothing new is minted, and §6 names only minted
  elements. FIX: the bank count read four new rows; the position now marks
  eight new rows, four of them added here. FIX: a second-preimage escape row
  was added, because K2's *"Forbids: a liar escaping by length"* holds and a
  liar escaping by collision did not appear anywhere.
- **Position sweep.** Present. Four rows added: the bus record's reach
  (NEEDS-AUTHOR), the unprovable lie, the second preimage and the skew (each
  a named limit with its upgrading row).
- **Prior art.** §2's TUF and libtorrent pins stand. For decision 16 this
  audit read further into LTTORRENT: `penalize_peers` charges each sending
  peer (`:4812-4854`), and the piece is cleared and restored to the picker
  (`:4782-4800`). The
  piece is never denied across the swarm. No query was added.

Next: the author rules decision 16. Then this design is re-audited, and §6's
revisits follow.
