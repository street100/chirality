---
row: crypto-primitives/K35
arc: crypto-primitives
title: the derivation hierarchy: keys descend from one seed so that a child reveals nothing about a sibling or a parent, which is what makes `.planning/RUNG2-MICROVM-MAP.md:263`'s per-stage independent keys multiply across boot stages instead of adding. `.planning/CRYPTO-TRANSLATION.md:569` names it one of four things that must hold now for the deferred layer above to land without rework, and no row carried it. The boundary against two rows that neighbour it: `K18` says a deterministic derivation replaces an entropy draw, `K23` says how a domain is encoded, and neither states the independence property or the shape of the tree
kind: law
origin: new
req: 4, 6, 8
status: draft
updated: 2026-11-22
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
| `derive`: label, key, context, length absorbed in one block of at most 103 B for label and context | `docs/arcs/parts/crypto-primitives-K4.md:145-149`, `:251` | `E206` design, `blocked` on `records/author-calls.md:675` | nothing |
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
  parallel generator does not" provide forward security, "the serial one does".
  In `KeyIx` a step is a fresh root opening, since a run-time count of steps has
  no static path.
- **Costs:** the row asks for sibling and parent independence, which the
  parallel form already gives; forward security is a further property no arc
  row or design asks for, and `.planning/RUNG2-MICROVM-MAP.md:263` derives each
  stage's key from the register, in parallel.
- **Forbids:** a later stage recovering an earlier stage's key.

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
  as one.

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
   (KECCAKREF:256-261). ⚑ *2026-11-22, CP-89: `derive` is key-free, label, key bytes and context in, `Bytes` out, in `crypto/keccak-sponge`; `derive-node` and `derive-key` in `crypto/keyix` read the parent's bytes and wrap the result (§7 item 2).*
