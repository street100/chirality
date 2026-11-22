---
row: shrednet/SN20
arc: shrednet
title: the holdings summary: a Bloom filter over held marks at about 10 bits per mark and a 1% false positive rate, published as a document with its own mark and fetched by `ask` (`.planning/REACH-MODEL.md:369-378`); `route` reads summaries out of `Table`. R14 and R15 (`.planning/REACH-MODEL.md:764-765`) are settled in its design
kind: primitive
origin: new
req: 4, 5
status: blocked
updated: 2026-11-22
---

# shrednet/SN20: the holdings summary, a filter over a node's open holdings that the router reads, and R14 and R15

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a node can build, from the marks in its hold, one value that
  answers "may this node hold mark `M`" with no false negative for the set it
  was built over and a false positive rate near 1%; the value is bytes put in
  the hold, so it has its own mark and any adjacent asker fetches it with
  `E391`'s `asker-put` like any value; a reader decodes and judges it; and the
  router `E381` reads the summaries it holds when it decides which way serves.
  R14, open or per-grant (`.planning/REACH-MODEL.md:764`), and R15, holdings or
  reach (`:765`), are settled here.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], *"Reach by identity,
  under rules"* (`docs/arcs/shrednet-arc.md:151-155`): content discovery,
  *"who holds mark `M`"* (`.planning/REACH-MODEL.md:361`), is the summary's in
  the chain (`:51`), and the router that serves requirement 4 reads it.
  Requirement 5, *"Insecure says so in its type, and the upgrade changes only
  the index"* (`docs/arcs/shrednet-arc.md:156-159`): the summary carries the
  `CryptoForm` index and its index hash is the mark's `alg`, so `SN32`'s
  secure mark upgrades it with no caller edit.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 against the working tree, reading. No probe was run:
probes are on hold on this VM, and `lib/protocol/shrednet/` does not exist.

- **Bank:** [[banks/wire]] is the concept's bank. It holds no shard of its own
  for the summary; Shard 5 names it once, as the cover supply: *"Cover is
  summary sync: a holdings summary fetch is a fetch, always answerable, and
  real work"* (`docs/banks/wire.md:229-230`), state *"Nothing"* (`:240`).
  [[banks/map-and-hash]] holds keyed lookups and the `KeyHash` seat
  (`docs/banks/map-and-hash.md:41`, `:113`); a process-local seat cannot carry
  a wire format two programs must agree on, so it holds no part of this row.
  [[banks/attack-position]] Shards 4, 1 and 11 are swept, and its Shard 11
  continued (`docs/banks/attack-position.md:481-488`) already names the
  summary's disclosure as the model's own limit. A `git grep -i bloom` over
  `docs/`, `lib/` and `prog/` finds the row text and one audit word list
  (`docs/arcs/parts/shrednet-SN18.md:151`), and no code.

