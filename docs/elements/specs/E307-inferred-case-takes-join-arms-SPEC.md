---
element: E307
slug: inferred-case-takes-join-arms
title: **An inferred case takes the join of its arms' types**
design: arcs/parts/checker-core-CK48.md
status: audited
updated: 2026-11-09
---

# E307 SPEC: **An inferred case takes the join of its arms' types**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK48.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `85e054fa`, promoted `bin/chirality-bin` sha256 prefix `c455d4ad46b474a3`;
`git log 2691573d..HEAD -- lib bin` is empty and the working tree's `lib/` equals `HEAD`'s, so
every line the design and its audit read still holds. No compile, build, suite or census ran
in this run; static reads and greps only. The design's probes sit in the session scratchpad
under `ck48/p/` (rows `j`, `k`) and `ck48/a/` (the audit's), each a `.chiral` beside its
`.out`; step 4 restates each one a row relies on as a tracked subject.

**Order.** The kernel order is the design's (`docs/arcs/parts/checker-core-CK48.md` §6, the
kernel-order table): after `E276` (built, `docs/elements/ledger.md:529`), `E277` (rebuilding
now, `:530`, holding the `bin/chirality-bin` lock), `E278` and `E279` (`:531-532`), `E286`
(`:539`), `E291` (`:544`), `E289` (`:542`) and `E290` (`:543`); the design's `E292`, `E293`
and `E295` re-take nothing. Every one of them edits `lib/typing/kernel.chiral`, one writer at a
time, and each step here re-takes its targets by text over whichever has landed. `E286` is
load-bearing twice: R5 and L3 need its push in the base, and its Phase 83 judge's MT5 set
loses A7 when this element lands (step 3).

## 1. Deliverable

- **After this runs:** an inferred `case` whose later or default arm the running refinement
  refuses takes the join of the two types, or `I64` where the join keeps no bound, so
  PRB-48's `(let (m (case (<i a b) (true a) (false b))) m)` checks; a constructor's type
  parameter takes the same join over its arguments, so `(mk x 50)` with `x : [0, 9]` checks
  (PRB-210); every consumer an arm can violate still refuses, a checked `case` never widens,
  and every program that checks today checks with today's types.
- **Chosen shape:** Shape A, widen on refusal in infer mode, with the slot half folded from
  `checker-core/CK58` (design §5, questions 1 to 7 and 10). Questions 8 and 9 were deferred
  here: the mode is a fourth field on `CaseSt` (§2, the mode row), and the gate is Phase 108,
  native (§2, the gate rows).
