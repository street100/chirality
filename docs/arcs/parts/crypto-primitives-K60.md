---
row: crypto-primitives/K60
arc: crypto-primitives
title: the check at unlock. **The problem**: a value stored to refuse a wrong recombination, `commit(key, binding) = c` at B8 (`.planning/KEY-STALL-CONTENTS.md:78`; `key-custody/KC20`, `KC31`, `docs/arcs/key-custody-arc.md:301`, `:312`), lets whoever holds storage test a guess offline. Where a factor is a password, its mask, the challenge `r` and `c` together give a test per guess at the factor's entropy, so the check is an offline guessing oracle and the factor's strength is the cost per guess alone. `key-custody/KC39` put the same check per share as T3's rung (`:320`), and `records/author-calls.md:617` moves share integrity to each share's seal, which is the same oracle at a smaller grain. Candidates: the check under a key the stall holds in registers and the attacker of storage lacks, a tag under `K19` in place of an unkeyed commitment, which assumes register custody (`key-custody/KC62`); the password factor costed by `K34` so each guess pays its memory and time, which assumes the attacker's hardware is priced; no check value at all, a wrong key detected only by the first seal that fails, which assumes a failing open leaks nothing a check would not; and the check placed behind the ceremony's other factors so a password is never tested alone, which assumes at least one factor of full entropy present. It is not `K50`: that commitment is to a public value and binds a publisher, and this one guards a secret. Requirement 6 holds, since the check names no user, and requirement 8 indexes the check by its key and binding. Research owed: `KG1`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K60: the check at unlock. **The problem**: a value stored to refuse a wrong recombination, `commit(key, binding) = c` at B8 (`.planning/KEY-STALL-CONTENTS.md:78`; `key-custody/KC20`, `KC31`, `docs/arcs/key-custody-arc.md:301`, `:312`), lets whoever holds storage test a guess offline. Where a factor is a password, its mask, the challenge `r` and `c` together give a test per guess at the factor's entropy, so the check is an offline guessing oracle and the factor's strength is the cost per guess alone. `key-custody/KC39` put the same check per share as T3's rung (`:320`), and `records/author-calls.md:617` moves share integrity to each share's seal, which is the same oracle at a smaller grain. Candidates: the check under a key the stall holds in registers and the attacker of storage lacks, a tag under `K19` in place of an unkeyed commitment, which assumes register custody (`key-custody/KC62`); the password factor costed by `K34` so each guess pays its memory and time, which assumes the attacker's hardware is priced; no check value at all, a wrong key detected only by the first seal that fails, which assumes a failing open leaks nothing a check would not; and the check placed behind the ceremony's other factors so a password is never tested alone, which assumes at least one factor of full entropy present. It is not `K50`: that commitment is to a public value and binds a publisher, and this one guards a secret. Requirement 6 holds, since the check names no user, and requirement 8 indexes the check by its key and binding. Research owed: `KG1`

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
