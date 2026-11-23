---
row: geometry/GE2
arc: geometry
title: the containment predicate, half-open on the far edges, total over every point and region at one denominator. ⚑ Since `records/author-calls.md:815` (2026-11-22): a point is a position `(Fix fpos d)` per axis, compared to the origin with `fix-le` and to the far edge with `fix-lt`, both at the position kind
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-23
---

# geometry/GE2: the containment predicate, half-open on the far edges, total over every point and region at one denominator. ⚑ Since `records/author-calls.md:815` (2026-11-22): a point is a position `(Fix fpos d)` per axis, compared to the origin with `fix-le` and to the far edge with `fix-lt`, both at the position kind

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** for every box the checker admits and every point at the box's
  denominator, one function answers whether the point lies in
  `[x, x+w)` by `[y, y+h)`, exactly, with no case where it answers otherwise
  for a value near the top or bottom of the word; a box with a zero extent holds
  no point.
- **Serves:** requirement 1 of [[arcs/geometry-arc]] (`docs/arcs/geometry-arc.md:85-88`),
  "**A region is a value over `Fix d`, half-open on two edges.** Observed: a
  gate phase shows two adjacent regions share no point and their union is the
  region they split, at two denominators; a program adding regions at two
  denominators is refused at check." `E418` holds the value; the observed half,
  two adjacent regions sharing no point, is a statement about containment and
  is this row's.
- **Goal:** [[goals/display]], condition 3, "A box and a glyph have positions,
  and hit testing inverts them", under the author's terms of 2026-11-22: "a
  region type and a half-open containment predicate over `Fix`"
  (`docs/arcs/geometry-arc.md:19-27`).

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/render]] holds the layout shards and none is
  two-dimensional geometry (`docs/arcs/geometry-arc.md:50-51`). `GE1`'s design
  measured that no bank names a region and left the bank to the arc's later
  rows, where the floor becomes a sum of homes (`docs/arcs/parts/geometry-GE1.md:39-46`).
  Containment adds no home: it is one comparison over `E418`'s value and
  `E409`'s coordinate, the two shards below.
- **Phantom check**, 2026-11-23: `grep -rln -i 'rect-contains\|box-contains\|point-in\|in-rect\|contains-point' lib prog`
  returns nothing. `prog/scriba/window.chiral` holds `rect-union` (`:154`) and
  no point test.
- **Position sweep:** owed. The predicate is the bounds comparison a consumer
  runs before taking an index from a coordinate, the seat `R10`'s question 14
  names (`docs/arcs/parts/display-calculus-R10.md:326`): "a rounded coordinate
  taken into an index wraps at the range question 8 states. That seat is the
  consumer's, `geometry/GE5`'s hit query, `GE10`'s grid ... and each owes
  Shard 6's sweep at its own design." Shard 6 is swept in the bank
  (`docs/banks/attack-position.md:131-134`); its classes are carried after §5.

| what exists | where | rung | reached by |
|---|---|---|---|
| the coordinate, `(Fix k d)`, with `fix-lt` (`:62`) and `fix-le` (`:63`) at either kind, one kind per call; `fix-psub` position minus position (`:73`), exact when `\|x - y\| < 2^63` (`:33`); past a bound "the result wraps and nothing here checks it" (`:15-17`) | `lib/prelude/fixed.chiral`; E409 | IMPLEMENTED, gated by Phase 197 | `prog/samples/e409-fixed-sprite.prog` |
| `fix-floor` toward minus infinity (`:58`), `fix-round` nearest (`:59`), the two rescales (`:60-61`) | `lib/prelude/fixed.chiral` | IMPLEMENTED | the same |
| the region, `(Box k d)` with `(Extent d)` extents refined `(>= 0)`; `box-far-x`, `box-far-y` add numerators, exact below `2^63`; `box-at` answers `none` where a far edge wraps; the raw `box` constructor bypasses `box-at` until `enforcement/N54` | `docs/elements/catalog.md:849`, `docs/elements/ledger.md:671`; design `docs/arcs/parts/geometry-GE1.md:208` (row 6) | DESIGNED: minted, its SPEC in progress (`docs/elements/specs/E418-region-value-box-generic-origins-SPEC.md`, not read here) | nothing yet |
| `E418`'s catalog row types the floor at the point set: "the floor's operations are typed at `(Box fpos d)`, a point set"; and its design leaves containment here: "Containment is `GE2`'s" (row 8) | `docs/elements/catalog.md:849`; `docs/arcs/parts/geometry-GE1.md:210` | DESIGNED | |
| constructors leave their module, so any importer builds a `Box` with any numerators | `enforcement/N54`, open, `unminted` (`docs/arcs/enforcement-arc.md:608`) | none | |
| the grid's cell index: `put-cell` writes at `(* (+ (* cr cols) cc) cell-bytes)` from a cursor nothing bounds, and advances `cc` by one | `lib/protocol/grid.chiral:176-177` | SEEDED, under fixture roots | `vt-parser.chiral` and four sample roots (`docs/banks/render.md:131`) |
| no unsigned comparison: the prelude's one unsigned operation is `mulhu` | `lib/prelude/prelude.chiral:74` | n/a | |

