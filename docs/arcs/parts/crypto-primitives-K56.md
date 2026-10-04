---
row: crypto-primitives/K56
arc: crypto-primitives
title: Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K56: Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it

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
