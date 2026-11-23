---
row: geometry/GE1
arc: geometry
title: the region value `(Box d)` (the condition's own word: `Region` is the kernel's memory-region kind, `lib/typing/kernel.chiral:1084`, and a data of that name fails to load) over `display-calculus/R10`'s coordinate (`E409`): a position origin `(Fix fpos d)` and a displacement extent `(Fix fdisp d)` per axis, the extent non-negative by construction, covering `[x, x+w)` by `[y, y+h)`, the far edge `fix-padd` of origin and extent. ⚑ It read *"over `(Fix d)`: an origin and an extent"*; the kinds since `records/author-calls.md:815` (2026-11-22)
kind: primitive
origin: new
req: 1
status: audited
updated: 2026-11-23
---

# geometry/GE1: the region value `(Box d)` (the condition's own word: `Region` is the kernel's memory-region kind, `lib/typing/kernel.chiral:1084`, and a data of that name fails to load) over `display-calculus/R10`'s coordinate (`E409`): a position origin `(Fix fpos d)` and a displacement extent `(Fix fdisp d)` per axis, the extent non-negative by construction, covering `[x, x+w)` by `[y, y+h)`, the far edge `fix-padd` of origin and extent. ⚑ It read *"over `(Fix d)`: an origin and an extent"*; the kinds since `records/author-calls.md:815` (2026-11-22)

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a region is a value whose type carries its denominator and the
  kind of its origin, holding an origin and an extent per axis, with each extent
  non-negative in every value the checker admits, so that it covers
  `[x, x+w)` by `[y, y+h)` and its far edge is a representable coordinate.
- **Serves:** requirement 1 of [[arcs/geometry-arc]] (`docs/arcs/geometry-arc.md:85-88`),
  "**A region is a value over `Fix d`, half-open on two edges.** Observed: a
  gate phase shows two adjacent regions share no point and their union is the
  region they split, at two denominators; a program adding regions at two
  denominators is refused at check." `GE1` owns the value and its far edges;
  the half-open predicate is `geometry/GE2`'s.
- **Goal:** [[goals/display]], condition 3, under the author's terms of
  2026-11-22: "a region type and a half-open containment predicate over `Fix`,
  gaps as children" (`docs/arcs/geometry-arc.md:18-27`; the partition ruled (a)
  at `records/author-calls.md:518`).

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/render]] holds the layout shards and none is
  two-dimensional geometry (the arc's measurement, `docs/arcs/geometry-arc.md:51-52`;
  `grep -n -i 'rect\|two-dimensional\|geometry' docs/banks/render.md`, 2026-11-23,
  returns no region, rectangle or box shard). No bank names a region. The
  region is one value over one built coordinate, so the shards are the
  coordinate's (below) and the bank is owed by the arc's later rows, where the
  floor becomes a sum of homes (partition, query, profiles); building one for a
  single type would hold one shard.
- **Position sweep:** none owed. A `Box` is a pure value: it builds no bytes,
  formats, parses, frees, indexes no table and crosses nothing, which are the
  positions [[banks/attack-position]] lists (`docs/banks/attack-position.md:58-142`).
  Its one arithmetic hazard, a far edge past `2^63`, is answered in §5 row 6.

