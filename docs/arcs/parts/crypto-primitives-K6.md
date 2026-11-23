---
row: crypto-primitives/K6
arc: crypto-primitives
title: the tree mode for chunked marks: fanout, chunk size, domain separation, and the aggregate cost each choice carries ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3 and §7.** The tree is not an option here. A `chunked n` mark commits to the root and verifying one parcel must prove that parcel belongs to this value alone, with no other parcel present, which is what makes a fetch resumable, splittable across peers and drawable from a bus, a cache and a tether at once. The fanout and the chunk size are priced against that property and not only against aggregate overhead.
kind: primitive
origin: new
req: 2; read with 1, 7, 8 and 9
status: blocked
blocked-on: NEEDS-AUTHOR 6, the chaining value's length
updated: 2026-10-15
---

# crypto-primitives/K6: the tree mode for chunked marks

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a `chunked n` mark's digest is the root of a tree over the
  value's parcels, and one parcel with its sibling path checks against that
  root, the mark's `size` and its `n` alone. The row fixes the fanout, the
  chaining value, the node coding and the root, and prices each against that
  per-parcel check and against the aggregate (`docs/arcs/crypto-primitives-arc.md:207`).
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], the row's own
  cell (`:207`). It reads requirement 1, "Every primitive here is a translation
  before it is a module" (`:98`), requirement 7's position (`:145`),
  requirement 8's key index for the keyed regime, and requirement 9's four
  placements (`:1159`).
- **Goal:** [[goals/own-web]], condition 4.
- **The condition `E217` set:** the root binds the parcel count, so a `size`
  below the true one holds no complete value; the count is `ceil(size / n)`;
  the root is read at the regime's name length, 24 B at the seam
  (`docs/arcs/parts/crypto-primitives-K5.md:225-232`, `records/author-calls.md:638`).

## 2. What the tree holds

Measured 2026-10-04 at `867cc7d`.

- **Bank:** none of the twelve banks names a hash tree, a chunk or a parcel
  (bundle §7: the hits are on "tree" as the working tree). The concept's
  shards sit in the crypto arc's designs and the reach model, listed below.
  A bank is owed by the skill's rule and sits outside this run's write
  surface, so it is reported in §6; every shard below is a design in this
  arc or the reach model.

