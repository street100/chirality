---
row: crypto-primitives/K29
arc: crypto-primitives
title: the inclusion proof: the sibling path a `give` carries for one parcel of a `chunked n` mark, its encoding, its verification against the root alone, and the leaf against internal separation that makes a forged path unconstructible. `.planning/REACH-MODEL.md` §12 prices it at one hash plus log(n) siblings riding the give ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** The verified-subtree cache: an internal node verified against the root is tagged under `K45`'s law, the root's mark standing as the object's identity, so a later parcel under it verifies its path only up to that node. **Saves** per later parcel the hashes between the cached node and the root, estimated at `.planning/CRYPTO-OPTIMIZATION.md:215` and `unmeasured`. **Costs** one tag per cached node, held against requirement 5's floor. **Security condition:** the node is verified against the root before it is tagged, and its entry dies with that root's mark. A give shortened to the cached node needs the ask to name it, which tells the holder what the asker has already verified.
kind: primitive
origin: new
req: 2, 3; read with 5 and 7
status: blocked
blocked-on: NEEDS-AUTHOR 4, whether an ask names what its asker has already verified so the give carries a shortened path
updated: 2026-10-15
---

# crypto-primitives/K29: the inclusion proof and the verified-subtree cache

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one parcel of a `chunked n` mark arrives in a `give` with a
  sibling path. The path has a fixed byte encoding that a receiver parses at
  exactly one length or refuses. It verifies against the mark's root, `size`
  and `n` alone, with every node's input type separated, so no path is valid
  for bytes that are not that parcel. Widened: nodes a verified path has
  authenticated are kept, so a later parcel of the same mark stops climbing at
  the first kept node it reproduces
  (`docs/arcs/crypto-primitives-arc.md:230`).
- **Serves:** requirements 2 and 3 of [[arcs/crypto-primitives-arc]], the
  row's own column (`:230`): 2's module that takes no parameter the published
  object lacks (`:102`), and 3's check by laws and a differential beside the
  vectors (`:107`). It reads requirement 5's 4 KB floor (`:139-141`) for the
  cache and requirement 7's wire budget (`:145`) for the path.
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04 at `0338e4c`.

- **Bank:** none of the thirteen bank files under `docs/banks/` names a hash
  tree, a parcel or an inclusion proof. `K6`'s design found the same and
  reported the owed bank (`docs/arcs/parts/crypto-primitives-K6.md:40-45`).
  This run sits outside the bank's write surface, so the owed bank is carried
  in §6 again. The concept's shards are designs in this arc, `E217`'s
  element, the reach model and three pinned sources, listed below.

