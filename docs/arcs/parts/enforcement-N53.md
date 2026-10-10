---
row: enforcement/N53
arc: enforcement
title: a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-10
---

# enforcement/N53: a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/enforcement-arc]], "<the requirement, quoted>".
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