| what exists | where | rung | reached by |
|---|---|---|---|
| the mark's `chunk` field, `whole` or `chunked n`, `n` refined `>= 1` | `docs/arcs/parts/crypto-primitives-K5.md:92-96`, P8 at `:107` | DESIGNED (`E217`, `docs/elements/ledger.md:488`) | this row |
| `chunked n` commits to a tree root; one parcel proves it belongs to this value alone | `.planning/REACH-MODEL.md:74-77` | DESIGNED | `K5`, `K29`, this row |
| the count derived from `size` and `chunk`, carried by nothing | `.planning/REACH-MODEL.md:79-82` | DESIGNED | `E217` |
| acceptance: `held`, `short`, `over`, `mismatch`; every write's end refined `<= size` | `docs/arcs/parts/crypto-primitives-K5.md:215-224` | DESIGNED | `E217` |
| a parcel check costs one hash and log(n) siblings, the path riding the give | `.planning/REACH-MODEL.md:584` | DESIGNED | `K29` |
| one ask per parcel, each routed alone, from a bus, a cache and a tether at once | `.planning/REACH-MODEL.md:314-316` | DESIGNED | this row |
| payloads of 2048 B (LAN), 1024 B (tether) and 256 B (radio) | `.planning/REACH-MODEL.md:628-632` | DESIGNED | `R4`, open at `:754` |
| the seam name, SHAKE256 of `enc(g-seam-name) \|\| m` read to 24 B, `enc` = `01 01 C0` | `docs/arcs/parts/crypto-primitives-K5.md:201-203` | DESIGNED (`E217`) | this row's root |
| the keyed name, the 12-round duplex under `x-name`, `0x84`, 16 B | `docs/arcs/parts/crypto-primitives-K5.md:188-199` | DESIGNED (`E217`) | Q2 below |
| the use label `enc(u) = T \|\| left_encode(L) \|\| F`, prefix-free, `DigestUse` in `0x00` to `0x3F` | `docs/arcs/parts/crypto-primitives-K23.md:153-166` | DESIGNED (`E207`, `docs/elements/ledger.md:478`) | every SHAKE256 input |
| `DigestUse` holds `g-commit` `0x00` and `g-seam-name` `0x01`; twelve arms in all (⚑ *2026-11-22: thirteen in `E207`'s SPEC since `d-ratchet p` joined `DeriveUse`, `docs/elements/specs/E207-domain-separator-SPEC.md:459`*) | `docs/arcs/parts/crypto-primitives-K23.md:181-182`, `:192`; `records/crypto-primitives.md` CP-28 at `:265` | DESIGNED | this row adds arms |
| the configuration rule: a parameter rides in the label when two of its values run over one input under one construction and one key | `docs/arcs/parts/crypto-primitives-K23.md:196` | DESIGNED | the root's arm |
| the tree's leaf and internal node as two `DigestUse` arms, unless the tree uses Sakura's own coding | `docs/arcs/parts/crypto-primitives-K23.md:217-219`, deferred at `:261` | DESIGNED | this row's choice |
| the sponge: SHAKE256 over Keccak-p[1600, 24], a label absorbed first | `docs/elements/ledger.md:477` | DESIGNED (`E206`), `blocked`; `records/author-calls.md:675` ruled (L), the sponge waits for its linear record | every node call |
| no entry takes a capacity, a rate, a suffix or a round count | `docs/arcs/crypto-primitives-arc.md:106`; checks 1 and 7 at `docs/arcs/parts/crypto-primitives-K4.md:293`, `:299` | DESIGNED | Shape choice in §4 |
| the commitment is exactly SHAKE256, suffix included, the use label inside the message | `records/author-calls.md:673` | ruled | every node call |
| every unkeyed hash at 24 rounds; one keyed mode, the 12-round duplex | `records/author-calls.md:639` | ruled | every node call; the keyed root |
| the keyed tree: keyed by layer, the root for the guarded lookup and a node only at the levels whose sibling paths are seen outside the domain, a site rule in `:637`'s form | `records/author-calls.md:692` | ruled 2026-10-14 | Q4 |
| the keyed duplex's tag-only entries: no token, each tag-only label's N its `enc(u)` alone, τ 64 or 128 bits | `docs/arcs/parts/crypto-primitives-K19.md:245`, `:251-252`, catalog row `:322` | DESIGNED (`E244`, `docs/elements/ledger.md:497`) | every keyed node |
| the tag length as a site rule: a closed `TagLen` index on the tag, a strict site naming its arm, a site table | `docs/arcs/parts/crypto-primitives-K27.md:184-193`; `records/author-calls.md:637` | DESIGNED (`E212`, `docs/elements/ledger.md:483`) | the band's form |
| a value one member hands another carries the 64-byte commitment; no row gives a domain key a rotation, and one would re-index the keyed roots | `records/author-calls.md:685`; `docs/decisions/decision-domain-commitment.md:195-200` | dissolved | Q4's collision and re-key lines |
| the arrangement varies, the formulas stay as published, every new arrangement owes its own evidence | `records/author-calls.md:621` | ruled | the CV length, Q3 |
| the floor is 4 KB of RAM; the wire is the second budget | `records/author-calls.md:628` | ruled | fanout, parcel size |
| every new gate is chirality, on `E208`'s judge floor | `records/author-calls.md:546` | ruled; `E208` built (`docs/elements/ledger.md:479`) | the gate |
| chunk size moves flat-list overhead 16x; binary nearly doubles node count, fanout 16 adds ~7% | `.planning/CRYPTO-TRANSLATION.md:455-459`, `T14` at `:595` | DESIGNED | §4's pricing |
| the sponge translation passes the Sakura reading to this row | `docs/translations/keccak-sponge.md:432` | translated | this row |

**The outside sources, every one pinned.**

- **Sakura.** A coding for tree hashing whose every compatible mode is sound,
  meaning the advantage of telling the outer function from a random oracle is at
  most `q²/2^(n+1)`, `n` the chaining value's length (SAKURA:57-60). Soundness
  rests on three conditions on the mode and none on the inner function:
  tree-decodable, message-complete, final-node separable (SAKURA:384-395,
  restated in `records/findings.md` FD-61 at `:1896`). The theorem itself is
  [6]'s, which SAKURA:424 cites, pinned as SOUNDTREE (SOUNDTREE:20-21, :852; FD-134 at `:4410`). The
  coding puts frame bits at the end of every node (SAKURA:246-252), and the
  chaining value is the capacity, 64 B at `c = 512` (SAKURA:267-272,
  :611-612). SHAKE256 is Sakura's single final message node: FIPS202:30
  defines `SHAKE256(M, d) = RawSHAKE256(M || 11, d)` and keeps the second `11`
  for Sakura; SAKURA:641-645 gives the other node types' bytes, an inner node
  ending `0x3B` or `0x3A` and a final chaining node `0x1E`.
- **Sakura's modes.** Final node growing, one level, an extra cost of about
  `c/B` of the work (SAKURA:452-468); the binary tree, pairs combined from
  index 0, an odd tree kept, `ceil(log2 n)` levels (SAKURA:557-577).
  BLAKE3 builds the same shape by a second rule, every left subtree full and
  holding the largest power of two below the count (BLAKE3SPEC:104-112).
- **KangarooTwelve.** RFC 9861's tree is final node growing over TurboSHAKE
  (RFC9861:391-414): the final node carries `length_encode(n-1)` and `FF FF`,
  Sakura's chaining hop count and no-interleaving mark, and KT256's chaining
  values are 64 B (RFC9861:517-520). Its 12 rounds are ruled out
  (`records/author-calls.md:639`; `records/findings.md` FD-54 at `:1427`).
- **Bao.** Verified streaming over BLAKE3's binary tree. The length is
  validated "_when and only when_ the decoder validates the final chunk", and
  must not be exposed before (BAOSPEC:90-93). Bao keeps the length out of the
  hash so its root equals plain BLAKE3 (BAOSPEC:142-150).
- **BLAKE3's keyed mode.** `keyed_hash` takes the caller's key as the key
  words and sets the `KEYED_HASH` flag "for every compression"
  (BLAKE3SPEC:641-648), so its tree is keyed at every node, K-all's shape.
  No published tree keys a band of levels and leaves the rest plain; one query
  run 2026-10-14 for a Merkle tree keyed at its upper levels alone returned
  none. Tahoe-LAFS mixes a per-user convergence secret into its keys against
  two named attacks, confirmation of a file and learning the remaining
  information, which are Q4's guess test; that source is unpinned and owed
  (§6).

## 3. The delta

Nothing in the tree computes a parcel's chaining value, an internal node or a
root, and nothing fixes the shape, the chaining value's length, where the use
label sits in a tree, how the root binds `size`, or what a keyed domain's
chunked name is. `E207` holds no arm for any tree node. The pricing at
`.planning/CRYPTO-TRANSLATION.md:455-459` counts 64 B flat-list marks, which
`records/author-calls.md:638` has since replaced with a 24 B name, and prices
no per-parcel proof.

**Verdict:** a real delta. One element: the tree's node functions, its shape,
its root, the per-parcel check, and six `E207` arms, three of them the keyed band's (Q4). The inclusion proof's
wire encoding and its verified-subtree cache stay `K29`'s (`docs/arcs/crypto-primitives-arc.md:230`).

## 4. The shapes

Four questions. The first two take shapes; the tree settles the third; the
fourth is the author's.

### Q1 The node coding

#### Shape A: Sakura's own coding over RawSHAKE256

- **Form:** each node is a RawSHAKE256 input in Sakura's grammar: a leaf ends
  in a message hop and `0`, an internal node in two chaining values, their
  coded count, `FF FF` and `0`, the root in a chaining hop and `1`
  (SAKURA:246-252, :641-645).
- **Costs:** an inner node ends in `0`, and FIPS202:30 makes every SHAKE256
  input end in `11`, so no inner node is a SHAKE256 input. The sponge needs
  an entry for RawSHAKE256 or one per frame suffix, which requirement 2's
  observable refuses (`docs/arcs/crypto-primitives-arc.md:106`) and `E206`'s
  check 7 convicts (`docs/arcs/parts/crypto-primitives-K4.md:299`). The use
  label still needs a home, since Sakura separates node types and leaves one
  tree use and another alike; a label prefixed to the message shifts every
  parcel boundary, so it would sit in each leaf. No published vector covers
  this arrangement at 24 rounds.
- **Forbids:** a node type read as another, by frame bits, with Sakura's
  theorem as published evidence (SAKURA:422-424).

#### Shape B: three `DigestUse` arms, every node exactly SHAKE256

- **Form:** a leaf is `SHAKE256(enc(g-leaf) || P_i)`, an internal node
  `SHAKE256(enc(g-node) || CV_l || CV_r)`, the root `SHAKE256(enc(g-root) || …)`,
  each label from `E207`'s encoding.
- **Costs:** three tags of `DigestUse`'s 64. The soundness argument is this
  tree's: it meets Sakura's three conditions by labels in place of frame bits,
  and the theorem it leans on, [6]'s, is SOUNDTREE's Theorem 1 (FD-134; KR1 in §6).
- **Forbids:** what Shape A forbids, by `E207`'s prefix-free labels; and a
  tree node equal to any other use's input, since every input opens with its
  tag (`docs/arcs/parts/crypto-primitives-K23.md:164-166`).

### Q2 The fanout

Per parcel, a `k`-ary tree carries `(k − 1) · ceil(log_k N)` chaining values,
which is `(k − 1) / log2 k` times the binary count: 1.5 at `k = 4`, 3.75 at
`k = 16`. Binary carries the fewest at every `N`. Wider fanout holds fewer
internal nodes and spends fewer permutation calls on them.

Computed 2026-10-04 by a scratch script over the formulas below, nothing run on
this backend. SHAKE256's rate is 136 B and its padding takes at least one byte,
so an input of `x` bytes costs `floor(x / 136) + 1` calls. A leaf label is 4 B,
so a 4096 B parcel costs 31 calls; a binary node is `4 + 128 = 132` B at 64 B
chaining values and `4 + 96 = 100` B at 48 B, one call either way. 1 GiB value, at 64 B and at 48 B:

| parcel `n` | `N` | fanout | proof per parcel, 64 B | 48 B | proof / `n`, 64 B | 48 B | internal-node calls / leaf calls, 64 B | 48 B | stored chaining values / size, 64 B | 48 B |
|---|---|---|---|---|---|---|---|---|---|---|
| 256 B | 4,194,304 | 2 | 1,408 B | 1,056 B | 550% | 413% | 50% | 50% | 25.0% | 18.8% |
| 1 KiB | 1,048,576 | 2 | 1,280 B | 960 B | 125% | 93.8% | 12.5% | 12.5% | 6.25% | 4.69% |
| 4 KiB | 262,144 | 2 | 1,152 B | 864 B | 28.1% | 21.1% | 3.2% | 3.2% | 1.56% | 1.17% |
| 4 KiB | 262,144 | 4 | 1,728 B | 1,296 B | 42.2% | 31.6% | 2.2% | 2.2% | 0.52% | 0.39% |
| 4 KiB | 262,144 | 16 | 4,800 B | 3,600 B | 117% | 87.9% | 1.7% | 1.3% | 0.10% | 0.08% |
| 64 KiB | 16,384 | 2 | 896 B | 672 B | 1.4% | 1.0% | 0.2% | 0.2% | 0.10% | 0.07% |

The parcel size moves every column more than the fanout does. A full fetch
whose asker keeps verified nodes (`K29`'s cache) is sent each chaining value
about once, so the stored column is also its wire overhead, near `ℓ / n`. A
lone parcel carries the full path. A path over more than 16 parcels at 64 B, or 32 at 48 B,
exceeds radio's 256 B payload (`.planning/REACH-MODEL.md:632`), so there a
parcel spans packets or the path is shortened by `K29`'s cache; the parcel's
relation to the payload is `R4` (`:754`).

### Q3 How the root binds the count: the tree settles it

- **Through the shape,** as Bao does. Every leaf is checked on a path whose
  shape the asker derives from its stated count, and a stated count below the
  true one fails at its last parcel, whose path disagrees with the true
  tree's right edge unless a leaf and a node collide. The count is known only
  once that parcel checks (BAOSPEC:90-93), and parcels drawn from a bus, a
  cache and a tether arrive in any order (`.planning/REACH-MODEL.md:314-316`).
- **Directly.** The root absorbs `left_encode(size) || left_encode(n)` after
  its label, as KangarooTwelve's final node absorbs its count
  (RFC9861:408). Every parcel's check recomputes the root from the mark's
  `size` and `n`, so a false `size` fails at the first parcel checked, in any
  order. It costs at most 18 B in the root's input and nothing on the wire,
  since the mark already carries both; at 1 GiB and 4 KiB parcels the root's
  input is 139 B at 64 B, two calls in place of one, and 107 B at 48 B, one call, once per parcel check.

`.planning/REACH-MODEL.md:79-82` keeps the count from disagreeing with `size`
and `chunk`, and `:74-77` has one parcel prove membership with no other
parcel present. Shape-only binding leaves that proof open until the right
edge arrives. Direct binding meets both at every parcel and meets `E217`'s
condition by its first option (`docs/arcs/parts/crypto-primitives-K5.md:227-229`).

### Q4 The keyed regime's chunked name: ruled, keyed by layer

A keyed domain's name is the 12-round duplex under `x-name` over the value,
16 B (`docs/arcs/parts/crypto-primitives-K5.md:188-199`). `E217` reads a
chunked root at the regime's name length (`:232`) and says nothing of how a
keyed tree is built. Nothing in the tree holds it. The author ruled the third
option, keyed by layer (`records/author-calls.md:692`).

- **K-root: unkeyed interior, keyed root.** Leaves and internal nodes as in
  Shape B at 24 rounds; the root is the duplex under the domain key over
  `left_encode(size) || left_encode(n) || C`, under a new `DuplexUse` arm
  `x-root`, `L = 128`. It needs its own arm by the configuration rule:
  under `x-name` a whole value whose bytes equal a root's input would share
  its name. **Costs:** one duplex call per parcel check. The interior
  chaining values are unkeyed hashes of content, so whoever reads a sibling
  path can test a guessed parcel against it, unless the give is sealed.
  **Forbids:** a chunked name computed outside the domain.
  ⚑ *2026-10-14: this said `x-root` sat at `0x85` and that its fixed nonce
  per domain key was `K30`'s. `K45` claims `0x85` for `x-cache`, so the tag is
  assigned at mint (`docs/arcs/parts/crypto-primitives-K45.md:307`), and `E244`
  fixed the nonce: a tag-only label's N is its `enc(u)` alone and runs with no
  token (`docs/arcs/parts/crypto-primitives-K19.md:251-252`).*
- **K-all: every node keyed.** Every leaf and node is a duplex call under
  the domain key. **Costs:** the interior's collision resistance among
  insiders resting on the 12-round duplex, as the whole keyed name already
  does. **Forbids:** what K-root forbids, and a guess tested against a path by
  anyone outside the domain. BLAKE3's `keyed_hash` is this shape
  (BLAKE3SPEC:641-648).
  ⚑ *2026-10-14: this priced K-all at a keyed call per node, each node's nonce
  for `K30`. `E244`'s tag-only calls take no nonce (`docs/arcs/parts/crypto-primitives-K19.md:252`), and the
  keyed call costs less compute than the unkeyed one it replaces (the table
  below).*
- **K-layer, ruled: the root keyed, and a band of levels keyed above a floor
  the site declares.**
  - **Form.** Heights count from the leaves at 0, a node one above its left
    child. The site declares the band's floor `k`, the lowest height at which a
    step of a path is seen outside the domain. The parcels group into blocks
    of `2^k` in index order, the last one shorter, and Q2's split holds each
    block as one subtree: it peels powers of two of at least `2^k` until the
    remainder is the last block. Nodes inside a block are Shape B's, unkeyed
    at 24 rounds, `ℓ` B. A block's top and every node above it are keyed, 16 B,
    `E244`'s tag-only call under the domain key: `x-leaf` over the parcel
    where a block holds one parcel, `x-node` over two children otherwise. The
    root is `x-root b` over `left_encode(size) || left_encode(n) || C`, the
    band `b` in the label's field, since two bands run over one value under
    one key (the configuration rule, `docs/arcs/parts/crypto-primitives-K23.md:196`).
  - **K-root and K-all are its two ends.** At `N >= 2` a floor at or above the root's
    height leaves one block, the root over two unkeyed children, which is
    K-root; at `N = 1` every floor's one block is leaf 0, keyed under `x-leaf`, so a floor gives `b-open`'s tree and `b-sealed` is K-root by its own row (`docs/arcs/parts/crypto-primitives-K6.md:320`). A floor of 0 makes every parcel a block and every node keyed, which
    is K-all.
  - **Why the band covers every level above its floor.** Keying the block tops and
    leaving the nodes above them unkeyed closes the same guess test, since
    every node above depends on a keyed value. Those nodes are tied to the
    domain either way, a keyed node over two 16 B values costs about what an
    unkeyed node over two `ℓ` B values does, and each step above the floor then
    carries 16 B in place of `ℓ`. The ruling's "a node keyed at the levels seen
    outside" is the band.
  - **Costs,** computed 2026-10-14 by a scratch script over the formulas, nothing
    run on this backend. A 24-round call counts 1 and a 12-round call 0.5.
    SHAKE256 is `floor(x / 136) + 1` calls (Q2). A tag-only keyed call over
    `x` bytes is taken as `1 + ceil(x / 192)` 12-round calls, the SUV's call
    and one per absorbing block at `Ra` = 192 B (`docs/arcs/parts/crypto-primitives-K19.md:84-86`), an
    estimate within one call that `E244`'s SPEC confirms against the Engine.
    1 GiB in 4 KiB parcels, `N` = 262,144, height 18, unkeyed values of 64 B and of 48 B:

    | band | build, per parcel | one parcel's check, 64 B | 48 B | a lone parcel's path, 64 B | 48 B | of which inside the asker's slice, 64 B | 48 B | a domain-key re-key |
    |---|---|---|---|---|---|---|---|---|
    | seam regime | 32.0 | 50 | 49 | 1,152 B | 864 B | none | none | none |
    | K-root, `k >= 18` | 32.0 | 49 | 49 | 1,152 B | 864 B | 1,152 B | 864 B | 1 call |
    | `k = 12` | 32.0 | 49 | 49 | 864 B | 672 B | 768 B | 576 B | 127 calls |
    | `k = 8` | 32.0 | 49 | 49 | 672 B | 544 B | 512 B | 384 B | 2,047 calls |
    | `k = 4` | 32.0 | 49 | 49 | 480 B | 416 B | 256 B | 192 B | 32,767 calls |
    | K-all, `k = 0` | 12.5 | 29.5 | 29.5 | 288 B | 288 B | none | none | 3,276,799 calls, every byte re-read |

    Compute does not price keying, on the estimate above and unconfirmed against the Engine; that reading is the session's, for the author's veto (`records/crypto-primitives.md` CP-51, F1): a keyed 4 KiB leaf is about 11.5 against the
    unkeyed leaf's 31, and a keyed node about 1 against 1. What a keyed layer
    costs is four things. **Re-keying:** a domain-key rotation, which has no
    row (`records/author-calls.md:685`), recomputes every keyed node, about
    `2N / 2^k` calls over the stored unkeyed values at `k >= 1`, and every parcel re-read
    at `k = 0`. **Crossing to the seam:** the seam tree shares every node
    inside a block, so naming the value at the seam rebuilds the nodes above
    the floor unkeyed, the same order. **One name per band:** the band rides in
    the root's label, so a value moved to a site of another band is renamed, a
    change by `K27`'s legitimate means. **Three arms** in `DuplexUse` against
    K-root's one. The collision line moves nothing: a keyed value is 16 B, so
    an insider builds two subtrees under one keyed node at about 2^64, the work
    `x-root` and `x-name` already admit at the name, and `:685`'s commitment
    carries collision for a value one member hands another.
  - **Forbids:** a chunked name computed outside the domain; a guess tested
    against any step seen outside the domain; a step inside a block carried in
    a slice outside the asker's, once the type below holds.

**The site rule: which levels, and who declares them.** A step is seen outside
the domain where a party outside it reads the step: a hop reads its next link
and the length, a holder which value is wanted, and the asker the value
(`.planning/REACH-MODEL.md:488-499`). A path in the asker's slice is read by
members alone. So the floor is the lowest step that a reader outside the
domain holds, in a give or in a store. The session's application, for the
author's veto, as `records/author-calls.md:637`'s was:

| band | the site | floor |
|---|---|---|
| `b-sealed` | a domain value whose every give carries its whole path in the asker's slice, fetched among members | none, K-root |
| `b-open` | a domain value whose path a party outside the domain reads: a holder outside it that stores and serves the path, which it cannot compute, or a give whose path rides outside the asker's slice | `k = 0`, K-all |

A floor between the two exists only where a give splits a path, the steps
inside a block sealed with the parcel and the steps above it readable outside.
No design holds such a give: `K29`'s order makes a split one offset, and no
site or envelope carries one (§7); the re-key column is what it buys. The profile
declares the band per kind of site, as it declares a tag's length (`records/author-calls.md:637`):
the band sits beside `TagLen` in `E212`'s site table and changes only by
`K27`'s legitimate means. Neither the asker nor the holder names it per fetch.

**The type: a level cannot be keyed wrong.**

- **The band is a closed sum,** `Band`, arms `b-sealed` and `b-open`, indexing
  the chunked keyed mark as `TagLen` indexes a tag
  (`docs/arcs/parts/crypto-primitives-K27.md:184-193`). A strict site names
  its arm, so a `b-sealed` name where `b-open` is required fails to load, as a
  `(Tag t64)` does at a `t128` site (`docs/arcs/parts/crypto-primitives-K27.md:94`). A split-give site adds an
  arm `b-at k` by the extension rule.
- **A step's kind is its type.** `Low` is an `ℓ` B value from `E206` under
  `g-leaf` or `g-node`; `(High i)` is a 16 B value from `E244` under key `i`,
  indexed by `E214`'s key term. The node functions are typed so that the
  wrong composition has no term: `g-node` takes two `Low`; the block top takes
  two `Low` or a parcel and returns `(High i)`; `x-node` over the band takes
  two `(High i)`. The module has no function for an unkeyed node over a keyed
  child.
- **The position is the module's.** The node functions are private. The
  module exports a build, a check over position-cut segments that returns the
  path's typed nodes on `held`, and a serializer typed for the asker's slice
  (§7), each taking the band as an erased index `(0 b Band)` and computing each
  node's kind from its position, so no caller keys a level. A path is `(Path i
  b)`, its `Low` steps below its `(High i)` steps, none `Low` under `b-open`.
- **A `Low` step is expressible only in the asker's slice** of a give, `§10`'s
  envelope and `K29`'s encoding. This is UNS-55's direction read for the tree,
  that what may not be seen outside is inexpressible outside its declared
  place (`records/lenses/unspoken.md:759-771`). The module's privacy and its
  kept constructors stand on `enforcement/N53` and `N54`, unbuilt, the floor
  UNS-55 names; until they land the boundary is the tree's convention, and a
  wrong band still fails at the first parcel by the root's label.

## 5. The call

- **Q1, chosen: Shape B.** Sakura's inner nodes are not SHAKE256 inputs
  (FIPS202:30), and requirement 2 refuses the entry they would need
  (`docs/arcs/crypto-primitives-arc.md:106`). `E207` separates every use by a
  prefix with the published suffix kept (`records/author-calls.md:673`;
  `docs/arcs/parts/crypto-primitives-K23.md:153-168`), and under Shape B every
  node call is SHAKE256 as published, so `E206`'s known answers check each
  call's bytes. Shape B meets Sakura's three conditions:
  - *tree-decodable:* the tag names a node's type, and a node's chaining
    values sit at fixed offsets after a self-delimiting label and fields;
  - *message-complete:* the leaves in index order are the value;
  - *final-node separable:* `g-root` differs from `g-leaf` and `g-node` in its
    tag and in `L`, 192 against 512 at 64 B or 384 at 48 B.
  The bound those conditions buy is [6]'s, `q²/2^(n+1)` (SOUNDTREE:20-21), pinned by FD-134.
- **Q2, chosen: binary,** the left subtree full and holding the largest
  power of two below the count (BLAKE3SPEC:104-112), which is Sakura's pairing
  from index 0 (SAKURA:566-574). The wire is a ruled budget
  (`records/author-calls.md:628`), and binary carries the fewest bytes per
  parcel at every `N` and every chaining length. At 64 B and at 48 B a binary node is one
  call, so the interior adds about one call per parcel against a leaf's
  `floor((n + 4) / 136) + 1`.
- **Q3, chosen: direct.** Reasons in §4.
- **The parcel size `n`** stays free per mark, refined `>= 1` by `E217`.
  This row adds no constraint and prices it in Q2's table. Two bounds fall
  outside the row. The medium's payload is `R4`'s. A target that holds a
  parcel in RAM until its path checks bounds `n` by the RAM it declares free,
  which is `K13`'s declaration (`docs/arcs/crypto-primitives-arc.md:214`).

**The construction.** `N = ceil(size / n)`, `P_i` the `i`-th parcel, the last
one shorter.

| node | input | output |
|---|---|---|
| leaf `i` | `enc(g-leaf) \|\| P_i` | `ℓ` B |
| internal | `enc(g-node) \|\| CV_l \|\| CV_r` | `ℓ` B |
| root, seam | `enc(g-root) \|\| left_encode(size) \|\| left_encode(n) \|\| C` | 24 B |
| block top of one parcel, keyed | `E244` tag-only under the domain key and `x-leaf`, over `P_i` | 16 B |
| block top or node above it, keyed | `E244` tag-only under the domain key and `x-node`, over `CV_l \|\| CV_r` | 16 B |
| root, keyed, band `b` | `E244` tag-only under the domain key and `x-root b`, over `left_encode(size) \|\| left_encode(n) \|\| C` | 16 B |

`C` is empty at `N = 0`, `CV_0` at `N = 1`, and the two children of the top
split at `N >= 2`, so the root takes the place of the top internal node. In
the keyed regime the band's floor `k` (Q4) splits the rows: a node inside a
block of `2^k` parcels takes the first two rows, a block's top and every node
above it the keyed rows. Under `b-sealed` every node but the root is unkeyed;
under `b-open` every node is keyed.

**The labels this hands `E207`,** each by the extension rule
(`docs/arcs/parts/crypto-primitives-K23.md:211-214`):

| sum | arm | T | L, bits | F | encoded |
|---|---|---|---|---|---|
| `DigestUse` | `g-leaf` | `0x02` | 512 at 64 B; 384 at 48 B | none | `02 02 02 00`; `02 02 01 80` at 48 B |
| `DigestUse` | `g-node` | `0x03` | 512 at 64 B; 384 at 48 B | none | `03 02 02 00`; `03 02 01 80` at 48 B |
| `DigestUse` | `g-root` | `0x04` | 192 | none | `04 01 C0` |

Each tag sits in `DigestUse`'s quarter and no other arm holds it, so no new
string equals or begins another, which the gate's exhaustive check reruns.
The root needs its own arm because a whole value whose bytes equal a root's
input would otherwise share its seam name, the configuration rule's case
(`docs/arcs/parts/crypto-primitives-K23.md:196`). `L` carries the chaining length, so NEEDS-AUTHOR 6 changes these bytes
if it changes the length.

The keyed regime adds three `DuplexUse` arms, each tag-only, at the next free
`DuplexUse` tags at mint, since `K45`'s `x-cache` also claims `0x85`
(`docs/arcs/parts/crypto-primitives-K45.md:307`):

| sum | arm | T | L, bits | F | encoded |
|---|---|---|---|---|---|
| `DuplexUse` | `x-leaf` | next free | 128 | none | `T 01 80` |
| `DuplexUse` | `x-node` | next free | 128 | none | `T 01 80` |
| `DuplexUse` | `x-root b` | next free | 128 | `b`, one byte, the band's code | `T 01 80 b` |

`x-leaf` and `x-node` part for the reason `g-leaf` and `g-node` do: at
`n = 32` a parcel's bytes equal two keyed children. `x-root` parts from both
and from `x-name` for the root's reason above, and it carries `b` because two
bands run over one value under one key.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1159`):

