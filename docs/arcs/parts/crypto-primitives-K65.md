---
row: crypto-primitives/K65
arc: crypto-primitives
title: code trusted by its digest. **The problem**: a binary is trusted because its digest matches a pinned one, as `enforcement/N36` pins the R6 base binaries by hash (`docs/arcs/enforcement-arc.md:590`), and because N independent rebuilders derive the same digest, the reproducible-build consensus of `.planning/RUNG2-MICROVM-MAP.md:257-260`. Both rest on a digest a builder cannot collide: a builder who finds two binaries with one digest has a benign one rebuilt and agreed on and ships the other. Today the tree pins with sha256 as tooling, and no row holds which digest carries that trust, at what length or what a pin binds. Candidates: `K50`'s 64-byte commitment over the binary, at 256-bit collision resistance, which assumes the permutation; a tree mode over the binary (`K6`) so a part is checked alone; and the agreement itself signed under `K8` and `K9` by each rebuilder, so the consensus is a set of signatures over one commitment, which assumes rebuilders independent and their keys bound to them (`K42`). Requirement 6: a rebuilder is a key and never a user. Research owed: `KG8`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K65: code trusted by its digest. **The problem**: a binary is trusted because its digest matches a pinned one, as `enforcement/N36` pins the R6 base binaries by hash (`docs/arcs/enforcement-arc.md:590`), and because N independent rebuilders derive the same digest, the reproducible-build consensus of `.planning/RUNG2-MICROVM-MAP.md:257-260`. Both rest on a digest a builder cannot collide: a builder who finds two binaries with one digest has a benign one rebuilt and agreed on and ships the other. Today the tree pins with sha256 as tooling, and no row holds which digest carries that trust, at what length or what a pin binds. Candidates: `K50`'s 64-byte commitment over the binary, at 256-bit collision resistance, which assumes the permutation; a tree mode over the binary (`K6`) so a part is checked alone; and the agreement itself signed under `K8` and `K9` by each rebuilder, so the consensus is a set of signatures over one commitment, which assumes rebuilders independent and their keys bound to them (`K42`). Requirement 6: a rebuilder is a key and never a user. Research owed: `KG8`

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