- **Non-goals:**
  - The gap a hull leaves between two ranges, and what follows from it: the join's lost
    associativity (L2) and a slot solved at a gap join under `E286` (L3). Both are
    `checker-core/CK59`'s (`docs/arcs/checker-core-arc.md:677`); this element pins today's
    reading of each and changes neither.
  - A literal's point at `infer` (design question 2), facts a value holds about itself
    (question 5), a checked `case` at a refined want (`E286`).
  - Inlining the two workarounds (`prog/paren-audit.prog:103-109`,
    `tools/test/samples/e173_matcher.prog:100-105`): design §6, "Needed and unrostered".

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's prior art is `records/findings.md` `FD-195`: Apron's interval join returns the
other operand at bottom and takes `bound_max` of both ends (`CKJAPITV:481-482`), Liquid Types
keep the qualifiers every branch proves (`CKJLIQ:100`), and Java types a standalone
conditional at `lub` (`CKJJLS15:12035`). The SPEC's own forks are internal to the tree: where
the mode bit lives and the gate's home. Both follow tree precedent (`CaseSt`'s existing
fields; `E286`'s native gate), so no outside source was owed.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `CaseSt`, `lib/typing/kernel.chiral:433` | a mode bit on `CaseSt` or a second constructor (design question 8) | `(cst (rty (Maybe Value)) (joined (Maybe (List Qty))) (covered (List Str)))`; built at `:1547` and `:1559`, matched at `:1510` and `:1565`. `check-case`'s caller already states the mode: `infer` passes `none` (`:965`), `check-body` passes `(some want)` (`:1171`); after the first arm `rty` is `(some …)` either way, so the mode is lost there | constrains: a fourth field `(inf Bool)`, seeded at `:1559` as `expected` is `none`, carried at `:1547`, read where the widen runs. A second constructor would double the two matches for one bit |
| `proc-branch2`'s checked arm, `:1537-1538` | a refused check in infer mode with a refinement running widens | `((some rtv) (case (check sig ctx2 amb body rtv) ((ck-err m) (cr-err m)) …))`; `proc-branch2` receives `rty`, `joined`, `covered` as separate arguments (`:1527`) from `case-branches`' match (`:1510`) | constrains: `proc-branch2` gains the `inf` argument, passed from `:1510`, and its `ck-err` arm calls the widen with `m` as the refusal it returns on any failure |
| `case-with-default`, `:1573-1580` | the default arm widens the same way | `((some rt) (case (check sig c amb d rt) ((ck-err m) (tc-err m)) …))`, called from `finish-case` (`:1567`) | constrains: `case-with-default` gains `inf` from `finish-case`'s match; the default infers in `c`, which binds no field, so its `ensure-escapes` is `(ensure-escapes c c rt …)` and cannot refuse |
| the escape check, `ensure-escapes`, `:1492-1503` | the widened arm crosses it with `jg-esc-binders`, as the first arm does (`:1534`) | `E276`'s four-argument form, `(ensure-escapes c ctx2 rt (jg-esc-binders))` at `:1534` | agrees. Probe `e2` (a later arm `(pick-lt v)` with `v` a field) is refused today, *"cannot prove refinement"*, and stays so: the widen's escape check refuses and the check's refusal returns. With the escape check off, the arm's type `(< v)` joins `(<= 5)` to top and `e2` checks (MJ10) |
| the join's inputs, `base-cns`, `:1744-1748` | an arm type `(v-refine b2 c2)` with `b2` converting to `I64`, or `I64`, joins; any other refuses | `base-cns` answers `c-top` for `I64`, the constraint for a refinement over `I64`, `none` otherwise | agrees: the widen reads the arm's constraint through `base-cns`, `none` returning the check's refusal (k01's `type mismatch`) |
| the drop to the base, `c-is-top`, `:1629-1631` | a top join gives `I64` | the four-part test | agrees: a join `c-is-top` reads top gives `(v-primty "I64")`, else `(v-refine (v-primty "I64") j)` (k02m) |
| the join, `lib/typing/refine.chiral` | `c1 ⊔ c2`: an empty side the identity, the lower floor, the higher ceiling, holes the other side also excludes, facts in both (design §4 A) | `Constraint` at `:13-18`; `is-empty` `:63-72`; `fact-mem` `:82-84`; `entails` `:93-102`; no `join`, `meet`, `lub` or `hull` in the file (design §2) | agrees: `c-join` and four part-joins, the floor, the ceiling, the holes (a hole kept where the other side holds it or lies outside its range), the facts (`fact-mem` both ways) |
| `solve-slots`' solved-slot arm, `:1351` | a later argument at a slot holding a refinement is checked first, then widened by the same join on refusal | `((some x) (solve-slots sig c amb np frest arest slots))`; the empty-slot arm infers at `(seat-at (i->qty q) amb)` (`:1352-1354`) | constrains: on `x = (v-refine …)`, `check sig c (seat-at (i->qty q) amb) arg x`; on `ck-ok` the slot stays; on `ck-err`, `infer` at the same seat, and a type `base-cns` reads joins into the slot through the widen's join and drop; an `infer` refusal or a `none` leaves the slot as it is, so `con-check` (`:1302`) returns today's refusal. Any other `x` skips, as today |
| `E290` at `:1353` | `E290` keeps an argument's refusal at an empty slot; this edit is the solved-slot arm beside it | `E290` unbuilt (`docs/elements/ledger.md:543`) | constrains: step 0 re-takes `:1351`'s arm by text after `E290` |
| `E291` | moves the arity comparison ahead of `solve-con-params` | unbuilt (`:544`) | agrees: it leaves `solve-slots`' arms |
| `E286`'s MT5 | its red set loses A7 (design §6, the `E286` row) | `docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md:402` predicts MT5 reds A1, A3 to A8; its judge is `prog/gate-refine-push.chiral` (`:158`), Phase 83. Of those rows only A7 (`:359`) has a first arm that is a variable; A1, A3, A4, A5, A6 and A8 (`:352-358`) open on a literal, which infers at `I64` and never widens | constrains: step 3 edits the judge's MT5 prediction to drop A7, beside a dated note, as the build lands |
| `E286`'s MT2 and MT3 needles | untouched | both take `((some rtv) (case (check sig ctx2 amb body rtv)` as their needle (`E286` SPEC `:398`, `:400`), the line step 1 edits below | constrains: step 1 keeps that text verbatim and once in `kernel.chiral`, and edits only the `ck-err` arm under it; step 3 re-checks both needles match once on the built source |
| the compiler's own source | holds no inferred case that widens (design §2's census) | the census is the design's: an s-expression walk over 845 files under `lib/`, `prog/` and `tools/test/` finds 285 inferred cases, zero first arms narrowed by an enclosing guard, and four bare-variable first arms each read as unrefined (design §2, "Census over the tree") | constrains: step 0 re-runs the walk over the base, and step 1 runs the BUILD RULE with `C1 == C2` expected |
| the gate's home, design question 9 | as `E286`'s | `records/author-calls.md:545-546` rule every gate native; `E286` uses `prog/gate-refine-push.chiral` with a driver (`E286` SPEC `:62`, `:158`) | constrains: `prog/gate-case-join.chiral` (judge), `tools/test/case-join.sh` (driver), `tools/test/samples/e307/` (subjects); `git grep` finds none of `case-join`, `samples/e307` or `c-join` under `lib/`, `prog/` or `tools/` |
| the phase number | the next free | the highest `run_phase` is 100 (`tools/test/run-tests.sh:424`); drafted SPECs claim 101 to 107, 106 `E302`'s (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md:143`) and 107 `E306`'s (commit `ccd99c70`); `git grep "Phase 108"` finds only this file | constrains: Phase 108, re-checked at step 0 |

