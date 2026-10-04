---
row: crypto-primitives/K61
arc: crypto-primitives
title: a share that is wrong. **The problem**: a tampered or corrupted share rebuilds a wrong secret under `K59`, and recombination alone neither detects it nor names it. `key-custody/KC2` asks for robust decoding that names a tampered share and the count tolerated (`docs/arcs/key-custody-arc.md:283`), and `docs/decisions/decision-quorum-store.md:44-45` keeps verifiable sharing as residue owed its own row. Candidates: robust decoding as Reed-Solomon error correction over `K59`'s field, which corrects up to `(n - k)/2` bad shares with no added data and assumes enough honest shares present, from memory and unpinned; each share sealed in its own compartment so a changed share fails its own seal, the session's reading at `records/author-calls.md:617`, which assumes the seal binds the share's id, version and place (`records/findings.md` FD-72 surface 2) and leaves rollback to `key-custody/KC47`; and verifiable secret sharing, which lets a holder check a share against the dealer's public commitments. Classic VSS rests on discrete log, Feldman's on its hardness and Pedersen's on its binding, both from memory and unpinned, and Shor breaks it (`.planning/CRYPTO-MODEL.md:45`), so a post-quantum VSS rests on hash commitments or lattices and is `KG4`'s to find. Requirement 8 indexes a share by its split under `K36`, which `K59` already states. Research owed: `KG4`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K61: a share that is wrong. **The problem**: a tampered or corrupted share rebuilds a wrong secret under `K59`, and recombination alone neither detects it nor names it. `key-custody/KC2` asks for robust decoding that names a tampered share and the count tolerated (`docs/arcs/key-custody-arc.md:283`), and `docs/decisions/decision-quorum-store.md:44-45` keeps verifiable sharing as residue owed its own row. Candidates: robust decoding as Reed-Solomon error correction over `K59`'s field, which corrects up to `(n - k)/2` bad shares with no added data and assumes enough honest shares present, from memory and unpinned; each share sealed in its own compartment so a changed share fails its own seal, the session's reading at `records/author-calls.md:617`, which assumes the seal binds the share's id, version and place (`records/findings.md` FD-72 surface 2) and leaves rollback to `key-custody/KC47`; and verifiable secret sharing, which lets a holder check a share against the dealer's public commitments. Classic VSS rests on discrete log, Feldman's on its hardness and Pedersen's on its binding, both from memory and unpinned, and Shor breaks it (`.planning/CRYPTO-MODEL.md:45`), so a post-quantum VSS rests on hash commitments or lattices and is `KG4`'s to find. Requirement 8 indexes a share by its split under `K36`, which `K59` already states. Research owed: `KG4`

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
