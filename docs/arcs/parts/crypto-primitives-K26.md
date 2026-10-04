---
row: crypto-primitives/K26
arc: crypto-primitives
title: the wide-block payload cipher, a length-preserving strong pseudorandom permutation over the whole payload, keyed under the one keyed mode
kind: primitive
origin: new
req: 2, 7
status: blocked
needs-author: [Q1]
updated: 2026-10-04
---

# crypto-primitives/K26: the wide-block payload cipher

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row's full text is the cell at `docs/arcs/crypto-primitives-arc.md:227`.

## 1. The obligation

- **The row:** a payload of fixed length is enciphered by a tweakable,
  length-preserving strong pseudorandom permutation, keyed under the stack's one
  keyed mode, so a hop's peel changes every payload bit and a modified payload
  deciphers to noise in full. It adds no byte, no nonce and no tag to the
  payload, and it claims no integrity: a modification is garbled, never detected
  (`records/findings.md` FD-111, `:3919`; FD-122, `:4148`, "none of these modes
  gives integrity").
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], "The permutation
  is a family parameterized only where the mathematics is"
  (`docs/arcs/crypto-primitives-arc.md:102`), read as the row's `req` cell reads
  it: a mode over the one permutation, taking no parameter the published object
  lacks. Requirement 7, "Every primitive carries its position on the path, and no
  asymmetric operation is reachable from a per-hop or per-parcel position"
  (`:145`), whose amendment names this row as the per-hop payload pass: *"§9's
  bitwise unlinkability at `:463` needs that peel as a wide-block pass over the
  fixed payload, `K26`"* (`:161`). Requirement 8 (`:162`) reaches it as a keyed
  output (`:307`, *"`K26`'s wide-block cipher"* in the list of twelve), and
  requirement 1 (`:98`) puts a translation before the module.
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is
  chirality's own, post-quantum, with the configuration derived from the
  target"* (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** no bank names a cipher, a wide-block mode or a payload peel.
  `docs/banks/INDEX.md` lists thirteen banks, and a grep for `cipher` and
  `crypto` across `docs/banks/` hits only `memory.md:213` (RAM holding
  ciphertext) and `module.md:51` (crypto as a topic), neither of them this
  concept. No bank is built here, on the precedent of
  `docs/arcs/parts/crypto-primitives-K44.md` §2: the concept is one mode inside
  the crypto lane, and its shards are the carriers and rows in the tables below.

### The published object, FD-122 re-verified at its pins

| what | where |
|---|---|
| over a keyed duplex no wide-block cipher is published; the word "duplex" occurs in none of the deck-mode, HCTR2 or AEZ sources | `records/findings.md:4148`, its §4 |
| double-decker is *"a four-round Feistel network on two arbitrarily"* large branches, *"where the middle two rounds call deck functions and the first and"* last a keyed hash | GDM22WBC:9-10 |
| it is *"a direct generalization of Farfalle-WBC"* | GDM22WBC:8 |
| the deck function is any keyed function of two arbitrarily long strings read at an offset, held to a PRF notion | GDM22WBC:301, :303-316 |
| one key with domain separation may replace the two deck keys | GDM22WBC:674-675 |
| the outer branches are `n` bits, `n ⩽ split(|P|) ⩽ |P| − n`, so the payload is at least `2n` | GDM22WBC:683-688 |
| docked-double-decker drops branch `V_L` and moves the bulk into the hash, so the deck inputs are fixed length | GDM22WBC:689-699 |
| the bound: twice the sum of the deck PRF advantage and the hash's bkh advantage, plus per tweak a `q_W²·2^-2n` term | GDM22WBC:14, :704-716 |
| bkh advantage equals the probability of a collision in `H_K(X) ⊕ Δ` over the query list; the hash need not be XOR-universal | GDM22WBC:437-445, :18, :105 |
| cost in processed plus generated bits: double-decker `N + 2n` hash, `2N` deck; docked `2N` hash, `N + 2n` deck; both inverse-free | GDM22WBC:214-217, :231-232 |
| no extra pass over the bulk and no birthday cap from a block-cipher branch | GDM22WBC:186-189 |
| four Luby-Rackoff rounds give a strong PRP, at `n/2`-bit security in the branch size | GDM22WBC:237, :247 |
| ppHCTR+ over a public permutation is birthday-bound and needs the inverse | CDK21PPTES:150, :2082 |
| the one measured wide-block price over Keccak-p is Kravatte-WBC, 2.17 and 1.28 cycles per byte | `.planning/ENCRYPTION-MAP.md:341` |
| Sphinx peels its payload with a PRP over the whole message, and a stream peel fell to tagging attacks | SPHINXOAK09:219-222, :320-339; OUTFOX25:34-36, :64-66 |

