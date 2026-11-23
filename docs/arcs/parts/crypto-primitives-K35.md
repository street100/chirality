---
row: crypto-primitives/K35
arc: crypto-primitives
title: the derivation hierarchy: keys descend from one seed so that a child reveals nothing about a sibling or a parent, which is what makes `.planning/RUNG2-MICROVM-MAP.md:263`'s per-stage independent keys multiply across boot stages instead of adding. `.planning/CRYPTO-TRANSLATION.md:569` names it one of four things that must hold now for the deferred layer above to land without rework, and no row carried it. The boundary against two rows that neighbour it: `K18` says a deterministic derivation replaces an entropy draw, `K23` says how a domain is encoded, and neither states the independence property or the shape of the tree
kind: law
origin: new
req: 4, 6, 8
status: audited
updated: 2026-11-23
---

# crypto-primitives/K35: the derivation hierarchy

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every key below a root is derived from its parent by one keyed
  sponge call, the tree's shape is stated edge by edge, and the property that
  a key held by an attacker reveals nothing about its siblings or its ancestors
  is stated with the pinned bound it rests on and the conditions it needs
  (`docs/arcs/crypto-primitives-arc.md:236`).
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]], "a key derived
  from a seed reproduces byte-for-byte" (`docs/arcs/crypto-primitives-arc.md:135`
  onward); requirement 8, "each keyed module's ciphertext, tag or derived key is
  a datum carrying its key and its domain as erased indices" (`:162` onward), for
  the derived key's index; requirement 6, "the crypto modules carry no identity,
  principal or permission type" (`:142` onward), for what an edge may name.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).
- **The boundary.** `K18` (`E215`) owns the root's draw and which draw a derivation replaces; its
  design fixes a root at 32 B and states the kernel conditions for its 256 bits (`docs/arcs/parts/crypto-primitives-K18.md:294`; ⚑ **2026-10-04, against FD-98:** this said that design states no min-entropy), and the 256-bit floor is this row's (question 8). `K23` (`E207`) owns the label's byte encoding and the
  framing of several context fields (`docs/arcs/parts/crypto-primitives-K23.md:170-175`).
  `K36` (`E214`) owns the index's carrier. This row owns the property, the
  edges, which fields an edge's context holds (`K23`'s question 9,
  `docs/arcs/parts/crypto-primitives-K23.md:262`), and what a key at a node may
  be used for.

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none names a derivation tree. The bundle's bank census returns
  [[banks/erasure]] and [[banks/capability]] on the words "erased" and "key",
  and neither holds a derivation shard. The shards are in the crypto arc's
  designs and the translation, listed below, so no bank is built for one row's
  worth of shards.