- **Constraints carried into §3:** `CaseSt` gains `inf` at its four sites; `proc-branch2` and
  `case-with-default` take it as an argument; the widen is one helper called from both and
  from `solve-slots`' solved-slot arm, sharing the join and the drop; every failure inside it
  returns the refusal the check produced; `E286`'s MT5 prediction moves with the build and its
  MT2 and MT3 needle survives it; Phase 108.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Two commits of compiler source and one of the gate. Step 1 lands the join and both case sites,
step 2 the slot half; the gate's rows split between them so each promotion is measured by its
own rows.

### Step 0: re-checks, no commit

- Phase 108 free: no `run_phase 108` in `tools/test/run-tests.sh`, and no SPEC, arc part or
  record naming it.
- `E277`, `E278`, `E279`, `E286`, `E291`, `E289` and `E290` read in
  `docs/elements/ledger.md`; each built one is in the base. Every line cited in §2 re-taken by
  text; a moved line is re-pinned and not re-decided.
- The design's probes re-run with the promoted binary, one `bin/chirality check` each: `j12`
  `OK`, `j13` refused, `s1m`, `s2m`, `s6t`, `o2m`, `g1e` `OK`, `s6a`, `o1m`, `g1m`, `e2`
  refused *"cannot prove refinement"*, `e1` refused *"case branch type mentions branch
  binders"*. A verdict that moved is a kernel element landing in between, read before step 1.
- The design's census re-run over the base: the s-expression walk (`ck48/tools/scan.py`,
  run with `python3 -I` against the tree root) reports 285 inferred cases over 845 files, zero
  first arms narrowed by an enclosing guard, and the four bare-variable first arms
  (`lib/surface/parse.chiral:265`, `prog/scriba/command-loop.chiral:598`, `:1445`,
  `prog/prapanca/core/flow.chiral:692`) still unrefined; none moves. A count that moved is
  read case by case before step 1: an inferred case with a refined first arm in the compiler's
  closure changes the expected first agreement from `C1 == C2`.