**Probe GE2, 2026-11-23**, on shredtower through `tools/contain/remote.sh -n ge2probe`,
nothing compiled on the VM. `Extent`, `Box` and the candidate predicates sit in
a module `gbox/box` under a scratch root, imported by each program across the
module boundary and resolved under `lib:prog:<root>`, compiled with
`bin/chirality-bin` and run. c01 to c07 and the two mutants at HEAD `0ed467f4`,
c08 and c09 at `cd236627`. Sources, runner and results at
`records/probes/session-74287982-ge2.tar.xz` (`ge2/`). The probes spell the
predicate `box-has` (c01 to c07) and `box-contains` (c08, c09), the axis form
`span-has-n`; §5 names them `box-contains` and `axis-contains`. "Difference
form" is `x <= p`, then `q = p - x`, then `0 <= q < w`; "far-edge form" is the
row as written, `x <= p < x + w`.

| program | result |
|---|---|
| c01: one axis, x in [-4, 4], w in [0, 5], p in [-10, 10], 1134 triples; a reference that lists the box's points `x, x+1, …, x+w-1` against the difference form and the far-edge form | **exit 42**: both agree with the reference on every triple |
| c02: two axes through the imported `box-has` at `d = 1` and `d = 64`, x, y in [-1, 1], w, h in [0, 2], px, py in [-3, 4], 5184 cases each, against the reference; then requirement 1's law along each axis at each denominator, a left box `(x, w1)` and a right box `(x + w1, w2)` share no point and their union is `(x, w1 + w2)`, 1792 cases each | **exit 42**: every count zero |
| m01 closed: c01's sweep against the far edge closed, `q <= w` | **exit 54**: 54 mismatches, one per `(x, w)` pair |
| m01 openorigin: the origin open, `x < p` | **exit 45**: 45 mismatches, one per pair with `w >= 1` |
| c03: rows at the word's ends, boxes from the raw constructor, M = `2^63 - 1`. B1 `x = M - 4, w = 10` (the far edge wraps); B2 `x = -10, w = M`; B3 `x = M, w = 0`; B4 `x = -2^63, w = M`; B5 `x = 0, w = 0` | **exit 42**, thirteen rows as expected: B1 the difference form holds M and the far-edge form misses it; B2 the difference form refuses M, the form with `0 <= q` dropped admits it (`M - (-10)` wraps negative), M - 11 held and M - 10 refused; B3 and B5 hold nothing; B4 refuses -1 and holds -2 and `-2^63` |
| c04a: a `(Box fpos 64)` with `(Fix fpos 1)` points | **`load: type mismatch`** |
| c04b: a `(Box fpos 1)` with `(Fix fdisp 1)` points | **`load: type mismatch`** |
| c04c: a `(Box fdisp 1)` with `(Fix fpos 1)` points | **`load: type mismatch`** |
| c04d: a `(Box fdisp 1)` with `(Fix fdisp 1)` points at the position-typed predicate | **`load: type mismatch`** |
| c04e: a `(Point fdisp 1)` record at a predicate taking `(Point fpos d)` | **`load: type mismatch`** |
| c04f: the kind-generic predicate given a `(Box fdisp 1)` and `(Fix fpos 1)` points | **`load: type mismatch`** |
| c05: the kind-generic predicate on a `(Box fdisp 1)` with displacement points | **exit 42**: admitted, answers as the position form does |
| c06: `(data Point ((k Affine) (d …)) (point (x (Fix k d)) (y (Fix k d))))` and a predicate over `(Point fpos d)` | **exit 42** |
| c07: control, a contained point | **exit 42** |
| c08: a point at `d = 64` against a box at `d = 1`, `[1, 3)` by `[0, 1)`, px in [0, 255]; the reference is the box scaled up exactly to `d = 64`; the point brought down by `fix-rescale-floor` and by `fix-rescale-round` | **exit 64**: floor disagrees on 0 points, round on 64, 32 at each edge |
| c09: four cells `[0, 4)` at `d = 64`; for each contained px in [0, 255], the cell index from the offset `fix-psub px x` by `fix-floor` and by `fix-round` | **exit 9**: floor leaves `[0, 4)` on no point; round reaches 4 (32 points, the count capped at 9) |