| what exists | where | rung | reached by |
|---|---|---|---|
| the key term `(data KeyIx () (kr) (kd (p KeyIx) (d DeriveUse)))`; a derived key is `(Key (kd i d))`, a brand per opened root by a callback generic in it | `docs/arcs/parts/crypto-primitives-K36.md:74-80`, `:167-173` | minted (`E214`), design | nothing |
| run-time context, nonce and `derive`'s context bytes stay out of the index; a mismatch fails the tag | `docs/arcs/parts/crypto-primitives-K36.md:237` | settled in `E214` | nothing |
| a path in the index refuses a sibling under another label at load, and does not lower | `docs/arcs/parts/crypto-primitives-K36.md:88-89`, Q4 and Q5 | measured | nothing |
| `derive`: label, key, context, length absorbed in one block of at most 103 B for label and context | `docs/arcs/parts/crypto-primitives-K4.md:145-149`, `:251` | `E206` design, `blocked` on `records/author-calls.md:675` | nothing | ⚑ *2026-11-22, from the `E216` SPEC audit: the trailing length is stale; `E206` folds the length into the label (`docs/elements/specs/E206-keccak-sponge-SPEC.md:609`, `:625`), as `docs/arcs/parts/crypto-primitives-K23.md:170-175` has it.*
| the derivation's input is `enc(u) \|\| key \|\| context`, label first, 98 B left to the context, several fields framed by `encode_string` | `docs/arcs/parts/crypto-primitives-K23.md:170-175` | `E207` specced | nothing |
| `DeriveUse` arms `d-link`, `d-route`, `d-slice a`, each 256 bits | `docs/arcs/parts/crypto-primitives-K23.md:183-185` | specced | nothing |
| the extension rule: the hierarchy adds its arms with its row | `docs/arcs/parts/crypto-primitives-K23.md:211-213`, `:220` | specced | nothing |
| two placements for the duplex's use: the label in the session's associated data, or a key per use derived under a `DeriveUse` arm; the choice is `K19`'s | `docs/arcs/parts/crypto-primitives-K23.md:229-232`, `:260` | open | nothing |
| an epoch key derived from the link key and a 16 B epoch at each open (`K30`'s Shape R2) | `docs/arcs/parts/crypto-primitives-K30.md:197-201`, NEEDS-AUTHOR at `:275` | `K30` blocked on `records/author-calls.md:682-683` | nothing |
| the translation's key-derivation rows: secrecy label (11), the index (12), injective input with the length (13), the key first in its own block (14) | `docs/translations/keccak-sponge.md:267-270` | pinned; 14 departed from at `docs/arcs/parts/crypto-primitives-K4.md:255-262` | `K4`, `K35` |
| key derivation is the sponge keyed by its input at 24 rounds | `docs/translations/keccak-sponge.md:131`; `records/author-calls.md:639` | ruled | `K4` |
| what the translation leaves to this row: exhaustive search on the source key, and its min-entropy | `docs/translations/keccak-sponge.md:445-446` | stated | nothing |
| erased data-term index: a concrete index in a signature, a constructor over an erased variable, two opened roots together, and `derive` do not lower | `records/lenses/gaps.md:397` onward (GAP-29); `docs/arcs/parts/crypto-primitives-K36.md:179` | measured | nothing |
| every constructor exported, so any importer builds a key at any index | `records/lenses/gaps.md:383` onward (GAP-28); PRB-112, `records/lenses/problems.md:1574` | measured | every import |
| a record over a `Secret` taken at ω and cased twice passes | PRB-113, `records/lenses/problems.md:1588`; `docs/arcs/parts/crypto-primitives-K36.md:114-117` | measured | nothing |

### The pins the property rests on

Each read at its pin on 2026-10-04.

1. **One keyed sponge call is a PRF.** SPONGEFUNCS:592 "One can turn a sponge
   function into a keyed function by including in the input a secret key", and
   the bound, SPONGEFUNCS:2810 "q2−|K|+ N22−(c+1).", for a key of
   SPONGEFUNCS:2800 "independent and uniform random bits". The generic level
   holds while SPONGEFUNCS:2816 "|K|< c + 1 + a" over 2. Rows 18 and 47 at
   `docs/translations/keccak-sponge.md:183`, `:212` carry the same lines.
2. **Distinct inputs give independent outputs.** SPONGEFUNCS:569 "It suﬃces to
   partition the domain in multiple cosets.", which defines SPONGEFUNCS:571-572
   "two independent random oracles RO0(M) ,RO(0||M) and RO1(M) ,RO(1||M)"; and
   SPONGEFUNCS:2052-2053, outputs "uniformly and independently distributed if no
   inner collisions occur during the queries."
3. **The generic bound reaches Keccak-f[1600] only through the designers'
   claim.** KECCAKREF:256-261, Claim 1, the flat sponge claim, carried at
   `docs/translations/keccak-sponge.md:140`. The unkeyed margin is 18 of 24
   rounds and the keyed margin 3 of 12, `records/findings.md:1409` (FD-54), with
   the deepest keyed attack at 9 rounds, `records/findings.md:1428`.
4. **A tree of PRF-derived keys composes.** FARFREKEY:77 "The parallel method
   consists of setting Ki = F (K, i)", and the tree, FARFREKEY:470 "we suggest a
   more general way to generate keys based on a balanced tree", whose
   Theorem 3.1 (FARFREKEY:526-532) bounds the whole tree's advantage by the sum
   over levels of the node count times one node's advantage. Unbalanced trees
   and mixed generators per level are claimed with the proof skipped,
   FARFREKEY:809-816 and :817-820. FD-75 reads the same source at
   `records/findings.md:2910` onward.
5. **A secret of sufficient min-entropy may be absorbed as it is.**
   RFC9861:1020 "input must be an injective encoding of secret and
   diversification", and RFC9861:1022-1025, the input "does not need to be
   uniformly distributed" but "needs to have sufficient min-entropy". RFC9861:1016-1019 says this of TurboSHAKE and KangarooTwelve, the same sponge at capacity 512 and 12 rounds; `derive` runs the full 24.

### Probes, 2026-10-04

Five scratch programs on `E214`'s head, with a `Leaf` record beside `Key`,
`DeriveUse` widened to `d-link`, `d-epoch`, `d-stage`, run with
`bin/chirality check` and `bin/chirality run`, then deleted.

| # | form | result |
|---|---|---|
| P1 | a leaf under `(kd (kd i d-link) d-epoch)` opened by the leaf under `(kd (kd i d-epoch) d-link)` | `load: type mismatch` |
| P2 | two leaves under `(kd i d-epoch)` from one parent at contexts 1 and 2, one sealing and the other opening | loads; fails `call target not lowered: to-leaf` |
| P3 | an inner `Key` handed to `seal`, which takes a `Leaf` | `load: type mismatch` |
| P4 | a `Leaf` handed to `derive`, which takes a `Key` | `load: type mismatch` |
| P5 | a seal and open round trip at `(kd i d-stage)` | loads; fails `call target not lowered: to-leaf` |

P1 shows the path is ordered. P2 shows siblings that differ only in run-time
context share an index, as `E214`'s question 3 settles. P3 and P4 show an
inner key and a leaf as two records over one index refuse each other at load.
P2 and P5 repeat GAP-29's constructor case. The audit's P6 (2026-10-04, `Node` and `Key` named as in Shape B) derives a `Node` and a `Key` from one parent under one label in one def: it loads and fails only `call target not lowered: derive-node`, so the checker admits two children with equal bytes in two constructions, which C3 forbids and the gate's check 3 convicts.

## 3. The delta

1. **The property is unstated.** No design or record states what a held key
   reveals about the rest of the tree, under which bound, and on which
   conditions.
2. **The edges are unlisted.** `E214` gives a path its type and `E207` three
   labels; nothing says which parent each label hangs from, which edges the
   boot stages and the epoch need, or which instance fields each edge's context
   holds (`K23`'s question 9).
3. **A node's use is unconstrained.** `E214`'s `Key i` is both what `derive`
   takes and what the duplex takes, and `K23` admits one key reaching both
   constructions (`docs/arcs/parts/crypto-primitives-K23.md:203-205`). The pinned
   PRF experiment gives the attacker the keyed function and the permutation
   alone (SPONGEFUNCS:2803-2807), so a parent also keyed into the 12-round
   duplex sits outside every pin in §2, and an attack on that duplex reaching
   its key reaches the whole subtree, inside a 3-round margin.
4. **The forest.** "One seed" holds per identity. A pairing output, a ceremony
   output and an unwrapped key are roots of their own, and nothing says how
   they sit beside the device seed.

**Verdict:** a real delta. The carrier is `E214`'s and the encoding `E207`'s;
the law, the edge table and the node's use are new.

## 4. The shapes

The index is settled by `E214`: the tree's path is `KeyIx`, and §5 question 1
keeps it. The shapes differ on how a node's use is held and how an edge runs.

### Shape A: the law and the edge table over `E214` unchanged

- **Form:** the property stated with its conditions, the edge table of §5, the
  new `DeriveUse` arms, and a census that no key passed to `derive` is also
  passed to a duplex entry. `Key i` stays the one key record.
- **Costs:** the inner-against-leaf rule is a scan, so a breach is a census
  failure after the code is written. No type change to `E214`.
- **Forbids:** nothing at load beyond `E214`'s refusals.

### Shape B: an inner node and a leaf as two records over one index

- **Form:** `Node i` is a key that derives; `Key i`, `E214`'s record, is a key a
  keyed module consumes. Two derivations: `(Node i)` to `(Node (kd i d))` and
  `(Node i)` to `(Key (kd i d))`. A root opens as a `Node`. Every other piece is
  Shape A's.
- **Costs:** one derivation, one 24-round call, before any root keys the duplex,
  once per root opening and amortized by `K44`'s snapshot; a second record
  beside `Key`, which GAP-28 leaves forgeable as it does `Key`; `KC17`'s opened
  root changes type.
- **Forbids:** a node handed to a keyed module, and a leaf handed to `derive`,
  at load (P3, P4). A `Node` and a `Key` at one label under one parent still load (P6), so C3 and the gate's check 3 hold that pair where no load refusal does. With it, an attack on a leaf through the 12-round duplex
  reaches that leaf alone.

### Shape C: serial edges, each step erasing its parent

- **Form:** FARFREKEY:78's serial method, `ki = F(ki−1, 1)`, where a stage holds
  only its own key, and forward security follows, FARFREKEY:186-187 "the
  parallel generator does not" provide forward security, "the serial one does". ⚑ *2026-11-22, CP-90: FARFREKEY:78 reads two inputs per step, `Ki = F (ki−1 , 0)` the key used and `ki = F (ki−1 , 1)` the next state; this form quoted the second alone. §8 takes both.*
  In `KeyIx` a step is a fresh root opening, since a run-time count of steps has
  no static path.
- **Costs:** the row asks for sibling and parent independence, which the
  parallel form already gives; forward security is a further property no arc
  row or design asks for, and `.planning/RUNG2-MICROVM-MAP.md:263` derives each
  stage's key from the register, in parallel. ⚑ *2026-11-22, CP-90: `records/author-calls.md:684` is ruled (b), so serial edges are asked for where a profile names them, boot stages first and `K63`'s record (§8).*
- **Forbids:** a later stage recovering an earlier stage's key. ⚑ *2026-11-22, DESIGN re-audit (§9): the heading's "erasing" is §8 item 3's memory row, which this design leaves to custody. What §8 carries is the parent unnameable after the step and the derivation one-way; it zeroes nothing.*

HKDF's extract step is no shape. It turns a non-uniform secret into a uniform
key, and the sponge absorbs a secret of sufficient min-entropy as it is
(RFC9861:1022-1025), so it adds nothing here.

## 5. The call

- **Chosen:** Shape B. The row's own property, that a child reveals nothing
  about a parent, holds under the pins only for a key used in one construction
  (§3, item 3), and the duplex is the construction with the 3-round margin
  (`records/findings.md:1428`). Shape B makes that condition a load-time
  refusal at the cost of one derivation per root opening; Shape A leaves it to a
  scan. Shape C answers a question the row does not ask, and goes to the author
  as one. ⚑ *2026-11-22, CP-90: the author ruled `:684` (b). Shape B carries the serial edge as a third record, `Ratchet`, stepped by `ratchet` (§8); Shape C's fresh root per step is that operation's brand.*

### The law

For a root `r` of at least 256 bits of min-entropy, under C1's conditions, a node at path `p` holds
`k(p)`, and `k(p · (u, x)) = SHAKE256(enc(u) || k(p) || x)` read to `L(u)`
bits, with `u` a `DeriveUse` label and `x` the framed context. Then an attacker
holding any set of nodes learns nothing about a node outside the union of the
held nodes' subtrees beyond a bound of the form
`Σ (internal nodes) × (q2^−256 + N²2^−513)`, under five conditions:

1. **C1, the root.** `r` has sufficient min-entropy (RFC9861:1022-1025); its
   draw is `K18`'s. ⚑ **AMENDED 2026-10-04 against FD-98 (`records/findings.md:3680`), as `E215`'s law 4 applies it (`docs/arcs/parts/crypto-primitives-K18.md:294`).** This condition and the law (`:199`) took the root at 256 bits of min-entropy and named no conditions. A seeded 32 B draw carries 256 bits under the canonical profile's kernel conditions, which `E215`'s law 4 states and the target declares to `K13`, on BSI's measurement (KEBSIRNG:4134, :4138-4141, :4385-4396). A profile that relaxes them takes the 256 bits on trust in the CPU, the bootloader or a hardware RNG (KERANDOMC:813-814, KEHWRNGC:46), each credit meant as a bit of min-entropy (KELINMIN:31). LIM-26 (`records/lenses/limits.md:355`) holds what neither profile refuses: another process's early read of the kernel generator lowers the root to 136 bits (KEBSIRNG:3205, :3210), the root's term in the bound reads `q2^−136`, and every node lies below it. RFC9861:1022-1025 still carries the absorption: the sponge takes the root as it is, at whatever min-entropy it has.
2. **C2, one call per edge.** Each edge is one call of `E206`'s `derive` at 24
   rounds and capacity 512, so the flat sponge claim covers it
   (KECCAKREF:256-261). ⚑ *2026-11-22, CP-89: `derive` is key-free, label, key bytes and context in, `Bytes` out, in `crypto/keccak-sponge`; `derive-node` and `derive-key` in `crypto/keyix` read the parent's bytes and wrap the result (§7 item 2).* ⚑ *2026-11-23, CP-104: the parent and the result are `Bytes32`, a 32 B record only the sponge module builds, and the context stays `Bytes` (§10).*
3. **C3, distinct inputs per parent.** Under one parent no two children share
   `(u, x)`, a `Node` child and a `Key` child counted alike, so each label yields one kind (the edge table's last column but one). `E207`'s encoding is prefix-free (`docs/arcs/parts/crypto-primitives-K23.md:164-168`),
   so distinct pairs give distinct inputs, and SPONGEFUNCS:569-572 makes them
   independent functions. The label sits ahead of the key, which departs from
   SPONGEFUNCS:592's two placements; it is a fixed public prefix, so by the same
   lines `RO(enc(u) || K || x)` is `RO_u(K || x)`, the key-first form of SPONGEFUNCS:2786 and :2792, and SPONGEFUNCS:577 fixes "the ﬁrst part of the input to a namespace name" in the same way. No pin states the composition; each step is pinned, in the random-oracle model, and reaches the sponge through SPONGEFUNCS:2802-2810 and C2.
4. **C4, one construction per key.** A node that derives is never a keyed
   module's key, and a leaf never derives (Shape B). ⚑ *2026-11-22, CP-89: "derives" means yields a child `Node` or `Key`. `E244`'s commitment block, `derive(d-commit, K, enc(u) ‖ v)` under `records/author-calls.md:701`, reads a leaf's bytes through `key-bytes` and yields `Bytes`, never a key, so it is no edge (§7 item 3).* ⚑ *2026-11-23, §10 re-audit: `key-bytes` returns a `Bytes32` and the block is a `Bytes32`, which names no key (§10 item 4).*
5. **C5, keys at 256 bits.** Every `DeriveUse` arm reads 256 bits
   (`docs/arcs/parts/crypto-primitives-K23.md:183-185`), inside
   SPONGEFUNCS:2816's level at `c = 512`.

One level is pinned: holding `F_K(a)` is a query, and `F_K` "behaves as a
random function to anyone not knowing the key" (SPONGEFUNCS:2785-2788). The
tree is pinned for an attacker who sees leaves (FARFREKEY:526-532). An
attacker who holds chosen inner nodes, chosen adaptively, is the hybrid
argument FARFREKEY:540 credits to Goldreich, Goldwasser and Micali, and no pin
in the tree states that case or its loss. That statement is a research row,
`K35-R1` below, and the law's bound for held inner nodes is cited to it once
pinned.

### The edges

A forest: one tree per opened root, each its own brand under `E214`.

| edge | parent | child | label | context | child is | source |
|---|---|---|---|---|---|---|
| stage | the device root, register-held | stage key | `d-stage s`, new; `s` a field from the boot chain's stage set | none | `Key` | `.planning/RUNG2-MICROVM-MAP.md:263` | ⚑ *2026-11-22, CP-90: this row is the stage edge for a profile that names no serial boot edge. Where one does, the chain starts at the register root by `derive-ratchet` under `d-stage s` for the first stage, and each later stage's key is the successor of the one before by `ratchet`, its context the entered stage's measurement (§8 item 4).*
| link | a pairing output, a root | link key | `d-link` | none | `Node` under `K30`'s R2, `Key` otherwise | `docs/arcs/parts/crypto-primitives-K23.md:183` |
| route | a ceremony output, a root | route key | `d-route` | none | `Key` until a row hangs children from it | `:184` |
| slice | the envelope's key, `R12` | slice key | `d-slice a` | none | `Key` | `:185` |
| epoch | the link key | epoch key | `d-epoch`, new | the 16 B epoch | `Key` | `docs/arcs/parts/crypto-primitives-K30.md:197-201`; only if R2 is ruled | ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.* ⚑ *2026-11-23, CP-108: the nonce cell's epoch edge is `d-epoch-mode m`, tag 72 (`0x48`), `m : NonceMode` an `F` byte: parent the link key, child the epoch key at `nm-duplex` and `nm-chacha` (`Key`) or the parent node at `nm-parent` (`Node`), context the 16 B epoch alone (`docs/arcs/parts/crypto-primitives-K30.md:785-796`, `docs/elements/specs/E207-domain-separator-SPEC.md:1006`). `d-epoch` stays an edge for the compartment epoch key alone, parent the unwrapped compartment root, context the 16 B epoch (`docs/arcs/parts/crypto-primitives-K64.md:186`). A child edge beside it: parent the parent form's `Node`, child the child key, label `d-child m`, tag 73 (`0x49`), context the parent token's 8 B, child `Key` (`docs/elements/specs/E207-domain-separator-SPEC.md:1007`).*
| duplex use | any `Node` whose leaf keys `K19`'s duplex | the duplex key | one arm per use, `K19`'s | none | `Key` | `docs/arcs/parts/crypto-primitives-K23.md:230-231` | ⚑ *2026-11-22, CP-89: `K19` took P3, the label inside the duplex as each output's `DuplexUse` index (`docs/arcs/parts/crypto-primitives-K19.md:250`), so no `DeriveUse` arm per use exists and this row adds no edge; the duplex key is a `Key` under `d-link`, `d-route` or `d-epoch`.* ⚑ *2026-11-23, CP-108: and under `d-epoch-mode m` and `d-child m` at `nm-duplex` (`docs/elements/specs/E207-domain-separator-SPEC.md:1006-1007`).*

**Which instance field rides where.** A field whose values form a closed set
known at build rides in the label as an `F` byte, so `E214` indexes it and a
sibling across it is refused at load: the stage. A field drawn or counted at run
time rides in the context, refused by the tag: the epoch. This is `E214`'s
question 3 and `E207`'s `F` rule (`docs/arcs/parts/crypto-primitives-K23.md:162`)
read together. An edge with one child per parent carries no field. The largest
context here is the epoch's 16 B, inside the 98 B `K23` states
(`docs/arcs/parts/crypto-primitives-K23.md:173-174`); that figure follows from
the 136 B rate at capacity 512 (`records/author-calls.md:670`) and stands under
either answer to `:675`.

**Outside the tree.** A wrapped key (`x-wrap`) is a fresh draw carried sealed;
it opens as a root of its own at unwrap. A combined key (`K11`) is a root
whose input is several secrets. Neither is an edge.

**Requirement 6.** Each label names a role and each field a stage, an audience
or an epoch. No edge's context holds a peer's or a holder's identity.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the tree `E214`'s index or something it adds | RESOLVED | the index: a node's path is its `KeyIx` term, P1 shows it ordered, and run-time context is unindexed (`docs/arcs/parts/crypto-primitives-K36.md:237`, P2). Shape B adds a record over the same index and no index |
| 2 | Where the independence claim rests | RESOLVED for one level and for leaves seen; owed for held inner nodes | §5's law, on SPONGEFUNCS:2783-2816, :569-572, :2052-2053, KECCAKREF:256-261, FARFREKEY:526-532; held inner nodes wait on `K35-R1` |
| 3 | A key both deriving and keying the duplex | RESOLVED | Shape B, from the row (`docs/arcs/crypto-primitives-arc.md:236`), the experiment's hypothesis at SPONGEFUNCS:2790-2799 and :2803-2807, and the keyed margin at `records/findings.md:1428`. A condition on `K19`: the label-in-associated-data placement (`docs/arcs/parts/crypto-primitives-K23.md:229-230`) is open only for a key that is a leaf | ⚑ *2026-11-22, CP-89: `K19` Q6 resolved P3 (`K19.md:250`), the label in the duplex, so the duplex key is a leaf and the condition holds.*
| 4 | The fields a derivation's context holds (`K23`'s question 9) | RESOLVED | the rule and the table above; at most 16 B per edge named today |
| 5 | The new labels | RESOLVED in rule, written by `E207` | `d-stage s` and `d-epoch`, by `K23`'s extension rule (`docs/arcs/parts/crypto-primitives-K23.md:211-213`, `:220`). Each stays at 5 B or less: one `T` byte in `0x40` to `0x7F`, three bytes of `left_encode(256)`, and for `d-stage s` one `F` byte, so the stage set holds at most 256 values; the code stays prefix-free (`docs/arcs/parts/crypto-primitives-K23.md:164-166`) and the context keeps its 98 B (`:173-174`). `d-epoch` lands only if `K30`'s R2 (`records/author-calls.md:682`, open) is ruled | ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.*
| 6 | The stage field's closed set | owed, unrostered | the boot chain's stages; no row of this arc holds them | ⚑ *2026-11-22, CP-90: rostered as `key-custody/KC99` (`docs/arcs/key-custody-arc.md:697`), `open`.*
| 7 | The epoch edge | DEFERRED(`K30`) | `K30`'s question 2, NEEDS-AUTHOR at `docs/arcs/parts/crypto-primitives-K30.md:275`. This row places the edge under either answer and leans on neither | ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.*
| 8 | The root's min-entropy and draw | the draw DEFERRED(`E215`, `docs/arcs/crypto-primitives-arc.md:219`); the floor stated here | the law's 256 bits is this row's statement. `E215`'s design (`docs/arcs/parts/crypto-primitives-K18.md`) states no min-entropy and no root length, measured by grep on 2026-10-04, so a draw meeting the floor is owed by a revisit of `E215`. ⚑ **AMENDED 2026-10-04 against FD-98.** That revisit is CP-27 and CP-30: `E215`'s law 4 (`docs/arcs/parts/crypto-primitives-K18.md:294`) fixes the root at 32 B and states the kernel conditions under which it meets the floor, and the target declares them to `K13`. C1 cites them, and LIM-26 bounds the root at 136 bits under another process's early read |
| 9 | Where a root opens, and as which record | DEFERRED(`key-custody/KC17`) | `E214`'s question 8 already puts it there (`docs/arcs/parts/crypto-primitives-K36.md:242`); this row adds that it opens as a `Node` |
| 10 | Serial edges, for forward security | question for the author, open at `records/author-calls.md:684` | Shape C. Forward security is a property no row asks for, and the tree derives stage keys in parallel (`.planning/RUNG2-MICROVM-MAP.md:263`). Adding it later is a fresh root per step and changes neither the law nor `KeyIx`, so this row ships complete without it | ⚑ *2026-11-22, CP-89: `:684` is `ruled`, 2026-10-14, option (b): serial edges where a profile names them, boot stages first, offered as a named operation a program calls. This design does not yet carry that operation; §7 item 5.* ⚑ *2026-11-22, CP-90: RESOLVED by §8: `Ratchet`, `derive-ratchet`, `ratchet` and `ratchet-end` in `keyix`, and the arm `d-ratchet p`; the law and `KeyIx` unchanged.*
| 11 | Requirement 7's per-layer cost | finding, for a revisit | `docs/arcs/crypto-primitives-arc.md:161` prices deriving the key below "at the keyed round count", against 24 rounds for key derivation at `records/author-calls.md:639` and `docs/translations/keccak-sponge.md:131`. A derivation at 12 rounds breaks C2 |

No NEEDS-AUTHOR question opens on this row's shape. Question 10 is an
extension, put to the author as a question. ⚑ *2026-11-22, CP-90: ruled (b), worked in §8.*

## 6. The mint packet

- **Elements:** one. The law, the edges and the node's use constrain each
  other: C4 is what Shape B's two records enforce, and the edges are where C3
  holds, so a split leaves the law with no carrier.
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`).
- **Catalog row:**
  `| E<NN> | **The derivation hierarchy: a key held by an attacker reveals nothing about a key outside its subtree.** Each edge is one SHAKE256 call at capacity 512 over label, parent key and framed context; under one parent no two children share a label and context; a node that derives is a Node and never keys a keyed module, and a leaf is E214's Key and never derives, both indexed by E214's KeyIx path. A closed-set instance field rides in the label and a run-time one in the context. The bound is the keyed sponge's PRF bound summed over the tree's nodes, under the flat sponge claim; the case of held inner nodes is cited once pinned. | law | OURS | Not built | keyed sponge as PRF, SPONGEFUNCS §3.1.2 and §6.6.3; tree-based re-keying, Abdalla and Bellare, FARFREKEY Theorem 3.1 | SH |` ⚑ *2026-11-22, CP-90: replaced by §8 item 7; the minted row at `docs/elements/catalog.md:665` predates the serial edge.*
- **Ledger row:**
  `| E<NN> | keytree | design | the derivation hierarchy: Node beside E214's Key over one KeyIx path, derive-node and derive-key, the edge table, the d-stage and d-epoch arms, the context-field rule, and the five conditions with their gate | E206, E207, E214 | SH |` ⚑ *2026-11-22, CP-90: replaced by §8 item 7 (`docs/elements/ledger.md:487`).*
- **The gate**, one phase, each check with the mutant it convicts: ⚑ *2026-11-22, CP-90: checks 7 to 12, the serial edge's, in §8 item 6.* ⚑ *2026-11-23, CP-104: check 13, the width, in §10 item 6.*
  1. **reproduce:** a key derived twice from one parent under one label and
     context is byte-identical (requirement 4). Mutant: a counter or a draw
     inside `derive`.
  2. **known answer:** `derive`'s bytes equal SHAKE256 of `enc(u) || k || x`
     read to `L(u)`, against a published SHAKE256 vector. Mutant: `derive` at
     12 rounds, which question 11 would produce.
  3. **siblings:** over every arm and a sample of contexts, no two children of
     one parent are equal, `Node` and `Key` children together, so a label yields one kind. Mutants: the context dropped from the input; `derive-key` accepting a label the edge table gives a `Node` (P6). The SPEC picks the carrier of the one-kind rule.
  4. **order:** the path `(kd (kd i a) b)` against `(kd (kd i b) a)` is refused at
     load (P1), and their bytes differ. Mutant: a commutative combination of the
     two labels.
  5. **framing:** two contexts splitting the same bytes into different fields
     give different keys. Mutant: fields joined without `encode_string`.
  6. **use:** a `Node` at a keyed module's entry, and a `Key` at `derive`, are
     refused at load (P3, P4). Mutant: `seal` widened to take a `Node`.
- **Waits on:** `E206`'s `derive`, and `records/author-calls.md:675` behind it;
  GAP-29 for every derivation to lower (P2, P5); GAP-28 and PRB-112 for a
  `Node` to be unforgeable; PRB-113 where a node holds a `Secret`; `E207`'s two
  arms; `key-custody/KC17` for the root as a `Node`; `E215` for C1's draw; `K35-R1` for
  the held-inner-node bound; `E208` for the gate's floor. ⚑ *2026-11-22, CP-89: PRB-113 FIXED by `E242`; GAP-29's sites lower on the released binary (probe t3, exit 247) and the wait moves to `E243`'s gate (phase 46) landing; `E206` step 5's `derive` is key-free over `Bytes` (§7 item 2).* ⚑ *2026-11-22, CP-90: the serial edge adds `E242` (built), `K35-R2`, and leaves the bytes' erasure to `key-custody/KC18`, `custody-executes/CU4` and `KC17`'s carrier (§8 items 3, 6).* ⚑ *2026-11-22, DESIGN re-audit (§9): `E206`'s SPEC still types step 5's `derive` over a key from custody returning `K36`'s key type, and imports `crypto/keyix` at step 5 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:187-189`, `:342`, `:360`). Key-free over `Bytes` is that SPEC's owed revisit (CP-89), not its text. The serial edge also waits on `N54` and `E331` for `Ratchet`'s `rk` and `RTok`'s `rt` kept, since today an importer cases `rk`, keeps `rb`, builds a fresh `rt` and steps one parent twice (probe x1, exit 42); on `E207`'s revisit for `d-ratchet p` (§8 item 5); and, for a `Ratchet` that outlives its process or ceremony, on a `Ratchet` opener from custody's bytes (`KC17`, question 9; §8 item 4's marks).*
- **Size:** S to M. About 40 lines in `lib/crypto/` beside `E214`'s module (the
  `Node` record and two derivations), by P1's head at about 12 lines; ⚑ *2026-11-22, CP-90: §8 adds about 25 lines for `Ratchet` and its three defs, one arm in `E207`, and six fixtures of about 20 lines;* ⚑ *2026-11-22, CP-89: in `E214`'s own file, `lib/crypto/keyix.chiral` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:96`, `:178-179`).* two arms
  in `E207`'s sum and encoder; a gate of about 120 lines with six fixtures of
  about 20 lines, sized by `E214`'s gate
  (`docs/arcs/parts/crypto-primitives-K36.md:289-294`). A native judge on
  `E208`'s floor (`records/author-calls.md:546`).
- **Rows this run would add, and did not:**
  - [[records/findings]], a research row, `K35-R1`: the bound on a PRF tree
    when the attacker holds inner nodes chosen adaptively, its loss in the
    tree's depth and node count, with Goldreich, Goldwasser and Micali
    (FARFREKEY:1195) and the cascade analysis FARFREKEY:540 cites as the first
    sources, both unpinned;
  - [[records/author-calls]]: question 10, whether any edge, the boot stages
    first, is serial for forward security, since registered at `records/author-calls.md:684`; ⚑ *ruled (b) 2026-10-14; §8*
  - a `revisit` of requirement 7 at `docs/arcs/crypto-primitives-arc.md:161`
    against `records/author-calls.md:639` (question 11);
  - a `revisit` of `E207`'s SPEC for `d-stage s` and `d-epoch`;
  - a `revisit` of `E214` for consistency: its `derive` from `(Key i)`
    (`docs/arcs/parts/crypto-primitives-K36.md:77-78`) reads from `(Node i)`,
    and its gate check 3's mutant reads the same way; its `seal` and `open`
    are unchanged; ⚑ *2026-11-22, CP-89: done; the `E214` SPEC's `with-root` hands a `(Node i)` and its M3 reads `derive-key` from `(Node i)` (`E214` SPEC `:184`, `:229`).*
  - a condition on `key-custody/KC17`: the opened root is a `Node`;
  - a condition on `K19`: a parent never keys the duplex (question 3);
  - an owner for the boot chain's stage set (question 6). ⚑ *2026-11-22, CP-89: still unrostered; one row is owed, in `key-custody` beside `KC88` (§7 item 3).* ⚑ *CP-90: opened as `key-custody/KC99`.*
- **Related:** [[arcs/crypto-primitives-arc]] rows `K4` (`E206`), `K18`, `K19`,
  `K23` (`E207`), `K30`, `K36` (`E214`), `K44`; [[translations/keccak-sponge]].

Every `E#` named here is minted. `K35-R1` is a research row owed.

## 7. Revisit, 2026-11-22: against the SPECs this element sits between (CP-89)

The trigger is the audited SPECs on either side of `E216`, carried by CP-82,
CP-87 and CP-88 (`records/crypto-primitives.md:751`, `:796`, `:805`):
`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md` §2 `:96`,
step 1 `:146-179`, step 2 `:181-192`, census `:256-332`;
`docs/elements/specs/E206-keccak-sponge-SPEC.md` §6 `:248-480` and §7
`:482-573`; `docs/elements/specs/E207-domain-separator-SPEC.md` `:56`,
`:96-108`, `:279-280`, `:339`; `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`;
`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:81`,
`:192`, `:328`. Shape B stands. Probes ran on the released
`bin/chirality-bin` through a resolve-and-compile script in the session
scratchpad's `K35-revisit/`.

1. **One file with the index.** `:312` said `Node` sits "beside" `E214`'s
   module; it sits in it, `lib/crypto/keyix.chiral`. `with-root` builds `kr`
   and the root `Node` (`E214` SPEC `:96`, `:184`), `N54` lets only the
   defining module build a kept type, a `Node` module importing `keyix`
   closes a cycle, and `K36` asks `N54` for no form that lets a kept
   constructor reach another module (CP-82). `Node` is
   `(data Node ((i KeyIx)) (node (nb Bytes)))`, `node` kept, its field ⚑ *2026-11-22, from the `E216` SPEC audit: no type here holds a node at 32 B; derived nodes are 32 B only because `derive` reads 32 B, and `with-root` takes root `Bytes` of any length. The 32 B hold is owed, shared with `E206` step 5's wait.* ⚑ *2026-11-23, CP-104: the hold is a type. `nb`, `Key`'s `kb` and `Ratchet`'s `rb` are `Bytes32`, and `with-root` takes `Bytes32`, so a 33 B root is refused where its bytes are parsed, before any `Node` exists (§10 items 1 and 3).* ⚑ *§10 re-audit: read §10 items 3 and 4; item 1 is the census of carriers.*
   `Key`'s field type, which `KC17` replaces for both.

2. **The import direction.** `crypto/keccak-sponge` holds the SHAKE256 call as
   a key-free `derive`: a `DeriveUse`, the parent's bytes and the context in,
   `derive-bits u / 8` bytes out, 32 B for every arm. ⚑ *2026-11-23, CP-104: this left the parent at any length, and `K23`'s encoding is injective only at a fixed 32 B parent (`docs/arcs/parts/crypto-primitives-K23.md:411-424`). Read `(-> (w u DeriveUse) Bytes32 Bytes Bytes32)`: a `Bytes32` parent, a `Bytes` context, a `Bytes32` result, with no length check inside `derive` (§10 items 2 and 4).* ⚑ *§10 re-audit: read §10 items 3 and 5.* `crypto/keyix` imports
   `crypto/keccak-sponge`; the sponge imports no `keyix`. `derive-node` and
   `derive-key` each case the parent in `keyix`, make one call, and build the
   child at `(kd i d)` in `keyix`. The rules in force decide it:
   - **The child's constructor.** `N54` keeps `node` and `key` in `keyix`, so
     only `keyix` builds a child. A keyed signature in the sponge or in a third
     module returning a `Node` or `Key` builds nothing without the friend form
     `K36` refuses, so `derive-node` and `derive-key` are `keyix`'s under
     every answer.
   - **The parent's bytes.** `key-bytes` is the key's one reader, and `E214`
     step 5 counts exactly one def in `keyix` from a key alone to `Bytes`, ⚑ *2026-11-23, §10 re-audit: to `Bytes32` once `key-bytes` returns it; the census line is restated by `E214`'s revisit (§11, the lines owed),*
     where a key is `Key` or `Node` (`E214` SPEC `:264`, `:272-273`). An
     opaque byte view of a `Node` for the sponge is a second reader: the
     census names it, and a module exports every def by kind
     (`lib/module/loader.chiral:198-206`) with no list on `keyix`, so it hands
     every node's bytes to every `keyix` importer, product code among them,
     and with them every descendant. A third module is no better: it can
     neither read a node nor build a child.
   - **The census lines.** The sponge's extent names no key (⚑ *2026-11-23, §10 re-audit: `derive`'s domain is `DeriveUse`, `Bytes32`, `Bytes`, and `Bytes32` has no `KeyIx` parameter, so the reading holds (§10 item 3)*; `Bytes` is
     neither a key nor an indexed type, `E214` SPEC `:263-267`), declares no
     indexed output and owes no exit pair, so `keccak-sponge-guar` stays `nil`
     through step 5, and `E206` step 5's restated line and C6 move fall away.
     `keyix`'s line stays `g-brand g-path`; `derive-node` and `derive-key`
     return indexed heads, which step 5's result rule admits.
   - **`N91`.** `keyix` imports the labelled module, never the core, so the
     core's list stays `crypto/keccak-sponge` and `E206`'s fixture, and
     `enc-derive` is absorbed on every edge.

   A node's bytes stay in `keyix` and leave it only as an argument of the
   sponge's call; no module importable by product code yields them. A leaf's
   bytes leave through `key-bytes`, `E214`'s counted third exit, and passed to
   the sponge's `derive` they yield `Bytes`, never a key (⚑ *2026-11-23, §10 re-audit: they yield a `Bytes32`, which names no key*). Product code can
   call that `derive` over bytes it already holds and gains no key. ⚑ *2026-11-22, DESIGN re-audit (§9), the hand-off under `E214`'s census: `keyix` passing a node's bytes to the sponge's `derive` is neither a reader nor an exit as the census is written. A reader is a def from a key alone to `Bytes` (`E214` SPEC `:272-273`) and `derive` takes `Bytes`; the census reads signatures as written and never bodies (`:315-317`), so it neither flags `keyix`'s call nor sees it, and `derive-node`'s result is an indexed head. Product code cannot make the same call because it holds no node's bytes: `Node` has no reader, and a def of its own from `(Node i)` to `Bytes` is named (C7), with `node` kept once `N54` lands. No census line keeps the sponge from retaining the bytes. What does: `crypto/keccak-sponge` is `(cat A)` (`E206` SPEC `:340`) and E161's fence refuses a crossing it binds (`lib/module/loader.chiral:258-301`); its imports are fixed by its SPEC (`:341-342`); a def there returns a value and holds no state. A body that stores them is outside the census as an opener's body is (`:315-317`), and `E336`'s V3 (a labelled value handed to code that stores it, `docs/banks/attack-position.md` Shard 9) reaches that only once `KC17`'s carrier is labelled. Only `keyix`'s body chooses where a node's bytes go, so another module with `derive`'s signature receives them only if `keyix` calls it.* The
   loader does not decide the direction: probe cy2, two modules each importing
   the other, each naming the other's def or type, loads and exits 5, since
   the resolver dedups a key seen again (`bin/chirality-resolve.sh:31-32`);
   the same cycle under `E331` is unprobed. `N54` and the census decide it.

3. **The labels.** Every edge label is in `E207` with the bytes this design
   assumes (`E207` SPEC `:56`, `:279-280`): `d-link` `64 2 1 0`, `d-route`
   `65 2 1 0`, `d-slice a` `66 2 1 0 a`, `d-epoch` `68 2 1 0`, and `d-stage s`
   held at `67 2 1 0 s`. Question 5's rule holds: a `T` byte in `0x40` to
   `0x7F` (G4), at most 5 B (G5), 98 B left to the context. Every arm reads
   256 bits, 32 B, `E212`'s (`E212` SPEC `:128`). `d-commit` at `0x45`
   (`:339`) is no edge: `E244`'s commitment block is a leaf's bytes in and
   `Bytes` out (C4's mark; ⚑ *2026-11-23, §10 re-audit: a leaf's `Bytes32` in and a `Bytes32` out*). The duplex-use row adds no arm, since `K19` took
   P3 (its mark). **The stage set:** one row is owed, in `key-custody`
   beside `KC88`, since the stages are the measured chain's (`KC88` derives
   down them, `KC93` reads DICE's layered derivation) and the stage edge's
   parent, the register root, is rung 2 (`records/author-calls.md:600`): a
   closed sum of boot stages declared at build, at most 256 values, the `F`
   byte of `d-stage s`. `E207` lands the arm by revisit once the row exists.

4. **Cleared waits.** PRB-113 is FIXED by `E242`. GAP-29: probe t3 holds
   `KeyIx`, `Node` beside `Key`, `derive-node` and `derive-key` typed
   `(-> (0 i KeyIx) (=> (w d DU) (Node i) I64 (Node (kd i d))))`, and a
   result-generic `with-root` handing a `Node`; it lowers and exits 247, two
   edges' arithmetic. Its twins n1 (a `Node` read by `key-bytes`), n2 (a
   `Key` handed to `derive-node`) and n3 (the two-label path read in the
   other order) fail `load: type mismatch`. P2's, P5's and P6's "call target
   not lowered" is gone, and the wait is `E243`'s gate, phase 46, landing.
   The label binder is at ω: the body reads `d` for its bytes, and an erased
   `(0 d …)` binder (`E214`'s audit probe b1) cannot reach `enc-derive`. A
   record field at a concrete data-term index is not needed: `Node`'s one
   field is `Bytes`. ⚑ *2026-11-23, §10 re-audit: the field is `Bytes32`, an unindexed record, so a field at a concrete data-term index is still not needed (§10 item 4).*

5. **Consumers.** `E215` step 6's surface (`DeriveUse`, 32 B, `Node`, `:328`)
   agrees with item 2, a key reached through `derive-key` and `derive`'s
   result read as `Bytes` inside `keyix` (⚑ *2026-11-23, §10 re-audit: `derive`'s result is a `Bytes32` stored with no conversion, §10 item 4*). **A ratchet** is Shape C's serial
   edge. This design does not carry it: question 10 read open, and
   `records/author-calls.md:684` is ruled (b), serial edges where a profile
   names them, boot stages first, as a named operation a program calls. It is
   this design's to add, and no other row's. It adds without moving the law
   or `KeyIx`: a run-time step count has no static path (`:175-176`), so a
   step hands the successor to a callback generic in a fresh brand,
   `with-root`'s form, names `kr`, and sits in `keyix` by item 1. ⚑ *2026-11-22, DESIGN re-audit (§9): a second site naming `kr` makes `E214` SPEC `:186`, "This is the one site that names `kr`", false once `E216` lands. The SPEC either passes the successor's callback a brand other than `kr` (it is generic, so any `KeyIx` term serves), or an `E214` revisit restates `:186`.* Its label,
   the old node's shredding, the profile that names an edge serial, the stage
   edge's shape at `:238` and `K63`'s record are the revisit of this design
   against `:684`. `:829` is not answered here; the operation exists under
   either answer. ⚑ *2026-11-22, CP-90: carried in §8.* **The root.** A root here is the top of one tree, opened
   by `with-root` from custody's bytes, one per identity, pairing output,
   ceremony output or unwrapped key (§3 item 4). The design claims no root
   above them and no master secret. Under `records/author-calls.md:599` and
   `docs/decisions/decision-ceremony.md:14-15`, a key that would encrypt
   everything exists whole only inside a ceremony, for one derivation, so
   such a whole enters `with-root` only there and the callback ends before
   the ceremony does. Where a root opens is `KC17`'s (question 9); what seeds
   `KC88`'s chain is `KC88`'s, as its row states. The collision at
   `docs/goals/README.md:196-199` is the password-manager goal's to state:
   the step from the person's secret is `K34`'s, its output a root of its own
   tree, per person per lock, and this design requires no single root.

6. **Extents.** This design's gate reads no extent: checks 1 to 6 are fixture
   runs and load refusals. `Node`'s census reach is `E214` step 6's C7 and
   M7, over `lib/evidence/blob-owner.chiral`, and carries PRB-235's wait
   (`records/lenses/problems.md:3104`; `docs/decisions/decision-extent-boundary-paired.md`,
   draft). If the SPEC picks a census over `keyix`'s defs as check 3's
   carrier, that check waits on PRB-235 too.

**Prior art.** In-tree, `K19`'s and `E244`'s core beneath keyed entries. A
derivation key whose bytes no caller reads and whose expansion yields a typed
key is how ring's `hkdf::Prk` and libsodium's `crypto_kdf_derive_from_key`
present it, both from memory, unpinned, no query run; owed to the SPEC's
research.

## 8. Revisit, 2026-11-22: against `records/author-calls.md:684` (CP-90)

The trigger is `records/author-calls.md:684`, `ruled` 2026-10-14, option (b),
the author's words *"Yes needs to be easy access to use in coding in chirality
too like much of this"*: serial edges where a profile names them, boot stages
first, and `K63`'s audit record stepping per entry, offered as a named
operation a program calls. Shape B stands. The serial edge enters it as a third
record over the same index. Probes ran on the released `bin/chirality-bin`
through the resolve-and-compile script in the session scratchpad's
`K35-serial/`, `I64` standing for `Bytes` as in §7's t3.

1. **The record and the operation.** All four sit in `lib/crypto/keyix.chiral`
   by §7 item 1, constructors kept in `N54`'s form:

   ```
   (data Ratchet ((i KeyIx)) (rk (rb Bytes) (1 rl RTok)))     ; RTok = (data RTok () (rt)), kept; ⚑ 2026-11-23, §10 re-audit: rb is Bytes32 (§10 item 4)
   (def derive-ratchet (-> (0 i KeyIx) (-> (w d DeriveUse) (=> (Node i) Bytes (Ratchet (kd i d))))))
   (def ratchet (-> (0 S (type 0)) (0 R (type 0)) (0 i KeyIx)
     (=> (1 r (Ratchet i)) Bytes
         (-> (0 j KeyIx) (=> (Node j) S))                 ; work: this step, under its own brand
         (-> (0 k KeyIx) (=> (1 n (Ratchet k)) S R))      ; go: the successor, under a fresh brand
         R)))
   (def ratchet-end (-> (0 i KeyIx) (=> (1 r (Ratchet i)) Unit)))
   ```

   - **One step is FARFREKEY:78's two inputs.** `ratchet` reads the parent's
     bytes `k` once per child: the step's node `SHAKE256(enc(d-ratchet 0) ‖ k)` ⚑ *2026-11-22: `E207` spells the positions `rs-node` (0, the step's key) and `rs-next` (1, the successor); read `d-ratchet 0` and `d-ratchet 1` so throughout this section.*
     and the successor `SHAKE256(enc(d-ratchet 1) ‖ k ‖ x)`, each 32 B through
     the sponge's key-free `derive` (§7 item 2). The step's node goes to `work`,
     the successor to `go` with `work`'s result. A `Ratchet` derives and never
     keys a module, and its leaves come only through the step's `Node`, so C4
     holds with no new clause. The step's `Node` derives the step's leaves by
     `derive-key`, as any `Node` does.
   - **Linear by `E242`.** `Ratchet` is linear because its `RTok` field is at
     quantity 1 (`checker-core/CK31`, `docs/elements/ledger.md:495`). The bytes
     stay at ω, since a quantity-1 `I64` reaches no ω consumer: probe s3, a
     quantity-1 field read by `+`, `load: linear binder usage mismatch`, so a
     linear byte field could not feed the sponge's `derive` at all. Probe u1,
     the token form, loads and exits 0, and only `keyix` builds or cases `rt`. ⚑ *2026-11-22, DESIGN re-audit (§9): once `N54` lands. Today every constructor leaves its module (GAP-28): probe x1, from a second module, cases `rk`, keeps `rb`, builds `(rk rb rt)` twice and steps one parent twice, and loads and exits 42. `RTok` makes the record linear, and only kept constructors make `rb` unreadable.*
     `KC17` replaces `rb`'s type for `Key`, `Node` and `Ratchet` together (§7
     item 1). ⚑ *2026-11-23, CP-104: `rb` is `Bytes32` in the record at `:486` (§10 item 3), and `KC17`'s carrier, when it replaces the three fields, states the 32 B in its own type.* ⚑ *§10 re-audit: read §10 item 4, and the carrier holds a `Bytes32` built by its opener's one `bytes32-of` call; a carrier stating 32 B in a type of its own would need a second parse at every derivation, since only the sponge module builds `b32`.* Once that carrier is itself at quantity 1, `rb` carries the
     linearity and `RTok` goes, and `ratchet` then reads the parent through
     the carrier's own reader, which is `KC17`'s to state, as it is for
     `Node`'s many children.
   - **A chain starts and ends in `keyix`.** `derive-ratchet` is an edge from
     a `Node`, so a chain hangs from a tree under a caller's label: boot's at
     the register root, `K63`'s from the ceremony's root (item 4). `ratchet-end`
     is the only way a chain stops, and dropping one fails to load (item 6,
     check 11).
   - **Probe v1** builds the whole surface, a three-step loop whose `go` is a
     def generic in its brand, each step's `work` deriving two leaves, the
     chain ended by `ratchet-end`: it loads, lowers and exits 7.

