---
row: crypto-primitives/K11
arc: crypto-primitives
title: the combiner: how two shared secrets become one ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627`.** The problem is one key that holds while any one of its inputs holds, where the inputs come from different solves: an in-person seed, shares over disjoint routes, a PAKE, the KEM. The published solve is the hybrid combiner, a post-quantum secret beside a classical one, and the classical half falls to Shor, `.planning/CRYPTO-MODEL.md:45`, so a hybrid hedges only a classical break of the KEM. Candidates: a KDF over every input and the transcripts that produced them under `K23`'s domain, which assumes the KDF is a PRF; XOR of the inputs, which assumes each is independent and fixed before any other is seen; and the published KEM combiners, which bind the ciphertext into the derivation, from memory and unpinned. It is linked only where two seam solves meet, and each such meeting arranges published formulas and owes its own evidence, `records/author-calls.md:621`. Research owed: `KS7`.
kind: law
origin: new
req: 1, 4, 6, 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K11: the combiner

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**NEEDS-AUTHOR, carried out of this run (§5 Q1, Q2):**

1. *What the combiner binds, and whether any classical leg is built.* This is
   the registered `records/author-calls.md:659`, `unreviewed`. This design does
   not answer it. The shape chosen in §5 holds under each of its three options,
   and only the set of input arms differs, so the element waits on `:659` for
   that set.
2. *Whether a combined key's rung is the strongest of its inputs' rungs, which
   is the "holds while any one holds" claim, or the weakest, which is
   `records/author-calls.md:616`'s rule that a composition takes the weaker.*
   No row exists for this. One is owed in [[records/author-calls]]. This run's
   write surface is this file alone, so the row is not written.

## 1. The obligation

- **The row:** where two or more of the tree's ways of reaching a shared secret
  meet, one 256-bit key comes out. That key stays pseudorandom to an attacker
  who breaks, holds or chooses every input but one. The ways are an in-person
  seed, shares over disjoint routes (`K40`), a brokered key (`K41`), a PAKE
  (`K12`) and the KEM (`K10`). The key also binds the transcript that produced
  each input, so a swapped ciphertext or message changes the key.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:162`), *"A keyed module's output is
  indexed by the key and the context that produced it"*. The combined key is
  such an output. It also serves requirement 4 (`:135`), since the key is a
  deterministic function of its inputs; requirement 6 (`:142`), since no input
  slot names a party; and requirement 1 (`:98`), since a translation is owed
  before the module.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04 against the working tree.

- **Bank:** none. No bank in `docs/banks/INDEX.md:25-37` names a combiner, a
  shared secret or key derivation. A grep for those words over
  `docs/banks/*.md` matches only `docs/banks/unit.md:171`, `:347` and `:352`,
  and there "combiner" means an agent-pipeline authority. `K41`'s design found
  the same gap and owes a key-distribution bank shared with `K40`, `K42` and
  `K50` (`docs/arcs/parts/crypto-primitives-K41.md:46-56`, `:322-323`). This
  row joins that owed bank. This run builds no bank, because its write surface
  is this file.

### The pins

