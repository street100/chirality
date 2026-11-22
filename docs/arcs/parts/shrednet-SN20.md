---
row: shrednet/SN20
arc: shrednet
title: the holdings summary: a Bloom filter over held marks at about 10 bits per mark and a 1% false positive rate, published as a document with its own mark and fetched by `ask` (`.planning/REACH-MODEL.md:369-378`); `route` reads summaries out of `Table`. R14 and R15 (`.planning/REACH-MODEL.md:764-765`) are settled in its design
kind: primitive
origin: new
req: 4, 5
status: audited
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
  marks' and the party's `CryptoForm` indices and its index hash is the mark's `alg`, so `SN32`'s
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
| existence discovery: an index is a document listing marks, and the one mutable thing is *"the current index of party `P`"*, the fourth verb | `.planning/REACH-MODEL.md:363-367`, `:687-691` | DESIGNED | `SN21`, specced `E402` (`docs/arcs/shrednet-arc.md:189`); its `Signpost` carries `holdings-summary (Maybe (Mark mark-crypto-form))`, `none` until this row builds (`docs/arcs/parts/shrednet-SN21.md:287`, decision 17) |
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
`broder`, `cuckoo`. Three pinned rows bear on the forks:

- **FD-96 §5** (`records/findings.md:3656`): cross-user deduplication is a
  holdings oracle; the attacker makes a candidate for each possible secret and
  the one deduplicated is the one held (`CMPHPS:256`, `:259`, `:268`). A
  published summary is that oracle run offline by anyone who holds it.
- **FD-241** (`records/findings.md:6827`): Bitswap answers "who holds it" by
  asking, and states DontHave's purpose as routing (`BITSWAP12:205`, as
  `docs/arcs/parts/shrednet-SN17.md:642-644` reads it); `SN17` refused that
  verb and gave the question to this row.
- **FD-242** (`records/findings.md:6852`), the research this design owed:
  the rate `(1 - e^(-kn/m))^k`, least at `k = b ln 2`, so `b = 10`, `k = 7`
  give 0.82% (decision 6); the rate given the fill is `(1 - rho)^k`, and
  Squid's reader refuses a peer digest above 65% of its bits set, its own
  comment asking for the rate-based test decision 7 makes; double hashing
  (K3) keeps the rate only with two independent fully random hashes, and no
  source tests K2's `k` salted hashes for FNV-1a-64, so probe Q1 is the one
  check; Summary Cache and Squid rebuilt or re-sent whole filters on a 1% to
  10% staleness threshold or hourly, and Squid generates a digest by default
  (`SQCFDATA:8431-8435`) among configured peers, generation and use being
  independent (`SQWIKICD:38-41`); the attack paper assumes a trusted
  maintainer, shows chosen insertions pushing the rate up and forged queries
  hitting set bits, gives a known salt no defence, and finds a keyed hash
  workable only where the filter stays with its owner.

No research is owed for this design. ⚑ *Said until 2026-11-22: four research
items owed before this design's audit; FD-242 answered them, Bloom 1970 itself
unread and two restatements standing for it*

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
   all when no profile says, ruled: it does not (`records/author-calls.md:817`).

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
    hashes holds when its two hashes are independent and fully random
    (FD-242 item 3, `KM08BLOOM:24`, `:1529-1531`); two halves of one 64-bit
    FNV word are not shown to be that.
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

- **Chosen:** S1, K2, R-a, C1, G1, D1 as `SN21`'s input, and P2 by the
  author's ruling (`records/author-calls.md:817`). One new module; the router
  check carried out as a revisit of `E381`'s design before its SPEC.
  ⚑ *Said until 2026-11-22: P open as NEEDS-AUTHOR N1, (a) recommended; the
  author ruled (b)*

