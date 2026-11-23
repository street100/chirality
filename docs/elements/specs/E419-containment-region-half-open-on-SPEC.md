---
element: E419
slug: containment-region-half-open-on
title: "**Containment in a region: half-open on the far edges, exact for every box and point the checker admits**"
design: arcs/parts/geometry-GE2.md
status: audited
updated: 2026-11-23
---

# E419 SPEC: **Containment in a region: half-open on the far edges, exact for every box and point the checker admits**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/geometry-GE2.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/prelude/box.chiral` holds `axis-contains` and
  `box-contains` beside E418's operations, and Phase 207 judges them. It checks
  4 sweeps against a reference that lists a box's points, 4 rows of requirement
  1's law, 13 rows at the word's ends and 1 heap reading. It refuses 6 kind and
  denominator misuses, and it runs sixteen mutants. Phase 206 stays green over
  the grown module.
- **Chosen shape:** Shape B, the difference form, typed at the point set, two
  positions per call, answering `Bool`, its own element
  (`docs/arcs/parts/geometry-GE2.md:164-183`, §5 at `:216-221`, rows 1 to 5 and
  8 to 12 at `:225-236`). Per axis `x <= p`, then `q = p - x` on the numerators,
  then `0 <= q < w`. This SPEC does not re-argue the shape.
- **Base.** E418 is being built now, in its own worktree, against
  `docs/elements/specs/E418-region-value-box-generic-origins-SPEC.md` (audited).
  This SPEC is written against that SPEC's Step 1 text. That text is
  byte-identical to the module in the build's worktree, read 2026-11-23. Step 0
  re-checks the landed module before anything is written.
- **What lands with E419, and its consumer.** The two definitions, a header
  paragraph, the gate, and nothing else. E419 is E418's first consumer. It reads
  `Box`'s fields and `Extent`'s numerator, and it takes no guarantee from
  `box-at`. E419's own consumers are rows of the geometry arc, all `unminted`.
  `geometry/GE5`'s hit query branches on `box-contains`. `geometry/GE6`'s gate
  may use it as its exact-cover oracle (design row 12). `GE4`'s splits along one
  axis and their cover check in `GE6` take `axis-contains` (row 10). `GE10`'s
  grid validates a cell before its index (`docs/arcs/geometry-arc.md:117-123`).
  The catalog row names them, which is the consumer
  `docs/decisions/decision-primitive-with-consumer.md` asks of a primitive
  (`:100-102`: the answer to a primitive with no consumer is to name one). No
  consumer root lands here, for E418's reason (its §1). A root that hit-tests a
  tree would settle in a sample what `GE5`'s design owns: the point carrier
  (row 8) and the rescale (row 6). A root that takes a grid index would settle
  `GE10`'s floor (row 7).
- **Non-goals:** no point record (`GE5`, row 8), no offset-answering form
  (`GE10`, rows 7 and 9), no rescale inside the predicate (`GE5`, row 6), no
  placement of a relative box (`GE3`), no keeping of the raw constructors
  (`enforcement/N54`; E419 is exact without it), and no compiler source.
- **Prior art.** `FD-259` (`records/findings.md:7092`) is the design's, and
  this SPEC adds no source. Every published rectangle type read there tests
  half-open with the origin closed and holds nothing at a zero extent. Java AWT
  alone guards the far-edge sum inside the test. Before that guard it shipped
  the unguarded difference form and refused the far-edge form at
  `width = MAX_VALUE` (JDK-4394562). Mutant N3 below is that unguarded form, and
  N4 is the far-edge form. `FD-44` item 4 pins Flutter's hit test reading
  layout's size through one containment call (FLUTBOX:2957), the use `GE5`
  makes of `box-contains`. mathlib proves the one-axis law of rows L1 to L4 over
  a type with no wrap (`FD-259` item 9). No new query was run.

## 2. What the code forces