| what exists | where | rung | reached by |
|---|---|---|---|
| `chunked n` commits to a tree root; one parcel proves it belongs to this value alone | `.planning/REACH-MODEL.md:74-77` | DESIGNED (agent tier) | `K6`, this row |
| the parcel count derives from `size` and `chunk`, and nothing carries it | `.planning/REACH-MODEL.md:79-82` | DESIGNED (agent tier) | `E217`, this row's path length |
| one ask per parcel, each routed alone, drawn from a bus, a cache and a tether at once | `.planning/REACH-MODEL.md:314-316` | DESIGNED (agent tier) | the cache's out-of-order case |
| verifying a parcel costs one hash plus log(n) siblings, and the path rides the give | `.planning/REACH-MODEL.md:584` | DESIGNED (agent tier, supporting only) | this row |
| `ask M` goes out and `give M bytes` comes back, checked against `M` | `.planning/REACH-MODEL.md:35` | DESIGNED (agent tier) | the verify's inputs |
| sharing one header across a value's packets costs per-packet unlinkability | `.planning/REACH-MODEL.md:649` | DESIGNED (agent tier) | NEEDS-AUTHOR 4 |
| a hop reading `size` and `chunk` is §9's level-4 disclosure, "which value is wanted" | `.planning/REACH-MODEL.md:89-90`, `:428` | DESIGNED (agent tier) | NEEDS-AUTHOR 4 |
| the mark's `chunk` field, `n >= 1`; acceptance `held`/`short`/`over`/`mismatch` | `docs/arcs/parts/crypto-primitives-K5.md:215-232` | DESIGNED (`E217`, `docs/elements/ledger.md:488`) | this row |
| the tree: binary, left subtree full holding the largest power of two below the count; leaf, node and root under `g-leaf` `0x02`, `g-node` `0x03`, `g-root` `0x04`; the root absorbs `size` and `n`; in a keyed domain `x-leaf`, `x-node` and `x-root b` at 16 B over the band | `docs/arcs/parts/crypto-primitives-K6.md:154-164`, `:375-381`, `:389-437` | DESIGNED, row `designed`, `status: blocked` | this row consumes it whole |
| the per-parcel check and the path builder, gated by `K6`'s checks 3 and 5; step constructors and node functions private to `K6`'s module | `docs/arcs/parts/crypto-primitives-K6.md:389-406`, `:521-526`, `:346-358` | DESIGNED | this row wraps the check |
| `K6` defers the proof's encoding and the cache to this row | `docs/arcs/parts/crypto-primitives-K6.md:126-127`, `:461` | DESIGNED | this row |
| the keyed regime's tree, K-root or K-all | `records/author-calls.md:692`; `docs/arcs/parts/crypto-primitives-K6.md:250-358` | `ruled` 2026-10-14 (c), keyed by layer: a band keyed from a site-declared floor up, K-root and K-all its two ends (CP-51) | the keyed steps are 16 B E244 tag-only calls, typed `(High i)`, the unkeyed `Low`; Q3 and Q7, amended 2026-10-15 (§5, Question 7) |
| the unkeyed chaining value's length; narrowed 2026-10-14 to the unkeyed steps, every keyed step 16 B; FD-134 recommends 48 B for value trees | `records/author-calls.md:693`; `records/findings.md:4410` | `unreviewed` | every `Low` step's byte length |
| a lone parcel's path at 4 KiB parcels in 1 GiB: 1,152 B at 64, 864 B at 48 and 576 B at 32; under the band 1,152 B at `b-sealed` (864 B at 48, CP-67) and 288 B at `b-open`, `ℓ = 64` | `docs/arcs/parts/crypto-primitives-K6.md:484-485`, table at `:179-186`; band table at `:283-290` | computed by `K6`, unmeasured on this backend | §4's pricing |
| the use label, prefix-free, `DigestUse` in `0x00` to `0x3F` | `docs/arcs/parts/crypto-primitives-K23.md:153-166` | DESIGNED (`E207`, `docs/elements/ledger.md:478`) | the separation |
| SHAKE256 over Keccak-p[1600, 24], the label absorbed first | `docs/elements/ledger.md:477`; `records/author-calls.md:670`, `:673` | DESIGNED (`E206`) | every node call |
| the cache law: a cached fact is a tag under its owner's key over the object's identity, the verifier, the epoch and the use label | `docs/arcs/crypto-primitives-arc.md:701` | row `open`, `unminted` | the cache's tag |
| a cached verdict's tag is 16 B, and the keyed permutation's | `docs/arcs/crypto-primitives-arc.md:701`, against `records/author-calls.md:637` | ruled at `:637` | the tag's cost |
| KO1, the precedent for caching a verified fact under a local MAC | `docs/arcs/crypto-primitives-arc.md:770`, `:778` | unrun, no `FD` row | `K45` |
| tree to subtree: **P**, a verified node tagged locally; **E**, the hashes between the cached node and the root; "the cache has no row" | `.planning/CRYPTO-OPTIMIZATION.md:215` | principle and estimate (agent tier) | this row's widening |
| the floor is 4 KB of RAM; the wire is the second budget; verification cached as tags | `records/author-calls.md:628` | ruled | the cache's bound, the path's bytes |
| Merkle consistency proofs prove an append-only log, at `ceil(log2(n)) + 1` nodes | `records/findings.md` FD-108 at `:3870` | measured outside | out of scope, §3 |

**The outside sources, every one pinned.**

- **RFC 9162** (`RFC9162`, raw, pinned 2026-09-24). A leaf is
  `HASH(0x00 || d[0])` and a node `HASH(0x01 || left || right)`, split at "the
  largest power of two smaller than n" (RFC9162:337-343), and RFC9162:355 states
  the reason, "this domain separation is required to give second preimage
  resistance". The inclusion proof is "the shortest list of additional nodes"
  needed to compute the root (RFC9162:401-411), defined recursively at
  RFC9162:424-430. Verification walks two counters, `fn` the leaf index and `sn`
  the last index, refuses an index at or past the size and a path that runs
  out early or late, and compares the computed root (RFC9162:442-470). On the
  wire the proof carries `leaf_index`, `tree_size` and a length-prefixed vector
  `NodeHash inclusion_path<0..2^16-1>` (RFC9162:1212-1216). Verifying a
  complete list in order keeps a stack whose height is the count of trailing
  ones in the index (RFC9162:366-392). RFC 6962's two calculations are the
  same, read in `records/findings.md` FD-52 at `:1270`.