| what exists | where | rung | reached by |
|---|---|---|---|
| the coordinate: `(data Affine () (fpos) (fdisp))` and `(data Fix ((k Affine) (d (refine I64 (> 0)))) (fix (v I64)))`, seventeen operations, among them `fix-le` (`:63`), `fix-min` (`:65`), `fix-padd` (`:72`) and `fix-psub` (`:73`) | `lib/prelude/fixed.chiral:54-55`; E409 (`docs/elements/ledger.md:662`) | IMPLEMENTED, gated by Phase 197 per its ledger row | `prog/samples/e409-fixed-sprite.prog`, its gate |
| the obstacle: a data field naming another data's constructor as an index is refused `load: data-group: unknown name fdisp` (probe 10, t0) | `docs/arcs/parts/display-calculus-R10.md:487`; homed `checker-core/CK70`, open, `unminted` (`docs/arcs/checker-core-arc.md:688`); E409 SPEC residue (`docs/elements/specs/E409-fixed-point-coordinate-denominator-affine-SPEC.md:421`) | none | |
| the escape measured there: the same record generic in `k` loads and runs (probe 10, t4, exit 217) | `docs/arcs/parts/display-calculus-R10.md:488` | none | |
| a data field refined over `I64`: `(f (refine I64 …))` is admitted, and an empty one refused (E271) | `prog/gate-refine-empty.chiral:148` (row R3) | ENFORCED for the empty case | the refinement gate |
| the refinement vocabulary: five operators `>= > <= < <>` against constants and symbolic `(op, level)` facts over binders; no inter-variable arithmetic (E41) | `lib/typing/refine.chiral:1-19` | IMPLEMENTED | the kernel |
| a refinement's base is `I64` alone: `check-refine` answers `jg-refine-i64`, printed "scaffold refinements are over I64 only" | `lib/typing/kernel.chiral:1857-1858`, `lib/typing/diag.chiral:489` | IMPLEMENTED | every `refine` written |
| occurrence typing: a `(<i 0 k)` guard proves a `(> 0)` seat (probe 10, t2) | `lib/typing/refine.chiral:134`; `docs/arcs/parts/display-calculus-R10.md:486` | IMPLEMENTED | E409's `fix-divmod` callers |
| constructor visibility: every constructor leaves its module, so an importer can build any value of an exported type by its raw constructor | `enforcement/N54`, open, `unminted` (`docs/arcs/enforcement-arc.md:608`); `lib/prelude/fixed.chiral:42-43` names it for `fix` | none | |
| local types named `Box` in three fixtures, none importing a prelude module that would collide | `prog/samples/boxed-a.chiral:1`, `prog/samples/boxed-b.chiral:1`, `prog/scriba/samples/render-fixture.chiral:4` | n/a | their own roots |

**Probe GE1, 2026-11-23**, on shredtower through `tools/contain/remote.sh` at
HEAD `3372137f`, nothing compiled on the VM. Each program imports
`prelude/fixed` across the module boundary unless marked, resolved under
`lib:prog`, compiled with `bin/chirality-bin` and run; probe 10's runner.
Sources, runner and results at `records/probes/session-74287982-ge1.tar.xz`
(`ge1/`). The probes spell the extent type `Ext`; §6 names it `Extent`.

| program | result |
|---|---|
| g01: the row as written, `(data Box ((d R)) (box (x (Fix fpos d)) (y (Fix fpos d)) (w (Fix fdisp d)) (h (Fix fdisp d))))` | **`load: data-group: unknown name fpos`** |
| g02: the same with `Affine` and `Fix` declared in the file, no module boundary | **`load: data-group: unknown name fpos`**: the refusal is the field elaborator's, and the boundary plays no part |
| g09: a refinement whose base is a `Fix`, `(refine (Fix fdisp d) (>= 0))` | **`load: scaffold refinements are over I64 only`** |
| g03: `(data Ext ((d R)) (ext (v (refine I64 (>= 0)))))`, built from the literal 42 | **exit 42** |
| g04: `(ext -1)` | **`load: cannot prove refinement`** |
| g05: `(ext m)` from a runtime `m`, no guard | **`load: cannot prove refinement`** |
| g06: the same under `(case (<=i 0 m) …)`, answering `(Maybe (Ext d))`; 40 builds, -5 answers `none` | **exit 42** |
| g07: two extents summed on a `let` binder under `(<=i 0 s)`; 20 + 15 builds, `2^63 - 1` + 1 wraps negative and answers `none` | **exit 42** |
| g08: an extent destructured and rebuilt with no guard, `(case e ((ext v) (ext v)))` | **exit 42**: the field binder keeps its refinement |
| g10: `(data Box ((k Affine) (d R)) (box (x (Fix k d)) (y (Fix k d)) (w (Ext d)) (h (Ext d))))`; far edges at `d = 64` (96, 224) and `d = 1` (7, 5), a box at `(Box fdisp 1)` placed by `fix-padd` at (10, 20) giving far edge 13, `fix-le` of origin against far edge | **exit 42**, six checks hold |
| g11: a `(Box fpos 64)` at a `(Box fpos 1)` seat | **`load: type mismatch`** |
| g12: a `(Box fdisp 1)` at a `(Box fpos 1)` seat | **`load: type mismatch`** |
| g13: a box declared `(Box fpos 1)` given a displacement origin | **`load: type mismatch`** |
| g14: two kind parameters, `(Box2 ko ke d)` with origin `(Fix ko d)` and extent `(Fix ke d)`, built at `(Box2 fdisp fpos 1)` | **exit 42**: an extent at the position kind is admitted |
| g15: `(size (ext 40) (ext 2))` with no stated type | **`load: cannot infer type parameters of size`**: a probe defect, the denominator named nowhere |
| g16: the same under a stated result type `(Size 64)` | **exit 42** |

