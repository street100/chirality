---
row: geometry/GE3
arc: geometry
title: the partitioned child list: a layout node's children are a list whose members are leaves, subtrees or gap members (the CSS Grid empty track of `FD-45`), and the list tiles the parent region exactly
kind: primitive
origin: new
req: 2
status: draft
updated: 2026-11-23
---

# geometry/GE3: the partitioned child list: a layout node's children are a list whose members are leaves, subtrees or gap members (the CSS Grid empty track of `FD-45`), and the list tiles the parent region exactly

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a layout node's children are one list whose members are a
  leaf, a subtree or a gap, and every value the floor's operations accept
  tiles its region: the members' regions cover it and pairwise share no point,
  so each point of the root lies in exactly one leaf or gap.
- **Serves:** requirement 2 of [[arcs/geometry-arc]] (`docs/arcs/geometry-arc.md:89-93`),
  "**Children partition their parent exactly, gaps as members.** Observed: for
  every split constructor, the gate shows the children's regions cover the
  parent and pairwise share no point; a split that cannot tile answers `none`,
  and no constructor returns overlapping regions (mutant: the `(pair r r)` arm
  restored goes red)." `GE3` owns the type and the invariant; the splits that
  build members by fixed extents and by weights are `geometry/GE4`'s
  (`:117`), and the gate phase is `GE6`'s (`:119`).
- **Goal:** [[goals/display]], condition 3, under the partition ruled (a) at
  `records/author-calls.md:518` (2026-11-22): child regions tile their parent
  exactly, gaps are members of the child list, a floating layer is its own
  partitioned layer above.

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** none names a partition. [[banks/render]] holds the layout shards
  and none is two-dimensional (`docs/arcs/geometry-arc.md:51-52`); its one
  layout home is the one-dimensional `Doc` (`lib/prelude/doc.chiral:77`).
  `GE1`'s design left the bank to the rows where the floor becomes a sum of
  homes (`docs/arcs/parts/geometry-GE1.md:39-46`). With this row it is two
  homes, `prelude/box` (`E418`, `E419`) and the partition here, one shard each.
  ⚑ The bank is owed and this run writes nothing outside its own file; it is
  returned to the session.
- **Position sweep:** owed, Shard 4. A `Tile` is the value a parser of a
  canvas document would build (`docs/arcs/geometry-arc.md:80`, `canvas/G1`),
  and the check below is the judgment such a tree passes. The bank lists
  Shard 4's classes at `docs/banks/attack-position.md:107-108` and sweeps them
  for the parcel decoder at `:326-354` and for length-prefixed records at
  `:560-569`. The design carries the table as its own section after §5.

| what exists | where | rung | reached by |
|---|---|---|---|
| the region: `(data Extent ((d R)) (extent (v (refine I64 (>= 0)))))`, `(data Box ((k Affine) (d R)) (box (x (Fix k d)) (y (Fix k d)) (w (Extent d)) (h (Extent d))))`, `box-at` answering `none` where a far edge wraps | `docs/elements/specs/E418-region-value-box-generic-origins-SPEC.md:207-212`; `lib/prelude/box.chiral` absent at HEAD (`ls lib/prelude/`, 2026-11-23) | SPEC audited, unbuilt | nothing |
| containment: `axis-contains`, `box-contains`, the difference form, exact for every `Box` value | `docs/elements/specs/E419-containment-region-half-open-on-SPEC.md:201-202` | SPEC audited, unbuilt | nothing |
| the coordinate: `Fix k d`, `fix-padd`, `fix-psub`, `fix-add` | `lib/prelude/fixed.chiral:54-55`, `:67`, `:72-73` | IMPLEMENTED (E409) | its gate |
| a data field naming `fpos` or `fdisp` is refused, `load: data-group: unknown name fpos` | `docs/arcs/parts/geometry-GE1.md:73-74` (g01, g02); `checker-core/CK70`, open (`docs/arcs/checker-core-arc.md:688`) | none | |
| the refinement vocabulary: one `I64` against a constant or a binder level, no arithmetic between variables, base `I64` alone | `lib/typing/refine.chiral:10-19`; `lib/typing/kernel.chiral:1857-1858` | IMPLEMENTED | the kernel |
| constructor visibility: every constructor leaves its module | `enforcement/N54`, open (`docs/arcs/enforcement-arc.md:608`) | none | |
| scriba's window tree: `(data Window () (w-leaf (puf (Puffer Str)) (rect Rect)) (w-split (dir Split) (children (List Window))))`, every leaf storing an absolute `Rect` | `prog/scriba/window.chiral:49-51` | SEEDED, reached by nothing (PRB-95, `records/lenses/problems.md:1337`) | nothing |
| its two named failures: the degenerate arms returning `(pair r r)` and `rect-split-n`'s dropped remainder | `prog/scriba/window.chiral:92-93`, `:105-106`, `:113-126` | | |
| ⚑ three more, read 2026-11-23 and not in PRB-95: `window-delete` drops a member and leaves every sibling's rect as it was, so the deleted member's cells are held by nothing (`:204-231`; a promoted sibling keeps its own half, `:216-219`); `window-resize-leaf` changes height and width alike whatever the split's axis (`:326-330`, through `rect-resize`, `:146`), so a resize along one axis moves the other edge past the parent; and on a split sibling it does nothing (`:330`, `(_ w)`), so a resize beside a split leaves a hole | `prog/scriba/window.chiral` | | |
| ⚑ the module does not load: its nested constructor patterns (`:72`, `:158`, `:177`, `:190`, `:254-255`, `:275`, `:353`) are refused by the parser's pattern binder, `load: expected a symbol` (`lib/surface/parse.chiral:132`); probe w00 and w00b below | `prog/scriba/window.chiral` | | |
| its `Split` comment reads `horizontal` as children left to right (`:21-22`) and `rect-split-horizontal` stacks them top to bottom (`:83-97`), which `window-split` follows (`:178-182`) | `prog/scriba/window.chiral` | | |
| `CanvasTree`, the tree a canvas returns: the row is `open` with no design file (`docs/arcs/canvas-arc.md:74`; no `canvas-*` file under `docs/arcs/parts/`, `ls`, 2026-11-23). ⚑ The geometry arc's table reads its rung `DESIGNED` (`docs/arcs/geometry-arc.md:60`) | `docs/arcs/canvas-arc.md:74` | none | |
| `(Grid n)`, a pool-backed region of 16-byte cells, no region or hit query | `lib/protocol/grid.chiral:28` | SEEDED | fixture roots |