S1 because it is the model's reference shape and the smallest of the three at
the model's rate (§4, derived), and its false positives are the decoys the
model already counts on (`:412-416`). K2 because it is complete with the built
hash and keeps the index rule the same across forms, which requirement 5
needs; K3 is a later cut in hashing cost once two independent hashes exist
(FD-242 item 3), and
changes no type. R-a because it keeps the declared way list the one order,
the stance `E381` decision 4 took for heard names, and it holds a lying
summary to nothing it could not get from the way list. C1 by the model's own
text: the reader composes (`:387`), a hop never reads an ask to decide whether
it could serve it (`:42-44`), and reachability propagation is the gossip R2
replaced (`:752`); R16, gossip against blindness, stays the author's (`:766`)
and C1 takes no side in it. G1 by `:378-381`, which settles R14's first half
with no new mechanism. P2 by the ruling: the holder's disclosure is the
smallest by default, and the asker's want reaching each non-holder it tries is
the cost the ruling accepts. The ruling's subject is publishing alone: a node
on the canonical profile still hears and reads a summary a peer publishes
(decisions 11, 12), as Squid keeps generating a digest and using peers'
digests independent (`SQWIKICD:38-41`, FD-242 at `records/findings.md:6852`).

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | R15: holdings or reach | RESOLVED: holdings (C1). A summary is built over the publisher's hold and nothing else | `.planning/REACH-MODEL.md:373` (*"a summary of the marks it holds"*), `:387`, `:42-44`, `:752`, `:765` |
| 2 | R14: open or per-grant | RESOLVED: partitioned (G1). The open summary is built over the open hold; a per-grant summary is the same build over what a grant opens, served under it. Today every value in the hold is open (`SN17` decision 13), so the open summary covers the whole hold; when `SN27` adds gated values, the open builder's input is the open hold alone | `.planning/REACH-MODEL.md:378-381`; `docs/arcs/parts/shrednet-SN17.md:245`. The gated holds and the per-grant fetch are DEFERRED(`shrednet/SN27`, `shrednet/SN22`) |
| 3 | Whether a node publishes its open summary when no profile says | RESOLVED: P2, by ruling. The canonical setting is `holdings-summary-publish-canon`, a def in the module answering `false`, the way `E347` holds its canonical values; a node publishes only where its setting is on. A profile turns it on by the arc's override convention: a program staged by another profile passes `true`, from a module that profile composes. This row names no profile: none in the tree carries the setting, and the canonical path is complete without one ⚑ *Said until 2026-11-22: NEEDS-AUTHOR N1* | the author's ruling, `records/author-calls.md:817`, option (b). The convention: a profile is a named module set over a frozen port set and no `(profile …)` clause carries a value (`docs/banks/profile.md:24-27`; `lib/surface/parse.chiral:822-826`; `E347` SPEC `:67`), so an override is a value from a composed module (`docs/arcs/parts/shrednet-SN7.md:391`, decision 22). The tree's `(profile …)` forms are four demos (`docs/arcs/shrednet-arc.md:71`) and `SN14`'s four protocol profiles, which carry port sets (`:182`) |
| 4 | The filter | RESOLVED: S1. `m` a multiple of 8 bits, at least 64 and at most what keeps the encoded summary within 2 MiB, `E391`'s mark ceiling; `k` from 1 to 16 | 2 MiB: `docs/arcs/parts/shrednet-SN17.md:242`. At 2 MiB the filter holds 16,776,944 bits, about 1.68 million marks at `b = 10` (derived). `k` at most 16 bounds a reader's work per test at 16 hashes of 33 B |
| 5 | The indices | RESOLVED: K2. Index `i` for `0 <= i < k` is `(shr (fnv1a (salt LE8 ++ [i] ++ digest24)) 1) mod m` | §4; `lib/protocol/apc.chiral:126-130`; `lib/prelude/prelude.chiral:71` |
| 6 | The canonical sizing | RESOLVED: `b = 10` bits per mark and `k = 7`, as defs in the module, the way `E347` holds its canonical values. The builder starts at `m0 = max(64, 10n` rounded up to a multiple of 8`)` | `.planning/REACH-MODEL.md:373`; §4: `k = b ln 2 = 6.93`; `docs/arcs/parts/shrednet-SN17.md:242` for the defs pattern |
| 7 | The reader's judgement | RESOLVED: the decoder counts the set bits `X` and refuses unless `X * 65536 <= F[k] * m`, where `F[k] = floor(65536 * 0.01^(1/k))`: 655, 6553, 14119, 20724, 26090, 30419, 33944, 36853, 39287, 41350, 43118, 44649, 45986, 47165, 48211, 49145 for `k = 1` to 16 (computed). The products stay below `2^40` since `m <= 2^24` | §4: the rate given the bits is `(X/m)^k`, so the bound is the row's 1% for marks nobody aimed. At `k = 7` the bound is a fill of 0.518 against the honest 0.503. Squid's reader refuses on fill alone, above 65%, and asks for this test (FD-242 item 2) |
| 8 | A builder whose filter the judgement refuses | RESOLVED: the builder runs the same judgement on its own output; on a refusal it doubles `m`, capped at the ceiling, and rebuilds; at the ceiling a refusal answers `none` and nothing is published. At most 18 doublings from 64 bits to `2^24` | one judge on both sides; small filters refuse by chance (at `m = 64`, six marks can set up to 42 bits, above `0.518 m = 33`), and doubling lowers the fill. Termination: `m` strictly grows to a cap |
| 9 | The salt | RESOLVED: in the `insecure` form, the FNV-1a-64 of the hold's digests concatenated in the hold's order, so two summaries over one set are byte-identical and share a mark; no entropy draw | the hold's order is `mark-digest-cmp`'s, DEFERRED(`E385`) per `docs/arcs/parts/shrednet-SN17.md:241`; zero entropy draws for cover, `.planning/REACH-MODEL.md:523`. A salt from entropy or a keyed hash is `SN32`'s, with the secure `alg`; a key there binds aiming only to those who hold the summary, which for a published filter is every reader, since each reader computes the indices, and no pinned source gives a keyed form for a filter shared with its readers (FD-242 item 5) |
| 10 | The byte form | RESOLVED: byte 0 the `alg`, 1 for `fnv1a-64`, every other value refused; byte 1 `k`, 1 to 16; bytes 2 to 25 the publisher's party digest, accepted only when every byte, the tail included, equals `mark-digest-bytes k` of the digest the reader expects, an expected digest of another width refused the same way; the decoder parses no digest, so it is generic in `k`, and the decoded `party` is the expected digest itself ⚑ *Said until 2026-11-22: accepted only by `mark-digest-of`, which answers at `mark-crypto-form` alone (`E385` SPEC `:265`) where the party sits at `k`*; bytes 26 to 33 the salt, little-endian; bytes 34 on the filter, `m = 8 * (L - 34)`, refused below 8 bytes or with `L` above 2 MiB. No length or count field: the length is the value's own | little-endian per `E354` decision 2 and `E385`; the reader judges the count from the bits (decision 7), so a declared count would be a field that can disagree. The party digest binds the summary to its publisher (decision 12). Every reader holds the party it expects (decision 12), so equality is the whole test; the one parse of a party digest is `E391`'s `party-digest-of`, at `party-crypto-form` alone, and none is generic in the index (`E391` SPEC `:789-792`) |
| 11 | The router check | RESOLVED: R-a, over a party nothing joined. `hop-table-way`'s `w-peer m` branch, the per-way helper `hop-table-route` folds over (`SN18` decision 8), before serving and only when `joined` holds no entry at `m`'s digest, reads `summaries` at `m`; held and not claiming the mark, the branch does not serve and the fold continues. A joined party is never skipped by a summary: its way serves its joined route while the route's first link is present and answers `none` while it is absent (`SN18` decision 4), whatever summary is held. A summary's party is self-asserted until `SN33` (§The position, last row), so a summary skipping a declared route would be the one place a heard input overrides a declaration, which `SN18` decision 4 refuses; the prior art honours a negative claim only from its claimant over an authenticated stream (FD-247 item 4(f)). `SN33`'s binding may extend the check to joined parties in place. ⚑ *Said until 2026-11-22: "`hop-table-route`'s `w-peer m` arm, before serving, reads `summaries` at `m`", a joined party's included (`SN18` §17, `records/shrednet.md` SN-55)* `w-held`, `w-bus` and `w-tether` read no summary: the hold is local, a bus ask reaches every member, and a tether names a link with no party. The gated router reads no open summary, since an open summary never carries a gated mark and would skip a gated holder; per-grant summaries there are DEFERRED(`shrednet/SN22`). With no summary held for the way's party, the arm serves as `E381` decision 8 states today. On the canonical profile no peer publishes (decision 3), so that is every `w-peer` way's path; the check bites only on a summary heard from a peer whose profile turned publishing on. The check is one, in one arm | §4 Fork R; `docs/arcs/parts/shrednet-SN18.md:324-328`, `:371`, `:375`, §17 (`:1368-1499`); FD-247 item 4(f) (`records/findings.md:6920`, BITSWAP12:183, LP2PKAD:339); `.planning/REACH-MODEL.md:378-381` |
| 12 | Where a reader's summaries live | RESOLVED: `HopTable` gains `summaries`, a map from a party mark's digest to its decoded summary, `(Map (MarkDigest k) (HoldingsSummary v k))` (`docs/arcs/parts/shrednet-SN18.md` §15). `hop-table-hear-summary` (party, bytes) first tests the party by the one test decision 11's branch reads under: an entry in `peers-heard`, which admits only a stream this node dialed (`SN18` §17), and none in `joined`. A party failing it is refused by a refusal of its own, the table unchanged and no byte decoded. Else it decodes with that party's digest expected and inserts, replacing any older one for the party; a summary naming another party is refused. Before inserting, every entry whose party now fails the same test, gone from `peers-heard` or joined since it was heard, is dropped. So every entry names a distinct party in `peers-heard`, the count stays within `peers-heard`'s room, and a room check of its own could never fire: the bound is `peers-heard`'s by construction, and a stranger on a listener enters no summary. A party joined after its summary was heard is never read (decision 11), so the drop's joined half frees memory and changes no answer. Carried out as a revisit of `E381`'s design before its SPEC (residue 1) ⚑ *Said until 2026-11-22: any party admitted, an entry dropped only when its party was in neither `peers-heard` nor `joined`, then a room check; a joined party's summary held where no arm reads it (`SN18` §17 residue 2, `records/shrednet.md` SN-55)* | `peers-heard`'s room 256 (`docs/arcs/parts/shrednet-SN18.md:349-353`) and its dialed-only admission (`:348`); one owner per module; libp2p admits to its table only peers it queried (KADDHTGO:608) and a provider claim only from its sender (LP2PKAD:339), FD-247 items 1, 2 and 4(d) (`records/findings.md:6920`) |
| 13 | Publishing | RESOLVED: `hop-table-publish-summary`, its setting on, builds over `held`, encodes, puts the bytes in the hold by `hop-table-hold`, and records the summary's mark in the table for the signpost to name. Earlier summaries stay held and are covered by the next, as any held value is; removal from the hold is R19's (`.planning/REACH-MODEL.md:769`). When to republish is the program's, and the signpost's cadence once `SN21` lands. Whether to publish at all is the node's setting (decision 3): `hop-table-publish-summary` takes it, and on `false` answers the table as it was, nothing held and no mark recorded, so a signpost made from the table names no summary; every caller states the setting, the canonical one by the def, as a link is made from a plan (`docs/arcs/parts/shrednet-SN7.md:391`) | `.planning/REACH-MODEL.md:610`; `docs/arcs/parts/shrednet-SN17.md:303`, item 1 of its "What the call fixes" (`hop-table-hold` takes bytes) |
| 14 | How a reader learns the current summary's mark | RESOLVED in `E402` (`shrednet/SN21` decision 17, `docs/arcs/parts/shrednet-SN21.md:287`) as D1, this design's input: the signpost names the summary's mark beside `holdings`, its binder for `E342` at that SPEC (`holdings-summary`, after the type), so freshness is R23's one mechanism; D2 would couple cache churn to what a party publishes. ⚑ *Said until 2026-11-22: DEFERRED(`shrednet/SN21`), before `E402` minted with the field.* The field is optional: a signpost of a node whose setting is off (decision 3), the canonical case, names no summary, and a reader holds none for that party, so its `w-peer` way serves unskipped (decision 11) | `.planning/REACH-MODEL.md:363-367`, `:773`; `docs/arcs/parts/shrednet-SN41.md:245-246` |
| 15 | Freshness until `SN21` | named limit: a held summary is replaced only by a newer one heard for its party, and dropped when the party leaves `peers-heard` or is joined (decision 12; ⚑ *said until 2026-11-22: "leaves `peers-heard` and `joined`"*). A stale "absent" skips a new holder and the router answers from the next way; a stale "present" costs one ask that expires (`E391` decision 10). No security property rides it | `.planning/REACH-MODEL.md:51` (*"a lie costs one retry"*), `:374` |
| 16 | The indices | RESOLVED: `HoldingsSummary` takes two, `(v CryptoForm) (k CryptoForm)`, `CryptoForm`-first: `v` the form of the marks it claims and of its `alg`, a `(MarkAlg v)`, and `k` the form of the publisher's party digest, a `(MarkDigest k)`. The module owns no index constant. Its parts are `E385`'s, the claimed marks at `mark-crypto-form` and the party at `party-crypto-form`, and a holder names those, as `Way` takes `r k` with `k` the party's; `E381`'s table holds the summary as `(HoldingsSummary v k)`. The filter hashes the marks' digests, so its `alg` upgrades with them when `SN32`'s secure arm moves `mark-crypto-form`; a constant of its own would let the `alg` move apart from the digests it hashes, and no seat would read it. Every function is generic in both ⚑ *Said until 2026-11-22: one index `l`, `holdings-summary-crypto-form` `insecure` owned by the module, `alg` a `(MarkAlg l)`; one `l` cannot type a party digest at `party-crypto-form` and marks at `mark-crypto-form`, two constants that are distinct types until `checker-core/CK64` (`records/shrednet.md` SN-51)* | `docs/arcs/parts/shrednet-SN1.md:254` (question 2: each producing module owns one constant per part, holders name it); `E341`; requirement 5; `E385` SPEC `:189-193`; `E394` SPEC `:82` (distinct constants distinct types before `CK64`); `E381` SPEC `:68`, `:273-275` (X2, parties at `k`, marks at `v`); `docs/arcs/parts/shrednet-SN18.md` §15 (3) |
| 17 | Constructors open until `enforcement/N54` | named limit, as `E385` and `E391` carry it: an importer can build a `HoldingsSummary` by hand that never passed decision 7; after `N54` the decoder and builder are its only introductions | `docs/arcs/parts/shrednet-SN17.md:248`, decision 16 |
| 18 | Names | RESOLVED for the SPEC's gate: `HoldingsSummary` per `SN41`; functions on the type's prefix, `holdings-summary-build`, `holdings-summary-enc`, `holdings-summary-dec`, `holdings-summary-claims`; the decoder's answer `HoldingsSummaryRead`; table operations on `E381`'s prefix. Each is free by `git grep -w` over `.chiral`, `.prog` and `.port`, 2026-11-22 (`HoldingsSummary` measured; the rest share its prefix); `E342` judges them at the SPEC | `docs/arcs/parts/shrednet-SN41.md:247`, `:359` |