| what is pinned | where | bears on |
|---|---|---|
| XOR of the keys holds against a passive adversary only, and one decapsulation query breaks it once a ciphertext can be swapped, even with every input secure (GHP18KEMC:410, :441; BBFGS19HYB:667, :670) | `records/findings.md:4120` (FD-120 §1) | refuses Shape B |
| XOR fed as the key of a standard-model PRF falls to a related-key attack (GHP18KEMC:458, :101) | `records/findings.md:4120` | refuses Shape B |
| GHP's random-oracle combiner hashes every key and every ciphertext, `K = H(k1, …, kn, c1, …, cn)` (GHP18KEMC:87). The standard-model notion is the split-key PRF, random while one key component is uniform and the others are known or chosen (GHP18KEMC:586-587) | `records/findings.md:4122` (FD-120 §2) | Shape A's form and its assumption |
| Bindel's dual-PRF and XOR-then-MAC combiners. A transcript MAC can stand in for binding the ciphertexts (BBFGS19HYB:612, :686, :745) | `records/findings.md:4122` | Shape D |
| TLS hybrid needs fixed-length inputs or an injective encoding (TLSHYBRID16:847) | `records/findings.md:4122` | input framing |
| X-Wing drops ML-KEM's ciphertext, a step justified by a property of ML-KEM alone (XWING24:209, :213, :37). The omission attack is the swap (XWING24:188, :203) | `records/findings.md:4122` | why every transcript is bound |
| HPKE PSK mode is the nearest precedent for a brokered key beside a KEM secret, with secrecy while both are not compromised (RFC9180HPKE:627, :625, :1320). It refuses a low-entropy input (RFC9180HPKE:1574) | `records/findings.md:4124` (FD-120 §3) | Shape C; no password input arm |
| No pinned source treats a brokered key, a PAKE output or disjoint-route shares as a combiner input. Whether SHAKE256 under `E216`'s framing is a split-key PRF is the session's reading, and no pin states it | `records/findings.md:4126` (FD-120 §4) | research owed, §5 Q7 |

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the permutation, step 1 of 5 (the constant generators) | `lib/crypto/keccak-p.chiral`; `docs/definitions/status-ledger.md:227` | IMPLEMENTED (step 1 only) | E205's gate, phase 38 |
| SHAKE256 at 24 rounds as the one unkeyed instance. `derive` absorbs a label, **one** key from custody, a context and a length in one block | `docs/elements/catalog.md:655`, `docs/elements/ledger.md:477` (E206); `docs/elements/specs/E206-keccak-sponge-SPEC.md:184-197` | DESIGNED, specced; `derive` waits on `K36` and on `records/author-calls.md:675` | nothing |
| the one-block bound: label, context and length at 103 B or less beside one 32 B key, at a 136 B rate | `docs/arcs/parts/crypto-primitives-K4.md:146-149` | DESIGNED | E206 step 5 |
| the use label: closed sums `DigestUse`, `DeriveUse`, `DuplexUse`, prefix-free, each block 3 to 5 B. `DeriveUse` holds `d-link`, `d-route`, `d-slice` and no combiner arm | `docs/elements/catalog.md:656` (E207); `docs/elements/specs/E207-domain-separator-SPEC.md:96-97`, `:153-154`; `docs/arcs/parts/crypto-primitives-K23.md:164-168`, `:183-185` | DESIGNED, specced | nothing |
| the key-and-context index: a key term branded per opened root, introduced by a callback | `docs/elements/catalog.md:663`, `docs/elements/ledger.md:485` (E214) | DESIGNED, minted | nothing |
| the derivation tree: one SHAKE256 edge per child over label, parent key and framed context. Its law is the keyed sponge as a PRF, one key per edge | `docs/elements/catalog.md:665`, `docs/elements/ledger.md:487` (E216); `docs/arcs/parts/crypto-primitives-K35.md:197-231` | DESIGNED, minted | nothing |
| *"A combined key (`K11`) is a root whose input is several secrets. Neither is an edge."* | `docs/arcs/parts/crypto-primitives-K35.md:257-258` | DESIGNED | settles that the output opens a root |
| `K35`'s order check refuses a commutative combination of two labels | `docs/arcs/parts/crypto-primitives-K35.md:300-302` | DESIGNED | the precedent for this row's order mutant |
| consumer: `K41` Shape B, `KDF(k1, k2, both transcripts)` with the broker holding `k1` outright | `docs/arcs/parts/crypto-primitives-K41.md:179-198`; `records/author-calls.md:721` | design `blocked` | waits on this row |
| consumer: `K12`, whose hybrid with a classical PAKE is deferred to this row | `docs/arcs/parts/crypto-primitives-K12.md:80`, `:249`; `records/author-calls.md:657`, `:706` | design `blocked` | waits on `:659` |
| consumer: `K40`'s recombined key as one input | `docs/arcs/parts/crypto-primitives-K40.md:244-250` | design `blocked` | Shape A chosen there |
| the open call: what the combiner binds, and whether a classical leg is built | `records/author-calls.md:659`; `.planning/CRYPTO-MODEL.md:511` (`C5`) | `unreviewed` | this row |
| one machine: the 12-round duplex for keyed work, 24 rounds for derivation, no second construction | `records/author-calls.md:639` | ruled | every row |
| the rung is a grade, and composition takes the weaker | `records/author-calls.md:616` | ruled | §5 Q2 |
| the module tree: no combiner file under `lib/crypto/`, which holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral` | `lib/crypto/` | absent | — |

## 3. The delta

Four pieces are missing once §2 is subtracted:

1. **A derivation over several keys.** `E206`'s `derive` takes exactly one key
   from custody (`E206-keccak-sponge-SPEC.md:186-188`). `E216`'s law is one
   key per edge. `K35` says outright that a combined key is not an edge
   (`crypto-primitives-K35.md:257-258`). No entry absorbs two keys.
2. **Transcript binding.** No label, field or entry carries the transcript
   that produced an input. FD-120 makes this binding mandatory and not
   optional (`records/findings.md:4129`).
3. **The output as a root.** `E214` opens a root by a callback
   (`catalog.md:663`). Nothing opens one whose input is several keys from
   different solves, and nothing states the rung such a root carries.
4. **The claim's footing.** That SHAKE256, as the sponge frames it, is a
   split-key PRF in each key alone is unpinned (`records/findings.md:4126`).

**Verdict:** a real delta. It is small: one module over E206, E207, E214 and
E216, with two new `E207` arms. No new mathematics enters.

## 4. The shapes

The tree does not settle the shape. `E216` offers a one-key edge, and `K35:257`
excludes the combiner from that edge. FD-120 refuses one candidate and leaves
three.

### Shape A: one multi-key derivation over every input and a transcript digest

- **Form:** `k = SHAKE256(enc(d-combine m) || k_1 || … || k_n || t)`, read to
  256 bits. The pieces:
  - `m` is a closed sum naming the meeting, for example `link+routes` or
    `pake+kem`. It fixes `n`, the order of the slots and each slot's solve kind.
  - each `k_i` is an `E214` key at 256 bits, so every input has a fixed length
    and needs no framing (TLSHYBRID16:847; `crypto-primitives-K23.md:183-185`).
  - `t` is a 64 B digest under a new `DigestUse` arm, `g-transcript`, over the
    `encode_string`-framed transcripts in slot order (`crypto-primitives-K23.md:175`).
  - the output opens a new `E214` root.

  This is GHP's `H(k1, …, kn, c1, …, cn)` (GHP18KEMC:87). The ciphertexts are
  collapsed through a digest at 256-bit collision resistance, which is the
  `K50` strength a binding function takes (`records/author-calls.md:638`).
  Digesting first keeps two inputs in one block: 5 + 32 + 32 + 64 = 133 B
  against the 135 B a block leaves (`crypto-primitives-K4.md:146-149`). This is
  arithmetic on cited figures and is not measured. Three inputs need two
  blocks.
- **Costs:** a second derivation entry beside `E206`'s `derive`, taking `n`
  keys from custody. Two `E207` arms, `d-combine` and `g-transcript`. One
  digest call and one derivation call per meeting at two inputs. The security
  claim rests on the sponge as a split-key PRF, which is unpinned (§3 item 4).
- **Forbids:** combining without transcripts; a commutative combination, since
  slot order is fixed by `m`; a raw byte string as an input; and a
  low-entropy input, since no slot kind is a password and a PAKE enters only
  through its output (RFC9180HPKE:1574). These are all wanted.

### Shape B: XOR the inputs, then one `E216` edge with the transcripts in context

- **Form:** `k = derive(d-combine, k_1 ⊕ … ⊕ k_n, t)`. This fits `E206`'s
  one-key `derive` unchanged.
- **Costs:** none in code. It is **refused by the pins.** XOR-then-PRF falls
  to a related-key attack in the standard model (GHP18KEMC:458, :101). A
  broker who chooses `k1` after seeing route traffic is the case XOR does not
  survive (`records/findings.md:4129`).
- **Forbids:** nothing it should. It admits cancellation between inputs.

### Shape C: HPKE PSK form, one input keys the edge and the others ride in the context

- **Form:** `k = derive(d-combine, k_1, k_2 || t)`, the shape of
  RFC9180HPKE:627 with the PSK as one input.
- **Costs:** `k_2` leaves custody as context bytes. That breaks `E214`'s
  key-type exit and `K35`'s rule that a context holds stage, audience or epoch
  fields (`crypto-primitives-K35.md:261`, `:268`). The two inputs play
  asymmetric roles, which HPKE gets from HMAC's dual-PRF property and which no
  pin states for the sponge.
- **Forbids:** nothing Shape A does not, and it gives up custody to do so.

### Shape D: XOR-then-MAC (Bindel)

- **Form:** XOR the keys, and add a two-key MAC under `K19`'s duplex over every
  transcript (BBFGS19HYB:686, :745).
- **Costs:** a duplex MAC beside the derivation, so two constructions where
  `records/author-calls.md:639` counts constructions as cost. It also keeps
  XOR's related-key exposure for the key itself.
- **Forbids:** transcript swaps, which Shape A forbids at one call.

## 5. The call

- **Chosen: Shape A.** FD-120 finds that every published combiner which holds
  while any input holds runs every key and every ciphertext or transcript
  through one function assumed pseudorandom in each key alone
  (`records/findings.md:4122`, `:4129`). Shape A is that form over the one
  machine `:639` allows, keeping every input in custody. Shape B is refused by
  the pins. Shape C gives up custody for no gain. Shape D adds a construction.
  Shape A holds under each option of `:659`, and only its arm set moves:
  - under (a), no classical arm;
  - under (b), an X25519 arm whose ciphertext and public key enter `t`, as in
    X-Wing (XWING24:209-213), where ML-KEM's own ciphertext may be dropped only
    on ML-KEM's own property;
  - under (c), a second post-quantum KEM arm.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which inputs the combiner admits: whether a classical leg is built, and what it binds beside the post-quantum KEM | NEEDS-AUTHOR | `records/author-calls.md:659`, already registered and `unreviewed`. Cited, not answered. Fixes `m`'s arm set and nothing else in the shape |
| 2 | The combined key's rung: the strongest input's rung (the any-holds claim, resting on Q7's reading) or the weakest (`records/author-calls.md:616`, composition takes the weaker) | NEEDS-AUTHOR | `:616` rules composition generally. A combiner is an "either holds" composition, and `:721`'s option (b) means something only if the strongest rung carries. Row owed in [[records/author-calls]], not written by this run |
| 3 | XOR as the combination | RESOLVED: refused | `records/findings.md:4120` (FD-120 §1) |
| 4 | Whether transcripts are bound | RESOLVED: always, as a 64 B digest under `g-transcript` | `records/findings.md:4122`, `:4129`; strength from `records/author-calls.md:638` |
| 5 | Input lengths and framing | RESOLVED: every key at 256 bits, unframed; transcripts framed by `encode_string` | TLSHYBRID16:847; `crypto-primitives-K23.md:175`, `:183-185` |
| 6 | Whether the output is an `E216` edge or a new root | RESOLVED: a new `E214` root | `crypto-primitives-K35.md:257-258`; `catalog.md:663` |
| 7 | Whether SHAKE256 under this framing is a split-key PRF | owed research (`K11-R1`), the open residue of `KS7` (`docs/arcs/crypto-primitives-arc.md:584`) | `records/findings.md:4126`. The session's reading: the flat sponge claim makes the sponge indifferentiable from a random oracle (KECCAKREF:256-261, as `K35`'s C2 cites), and GHP's combiner is proved in the random-oracle model (GHP18KEMC:87). No pin states that composition |
| 8 | Brokered key and disjoint-route shares as inputs, which no source treats | owed research (`K11-R1`), shared with `K41` Shape B | `records/findings.md:4126`, `:4129` |
| 9 | Position class (requirement 7) | RESOLVED: per pairing or per ceremony. The module makes sponge calls only, with no public-key call | `docs/arcs/crypto-primitives-arc.md:145`; `.planning/REACH-MODEL.md` §11 |
| 10 | Whole-transcript streaming against digest-first | RESOLVED: digest-first, with one-shot `digest` per transcript batch | streaming entries wait on `records/author-calls.md:675` (`E206-keccak-sponge-SPEC.md:69`) |

## 6. The mint packet

- **Elements:** one. The derivation entry, the two `E207` arms, the meeting
  sum and the root introduction constrain each other, since the arm fixes the
  slot count and the slot count fixes the block bound. **The mint waits on
  Q1 and Q2.**
- **Band:** `UNASSIGNED`. The arc reserves none.
- **Catalog row:**
  `| E<NN> | **The combiner: one key that holds while any one of its inputs holds.** One SHAKE256 derivation at 24 rounds over a d-combine label naming the meeting, every input key at 256 bits in the meeting's slot order, and a 64 B g-transcript digest of every input's framed transcript. The output opens a new E214 root. XOR and a commutative combination are refused, a transcript is never omitted, and no slot takes a password. The input arm set is records/author-calls.md:659's; the output's rung is the author call Q2 owes. The claim rests on the sponge as a split-key PRF, research K11-R1. | law | OURS | Not built | GHP KEM combiners, GHP18KEMC:87, :586-587; Bindel et al. BBFGS19HYB; X-Wing XWING24; HPKE PSK RFC9180HPKE:627 | SH |`
- **Ledger row:**
  `| E<NN> | combine | design | the combiner: the meeting sum and its d-combine arm, g-transcript, a multi-key derive over E206 at two inputs in one block, the new E214 root, and the gate's swap, order and XOR mutants | E206, E207, E214, E216 | SH |`
