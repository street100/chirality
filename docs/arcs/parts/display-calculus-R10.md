---
row: display-calculus/R10
arc: display-calculus
title: the fixed-point coordinate type, denominator a type parameter. The tree already carries the mechanism, measured here on this compiler: a value-indexed `data` whose index occurs in no field compiles, lowers and runs, two instantiations at 1/64 and 1/256 are refused as a type mismatch, a denominator of 0 or below is refused by a refinement on the index, and since E243 step 1 a consumer may write the index as a literal in its signature
kind: primitive
origin: pair
req: 1, 6
status: blocked
updated: 2026-11-22
---

# display-calculus/R10: the fixed-point coordinate type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a coordinate must be a value whose denominator is part of its
  type, so a coordinate at 1/64 and a coordinate at 1/256 have no sum and the
  checker refuses the program that adds them. The denominator is a parameter of
  the type and not a number this row picks, which is `FD-39` build-list item (1)
  verbatim: *"a fixed-point coordinate type, 24.8 following cairo or 26.6
  following FreeType's input, with the subpixel denominator a type parameter per
  `FD-34`"* (`records/findings.md:625`).
- **Serves:** requirement 1 of [[arcs/display-calculus-arc]]
  (`docs/arcs/display-calculus-arc.md:131-138`), whose widening on 2026-09-18
  put this row inside it: *"A coordinate carries the denominator it is measured
  in, so two instantiations at 1/64 and 1/256 have no sum."* Also requirement 6
  (`:173`), both halves: the piece compiles alone, and a grep for a float type
  over it returns zero.
- **Goal:** [[goals/display]], condition 1 (`docs/goals/display.md:52`), which
  is the condition this arc holds. Condition 3, Geometry (`:61-64`), names
  [[decisions/decision-display-numerics]] as what it sits behind; this row is
  the first object that ruling implies.
- **A second consumer, since 2026-11-22.** Condition 3 opened as
  [[arcs/geometry-arc]] after the author ruled that display regions partition
  exactly, gaps as members of the child list (`records/author-calls.md:518`,
  (a)). Its `GE1` region is generic in this row's `(Fix d)`
  (`docs/arcs/geometry-arc.md:114`), its `GE10` lays the terminal grid on the
  floor at denominator 1 (`:123`), and its edge table asks whether `Fix 1` costs
  anything over `I64` (`:78`). §5 question 13 answers it. `FD-45` §12
  (`records/findings.md:843`) lists what a layout needs beyond this row's ten
  operations; the region, the containment predicate and the rounding pass are
  `GE1`, `GE2` and `GE4`, and the scalar items fold into the NEEDS-AUTHOR
  under §5.

## 2. What the tree holds

Measured 2026-09-18 against the working tree, with `bin/chirality-bin`
(1,257,848 bytes) for the six numbered probes: 1 through 5 below, and 6 in §3.
⚑ **All six were re-run from source by the DESIGN audit 2026-09-18 against the
same binary and each reproduced**, with the one correction carried into probe 3's
program cell.

⚑ **Re-measured by the DESIGN audit 2026-11-22** against `bin/chirality-bin` at
2,183,551 bytes, each probe compiled from the resolved blob under `lib:prog`
and run. Probes 1, 2, 3, 4 and 6 reproduce. **Probe 5 does not**: a value
index written as a literal in a `->` signature now lowers and runs, which is
`E243` step 1 (`aff047bc`, 2026-10-10). Three probes were added: 7 (which
binder quantity an operation reading `d` takes), 8 (what `Fix 1` costs over
`I64`) and 9 (a positive denominator by refinement). Citations below are
re-taken at this date. The 2026-11-22 probe sources are archived at
`records/probes/session-74287982-r10.tar.xz`
(`p/`, `p2/`, `p3/`, `p4/` and the runner `run.sh`; the logs under `out/`
were build output and are not kept).

- **Bank:** [[banks/render]], which refracts the renderer, the style engine, the
  display list and the terminal emulator into twenty-four shards across thirteen
  homes. **The bank carries no coordinate shard.** Its translation table answers
  *"a float for layout"* with the refusal and names no fixed-point carrier
  (`docs/banks/render.md:291`). Its residue section lists seven items
  (`:299-324`) and none of them is a coordinate, and `:329` states that those
  seven *"are the whole of what the display tier owes"*. The bank reads
  `updated: 2026-09-04` (`:7`), which predates `E200`, `FD-39` and the six
  raster rows this roster opened on 2026-09-18, so that sentence is stale rather
  than wrong about a coordinate. Nothing in the bank covers this row.

### The ruling this row sits under

| what it rules | where | what it leaves |
|---|---|---|
| fixed point, with the scale in the type; a mixed-scale arithmetic is a type error | `docs/decisions/decision-display-numerics.md:9`, `:47-49` | settled 2026-09-04 by author directive (`:11`) |
| the float alternative, refused on the record, with the seven places `F64` would touch | `:17-23`, `:38-43` | closed |
| the scale itself | `:70-76`: *"The scale is a per-lane choice and this ruling does not fix one number."* | **open, and this row does not close it either**: a type parameter defers the number to the instantiation site |

⚑ **One count defect in that document, re-measured here.** `:27-28` says *"The
`Op` sum is closed at fifteen integer ops"* and lists fifteen, omitting
`op-mulhu`. `lib/prelude/prelude.chiral:36-39` carries **sixteen**: add, sub,
mul, div, mod, eqi, lti, lei, mulhi, mulhu, sar, shr, band, bor, bxor, shl.
`FD-34` item 10 (`records/findings.md:527`) already recorded the same defect
against the agent-tier display gap file that row names. The pricing argument is
unaffected and the number is wrong in both places.

### The arithmetic