| placement | the seam regime | the keyed regime |
|---|---|---|
| type indices | none; the labels fixed inside the module; `size` and `n` from the mark | `E214`'s key term `i` on the root, as `(KName i)`; the band `b`, a closed `Band` arm the site names; a step typed `Low` or `(High i)`, a path `(Path i b)` (Q4) |
| grades in and out | the content's grade in, the root's out; no declassification claimed | as at left; whether a keyed root over a secret declassifies is `K54`'s |
| witness | a parcel check returns that parcel `i` of the mark `(root, size, n)` is held; forgeable until GAP-28 and PRB-112 close, as `E217`'s is (`docs/arcs/parts/crypto-primitives-K5.md:258`) | the same, indexed by `i` |
| effects | none: every node function and the check are total and pure over bytes handed in | none |

**Requirement 7.** Built per message creation and checked per parcel,
symmetric, no public-key call (`.planning/REACH-MODEL.md:584`); `K33` holds
the declaration. **Requirement 1.** The tree mode is a published object,
Sakura's, and no translation holds it; a row is owed (§6).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Node coding: two `DigestUse` labels, or Sakura's own | RESOLVED | Shape B; FIPS202:30, `docs/arcs/crypto-primitives-arc.md:106`, `records/author-calls.md:673` |
| 2 | Fanout | RESOLVED | binary; `records/author-calls.md:628`; Q2's table |
| 3 | How the root binds the count | RESOLVED | direct, `size` and `n` absorbed by the root; `.planning/REACH-MODEL.md:74-82`, BAOSPEC:90-93 |
| 4 | The parcel size | RESOLVED | free per mark, `E217`'s refinement; the medium's bound is `R4`, the floor target's is `K13` (`docs/arcs/crypto-primitives-arc.md:214`) |
| 5 | The keyed regime's chunked name, K-root or K-all | RESOLVED | keyed by layer, ruled at `records/author-calls.md:692`: the root keyed, and a band keyed from the floor a site declares up; `b-sealed` is K-root and `b-open` K-all; the site table beside `TagLen` in `E212` (`records/author-calls.md:637`); the type and costs in Q4 |
| 6 | The chaining value's length, the unkeyed steps alone | NEEDS-AUTHOR | `records/author-calls.md:693`, `unreviewed`; recommended (b), 48 B for value trees and each log at its head's grade, on the bound FD-134 pins (`records/findings.md:4410`), for the author's veto; below |
| 7 | The inclusion proof's encoding and the verified-subtree cache | DEFERRED(`K29`) | `docs/arcs/crypto-primitives-arc.md:230` |
| 8 | The nonce under `x-leaf`, `x-node` and `x-root b` | RESOLVED for the mode; DEFERRED(`K30`) per site | `E244`: a tag-only label's N is its `enc(u)` alone, and the call takes no token (`docs/arcs/parts/crypto-primitives-K19.md:251-252`); whether a site also takes one is `K30`'s |
| 9 | The keyed node's and root's duplex call | RESOLVED | `E244`'s tag-only entry (`docs/elements/ledger.md:497`); its tag-only label list gains the three arms, owed to `E244` (§6) |

