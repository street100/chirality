---
element: E320
slug: lowerings-non-tail-case-bound
title: **The lowering's non-tail case bound as a checked continuation, the outline removed**
design: arcs/parts/emitted-speed-X18.md
status: audited
updated: 2026-11-18
---

# E320 SPEC: **The lowering's non-tail case bound as a checked continuation, the outline removed**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X18.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `7dda471a`. `git diff --stat bacbaf98 7dda471a -- lib prog bin` is empty, so
the design's Probe 3, taken at `bacbaf98`, stands at this HEAD unre-run. Line numbers into
the design are the file's own.

## 1. Deliverable

- **After this runs:** with `p-cont` in the pass set, `compile-fn` binds every non-tail
  `case` as an `E319` group of one continuation, its one parameter the case's result at
  the case's type, its reads every register its body reads and does not define, each at
  its type; each arm's block ends in `t-jump` to it with the arm's result; no `name$k`
  function is produced, and the compiler's image carries none of its 69. Without
  `p-cont` the lowering outlines exactly as today. `p-cont` joins `shipping-passes` in
  step 3, after requirement 2's grade, so the shipping compiler builds itself with no
  outline.
- **Chosen shape:** Shape A′ (design `:273-289`, called at `:392-424`): the lowering binds
  the continuation where the case is translated, Kennedy's join point for case
  (KENNCPS07:481); Shape E's contification of the outline stays `emitted-speed/X22`'s, for
  the off path. The reads are computed from the body (question 13, `:440`), since the
  binder environment misses a temporary at 37 of 69 sites (Probe 3, `:162-196`).
