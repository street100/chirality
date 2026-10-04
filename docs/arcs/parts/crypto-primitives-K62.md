---
row: crypto-primitives/K62
arc: crypto-primitives
title: refreshing shares. **The problem**: B9 reseals under a fresh key, challenge and masks at every open (`.planning/KEY-STALL-CONTENTS.md:79`), which kills a share held on another device at the first open it missed, `key-custody/KC9` and `KC55` (`docs/arcs/key-custody-arc.md:290`, `:336`). A refresh that keeps the secret and changes every share also bounds what a slow attacker gathers across epochs. Candidates: proactive secret sharing, each holder adding a fresh sharing of zero, which keeps the secret and assumes the holders present at the refresh, from memory and unpinned; re-dealing from the recombined secret inside the ceremony (`key-custody/KC82`), which assumes the secret whole there and every holder reachable; and a reseal that keeps the shares and changes only their seals and masks, which keeps a missed device's share valid and assumes a share's exposure is not what the reseal guards. Each fresh sharing draws `K55`'s one-time coefficients from `K18`'s source. Requirement 6 holds: a holder is a place or a device and never a user. Research owed: `KG5`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K62: refreshing shares. **The problem**: B9 reseals under a fresh key, challenge and masks at every open (`.planning/KEY-STALL-CONTENTS.md:79`), which kills a share held on another device at the first open it missed, `key-custody/KC9` and `KC55` (`docs/arcs/key-custody-arc.md:290`, `:336`). A refresh that keeps the secret and changes every share also bounds what a slow attacker gathers across epochs. Candidates: proactive secret sharing, each holder adding a fresh sharing of zero, which keeps the secret and assumes the holders present at the refresh, from memory and unpinned; re-dealing from the recombined secret inside the ceremony (`key-custody/KC82`), which assumes the secret whole there and every holder reachable; and a reseal that keeps the shares and changes only their seals and masks, which keeps a missed device's share valid and assumes a share's exposure is not what the reseal guards. Each fresh sharing draws `K55`'s one-time coefficients from `K18`'s source. Requirement 6 holds: a holder is a place or a device and never a user. Research owed: `KG5`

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
