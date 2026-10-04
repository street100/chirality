---
node: translation-aead-chacha20-poly1305
layer: reference
related: [translations/README, definitions/working-discipline, index]
status: draft
updated: 2026-10-04
---

# Translation: aead-chacha20-poly1305

> One published object rendered into this tree's forms. The mathematics is
> external and stays external. Every quote carries a pinned citation in the
> form `ID:LINE "span"`, resolvable by `tools/xlat/xlat.sh check`.

## 1. Source

| slot | source | state |
|---|---|---|
| construction | `RFC8439`, raw, 2,579 lines | run |
| properties | `RFC9771`, raw, 1,344 lines | run |
| limits | `AEADLIMITS`, draft-irtf-cfrg-aead-limits-07, raw, 1,120 lines | run |
| known-gaps | `LENPART`, `KCABUSE`, `BHCMT`, `ASCONCMT`, `SPONGECMT`, `CTXCAE`, all transcribed; `AEADPROPS`, raw. `records/findings.md` FD-101 | run |

Binding obligations by source: 10 in `RFC8439`, 5 in `RFC9771`, 1 in
`AEADLIMITS` which is the RFC 2119 boilerplate rather than a duty.

Two further sets of pins stand beside the four slots and decide no slot. The
composed forgery bound: `POLY1305AES`, `CCPOLYSU`, `CCPOLYMU`, transcribed, read
at FD-102. The ChaCha round margin: `CHACHALATIN`, `CHACHAPUNCT`,
`CHACHAREBITP`, `CHACHASDSM25`, `CHACHAWDL25`, transcribed, read at FD-104.

**Transcription caveat.** Every known-gaps pin except `AEADPROPS` is a pdf.js
extraction of a PDF. Exponents and subscripts fall onto lines of their own, so a
span missing from a pin may still be in the paper. Len, Grubbs and Ristenpart's
full version, which carries the Poly1305 multi-collision in detail, was not
fetched (FD-101 item 8).

## 2. Object

An AEAD is a keyed family with a partial inverse. `Seal : K × N × A × P → C`
and `Open : K × N × A × C → P ∪ {⊥}`, with `⊥` naming the complement of Seal's
image under that key. The correctness law is
`Open(k, n, a, Seal(k, n, a, p)) = p`.

The construction, from the pin. The one-time MAC key comes from a zeroth block,
RFC8439:994 "The block counter is set to zero.", and the stream starts one
block later, RFC8439:1250 "ciphertext = chacha20_encrypt(key, 1, nonce, plaintext)".
The MAC covers associated data and ciphertext, each padded, under the rule
RFC8439:1137 "padding1 -- the padding is up to 15 zero bytes, and it brings"
the total to a multiple of 16, and padding2 carries the same rule. The output is RFC8439:825 "The output is a 128-bit tag."

**The precondition the object rests on**, ranked first by the RFC itself:
RFC8439:1423 "document is the uniqueness of the nonce used in ChaCha20." Its
consequence is stated rather than left to the reader, RFC8439:1430
"Consequences of repeating a nonce: If a nonce is repeated, then both" the
one-time key and the keystream repeat.

**The property set.** RFC 9771 defines **21** properties an AEAD may carry: 3
conventional, 10 security, 8 implementation. Counted from the section headings
in the pinned body. Two bear directly on the carriers below.
Nonce misuse, RFC9771:549 "even if an adversary can repeat nonces in its encryption queries.",
and streaming, RFC9771:790 "implemented with constant memory usage and a single one-direction".
A third bounds what any translation can claim: key commitment, RFC9771:395
"AEAD scheme guarantees that a ciphertext is a commitment to the" key.

**The property this construction lacks.** Key commitment is
AEADPROPS:436 "Security notion: CMT-1 [BH22]." This construction does not have
it: BHCMT:111 "ChaCha20/Poly1305 and OCB [47] are all CMT-1-insecure.", and
KCABUSE:484 "ChaCha20Poly1305, AES-GCM-SIV and OCB3 do not com-" mit to their
keys. A ciphertext that verifies under several keys gives a partitioning
oracle, LENPART:21 "when encryption schemes are not committing with respect to"
their keys. Against Poly1305 that attack is weaker than against GCM,
LENPART:78 "give more limited attacks against XSalsa20/Poly1305 (and"
ChaCha20/Poly1305): the authors were not
LENPART:870 "able to compute splitting ciphertexts with degree greater than"
ten, which LENPART:871 "ten with our current techniques; this still gives a factor-of-ten"
speedup for the oracle.

**The bound and the margin.** The tag's bound is conditional on ChaCha20:
CCPOLYMU:565 "Theorem 4.1 (Single-user security of ChaCha20-Poly1305). Let n, k, t, ϵ be the parameters of the"
scheme gives Adv^PRF of the ChaCha20 block plus q_v·2^25(ℓ+1)/2^128, single-user
(FD-102 item 3). The best pinned key recovery reaches 7.5 of ChaCha's 20 rounds:
CHACHAREBITP:46 "as we know, these are the best known key recovery attacks on"
7- and 7.5-round ChaCha256, at time 2^242.02 (FD-104 item 2).

## 3. Conventional

Generated from the binding obligations. Each is a duty the reference signature
cannot carry, so each is a bug class.

| obligation | in a C signature |
|---|---|
| nonce uniqueness, RFC8439:1423 | a pointer the caller promises is fresh |
| RFC8439:1435 "The Poly1305 key MUST be unpredictable to an attacker." | a buffer anyone can fill |
| tag truncation, RFC8439:1484 "MUST NOT be done." | a length parameter |
| RFC8439:1478 "implementation MUST use a constant-time comparison function rather" than memcmp | a call site nothing checks |