### The PRF reading the deck slot needs

| what | where |
|---|---|
| the full-state keyed duplex is bounded against an ideal extendable input function, a random oracle on the path | FSKDUPLEX:165-166, :438-450 |
| the full-state keyed sponge is a PRF, Theorem 6, with a repeatable IV | DUPLEXUNDERSTAND:1548-1556, :1602-1612 |
| a fixed nonce per key sits inside Keyak's misuse case and the keyed-sponge PRF bound | `records/findings.md:3695` (FD-99) |
| Keyak targets 128-bit strength by `c = 256` | KEYAKV2:1049 |

**What this measures.** The PRF bound is pinned for the keyed sponge and the
keyed duplex. A deck function also takes two strings and reads its output at an
offset (GDM22WBC:303-308), and no pin states that the keyed duplex over an
injective encoding of the two strings meets that notion, or that a PRF of `n`
bits out is bkh-secure at `q_W = 1`. Both are the session's reading. Lemma 2
makes the second a collision count (GDM22WBC:437-445), and the first rests on
FSKS Theorem 6 plus E207's prefix-free framing. FD-122 states the same gap:
*"its proof would be owed to `K26`'s design"* (`records/findings.md:4148`, its
element field).

### The rows and shards it builds on

| what exists | where | rung | reached by |
|---|---|---|---|
| Keccak-p[1600, nr], step 1 of 5: ρ and ι generators | `lib/crypto/keccak-p.chiral:25-61`; `docs/definitions/status-ledger.md:227` | IMPLEMENTED, steps 2 to 5 unbuilt | nothing in the product |
| E206, the sponge at 24 rounds | `docs/elements/ledger.md:477` | DESIGNED | — |
| E207, the use label: `DuplexUse` with `x-seal`, `x-tag`, `x-keystream`, `x-wrap`, no wide-block arm | `docs/elements/specs/E207-domain-separator-SPEC.md:97-98` | DESIGNED | — |
| E214, the key-and-context index, `DuplexUse` as domain index | `docs/elements/catalog.md:663` | DESIGNED | — |
| E216, the derivation tree that gives a per-hop key | `docs/elements/catalog.md:665` | DESIGNED | — |
| `K19`, the 12-round keyed duplex, the deck function this mode would call | `docs/arcs/crypto-primitives-arc.md:220` | `open`, `unminted` | — |
| `K47`, per-hop key from route key and nonce on a ceremonial route | `docs/arcs/crypto-primitives-arc.md:703`; `.planning/ENCRYPTION-MAP.md:66` (W3) | `designed` | — |
| the one built stream cipher, ChaCha20, a 64-byte block walk | `lib/crypto/chacha.chiral:142-163` | IMPLEMENTED, phase 31 | not this mode: a stream peel is malleable |
| the ruling: one permutation and one keyed mode; Farfalle only on a measured serial need | `records/author-calls.md:639` | ruled | — |
| the payload's fixed sizes: 2048 B LAN, 1024 B tether, 256 B radio | `.planning/REACH-MODEL.md:630-633` | design | — |
| the hop's peel: per packet, 1 symmetric, nothing added | `.planning/REACH-MODEL.md:594`; `.planning/ENCRYPTION-MAP.md:68` (W4, key 256, no tag) | design | — |

### Consumers