### N1, ruled (b)

A node does not publish its holdings summary by default; a profile may turn
publishing on (`records/author-calls.md:817`). What follows from it:

- **The holder.** On the canonical profile no filter exists to test offline,
  and the hold's size is not read from a fill. A holder's open values are
  confirmed only to askers it serves, one parcel per test at the fixed
  schedule's rate (`E347`).
- **The asker.** With no summary held, every `w-peer` way serves in the way
  list's order (decision 11), and each peer lacking the value learns that
  someone adjacent wants it (`.planning/REACH-MODEL.md:410`, level 4 at
  `:429`); `E381`'s `rest` makes the next ask mechanical.
- **Cover.** On the canonical profile summary fetches supply no cover;
  `SN45`'s mix draws from other discovery or filler there (§What the call
  fixes, item 5).
- **The build.** Unchanged in shape: one def, `holdings-summary-publish-canon`,
  answers `false` (decision 3); `hop-table-publish-summary` takes the setting
  and publishes nothing on `false` (decision 13); the signpost's summary field
  is optional (decision 14); the gate pins the def and the refusal (§6, rows
  P1 and R7).

⚑ *Said until 2026-11-22: NEEDS-AUTHOR N1, options (a) publish by default with
a profile turning it off, recommended, and (b) publish none by default with a
profile turning it on; the canonical-most-hardened rule (`:605`, `:612`) does
not pick between them, each hardening one party against the other*