- **Prior art.** `FD-44` item 4 (`records/findings.md:773`) pins Flutter's hit
  test reading layout's own size through one containment call,
  FLUTBOX:2957 "if (_size!.contains(position)) {". ⚑ *DESIGN audit 2026-11-23:
  this read "owed as research"; `FD-259` answers it.* Every published type read
  there tests half-open with the origin closed and holds nothing at a zero
  extent: Skia's `SkIRect` and `SkRect`, Chromium's `gfx::Rect`, pixman's
  boxes and so cairo's and Weston's regions, euclid's `Box2D` and `Rect`, Go's
  `image.Rectangle`, Java AWT's `Rectangle` (`FD-259` items 1 to 8). Those that
  store edges form no sum in the test. Those that store an extent keep the sum
  from wrapping by an invariant set at construction: Skia and Chromium
  saturate the far edge, so neither integer rectangle holds the word's top
  value; pixman refuses a wrapped far edge as empty, the route `box-at` takes;
  cairo narrows its coordinate range; euclid's `Rect` does nothing (items 1 to
  4, 6). Java AWT alone guards the sum inside the test, after its unguarded
  difference form, this design's Shape B without `0 <= q`, answered true for a
  point the rectangle does not hold, and its evaluator refused the far-edge
  form, Shape A, as failing at `width = MAX_VALUE` (JDK-4394562, fixed in
  1.4.0; item 8). mathlib proves the one-dimensional law of requirement 1 over
  an ordered type with no wrap (item 9). No verified library proving
  containment over machine words was found (item 10).

## 3. The delta

The coordinate, its comparisons, the region and its far edges exist or are
minted. Missing:

1. **No containment operation exists.** The phantom check in §2 finds none,
   and `E418`'s operation list ends at the far edges (`docs/elements/ledger.md:671`).
2. **The row's comparison is inexact on values the checker admits.** It reads
   "compared to the origin with `fix-le` and to the far edge with `fix-lt`".
   The far edge is exact below `2^63` and `box-at` refuses a box whose far edge
   wraps, but the raw constructor builds one while `enforcement/N54` is open, and
   there the far-edge form drops points the box covers (c03 B1). The row's own
   word is "total over every point and region", so the comparison has to be
   exact over every value of the type, the bypassed ones included.
3. **Nothing observes requirement 1's half-open law.** Two adjacent regions
   sharing no point, with their union the region they split, is a statement
   about containment; `E418`'s gate can refuse a mixed denominator but has no
   predicate to observe the law with.
4. **The meeting of two denominators has no stated rule.** A mixed call is
   refused at check (c04a), so a caller rescales. Bringing a point down by
   rounding shifts the box by half a unit against layout (c08), and an index
   rounded from a contained offset leaves the box (c09). Both are consumers'
   seats (`GE5`, `GE10`), and the rule they need is measured here.

**Verdict:** a real delta: two pure definitions in `E418`'s module and the gate
that observes requirement 1's law. No compiler change.

## 4. The shapes

`R` abbreviates `(refine I64 (> 0))`. The tree settles the half-open rule
(requirement 1, and `E418`'s "covering `[x, x+w)` by `[y, y+h)`",
`docs/elements/catalog.md:849`). It leaves open the comparison's form, the
kinds it is typed at, how a point is carried, and what the predicate answers.
Five forms differ on those.

### Shape A: the row as written, the far-edge form
- **Form:** `box-contains : (0 d R) (Box fpos d) (Fix fpos d) (Fix fpos d) -> Bool`,
  per axis `(fix-le x p)` and `(fix-lt p (box-far-x b))`.
- **Costs:** two compares per axis.
- **Forbids:** nothing beyond the types. Exact only on `box-at`'s path: a raw
  box at `x = 2^63 - 5, w = 10` covers `2^63 - 1` and the form answers false
  (c03 B1). Under `N54` that box is admitted, so the answer is wrong for a
  value of the type.

### Shape B: the difference form
- **Form:** the same signature; per axis `x <= p`, then the offset `q = p - x`,
  then `0 <= q` and `q < w`. With `x <= p` the true offset lies in
  `[0, 2^64)`; below `2^63` it is `q` and the last compare decides, and at or
  above it `q` wraps negative, the box cannot hold the point since `w < 2^63`,
  and `0 <= q` refuses it. No sum is formed.
