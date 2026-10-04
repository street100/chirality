---
row: crypto-primitives/K40
arc: crypto-primitives
title: shares over disjoint routes: a fresh key reaches a party that shares nothing with the sender as shares over disjoint ceremonial routes, recombined at the far end, so corrupt routes up to a bound learn nothing and change nothing. The published solve is perfectly secure message transmission, Dolev, Dwork, Waarts and Yung, 1993, information-theoretic at `n ≥ 2t + 1` disjoint paths with at most `t` corrupt, `records/author-calls.md:627`. That bound holds for paths that run both ways, and one-way paths need `n ≥ 3t + 1`, both from memory and unpinned. Against paths that only read, XOR shares over `t + 1` paths suffice, since one unread share is a pad. It assumes the sender can show the paths disjoint without naming anyone on them, requirement 6, and it consumes `native-protocol/N7`'s Shamir over GF(256), `docs/arcs/native-protocol-arc.md:66`. No hardness assumption enters. The refinement puts secured routes through relationships at the centre of the shared-secret problem, beside the in-person seed. Research owed: `KS2`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K40: shares over disjoint routes: a fresh key reaches a party that shares nothing with the sender as shares over disjoint ceremonial routes, recombined at the far end, so corrupt routes up to a bound learn nothing and change nothing. The published solve is perfectly secure message transmission, Dolev, Dwork, Waarts and Yung, 1993, information-theoretic at `n ≥ 2t + 1` disjoint paths with at most `t` corrupt, `records/author-calls.md:627`. That bound holds for paths that run both ways, and one-way paths need `n ≥ 3t + 1`, both from memory and unpinned. Against paths that only read, XOR shares over `t + 1` paths suffice, since one unread share is a pad. It assumes the sender can show the paths disjoint without naming anyone on them, requirement 6, and it consumes `native-protocol/N7`'s Shamir over GF(256), `docs/arcs/native-protocol-arc.md:66`. No hardness assumption enters. The refinement puts secured routes through relationships at the centre of the shared-secret problem, beside the in-person seed. Research owed: `KS2`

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