2. **The one call a program writes.** `(ratchet r x work go)`. It consumes the
   parent `r` and needs no profile edit, no second call and no erase call. ⚑ *2026-11-22, DESIGN re-audit (§9): that is one call per step. A chain's whole life is `derive-ratchet` once, one `ratchet` per step inside a recursive `go` (v1's three-line loop), and `ratchet-end` once, and the token never reaches the program. The chain cannot leave `go`, so whatever holds it runs as a loop inside `go`, measured at a million steps (probe d1000000 exits 42).*
   Touching `r` after it is refused at load, by one of three messages,
   depending on how the program reaches for it:
   - a second use at a quantity-1 binder: `load: linear binder usage mismatch`
     (probe u2);
   - the parent captured into the successor's callback: `load: a closure
     captures a linear value into an arrow at quantity omega -- an arrow that
     holds one is written ->1 or =>1` (probe m1);
   - the parent taken at an ω binder so that it may be used twice:
     `load: function parameter of a linear type at quantity omega -- a linear
     parameter must be declared (1 x T)` (probe m1c).

   A step's keys cannot be named in the next step (⚑ *re-audit, §9: this read "reach"; a closure carries them, the mark at the end of this item*). `work`'s result type `S` is fixed
   at the call site, outside `work`'s brand, so it cannot name `j` (`E214`
   SPEC Q7). Probe m2: `work` returning its own `Key (kd j d-seal)` fails
   `load: type mismatch`. `go` is a sibling argument and sees nothing `work`
   bound. A step's bytes leave its scope only through `key-bytes`, `E214`'s
   counted third exit, as `Bytes` that name no key (⚑ *2026-11-23, §10 re-audit: as a `Bytes32`, which names no key either*). The census names that
   exit, and no type stops a program from carrying those bytes forward. ⚑ *2026-11-22, DESIGN re-audit (§9): nor the `Node` itself. `work` returning, as `S`, a closure over its `Node` that derives and reads a leaf, a type naming no brand, passes the checker, and `go` holds it past the step. Probes x2 (the closure as `S`) and x3 (inside a record) both load and fail only at lowering, `lambda stays upper`. The brand refuses naming and not capture, so carrying a step's keys forward is a program's choice, as with `key-bytes`, and today's lowering refuses that form by limit, not by rule. `go`'s successor cannot leave `go`, since `R` names no brand.*

3. **What "erases" means at each rung.**

   | rung | what holds | carried by |
   |---|---|---|
   | the program | the parent cannot be named after the step; a step's `Node` and leaves cannot be named in the successor's scope; a chain cannot be dropped unended | `E242`, the brand (item 2), probes m1, m1c, m2, m3; ⚑ *re-audit, §9: and `N54` with `E331` against code that cases `rk` or builds `rt`, which nothing holds today (x1); "cannot be named" leaves a closure over a step's `Node` open (x2, x3)* |
   | the derivation | the successor is a PRF output of the parent, so past keys are infeasible to derive from the current state: FARFREKEY:184-188, *"the past subkeys will remain computationally infeasible for the adversary to derive even given the current subkey and state"*, for the serial generator, the proof in FARFREKEY:1182's Bellare and Yee | §2 pins 1 and 2, C2; the proof unpinned, `K35-R2` |
   | the memory | **nothing is claimed.** Under today's carrier `rb` is ω `Bytes` (⚑ *2026-11-23, §10 re-audit: ω `Bytes32`, the same claim*) in the heap, and the parent's bytes stay there after the step until something overwrites them. A captor who reads memory reads them | `key-custody/KC18`, the shred through `secret-wipe`, and `custody-executes/CU4`, its body, both `open`; `KC17`'s linear carrier |

   The design claims the first two rows and states the third as custody's.
   Its condition on `KC18` is that `ratchet` and `ratchet-end` are works that
   make a key whole, so each zeroes the parent's cells whatever the outcome.
   Once `KC17`'s carrier is linear, the wipe is the only way the parent's
   carrier can end inside `ratchet`. Until `KC18` and `CU4` land, a serial
   edge gives forward security against code that would reuse the key, and
   none against a captor who reads memory. ⚑ *2026-11-22, DESIGN re-audit (§9): read the sentence before as "a serial edge gives the program rung's refusal, once `N54` lands, and the derivation's one-wayness". Forward security in FARFREKEY:184-186's sense holds only once the old state is gone, which is the memory row.* Beyond the shred, three limits
   stand under every answer: a snapshot taken before a step holds the parent
   (`K44`'s snapshot is key material); a restored image replays the chain
   (the restore case at `docs/arcs/parts/crypto-primitives-K18.md:432`); and
   flash erasure (`K63`'s stated limit). ⚑ *2026-11-22, DESIGN re-audit (§9): a fourth. A chain is one-way only below its start: whoever reopens the `Node` a chain hangs from re-derives every step (requirement 4, which `K63`'s verifier relies on). For boot that is the register root, which a later stage must be unable to reopen (`KC88`'s seam). For `K63` it is the ceremony's root, whole only inside a ceremony (`records/author-calls.md:599`).*

4. **Profiles and consumers.**
   - **How a profile names a serial edge.** It names the edge in its
     guarantees (`docs/decisions/decision-program-kinds.md:79`), the canonical
     choices as typed guarantees (`records/author-calls.md:608`), checked by
     conformance (`docs/decisions/decision-profiles.md:79-85`). None of it is
     built: the guarantees clause is `KC82`'s U1, the canonical profile U2,
     conformance subtyping U3 (`docs/arcs/parts/key-custody-KC82.md:310-312`),
     unrostered (`docs/arcs/key-custody-arc.md:575-577`). The serial edge
     waits on U1 to U3 for a profile to select it. `E216` reads no profile:
     its operations exist in `keyix` under every one. Which form a position
     runs is the consumer's design under its profile. **A profile that names
     none** gets the parallel tree as §5 designs it, boot's stage keys by the
     edge at `:238` and `K63`'s record at its own weakest setting.
   - **Boot stages** (`:238`, `key-custody/KC88`, `KC99`). Where a profile
     names the boot edge serial:
     - The chain starts at the register root by `derive-ratchet` under
       `d-stage s`, `s` the first stage of `KC99`'s set. ⚑ *2026-11-22, DESIGN re-audit (§9): here `d-stage s` yields a `Ratchet`, where `:238`'s column reads `Key`. The column reads per profile, as the link row's does under `K30`'s R2 (`:239`), and one tree never holds both kinds: a `Key` and a `Ratchet` under one label and context from one parent are byte-equal, so the `Key` gives away the chain's start (probe x4 loads and exits 42). Check 3's one-kind rule reads a label's kind under the tree's profile.*
     - Each stage's `work` derives that stage's keys from its `Node`.
     - Its `go` takes the successor, whose context is the entered stage's
       measurement. That is `KC88`'s *"each stage's secret from its own and
       the next stage's measurement"* (`docs/arcs/key-custody-arc.md:614`),
       a run-time field in the context by the field rule (`:245-250`). An
       edge with one child per parent carries no field, so the stage index
       rides in no label after the first.
     - **The image boundary.** The successor leaves its image to custody, and
       the next image opens it as a `Ratchet`. That pair is a byte exit
       `E214`'s census does not count (one reader, `key-bytes`; §7 item 2).
       It is `KC88`'s seam with `KC17`'s opening (question 9), and this
       design adds no exit for it. Boot's in-image step is designed here.
       Its crossing waits on `KC88` naming the seam, on `KC99` and on U1 to
       U3.
   - **`K63`'s record** (`docs/arcs/parts/crypto-primitives-K63.md`,
     `blocked` on N1 at `:285`). N1 is `:684` read for that consumer. The
     ruled row names *"`K63`'s audit record stepping per entry"*, so N1 is
     answered (b) and **K63 unblocks**. Its Shape B is chosen without the
     condition at `:265`. What `K63` must change, by its own revisit:
     - `A_i` is a `Ratchet`.
     - `K_i` and `M_i` are leaves of the step's `Node` under `K63`'s own
       arms, which `E207` owes it.
     - `A_{i+1}` is the successor, the per-entry work is `work`, and the
       record's next entry is `go`.
     - `A_1` comes from the ceremony's root `Node` by `derive-ratchet`.
       `:198` calls it "a leaf", and under C4 a leaf never derives. ⚑ *2026-11-22, DESIGN re-audit (§9): the record runs outside the ceremony, and `with-root`'s callback ends before the ceremony does (§7 item 5). So `A_1` leaves the ceremony, and each restart reopens the current `A_i` from custody, where it is persisted sealed (`K63` `:210-211`, `KC81`). That needs a `Ratchet` opener from custody's bytes, the same seam as boot's image boundary (`:589-595`), owed as a condition to `KC17` (question 9) and `KC81`. `K63`'s N1 is answered, and its build waits on that seam.*
     - The verifier re-derives `A_1` in its own ceremony from the same root
       (requirement 4), so no byte exit is needed for it.
     - The cost is four SHAKE256 calls per entry against `:206`'s three: the
       step's node is the extra call, and C4 is what it buys. ⚑ *2026-11-22, DESIGN re-audit (§9): read "one derivation more than Shape B's three (`K63` `:178-185`)". `:206`'s count of three does not separate derivations from the link and the fold, and `K63`'s revisit restates it.*
     - `:85` and `:133-136` read `:684` as unreviewed, and its question 13 on
       the step secret as a linear value is answered by `Ratchet`.
     - A step period of more than one entry is one `work` covering several
       entries.
   - **The `:829` consumer.** Under `:829`'s option (a), per-use values come
     down this tree, and `docs/arcs/parts/crypto-primitives-K18.md:432` notes
     that taking a held key recomputes past values unless the drawing program
     ratchets. That ratchet is this operation:
     - a chain started by `derive-ratchet` under the position's own arm;
     - each period's values derived in `work`;
     - the key carried forward by `go`.

     The label differs and the mechanism is the same, so either answer to
     `:829` costs no new mechanism, and that answer stays the author's. Its
     restore limit is item 3's. ⚑ *2026-11-22, DESIGN re-audit (§9): so is its start limit (item 3's fourth). A chain protects past values only against a taker who cannot reopen the `Node` it started from.*

5. **The label.** One new `DeriveUse` arm, `d-ratchet p`. Its `F` byte `p` is
   0 for the step's node and 1 for the successor, FARFREKEY:78's two inputs.
   By question 5's rule the arm is `T`, `left_encode(256)` and one `F` byte,
   5 B: `70 2 1 0 0` and `70 2 1 0 1` if `E207` takes `0x46`, the next tag
   after `d-commit` (`docs/elements/specs/E207-domain-separator-SPEC.md:108`).
   `E207` assigns the tag by revisit. The code stays prefix-free and the
   context keeps its 98 B. ⚑ *2026-11-22, DESIGN re-audit (§9): FARFREKEY:78's next state `F(k, 1)` takes no context. `x` is this design's addition, kept distinct by C3, and whether Bellare and Yee's proof covers a step with a context is `K35-R2`'s to read. Two calls, not one output split: the step's node and the successor are PRF outputs at distinct inputs (SPONGEFUNCS:569-572), so neither reveals the other.* C3 holds under a `Ratchet` parent, because its two
   children differ in `p`. The arm is written only inside `ratchet`, so the
   gate's one-kind rule (check 3) extends to three kinds: a label yields a
   `Node`, a `Key` or a `Ratchet`. `d-epoch` is no serial label: the epoch key
   is a parallel child per open, with the epoch in its context (`:242`).
   `d-stage s` keeps its place in item 4.

6. **The gate.** Six checks join §6's six. A functional test cannot show that
   a parent is unrecoverable. What the gate shows: the type refuses the
   parent's reuse, the step is the pinned one-way derivation, and the mutant
   that keeps the parent alive is refused.
   7. **step:** the parent touched after `ratchet` fails to load in the three
      forms of item 2 (u2, m1, m1c). Mutant: `RTok`'s field at ω, so the
      record is not linear. m1c's twin under it, mu1c, loads and exits 136. ⚑ *2026-11-22, DESIGN re-audit (§9): a fourth form once `N54` lands: a module outside `keyix` that cases `rk`, or builds `rk` or `rt`, fails to load (x1 loads today, exit 42). Mutant: `rk` exported. That row waits on `N54` and `E331`, as `E214`'s check 5 does.*
   8. **confinement:** a step's `Node` or leaf named in the successor's scope
      fails to load (m2). Mutant: one callback handed both the step's node
      and the successor, under which a fixture where the successor's code
      derives from the step's node loads. The fixture is to be built.
   9. **known answer:** the step's node and the successor equal `SHAKE256` of
      `enc(d-ratchet 0) ‖ k` and of `enc(d-ratchet 1) ‖ k ‖ x`, read to 32 B,
      against a published vector, and differ from each other and from `k`.
      Mutants: the identity step (successor bytes equal to the parent's); the
      `F` byte dropped (node equal to successor); `x` dropped from the
      successor.
   10. **reproduce:** a chain of `n` steps from one start, run twice, gives
       byte-identical sequences (requirement 4, `K63`'s verifier). Mutant: a
       counter or a draw inside `ratchet`.
   11. **end:** a `Ratchet` dropped without `ratchet-end` fails to load
       (probe m3, `load: linear binder usage mismatch`). Mutant: as check 7's.
   12. **use:** a `Ratchet` at `derive-key` fails to load (probe m4,
       `load: type mismatch`), and so does a `Node` at `ratchet`. Mutant:
       `derive-key` widened to take a `Ratchet`.

   Not shown by any check: that the bytes leave memory, which is `KC18`'s
   gate (a key's cells read zero after each serve); and the serial bound
   itself, which is `K35-R2`. ⚑ *2026-11-22, DESIGN re-audit (§9): nor that a step's keys stay in their step, since a closure over the step's `Node` passes the checker (x2, x3).*

7. **The minted element changes.** The catalog sentence
   (`docs/elements/catalog.md:665`) and the ledger row
   (`docs/elements/ledger.md:487`) describe a parallel tree only. The
   replacements:

   `| E216 | **The derivation hierarchy: a key held by an attacker reveals nothing about a key outside its subtree, and a stepped key reveals nothing before its step.** Each edge is one SHAKE256 call at capacity 512 over label, parent key and framed context; under one parent no two children share a label and context; a node that derives is a Node and never keys a keyed module, and a leaf is E214's Key and never derives, both indexed by E214's KeyIx path. A serial edge is a Ratchet, a linear record over the same index whose constructors only keyix builds or cases: ratchet consumes it and derives, by the two inputs of the d-ratchet arm, this step's Node and the successor, each handed to a callback generic in a fresh brand, so the parent cannot be used after the step and no key of one step is named in the next; a chain starts by derive-ratchet from a Node and ends only by ratchet-end. Zeroing the stepped key's bytes is custody's shred. A closed-set instance field rides in the label and a run-time one in the context. The bound is the keyed sponge's PRF bound summed over the tree's nodes, under the flat sponge claim; the cases of held inner nodes and of the serial generator are cited once pinned. | law | OURS | Not built | keyed sponge as PRF, SPONGEFUNCS §3.1.2 and §6.6.3; tree-based and serial re-keying, Abdalla and Bellare, FARFREKEY Theorem 3.1 and §1 | SH |`

   `| E216 | keytree | design | the derivation hierarchy: Node and Ratchet beside E214's Key over one KeyIx path, derive-node, derive-key, derive-ratchet, ratchet and ratchet-end, the edge table, the d-stage, d-epoch and d-ratchet arms, the context-field rule, and the five conditions with their gate | E206, E207, E214, E242 | SH |`

   The edge table, §6's gate and the size change, so a DESIGN re-audit of
   items 1 to 7 and the ⚑ lines is owed before `design-to-spec`. ⚑ *Run 2026-11-22, §9.*

