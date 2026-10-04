---
row: crypto-primitives/K57
arc: crypto-primitives
title: ChaCha20 as the stream cipher. **The problem it solves**: a keystream on a security assumption that shares nothing with Keccak, an ARX design of additions, XORs and fixed rotations with no key-dependent index or count (RFC8439:1442-1447), so a break of the permutation leaves it standing, and Grover leaves its 256-bit key standing (`.planning/CRYPTO-MODEL.md:47`). RFC8439:1409 states 256-bit security as a design goal and pins no margin for its 20 rounds (RFC8439:455); the best published attack on reduced rounds and the margin it leaves are `KP2`. The row holds the built cipher to this arc's requirements. **Requirement 2**: the key and nonce typed at 32 and 12 bytes in place of `Bytes` under a stated contract (`lib/crypto/chacha.chiral:3-9`), and no entry taking a round count, where `rounds` takes one today (`:76-80`) and `chacha-block` fixes ten double rounds (`:125-128`). **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the word form against a form written from RFC 8439 §2.1 to §2.4, the quarter round's inverse as a law, the RFC vectors as declared data under `K24`, and mutants that must go red, one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20. **Requirement 8**: its keystream under `K36`'s index (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare; `K54` reads it as constant time by form. Build ownership is unchanged: `N1` built it and keeps it
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K57: ChaCha20 as the stream cipher. **The problem it solves**: a keystream on a security assumption that shares nothing with Keccak, an ARX design of additions, XORs and fixed rotations with no key-dependent index or count (RFC8439:1442-1447), so a break of the permutation leaves it standing, and Grover leaves its 256-bit key standing (`.planning/CRYPTO-MODEL.md:47`). RFC8439:1409 states 256-bit security as a design goal and pins no margin for its 20 rounds (RFC8439:455); the best published attack on reduced rounds and the margin it leaves are `KP2`. The row holds the built cipher to this arc's requirements. **Requirement 2**: the key and nonce typed at 32 and 12 bytes in place of `Bytes` under a stated contract (`lib/crypto/chacha.chiral:3-9`), and no entry taking a round count, where `rounds` takes one today (`:76-80`) and `chacha-block` fixes ten double rounds (`:125-128`). **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the word form against a form written from RFC 8439 §2.1 to §2.4, the quarter round's inverse as a law, the RFC vectors as declared data under `K24`, and mutants that must go red, one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20. **Requirement 8**: its keystream under `K36`'s index (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare; `K54` reads it as constant time by form. Build ownership is unchanged: `N1` built it and keeps it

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