**Probe GE3, 2026-11-23**, on shredtower through `tools/contain/remote.sh -n ge3probe`
at HEAD `0a4fe81e`, nothing compiled on the VM. `E418`'s Step 1 code lines
and `E419`'s two defs, verbatim, sat in an overlay root as `prelude/box`; the
draft of Shape U (§4) as `gtile/tile`; a reference as `gtile/oracle`: `hits`
counts the leaf and gap regions holding a point through `box-contains` over
the derived member boxes, and `sweep` scores every point of a window, a hole
inside the root, a point held twice, a point outside held. Each program
resolved under `lib:prog:<root>`, compiled with `bin/chirality-bin` and run.
Sources, generator, runner and three result files at
`records/probes/session-74287982-ge3.tar.xz` (`ge3/`).

| program | result |
|---|---|
| run 2: `(data Tiling ((A (type 0)) (d R)) (tiling (b (Box fpos d)) (t (Tile A d))))`, every program | **`load: data-group: unknown name fpos`**: `CK70` again; `Tiling` is generic in `k` from run 3 on (`ge3/results-run2-fpos-field.txt`) |
| t01: the fixture along x `[2 leaf 1 \| 1 gap \| 4 split along y [2 leaf 2 \| 3 split along x [1 gap \| 3 leaf 3]]]` at `d = 1`, origin (0, 0), 7 by 5; sweep over `[-1,8) x [-1,6)`; `who` at six points | **exit 42**: a tiling, every point held once, none outside |
| t02: the same at `d = 4`, origin numerators (-5, -3), the inner splits off the unit grid (7 + 13, 5 + 11) | **exit 42** |
| t03: along x 2 + 1 + 3 in a width of 7 (a dropped remainder) | **exit 42**: `none` |
| t04: 2 + 1 + 5 in 7 (an overhang) | **exit 42**: `none` |
| t05: a member split along y 2 + 2 in a height of 5; and a deeper member split along x 1 + 2 in a width of 4 | **exit 42**: both `none` |
| t06: a split with no members, at width 0 and at width 7 | **exit 42**: a tiling, then `none` |
| t07: a member of extent 0 (leaf 9) beside one of 7 | **exit 42**: a tiling, every point held once, leaf 9 answers at no point |
| t08: a root box at `x = 2^63 - 1` of width 1, then of width 0 | **exit 42**: `none` (`box-at`), then a tiling |
| t09: a `(Tile Str 1)` | **exit 42** |
| t10a: a `(Tiling I64 fpos 1)` at a `(Tiling I64 fpos 64)` seat | **`load: type mismatch`** |
| t10b: a `(Tile I64 64)` as a member of a `(Tile I64 1)` | **`load: type mismatch`** |
| t10c: an `(Extent 64)` as a member's extent in a `(Tile I64 1)` | **`load: type mismatch`** |
| t10d: a member extent `(extent -1)` | **`load: cannot prove refinement`** |
| t10e: a `(Tiling I64 fdisp 1)` at `tiling-kids`'s seat | **`load: type mismatch`** |
| t11a: t03's list built by the raw `tiling` constructor past `tiling-of` | **exit 5**: five holes, the uncovered column |
| t11b: t04's list built raw | **exit 5**: five points outside the root held |
| t12: four members of `2^62` in width 0, and 7 then four of `2^62` in width 7 (sums 0 and 7 mod `2^64`) | **exit 42**: both `none` |
| t13: a split as the first member of a split along the same axis, `[4 split along x [1 leaf 1 \| 3 leaf 2] \| 3 leaf 3]` | **exit 42**: a tiling, every point held once, `who` right at three points |
| w00: `scriba/window` imported at HEAD, nothing called | **`load: expected a symbol`** |
| w00b: one nested constructor pattern, `((pair (cons a r) s) a)` | **`load: expected a symbol`** |