| what exists | where | rung | reached by |
|---|---|---|---|
| the sixteen integer ops, closed | `lib/prelude/prelude.chiral:36-39` | ENFORCED | every emitted binary op; the sum's header states why it is closed (`:31-35`) |
| the surface names of the arithmetic externs | `lib/prelude/prelude.chiral:59-74` | ENFORCED | `+ - * / % =i <i <=i band bor bxor shl shr sar mulhi mulhu` |
| division is Euclidean, so it floors for a positive divisor | `lib/lowering/x64/mach.chiral:168-170`: *"idiv alone truncates toward zero; chirality division is EUCLIDEAN (0 <= r < \|b\|)"*, with the branchless correction `x-div-fix` at `:236-242`, applied at `:308`. A constant power-of-two divisor emits `sar` alone (`:951`), and a constant `1` collapses with no `idiv` (`:935-937`) | ENFORCED | **Probe 1**, this compiler: `(/ -32 64)` exits 99 against a `+ 100` base, so the quotient is `-1`; `(sar -32 6)` exits 99 too. `(/ -96 64)` exits 98, so the quotient is `-2`. Re-run 2026-11-22 with each dividend arriving at runtime as `(+ n -32)` and `(+ n -96)`, `n` being 0: the same three exits. Division and arithmetic shift agree on negatives at a positive power-of-two divisor, which C's `/` does not do |
| the widening multiply, both names | externs at `lib/prelude/prelude.chiral:73-74`, parsed at `lib/lowering/tal/erase.chiral:146-147`, emitted at `lib/lowering/x64/mach.chiral:384` and `:386` | built, E189 (`docs/elements/ledger.md:333`) | `prog/e189-widening-multiply.prog`, twelve call sites, gated by Phase 32 (`tools/test/run-tests.sh:377`) |
| a float type | nowhere | absent | a grep over `lib/` and `prog/` for `subpixel`, `denominator` and `fractional` returns one hit, `lib/protocol/json.chiral:358`, which records that numbers with a fractional part have no `I64` form |

### The type-level integer index, which is the mechanism this row needs

| what exists | where | rung | reached by |
|---|---|---|---|
| a `data` parameterised by a value of type `I64` | thirteen declarations under `lib/`. Eight carry a constructor and use the index in a field: `lib/protocol/grid.chiral:28`, `lib/memory/mem-region.chiral:23`, `:31`, `:54`, `:65`, `lib/ports/pool.port:15`, `:19`, `lib/protocol/vt-parser.chiral:47`. Five are constructorless carriers whose index occurs in no field because there is none: `Buf`, `Bbuf`, `Hbuf`, `Arr` and `Harr` at `lib/memory/buf.chiral:34-38`, built by hand routines. One fixture adds a fourteenth, `prog/scriba/samples/t4_grid.prog:16` | built | E111 (`docs/elements/ledger.md:181`), E120, E122, E259 (`:512`) |
| the same as a `porttype` | `lib/ports/pool.port:13`, with `:4` stating the property: *"(Pool 16384) and (Pool 4096) are different types"* | built | four demo roots, `prog/demo/tomodachi.chiral:19` and three others |
| the erased binder that carries the index into a signature | `(0 n I64)`, 65 occurrences over eleven files (grep, 2026-11-22); `lib/memory/mem-region.chiral:27`, `lib/protocol/grid.chiral:130-139` | built | every consumer of a value-indexed type in the tree |
| the same binder at quantity `w` where the producer needs the value at runtime | `lib/protocol/grid.chiral:131`, `(w n I64)`, and refined at `lib/memory/buf.chiral:40`, `(w n (refine I64 (>= 0) (< 576460752303423488)))`; `w` parses to quantity 2 at `lib/surface/parse.chiral:55` | built | `grid-new`, which passes `n` to `pool-create` (`:157`); `buf-new` |
| what makes two instantiations different types | `lib/typing/kernel.chiral:866-867`: `conv` on `v-tcon` requires the same data name **and** `conv-spine` over the type arguments | built | every conversion check |
| where the index comes from at a construction | `lib/typing/kernel.chiral:1430-1456`. With an expected type, `con-check` takes the arguments off it. With none, `solve-con-params` (`:1480-1484`) solves each parameter only from a field that is a bare occurrence, and returns `jg-ctor-infer-params` when one is unsolved | built | every constructor application |
| whether a parameter must occur in a field | `lib/module/loader.chiral:686-696`. `check-dparams` requires each parameter to be a type and checks nothing else; `check-dfields` (`:697-716`) checks positivity, linearity and erased kind, and no occurrence | built | the data driver, `load-data` at `:747` |
| the fixture that gates the size index | `tools/test/samples/e170_reject_pool_size.prog`, a minimal pair against `pe-pool-16` in `e170_port_twin.prog:71` | built | Phase 12 (`tools/test/run-tests.sh:156`, `tools/test/test-floor.sh:15-17`), which refuses every `*_reject_*` fixture under `tools/test/samples/` through `chirality check` at its header's exit and diagnostic. Phase 7 still skips them by name (`run-tests.sh:188`). ⚑ *Measured SEEDED, reached by nothing, on 2026-09-18, when Phase 12 was unported* |

### The probes, run here, because the mechanism had never been asked this question

Each is a whole program compiled from the resolved blob with `bin/chirality-bin`
and run, exit code reported.