### The face

For the SPEC to fix. `v` is the marks' form, `k` the party's (decision 16). ⚑ *Said until 2026-11-22: "`l` is the form", one for both*

```
; lib/protocol/shrednet/holdings-summary.chiral, generic in (0 v CryptoForm) (0 k CryptoForm) throughout
; no index constant: a holder names E385's mark-crypto-form at v and party-crypto-form at k
(def holdings-summary-bits-per-mark I64 10)
(def holdings-summary-k I64 7)
(def holdings-summary-publish-canon Bool false)  ; records/author-calls.md:817
(data HoldingsSummary ((v CryptoForm) (k CryptoForm))
  (holdings-summary (alg (MarkAlg v)) (k (refine I64 (>= 1) (<= 16)))
                    (party (MarkDigest k)) (salt I64) (bits Bytes)))
(data HoldingsSummaryRead ((v CryptoForm) (k CryptoForm))
  (hsr-ok (summary (HoldingsSummary v k)))
  (hsr-length) (hsr-alg (byte I64)) (hsr-k (k I64))
  (hsr-other-party) (hsr-fill (set I64) (m I64)))
holdings-summary-build  : (MarkDigest k) party, (List (MarkDigest v)) the hold -> (Maybe (HoldingsSummary v k))
holdings-summary-enc    : (HoldingsSummary v k) -> Bytes
holdings-summary-dec    : (MarkDigest k) the party expected, Bytes -> (HoldingsSummaryRead v k)
holdings-summary-claims : (HoldingsSummary v k), (MarkDigest v) -> Bool

; hop-table.chiral, by the revisit of E381 (residue 1)
;   summaries (Map (MarkDigest k) (HoldingsSummary v k))
hop-table-hear-summary    : party, Bytes, (1 HopTable) -> the table, the read's refusal, or the party's (not in peers-heard, or joined)
hop-table-publish-summary : Bool the node's setting, (1 HopTable) -> the table with the summary held and its mark recorded, or none past the ceiling; on false the table as it was
; hop-table-way's w-peer m branch, m joined nowhere: a held summary at m that does not claim the mark does not serve (decision 11)
```

The builder fills one `Bbuf` of `m/8` bytes by `bbuf-get`, `bor` and
`bbuf-put` and snapshots it once; the encoder writes the 34 B header and the
filter in one sized fill. The decoder tests the length before any read.

### What the call fixes for other rows

1. **`SN18` (`E381`):** `summaries`, `hop-table-hear-summary`,
   `hop-table-publish-summary` and the `w-peer` check of decision 11, by a
   revisit of its design before its SPEC.
2. **`SN21` (`E402`):** the signpost names the current summary's mark
   (decision 14) in its optional `holdings-summary` field, taken as `E402`
   decision 17, `none` while the node's setting is off (decisions 3 and 13);
   its freshness rule then covers summaries with no second mechanism.
3. **`SN27`, `SN22`:** the open builder reads the open hold alone; a per-grant
   summary is this module's build over what the grant opens, fetched on the
   gated path; the gated router reads only those.
4. **`SN32`:** the secure `alg` changes the index hash and fills the salt from
   a key or entropy, a key binding aiming only to the summary's readers
   (decision 9); K1 becomes available at the 192-bit digest, and K3 where two
   independent hashes exist (FD-242 item 3), a revisit of this module alone.
5. **`SN45`:** summary fetches are real asks through `E391`, and they are
   cover only where a profile turns publishing on; on the canonical profile
   no summary is published to fetch (decision 3), so R7's mix draws from other
   discovery or filler there. ⚑ *Said until 2026-11-22: under N1 (a) they are
   the cover supply by default*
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
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is `alg` 1, `k` in 1 to 16, the expected party's 24 digest bytes exactly, eight salt bytes, and at least 8 filter bytes within 2 MiB; anything else is a named arm |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: no count or length field (decision 10); `m` is the length's, and the fill is judged against `k` and `m` (decision 7) |
| validated before canonicalized | 180 (`:156`) | construction: one encoding per field, the party field compared whole with the expected digest's bytes, its tail included (decision 10); every bit pattern of the filter is a distinct filter |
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
| memory consumed by inserts | 400 (`:345`) | construction: an entry only for a party in `peers-heard`, a stream this node dialed, and joined nowhere, one per party, so the count is within `peers-heard`'s room and a stranger on a listener enters none (decision 12); each entry at most 2 MiB. ⚑ *Said until 2026-11-22: "the room of decision 12, after the drop of entries whose party is gone"* |
| lookup time revealing a key or its presence | 208 (`:182`) | limit: the test is `k` hashes and `k` bit reads whatever the answer; the bit reads touch addresses chosen by the mark, and the mark is the reader's own, public by the time it is asked |
| recovering the hash to aim it | 407 (`:352`), 328 (`:286`) | limit in the `insecure` form, carried in the type: the index hash is FNV-1a-64, public, and chosen content can aim bits; the effect is bounded by R-a and decision 7 (next section). `SN32`'s secure `alg` and keyed salt bind aiming to those who hold the summary, every reader of a published one (decision 9, FD-242 item 5), so the bound stays R-a and decisions 7 and 8. ⚑ *Said until 2026-11-22: "`SN32`'s secure `alg` and keyed salt replace it"* |

### Shard 11, continued: a membership filter a party publishes

Appended to the bank (`docs/banks/attack-position.md`, at its end) with these
rows; the third row's class is this design's alone, from the ruling at
`records/author-calls.md:817`, and the bank's copy does not carry it yet
(§6, residue 7).