⚑ *2026-10-14: rows 8 and 9 deferred the nonce to `K30` and the call to `K19`,
before `K19` minted as `E244` with its tag-only calls (`docs/arcs/parts/crypto-primitives-K19.md:252`).*

**Question 5, as ruled.** The author asked *"shouldnt we layer it so we use
at one level for guarded lookup and then at another level to the per-node
degree?"* and ruled that option (`records/author-calls.md:692`). The root is
keyed so no outsider computes the name. The levels whose steps a party
outside the domain reads are keyed so that party tests no guess. The levels
below them stay unkeyed at 24 rounds and shared with the seam tree. Two
readings of the ruling are the session's, for the author's veto: the band
runs from its floor to the root, and the two sites the tree holds today are
`b-sealed` and `b-open`, with an intermediate floor waiting on a give that
splits a path (Q4).

**NEEDS-AUTHOR 6, in plain words.** Each unkeyed step of a parcel's proof is
one chaining value, `ℓ` B. The published size at this capacity is 64 B, option (a) for every tree (SAKURA:271,
:611-612; KT256 at RFC9861:517-520), where the root is the whole hash and its only collision guard. A value's name
has the 64-byte commitment for that (`docs/arcs/parts/crypto-primitives-K50.md:205-209`), so a value tree owes the name's own substitution, 192 bits
(`records/author-calls.md:638`). The one bound proved for a tree with chaining values cut to n bits holds substitution near n/2 bits (SOUNDTREE:20-21; FD-134), so 48 B is the
shortest that covers 192 bits, and 32 B covers 128. At 4 KiB parcels in 1 GiB a lone parcel's
proof is 1,152 B at 64, 864 B at 48 and 576 B at 32. **Recommended,** as `records/author-calls.md:693` reads:
(b), 48 B for value trees, with FD-134 as the evidence `:621` asks of a shorter length, and each log at the length its head's grade owes, under its own arms (`K42`, `K63`); a full fetch saves 0.39% of the value against 64 B (Q2).
32 B, (c), rests on a step no source publishes: the authors withdrew second-preimage preservation (SOUNDTREE:1346-1347), and the multi-target bound is proved only for keyed, masked nodes (HRSMT:1315); its logs are as in (b). The three options, (a), (b) and (c), are `:693`'s as narrowed, the opening's (c) per profile removed there; all three stand for the author's veto.
Under `:692`'s ruling every keyed step is 16 B, since `E244`'s
tag-only outputs stop at 128 bits (`docs/arcs/parts/crypto-primitives-K19.md:245`)
and no `E244` arm squeezes a longer keyed value without a token. This
question then reaches the unkeyed steps alone: every step of the seam tree,
of a `b-sealed` tree, and inside a block. The ruling narrows its reach and
settles none of its options.

