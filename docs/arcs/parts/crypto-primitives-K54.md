---
row: crypto-primitives/K54
arc: crypto-primitives
title: the constant-time primitive, built last in this arc. Three mechanisms the tree already names: removal by form, as the permutation's named lanes have no index and no branch (`.planning/CRYPTO-MODEL.md:230-247`); the secrecy label with non-interference as a proof over the assembly (`docs/definitions/open-edges.md:60-78`; `records/author-calls.md:626`, expansion 4); and the check at the typed-assembly floor (`docs/definitions/bug-classes.md:315`). `E60` and `native-protocol/N5` each hold half of it today. **Waits on** the declassification research (queue row `CW18`), the grade decision (queue row `GS2`) for the label's carrier, and every kernel of this arc, which it is read against when it lands. **Until it lands** each site that compares or selects on a secret is a named limit: the tag check, the last step of the built Poly1305 (`lib/crypto/poly1305.chiral:108-131`), Shamir's field arithmetic. What sealed memory adds is the sealing layer's and sits with `records/author-calls.md:662` (`records/findings.md` FD-88) ⚑ **2026-10-04, CP-34.** Two of the named sites moved. Shamir's field arithmetic is no limit: E220 takes the masked multiply, which has no branch on data, and its inverse branches only on the public exponent 254, so no `LIM` row is owed (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95`, `:387-388`). Poly1305's select is `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K54: the constant-time primitive, built last in this arc. Three mechanisms the tree already names: removal by form, as the permutation's named lanes have no index and no branch (`.planning/CRYPTO-MODEL.md:230-247`); the secrecy label with non-interference as a proof over the assembly (`docs/definitions/open-edges.md:60-78`; `records/author-calls.md:626`, expansion 4); and the check at the typed-assembly floor (`docs/definitions/bug-classes.md:315`). `E60` and `native-protocol/N5` each hold half of it today. **Waits on** the declassification research (queue row `CW18`), the grade decision (queue row `GS2`) for the label's carrier, and every kernel of this arc, which it is read against when it lands. **Until it lands** each site that compares or selects on a secret is a named limit: the tag check, the last step of the built Poly1305 (`lib/crypto/poly1305.chiral:108-131`), Shamir's field arithmetic. What sealed memory adds is the sealing layer's and sits with `records/author-calls.md:662` (`records/findings.md` FD-88) ⚑ **2026-10-04, CP-34.** Two of the named sites moved. Shamir's field arithmetic is no limit: E220 takes the masked multiply, which has no branch on data, and its inverse branches only on the public exponent 254, so no `LIM` row is owed (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95`, `:387-388`). Poly1305's select is `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it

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
