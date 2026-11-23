---
element: E409
slug: fixed-point-coordinate-denominator-affine
title: "**The fixed-point coordinate: the denominator and the affine kind ride the type**"
design: arcs/parts/display-calculus-R10.md
status: audited
updated: 2026-11-22
---

# E409 SPEC: **The fixed-point coordinate: the denominator and the affine kind ride the type**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/display-calculus-R10.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/prelude/fixed.chiral` declares `Affine` and
  `(Fix k d)` with the seventeen operations of the design's §7 table, and
  `prog/samples/e409-fixed-sprite.prog` places a sprite row at a fractional y,
  rounds it to a device row through `fix-round`, and draws it through `brepeat`
  and `bover`. Phase 197 judges the operations against literal goldens, refuses
  the eleven kind, scale and refinement violations, runs twenty-three mutants of
  the module, and checks that no compiler module imports it.
- **Chosen shape:** Shape A with the affine kind index, the design's §5 call
  and §7 form (`docs/arcs/parts/display-calculus-R10.md:285-290`, `:454-472`),
  ruled at `records/author-calls.md:815`. The bodies are probe 10's
  (`records/probes/session-74287982-r10b.tar.xz`, `r10b/hdr.inc`) with `b2i`
  written inline (§2). This SPEC does not re-argue the shape.
- **Non-goals:** no coordinate times a coordinate, no area, no product scale, no
  divide by a coordinate (`R11`, `checker-core/CK69`, design §7 questions 6 and
  19). No exact rescale with no rounding in its name (`enforcement/N93`). No
  record whose field names `fpos` or `fdisp` (`checker-core/CK70`, §2). No
  compiler source, no extern, no `TIFn`, no fixpoint.
- **Prior art.** The denominator as a parameter is `FD-34`'s three projects,
  FreeType `FT_PAD_FLOOR( x, n )`, cairo `CAIRO_FIXED_FRAC_BITS` and Blink
  `FixedPoint<fractional_bits, Storage>` (`records/findings.md:527`). The kind
  discipline is `FD-252`'s mp-units, euclid, Unitful and Boost.Units survey
  (`records/findings.md:6986`): a position plus a position and a scaled position
  are refused, a narrowing names its rounding. The tie rule is FreeType's
  corrected `ROUND_F26DOT6` (`FTCALC:468`) generalised to odd `d`, against the
  naive form whose asymmetry Pango publishes (`FD-34`). The gate's form is the
  tree's own for a pure prelude module with a native judge: `E350`'s
  `tools/test/route.sh` and `prog/gate-route.chiral`. No source outside the two
  `FD` rows is leaned on, so no research is owed.

## 2. What the code forces

The design chose a shape against structural outlines. This is where the live
files push back.