| what exists | where | rung | reached by |
|---|---|---|---|
| the summary in the model: a Bloom filter as the reference shape, *"roughly 10 bits per mark at a 1% false positive rate, so ten thousand marks is about twelve kilobytes"*; a false positive costs one wasted ask; *"the summary is a document with its own mark"*; `route` reads them out of `Table` | `.planning/REACH-MODEL.md:369-376` | DESIGNED | this row |
| R14's material: *"a summary of gated holdings is itself gated content ... an open summary never carries a gated mark"* | `.planning/REACH-MODEL.md:378-381` | DESIGNED | |
| R15's material: a summary *"can always be re-fetched, at higher resolution, or for a peer's peers"* | `.planning/REACH-MODEL.md:387` | DESIGNED | |
| the disclosure: *"Publishing a summary tells any fetcher what a peer holds, running opposite to every other disclosure in §9, and it is the price of one-hop routing"*; false positives are *"free decoys"* against the asked peer | `.planning/REACH-MODEL.md:418-420`, `:412-416` | DESIGNED | |
| whole re-fetch over deltas, since *"the waste is the cover"* and a delta needs a mutable pointer per summary | `.planning/REACH-MODEL.md:401-403` | DESIGNED | |
| the receiver's cost: *"build a summary, per republish, one hash per held mark, reads the whole holding set"* | `.planning/REACH-MODEL.md:610` | DESIGNED | |
| existence discovery: an index is a document listing marks, and the one mutable thing is *"the current index of party `P`"*, the fourth verb | `.planning/REACH-MODEL.md:363-367`, `:687-691` | DESIGNED | `SN21`, open (`docs/arcs/shrednet-arc.md:189`) |
| the names: `summary` fails as a bare word and is spelled `HoldingsSummary`; the pointer is `Signpost` and its index mark field is `holdings`, *"`SN20` already calls a party's held marks its holdings"* | `docs/arcs/parts/shrednet-SN41.md:247`, `:245-246` | specced (`E342`) | the name gate |
| the mark: `MarkAlg` with one arm `fnv1a-64`, a 24 B `MarkDigest` written as the FNV-1a-64 word and a 16 B zero tail, `mark-digest-of` accepting exactly that, `mark-digest-same` | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:193-219`, `:247`, `:265` | specced (`E385`) | `E391`, `E381` |
| FNV-1a-64 itself, matching RFC 9923 on 203 vectors | `lib/protocol/apc.chiral:126-130`; FD-238 (`records/findings.md:6762`) | IMPLEMENTED | apc's block id |
| the verbs: a summary *"is fetched by `asker-put` like any value"*; no `have`, who holds `M` being this row's; the hold serves every value in it to any adjacent asker, so a value is held only when put up open; a mark at most 2 MiB | `docs/arcs/parts/shrednet-SN17.md:303`, `:233`, `:245`, `:242` (decision 10) | minted (`E391`) | |
| the router: `HopTable` with `held` and `peers-heard`; `hop-table-route` serves the first way that serves; `w-peer m` serves a joined route or a heard adjacency; decision 8: *"The summary filter is DEFERRED(`shrednet/SN20`) ... SN20 adds one check per arm"*; decision 4: a declared route beats a heard one, since a heard name is self-asserted | `docs/arcs/parts/shrednet-SN18.md:300-330`, `:375`, `:371` | minted (`E381`), no SPEC (`ls docs/elements/specs/`) | |
| a fixed-size byte cell with bounds-refined `bbuf-put`, `bbuf-get` and `bbuf-snapshot` | `lib/memory/buf.chiral:59-64` | IMPLEMENTED | |
| bit operations `band`, `bor`, `bxor`, `shl`, `shr` (logical) | `lib/prelude/prelude.chiral:67-71` | IMPLEMENTED | |
| the security index and its per-module constant | `docs/arcs/parts/shrednet-SN1.md`; `E341` | specced | every shrednet type |
| the canonical profile carries the most hardened handling | `records/author-calls.md:605`, `:612`; `docs/decisions/decision-ceremony.md:64-66` | ruled | `SN9` decision 2 |

### Prior art

Queries run 2026-11-22 over `records/findings.md`: `bloom`, `false positive`,
`Kirsch`, `Mitzenmacher`, `bits per`, `squid`, `summary cache`, `cache digest`,
`broder`, `cuckoo`. None matches a membership filter; `bits per` matches only
image formats (`:555-557`, `:3116`). Two pinned rows bear on the fork:

- **FD-96 §5** (`records/findings.md:3656`): cross-user deduplication is a
  holdings oracle; the attacker makes a candidate for each possible secret and
  the one deduplicated is the one held (`CMPHPS:256`, `:259`, `:268`). A
  published summary is that oracle run offline by anyone who holds it.
- **FD-241** (`records/findings.md:6827`): Bitswap answers "who holds it" by
  asking, and states DontHave's purpose as routing (`BITSWAP12:205`, as
  `docs/arcs/parts/shrednet-SN17.md:642-644` reads it); `SN17` refused that
  verb and gave the question to this row.

**Research owed**, one `research` run, before this design's audit. Unpinned,
and asserted nowhere below beyond the formula §4 derives:

1. The Bloom filter's false positive rate against bits per element and hash
   count, from the original paper and a survey (candidates: Bloom 1970;
   Broder and Mitzenmacher's survey), including how far the independence
   approximation of §4 departs from the exact rate.
2. Double hashing for the `k` indices (Kirsch and Mitzenmacher, "less hashing,
   same performance"), which would cut Fork K's `k` hashes to one.
3. How published systems exchanged holdings filters between peers: Summary
   Cache (Fan, Cao, Almeida, Broder) and Squid's cache digests; their
   staleness, rebuild trigger, and whole-versus-delta choice.
4. Attacks on published or shared filters: pollution and saturation by chosen
   inputs, and what a filter leaks about its set.

## 3. The delta

Nothing of the summary is built or specced: no type, no codec, no builder, no
reader check, no router check. The model fixes the reference shape and its
figures (`.planning/REACH-MODEL.md:373`), the exchange (`:375`), the gated
recursion (`:378-381`) and the disclosure (`:418-420`). The verbs that fetch it
(`E391`), the mark it hashes (`E385`), the hash (`apc.chiral:126-130`) and the
byte cell (`buf.chiral:59-64`) exist or are specced. What is missing:

1. the filter's byte form: what its header names, how `m` and `k` are carried,
   and how a reader refuses a malformed or forged one;
2. how the `k` indices are drawn from a mark, given the insecure digest holds
   64 bits of FNV-1a-64 and 16 zero bytes (`E385` SPEC `:215`);
3. the builder: sizing `m` from the hold, and a rule that its output passes
   the reader's judgement;
4. how `hop-table-route` uses a summary, which `E381` decision 8 left to this
   row, and what a lying summary can make the router do;
5. how a reader learns the mark of a party's current summary;
6. R14 and R15, and the default that R14 leaves: whether a node publishes at
   all when no profile says.

**Verdict:** a real delta. One new module and a revisit of `E381`'s design.

## 4. The shapes

### The figures, derived

Under the model that each of the `k` indices is uniform over `m` bits and
independent, after `n` marks a given bit is still zero with probability
`(1 - 1/m)^(kn)`, which is `e^(-kn/m)` to within `5e-6` at `m = 100000`,
`n = 10000`, `k = 7` (computed). An absent mark tests positive when its `k`
bits are all set: `p = (1 - e^(-kn/m))^k`. Writing `b = m/n` and minimizing
`k ln(1 - e^(-k/b))` over `k` gives `k = b ln 2`, where each bit is set with
probability one half and `p = 2^(-k) = 0.6185^b`. At `b = 10`: `k = 6.93`; at
`k = 7`, `p = 0.82%` and the expected fill is `0.503`; `k = 6` and `k = 8`
give `0.84%` and `0.85%`. Exactly 1% at the optimum needs `b = 9.59`. Ten
thousand marks at `b = 10` are 12,500 B, the model's *"about twelve
kilobytes"*. These are computed from the formula and assert nothing about a
real hash; how close FNV-1a-64-derived indices come to it is probe Q1 (§6).

A reader holding a filter can judge it from its bits alone. If `X` of the `m`
bits are set, an absent mark whose `k` indices are uniform and independent
tests positive with probability exactly `(X/m)^k`, whatever the publisher
claims. So the reader needs no declared count, and a bound on `X/m` per `k` is
a bound on the filter's real rate for marks nobody aimed at it.

### Fork S: the filter's shape

- **S1. One Bloom filter**, `m` bits and `k` indices per mark, the model's
  reference shape.
  - *Costs:* `b = 10` bits per mark; `k` index computations per insert and per
    test; no removal, so a republish rebuilds whole, which the model already
    prefers (`:401-403`).
  - *Forbids:* exact answers; enumeration of the set without candidates.
- **S2. A sorted list of `f`-bit fingerprints of the digests.** A test
  collides with one of `n` stored fingerprints with probability about
  `n 2^(-f)`, so 1% at `n = 10^4` needs `f = log2(n/p) = 19.9` bits per mark,
  twice S1, and the rate grows with `n` at fixed `f` (derived).
  - *Costs:* twice the bytes at this size, uncompressed; a compressed coding
    of the gaps would close some of that and is unpinned research.
  - *Forbids:* nothing S1 allows; the same candidate test works on it.
- **S3. The exact list of 24 B digests.**
  - *Costs:* 192 bits per mark, 19.2 times S1.
  - *Forbids:* false positives, and with them the free decoys of `:412-416`;
    it hands every reader the set itself, enumerable with no candidates.

### Fork K: the `k` indices from a mark

- **K1. Slice the digest.** Each index is a run of the digest's bits.
  - *Costs:* nothing per test. The insecure digest carries 64 bits; at
    `m = 100000` an index needs 17 bits and seven need 119 (derived), so K1
    fails at the insecure form and works at a 192-bit secure digest.
  - *Forbids:* an upgrade that changes only the index: the index rule would
    differ by form, against requirement 5.
- **K2. One FNV-1a-64 hash per index**, over the summary's 8 B salt, the index
  number `i` as one byte, and the 24 B digest, 33 B in all; the index is the
  hash shifted right one bit, modulo `m`.
  - *Costs:* `k` hashes of 33 B per insert and per test, seven at the
    canonical `k`; the modulo's bias is below `m / 2^63` (derived).
  - *Forbids:* nothing. It uses only the built hash, and the hash is the mark's
    `alg`, so `SN32` swaps it with the mark.
- **K3. Double hashing**: two words from one hash, index `i` their sum with
  `i` times the second, modulo `m`.
  - *Costs:* one hash per test. That it keeps the rate of `k` independent
    hashes is Kirsch and Mitzenmacher's claim, unpinned (research owed 2).
  - *Forbids:* nothing K2 allows; it is K2 made cheaper once pinned.

### Fork R: how the router uses a summary

- **R-a. Skip only.** In `hop-table-route`, a `w-peer m` way whose party has a
  held summary serves only when the summary claims the mark; with no summary
  held for `m` it serves as today. The way list keeps its order.
  - *Costs:* `k` hashes per `w-peer` way tried. A stale "absent" skips a holder
    that took the value after publishing.
  - *Forbids:* a summary moving a way ahead of the declared order, so a lying
    summary can at most keep its publisher from being skipped, which is where
    the way list already put it.
- **R-b. Reorder.** Ways whose summaries claim the mark are tried first.
  - *Costs:* the same hashes and a sort.
  - *Forbids:* nothing a liar wants: an all-ones or aimed summary moves its
    publisher to the front for every mark it claims, so it hears the asks it
    chooses, the level-4 disclosure (`.planning/REACH-MODEL.md:429`). It also
    lets observation override declaration, which `E381` decision 4 refused for
    heard names (`docs/arcs/parts/shrednet-SN18.md:371`).
- **R-c. Gate before routing.** The asker refuses to ask any peer whose
  summary denies the mark and asks none when every summary denies it.
  - *Costs:* identical to R-a on the router's side, and it adds a second
    decision point outside the router, against `SN42`'s one focal point
    (`docs/arcs/shrednet-arc.md:210`).
  - *Forbids:* what R-a forbids, from the wrong seat.

### Fork C: what a summary claims (R15)

- **C1. What the node holds.** The marks in its hold, nothing else.
  - *Costs:* a reader wanting a peer's peers fetches their summaries itself.
  - *Forbids:* a summary composing across hops.
- **C2. What the node can reach.** Its holdings joined with its peers'
  summaries.
  - *Costs:* a filter that grows with every peer's set, re-published whenever a
    peer's changes; a claim the reader cannot check with one ask, since the
    publisher answers "reachable" for a value it does not hold.
  - *Forbids:* nothing it should; it is reachability propagated hop by hop,
    the gossip R2's narrowing replaced (`.planning/REACH-MODEL.md:752`) and the
    *"structured overlay through the side door"* R15 names (`:765`).

### Fork G: open or per-grant (R14)

- **G1. Partitioned.** One open summary over the open hold, read by anyone who
  can ask; and per grant, a summary over what that grant opens, served under
  the grant.
  - *Costs:* one build per grant once gated holds exist.
  - *Forbids:* an open summary carrying a gated mark.
- **G2. Open only.** One summary over everything held.
  - *Forbids:* nothing; it publishes gated holdings to anyone, against
    `:378-381`.
- **G3. Per grant only.** No open summary.
  - *Costs:* open values lose one-hop routing, and summary fetches stop being
    the open cover supply (`:383-394`).

### Fork P: what a node does when no profile says (R14's remainder)

G1 settles what an open summary may hold. Whether a node publishes one when
nothing is configured is a separate choice between two parties' disclosures.

- **P1. Publish by default; a profile turns it off.**
  - *Costs:* anyone who obtains the summary tests, offline and unseen by the
    holder, whether it holds any value they can name (FD-96 §5's oracle), and
    reads roughly how many it holds from the fill (§The position).
  - *Forbids:* the asker's want leaking to every non-holder it tries: with a
    summary per peer an ask goes to one peer, plus 0.82% false positives.
- **P2. Publish none by default; a profile turns it on.**
  - *Costs:* askers try peers in way order and every peer lacking the value
    learns that someone adjacent wants it (`:410`, `:429`); summary fetches
    supply no cover until a profile enables them.
  - *Forbids:* the offline oracle; a holder's open values are then confirmed
    only to askers it serves, one parcel per test at the fixed schedule's rate
    (`E347`).

### Fork D: how a reader learns a party's current summary

- **D1. The party's `Signpost` names it** (`SN21`), beside its `holdings`
  field, so its freshness is the signpost's sequence and expiry (R23,
  `.planning/REACH-MODEL.md:773`).
  - *Costs:* one field in a record `SN21` designs; a signpost republish, one
    signature in the secure form (`:522`), per summary republish.
- **D2. The party's holdings document lists it.**
  - *Costs:* the holdings document changes with every held mark, so cache churn
    republishes what the party publishes.
- **D3. A peer hands its summary's mark on the link.**
  - *Forbids:* nothing it should; it is a third parcel kind, which `SN17`
    refused (`docs/arcs/parts/shrednet-SN17.md:233`).

## 5. The call

- **Chosen:** S1, K2, R-a, C1, G1, D1 as `SN21`'s input, and P open as
  NEEDS-AUTHOR N1. One new module; the router check carried out as a revisit
  of `E381`'s design before its SPEC.

S1 because it is the model's reference shape and the smallest of the three at
the model's rate (§4, derived), and its false positives are the decoys the
model already counts on (`:412-416`). K2 because it is complete with the built
hash and keeps the index rule the same across forms, which requirement 5
needs; K3 is a later cut in hashing cost once research owed 2 is pinned, and
changes no type. R-a because it keeps the declared way list the one order,
the stance `E381` decision 4 took for heard names, and it holds a lying
summary to nothing it could not get from the way list. C1 by the model's own
text: the reader composes (`:387`), a hop never reads an ask to decide whether
it could serve it (`:42-44`), and reachability propagation is the gossip R2
replaced (`:752`); R16, gossip against blindness, stays the author's (`:766`)
and C1 takes no side in it. G1 by `:378-381`, which settles R14's first half
with no new mechanism.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | R15: holdings or reach | RESOLVED: holdings (C1). A summary is built over the publisher's hold and nothing else | `.planning/REACH-MODEL.md:373` (*"a summary of the marks it holds"*), `:387`, `:42-44`, `:752`, `:765` |
| 2 | R14: open or per-grant | RESOLVED: partitioned (G1). The open summary is built over the open hold; a per-grant summary is the same build over what a grant opens, served under it. Today every value in the hold is open (`SN17` decision 13), so the open summary covers the whole hold; when `SN27` adds gated values, the open builder's input is the open hold alone | `.planning/REACH-MODEL.md:378-381`; `docs/arcs/parts/shrednet-SN17.md:245`. The gated holds and the per-grant fetch are DEFERRED(`shrednet/SN27`, `shrednet/SN22`) |
| 3 | Whether a node publishes its open summary when no profile says | **NEEDS-AUTHOR N1** | below |
| 4 | The filter | RESOLVED: S1. `m` a multiple of 8 bits, at least 64 and at most what keeps the encoded summary within 2 MiB, `E391`'s mark ceiling; `k` from 1 to 16 | 2 MiB: `docs/arcs/parts/shrednet-SN17.md:242`. At 2 MiB the filter holds 16,776,944 bits, about 1.68 million marks at `b = 10` (derived). `k` at most 16 bounds a reader's work per test at 16 hashes of 33 B |
| 5 | The indices | RESOLVED: K2. Index `i` for `0 <= i < k` is `(shr (fnv1a (salt LE8 ++ [i] ++ digest24)) 1) mod m` | §4; `lib/protocol/apc.chiral:126-130`; `lib/prelude/prelude.chiral:71` |
| 6 | The canonical sizing | RESOLVED: `b = 10` bits per mark and `k = 7`, as defs in the module, the way `E347` holds its canonical values. The builder starts at `m0 = max(64, 10n` rounded up to a multiple of 8`)` | `.planning/REACH-MODEL.md:373`; §4: `k = b ln 2 = 6.93`; `docs/arcs/parts/shrednet-SN17.md:242` for the defs pattern |
| 7 | The reader's judgement | RESOLVED: the decoder counts the set bits `X` and refuses unless `X * 65536 <= F[k] * m`, where `F[k] = floor(65536 * 0.01^(1/k))`: 655, 6553, 14119, 20724, 26090, 30419, 33944, 36853, 39287, 41350, 43118, 44649, 45986, 47165, 48211, 49145 for `k = 1` to 16 (computed). The products stay below `2^40` since `m <= 2^24` | §4: the rate given the bits is `(X/m)^k`, so the bound is the row's 1% for marks nobody aimed. At `k = 7` the bound is a fill of 0.518 against the honest 0.503 |
| 8 | A builder whose filter the judgement refuses | RESOLVED: the builder runs the same judgement on its own output; on a refusal it doubles `m`, capped at the ceiling, and rebuilds; at the ceiling a refusal answers `none` and nothing is published. At most 18 doublings from 64 bits to `2^24` | one judge on both sides; small filters refuse by chance (at `m = 64`, six marks can set up to 42 bits, above `0.518 m = 33`), and doubling lowers the fill. Termination: `m` strictly grows to a cap |
| 9 | The salt | RESOLVED: in the `insecure` form, the FNV-1a-64 of the hold's digests concatenated in the hold's order, so two summaries over one set are byte-identical and share a mark; no entropy draw | the hold's order is `mark-digest-cmp`'s, DEFERRED(`E385`) per `docs/arcs/parts/shrednet-SN17.md:241`; zero entropy draws for cover, `.planning/REACH-MODEL.md:523`. A salt from entropy or a keyed hash is `SN32`'s, with the secure `alg` |
| 10 | The byte form | RESOLVED: byte 0 the `alg`, 1 for `fnv1a-64`, every other value refused; byte 1 `k`, 1 to 16; bytes 2 to 25 the publisher's party digest, accepted only by `mark-digest-of`; bytes 26 to 33 the salt, little-endian; bytes 34 on the filter, `m = 8 * (L - 34)`, refused below 8 bytes or with `L` above 2 MiB. No length or count field: the length is the value's own | little-endian per `E354` decision 2 and `E385`; the reader judges the count from the bits (decision 7), so a declared count would be a field that can disagree. The party digest binds the summary to its publisher (decision 12) |
| 11 | The router check | RESOLVED: R-a. `hop-table-route`'s `w-peer m` arm, before serving, reads `summaries` at `m`; held and not claiming the mark, the arm does not serve and the fold continues. `w-held`, `w-bus` and `w-tether` read no summary: the hold is local, a bus ask reaches every member, and a tether names a link with no party. The gated router reads no open summary, since an open summary never carries a gated mark and would skip a gated holder; per-grant summaries there are DEFERRED(`shrednet/SN22`) | §4 Fork R; `docs/arcs/parts/shrednet-SN18.md:324-328`, `:371`, `:375`; `.planning/REACH-MODEL.md:378-381` |
| 12 | Where a reader's summaries live | RESOLVED: `HopTable` gains `summaries`, a map from a party's mark to its decoded summary. `hop-table-hear-summary` (party mark, bytes) decodes with that party's digest expected and inserts, replacing any older one for the party; a summary naming another party is refused. Before the room is checked, an entry whose party is neither in `peers-heard` nor in `joined` is dropped; the room is `peers-heard`'s. Carried out as a revisit of `E381`'s design before its SPEC (residue 1) | `peers-heard`'s drop-then-room rule and its precedent room 256 (`docs/arcs/parts/shrednet-SN18.md:349-353`); one owner per module |
| 13 | Publishing | RESOLVED: `hop-table-publish-summary` builds over `held`, encodes, puts the bytes in the hold by `hop-table-hold`, and records the summary's mark in the table for the signpost to name. Earlier summaries stay held and are covered by the next, as any held value is; removal from the hold is R19's (`.planning/REACH-MODEL.md:769`). When to republish is the program's, and the signpost's cadence once `SN21` lands | `.planning/REACH-MODEL.md:610`; `docs/arcs/parts/shrednet-SN17.md:303`, item 1 of its "What the call fixes" (`hop-table-hold` takes bytes) |
| 14 | How a reader learns the current summary's mark | DEFERRED(`shrednet/SN21`), with D1 as this design's input: the signpost names the summary's mark beside `holdings`, its binder for `E342` at that SPEC (`holdings-summary`, after the type), so freshness is R23's one mechanism; D2 would couple cache churn to what a party publishes | `.planning/REACH-MODEL.md:363-367`, `:773`; `docs/arcs/parts/shrednet-SN41.md:245-246` |
| 15 | Freshness until `SN21` | named limit: a held summary is replaced only by a newer one heard for its party, and dropped when the party leaves `peers-heard` and `joined`. A stale "absent" skips a new holder and the router answers from the next way; a stale "present" costs one ask that expires (`E391` decision 10). No security property rides it | `.planning/REACH-MODEL.md:51` (*"a lie costs one retry"*), `:374` |
| 16 | The index | RESOLVED: `HoldingsSummary` is `CryptoForm`-first; `holdings-summary-crypto-form` is `insecure`, owned by the module; its `alg` is `(MarkAlg l)`, so `SN32`'s secure arm upgrades it | `docs/arcs/parts/shrednet-SN1.md`; `E341`; requirement 5 |
| 17 | Constructors open until `enforcement/N54` | named limit, as `E385` and `E391` carry it: an importer can build a `HoldingsSummary` by hand that never passed decision 7; after `N54` the decoder and builder are its only introductions | `docs/arcs/parts/shrednet-SN17.md:248`, decision 16 |
| 18 | Names | RESOLVED for the SPEC's gate: `HoldingsSummary` per `SN41`; functions on the type's prefix, `holdings-summary-build`, `holdings-summary-enc`, `holdings-summary-dec`, `holdings-summary-claims`; the decoder's answer `HoldingsSummaryRead`; table operations on `E381`'s prefix. Each is free by `git grep -w` over `.chiral`, `.prog` and `.port`, 2026-11-22 (`HoldingsSummary` measured; the rest share its prefix); `E342` judges them at the SPEC | `docs/arcs/parts/shrednet-SN41.md:247`, `:359` |

### NEEDS-AUTHOR N1

**In plain words.** A node can publish a small file that lets anyone who
fetches it check, on their own machine and without the node seeing, whether
the node holds a value they can name. Publishing it means that whoever wants a
value asks one peer, the right one. Not publishing means they ask peers one by
one in their list, and each peer that lacks the value learns that someone next
to it wants it. Which should a node do when no profile says?

- **(a) Publish by default; a profile turns it off.** Recommended. The file
  covers only values put up open, which any adjacent asker can already confirm
  by asking (`docs/banks/attack-position.md:487`); the asker's want is level 4
  of the observer ladder, *"open research"* with no other defence in the model
  (`.planning/REACH-MODEL.md:429`); and summary fetches are the cover supply
  `SN45` builds on (`:383-394`).
- **(b) Publish none by default; a profile turns it on.** The holder's
  disclosure is the smallest; askers leak each want to every non-holder they
  try, and the cover supply is absent until a profile enables it.

The canonical-most-hardened rule (`records/author-calls.md:605`, `:612`)
does not pick between these, since each hardens one party against the other.
The build is the same under both answers; only the default def's value and the
canonical profile's line differ. Owed: a row in [[records/author-calls]],
which this run does not write.

### The face

For the SPEC to fix. `l` is the form.

```
; lib/protocol/shrednet/holdings-summary.chiral
(def holdings-summary-crypto-form CryptoForm insecure)
(def holdings-summary-bits-per-mark I64 10)
(def holdings-summary-k I64 7)
(data HoldingsSummary ((l CryptoForm))
  (holdings-summary (alg (MarkAlg l)) (k (refine I64 (>= 1) (<= 16)))
                    (party (MarkDigest l)) (salt I64) (bits Bytes)))