| class | CWE | source | held by |
|---|---|---|---|
| the published filter is an offline holdings oracle: anyone holding it tests any candidate mark, unseen by the publisher, at no cost per test, and the file travels beyond adjacency since it is a value any holder serves | 203 (`:177`), 200 (`:174`) | FD-96 §5, candidate files checked against holdings (`records/findings.md:3656`, `CMPHPS:256`, `:259`) | construction for gated marks: the open builder reads the open hold only (decision 2), so no gated mark is in an open summary. For open marks: a node publishes none by default (decision 3, `records/author-calls.md:817`), so on the canonical profile no filter exists to test; under a profile that turns publishing on, a limit: they are the values any adjacent asker can already confirm (`:487`). ⚑ *Said until 2026-11-22: "whether a node publishes by default is N1"* |
| the holding count read from the filter: `n` is about `-(m/k) ln(1 - X/m)`, derived | 1230 (`:820`) | derived, §4 | limit, where a profile turns publishing on: the size of the hold is disclosed to every reader; padding the summary to size classes is `SN36`'s lever (`K70`). On the canonical profile nothing is published (decision 3) |
| with no summary held, the asker's want reaches each peer it tries that lacks the value | 200 (`:174`) | `.planning/REACH-MODEL.md:410`, level 4 at `:429` | limit, the cost the ruling accepts (`records/author-calls.md:817`): the canonical path, every `w-peer` way tried in the way list's order (decision 11); a profile that turns publishing on trades it for the first row's oracle |
| a forged or saturated filter drawing asks to its publisher, who then hears what others want | 807 (`:655`), 345 (`:303`) | | construction: a summary only skips a way and never moves one forward (decision 11, R-a), so a liar gains no place the way list did not give it; gate: a fill above `F[k]` is refused at decode (decision 7), so an all-ones filter never reaches the router. Limit: a publisher claiming a chosen mark keeps itself from being skipped for that mark, as with no summary. Its denying counterpart, a forged summary skipping a declared route, is held by construction: the branch reads no summary for a joined party (decision 11), and a summary is held only for a party heard on a stream this node dialed (decision 12) |
| chosen content aimed at a filter's bits through a weak index hash, to saturate it or to make it claim a target | 328 (`:286`) | | limit in the `insecure` form: FNV-1a-64 is public; saturation trips the builder's doubling (decision 8) and the reader's bound; a claimed target is bounded as the row above. `SN32`'s key binds aiming to the summary's readers alone, and no pinned source keys a filter its readers test (FD-242 item 5). ⚑ *Said until 2026-11-22: "`SN32` keys the indices"* |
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
  `| E<NN> | **The holdings summary: a Bloom filter over a node's open hold, bytes with their own mark that any adjacent asker fetches, judged by its reader from its own bits, read by the router only to skip a peer way, and published only where a profile turns it on.** lib/protocol/shrednet/holdings-summary.chiral, CryptoForm first per E341: HoldingsSummary (alg, k, party digest, salt, filter bits), holdings-summary-publish-canon false (records/author-calls.md:817), a profile's composed module passing true to publish; holdings-summary-build at 10 bits per mark and k = 7 from m0 = max(64, 10n rounded to 8), doubling m to a 2 MiB ceiling until its own output passes the reader's judgement, salt the FNV-1a-64 of the hold's digests in order; index i the FNV-1a-64 of salt, i and the 24 B digest, shifted right one, modulo m; holdings-summary-enc writing alg, k, the party digest, the salt little-endian and the filter, 34 B of header; holdings-summary-dec answering HoldingsSummaryRead, refusing a length below 42 or above 2 MiB, any alg but fnv1a-64, k outside 1 to 16, an unparseable or other party digest, and a fill with X * 65536 above F[k] * m, F[k] = floor(65536 * 0.01^(1/k)); holdings-summary-claims. R14 partitioned and R15 holdings | primitive | FD-242 (the rate and k, the fill refusal's precedent in Squid, double hashing's condition, Summary Cache and Squid exchange, pollution and forged queries); FD-96 §5 for the oracle; the Bloom figures derived from the formula in the design | internal | requirements 4 and 5 of the shrednet arc; .planning/REACH-MODEL.md:369-381, :418-420, :764-765; shrednet/SN17 item 3 of what its call fixes; shrednet/SN18 decision 8 | SH |`
- **Ledger row:**
  `| E<NN> | holdings-summary | design | the holdings summary: HoldingsSummary, HoldingsSummaryRead, holdings-summary-build, holdings-summary-enc, holdings-summary-dec, holdings-summary-claims, holdings-summary-crypto-form and holdings-summary-publish-canon in lib/protocol/shrednet/holdings-summary.chiral; the judge prog/gate-holdings-summary.chiral and front end tools/test/holdings-summary.sh | shrednet/SN20, E385, E341, E342, E381, E391, E402, shrednet/SN27, shrednet/SN22, shrednet/SN32, enforcement/N54 | SH |`
