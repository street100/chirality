---
row: checker-core/CK31
arc: checker-core
title: a record with a quantity-1 field, or a field of linear type, is registered linear at load. `records/lenses/problems.md` PRB-113. The rule is written: `lib/surface/data.chiral:325-330` says any quantity-1 field or any field of linear type makes a data type linear, and `linear-ty` (`:360-383`) decides it with a fuel and seen-list bound. Nothing calls it: `linear-ty` has no caller outside its own recursion, `is-linear` (`lib/typing/kernel.chiral:325-330`) answers true for a data type only when its name is in `sig-ldatas`, and the one site that adds a name is `sig-add-linear-data` on the `porttype` path (`lib/surface/parse.chiral:705-707`), while `kernel.chiral:323` calls `linear-ty` the loader's hook that populates `ldatas`. Measured 2026-10-03: a record holding a state in a quantity-1 field, squeezed twice by a caller binding it at ω, compiles and prints the same value twice (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2); `(data Box () (box (1 c Cap)))` beside `(porttype Cap)` and a consuming `burn`, cased twice at ω, checks at exit 0 while a bare `Cap` at ω is refused at load, the precedent at `lib/protocol/grid.chiral:28-30`. **Consumers**: `E206`'s sponge state (`crypto-primitives/K4`, its SPEC blocked on this); `crypto-primitives/K55`'s one-time key carrier, option (B) at `records/author-calls.md:704`; `crypto-primitives/K19`'s session state, its row 8; GAP-31, a `Secret` in a quantity-1 field duplicable. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, third in its dependency order after PRB-112 and GAP-28. **Wanted**: `linear-ty` called on every `data` declaration at load, a linear result added to `ldatas`, and the boxed `Cap` refused under an assertion beside the bare one. **Blocking condition**: none measured. The assertion of the field rule's two existing refusals stays `CK15`'s
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-10
---

# checker-core/CK31: a record with a quantity-1 field, or a field of linear type, is registered linear at load. `records/lenses/problems.md` PRB-113. The rule is written: `lib/surface/data.chiral:325-330` says any quantity-1 field or any field of linear type makes a data type linear, and `linear-ty` (`:360-383`) decides it with a fuel and seen-list bound. Nothing calls it: `linear-ty` has no caller outside its own recursion, `is-linear` (`lib/typing/kernel.chiral:325-330`) answers true for a data type only when its name is in `sig-ldatas`, and the one site that adds a name is `sig-add-linear-data` on the `porttype` path (`lib/surface/parse.chiral:705-707`), while `kernel.chiral:323` calls `linear-ty` the loader's hook that populates `ldatas`. Measured 2026-10-03: a record holding a state in a quantity-1 field, squeezed twice by a caller binding it at ω, compiles and prints the same value twice (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2); `(data Box () (box (1 c Cap)))` beside `(porttype Cap)` and a consuming `burn`, cased twice at ω, checks at exit 0 while a bare `Cap` at ω is refused at load, the precedent at `lib/protocol/grid.chiral:28-30`. **Consumers**: `E206`'s sponge state (`crypto-primitives/K4`, its SPEC blocked on this); `crypto-primitives/K55`'s one-time key carrier, option (B) at `records/author-calls.md:704`; `crypto-primitives/K19`'s session state, its row 8; GAP-31, a `Secret` in a quantity-1 field duplicable. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, third in its dependency order after PRB-112 and GAP-28. **Wanted**: `linear-ty` called on every `data` declaration at load, a linear result added to `ldatas`, and the boxed `Cap` refused under an assertion beside the bare one. **Blocking condition**: none measured. The assertion of the field rule's two existing refusals stays `CK15`'s

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/checker-core-arc]], "<the requirement, quoted>".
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