- **The gate it will owe:**
  1. a known-answer row equal to SHAKE256 of the encoded input;
  2. changing any one key or any one transcript changes the output.
     Mutants: a transcript dropped, which is X-Wing's omission without its
     property; a key dropped;
  3. swapping two slots changes the output. Mutants: XOR of the keys; a
     commutative combination (`crypto-primitives-K35.md:300-302`);
  4. a negative compile row: a raw `Bytes` input refused in place of an
     `E214` key;
  5. one permutation call for the derivation at two inputs.
- **Size:** one new file, `lib/crypto/combine.chiral`, about 50 lines. Two arms
  in `E207`'s sums, about 6 lines. A gate of about 90 lines and one
  `run_phase` line. The estimate is scaled from `K41`'s 80-line module
  estimate (`crypto-primitives-K41.md:312-320`). All figures `unmeasured`.
- **Waits on:** Q1, Q2; `E206` step 5 and its multi-key sibling; `E207`,
  `E214` and `E216` built.
- **Rows this run would add, and did not:**
  - `records/author-calls.md`: Q2;
  - the arc: a translation row for GHP's combiner under requirement 1;
  - the shared key-distribution bank `K41` owes.
- **Research owed:** `K11-R1`, either a pin that a sponge or a random oracle
  over `(label, k_1, …, k_n, t)` is a split-key PRF with one key uniform and
  the others chosen, or that GHP's random-oracle proof (GHP18KEMC §4) carries
  through the flat sponge claim. It must cover a broker who holds one input
  outright. Not pinned: the IETF X-Wing draft, draft-ietf-cfrg-hybrid-kems,
  and any combiner paper after 2024 (`records/findings.md:4126`).
- **Related:** [[arcs/crypto-primitives-arc]] rows `K10`, `K12`, `K23`, `K35`,
  `K36`, `K40`, `K41`; `E206`, `E207`, `E214`, `E216`; [[records/findings]]
  FD-120; [[records/author-calls]] `:616`, `:639`, `:659`, `:706`, `:721`.

Every `E#` named here is already minted.