- **What `E319`'s six-parameter halt meets here: nothing.** Every group this element binds
  holds one continuation with one parameter, so `emit-code`'s halt on a `ti-cont` past six
  parameters (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:186-191`)
  and the erasure refusal past six (R7, `:275-277`) are unreachable from it. The 32
  outlines that pass more than six arguments today become jumps that each pass one
  source, the arm's result: their binder environment and scrutinee become reads or drop
  out, and reads have no cap (design `:195-196`,
  `docs/arcs/parts/lowering-and-emit-LE52.md:353-356`). Ten continuations declare more
  than six reads, at most 19 (Probe 3; the one nested site's undercount, §2, leaves both
  figures as they are, since its outer label reads one register). On the slot path a
  read costs no move at a jump (LE52 `:349`, "Reads cost nothing"); under `E301`'s
  `p-packed`, off the shipping set, the certificate places each read (`E319` step 6).
- **Non-goals:** the primitive, its checker, evaluator, emitter, `Mach.jmp` and
  certificate (`E319`); contification of a called-once function (`E321`, `emitted-speed/X22`, minted at `7dda471a`);
  loops (`emitted-speed/X20`, on `E319`'s recursive groups); `ck-fn` on the shipping path
  (`enforcement/N8`); marking the lowering's linear binders `tt-lin` (LE52 question 9, a
  row owed); a constant or residency meet at a continuation's entry (`E319` sets both
  empty and resident by parameter, design question 6).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/upper/lower.chiral:124`, `:158-161`, `:368`, `:376`, `:379`, `:469` | `St` carries the open continuations | `St` has five fields, matched by name at four accessors and `outline`, built at `ssa-fresh`, `outline`, `build-outline` and `compile-fn` | constrains: `St` gains `(open (List KOpen))` and `(cont Bool)`, the switch, so it reaches `expr-case` through the state every function threads; eight sites gain two binders |
| `lower.chiral:288-365`, `:390-401` | `expr` returns a register and a straight-line list | every caller threads the instruction list as a linear accumulator: `expr-args`, `emit-call`, `expr-con`, `lc-let` and `tail` each pass on the list the callee answered and never reuse the one they passed | agrees: an open moves the accumulated prefix into its `KOpen` and answers `nil`, and every caller extends that `nil` as it extends a list today |
| `lower.chiral:357-365` `expr-case`; `:378-388` `build-outline` | the non-tail arm opens a continuation | the arm resolves the data by `case-sty` and hands every case to `outline`; `build-outline` finds the constructors by `find-data` and compiles the arms by `tail-branches` and `tail-default` at `(some exty)` | constrains: under the switch the arm does what `build-outline` does in place, with the jump mode, and never reaches `outline`; the label and the parameter are drawn before the arms, so the arms can jump and every register of an arm or of the body numbers above the parameter |
| `lower.chiral:372-376`, `:379`, `:469` `ncase` | a label is an `I64` local to the function (design question 5) | `ncase` counts outlines per function from 0 | agrees: under the switch no outline draws from it, so the label does, unique in its `TFn` |
| `lower.chiral:390-401` `tail`; `:416-431` `tail-branches`, `tail-default` | `tail` and its two helpers carry the jump mode and close the continuations opened since their entry | `tail`'s `_` arm is the only place a terminator other than `tt-case` is made; the helpers reach every arm and the default through `tail` (`:422`, `:431`); `tail` recurses on `lc-let` and `lc-ann` | constrains: the mode is `(Maybe I64)` on `tail`, `tail-case`, `tail-branches` and `tail-default`, and `tail`'s `_` arm ends in `t-jump j` under `(some j)`; the close lives in `tail` alone, reached for every arm by both helpers, comparing the open stack's length against its length at entry, so a recursive `tail` closes nothing its caller opened |
| the reads "computed when `tail` closes the continuation" (question 13) | each close computes its reads | a non-tail case inside an arm of another non-tail case closes inside that arm, and its body ends in `t-jump` to the outer label, whose reads `E319` checks at that jump in the inner body's register file (LE52 `:312-317`); the outer label's body is the rest of the enclosing expression, unlowered when the inner closes. Probe 3 meets one such site, `ncore-blame$0$0`, 3 reads inside an outline whose own site reads 1 (`x18w/probe.out` in `records/probes/session-5ac3cc62-x18.tar.xz`) | constrains, the value unchanged: a close builds the `t-cont` with empty reads, and one pass over the function's finished block, run by `compile-fn` after its `tail` returns, fills them. At a `t-cont` it fills the body first under the outer labels, takes the reads, then fills the scope with the label added; a jump uses its sources and its target's reads. So the set is question 13's, computed at the last close. Probe 3 counted that nested site's reads without the outer label's, a lower bound |
| the reads' types | "each at its type" | `St` keeps no register's type; a temporary's type lives in the `ExprR` that made it and is dropped once its register is placed (`:317-326`) | constrains: the fill pass reads each type from the definition, this tree's route of a type per definition (`records/findings.md` FD-19): parameters at `ptys` from register 0, as `seed-env` draws them (`:211-212`) and `seed-params` checks them (`lib/lowering/tal/check.chiral:342-344`); an instruction's destination at its annotation, and the three forms that carry none at the type `ck-instr` gives them, `i-bnew` at `tt-bytes`, `i-bget` and `i-blen` at `tt-i64` (`check.chiral:261-268`), `i-bget` being what `bbuf-get` lowers to (`lower.chiral:239`); a branch's fields at its own constructor's field types in the data the case names (`E294`'s `dn` on the landing tree; at HEAD the scrutinee's `tt-data`, else the data holding the branch's constructor, `ck-scrut-dn`, `check.chiral:138-145`), as `tail-branches` binds them (`:416-426`); a continuation's parameter at its declared type. The prefix before the case sits in the block that holds the `t-cont`, ahead of the binding, so every read is defined on the path the pass walks; the scope is the bare `tt-case`. The checker sees the prefix's registers at every jump either way, and the emitter writes the prefix, then the scope, then the body either way, so the placement moves no check and no byte |
| "does not define" | the registers the body defines | the lowering draws every register from one counter in order (`ssa-fresh`, `:161`), so a body's definitions and every arm's number above the parameter, and Probe 3's root used exactly this rule (`x18w/reads.prog:3-8`) | agrees: a read is a register the body uses numbered below the parameter, ascending and without duplicates, so the declaration is the same on every build |
| `lower.chiral:468-476` `compile-fn` and its callers `lib/lowering/compile-back.chiral:267`, `:398`; `prog/optimizer-census.prog:160`; `prog/e259-region-buffer.prog:126` | the switch reaches the lowering | four callers, three of which `E280` hands the pass set (`docs/elements/specs/E280-pass-set-grade-SPEC.md:140-144`, `:165-170`) | constrains: `compile-fn` takes the switch first as a `Bool`, each caller passing `(pass-on? <set> (p-cont))` on its own set and `e259-region-buffer.prog` on `shipping-passes`, as its `back-program` call does; `lower.chiral` never names a `Pass` |
| `lib/lowering/passes.chiral` (`E280`) | a constructor for the switch | `E280` defines `Pass` with `pass-tag` exhaustive and no `_` arm, so a new constructor is refused until tagged, and the header names each constructor's seat (`E280-pass-set-grade-SPEC.md:134-139`) | constrains: `p-cont` appended with the next tag after `E301`'s `p-packed`, the header naming `compile-fn` as its seat |
| `lower.chiral:17`, `:21`; `lib/lowering/upper/optimize.chiral:149-161` `uses-instr` | the fill pass reads uses | `lower.chiral` imports `prelude` and `ssa`; `optimize.chiral` imports the same two (`:28-29`) and only `compile-back.chiral` imports `lower`, which already imports `optimize` | agrees: `lower.chiral` imports `lowering/upper/optimize` for `uses-instr`, no blob gains a module, and the terminator walk is the fill pass's own, since `E319`'s `uses` adds a body's declared reads where this pass computes them |
| `tt-case`'s fields (`lib/lowering/tal/ssa.chiral:41`) | `E294`'s `dn` and `E83`'s flag carried into the case it builds | three fields at HEAD; `E294` adds `(dn Str)` set at `tail-case` and `build-outline`; `E83` specs a `(dn (Maybe Str))` set by `tail-case` and by `build-outline` from `expr-case`'s flag (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:271`), and `E294`, which builds first, stops `E83` at its step 0 for a revisit in which that field and flag give way to `(dn Str)` (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:30-39`); both are ahead of this element (design `:444-471`) | constrains: the scope's `tt-case` is built as `tail-case` builds it on the tree this lands on, with whatever `E83`'s revisit leaves of the flag set on it by `expr-case` directly; step 0 re-reads the shape |
| `lib/lowering/compile-back.chiral:367-377` `disp?`, `drop-disp-fns` | | eight of the 69 outlines are named `$applyn<n>$<k>` and so answer `disp?` | agrees: with the switch on no such function exists, and the drop sees only dispatchers |
| `tools/test/opt-census.sh:292-298` M5 | | its needle is `outline`'s name, `(str-cat (str-cat name "\$") (i64->str ncase))`, run under the census at the shipping set | constrains: step 1 leaves `outline`'s text whole; after step 3 the census at the shipping set never reaches `outline`, so M5 moves R3 no longer and step 3 retires it with R3's outline class and adds a mutant on the new path |
| `lib/lowering/compile-back.chiral:239-249` (PRB-70) | `ck-fn` off the shipping path | the census runs `ck-fn` from outside the closure, its refusals on the compiler all one class, a `TFn` calling its own outline (`tools/test/opt-census.sh:73-87`) | agrees; §4 states what the gate proves before `N8` |

