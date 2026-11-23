---
element: E418
slug: region-value-box-generic-origins
title: "**The region value: a box generic in its origin's kind, its extents non-negative in every value the checker admits**"
design: arcs/parts/geometry-GE1.md
status: audited
updated: 2026-11-23
---

# E418 SPEC: **The region value: a box generic in its origin's kind, its extents non-negative in every value the checker admits**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/geometry-GE1.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/prelude/box.chiral` declares `(Extent d)` and
  `(Box k d)` over E409's coordinate with the nine operations of design §5
  row 8, and Phase 206 judges them. It checks 30 printed values against literal
  goldens and 2 heap readings. It refuses 3 negative extents, 5 kind and
  denominator misuses and 1 extent passed where a displacement is wanted. It
  checks that the module imports only `prelude/prelude` and `prelude/fixed`
  and that no compiler module imports it, and it runs twenty-one mutants.
- **Chosen shape:** Shape C, the box generic in its origin's kind with a
  refined extent type (`docs/arcs/parts/geometry-GE1.md:192-199`, rows 1 and 2
  at `:203-204`), the operations of row 8 (`:210`), the module and names of
  row 9 (`:211`). The bodies are the audit's `gbox/box` module
  (`records/probes/session-74287982-ge1-audit.tar.xz`, `xprobe/box.chiral`),
  plus the four accessors and `box-far-y`, which it did not carry. This SPEC
  does not re-argue the shape.
- **What lands with E418, and its consumer.** The module, its gate and nothing
  else. The design names the consumers as rows of this arc that take a `Box`:
  `geometry/GE2`, `GE4`, `GE10` and `GE12` (`:221-229`, under
  `docs/decisions/decision-primitive-with-consumer.md:100-102`). This SPEC
  names `geometry/GE2` the first. Its design (`docs/arcs/parts/geometry-GE2.md`
  §5 rows 1, 10 and 11, `draft`) adds `axis-contains` and `box-contains` to
  this module, its own element, built after E418's build. They read the origin
  and the extent by the difference form, `x <= p` then `0 <= p - x < w`, and
  not the far edge, since a raw box's far edge wraps (its probe c03); the
  roster cell's `fix-lt` against the far edge (`docs/arcs/geometry-arc.md:115`)
  is rewritten at that row's mint (its row 13). So `GE2` consumes the type, the
  fields and the extent's refinement, not `box-far-x`. ⚑ *SPEC audit
  2026-11-23: it read "rows B5 to B8 and B10 pin that reading", the cell's
  far-edge form, which `GE2`'s design refuses.* The decision asks a primitive
  for a named consumer (`:100-102`) and joins two halves into one element only
  where they are unbuildable apart (`:89-92`). `GE2`'s dependence runs one way,
  so E418 lands alone and `GE2`'s build follows on its HEAD, one lib-touching
  build at a time. `GE10` follows at `d = 1`
  (`docs/arcs/geometry-arc.md:123`). No consumer root lands here. The design's
  size table holds none (`:254-259`), and any root that draws a box writes
  `GE2`'s containment or `GE10`'s edge snap inline, settling in a sample a
  question a roster row owns. E409 shipped a root because its design chose one
  (`docs/arcs/parts/display-calculus-R10.md` §5 question 9). GE1's design did
  not.
- **Non-goals:** no containment predicate (`GE2`), no splits (`GE4`), no
  placement of a relative box at a position (design row 8, `:210`, owed beside
  `GE3` if its design keeps children parent-relative), no field naming `fpos`
  or `fdisp` (`checker-core/CK70`), no keeping of the raw `box` and `extent`
  constructors (`enforcement/N54`), no compiler source.
- **Prior art.** An extent as its own type beside point and vector is euclid's
  `Size2D` (`FD-252` item 7, `records/findings.md:6996`, EUCLIDPT:592). A
  published engine holds both a parent-relative and an absolute box: Taffy
  (`FD-45` item 9, `records/findings.md:827`, TAFFYCOMPUTE:264-267). The gate's
  form is E409's for a pure prelude module with a native judge:
  `tools/test/fixed-point.sh` and `prog/gate-fixed-point.chiral`, themselves on
  `E350`'s form. One question stays **owed research**: how published rectangle
  types carry a non-negative extent (an unsigned width, a signed one with an
  emptiness rule, or two sorted corners). The design's query was re-run
  2026-11-23 (`grep -n -i 'xrectangle\|pixman\|SkRect\|SkIRect\|DOMRect\|cairo_rectangle\|unsigned width\|negative width\|Size2D' records/findings.md`)
  and found no row on rectangle representation. Neither the design's call nor
  this SPEC rests on that answer.

## 2. What the code forces

The design chose a shape against structural outlines. This is where the live
files push back.

