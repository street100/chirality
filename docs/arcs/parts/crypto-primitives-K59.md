---
row: crypto-primitives/K59
arc: crypto-primitives
title: Shamir over GF(256). **The problem it solves**: a secret split so any k of n shares rebuild it and fewer than k learn nothing, a bound that rests on no computational assumption once the polynomial's coefficients are uniform and drawn fresh for each split. `native-protocol/N7` owns the build (`docs/arcs/native-protocol-arc.md:66`), and no module exists in `lib/`. The row holds it to this arc's requirements. **Its coefficients** are `K55`'s one-time key material from `K18`'s source (requirement 4); what reused coefficients leak across two splits is `KP3`'s to pin. **Its field arithmetic**, multiplication and inversion in GF(256), is a named site of `K54`, and a log or exponent table indexed by a secret byte is the form `K54` refuses. **Requirement 3**: the field's laws over all 65,536 pairs, a table form against a carry-less form reduced by the field polynomial, a published vector set, which `KP3` finds or reports absent, and mutants that must go red, a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares. **Requirement 8**: a share indexed by the split it came from under `K36`'s index, so shares of two splits do not combine. Requirement 1: a translation before the module. Build ownership is unchanged: `N7` builds it ⚑ **WIDENED 2026-10-04, CP-33.** The row splits and rebuilds and holds no defence against a bad share. Naming a tampered share is `K61`, and refreshing shares a device missed is `K62`; both consume this row's field and its split index
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K59: Shamir over GF(256). **The problem it solves**: a secret split so any k of n shares rebuild it and fewer than k learn nothing, a bound that rests on no computational assumption once the polynomial's coefficients are uniform and drawn fresh for each split. `native-protocol/N7` owns the build (`docs/arcs/native-protocol-arc.md:66`), and no module exists in `lib/`. The row holds it to this arc's requirements. **Its coefficients** are `K55`'s one-time key material from `K18`'s source (requirement 4); what reused coefficients leak across two splits is `KP3`'s to pin. **Its field arithmetic**, multiplication and inversion in GF(256), is a named site of `K54`, and a log or exponent table indexed by a secret byte is the form `K54` refuses. **Requirement 3**: the field's laws over all 65,536 pairs, a table form against a carry-less form reduced by the field polynomial, a published vector set, which `KP3` finds or reports absent, and mutants that must go red, a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares. **Requirement 8**: a share indexed by the split it came from under `K36`'s index, so shares of two splits do not combine. Requirement 1: a translation before the module. Build ownership is unchanged: `N7` builds it ⚑ **WIDENED 2026-10-04, CP-33.** The row splits and rebuilds and holds no defence against a bad share. Naming a tampered share is `K61`, and refreshing shares a device missed is `K62`; both consume this row's field and its split index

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