- **Constraints carried into §3:** `St`'s two fields; the open drawing label and parameter
  before the arms; the mode on four functions; the close in `tail` by stack length; the
  fill pass in `compile-fn` under the switch only, with types from definitions and the
  prefix ahead of the binding; `compile-fn`'s `Bool` and its four callers; `p-cont`'s
  tag; the `optimize` import; the `tt-case` fields of the landing tree; M5's retirement
  at step 3.
- **Refusals:** one, of timing, the value kept. Question 13 computes the reads "when
  `tail` closes the continuation"; at a nested close the outer label's body is unlowered,
  so the reads come from the fill pass after the last close (the reads row above). Every
  target admits Shape A′.
- **Prior art for the build's forks.** Binding the case's continuation as a join where
  the case is translated is Kennedy's (FD-183 §3, KENNCPS07:481) and GHC's (FD-183 §1,
  JOINPLDI17:22). Declaring the entry's types at the join is what every pinned typed CFG
  checker reads (FD-183 §5: JVMS4:12247, WASMVALALG:164, CRANEIR:108-110,
  MLTONSSATREE:149); the type each declaration carries is read off its definition, this
  tree's route two (FD-19). Computing the declaration from the finished function, after
  the last block is made, has no pin: queries run this stage over `records/findings.md`
  for `stackmap`, `stack map`, `COMPUTE_FRAMES`, `live-in`, `lambda lifting` and free
  variables of a join found FD-183 §5 and FD-19, neither of which says when a producer
  computes the frame. Owed research is §5's.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md:15-50`): build-new, test, promote, generations