**Probe e418spec, 2026-11-23.** It ran on shredtower through
`tools/contain/remote.sh -n e418spec` at HEAD `cd236627`, `bin/chirality-bin`
2,310,548 B. Nothing was compiled on the VM. The draft module, Step 1's text
exactly, sat in an overlay root searched first (`<overlay>:lib:prog`, E409's
method). Thirteen draft samples, Step 2's, were resolved over it, compiled and
run under the base set and under each of M1 to M18 of §4, applied by
`fixed-point.sh`'s `edit`. A second run, `-n e418census`, read Phase 74's
census with the draft module tracked in a throwaway clone. Sources, runner,
per-set lines, the evaluator that derives each red set and its output are
archived at `records/probes/session-74287982-e418spec.tar.xz`, under
`e418spec/`: `run.sh`, `results.txt`, `reds.py`, `redsets.txt`,
`census-cmd.sh` and `census.txt`. **Every red set in §4 is measured.**

⚑ *SPEC audit 2026-11-23, re-run `-n e418audit` at HEAD `19412fd4`, the same
binary.* The draft declared K1, K2 and K4 unmutable because each sample's
refused seat was its own declaration (`wx`'s parameter, the raw `box`
constructor's field), which no edit of `prelude/box` reaches. Routed through
the module's own seats instead, `box-x` for K1, `box-y` for K2 and `box-at`'s
width for K4 (Step 2's table, which gives each `compile-main`), each is refused
as before and each has a mutant: M19 to M21 of §4, measured with red sets K1,
B with K2, and K4. Over the rerouted samples M1 to M18 read exactly the red
sets of the e418spec run. Two candidates for H1 and H2 were run and refused:
a nullary second constructor on `Extent` (M22) or on `Box` (M23), which would
end `E265`'s one-field form and add a tag word, is refused by the module's own
arms as `load: non-exhaustive case`, so every sample reds and neither H row
moves alone. The audit's sources are the e418spec archive with those three
samples and five mutant lines changed, each written out in Step 2 and §4.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/prelude/box.chiral`, new | the audit's `gbox/box` carries over as `prelude/box` (design row 9, `:211`) | The draft module compiled under every printing sample, and every value of §4 printed as derived (`results.txt`, `base` lines). The refusals of g04, g05 and g11 to g13 reproduce across the module boundary (R1, R2, K1 to K3). The resolver joins a root's closure into one blob, so the boundary changes nothing the kernel sees (`docs/elements/specs/E409-fixed-point-coordinate-denominator-affine-SPEC.md:71`) | agrees |
| module header | `(module prelude/box (cat A) (alt upper))` after two imports | `lib/prelude/fixed.chiral:50-52` has the same form with one import. The key is the path (`MAP.md:113`, the base shelf) | agrees |
| the four accessors and `box-far-y` | design row 8 (`:210`) names them; the audit's module did not carry them | written on `box-far-x`'s form. Each body binds `(box x y w h)` and answers one field, or one origin plus one extent. The binder is `bx`, so no parameter shadows a field binder. `box-far-y` binds `b` and `f` where `box-far-x` binds `a` and `e`, so each mutant needle in §4 matches exactly once | constrains: Step 1's binder names |
| `box-at`'s wrap test | `x + w < x` per axis (design row 6, `:208`) | measured as written: W1 and W3 answer `none` at `2^63 - 1` plus 1, W2 and W4 answer a box at `2^63 - 1` plus 0, W5 answers a box whose far edge is exactly `2^63 - 1`, and W7 answers `none` at the displacement kind as well | agrees |
| the extent at zero | design row 3 (`:205`) | `extent-of` of 0 answers an extent (E4), and `box-at` with both extents 0 answers a box whose far edges are its origin (B13, B14) | agrees |
| `extent-of`'s guard | `(<=i 0 v)` proves the field's `(>= 0)` | Measured. With the guard removed (M4) the module itself is refused, `load: cannot prove refinement`: the kernel holds the bound inside the module as well as at an importer. With the guard written `(<i 0 v)` (M3) the module loads and only zero moves (E4) | agrees |
| the names | free | No `def`, `declare`, `extern`, `data` or `porttype` head named `Extent`, `extent`, `extent-of`, `extent-disp`, `box-at`, `box-x`, `box-y`, `box-w`, `box-h`, `box-far-x` or `box-far-y` exists under `lib/`, `prog/` or `tools/test/samples/`. `Box` and `box` are local types of 41 tracked fixtures (`git ls-files lib prog tools/test/samples | xargs grep -lE '^\(data Box '`), among them `prog/samples/boxed-a.chiral:1`, `tools/test/samples/e256_field.prog:7` and `tools/test/samples/e242/P1.chiral:6`, none under `lib/` (⚑ *SPEC audit 2026-11-23: it read 47 and cited `tools/test/samples/e243/`, six untracked files*). None imports `prelude/box`. `extent` occurs as a field name at `lib/surface/parse.chiral:1204`. Field names do not collide across a blob: every sample's blob holds `Fix`'s field `v` and `Extent`'s field `v` and compiles | agrees |
| an extent where a displacement is wanted | design row 2 (`:204`): `Extent` is no second displacement and has no arithmetic | `(extent-of 64 (extent 2))` is refused with `load: extent checked against a different data type` (K6). The message is `jg-ctor-other-data`, `lib/typing/diag.chiral:499`, not `type mismatch`, so K6's golden is that line | constrains K6's golden |
| what a `Box` costs | design row 10 (`:212`): by rule, measured by the SPEC | `heap`, base set: 1,000 `(Extent 64)` in a list allocate 24,008 B, as 1,000 `I64` do (H1). 1,000 `(Box fpos 64)` allocate 64,008 B, as 1,000 records of four `I64` fields do (H2). Neither index and neither wrapper adds a word (`E265`) | agrees, measured |
| Phase 74's census (`E277`, `prog/gate-dep-seat.chiral:45-48`) | not named by the design | It counts every `1` or `w` binder named later in its arrow, over `git ls-files lib prog`. Every binder in Step 1's module is `0`. With the module tracked, C0 reads "exactly the 19 pinned dependent seats … over 408 files", against 407 files at HEAD, and C0a and C0b hold (`census.txt`). The run's `M0` reads red only because the probe cut the MK builds. E418 adds no seat, so `E277`'s gate needs no row, no fixture and no red-set change (`docs/decisions/decision-census-gates.md`). E409's build missed Phase 74 because it added seven `w` seats (`docs/elements/specs/E409-fixed-point-coordinate-denominator-affine-SPEC.md:440-447`) | agrees, and constrains Steps 1 and 3: no `1` or `w` binder named later in its arrow |
| the compiler closure | no compiler module imports the new module (design row 9; E409's F2) | Base set: `prog/compiler.prog`'s blob holds 68 `end-module` keys and none is `prelude/box`. Under M18 it holds 70, among them `prelude/box` and `prelude/fixed` | agrees, and gives F2 its mutant |
| the build rule | no fixpoint | The module is a leaf, and nothing in the compiler's closure imports it (row F2). `docs/definitions/working-discipline.md:23` scopes generations to the compiler's own sources, and `:72` gives everything else no ceremony | agrees |
| Phase 7 | no new root | It sweeps every `^(def compile-main` under `lib/` and `prog/` (`tools/test/run-tests.sh:184-185`). The module has no entry and the judge is a raw entry module, so Phase 7 compiles what it compiles today. The samples sit under `tools/test/samples/e418/`, outside that sweep, and none is named `*_reject_*` (`:188`), so Phase 12 does not judge them | agrees |
| the phase number | design §6 (`:258`): taken at build time (`records/author-calls.md:73`) | `run_phase` lines reach 201 (`tools/test/run-tests.sh:448`). SPECs claim 198 (`E408`), 199 (`E410`), 202 (`E414`), 203 (`E412`) and 205 (`E413`). 200 and 204 are set aside in tracked text (`docs/elements/specs/E411-arithmetic-transfer-functions-over-refinement-SPEC.md:119`, `docs/elements/specs/E413-lower-level-type-variables-SPEC.md:326`; ⚑ *SPEC audit 2026-11-23: it cited `:256`*). Step 0 re-checks the number at the build's HEAD. `E417` takes its number at implement time. `Phase 206` and `run_phase 206` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/` | **Phase 206 claimed** |

- **Constraints carried into §3:** each def on one line, so every needle in §4
  matches once. The binder names as above. K6's golden is the constructor
  message. No `1` or `w` binder named later in its arrow in the module or the
  judge, so Phase 74 stays at its count. The samples carry their own helpers,
  since a sample root cannot be imported. The refusing samples are not named
  `*_reject_*`.
- **Refusals:** none. The code admits Shape C as the design states it.

## 3. Change plan (ordered, commit-sized)

Every build and run below happens on shredtower through
`tools/contain/remote.sh` (`-w` for the uncommitted tree), never on the VM.

### Step 0: the base check and the probe (writes nothing in the tree)

- **Change:** at the build's HEAD confirm that `lib/prelude/box.chiral`,
  `tools/test/samples/e418/`, `prog/gate-box.chiral` and `tools/test/box.sh`
  are absent. Re-run §2's name grep, adding `gbx-`, and the phase grep for 206.
  Then run the archived runner over the archived sources: unpack
  `records/probes/session-74287982-e418spec.tar.xz`, then run
  `bash e418spec/run.sh e418spec` from the checkout root. Then
  `python3 e418spec/reds.py <its output>`, and compare against
  `e418spec/redsets.txt`. Then replace `e418spec/s/`'s `k01`, `k02` and `k04`
  by Step 2's texts, add M19 to M21 of §4 to `run.sh` as `mutant` lines, run
  again, and compare against §4's table: M1 to M18 unchanged, M19 to M21 as
  pinned. Any miss or difference stops the run, which returns
  to the session with the text. If 206 is taken, use the next number that
  collides with nothing and say so.
- **Size:** none in the tree.

### Step 1: the module (one commit with Steps 2 to 5)

- **Target:** `lib/prelude/box.chiral`, new.
- **Change:** the text below, which is `e418spec/ov/prelude/box.chiral` in the
  archive. The defs go exactly as written, one per line, because §4's needles
  are taken from them. The header may grow. A code line may change only if the
  needles move with it.

```
; box.chiral -- the region value (E418): a box generic in its origin's kind,
; its extents non-negative in every value the checker admits.
; SPEC docs/elements/specs/E418-region-value-box-generic-origins-SPEC.md,
; design docs/arcs/parts/geometry-GE1.md §5, over E409's coordinate
; (lib/prelude/fixed.chiral).
;
; (Extent d) is a non-negative displacement: its numerator is refined (>= 0),
; so the kernel proves the bound at every construction, a raw (extent v)
; included, and a field taken apart keeps it. It has no arithmetic of its own:
; extent-disp views it as a (Fix fdisp d), E409's operations sum, scale and
; split it there, and extent-of re-enters, none below zero. A zero extent is
; the empty box. One field, so an Extent is its numerator's word (E265).
;
; (Box k d) holds an origin (Fix k d) and an Extent d per axis and covers
; [x, x+w) by [y, y+h). At fpos it is a set of points; at fdisp it is a region
; relative to an origin not yet chosen, and its far edge is a displacement.
; The floor's operations are typed at (Box fpos d) by the rows that consume
; this one (geometry/GE2, GE4, GE10, GE12). A box at one denominator or one
; kind where another is wanted is refused at check.
;
;   operation            kinds              answers                     exact when
;   extent-disp          -                  the numerator as fdisp      always
;   extent-of            fdisp -> Extent    none below zero             always
;   box-at               either             none where a far edge wraps always
;   box-x y w h          either             the field                   always
;   box-far-x far-y      either, its own    origin plus extent          |x + w| < 2^63
;
; box-at's test is one compare per axis: with w >= 0, x + w wrapped is exactly
; x + w < x. box-far-x and box-far-y do not test; past 2^63 they wrap.
;
; Limits. The constructor box is the raw entry and an importer can build a box
; whose far edge wraps with it; keeping it here is enforcement/N54. A data field
; cannot name fpos or fdisp (checker-core/CK70), so the box is generic in k and
; its consumers write (Box fpos d).
;
; Pure, category A, no extern, no porttype, no import but prelude/prelude and
; prelude/fixed, and no compiler module imports it (Phase 206 row F2), so it
; owes no fixpoint.

(import "prelude/prelude")
(import "prelude/fixed")

(module prelude/box (cat A) (alt upper))

(data Extent ((d (refine I64 (> 0)))) (extent (v (refine I64 (>= 0)))))
(data Box ((k Affine) (d (refine I64 (> 0)))) (box (x (Fix k d)) (y (Fix k d)) (w (Extent d)) (h (Extent d))))

(def extent-disp (-> (0 d (refine I64 (> 0))) (Extent d) (Fix fdisp d)) (lam (d e) (case e ((extent v) (fix v)))))
(def extent-of (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Maybe (Extent d))) (lam (d f) (case f ((fix v) (case (<=i 0 v) (true (some (extent v))) (false none))))))
(def box-at (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) (Extent d) (Extent d) (Maybe (Box k d))) (lam (k d x y w h) (case x ((fix a) (case y ((fix b) (case w ((extent e) (case h ((extent f) (case (<i (+ a e) a) (true none) (false (case (<i (+ b f) b) (true none) (false (some (box x y w h))))))))))))))))
(def box-x (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) x))))
(def box-y (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) y))))
(def box-w (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Extent d)) (lam (k d bx) (case bx ((box x y w h) w))))
(def box-h (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Extent d)) (lam (k d bx) (case bx ((box x y w h) h))))
(def box-far-x (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) (case x ((fix a) (case w ((extent e) (fix (+ a e))))))))))
(def box-far-y (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) (case y ((fix b) (case h ((extent f) (fix (+ b f))))))))))
```

- **Size:** S, 56 lines, against the design's ~55 (`:256`).

> Step 1 is a leaf: nothing in the compiler's closure imports `prelude/box`
> (row F2), so it is built and run and owes no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.
> The stage changes `lib/`, `prog/` and `tools/` and runs the suite, so it runs
> as the one gate stage live (`docs/decisions/decision-dispatch-cadence.md`).

### Step 2: the samples

- **Target:** `tools/test/samples/e418/`, thirteen new files: the archive's
  `e418spec/s/*.prog`, each given a two-line header that names its rows and the
  judge, as `tools/test/samples/e409/affine.prog:1-2` has. Each imports
  `prelude/prelude`, `prelude/fixed` and `prelude/box` and carries the helpers
  of `e418spec/s/hdr.inc`: `un`, `mkp` and `mkd` as E409's samples write them,
  `ue` (an extent's numerator) and `eg` (an extent built under
  `(<=i 0 m)`). The printing samples import `ports/stdio` too, take every
  input at runtime as `(+ z …)` where `z` is `(- n n)`, print one line per row,
  `<key> <value>`, then `end`, and exit 0.

  | file | rows | what it calls |
  |---|---|---|
  | `extent.prog` | E1-E9 | `extent-disp` of a literal; `extent-of` at 40, -5, 0 and on `fix-psub` of 1 and 2; two extents summed on their `extent-disp` views by `fix-add` and re-entered through `extent-of`, at 20 + 15 and at `2^63 - 1` + 1; an extent taken apart and rebuilt with no guard; an extent built under a guard |
  | `box.prog` | B1-B14 | `box-at` at `(Box fpos 64)` origin (64, 128), extents (32, 96): the four accessors and both far edges. At `(Box fpos 1)` origin (2, 3), extents (5, 2): both far edges. At `(Box fdisp 1)` origin (0, 0), extents (3, 2): the far edge placed at 10 by `fix-padd`. The far edge equal to `fix-padd` of origin and `extent-disp` (`fix-eq`). A negative origin (-5, -7), extents (3, 4). A zero box at (5, 6). A `none` from `box-at` falls back to a box at -999 with zero extents, so a wrongly refused box prints -999 |
  | `wrap.prog` | W1-W7 | `box-at`'s answer, `box` or `none`: x = `2^63 - 1` with w = 1 and w = 0; the same on y; origin `2^63 - 2` with extent 1; at `fdisp`, (-5, 5) with extents (3, 3), and x = `2^63 - 1` with w = 1 |
  | `heap.prog` | H1, H2 | E409's `heap.prog` form (`tools/test/samples/e409/heap.prog`): 1,000-element lists of `(Extent 64)` and `I64`, then of `(Box fpos 64)` (raw `box` over `eg`) and of a local `(data Q4 () (q4 (a I64) (b I64) (c I64) (e I64)))`. Each list is built and summed with `heap-allocated` read around it (`ports/process`). It prints `h1 <a> <b> <s1> <s2>` and `h2 <a> <b> <s1> <s2>`, then `end` |
  | `r01-extent-neg.prog` | R1 | `(extent -1)` (g04, x2) |
  | `r02-extent-unguarded.prog` | R2 | `(extent m)` over a runtime `m`, no guard (g05, x3) |
  | `r03-box-at-unguarded.prog` | R3 | `box-at` handed `(extent (- 0 n))`: the bound through the box's own path |
  | `k01-box-den.prog` | K1 | a `(Box fpos 64)` at `box-x`'s `(Box fpos 1)` seat (g11): the archive's file without `wx`, its `compile-main` `(lam (n) (un fpos 1 (box-x fpos 1 (b64 (- n n)))))` |
  | `k02-box-kind.prog` | K2 | a `(Box fdisp 1)` at `box-y`'s `(Box fpos 1)` seat (g12): the archive's file without `wx`, its `compile-main` `(lam (n) (un fpos 1 (box-y fpos 1 (rel (- n n)))))` |
  | `k03-box-at-disp-origin.prog` | K3 | `box-at fpos 1` handed a displacement origin (g13 through `box-at`) |
  | `k04-extent-den.prog` | K4 | an `(Extent 64)` at `box-at`'s width seat at `d = 1`: the archive's file without `b`, its `compile-main` `(lam (n) (case (box-at fpos 1 (mkp 1 n) (mkp 1 n) (e64 n) (extent 1)) ((some bx) 42) (none 0)))` |

  ⚑ *SPEC audit 2026-11-23: K1, K2 and K4 read a seat each sample declared
  itself, which no module edit reaches; each now meets a seat of the module, so
  M19 to M21 can redden it (§2, the audit's re-run).*
  | `k05-far-as-disp.prog` | K5 | a position box's `box-far-x` handed to `fix-add` as a displacement |
  | `k06-extent-of-extent.prog` | K6 | `extent-of` handed an `Extent` where a displacement is wanted |

- **Size:** M, about 235 lines over thirteen files (the drafts are 208 before
  the headers).

### Step 3: the judge

- **Target:** `prog/gate-box.chiral`, new.
- **Change:** a raw entry module, entry `gate-box-main`, on the form of
  `prog/gate-fixed-point.chiral`. Its header lists inputs, rows and mutants
  (`prog/gate-fixed-point.chiral:1-53`). It imports the same seven modules
  (`:55-61`): not `prelude/box`, not `prelude/fixed`, and no `typing/` module.
  It has no `extern` and no `porttype`, and no binder that Phase 74 counts.
  Names are prefixed `gbx-`. Inputs arrive on stdin: `cc <path>`,
  `scratch <dir>`, `set base <dir>`, then `mut <M> <dir>` for M1 to M21, then
  `mode full`. A set directory holds each sample's blob (`<name>.blob`),
  `box.chiral` (the module source the set was resolved over) and `closure.txt`
  (the `end-module` keys of `prog/compiler.prog`'s blob under that set's lib,
  one per line). Each blob compiles as a child through `gj-run-argv`, as in
  `prog/gate-fixed-point.chiral:22-25`, and a printing sample's ELF then runs as
  a child. Every golden in §4 is a literal; the judge computes none. The base
  set must read every row ok. Under `mode full`, each `mut` set is first checked
  to hold a `box.chiral` or `closure.txt` that differs from the base set's.
  Equal reads that mutant red as unapplied. The set is then judged by the same
  row functions and its whole red set compared with §4's table. A printing
  sample that fails to compile, exits non-zero, writes to stderr or prints no
  last line `end` reds each of its rows. The judge prints one line per row and
  per mutant, and exits 0 only when every row is ok and every red set matches.
- **Size:** L, about 420 lines, against E409's 536 for 58 rows and 23 mutants.

### Step 4: the front end

- **Target:** `tools/test/box.sh`, new.
- **Change:** `tools/test/fixed-point.sh` with its names moved: `JUDGE`
  becomes `prog/gate-box.chiral`, `FX` becomes `tools/test/samples/e418`,
  `MOD` becomes `prelude/box.chiral`. There is no `ROOT`. `set_of` copies
  `$lib/prelude/box.chiral` to `box.chiral`. The `mutant` calls are §4's,
  with `edit` unchanged (`tools/test/fixed-point.sh`, the `edit` function:
  refused unless the needle matches once and the file changed). It builds
  with `judge_build "$JUDGE" gate-box-main "$S/judge"` (`tools/test/judge.sh:51`)
  and runs the judge last. No `timeout` and no stderr file
  (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 100 lines.

### Step 5: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 206 "the region value: a box generic in its origin's kind, its extents non-negative (E418)" box.sh`,
  after the last `run_phase` line, found by name. Cut it against the index's copy
  (`git show :tools/test/run-tests.sh`) and stage it with `git apply --cached`.
  Add the line to the working copy as well, so no other lane's hunk enters
  (E409 Step 6's procedure).
- **Size:** S, one line.

### Step 6: the ledger

- **Target:** `docs/elements/ledger.md`, the `E418` row at `:671`.
- **Change:** state `built`, naming Phase 206, its row count, its run mutants
  and the declared unmutated rows of §4.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no region type exists and no phase reads one. Phase 206 is
  absent. Phase 74 reads 19 seats over 407 files.
- **Expected:** Phase 206 prints every row below ok on the base set, and each
  mutant's red set exactly as pinned. Phase 74 reads the same 19 seats over
  one file more for each new tracked `lib`/`prog` file (the module and the
  judge), with C0, C0a and C0b ok. Every other phase stays at its baseline.
- **Named phase:** Phase 206, `tools/test/box.sh`, judged by
  `prog/gate-box.chiral`.

**The goldens and where each comes from.** Every printed value follows from the
definitions alone: a far edge is the origin's numerator plus the extent's, and
`box-at` answers `none` exactly where that sum wraps. This run derived each
value before reading the measurement, and the base set printed every one. The
judge holds them as literals.

| row | sample | holds |
|---|---|---|
| E1 | `extent` | `e1 42`: `extent-disp` of `(extent 42)` |
| E2-E5 | `extent` | `extent-of` answers `e2 40`, `e3 none` (-5), `e4 0` (zero is an extent), `e5 none` (`fix-psub` of 1 and 2) |
| E6, E7 | `extent` | a sum on the views: `e6 35` (20 + 15), `e7 none` (`2^63 - 1` + 1 wraps negative) |
| E8 | `extent` | `e8 42`: a field taken apart and rebuilt with no guard keeps its refinement (g08, x6) |
| E9 | `extent` | `e9 40`: built under `(<=i 0 m)` (g06) |
| B1-B4 | `box` | `b1 64`, `b2 128`, `b3 32`, `b4 96`: the four accessors at `(Box fpos 64)` |
| B5, B6 | `box` | `b5 96`, `b6 224`: the far edges at 64 (g10) |
| B7, B8 | `box` | `b7 7`, `b8 5`: the far edges at 1 (g10) |
| B9 | `box` | `b9 13`: a relative box's far edge is a displacement, placed at 10 by `fix-padd` (design row 7) |
| B10 | `box` | `b10 true`: at `(Box fpos d)` the far edge equals `fix-padd` of the origin and `extent-disp` of the extent, the row's wording (design row 7, `:209`) |
| B11, B12 | `box` | `b11 -2`, `b12 -3`: a negative origin |
| B13, B14 | `box` | `b13 5`, `b14 6`: the zero box's far edges are its origin |
| W1-W7 | `wrap` | `w1 none`, `w2 box`, `w3 none`, `w4 box`, `w5 box`, `w6 box`, `w7 none` (design row 6, `:208`) |
| each printing sample | all four | compiles to a non-empty ELF, exits 0, stderr empty, last line `end` |
| H1 | `heap` | `h1 a b s1 s2`, `a = b`, `s1 = s2 = 500500` (measured 24008 and 24008; no count is pinned) |
| H2 | `heap` | `h2 a b s1 s2`, `a = b`, `s1 = s2 = 500500` (measured 64008 and 64008) |
| R1-R3 | `r01` … `r03` | refused, no non-empty ELF, last stderr line `load: cannot prove refinement` |
| K1-K5 | `k01` … `k05` | refused, last stderr line `load: type mismatch` |
| K6 | `k06` | refused, last stderr line `load: extent checked against a different data type` |
| F1 | the set's `box.chiral` | among its non-comment lines exactly two open `(import`, and they are `(import "prelude/prelude")` and `(import "prelude/fixed")`; none opens `(extern` or `(porttype`; none holds `F64`, `F32` or `float` |
| F2 | the set's `closure.txt` | non-empty, and no line is `prelude/box` |

**The mutants.** Each is an edit of `lib/prelude/box.chiral` in a scratch lib
unless named otherwise, and each needle matches once in Step 1's text. M1 to
M18 ran in probe e418spec, and their red sets are read from `results.txt`,
not derived. All twenty-one ran in the SPEC audit's re-run over Step 2's
samples, M1 to M18 reading the same sets (§2). `E` is E1-E9, `B` is B1-B14, `W` is W1-W7, `H` is H1 and H2, and
`K` is K1-K6. A sample that no longer loads reds all its rows.

| # | edit (needle → replacement) | breaks | red set |
|---|---|---|---|
| M1 | `(extent (v (refine I64 (>= 0))))` → `(extent (v I64))` | the field's bound dropped: a negative extent constructible | R1 (compiles, exits 255), R2, R3 |
| M2 | same needle → `(extent (v (refine I64 (> 0))))` | zero refused: the module's own guard no longer proves the field, and the module is refused | E, B, W, H, K (each now `load: cannot prove refinement`) |
| M3 | `(case (<=i 0 v) (true (some (extent v))) (false none))` → the same with `(<i 0 v)` | zero answered `none` | E4 (`e4 none`) |
| M4 | same needle → `(some (extent v))` | the re-entry unguarded: the kernel refuses the module | E, B, W, H, K |
| M5 | `(case e ((extent v) (fix v)))` → `(case e ((extent v) (fix (- 0 v))))` | the view negated | E1 (`e1 -42`), E6 (`none`), B10 |
| M6 | `(<i (+ a e) a)` → `(<i a a)` | the x wrap test dropped | W1, W7 (`box`) |
| M7 | `(<i (+ b f) b)` → `(<i b b)` | the y wrap test dropped | W3 |
| M8 | `(<i (+ a e) a)` → `(<=i (+ a e) a)` | a zero width answered `none` | B13, B14 (`-999`), W2 |
| M9 | `(fix (+ a e))` → `(fix a)` | the far edge drops the extent | B5, B7, B9, B10, B11 |
| M10 | `(case w ((extent e) (fix (+ a e))))` → `(case h ((extent e) (fix (+ a e))))` | the axes crossed | B5 (`160`), B7, B9, B10, B11 |
| M11 | `(fix (+ b f))` → `(fix (- b f))` | the far edge below the origin | B6, B8, B12 |
| M12 | `((box x y w h) x)` → `((box x y w h) y)` | `box-x` answers y | B1, B10 |
| M13 | `((box x y w h) w)` → `((box x y w h) h)` | `box-w` answers h | B3, B10 |
| M14 | `(def box-far-x (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d))` → the same ending `(Fix fdisp d))` | the far edge's kind cut from the origin's | B (`box` refused), K5 (compiles) |
| M15 | `(def box-at (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d)` → the same with `(Fix fdisp d)` first, and `(some (box x y w h))` → `(some (box (fix a) y w h))` | `box-at`'s origin seat loosened to a displacement | B, W (refused), R3 (now `type mismatch`), K3 (compiles, exits 42) |
| M16 | `(Fix fdisp d) (Maybe (Extent d))) (lam (d f) (case f ((fix v)` → `(Extent d) (Maybe (Extent d))) (lam (d f) (case f ((extent v)` | `extent-of` taking an extent | E (refused), K6 (compiles) |
| M17 | `(import "prelude/fixed")` → that line, a newline, `(import "prelude/list")` | the module's imports widened | F1 |
| M18 | in `lowering/compile-front.chiral`, `(import "surface/parse")` → that line, a newline, `(import "prelude/box")` | the element in the compiler's closure | F2 |
| M19 | `(def box-x (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) x))))` → `(def box-x (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k 64) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) (case x ((fix a) (fix a)))))))` | `box-x`'s box cut from its answer's denominator | K1 (compiles, exits 0) |
| M20 | `(def box-y (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box k d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) y))))` → `(def box-y (-> (0 k Affine) (0 d (refine I64 (> 0))) (Box fdisp d) (Fix k d)) (lam (k d bx) (case bx ((box x y w h) (case y ((fix b) (fix b)))))))` | `box-y`'s box cut from its answer's kind | B (`box` refused), K2 (compiles, exits 0) |
| M21 | `(Fix k d) (Fix k d) (Extent d) (Extent d) (Maybe (Box k d)))` → `(Fix k d) (Fix k d) (Extent 64) (Extent d) (Maybe (Box k d)))`, and `(some (box x y w h))` → `(some (box x y (extent e) h))` | `box-at`'s width cut from the box's denominator | K4 (compiles, exits 42) |

- **Mutant:** M1 to M21, each run by the front end and judged by its pinned
  red set. Every row except H1 and H2 is reddened by a mutant aimed at it.
- **Declared, no mutant.** H1 and H2 rest on `E265`'s one-word rule, which
  Phase 90 mutates. As with E409's H1, an edit that adds a word changes the
  constructor or its arms and refuses every sample: a field added changes the
  constructor's arity, and a nullary second constructor, which ends the
  one-field form, is refused at the module's own arms as
  `load: non-exhaustive case` (measured, §2: on `Extent` and on `Box`, every
  row red). Under `records/author-calls.md:549` these two read as gated and
  unproven. R1 to R3
  read green under M2 and M4, because the module's own refusal prints their
  message. Those two mutants are caught by every E, B, W, H and K row, and the
  pinned whole red set tells the two causes apart.
- **Done when:** Phase 206 prints every row of the table ok on the base set and
  every mutant's red set exactly as pinned, Phase 74 reads its 19 seats with
  C0, C0a and C0b ok, and every other phase stays at its baseline.

## 5. Residue and links

- **Deliberately unbuilt:**

  | residue | owner | state |
  |---|---|---|
  | the containment predicate, half-open on the far edges | `geometry/GE2` (`docs/arcs/geometry-arc.md:115`) | rostered, `designed`, `unminted`; the first consumer |
  | the splits, extents summed on `extent-disp` views and re-entered through `extent-of` and `box-at` | `geometry/GE4` (`:117`) | rostered, `unminted` |
  | placing a relative box at a position, one `fix-padd` per axis | `geometry/GE3`'s design if it keeps children parent-relative (design row 8, `:210`) | owed beside that consumer |
  | the raw `box` and `extent` constructors: an importer builds a box whose far edge wraps | `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`) | rostered |
  | a box field naming `fpos` or `fdisp` | `checker-core/CK70` (`docs/arcs/checker-core-arc.md:688`); nothing here is replaced when it lands (design row 1) | rostered, `unminted` |
  | how published rectangle types carry a non-negative extent | a `research` run, an `FD` row | owed; not leaned on |

- **Follow-on:** `geometry/GE2`, `GE4`, `GE10` and `GE12` consume the type
  (`docs/arcs/geometry-arc.md:115-125`). The SPEC-level `pipeline-audit` ran
  2026-11-23 (seven fixes, three mutants added and measured); the next pipeline
  step is the build, with `geometry/GE2`'s build after it on its HEAD.
- **Related:** [[arcs/parts/geometry-GE1]], [[arcs/geometry-arc]],
  [[arcs/display-calculus-arc]], [[decisions/decision-primitive-with-consumer]],
  [[decisions/decision-census-gates]], [[definitions/working-discipline]],
  `E409` (the coordinate, and the gate's form), `E277` (Phase 74's census),
  `E265` (the one-word rule), `records/findings.md` FD-252, FD-45,
  `records/probes/session-74287982-ge1.tar.xz`,
  `records/probes/session-74287982-ge1-audit.tar.xz`,
  `records/probes/session-74287982-e418spec.tar.xz`.