**Prior art.** In tree:
- FARFREKEY:78, :184-188: the serial re-keying generator and its forward
  security.
- FD-75's row at `records/findings.md:2998`, forward secrecy when the ratchet
  is serial and one-way.
- FD-108 with SCHNEIERKELSEY99:366, `Aj+1 = hash("Increment Hash"; Aj)`, and
  :368-370, the old values *"irretrieveably destroyed"*. That is the same two
  steps, a one-way step and a destruction, the second outside any type.

Owed as research, `K35-R2`: the proof of the serial generator's forward
security, Bellare and Yee (FARFREKEY:1182), unpinned. Its bound carries the
derivation row of item 3 once pinned. From memory and unpinned: Strobe's
`RATCHET`, Xoodyak's `Ratchet` (as `K63` §4 records) and Signal's symmetric
chain (`.planning/sources/LXSIGNAL*` exist and were not read). No query was
run.

## 9. DESIGN re-audit, 2026-11-22: §7, §8 and the ⚑ lines

Bounded to §7 (`:341-469`), §8 (`:471-697`), the ⚑ lines in `:1-469`, and
any earlier line they make false. The bundle came from
`python3 tools/pack/pack.py crypto-primitives/K35 --audit design` and built.
The probes were copied from the revisit's `K35-serial/` into the session
scratchpad's `K35-audit/p/` and re-run on the released `bin/chirality-bin`.
u2, m1, m1c, s3, m2, m3 and m4 fail at load with the messages §8 quotes.
mu1c exits 136, v1 exits 7 and u1 exits 0. Five new probes ran, with `keyix`'s
surface as a second module (`k35/kx`):

