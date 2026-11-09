---
row: lowering-and-emit/LE44
arc: lowering-and-emit
title: one import provider on every path: `bin/chirality`, `tools/test/run-tests.sh` and every front end under `tools/test/` resolve a root's import closure through the native resolver (`lib/module/resolve.chiral`, 439 lines, built as E87; `prog/resolve.prog`, 104 lines, with no consumer today, `records/lenses/problems.md` PRB-59) instead of the shell provider `bin/chirality-resolve.sh`, which 39 files under `tools/` and `bin/` still call and which forks about seven processes per module per root: measured at 118.6 s of a 144.8 s compile phase, 82%, against 0.028 s for the same 53 files read without a fork (`docs/benchmarks/test-suite-wall-clock.md:63-78`); `LE16` pinned the two providers against each other and left both live. The author, 2026-11-08: the first resolver optimization took a run from five minutes to five seconds, and there is likely more. What this row owes: the native resolver as the one provider, the shell file reduced to a thin exec of it or deleted, the two-provider agreement gate of `LE16` retired with it, and a measured before and after on one fixture compile and on the suite's wall clock
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-11-08
---

# lowering-and-emit/LE44: one import provider on every path: `bin/chirality`, `tools/test/run-tests.sh` and every front end under `tools/test/` resolve a root's import closure through the native resolver (`lib/module/resolve.chiral`, 439 lines, built as E87; `prog/resolve.prog`, 104 lines, with no consumer today, `records/lenses/problems.md` PRB-59) instead of the shell provider `bin/chirality-resolve.sh`, which 39 files under `tools/` and `bin/` still call and which forks about seven processes per module per root: measured at 118.6 s of a 144.8 s compile phase, 82%, against 0.028 s for the same 53 files read without a fork (`docs/benchmarks/test-suite-wall-clock.md:63-78`); `LE16` pinned the two providers against each other and left both live. The author, 2026-11-08: the first resolver optimization took a run from five minutes to five seconds, and there is likely more. What this row owes: the native resolver as the one provider, the shell file reduced to a thin exec of it or deleted, the two-provider agreement gate of `LE16` retired with it, and a measured before and after on one fixture compile and on the suite's wall clock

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