- **Bao** (`BAOSPEC`, raw, pinned 2026-09-24). A slice carries the parent
  nodes above a chunk in pre-order, root first (BAOSPEC:47-60), and the decoder
  "verifies the chaining value (CV) of each node as it's read"
  (BAOSPEC:86-87). The length counts as validated only once the final chunk is
  validated (BAOSPEC:90-93). Bao has a published decoder state for in-order
  verification and no cache that persists past one decode.
- **Queries run where nothing matched.** `records/findings.md` holds no row on
  a cache of verified tree nodes kept past one session, and no pin for
  BitTorrent v2's piece layers, which the session recalls from memory as the
  nearest deployed precedent, unpinned. `K45`'s KO1 is the research run that
  owes the precedent for a cached verified fact (`docs/arcs/crypto-primitives-arc.md:770`).

## 3. The delta

`K6` holds the node functions, the shape, the root, the path builder and the
per-parcel check (`docs/arcs/parts/crypto-primitives-K6.md:125-127`). Its
labels already give the leaf and internal separation that RFC9162:355 asks
for, and its gate check 5 convicts a leaf and a node on one tag (`:525-526`).
Nothing below is in it.

1. **The path's bytes.** No encoding exists for the sibling list: its order,
   whether it carries an index, a count or direction bits, and the exact
   length a receiver parses or refuses.
2. **The verified-node store.** Nothing keeps a node a verified path has
   authenticated. Nothing states which nodes may enter, how a later check
   finds one, what bounds the store at the 4 KB floor, or when an entry dies.
3. **The shortened give.** Nothing states whether an ask names what its asker
   already holds, so the holder can leave the upper path out. That is a
   disclosure against wire bytes, two ruled budgets pulling apart.

Merkle consistency proofs are out of scope. A `chunked n` mark names one fixed
value, so no second tree size exists to prove consistency against. FD-108's
consistency proofs serve a log that grows.

**Verdict:** a real delta, smaller than the row's title. The encoding and the
store are designable now over `K6`'s shape, with the chaining length `ℓ` left
as a parameter of the design and no parameter of the module. The keyed steps
are `K6`'s band, ruled (Q3), and `ℓ`'s value waits on `K6`'s NEEDS-AUTHOR 6. The tag on an entry waits
on `K45`. The shortened give is the author's. ⚑ *2026-10-15: this said the keyed top step waited on an author call; `records/author-calls.md:692` ruled the band.*

## 4. The shapes

Four questions. The tree settles the first; the second and third take shapes;
the fourth is the author's.

### Q1 The path's bytes: the tree settles it

`K6`'s split is RFC 9162's split: "the largest power of two below the count"
(`docs/arcs/parts/crypto-primitives-K6.md:375-376`) against "the largest power
of two smaller than n" (RFC9162:339, :424). So the tree shape, the path
`PATH(i, D_N)` (RFC9162:428-430) and its length are RFC 9162's. Three things
fix the encoding.

- **Order: bottom-up, leaf's sibling first.** That is RFC 9162's order, built
  by appending at each level of the recursion (RFC9162:428-430), and its
  verifier consumes it in that order (RFC9162:450-466). A path cut short by
  the store (Q2) is then a prefix, and the cut drops its tail.
- **No index, no count, no direction bits, no length prefix.** RFC 9162
  carries `leaf_index`, `tree_size` and a length-prefixed vector because a log
  proof travels apart from its query (RFC9162:1212-1216). Here the asker
  supplies all three. `i` is the parcel it asked for (`.planning/REACH-MODEL.md:35`,
  `:314`), and `N = ceil(size / n)` comes from the mark (`:79-82`). The depth
  `d(i, N)` follows from the recursion: `d(0, 1) = 0`; for `N > 1`, with `k`
  the largest power of two below `N`, `d(i, N) = 1 + d(i, k)` when `i < k` and
  `1 + d(i − k, N − k)` otherwise. Each side at each level is read off the
  same recursion, as RFC 9162's `fn`/`sn` walk reads it (RFC9162:446-466). An
  index taken from the ask needs no trust. A check that passes at `i` proves
  the bytes are parcel `i` unless two node inputs collide, since `K6`'s root
  absorbs `size` and `n` and every step's left-right order is fixed by `i`.
