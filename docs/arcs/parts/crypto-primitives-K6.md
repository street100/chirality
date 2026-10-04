---
row: crypto-primitives/K6
arc: crypto-primitives
title: the tree mode for chunked marks: fanout, chunk size, domain separation, and the aggregate cost each choice carries ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3 and §7.** The tree is not an option here. A `chunked n` mark commits to the root and verifying one parcel must prove that parcel belongs to this value alone, with no other parcel present, which is what makes a fetch resumable, splittable across peers and drawable from a bus, a cache and a tether at once. The fanout and the chunk size are priced against that property and not only against aggregate overhead.
kind: primitive
origin: new
req: 2; read with 1, 7, 8 and 9
status: blocked
blocked-on: NEEDS-AUTHOR 5, the keyed regime's tree; NEEDS-AUTHOR 6, the chaining value's length
updated: 2026-10-04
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
| `DigestUse` holds `g-commit` `0x00` and `g-seam-name` `0x01`; twelve arms in all | `docs/arcs/parts/crypto-primitives-K23.md:181-182`, `:192`; `records/crypto-primitives.md` CP-28 at `:265` | DESIGNED | this row adds arms |
| the configuration rule: a parameter rides in the label when two of its values run over one input under one construction and one key | `docs/arcs/parts/crypto-primitives-K23.md:196` | DESIGNED | the root's arm |
| the tree's leaf and internal node as two `DigestUse` arms, unless the tree uses Sakura's own coding | `docs/arcs/parts/crypto-primitives-K23.md:217-219`, deferred at `:261` | DESIGNED | this row's choice |
| the sponge: SHAKE256 over Keccak-p[1600, 24], a label absorbed first | `docs/elements/ledger.md:477` | DESIGNED (`E206`), `blocked` on `records/author-calls.md:675` | every node call |
| no entry takes a capacity, a rate, a suffix or a round count | `docs/arcs/crypto-primitives-arc.md:106`; checks 1 and 7 at `docs/arcs/parts/crypto-primitives-K4.md:293`, `:299` | DESIGNED | Shape choice in §4 |
| the commitment is exactly SHAKE256, suffix included, the use label inside the message | `records/author-calls.md:673` | ruled | every node call |
| every unkeyed hash at 24 rounds; one keyed mode, the 12-round duplex | `records/author-calls.md:639` | ruled | every node call; the keyed root |
| the arrangement varies, the formulas stay as published, every new arrangement owes its own evidence | `records/author-calls.md:621` | ruled | the CV length, Q3 |
| the floor is 4 KB of RAM; the wire is the second budget | `records/author-calls.md:628` | ruled | fanout, parcel size |
| every new gate is chirality, on `E208`'s judge floor | `records/author-calls.md:546` | ruled; `E208` at `design` (`docs/elements/ledger.md:479`) | the gate |
| chunk size moves flat-list overhead 16x; binary nearly doubles node count, fanout 16 adds ~7% | `.planning/CRYPTO-TRANSLATION.md:455-459`, `T14` at `:595` | DESIGNED | §4's pricing |
| the sponge translation passes the Sakura reading to this row | `docs/translations/keccak-sponge.md:432` | translated | this row |

**The outside sources, every one pinned.**

- **Sakura.** A coding for tree hashing whose every compatible mode is sound,
  meaning the advantage of telling the outer function from a random oracle is at
  most `q²/2^(n+1)`, `n` the chaining value's length (SAKURA:57-60). Soundness
  rests on three conditions on the mode and none on the inner function:
  tree-decodable, message-complete, final-node separable (SAKURA:384-395,
  restated in `records/findings.md` FD-61 at `:1896`). The theorem itself is
  [6]'s, which SAKURA:424 cites and no pin holds (FD-61 at `:1957`). The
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

## 3. The delta

Nothing in the tree computes a parcel's chaining value, an internal node or a
root, and nothing fixes the shape, the chaining value's length, where the use
label sits in a tree, how the root binds `size`, or what a keyed domain's
chunked name is. `E207` holds no arm for any tree node. The pricing at
`.planning/CRYPTO-TRANSLATION.md:455-459` counts 64 B flat-list marks, which
`records/author-calls.md:638` has since replaced with a 24 B name, and prices
no per-parcel proof.