- **The gate's rows**, for the SPEC: C1 build then enc then dec round-trips at
  `n` = 0, 1, 2, 100 and 10,000, golden bytes at `n` = 0 and 2 with an
  asymmetric salt; C2 every built mark claims (no false negative) at each `n`;
  C3 two builds over one set are byte-identical. D1 lengths 0 to 41 are
  `hsr-length`, as is the ceiling plus one; D2 every `alg` byte 0 to 255
  lands its arm; D3 `k` 0, 17 and 255 are `hsr-k`; D4 the expected party's digest with one tail byte set, and a valid other party, are each `hsr-other-party` (decision 10; ⚑ *said until 2026-11-22: the first `hsr-party`*), the
  rows instantiating `v` at `mark-crypto-form` and `k` at `party-crypto-form`; D5 a
  filter of all ones and one at `F[k] + 1` set bits per 65536 are `hsr-fill`,
  one at exactly the bound passes. B1 builds at every `n` from 0 to 2,000
  pass the reader's judgement, and the doubling count is recorded; B2 a hold
  past the ceiling's capacity answers `none`. R1 a `w-peer` way to a party heard on a dialed stream
  and joined nowhere, whose summary denies the mark, is skipped and the next way serves, and a denying summary held for a party a later read joins leaves its joined route served (decision 11; ⚑ *said until 2026-11-22: any party's way*); R2 one with no summary
  serves; R3 a summary claiming every mark does not move its way ahead of an
  earlier one; R4 the gated router ignores open summaries; R5 a summary heard
  for a party it does not name is refused; R6 a summary heard for a party absent from `peers-heard`, and one for a joined party, are each refused by the party's refusal with the table unchanged, and an entry is dropped when its party leaves `peers-heard` (decision 12; ⚑ *said until 2026-11-22: "an entry is dropped when its
  party leaves `peers-heard` and `joined`"*); R7 `hop-table-publish-summary` under `holdings-summary-publish-canon` holds nothing and records no mark, and under `true` holds the summary and records its mark. P1 `holdings-summary-publish-canon` answers `false`. Mutants: the fill bound dropped
  (D5 red), the party check dropped (D4, R5), the index number left out of the
  hash so every index is one bit (C2 passes, Q1's rate red), the doubling
  dropped (B1), reorder in place of skip (R3), the gated router reading open
  summaries (R4), the canonical setting flipped to `true` (P1), the setting ignored by the publish (R7), the branch reading a joined party's summary (R1), the hear's party test dropped (R6).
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
  2. N1 to [[records/author-calls]], appended at the end: written and ruled
     (b), `records/author-calls.md:817`.
  3. One `research` run for the four owed questions of §2 Prior art, before
     this design's audit: written, FD-242 (`records/findings.md:6852`).
  4. `SN21`'s design takes decision 14 as an input: the signpost names the
     summary's mark. Taken, `E402` decision 17
     (`docs/arcs/parts/shrednet-SN21.md:287`).
  5. CWE 807, 328, 1230 and 672, and the offline membership oracle, for
     [[bug-classes]]. The bank's "Shard 11, continued: a membership filter a
     party publishes" is appended by this run.
  6. For the doc tier: [[banks/wire]] has no shard for the summary; once
     minted, Shard 5's line (`docs/banks/wire.md:229`) can cite this element,
     and its *"Cover is summary sync"* holds only where a profile turns
     publishing on (decision 3).
  7. For the doc tier: [[banks/attack-position]]'s "Shard 11, continued: a
     membership filter a party publishes" still names N1 as open
     (`docs/banks/attack-position.md:492`) and lacks the third row of
     §The position's last table, the asker's want with no summary held.
  8. `SN18`'s decision 8 cites `records/author-calls.md:817` as the block on
     residue 1's revisit; the ruling lifts it. The check that revisit carries
     is one, in the `w-peer` arm (decision 11), where decision 8 reads *"one
     check per arm"*.
- **Related:** [[arcs/shrednet-arc]] `SN16` (`E385`), `SN17` (`E391`), `SN18`
  (`E381`), `SN1` (`E341`), `SN41` (`E342`), `SN21`, `SN22`, `SN27`, `SN32`,
  `SN33`, `SN36`, `SN45`.

Every `E#` named here is already minted.

## 7. ⚑ Revisit SN-48, 2026-11-22: the publish default, ruled (b)

**AMEND.** Trigger: `records/author-calls.md:817`, ruled (b): a node does not
publish its holdings summary by default; a profile may turn publishing on. Its
subject is the publishing default alone. Written in place: §3 item 6, §5's
call and rationale, decision 3 (RESOLVED, P2), decision 11 (the no-summary
path is the canonical one), decision 13 (`hop-table-publish-summary` takes the
node's setting and publishes nothing on `false`), decision 14 (the signpost's
field optional), N1 (ruled, its consequences), the face
(`holdings-summary-publish-canon`), items 2 and 5 of what the call fixes,
Shard 11 continued's first two rows and a third, the asker's want with no
summary held, and §6's catalog row, ledger row, gate rows P1 and R7 with two
mutants, and residue 2, 6, 7 and 8. Every other decision holds. Hearing and
reading a summary a peer publishes is unchanged, generation and use being
independent (`SQWIKICD:38-41`). The profile that turns publishing on is no
named profile this row opens: a `(profile …)` clause carries no value
(`lib/surface/parse.chiral:822-826`), and the arc's override is a value from a
module the profile composes (`docs/arcs/parts/shrednet-SN7.md:391`). Prior
art: Squid generates a digest by default among configured peers
(`SQCFDATA:8431-8435`, FD-242); the ruling takes the other default for an
untrusted reader, the case FD-242 item 5 records the attack paper excluding.
The router reads, for a party with no summary held, nothing: its `w-peer` way
serves as `E381` decision 8 states, and the check is one, in that arm.

## 8. The DESIGN audit, 2026-11-22

**PASS, six fixes, no FLAG.** Run at `9d112a5c` with the working tree's edits,
on the bundle of `pack.py shrednet/SN20 --audit design`, text-level, no probe.
The flip minted `E405`.

- **Citation truth.** §2's citations read in place (`wire.md:229-230`, `:240`;
  `map-and-hash.md:41`, `:113`; `SN41` `:245-247`; `E385` SPEC `:193-195`,
  `:215`, `:247`, `:265`; `apc.chiral:126-130`; `buf.chiral:59-64`;
  `prelude.chiral:67-71`; `author-calls.md:605`, `:612`;
  `decision-ceremony.md:64-66`; FD-96 §5, FD-238, FD-241; `SN17` `:233`,
  `:241-248`, `:303`, `:642-644`; `SN18` `:317-353`, `:371`, `:375`). FIX:
  §2's existence-discovery row read `SN21` open; it is specced `E402`, whose
  `Signpost` carries `holdings-summary`. FIX: decision 14 DEFERRED to `SN21`
  is RESOLVED there (`docs/arcs/parts/shrednet-SN21.md:287`); what the call
  fixes, item 2, and residue 4 say so, and the ledger row names `E402`.
- **Prior art.** FIX: §2 owed four research items before this audit; FD-242
  (`records/findings.md:6852`) answers them and §2 now cites it; residue 3
  closed; the catalog row's prior-art cell names FD-242. FIX: decision 7
  cites Squid's fill refusal as its precedent. Bloom 1970 stays unread, two
  restatements standing for it (FD-242 evidence).
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist; no
  bank shard builds a filter.
- **Shape honesty.** FIX: K3's cost and §5's rationale named Kirsch and
  Mitzenmacher's result without its condition, two independent fully random
  hashes (FD-242 item 3).
- **Decision discipline.** Every DEFERRED names an existing row or minted
  element. FIX: decision 9, item 4, and two position rows claimed `SN32`'s
  keyed salt replaces the aiming limit; a published filter's readers compute
  its indices, so a key binds aiming only to them, and no pinned source keys a
  filter its readers test (FD-242 item 5). The bound stays R-a and decisions
  7 and 8.
- **Mint packet.** One element, band UNASSIGNED, the catalog row at seven
  cells and the ledger row at six, as `E404`'s; every `E#` named is minted.
- **Position sweep.** Shards 4, 1 and 11 carry a class table each, every
  class answered. The bank's copy lacks the ruling's third row (residue 7).
- **Tier.** The design cites `.planning/REACH-MODEL.md` and two pins under
  `.planning/sources/`, as every `shrednet` design and its roster do; no FIX.

## 9. ⚑ Revisit SN-51, 2026-11-22: two indices, the marks' and the party's

**AMEND.** Trigger: `records/shrednet.md` SN-50, the re-audit of `SN18` at
`697ecda0`, carrying `docs/arcs/parts/shrednet-SN18.md` §15 (3) and §16's
finding. `E381`'s table holds parties at `k` and marks at `v` and requires
`HoldingsSummary v k`; this design bound one form `l` to the summary's party
digest and to the marks it claims (decision 16, the face), and read the party
by `mark-digest-of`, which answers at `mark-crypto-form` alone (decision 10;
`E385` SPEC `:265`), where a party sits at `party-crypto-form` (`E391`'s
`party-digest-of`, E391 SPEC `:789`). Until `checker-core/CK64` two index
constants are distinct types (`E394` SPEC `:82`), so no one-index summary
loads at both seats.

The face is two indices. One index with the router adapting was weighed and
refused: the router would have to carry a `(MarkDigest k)` to a
`(MarkDigest v)`, or the summary's own constant to both, by re-wrapping the
bytes, the cast `E385`'s kind refusals and `E381`'s X2 exist to forbid
(E385 SPEC `:71`, E381 SPEC `:273-275`). A third index of the summary's own was
refused too: its `alg` is a `(MarkAlg …)` that hashes the marks' digests, so
it can move only with them, and no seat would read a constant of its own
(`SN1` question 2, `docs/arcs/parts/shrednet-SN1.md:254`, a constant per
part, and the summary's parts are `E385`'s). The three questions `SN18` §16 put:

- **The module constant.** `holdings-summary-crypto-form` leaves; the module
  owns no index constant, and holders name `mark-crypto-form` at `v` and
  `party-crypto-form` at `k` (decision 16).
- **The `alg`.** `(MarkAlg v)`: it hashes the claimed marks' digests and
  upgrades with `mark-crypto-form` under `SN32` (decision 16, item 4 of what
  the call fixes unchanged).
- **The decoder generic in `k`.** It parses no digest: bytes 2 to 25 must
  equal `mark-digest-bytes k` of the expected digest, tail included, and the
  decoded `party` is that expected digest (decision 10). The one parse of a
  party digest stays `E391`'s `party-digest-of`, at its constant alone (E391
  SPEC `:789-792`). `hsr-party` leaves, since a malformed field and another
  party are one refusal, `hsr-other-party`.