- **Costs:** three compares per axis, one more than A. The `0 <= q` compare is
  load-bearing: dropped, `x = -10, w = M` admits `p = M` (c03 B2).
- **Forbids:** a wrong answer for any box and point the checker admits, the raw
  constructor's included (c01, c02, c03 all thirteen rows). It reads `E418`'s
  fields and not `box-at`'s guarantee, so it stays exact when `N54` lands and
  needs nothing from it.
- **Prior art:** Java AWT's `Rectangle.inside` since 1.4 answers the same
  predicate through the sum: origin compared first, then `x + w` formed and a
  sum below `x` read as a far edge past the word (`FD-259` item 8), the wrap
  test `box-at` already uses (`docs/arcs/parts/geometry-GE1.md:208`, row 6).
  It is the same answer at the same cost, one add and three compares, written
  another way, so it counts as a spelling of B. The offset
  spelling is kept because `q` is the quantity `GE10` takes its index from
  (Shape E, §5 row 7). ⚑ *DESIGN audit 2026-11-23: added from `FD-259`.*

### Shape C: Shape B over a point record
- **Form:** `(data Point ((k Affine) (d R)) (point (x (Fix k d)) (y (Fix k d))))`,
  generic in the kind for `CK70`'s reason (`docs/arcs/parts/geometry-GE1.md:73-74`,
  g01, g02), and `box-contains : (0 d R) (Box fpos d) (Point fpos d) -> Bool`.
- **Costs:** loads (c06) and refuses a displacement record (c04e). A type no
  row before `GE5` consumes; a cell per point unless `E264` unboxes it.
- **Forbids:** swapping x and y at the predicate's call. The swap moves to the
  record's construction, `(point y x)`, which the type admits just the same.

### Shape D: Shape B generic in the kind
- **Form:** `(0 k Affine) (0 d R) (Box k d) (Fix k d) (Fix k d) -> Bool`.
- **Costs:** loads and runs on a relative box with displacement points (c05);
  a mixed call is refused (c04f).
- **Forbids:** less than wanted. It answers for a displacement against a
  relative box, both relative to an origin nothing records, so the answer
  holds only if the caller kept them to the same one. It also contradicts
  `E418`'s minted row, which types the floor at `(Box fpos d)`.

### Shape E: answer the offset
- **Form:** per axis `(Maybe (Fix fdisp d))`, the offset `q` when contained.
- **Costs:** a `Maybe` per call where the hit query wants a branch. The bound
  `q < w` is not carried by the type: a refinement's facts are one `I64`
  against a constant or a binder level (`lib/typing/refine.chiral:10-19`), and
  `w` is a field.
- **Forbids:** recomputing the offset after the test with another expression.
  That is the index seat, and `GE10` takes its index by `fix-psub` of the grid
  origin (`docs/arcs/geometry-arc.md:123`); its design can ask for this form
  over `axis-contains` if its sweep wants it.

## 5. The call

- **Chosen:** **Shape B**, the difference form, typed at the point set, two
  positions per call, answering `Bool`, as its own element. It is the one form
  that answers exactly for every box and point the checker admits (c01 to
  c03), which is what "total over every point and region" asks of a predicate
  whose type admits boxes `box-at` never saw; it costs one compare per axis
  over the row's form; and it depends on nothing open.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Its own element, or folded into `E418` | **RESOLVED: its own** | [[decisions/decision-primitive-with-consumer]] makes one element of parts "unbuildable apart" (`:89-92`). Under Shape B the predicate reads `E418`'s fields and needs none of its guarantees, so the dependence runs one way, as `E418`'s on `E409` does, and they build apart. `E418`'s design assigned containment here (`docs/arcs/parts/geometry-GE1.md:210`, row 8) and minted with `geometry/GE2` named as its consumer (`docs/elements/catalog.md:849`, rationale column), the consumer the same decision requires of a primitive (`:100-102`). A fold would amend a minted row and the SPEC being written against it, through a revisit, to save one pipeline lap on two definitions. Under Shape A the fold would have had a reason, since that form is exact only on `box-at`'s path |