- **Length: exactly `d(i, N) · ℓ` bytes at the seam, and in a keyed domain Q3's sum over the band's `Low` and `(High i)` steps.** Any other length is refused at the
  parse, before a hash runs. `i >= N` is refused as RFC9162:442-444 refuses it,
  and `N = 0` has no parcel and no path. ⚑ *2026-10-15: this gave `d(i, N) · ℓ` for every path; under `records/author-calls.md:692` a keyed step is 16 B.*

The top step differs from RFC 9162's. `K6`'s root is
`SHAKE256(enc(g-root) || left_encode(size) || left_encode(n) || C)` with `C`
the top split's two children (`docs/arcs/parts/crypto-primitives-K6.md:396`, `:401-402`),
so the path's last element is the top split's other child, and the verifier's
last step calls `g-root` at the seam, or `E244`'s tag-only call under `x-root b` in a keyed domain (`:399`), where RFC 9162 calls `0x01`. The path's length and
order are unchanged by that.

### Q2 The verified-node store

What may enter is settled. When a check returns `held`, the root equal to the
mark's binds every node on the path, the ones computed and the siblings
supplied, unless a node input collides. So every one is authenticated, and
only nodes from such a check may enter. An entry is keyed by the leaf range
`[a, b)` its node covers under that mark. In `K6`'s shape a range names one
node, so a later check that reproduces the entry's value, `ℓ` B for a `Low` node and 16 B for a `(High i)` one (Q3), at
the same range has proved the rest of its path without climbing it.

#### Shape S1: a frontier held in the verifier's state for one fetch

- **Form:** a linear value the verify session threads through each parcel
  check of one mark. After a parcel checks, the store keeps the authenticated
  siblings to the right of its path, which are the nodes later parcels of an
  in-order fetch meet. That is RFC 9162's in-order stack (RFC9162:366-392) and
  Bao's decoder state (BAOSPEC:86-87). The store holds at most
  `ceil(log2 N)` entries. Where the target's declared budget holds fewer
  (`K13`), it keeps the entries with the widest ranges, since a wide entry
  ends the climb for every later parcel under it. Capacity 0 is the
  check unchanged. A parcel out of order (`.planning/REACH-MODEL.md:314-316`)
  is checked by the full climb and still answers correctly. The store dies
  when the session ends, and so with the mark.
- **Costs:** resident `ℓ` B plus a 16 B range key per entry. At 1 GiB in
  4 KiB parcels, `N = 2^18`, that is at most 18 entries: 1,440 B at
  `ℓ = 64`, 1,152 B at 48, and 576 B under `b-open`, whose entries are all 16 B (Q3). At the floor the 1,440 B is about a third of 4 KB (1,152 B, about 28%, at 48; CP-67), which
  is why the bound is the target's to declare. **Saves** in an in-order full
  fetch: each internal node is computed about once over the whole fetch rather
  than once per parcel above it. Per parcel at those numbers, `K6`'s count gives
  31 calls for the leaf and one per binary node at `ℓ = 64`
  (`docs/arcs/parts/crypto-primitives-K6.md:174-177`), so about 49 calls
  without the store against about 32 with it; under `b-open`, about 29.5 against about 12.5 (`:283-292`). Computed by hand from that count,
  structural, `unmeasured` on this backend.
- **Forbids:** an entry that outlives its fetch, and an entry made from
  anything but a passed check.

#### Shape S2: every entry a tag under `K45`'s law

- **Form:** as the row is written. Each authenticated node is stored with a
  tag under the owner's key over the mark as the object's identity, the range,
  the value, the verifier's version and the epoch
  (`docs/arcs/crypto-primitives-arc.md:701`). A later check verifies the tag
  and then compares. The store may persist past one fetch and across
  processes, sealed under a custody key when held outside registers (`:701`).
- **Costs:** a 16 B tag per entry (`records/author-calls.md:637`, read at
  `:701`) and one keyed call per use. Against Q2's estimate, a use that skips
  `h` node calls saves `h − 1`. The tag's construction, its context and its
  invalidation are `K45`'s, an open row whose precedent research, KO1, is
  unrun (`:770`, `:778`).
- **Forbids:** what S1 forbids within a fetch, and storage that a party
  without the key could edit unseen.

S2's tag wraps the entry S1 defines: the same range, value, admission rule and
death with the mark. So the shapes stack, and the fork is only whether an
in-session entry carries a tag.