(data HoldingsSummaryRead ((l CryptoForm))
  (hsr-ok (summary (HoldingsSummary l)))
  (hsr-length) (hsr-alg (byte I64)) (hsr-k (k I64)) (hsr-party)
  (hsr-other-party) (hsr-fill (set I64) (m I64)))
holdings-summary-build  : (MarkDigest l) party, (List (MarkDigest l)) the hold -> (Maybe (HoldingsSummary l))
holdings-summary-enc    : (HoldingsSummary l) -> Bytes
holdings-summary-dec    : (MarkDigest l) the party expected, Bytes -> (HoldingsSummaryRead l)
holdings-summary-claims : (HoldingsSummary l), (MarkDigest l) -> Bool

; hop-table.chiral, by the revisit of E381 (residue 1)
;   summaries (Map (Mark k) (HoldingsSummary l))
hop-table-hear-summary    : party mark, Bytes, (1 HopTable) -> the table, or the read's refusal
hop-table-publish-summary : (1 HopTable) -> the table with the summary held and its mark recorded, or none past the ceiling
; hop-table-route's w-peer m arm: a held summary at m that does not claim the mark does not serve
```

The builder fills one `Bbuf` of `m/8` bytes by `bbuf-get`, `bor` and
`bbuf-put` and snapshots it once; the encoder writes the 34 B header and the
filter in one sized fill. The decoder tests the length before any read.

### What the call fixes for other rows

1. **`SN18` (`E381`):** `summaries`, `hop-table-hear-summary`,
   `hop-table-publish-summary` and the `w-peer` check of decision 11, by a
   revisit of its design before its SPEC.
2. **`SN21`:** the signpost names the current summary's mark (decision 14);
   its freshness rule then covers summaries with no second mechanism.
3. **`SN27`, `SN22`:** the open builder reads the open hold alone; a per-grant
   summary is this module's build over what the grant opens, fetched on the
   gated path; the gated router reads only those.
4. **`SN32`:** the secure `alg` changes the index hash and fills the salt from
   a key or entropy; K1 or K3 becomes available at the 192-bit digest, a
   revisit of this module alone.
5. **`SN45`:** summary fetches are real asks through `E391`; under N1 (a)
   they are the cover supply by default.
6. **`SN36`:** the fill reveals the holding count; size classes for the
   summary's length (`K70`) are that row's lever.

## The position: Shards 4, 1 and 11, at the summary's decode, its build, the router's lookups, and the filter published for any reader

[[banks/attack-position]]'s Shards 4, 1 and 11 are swept
(`docs/banks/attack-position.md:326-354`, `:60-88`, `:311-324`). This section
copies their classes at this row's sites: `holdings-summary-dec` reading bytes
from a peer (after `E391`'s `mark-check`, so the bytes are the publisher's,
and the publisher is untrusted), the builder's fill, and two lookups (the
`summaries` map keyed by a party mark, and the filter tested at indices from a
reader's mark against bits a peer chose). Shard 11 continued (`:481-488`)
names the presence oracle; the published filter adds classes to it, appended
to the bank by this run as "Shard 11, continued: a membership filter a party
publishes". `lib/protocol/shrednet/` does not exist, so today's state is
absent for every class. CWE lines are `CVCWECSV`'s.

### Shard 4, at `holdings-summary-dec`

| class | CWE | held by |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: the decoder is the one way from `Bytes` to a `HoldingsSummary` (after `N54`); length, `alg`, `k`, party and fill are judged before the value exists |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is `alg` 1, `k` in 1 to 16, a parseable party digest, eight salt bytes, and at least 8 filter bytes within 2 MiB; anything else is a named arm |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: no count or length field (decision 10); `m` is the length's, and the fill is judged against `k` and `m` (decision 7) |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per field, the digest by `mark-digest-of`'s zero tail; every bit pattern of the filter is a distinct filter |
| untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type; `alg` selects among one arm |
| uncontrolled recursion, amplification, entity expansion | 674 (`:575`), 409 (`:354`), 776 (`:628`) | construction: no nesting, no compression, no references |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction by order: the length is tested against 42 and 2 MiB before any read; every header offset is below 34 |
| a length field inconsistent with the data | 130 (`:113`) | construction: there is none |
| a quantity or count read from the input | 1284 (`:872`) | type: `k` refined to 1 to 16 before it sizes any loop; `m` from the length, bounded by the 2 MiB test |
| an index or offset read from the input | 1285 (`:873`) | construction: indices come from the reader's mark and are reduced modulo `m`; no index is read from the bytes |
| offset arithmetic overflow | 190 (`:165`) | construction by order: `m <= 2^24` is tested before `X * 65536` and `F[k] * m`, both below `2^40` |
| wrong byte order | 198 (`:173`) | gate: the salt little-endian, fixed by golden bytes with an asymmetric salt |
| trailing data accepted | 349 (`:307`) | construction: every byte past 34 is filter; the length is the value's, bounded by its mark |
| two readers of one summary disagree | 436 (`:376`), 115 (`:98`) | construction: one decoder; the router reads the decoded value and never the bytes |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | the bytes by `E385`'s `mark-check` against the mark the reader asked with; the party binding by decision 12; that the publisher is who it says is a limit carried in the type until `SN33`, party marks being self-asserted in the `insecure` form (`SN16`) |
| decode cost driven by the sender | 400 (`:345`) | construction: one pass over at most 2 MiB to count bits, no allocation chosen by content beyond the value itself |
| a malformed summary crashing the reader | 617 (`:529`), 248 (`:216`) | construction: total, an arm per refusal; the gate feeds lengths 0 to 43 and the ceiling plus one |

### Shard 1, at the builder and the encoder

| class | CWE | held by |
|---|---|---|
| size computed by wrapping arithmetic | 680 (`:578`), 190 (`:165`), 131 (`:114`) | type: `m` is refined under `2^24` before `bbuf-new`; `10n` is tested against the ceiling before it is rounded, so it never wraps |
| write past either end | 787 (`:639`), 125 (`:108`) | type: every `bbuf-put` and `bbuf-get` index is refined `(< n)` (`buf.chiral:60-61`); an index is reduced modulo `m` and divided by 8 |
| a byte nobody wrote | 908 (`:681`) | construction: the filter cell is made by `bbuf-new` with fill byte 0 (`buf.chiral:59`) and only `bor` writes it |
| quadratic building | 407 (`:352`) | type: one sized cell for the filter and one sized fill for the encoding; no `bcat` |
| a failed allocation | 789 (`:641`) | limit: a filter within 2 MiB in the arena; an allocation past the reserve traps until `errors-as-values/EV19` |

### Shard 11, at `summaries` and at the filter test

| class | CWE | held by |
|---|---|---|
| a key set chosen to collide | 407 (`:352`) | construction: `summaries` is an `E27` map, `O(log k)` per lookup with no secret |
| memory consumed by inserts | 400 (`:345`) | construction: the room of decision 12, after the drop of entries whose party is gone; each entry at most 2 MiB |
| lookup time revealing a key or its presence | 208 (`:182`) | limit: the test is `k` hashes and `k` bit reads whatever the answer; the bit reads touch addresses chosen by the mark, and the mark is the reader's own, public by the time it is asked |
| recovering the hash to aim it | 407 (`:352`), 328 (`:286`) | limit in the `insecure` form, carried in the type: the index hash is FNV-1a-64, public, and chosen content can aim bits; the effect is bounded by R-a and decision 7 (next section). `SN32`'s secure `alg` and keyed salt replace it |

### Shard 11, continued: a membership filter a party publishes

Appended to the bank (`docs/banks/attack-position.md`, at its end) with these
rows.

| class | CWE | source | held by |
|---|---|---|---|
| the published filter is an offline holdings oracle: anyone holding it tests any candidate mark, unseen by the publisher, at no cost per test, and the file travels beyond adjacency since it is a value any holder serves | 203 (`:177`), 200 (`:174`) | FD-96 §5, candidate files checked against holdings (`records/findings.md:3656`, `CMPHPS:256`, `:259`) | construction for gated marks: the open builder reads the open hold only (decision 2), so no gated mark is in an open summary. For open marks, a limit: they are the values any adjacent asker can already confirm (`:487`), and whether a node publishes by default is N1 |
| the holding count read from the filter: `n` is about `-(m/k) ln(1 - X/m)`, derived | 1230 (`:820`) | derived, §4 | limit: the size of the hold is disclosed to every reader; padding the summary to size classes is `SN36`'s lever (`K70`) |
| a forged or saturated filter drawing asks to its publisher, who then hears what others want | 807 (`:655`), 345 (`:303`) | | construction: a summary only skips a way and never moves one forward (decision 11, R-a), so a liar gains no place the way list did not give it; gate: a fill above `F[k]` is refused at decode (decision 7), so an all-ones filter never reaches the router. Limit: a publisher claiming a chosen mark keeps itself from being skipped for that mark, as with no summary |
| chosen content aimed at a filter's bits through a weak index hash, to saturate it or to make it claim a target | 328 (`:286`) | | limit in the `insecure` form: FNV-1a-64 is public; saturation trips the builder's doubling (decision 8) and the reader's bound; a claimed target is bounded as the row above. `SN32` keys the indices |
| an old summary taken as current | 672 (`:573`) | | limit until `SN21`: replaced only by a newer one heard (decision 15), its cost one expired ask or one skipped holder; then the signpost's sequence and expiry (R23) |
| a summary made for one party listed under another | 345 (`:303`) | | construction: the summary names its party's digest and the decoder refuses one that differs from the party it was fetched for (decision 12); that the party is who it claims is `SN33`'s |

[[bug-classes]] holds 203 once and 345, and none of 204, 807, 328, 1230 or
672 (a count of each id in `docs/definitions/bug-classes.md`, 2026-11-22).
The offline membership oracle is not in the register as a class.

## 6. The mint packet

- **Elements:** one. The builder, the encoder, the decoder and the test share
  one index rule and one judgement (decisions 5, 7, 8); splitting them would
  put one rule in two places. The router check lands in `E381`'s module by
  its revisit (residue 1), the precedent `SN17` set for the hold.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E385` (and its comparator revisit), `E341`, and
  before the `E381` revisit's build, which imports this module. `E391` fetches
  it with no change.