Measured 2026-11-22 on shredtower through `tools/contain/remote.sh -n e409spec`
at HEAD `a170c33b`, `bin/chirality-bin` 2,302,356 B, nothing compiled on the VM.
The draft module sat in an overlay root searched first
(`chirality_blob_file "<overlay>:lib:prog"`), with two mutant overlays beside
it. A second run at HEAD `bb113bcb` put every mutant of §4 but M22 and M23
through the samples of Step 3, so §4's red sets M1 to M21 are measured and not
derived. Sources, runners and results are archived at
`records/probes/session-74287982-e409spec.tar.xz`: the first run under
`e409spec/` (`results.txt`), the second under `e409spec/mut/` (`sum.sh`,
`results.txt`). In that second run `heap` failed to parse under every set and
was re-run on the base set alone after a paren fix. The SPEC audit re-ran the
same archived runner at HEAD `9498177b` (`remote.sh -n e409audit`; its script and output archived at `records/probes/session-74287982-e409audit.tar.xz`): every base
line and every red set M1 to M21 reproduced, `heap` printed its base line under
every mutant, M22 (the import edit of §4) moved no sample, and the compiler's
closure held 68 `end-module` keys with no `prelude/fixed` on the base and 69 with
it under M23. All 23 red sets are measured.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/prelude/fixed.chiral`, new | probe 10's one-file module carries over as a separate module | The draft module, imported by a root, compiles and the forty checks hold (`ops`, exit 42); every refusal of probe 10 reproduces across the module boundary (`x1`, `x2`, `x10` `load: type mismatch`; `x7` `load: cannot prove refinement`). The resolver concatenates a root's closure into one blob (`bin/chirality-resolve.sh:248-257`), so the boundary changes nothing the kernel sees | agrees |
| module header | a prelude module | `(module prelude/<name> (cat A) (alt upper))` after the imports, as `lib/prelude/route.chiral:17-19` and `lib/prelude/map.chiral:10-17`. Nothing registers a module: the key is the path (`MAP.md:54-64`) | agrees |
| `b2i` | §5 question 5: the module writes the `Bool` case inline | `b2i` is a top-level def at `lib/protocol/grid.chiral:55`, `:64`, and top-level names collide across a blob (`prog/samples/e200-coverage-composite.prog:20-22`, E154). Probe 10 defined its own `b2i`, which a root importing both modules would refuse. The draft writes `(case (<i v 0) (true 1) (false 0))` in `fix-round` and the same over `p` in `fix-rescale-round`, and measured right | constrains: no `b2i` def in the module |
| names `Fix`, `fix`, `Affine`, `fpos`, `fdisp`, `fix-*` | free | A grep for each as a `def`, `declare`, `extern`, `data` or `porttype` head over `lib/`, `prog/` and `tools/test/samples/` returns none. `fix` occurs once as a field name, `prog/gate-registration.chiral:997`, a judge that never imports this module | agrees |
| the consumer's record | §5 question 9: a sprite row at a fractional y | A record field naming `(Fix fpos 64)` across the module boundary is refused `load: data-group: unknown name fpos` (`t5_field_lit`), the gap `checker-core/CK70` homes (`docs/arcs/checker-core-arc.md:688`), and a literal index does not avoid it. The root carries positions as arguments and results, never as fields | constrains the root |
| `fix-divmod`'s result | `(Pair (Fix fdisp d) (Fix fdisp d))` (design `:540`) | `Pair` at `lib/prelude/prelude.chiral:20-21`; measured in `ops` checks 36 to 39 | agrees |
| the denominator refinement | design §5 question 12 | `x11`, a signature naming `(Fix fpos 0)`, is refused `load: cannot prove refinement`; with the data's `(refine I64 (> 0))` replaced by `I64` (overlay `ovm7`) `x11` compiles and runs while `ops`, the root and every other refusal are unchanged, so the refinement on the index is the one seat that refuses it | agrees, and gives mutant M21 a measured red set |
| the tie rule | design §5 question 5 | With `fix-round`'s body replaced by the naive `(/ (+ v (/ d 2)) d)` (overlay `ovm1`), `ops` fails at its first check and the root's `p3` (y = -32/64) draws on row 0 where the rule leaves the frame untouched | agrees, and gives M1 its consumer row |
| `brepeat`, `bover`, `cover`, `pix`, `pack-u16`, `put` | built | `lib/prelude/prelude.chiral:100`, `:103`, `:128-130`; `lib/ports/stdio.port:11`. The draft root compiles and prints the four lines §4 pins | agrees |
| the compiler closure | design §5 question 10: no compiler module imports the new module | `prog/compiler.prog`'s blob lists each module as `(end-module "<key>")` (`bin/chirality-resolve.sh:257`); nothing imports `prelude/fixed` today because it does not exist. Row F2 holds the claim | agrees |
| the build rule | no fixpoint | The module and the root are leaves: `docs/definitions/working-discipline.md:23` scopes generations to the compiler's own sources, and `:72` gives everything else no ceremony | agrees |
| Phase 7 | compiles the new root | it sweeps every `compile-main` under `lib/` and `prog/` (`tools/test/run-tests.sh:184`) and skips only `*_reject_*` (`:188`), so the root is compiled with no edit there. Samples under `tools/test/samples/e409/` are outside that sweep, and none is named `*_reject_*`, so Phase 12 does not judge them twice | agrees |
| the refusal samples | design `:407`: the refusals as `*_reject_*` fixtures | a `*_reject_*` fixture is judged by Phase 12 alone, against the tracked lib and its header's exit (`tools/test/test-floor.sh:15-17`, `:110`), so no mutant of this module would reach it. The refusals are judged in Phase 197 under every mutant, named without `_reject_` | departs in the gate's form only; the shape is the design's |
| the phase number | design `:407`: the SPEC takes the number | `run_phase` lines reach 191 (`tools/test/run-tests.sh:445`); SPECs claim through 196 (`E216` 195, `E399` 196); 197 matches nothing under `docs/`, `records/`, `tools/test/` or the queue | Phase 197 claimed |

- **Constraints carried into §3:** no `b2i` def (the case inline); the root
  keeps positions out of record fields; each def on one line, so every mutant
  needle in §4 matches once; samples carry their own five helpers since a
  sample root cannot be imported.
- **Refusals:** none. The code admits Shape A with the kind index as the
  design states it.
- **Not measured, and where it goes.** Design §5 question 13 leaves the
  instruction count at a `w` seat to the SPEC. Neither requirement this element
  serves (arc requirements 1 and 6, `docs/arcs/display-calculus-arc.md:131-138`,
  `:173`) depends on it; the representation half is measured (probe 8) and held
  by row H1. The count is the edge question of `docs/arcs/geometry-arc.md:78`,
  so `geometry/GE10`'s design owns it.

## 3. Change plan (ordered, commit-sized)

Every build and run below happens on shredtower through
`tools/contain/remote.sh` (`-w` for the uncommitted tree), never on the VM
(`tools/contain/remote.sh:6-8`).

### Step 0: the base check and the probes (writes nothing in the tree)

- **Change:** at the build's HEAD confirm `lib/prelude/fixed.chiral`,
  `prog/samples/e409-fixed-sprite.prog`, `tools/test/samples/e409/`,
  `prog/gate-fixed-point.chiral` and `tools/test/fixed-point.sh` absent; re-run
  §2's name grep (every name of Steps 1 to 4, `e409-`, `gfp-`) and the phase grep
  for 197. Then run the archived runner over the archived sources
  (`records/probes/session-74287982-e409spec.tar.xz`: `bash e409spec/mut/sum.sh
  e409spec/mut`) and compare with `e409spec/mut/results.txt` (its `heap` line
  is the re-run's). Any miss or difference stops the run and returns to the
  session with the text.
- **Size:** none in the tree.

### Step 1: the module (one commit)

- **Target:** `lib/prelude/fixed.chiral`, new.
- **Change:** this text, the defs exactly as written, one per line, since §4's
  needles are taken from them. The header may grow; the code lines may not
  change without the needles moving with them.

```
; fixed.chiral -- the fixed-point coordinate (E409): the denominator and the
; affine kind ride the type.
; SPEC docs/elements/specs/E409-fixed-point-coordinate-denominator-affine-SPEC.md,
; design docs/arcs/parts/display-calculus-R10.md §7, ruled
; records/author-calls.md:815.
;
; (Fix k d) is a numerator counting units of 1/d. k says what it measures:
; fpos a position from the origin of its space, fdisp a displacement, the
; difference of two positions. d is refined (> 0), so (Fix k 0) and (Fix k -64)
; are unconstructible. Two denominators have no sum, and a position plus a
; position, a scaled, negated or divided position, and a comparison across
; kinds are refused at check. Neither index occurs in the field, so a Fix is its
; numerator's word (E265).
;
; Range: at denominator d the numerator is an I64, so a coordinate spans
; +-(2^63 - 1)/d whole units. Past an operation's bound below the result wraps
; and nothing here checks it.
;
;   operation          kinds              rounding                   exact when
;   fix-of-int         either             none                       |n|*d < 2^63
;   fix-floor          either             toward minus infinity      always
;   fix-round          either             nearest, ties away from 0  |v| + d/2 < 2^63
;   fix-rescale-floor  either             toward minus infinity      |v|*d2 < 2^63
;   fix-rescale-round  either             nearest, ties away from 0  |v|*d2 + d1/2 < 2^63
;   fix-lt le eq       either, one kind   none                       always
;   fix-min max        either, one kind   none                       always
;   fix-add sub        displacement       none                       |x +- y| < 2^63
;   fix-neg            displacement       none                       v > -2^63
;   fix-scale          displacement, I64  none                       |v*n| < 2^63
;   fix-divmod         displacement, n>0  quotient floored, the      always: v = q*n + r,
;                                         remainder what it drops    0 <= r < n
;   fix-padd           pos + disp -> pos  none                       |x + y| < 2^63
;   fix-psub           pos - pos -> disp  none                       |x - y| < 2^63
;
; fix-floor is one / because chirality division is Euclidean
; (lib/lowering/x64/mach.chiral:168-170). fix-round adds d/2 - 1 below zero at
; even d, FreeType's corrected ROUND_F26DOT6, and (d-1)/2 at odd d. A rescale
; rounds nothing when d1 divides d2; no refinement can say so yet
; (enforcement/N93), so both rescales name a rounding. No coordinate times a
; coordinate: an area is its own type (display-calculus/R11).
;
; Limits. The constructor fix is the numerator's raw entry and exit and an
; importer can build either kind with it; keeping it here is enforcement/N54. A
; data field cannot name fpos or fdisp (checker-core/CK70), so fix-divmod
; answers the prelude's Pair.
;
; Pure, category A, no extern, no porttype, no import but prelude/prelude, and
; no compiler module imports it (Phase 197 row F2), so it owes no fixpoint.