| probe | program | result |
|---|---|---|
| **2. a phantom index compiles, lowers and runs** | `(data Fix ((d I64)) (fix (v I64)))` with `mk : (-> (0 d I64) I64 (Fix d))` and `unfix : (-> (0 d I64) (Fix d) I64)`, `compile-main` returning `(unfix 64 (mk 64 42))` | compile exit 0, **run exit 42** |
| **3. two instantiations are refused, and the twin is accepted** | the same declarations with `use : (-> (0 d I64) (Fix d) I64)`, the consumer's index arriving through the erased binder. The accepting form is `(use 256 (mk 256 42))`; the mismatched one changes the single literal `256` to `64` at the construction | the accepting form runs, **exit 42**. The mismatched form fails at load with **`load: type mismatch`**. One integer inside a type is the whole difference. Re-run 2026-11-22: both reproduce, and `fix-add` over `(mk 64 40)` and `(mk 256 2)` is refused the same way while the same-scale pair exits 42. ⚑ On 2026-09-18 spelling the consumer `(-> (Fix 256) I64)` type-checked and failed to lower (probe 5); re-run 2026-11-22 it lowers and exits 42 |
| **4. a construction with no expected type is refused** | `(case (fix 42) ((fix v) v))` with no annotation and no declared return type | **`load: cannot infer type parameters of fix`**, which is `jg-ctor-infer-params` reaching the surface |
| **5. a value-indexed type at a concrete literal index** | `(def useV (-> (Vec 16) I64) …)` over `(data Vec ((n I64)) (vec (len I64) (bs Bytes)))`, against the identical body declared `(-> (0 n I64) (Vec n) I64)` | **2026-09-18:** the literal form failed with `extern does not lower: call target not lowered: useV`; the erased-binder form exited 42; the same pair over a `(type 0)` parameter lowered both ways. **2026-11-22: the literal form lowers and exits 42**, and so do `(-> (Fix 1) I64)` and `(-> (Fix 256) I64)`, the `(Fix 1)` one in a self-recursive def called twice so no inlining hides the call target |
| **7. which quantity an operation reading `d` takes** | `fl : (-> (0 d I64) (Fix d) I64)` with body `(/ v d)`, against the same at `(w d I64)`, each called `(fl 64 (mk 64 -96))`; and the `w` form called `(fl 256 (mk 64 -96))` | the erased form is refused at load, **`load: linear binder usage mismatch`**. The `w` form exits 98 against a `+ 100` base, the floor `-2`. The `w` form with a value disagreeing with the index is refused **`load: type mismatch`**, so the runtime word cannot lie about the type |
| **8. what `Fix 1` costs over `I64`** | the shape of `tools/test/samples/e265/r1_list_w.prog`: a `(List (Fix 1))`, a `(List I64)` and a `(List (Fix 64))` of 1,000 elements each, built and summed, `heap-allocated` read around each | **24,008 B for each of the three**, sums correct. `Fix d` is its field's word at every `d`, which is `E265`'s transparent one-field rule (`docs/definitions/status-ledger.md:215`) applying to a phantom-indexed type |
| **9. a positive denominator by refinement** | `(data Fix ((d (refine I64 (> 0)))) (fix (v I64)))`, binders `(0 d (refine I64 (> 0)))` and `(w d (refine I64 (> 0)))` | at 64 it exits 42; `(mk 0 42)`, `(mk -64 42)` and a signature naming `(Fix 0)` are each refused **`load: cannot prove refinement`**; the `w` floor exits 98; `(Fix 1)` written literally lowers and exits 42; the mixed pair is still `load: type mismatch`. A consumer writing the plain binder `(0 d I64)` over the refined type is refused `load: cannot prove refinement`, so every seat carries the refined binder. A record over two `Fix d` fields at the same refined index compiles and exits 42 |

Probe 5 was then a general property of the tree that no record named. It was
named 2026-10-04 as `records/lenses/gaps.md` GAP-29 (`:397`), rostered as
`lowering-and-emit/LE34` (`docs/arcs/lowering-and-emit-arc.md:311`), minted
`E243`, and its classifier landed as `E243` step 1 (`aff047bc`): a parameter
whose kind evaluates to a value type is an index and peels to a word
(`lib/lowering/compile-front.chiral:63-83`). The ledger still reads `E243`
`design` (`docs/elements/ledger.md:496`), so this design claims the
measurement and no rung.

### The refinement route, and what it cannot carry

| what exists | where | what it gives |
|---|---|---|
| the refinement vocabulary | `lib/typing/refine.chiral:10`, five `SymOp`s, `>= > <= < <>`, over a constant or an operand level (`:12-17`) | a bound on a value's magnitude |
| a refinement naming a data's own index | `lib/memory/mem-linear.chiral:27`, `(refine I64 (>= 0) (< n))` | an inter-variable bound does compose with `((n I64))` |
| refinement-typed extern arguments | `lib/ports/sock.port:78`, `(refine I64 (> 0))`, and fifteen extern lines in `lib/memory/buf.chiral` (E259), among them `(refine I64 (>= 0) (< n))` against a data's own index | a bound on a seat, read by the checker |
| a refinement's runtime fate | `lib/lowering/compile-front.chiral:99`: *"a refinement is proof-irrelevant / erased at runtime"*, lowered as its base | nothing survives to a consumer |
| what the vocabulary already failed to spell | `lib/prelude/prelude.chiral:122-127`, `E200`'s own comment: `blen dst == 4 * blen cover` has no spelling in the five `SymOp`s, so the extent lives in the routine and gate row G4 asserts it | the adjacent wall, measured |

None of the five operators expresses a unit. A refinement says how large an
integer is and says nothing about what it counts. It can still bound the
index itself: probe 9 refines `d` to `(> 0)`, and that is where a refinement
earns a place in this row.

### What is already built beside this row

