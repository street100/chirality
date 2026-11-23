---
node: arc-geometry
layer: navigation
related: [arcs/README, goals/display, arcs/display-calculus-arc, arcs/canvas-arc, arcs/terminal-arc, arcs/scriba-arc, status-ledger, index]
status: current
updated: 2026-11-22
---

# Arc: geometry

- goals: [[goals/display]], condition 3: "**Geometry.** A box and a glyph have
  positions, and hit testing inverts them."
- reserved element block: **none**. Rows carry arc-local ids `GE1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. No
  row anywhere in `docs/` spells `GE`.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-22 on the author's word. The author directed 2026-09-22 that
conditions 3, 4 and 5 return to the author before an arc is drawn
(`records/author-calls.md:518`, its last column). On 2026-11-22 the author
ruled the partition fork (a) at `records/author-calls.md:518` and answered
"yes" to opening this arc on stated terms: a region type and a half-open
containment predicate over `Fix`, gaps as children; the hit query returns the
root-to-leaf path; the floor is exact, with no tolerance, no capture and no
separate clip; tolerance and capture are named profiles above the floor that
read its exact answer.

## Why this arc exists

The condition claims more than any shipped system holds. [[records/findings]]
`FD-44` (`records/findings.md:763`) surveyed six implementations and two
specifications and found no system where hit testing is the exact inverse of
layout: every one reads at least one region layout never wrote, adds a
tolerance, a capture or a clip, or breaks ties among overlapping siblings by an
order. `FD-45` (`records/findings.md:807`) found that the one exact tiling in
its survey sits a level below the children, where CSS Grid makes a gutter an
empty track.

The partition ruling makes the inverse reachable. Children tile their parent
exactly, gaps are members of the child list, and so every point of a root
region lies in exactly one leaf. The condition then holds in a checkable form:
**for every leaf and every point of its region, the hit query returns that
leaf's root-to-leaf path, and for every point of the root it returns exactly
one path.** What every shipped system puts inside hit testing (tolerance,
capture, clip) sits above that floor as profiles reading its answer, or, for
the clip, falls out of the partition, since no child extends past its parent.

## What the tree already holds

Measured, bank first. [[banks/render]] holds the layout shards; none of them is
two-dimensional geometry.

| group | what exists today | where | rung |
|---|---|---|---|
| coordinate | the fixed-point coordinate type, denominator a type parameter, designed and unminted; fixed point over floats is settled | `docs/arcs/display-calculus-arc.md:215` (`display-calculus/R10`), design `docs/arcs/parts/display-calculus-R10.md` (status `draft`); `docs/decisions/decision-display-numerics.md` (status `settled`) | DESIGNED |
| partition | the only split code in the tree, scriba's window tree: a binary split that tiles exactly when non-degenerate, two degenerate arms returning `(pair r r)`, two fully overlapping rects, and an n-way split that drops its remainder cells. 25 defs, zero importers | `prog/scriba/window.chiral:93`, `:106` (the degenerate arms), `:41` (the remainder comment); [[records/lenses/problems]] PRB-95 (`records/lenses/problems.md:1337`) | SEEDED, reached by nothing |
| one-dimensional layout | `Doc`, six constructors and Lindig's strict renderer: a width-bounded line layout, no regions | `lib/prelude/doc.chiral:77`; E158 (`docs/definitions/status-ledger.md:63`) | IMPLEMENTED |
| cell grid | `(Grid n)`, a pool-backed linear region of 16-byte cells: a grid of integer positions at no fraction, with no region or hit query over it | `lib/protocol/grid.chiral:28` | SEEDED, under fixture roots |
| the tree | `CanvasTree`, the canvas's view result, replacing `Node`; a canvas is `(-> Env State CanvasTree)`, laid out by nothing yet | `docs/arcs/canvas-arc.md:74` (`canvas/G1`) | DESIGNED |
| hit testing | none. `FD-44` §10 grepped `docs/arcs/` and found no roster row covering it | `records/findings.md:763` | none |

## What is missing, and its structure

| group | owns |
|---|---|
| region | the region value over `Fix d` and its half-open containment predicate |
| partition | the child list that tiles its parent, with gap members, and the splits that build one or refuse |
| query | the hit query from a point to a root-to-leaf path, and the stack of partitioned layers a floating layer joins |
| gate | the inverse gate: exact cover, one path per point, every leaf's points returning its path |
| profiles | tolerance and capture, named profiles above the floor reading its exact answer |
| instances | the terminal grid and scriba's window tree carried on the floor, and the glyph run's boxes as leaves |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| region -> `display-calculus/R10` | out of this arc, against the order | `GE1` is generic in `R10`'s denominator and uses both of its kinds: a position origin `(Fix fpos d)` and displacement extents `(Fix fdisp d)`. ⚑ It read `Fix d` and `R10`'s design `draft`; since `records/author-calls.md:815` (2026-11-22) the coordinate carries a position-or-displacement index, and `R10` is audited and minted `E409` (`docs/arcs/parts/display-calculus-R10.md` §7). Its build comes before `GE1`'s build. `Fix 1` costs nothing over `I64` in representation (that design's §5 question 13), so the grid instance lands at `d = 1` |
| gate -> partition | against the numbering | `GE6`'s mutants (an overlap, a hole, a dropped remainder, the `(pair r r)` arm) are the cases `GE4` must refuse, so the gate's mutant set is written with `GE4`'s design, not after its build |
| partition -> `canvas/G1` | out of this arc, forward | a canvas's `CanvasTree` is laid out into `GE3`'s partition. `G1`'s design inherits the gap member and the refusal of a split that cannot tile |
| instances -> partition | against the numbering | `GE11` rewrites scriba's splits onto `GE4`; PRB-95 deliberately took no fix because rewriting the guard would decide the fork in code, and the fork is now ruled |

## REQUIREMENTS

1. **A region is a value over `Fix d`, half-open on two edges.** Observed: a
   gate phase shows two adjacent regions share no point and their union is the
   region they split, at two denominators; a program adding regions at two
   denominators is refused at check.
2. **Children partition their parent exactly, gaps as members.** Observed: for
   every split constructor, the gate shows the children's regions cover the
   parent and pairwise share no point; a split that cannot tile answers `none`,
   and no constructor returns overlapping regions (mutant: the `(pair r r)` arm
   restored goes red).
3. **The hit query is total and returns the root-to-leaf path.** Observed: over
   fixture trees, every point of the root yields exactly one path and every
   point outside yields `none`; the layer stack yields the topmost layer whose
   leaf is not a pass-through leaf.
4. **Hit testing inverts layout.** Observed: for every leaf of each fixture tree
   and every point of its region, the query returns that leaf's path, checked
   exhaustively at small extents; mutants of overlap, hole and dropped
   remainder each go red.
5. **The floor holds no tolerance, capture or clip.** Observed: a census of the
   floor modules finds no radius, held path or clip rect in any signature;
   tolerance and capture exist only as profiles whose one input from the floor
   is the hit query's answer.
6. **The tree's own surfaces stand on the floor.** Observed: the terminal grid's
   cells and scriba's window tree are built on `GE3` and pass `GE6`; PRB-95
   closes.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `geometry/GE1` | the region value `(Box d)` (the condition's own word: `Region` is the kernel's memory-region kind, `lib/typing/kernel.chiral:1084`, and a data of that name fails to load) over `display-calculus/R10`'s coordinate (`E409`): a position origin `(Fix fpos d)` and a displacement extent `(Fix fdisp d)` per axis, the extent non-negative by construction, covering `[x, x+w)` by `[y, y+h)`, the far edge `fix-padd` of origin and extent. ⚑ It read *"over `(Fix d)`: an origin and an extent"*; the kinds since `records/author-calls.md:815` (2026-11-22) ⚑ *Since E418 (`docs/arcs/parts/geometry-GE1.md`):* `(Box k d)`, generic in the origin's kind like `(Fix k d)`, its extents `(Extent d)`, the displacement with its non-negative proof carried; needs no `checker-core/CK70` | region | primitive | new | 1 | specced | `E418` |
| `geometry/GE2` | the containment predicate, half-open on the far edges, total over every point and region at one denominator. ⚑ Since `records/author-calls.md:815` (2026-11-22): a point is a position `(Fix fpos d)` per axis, compared to the origin with `fix-le` and to the far edge with `fix-lt`, both at the position kind ⚑ *Since E419 (`docs/arcs/parts/geometry-GE2.md`, FD-259):* per axis, `x <= p` then `0 <= p - x < w`, never `p < x + w`; an empty extent holds no point | region | law | new | 1 | specced | `E419` |
| `geometry/GE3` | the partitioned child list: a layout node's children are a list whose members are leaves, subtrees or gap members (the CSS Grid empty track of `FD-45`), and the list tiles the parent region exactly | partition | primitive | new | 2 | designed | `unminted` |
| `geometry/GE4` | the exact splits: n-way along one axis by fixed extents and by weights, answering `(Maybe …)`, the remainder distributed by one stated rounding pass over absolute coordinates, and `none` where no exact tiling exists. ⚑ Since `records/author-calls.md:815` (2026-11-22): extents are displacements `(Fix fdisp d)` summed by `fix-add`; a split by weights is `fix-scale` by an integer weight, then `fix-divmod` by the weight total, its remainder the `1/d` steps handed out; the rounding pass is `fix-rescale-round` of absolute positions and `fix-psub` of neighbours | partition | law | new | 2 | open | `unminted` |
| `geometry/GE5` | the hit query: a tree and a point to `(Maybe Path)`, the path root to leaf, gap members answered as the gap's own path ⚑ *From E419 (`docs/arcs/parts/geometry-GE2.md` §5 rows 6-7):* a coordinate becomes an index by floor, never round or truncation | query | primitive | new | 3 | open | `unminted` |
| `geometry/GE6` | the inverse gate, one suite phase: exact cover and pairwise disjointness per split, one path per point of the root, every leaf's points returning its path, exhaustive at small extents over fixture trees; mutants for an overlap, a hole, a dropped remainder and the `(pair r r)` arm; and the floor census of requirement 5 ⚑ *From E419 (§5 rows 6-7, §7):* mutants for round and for truncate-toward-zero, with rows at negative coordinates | gate | tool | new | 2, 3, 4, 5 | open | `unminted` |
| `geometry/GE7` | the layer stack: a floating layer (popover, menu, shadow) is its own partitioned tree over the root region whose uncovered parts are pass-through leaves; the stack's query answers the topmost layer whose leaf is not pass-through, an order between whole layers and never between siblings | query | primitive | new | 3 | open | `unminted` |
| `geometry/GE8` | the tolerance profile: a radius query above the floor that reads the hit query's exact answers and picks among them by a stated rule; never imported by a floor module | profiles | primitive | new | 5 | open | `unminted` |
| `geometry/GE9` | the capture profile: a held path set on a press and released on its release, routing events to the held path while it stands, reading the floor's answer only to set it | profiles | primitive | new | 5 | open | `unminted` |
| `geometry/GE10` | the terminal grid on the floor: `(Grid n)`'s cells as a partition at denominator 1, the hit query answering a cell's path. ⚑ Since `records/author-calls.md:815` (2026-11-22): cell positions `(Fix fpos 1)` and cell extents `(Fix fdisp 1)`, a cell index a position minus the grid origin by `fix-psub` ⚑ *From E419 (§5 rows 6-7):* the grid cell index by floor | instances | primitive | bind | 6 | open | `unminted` |
| `geometry/GE11` | scriba's window tree on the floor: `prog/scriba/window.chiral`'s splits rewritten onto `GE4`, the degenerate arms answering `none` and the remainder distributed; closes PRB-95 | instances | law | connect | 6 | open | `unminted` |
| `geometry/GE12` | a glyph run's boxes as leaves: each glyph's advance box a half-open region, the run tiling its line box, so the hit query on text answers the glyph. ⚑ Since `records/author-calls.md:815` (2026-11-22): each advance a displacement `(Fix fdisp d)` added to a pen position `(Fix fpos d)` by `fix-padd` | instances | primitive | new | 3, 4 | open | `unminted` |

### Coverage

Run 2026-11-22. Requirement 1: `GE1`, `GE2`. Requirement 2: `GE3`, `GE4`,
`GE6`. Requirement 3: `GE5`, `GE6`, `GE7`, `GE12`. Requirement 4: `GE6`,
`GE12`. Requirement 5: `GE6`, `GE8`, `GE9`. Requirement 6: `GE10`, `GE11`.
Every requirement is named by a row, and every row names a requirement.

Origins against §3: `GE1` to `GE9` and `GE12` are `new`, and §3 holds no region,
containment, hit query, layer stack or profile anywhere. `GE10` is `bind`
because `(Grid n)` exists and needs the region surface. `GE11` is `connect`
because the window tree exists and joins the floor; it is not `new`, since the
binary split already tiles exactly in its non-degenerate arm.

## Resume state

2026-11-22: opened, nothing designed. The first stage is the
`display-calculus/R10` design audit (its design is `draft`), since `GE1` is
generic in its type; `GE1` to `GE4`'s designs may run beside it. Out of scope
here and owed to the author before their arcs: display conditions 4 and 5.