| 2 | The half-open rule | **RESOLVED: `x <= p < x + w` per axis, both axes required** | Requirement 1 (`docs/arcs/geometry-arc.md:85-88`) and `E418`'s coverage clause (`docs/elements/catalog.md:849`). The origin edge closed and the far edge open make adjacent boxes disjoint with their union the joined box: c02's law rows, both axes, `d = 1` and `d = 64`. A zero extent holds no point, since no `q` is both `>= 0` and `< 0` (c01's `w = 0` rows; c03 B3 and B5), as `E418`'s design already states for this row (`docs/arcs/parts/geometry-GE1.md:205`, row 3). Every published rectangle type read in `FD-259` takes the same convention and the same empty rule, and mathlib proves the one-dimensional law (`Ico_union_Ico_eq_Ico`, `Ico_disjoint_Ico_same`, `FD-259` item 9). ⚑ *DESIGN audit 2026-11-23: prior art added* |
| 3 | The comparison's form near the word's ends | **RESOLVED: the difference form** | §4 Shape B and c03. The far-edge form depends on `box-at` having refused the box, which the raw constructor skips until `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`); `E418`'s design states that limit for `box-at` (`docs/arcs/parts/geometry-GE1.md:208`). The difference form reads the wrapped offset on purpose, and E409's header states that past a bound the result wraps (`lib/prelude/fixed.chiral:15-17`), so the definition works on numerators as `box-far-x` does and does not call `fix-psub` outside the bound `fix-psub` states (`:33`). `box.chiral`'s header states the argument in one line. No unsigned compare exists to do it in one (`lib/prelude/prelude.chiral:74`). Published edge-storing types settle the wrap at construction by saturating (Skia, Chromium) or refusing (pixman), which here is `box-at` and is bypassed until `N54`; the one published test that guards inside itself is Java AWT's, written after both forms this row rejects failed there (`FD-259` items 1 to 3, 8). ⚑ *DESIGN audit 2026-11-23: prior art added* |
| 4 | Which kinds a point and a box must have | **RESOLVED: a `(Box fpos d)` and two `(Fix fpos d)`** | `E418`'s minted row types the floor at the point set (`docs/elements/catalog.md:849`), and `:815` makes a point a position (`docs/arcs/geometry-arc.md:115`). A relative box `(Box fdisp d)` holds no point until it is placed, since its origin is not chosen: c04c and c04d refuse it, c04b refuses a displacement point. Placing it is one `fix-padd` per axis, `GE1`'s `box-place`, owed with `geometry/GE3` if that design keeps children parent-relative (`docs/arcs/parts/geometry-GE1.md:210`). Shape D answers for two relative values whose shared origin nothing records |
| 5 | One denominator | **RESOLVED: by the one `d` binder** | Both arguments carry the same `d`, and a mixed call is refused at check (c04a), the second half of requirement 1's observed clause |
| 6 | A point at a finer denominator than its box | **DEFERRED(`geometry/GE5`, `geometry/GE10`)**, the rule measured here | The caller rescales before the call. Floor the point down (`fix-rescale-floor`) or scale the box up exactly: c08 finds floor in agreement with the exact box on all 256 points and round wrong on 64, 32 at each edge, the box moved half a unit against what layout wrote. A hit query that rounds is a tolerance, which requirement 5 keeps off the floor (`docs/arcs/geometry-arc.md:102-105`). `GE5` takes "a tree and a point" (`:118`) and `GE10` puts a pointer on a `d = 1` grid (`:123`), so the rescale is theirs, and `GE6`'s rows owe a round mutant. ⚑ *DESIGN audit 2026-11-23:* and a truncate-toward-zero mutant, with rows at negative coordinates: Weston's hit test hands a `double` to pixman's `int` parameter, which C truncates toward zero, so a point in `(-1, 0)` tests as `0` (`FD-259` item 5). c08 swept `px` in [0, 255], where floor and truncation agree, so it cannot tell them apart. If `GE5`'s query takes points at a finer denominator, its design weighs an operation that floors inside over a caller convention, since the box's edges are whole numerators at its own denominator and flooring preserves `x <= t < x + w` for such edges, so the test stays exact at any pair of denominators within `fix-rescale-floor`'s bound (`lib/prelude/fixed.chiral:23`) |
| 7 | An index taken from a contained point | **DEFERRED(`geometry/GE10`, `geometry/GE5`)**, the rule measured here | With `0 <= q < w`, `fix-floor` of the offset lies in `[0, ceil(w/d))`; `fix-round` reaches `w/d` (c09: four cells, 32 points rounded to index 4). This is `R10`'s question 14 seat (`docs/arcs/parts/display-calculus-R10.md:326`), carried in the sweep below |
| 8 | How a point is carried | **RESOLVED: two positions per call; a point record DEFERRED(`geometry/GE5`)** | Shape C's record forbids no swap the scalar form admits, only moves it to construction, and no row before `GE5` takes a point value. `GE5`'s row takes "a point" (`docs/arcs/geometry-arc.md:118`); c06 measures that `(Point k d)` loads, and a predicate over it is one destructuring call of `box-contains`, so the record replaces nothing here. The scalar order is x then y, as `E418`'s fields are (`docs/elements/catalog.md:849`) |
| 9 | What it answers | **RESOLVED: `Bool`** | The hit query branches on it, and Shape E's offset carries no bound the type keeps (`lib/typing/refine.chiral:10-19`). `GE10`'s design may ask for the offset form when it takes its index |
| 10 | The operations | **RESOLVED** | `axis-contains : (0 d R) (Fix fpos d) (Extent d) (Fix fpos d) -> Bool`, origin, extent, point; and `box-contains : (0 d R) (Box fpos d) (Fix fpos d) (Fix fpos d) -> Bool`, the two axes, y read only when x holds. The axis form is what `box-contains` is made of, and the one-axis consumers are `GE4`'s splits along one axis (`docs/arcs/geometry-arc.md:117`) and their cover check in `GE6` (`:119`), as `E418` ships `box-far-x` beside `box-far-y` |
| 11 | Module | **RESOLVED: `lib/prelude/box.chiral`, `E418`'s** | It reads `Box` and `Extent` and needs no import `E418` lacks. Its build lands after `E418`'s, one lib-touching build at a time |
| 12 | The gate, and `GE6` | **RESOLVED** | The phase judges the predicate against a reference that enumerates a box's points (c01, c02), so its expected values are counted and never computed by a comparison. `GE6`'s exact cover may then use `box-contains` as its oracle. Rows: c01's and c02's sweeps at `d = 1` and `d = 64`; requirement 1's law along each axis at both; c03's thirteen rows; c04a to c04d as refusals. Mutants, each with its red set pinned: the far edge closed (m01: 54 mismatches), the origin open (m01: 45), `0 <= q` dropped (c03 B2), the far-edge form (c03 B1), x tested against the y extent and one axis dropped (both reach c02's sweep). The `0 <= q`-dropped and far-edge mutants are the two forms Java AWT shipped and refused in JDK-4394562 (`FD-259` item 8). ⚑ *DESIGN audit 2026-11-23: prior art added* |
| 13 | The roster cell names `fix-lt` against the far edge | **RESOLVED** | The cell was written from `:815`'s operation list (`docs/arcs/geometry-arc.md:115`) before `E418` minted. Row 3 replaces the far-edge compare with the offset compare; the cell's rewrite with a ⚑ citing this design is the session's edit after the mint, as for `GE1` (`docs/arcs/parts/geometry-GE1.md:213`, row 11) |
| 14 | What a call costs | **RESOLVED by rule, measured by the SPEC** | Three compares and a subtract per axis on numerators, `Fix` and `Extent` each their numerator's word by `E265` (`docs/definitions/status-ledger.md:215`); one cell read per field. Not measured here |

No NEEDS-AUTHOR.

## The position sweep

The predicate is the comparison a consumer runs before an index: the grid's
cell, the hit query's child. It builds, parses, frees and crosses nothing, and
indexes nothing itself; it takes Shard 6's position as the check that guards
one. The bank reads Shard 6 as swept by `E267`'s SPEC audit and `text-tools/P6`'s
design (`docs/banks/attack-position.md:131`) and lists its classes at `:133-134`.

### Shard 6, the index into a table

| class | CWE (`CVCWECSV`) | today | held by, in this element |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | `put-cell` indexes `(cr * cols + cc) * 16` from a cursor nothing bounds (`lib/protocol/grid.chiral:176-177`) | construction: `box-contains` over the grid's box at `d = 1` is the validation, and true means `0 <= cc - x < cols` and the same for rows. Taking the index after it is `geometry/GE10`'s, whose design owes this shard's sweep (question 7) |
| a range compared with no minimum | 839 (`:675`) | the same | construction: the origin is compared first (`x <= p`), then the offset's sign (`0 <= q`). Gate: the open-origin mutant (m01, 45) and the sign-dropped mutant (c03 B2) each red |
| an offset plus a length that wraps before the comparison | 190 (`:165`), 680 (`:578`) | the row's far-edge form sums `x + w` before comparing; a raw box at `x = 2^63 - 5, w = 10` loses `2^63 - 1` (c03 B1) | construction: no sum is formed, the offset is read after `x <= p` and a wrapped offset is refused by its sign (question 3; c03's thirteen rows). Gate: the far-edge mutant reds c03 B1. The rounded index of `R10`'s question 14 (c09) and the rounded point (c08) are handed to `GE10` and `GE5` with the floor rule (questions 6, 7) |
| an index read under speculation past its check | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled, as Shard 6's other holders state it |
| a secret index used as an address | 208 (`:182`) | coordinates carry no label | limit: `box-contains` branches on its inputs and is variable-time in them. A secret coordinate is labelled by `crypto-primitives/K68` and refused where a label reaches this routine |