## 4. Carriers

Precedent counts from `tools/xlat/xlat.sh carriers`, comments excluded.

| obligation | carrier | precedent |
|---|---|---|
| nonce uniqueness | a linear `Nonce` yielded by a linear source, consumed by `seal` | linear binder, 142 uses. `lib/ports/pool.port:27` |
| the one-time MAC key is unpredictable | one constructor at the zeroth block, no path from arbitrary bytes | closed sum, 6 uses |
| no tag truncation | `Tag` as a fixed 16-byte type carrying no truncating operation | refinement, 8 uses. `lib/ports/sock.port:69` |
| unverified plaintext never released | `OpenR` closed sum, case coverage checked | `lib/protocol/grid.chiral` `apply-one`, no default arm |
| the kernel reads no clock and no RNG | `(cat A)`, empty effect row by derivation | 15 modules |

⚑ **One carrier is blocked.** Carrying a domain separator as an erased index on
the sealed value walks into a measured lowering gap:
`lib/lowering/upper/specialize-singleton.chiral:99-118` matches a projector as
exactly one `t-lam`, so an indexed function-bearing record does not lower.
`Sealed` carries no function fields, which puts it in the class that does lower
(`lib/memory/mem-region.chiral:31`), and that needs measuring.

## 5. Refusals

| | |
|---|---|
| reusing a nonce under one key | the nonce is consumed by `seal` |
| discarding the authentication result | `open` returns a closed sum and coverage is checked |
| opening against the wrong nonce | the nonce rides inside `Sealed` |
| supplying the one-time MAC key directly | it has one constructor |
| truncating the tag | no operation produces a shorter one |
| reading a clock or an RNG in the kernel | the effect row is empty by derivation |

## 6. Invariant core

The arithmetic does not move. The zeroth block for the MAC key, block 1 for the
stream, the same MAC input in the same order, the same padding to a multiple of
16, the same little-endian lengths, the same 128-bit tag. **RFC 8439's
published vectors apply unmodified**, which is what makes this a translation.

## 7. Laws and pins

| instrument | reaches |
|---|---|
| the correctness law | `Open(k, n, a, Seal(k, n, a, p)) = p` over arbitrary inputs |
| a law | a tampered ciphertext or a tampered `aad` yields `op-bad` |
| a pin | the published vectors, which fix the arbitrary constants. Constants carry no structure, so a vector is the only instrument that reaches them |

One vector row runs: §2.8.2, sealed and opened, with one ciphertext byte
flipped, in `tools/test/crypto.sh` at suite phase 31, registered at
`tools/test/run-tests.sh:367`. **A.5 runs nowhere in the suite**, so the RFC's
only open row with a received tag is unchecked there. `crypto-primitives/K58`
§2 measured it in a probe outside the tree, where it matches in both directions,
and owns the gate that would run it.

## 8. Push

Generated by crossing the properties the object lacks against the carriers
available. The left half has two rows: nonce-misuse resistance and key
commitment, the second from the known-gaps slot (FD-101).

RFC9771:549 "even if an adversary can repeat nonces in its encryption queries."
names the property class this construction sits outside, and RFC8439:1430
states the consequence of reuse plainly. Linearity
adds no property to the object. It removes the ability to violate the
precondition, which reaches the same safety by a route the standard has no way
to express.

RFC9771:395 "AEAD scheme guarantees that a ciphertext is a commitment to the"
key names key commitment. **The construction lacks it** (§2: BHCMT:111,
KCABUSE:484), and **no carrier here reaches it**. It is a property of the object
rather than of the rendering: a type can stop a caller misusing a key, but it
cannot make one ciphertext fail under a second key. Reaching it changes the
bytes, so it falls outside §6. The published transforms are the route: the
padding fix, KCABUSE:201 "padding fix (Section 5.3) and prepend 2κ zeroes for κ bits of"
security, or CTX, whose cost is CTXCAE:14 "single hash over a short string, a cost independent of the plaintext’s"
length. Each is a different object from RFC 8439's, and none keeps its vectors.
A tag-based scheme stays under a generic ceiling:
ASCONCMT:189 "attacker computes the decryption function offline with a fixed ciphertext while changing"
(K, N, A) until two tags collide, 64 bits at a 128-bit tag. Which transform a
lock seal takes is `records/author-calls.md:701`, unreviewed.

## 9. Limits

One binding obligation reaches no carrier.
RFC8439:1478 "implementation MUST use a constant-time comparison function rather"
than an optimized library
function, and chirality has no timing model. The form argument holds, folding
over all sixteen bytes before one comparison. The typed claim does not.
`crypto-primitives/K54` owns this row (`docs/arcs/crypto-primitives-arc.md`).

**Live defects in the built module, against §4's carriers.** Neither is a
property of the object. `records/lenses/problems.md` PRB-115 (OPEN) records both:
- The key and nonce are untyped `Bytes`. A short key is read past its end into
  neighbouring memory, not as zeros as the module's header says, so §4's typed
  key and nonce are not yet built.
- The block counter is masked to 32 bits, so a stream that runs past
  2^32 − 1 wraps onto block 0, the block that keys Poly1305. That is the P_MAX of
  RFC8439:1212 "P_MAX (maximum size of the plaintext) is 274,877,906,880 bytes, or"
  left unenforced. `aead-seal` takes any length.

`crypto-primitives/K57` owns the typed entry and the refusal of the wrap, and
`K58` states P_MAX as this AEAD's case of it.