Written in place: decision 10, decision 16, the face (`:361-385`, the
constant out, `HoldingsSummary` and `HoldingsSummaryRead` over `v k`, the four
signatures, `summaries` keyed by `(MarkDigest k)` as `SN18` §15 has it), Shard
4's rows on the language and canonical form, §6's gate row D4. Lines keep
their numbers. Not changed: §6's catalog and ledger rows, which record the
mint; the live rows `docs/elements/catalog.md:836` and
`docs/elements/ledger.md:658` take the two indices and drop the constant.
Every other decision, the forks, the byte layout and the router check hold.

Prior art: Squid's digest header carries no peer identity, only version,
capacity, counts, mask size, bits per entry and hash count
(`SQSTOREDIG:537-544`); items enter as store keys (`SQSTOREDIG:302`) and the
peer is bound outside the digest, by the host it is fetched from
(`SQPEERDIG:242`). The two domains are separate there as here; `SN20` binds
the publisher inside the bytes because a summary is fetched by mark from any
holder (decision 12). FD-242 pins the files. No further search was run: no
claim here rests on how another system types the two domains, and no research
is owed.

Next: `pipeline-audit` re-audits this design at §9; then `SN18` §16's next
step and `E381` SPEC Step 0 read this revisit as landed, and
`pack.py E405 --spec --start`.

## 10. DESIGN re-audit, 2026-11-22, after SN-51

**PASS, four fixes, no FLAG.** On the bundle of `pack.py shrednet/SN20 --audit
design` with the working tree's edits, text-level, no probe. `E405` is
minted, so nothing mints and the roster row stays `minted`; status stays
`audited`. Lines 1 to 638 keep their numbers.

- **Citation truth.** Decisions 10 and 16 and §9 read in place: `E385` SPEC
  `:71` (the kind refusals), `:189-193` (the three constants, `MarkAlg`),
  `:265` (`mark-digest-of` at `mark-crypto-form`); `E394` SPEC `:82` (distinct
  constants distinct types before `CK64`); `E381` SPEC `:68`, `:273-275`
  (X2); `docs/arcs/parts/shrednet-SN1.md:254`; `SQSTOREDIG:302`, `:537-544`;
  `SQPEERDIG:242`. FIX: `E391`'s `party-digest-of` runs to `:792`, where
  *"No parse generic in the index"* sits; decision 10 and §9 cite `:789-792`.
  FIX: §9 named *"§16"* bare; it is `SN18`'s.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, and
  `HoldingsSummary` is named in no `.chiral`, `.prog` or `.port`.
- **Shape honesty.** The forks stand. §9 weighs one index with the router
  adapting, two, and a third of the summary's own, each refused or taken on a
  cited ground.
- **Decision discipline.** Decision 16 rests on settled documents (`SN1`,
  `E385` and `E394` SPECs, all audited; `SN18` §15, audited); `E381`'s SPEC,
  `draft`, is cited beside them for X2 alone. FIX: §1's requirement-5 line
  said the summary carries *"the `CryptoForm` index"*; it carries the two
  (`:33`). FIX: decision 12 keyed `summaries` by a party's mark where the face
  and `SN18` §15 key it by the mark's digest (`:324`).
- **Mint packet.** Nothing mints. §6's catalog and ledger rows record the
  mint; the live rows (`docs/elements/catalog.md:836`,
  `docs/elements/ledger.md:658`) carry the two indices and no constant. Gate
  row D4 names `hsr-other-party` for both its cases; the mutant dropping the
  party check still reddens D4 and R5.
- **Position sweep.** Shard 4's language and canonical-form rows name the
  whole-field compare; no class is added, the compared bytes being the
  publisher's public digest.
- **Prior art.** §9's Squid reading, FD-242's pins; nothing owed.

Next: `SN18` §16 and `E381` SPEC Step 0 take this revisit as landed (a
pointer each); `pack.py E405 --spec --start`.

## 11. ⚑ Revisit SN-57, 2026-11-22: `SN18`'s SN-55, the summary check over a party nothing joined

**AMEND.** Trigger: `records/shrednet.md` SN-55, `SN18`'s revisit against
FD-247 (`docs/arcs/parts/shrednet-SN18.md` §17 `:1368-1499`, re-audited
§18): `SN18` decision 8 (`:375`) reads `summaries` only when `joined` holds no
entry at the party's digest, decision 4 (`:371`) never serves a joined party
from `peers-heard`, and the hear (`:348`) admits a party only from a stream
this node dialed, one party per link. Its residue 2 (`:1473-1478`) names
decision 11, R1 and R6. Each was read against the trigger, and all three
moved.