| what exists | where | rung | reached by |
|---|---|---|---|
| the coverage composite and its two one-field wrappers | `lib/prelude/prelude.chiral:128-130`, `Cover` and `Pix` over `Bytes`, with `bover` | built, E200 (`docs/elements/ledger.md:186`) | Phase 33 (`tools/test/run-tests.sh:387`), `prog/samples/e200-coverage-composite.prog`, 137 lines |
| the typed cell vocabulary | `lib/protocol/grid.chiral:6`, `:12`, `:18`, `Color`, `Attrs`, `Cell` carrying `(width I64)` | built, E111 | `lib/protocol/vt-parser.chiral` and four fixture roots |
| the only coordinate arithmetic in the tree | `prog/demo/sprites.chiral:66-71`, `(* y 1024)` as a whole-pixel row stride into a `(Pool n)` | runs | three demo roots |
| a fixed-point coordinate | nowhere | **absent** | a grep over `lib/` and `prog/` for `fixed point`, `26.6`, `24.8` and `frac-bits` returns eight hits on 2026-11-22: `prog/unit/encoding.chiral:15`, a comment about Loihi 2, and seven in the lattice sense, the checker's variance table at `lib/surface/data.chiral:188`, `:462` and five strings in `prog/gate-positivity.chiral`. None is a coordinate |

## 3. The delta

Subtract §2. The ruling exists and is settled. The sixteen ops exist and cover
every operation the reference class uses. The type-level integer index exists,
is declared thirteen times under `lib/`, distinguishes instantiations at
`lib/typing/kernel.chiral:866-867`, and is proved on this compiler by probes 2
and 3. The erased binder exists and is the tree's own convention at 65 seats,
the `w` binder at two, and a refinement bounds an index at `lib/memory/buf.chiral`.

What is missing is four things and all four are small.

1. **No type in this tree carries a denominator.** Every coordinate is a bare
   `I64` and its scale lives in a reader's head. The grep's one coordinate-sense
   hit is about a neuromorphic chip.
2. **No rounding rule is written anywhere.** `FD-34` measured that the naive
   power-of-two form `(x + 32) & -64` is asymmetric at ties and that FreeType
   ships a corrected macro adding `- (x < 0)` (`records/findings.md:527`,
   `FTCALC:468`), and that Pango publishes the defect the naive form leaves,
   *"PANGO_PIXELS also behaves differently for +512 and -512"*. **Probe 6**,
   this compiler: at `d = 64` the naive form sends `-32`, which is one half of a
   pixel below zero, to `0`, while it sends `+32` to `+1`; the corrected form
   sends them to `-1` and `+1`. Re-run 2026-11-22 with each input arriving at
   runtime: the same four answers, and at `-96` (one and a half pixels below
   zero) the naive form answers `-1` where the corrected form answers `-2`. A
   rule chosen by accident inherits the published defect.
3. **A constructor whose field omits its index has no precedent here.** The
   eight value-indexed declarations that carry a constructor use their index in
   a field; the five in `lib/memory/buf.chiral:34-38` omit it only by having no
   constructor. Probe 2 shows the kernel and the lowering accept one anyway, and
   probe 4 shows what it costs: the construction must sit where an expected type
   reaches it.
4. **No consumer exercises any of it**, which
   [[decisions/decision-primitive-with-consumer]] `:100` names as the thing that
   makes a minted primitive a phantom in the other direction.

**Verdict: a real delta.** One data declaration, one arithmetic module over
externs that already ship, a stated rounding rule, and one consumer root. The
element adds no extern, no `TIFn` and no compiler source.

## 4. The shapes

The fork is where the denominator lives. Five forms were put to the tree and two
of them are refused by measurement rather than by argument.

### Shape A: a phantom type-level index carrying the denominator

- **Form:** `(data Fix ((d (refine I64 (> 0)))) (fix (v I64)))`. `d` occurs in
  no field, and the refinement makes a denominator of 0 or below unconstructible
  (probe 9, §5 question 12). An operation that never reads `d`'s value takes it
  erased, `(-> (0 d (refine I64 (> 0))) (Fix d) (Fix d) (Fix d))`; one that
  divides or multiplies by it takes it at `w`, because probe 7 refuses an erased
  binder used in a body. `v` is the numerator, counting units of `1/d`.
- **Costs:** a construction must sit in checking position, because probe 4 shows
  inference refusing it with `load: cannot infer type parameters of fix`. Every
  generic seat writes the refined binder, because probe 9 refuses the plain
  `(0 d I64)` over the refined type. A seat may write a literal, `(Fix 1)` or
  `(Fix 64)`, since `E243` step 1 (probe 5, re-run 2026-11-22). The erased
  binder is the tree's convention at 65 seats, and a refined `w` binder already
  sits at `lib/memory/buf.chiral:40`.
- **Forbids:** adding a 1/64 coordinate to a 1/256 one, which is requirement 1.
  Probe 3 measured the refusal as `load: type mismatch` on a one-literal
  difference.
- **Buys:** one arithmetic for every scale. `FD-34` records this as the shape
  three independent projects converged on, `FT_PAD_FLOOR( x, n )`,
  `CAIRO_FIXED_FRAC_BITS` and `FixedPoint<fractional_bits, Storage>`
  (`records/findings.md:527`), and names it *"a defensible shape the pins do
  support"*.

### Shape B: one nullary type per denominator

- **Form:** `(data Fix64 () (fix64 (v I64)))` beside `(data Fix256 () (fix256 (v I64)))`.
  This is `E200`'s precedent exactly: `Cover` and `Pix` are one-field wrappers
  over `Bytes` whose whole content is nominal identity
  (`lib/prelude/prelude.chiral:128-129`).
- **Costs:** the arithmetic is written once per denominator, and a conversion is
  written once per ordered pair. Two scales is twenty functions where Shape A
  has ten. The tree has no way to abstract over the set, so the cost grows with
  every scale a lane adds, and `FD-34` measured Blink shipping three units in
  one engine (`records/findings.md:527`, `BLINKLU:473-475`).
- **Forbids:** the mix, by nominal identity, with no phantom parameter and no
  new mechanism.
- **Buys:** nothing unmeasured. Every part of it is a shape the tree ships.

### Shape C: the denominator as a runtime field

- **Form:** `(data Fix () (fix (den I64) (v I64)))`.
- **Costs:** the checker sees one type. Two coordinates at different scales add
  with no complaint and the routine branches on `den` at runtime.
