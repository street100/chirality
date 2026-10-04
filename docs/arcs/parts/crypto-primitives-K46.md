---
row: crypto-primitives/K46
arc: crypto-primitives
title: signature-to-tag conversion at the receiver, under `K45`'s law: a signature is verified once at receipt and the item is then tagged under the receiver's own key, so every later check is a MAC. **Saves** a signature verification per later check, `unmeasured`, and stored proof per item, from 7,856 B at SLH-DSA-128s or ~49,856 B at SLH-DSA-256f to a 32 B tag, ~245x and ~1,560x, derived from published sizes at `.planning/CRYPTO-OPTIMIZATION.md:210` and measured nowhere here. **Costs** one verification at receipt, one MAC and 32 B per item, and the receiver's key in custody. **Security condition:** the tag carries the rung of the verification that made it (`records/author-calls.md:616`) and meets no requirement that names a signature, while anything that travels on is signed again or carries its original signature (`:618`). Conversion at a boundary the receiver trusts, or as a group tag at its own named tier, is `.planning/CRYPTO-OPTIMIZATION.md` Q3 at `:407-422`, unruled, and this row holds the receiver alone. Research owed: `KO1` ⚑ **2026-10-03, against `records/author-calls.md:637`.** The converted tag is 16 bytes, the length `:637`'s application gives a cached verdict, so stored proof per item falls to 16 B, ~491x and ~3,116x on the same published sizes, and the cost is one MAC and 16 B per item.
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K46: signature-to-tag conversion at the receiver, under `K45`'s law: a signature is verified once at receipt and the item is then tagged under the receiver's own key, so every later check is a MAC. **Saves** a signature verification per later check, `unmeasured`, and stored proof per item, from 7,856 B at SLH-DSA-128s or ~49,856 B at SLH-DSA-256f to a 32 B tag, ~245x and ~1,560x, derived from published sizes at `.planning/CRYPTO-OPTIMIZATION.md:210` and measured nowhere here. **Costs** one verification at receipt, one MAC and 32 B per item, and the receiver's key in custody. **Security condition:** the tag carries the rung of the verification that made it (`records/author-calls.md:616`) and meets no requirement that names a signature, while anything that travels on is signed again or carries its original signature (`:618`). Conversion at a boundary the receiver trusts, or as a group tag at its own named tier, is `.planning/CRYPTO-OPTIMIZATION.md` Q3 at `:407-422`, unruled, and this row holds the receiver alone. Research owed: `KO1` ⚑ **2026-10-03, against `records/author-calls.md:637`.** The converted tag is 16 bytes, the length `:637`'s application gives a cached verdict, so stored proof per item falls to 16 B, ~491x and ~3,116x on the same published sizes, and the cost is one MAC and 16 B per item.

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