| # | form | result |
|---|---|---|
| x1 | an importer cases `rk`, keeps `rb`, builds `(rk rb rt)` twice and steps one parent twice | loads, exits 42: today the parent is copied |
| x2 | `work` returns a closure over its `Node` as `S`, and `go` calls it after the step | loads; fails at lowering, `lambda stays upper` |
| x3 | the same closure inside a record field | loads; fails at lowering, `lambda stays upper` |
| x4 | `derive-key` and `derive-ratchet` under one label and context from one parent | loads, exits 42: the `Key` equals the chain's start |
| d1000000 | v1's loop at 10^6 steps | exits 42 |

**Verdict: PASS after 19 fixes.** There is no blocking FLAG. `E216` is
minted, so no flip runs, and it keeps its number (`docs/decisions/decision-work-ids.md:57-61`).

**The charter.**

1. **Citation truth.** These lines were read at their cites:
   - FARFREKEY:76-78, :183-189, :1182-1183;
   - SCHNEIERKELSEY99:366-370;
   - `E207` SPEC `:96-108` and `:339`: 12 arms, 16 strings, `0x46` free, `70 2 1 0 p` correct;
   - `E214` SPEC `:84` (Q7), `:96`, `:184-186`, `:263-317`;
   - `E206` SPEC `:184-199`, `:338-342`, `:360`;
   - ledger `:487` and `:495`, catalog `:665`;
   - `decision-program-kinds.md:79`, `decision-profiles.md:79-85`;
   - `KC82` `:310-312`, `key-custody-arc.md:563-577`, `:614`, `:697`;
   - `K18` `:432`, `records/findings.md:2998`;
   - `records/author-calls.md:599`, `:608`, `:684`, `:829`;
   - `K63` `:85`, `:136`, `:178-211`, `:265`, `:285`, `:297`.

   One false citation: the ⚑ at `:311` read `E206` step 5's `derive` as key-free. The `E206` SPEC still types it over a key and imports `keyix`. FIX 2 marks it as the revisit CP-89 already owes.