from one blob until two consecutive agree, a non-empty check before every `cmp`, a stop at
`C4`. One lib-touching build in flight at a time; a step built on an older base is re-run
on HEAD before it lands. Every compile runs under `tools/contain/contain.sh`.

**The first agreement, against `docs/definitions/working-discipline.md:35-41`.** The
ledger row's `C2 == C3` holds for the build that moves shipping emission, which is step
3: `p-cont` joins `shipping-passes`, the compiler's own blob holds the 69 sites the change
reaches, so `C1`, emitted by the old generator, differs from `C2` for that reason alone,
and `C2` and `C3` carry the same sources and emit alike. Step 1 lands the lowering with
`p-cont` outside `shipping-passes` and leaves shipping emission alone, so it converges at
`C1 == C2`, as `E319` and `E280` do. A step that misses its predicted agreement is
stopped and reported with the sizes and the first differing byte.

### Step 0: preconditions (no commit)
- **Order.** After `E319` steps 1 to 5, whose forms, checker, evaluator, emitter and
  Phase 119 this element produces into, and after `E280`, whose switch and grade it
  rides. After every element of design §5a (`:444-471`) that shares `lower.chiral`,
  `compile-back.chiral`, `passes.chiral` or the census: `E294`, `E83`, `E264`, `E266`,
  `E267`, `E301`, `E303`, `E309`, `E310`, `E316`, `E318`, the chain `E319` already
  orders itself behind (its step 0, `:121-131`). `emitted-speed/X20` and
  `emitted-speed/X22` (`E321`) follow this element, serial wherever they share `lower.chiral` or
  `optimize.chiral` (design question 14, `:441`).
- **Re-read on the landing tree:** `St`'s constructions and matches, `compile-fn`'s
  callers, `tt-case`'s fields, `Pass`'s constructors and tags, the `run_phase` lines
  (120 free at this HEAD: the lines end at 100 and no doc claims a number past 119).
- **Baseline.** The suite's totals line; Phases 58, 61, 76 (`E280`) and 119 (`E319`) green
  on their pins; `tools/test/opt-census.sh` run directly, its output saved; Probe 3's root
  (`x18w/reads.prog` in `records/probes/session-5ac3cc62-x18.tar.xz`, extracted to a
  scratch directory) rebuilt and run on the landing tree's blob under
  `tools/contain/contain.sh -m 1024 -t 900`, its summary line saved beside
  `sites=69 with-temp=37 temps=54 reads-total=235 reads-max=19 reads-over-6=10`; the
  census's outline class counted (31 pinned at `tools/test/opt-census.sh:296`, 56 `TFn`s
  by the mechanism at `bacbaf98`, design `:81`).

### Step 1: the lowering behind the switch, off in shipping
- **Target:** `lib/lowering/upper/lower.chiral`; `lib/lowering/passes.chiral`;
  `lib/lowering/compile-back.chiral` (`:267`, `:398`); `prog/optimizer-census.prog`
  (`:160`); `prog/e259-region-buffer.prog` (`:126`).