One class this sweep finds that [[bug-classes]] holds by no name: a coordinate
rounded to the nearest unit carried past the region that contained it, so the
hit test and the layout disagree by half a unit (c08, c09). No CWE is pinned
for it.

## 6. The mint packet

- **Elements: one, its own.** `axis-contains` and `box-contains` constrain
  each other, the second made of the first, so one element covers both. It
  does not fold into `E418` (§5 row 1): the dependence runs one way, and
  `E418` minted naming this row as its consumer. Its consumers are rows of this
  arc: `geometry/GE5` (the hit query), `GE4` and `GE6` (one-axis splits and the
  cover check), `GE10` (the grid) (`docs/arcs/geometry-arc.md:117-123`).
- **Band:** `UNASSIGNED`. The arc holds no block (`docs/arcs/geometry-arc.md:13`);
  the mint takes the next number free tree-wide
  (`docs/decisions/decision-lane-split.md`, bands advisory since 2026-09-06).
- **Catalog row**, seven columns, appended at the file's end:

```
| E<NN> | **Containment in a region: half-open on the far edges, exact for every box and point the checker admits.** `axis-contains : (0 d R) (Fix fpos d) (Extent d) (Fix fpos d) -> Bool` and `box-contains : (0 d R) (Box fpos d) (Fix fpos d) (Fix fpos d) -> Bool` over E418's region and E409's coordinate, `R` the refined denominator. Per axis `x <= p`, then the offset `q = p - x` on the numerators, then `0 <= q < w`: no sum is formed, and an offset that wraps is refused by its sign, so the answer is exact for a box the raw constructor built past `box-at`'s wrap check. A zero extent holds no point. Two adjacent boxes share no point and their union is the joined box, gated at two denominators. A point at another denominator, a displacement point and a relative box are each refused at check. The caller brings a finer point down by `fix-rescale-floor`; rounding moves the box half a unit against layout, and truncating toward zero moves it below the origin (`GE5`, `GE10`) | law | half-open with the origin closed in every published rectangle type read (Skia, Chromium, pixman, euclid, Go, Java AWT); Java AWT's `Rectangle.inside`, the one published test that guards the far-edge sum inside itself, after its unguarded difference form and the far-edge form each failed (AWTRECT:757, JDK4394562:109); Flutter's hit test reading layout's size through one containment call (FLUTBOX:2957); FD-259, FD-44 | published-pattern | requirement 1 of the geometry arc, two adjacent regions sharing no point; the author's terms of 2026-11-22 for the arc (`docs/arcs/geometry-arc.md:19-27`); consumed by `geometry/GE4`, `GE5`, `GE6` and `GE10`; designed by geometry/GE2 | SH |
```