## 6. The mint packet

- **Elements:** one. The node functions, the shape, the root and the
  per-parcel check constrain each other through the labels and the binding,
  and `K29` consumes them whole.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle header);
  the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The chunk tree: a chunked mark's root over its parcels, binary, every node SHAKE256 under its own label, the root binding size and parcel size.** A leaf is SHAKE256 of g-leaf and one parcel read to the chaining length ℓ, an internal node SHAKE256 of g-node and its two children's ℓ-byte values, and the root SHAKE256 of g-root, left_encode(size), left_encode(n) and the top split's children, read to the seam name's 24 bytes. The left subtree is full and holds the largest power of two below the count. One parcel and its sibling path check against the mark's root, size and n alone, so a false size fails at the first parcel checked. g-leaf, g-node and g-root enter E207's DigestUse at 0x02, 0x03 and 0x04. In a keyed domain the tree is keyed by layer: the root is the keyed duplex under x-root b at 16 bytes, b the band a site declares beside its tag length; every node from the band's floor up is a 16-byte tag-only keyed call under x-leaf or x-node, and every node below it is the unkeyed leaf or node named first; b-sealed keys the root alone and b-open every node. A step's kind is its type, Low or High i, and no entry takes whether a node is keyed. The chaining length ℓ waits on an author call, 48 bytes recommended for value trees. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2; Sakura (BDPV 2013) §5.4 and its three soundness conditions; BLAKE3's tree rule; KangarooTwelve's count in the final node, RFC 9861 §3.2; BLAKE3's keyed_hash keyed at every node | SH |`