| consumer | where | what it asks of this row |
|---|---|---|
| the hop's payload peel, unlinkable routes only | `docs/arcs/crypto-primitives-arc.md:161`; `.planning/REACH-MODEL.md:463`, `:594` | the per-hop pass |
| the layered seal's free space and metadata, Shape D | `docs/arcs/parts/crypto-primitives-K64.md:248-258`, `:291` | a tweaked pass by place, deferred to this row |
| the password manager's vault at rest | `docs/goals/password-manager.md:71-75` | `K19` or `K26` as the sealing format |
| bug class: data read in transit or in storage | `docs/definitions/bug-classes.md:502` | names `K26` beside `K19` |
| size-class padding | `docs/arcs/crypto-primitives-arc.md:818` | *"`K26` fixes one payload size"* |

## 3. The delta

Nothing in the tree enciphers a payload length-preservingly. Missing, once §2
is subtracted:

1. **A construction.** No published mode runs over a keyed duplex (FD-122 §4).
   The nearest published mode, double-decker, is generic in its deck function
   and keyed hash, so the gap is an instance: the 12-round duplex placed in both
   slots, with the PRF and bkh reading of §2 proved for it.
2. **The proof of that reading.** It is owed to this row (FD-122), and no
   research row carries it. `KM1` is answered and closed by FD-122.
3. **A ruling on whether the instance is the one keyed mode.** `:639` admits one
   keyed mode and returns Farfalle only on a measured serial need. A mode
   layered over the duplex adds a construction and no primitive. No ruling says
   which way that counts, and the author's *"small counts constructions"* reading
   at `:639` is what puts the question.
4. **Its carriers:** a `DuplexUse` arm in E207 for the peel, a tweak encoding,
   and its index under E214.
5. **Its module and gate**, behind `K19`'s module, which does not exist.

**Verdict:** a real delta. The construction, its proof and its module are
unbuilt, and the shape needs an author ruling before it mints.

## 4. The shapes

The tree does not settle the shape. `:639` rules the permutation and the keyed
mode, and FD-122 reports four published forms, none over a duplex.

### Shape A: double-decker over the 12-round duplex

- **Form:** GDM22WBC's four-round Feistel (`:8-10`, `:676-688`). The outer
  rounds are a keyed hash and the middle two a deck function. Both are the
  12-round keyed duplex, separated by a `DuplexUse` label (one key with domain
  separation, `:674-675`). The hash absorbs a branch and squeezes `n` bits. The
  deck absorbs the tweak and a branch and squeezes the other branch's length.
  The tweak is the label and the packet's counter, so each tweak sees one query
  (`q_W = 1`). `n = 128` bits, the strength `c = 256` sets (KEYAKV2:1049), so the
  payload floor is 32 B, below the 256 B radio payload.
- **Costs:** `N + 2n` bits hashed and `2N` generated in deck calls
  (GDM22WBC:231), about three duplex passes over the payload at 12 rounds. No
  cycles-per-byte figure exists for it (FD-122). It is inverse-free, so
  Keccak-p's inverse stays test-side (`records/author-calls.md:674`). The proof
  of §2's reading is owed before it gates. A `DuplexUse` arm in E207.
- **Forbids:** a second permutation and a second keyed construction at the
  primitive level, which `:639` wants forbidden. It also forbids a published
  instance to cite: the bound is the paper's and the instance is the tree's.

### Shape A′: docked-double-decker over the 12-round duplex

- **Form:** as A, with branch `V_L` removed and the bulk moved into the hash, so
  the deck inputs are fixed length (GDM22WBC:689-699).
- **Costs:** `2N` hashed and `N + 2n` generated (GDM22WBC:232). Over one duplex,
  absorbing and squeezing a block each take one call at the 168 B rate, so the
  pass count matches A. It is one step further from Farfalle-WBC, the only
  measured relative.
- **Forbids:** the same as A.

### Shape B: four-round Luby-Rackoff, the duplex as every round function

- **Form:** a balanced Feistel with no hash rounds, every round a PRF call
  (GDM22WBC:237).