- **Catalog row:**
  `| E<NN> | **The holdings summary: a Bloom filter over a node's open hold, bytes with their own mark that any adjacent asker fetches, judged by its reader from its own bits, and read by the router only to skip a peer way.** lib/protocol/shrednet/holdings-summary.chiral, CryptoForm first per E341: HoldingsSummary (alg, k, party digest, salt, filter bits), holdings-summary-build at 10 bits per mark and k = 7 from m0 = max(64, 10n rounded to 8), doubling m to a 2 MiB ceiling until its own output passes the reader's judgement, salt the FNV-1a-64 of the hold's digests in order; index i the FNV-1a-64 of salt, i and the 24 B digest, shifted right one, modulo m; holdings-summary-enc writing alg, k, the party digest, the salt little-endian and the filter, 34 B of header; holdings-summary-dec answering HoldingsSummaryRead, refusing a length below 42 or above 2 MiB, any alg but fnv1a-64, k outside 1 to 16, an unparseable or other party digest, and a fill with X * 65536 above F[k] * m, F[k] = floor(65536 * 0.01^(1/k)); holdings-summary-claims. R14 partitioned and R15 holdings | primitive | none pinned: the Bloom figures derived from the formula in the design; FD-96 §5 for the oracle; prior art owed (Bloom; Kirsch and Mitzenmacher; Summary Cache; adversarial filters) | internal | requirements 4 and 5 of the shrednet arc; .planning/REACH-MODEL.md:369-381, :418-420, :764-765; shrednet/SN17 item 3 of what its call fixes; shrednet/SN18 decision 8 | SH |`