- The gate-check baseline saved for the suite, ledger-lint and the lens check; the census of
  roots that check, by `bin/chirality check` on every root under `prog/` and every gate
  subject, saved as the before half of row S.

### Step 1: the join, the mode, the case widen

- **Target:** `lib/typing/refine.chiral`; `lib/typing/kernel.chiral` at `CaseSt` (`:433`),
  `case-branches` (`:1510`), `proc-branch2` (`:1527-1538`), `branch-finish` (`:1547`),
  `check-case` (`:1559`), `finish-case` (`:1565-1567`), `case-with-default` (`:1573-1580`).
- **Change:**
  - `refine.chiral`, after `entails`: `c-join : (-> Constraint Constraint Constraint)`. `is-empty`
    of either side answers the other. Else the floor is none when either is none, otherwise the
    lower; the ceiling none when either is none, otherwise the higher; the holes, each of either
    side's holes the other side holds as a hole or lies strictly below the other's floor or
    strictly above its ceiling, a none bound admitting nothing past it;
    the facts, those of the left `fact-mem` finds in the right. A comment states that the join
    is least under `entails` up to the gap between two ranges, which `checker-core/CK59` owns.
  - `kernel.chiral`: `CaseSt` gains `(inf Bool)`; `:1559` seeds `(cst expected none nil
    (case expected (none true) (_ false)))`, since neither `kernel.chiral` nor
    `prelude/prelude` defines a `Maybe` test;
    `:1510` and `:1565` match four fields; `:1547` carries `inf`.
  - `widen-ty : (-> Value Value (Maybe Value))`: the running type `(v-refine b1 c1)` with
    `base-cns` of it `(some c1)` and `base-cns` of the arm's type `(some c2)` answers
    `(some (v-primty "I64"))` when `(c-join c1 c2)` is top by `c-is-top`, else `(some (v-refine
    (v-primty "I64") (c-join c1 c2)))`; anything else `none`.
  - `proc-branch2` takes `inf`; its `ck-err m` arm, when `inf` is true and `rtv` is a
    `v-refine`, infers `body` in `ctx2`, crosses `(ensure-escapes c ctx2 rt (jg-esc-binders))`,
    and on `widen-ty rtv rt2 = (some w)` calls `branch-finish` with `(some w)` and the arm's
    usage; every other outcome is `(cr-err m)`.
  - `case-with-default` takes `inf` and widens the same way in `c`.
  - A comment above `widen-ty` states the rule: a widen runs only where today's check refused,
    in infer mode, so an inference that succeeds today is unchanged (design §5.1).
- **Order inside the step, each run one at a time through `bin/chirality` or
  `tools/contain/contain.sh -m 1024`:**
  1. Edit both files over a worktree of `HEAD` with the kernel order's landed elements in it.
  2. Run the BUILD RULE in full ([[working-discipline]]): `C1` from the promoted binary, `C2`,
     a non-empty check before every `cmp`, a stop at `C4`; the expected first agreement is
     `C1 == C2`.
  3. With the candidate: step 4's A1 to A12, A16, R1 to R8, R11 to R14, C1 to C3, C5, L1 and
     L2 subjects, by
     hand, each at its predicted verdict; `j12` refused (the case half alone, design §2's
     census), which step 2 closes; Phase 83 red at MT5 alone if `E286` is built, closed by
     step 3; the suite otherwise green beside step 0's baseline.
  4. Promote.
- **Size:** `refine.chiral` about 28 lines; `kernel.chiral` about 40 (the mode 6, `widen-ty`
  10, the two sites 20, declares 4). M.
- **Commit:** one, by pathspec, naming `C1 == C2` and the subjects read.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: the slot half

- **Target:** `lib/typing/kernel.chiral` at `solve-slots`' solved-slot arm (`:1351`).
- **Change:** on `(some x)` with `x` a `v-refine`: `(check sig c (seat-at (i->qty q) amb) arg
  x)`; `ck-ok` recurses with the slots as they are; `ck-err` infers `arg` at the same seat and,
  on `(tc-ok ty u)` with `widen-ty x ty = (some w)`, recurses with `(slot-set slots p w)`;
  every other outcome recurses with the slots as they are. Any other `x` recurses as today.
  The arguments share `c`, so no escape check runs. A comment names PRB-210 and the rule.