- **Ledger row**, six columns, appended at the file's end:

```
| E<NN> | contain | design | containment in a region: axis-contains and box-contains in lib/prelude/box.chiral, category A, beside E418's operations; the difference form x <= p, 0 <= p - x < w on numerators, exact over every Box value; typed at (Box fpos d) and (Fix fpos d) | ←E418 | SH |
```

- **Roster:** the mint sets the row `minted` with its `E#`; the `what` cell's
  rewrite, the offset compare in place of `fix-lt` against the far edge, with a
  ⚑ citing this design, is the session's edit after it (§5 row 13).
- **Handed on, no edit here:** §5 rows 6 and 7, the floor rule for a point
  brought to a coarser denominator and for an index from a contained offset,
  go to `GE5`'s and `GE10`'s designs and to `GE6`'s mutant set (round and
  truncate-toward-zero, rows at negative coordinates). ⚑ *DESIGN audit
  2026-11-23: it rode on a later designer reading this file. The catalog row
  and `box.chiral`'s header carry the rule; the session's edit after the mint
  adds a ⚑ citing §5 rows 6 and 7 to the `GE5`, `GE6` and `GE10` roster cells,
  beside row 13's rewrite, so each design opens on it.*
- **Size:** three files and a fixture directory, about 330 lines added, about
  15 in `E418`'s module. Basis: `E409`'s build at the same altitude, measured
  by `GE1`'s design (`docs/arcs/parts/geometry-GE1.md:249-259`), and probe
  GE2's sources.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/prelude/box.chiral` | two definitions, a header paragraph stating the difference form's argument and the floor rule | ~15 | c01's `span-has-n` is one line; `box-contains` one more |
  | a native judge under `prog/` | about twenty rows (§5 row 12) and six mutants | ~200 | `E409`'s judge, 536 lines for 58 rows; c02 is 42 lines for 6 sweeps |
  | `tools/test/<name>.sh` and a phase in `tools/test/run-tests.sh` | the front end; the phase number taken at build time (`records/author-calls.md:73`) | ~90 | `fixed-point.sh` 137 |
  | `tools/test/samples/<name>/` | c04a to c04d's refusal shapes | ~25 | probe GE2's sources |