- **Ledger row:**
  `| E<NN> | chunk-tree | design | the chunk tree: binary over parcels of n bytes, g-leaf and g-node at ℓ-byte values, ℓ on an author call, the root under g-root binding size and n at 24 bytes, the shape rule, the per-parcel check; keyed by layer, x-leaf, x-node and x-root b at 16 bytes over the site's band, the Low and High i step types | E206, E207, E217, E208, E212, E214, E244 | SH |`
- **Size:** one new module in `lib/crypto/`, about 150 lines: three node
  functions, the split rule, the path builder and the check; the keyed band
  adds three node functions, the block rule and the two step types, about 60
  lines more on the same basis. Three `DigestUse` and three `DuplexUse` arms
  in `E207`'s sum and encoder, about 20 lines. A native gate of about 260
  lines.
  The basis is a count of functions against `lib/crypto/chacha.chiral`'s 163
  lines (bundle §3), unmeasured.
- **The gate,** native on `E208`'s floor (`records/author-calls.md:546`):
  1. the six label strings byte for byte, the three `DigestUse` and the three `DuplexUse`, and `E207`'s prefix-freeness check
     rerun over the larger set; mutant: two arms on one tag, `x-leaf` and `x-node` among them;
  2. a differential: the split rule against Sakura's pairing from index 0
     (SAKURA:566-574), roots equal at every `N` from 0 to 300 and on sampled
     sizes; mutant: the split at the largest power of two at or below the
     count;
  3. every parcel of every tree in check 2 checks against its root; mutant: a
     path that drops its top sibling;
  4. a mark stating `size − 1` and `size + 1`, at an `N` that does and one that
     does not change, fails at parcel 0; mutant: a root that omits `size`;
  5. at `n = 2ℓ`, 128 at 64 B or 96 at 48 B, two children's values presented as a parcel one level up
     fail; mutant: `g-leaf` and `g-node` on one tag;
  6. a root differs from the seam name of its own input bytes; mutant: the
     root under `g-seam-name`;
  7. the keyed band: at every `N` from 0 to 300 and floors 0 to 3 and above
     the height, the tree equals a second builder that forms the blocks first
     and the tree over their tops, and at `N >= 2` the floor at or above the height equals
     K-root's construction, at `N = 1` every floor `b-open`'s; mutant: the floor one height low;
  8. at `N = 0`, where both bands' root inputs are one string and `b` alone parts them, one value's `b-sealed` and `b-open` roots differ, and at every `N >= 1` a mark checked under
     the other band fails at parcel 0; mutant: `x-root` without its `b` field, which only the `N = 0` row convicts, since at `N >= 1` the children's widths part the inputs;
  9. under `b-open` no path holds a `Low` step, under `b-sealed` no `High`
     step, and a 32 B parcel under `x-leaf` differs from two keyed children
     under `x-node`; mutant: `g-node` in place of `x-node` above the floor.
  The tree has no published vector. Its expected roots come from a second
  SHAKE256 outside the tree, declared as data with that provenance, a lower
  rank than a published number; each single call is checked by `E206`'s
  known answers, and each keyed call by `E244`'s.
- **Waits on:** `E206`, `blocked`, which waits for its linear record under `records/author-calls.md:675`, ruled (L). That
  answer serves the tree: every input but a leaf is at most 149 B at 64 B and 117 B at 48 B, and the
  streaming state absorbs a leaf of any parcel size; the one-shot entries the ruling refused would have held a whole parcel, which acceptance holds
  anyway where a target buffers it in RAM. `E207`'s revisit to enter the
  six arms. `E208` is built (`docs/elements/ledger.md:479`). NEEDS-AUTHOR 6. The keyed half also waits
  on `E244` (`docs/elements/ledger.md:497`), on `E212`'s site table for the
  band, on `E217` for the band index on a chunked keyed mark, and on
  `enforcement/N53` and `N54` for the module privacy the step types stand on.
- **Rows owed, none added here:**
  - **KR1, research, served in part by FD-134.** Bertoni, Daemen, Peeters and
    Van Assche, "Sufficient conditions for sound tree and sequential hashing modes",
    [6] at SAKURA:669, is pinned as SOUNDTREE and read for second preimage only
    (`records/findings.md:4410`); Theorem 1 read against Shape B's labels stays owed, with the translation row below.
  - **A translation row for the tree mode**, requirement 1: Sakura's three
    conditions and its bound rendered into this tree's forms, with Shape B's
    labels as the carrier for each condition. No roster row holds it;
    `docs/translations/keccak-sponge.md:432` passes the reading on.
  - **KR2, research.** Pin Tahoe-LAFS's convergence-secret document and its
    two attacks, confirmation of a file and learning the remaining
    information, the published statement of Q4's guess test; and query again
    for a published tree keyed at a band of its levels.
  - **Revisits the ruling owes elsewhere:** `E207` for the three `DuplexUse`
    arms; `E244`'s tag-only label list (`docs/arcs/parts/crypto-primitives-K19.md:252`)
    for `x-leaf`, `x-node` and `x-root b`; `E212`'s site table for the band
    column; `E217` for `(DomMark i b)` on a chunked mark. `K29`'s, for the step
    types and the asker's slice, is recorded at CP-65 and hands this row §7.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5`, `K13`, `K19`, `K23`,
  `K27`, `K29`, `K30`, `K42`, `K45`; elements `E212`, `E244`; [[translations/keccak-sponge]].

## 7. The exports `K29` consumes

`K29`'s Question 7 (`docs/arcs/parts/crypto-primitives-K29.md:301-335`;
`records/crypto-primitives.md` CP-65) leans on two exports §4 did not state.
Under `enforcement/N54` only this module builds or opens a `Low` or `(High i)`
step (`docs/arcs/enforcement-arc.md:608`), so `K29`'s parse builds no step and
its store admits only what the check returns. Beside the build, the module
exports two types and two functions. At the seam they carry no key or band index and every step is `Low`, by §5's requirement-9 row ("type indices: none").

| export | is | constructors |
|---|---|---|
| `Seg` | an unchecked segment: `seg-low` or `seg-high`, each over bytes | exported. A segment claims nothing, so anyone builds one, `K29`'s parse among them |
| `(HeldNode i b)` | a node a check authenticated: the mark's root, its leaf range `[lo, hi)`, and its value typed `Low` or `(High i)` | kept once `enforcement/N54` lands, and then the check alone builds one. Until then any importer builds and cases one: measured 2026-10-15 on the tracked `bin/chirality-bin`, a second module built and opened a first module's record, exit 35 (the DESIGN audit below) |
| the check | over segments, below | none |
| the serializer | over a `(Path i b)`, below | none |

**The check over position-cut segments.**

- **Takes** the mark's root, `size` and `n`; the parcel's index `i`, in `K29`'s notation, where the `i` of `(High i)` is the key's; the band as
  `(0 b Band)`; the parcel's bytes; the segments bottom-up as `K29`'s parse
  cut them (`docs/arcs/parts/crypto-primitives-K29.md:225-227`); and a
  terminus, the mark's root or one `HeldNode` of this mark.
- **Recomputes the layout and reads no arm a segment carries.** From `i`,
  `N = ceil(size / n)` and the band's floor it derives, in `K29`'s terms (`docs/arcs/parts/crypto-primitives-K29.md:225`), `d(i', s)` `Low` steps
  of `ℓ` B then `d(j, M)` `(High i)` steps of 16 B, and refuses, before a hash
  runs, a segment whose arm or length disagrees with its position.