- **Order inside the step:** the BUILD RULE as step 1, `C1 == C2` expected; with the
  candidate, step 4's A13 to A15, R9, R10 and C4 subjects at their verdicts and `j12` `OK`
  again; the suite green beside step 1's state. Promote.
- **Size:** about 14 lines. S.
- **Commit:** one, by pathspec, naming `C1 == C2`.

### Step 3: `E286`'s MT5 re-pin

- **Target:** `prog/gate-refine-push.chiral`, if `E286` is built; else nothing, and `E286`'s
  SPEC carries the want when it builds after this element.
- **Change:** MT5's predicted red set drops A7, since under MT5 the whole case goes to
  `check-against`'s `infer` (`kernel.chiral:1683`) and the join answers `N` (design `j18`);
  a dated note appended at the file's end names this element. The step also confirms MT2's and
  MT3's needle (`E286` SPEC `:398`, `:400`) matches once in the built `kernel.chiral`.
- **Build:** a judge, outside the compiler's closure, built by `judge_build`. Phase 83 green.
- **Size:** about 8 lines. S. One commit, or folded into step 4's.

### Step 4: Phase 108

- **Target:** new `prog/gate-case-join.chiral` (the judge), new `tools/test/case-join.sh`
  (the driver), new `tools/test/samples/e307/` (the subjects), one line of
  `tools/test/run-tests.sh`, the ledger row (`docs/elements/ledger.md`, `E307`) and the
  roster row `checker-core/CK48` to `built` with the phase named.