- **Decision 11** read `summaries` at every `w-peer m`. It now reads them
  only for a party nothing joined, in `hop-table-way`'s branch where `SN18`
  §15 seated the check, and says why: a summary's party is self-asserted until
  `SN33`, and skipping a declared route on it is the override `SN18` decision
  4 refuses. The prior art honours a negative claim only from its claimant
  over an authenticated stream (BITSWAP12:183, LP2PKAD:339, FD-247 item
  4(f)). The cost is `SN18` §17's: one wasted ask and its retry for a joined
  party lacking the value.
- **Decision 12 and R6.** With no arm reading a joined party's summary, the
  question `SN18` left here is whether the hear refuses one. Weighed:
  (a) accept it and keep it until the party leaves `peers-heard`, unread
  state up to 2 MiB an entry; (b) refuse it at the hear, and drop an entry
  whose party a later read joins. (b) is taken: an entry nothing reads is
  memory spent on a stranger's bytes, and `joined` never shrinks within a
  table (`SN18` decision 15), so a joined party's summary is never read in
  that table. The same test then gives the other half: an entry whose party is
  in no `peers-heard` entry is read by no branch either until the party is
  heard, so the hear refuses it too, and the one test, in `peers-heard` and
  not in `joined`, serves admission and the drop. Since `SN18` §17
  `peers-heard` admits only a stream this node dialed, a summary is now held
  only for a party this node chose and reached, libp2p's queried-peers-only
  rule (KADDHTGO:608), as Squid fetches each configured peer's digest from that
  peer's own host (`SQPEERDIG:242`, FD-242, as §9 reads it). Every entry names a distinct party in
  `peers-heard`, so the count stays within that room and the hear's own room
  check (`SN18` §15, `hop-table-summary-full`) can never fire; the bound is
  structural. The drop's joined half changes no answer, since decision 11
  reads no joined party's summary; it frees the entry. The cost: a program
  must hear a peer before its summary, and a summary fetched for a party
  reached only by a declared route is refused, the route serving unskipped as
  it would anyway.
- **R1** takes a party heard on a dialed stream and joined nowhere, and gains
  the case `SN18` §6 already names for `E381`: a denying summary held for a
  party a later read joins leaves its joined route served. **R6** gains the
  two refusals and drops on leaving `peers-heard`. Two mutants join §6's
  list: the branch reading a joined party's summary (R1 red), the hear's party
  test dropped (R6 red). The drop's joined half alone has no mutant that
  answers differently through the face, joined parties being read by no
  branch; it shares the one test with admission, so R6's mutant reaches it.

Written in place: decision 11 (`:323`), decision 12 (`:324`), decision 15
(`:327`), the face's hear and branch comments (`:383`, `:385`), Shard 11's
memory row (`:467`), Shard 11 continued's forged-filter row (`:483`, the
denying counterpart), §6's R1, R6 and mutants (`:517-526`). Lines 1 to 736
keep their numbers. Every other decision, the forks, the face's types and the
byte layout hold; `E405`'s module moves nothing.

**What `E381`'s SPEC must carry** (by the `revisit` of that SPEC `SN18` §17
already owes; this run does not edit it, nor `SN18` §15's def text at
`:1228-1236`): `hop-table-hear-summary` tests the party first, in
`peers-heard` and not in `joined`, refusing by an arm of its own, the table
unchanged and nothing decoded; the drop deletes keys failing the same test;
`hop-table-summary-full` withdrawn, unreachable; G17 already hears P and Q
first; G19 gains a summary for an unheard party refused and one for a joined
party refused, the arm read; the two mutants above, red G17 (the joined case
`SN18` §6 names) and G19.

**Prior art.** FD-247 items 1, 2, 4(d), 4(f) and FD-242's Squid pins; no
query beyond them was run, since no claim here rests on a source they do not
pin. FD-247's not-found list holds: no source places a holdings filter check
against a configured route.

Next: `pipeline-audit` re-audits this design at §11; `E405`'s SPEC takes the
mutant mapping; the `E381` SPEC revisit carries the list above.

## 12. DESIGN re-audit, 2026-11-22, after SN-57

**PASS, one fix, no FLAG.** Text-level, read narrowly against §11's
citations; no probe, no compiler. `E405` is minted, so nothing mints and the
roster row stays where it is; status `:8` stays `audited`. Lines 1 to 736
keep their numbers.

- **Citation truth.** `SN18` decision 4 `:371`, decision 8 `:375`, decision
  15 `:382`, the hear `:348`, the room `:349-353`, §15's hear def
  `:1228-1236`, §17 `:1368-1499` and its §6 joined-summary case `:486` read
  as cited; FD-247 (`records/findings.md:6920`) items 1 (LP2PKAD:339), 2
  (KADDHTGO:608), 4(d) and 4(f) (BITSWAP12:183); `SQPEERDIG:242`, the digest
  URL built from the configured peer's host; this file's last Shard 11
  continued row `:486`. FIX: §11 cited `SN18`'s residue 2 at `:1474-1478`;
  it begins at `:1473`.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, and
  `hop-table-hear-summary` and `HoldingsSummary` are named in no `.chiral`,
  `.prog` or `.port`.
- **Shape honesty.** R-a stands, narrowed by decision 11 to a party nothing
  joined. §11 weighs two options at the hear, each with its cost; the
  structural bound is argued (after the drop every entry names a distinct
  party of `peers-heard` other than the one heard, so the count is below the
  room) and holds.
- **Decision discipline.** Decisions 11 and 12 cite `SN18` decisions 4, 8 and
  15 and §17, audited PASS at §18, and FD-247. No NEEDS-AUTHOR: refusing
  state no branch reads and a heard input overriding a declaration each have
  one hardened side under `records/author-calls.md:605`, `:612`.
- **Mint packet.** Nothing mints. §6's gate rows R1 and R6 and the two
  mutants are router rows, carried by `E381` §11 as G17 and G19; the live
  rows `docs/elements/catalog.md:836` and `docs/elements/ledger.md:658` claim
  nothing §11 moved, the catalog's *"read by the router only to skip a peer
  way"* still true of the narrowed check.
- **Position sweep.** Shard 11's memory row and Shard 11 continued's
  forged-filter row are amended in place; the bank already carries the
  denying class, *"a summary nobody signed skipping a declared route"*
  (`docs/banks/attack-position.md:621`), from SN-55.
- **Prior art.** FD-247 and FD-242 cover both forks; nothing owed.

Next: `E405`'s SPEC carries the mapping and is re-audited; the `E381` SPEC
revisit `SN18` §17 owes takes §11's list.