- **Climbs** with the private node functions in the order `i` fixes. At the
  root terminus it calls `g-root` or `x-root b` and compares with the mark's
  root. At a `HeldNode` terminus it stops at the computed node whose range is
  the terminus's and compares there, so a segment list cut short at that range
  checks; a terminus whose range is not on parcel `i`'s path, or a segment list that stops short of it or runs past it, is refused with the layout, before a hash runs. This is `K29`'s climb that ends at the first kept node it reproduces
  (`docs/arcs/parts/crypto-primitives-K29.md:24-27`, `:170-175`). A terminus
  of another mark is refused: a range names one node within one mark's tree
  (`:172-175`), and two values under one key can hold equal bytes at one
  range, so a climb stopped at another mark's node proves nothing of this
  mark's root.
- **Returns** `held` with the path's nodes, the leaf, every sibling supplied
  and every node computed, each a `HeldNode`; `refused`, before any hash, where the layout or the terminus disagrees; or `mismatch` and no node. So
  `K29`'s admission rule (Q2) holds by type once `N54` keeps `HeldNode`'s constructor, and by the tree's convention until then: its store holds no value this
  check did not return.

**The serializer typed for the asker's slice.**

- **Takes** a `(Path i b)` and writes its steps bottom-up, with no index,
  count or length prefix (`docs/arcs/parts/crypto-primitives-K29.md:144-158`),
  typed `(PathBytes b)`. Writing a step opens it, so the serializer is this
  module's.
- **`(PathBytes b-sealed)` holds `Low` steps** and is content for the asker's
  slice alone, the slice `§10`'s envelope gives (`.planning/REACH-MODEL.md:486-499`).
  `(PathBytes b-open)` holds none and rides in any slice (`docs/arcs/parts/crypto-primitives-K6.md:320-321`).
- **The slice has no holder.** No element holds `§10`'s envelope, and the
  kept constructors stand on `enforcement/N53` and `N54`, unbuilt. Until they
  land the slice rule is the tree's convention, as the step types are
  (`:352-358`).

**No give splits a path.** `K29`'s reading (`docs/arcs/parts/crypto-primitives-K29.md:327-335`) holds, and so does this design's (`docs/arcs/parts/crypto-primitives-K6.md:323-326`). Every `Low`
step sits below every `(High i)` step, so a split give is one offset,
`d(i', s) · ℓ` B. It lacks a site that serves the upper steps outside the
asker's slice, a row of `E212`'s site table, and an envelope that carries one
path across two slices. Neither has a row, so `b-at k` stays unoccupied. G-short
(`docs/arcs/parts/crypto-primitives-K29.md:334-335`) cuts the tail and sends it
nowhere, so it splits nothing.

**Precedent.** RFC 9162's verifier takes the path as raw hashes and returns
pass or fail, keeping nothing (RFC9162:446-470). Bao's decoder verifies each
node's chaining value as it is read and may return a chunk's contents only
once it is valid (BAOSPEC:84-88), the nearest pinned form of nodes released on
`held`. Neither types a node by its reader. A type exported with its
constructors kept is Haskell 2010's export form, unpinned, owed by `N54`
(`docs/arcs/enforcement-arc.md:608`). No query was run for a proof serializer
typed by audience; that search is owed with KR2's re-query (§6).

**What `E207` and `E244` owe the keyed half.**