- **Change:**
  - `passes.chiral`: `(p-cont)` with the next tag; the header names its seat.
  - `lower.chiral`: `(data KOpen () (k-open (j I64) (p I64) (ty TalTy) (pre (List Instr))
    (scope TalTerm)))`; `St` gains `(open (List KOpen))` and `(cont Bool)`. `expr-case`
    under `cont` scrutinizes as now, draws the label from `ncase` and `p` by `ssa-fresh`,
    compiles the arms by `tail-branches` and `tail-default` at `(some exty)` in mode
    `(some j)`, builds the scope's `tt-case` as `tail-case` does, pushes `(k-open j p exty
    instrs2 scope)` and answers `(er-ok p exty nil st)`; off, it calls `outline` as today.
    `tail` takes the mode, records the open stack's length, and on every `tr-ok` pops
    each `KOpen` above it, innermost first, the block `B` becoming `(block pre (t-cont
    (cons (cont j (cons (pair p ty) nil) nil B) nil) (block nil scope)))`; its `_` arm
    ends in `t-jump` under `(some j)`. `tail-case`, `tail-branches` and `tail-default`
    pass the mode; `build-outline` passes `(none)`. `compile-fn` takes the switch first;
    under it, after `tail`, `kf-fill` walks the block with a label environment of label
    to reads and a register-type list, fills each continuation's reads as §2 states, and
    a read with no type answers `le-skip "continuation: a read without a type"`; off, the
    `TFn` is today's. The header at `:108-115` names both paths. New names are checked
    against the compiler's blob before use (`KOpen`, `k-open`, `kf-` and `tail-go` are
    free at this HEAD).
  - The four callers pass the switch as §2 states.
- **Size:** M, about 135 lines: `lower.chiral` 125 (the fill pass about 45), the rest 10.
- **Build:** the BUILD RULE, first agreement at `C1 == C2`. Before promote, emission at
  the shipping set unchanged: the pre-step blob compiled by `bin/chirality-bin` and by
  the agreed generation, each non-empty, then `cmp` equal. Phase 58 rows whose blobs hold
  a file of this step re-pinned in this commit, each named.

### Step 2: the gate, Phase 120
- **Target:** `tools/test/cont-case.sh`; `prog/gate-cont-case.chiral`, its judge built
  by `judge_build` (`tools/test/judge.sh:51`) with the promoted binary; fixtures under
  `tools/test/samples/e320/`; the `run_phase 120` line, its hunk staged alone.
- **Change:** §4's rows and mutants. The judge compiles each fixture in process twice,
  through `compile-all-p` at `shipping-passes` and at `(cons (p-cont) shipping-passes)`,
  writes both ELFs, lowers the same source through `compile-fn` and `fold` for `ck-fn`
  and through erasure, `reify-fn` and the listing `Mach` for the listing rows
  (`prog/e259-region-buffer.prog:52-63` holds the listing idiom). The shell runs the
  ELFs and hands the exits back. Mutants of `lower.chiral` run on a scratch `lib/`
  (`tools/test/tal-check.sh:98-104`), the judge rebuilt from it, one build at a time
  under `contain.sh`: `tools/test/mutant.sh` builds the shipping compiler, which never
  turns `p-cont` on before step 3.
- **Size:** L, about 350 lines with fixtures.
- **Build:** no compiler source moves: `prog/gate-cont-case.chiral` is in no corpus
  root's closure and `prog/compiler.prog` does not reach it, so no generations run
  (`docs/definitions/working-discipline.md:72`). The judge is built by `judge_build` with
  the binary step 1 promoted, and every mutant build runs alone under `contain.sh`.

### Step 3: the grade, then `p-cont` ships
- **Target:** `lib/lowering/passes.chiral` (`shipping-passes`);
  `tools/test/opt-census.sh`; `tools/test/samples/e39/corpus.tsv` (Phase 58); the
  comments at `lib/lowering/compile-back.chiral:137`, `:239-249` and `lower.chiral:108-115`
  that state the outline as the shipping path.
- **Change:** first `tools/test/pass-set.sh --grade 'p-fold p-peep p-cont'` (with
  `p-packed` if it ships by then), its three readings recorded in
  `records/emitted-speed-arc.md` under `E320`. It proceeds only if the first agreement
  falls by `G4`, every phase's failures are byte or census pins this step re-pins, each
  named with its cause, and no sample root's output differs; otherwise it stops and
  reports. Then `p-cont` joins `shipping-passes`; `opt-census.sh`'s R2 and R3 re-pinned
  to the census at the new set, the outline class gone and every site accounted for
  (`records/author-calls.md:551`); M5 retired with that class; a mutant M7 added, the
  fill pass answering empty reads, convicted by a new refusal class over the
  continuation `TFn`s; the Phase 58 rows whose ELFs move re-pinned. Recorded beside the
  grade: both agreed images' byte sizes and static instruction counts by
  `objdump -D -b binary -m i386:x86-64`, the difference read against the design's
  estimate of about 1,411 (`:156-160`), a reading that sets no bar.
- **Size:** S in `lib/`, about 5 lines with the comments; M in pins.
- **Build:** the BUILD RULE, first agreement at `C2 == C3`. Phases 2, 58, 61, 76, 119 and
  120 run on the promoted binary.

## 4. Conformance gate

- **Baseline:** Phase 120 absent; step 0's phases green on their pins; the census at the
  shipping set showing the outline class.
- **Expected:** Phase 120, "a non-tail case is a continuation, its reads computed (E320)",
  green with every row below and every mutant convicted on its named row; Phases 58, 61,
  76 and 119 green on their re-pins; `opt-census.sh` green on step 3's pins.
- **Named phase:** Phase 120, `tools/test/cont-case.sh` behind
  `prog/gate-cont-case.chiral`, every judgment native (`records/author-calls.md:545-546`),
  every row a run mutant or a `no-mutant:` line (`:549`).
- **What the gate checks before `N8`.** PRB-70 keeps `ck-fn` outside the compiler closure
  (`lib/lowering/compile-back.chiral:239-249`), and `E319`'s SPEC leaves a producer's
  continuations to that producer's gate (`:235-237`). On the shipping path the emitter's
  three halts are the only guards, and this element's output meets them trivially: every
  jump names a label of an enclosing group, passes one source to one parameter, and no
  group holds a continuation past six parameters. The entry's types, every read, and each
  jump's reads against its register file are proved by `ck-fn` in two places and no
  third: the fixtures of rows C1 to C4, and row C5's census, which runs `ck-fn` over
  every `TFn` the lowering produces from the compiler's own blob with `p-cont` on, so
  every continuation this element binds on the compiler is checked at the gate's HEAD. A
  program outside that blob and those fixtures has its entries emitted unchecked until
  `N8`. Under `rd-truthful` an entry's reads move no byte, since a read stays in the slot
  every predecessor wrote (LE52 `:349`), so a wrong read changes the checked claim and
  leaves the emitted code; under `E301`'s `p-packed`, which is off the shipping set until
  `records/author-calls.md:776` is ruled, `place-check` compares each entry at each jump
  inside the compiler (`E319` step 6).
- **Rows**, each fixture compiled with `p-cont` off and on, the two exits compared and
  each `TFn` of the on lowering judged by `ck-fn`:
  - C1, Probe 1 rebuilt from the design (`:96-125`): `g a b` with a three-arm `case` on
    `(i64-cmp a b)` followed by six operations over its result, `a` and `b`, in a
    10,000,000-iteration loop. Off: a `g$0` in the pool. On: no `TFn` named `g$<k>`, the
    listing holds one `#(cont:n)` label and three `jmp`s to it, `ck-fn` accepts `g`; both
    exit 250. Mutant M2, on the scratch `lib/`: `tail`'s jump-mode terminator made
    `t-ret`, so an arm returns where it jumps; the exit differs.
  - C2, a temporary read: a non-tail case as the later argument of a call whose earlier
    argument is a temporary, `(+ (* a 3) (case (i64-cmp a b) ...))`, the shape of
    `x-mov-arg-arg` (design `:190-193`). The judge prints the continuation's reads and
    finds the temporary's register among them at `tt-i64`; `ck-fn` accepts. Mutant M1:
    the fill pass's bound is the function's parameter count in place of the parameter,
    so the reads are cut to the function's parameters, inside the binder environment the
    outline passes; on C2, whose binder environment is exactly `g`'s parameters, this is
    the ledger row's cut to the binder environment; `ck-fn` refuses the body's read of
    the temporary.
  - C3, nesting: (a) two non-tail cases in sequence, `(+ (case a ...) (case b ...))`, the
    second group inside the first's body; (b) a non-tail case inside an arm of another,
    its body ending in a jump to the outer label, the outer's body reading a parameter
    the inner's body reads nowhere else, the judge finding the outer's reads among the
    inner's; (c) a non-tail case as the scrutinee of a non-tail case. `ck-fn` accepts
    each, exits equal. Mutant M3, the ledger row's: `tail` closes nothing in jump mode,
    so a continuation opened in an arm stays open and closes at an outer tail; (b) is
    refused by `ck-fn` or its exit differs. Mutant M3e: `tail` closes down to an empty
    stack in place of its entry length, so an arm's tail closes a continuation opened
    before the arm; (a) and (c) are refused by `ck-fn`, since the second case's arms in
    (a) and the outer arms in (c) are lowered with the first continuation open, and (b),
    with nothing open at its outer case, leaves M3e inert. Mutant M8: the fill pass takes
    a jump's sources and drops its target's reads, which is what reads computed at each
    close would give, the outer's body being unlowered there; (b)'s inner entry lacks the
    outer's parameter and `ck-fn` refuses the jump.
  - C4, reads at their types: a continuation reading a `Str` binder, a data binder and a
    branch field, the judge printing each read's type against the definition's; `ck-fn`
    accepts. Mutant M4: the fill pass types a branch field by the first constructor of
    the data in place of the branch's own, so a two-constructor fixture with different
    field types is refused at the jump. `tal-ty=?`'s two-way `tt-word` wildcard (PRB-74,
    `enforcement/N15`) passes a read declared `tt-word` whatever its definition, so no
    row here proves a `tt-word` read's type, and the fixture declares none.
  - C5, the compiler: a scratch copy of `prog/optimizer-census.prog` with `oc-passes` set
    to `(cons (p-cont) shipping-passes)` (`E280`'s needle,
    `E280-pass-set-grade-SPEC.md:165-170`), run over the compiler's blob: the outline
    class absent, no class added beside step 0's, and the census walker's counts of
    groups (step 0's site count), continuations per group (1), parameters per
    continuation (1), and reads (maximum and the count past six, beside Probe 3's 19 and
    10). Mutant M5c: the fill pass answers empty reads; the census reports a new class
    over the continuation `TFn`s. After step 3 the copy is the census root itself.
  - C6, the off path: with `p-cont` off, C1's pool holds `g$0` and the census at the
    off set shows the outline class as step 0 counted it. Mutant M6: `expr-case` reads
    the switch as always on; the off control finds no `g$0`.
- **Done when:** Phase 120 prints every row ok and every mutant convicted on its named
  row; step 1 converged at `C1 == C2` with shipping emission shown unchanged and step 3
  at `C2 == C3`; the grade's readings and the image figures stand in
  `records/emitted-speed-arc.md` under `E320`; `opt-census.sh` and Phase 58 green on
  step 3's pins.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `ck-fn` on the shipping path: `enforcement/N8`. Until then the census row C5 is the
    only check of the compiler's continuations, at the gate's HEAD.
  - the lowering's linear binders marked `tt-lin`: the row LE52 question 9 owes in
    `lowering-and-emit`. When it lands, the fill pass reads a marked type off its
    definition with no change, and C4 gains a marked read.
  - a read's `tt-word` type unproved by the checker (PRB-74): `enforcement/N15`.
  - Probe 3's sources (`x18w/reads.prog`, `x18w/reads.py`, `x18w/remap.py`,
    `x18w/probe.out`, `x18w/out.txt`) are archived in
    `records/probes/session-5ac3cc62-x18.tar.xz` at `d4c0f2ac`, beside `x18old/`, the
    re-audit's blob and roots at `14d653d2`. Probe 1's fixtures and `ntcase.py` are gone
    (design `:36-40`), and C1 rebuilds Probe 1 from the design.
  - owed research, for `research` runs: how `javac` or ASM's `COMPUTE_FRAMES` derives a
    method's stack map frames from the finished body; how GHC's occurrence analyser
    settles a join point's free variables (FD-201 pins `GHCOCCANAL`, unread for this).