(import "prelude/prelude")

(module prelude/fixed (cat A) (alt upper))

(data Affine () (fpos) (fdisp))
(data Fix ((k Affine) (d (refine I64 (> 0)))) (fix (v I64)))

(def fix-of-int (-> (0 k Affine) (w d (refine I64 (> 0))) I64 (Fix k d)) (lam (k d n) (fix (* n d))))
(def fix-floor (-> (0 k Affine) (w d (refine I64 (> 0))) (Fix k d) I64) (lam (k d x) (case x ((fix v) (/ v d)))))
(def fix-round (-> (0 k Affine) (w d (refine I64 (> 0))) (Fix k d) I64) (lam (k d x) (case x ((fix v) (/ (+ v (/ (- d (case (<i v 0) (true 1) (false 0))) 2)) d)))))
(def fix-rescale-floor (-> (0 k Affine) (w d1 (refine I64 (> 0))) (w d2 (refine I64 (> 0))) (Fix k d1) (Fix k d2)) (lam (k d1 d2 x) (case x ((fix v) (fix (/ (* v d2) d1))))))
(def fix-rescale-round (-> (0 k Affine) (w d1 (refine I64 (> 0))) (w d2 (refine I64 (> 0))) (Fix k d1) (Fix k d2)) (lam (k d1 d2 x) (case x ((fix v) (let (p (* v d2)) (fix (/ (+ p (/ (- d1 (case (<i p 0) (true 1) (false 0))) 2)) d1)))))))
(def fix-lt (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) Bool) (lam (k d a b) (case a ((fix x) (case b ((fix y) (<i x y)))))))
(def fix-le (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) Bool) (lam (k d a b) (case a ((fix x) (case b ((fix y) (<=i x y)))))))
(def fix-eq (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) Bool) (lam (k d a b) (case a ((fix x) (case b ((fix y) (=i x y)))))))
(def fix-min (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) (Fix k d)) (lam (k d a b) (case a ((fix x) (case b ((fix y) (case (<=i x y) (true (fix x)) (false (fix y)))))))))
(def fix-max (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) (Fix k d)) (lam (k d a b) (case a ((fix x) (case b ((fix y) (case (<=i x y) (true (fix y)) (false (fix x)))))))))
(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp d) (Fix fdisp d)) (lam (d a b) (case a ((fix x) (case b ((fix y) (fix (+ x y))))))))
(def fix-sub (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp d) (Fix fdisp d)) (lam (d a b) (case a ((fix x) (case b ((fix y) (fix (- x y))))))))
(def fix-neg (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp d)) (lam (d a) (case a ((fix x) (fix (- 0 x))))))
(def fix-scale (-> (0 d (refine I64 (> 0))) (Fix fdisp d) I64 (Fix fdisp d)) (lam (d a n) (case a ((fix x) (fix (* x n))))))
(def fix-divmod (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (refine I64 (> 0)) (Pair (Fix fdisp d) (Fix fdisp d))) (lam (d a n) (case a ((fix x) (pair (fix (/ x n)) (fix (% x n)))))))
(def fix-padd (-> (0 d (refine I64 (> 0))) (Fix fpos d) (Fix fdisp d) (Fix fpos d)) (lam (d a b) (case a ((fix x) (case b ((fix y) (fix (+ x y))))))))
(def fix-psub (-> (0 d (refine I64 (> 0))) (Fix fpos d) (Fix fpos d) (Fix fdisp d)) (lam (d a b) (case a ((fix x) (case b ((fix y) (fix (- x y))))))))
```

- **Size:** M, about 75 lines, against the design's ~130 (`:405`): the
  seventeen bodies are probe 10's one-liners.

### Step 2: the consumer root (one commit with Step 1)

- **Target:** `prog/samples/e409-fixed-sprite.prog`, new.
- **Change:** the archived draft `e409spec/s/sprite.prog`, with a header
  stating what it is, as `prog/samples/e200-coverage-composite.prog:1-22` does:
  it asserts nothing and exits 0, and Phase 197 recomputes every line; it imports
  `prelude/prelude`, `prelude/fixed` and `ports/stdio` only. Its shape: a frame
  of four rows of two pixels, every row `(brepeat B 2)` with `B` the quad
  `10 20 30 40`; the row whose index equals the placed row is instead
  `(bover row (cover (pack-u16 255)) (pix C))` with `C` the opaque quad
  `200 100 50 255`, so pixel 0 is replaced exactly and pixel 1 kept (coverage
  255 and 0, `E200`'s G3 extremes, `tools/test/span-over.sh:36-38`). A
  position is `(fix-padd 64 (fix-of-int fpos 64 whole) (e409-disp num))`,
  `e409-disp` the one site that writes `(Fix fdisp 64)` from a raw numerator.
  The row is `(fix-round fpos 64 p)`. The frame walks row indices 0 to 3 and
  compares each with the row, so a row outside the frame draws nothing and no
  coordinate becomes an index or an offset (the CWE 190 seat of design §5
  question 14 does not arise). Inputs arrive at runtime as `(+ z …)`, `z`
  being `(- n n)`. It prints four lines, `p<i> <numerator> <row>` and the
  frame's 32 bytes in decimal, for (whole, num) = (1, 95), (1, 96), (0, -32),
  (0, 32).
- **Size:** S, about 45 lines with the header.

> Steps 1 and 2 are leaves: nothing in the compiler's closure imports
> `prelude/fixed` (row F2), so they are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.
> The stage changes `lib/`, `prog/` and `tools/` and runs the suite, so it runs
> as the one gate stage live (`docs/decisions/decision-dispatch-cadence.md:56-60`).

### Step 3: the samples

- **Target:** `tools/test/samples/e409/`, new, eighteen files: the archive's
  `e409spec/mut/s/` drafts, renamed as below, each with a two-line header
  naming its rows. Each imports `prelude/prelude` and `prelude/fixed`, and each
  but `heap` carries the helpers `un`, `mkp`, `mkd`, `qof`, `rof` as
  `r10b/hdr.inc` writes them. The printing samples import `ports/stdio`, take every input at
  runtime as `(+ z …)`, print one line per row, `o<k> <value>` (a `Bool` as
  `true` or `false`), then `end`, and exit 0. `k` keeps probe 10's check
  number, so a row traces to `r10b/t1_all_ops.prog`; checks 13 and 14 were the
  superseded form and are not carried.

  | file | rows | calls (probe 10 checks, same arguments) |
  |---|---|---|
  | `round.prog` | O1-O12, O15-O24 | `fix-round` at 64, 1, 3, 60; `fix-floor`; `fix-of-int`; both rescales |
  | `cmp.prog` | O25-O29 | `fix-lt`, `fix-le`, `fix-eq`, `fix-min`, `fix-max` |
  | `disp.prog` | O30-O33, O36-O39 | `fix-add`, `fix-sub`, `fix-neg`, `fix-scale`, `fix-divmod` |
  | `affine.prog` | O34, O35, O40 | `fix-padd`, `fix-psub` at 64 and at 1 |
  | `heap.prog` | H1 | `r1_list_w.prog`'s shape (`tools/test/samples/e265/r1_list_w.prog:19-25`): a `(List (Fix fpos 1))`, a `(List (Fix fdisp 64))` and a `(List I64)` of 1,000 elements, the two `Fix` lists built through the raw constructor at a typed seat (no `fix-of-int`), each built and summed with `heap-allocated` (`lib/ports/process.port:36`) read around it, so it also imports `ports/process` and carries its own builders in place of the five helpers; prints `h1 <a> <b> <c> <s1> <s2> <s3>`, then `end`. The archived draft prints no `end`, so the build adds that line; without it the judge reds H1 on the base set |
  | `x01-pos-plus-pos.prog` … `x10-psub-as-pos.prog` | X1-X10 | probe 10's `x1` to `x10` `compile-main` lines, unchanged |
  | `x11-den-zero.prog` | X11 | the archive's `s/x11_den_zero.prog` |
  | `t2-count-guarded.prog`, `t3-count-unguarded.prog` | T2, T3 | probe 10's `t2` and `t3` |

  The refusing samples are not named `*_reject_*`: they are judged here, under
  every mutant, and Phase 12 would judge them a second time against the
  tracked lib only.
- **Size:** M, about 230 lines over eighteen files.

### Step 4: the judge

- **Target:** `prog/gate-fixed-point.chiral`, new.
- **Change:** a raw entry module, entry `gate-fixed-point-main`, the form of
  `prog/gate-route.chiral`: imports `prelude/prelude`, `prelude/list`,
  `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`,
  `evidence/gate-judge`; not `prelude/fixed` and no `typing/` module; no
  `extern` or `porttype`. Names prefixed `gfp-`. Its header lists inputs, rows
  and mutants (`prog/gate-route.chiral:1-41`). Inputs on stdin: `cc <path>`,
  `scratch <dir>`, `set base <dir>`, `mut <M> <dir>` for M1 to M23, `mode full`.
  A set directory holds each sample's blob (`<name>.blob`, the root's as
  `sprite.blob`), `fixed.chiral` (the module source the set was resolved over)
  and `closure.txt` (the `end-module` keys of `prog/compiler.prog`'s blob under
  that set's lib, one per line). Each blob compiles as a child through
  `gj-run-argv` with `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"'`
  (`prog/gate-route.chiral:19-22`, `:128`), and a printing sample's ELF runs as
  a child. Every golden of §4 is a literal; the judge computes none. The base
  set must read every row ok. Under `mode full` each `mut` set is first checked
  to hold a `fixed.chiral` or `closure.txt` different from the base set's (equal
  reads that mutant red as unapplied), then judged by the same row functions,
  its whole red set compared with §4's table. A printing sample that fails to
  compile, exits non-zero, or prints no `end` reds each of its rows. The judge
  prints one line per row and per mutant and exits 0 only when every row is ok
  and every red set matches.