- **Change:** §4's rows and mutants. Each subject is one `bin/chirality check` source; the
  driver checks each with the compiler under test and hands the judge one line per row, the
  verdict and the last line of stderr. The judge, built by the promoted binary through
  `judge_build` (`tools/test/judge.sh:51`), imports `prelude/prelude`, `prelude/string` and
  `ports/stdio` and no `typing/` module, so its closure holds nothing it judges
  (`records/author-calls.md:545-546`). The mutants are compilers built through
  `mutant_build` (`tools/test/mutant.sh:130`), each one edit applied over a scratch `lib/`
  and refused unless its needle matches once (`tools/test/region-buffer.sh:57-66`'s `edit`);
  each red set is predicted in the judge and compared, as Phase 61's are. `run_phase 108 "an
  inferred case takes the join of its arms (E307)"   case-join.sh` after the last line of the
  dispatch table, staged alone, since the working tree holds other lanes' lines there.
- **Size:** about 480 lines: judge 185, driver 120, 42 subjects about 175. M.
- **Build:** no compiler source changes. The step re-checks that none of its files is in
  `prog/compiler.prog`'s closure.

## 4. Conformance gate

- **Baseline:** Phase 108 does not exist. PRB-48's repro is refused, *"load: cannot prove
  refinement"* (design §2); `j13` `(mk x 50)` is refused; `j12` checks; the census of roots
  that check is step 0's.
- **Expected:** Phase 108 green, every row at its verdict, each mutant at its predicted red
  set. `N` is `(refine I64 (>= 0))`, `Y` `(refine I64 (>= 5) (<= 20))`, byte `(refine I64 (>=
  0) (< 256))`; each source is the design probe named, restated. A subject is the probe's
  unascribed spelling, the one the design's *today* column measured. A probe file whose first
  arm is ascribed to `J` is a model (design §2, "A *model* measures the join") and is never a
  subject: `j07b`, `j08b`, `j09b`, `k02` and every `…m` file under `ck48/p/` are models. So R2,
  R3 and R4 are `j07`, `j08` and `j09` with the consumer swapped, and A12 is `k02t`. The rows
  the audit added sit under `ck48/v/`, each beside its model.

  | row | subject (design probe) | today | after |
  |---|---|---|---|
  | A1 | PRB-48's repro, `min` at `I64` (`j01`) | refused | `OK` |
  | A2 | A1 with the arms swapped (`j02`) | refused | `OK` |
  | A3 | PRB-29's `mx` (`j03`) | refused | `OK` |
  | A4 | `x : N`, `y : Y`, the `[0, 20]` join into a byte consumer (`j05`) | refused | `OK` |
  | A5 | the `(<> 0)` join into `need-nz` (`j08`) | refused | `OK` |
  | A6 | the `(< n)` join into `need-lt n` (`j09`) | refused | `OK` |
  | A7 | a default arm joined to `I64` (`j10`) | refused | `OK` |
  | A8 | a nested case widened twice, `[0, 40]` into byte (`j14`) | refused | `OK` |
  | A9 | an empty first arm joined to `I64` (`j15`) | refused | `OK` |
  | A10 | the e173 inline spelling (`ck48/t/e173_inline.prog`) | refused | `OK` |
  | A11 | an empty first arm the join's identity, into `(>= 5)` (`k03`) | refused | `OK` |
  | A12 | a top join dropped to `I64` under a `List` parameter (`k02t`; `k02` is its model) | refused | `OK` |
  | A13 | the case ahead of `50` at one slot (`j12`, model `s2m`) | `OK` | `OK` |
  | A14 | `(mk x 50)`, `x : [0, 9]` (`j13`, model `s1m`) | refused | `OK` |
  | A15 | `(mk x y)`, `x : [0, 9]`, `y : [5, 20]`, the field into byte (`s3m`) | refused | `OK` |
  | A16 | `x : (<> 0) (<= 100)`, `y : [101, 200]`, `(case g …)` into `need-nz`: the hole lies below `y`'s floor and is kept (`ck48/v/a16`, model `a16m`) | refused | `OK` |
  | R1 | the `[0, 20]` join into `(< 10)` (`j06`) | refused | refused, *"cannot prove refinement"* |
  | R2 | a join to `I64` into byte: `j07`'s arms, `x : N` narrowed to `[0, 9]` and `z : I64`, into `need-b` (`ck48/v/r2`, model `j07b`) | refused | refused, the same |
  | R3 | the holes join into `(< 10)`: `j08`'s arms into `need-lt10` (model `j08b`) | refused | refused, the same |
  | R4 | the facts join into byte: `j09`'s arms, `x : (< n) (<= 10)`, `y : (< n) (>= 0)`, into `need-b` (`ck48/v/r4`, model `j09b`) | refused | refused, the same |
  | R5 | a case pushed at byte with an arm at 300 (`k06`, needs `E286`) | refused | refused, the same |
  | R6 | a `Str` arm against a refined first arm (`k01`) | refused | refused, *"type mismatch"* |
  | R7 | facts on one side only (`k04`) | refused | refused, *"cannot prove refinement"* |
  | R8 | a hole on one side only (`k05`) | refused | refused, the same |
  | R9 | A15's field into `(< 10)` (`s4m`) | refused | refused, the same |
  | R10 | `(mk x "s")` (`s5t`) | refused | refused, *"type mismatch"* |
  | R11 | a widened arm naming its field, `(pick-lt v)` (`e2`) | refused | refused, *"cannot prove refinement"* |
  | R12 | the floor half: `j05`'s arms, `[0, 9]` and `[5, 20]`, into `need-ge5` (`ck48/v/r12`, model `r12m`) | refused | refused, the same |
  | R13 | a hole at the other side's floor: `x : (<> 0)`, `y : [0, 9]`, into `need-nz` (`ck48/v/r13`, model `r13m`) | refused | refused, the same |
  | R14 | an empty first arm and `y : [5, 20]`, `k03`'s arms into `need-lt10` (`ck48/v/r14`, model `r14m`) | refused | refused, the same |
  | L1 | a literal first arm fixes `I64`, into byte (`j16`) | refused | refused, the same |
  | L2 | three arms across a gap into `need-ne5`, orders `a b c` and `c a b` (`o1m`, `o2m`); `checker-core/CK59`'s | refused, refused | refused, `OK` |
  | L3 | a slot solved at a gap join into `need-ne1` (`g1m`, needs `E286`); `checker-core/CK59`'s | refused | refused, *"cannot prove refinement"* |
  | C1 | the case after the solving argument, `(mk 50 (case …))` (`j19`) | `OK` | `OK` |
  | C2 | a later `nil` checked against the running type (`j11`) | `OK` | `OK` |
  | C3 | a fitting literal keeps the refinement (`j04`) | `OK` | `OK` |
  | C4 | `(mk x 5)` keeps `[0, 9]`, its field into `(< 10)` (`s6t`) | `OK` | `OK` |
  | C5 | a first arm naming its field (`e1`) | refused | refused, *"case branch type mentions branch binders"* |
  | C6 | the PRB-48 shape returned at `I64`, checked (`j17`) | `OK` | `OK` |
  | S | the census of roots that check, step 0's list | the before half | equal |

  L2 and L3 pin today's reading of `checker-core/CK59`'s limits; when `CK59` builds, its
  run moves them. L2's after verdicts are the two models' (design §4 A).
- **Named phase:** Phase 108, `tools/test/case-join.sh`, judged by
  `prog/gate-case-join.chiral`.
- **Mutants, each run, each red set predicted in the judge:**

  | mutant | edit | red |
  |---|---|---|
  | MJ1 | the case widen off: `proc-branch2`'s and `case-with-default`'s `ck-err` back to the refusal | A1 to A12 and A16 refused; L2's order `c a b` refused; L3 `OK` (needs `E286`) |
  | MJ2 | the widen in check mode: `inf` read as true | R5 `OK` (needs `E286`) |
  | MJ3 | the floor and ceiling met for hull: the higher floor and the lower ceiling where both sides hold one, the none rule kept | R1 and R12 `OK`; A15 refused; L2's order `a b c` `OK`; L3 `OK` (needs `E286`) |
  | MJ4 | facts united | R7 `OK` |
  | MJ5 | holes united | R8 and R13 `OK` |
  | MJ6 | `c-join`'s emptiness test off | A11 refused |
  | MJ7 | top kept as a refinement in `widen-ty` | A12 refused, *"type mismatch"* |
  | MJ8 | the slot widen off: `solve-slots`' solved-slot arm back to the skip | A13, A14, A15 refused |
  | MJ9 | the slot joined without its check: the `check` skipped, the `infer` and join always run | C4 refused (`s6a`) |
  | MJ10 | the widen's `ensure-escapes` skipped | R11 `OK` |
  | MJ11 | the none rule off: a side's none floor or ceiling read as the other side's bound | R2 and R4 `OK`; A12 refused, *"type mismatch"*; A13 and A14 refused |
  | MJ12 | the hole test inclusive: a hole at the other side's floor or ceiling read as outside | R13 `OK` |
  | MJ13 | the outside clause off: a hole kept only where both sides hold it | A16 refused; L2's order `c a b` refused |
  | MJ14 | the emptiness test answers the empty side | R14 `OK` |

  MJ1's set holds A13 at `OK`: with the case widen off, its slot comes from `50` as today
  (design §7, FIX 5). Under MJ1, L3's case is refused at the empty slot, `z` solves the slot,
  and `E286` pushes `z`'s type through the case at `con-check`, so the field reads `z` and
  `need-ne1` checks, as `g1e` models; `E290` reports a kept refusal only when the slot stays
  empty, so its order leaves this. MJ3's empty join `[2, 0]` is the identity at the next arm or
  argument, which moves L2's `a b c` and L3 to `OK`, and the slot's empty-then-widened type no
  longer holds `x` at `con-check`, which refuses A15. MJ11 and MJ7 differ on A12: a join with
  `I64` that keeps the other side's bounds stays a refinement under `List`. MJ3's R12 and A15,
  MJ11's R2, R4 and A12, MJ12's R13 and MJ14's R14 were measured on a model at the mutant's
  `J` (`ck48/v/mj*`); MJ11's A13 and A14 are `j12`'s and `j13`'s measured refusals at a slot
  of `[0, 20]` and `[0, 9]`; the L2 and L3 entries are by reading. Each mutant's needle is one line of the built source, read at step 4 off
  the promoted file.
- **Beside the phase:** every other phase green beside step 0's baseline; Phase 83 green with
  MT5's set less A7 (step 3).
- **Done when:** Phase 108 is green with every row at its verdict and MJ1 to MJ14 reading their
  sets; row S equal; step 1's and step 2's promoted binaries each came out of `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The gap between two ranges, the join's lost associativity and a slot solved at a gap
    join: `checker-core/CK59` (`docs/arcs/checker-core-arc.md:677`), pinned here as L2 and L3.
  - A literal at its point under `infer`: refused by `checker-core/CK36` and `CK39` §5
    question 2 (design question 2).
  - Facts a value holds about itself: design question 5, no owner taken.
  - PRB-48, PRB-29 and PRB-210 close in `records/lenses/problems.md` on Phase 108 green, by
    that file's own lane.
  - The two workarounds stay; inlining `prog/paren-audit.prog`'s costs a 636 MB check (design
    §6, "Needed and unrostered"), unrostered.
- **Follow-on:** `checker-core/CK59`.
- **Related:** [[arcs/parts/checker-core-CK48]], [[arcs/checker-core-arc]],
  `records/lenses/problems.md` PRB-29, PRB-48, PRB-210, `records/findings.md` FD-02, FD-195;
  `E276`, `E277`, `E278`, `E279`, `E286`, `E289`, `E290`, `E291`.

## 6. SPEC audit, 2026-11-09

Verdict **PASS**. Code read at `HEAD` `4a52d15b`; `git log 85e054fa..HEAD -- lib bin` is empty,
so §2's lines hold. Every cited `kernel.chiral` line was re-read by text: `CaseSt` `:433`, the
two `check-case` callers `:965` and `:1171`, the solved-slot arm `:1351`, `ensure-escapes`
`:1492`, `case-branches` `:1504`, `proc-branch2` `:1527`, `branch-finish` `:1547`,
`check-case` `:1559`, `finish-case` `:1565`, `case-with-default` `:1573`, `c-is-top` `:1629`,
`check-against`'s `infer` `:1683`, `base-cns` `:1744`. Audit probes sit under `ck48/v/`, each a
`.chiral` beside its `.out`, run on the promoted binary.

| # | check | finding | action |
|---|---|---|---|
| 1 | citation truth | the phase row said `run_phase` reaches 106; the highest is 100 (`tools/test/run-tests.sh:424`) and 101 to 107 are claimed by drafted SPECs | FIX, §2 |
| 2 | code-forces honesty | `E286`'s MT2 and MT3 needle is the line step 1 edits (`E286` SPEC `:398`, `:400`); the SPEC did not keep it | FIX, a §2 row, step 3 re-checks it |
| 2 | code-forces honesty | `E286`'s MT5 rows re-read: only A7 opens on a variable, so A7 alone leaves MT5's set | holds |
| 3 | plan sizing | step 0 re-ran the root census for row S and skipped the design's 285-case walk, the measurement behind `C1 == C2` | FIX, step 0 re-runs the walk |
| 4 | gate soundness | R2, R3, R4 and A12 named model files (`j07b`, `j08b`, `j09b`, `k02`), whose first arm is ascribed to `J`; restated, they never reach `c-join`, and A12's model checks today | FIX, §4 names the unascribed subjects |
| 4 | gate soundness | with the real R4, MJ3 as one edit in the both-sides branch leaves R4 refused, and no row held a floor that one arm proves | FIX, R12, MJ3's set corrected |
| 4 | gate soundness | four join clauses had no killing row: the none rule, the hole test's strictness, the outside clause, the emptiness identity's side | FIX, R13, R14, A16, MJ11 to MJ14 |
| 4 | gate soundness | MJ1's and MJ3's sets omitted L2, L3 and A15, which they move | FIX, sets extended |
| 4 | gate soundness | slot half: `con-check` re-checks every argument at the final type parameters (`:1302`), so a slot widen cannot admit an argument outside the slot; A13 to A15, C4 (`s6a` under MJ9) and MJ8 hold | holds |
| 5 | residue | `checker-core/CK59` is a roster row (`docs/arcs/checker-core-arc.md:677`); every `E#` named is minted | holds |

Prior art: the join's shape rests on `FD-195` (design §5); the audit's forks are internal to
the tree, so no outside source was owed.