- **Ledger row:**
  `| E<NN> | holdings-summary | design | the holdings summary: HoldingsSummary, HoldingsSummaryRead, holdings-summary-build, holdings-summary-enc, holdings-summary-dec, holdings-summary-claims and holdings-summary-crypto-form in lib/protocol/shrednet/holdings-summary.chiral; the judge prog/gate-holdings-summary.chiral and front end tools/test/holdings-summary.sh | shrednet/SN20, E385, E341, E342, E381, E391, shrednet/SN21, shrednet/SN27, shrednet/SN22, shrednet/SN32, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: C1 build then enc then dec round-trips at
  `n` = 0, 1, 2, 100 and 10,000, golden bytes at `n` = 0 and 2 with an
  asymmetric salt; C2 every built mark claims (no false negative) at each `n`;
  C3 two builds over one set are byte-identical. D1 lengths 0 to 41 are
  `hsr-length`, as is the ceiling plus one; D2 every `alg` byte 0 to 255
  lands its arm; D3 `k` 0, 17 and 255 are `hsr-k`; D4 a party digest with a
  nonzero tail is `hsr-party`, a valid other party `hsr-other-party`; D5 a
  filter of all ones and one at `F[k] + 1` set bits per 65536 are `hsr-fill`,
  one at exactly the bound passes. B1 builds at every `n` from 0 to 2,000
  pass the reader's judgement, and the doubling count is recorded; B2 a hold
  past the ceiling's capacity answers `none`. R1 a `w-peer` way whose summary
  denies the mark is skipped and the next way serves; R2 one with no summary
  serves; R3 a summary claiming every mark does not move its way ahead of an
  earlier one; R4 the gated router ignores open summaries; R5 a summary heard
  for a party it does not name is refused; R6 an entry is dropped when its
  party leaves `peers-heard` and `joined`. Mutants: the fill bound dropped
  (D5 red), the party check dropped (D4, R5), the index number left out of the
  hash so every index is one bit (C2 passes, Q1's rate red), the doubling
  dropped (B1), reorder in place of skip (R3), the gated router reading open
  summaries (R4).
- **Probes the SPEC owes**, none run here (probes on hold on this VM):
  Q1, the observed false positive rate at `n = 10^4`, `b = 10`, `k = 7` over
  `10^5` marks of values outside the set, against the derived `0.82%`; under
  the uniform model the standard deviation of that estimate is `0.029%`
  (computed), so the SPEC fixes a tolerance from it. This is the measurement
  of how far FNV-1a-64-derived indices are from uniform. Q2, the build and
  decode times at the 2 MiB ceiling under `tools/contain/contain.sh`. Q3, the
  face's types load as written against `E385`'s module (the `let`-bound
  constructor failure `E385` SPEC `:67` records is the precedent).
- **Size:** about ten files and 600 lines. The module about 160 (the codec
  of 34 B, the popcount, the sixteen-entry bound table, the doubling build,
  the test), on `E385`'s face of 105 and `E391`'s codec of 110 for comparison;
  the judge about 280 and the front end about 50 on `E391`'s gate pattern;
  about six fixtures of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`. The `E381` revisit's lines are counted there. No
  compiler generation.