2. **Phantom feature.** None. The serial edge, its label and its record are absent from every SPEC and bank in the bundle. `E242` is reused, not rebuilt.
3. **Shape honesty.** Shape C's heading still says "erasing" and §8 claims no erasure (FIX 1). No other change.
4. **Decision discipline.** Question 10 is RESOLVED on `:684`, ruled. Question 6 is DEFERRED to `KC99`, which exists. `:829` is not answered (item 4's claim is checked below). No NEEDS-AUTHOR was answered.
5. **Mint packet.** §8 item 7's text is true after FIX 18, with constructors only `keyix` builds or cases. It is complete for the record, the four defs, the arm and the gate. Every `E#` it names is minted.
6. **Position sweep.** Nothing here builds, formats, parses, indexes or crosses. The label bytes are `E207`'s encoder, and the crossing is §8 item 4's seam, which this design does not add. The one exposed position is the stepped parent's bytes after the step. Its classes are answered from [[banks/attack-position]]:

   | class | shard | answer |
   |---|---|---|
   | the parent's bytes left in a heap cell after the step | Shard 5 `:120`, merged at `:289` | `KC18`'s shred with `CU4`; `E83`'s zero at a free once `KC17`'s carrier is linear (§8 item 3) |
   | the parent in a register, a spill or a callee frame | Shard 9 | `E336`, once `KC17`'s carrier is labelled |
   | the image read from outside: a core dump or a snapshot | Shard 10 `:291` | `E360`; `K44`'s snapshot is a named limit (§8 item 3) |
   | a restored image replays the chain | none | named limit, `K18` `:432` |
   | the chain's start reopened | none | named limit, item 3's fourth (FIX 10) |

**The brief, point by point.**

1. **The import direction.** The hand-off is neither a reader nor an exit under `E214`'s census as written. The census reads signatures and never bodies, `derive` takes `Bytes` (⚑ *2026-11-23, §10 re-audit: `Bytes32`, which is no key and no indexed type, so the finding holds*), and `derive-node` returns an indexed head. Product code cannot make the same call, because it holds no node's bytes (C7, and `node` kept). No census line stops retention. What does is the sponge being `(cat A)` with no crossing and fixed imports, and `keyix` alone choosing where a node's bytes go (FIX 3). A second site naming `kr` contradicts `E214` SPEC `:186` (FIX 4).
2. **The serial edge.**
   - **Copying `rb`.** It holds only after `N54`. Today x1 copies the parent and steps it twice (FIXES 5, 8, 16; §6's waits, FIX 2).
   - **`work`'s closure.** The brand refuses naming and not capture. x2 and x3 load and fail only at lowering, so "cannot reach the next step" is cut back to "cannot be named in it" (FIXES 6, 7, 17). `go`'s successor cannot leave `go`.
   - **One-wayness.** Two calls under `d-ratchet 0` and `d-ratchet 1`, PRF outputs at distinct inputs, so neither reveals the other. The successor's context `x` departs from FARFREKEY:78's context-free step (FIX 15). The `E207` revisit is stated as a wait at item 5 and now at `:311`.
   - **Easy access.** One call per step. A chain is `derive-ratchet`, a recursive `go` and `ratchet-end`, and the token never reaches the program. The chain lives inside `go`, measured at 10^6 steps (FIX 19). This meets the author's *"easy access"* for an in-process chain. A chain that crosses an image or a restart has no opener yet (FIX 12).
3. **Erasure.** No sentence in §8, the catalog text or the gate rows claims zeroing. `:558`'s "forward security against code that would reuse the key" is restated as the program rung plus one-wayness (FIX 9). Shape C's heading is marked (FIX 1). `K35-R2` stays unpinned and owed, and the derivation row cites FARFREKEY's statement, not the proof.
4. **The profile.** No mechanism is invented: U1 to U3 are cited as unrostered at `key-custody-arc.md:563-577`. One consequence was unstated: `d-stage s`'s kind varies by profile, and a tree holding both kinds hands over the chain's start (x4) (FIX 11).
5. **`:829`.** The mechanism is the same. The protection holds only below a start the taker cannot reopen (FIX 14).
6. **`K63`.** The four changes match `K63`'s text at `:178-198`, `:265` and `:285`. Two corrections:
   - The cost reads one derivation more than Shape B's three, not "four against `:206`'s three" (FIX 13).
   - A fifth change was missing. The running record lives outside the ceremony and is persisted sealed (`K63` `:210-211`), so it needs a `Ratchet` opener from custody's bytes, boot's seam (FIX 12). N1 is answered, and the build waits on that seam.
7. **No root.** `derive-ratchet` takes a `Node`, which only `with-root` or `derive-node` yields, so it opens no root. The successor's brand is a type-level brand over a descendant's bytes. The register root and the ceremony's root bound the chain from above (FIX 10).
8. **Mint packet.** The replacement rows are true after FIX 18 and the number is kept.
9. **The gate.** Checks 7 to 12 claim load refusals, known answers and reproduction, and nothing about recoverability. FIX 16 adds the `N54` row to check 7, and FIX 17 names the closure in "not shown".

**Owed by the orchestrator. Clerical; none edited here.**
- Write §8 item 7's catalog and ledger rows for `E216`, with FIX 18's clause.
- Revisit the `E206` SPEC: `derive` key-free, no `keyix` import (`:187-189`, `:342`, `:360`).
- Revisit the `E207` SPEC for `d-ratchet p`.
- Revisit the `E214` SPEC at `:186`, or the `E216` SPEC passes a brand other than `kr`.
- Revisit `K63` against §8 item 4 and FIXES 12 and 13.
- Conditions:
  - `KC17`: a `Ratchet` opener from custody's bytes, and the linear carrier's reader;
  - `KC81`: the sealed persistence of `A_i`;
  - `KC88`: the image seam and the register root unreopenable after the first stage;
  - `KC18`: `ratchet` and `ratchet-end` shred.
- Open `K35-R2` as a research row.
- Then `design-to-spec` for `E216`.

## 10. Revisit, 2026-11-23: the parent's width, against `K23` §7 (CP-104)

The trigger is `docs/arcs/parts/crypto-primitives-K23.md` §7 item 8
(`docs/arcs/parts/crypto-primitives-K23.md:411-446`), CP-95 in
`records/crypto-primitives.md:868`. `K23`'s injectivity argument assumes every
field before the last has a length its label fixes or is framed; under every
`DeriveUse` arm the parent is a fixed, unframed 32 B field; a 33 B parent
`p || c0` with context `c1…` gives the input of the 32 B parent `p` with
context `c0 c1…`. It left one question here: whether the 32 B is a run-time
refusal inside `derive` or a width the parent's type carries. Verdict AMEND.
Shape B, the import direction of §7 item 2 and the law stand; the parent's
type changes, and with it the byte field of `Node`, `Key` and `Ratchet`.

1. **What can carry a width today.** Read on HEAD 2026-11-22.

   | candidate | what it is | carries a 32 B parent? |
   |---|---|---|
   | `(Bits n)`, `E245` and `E247` | a machine word at an admitted literal width, 64 and 32 (`docs/elements/catalog.md:676`, `:678`); both SPECs `audited`, unbuilt (`docs/elements/ledger.md:498`, `:500`) | no. A 256-bit parent is four words, and the sponge absorbs it as bytes after a 4 or 5 B label, off every word boundary |
   | `refine` | a constraint on an `I64` value (`lib/typing/refine.chiral:13-17`, `lib/typing/kernel.chiral:34`) | no. It states a number's range and cannot name a `Bytes` value's length |
   | `E259`'s indexed carriers | `(Arr A n)` and `(Harr n)` hold their length by the buffer library's trust root (`lib/memory/buf.chiral:9`, `:37-38`); a byte buffer freezes to unindexed `Bytes` (`:68`), and a buffer filled from `Bytes` copies the shorter of the two (`:76-77`) | no. A byte width does not survive the freeze, and the copy truncates a 33 B input in silence |
   | `E214`'s `(Key i)` and this design's `Node` | `(key (kb Bytes))` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:157`), `nb` the same (`:361`) | no. The constructor fixes the index and no length |
   | a record whose constructor only its module builds, built by a total parse | `E246`'s form: `Otk`'s length an index, each generator refusing bytes of another length (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:85`, `:269-271`) | yes, probes 1 to 4 |

2. **The probes.** Four scratch programs in the session scratchpad's
   `k35-rev/`, run by `bin/chirality run` on HEAD, `Bytes` real and a stand-in
   `derive` that slices 32 B out of label, parent and context.

   | probe | form | result |
   |---|---|---|
   | 1 | `(data Bytes32 () (b32 (bb Bytes)))`; `bytes32-of` refusing any length but 32; `derive (-> (w d DU) Bytes32 Bytes Bytes32)`; a 32 B and a 33 B input through the parse | exits 165: the 32 B parent derives a 32 B result (32), the 33 B input is refused naming its length (100 + 33) |
   | 2 | probe 1's `derive` handed a bare 33 B `Bytes` as the parent | `load: type mismatch` |
   | 3 | the indexed twin, `(data Wid ((n I64)) (wid (wb Bytes)))`, `derive` over `(Wid 32)`, a literal index in the signature | exits 165, so a literal width index loads and lowers |
   | 4 | probe 3 with the parse at 33 and its `(Wid 33)` handed to `derive` | `load: type mismatch` |

   Both forms carry the width. The record is unindexed because one width
   serves every arm: `derive-bits` reads 256 at every `DeriveUse` arm
   (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`, C5), so an
   index would state nothing the name does not. `Otk` carries `n` because it
   serves several lengths.

3. **The decision.** The parent's width is carried by its type. One record
   in `crypto/keccak-sponge`, its constructor kept under `N54`:

   ```
   (data Bytes32 () (b32 (bb Bytes)))                        ; b32 kept
   (data B32Of () (b32-ok (v Bytes32)) (b32-len (got I64)))
   (def bytes32-of (-> Bytes B32Of) …)                       ; the one parse: blen = 32 or b32-len
   (def b32-bytes (-> Bytes32 Bytes) …)                      ; the reader
   (def derive (-> (w u DeriveUse) Bytes32 Bytes Bytes32) …)
   ```

   Two defs build `b32`: `bytes32-of`, after its compare, and `derive`, over
   its own 32 B read. A wrong-width parent cannot be written: a `Bytes` at
   the parameter fails to load (probe 2), and a `Bytes32` holds 32 B by
   construction. The compare runs once, where unsized bytes enter, and reads
   a public length. The type sits in the sponge module because `derive`
   builds its result; a kept constructor in any other module would leave
   `derive` returning `Bytes` and `keyix` parsing a length it already knows.
   The sponge's imports do not change, so row 7f's pin holds ⚑ *§10 re-audit: the sponge gains importers, each in §7's direction: every module that reads a key's bytes or parses a root imports `crypto/keccak-sponge` to name `b32-bytes` or `bytes32-of` (§11 item 1)*
   (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`), and `Bytes32` has
   no `KeyIx` parameter, so `E214`'s census reads it as neither key nor
   indexed type (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-265`).

4. **Every parent gets its width the same way.**
   - `Node` is `(node (nb Bytes32))`, `Key` is `(key (kb Bytes32))`, and
     `Ratchet` is `(rk (rb Bytes32) (1 rl RTok))`. §7 item 1 already gives
     the three one field type, which `KC17` replaces together.
   - `derive-node`, `derive-key`, `derive-ratchet` and `ratchet` pass the
     parent's field to `derive` and store its result with no conversion.
     The context stays `Bytes`: it is the last field, `K23`'s free one.
   - `with-root` takes `Bytes32`. A root of 31 or 33 B is refused by
     `bytes32-of` where its bytes are parsed, before any `Node` exists.
     `K23` placed that refusal at the first derivation
     (`docs/arcs/parts/crypto-primitives-K23.md:444-445`).
   - `key-bytes` returns `Bytes32`, so `E244`'s commitment block, `derive`
     under `d-commit` over a leaf's bytes (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213`),
     takes its parent with no parse. A keyed module reads a key's bytes
     through `b32-bytes`.
   - **`KC17`'s condition.** Its carrier, when it replaces `Bytes32` in the
     three fields, states the 32 B in its own type, or its opener returns a
     `Bytes32`. A carrier generic over lengths does neither. ⚑ *§10 re-audit: the first option fails. Only `crypto/keccak-sponge` builds `b32`, so a carrier whose own type states 32 B could reach `derive`'s parameter only through `bytes32-of`, a second parse of a value whose width is already known, repeated at every derivation. Read: the carrier holds a `Bytes32`, built by the opener's one `bytes32-of` call where custody's bytes enter, and its reader yields that `Bytes32` with no parse.*

5. **No length check inside `derive`.** It is removed, because it is
   unreachable. Every `Bytes32` is built by `bytes32-of` or by `derive`, so a
   check on the parent never fires, no fixture can reach it, and no mutant
   that drops it can be convicted. A forged `(b32 b33)` from another module
   loads today, the GAP-28 hole x1 measured for `rk` (§9), and `E206` step 1,
   so step 5, already waits on `N54`
   (`docs/elements/specs/E206-keccak-sponge-SPEC.md:131`), so `derive` lands
   with `b32` kept. The gate convicts the builders the hold rests on; these
   rows are `E206`'s check 6:
   - **a, the parse:** `bytes32-of` over 32 B returns `b32-ok`, over 31 B and
     33 B `b32-len` naming 31 and 33. Mutant: the compare dropped.
   - **b, the result:** `derive`'s result, read by `b32-bytes`, is 32 B at
     every `DeriveUse` arm and field value. Mutant: `derive` squeezing 33 B. ⚑ *§10 re-audit: and a second mutant squeezing 31 B (probe 5, exit 164 against probe 1's 165). The 32 B is `derive-bits u / 8`, 256 at every arm by `E207`'s table and C5 (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`) and `E212`'s site table (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`); `derive` builds `b32` over that read and the row runs every arm.*
   - **c, the parameter:** a `Bytes` at `derive`'s parent fails to load
     (probe 2). Mutant: the parameter widened to `Bytes`, under which the
     fixture loads.
   - **d, the builders:** a signature walk over the sponge's extent finds
     exactly two defs whose result holds `Bytes32`, `bytes32-of` through
     `B32Of` and `derive`. Mutant: a third def from `Bytes` to `Bytes32`. A
     body that builds `b32` inside another def is outside a signature walk,
     as bodies are outside `E214`'s census
     (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:315-317`). ⚑ *§10 re-audit: rows a to d convict the builders and leave the keep itself unconvicted, and the hold rests on the keep. Row **7g**, in `E206`'s check 7 beside 7d (`docs/elements/specs/E206-keccak-sponge-SPEC.md:372`), waits on `N54` and `N53`: an importer of the sponge builds `(b32 b)` and fails to load, and so does a module later in the blob importing neither. Mutant: `b32` exported, under which both load. The window this item names is empty, for a stated reason: the commit declaring `Bytes32` rests on `N54` and `N53` (item 7), so `b32` is kept from its first line, and `derive` (`E206` step 5, through step 1), `Key` (`E214` step 1), `Node` (`E216` step 1) and `with-root` (`E214` step 2) each rest on `N54` already. No commit holds `derive` or a consumer of `Bytes32` with `b32` unkept, so a check inside `derive` would have no reachable fixture at any commit.*

   A new `DeriveUse` arm reading other than 256 bits breaks `derive`'s
   result type, and is a revisit trigger for this item and for C5.

6. **The gate, check 13, width:** `with-root` handed `Bytes` fails to load,
   and so does a `Node`, `Key` or `Ratchet` field given `Bytes` inside
   `keyix`; a 31 B and a 33 B root reach `b32-len` and open no tree; T2's
   and T9's parents enter through `bytes32-of`, and their pinned bytes do
   not move. Mutant: `Node`'s field and `with-root`'s argument back to
   `Bytes`, under which a 33 B root opens a tree whose first derivation
   collides with a 32 B root's.

7. **The order.** `keyix` imports `crypto/keccak-sponge` from `E214` step 1,
   where `Key` is declared, and no longer first at `E216` step 2. The
   declarations need only prelude's `blen`, so `E206` can land them as the
   module file's first commit, ahead of its step 1, and `E214` step 1 then
   waits on that commit and on nothing of Keccak. Which commit carries them
   is the `E206` SPEC's. ⚑ *§10 re-audit: this order did not build. Every `crypto/` module states a guarantee line (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:29-30`), so the sponge's first commit needs `crypto/keyguar`, which `E214` step 1 creates in the same commit as `keyix`. Leaving the commit to the SPEC also left a decision open. Read: `E214` step 1 divides into **1a**, `crypto/keyguar` alone, importing `prelude/prelude`; and **1b**, `crypto/keyix`. `E206` gains **step 0** between them: `lib/crypto/keccak-sponge.chiral`, `(module crypto/keccak-sponge (cat A) (alt upper))`, importing `prelude/prelude` and `crypto/keyguar` only, declaring `Bytes32` (`b32` kept), `B32Of`, `bytes32-of`, `b32-bytes` and `keccak-sponge-guar` holding `nil`, resting on `N54` and `N53`; gate rows a and 7g. The guarantee line moves from step 3 to step 0, and the module gains `crypto/keccak-sponge-core` and `crypto/domain` at step 3, where row 7f's product pin lands (`docs/elements/specs/E206-keccak-sponge-SPEC.md:374`). The hash path: `E207`; `N53` and `N54`; `E214` 1a; `E206` 0; `E214` 1b; `E216` 1; `E214` 2; `E205` 2 to 5 with `E245`, `E250`, `E251`, `N91`; `E206` 1 to 5; `E216` 2. `E214` 1b waits on no permutation, no state map and no sponge, so it stays the first hash-side step that needs no hash (§11 item 2).* ⚑ *2026-11-23: this order is not buildable as written; the checked order for the hash path is in `docs/elements/specs/E206-keccak-sponge-SPEC.md` §11 (from `docs/elements/specs/E206-keccak-sponge-SPEC.md:1135`).*

8. **Owed in other files. None is edited here.** ⚑ *§10 re-audit: this list was short; §11's list of lines owed replaces it.*
   - `docs/elements/specs/E206-keccak-sponge-SPEC.md`:
     - `:604-606`: `derive` is `(-> (w u DeriveUse) Bytes32 Bytes Bytes32)`; "both `Bytes`" and "as `Bytes`" go.
     - `:608`: it absorbs the parent's 32 B read out of its `Bytes32`.
     - `:613`: the ⚑'s open form is answered, the typed parameter; no refusal arm inside `derive` and no framing; step 5 no longer waits on this revisit; the row it promised is rows a to d of item 5.
     - `:614-617`: `derive`'s domain reads `DeriveUse`, `Bytes32`, `Bytes`, and `keccak-sponge-guar` stays `nil`.
     - `:623-625`: check 6's fixture builds its literal parents through `bytes32-of` and reads results through `b32-bytes`; rows a to d join it.
     - a line naming the commit that declares `Bytes32`, `B32Of`, `bytes32-of` and `b32-bytes`, item 7.
     - `:823-827`: the re-audit's "The parent's 32 B" bullet is discharged by CP-104.
   - `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md`:
     - `:86`: the sponge row's (b) is discharged; `nb` and `rb` are `Bytes32`, `with-root` takes `Bytes32`.
     - `:102-103`, `:138-141`, `:190-193`, `:296`, `:409`, `:499-501`: drop the wait on "the parent's 32 B hold"; `derive` is over `Bytes32`.
     - `:155-157`: `(data Node ((i KeyIx)) (node (nb Bytes32)))`.
     - `:161-162`: step 1 rests on the commit declaring `Bytes32` and on `keyix` importing the sponge from `E214` step 1.
     - `:173`: the import is already in place from `E214` step 1.
     - `:176-180`: each def passes the parent's `Bytes32` to `derive` and builds the child from its `Bytes32` result.
     - `:185-186`, `:278`: the bytes cross into `derive` as `Bytes32`; the secrecy still rests on row 7f and `keyix`'s choice of callee.
     - `:210-213`, `:313-317`: T2's and T9's parents through `bytes32-of`; pinned bytes unchanged.
     - `:264`: `(rk (rb Bytes32) (1 rl RTok))`.
     - `:485-490`: "No type holds a root at 32 B" is replaced: `Bytes32` holds every root, node, chain and leaf at 32 B; a root of another length is refused by `bytes32-of` before `with-root`; a forged `b32` loads until `N54`, as nr2 forges a `Node`.
     - `:540-541`, `:610-614`, `:652-653`: answered by CP-104.
     - a row for check 13, item 6, with its mutant.
   - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`:
     `:157-158`, `Key`'s field and `key-bytes`'s result `Bytes32`, and step 1
     imports `crypto/keccak-sponge`; `:183-185`, `with-root` over `Bytes32`;
     `:268-273`, the byte reader is the one def from a key alone to
     `Bytes32`, and the result rule's exception reads it so.
   - `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213`:
     `K` is `key-bytes`' `Bytes32`, the block read through `b32-bytes`.
   - `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:269-271`:
     `otk-derive` reads `b32-bytes` of `key-bytes`; its length compare stays.
   - `docs/arcs/parts/crypto-primitives-K23.md:432-446`: the form is the
     typed parameter, and a root of another length is refused at its parse.
   - `key-custody/KC17`: item 4's condition.

**Prior art.** Cryptol types a value as a sequence of fixed length,
`[n]` (HXCRYPTOL:31, :336-337), and Jasmin's X25519 ladder states in its
type that it reads and returns 64-bit arrays of size 4 (JASMINCCS:1336-1339),
a 256-bit value's width in the signature. Both carry the length as an index
the checker computes. This tree has that form for words and word arrays and
none for a frozen byte string (item 1), so the width rides in a record built
only by its parse, `E246`'s form. No query ran.

## 11. DESIGN re-audit, 2026-11-23: §10 and its ⚑ lines

Bounded to §10 (`:783-947`), its ⚑ marks at `:210`, `:291`, `:361`, `:366`,
`:511`, and any earlier line §10 makes false. Probes ran by `bin/chirality run`
on HEAD from the session scratchpad's `k35-reaudit/`: probe 1 (§10's, copied)
exits 165, probe 2 (§10's, copied) fails `load: type mismatch`, and probe 5,
new, is probe 1 with `derive` slicing 31 B and exits 164.

1. **Import direction.** After §10, with each module's imports from its SPEC:

   | module | imports | source |
   |---|---|---|
   | `crypto/keyguar` | `prelude/prelude` | `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:147-148` |
   | `crypto/domain` | `prelude/prelude` | `docs/elements/specs/E207-domain-separator-SPEC.md:91-92` |
   | `crypto/keccak-sponge-core` | `prelude/prelude`, `crypto/keccak-p`, `crypto/keccak-state`, `crypto/keyguar` | `docs/elements/specs/E206-keccak-sponge-SPEC.md:323-325` |
   | `crypto/keccak-sponge` | `prelude/prelude`, `crypto/keyguar` at step 0; `crypto/keccak-sponge-core`, `crypto/domain` from step 3 | `docs/elements/specs/E206-keccak-sponge-SPEC.md:340-342`, §10 item 7 |
   | `crypto/keyix` | `prelude/prelude`, `crypto/domain`, `crypto/keyguar`, `crypto/keccak-sponge` | `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:148-150`, §10 item 7 |
   | `crypto/keyak` | the sponge for `derive` at its step 5, `keyix`, `keyguar`, its core | `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:803`, `:866` |
   | `crypto/otk` | `prelude/prelude`, `keyix`, `keyguar`, and now `crypto/keccak-sponge` for `b32-bytes` | `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:155-156` |

   No cycle: the sponge modules import `keyguar`, `domain`, `keccak-p` and
   `keccak-state` and no key module. §7's direction holds: a key module sits
   above the sponge and the sponge names no key. The hash reaches no new
   closure: `keyix` imports the sponge since §7 item 2, so every importer of
   `keyix` already holds it. What §10 adds is import lines: under `E331` a
   module names only what it defines and what its imports export
   (`docs/elements/specs/E331-import-scope-SPEC.md:20-22`), so `crypto/otk`,
   `E214`'s fixture `e214/fix`, the fixtures of T1, T2 and T9, and custody's
   opener each import `crypto/keccak-sponge` to call `b32-bytes` or
   `bytes32-of`. §10 item 3 said the sponge's imports do not change and named
   none of these importers (FIX 8). A home below both would leave `derive`
   unable to build `b32` under `N54`, which §10 item 3 states; §7's own rule,
   that only the defining module builds a kept value, puts `Bytes32` in the
   sponge, and the audit keeps it there.

2. **Build order.** Before §10, `E214` step 1 waited on `E207`, `N54` and
   `N53` and on nothing of Keccak. §10 item 7 had it wait on a sponge commit
   that needs `keyguar` for its guarantee line, every `crypto/` module stating
   one (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:29-30`),
   and `keyguar` lands in `E214` step 1 itself: a cycle between two steps
   (FIX 1). Fixed at `:904` by dividing `E214` step 1 and placing `E206` step
   0 between the halves:
   `E207` → `N53`, `N54` → `E214` 1a (`keyguar`) → `E206` 0 (`Bytes32`) →
   `E214` 1b (`keyix`) → `E216` 1 → `E214` 2 → `E205` 2 to 5, `E245`,
   `E250`, `E251`, `N91` → `E206` 1, 2, 3, 4, 5 → `E216` 2 → `E214` 3 on. ⚑ *2026-11-23: this order is not buildable as written; the checked order for the hash path is in `docs/elements/specs/E206-keccak-sponge-SPEC.md` §11 (from `docs/elements/specs/E206-keccak-sponge-SPEC.md:1135`).*
   `E214` 1b waits on step 0, which holds no permutation, no state map and no
   sponge, so it is still the first hash-side step that needs no hash.

3. **The removed check.** Its removal is sound today, for the stated reason
   now written at `:886`: step 0 rests on `N54` and `N53`, so `b32` is kept
   from its first line, and `derive`, `Key`, `Node` and `with-root` each rest
   on `N54` already (`docs/elements/specs/E206-keccak-sponge-SPEC.md:356`,
   `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:174-175`,
   `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:167`).
   No commit holds `derive` with `b32` unkept, so the window is empty and a
   check inside `derive` reaches no fixture at any commit. The defect was the
   keep itself, which rows a to d left unconvicted: row 7g convicts it, with
   the mutant `b32` exported (FIX 2).

4. **`derive` builds `Bytes32`.** The 32 B is `derive-bits u / 8`: 256 at
   every `DeriveUse` arm in `E207`'s table and C5
   (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`) and in
   `E212`'s site table (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`).
   Row b ran a 33 B mutant only; the 31 B mutant joins it, measured by probe
   5 (FIX 3).

5. **Every parent reaches `derive` typed.**

   | caller | where the bytes become `Bytes32` | parses |
   |---|---|---|
   | `with-root` | its caller: custody's opener, or a fixture's literal root, through `bytes32-of` | one |
   | `Node` | `with-root`'s argument, or `derive`'s result in `derive-node` | none |
   | `Key` | `derive`'s result in `derive-key` | none |
   | `Ratchet`'s `rb` | `derive`'s result in `derive-ratchet` and `ratchet`; no chain starts from bytes (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:267-270`, T13) | none |
   | `d-commit`'s parent | `key-bytes`' result (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213`) | none |
   | the one-time key | no parent: `otk-derive` and `otk-chacha0` read `b32-bytes` of `key-bytes`, and `Otk`'s compare at `n` is its own index check | none |
   | `KC17`'s carrier | its opener's one `bytes32-of`, the carrier holding the `Bytes32` | one |
   | T2, T9, `e214/fix` roots | `bytes32-of` over the literal | one each |

   §10 item 4 let `KC17`'s carrier state 32 B in a type of its own, which
   forces a second parse at every derivation; fixed at `:863` and `:511`
   (FIX 4).

6. **The alternatives.** `Bits 256` cannot hold a parent and is a different
   family. `E245` admits literal widths from a set holding 64, and `E247`
   adds 32 (`docs/elements/catalog.md:676`, `:678`); a `Bits` value lowers to
   one slot, `nt-bits w` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:53`), and 256
   has neither an entry nor a slot. Its operations are word arithmetic,
   xor, rotate and add, which a parent must not offer: MT4, a child built by
   adding label bytes into the parent's
   (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:250-252`),
   is the defect that surface invites. The sponge absorbs a parent as bytes
   at a 4 or 5 B offset, so a word parent would cross a byte-order view at
   every edge. `Bits n` carries a word's width for arithmetic and `Bytes32`
   carries a byte string's length for an absorb; the two carry different
   things, and §10's rejection stands. The indexed twin of probe 3 stays
   rejected by §10 item 2's reason.