- **Follow-on:** `E321` (`emitted-speed/X22`), contification on the off path and of called-once
  functions; `emitted-speed/X20`, loops on `E319`'s recursive groups; both serial with
  this element on `lower.chiral` and `optimize.chiral`.
- **Related:** [[arcs/parts/emitted-speed-X18]], [[arcs/emitted-speed-arc]] requirements
  2 and 7; [[arcs/parts/lowering-and-emit-LE52]] (`E319`); `E280`, `E294`, `E83`, `E301`;
  [[arcs/enforcement-arc]] `N8`, `N15`; `records/findings.md` FD-19, FD-183, FD-201;
  `records/author-calls.md:545-546`, `:549`, `:551`, `:775`, `:776`, `:781`.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `HEAD` `d4c0f2ac`. **Verdict: PASS.** No blocking FLAG.
`git diff --stat bacbaf98 d4c0f2ac -- lib prog bin` is empty, so §2's reading and Probe 3
stand. Nothing is built: `lib/lowering/passes.chiral`, `tools/test/cont-case.sh` and
`prog/gate-cont-case.chiral` are absent.

- **Probe 3 was captured.** `records/probes/session-5ac3cc62-x18.tar.xz` holds `x18w/`
  (`reads.prog`, `reads.py`, `remap.py`, `probe.out`, `out.txt`), and `probe.out`'s summary
  line is step 0's. §5 read the probes as unarchived and §2 cited a session scratchpad;
  both now cite the archive.