Six mutants of `gtile/tile`, each a root searched before the base, run over
t01 to t05, t07, t12 and t13. Every one reddens a pinned set:

| mutant | edit | red |
|---|---|---|
| M1 | a member's origin not advanced past the previous member | t01, t02, t13 (3: a point held twice) |
| M2 | advanced by one step too many | t01, t02, t07, t13 |
| M3 | a split's last step answers true, the equation dropped | t03, t05 (2: a tiling where `none` was owed) |
| M4 | the per-member guard `n <= w` made always true | t12 only (2) |
| M5 | a member along x given the parent's width | t01, t02, t07, t13 |
| M6 | a member along x checked against the parent's remaining width, not its own extent | t13 only (2) |

M6 is inert on every fixture whose splits sit last in their parent, since the
remaining width at the last member equals its extent; t13 is the row that
sees it. M4 is red only where a sum wraps: with every extent non-negative the
equation alone refuses an overhang (t04 stays green under M4), and the guard
is what keeps the running width from wrapping back to an exact match.

- **Prior art.** `FD-45` item 4 (`records/findings.md:817`): the one exact
  tiling in its survey is CSS Grid's track list, where a gutter is
  CSSGRID:4438 "an extra, empty, fixed-size track of the specified size," and
  Morphorm puts space and size in one stretch list (MORPHORM:16). Both store a
  size per track and derive each track's position from its predecessors.
  `FD-45` item 1 (`:811`): every engine surveyed writes each child's
  rectangle into the tree by effect and carries a render order, which
  concedes overlap. `FD-45` item 9 (`:827`): Taffy rounds absolute edges and
  takes differences so no gap opens (TAFFYCOMPUTE:264-267). `FD-44`
  (`:763`): five of six implementations read at least one region layout never
  wrote. `FD-259` item 9 (`:7104`): mathlib proves the half-open interval's
  adjacency law, the one-dimensional fact a list of adjacent members rests on.
  **Unpinned, owed as research:** how tiling window managers (i3, tmux,
  Emacs's window tree) store a split, a ratio, a size per child or a
  rectangle per child, and how a resize keeps the sum. Queried 2026-11-23:
  `grep -n -i 'i3wm\|tmux\|window tree\|guillotine\|split ratio' records/findings.md`
  returns one row, on terminal escapes through iTerm2's tmux integration
  (`:5713`), and none on how a split is stored; the call does not lean on the
  answer.

## 3. The delta

The region, its far edges and containment are specced (`E418`, `E419`) over a
built coordinate. Missing:

1. **No child list exists.** No type in `lib/` or `prog/` holds members of a
   region; the only tree over rectangles is scriba's, which stores an absolute
   rectangle per leaf, does not load (w00), and breaks the partition on five
   named paths (§2), three of them edits that move one rectangle and leave its
   neighbours.
2. **No definition of a member's region exists**, so nothing can say what
   "the list tiles the parent" means for a value: no function derives a
   child's box from its parent's.
3. **No gap member exists.** The ruled shape needs a member that holds a
   region and answers the hit query as itself (`docs/arcs/geometry-arc.md:118`).
4. **One relation per split cannot ride the type.** In two dimensions a
   split's extent along its axis is either its own slot's (a same-axis parent)
   or inherited from further up (a cross-axis parent), and the members must
   sum to it. The refinement vocabulary states no fact relating a list's sum
   to a binder (`lib/typing/refine.chiral:10-19`), so this one equation is a
   check, and the shape decides how much else can be made unrepresentable
   around it.
5. **A record holding a position box is refused as written** (run 2), the
   `CK70` form again: the validated pair is generic in the box's kind, as
   `E418`'s `Box` is.

**Verdict:** a real delta: three types and about seven pure operations in one
new module, no compiler change.

## 4. The shapes

`R` abbreviates `(refine I64 (> 0))`. The tree settles none of it: what a
member stores, and where the one equation is checked, are open, and six forms
differ on them. A relation below is an equality or order between two stored
values that a check must hold, since no type here can.

### Shape A: a box per member (the engines' form, scriba's)
- **Form:** each member stores its own `(Box fpos d)`, as Taffy writes a
  rectangle per child (`FD-45` item 1) and scriba stores a `Rect` per leaf
  (`prog/scriba/window.chiral:49-51`). A checked constructor tests each box
  inside the parent, the boxes pairwise disjoint and their union the parent.
- **Costs:** per split, four containment relations per member and a
  disjointness and cover relation over the set, sorted adjacency at best. Two
  members at one position, the `(pair r r)` arm, are a value the type admits.
  Every edit rewrites stored positions: a resize moves every descendant of
  both members, which is where scriba's three edit paths fail (§2). A position
  is written by layout and read again by the hit query, the two-reader shape
  `FD-44` measured in five of six engines.
- **Forbids:** nothing structurally. It alone admits a non-guillotine tiling
  (four boxes around a centre, no full cut).

### Shape A′: a relative box per member
- **Form:** Shape A with `(Box fdisp d)` members placed by `fix-padd`, the
  placement `GE1`'s design held for a consumer that keeps children
  parent-relative (`docs/arcs/parts/geometry-GE1.md:210`).
- **Costs:** Shape A's relations, unchanged; an edit inside a subtree no
  longer moves its descendants, a resize of a member still moves its siblings.
- **Forbids:** what A forbids.

### Shape S: a sized part
- **Form:** every leaf and gap stores its two extents; a split stores only its
  members, its size along its axis the members' sum and across it their common
  extent; a root is an origin and a part.
- **Costs:** per split, `n - 1` relations, every member's cross extent equal.
  Two extents stored per member. A resize along an axis changes the stored
  main extent of every descendant of the member, along both kinds of nested
  split.
- **Forbids:** overlap and holes between siblings, and the sum relation (it is
  derived, wrapping refused by its constructor). It is compositional: a part is
  checked once, alone.

### Shape U: an extent per member, positions derived, the equation checked against the box it lands in
- **Form:** a member stores only its extent along its parent's axis. Its
  origin is the parent's origin plus the extents before it; its cross extent is
  the parent's. A `Tiling` pairs a box with a `Tile`, and `tiling-of` checks,
  top down from the box, that each split's members sum to its slot's extent
  along its axis, answering `none` otherwise. The CSS Grid track list's form,
  gutters as tracks (CSSGRID:4438).

  ```
  (data Axis () (ax-x) (ax-y))
  (data Tile ((A (type 0)) (d R)) (tile-leaf (a A)) (tile-gap) (tile-split (ax Axis) (ms (List (Pair (Extent d) (Tile A d))))))
  (data Tiling ((A (type 0)) (k Affine) (d R)) (tiling (b (Box k d)) (t (Tile A d))))
  ```
- **Costs:** one relation per split, the sum, checked in one pass over the
  members. A `Tile` alone means nothing until a box is given; a subtree is
  re-checked only against the slot it moves into. Measured: loads and holds
  (t01, t02, t13), refuses the dropped remainder, the overhang, a nested
  mismatch and a wrapping sum (t03 to t05, t12), and every one of six mutants
  reddens a pinned set.
- **Forbids:** two members at one position, a hole or an overlap between
  siblings, a member wider or taller than its parent across the axis, and a
  member outside its parent: none is expressible, since no position and no
  cross extent is stored. A non-guillotine tiling. Two readers disagreeing on
  where a member is: one function derives it.

### Shape U-rest: Shape U whose last member takes the remainder
- **Form:** the last member stores no extent; it takes the slot's extent less
  the others' sum.
- **Costs:** the relation becomes an order, the others' sum at most the slot.
- **Forbids:** a dropped remainder, by absorbing it: a list that falls short
  widens its last member with no refusal, so the mutant `GE6` owes for a
  dropped remainder (`docs/arcs/geometry-arc.md:119`) has no red to go.

### Shape B: weights only, laid out on every read
- **Form:** members store weights; every read divides the slot by the weight
  total, Morphorm's stretch units (MORPHORM:16).
- **Costs:** no check at all, every value tiles every box; the remainder pass
  re-runs at every query.
- **Forbids:** a fixed extent. A glyph run's advances (`GE12`), the grid's
  unit cells (`GE10`) and a resized window (`GE11`) become weights stretched
  silently to whatever box they meet. That is `canvas/G1`'s description, the
  thing laid out into a partition (`docs/arcs/geometry-arc.md:80`), not the
  partition.

### Shape I: the extent as a type index
- **Form:** `(Tile n)` indexed by its extent, members summing in the index.
- **Unavailable:** a member's remainder would be `(Tile (- n e))`, arithmetic
  in an index, which the vocabulary does not state (`lib/typing/refine.chiral:10-19`),
  and a layout computed at run time has no static extent.

## 5. The call

- **Chosen:** **Shape U**, an extent per member, positions and cross extents
  derived, the one equation per split checked by `tiling-of` against the box
  the tile lands in, as its own element. It is the form with the fewest
  relations a check must hold, one per split, and that one is the relation no
  type here can state (§3 item 4); every other way a list fails to tile has no
  value to be. Requirement 2 rules out the two forms with no check: it asks
  that "a split that cannot tile answers `none`" (`docs/arcs/geometry-arc.md:91-92`),
  and U-rest and B never answer `none`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The shape | **RESOLVED: U** | (i) P4: *"Do not enforce good behavior by listing the bad and forbidding it"* (`PRINCIPLES.md:126-127`). Shape A's constructor lists overlap, a hole, a member outside its parent and a cross mismatch, and refuses each; U makes all four inexpressible, since no position and no cross extent is stored, and checks only the sum. (ii) Requirement 2's `none` (above) refuses U-rest and B. (iii) Against S: `n - 1` relations per split where U has one, two extents stored per member, and a resize that rewrites every descendant's stored size where U's cross-axis descendants follow for free. (iv) The ruled shape's source is a track list storing sizes and deriving positions, gutters as tracks (`FD-45` item 4, CSSGRID:4438; `records/author-calls.md:518`). (v) One function derives a member's region, so layout and the hit query read one answer, where five of six engines read a region layout never wrote (`FD-44`, `records/findings.md:763`). Measured: t01 to t13, M1 to M6 |
| 2 | How "tiles exactly" is carried | **RESOLVED: by the type, except one equation per split, which `tiling-of` checks** | The type: positions and cross extents are not stored (§4, Shape U's *Forbids*). The check: `tiling-of` is the one way to a `Tiling`, and the floor's operations take a `Tiling` (t10e). The raw `tiling` constructor bypasses it while `enforcement/N54` is open (`docs/arcs/enforcement-arc.md:608`), measured: t03's list built raw holds five holes (t11a), t04's five points outside the root (t11b). The limit is `E418`'s for `box-at`, stated the same way (`docs/arcs/parts/geometry-GE1.md:208`). Once `N54` keeps `tiling`, an untiled `Tiling` is unconstructible outside the module. `GE4`'s splits make the equation hold by their arithmetic and still end through `tiling-of`, or sit in this module |
| 3 | How the type tells a leaf, a subtree and a gap apart | **RESOLVED: three constructors of `Tile`** | `tile-leaf` carries a payload `A`, generic, since the consumers differ: a puffer (`GE11`), a grid cell (`GE10`), a glyph (`GE12`), a canvas item (`canvas/G1`); t09 builds a `(Tile Str 1)`. `tile-split` carries an axis and the member list, each member a `(Pair (Extent d) (Tile A d))`. `tile-gap` carries nothing. A gap is not a leaf with an empty payload: `GE5` answers a gap as its own path (`docs/arcs/geometry-arc.md:118`), `GE8`'s tolerance profile picks among exact answers (`:121`), and requirement 5's census reads the floor (`:102-105`), each without knowing `A` |
| 4 | What a gap carries | **RESOLVED: its member's extent, nothing else; DEFERRED(`geometry/GE7`) for pass-through** | Every member carries its extent, and the hit query names the gap by its place in the list. A floating layer's uncovered parts are *"pass-through leaves"* in `GE7`'s row (`docs/arcs/geometry-arc.md:120`), a payload of that layer's `A`, so a gap in a menu's gutter catches a press and a pass-through leaf does not, with no flag on the gap |
| 5 | A member of extent zero (`GE1` question 4, `docs/arcs/parts/geometry-GE1.md:206`) | **RESOLVED: admitted; DEFERRED(`geometry/GE4`) whether a split hands one out** | An `Extent` admits zero (`GE1` question 3) and a zero extent holds no point (`E419`, `docs/elements/catalog.md:850`). t07: leaf 9 at extent 0 answers at no point and every other point is held once. Requirement 4's "every point of its region" holds vacuously |
| 6 | A split with no members | **RESOLVED: admitted only in a slot of extent 0** | The same equation, the empty sum (t06) |
| 7 | One axis per split, so only guillotine tilings | **RESOLVED** | `GE4`'s splits run along one axis (`docs/arcs/geometry-arc.md:117`), and the exact tiling `FD-45` found is a track list per axis (item 4). A non-guillotine layout stays expressible: an item cut into two leaves carrying one payload, the hit query answering either path for it. No row on this arc or `canvas/G1` names one |
| 8 | Children absolute, relative, or neither (`docs/arcs/parts/geometry-GE1.md:210`, `docs/arcs/parts/geometry-GE2.md:228`) | **RESOLVED: neither** | A member stores an extent; its origin is derived by one numerator sum per member. No `box-place` ships and `(Box fdisp d)` still has no floor consumer |
| 9 | Axis names | **RESOLVED: `ax-x`, `ax-y`, the coordinate the members advance along** | scriba's file names `horizontal` one way in its comment and the other in its code (§2), the ambiguity a name by coordinate removes. x before y, as `E418`'s fields are |
| 10 | `Tiling` generic in the box's kind | **RESOLVED: generic, the floor typed at `fpos`** | Forced: the field `(Box fpos d)` is refused (run 2), `CK70`'s form, as for `E418`'s `Box` (`docs/arcs/parts/geometry-GE1.md:192-199`). A `(Tiling A fdisp d)` comes only from the raw constructor and is refused at every floor seat (t10e). Nothing in it is replaced when `CK70` lands |
| 11 | Where the equation is checked | **RESOLVED: top down, at `tiling-of`** | A cross-axis split's slot extent comes from above (§3 item 4), so a check per split node would need the node's size stored, which is Shape S. A subtree moved into another slot is re-checked against that slot alone, the slot's box derived on the way down |
| 12 | Overflow | **RESOLVED** | Each member is tested `n <= w` against the running remainder before it is subtracted, so the remainder never wraps; t12's sums of 0 and 7 mod `2^64` are refused, and M4 reddens t12 alone. The root box's far edges pass `box-at`'s test inside `tiling-of` (t08). A derived origin is at most the root's far edge, which that test bounded, so no derived box wraps |
| 13 | The operations | **RESOLVED** | `Axis`, `Tile`, `Tiling`; `tiling-of : (0 A (type 0)) (0 d R) (Box fpos d) (Tile A d) -> (Maybe (Tiling A fpos d))`; `tiling-box`, `tiling-tile`; `tiling-kids : (0 A (type 0)) (0 d R) (Tiling A fpos d) -> (List (Tiling A fpos d))`, each member's tiling in list order and nil at a leaf or gap, the one definition of a member's region. Internal: `tile-ok`, `kids-at`. The hit query is `GE5`'s, the splits `GE4`'s, edits `GE11`'s |
| 14 | Module and names | **RESOLVED** | `lib/prelude/tile.chiral`, `(module prelude/tile (cat A) (alt upper))`, importing `prelude/prelude`, `prelude/fixed`, `prelude/box`: the base shelf (`MAP.md:113`), beside the one-dimensional layout `Doc` (`lib/prelude/doc.chiral:77`). Not in `prelude/box`: a payload-generic tree over the region is a second concept, and `GE4`, `GE5`, `GE7` grow it. `Tile` is the requirement's own verb. No `data`, `def` or `declare` head named `Axis`, `Tile`, `Tiling`, `ax-x`, `ax-y`, `tile-*` or `tiling-*` exists under `lib/`, `prog/` or `tools/test/samples/` (grep, 2026-11-23) |
| 15 | The element boundary, with `GE4` or alone | **RESOLVED: alone** | One element only where the parts are unbuildable apart (`docs/decisions/decision-primitive-with-consumer.md:89-92`). `tiling-of` is indifferent to how extents were computed: every probe built its lists by hand. `GE4` returns this row's types, so the dependence runs one way, as `E419`'s on `E418`. `GE4` keeps forks of its own (which members take the remainder, fixed against weighted, the rounding pass across denominators), which a fold would decide here without its design run. Consumers named (`:100-102`): `GE4` to `GE7`, `GE10` to `GE12`, `canvas/G1` |
| 16 | What `canvas/G1` inherits | **DEFERRED(`canvas/G1`)**, the terms fixed here | Its `CanvasTree` is the description laid out into a partition (`docs/arcs/geometry-arc.md:80`): its layout answers `(Maybe (Tiling X fpos d))`, every uncovered span a `tile-gap`, and `none` where a split cannot tile, never a default placement (SwiftUI's unplaced subview, `FD-45` item 6, `records/findings.md:821`) |
| 17 | `GE11`'s rewrite | **DEFERRED(`geometry/GE11`)** | `Window` becomes a `(Tiling (Puffer Str) fpos 1)`: a split replaces a leaf by two members, a resize moves extent between two adjacent members and re-splits only content split along the same axis, a delete hands the member's extent to a neighbour. The rewrite also meets the load failure (w00): no nested constructor pattern. ⚑ PRB-95 names two of the five failing paths and not the load failure; the three edit paths and w00 are owed to its row by the session |
| 18 | `GE6`'s gate | **DEFERRED(`geometry/GE6`)**, the mutant set handed on | The oracle counts regions through `box-contains` over `tiling-kids`, never through the equation. Fixtures put a split in a non-last place (M6 is inert otherwise), at two denominators with splits off the unit grid and a negative origin (t02). The arc's four named mutants (`docs/arcs/geometry-arc.md:119`) map: an overlap to M1 and M5, a hole to M2, a dropped remainder to M3; the `(pair r r)` arm has no value in U, and its one reach here is M1, a member's origin not advanced landing it on the one before. In `GE4` and `GE11` it is the degenerate split, which answers `none` |
| 19 | `GE4`'s rounding pass | **DEFERRED(`geometry/GE4`)** | Absolute edges are prefix sums here, so rounding each edge and taking differences telescopes: the rounded extents sum to the rounded slot and pass `tiling-of`, Taffy's rule (`FD-45` item 9, TAFFYCOMPUTE:264-267) |
| 20 | A run of equal members for the grid | **DEFERRED(`geometry/GE10`)** | `GE10`'s row asks for the cells as a partition (`docs/arcs/geometry-arc.md:123`), which a list is: 24 rows of 80 cells is 1,944 members. A run constructor would be a fourth arm every case on `Tile` meets; `GE10`'s design argues it with a measurement if it wants one |
| 21 | What a `Tiling` costs | **RESOLVED by rule, measured by the SPEC** | Per member a list cell, a pair cell and a `Tile` cell; `Extent` is its numerator's word (`E265`, `docs/definitions/status-ledger.md:215`). `tiling-of` visits each member once; `tiling-kids` allocates one list per level read. Not measured here |

No NEEDS-AUTHOR.

## The position sweep

A `Tile` is the value a parser of a canvas document would build, and
`tiling-of` is the judgment it passes before any floor operation reads it.
`GE3` parses no bytes: the parser is `canvas/G4`'s document
(`docs/arcs/canvas-arc.md:77`) and its hostile corpus `canvas/Q4` (`:88`).
The rows below hold the tree-shaped classes the parcel decoder's flat frame
did not meet. The state column is omitted: no parser builds a layout tree at
HEAD.

### Shard 4, a layout tree a document's parser builds

| class | CWE (`CVCWECSV`) | held by, in this element |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: `tiling-of` is the one way to a `Tiling` (question 2); the raw constructor's bypass is `N54`'s limit, measured (t11a, t11b) |
| syntactically invalid input accepted | 1286 (`:874`) | not this element's: the document's grammar is `canvas/G4`'s |
| fields inconsistent with each other | 1288 (`:876`) | type, then check: no position or cross extent is stored, so none can disagree with a sibling; the one relation left, a split's sum, is checked (t03 to t05, t12). Mutants M3 and M4 |
| validated before canonicalized | 180 (`:156`) | construction: no canonical form exists to diverge from. A same-axis nested split and its flattening tile alike and are two values with two path sets (t13 against t01's form); nothing compares tilings by geometry |
| untrusted data deserialized into arbitrary objects | 502 (`:432`) | type: three constructors, the payload the caller's `A`; no member selects a type |
| uncontrolled recursion | 674 (`:575`) | limit, owned: `tiling-of` and `tiling-kids` recurse once per level, and depth is bounded only by the value's size. Zero extents make depth free of area: a chain of zero-extent splits passes. The bound is the parser's input ceiling, `canvas/G4`'s format and `canvas/Q4`'s corpus |
| data amplification | 409 (`:354`) | construction: a `Tile` is linear in its source; `tiling-kids` derives one level's boxes on demand and stores none |
| recursive entity expansion | 776 (`:628`) | limit, owned: a value built in code may share one subtree under many members, and `tiling-of` then costs the unfolded tree. A parser that builds one node per syntax node shares nothing; a document format with references is `canvas/G4`'s to refuse or bound, and `canvas/Q4`'s corpus to test |
| a quantity or count read from the input | 1284 (`:872`) | construction: member counts size nothing; each member is one list cell the parser already built |
| an index or offset read from the input | 1285 (`:873`) | none here: no member is found by index, and a path index is `GE5`'s |
| offset arithmetic overflow | 190 (`:165`) | construction: the per-member guard before the subtraction and `box-at`'s test on the root (question 12; t08, t12); M4 reddens t12 alone |
| two readers of one layout disagree | 436 (`:376`), 115 (`:98`) | construction: `kids-at` is the one function that places a member; the hit query, the gate and a painter read its answer, and no position is stored to read twice (question 1 (v)) |
| decode cost driven by the sender | 400 (`:345`) | construction: `tiling-of` is linear in the members of a tree-shaped value; the shared-subtree case is the 776 row |
| a malformed tree crashing the reader | 617 (`:529`), 248 (`:216`) | construction: `tiling-of` is total, `none` on every failing sum (t03 to t06, t12); deep recursion is the 674 row |

One class this sweep finds that [[bug-classes]] holds by no name: a total
check over a tree whose cost is its unfolded size, reached by a value that
shares subtrees (the 776 row in a value built in code, no parser involved). No
CWE is pinned for it beyond 776's entity form.

## 6. The mint packet

- **Elements: one, alone.** `Tile`, `Tiling`, `tiling-of` and `tiling-kids`
  constrain each other: the check is the meaning of the derived regions, and
  the regions are what the check makes exact. `GE4` is not folded (§5
  question 15): it consumes this element's types and keeps forks of its own.
  Consumers, rows of this arc and one beside it: `geometry/GE4`, `GE5`, `GE6`,
  `GE7`, `GE10`, `GE11`, `GE12` (`docs/arcs/geometry-arc.md:117-125`) and
  `canvas/G1` (`:80`), as [[decisions/decision-primitive-with-consumer]]
  requires (`:100-102`).
- **Band:** `UNASSIGNED`. The arc holds no block (`docs/arcs/geometry-arc.md:13`);
  the mint takes the next number free tree-wide
  ([[decisions/decision-lane-split]], bands advisory since 2026-09-06).
- **Catalog row**, seven columns, appended at the file's end:

```
| E<NN> | **The partitioned child list: a tile is a leaf, a gap or a split along one axis whose members store only their extents, and a tiling is a box and a tile whose every split sums exactly to its slot.** `(data Axis () (ax-x) (ax-y))`, `(data Tile ((A (type 0)) (d (refine I64 (> 0)))) (tile-leaf (a A)) (tile-gap) (tile-split (ax Axis) (ms (List (Pair (Extent d) (Tile A d))))))` and `(data Tiling ((A (type 0)) (k Affine) (d (refine I64 (> 0)))) (tiling (b (Box k d)) (t (Tile A d))))` over E418's region. A member's origin is its parent's plus the extents before it and its cross extent is its parent's, so two members at one position, a hole or overlap between siblings, a member past its parent and a cross mismatch have no value. The one relation left, each split's members summing to its slot's extent along its axis, is checked top down by `tiling-of : (Box fpos d) (Tile A d) -> (Maybe (Tiling A fpos d))`, which answers `none` on a dropped remainder, an overhang, a nested mismatch, a sum that wraps and a root box whose far edge wraps. `tiling-kids` derives each member's tiling, the one definition of a member's region that the hit query, the gate and a painter read. A gap is a member that holds a region and carries no payload; a leaf's payload is generic. A member of extent zero is admitted and holds no point; a split with no members tiles only an empty slot. The floor is typed at `fpos`; `Tiling` is generic in the box's kind because a field cannot name `fpos` (`checker-core/CK70`). The raw `tiling` constructor bypasses `tiling-of` until `enforcement/N54` keeps constructors | primitive | the CSS Grid track list, a gutter an empty fixed-size track and positions derived from track sizes (CSSGRID:4438); Morphorm's space and size in one stretch list (MORPHORM:16); Taffy's absolute rounding (TAFFYCOMPUTE:264-267); FD-45, FD-44, FD-259 | published-pattern | requirement 2 of the geometry arc, children partition their parent exactly with gaps as members; the partition ruled (a) at `records/author-calls.md:518`; consumed by `geometry/GE4`, `GE5`, `GE6`, `GE7`, `GE10`, `GE11`, `GE12` and `canvas/G1`; designed by geometry/GE3 | SH |
```

- **Ledger row**, six columns, appended at the file's end beside `E418` and
  `E419` (`docs/elements/ledger.md:671-672`):

```
| E<NN> | tile | design | the partitioned child list: Axis, Tile A d (tile-leaf, tile-gap, tile-split of (Pair (Extent d) (Tile A d)) members) and Tiling A k d in lib/prelude/tile.chiral, category A, importing prelude/prelude, prelude/fixed and prelude/box; tiling-of checks each split's sum against its slot top down, tiling-kids derives every member's box by prefix sums; tiling-box, tiling-tile | ←E418, E419 | SH |
```

- **Roster:** the mint sets the row `minted` with its `E#`.
- **Handed on, no edit here:** §5 questions 16 to 20 to `canvas/G1`, `GE11`,
  `GE6`, `GE4` and `GE10`; the three failing edit paths and the load failure
  of `prog/scriba/window.chiral` (§2) to PRB-95's row; the bank §2 names.
- **Size:** three files and a fixture directory, about 420 lines added, none
  changed. Basis: probe GE3's sources (`gtile/tile` 25 lines, `gtile/oracle`
  25, twenty programs) and `E418`'s plan at the same altitude
  (`docs/elements/specs/E418-region-value-box-generic-origins-SPEC.md:221`,
  56 lines for its module).

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/prelude/tile.chiral` | three `data`, six definitions, a header stating the derived regions, the one equation, the wrap guard and the `N54` and `CK70` limits | ~50 | `gtile/tile` is 25 lines with a short header |
  | a native judge under `prog/` | t01 to t09, t11 to t13 as rows, the sweep oracle, M1 to M6 with their red sets | ~250 | `gtile/oracle` 25 lines plus thirteen probe bodies of 2 to 5 lines; `E409`'s judge at 536 lines for 58 rows |
  | `tools/test/<name>.sh` and a phase in `tools/test/run-tests.sh` | the front end; the phase number taken at build time (`records/author-calls.md:73`) | ~90 | `fixed-point.sh` 137 |
  | `tools/test/samples/<name>/` | t10a to t10e's refusals | ~30 | probe GE3's sources |

  Its build follows `E418`'s and `E419`'s, one lib-touching build at a time.
- **Related:** [[arcs/geometry-arc]], [[arcs/parts/geometry-GE1]],
  [[arcs/parts/geometry-GE2]], [[arcs/canvas-arc]], [[arcs/checker-core-arc]]
  (`CK70`), [[arcs/enforcement-arc]] (`N54`), [[banks/attack-position]]
  (Shard 4), [[banks/render]], `records/probes/session-74287982-ge3.tar.xz`.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