- **Costs:** four full-length rounds against A's `N + 2n` and `2N`. Its bound
  rests on Luby and Rackoff 1988, which is unpinned (FD-122 §4). It buys no
  bound A lacks, because A is this shape with its outer rounds weakened to a
  hash (FD-122, element field).
- **Forbids:** as A, at a higher price.

### Shape C: Farfalle-WBC as the hop profile's option

- **Form:** Kravatte-WBC (FARFALLE:566), returned under `:639` with the per-hop
  peel as its measured need.
- **Costs:** a second keyed construction at 6 rounds, with no margin in a common
  unit (`.planning/ENCRYPTION-MAP.md:330-333`), and FD-75's carriers on its
  expansion (`records/findings.md:2910`). It holds the one measured price, 2.17
  and 1.28 cycles per byte.
- **Forbids:** nothing new at the mode level, since its bound is the same
  theorem's (GDM22WBC:8). It is what `:639` set aside.

### Rejected outright

- **ppHCTR+:** birthday-bound in the permutation width, and it needs the
  inverse permutation (CDK21PPTES:150, :2082).
- **A stream peel (keystream XOR, `K19`'s `x-keystream`):** it adds nothing, and
  it is malleable bit by bit, which is the tagging attack Sphinx was built
  against (OUTFOX25:34-36, :64-66). §9's mechanism row asks for the property it
  lacks (`.planning/REACH-MODEL.md:463`).

## 5. The call

- **Chosen, subject to Q1:** Shape A. Among the forms that keep `:639`'s one
  permutation and one keyed construction, it is the only one with a published
  bound and the fewest passes. It is the form whose Farfalle instance carries
  the tree's one measured price, so a measured comparison against Shape C stays
  possible. A′ ties it on passes over a duplex and is one step further from that
  measurement. B pays a fourth pass for no bound A lacks. Whether A is admissible
  at all under `:639` is the author's call, Q1.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does a wide-block mode built over the 12-round keyed duplex count as the one keyed mode of `records/author-calls.md:639`, or as a second keyed construction admitted only on a measured need? | NEEDS-AUTHOR | Options: (a) admitted as a mode over the one keyed mode, Shape A, its proof owed before it gates; (b) Farfalle-WBC returns as the hop profile's option, Shape C, the per-hop peel its measured need, bringing FD-75's carriers; (c) neither: no wide-block cipher, and §9's bitwise unlinkability is a recorded limit on unlinkable routes. Recommended: (a). It adds no primitive and no round count, and its bound is the published theorem's, while (b) adds a 6-round construction `:639` set aside and (c) drops one of §9's four mechanisms (`.planning/REACH-MODEL.md:458-473`) |
| 2 | Double-decker or docked-double-decker | RESOLVED | double-decker. Equal passes over a duplex (GDM22WBC:231-232), and the one measured relative is its direct parent (GDM22WBC:8; `.planning/ENCRYPTION-MAP.md:341`) |
| 3 | The branch parameter `n` | RESOLVED | 128 bits: the keyed mode's strength at `c = 256` (KEYAKV2:1049). The `q_W²·2^-2n` term (GDM22WBC:704-716) is negligible at `q_W = 1`. The payload floor is 32 B, below every payload in `.planning/REACH-MODEL.md:630-633` |
| 4 | The tweak | RESOLVED | the use label and the packet's counter. The counter is `K30`'s nonce discipline, so each tweak sees one query; one key with labels in place of three keys follows GDM22WBC:674-675 |
| 5 | That the keyed duplex meets the deck PRF notion, and a duplex-built hash meets bkh | DEFERRED(`K19`) | the session's reading (§2; FD-122 element field). The proof needs the duplex's interface, which is `K19`'s, and FSKS Theorem 6 (DUPLEXUNDERSTAND:1602) is its pinned base. **Research owed and no row holds it**: a run pinning whether a published bound covers the deck interface over a keyed duplex |
| 6 | The peel's `DuplexUse` arm | DEFERRED(E207) | E207's closed sum holds four arms and none of them is a peel (`docs/elements/specs/E207-domain-separator-SPEC.md:97-98`); a revisit of its SPEC adds one |
| 7 | Its index by key and label | DEFERRED(E214) | `docs/elements/catalog.md:663` |
| 8 | The per-hop key | DEFERRED(`K47`, E216) | derived per packet from the route key and a nonce, `.planning/ENCRYPTION-MAP.md:66`; the derivation edge is E216's |
| 9 | Its position class, and whether §11's one symmetric open per hop admits a second pass | DEFERRED(`K33`) | per hop. Requirement 7 leaves the count to the reach model (`docs/arcs/crypto-primitives-arc.md:161`; `.planning/REACH-MODEL.md:512` against `:593-597`), and `K33` declares positions |
| 10 | Integrity | RESOLVED | none claimed. FD-111 and FD-122 find that no length-preserving mode detects a change, and W1's end-to-end tag carries it (`.planning/ENCRYPTION-MAP.md:65`) |
| 11 | The instance's evidence beyond the mode proof | DEFERRED(`K39`) | an arrangement no publication holds owes its own evidence (`records/author-calls.md:621`); the duplex's own round count keeps its published record (FD-54, `records/findings.md:1409`) |
| 12 | Cost per byte | DEFERRED(`K19`) | unmeasured. It is about three duplex passes against Kravatte-WBC's 2.17 and 1.28; measured once `K19`'s module runs |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].
Q1's row there is owed. This run's write surface is this artifact alone, so the
row is carried out of the run.