- **Related:** [[arcs/geometry-arc]], [[arcs/parts/geometry-GE1]],
  [[arcs/display-calculus-arc]], [[arcs/enforcement-arc]] (`N54`),
  [[banks/attack-position]] (Shard 6), [[banks/render]],
  `records/probes/session-74287982-ge2.tar.xz`.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. DESIGN audit, 2026-11-23

Bundle: `python3 tools/pack/pack.py geometry/GE2 --audit design`. Verdict
**PASS**, eight fixes, no FLAG; `status: audited`, and the flip runs
`pack.py geometry/GE2 --mint`.

**The charter.** (1) Citation truth: every `file:line` in §2 and §5 was opened
and says what the design says, including the roster lines `:115` to `:123`,
`GE1`'s rows 3, 6, 8 and 11 at `:205`, `:208`, `:210`, `:213`, `E418`'s rows at
`catalog.md:849` and `ledger.md:671`, `fixed.chiral:15-17`, `:33`, `:58-63`,
`:73`, the six `CVCWECSV` lines, and `R10`'s question 14 at `:326`. (2)
Phantom feature: the §2 grep, widened to `axis-contains` and `span-has`,
returns nothing under `lib/` or `prog/`; `E418`'s SPEC names containment a
non-goal (its `:56`). (3) Shape honesty: five forms, each distinct on the
comparison, the kind, the carrier or the answer, each probed. Java AWT's
guarded sum is a spelling of B, now noted under B. (4) Decision discipline:
rows 6, 7 and 8 defer to open roster rows, as `GE1`'s row 4 did; the
RESOLVED rows cite the arc, `E418`'s minted row, the decision and the probes.
(5) Mint packet: band `UNASSIGNED`, seven and six columns, only minted `E#`s
named (`E409`, `E418`, `E264`, `E265`). (6) Position sweep: Shard 6's five
classes each carry an answer.

**Fixes.** §2's prior art, which read "owed as research", now cites `FD-259`;
Shape B notes Java's spelling; rows 2, 3 and 12 cite the published convention
and the JDK-4394562 history; row 6 adds the truncation mutant and the
negative-coordinate rows c08 could not reach, and the floor-inside option for
`GE5`; the catalog row's prior-art cell cites `FD-259`; §6's hand-on names the
roster ⚑s the session writes after the mint.

**The three questions the dispatch weighed.**

- *The per-axis form against the prior art.* `FD-259` finds no published
  test that is exact over every value of a word-sized rectangle without
  either an invariant set at construction or Java's in-test wrap check.
  `E418` has the invariant on `box-at`'s path only, until `N54`, so the
  in-test check is required here, and Shape B is it with the offset kept. Both
  of its mutants are forms that failed in the field.
- *Floor, never round, and its hand-on.* c08 and c09 hold for non-negative
  coordinates; the truncation case needs negative ones, so `GE6` gets both
  mutants. The rule rides on the catalog row, `box.chiral`'s header and, after
  the mint, a ⚑ on each consumer's roster cell.
- *Own element or a fold into `E418`.* Holds as its own. Every published
  library ships `contains` on the rectangle type, and so does this design:
  same module, one build after `E418`'s. The element boundary is a pipeline
  matter, and row 1's argument holds: the parts build apart, `E418` minted
  naming this row, and its SPEC lists containment as a non-goal.

**Probe GE2 re-checked.** `records/probes/session-74287982-ge2.tar.xz`
(`ge2/results.txt`) matches §2's table line for line: c01 to c03, c05 to c07
exit 42, c04a to c04f `load: type mismatch`, m01 exits 54 and 45, c08 exit 64
and c09 exit 9 at `cd236627`. c03's source annotates its thirteen rows as §2
states them. Nothing was compiled or run for this audit.