- **The fill pass on nested cases.** Traced on the three shapes of C3 against
  `lower.chiral:357-431`. The label and the parameter are drawn before the arms and the
  body is lowered after the push, so "below the parameter" is "drawn before the case";
  an arm's registers of an earlier sibling sit below a later parameter and are never
  read past their arm. Bodies are filled before scopes, and a jump only names a label
  whose scope encloses it, so every target's reads exist when the jump is met, at any
  depth. The timing change from question 13 is now listed as §2's one refusal. The
  type rule named three instructions with no annotation (`i-bnew`, `i-bget`, `i-blen`):
  as written, a read of a `bbuf-get` result had no type and its def would have skipped
  under `p-cont`. FIX: the checker's types for the three, and the branch's data named
  through `E294`'s `dn`.
- **No cap on reads.** Held against `E319`'s SPEC: the halts at `ti-cont` and erasure
  count parameters (`:186-191`, `:275-277`); a jump loads one source and stores one
  parameter by `emit-args-res` and `stp`, so the parallel move has one element and no
  cycle; `store-params` writes every function parameter's slot at entry
  (`emit-core.chiral:554-558`, `:570`), so a read in a slot holds on the slot path under
  `rd-truthful` and `rd-param`. FIX: "a read costs no move" scoped to the slot path,
  `p-packed` placing reads by the certificate; the 32 outlines past six now read as jumps
  of one source.