- **`E207`, six arms.** Its SPEC builds `DuplexUse` with four arms
  (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`). The three
  `DigestUse` arms (`docs/arcs/parts/crypto-primitives-K6.md:413-415`) and the three `DuplexUse` arms (`:430-432`)
  enter by its extension rule, `x-root` with a field of the closed sum `Band`
  as `x-tag` carries `TagLen` (`docs/elements/specs/E207-domain-separator-SPEC.md:57`), `Band`'s arms the site table's
  (`docs/arcs/parts/crypto-primitives-K6.md:327-328`). Tags are taken at mint; `K45` reads no contest over `0x85` left (`docs/arcs/parts/crypto-primitives-K45.md:307`).
- **`E244`, an entry.** Step 3 builds two tokenless entries, `tag` and `name`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-179`),
  and `K19`'s Q8 lists `x-tag`, `x-name` and `x-cache` as the labels that run
  with no token (`docs/arcs/parts/crypto-primitives-K19.md:252`). `x-leaf`,
  `x-node` and `x-root b` run on `name`'s framing: N is `enc(u)` alone, 4 B
  for `x-root b` with its band byte, the content absorbed, a 16 B tag read, no
  token, both flags false, the output indexed under `E214`'s key term and its
  label (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:177-179`). `E244` owes them a tokenless entry, a third one
  or `name`'s widened over a closed set of tag-only labels, which is `E244`'s
  choice, and Q8's list gains the three. Its call count over a 4 KiB `x-leaf`
  input confirms or corrects `docs/arcs/parts/crypto-primitives-K6.md:277-280`'s estimate. Step 3 waits on `E207`, so
  `E207`'s arms land first.

**Size and gate.** The two types and the two functions add about 40 lines to
§6's estimate on the same basis, unmeasured. The gate gains three checks after
check 9:

10. at every `N` from 0 to 300 and floors 0 to 3, a segment list whose arm or
    length disagrees with its position returns `refused` with no hash run, among them a 16 B `seg-high` at a `Low` position; mutant:
    the check taking the segment's arm in place of the recomputed one, which climbs and returns `mismatch`;
11. serialize, cut at `K29`'s positions and check returns `held` with the
    build's nodes, at every `i` of those trees under both bands, and no
    `(PathBytes b-open)` holds a `Low` step; mutant: the serializer writing
    top-down;
12. a `HeldNode` of another mark at the same range and with equal bytes there, two values sharing those parcels under one key, handed as terminus, is
    refused, and one of this mark ends the climb at `held`; mutant: the
    terminus's mark comparison dropped, which returns `held` for the other mark.

⚑ *2026-10-15: `:346-351` said the module exports a build and a check over a
typed `(Path i b)`. `K29`'s parse builds no step (CP-65), so the check takes
position-cut segments and returns `HeldNode`s, and a serializer typed for the
asker's slice is added. `:325-326` said `K29`'s encoding was where a split
give would be decided; its order makes a split one offset, and it holds no
such give. `:566-567` owed `K29` a revisit for the step types; CP-65 records
it.*

⚑ *2026-10-15, against FD-134 (`records/findings.md:4410`) and
`records/author-calls.md:693` as narrowed: this design's `docs/arcs/parts/crypto-primitives-K6.md:460` and `:479-487` recommended
64 B, on `records/author-calls.md:621`'s burden and a saving under 1%. `:693` now recommends (b), 48 B
for value trees and each log at its head's grade, for the author's veto, and
FD-134 is the evidence `:621` asks: the one bound proved for truncated chaining
values holds substitution near n/2 bits (SOUNDTREE:20-21), and none carries
(c) at 32 B (SOUNDTREE:1346-1347; HRSMT:1315). Every figure that read 64 B
alone now gives 64 B and 48 B: Q2's table (`docs/arcs/parts/crypto-primitives-K6.md:176-186`), the radio line
(`:191`), the root's input (`:210`), the band table (`:281-290`), `L` and the
labels (`:373`, `:413-414`), the gate's check 5 (`:525`), the largest
non-leaf input (`:543`); an unkeyed value is written `ℓ` B where it read
64 B (`:258`, `:271-273`, `:339`, `:394-395`, `:503`, `:505`). `:84`,
`:161`, `:374` and `:551-554` said [6] was unpinned; FD-134 pins it as
SOUNDTREE.*

## 8. Design audit, 2026-10-15

`pipeline-audit` at DESIGN level, at `f46a06c1`, on the bundle
`python3 tools/pack/pack.py crypto-primitives/K6 --audit design`. **Verdict:
BLOCKED** on NEEDS-AUTHOR 6 alone (`records/author-calls.md:693`,
`unreviewed`). Nothing was minted. The status stays `blocked`. Every edit
below kept its line, so every citation into lines 1 to 700 holds.

**What holds.**

- **The band's arithmetic, at both widths.** A scratch script over the
  design's own formulas, run 2026-10-15 under `python3 -I`, nothing run on
  this backend, reproduces every cell of `:283-290` at 64 B and at 48 B:
  build 32.0 per parcel at every floor but 0 and 12.5 at 0; check 50 and 49
  at the seam, 49 at every floor from K-root down to 4, 29.5 at 0; paths
  1,152 / 864 / 672 / 480 / 288 B and 864 / 672 / 544 / 416 / 288 B; slices
  768 / 512 / 256 B and 576 / 384 / 192 B; re-key 1, 127, 2,047, 32,767 and
  3,276,799 calls, the exact count `2M − 1` over `M` blocks. Q2's table
  (`:179-186`), the radio line (`:191`, 16 and 32 parcels), the root's input
  (`:210`, 139 B in two calls and 107 B in one), the largest non-leaf input
  (`:543`, 149 and 117 B) and the 0.39% saving (`:486`) reproduce too.

- **The split and the blocks.** For `N` from 1 to 300 the BLAKE3 split
  equals Sakura's pairing from index 0 at every `N`; at floors 0 to 9 and one
  above the height every block is one subtree, every path is `d(i', s)` `Low`
  steps then `d(j, M)` `(High i)` steps, and the sum is `d(i, N)`: zero
  mismatches, as `K29`'s CP-65 run found. Check 2's mutant differs at every
  power of two.

- **The labels.** `left_encode` gives `02 02 02 00` and `02 02 01 80` for
  `g-leaf`, `03 02 02 00` and `03 02 01 80` for `g-node`, `04 01 C0` for
  `g-root`, and `01 80` behind each `DuplexUse` tag (`:413-415`,
  `:430-432`). `x-root` carries `Band` as `x-tag` carries `TagLen`
  (`docs/elements/specs/E207-domain-separator-SPEC.md:57`).

- **`E207`'s four `DuplexUse` arms** (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`)
  are a wait on `E207`'s revisit, which §6 names. They are no defect here.

- **Every pin opens** and says what the design says: SOUNDTREE:20-21, :852,
  :1346-1347; HRSMT:1315; BLAKE3SPEC:104-112, :641-648; RFC9162:446-470;
  BAOSPEC:84-93, :142-150; KEYAKV2:565, :666-668 through
  `docs/arcs/parts/crypto-primitives-K19.md:84-86`; SAKURA, FIPS202:30 and
  RFC9861 at every line cited. Every `file:line` into `docs/` and `records/`
  was opened; the FIXes below are the ones that did not hold.

- **Phantom feature.** No banks name a hash tree, and `lib/` and `prog/`
  hold no chaining value, node function or sibling path (grep 2026-10-15).
  The delta is real.

- **Decision discipline.** Rows 1 to 5 and 9 cite ruled or settled docs; rows
  7 and 8 defer to rostered rows `K29` and `K30`. NEEDS-AUTHOR 6 stays open:
  the design recommends (b) and answers nothing. Q6's options now read as
  `records/author-calls.md:693` holds them, (a) 64 B for every tree, (b) value trees at 48 B,
  (c) value trees at 32 B, logs at their heads' grade under (b) and (c).

- **The mint packet.** The band is `UNASSIGNED`, as the bundle requires; both
  rows carry the catalog's and the ledger's column counts; every `E#` named
  is minted.

- **The kept constructor, probed.** Two modules in a scratch root resolved
  by `bin/chirality-resolve.sh` beside `lib/` and compiled by the tracked
  `bin/chirality-bin`: `k6p/tree` declares a `HeldNode` record and a check
  that builds one; `k6p/forger` imports it, builds one with its constructor
  and cases another open. The program compiles and exits 35, both reads
  through. So `HeldNode` is buildable today as a plain record, and its
  kept constructor is the tree's convention until `enforcement/N54`, as this design's
  `docs/arcs/parts/crypto-primitives-K6.md:352-358` and `:621-624` say. `:583` and `:609-610` claimed it held by
  type; both now say when (`docs/arcs/enforcement-arc.md:608`).

**FIXes made here.**

- `:62` read `E206` as blocked on an open call, `:72` read `E208` at
  `design`, and §6's waits (`:542-546`) carried both. Each is restated:
  `records/author-calls.md:675` is ruled (L), and `E208` is built
  (`docs/elements/ledger.md:479`).

- `:264-266` and gate check 7: "a floor at or above the root's height is
  K-root" fails at `N = 1`, where every floor's one block is leaf 0, keyed
  under `x-leaf`, and `b-sealed` keeps `g-leaf`. Both now hold at `N >= 2`,
  and check 7 expects `b-open`'s tree at `N = 1`.

- `:292` stated "compute does not price keying" flat. It is CP-51's F1 and
  rests on an estimate `E244`'s SPEC confirms, so it now reads as the
  session's, for the author's veto.

- `:480-487` named (b) and (c) and left 64 B unlabelled; (a) is named and
  the three options are `records/author-calls.md:693`'s as narrowed.

- Gate check 1 read three label strings; §7 hands `E207` six, and the
  `x-leaf`/`x-node` tag mutant had no named killer. Check 1 now covers six.

- Gate check 8's mutant, `x-root` without `b`, survives at every `N >= 1`,
  where the two bands' children differ in width and so part the root inputs.
  Only `N = 0` convicts it, and the check now names that row.

- §7's check returned `held` or `mismatch`, so the refusal before a hash
  had no outcome, and check 10's mutant, which climbs and mismatches, read
  the same as the refusal. The check now returns `refused`, and check 10
  expects it.

- Check 12's other-mark terminus at "the same range" convicts the dropped
  comparison only where the bytes there are equal. It now names two values
  sharing those parcels.

- §7 left a terminus off parcel `i`'s path undefined; it is refused with the
  layout.

- §7 typed only the keyed regime; the seam's exports carry no index, by §5's
  requirement-9 row.

- `(HeldNode i b)`'s range read `[a, b)` beside the band `b`; it reads
  `[lo, hi)`. "Reads no mark it is handed" read against "takes the mark's
  root"; it reads "no arm a segment carries". `d(i', s)` and the parcel's
  `i` now cite `K29`'s notation.

- Bare citations that resolved into the wrong file under `ledger-lint`'s
  paragraph rule: `:127` (`:230`), `:316` and `:327` (`:637`), `:421`
  (`:196`), `:483` (`:638`), `:620`, `:626`, `:646-650`, `:658`, `:661`,
  `:688` and `:694`. Each is written in full. `:626` cited this design's
  `:323-326` as `K29`'s reading, which sits at `K29.md:327-335`.

- `:650` read `0x85` contested; `K45`'s question 14 reads no contest left
  (`docs/arcs/parts/crypto-primitives-K45.md:307`).

**Findings reported, outside this write surface.**

- **Tier.** The design cites `.planning/REACH-MODEL.md` eleven times and
  `.planning/CRYPTO-TRANSLATION.md` twice, the reach model as the row's own
  authority (§1, §2, Q3, Q4's site rule, §7). Every cited line says what the
  design says. The reach model's §3, §7, §10, §11 and §12 have no human-tier
  home, so this is an arc-wide placement owed, which no run on one design
  can close.

- `K29` and `K6` both write the parcel index and the key index as `i`, in
  one sentence at `docs/arcs/parts/crypto-primitives-K29.md:225`.

**FLAG, blocking.**

- **NEEDS-AUTHOR 6** (`records/author-calls.md:693`): *the length of an
  unkeyed chaining value: (a) 64 B for every tree; (b) value trees at 48 B,
  each log at its head's grade; or (c) value trees at 32 B, logs as in (b).*
  Recommended (b), on FD-134 (`records/findings.md:4410`).

**The re-audit after the ruling** is bounded to what `ℓ` reaches: `L` and the
two label strings (`:413-414`, `:373`, `:421`), Q2's call counts, table and radio line
(`:174-194`) and Q2's call (`:379-381`), the root's input (`:210`), the band table's 64 B and 48 B
columns (`:283-290`), NEEDS-AUTHOR 6 and row 6 (`:460`, `:479-493`), gate
check 5 (`:525`), the largest input (`:543`), and the catalog and ledger
rows' `ℓ` (`:503`, `:505`), each struck to the ruled width. Keying, the band,
§7's exports and gate checks 1 to 4 and 6 to 12 hold at either width.