### Q3 The keyed regime: the band, ruled; the chaining length: deferred

In a keyed domain the path runs under `K6`'s band (`docs/arcs/parts/crypto-primitives-K6.md:250-308`, ruled at `records/author-calls.md:692`). With the floor `k`, parcel `i` sits at `i' = i mod 2^k` in block `j = floor(i / 2^k)`, a block of `s = min(2^k, N − j · 2^k)` parcels among `M = ceil(N / 2^k)`. Its path is `d(i', s)` `Low` steps of `ℓ` B, then `d(j, M)` `(High i)` steps of 16 B, each an `E244` tag-only value.
`d(i', s) + d(j, M) = d(i, N)` at every `i`, because `K6`'s split peels whole blocks, so Q1's order and step count hold and only the widths move: the parse refuses any length but `d(i', s) · ℓ + d(j, M) · 16`.
`b-sealed`, K-root, has no `(High i)` step; `b-open`, K-all, has no `Low` step. The verifier reads the band from the mark's type, as it reads `i` and `N` from the ask and the mark.
Checked 2026-10-15 by a scratch script for `N` from 1 to 300 and `k` from 0 to 9, every `Low` step below every `(High i)` step; at 1 GiB in 4 KiB parcels it gives `K6`'s path lengths (`:283-290`). The step types, the slice rule and an intermediate floor are §5's Question 7.
`ℓ` sets the bytes per `Low` step and nothing else here. It is `K6`'s, open at `records/author-calls.md:693`.
⚑ *2026-10-15: this deferred both to `K6`, with K-root keying the top step alone, K-all every step, and the encoding unchanged either way. `:692` ruled the band, and a keyed step is 16 B, so a keyed path's length is the sum above.*

### Q4 The shortened give: the author's

Under any store, the asker can always cut its own climb. Whether the wire is
cut too depends on the ask.

- **G-full: every give carries the whole path.** The store saves hashes only.
  The holder learns nothing beyond the ask. At 1 GiB in 4 KiB parcels an
  in-order full fetch carries 1,152 B of path per 4,096 B parcel, about 28%,
  at `ℓ = 64` at the seam and under `b-sealed` (864 B, about 21%, at 48; CP-67) (`docs/arcs/parts/crypto-primitives-K6.md:183`), and 288 B, about 7%, under `b-open` (`:283-290`).
- **G-short: the ask names the depth at which the asker holds an entry, and
  the give carries only the path below it.** The same fetch carries each node
  about once, near `ℓ / n`, about 1.6% (about 1.2% at 48; CP-67) (`docs/arcs/parts/crypto-primitives-K6.md:183`, `:188-191`), and near `16 / n`, about 0.4%, under `b-open`.
  The ask then tells the holder what the asker has verified. Across one fetch's
  asks, the named depths follow the fetch's order, so a holder, or one that
  pools what several holders saw, can link per-parcel asks into one fetch.
  That is the unlinkability `.planning/REACH-MODEL.md:649` prices for a shared
  header, and it leans toward §9's level 4, "which value is wanted" (`:428`).
- **G-profile:** G-full canonical, G-short a profile's option, carried in the
  ask's type so a receiver knows which it is reading.

## 5. The call

- **Q1, chosen: the tree's shape,** RFC 9162's bottom-up audit path over
  `K6`'s nodes, with no index, count, direction bits or prefix, refused at any
  length but Q3's, `d(i, N) · ℓ` at the seam. The row is `direct` on this half. RFC 9162's shape
  is `K6`'s (`docs/arcs/parts/crypto-primitives-K6.md:375-376`; RFC9162:339),
  the asker holds `i` and `N` (`.planning/REACH-MODEL.md:35`, `:79-82`), and the
  wire is a ruled budget (`records/author-calls.md:628`).
- **Q2, chosen: S1 built here, and whether its entries are tagged is
  `K45`'s.** S1's admission rule, range key, bound and death with the mark
  hold under either answer. S2 adds a field and a check around the same entry,
  and `:628` rules "verification cached as tags under the conditions
  `.planning/CRYPTO-OPTIMIZATION.md` §4 states", conditions `K45` writes. This
  run neither drops the row's tag nor builds a tag whose law is unwritten.
- **Q3:** the band's path, ruled at `records/author-calls.md:692`, below as Question 7; `ℓ` deferred.
- **Q4:** NEEDS-AUTHOR 4.

**The separation.** RFC 9162 separates leaf from node by one prefix byte
(RFC9162:337, :343, :355). Here `K6`'s labels do it, `g-leaf`, `g-node` and `g-root` at the seam and `x-leaf`, `x-node` and `x-root b` in a keyed domain (`docs/arcs/parts/crypto-primitives-K6.md:408-437`), each a prefix-free
`E207` string, and the root's label also separates the root from any node.
This row adds no arm: the store keys by range and computes no hash of its own.
Under S2 the tag's label is `K45`'s.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1159`):

| placement | the proof | the store |
|---|---|---|
| type indices | at the seam none; in a keyed domain the band `b`, an erased index from the mark's type, and the step kinds by position (§5, Question 7); the path's length is a run-time function of `i`, the mark and `b`, refused at parse | the mark it serves, so an entry for one root cannot answer a check against another; each entry `Low` or `(High i)`, as `K6`'s check returned it |
| grades in and out | the parcel's grade in, the root's out, as in `K6` | none beyond the parcel's |
| witness | `K6`'s `held`, made by the check alone; forgeable until GAP-28 and PRB-112 close (`docs/arcs/parts/crypto-primitives-K5.md:258`) | an entry is admitted only from a `held` witness |
| effects | none: parse and check are total and pure | none in S1; a tag check under S2 reads a key, `K45`'s |

**Requirement 7.** The check is per parcel and symmetric, with no public-key
call (`.planning/REACH-MODEL.md:584`), and the store adds only comparisons, or
under S2 one keyed call. `K33` holds the declaration.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The path's order and fields | RESOLVED | bottom-up siblings only; RFC9162:428-430, `K6`'s shape at `docs/arcs/parts/crypto-primitives-K6.md:375-376`, `.planning/REACH-MODEL.md:35`, `:79-82`, `records/author-calls.md:628` |
| 2 | Leaf against internal separation | RESOLVED | `K6`'s labels, `docs/arcs/parts/crypto-primitives-K6.md:408-437`; RFC9162:355 states the need |
| 3 | What may enter the store, its key and its life | RESOLVED | only nodes of a path that checked, keyed by range under one mark, dying with the session; the row's own security condition (`docs/arcs/crypto-primitives-arc.md:230`) |
| 4 | Whether an ask names what its asker has verified, so the give is shortened | NEEDS-AUTHOR | wire against unlinkability, two budgets; recommended G-profile, below |
| 5 | Whether an in-session entry carries a tag, and the tag's form | DEFERRED(`K45`) | `docs/arcs/crypto-primitives-arc.md:701`, KO1 unrun at `:770`; `records/author-calls.md:628` |
| 6 | The chaining value's length `ℓ` | DEFERRED(`K6`) | open at `records/author-calls.md:693`, `unreviewed`, narrowed to the `Low` steps; FD-134 (`records/findings.md:4410`) recommends 48 B for value trees, for the author's veto |
| 7 | The keyed regime's top step, or every step | RESOLVED | the band, ruled at `records/author-calls.md:692` and carried by `docs/arcs/parts/crypto-primitives-K6.md:250-358`: `Low` steps of `ℓ` B below `(High i)` steps of 16 B, `b-sealed` and `b-open` its two ends; Q3, and Question 7 below |
| 8 | The store's bound on a given target | DEFERRED(`K13`) | the declared RAM, `docs/arcs/crypto-primitives-arc.md:214`; requirement 5 at `:139-141` |

⚑ *2026-10-15: row 7 read DEFERRED(`K6`), open at `records/author-calls.md:692`. The author ruled the band on 2026-10-14, and `K6`'s Q4 carries it.*

**Question 7, as ruled.** `K6` builds the band, its step types and its
privacy (`docs/arcs/parts/crypto-primitives-K6.md:250-358`). Three things fall
to this row.

- **A wire step claims nothing until it checks.** `Low` is a value from `E206`
  under `g-leaf` or `g-node`, and `(High i)` a value from `E244` under key `i`
  (`docs/arcs/parts/crypto-primitives-K6.md:339-345`). A sibling read off a
  give is neither until the root matches, and under `enforcement/N54` only
  `K6`'s module builds or opens either (`docs/arcs/enforcement-arc.md:608`).
  So this row's parse yields the path as bytes cut at Q3's positions, each
  segment marked `Low` or `High` by position and typed as unchecked, and
  `K6`'s check takes those segments. On `held` the check returns the path's
  nodes typed `Low` or `(High i)`, and those are the only values the store
  admits. Q2's admission rule then holds by type, since this module builds no
  step. On the holder's side the path to bytes is `K6`'s export, since
  serializing a step opens it. Both exports are owed to `K6`, which today
  exports a build and a check over a typed `(Path i b)` (`:346-351`).
- **A `Low` step rides only in the asker's slice.** Under `b-sealed` every
  step is `Low` and the whole path rides in the asker's slice of the give
  (`docs/arcs/parts/crypto-primitives-K6.md:320`). Under `b-open` no step is
  `Low` and the path may ride where a party outside the domain reads it
  (`:321`). The serializer's output for a path that holds a `Low` step is
  typed for the asker's slice, the slice §10's envelope gives
  (`.planning/REACH-MODEL.md:486-499`). No element holds that envelope, and
  the kept constructors stand on `N53` and `N54`, unbuilt. Until they land,
  the rule is the tree's convention, as `K6` states (`:352-358`).
- **No give this row defines splits a path, so no intermediate floor has a
  site.** Every `Low` step comes before every `(High i)` step from the bottom
  up (Q3's check), so a split give needs no new order or field. Its asker's
  slice would carry the first `d(i', s) · ℓ` bytes, and an outer slice the
  rest. What such a give lacks is outside this row: a site that serves the
  upper steps outside the asker's slice, and an envelope that carries one
  path across two slices. `b-at k` stays unoccupied, as `K6` reads it
  (`:323-326`, `:474-477`). G-short (Q4) cuts the path's tail and sends the
  tail nowhere, so it splits nothing and makes no intermediate floor.

The band moves Q4's pricing and leaves its fork alone. Under `b-open` a whole
path is 288 B, about 7% of a 4 KiB parcel, so G-short saves less there than
at the seam.

**NEEDS-AUTHOR 4, in plain words.** A big value is fetched in pieces, and each
piece arrives with a short proof that it belongs. Once some pieces have checked,
the fetcher already holds the top of the next piece's proof. It could ask the
sender to leave that part out, which cuts the proof bytes on a whole fetch
from about 28% of the data (about 21% at a 48 B chaining value) to under 2% (1 GiB in 4 KiB pieces). To do it, each
ask has to say how much the fetcher already holds. That tells the sender what
the fetcher has, and lets anyone who sees the asks string them together into
one fetch. Should the asks say it? **Options.** (a) never: every proof is sent
whole, and the saving stays in hashing; (b) always; (c) whole by default, with
the shorter form a profile's option, marked in the ask's type. **Recommended:**
(c). `records/author-calls.md:628` makes the wire a budget, and
`.planning/REACH-MODEL.md:649` names per-packet unlinkability as what a shared
header costs, so neither ruling settles which wins. The default keeps the
disclosure off.

The row earns a line in [[records/author-calls]], which is outside this run's
write surface and is carried out with this artifact.

## 6. The mint packet

- **Elements:** one. The encoding and the store constrain each other: the
  store's cut is a prefix only because the path runs bottom-up, and the store's
  range key comes from the same recursion as `d(i, N)`. It stays apart from
  `K6`'s element because `K6`'s check is complete without it, and its own open
  calls, Q4 here and `K45`'s tag, would otherwise hold `K6` as well.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle header); the
  mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The inclusion proof: a parcel's sibling path, bottom-up, parsed at exactly its depth, and a per-fetch store of nodes a passed check authenticated.** The path is the siblings of parcel i in the chunk tree, leaf's sibling first, ℓ bytes each, with no index, count, direction or length prefix; the asker supplies i from its ask and the count from the mark's size and n, and any length but depth(i, N)·ℓ is refused before a hash runs. Separation is the chunk tree's labels. A node enters the store only from a path whose root matched, keyed by the leaf range it covers under that mark, and a later check stops at the first entry it reproduces. The store is bounded by the target's declared RAM, may be empty, and dies with the fetch. In a keyed domain the path follows the chunk tree's band: d(i', s) Low steps of ℓ bytes below d(j, M) High steps of 16 bytes, refused at any length but their sum. The parse cuts bytes at those positions and builds no step; the chunk tree's check returns the nodes typed Low or High i on held, and the store admits only those. A path that holds a Low step rides only in the asker's slice, and no give splits a path. Whether entries carry a tag waits on K45, the chaining length on K6's author call, and the shortened give on an author call. | primitive | OURS | Not built | RFC 9162 §2.1.1 and §2.1.3, the Merkle audit path and its verification; RFC 9162 §2.1.2's in-order stack; Bao's slice decoder | SH |`
- **Ledger row:**
  `| E<NN> | inclusion-proof | design | the inclusion proof: the sibling path bottom-up, parsed at depth(i, N) times the chaining length at the seam and at the band's Low and High widths in a keyed domain, no index or count on the wire; the per-fetch verified-node store, range-keyed, admitted only from a held check's typed nodes, bounded by the target's declaration | E206, E207, E217, E208, E244 | SH |`
  The chunk tree's element, owed by roster row `crypto-primitives/K6`, joins
  `Cites` when it is minted.
- **Size:** one new module in `lib/crypto/`, about 130 lines: the depth
  function and the band's layout, the parse to position-cut segments, and the
  store's insert, lookup and bound. The serializer and the check over
  segments are `K6`'s exports, counted there. A native gate of about 180 lines
  on `E208`'s floor. The basis is a count of
  functions against `lib/crypto/chacha.chiral`'s 163 lines (bundle §3),
  unmeasured.
- **The gate,** native (`records/author-calls.md:546`):
  1. RFC 9162's seven-leaf example: the paths for `d0`, `d3`, `d4` and `d6`
     have the published node counts and order, `[b, h, l]`, `[c, g, l]`,
     `[f, j, k]`, `[i, k]` (RFC9162:600-606), with the hash swapped for
     `K6`'s; mutant: top-down order;
  2. `d(i, N)` against the length of the path `K6`'s builder emits, at every
     `i < N` for `N` from 1 to 300; mutant: `ceil(log2 N)` for every `i`. At
     floors 0 to 9 and above the height, `d(i', s) + d(j, M) = d(i, N)` and
     the builder's `Low` steps are exactly the first `d(i', s)`; mutant: `M`
     taken as `floor(N / 2^k)`;
  3. a path one element short or long, or one byte, at the seam and under
     `b-sealed` and `b-open`, and `i = N`, refused before any hash; mutants: a
     parse that accepts a trailing element, and a parse that reads every step
     at `ℓ` B;
  4. an in-order fetch of every parcel through a store of full capacity
     returns the same `held` set as the store at capacity 0, at the seam and
     under each band, and computes fewer node calls; mutant: a store that
     admits siblings of a path that failed;
  5. an entry for one mark presented to another mark's check is not found;
     mutant: a range key without the mark;
  6. an out-of-order fetch through the store matches capacity 0's verdicts;
     mutant: an entry keyed by depth alone.
  The tree has no published vector at SHAKE256. Expected values come from a
  second implementation outside the tree, declared as data with that
  provenance, as `K6`'s gate states (`docs/arcs/parts/crypto-primitives-K6.md:538-541`).
  Each keyed step is checked by `E244`'s known answers through `K6`'s gate.
- **Waits on:** the chunk tree's element, owed by `crypto-primitives/K6`,
  which is blocked on `records/author-calls.md:693` alone since `:692` was
  ruled; `K6`'s two exports above; `E206`; `E208`; `E244`, whose
  tokenless entries are `tag` and `name`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-179`)
  and gain `x-leaf`, `x-node` and `x-root b` by its revisit (CP-51);
  `enforcement/N53` and `N54` for the constructors kept to `K6`; §10's
  envelope for the asker's slice; `K45` for question 5; NEEDS-AUTHOR 4 for
  the ask's form.
- **Rows owed, none added here:**
  - an author-calls row for NEEDS-AUTHOR 4;
  - the bank for hash trees and parcels, owed since `K6`
    (`docs/arcs/parts/crypto-primitives-K6.md:40-45`);
  - requirement 1's translation: `K6` owes one for the tree mode
    (`docs/arcs/parts/crypto-primitives-K6.md:555-558`), and RFC 9162 §2.1.3's
    audit path should ride in it. No roster row holds either;
  - research: a pinned precedent for verified tree nodes cached past one
    session (BitTorrent v2's piece layers, from memory), folded into KO1
    or run beside it;
  - a revisit of `K6` for its two exports: a check over position-cut
    segments that returns the typed nodes on `held`, and a serializer
    typed for the asker's slice where a path holds a `Low` step.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5`, `K6`, `K13`, `K27`,
  `K33`, `K45`; element `E244`; `enforcement/N53`, `N54`; [[records/findings]]
  FD-52, FD-108, FD-134.
