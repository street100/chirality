---
row: crypto-primitives/K64
arc: crypto-primitives
title: the layered seal: the outer layer, the compartment and the datum. **The problem**: `key-custody/KC86` encrypts memory and storage under a root recombined only in a ceremony, with each compartment key wrapped by its parent and each block sealed with a tag bound to its compartment, index and version (`docs/arcs/key-custody-arc.md:612`; `.planning/ENCRYPTION-MAP.md:178-189`); `key-custody/KC56` seals a compartment whenever no view is open (`:337`); and `ownership-and-trust/O13` weaves derive, decrypt, verify against a root and re-encrypt per datum, with `O14` deriving every per-datum key from a register root (`docs/arcs/ownership-and-trust-arc.md:66-67`). The rows here hold each part, `K19`'s seal and wrap, `K35`'s derivation, `K36`'s index and `K6`'s tree, and none states the composition: what a block's seal binds, what a wrap binds, how a version reaches a block so a block rolled back to an older valid seal is refused (`records/author-calls.md:619`), and what each layer costs per access. Candidates: per block an AEAD under the compartment key with compartment, index and version as associated data, which assumes a nonce never repeats under one key (`K30`) and leaves rollback to a keyed tree over the blocks whose root's version sits in the unlocker (`.planning/ENCRYPTION-MAP.md:187`); a wide-block cipher per sector with no tag, length-preserving as `K26` is, which assumes integrity carried elsewhere; and a key per datum derived from the register root (`K35`), which assumes the derivation runs in registers each access. Requirement 8 is the whole row: a block opens only under its compartment's key, index and version. Requirement 6: a compartment is a place, and a user is the key chain's parent in `KC86`'s words, never a type here. Requirement 5 prices each layer per access against the 4 KB floor. Research owed: `KG7`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K64: the layered seal: the outer layer, the compartment and the datum. **The problem**: `key-custody/KC86` encrypts memory and storage under a root recombined only in a ceremony, with each compartment key wrapped by its parent and each block sealed with a tag bound to its compartment, index and version (`docs/arcs/key-custody-arc.md:612`; `.planning/ENCRYPTION-MAP.md:178-189`); `key-custody/KC56` seals a compartment whenever no view is open (`:337`); and `ownership-and-trust/O13` weaves derive, decrypt, verify against a root and re-encrypt per datum, with `O14` deriving every per-datum key from a register root (`docs/arcs/ownership-and-trust-arc.md:66-67`). The rows here hold each part, `K19`'s seal and wrap, `K35`'s derivation, `K36`'s index and `K6`'s tree, and none states the composition: what a block's seal binds, what a wrap binds, how a version reaches a block so a block rolled back to an older valid seal is refused (`records/author-calls.md:619`), and what each layer costs per access. Candidates: per block an AEAD under the compartment key with compartment, index and version as associated data, which assumes a nonce never repeats under one key (`K30`) and leaves rollback to a keyed tree over the blocks whose root's version sits in the unlocker (`.planning/ENCRYPTION-MAP.md:187`); a wide-block cipher per sector with no tag, length-preserving as `K26` is, which assumes integrity carried elsewhere; and a key per datum derived from the register root (`K35`), which assumes the derivation runs in registers each access. Requirement 8 is the whole row: a block opens only under its compartment's key, index and version. Requirement 6: a compartment is a place, and a user is the key chain's parent in `KC86`'s words, never a type here. Requirement 5 prices each layer per access against the 4 KB floor. Research owed: `KG7`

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