- **Prior art.** `FD-252` (`records/findings.md:6996`, item 7) reads what
  `GE1` needs as euclid's `Point2D` plus `Size2D`, an extent its own third kind
  beside point and vector (EUCLIDPT:592 "impl<T: Add, U> Add<Size2D<T, U>> for
  Point2D<T, U> {"). `FD-45` item 9 (`records/findings.md:827`) pins Taffy
  keeping child locations parent-relative and rounding over absolute
  coordinates (TAFFYCOMPUTE:264-267), so a published engine holds both a
  relative and an absolute box. **Unpinned, owed as research:** how published
  rectangle types carry a non-negative extent (an unsigned width, a signed one
  with an emptiness rule, or two sorted corners). Queried 2026-11-23:
  `grep -n -i 'xrectangle\|pixman\|SkRect\|SkIRect\|DOMRect\|cairo_rectangle\|unsigned width\|negative width' records/findings.md`
  returns no row on rectangle representation. The call below rests on the
  tree's own vocabulary and does not lean on that answer.

## 3. The delta

The coordinate, its kinds, the denominator refinement, the far-edge sum
(`fix-padd`) and the comparisons are built. Missing:

1. **No region type exists.** No `data` in `lib/` or `prog/` outside three
   fixtures' local `Box` holds an origin and an extent over `Fix` (§2 last row).
2. **The row's two clauses cannot both hold as written.** It asks for an
   extent typed `(Fix fdisp d)` and non-negative by construction. A refinement
   over a `Fix` is refused (g09), and the refinement vocabulary states facts
   about an `I64` alone (`lib/typing/kernel.chiral:1857-1858`). So a
   `(Fix fdisp d)` extent is non-negative only through a checked constructor,
   and the raw `box` constructor bypasses it while `enforcement/N54` is open.
   A non-negative extent the kernel enforces needs its own type whose field is
   a refined numerator, which loads and holds today (g03 to g08).
3. **The row's fields cannot be written as named.** A field naming `fpos` or
   `fdisp` is refused in the field elaborator itself, with or without a module
   boundary (g01, g02). A form generic in the origin's kind loads (g10) and
   keeps every refusal requirement 1 asks for (g11, g12, g13).
4. **A far edge can wrap.** `x + w` past `2^63` wraps (E409's per-operation
   bound, `lib/prelude/fixed.chiral:15-17`), and a wrapped far edge lies below
   its origin, so the box would cover nothing it claims.

**Verdict:** a real delta: two types and about ten pure operations in one new
module, no compiler change.

## 4. The shapes

`R` abbreviates `(refine I64 (> 0))`. The tree settles neither axis: the
origin's kind (named, or a parameter) and the extent's carrier (a `Fix`, or a
refined numerator) are open, and five forms differ on them.

### Shape A: the row as written, waiting on `checker-core/CK70`
- **Form:** `(data Box ((d R)) (box (x (Fix fpos d)) (y (Fix fpos d)) (w (Fix fdisp d)) (h (Fix fdisp d))))`,
  non-negativity by a constructor answering `(Maybe (Box d))`.
- **Costs:** refused today (g01, g02). It waits on `CK70`, open with no design
  (`docs/arcs/checker-core-arc.md:688`), and every later `GE` row takes a `Box`,
  so the arc's whole floor waits with it.
- **Forbids:** a box at a displacement origin. It does **not** forbid a negative
  extent: g09 rules out a refined `Fix`, so the raw `box` constructor builds one
  until `enforcement/N54` keeps constructors. The row's "non-negative by
  construction" fails even after `CK70`.

### Shape A′: Shape A with a refined extent, still waiting on `CK70`
- **Form:** `(data Extent ((d R)) (extent (v (refine I64 (>= 0)))))` and
  `(data Box ((d R)) (box (x (Fix fpos d)) (y (Fix fpos d)) (w (Extent d)) (h (Extent d))))`.
- **Costs:** the origin fields are refused today (g01); the extent half loads
  (g16). The same wait as A.
- **Forbids:** a negative extent through every constructor path (g04, g05), and a
  displacement origin.

### Shape B: two kind parameters, probe 10's `t4` read literally
- **Form:** `(data Box ((ko Affine) (ke Affine) (d R)) (box (x (Fix ko d)) (y (Fix ko d)) (w (Fix ke d)) (h (Fix ke d))))`.
- **Costs:** loads (g14). Every signature writes three indices.
- **Forbids:** less than it should. `(Box fdisp fpos 1)`, an extent at the
  position kind, is admitted (g14), which is the position-plus-position E409
  exists to refuse, moved into a record. No non-negativity.

### Shape C: generic in the origin's kind, a refined extent
- **Form:** `Extent` as in A′, and
  `(data Box ((k Affine) (d R)) (box (x (Fix k d)) (y (Fix k d)) (w (Extent d)) (h (Extent d))))`.
  The floor's signatures write `(Box fpos d)`.
- **Costs:** one index more at each signature than A′. A box literal states its
  type, since nothing else names `d` (g15, g16), as `fix-of-int` already names
  it. One inhabitant the arc's rows do not ask for: `(Box fdisp d)`, a region
  located by a displacement, that is relative to an origin not yet chosen.
- **Forbids:** a negative extent through every constructor path (g04, g05,
  g08); a box at one denominator where another is wanted (g11); a relative box
  where a point-set box is wanted (g12); a displacement origin in a position
  box (g13). Loads today (g10).

### Shape D: raw numerators, kinds at the accessors
- **Form:** `(data Box ((d R)) (box (x I64) (y I64) (w (refine I64 (>= 0))) (h (refine I64 (>= 0)))))`,
  accessors wrapping each field in `fix` at its kind.
- **Costs:** loads by the same evidence as g03 and g16.
- **Forbids:** nothing at construction about the origin: `box` takes bare
  integers, so a caller unwraps a displacement and passes it as an origin with
  no refusal. The kind lives in the accessors and not in the value.

### Shape E: two corners
- **Form:** origin and far corner, four `(Fix k d)` fields.
- **Costs:** loads by the same evidence as g10.
- **Forbids:** nothing about order. `x0 <= x1` relates two fields, and the
  vocabulary's facts are about one `I64` against a constant or a binder level
  (`lib/typing/refine.chiral:10-19`), so an inverted box is admitted by the raw
  constructor. The row also fixes origin and extent.

## 5. The call

- **Chosen:** **Shape C**, the box generic in its origin's kind with a refined
  extent type, built now and not waiting on `CK70`. It is the one form that
  loads today and holds every invariant the row and requirement 1 name (g10 to
  g13, g04 to g08), and it is the form the coordinate already has: `Fix` is
  generic in `k` with each operation typed at the kinds it is valid for
  (`lib/prelude/fixed.chiral:55`, `:57-73`), and `Box` is generic in `k` with
  its floor typed at `(Box fpos d)`. When `CK70` lands nothing in C is
  replaced, so `GE1` does not depend on it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Wait for `CK70` (A′) or build the record generic in `k` (C) | **RESOLVED: C** | Three tests. (i) The author's proper-or-not-at-all ruling of 2026-09-29, as settled decisions apply it (`docs/decisions/decision-bounds-trap-form.md:146-148`, `docs/decisions/decision-child-run-deadline.md:77-79`). ⚑ *DESIGN audit 2026-11-23: this cited the agent tier's `.planning/protocol/reconcile.md:102-127`, a tier violation; the ruling's text has no human-tier home, so the citation is its settled applications* An option that ships a stand-in and schedules the proper thing is refused, and an open precondition of the proper answer is queued work. C is no stand-in: it carries the denominator, the origin's kind and a non-negative extent in the type, and nothing in it is replaced when `CK70` lands. A′ is C with `k` fixed at `fpos`, which drops one index and one inhabitant and buys no invariant C lacks. `CK70` is therefore no precondition of the proper answer, and waiting would hold eleven rows behind an undesigned checker change for a narrowing. (ii) Regularity, `docs/definitions/design-principles.md:19-27`: things that look the same behave the same. The coordinate carries its kind as an index, settled at `records/author-calls.md:815` and recorded as `R10`'s question 15, "an index" (`docs/arcs/parts/display-calculus-R10.md:539`); a region over it carrying the same index, its kind-generic operations written once, is the same shape again. (iii) The extra inhabitant, `(Box fdisp d)`, is a region relative to an origin not yet chosen. That reading is affine (a position plus a displacement is a position, `fix-padd`), Taffy holds such boxes (`FD-45` item 9, `records/findings.md:827`), and no floor operation accepts one where a point set is wanted (g12) |
| 2 | How "extent non-negative by construction" is carried | **RESOLVED: a refined numerator in its own type**, `(data Extent ((d R)) (extent (v (refine I64 (>= 0)))))` | The refinement vocabulary can say `(>= 0)` of an `I64` and of nothing else: five operators against constants and binder levels (`lib/typing/refine.chiral:10-19`), and a base other than `I64` is refused (`lib/typing/kernel.chiral:1857-1858`; g09). A data field takes a refined `I64` (`prog/gate-refine-empty.chiral:148`; g03). The kernel then proves the bound at every construction: a negative literal and an unguarded runtime value are refused (g04, g05), a guarded one is admitted (g06, g07), and a destructured field rebuilds with no guard (g08). ⚑ *DESIGN audit 2026-11-23: g03 to g13 declare `Ext` and `Box` in the probe file itself. Re-measured with both in an imported module `gbox/box` carrying a `(module … (cat A) (alt upper))` line, as `prelude/box` will (§7, x1 to x7): an importer's negative literal and unguarded runtime value are refused, its literal and destructured rebuild admitted, so the bound holds across the boundary.* `Extent` is not a second displacement kind. It carries no arithmetic of its own: every sum, scale and split runs on the `extent-disp` view through E409's operations and re-enters by `extent-of` (row 5), so the cost `R10`'s question 15 refused for two nominal kinds, each generic operation written twice (`docs/arcs/parts/display-calculus-R10.md:539`), does not recur. It is the displacement with its proof carried, and the refined numerator is the only carrier a proof has here: a proof beside a `(Fix fdisp d)` field has nothing to be written in, since a refinement's base is `I64` alone (g09). A checked constructor over a `(Fix fdisp d)` field was the other carrier, and the raw constructor bypasses it while `enforcement/N54` is open (`docs/arcs/enforcement-arc.md:608`), so it is a gate where a check is available. An extent as its own type beside point and displacement is euclid's `Size2D` (`FD-252`, `records/findings.md:6996`, EUCLIDPT:592) |
| 3 | Does an extent admit zero | **RESOLVED: yes** | The row says non-negative. A zero extent is the empty box, which `GE2`'s half-open predicate answers false at every point |
| 4 | Whether a partition admits an empty member | **DEFERRED(`geometry/GE3`, `geometry/GE4`)** | The child list and the splits decide what a leaf may be; `GE1` only makes the empty box expressible |
| 5 | How an extent meets the coordinate's arithmetic | **RESOLVED** | `extent-disp : (0 d R) (Extent d) -> (Fix fdisp d)`, total, the numerator rewrapped (g10's `ext-disp`); `extent-of : (0 d R) (Fix fdisp d) -> (Maybe (Extent d))`, `none` below zero (g06's guard). `GE4`'s row sums extents as displacements with `fix-add` (`docs/arcs/geometry-arc.md:117`); it does so on `extent-disp` views and re-enters through `extent-of`, so a sum that wraps negative answers `none` (g07) |
| 6 | A far edge past `2^63` | **RESOLVED: stated per operation, refused on the checked path** | `box-far-x`, `box-far-y : (0 k Affine) (0 d R) (Box k d) -> (Fix k d)` add numerators, exact when `\|x + w\| < 2^63`, stated in the header as E409 states each bound (`lib/prelude/fixed.chiral:15-17`; FD-252's per-operation overflow, ruled into `:815`). `box-at : (0 k Affine) (0 d R) (Fix k d) (Fix k d) (Extent d) (Extent d) -> (Maybe (Box k d))` answers `none` where a far edge wraps; with `w >= 0` that is exactly `x + w < x`, one compare per axis. ⚑ *DESIGN audit 2026-11-23: it read "unprobed". Measured across the module boundary (§7, x5): `x = 5, w = 3` and `x = -5, w = 3` answer a box, `x = 2^63 - 1, w = 1` answers `none`, `x = 2^63 - 1, w = 0` answers a box. The SPEC's gate still carries it as a row and a mutant* The raw `box` constructor bypasses `box-at`, the limit E409 states for `fix` (`lib/prelude/fixed.chiral:42-43`), closed by `enforcement/N54` |
| 7 | The far edge's kind | **RESOLVED: the origin's** | A position plus a displacement is a position, a displacement plus a displacement a displacement, so one numerator sum serves both kinds and the far edge is generic in `k`, as `fix-min` and `fix-max` are (`lib/prelude/fixed.chiral:65-66`). At `(Box fpos d)` it equals `fix-padd` of origin and `extent-disp`, the row's wording |
| 8 | The operations `GE1` ships | **RESOLVED** | The two types; `extent-of`, `extent-disp`; `box-at`; the accessors `box-x`, `box-y : (Box k d) -> (Fix k d)` and `box-w`, `box-h : (Box k d) -> (Extent d)`; `box-far-x`, `box-far-y`. Containment is `GE2`'s, splits `GE4`'s. Placing a relative box at a position (g10's `box-place`) is one `fix-padd` per axis and no row as written names a relative box (`docs/arcs/geometry-arc.md:115-125`), so it is not shipped. ⚑ *DESIGN audit 2026-11-23: it read "no row consumes a relative box". `GE3` is undesigned; if its design keeps children parent-relative, as Taffy does (`FD-45` item 9), it ships the placement beside that consumer* |
| 9 | Module and names | **RESOLVED** | `lib/prelude/box.chiral`, `(module prelude/box (cat A) (alt upper))`, importing `prelude/prelude` and `prelude/fixed`: the base shelf (`MAP.md:113`) beside the coordinate it is generic over, E409's own placement. `Box` is the row's word, chosen because `Region` is the kernel's (`docs/arcs/geometry-arc.md:114`; the kind itself at `lib/typing/kernel.chiral:381-385`, ⚑ *DESIGN audit 2026-11-23: the roster cell's `:1084` is E39's row comment*). `Extent` over the probes' `Ext`, a bare short word, and the row's own noun. The three fixture-local `Box` types import no `prelude/box` and do not collide (§2) |
| 10 | What a `Box` costs | **RESOLVED by rule, measured by the SPEC** | `Extent`, like `Fix`, is one constructor of one field, so `E265` makes it its numerator's word (`docs/definitions/status-ledger.md:215`); `R10` measured that for `Fix` (`docs/arcs/parts/display-calculus-R10.md:325`). A `Box` is one cell of four words. Not measured here |
| 11 | The roster's `what` cell names `(Box d)` and a `(Fix fdisp d)` extent | **RESOLVED** | The cell was written by the arc's opening session from the author's terms "a region type … over `Fix`" (`docs/arcs/geometry-arc.md:21-24`), which C meets. g09 shows its two extent clauses cannot both hold; the cell is rewritten to `(Box k d)` and `(Extent d)` with a ⚑ citing this design, its kernel citation repointed to `lib/typing/kernel.chiral:381-385`. ⚑ *DESIGN audit 2026-11-23: it read "the mint rewrites the cell". `pack.py --mint` appends the two rows and sets the row's state and element only (`tools/pack/pack.py:1395-1399`); the rewrite is an edit to the arc's roster, owed by the session after the mint* |

No NEEDS-AUTHOR. `CK70` stays owed for its own consumer, `E409`'s `fix-divmod`
returning a `Pair` (`docs/arcs/parts/display-calculus-R10.md:540`); this design
adds nothing to it and takes nothing from it.

## 6. The mint packet

- **Elements: one.** `Extent` and `Box` constrain each other: the box's extent
  fields are `Extent`, and `Extent` has no other consumer in the arc's rows. The
  consumers that make the pair rule hold are rows of this arc that take a
  `Box`: `geometry/GE2` (containment), `GE4` (splits), `GE10` and `GE12`
  (`docs/arcs/geometry-arc.md:115-125`), so the row stays `new` and mints alone:
  a primitive with its consumers named (`docs/decisions/decision-primitive-with-consumer.md:100-102`),
  its two types one element because neither is buildable without the other
  (`:89-92`). ⚑ *DESIGN audit 2026-11-23: it cited `:86-92`, the `pair` row's
  rule, for the named-consumer half*
- **Band:** `UNASSIGNED`. The arc holds no block (`docs/arcs/geometry-arc.md:13`);
  the mint takes the next number free tree-wide
  (`docs/decisions/decision-lane-split.md`, bands advisory since 2026-09-06).
- **Catalog row**, seven columns, appended at the file's end:

```
| E<NN> | **The region value: a box generic in its origin's kind, its extents non-negative in every value the checker admits.** `(data Extent ((d (refine I64 (> 0)))) (extent (v (refine I64 (>= 0)))))` and `(data Box ((k Affine) (d (refine I64 (> 0)))) (box (x (Fix k d)) (y (Fix k d)) (w (Extent d)) (h (Extent d))))` over E409's coordinate, covering `[x, x+w)` by `[y, y+h)`. A negative extent is refused at check through every constructor path, a box at one denominator where another is wanted and a box of one origin kind where the other is wanted are refused at check, and the floor's operations are typed at `(Box fpos d)`, a point set; `(Box fdisp d)` is a region relative to an origin not yet chosen. Operations, pure: `extent-of` (`none` below zero) and `extent-disp`; `box-at` (`none` where a far edge wraps); `box-x`, `box-y`, `box-w`, `box-h`; `box-far-x`, `box-far-y`, generic in the kind, exact below `2^63` and stated so. The kind rides an index, so the field form `CK70` would admit is not needed: the record is the coordinate's shape again. The raw `box` constructor bypasses `box-at` until `enforcement/N54` keeps constructors. `Extent` is its numerator's word by E265 | primitive | euclid's `Point2D` and `Size2D`, an extent its own kind (EUCLIDPT:592); Taffy's parent-relative layout and absolute rounding (TAFFYCOMPUTE:264-267); FD-252, FD-45 | published-pattern | requirement 1 of the geometry arc, a region over `Fix d`; the author's terms of 2026-11-22 for the arc (`docs/arcs/geometry-arc.md:18-27`) and the partition ruled (a) at `records/author-calls.md:518`; consumed by `geometry/GE2`, `GE4`, `GE10` and `GE12`; designed by geometry/GE1 | SH |
```

- **Ledger row**, six columns, appended at the file's end beside E409
  (`docs/elements/ledger.md:662`):

```
| E<NN> | box | design | the region value: Extent d, a numerator refined (>= 0), and (Box k d), an origin (Fix k d) and an Extent d per axis, in lib/prelude/box.chiral, category A, importing prelude/prelude and prelude/fixed; extent-of, extent-disp, box-at, box-x, box-y, box-w, box-h, box-far-x, box-far-y | ←E409 | SH |
```

- **Roster:** the mint sets the row `minted` with its `E#`; the `what` cell's
  rewrite to `(Box k d)` and `(Extent d)` with a ⚑ citing this design is the
  session's edit after it (§5 row 11).
- **Size:** four files and a fixture directory, about 450 lines added, none
  changed. Basis: E409's build at the same altitude (`wc -l`, 2026-11-23:
  `lib/prelude/fixed.chiral` 73, `prog/gate-fixed-point.chiral` 536 for 58 rows,
  `tools/test/fixed-point.sh` 137, 18 fixtures under `tools/test/samples/e409/`).

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/prelude/box.chiral` | two `data`, nine definitions, a header stating each bound and the `N54` limit | ~55 | `fixed.chiral` is 73 for two `data` and seventeen one-line defs |
  | a native judge under `prog/` | about twenty rows: far edges at `d` = 1 and 64, `box-at` and `extent-of` answering `none`, g04, g05, g11, g12, g13 as refusals, a guarded and a destructured extent, mutants on the field refinement, the wrap compare and the far-edge sum | ~250 | E409's judge at 536 for 58 rows |
  | `tools/test/<name>.sh` and a phase in `tools/test/run-tests.sh` | the front end; the phase number taken at build time (`records/author-calls.md:73`) | ~90 | `fixed-point.sh` 137 |
  | `tools/test/samples/<name>/` | the refusal fixtures, g01 to g16's shapes | ~60 | probe GE1's sources |

- **Related:** [[arcs/geometry-arc]], [[arcs/display-calculus-arc]],
  [[arcs/checker-core-arc]] (`CK70`), [[arcs/enforcement-arc]] (`N54`),
  [[banks/render]], `records/probes/session-74287982-ge1.tar.xz`.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. DESIGN audit, 2026-11-23

Bundle: `python3 tools/pack/pack.py geometry/GE1 --audit design`. Verdict
**PASS**, seven fixes, no FLAG; `status: audited`, and the flip runs
`pack.py geometry/GE1 --mint`.

**The charter.** (1) Citation truth: every §2 `file:line` was opened and says
what §2 says; the kernel citation the title carries from the roster cell is
stale and is repointed in §5 row 9. (2) Phantom feature: no region, box or
extent type exists in `lib/` or `prog/` outside the three fixtures, and no
`prelude/box` module exists (`ls lib/prelude/`, 2026-11-23). (3) Shape
honesty: six forms, each distinct on the origin's kind or the extent's carrier,
each priced by a probe. (4) Decision discipline: one tier violation fixed
(row 1); row 4 defers to two open roster rows. (5) Mint packet: band
`UNASSIGNED` as the arc holds none, seven and six columns, `E409` the only
`E#` named. (6) Position sweep: a pure value, no position owed; its one
arithmetic hazard is row 6's, now measured.

**The three questions the dispatch weighed.**

- *Is `Extent` a second displacement type?* No: it is the displacement with
  its proof carried, it has no arithmetic of its own, and E409's operations
  serve it through `extent-disp`. A `(Fix fdisp d)` with a proof beside it has
  no carrier (g09). Row 2 now says so.
- *Does `(Box fdisp d)` make sense, or should `k` be `fpos` alone?* Restricting
  `k` needs a field naming `fpos`, which is `CK70` (g01, g02), and no
  refinement reaches a data index (g09). The extra inhabitant is coherent:
  `box-far-x` at `fdisp` answers a displacement, so a relative box's far edge
  is relative, and no floor signature admits one where a point set is wanted
  (g12). It is not a stand-in under row 1's test, since nothing in C is
  replaced when `CK70` lands.
- *Are `GE2` and `GE4` still expressible?* `GE2`'s row as written
  (`docs/arcs/geometry-arc.md:115`) is `fix-le` of the origin and `fix-lt`
  against `box-far-x`, both at `fpos`, and `box-far-x` at `(Box fpos d)` answers
  `(Fix fpos d)`. `GE4`'s row (`:117`) sums, scales and divides on
  `extent-disp` views with `fix-add`, `fix-scale` and `fix-divmod`, takes a
  child extent as `fix-psub` of two absolute edges, and re-enters through
  `extent-of` and `box-at`, whose `none` is the split's refusal (x7). `GE4`'s
  and `GE10`'s cells still say an extent is `(Fix fdisp d)`; that reads as the
  view, and their designs inherit `Extent`.

**Probe GE1 re-checked.** `records/probes/session-74287982-ge1.tar.xz` holds
g01 to g16, its runner and `results.txt` at HEAD `3372137f`; each row of §2's
table matches its source and its result line, including g06's `40 + (7 - 5)`,
g07's wrap to `none`, and g10's six far-edge checks.

**Probe GE1-audit, 2026-11-23**, on shredtower through
`tools/contain/remote.sh -n ge1audit` at HEAD `f0d54484`, nothing compiled on
the VM. `Extent`, `Box`, `extent-disp`, `extent-of`, `box-far-x` and `box-at`
in a module `gbox/box` under a scratch root, imported by each program, resolved
under `lib:prog:<root>`. ⚑ The sources sit in the auditing session's scratch
and are owed an archive under `records/probes/` by the session.

| program | result |
|---|---|
| x1: `(extent 42)` built by an importer | **exit 42** |
| x2: `(extent -1)` built by an importer | **`load: cannot prove refinement`** |
| x3: `(extent m)` from an importer's runtime `m`, no guard | **`load: cannot prove refinement`** |
| x4: an importer's `(Box fpos 64)` at origin 1, extent 32 numerators; `box-far-x` | **exit 42** (numerator 96) |
| x5: `box-at` at `(5, 3)`, `(2^63 - 1, 1)`, `(2^63 - 1, 0)`, `(-5, 3)` | **exit 13**: a box, `none`, a box, a box |
| x6: an importer destructures an imported box's `w` and rebuilds it, no guard | **exit 42** |
| x7: `extent-of` of `fix-psub` of 1 and 2 at `d = 64` | **exit 42**: `none` |

**Fixes.** (1) Row 1's `.planning` citation replaced by the settled decisions
that apply the ruling. (2) Row 2: the bound measured across the module boundary,
and `Extent`'s relation to the displacement stated. (3) Row 6: the wrap compare
measured. (4) Row 8: "no row consumes" narrowed to the rows as written, `GE3`
named. (5) Row 9: the `Region` kind cited where it is. (6) Row 11 and §6's
roster line: the cell rewrite is the session's, since `--mint` does not write
it. (7) §6's consumer rule cited at `:100-102` and the one-element rule at
`:89-92`.

**Prior art.** As §2 states: `FD-252` item 7 and euclid's `Size2D` for an
extent typed apart from point and vector, `FD-45` item 9 for Taffy's relative
and absolute boxes. How published rectangle types carry a non-negative extent
stays owed research, and the call does not lean on it.

**Minted `E418`.** **Next:** `python3 tools/pack/pack.py E418 --spec --start`, after the session
rewrites the roster cell.