- **Opened rows:** none.
- **Residue for the orchestrating session:**
  1. A `revisit` of `E381`'s design (`shrednet/SN18`) with this design as
     trigger: `summaries`, `hop-table-hear-summary`,
     `hop-table-publish-summary` and the `w-peer` check (decisions 11 to 13),
     before its SPEC.
  2. N1 to [[records/author-calls]], appended at the end.
  3. One `research` run for the four owed questions of §2 Prior art, before
     this design's audit; research owed 2 would let a revisit take K3.
  4. `SN21`'s design takes decision 14 as an input: the signpost names the
     summary's mark.
  5. CWE 807, 328, 1230 and 672, and the offline membership oracle, for
     [[bug-classes]]. The bank's "Shard 11, continued: a membership filter a
     party publishes" is appended by this run.
  6. For the doc tier: [[banks/wire]] has no shard for the summary; once
     minted, Shard 5's line (`docs/banks/wire.md:229`) can cite this element.
- **Related:** [[arcs/shrednet-arc]] `SN16` (`E385`), `SN17` (`E391`), `SN18`
  (`E381`), `SN1` (`E341`), `SN41` (`E342`), `SN21`, `SN22`, `SN27`, `SN32`,
  `SN33`, `SN36`, `SN45`.

Every `E#` named here is already minted.