**Verdict:** a real delta. One element: the tree's node functions, its shape,
its root, the per-parcel check, and three `E207` arms. The inclusion proof's
wire encoding and its verified-subtree cache stay `K29`'s (`:230`).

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
  and the theorem it leans on, [6]'s, is unpinned (research row KR1 in §6).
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
so a 4096 B parcel costs 31 calls; a binary node at 64 B chaining values is
`4 + 128 = 132` B, one call. 1 GiB value, 64 B chaining values:

| parcel `n` | `N` | fanout | proof per parcel | proof / `n` | internal-node calls / leaf calls | stored chaining values / size |
|---|---|---|---|---|---|---|
| 256 B | 4,194,304 | 2 | 1,408 B | 550% | 50% | 25.0% |
| 1 KiB | 1,048,576 | 2 | 1,280 B | 125% | 12.5% | 6.25% |
| 4 KiB | 262,144 | 2 | 1,152 B | 28.1% | 3.2% | 1.56% |
| 4 KiB | 262,144 | 4 | 1,728 B | 42.2% | 2.2% | 0.52% |
| 4 KiB | 262,144 | 16 | 4,800 B | 117% | 1.7% | 0.10% |
| 64 KiB | 16,384 | 2 | 896 B | 1.4% | 0.2% | 0.10% |