- **Size:** L, about 300 lines.

### Step 5: the front end

- **Target:** `tools/test/fixed-point.sh`, new.
- **Change:** the header and body of `tools/test/route.sh`: it judges nothing.
  `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-fixed-point.chiral"` on one line. A `set_of LIB DIR`
  resolves each sample and the root with `chirality_blob_file "$lib:$REPO/prog"`,
  copies `$lib/prelude/fixed.chiral`, and writes `closure.txt` from
  `( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" prog/compiler.prog )`
  filtered to its `(end-module "<key>")` lines, the form of
  `tools/test/closure-dispatch.sh:133`. The key form
  `chirality_blob … prog/compiler` is refused `no module 'prog/compiler'`,
  since `.prog` is no import extension (`bin/chirality-resolve.sh:65`), and
  would leave `closure.txt` empty and F2 red on the base set (measured at
  `9498177b`). The base set resolves over `$REPO/lib`. A
  `mutant LABEL FILE NEEDLE REPL …` helper copies `lib/` to a scratch
  directory (refusing a symlink) and applies each edit to FILE (default
  `prelude/fixed.chiral`) with `route.sh`'s `edit` (`tools/test/route.sh:46-54`:
  refused unless the needle matches once and the file changed; a refused edit
  hands in the base set, which the judge reads red as unapplied); §4's
  mutants are its calls. The judge is built with
  `judge_build "$JUDGE" gate-fixed-point-main` (`tools/test/judge.sh:51`) and
  run last, its lines on stdin. No `timeout` and no stderr file: every deadline
  is the judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 120 lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 197 "the fixed-point coordinate: the denominator and the affine kind ride the type (E409)" fixed-point.sh`
  after the last `run_phase` line, found by name, cut against the index's copy
  (`git show :tools/test/run-tests.sh`) and staged by `git apply --cached`, the
  line also added to the working copy, so no other lane's hunk enters it
  (`E405` Step 6's procedure).
- **Size:** S, one line.

### Step 7: the ledger

- **Target:** `docs/elements/ledger.md`, the `E409` row at `:662`.
- **Change:** state `built`, naming Phase 197, its row count and its run
  mutants.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no coordinate type exists and no phase reads one; Phase 197
  is absent; Phase 7 compiles every root it compiles today.
- **Expected:** Phase 197 prints every row below ok on the base set and each
  mutant's red set exactly as pinned; Phase 7 compiles one more root,
  `prog/samples/e409-fixed-sprite.prog`, with no new failure; every other phase
  at its baseline.
- **Named phase:** Phase 197, `tools/test/fixed-point.sh`, judged by
  `prog/gate-fixed-point.chiral`.

**The goldens and where each comes from.** The `O` values are probe 10's
literal expectations (`r10b/t1_all_ops.prog`), each the design's formula worked
by hand (design §5 question 5, §7); this run re-derived every one against the
rule before reading the measurement. The `C` lines follow from the rule alone:
the row is the numerator over 64 rounded half away from zero (159 to 2, 160 to
3, -32 to -1, 32 to 1), and the drawn row's bytes are `C` then `B` because
coverage 255 over an opaque colour replaces and coverage 0 keeps. The judge
holds them as literals and computes none.

| row | sample | holds |
|---|---|---|
| O1-O12 | `round` | `fix-round`: at 64, `o1 -1` (-32), `o2 1` (32), `o3 -2` (-96), `o4 0` (-31), `o5 1` (33, a displacement); at 1, `o6 -1`, `o7 1`; at 3, `o8 0` (-1), `o9 -1` (-2), `o10 1` (2); at 60, `o11 -1` (-30), `o12 0` (-29) |
| O15-O16 | `round` | `fix-floor`: `o15 -2` (-96/64), `o16 -1` (-32/64, a displacement) |
| O17 | `round` | `fix-of-int fpos 64 3`: `o17 192` |
| O18-O19, O24 | `round` | `fix-rescale-floor`: `o18 -384` (-96, 64 to 256), `o19 -1` (-1, 256 to 64), `o24 60` (64, 64 to 60) |
| O20-O23 | `round` | `fix-rescale-round`: `o20 0` (-1, 256 to 64), `o21 -1` (-2), `o22 1` (2), `o23 -1` (-32, 64 to 1) |
| O25-O29 | `cmp` | `o25 true` (lt), `o26 true` (le at equal), `o27 true` (eq), `o28 -3` (min), `o29 7` (max) |
| O30-O33 | `disp` | `o30 42` (add), `o31 38` (sub), `o32 -40` (neg), `o33 21` (scale by 3) |
| O36-O39 | `disp` | `fix-divmod`: `o36 -4`, `o37 1` (-7 by 2), `o38 2`, `o39 1` (7 by 3): `v = q·n + r`, `0 ≤ r < n` |
| O34, O35, O40 | `affine` | `o34 42` (padd 40 + 2), `o35 2` (psub 10 - 8), `o40 5` (psub at d = 1) |
| each printing sample | all five | compiles to a non-empty ELF, exits 0, stderr empty, last line `end` |
| C1-C4 | the root | `p1 159 2`, `p2 160 3`, `p3 -32 -1`, `p4 32 1`, each followed by the 32 frame bytes: the four rows `10 20 30 40 10 20 30 40`, except the placed row, which reads `200 100 50 255 10 20 30 40`; `p3`'s frame has no placed row |
| H1 | `heap` | `h1 a b c s1 s2 s3` with `a = b = c` and `s1 = s2 = s3 = 500500`. No count is pinned: the claim is that neither index adds a word (`E265`) |
| X1-X6, X8-X10 | `x01` … `x10` | refused: no non-empty ELF, last stderr line `load: type mismatch`. Position plus position through `fix-padd` (X1), `fix-add` over positions (X2), scaled (X3), negated (X4) and divided (X6) positions, a comparison across kinds (X5), a mixed-scale add (X8), `fix-psub` from a displacement (X9), its result taken as a position (X10). Their twins are the `O` rows over the same calls rightly kinded |
| X7, X11, T3 | `x07`, `x11`, `t3` | refused, last stderr line `load: cannot prove refinement`: a divide by the literal 0, a signature naming `(Fix fpos 0)`, a runtime count with no guard |
| T2 | `t2` | the same count under `(case (<i 0 k) …)` compiles and exits 42 (E10's occurrence typing, `lib/typing/refine.chiral:134`) |
| F1 | the set's `fixed.chiral` | among its non-comment lines exactly one opens `(import`, and it is `(import "prelude/prelude")`; none opens `(extern` or `(porttype`; none holds `F64`, `F32` or `float` (arc requirement 6, `docs/arcs/display-calculus-arc.md:173`) |
| F2 | the set's `closure.txt` | non-empty, and no line is `prelude/fixed`: no module of the compiler's closure imports the element, which is why it owes no fixpoint (design §5 question 10) |

**The mutants**, each an edit of `lib/prelude/fixed.chiral` in a scratch lib
unless named otherwise, each needle matching once in Step 1's text. M1 to M21
were run at `bb113bcb` over the drafts (§2) and their red sets are read, not
derived; the audit's re-run at `9498177b` reproduced them with `heap` under
each. M22 and M23 move only what the front end hands the judge: under M22 no
sample moved and the module holds two non-comment `(import` lines, and under
M23 the compiler's closure names `prelude/fixed` (§2). `D` is O30-O33 and O36-O39; `A` is O34, O35
and O40; `G` is O25-O29. A sample that no longer loads reds all its rows.

| # | edit (needle → replacement) | breaks | red set |
|---|---|---|---|
| M1 | `(/ (+ v (/ (- d (case (<i v 0) (true 1) (false 0))) 2)) d)` → `(/ (+ v (/ d 2)) d)` | the tie rule: the naive form Pango publishes | O1 (`0`), O3 (`-1`), O11 (`0`), C3 (`p3 -32 0`, row 0 drawn) |
| M2 | same needle → `(/ (+ v (- (/ d 2) (case (<i v 0) (true 1) (false 0)))) d)` | the form before the odd-`d` correction (design §5 question 5) | O6 (`-2`), O8 (`-1`) |
| M3 | same needle → `(/ v d)` | rounding replaced by the floor | O2, O4, O5, O8, O10, O12, C2 (`p2 160 2`), C4 (`p4 32 0`) |
| M4 | `((fix v) (/ v d))` → `((fix v) (/ (+ v (- d 1)) d))` | the floor rounds up | O15 (`-1`), O16 (`0`) |
| M5 | `(fix (* n d))` → `(fix n)` | whole units taken as numerators | O17 (`3`), C1 (`p1 96 2`), C2 (`p2 97 2`) |
| M6 | `(fix (/ (* v d2) d1))` → `(fix (/ (* v d1) d2))` | the rescale inverted | O18 (`-24`), O19 (`-4`), O24 (`68`) |
| M7 | `(fix (/ (+ p (/ (- d1 (case (<i p 0) (true 1) (false 0))) 2)) d1))` → `(fix (/ p d1))` | the rounding rescale floors | O20 (`-1`), O22 (`0`) |
| M8 | `(def fix-lt (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) Bool)` → the same with `(Fix fdisp d)` second | a comparison across kinds | X5 (compiles, exits 42), G (`cmp` refused) |
| M9 | `(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp d)` → the same over `(Fix fpos d) (Fix fpos d)` | positions added | X2, D |
| M10 | same needle → `(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp 256)` | the second scale apart from the first | X8, D |
| M11 | `(def fix-neg (-> (0 d (refine I64 (> 0))) (Fix fdisp d)` → `(Fix fpos d)` in that seat | a position negated | X4 (compiles), D |
| M12 | `(def fix-scale (-> (0 d (refine I64 (> 0))) (Fix fdisp d)` → `(Fix fpos d)` in that seat | a position scaled | X3, D |
| M13 | `(def fix-divmod (-> (0 d (refine I64 (> 0))) (Fix fdisp d)` → `(Fix fpos d)` in that seat | a position divided | X6, D, T2, X7 and T3 (each now `load: type mismatch`, the first argument refused before the count) |
| M14 | `(Fix fdisp d) (refine I64 (> 0)) (Pair` → `(Fix fdisp d) I64 (Pair` | the count unrefined: a divide by zero constructible | X7 (compiles; its ELF traps), T3 |
| M15 | same needle → `(Fix fdisp d) (refine I64 (> 1)) (Pair` | the count's bound past what the guard proves | T2 |
| M16 | `(fix (/ x n))` → `(fix (/ (+ x (- n 1)) n))` | the quotient rounds up | O36 (`-3`), O38 (`3`) |
| M17 | `(fix (% x n))` → `(fix 0)` | the remainder dropped | O37, O39 (`0`) |
| M18 | `(Fix fpos d) (Fix fdisp d) (Fix fpos d))` → `(Fix fpos d) (Fix fpos d) (Fix fpos d))` | position plus position | X1, A, C1-C4 (the root refused) |
| M19 | `(Fix fpos d) (Fix fpos d) (Fix fdisp d))` → `(Fix fpos d) (Fix fpos d) (Fix fpos d))` | a difference typed a position | X10, A |
| M20 | same needle → `(Fix fdisp d) (Fix fpos d) (Fix fdisp d))` | a displacement minus a position | X9, A |
| M21 | `(data Fix ((k Affine) (d (refine I64 (> 0)))) (fix (v I64)))` → `(data Fix ((k Affine) (d I64)) (fix (v I64)))` | a denominator of 0 constructible | X11 |
| M22 | `(import "prelude/prelude")` → that line, a newline, `(import "prelude/list")` | the module's one import | F1 |
| M23 | in `lowering/compile-front.chiral`, `(import "surface/parse")` → that line, a newline, `(import "prelude/fixed")` | the element in the compiler's closure | F2 |

- **Mutant:** M1 to M23, each run by the front end and judged by its pinned
  red set. Every row but H1 is reddened by a mutant aimed at it. **H1 has no
  mutant, declared:** a module edit that adds a word to `Fix` changes its
  constructor's arity or its case arms and refuses every sample, so no edit
  moves H1 alone; the transparent rule it rests on is `E265`'s and Phase 90
  mutates it. Under `records/author-calls.md:549` H1 reads gated and unproven.
- **Done when:** Phase 197 prints every row of the table ok on the base set and
  every mutant's red set exactly as pinned, and Phase 7 compiles
  `prog/samples/e409-fixed-sprite.prog` with every other phase at its baseline.

## 5. Residue and links

- **Deliberately unbuilt:**

  | residue | owner | state |
  |---|---|---|
  | a data field naming `fpos` or `fdisp`. Measured here across the module boundary with a literal index, `(spr (y (Fix fpos 64)))`: `load: data-group: unknown name fpos` (`t5_field_lit`). `geometry/GE1`'s `(Box d)`, a position origin `(Fix fpos d)` and an extent `(Fix fdisp d)` as fields (`docs/arcs/geometry-arc.md:114`), is refused today as written; a record generic in `k` loads (probe 10, `t4`) | `checker-core/CK70` (`docs/arcs/checker-core-arc.md:688`); `GE1`'s design picks between waiting on it and the `t4` form | rostered, `unminted` |
  | a coordinate times a coordinate, the area, a product scale | `display-calculus/R11`; `checker-core/CK69` (`:687`) | rostered, `unminted` |
  | an exact rescale with no rounding in its name | `enforcement/N93` (`docs/arcs/enforcement-arc.md:1700`) | rostered, `unminted` |
  | the raw constructor `fix` builds either kind from any numerator in an importer | `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`), the row that keeps a type's constructors in its module; the design keeps the raw entry on purpose (`:517-523`) | rostered |
  | the 128-by-64 divide a full-range product at a non-power-of-two denominator needs | `R11`'s design, then a `lowering-and-emit` row or an `FD` row (design `:425`) | unrostered, owed by `R11` |
  | the instruction count at a `w` seat | `geometry/GE10`'s design (`docs/arcs/geometry-arc.md:78`, `:123`) | unmeasured |
  | `docs/decisions/decision-display-numerics.md:27-28` counts the `Op` sum as fifteen; `docs/banks/render.md:329` predates this arc's raster rows | a `doc-audit` run on each (design `:426-427`) | unscheduled |

- **Follow-on:** `geometry/GE1`, `GE2`, `GE4`, `GE10`, `GE12` consume the type
  (`docs/arcs/geometry-arc.md:114-125`); `display-calculus/R11` and `R13`
  consume it on this arc. The next pipeline step is the SPEC-level
  `pipeline-audit` of this file, then the build.
- **Related:** [[arcs/parts/display-calculus-R10]], [[arcs/display-calculus-arc]],
  [[arcs/geometry-arc]], [[decisions/decision-display-numerics]],
  [[decisions/decision-primitive-with-consumer]], [[definitions/working-discipline]],
  [[records/author-calls]] `:815`, `records/findings.md` FD-34, FD-252,
  `E350` (the gate form), `E200` (`bover`), `E265` (the one-word rule), `E243`
  (a literal index lowers).

⚑ 2026-11-22, the build. §2 and §4's "every other phase at its baseline"
missed Phase 74 (`E277`, `prog/gate-dep-seat.chiral`): its census counts every
`1` or `w` binder named later in its arrow across `lib` and `prog`, and the five
operations at either kind add seven (`fix-of-int.d`, `fix-floor.d`,
`fix-round.d`, `fix-rescale-floor.d1` and `.d2`, `fix-rescale-round.d1` and
`.d2`). The build accounts them in `E277`'s gate as C13 to C19, MK4's red set
gaining C14, C15, C16 and C18 (`E277`'s SPEC, census amendment 2026-11-22).
Phase 74 reads 48/0.