- **Refused.** It fails requirement 1 at
  `docs/arcs/display-calculus-arc.md:131-132` outright: the invalid state is
  representable, and the invariant moves from the type into a runtime check the
  requirement exists to remove.

### Shape D: the denominator as a refinement on the value seat

- **Form:** `(refine I64 …)` on the numerator.
- **Refused by measurement.** `lib/typing/refine.chiral:10` admits five
  operators, `>= > <= < <>`, and every one of them bounds a magnitude. No atom
  says an integer counts units of `1/d`. `lib/lowering/compile-front.chiral:99`
  erases a refinement to its base, so nothing would reach a consumer even if the
  vocabulary could spell it. `E200` hit the neighbouring wall with
  `blen dst == 4 * blen cover` and recorded it in place
  (`lib/prelude/prelude.chiral:122-127`).

### Shape E: the exponent as the index, so `d = 2^k`

- **Form:** `(data Fix ((k I64)) (fix (v I64)))`, the index being the shift
  count.
- **Costs:** it forbids every non-power-of-two denominator. `FD-34` measured
  Gecko's 1/60 as the one denominator in the survey with a published reason, and
  that reason argues **against** a power of two: an author-specified decimal
  length is exactly representable, and so is a device-pixel ratio of 3, 5 or 6,
  neither of which 64 gives (`records/findings.md:527`, `MOZUNITS:102-106`).
  Gecko still ships 60 (`GECKOAPPU:13`). A type that cannot spell 60 forecloses
  a lane the record defends.
- **Buys:** every conversion between scales is a shift by a difference of
  indices, and the full-range multiply of §5 question 6 is reachable with
  `mulhi` and two shifts.

## 5. The call

- **Chosen: Shape A**, a phantom type-level index carrying the denominator
  itself. Three reasons, in order of weight. The mechanism is measured working
  on this compiler at probes 2, 3 and 4 rather than argued. It is the shape
  `FD-34` says the pins support and that three projects reached independently.
  It keeps the number out of the type constructor, which is what
  `decision-display-numerics:70-76` leaves open and what this row is therefore
  not entitled to close.

  Shape B stays as the fallback and it is a real one: if the SPEC finds a
  phantom parameter failing somewhere probe 2 did not reach, Shape B needs no
  mechanism the tree lacks and costs a function per scale. Shape E is declined
  because it forbids the one denominator the record defends, and powers of two
  remain expressible under Shape A as `d = 64`.

- **The operations the element ships.** Ten, all pure `->`, all over
  `lib/prelude/prelude.chiral:59-74`:
  `fix-of-int`, `fix-floor`, `fix-round`, `fix-add`, `fix-sub`, `fix-neg`,
  `fix-lt`, `fix-eq`, `fix-scale` (a `Fix d` times a plain `I64`) and
  `fix-rescale` (`d1` to `d2`). The four that read a denominator's value take it
  at `w`: `fix-of-int` (`(* n d)`), `fix-floor`, `fix-round` and `fix-rescale`,
  which takes both. The other six take it erased. Probe 7 is the measurement:
  an erased binder read in a body is refused at load. Nothing here is the
  accumulator and nothing here is the subdivision.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does [[decisions/decision-display-numerics]] already settle this row | **RESOLVED**, and it narrows it | The ruling settles the kind, fixed point with the scale in the type (`:9`, `:47-49`), and refuses the float alternative on the record (`:17-23`). It explicitly leaves the number open: *"The scale is a per-lane choice and this ruling does not fix one number"* (`:72-73`). So this row designs a type constructor and picks no denominator, which is exactly what the ruling leaves. The row is narrower than the roster's `what` cell reads and it does not close |