- **Step sizing and the build rule.** Each of steps 1 to 3 is one commit; steps 1 and 3
  carry the rule and their first agreement, `C1 == C2` with emission shown unchanged and
  `C2 == C3`. FIX: step 2 states why it runs no generations.
- **Phase 120.** Free: `run_phase` lines end at 100 at `HEAD` and in the working copy,
  whose uncommitted hunk (`run_phase 46`, another lane's) claims nothing past it; 117,
  118 and 119 are `E316`'s, `E318`'s and `E319`'s; `E321`'s SPEC, untracked, claims no
  phase.
- **Gate rows and mutants against the design.** The ledger row's checks map to C1, C2,
  C3, C5, step 3's grade and image figures; its three mutants to M1, M2 and M3. FIX: M3
  as drafted closed too early, convicted on (a) and (c) and inert on (b); the ledger's
  mutant closes too late, so M3 is now that one on (b), the drafted one stays as M3e on
  (a) and (c), and M8 convicts the fill pass dropping a target's reads on (b), whose
  fixture now has the outer reading a register the inner does not. M1's cut equals the
  binder environment on C2, said so.
- **Before `N8`.** §4 states it: `ck-fn` reaches only Phase 120's fixtures and C5's
  census copy, as `E319`'s SPEC leaves to this producer (`:235-237`).
- **Citation truth.** Opened at `HEAD`: `lower.chiral:17`, `:21`, `:108-115`, `:124`,
  `:158-161`, `:211-212`, `:239`, `:288-476`; `optimize.chiral:28-29`, `:149-172`;
  `check.chiral:138-145`, `:261-268`, `:305-344`; `ssa.chiral:15-52`;
  `compile-back.chiral:15-21`, `:137`, `:239-249`, `:267`, `:367-377`, `:398`;
  `prog/optimizer-census.prog:160`; `prog/e259-region-buffer.prog:52-63`, `:126`;
  `tools/test/opt-census.sh:59-62`, `:73-87`, `:292-298` (FIX from `:294-297`);
  `judge.sh:51`; `tal-check.sh:98-104`; `working-discipline.md:15-50`, `:35-41`, `:72`;
  `E280` SPEC `:134-144`, `:165-170`; `E319` SPEC `:121-131`, `:186-191`, `:235-237`,
  `:275-277`; `E83` SPEC `:271`; `E294` SPEC `:30-39`; LE52 `:306-317`, `:349`,
  `:353-356`; the design's `:36-40`, `:81`, `:96-125`, `:156-196`, `:273-289`,
  `:392-424`, `:440-471`; `records/author-calls.md:545-546`, `:549`, `:551`, `:775`,
  `:776`, `:781`; FD-19's route, FD-183's pins as quoted, FD-201's `GHCOCCANAL`. FIX: the
  `tt-case` row read `E83`'s field as landing beside `E294`'s, where `E294` stops `E83`
  for a revisit in which it gives way.
- **Prior art.** §2 names FD-183 and FD-19 and the queries run for when a producer
  computes a frame; the owed research stays §5's.

⚑ *2026-11-19, from `lowering-and-emit/LE76`'s design (R5): the writer `LE76` adds to `E363`'s settle step (parameters from the walk at the single call, the result from every return) applies at this element's continuation entry too.*