The parcel size moves every column more than the fanout does. A full fetch
whose asker keeps verified nodes (`K29`'s cache) is sent each chaining value
about once, so the stored column is also its wire overhead, near `64 / n`. A
lone parcel carries the full path. At 64 B a path over more than 16 parcels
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
  input is 139 B, two calls in place of one, once per parcel check.

`.planning/REACH-MODEL.md:79-82` keeps the count from disagreeing with `size`
and `chunk`, and `:74-77` has one parcel prove membership with no other
parcel present. Shape-only binding leaves that proof open until the right
edge arrives. Direct binding meets both at every parcel and meets `E217`'s
condition by its first option (`docs/arcs/parts/crypto-primitives-K5.md:227-229`).

### Q4 The keyed regime's chunked name: the author's

A keyed domain's name is the 12-round duplex under `x-name` over the value,
16 B (`docs/arcs/parts/crypto-primitives-K5.md:188-199`). `E217` reads a
chunked root at the regime's name length (`:232`) and says nothing of how a
keyed tree is built. Nothing in the tree holds it.

- **K-root: unkeyed interior, keyed root.** Leaves and internal nodes as in
  Shape B at 24 rounds; the root is the duplex under the domain key over
  `left_encode(size) || left_encode(n) || C`, under a new `DuplexUse` arm
  `x-root`, `0x85`, `L = 128`. It needs its own arm by the configuration rule:
  under `x-name` a whole value whose bytes equal a root's input would share
  its name. **Costs:** one duplex call per parcel check; `x-root`'s fixed
  nonce per domain key is `K30`'s, as `x-name`'s is (`docs/arcs/parts/crypto-primitives-K5.md:199`). The interior
  chaining values are unkeyed hashes of content, so whoever reads a sibling
  path can test a guessed parcel against it, unless the give is sealed.
  **Forbids:** a chunked name computed outside the domain.
- **K-all: every node keyed.** Every leaf and node is a duplex call under
  the domain key. **Costs:** a keyed call per node, each node's nonce for
  `K30` to settle, and the interior's collision resistance among insiders
  resting on the 12-round duplex, as the whole keyed name already does.
  **Forbids:** what K-root forbids, and a guess tested against a path by
  anyone outside the domain.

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
    tag and in `L`, 192 against 512.
  The bound those conditions buy is [6]'s, unpinned, and pinning it is KR1.
- **Q2, chosen: binary,** the left subtree full and holding the largest
  power of two below the count (BLAKE3SPEC:104-112), which is Sakura's pairing
  from index 0 (SAKURA:566-574). The wire is a ruled budget
  (`records/author-calls.md:628`), and binary carries the fewest bytes per
  parcel at every `N` and every chaining length. At 64 B a binary node is one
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
| leaf `i` | `enc(g-leaf) \|\| P_i` | 64 B |
| internal | `enc(g-node) \|\| CV_l \|\| CV_r` | 64 B |
| root, seam | `enc(g-root) \|\| left_encode(size) \|\| left_encode(n) \|\| C` | 24 B |

`C` is empty at `N = 0`, `CV_0` at `N = 1`, and the two children of the top
split at `N >= 2`, so the root takes the place of the top internal node.

**The labels this hands `E207`,** each by the extension rule
(`docs/arcs/parts/crypto-primitives-K23.md:211-214`):

| sum | arm | T | L, bits | F | encoded |
|---|---|---|---|---|---|
| `DigestUse` | `g-leaf` | `0x02` | 512 | none | `02 02 02 00` |
| `DigestUse` | `g-node` | `0x03` | 512 | none | `03 02 02 00` |
| `DigestUse` | `g-root` | `0x04` | 192 | none | `04 01 C0` |

Each tag sits in `DigestUse`'s quarter and no other arm holds it, so no new
string equals or begins another, which the gate's exhaustive check reruns.
The root needs its own arm because a whole value whose bytes equal a root's
input would otherwise share its seam name, the configuration rule's case
(`:196`). `L` carries the chaining length, so NEEDS-AUTHOR 6 changes these bytes
if it changes the length. Under K-root a fourth arm, `DuplexUse`
`x-root`, `0x85`, 128, joins.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1159`):

| placement | the seam regime | the keyed regime |
|---|---|---|
| type indices | none; the labels fixed inside the module; `size` and `n` from the mark | `E214`'s key term `i` on the root, as `(KName i)` |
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
| 5 | The keyed regime's chunked name, K-root or K-all | NEEDS-AUTHOR | nothing in the tree holds a keyed tree; recommended K-root, below |
| 6 | The chaining value's length | NEEDS-AUTHOR | two rulings pull apart; recommended 64 B, below |
| 7 | The inclusion proof's encoding and the verified-subtree cache | DEFERRED(`K29`) | `docs/arcs/crypto-primitives-arc.md:230` |
| 8 | The fixed nonce under `x-root` | DEFERRED(`K30`) | `docs/arcs/crypto-primitives-arc.md:231`, as for `x-name` |
| 9 | The keyed root's duplex call | DEFERRED(`K19`) | `docs/arcs/crypto-primitives-arc.md:220` |

**NEEDS-AUTHOR 5, in plain words.** Inside a domain a name is keyed so no
outsider can compute it. For a value fetched in parcels, should the key go
into the top of the tree only, or into every piece? Top only (K-root) keeps
the inner hashes at 24 rounds and costs one keyed call per parcel check, and
anyone who reads a parcel's proof can test a guess about another parcel's
content unless the give is sealed. Every piece (K-all) stops that test and
rests the inner hashes on the 12-round keyed mode. **Recommended:** K-root.
`records/author-calls.md:638` keeps outsiders from computing a name, and the
root carries the name; `:639` keeps unkeyed hashing at 24 rounds; and a give
is read by a hop only as §10's envelope allows (`.planning/REACH-MODEL.md:88-90`), which leaves whether the path is sealed to that envelope.

**NEEDS-AUTHOR 6, in plain words.** Each step of a parcel's proof is one
chaining value. The published size at this capacity is 64 B (SAKURA:271,
:611-612; KT256 at RFC9861:517-520). Shorter values save wire bytes but lower
the proof: Sakura's bound gives half the length in bits, so 48 B is the
shortest that still covers the seam name's 192 bits against substitution
(`:638`), and 32 B covers 128. At 4 KiB parcels in 1 GiB a lone parcel's
proof is 1,152 B at 64, 864 B at 48 and 576 B at 32. **Recommended:** 64 B.
`:621` keeps arrangements as published, and a shorter value owes its own
evidence; the wire saving per full fetch is under 1% of the value at 4 KiB
parcels.

## 6. The mint packet

- **Elements:** one. The node functions, the shape, the root and the
  per-parcel check constrain each other through the labels and the binding,
  and `K29` consumes them whole.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle header);
  the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The chunk tree: a chunked mark's root over its parcels, binary, every node SHAKE256 under its own label, the root binding size and parcel size.** A leaf is SHAKE256 of g-leaf and one parcel read to 64 bytes, an internal node SHAKE256 of g-node and its two children's 64-byte values, and the root SHAKE256 of g-root, left_encode(size), left_encode(n) and the top split's children, read to the seam name's 24 bytes. The left subtree is full and holds the largest power of two below the count. One parcel and its sibling path check against the mark's root, size and n alone, so a false size fails at the first parcel checked. g-leaf, g-node and g-root enter E207's DigestUse at 0x02, 0x03 and 0x04. The keyed regime's root and the chaining length wait on two author calls. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2; Sakura (BDPV 2013) §5.4 and its three soundness conditions; BLAKE3's tree rule; KangarooTwelve's count in the final node, RFC 9861 §3.2 | SH |`
- **Ledger row:**
  `| E<NN> | chunk-tree | design | the chunk tree: binary over parcels of n bytes, g-leaf and g-node at 64-byte values, the root under g-root binding size and n at 24 bytes, the shape rule, the per-parcel check | E206, E207, E217, E208 | SH |`
- **Size:** one new module in `lib/crypto/`, about 150 lines: three node
  functions, the split rule, the path builder and the check. Three arms in
  `E207`'s sum and encoder, about 10 lines. A native gate of about 200 lines.
  The basis is a count of functions against `lib/crypto/chacha.chiral`'s 163
  lines (bundle §3), unmeasured.
- **The gate,** native on `E208`'s floor (`records/author-calls.md:546`):
  1. the three label strings byte for byte, and `E207`'s prefix-freeness check
     rerun over the larger set; mutant: two arms on one tag;
  2. a differential: the split rule against Sakura's pairing from index 0
     (SAKURA:566-574), roots equal at every `N` from 0 to 300 and on sampled
     sizes; mutant: the split at the largest power of two at or below the
     count;
  3. every parcel of every tree in check 2 checks against its root; mutant: a
     path that drops its top sibling;
  4. a mark stating `size − 1` and `size + 1`, at an `N` that does and one that
     does not change, fails at parcel 0; mutant: a root that omits `size`;
  5. at `n = 128`, two children's values presented as a parcel one level up
     fail; mutant: `g-leaf` and `g-node` on one tag;
  6. a root differs from the seam name of its own input bytes; mutant: the
     root under `g-seam-name`.
  The tree has no published vector. Its expected roots come from a second
  SHAKE256 outside the tree, declared as data with that provenance, a lower
  rank than a published number; each single call is checked by `E206`'s
  known answers.
- **Waits on:** `E206`, `blocked` on `records/author-calls.md:675`. Either
  answer serves the tree: every input but a leaf is at most 149 B, and under
  one-shot entries a leaf holds its whole parcel, which acceptance holds
  anyway where a target buffers it in RAM. `E207`'s revisit to enter the
  three arms. `E208` for the gate. NEEDS-AUTHOR 5 and 6. The keyed half also
  waits on `K19` and `K30`.
- **Rows owed, none added here:**
  - **KR1, research.** Pin Bertoni, Daemen, Peeters and Van Assche,
    "Sufficient conditions for sound tree and sequential hashing modes",
    [6] at SAKURA:669, the theorem Shape B's argument leans on; FD-61 left it
    unfetched (`records/findings.md:1957`).
  - **A translation row for the tree mode**, requirement 1: Sakura's three
    conditions and its bound rendered into this tree's forms, with Shape B's
    labels as the carrier for each condition. No roster row holds it;
    `docs/translations/keccak-sponge.md:432` passes the reading on.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5`, `K13`, `K19`, `K23`,
  `K29`, `K30`, `K42`; [[translations/keccak-sponge]].
