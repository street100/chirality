---
row: crypto-primitives/K58
arc: crypto-primitives
title: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K58: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/crypto-primitives-arc]], "<the requirement, quoted>".
- **Goal:** [[goals/<name>]], condition <N>.

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/<name>]], <the refraction, and which shards touch this row.
  If the concept has no bank, say so and build one before continuing>.

| what exists | where | rung | reached by |
|---|---|---|---|
| <shard> | `file:line` | DESIGNED / SEEDED / IMPLEMENTED / ENFORCED | <what calls it, or nothing> |

## 3. The delta

<What is missing once §2 is subtracted. Not a restatement of §1.>

**Verdict:** <a real delta, or `closed`>.

> An empty delta is a real result and the most valuable one this stage produces.
> If §2 finds the work built, say so here, write `closed by §3` into §4 and §5,
> mint nothing, and name the shards that cover it.

## 4. The shapes

<At least two candidate forms, unless the tree settles it.>

### Shape A: <name>
- **Form:** <what it looks like>
- **Costs:** <what it spends>
- **Forbids:** <what it makes impossible, and whether that is wanted>

### Shape B: <name>
- …

**Or, the tree settles it:** <the citation showing the shape is forced. The row
is `direct`: it mints and goes to implement with no SPEC, because the defect is
the blueprint.>

## 5. The call

- **Chosen:** <Shape X>, because <the reason>.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | <q> | RESOLVED / DEFERRED(row or minted E#) / NEEDS-AUTHOR | <the settled doc cited, the row it waits on, or the author call owed> |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** <one, or several with the reason they split. Where two parts
  constrain each other, one element covers both>.
- **Band:** <`E<a>-E<b>` per [[decisions/decision-lane-split]], or `UNASSIGNED`>.
- **Catalog row:**
  `| E<NN> | <title> | <kind> | <ref> | <refclass> | <rationale> | <track> |`
- **Ledger row:**
  `| E<NN> | <category> | <module> | design | <track> |`
- **Size:** <files touched, lines, and the basis for the estimate>.
- **Related:** [[links]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