| 2 | Can the type carry the denominator at all | **RESOLVED by measurement** | Yes, as an erased type-level `I64` index occurring in no field. Probe 2 compiled, lowered and ran it (exit 42). Probe 3 measured the refusal of a mixed pair as `load: type mismatch` on a one-literal difference. `lib/typing/kernel.chiral:866-867` is the rule that makes the two instantiations different, and `lib/module/loader.chiral:686-716` is the driver that never asks a parameter to occur in a field |
| 3 | Which denominator | **RESOLVED**: none, by the shape | The parameter defers it to each instantiation site, which is what the roster row asks for and what `FD-34` calls the shape the pins support (`records/findings.md:527`). `FD-34` also measures that no surveyed source gives a reason for 64 over 256 or 16, so a number picked here would rest on nothing |
| 4 | The denominator or the exponent as the index | **RESOLVED**: the denominator, Shape A over Shape E | Gecko's 1/60 is the one denominator with a published reason and the reason argues against a power of two; it still ships (`records/findings.md:527`). A power-of-two index is expressible under Shape A and the reverse does not hold |
| 5 | What the rounding rule is at ties and at negatives | **RESOLVED**: `fix-round` rounds ties away from zero, `fix-floor` floors toward minus infinity | `fix-floor v = (/ v d)`, which is one op, because `lib/lowering/x64/mach.chiral:168-170` makes division Euclidean, so it floors for a positive divisor, which question 12's refinement guarantees. Probe 1 measured `(/ -96 64)` as `-2` and `(/ -32 64)` as `-1`, agreeing with `(sar -32 6)`. `fix-round v = (/ (+ v (- (/ d 2) (b2i (<i v 0)))) d)`, `b2i` being the `Bool` to `0`/`1` case (`lib/protocol/grid.chiral:64` holds one; the module writes the case inline, as probe 6 did, since `lib/prelude/` imports nothing from `lib/protocol/`), which is FreeType's corrected macro `((x) + 32 - (x < 0)) & -64` (`FTCALC:468`, `records/findings.md:527`) written for a general `d`. Probe 6 measured the naive form sending `-32` to `0` and `+32` to `+1` at `d = 64`, and the corrected form sending them to `-1` and `+1`, reproduced 2026-11-22, with `-96` going to `-1` naive and `-2` corrected. Pango publishes the naive form's asymmetry as a defect, so adopting it knowingly is the failure this question exists to prevent |
| 6 | What a multiply of two `Fix d` compiles to, and where it stops | **RESOLVED for the shipped form, with a discovered requirement recorded beside it** | The exact answer is `a*b/d`. At `d = 2^k` it is `(bor (shl (mulhi a b) (- 64 k)) (shr (* a b) k))`, five of the sixteen ops, `mulhi` `*` `shl` `shr` `bor`, six counting the `-` on the shift amount, with `mulhi` built and gated at Phase 32. At a general `d` the 128-bit product needs a 128-by-64 divide and `lib/prelude/prelude.chiral:36-39` contains none, so the element ships the single-word form `(/ (* a b) d)`, exact whenever `\|a\|·\|b\| < 2^63` and stated as such. **Discovered requirement, per `docs/definitions/working-discipline.md:112-124`**: a full-range fixed-point multiply at a non-power-of-two denominator is the first workload to ask this substrate for a 128-by-64 divide, and the citation proving the absence is the sixteen-constructor sum. The element is buildable without it, and `docs/definitions/working-discipline.md:120-124` rules the word `blocked` wrong for a requirement of this kind |
| 7 | Does a value-indexed type at a concrete literal index lower | **RESOLVED**: yes, since `E243` step 1, measured | On 2026-09-18 probe 5's `(-> (Vec 16) I64)` failed with `extern does not lower: call target not lowered` and this row recorded a second discovered requirement. The requirement was named GAP-29 (`records/lenses/gaps.md:397`), rostered `lowering-and-emit/LE34` (`docs/arcs/lowering-and-emit-arc.md:311`) and minted `E243`, whose classifier is in the source at `lib/lowering/compile-front.chiral:63-83` (`aff047bc`). Re-run 2026-11-22: the literal form exits 42, and so do `(Fix 1)` and `(Fix 256)` at a signature. A consumer such as `geometry/GE10` may write `(Fix 1)` where it means the grid |
| 8 | The word size, and where the scale runs out | **RESOLVED** | The integer is `I64`, so at denominator `d` the range is ±(2^63−1)/d whole units: ±1.44e17 at 1/64, ±3.60e16 at 1/256, ±1.41e14 at 1/65536. `FD-34`'s four measured run-out cases are all 32-bit: Blink's 1/65536 at ±32,767 px forced a widening to `int64_t`, cairo is ±8,388,607 px and says its 32 cannot move, Skia drops antialiasing above 8,191 device pixels (`records/findings.md:527`). None reproduces at `I64`. The element states the formula in the module header rather than a number, because `decision-numeric-width-pluggable` makes the width a moduleset axis (`docs/decisions/decision-display-numerics.md:74-76`) |
| 9 | Who is the consumer | **RESOLVED** | [[decisions/decision-primitive-with-consumer]] `:100` rejects a primitive minted alone and `:84` gives `origin` the value `pair`. The consumer is a root under `prog/samples/` that places a sprite row at a fractional y, rounds it to a device row through `fix-round`, and draws through `brepeat` (`lib/prelude/prelude.chiral:100`) and `bover` (`lib/prelude/prelude.chiral:130`), both built. It needs no accumulator and no subdivision, so `docs/goals/display.md:43-45` consequence 3 holds: the primitive is reachable without the rest of its lane. The precedent for the root is `prog/samples/e200-coverage-composite.prog`, 137 lines |
| 10 | Does the change owe a byte-identical fixpoint | **RESOLVED**: no | The element adds one new module under `lib/prelude/` and one root under `prog/samples/`, and no compiler module imports either. `docs/definitions/working-discipline.md:23` scopes the generation loop to *"When the compiler's own sources changed"*. The element declares no extern, writes no `prim2lib-table` row and adds no `TIFn`, which is what distinguishes it from `E200`. The check is a grep for importers of the new module, and the SPEC's gate carries it |
| 11 | Does this row absorb `R11` or `R13` | **RESOLVED**: no | The ten functions are the coordinate's own arithmetic. `R11` is the per-pixel signed-area accumulator and `R13` is midpoint subdivision; both consume this type and neither is here. A design that built either would fail the same clause `E200`'s design used to refuse Shape D (`docs/arcs/parts/display-calculus-R3.md:296-322`). The same holds for `geometry/GE1` to `GE4`: the region, the containment predicate and the rounding pass over absolute coordinates are operations over a region and consume this type |
| 12 | Can a denominator be 0 or negative | **RESOLVED**: no, by a refinement on the index | Requirement 1 (`docs/arcs/display-calculus-arc.md:131-133`) asks that a construction the vocabulary forbids fail the checker. A `(Fix 0)` floors by a trapping divide (`lib/lowering/x64/mach.chiral:935-937` keeps `d = 0`'s trap) and a `(Fix -64)` floors upward, so both are invalid states. Probe 9: with `d` declared `(refine I64 (> 0))`, `(mk 0 42)`, `(mk -64 42)` and a signature naming `(Fix 0)` are refused `load: cannot prove refinement`, and the behaviours of probes 2, 3, 5 and 7 (its `w` form) hold at the refined index. The cost is the refined binder at every generic seat, measured in the same probe. The precedent is a refined index binder at `lib/memory/buf.chiral:40` |
| 13 | Does `Fix 1` cost anything over `I64` (`docs/arcs/geometry-arc.md:78`) | **RESOLVED by measurement**, for the representation | Probe 8: a `(List (Fix 1))`, a `(List (Fix 64))` and a `(List I64)` of 1,000 elements each allocate 24,008 B. `E265` makes a one-constructor one-field type its field's word (`docs/definitions/status-ledger.md:215`), and the phantom index changes nothing. The six operations taking `d` erased are one op on the numerator after a transparent case. The four taking `d` at `w` carry one more argument word, and at `d = 1` their divide or multiply is by a register unless the divisor reaches emit as a constant, where `1` collapses (`lib/lowering/x64/mach.chiral:935-937`). The instruction count at a `w` seat is the SPEC's to measure. [[decisions/decision-display-numerics]] `:73` already says a character grid needs no fraction, and `(Fix 1)` states that in the type |
| 14 | Does the row sit in a position [[banks/attack-position]] lists | **RESOLVED**: no | The bank's positions are the byte builder, the formatter, output read downstream, the parser, the allocator and free, the index into a table, the crossing, an untrusted program, a secret's placement, the process image, a lookup on untrusted keys and the stack switch (`docs/banks/attack-position.md:60-142`, `:261-433`). The type and its ten operations build, parse, free, index and cross nothing. The one class that reaches through is the wrap of an offset before a bounds comparison, CWE 190 under Shard 6 (`:131-134`): a rounded coordinate taken into an index wraps at the range question 8 states. That seat is the consumer's, `geometry/GE5`'s hit query, `GE10`'s grid and this row's consumer root's `pool-write`, and each owes Shard 6's sweep at its own design |

⚑ **One NEEDS-AUTHOR, raised by the DESIGN audit 2026-09-18 and unanswered.**
Question 6 says *"the element ships the single-word form `(/ (* a b) d)`"*, and
the ten operations listed above carry no `Fix d` times `Fix d`: `fix-scale` is a
`Fix d` times a plain `I64` and reaches for no divide at all. **Does the element
ship an eleventh operation, a `Fix d` times `Fix d` at `(/ (* a b) d)` with its
`|a|·|b| < 2^63` exactness bound stated in the header, or does it ship no such
multiply, question 6 recording the form it would take when one is wanted?** §6's
size basis moves by a few lines either way, so this is a scope call. The audit
does not take it.

⚑ **Widened by the DESIGN audit 2026-11-22, still unanswered.** Two rostered
consumers now want scalar operations the ten do not carry. `FD-45` §12
(`records/findings.md:843`) lists, item (b), `fix-le`, `fix-min` and `fix-max`,
which every surveyed engine clamps with and which `geometry/GE2`'s half-open
predicate reads (`≤` on one edge, `<` on the other), and, item (c), a divide:
a `Fix d` by an integer count for `fr` units and equal distribution, which
`geometry/GE4`'s split by weights is, and a `Fix d` by a `Fix d` for a flex
factor. `fix-le` is `(not (fix-lt b a))` and min and max are a `fix-lt` and a
case, so a consumer can derive them; the divide by a count is `(/ v k)` floored
by question 5's rule, and a `Fix d` by a `Fix d` is `(/ (* a d) b)`, exact
under the same single-word bound as the multiply. **The question, in plain
words: does `R10` ship the scalar operations its two consumers need (a `Fix d`
times a `Fix d`, a divide by an integer count and by a `Fix d`, and `fix-le`,
`fix-min`, `fix-max`), each with its exactness bound in the header, or does it
ship the ten and leave each consumer to write what it needs?** Recommended:
ship them here. Each is one or two ops over the existing floor, they are the
coordinate's own arithmetic by question 11's test, and two consumers writing
their own divide would each pick a rounding, which is the defect question 5
exists to prevent. The audit does not take the call.

**Otherwise no NEEDS-AUTHOR is surfaced.** Questions 1 through 14 are each
closed by a settled document, a pinned finding, or a probe run here and reported
with its exit code. The discovered requirement in question 6 is recorded with the
citation proving the absence and is not called a blocker, per
`docs/definitions/working-discipline.md:120-124`; question 7's was rostered and
is built in the source. `status` is `blocked` on the NEEDS-AUTHOR above, which
owes a row in [[records/author-calls]].

## 6. The mint packet

- **Elements: one.** The type and its ten operations constrain each other: the
  operations are what make the index binders load-bearing, and the type with no
  operation is a wrapper nobody can add. The consumer root is the other half of
  a `pair` and cannot compile without the module, which is
  [[decisions/decision-primitive-with-consumer]] `:89-90`, *"a `pair` row mints
  as one element where the halves are unbuildable apart"*. The roster's `what`
  cell names no consumer, so the mint owes it the consumer half along with the
  `origin` flip from `new` to `pair`.
- **Band:** `UNASSIGNED`. `docs/arcs/display-calculus-arc.md:12` states the arc's
  reserved element block as **none**, and
  `docs/decisions/decision-lane-split.md:60-62` rules that such an arc *"takes
  the next free number and records the range it landed in"*. The highest number
  in both registries is E380 on 2026-11-22 (`docs/elements/catalog.md:811`, the
  ledger's last row), and `tools/pack/pack.py`'s mint takes the next number free
  tree-wide for an arc with no band. The mint allocates it; this packet does not
  spell it, because naming a number no row carries is the deferral rule's own
  defect (`docs/definitions/working-discipline.md:78`).
- **Catalog row**, in the seven-column form `docs/arcs/parts/_TEMPLATE.md:78`
  states and every row from E256 on carries. The mint appends it at the file's
  end (`docs/elements/catalog.md:811` today), where those rows sit:

```
| E<NN> | **The fixed-point coordinate: the denominator rides the type.** `(data Fix ((d (refine I64 (> 0)))) (fix (v I64)))`, the denominator a type-level index refined positive, so a coordinate at 1/64 and one at 1/256 have no sum, a denominator of 0 or below is unconstructible, and the checker refuses the program that adds two scales. Ten pure operations over the existing sixteen-op floor: `fix-of-int`, `fix-floor`, `fix-round` and `fix-rescale` take the denominator at `w`; `fix-add`, `fix-sub`, `fix-neg`, `fix-lt`, `fix-eq` and `fix-scale` take it erased. `fix-floor` is one `/` because chirality division is Euclidean (`lib/lowering/x64/mach.chiral:168-170`); `fix-round` rounds ties away from zero, following FreeType's corrected `ROUND_F26DOT6` over the naive form whose asymmetry Pango publishes. A `Fix d` is its numerator's word by E265. No extern, no `TIFn`, no compiler source, so no fixpoint | primitive | FreeType `FT_PAD_FLOOR( x, n )`, cairo `CAIRO_FIXED_FRAC_BITS`, Blink `FixedPoint<fractional_bits, Storage>`; Pango's published `PANGO_PIXELS` tie defect; FD-34 (`records/findings.md:527`) | published-pattern | requirement 1 of the display-calculus arc, a coordinate carries its denominator; `FD-39` build-list item (1) (`records/findings.md:625`); `FD-34` measured three projects making the denominator a parameter and none arguing for 64; consumed by a root under `prog/samples/` and by `geometry/GE1` and `GE10`; designed by display-calculus/R10 | SH |
```

- **Ledger row**, into the `MEM · Memory & substrate floor` section
  (`docs/elements/ledger.md:160-186`), beside E24 `arith` (`:168`) and E200
  (`:186`), whose form there is six columns:

```
| E<NN> | fixed-point | design | The fixed-point coordinate: the denominator rides the type | ←E24, ←E189, →E200 | SH |
```

- **Size:** three files, ~215 lines added, none changed.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/prelude/fixed.chiral` | the `data` declaration and ten `->` definitions, with the range formula and the tie rule in the header | ~90 | `lib/prelude/set.chiral` is 46 lines for six functions and `lib/prelude/map.chiral` is 173 for a richer surface; ten small bodies plus a header sit between them |
  | `prog/samples/` | one new root, the consumer: a sprite row placed at a fractional y, rounded, drawn through `brepeat` and `bover` | ~95 | `prog/samples/e200-coverage-composite.prog` is 137 lines for one extern with four gate cases; this root has no extern to exercise |
  | `tools/test/` | one phase asserting the rounding table at ties and negatives, the floor at negatives, and the mixed-scale refusal as a `*_reject_*` fixture | ~30 | the phase-script floor. The suite-number call is ruled at `records/author-calls.md:73`: a gate takes the first number colliding with nothing, and `tools/test/run-tests.sh` is the only authority (`:357`). The SPEC takes the number at build time; the 34 this row named on 2026-09-18 is long taken |

  No fixpoint, per §5 question 10. The gate is `build-new → test` with the new
  phase green and Phase 7 compiling the new root.

  ⚑ **Where the mixed-scale refusal is asserted.** On 2026-09-18 a
  `*_reject_*` fixture was gated by nothing, so this note put the refusal in
  the phase script. Phase 12 now refuses every `*_reject_*` fixture under
  `tools/test/samples/` through `chirality check` at its header's exit and
  diagnostic (`tools/test/test-floor.sh:15-17`, `tools/test/run-tests.sh:156`),
  so a fixture there is gated too. Either seat asserts it; the SPEC picks one
  and names its mutant.

- **Residue, named and not absorbed.**

  | residue | owner | state |
  |---|---|---|
  | a value-indexed data at a concrete literal index in a `->` signature does not lower, minimal pair in §2 probe 5 | `lowering-and-emit/LE34`, `E243` (`docs/arcs/lowering-and-emit-arc.md:311`), via GAP-29 | **closed in the source**: lowers at `aff047bc`, re-measured 2026-11-22; the ledger row still reads `design` |
  | the 128-by-64 divide a full-range fixed-point multiply needs at a non-power-of-two denominator | a new row in [[arcs/lowering-and-emit-arc]] or an `FD` row. ⚑ **Owed and not opened here**, because this run may not edit an arc file or `records/`. `docs/definitions/working-discipline.md:134-140` rules that an operation the backend can express and the language does not name is a hole one level down | unrostered |
  | `docs/decisions/decision-display-numerics.md:27-28` writes the `Op` sum as fifteen and omits `op-mulhu` | a `doc-audit` run on that decision. `E200`'s design named the same defect and it is still there | unscheduled |
  | `docs/banks/render.md:329` states seven residue rows as *"the whole of what the display tier owes"*, against `FD-39`'s six-item build list and the six raster rows opened 2026-09-18 | a `doc-audit` run on [[banks/render]], whose `updated` is 2026-09-04 | unscheduled |
  | `tools/test/samples/e170_reject_pool_size.prog` and the other `*_reject_*` fixtures were gated by nothing | Phase 12, `tools/test/test-floor.sh` | **closed**: twenty fixtures, each refused by Phase 12 |
  | `geometry/GE1`'s row spells its type `(Region d)`, and `Region` is a primitive type name, the erased region kind (`lib/typing/kernel.chiral:385`, `:1084`). Measured here: a `data Region` over two `Fix d` fields fails `load: cannot apply a non-function` at `(Region d)`, and the same declaration named `Rgn` compiles and exits 42. A field named `w` compiles there | `geometry/GE1`'s design | open, for that design to name its type |
  | the accumulator, the prefix sum, the subdivision and the emitter | `R11`, `R12`, `R13`, `R14`, rostered on this arc | rostered, `unminted` |
  | what a pixel is | `R2`, rostered on this arc | rostered, `unminted` |

- **Related:** [[arcs/display-calculus-arc]], [[goals/display]],
  [[decisions/decision-display-numerics]],
  [[decisions/decision-primitive-with-consumer]],
  [[decisions/decision-lane-split]], [[banks/render]],
  [[definitions/working-discipline]], [[arcs/geometry-arc]],
  [[banks/attack-position]], `records/findings.md` FD-34, FD-39 and FD-45.