7. **The ⚑ marks.** `:210` and `:291` hold. `:361`, `:366` and `:511` cited
   the wrong §10 items (FIX 5). §10 left eleven earlier lines stating `Bytes`
   where it put `Bytes32`, each marked on its line: `:218`, `:376`, `:384`,
   `:397`, `:411`, `:430`, `:434`, `:486`, `:542`, `:551`, `:753` (FIX 6).
   §10 item 7 left the commit to the SPEC, a decision this design owed
   (inside FIX 1). §10 item 8's list missed lines in all five SPECs (FIX 7,
   the list below).

**Fixes.** 1, the order (`:904`); 2, row 7g and the empty window (`:886`); 3,
row b's 31 B mutant (`:877`); 4, `KC17`'s carrier holds a `Bytes32` (`:863`,
`:511`); 5, three ⚑ cross-references; 6, eleven stale lines; 7, the owed list
(`:906` and below); 8, the sponge's new importers (`:841`).

**Lines owed**, replacing §10 item 8 for the five SPECs:

- `docs/elements/specs/E206-keccak-sponge-SPEC.md`:
  - `:340-348`: the product module is created at step 0, importing `prelude/prelude` and `crypto/keyguar`, holding `Bytes32` (`b32` kept), `B32Of`, `bytes32-of`, `b32-bytes` and `keccak-sponge-guar` `nil`; it gains `crypto/keccak-sponge-core` and `crypto/domain` at step 3, and the guarantee line leaves step 3's list.
  - `:356-358`: a step 0 row, resting on `E214` step 1a, `N54`, `N53`; gate rows a and 7g; step 3's row adds the two imports to an existing file.
  - `:360`: step 5's `derive` over `Bytes32`, returning `Bytes32`, rests also on step 0.
  - `:372`: row 7g beside 7d, waiting on `N54` and `N53`; mutant `b32` exported.
  - `:374`: row 7f (i)'s product pin is `prelude/prelude`, `crypto/keyguar` at step 0 and the four lines from step 3; C6 prints `empty` for the product from step 0.
  - `:604-606`: `(-> (w u DeriveUse) Bytes32 Bytes Bytes32)`; "both `Bytes`" and "as `Bytes`" go.
  - `:608`: it absorbs the parent's 32 B read out of its `Bytes32`.
  - `:613`: the open form is answered by the typed parameter; no refusal arm and no framing; step 5 no longer waits on the revisit; the promised row is rows a to d and 7g.
  - `:614-617`: the domain reads `DeriveUse`, `Bytes32`, `Bytes`; `keccak-sponge-guar` stays `nil`.
  - `:623-625`: check 6's fixture builds parents through `bytes32-of` and reads results through `b32-bytes`; row a (compare dropped) lands at step 0; rows b (squeeze 31 and 33 B), c (parameter widened to `Bytes`) and d (a third def from `Bytes` to `Bytes32`) at step 5.
  - `:823-827`: "The parent's 32 B" is discharged by CP-104.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`:
  - `:46-50`: `Key`'s field and the root's material are `Bytes32`; `KC17`'s carrier holds a `Bytes32`.
  - `:146-176`: step 1 divides into 1a, `crypto/keyguar` alone, and 1b, `crypto/keyix` importing `crypto/keccak-sponge` too, resting on `E206` step 0.
  - `:157-160`: `(key (kb Bytes32))`; `key-bytes` returns `Bytes32`.
  - `:184`, `:188`: `with-root` over `Bytes32`, the argument from `KC17`'s opener's one parse.
  - `:201-209`: `e214/fix` imports `crypto/keccak-sponge`, its roots enter through `bytes32-of`, and its cipher reads `b32-bytes` of `key-bytes`.
  - `:268-273`: the byte reader is the one def in `keyix` from a key alone to `Bytes32`, and the result rule's exception reads it so; new row **C21**, a fixture with a def from `(Node i)` to `Bytes32`, is named; mutant **M25**, the result rule admitting `Bytes32`, red {C21}.
  - `:633-634`: C6's `crypto/keccak-sponge` row moves at `E206` step 0.
- `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md`:
  - `:86`: the sponge row's (b) is discharged; `nb` and `rb` are `Bytes32`; `with-root` takes `Bytes32`.
  - `:91`: a forged `b32` loads until `N54`, as nr2 forges a `Node`; `E206` row 7g convicts the keep.
  - `:102-103`, `:138-141`, `:190-193`, `:296`, `:409`, `:499-501`: drop the wait on the parent's 32 B hold; `derive` is over `Bytes32`.
  - `:155-157`: `(data Node ((i KeyIx)) (node (nb Bytes32)))`.
  - `:161-162`: step 1 rests on `E206` step 0 and on `E214` step 1b's import of the sponge.
  - `:173`: the import is in place from `E214` step 1b.
  - `:176-180`: each def passes the parent's `Bytes32` and builds the child from the `Bytes32` result.
  - `:185-186`, `:278`: the bytes cross as `Bytes32`; secrecy still rests on row 7f and `keyix`'s choice of callee.
  - `:206-209`, `:216-219`: T1 and T2 read through `b32-bytes` of `key-bytes`; those fixtures import the sponge.
  - `:210-213`, `:313-317`: T2's and T9's parents through `bytes32-of`; pinned bytes unchanged.
  - `:264`: `(rk (rb Bytes32) (1 rl RTok))`.
  - `:282-283`: C10 gains a twin, a def from `(Ratchet i)` alone to `Bytes32`, named.
  - `:485-490`: `Bytes32` holds every root, node, chain and leaf at 32 B; a root of another length is refused by `bytes32-of` before `with-root`; a forged `b32` loads until `N54`.
  - `:540-541`, `:610-614`, `:652-653`: answered by CP-104.
  - a row for check 13 (§10 item 6) with its mutant.
- `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md`:
  - `:213`: `K` is `key-bytes`' `Bytes32`, passed to `derive` with no parse; the block is read through `b32-bytes`.
  - `:883`: `crypto/keyak` reads `(Key i)` through `key-bytes` and `b32-bytes` and hands the bytes to the core.
- `docs/elements/specs/E246-one-time-key-key-material-SPEC.md`:
  - `:155-156`: `crypto/otk` also imports `crypto/keccak-sponge`, for `b32-bytes`.
  - `:269-271`: `otk-derive` reads `b32-bytes` of `key-bytes`; its compare at `n` stays.
  - `:229-232`, the line `E414` owes there: `otk-chacha0` builds `ChaKey` from `b32-bytes` of `key-bytes`.

**Prior art.** §10's pins carry it: Cryptol's `[n]` (HXCRYPTOL:31,
:336-337) and Jasmin's sized arrays (JASMINCCS:1336-1339) put the width in
the type, and this tree's in-tree form for a frozen byte string is `E246`'s
kept constructor behind a total parse. The order and the keep are this
tree's own build questions, and no query ran.

**Verdict: PASS**, eight fixes, no FLAG. The element is minted (`E216`), so
nothing mints and the status stays `audited`. Next: the five SPEC revisits
from the list above, `E206` first, since `E214` step 1b and `E216` rest on
its step 0.
