---
row: lowering-and-emit/LE34
arc: lowering-and-emit
title: lowering at a concrete type index: a def whose signature names a data-term index, an `I64` literal index or a constructor over an erased variable is lowered, not dropped. `records/lenses/gaps.md` GAP-29. `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) maps a `t-tcon`'s arguments through `term->ntalty-list`, and an argument that is a global (`t128`), a literal (`16`) or a constructor (`(x-tag t)`) falls to `(_ (none))` at `:72`; `peel-def` (`:211-223`) returns `none` for the def, `peel-globals` (`:226-233`) drops it, and its caller is reported at `lib/lowering/upper/lower.chiral:281` as `call target not lowered: <callee>`. Re-run 2026-10-07: a def `(=> (Tag t128) I64)` and a def `(=> (Vec 16) I64)` load and fail `call target not lowered: need` and `useV`; the same def generic over `(0 t TagLen)` lowers and exits 4. An index position is erased at runtime, as `(t-var i)` already is at `:69`, so the design owes what a concrete index lowers to and how a constructor over an erased variable reads. **Consumers**: `E212`'s strict sites (`crypto-primitives/K27`), each waiting on this row; the round count at `records/author-calls.md:671`; `E214`'s key-and-context index (`crypto-primitives/K36`); `crypto-primitives/K19`'s `x-seal` taking `TagLen` (`docs/arcs/parts/crypto-primitives-K19.md:223`, row 9). Rostered by `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07, fourth in its dependency order after PRB-112, GAP-28 and PRB-113. **Wanted**: each of the three index forms lowered, under an assertion that runs a def at each beside the generic one, and a def that still does not lower refused with the type position named. **Blocking condition**: none measured
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-10
---

# lowering-and-emit/LE34: lowering at a concrete type index: a def whose signature names a data-term index, an `I64` literal index or a constructor over an erased variable is lowered, not dropped. `records/lenses/gaps.md` GAP-29. `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) maps a `t-tcon`'s arguments through `term->ntalty-list`, and an argument that is a global (`t128`), a literal (`16`) or a constructor (`(x-tag t)`) falls to `(_ (none))` at `:72`; `peel-def` (`:211-223`) returns `none` for the def, `peel-globals` (`:226-233`) drops it, and its caller is reported at `lib/lowering/upper/lower.chiral:281` as `call target not lowered: <callee>`. Re-run 2026-10-07: a def `(=> (Tag t128) I64)` and a def `(=> (Vec 16) I64)` load and fail `call target not lowered: need` and `useV`; the same def generic over `(0 t TagLen)` lowers and exits 4. An index position is erased at runtime, as `(t-var i)` already is at `:69`, so the design owes what a concrete index lowers to and how a constructor over an erased variable reads. **Consumers**: `E212`'s strict sites (`crypto-primitives/K27`), each waiting on this row; the round count at `records/author-calls.md:671`; `E214`'s key-and-context index (`crypto-primitives/K36`); `crypto-primitives/K19`'s `x-seal` taking `TagLen` (`docs/arcs/parts/crypto-primitives-K19.md:223`, row 9). Rostered by `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07, fourth in its dependency order after PRB-112, GAP-28 and PRB-113. **Wanted**: each of the three index forms lowered, under an assertion that runs a def at each beside the generic one, and a def that still does not lower refused with the type position named. **Blocking condition**: none measured

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/lowering-and-emit-arc]], "<the requirement, quoted>".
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