**Probe e419spec, 2026-11-23.** It ran on shredtower through
`tools/contain/remote.sh -n e419spec`, three runs. Nothing was compiled on the
VM. The module was E418's Step 1 text with this SPEC's Step 1 lines added. It
sat in an overlay root searched first (`<overlay>:lib:prog`, E418's method).
The nine draft samples of Step 2 were resolved over it, compiled with
`bin/chirality-bin` and run, under the base set and under each mutant of §4.
Each mutant was applied by E418's `edit`, which is refused unless its needle
matches once.

- Run 1, at `d6c189e0` with a 2,310,548 B binary, carried two more checks. It
  ran Phase 206 itself, using E418's front end, judge and samples snapshotted
  from the build's worktree, over the grown module and then over E418's module
  alone. It also ran Phase 74's census with the grown module tracked in the
  throwaway clone. In that run `sweep` and `heap` failed to load: a
  parenthesis count and a missing annotation, both fixed.
- Runs 2 and 3, at `f2e383c8` and `b50d046e` with 2,322,836 B (promoted by
  E406's step 2, `90c1c7ba`), ran the fixed samples. Run 3 added row X13 and
  mutants N8 and N9.
- The binary changed between runs 1 and 2. E406's step 2 added a syscall
  routine (`lib/lowering/tal/sys.chiral`, `crossing-wraps.chiral`,
  `lib/ports/sock.port`) and touched neither the checker nor the lowering of
  compares and arithmetic. The 105 `wrap` and K lines under the base set and
  the fifteen sets runs 1 and 2 share are identical across it. Run 3's binary
  is HEAD's, since no commit after `b50d046e` touches `bin/` or `lib/`. Phase
  206's 65/0 and the census were read on run 1's binary only. E418's build
  re-reads Phase 206 and the suite re-reads the census.

Sources, runners, every run's lines and the evaluator that derives each red set
are archived at `records/probes/session-74287982-e419spec.tar.xz`, under
`e419spec/`: `run.sh`, `reds.py`, `results-1.txt`, `results-2.txt`,
`results.txt` (run 3), `redsets.txt`, the three `remote-cmd*.sh`, `ov/` and
`s/`, and E418's snapshot (`e418-box.chiral`, `e418b/`). **Every value and red
set in §4 is measured in run 3.** Each golden was derived from the definitions
before the run, and `reds.py` holds them as literals.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/prelude/box.chiral`, E418's | the predicate reads `Box` and `Extent` and needs no import E418 lacks (row 11, `:235`) | The grown module loads under every sample. The two definitions destructure `(box x y w h)` and `(extent n)`, and they call no E418 operation. Its imports stay `prelude/prelude` and `prelude/fixed` (Phase 206 F1, run 1) | agrees |
| E418's needles | not named by the design | Phase 206 reads `box.chiral` and edits it by twenty-one needles, each refused unless it matches once. Each still matches once in the grown module. Phase 206 over it: **65 passed, 0 failed**, M1 to M21 each at its pinned red set, the same 65/0 as over E418's module alone (`results-1.txt`) | constrains Step 1: no line E419 adds, comment or code, may hold an E418 needle |
| the difference form | `x <= p`, then `q`, then `0 <= q < w` (row 3, `:227`; Shape B, `:164-183`) | Measured as written: S1 to S4 and L1 to L4 read zero mismatches, and the twelve rows taken from the design's probe c03 read as c03 did (X1 to X12) | agrees |
| the origin compare | the design names it first and gives it a mutant on small values (m01 openorigin) | With the sign test kept, the origin compare decides only where `x - p > 2^63`, so that `p - x` wraps positive (at `x - p = 2^63` the offset is `-2^63`, negative, and the sign refuses it). There a raw box at `x = 10, w = 2^63 - 1` and `p = -2^63 + 5` gives `q = 2^63 - 5 < w`. On `box-at`'s path no such box exists: the wrapped offset is `p - x + 2^64`, and holding it below a `w <= 2^63 - 1 - x` would need `p < -2^63 - 1`. With the origin compare dropped and the sign kept (N8), the gate reds X13 alone. With both dropped (N9), it reds CWE-839's class, a range compared with no minimum | constrains: row X13 and mutants N8 and N9, beyond the design's c03 rows |
| one denominator, the point set | row 4 (`:228`) and row 5 (`:229`): c04a to c04d refused | The four refusals reproduce across the module boundary through `box-contains` (K1 to K4). Two more were added through `axis-contains`'s own seats, a point at another denominator (K5) and a displacement origin and point (K6). Each is `load: type mismatch` | constrains: K5 and K6 added, so the axis form's seats are gated as well |
| a mutant for each refusal | E418's audit routed every refusal through a seat of the module (its §2) | A loosened seat alone refuses the module, because `box-contains` hands its fields to `axis-contains`. Each of MK1 to MK6 therefore loosens one seat and re-wraps the value at the call, `(case px ((fix t) (fix t)))`, as E418's M19 did. Each turns its K row into a run that exits 42 | constrains §4: six three-edit mutants |
| what a call costs | row 14 (`:238`): by rule, measured by the SPEC | 1,000 `box-contains` calls allocate 0 B, as the control loop does (H1, `h1 0 0 428 428`). MH1 puts a `Maybe` around the offset, and that loop allocates 22,848 B | agrees, measured; H1 has a mutant |
| Phase 74's census (`E277`, `prog/gate-dep-seat.chiral:45-48`) | not named by the design | Both definitions bind `d` at `0`. With the grown module tracked, C0 reads "exactly the 19 pinned dependent seats … over 408 files", and C0a and C0b hold (`results-1.txt`; M0 reads red only because the probe cut the MK builds, as in E418's run). E419 adds no seat. `docs/decisions/decision-census-gates.md` asks for no row, no residue entry and no fixture | agrees, and constrains Step 3: the judge binds nothing at `1` or `w` |
| the compiler closure, the build rule | a leaf, built after E418's (row 11) | No compiler module imports `prelude/box` (Phase 206 F2, green in run 1). `docs/definitions/working-discipline.md:23` scopes generations to the compiler's own sources, and `:72` gives the rest no ceremony | agrees: built and run, no generation, nothing promoted |
| Phases 7 and 12 | no new root | Phase 7 sweeps `^(def compile-main` under `lib/` and `prog/` (`tools/test/run-tests.sh:184`). The judge is a raw entry module, and the samples sit under `tools/test/samples/e419/`, outside that sweep. None is named `*_reject_*` (`:188`) | agrees |
| the names | free | `axis-contains`, `box-contains` and the prefix `gbc-` occur in no tracked file under `lib/`, `prog/` or `tools/`. `tools/test/box-contain.sh`, `prog/gate-box-contain.chiral` and `tools/test/samples/e419/` are absent. `contain.sh` is avoided because `tools/contain/contain.sh` holds it | agrees |
| the roster cell | row 13 (`:237`): the cell's `fix-lt` against the far edge is rewritten after the mint | `docs/arcs/geometry-arc.md:115` already carries the ⚑ "Since E419", and `GE5`, `GE6` and `GE10` carry the floor rule (`:118`, `:119`, `:123`) | agrees; nothing here |
| the phase number | taken at build time (`records/author-calls.md:73`) | At HEAD, `run_phase` lines reach 201 (`tools/test/run-tests.sh:449`). SPECs claim 198 (`E408`), 199 (`E410`), 202 (`E414`), 203 (`E412`), 205 (`E413`) and 206 (`E418`, its Step 5, and its line already in the build's worktree). 200 and 204 are set aside (E418 SPEC §2). `Phase 207` and `run_phase 207` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/` | **Phase 207 claimed** |

- **Constraints carried into §3:**
  - Each definition on one line, so every needle matches once.
  - No E418 needle in any added line.
  - The rewrap form for MK1 to MK6.
  - Rows X13, K5 and K6 beyond the design's list.
  - No `1` or `w` binder in the judge.
  - The samples carry their own helpers, and the refusing samples are not
    named `*_reject_*`.
- **Refusals:** none. The code admits Shape B as the design states it.

## 3. Change plan (ordered, commit-sized)

Every build and run below happens on shredtower through
`tools/contain/remote.sh` (`-w` for the uncommitted tree), never on the VM.
E419's build lands after E418's, on its HEAD, one lib-touching build at a time.

### Step 0: the base check and the probe (writes nothing in the tree)

- **Change:** at the build's HEAD, which must hold E418's commit, check the
  following. Any miss stops the run, which returns to the session with the
  text.
  - **E418 landed as specified.** Its Step 1 is in `lib/prelude/box.chiral`.
    Compare the file's code lines (`grep -v '^;'`) with E418 SPEC Step 1's code
    lines: they must be identical. The data heads are
    `(data Extent ((d …)) (extent (v …)))` and
    `(data Box ((k Affine) (d …)) (box (x …) (y …) (w …) (h …)))`. The defs are
    `extent-disp`, `extent-of`, `box-at`, `box-x`, `box-y`, `box-w`, `box-h`,
    `box-far-x` and `box-far-y`.
  - **Phase 206 is green.** Its line is in `tools/test/run-tests.sh` and the
    phase reads green on the base.
  - **The new names are free.** Re-run §2's grep: `axis-contains`,
    `box-contains` and `gbc-` are absent from `lib/`, `prog/` and `tools/`. So
    are `tools/test/box-contain.sh`, `prog/gate-box-contain.chiral` and
    `tools/test/samples/e419/`.
  - **The phase number is free.** Re-run the phase grep for 207. If 207 is
    taken, use the next number that collides with nothing and say so.
  - **The probe replays.** Unpack
    `records/probes/session-74287982-e419spec.tar.xz` into a scratch directory
    `$P` outside the tree and replace `$P/e419spec/ov/prelude/box.chiral` with
    the landed module plus Step 1's lines. Then run
    `bash $P/e419spec/run.sh $P/e419spec` from the checkout root, as
    `remote-cmd3.sh` does, and `python3 $P/e419spec/reds.py <its output>`. The output must match
    `e419spec/redsets.txt` and §4's table.
- **Size:** none in the tree.

### Step 1: the module (one commit with Steps 2 to 5)

- **Target:** `lib/prelude/box.chiral`, E418's.
- **Change:** three additions, nothing of E418's removed or reworded. The text
  is `e419spec/ov/prelude/box.chiral` in the archive.
  1. Two rows at the end of the header's operation table, after the
     `box-far-x far-y` row:

     ```
     ;   axis-contains        fpos               x <= p < x + w on one axis  always
     ;   box-contains         fpos               both axes, y only if x      always
     ```

  2. A paragraph after the one that ends "past 2^63 they wrap.", before
     "Limits.":

     ```
     ; Containment (E419, SPEC
     ; docs/elements/specs/E419-containment-region-half-open-on-SPEC.md, design
     ; docs/arcs/parts/geometry-GE2.md §5) is typed at the point set: a
     ; (Box fpos d) and two (Fix fpos d) at its one denominator, so a relative box,
     ; a displacement point or a point at another denominator is refused at check.
     ; It forms no sum. On numerators it reads x <= p, then q = p - x, then
     ; 0 <= q < w. With x <= p the true offset lies in [0, 2^64): below 2^63 it is
     ; q, and at or above it q wraps negative where no extent reaches (w < 2^63),
     ; so the sign refuses it. The answer is exact for every box the checker
     ; admits, one the raw constructor built past box-at's test included, and a
     ; zero extent holds no point. A point at a finer denominator comes down by
     ; fix-rescale-floor, never by rounding (the box moves half a unit against
     ; layout) or truncation toward zero (a point in (-1, 0) lands on 0); an index
     ; taken from a contained offset by fix-floor stays below ceil(w/d). Both are
     ; the consumers' (geometry/GE5, GE10).
     ;
     ```

  3. Two definitions after `box-far-y`, exactly as written, one per line. §4's
     needles are taken from them:

     ```
     (def axis-contains (-> (0 d (refine I64 (> 0))) (Fix fpos d) (Extent d) (Fix fpos d) Bool) (lam (d o s p) (case o ((fix x) (case s ((extent n) (case p ((fix t) (case (<=i x t) (false false) (true (let (q (- t x)) (case (<=i 0 q) (false false) (true (<i q n))))))))))))))
     (def box-contains (-> (0 d (refine I64 (> 0))) (Box fpos d) (Fix fpos d) (Fix fpos d) Bool) (lam (d bx px py) (case bx ((box x y w h) (case (axis-contains d x w px) (false false) (true (axis-contains d y h py)))))))
     ```

  The header may grow further. A code line may change only if the needles of
  §4 move with it and none of E418's needles comes to match twice.
- **Size:** S, 20 lines added (2 definitions, 18 header lines), against the
  design's ~15 (`:306`).

> Step 1 is a leaf: nothing in the compiler's closure imports `prelude/box`
> (Phase 206 F2), so it is built and run and owes no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.
> The stage changes `lib/`, `prog/` and `tools/` and runs the suite, so it runs
> as the one gate stage live (`docs/decisions/decision-dispatch-cadence.md`).

### Step 2: the samples

- **Target:** `tools/test/samples/e419/`, nine new files: the archive's
  `e419spec/s/*.prog`. Give each a two-line header that names its rows and the
  judge, as `tools/test/samples/e418/k01-box-den.prog:1-2` has (E418's Step 2,
  present once Step 0 finds E418 landed). Each imports
  `prelude/prelude`, `prelude/fixed` and `prelude/box`, and carries E418's
  sample helpers `un`, `mkp`, `mkd`, `ue` and `eg`. The printing samples also
  import `ports/stdio`, take every input at runtime through `z = (- n n)`, print
  one line per row as `<key> <value…>`, then `end`, and exit 0.

  | file | rows | what it calls |
  |---|---|---|
  | `sweep.prog` | S1-S4, L1-L4 | **S1, S2**: `axis-contains` at `d = 1` and `d = 64`, x in [-4, 4], w in [0, 5], p in [-10, 10]. **S3, S4**: `box-contains` at `d = 1` and `d = 64`, x, y in [-1, 1], w, h in [0, 2], px, py in [-3, 4]. Each is judged against `ref`, which walks `x, x+1, …, x+w-1` and asks whether `p` is one of them, so no expected value comes from a comparison of the form under test. **L1 to L4**: requirement 1 along x and along y at `d = 1` and `d = 64`. Boxes `(x, w1)` and `(x + w1, w2)` share no point, and their union is `(x, w1 + w2)`, for x in [-3, 3], w1, w2 in [0, 3], p in [-6, 9]. Each row prints `<cases> <held> <miss>`. For S, `held` is the reference's count of contained cases. For L, it is `box-contains`'s count on the union. `miss` is the mismatches, or for L the law's failures |
  | `wrap.prog` | X1-X13 | `box-contains` at `d = 1` on boxes from the raw constructor, M = `2^63 - 1`. X1 to X10 are probe c03's rows 1, 3, 4, 7 to 13 on the x axis: B1 `x = M - 4, w = 10` at M and M - 5; B2 `x = -10, w = M` at M, M - 11, M - 10; B3 `x = M, w = 0` at M; B4 `x = -2^63, w = M` at -1, -2, `-2^63`; B5 `(0, 0)` at 0. X11 and X12 are B1 and B2 on the y axis. X13 is `x = 10, w = M` at `-2^63 + 5`. Prints `x<k> true\|false`. c03's rows 2, 5 and 6 judged the rejected forms, which are mutants N4 and N3 here |
  | `heap.prog` | H1 | E418's `heap.prog` form (`ports/process`): 1,000 `box-contains` calls on one `(Box fpos 1)` at `(0, 0)`, extents (3, 1), points `(i % 7, 0)`, beside a control loop of the same shape that compares `i % 7 < 3`. `heap-allocated` is read around each. Prints `h1 <a> <b> <s1> <s2>` |
  | `k01-box-den.prog` | K1 | a `(Box fpos 64)` with `(Fix fpos 1)` points at `box-contains 64` (c04a) |
  | `k02-disp-point.prog` | K2 | a `(Box fpos 1)` with `(Fix fdisp 1)` points (c04b) |
  | `k03-rel-box.prog` | K3 | a `(Box fdisp 1)` with `(Fix fpos 1)` points (c04c) |
  | `k04-rel-box-disp-point.prog` | K4 | a `(Box fdisp 1)` with `(Fix fdisp 1)` points (c04d) |
  | `k05-axis-den.prog` | K5 | `axis-contains 1` with a `(Fix fpos 64)` point |
  | `k06-axis-disp.prog` | K6 | `axis-contains 1` with a displacement origin and point |

  Each refusing sample's `compile-main` answers 42 when the call holds, so a
  mutant that admits it runs and exits 42.
- **Size:** M, about 185 lines over nine files (the drafts are 164 before the
  headers).

### Step 3: the judge

- **Target:** `prog/gate-box-contain.chiral`, new.
- **Change:** a raw entry module, entry `gate-box-contain-main`, on
  `prog/gate-box.chiral`'s form (E418 Step 3). Its header lists inputs, rows
  and mutants. It imports the same seven modules: not `prelude/box`, not
  `prelude/fixed`, and no `typing/` module. It has no `extern`, no `porttype`,
  and no binder that Phase 74 counts. Names are prefixed `gbc-`.
  - **Inputs** arrive on stdin: `cc <path>`, `scratch <dir>`, `set base <dir>`,
    then `mut <M> <dir>` for each of N1 to N9, MK1 to MK6 and MH1, then
    `mode full`. A set directory holds each sample's blob (`<name>.blob`) and
    `box.chiral`, the module source the set was resolved over.
  - **Running.** Each blob compiles as a child, as in `prog/gate-box.chiral`'s
    header. A printing sample's ELF then runs as a child. Every golden in §4 is
    a literal, and the judge computes none.
  - **Verdicts.** The base set must read every row ok. Under `mode full`, each
    `mut` set is first checked to hold a `box.chiral` that differs from the
    base set's. If they are equal, that mutant reads red as unapplied. The set
    is then judged by the same row functions, and its whole red set is compared
    with §4's table. A printing sample that fails to compile, exits non-zero,
    writes to stderr or prints no last line `end` reds each of its rows.
  - **Output.** One line per row and per mutant. It exits 0 only when every row
    is ok and every red set matches.
- **Size:** L, about 360 lines, against E418's 498 for 43 rows and 21 mutants.

### Step 4: the front end

- **Target:** `tools/test/box-contain.sh`, new.
- **Change:** `tools/test/box.sh` (E418 Step 4) with its names moved: `JUDGE`
  becomes `prog/gate-box-contain.chiral` and `FX` becomes
  `tools/test/samples/e419`. `MOD` stays `prelude/box.chiral`. `set_of`
  writes no `closure.txt`, since F1 and F2 stay Phase 206's rows over the same
  file.
  - **Mutants.** The `mutant` calls are §4's, with `edit` unchanged. Each is
    refused unless its needle matches once and the file changed.
  - **Judge.** It builds with
    `judge_build "$JUDGE" gate-box-contain-main "$S/judge"`
    (`tools/test/judge.sh:51`) and runs the judge last.
  - No `timeout` and no stderr file (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 90 lines.

### Step 5: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** add
  `run_phase 207 "containment in a region: half-open on the far edges, exact for every box (E419)" box-contain.sh`
  after the last `run_phase` line, found by name.
  - **Staging.** Cut the line against the index's copy
    (`git show :tools/test/run-tests.sh`) and stage it with `git apply --cached`.
    Add the line to the working copy as well, so no other lane's hunk enters
    (E418 Step 5).
- **Size:** S, one line.

### Step 6: the ledger

- **Target:** `docs/elements/ledger.md`, the `E419` row (`:672` today).
- **Change:** state `built`, naming Phase 207, its row count, its sixteen run
  mutants, and that Phase 206 stayed green over the grown module.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no containment operation exists and no phase reads one. Phase
  207 is absent. Phase 206 reads 65 passed. Phase 74 reads 19 seats.
- **Expected:**
  - Phase 207 prints every row below ok on the base set, and each mutant's red
    set exactly as pinned.
  - Phase 206 still reads 65 passed, 0 failed, every red set as pinned
    (measured over the grown module, §2).
  - Phase 74 reads the same 19 seats, over one file more for the judge, with
    C0, C0a and C0b ok.
  - Every other phase stays at its baseline.
- **Named phase:** Phase 207, `tools/test/box-contain.sh`, judged by
  `prog/gate-box-contain.chiral`.

**The goldens and where each comes from.** Every count follows from the ranges.
On S1 and S2 every box lies inside the swept points, so `held` is 9 origins
times 0 + 1 + … + 5 points = 135. On S3 and S4 each axis gives 3 × (0 + 1 + 2)
= 9, so `held` = 9 × 9 = 81. On L1 to L4, `held` is 7 origins times the sum of
`w1 + w2` over [0, 3]², 48, so 336. Each wrap row is the half-open rule worked
on its numerators. The judge holds every value as a literal.

| row | sample | holds |
|---|---|---|
| S1, S2 | `sweep` | `s1 1134 135 0`, `s2 1134 135 0`: `axis-contains` at `d = 1` and `d = 64` agrees with the enumerating reference on every case |
| S3, S4 | `sweep` | `s3 5184 81 0`, `s4 5184 81 0`: `box-contains`, both axes, the same |
| L1-L4 | `sweep` | `l<k> 1792 336 0`: along x at `d = 1`, along y at `d = 1`, along x at `d = 64`, along y at `d = 64`. Adjacent boxes share no point and their union holds exactly what the two hold (requirement 1, `docs/arcs/geometry-arc.md:85-88`) |
| X1, X2 | `wrap` | `x1 true`, `x2 false`: B1, the far edge wrapped, at M and at M - 5 |
| X3-X5 | `wrap` | `x3 false`, `x4 true`, `x5 false`: B2, `w = M`, at M (the offset wraps negative), M - 11, M - 10 |
| X6 | `wrap` | `x6 false`: B3, a zero extent at M |
| X7-X9 | `wrap` | `x7 false`, `x8 true`, `x9 true`: B4 at -1 (its far edge), -2, `-2^63` (its origin) |
| X10 | `wrap` | `x10 false`: B5, a zero extent at 0 |
| X11, X12 | `wrap` | `x11 true`, `x12 false`: B1 and B2 on the y axis |
| X13 | `wrap` | `x13 false`: `x = 10, w = M` at `-2^63 + 5`, where `p - x` wraps positive to `M - 4 < w` and only the origin compare refuses |
| each printing sample | all three | compiles to a non-empty ELF, exits 0, stderr empty, last line `end` |
| H1 | `heap` | `h1 a b s1 s2`, `a = b`, `s1 = s2 = 428` (measured 0 and 0; no count is pinned) |
| K1-K6 | `k01` … `k06` | refused, no non-empty ELF, last stderr line `load: type mismatch` |

**The mutants.** Each is an edit of `lib/prelude/box.chiral` in a scratch lib,
and each needle matches once in Step 1's text. All sixteen ran in probe
e419spec's run 3, and their red sets are read from `results.txt` by `reds.py`,
not derived. `S` is S1-S4, `L` is L1-L4, `X` is X1-X13. A sample that no longer
loads reds all its rows. Write `AX` for `(axis-contains d x w px)` and `AY` for
`(axis-contains d y h py)`. Write `RPX` for
`(axis-contains d x w (case px ((fix t) (fix t))))` and `RPY` for
`(axis-contains d y h (case py ((fix t) (fix t))))`. Write `GUARD` for
`(case (<=i x t) (false false) (true (let (q (- t x)) (case (<=i 0 q) (false false) (true (<i q n))))))`.

| # | edit (needle → replacement) | breaks | red set |
|---|---|---|---|
| N1 | `(true (<i q n))` → `(true (<=i q n))` | the far edge closed | S, L, X5, X6, X7, X10, H1 (S1 54 misses, the design's m01 closed count) |
| N2 | `(case (<=i x t)` → `(case (<i x t)` | the origin open | S, L, X1, X4, X8, X9, X11, H1 (S1 45 misses, m01 openorigin's count) |
| N3 | `(case (<=i 0 q) (false false) (true (<i q n)))` → `(<i q n)` | the sign test dropped: Java AWT's unguarded difference form (JDK-4394562) | X3, X12 |
| N4 | `(let (q (- t x)) (case (<=i 0 q) (false false) (true (<i q n))))` → `(<i t (+ x n))` | the far-edge form, the roster cell's old wording | X1, X11 |
| N5 | `AX` → `(axis-contains d x h px)` | x tested against the y extent | S3, S4, L1, L3, X1, X4, X6, X8, X10, H1 |
| N6 | `(true (axis-contains d y h py))` → `(true true)` | the y axis dropped | S3, S4, L2, L4, X12 |
| N7 | `(let (q (- t x))` → `(let (q (- x t))` | the offset taken from the far side | S, L, X1, X3, X4, X8, X11, X12, H1 |
| N8 | `GUARD` → `(let (q (- t x)) (case (<=i 0 q) (false false) (true (<i q n))))` | the origin compare dropped, the sign kept | X13 |
| N9 | `GUARD` → `(<i (- t x) n)` | no minimum at all (CWE-839) | S, L, X2, X3, X12, X13 |
| MK1 | `(Box fpos d) (Fix fpos d) (Fix fpos d) Bool)` → `(Box fpos d) (Fix fpos 1) (Fix fpos 1) Bool)`; `AX` → `RPX`; `AY` → `RPY` | `box-contains`'s points cut from the box's denominator | S, L, K1 (runs, exits 42) |
| MK2 | the same needle → `(Box fpos d) (Fix fdisp d) (Fix fdisp d) Bool)`; `AX` → `RPX`; `AY` → `RPY` | `box-contains` taking displacement points | S, L, X, H1, K2 (exits 42) |
| MK3 | the same needle → `(Box fdisp d) (Fix fpos d) (Fix fpos d) Bool)`; `AX` → `(axis-contains d (case x ((fix t) (fix t))) w px)`; `AY` → `(axis-contains d (case y ((fix t) (fix t))) h py)` | `box-contains` taking a relative box | S, L, X, H1, K3 (exits 42) |
| MK4 | the same needle → `(Box fdisp d) (Fix fdisp d) (Fix fdisp d) Bool)`; `AX` → `(axis-contains d (case x ((fix t) (fix t))) w (case px ((fix u) (fix u))))`; `AY` → the same on `y`, `h`, `py` | Shape D's relative pair | S, L, X, H1, K4 (exits 42) |
| MK5 | `(Fix fpos d) (Extent d) (Fix fpos d) Bool)` → `(Fix fpos d) (Extent d) (Fix fpos 64) Bool)`; `AX` → `RPX`; `AY` → `RPY` | `axis-contains`'s point cut from its denominator | S, L, K5 (exits 42) |
| MK6 | the same needle → `(Fix fdisp d) (Extent d) (Fix fdisp d) Bool)`; `AX` and `AY` as in MK4 | `axis-contains` at the displacement kind | S, L, K6 (exits 42) |
| MH1 | `(let (q (- t x))` → `(let (q (case (some (- t x)) ((some u) u) (none 0)))` | a cell allocated per call | H1 (`h1 22848 0 428 428`) |

- **Mutant:** N1 to N9, MK1 to MK6 and MH1, each run by the front end and
  judged by its pinned red set. Every row is reddened by at least one mutant
  aimed at it. The narrowest: X2 by N9, X13 by N8, X5 and X7 by N1, X9 by N2,
  K1 to K6 by MK1 to MK6, H1 by MH1.
- **Declared, no mutant:** none.
- **Done when:** Phase 207 prints every row of the table ok on the base set and
  every mutant's red set exactly as pinned. Phase 206 reads 65 passed, 0
  failed. Phase 74 reads its 19 seats with C0, C0a and C0b ok. Every other phase
  stays at its baseline.

## 5. Residue and links

- **Deliberately unbuilt:**

  | residue | owner | state |
  |---|---|---|
  | a point at a finer denominator: the rescale by floor, its truncation and round mutants, rows at negative coordinates | `geometry/GE5` and `GE10` (design row 6, `:230`), `GE6`'s mutant set (`docs/arcs/geometry-arc.md:118-119`) | rostered, `unminted`; the cells carry the rule |
  | an index taken from a contained offset, by floor | `geometry/GE10` and `GE5` (design row 7, `:231`) | rostered, `unminted` |
  | a point record `(Point k d)` | `geometry/GE5` (design row 8, `:232`) | rostered, `unminted` |
  | the offset as the answer (Shape E) | `geometry/GE10`'s design, if its sweep asks (rows 7 and 9) | owed beside that consumer |
  | placing a relative box at a position | `geometry/GE3`'s design if it keeps children parent-relative (E418 §5) | owed beside that consumer |
  | the raw `box` and `extent` constructors | `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`); E419 stays exact either way (X1 to X13 are raw boxes). All nine samples build with a raw `box` or `extent`, so N54's landing stops them loading, and X13's box, and with it N8's only red, then exists inside the module alone. N54's build owes their move, as it does E418's samples | rostered |
  | an index read under speculation past its check | `records/author-calls.md:656` | limit until ruled |
  | a secret coordinate as an address | `crypto-primitives/K68`; `box-contains` is variable-time in its inputs | limit |

- **Follow-on:** `geometry/GE4`, `GE5`, `GE6` and `GE10` consume the predicate
  (`docs/arcs/geometry-arc.md:117-123`). The next pipeline step is the
  SPEC-level `pipeline-audit`, then the build on E418's landed HEAD with Step 0
  first.
- **Related:** [[arcs/parts/geometry-GE2]], [[arcs/parts/geometry-GE1]],
  [[arcs/geometry-arc]], [[decisions/decision-primitive-with-consumer]],
  [[decisions/decision-census-gates]], [[definitions/working-discipline]],
  [[banks/attack-position]] (Shard 6), `E418` (the module, and the gate's form),
  `E409` (the coordinate), `E277` (Phase 74's census),
  `records/findings.md` FD-259, FD-44,
  `records/probes/session-74287982-ge2.tar.xz`,
  `records/probes/session-74287982-e419spec.tar.xz`.