## 6. The mint packet

The packet runs only if Q1 answers (a). Under (b) the row becomes Farfalle-WBC's
profile option and wants a design rerun. Under (c) it closes and mints nothing.

- **Elements:** one. The four rounds, the split, the tweak encoding and the
  inverse direction constrain each other, and they sit over `K19`'s duplex
  module, which is unminted. So the element waits on `K19`'s design and mint.
- **Band:** `UNASSIGNED`. The arc reserves none
  (`docs/arcs/crypto-primitives-arc.md`, bundle §the arc), so it takes the next
  free number tree-wide, E222 as of 2026-10-04.
- **Catalog row:**
  `| E<NN> | **The wide-block payload cipher: double-decker over the 12-round keyed duplex, one key and a DuplexUse label in place of three keys, the tweak the label and the packet's counter, n = 128, length-preserving and inverse-free, no integrity claimed.** The outer rounds hash a branch to n bits and the middle two absorb tweak and branch and squeeze the other branch; a payload under 2n is refused; its bound is GDM22WBC Theorem 1 on the session's reading that the keyed duplex meets the deck PRF and bkh notions, a proof owed before it gates | primitive | OURS | Not built | Gunsing, Daemen, Mennink, deck-based wide block cipher modes, GDM22WBC:8-10, :704 (PAPER); full-state keyed sponge PRF, DUPLEXUNDERSTAND:1602 | SH |`
- **Ledger row:**
  `| E<NN> | wbc | design | the wide-block payload cipher: double-decker over the 12-round duplex, one key and a peel label, tweak of label and counter, n = 128, the payload floor refused, no tag | K19, E207, E214, E216, K30, K47 | SH |`
- **Size:** about 120 to 180 lines in one `lib/crypto/` module and one gate file.
  The estimate scales from the built stream cipher's block walk,
  `lib/crypto/chacha.chiral:131-163`, about 30 lines. Shape A runs that walk in
  three passes plus the split and the tweak encoding. The translation of
  GDM22WBC under requirement 1 is extra. It is unmeasured until `K19` exists.
- **Related:** [[arcs/crypto-primitives-arc]] `K19`, `K30`, `K33`, `K39`,
  `K47`, `K64`; E205, E206, E207, E214, E216; [[records/findings]] FD-54, FD-75,
  FD-99, FD-111, FD-122.

Every `E#` named here is already minted. `K19`, `K30`, `K33`, `K39` and `K47`
are rows, and none is minted.