3. **C3, distinct inputs per parent.** Under one parent no two children share
   `(u, x)`, a `Node` child and a `Key` child counted alike, so each label yields one kind (the edge table's last column but one). `E207`'s encoding is prefix-free (`docs/arcs/parts/crypto-primitives-K23.md:164-168`),
   so distinct pairs give distinct inputs, and SPONGEFUNCS:569-572 makes them
   independent functions. The label sits ahead of the key, which departs from
   SPONGEFUNCS:592's two placements; it is a fixed public prefix, so by the same
   lines `RO(enc(u) || K || x)` is `RO_u(K || x)`, the key-first form of SPONGEFUNCS:2786 and :2792, and SPONGEFUNCS:577 fixes "the ﬁrst part of the input to a namespace name" in the same way. No pin states the composition; each step is pinned, in the random-oracle model, and reaches the sponge through SPONGEFUNCS:2802-2810 and C2.
4. **C4, one construction per key.** A node that derives is never a keyed
   module's key, and a leaf never derives (Shape B). ⚑ *2026-11-22, CP-89: "derives" means yields a child `Node` or `Key`. `E244`'s commitment block, `derive(d-commit, K, enc(u) ‖ v)` under `records/author-calls.md:701`, reads a leaf's bytes through `key-bytes` and yields `Bytes`, never a key, so it is no edge (§7 item 3).*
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
| stage | the device root, register-held | stage key | `d-stage s`, new; `s` a field from the boot chain's stage set | none | `Key` | `.planning/RUNG2-MICROVM-MAP.md:263` |
| link | a pairing output, a root | link key | `d-link` | none | `Node` under `K30`'s R2, `Key` otherwise | `docs/arcs/parts/crypto-primitives-K23.md:183` |
| route | a ceremony output, a root | route key | `d-route` | none | `Key` until a row hangs children from it | `:184` |
| slice | the envelope's key, `R12` | slice key | `d-slice a` | none | `Key` | `:185` |
| epoch | the link key | epoch key | `d-epoch`, new | the 16 B epoch | `Key` | `docs/arcs/parts/crypto-primitives-K30.md:197-201`; only if R2 is ruled | ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.*
| duplex use | any `Node` whose leaf keys `K19`'s duplex | the duplex key | one arm per use, `K19`'s | none | `Key` | `docs/arcs/parts/crypto-primitives-K23.md:230-231` | ⚑ *2026-11-22, CP-89: `K19` took P3, the label inside the duplex as each output's `DuplexUse` index (`docs/arcs/parts/crypto-primitives-K19.md:250`), so no `DeriveUse` arm per use exists and this row adds no edge; the duplex key is a `Key` under `d-link`, `d-route` or `d-epoch`.*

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
| 6 | The stage field's closed set | owed, unrostered | the boot chain's stages; no row of this arc holds them |
| 7 | The epoch edge | DEFERRED(`K30`) | `K30`'s question 2, NEEDS-AUTHOR at `docs/arcs/parts/crypto-primitives-K30.md:275`. This row places the edge under either answer and leans on neither | ⚑ *2026-10-15, CP-72: `records/author-calls.md:682` is ruled (R2 for a wire session), so `d-epoch` lands in E207 step 1; `d-stage s` stays held until a row owns the boot chain's stage set.*
| 8 | The root's min-entropy and draw | the draw DEFERRED(`E215`, `docs/arcs/crypto-primitives-arc.md:219`); the floor stated here | the law's 256 bits is this row's statement. `E215`'s design (`docs/arcs/parts/crypto-primitives-K18.md`) states no min-entropy and no root length, measured by grep on 2026-10-04, so a draw meeting the floor is owed by a revisit of `E215`. ⚑ **AMENDED 2026-10-04 against FD-98.** That revisit is CP-27 and CP-30: `E215`'s law 4 (`docs/arcs/parts/crypto-primitives-K18.md:294`) fixes the root at 32 B and states the kernel conditions under which it meets the floor, and the target declares them to `K13`. C1 cites them, and LIM-26 bounds the root at 136 bits under another process's early read |
| 9 | Where a root opens, and as which record | DEFERRED(`key-custody/KC17`) | `E214`'s question 8 already puts it there (`docs/arcs/parts/crypto-primitives-K36.md:242`); this row adds that it opens as a `Node` |
| 10 | Serial edges, for forward security | question for the author, open at `records/author-calls.md:684` | Shape C. Forward security is a property no row asks for, and the tree derives stage keys in parallel (`.planning/RUNG2-MICROVM-MAP.md:263`). Adding it later is a fresh root per step and changes neither the law nor `KeyIx`, so this row ships complete without it | ⚑ *2026-11-22, CP-89: `:684` is `ruled`, 2026-10-14, option (b): serial edges where a profile names them, boot stages first, offered as a named operation a program calls. This design does not yet carry that operation; §7 item 5.*
| 11 | Requirement 7's per-layer cost | finding, for a revisit | `docs/arcs/crypto-primitives-arc.md:161` prices deriving the key below "at the keyed round count", against 24 rounds for key derivation at `records/author-calls.md:639` and `docs/translations/keccak-sponge.md:131`. A derivation at 12 rounds breaks C2 |

No NEEDS-AUTHOR question opens on this row's shape. Question 10 is an
extension, put to the author as a question.

## 6. The mint packet

- **Elements:** one. The law, the edges and the node's use constrain each
  other: C4 is what Shape B's two records enforce, and the edges are where C3
  holds, so a split leaves the law with no carrier.
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`).
- **Catalog row:**
  `| E<NN> | **The derivation hierarchy: a key held by an attacker reveals nothing about a key outside its subtree.** Each edge is one SHAKE256 call at capacity 512 over label, parent key and framed context; under one parent no two children share a label and context; a node that derives is a Node and never keys a keyed module, and a leaf is E214's Key and never derives, both indexed by E214's KeyIx path. A closed-set instance field rides in the label and a run-time one in the context. The bound is the keyed sponge's PRF bound summed over the tree's nodes, under the flat sponge claim; the case of held inner nodes is cited once pinned. | law | OURS | Not built | keyed sponge as PRF, SPONGEFUNCS §3.1.2 and §6.6.3; tree-based re-keying, Abdalla and Bellare, FARFREKEY Theorem 3.1 | SH |`
- **Ledger row:**
  `| E<NN> | keytree | design | the derivation hierarchy: Node beside E214's Key over one KeyIx path, derive-node and derive-key, the edge table, the d-stage and d-epoch arms, the context-field rule, and the five conditions with their gate | E206, E207, E214 | SH |`
- **The gate**, one phase, each check with the mutant it convicts:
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
  the held-inner-node bound; `E208` for the gate's floor. ⚑ *2026-11-22, CP-89: PRB-113 FIXED by `E242`; GAP-29's sites lower on the released binary (probe t3, exit 247) and the wait moves to `E243`'s gate (phase 46) landing; `E206` step 5's `derive` is key-free over `Bytes` (§7 item 2).*
- **Size:** S to M. About 40 lines in `lib/crypto/` beside `E214`'s module (the
  `Node` record and two derivations), by P1's head at about 12 lines; ⚑ *2026-11-22, CP-89: in `E214`'s own file, `lib/crypto/keyix.chiral` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:96`, `:178-179`).* two arms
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
    first, is serial for forward security, since registered at `records/author-calls.md:684`;
  - a `revisit` of requirement 7 at `docs/arcs/crypto-primitives-arc.md:161`
    against `records/author-calls.md:639` (question 11);
  - a `revisit` of `E207`'s SPEC for `d-stage s` and `d-epoch`;
  - a `revisit` of `E214` for consistency: its `derive` from `(Key i)`
    (`docs/arcs/parts/crypto-primitives-K36.md:77-78`) reads from `(Node i)`,
    and its gate check 3's mutant reads the same way; its `seal` and `open`
    are unchanged; ⚑ *2026-11-22, CP-89: done; the `E214` SPEC's `with-root` hands a `(Node i)` and its M3 reads `derive-key` from `(Node i)` (`E214` SPEC `:184`, `:229`).*
  - a condition on `key-custody/KC17`: the opened root is a `Node`;
  - a condition on `K19`: a parent never keys the duplex (question 3);
  - an owner for the boot chain's stage set (question 6). ⚑ *2026-11-22, CP-89: still unrostered; one row is owed, in `key-custody` beside `KC88` (§7 item 3).*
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
   `(data Node ((i KeyIx)) (node (nb Bytes)))`, `node` kept, its field
   `Key`'s field type, which `KC17` replaces for both.

2. **The import direction.** `crypto/keccak-sponge` holds the SHAKE256 call as
   a key-free `derive`: a `DeriveUse`, the parent's bytes and the context in,
   `derive-bits u / 8` bytes out, 32 B for every arm. `crypto/keyix` imports
   `crypto/keccak-sponge`; the sponge imports no `keyix`. `derive-node` and
   `derive-key` each case the parent in `keyix`, make one call, and build the
   child at `(kd i d)` in `keyix`. The rules in force decide it:
   - **The child's constructor.** `N54` keeps `node` and `key` in `keyix`, so
     only `keyix` builds a child. A keyed signature in the sponge or in a third
     module returning a `Node` or `Key` builds nothing without the friend form
     `K36` refuses, so `derive-node` and `derive-key` are `keyix`'s under
     every answer.
   - **The parent's bytes.** `key-bytes` is the key's one reader, and `E214`
     step 5 counts exactly one def in `keyix` from a key alone to `Bytes`,
     where a key is `Key` or `Node` (`E214` SPEC `:264`, `:272-273`). An
     opaque byte view of a `Node` for the sponge is a second reader: the
     census names it, and a module exports every def by kind
     (`lib/module/loader.chiral:198-206`) with no list on `keyix`, so it hands
     every node's bytes to every `keyix` importer, product code among them,
     and with them every descendant. A third module is no better: it can
     neither read a node nor build a child.
   - **The census lines.** The sponge's extent names no key (`Bytes` is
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
   the sponge's `derive` they yield `Bytes`, never a key. Product code can
   call that `derive` over bytes it already holds and gains no key. The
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
   `Bytes` out (C4's mark). The duplex-use row adds no arm, since `K19` took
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
   field is `Bytes`.

5. **Consumers.** `E215` step 6's surface (`DeriveUse`, 32 B, `Node`, `:328`)
   agrees with item 2, a key reached through `derive-key` and `derive`'s
   result read as `Bytes` inside `keyix`. **A ratchet** is Shape C's serial
   edge. This design does not carry it: question 10 read open, and
   `records/author-calls.md:684` is ruled (b), serial edges where a profile
   names them, boot stages first, as a named operation a program calls. It is
   this design's to add, and no other row's. It adds without moving the law
   or `KeyIx`: a run-time step count has no static path (`:175-176`), so a
   step hands the successor to a callback generic in a fresh brand,
   `with-root`'s form, names `kr`, and sits in `keyix` by item 1. Its label,
   the old node's shredding, the profile that names an edge serial, the stage
   edge's shape at `:238` and `K63`'s record are the revisit of this design
   against `:684`. `:829` is not answered here; the operation exists under
   either answer. **The root.** A root here is the top of one tree, opened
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
