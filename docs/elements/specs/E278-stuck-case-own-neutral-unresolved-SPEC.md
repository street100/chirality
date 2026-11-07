---
element: E278
slug: stuck-case-own-neutral-unresolved
title: **A stuck case is its own neutral, and an unresolved variable equals nothing**
design: arcs/parts/checker-core-CK42.md
status: draft
updated: 2026-11-07
---

# E278 SPEC: **A stuck case is its own neutral, and an unresolved variable equals nothing**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK42.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `57180634`; `HEAD` reached `b1275bb3` while this ran, with `tools/test/run-tests.sh`
(the `contain.sh` re-exec, `1c901ab2`) the only change under `lib`, `prog`, `bin` or `tools`.
`lib/typing/kernel.chiral` last changed at `5fb30345`, before the design's `724951dc`, so every
kernel line the design cites holds. Every `lib/` and `tools/` line below was read by `git show HEAD:`,
since the shared working tree carries other lanes' uncommitted edits. Probes ran on `HEAD`'s
`bin/chirality-bin`, sha256 `17a6769dc042…`, the binary the design probed, over a `git archive` of
`bin`, `lib` and `prog` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e278s/`, each one
`bin/chirality check`. Where a probe needed §3's kernel, the archive's `lib/typing/kernel.chiral` was
replaced by `HEAD`'s with §3's blocks and `E276`'s walk applied
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e278-scripts/apply.py`,
each old block matched once), and a root importing `typing/kernel` was checked, which type-checks the
kernel's text. No program was run and no compiler was built.

## 1. Deliverable

- **After this runs:** a `case` whose scrutinee is a neutral evaluates to a case neutral that keeps
  the scrutinee, the environment, the arms and the default, and conversion equates two of them only
  when the scrutinees convert, the arms agree by position with each pair of bodies converting at fresh
  levels, and the defaults agree; a variable read past the end of an environment or a context, a case
  with no arm for its constructor, an unresolved or non-neutral scrutinee and an ill-typed application
  evaluate to `unresolved`, which converts with nothing, itself included; so a type that branches on a
  parameter, a case at a refinement operand and a case in an effect row no longer read as the outermost
  binder: k1, k2, k3, k4c, E03, a4, k8 and the row route w3v are refused, and a case compared with
  itself, a case on a constructor and a case reached through a wrapper with an extra binder are
  admitted.
- **Chosen shape:** Shape A of the design (§4, called at §5): `Neut` gains a case neutral and
  `n-unresolved`, `stuck` is deleted, `head-eq` takes the level, `quote-neut` reads both back,
  `E276`'s `neut-top` walks both. Three things the design left open or could not see are settled in
  §2: the case neutral is spelled `n-kcase` (`n-case` is taken), the refinement poison is `E279`'s
  fold in the same build, and the audit's cheap arm comparison is declined.
- **Non-goals:**
  - A case operand at a dependent seat, in want polarity (k6, k6c, v2c), and every other pure
    non-operand: `E279` (`checker-core/CK43`, PRB-149), built in the same build (§3).
  - A closed divergent term in a type: `checker-core/CK14` (PRB-16, PRB-134), reopened by
    `records/checker-core.md` CK-13. Step 0 requires its fix (§2, §3).
  - Unfolding a global (k6c's `flag`): `lib/typing/kernel.chiral:720`, "slice 3: unfold via Sig";
    the design's §5 question 6.
  - Arms compared by constructor name where their order differs: design §5 question 5, a refusal.
  - A case type all of whose arms are linear read as linear by `is-linear` (`:335-340`): it reads a
    case neutral as it read `stuck`, design §2's last consumer row; k7 measured no route.
  - Replacing the escape check's level-range clause: `E276` (design §5 question 3).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the arm's name, `Neut` `:40-43` | `n-case` | `lib/typing/erased-nf.chiral:47` defines `n-case` in `NCode`, and both modules sit in the compiler's closure (`lib/lowering/tal/erase.chiral:22` and `lib/lowering/tal/reify.chiral:14` import it). A root importing `typing/kernel` beside `lowering/tal/erase` and `lowering/tal/reify`, over §3's kernel with the design's name: `load: n-case checked against a different data type` (P2). With `n-kcase`: `OK` (P1). `git grep -w` finds no `n-kcase`, `n-unresolved`, `fresh-from`, `conv-arms`, `conv-dflt`, `quote-arms` or `quote-dflt` under `lib/`, `prog/` or `tools/`, and `unresolved` only in comments and strings | constrains: the arm is `n-kcase`; the catalog row, the ledger row and the design say `n-case`, and step 2 rewrites the first two |
| `head-eq`'s arm comparison, `:805-811` | "two `n-case` heads are equal when their scrutinees convert, their arms agree … and their defaults agree" | `and` and `or` are prelude functions (`lib/prelude/prelude.chiral:169-173`) and evaluation is call by value, so `(and (conv lvl s s2) …)` evaluates the arms even when the scrutinees differ. The kernel already pays this in `conv-struct`'s Pi arm and in `subtype` | constrains: each step a `case`, scrutinee first, then the arms, then the default, so no arm is evaluated for two cases on different scrutinees |
| the arms' fresh levels | `push-args` order, last field at index 0 | `push-args` conses each argument in order (`:694-695`), so a list of fresh levels `lvl` to `lvl + nv - 1` puts the last field at index 0 and the first at `lvl`, the order `quote-val` and `bind-fields` use. Nothing builds such a list today | constrains: a helper `fresh-from`, shared by `conv-arms` and `quote-arms` |
| `head-eq`'s one caller, `conv-neut` `:816` | has the level | `(and (head-eq h h2) (conv-spine lvl sp sp2))` inside `(lam (lvl h sp b)`; the declare is typed (`:805`) and the def untyped (`:806`). Leaving the old call in place: `load: type mismatch` (P3) | agrees: the declare and the call change together |
| the untyped helpers | about 45 lines with "declares about 4" | `conv-arms`, `quote-arms` and `fresh-from` recurse, and the kernel's untyped recursive defs each take a declare in the block at `:566-571` (`E276` §2). A def cannot name something declared later in its file: P5 reads `load: unknown name ia-tsame-ka` | constrains: five declares after `:571` (`fresh-from`, `conv-arms`, `conv-dflt`, `quote-arms`, `quote-dflt`); kernel about +85 −15 lines, 20 of them comments (P1's diff) |
| the refinement poison, `eval-term` `:728` | `t-refine` returns `unresolved` when any operand is unresolved, about 6 lines | `E279`'s audited design (`docs/arcs/parts/checker-core-CK43.md` §4 Shape A, §5 composition, the audit's composition paragraph) makes `fold-atoms` return `(Maybe Constraint)`, its three drop arms `none`, and `:728` read `none` as `unresolved`. An `n-unresolved` operand reaches the `:1555` bare-head arm, so the fold poisons it in both polarities. Both land in one build (`docs/arcs/parts/checker-core-CK43.md:232`) | constrains: this element writes no `t-refine` clause; its rows U4, U5 witness `E279`'s fold, and its MD3 is `E279`'s bare-head arm folding on (§4) |
| `E276`'s `neut-top`, its SPEC §3 step 1 | two arms, about 3 lines | a one-line def with no `_` arm. P4: §3's kernel with the `n-kcase` arm of `neut-top` deleted, `load: non-exhaustive case` | agrees: the one line becomes six (§3) |
| `quote-neut`'s callers | `ensure-escapes` | `quote-val` is also called by `subsume`'s refusal (`:1166-1169`), which quotes the want and the got into `r-mismatch`. So a refused comparison with a case neutral evaluates its arms to print them, and an `unresolved` prints through `pp-name-at` (`lib/surface/pretty.chiral:95-102`), total over any index, as `#-k` for some `k` | agrees; the error path joins PRB-16's reach (below) |
| `vapp`'s fallback `:762` | `unresolved` | the arm also catches a `v-tcon` at a function seat, which v1 found refused at formation (design §7) | agrees |
| the fixture, `tools/test/samples/e170_infer_arms.prog:182-187` | "two lines" | `ia-heq?` is the file's own equality and refuses `conv` by design (`:174-177`); its term equality `ia-tsame-ka` is declared at `:535`, below `:182`, so it cannot be reused there (P5). Phase 12 runs the file (`tools/test/test-floor.sh:41`); with `Neut` at five arms and the file unchanged, `load: non-exhaustive case` (P6). No term in its corpus evaluates to a case neutral | constrains: both new arms answer `false`, `n-kcase` because the file judges no case neutral, `n-unresolved` as the kernel does; three lines replace one (P7) |
| `k5`, design R6 | refused by the poison where `CK40`'s check is absent | `E276` lands first (§3 step 0), and its Phase 73 row R9 is k5 refused at the inner `let` as `let body type mentions the let's binder` before any value reaches `nth` | constrains: k5 leaves this gate; MD1's red set is the witness rows alone |
| the row route, w3v (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:79`) | not in the design | a case in a seat's row over a bound `b` is `stuck`, which reads as the caller's first region. Under §3 the row holds an `n-kcase`, which `vent-eq` compares by `conv` with the ambient's region and refuses as `effectful application outside the ambient row`. `E277`'s `dep-val?` passes a bare `b`, so its re-check does not run first | constrains: R8 |
| the gate's home, design §5 question 7 | deferred here | `records/author-calls.md:546` rules every gate native; `E276`'s Phase 73 is the template (a judge on `lib/evidence/gate-judge.chiral`, a shell front end, per-variant witness ELFs, the `edit` of `tools/test/linear-record.sh:48-57`). The queue's MO54 flags each mutant compiler's cost | constrains: Phase 75; four mutants build a compiler, four reach only the witness (§4) |
| the phase number, `tools/test/run-tests.sh:356-358` | none | highest registered at `HEAD` 61; claimed in `docs/elements/specs/`: 62 to 71 (`E275` §2's list), 72 `E275`, 73 `E276`, 74 `E277`. `grep -rE '(Phase\|phase\|run_phase) 7[5-9]'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 75 |
| the build's base | serial on `kernel.chiral` | `E275`, `E276`, `E277` are each audited and build in that order (`E277` SPEC step 0), then this element with `E279` (`.planning/DISPATCH-QUEUE.md:1053`, `:1067`). `E276` inserts six declares after `:543` and `E275` four after `:562`, so every target here from `:566` to `:1063` reads 10 higher at the base; `:40-43` does not move. `E277` and `E279` edit below `:1063` | constrains: step 0 re-takes every target by its exact text |
| PRB-16, design §5 question 8 | the comparison ends where evaluation ends; divergence is `CK14`'s | the `CK14` revisit (`records/checker-core.md` CK-13, `a84df2ed`) reopened `E7`: every mutual cycle whose negative occurrence names a sibling passes, and PRB-134's `the` form passes too. Under §3 the arms of a case neutral are evaluated by `head-eq` (two cases on one scrutinee), by `quote-neut` (every case-arm type at `ensure-escapes`, every inferred `let` type once `E276` lands, and `subsume`'s refusal message). v3c moves from `OK` to a checker that does not finish. The queue keeps `CK14` ahead of this element (`.planning/DISPATCH-QUEUE.md:1069`) | constrains: step 0 requires `CK14`'s fix landed (§3 decision 1) |

**The audit's cheap option, weighed** (`.planning/DISPATCH-QUEUE.md:1053`: two arms equal when their
source terms are identical and their environments convert, without evaluating them).

- *Sound,* as a sufficient test: one term evaluated in two convertible environments gives two
  convertible values. It admits nothing the evaluated comparison refuses, so it closes no route.
- *As a fast path before evaluation,* it spares exactly a case compared with its own text in a
  convertible environment: v3c and A1. It does not spare `quote-neut`, which must evaluate an arm to
  read it back at a new level, and `quote-neut` runs at every case-arm type, every inferred `let` type
  after `E276`, and every refused comparison's message. Nor does it spare two cases of different text
  on one scrutinee (A2's shape with one divergent arm), nor A4, where the same text sits at different
  indices in different environments.
- *As a replacement for evaluation,* it refuses A4, a wrapper with one extra binder, which the design
  admits and every NbE kernel admits, and it still leaves the quote.
- *Its cost:* the kernel holds no term equality. One needs an arm per `Term` constructor, 17
  (`lib/surface/syntax.chiral:22-39`), and walks of `Seat`, `KArm`, `RfAtom`, `REnt` and
  `Maybe Term` with `SymOp`, `Qty` and `EKind` comparisons; the fixture's own version, `ia-tsame?`
  and five helpers, is about 85 lines (`tools/test/samples/e170_infer_arms.prog:532-617`). That is a
  second equality in the trusted kernel, beside `conv`.
- **Verdict: declined.** It does not remove the dependence on PRB-16 (the quote and a second text
  still evaluate), so `CK14`'s fix is required either way, and once that fix lands the option spares
  nothing a census root reaches (design §2: 0 type-level `case`). CK-13's element line says this
  element "comparing identical arms unevaluated covers v3c's shape alone"; with the option declined
  that sentence is stale (§5).

**Probes, this run.**

| # | probe | result |
|---|---|---|
| P1 | `p/k1.chiral`, a root importing `typing/kernel`, `lowering/tal/erase` and `lowering/tal/reify` and calling `conv`, `eval-term` and `unresolved`, over §3's kernel with `E276`'s walk | `OK`. The kernel diff against `HEAD` alone: 85 lines added, 15 removed |
| P2 | P1 with `n-kcase` spelled `n-case` | `load: n-case checked against a different data type`; the same kernel under a root importing `typing/kernel` alone, `OK` |
| P3 | P1's kernel with `conv-neut`'s call left as `(head-eq h h2)` | `load: type mismatch` |
| P4 | P1's kernel with `neut-top`'s `n-kcase` arm deleted | `load: non-exhaustive case` |
| P5 | the fixture's `ia-heq?` given an `n-kcase` arm that calls `ia-tsame-ka` | `load: unknown name ia-tsame-ka` |
| P6 | `tools/test/samples/e170_infer_arms.prog` at `HEAD`, over P1's kernel | `load: non-exhaustive case` |
| P7 | the same with §3's three lines | `OK` |
| P8 | §4's witness `w.chiral` over P1's kernel; over `HEAD`'s kernel | `OK`; `load: unknown name unresolved` |
| P9 | §4's twelve row sources on the base binary | R1 to R8 and A1 to A4 `OK` (R1 to R8 are the holes); a control, A3 with `false` for `true`, `load: type mismatch` |
| P10 | each of §4's mutant needles in P1's kernel (`grep -cF`) | each matches one line; MD3's needle is `E279`'s text, read at step 0 |
| P11 | the design's v3 source on the base binary | `OK` (PRB-16 open) |

**Constraints carried into §3:** `n-kcase`; sequencing by `case`; `fresh-from`; five declares; the
caller's level; no `t-refine` clause, the poison being `E279`'s fold; `neut-top`'s two arms; the
fixture's two `false` arms; k5 out, w3v in; Phase 75; four compiler mutants and four witness-only;
targets re-taken by text on a base holding `E275` to `E277`; `CK14`'s fix and `E279`'s audited SPEC
required at step 0.

**Refusals:** none. The code admits Shape A under another constructor name.

### Prior art

`records/findings.md` at `b1275bb3`: `Zcase`, `casesOn`, `is_def_eq`, `elaboration-zoo`,
`pointer equal` and `syntactic equal` return 0; `NbE` as a word 0; `neutral` 7 and `stuck` 4, none
on evaluation; `fast path` 6, on display and allocation; `conversion` 50, none on a type checker's
conversion. The design's sources stay owed to one `research` run, an `FD` row (design §5, *Prior
art*), and this run adds one question to it: how Rocq's and Lean 4's conversion checkers use a
syntactic or pointer equality before reducing, and what that test spares them, which is the
precedent the cheap option leans on. The constructor-name collision and the call-by-value `and` are
this tree's own facts and lean on no source.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green
> gate.

**Decisions this SPEC takes.**

| # | question | disposition | ground |
|---|---|---|---|
| 1 | does the build wait for `CK14`'s fix | RESOLVED: yes, step 0 stops until v3 and PRB-134's two fixtures refuse | §2's PRB-16 row: the arms are evaluated at three sites the cheap option cannot reach, v3c regresses from `OK` to no answer, and design §5 question 8's termination argument holds only where the typed fragment normalizes; CK-13 found no second door to a closed divergent term (a recursive def at an index stays opaque, a field cannot name a def). The queue's order (`.planning/DISPATCH-QUEUE.md:1069`) is session-written; this SPEC reaches it from the code |
| 2 | the cheap arm comparison | RESOLVED: declined | §2, *The audit's cheap option* |
| 3 | the case neutral's name | RESOLVED: `n-kcase` | §2's first row; `KArm` is the kernel's name for an arm (`lib/surface/syntax.chiral:40`) |
| 4 | the poison's text | RESOLVED: `E279`'s fold, in this build | §2's `t-refine` row |
| 5 | the gate's home | RESOLVED: Phase 75, native | §2; `records/author-calls.md:546` |

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached worktree of
`HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`, for this element and
`E279` together. `git worktree remove "$W"` follows the land.

**The check census**, used at step 1, as `E276`'s: every root holding `^(def compile-main` under
`lib/`, `prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check`; a
root's record is its exit and first diagnostic line; every root under the base binary at step 0 and
under the candidate at step 1. Predicted movers from this element, all new under
`tools/test/samples/e278/`: R1 to R8, `OK` to their refusals; `w.chiral`,
`load: unknown name unresolved` to `OK`. `tools/test/samples/e170_infer_arms.prog` reads `OK` at
both, edited between them. `E279`'s SPEC names its own movers. Any other mover stops the build and is
reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E275`, `E276` and `E277` have landed, in that order (`git log` names each one's step 1 commit).
    If one has not, stop and report.
  - `CK14`'s fix has landed. On the base binary, the v3 source refuses with a line holding
    `not strictly positive`:
    ```
    (import "prelude/prelude")
    (data N1 () (mk1 (f (-> N2 I64))))
    (data N2 () (mk2 (g N1)))
    (def compile-main (=> I64 I64) (lam (n) 0))
    ```
    and so do `tools/test/samples/punch/reject_positivity_the_annotation.prog` and
    `reject_positivity_the_in_param.prog` (PRB-134). If any checks `OK`, stop and report: decision 1.
  - `E279`'s SPEC exists under `docs/elements/specs/` with `status: audited`. If not, stop: the two
    build as one (§2). Read its step 0 and step 1 beside these, and record the bare-head arm's text
    of its `fold-atoms`, MD3's needle (§4).
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `prog/gate-stuck-case.chiral`, `tools/test/stuck-case.sh` and `tools/test/samples/e278` prints
    nothing. Another lane's uncommitted edit in a text file this element commits
    (`lib/typing/kernel.chiral`, `tools/test/samples/e170_infer_arms.prog`, `tools/test/run-tests.sh`,
    `records/census-readings.md`, and step 2's files) does not stop the build; the land commits
    around it. At `b1275bb3` that is `tools/test/run-tests.sh` (`run_phase 46`) and
    `records/lenses/problems.md`. Record each such path.
  - Phase 75 is still free: no `run_phase 75` at `HEAD` and none claimed in `docs/elements/specs/`
    other than here. If taken, use the next number that collides with nothing and say so.
  - No def or constructor `n-kcase`, `n-unresolved`, `unresolved`, `fresh-from`, `conv-arms`,
    `conv-dflt`, `quote-arms` or `quote-dflt` under `lib/`, `prog/` or `tools/` (`git grep -w`),
    `E279`'s SPEC's uses of `unresolved` aside.
  - **Re-take the targets by text.** Each line below matches exactly once as a whole line in `W`'s
    file (`grep -nxF`), and its number is recorded beside the `HEAD` number here; a line that matches
    other than once stops the build and is reported. A number other than the predicted one is
    reported and does not stop. `kernel.chiral`, predicted `HEAD` plus 10 from `:568` on:
    1. `  (n-prim   (n Str)))                                ; a stuck extern (matches kernel.py NPrim)` (`:43`, predicted `:43`)
    2. `(declare stuck       Value)` (`:568`, `:578`)
    3. `(declare app-either  (-> Value Value Value))` (`:571`, `:581`)
    4. `(def stuck (v-ne (n-var 0) nil))                     ; unreachable placeholder` (`:575`, `:585`)
    5. `      ((nil) stuck)                                  ; dead (E4 discharges 0<=i<len)` (`:580`, `:590`)
    6. `      ((ctx-nil) stuck)` (`:642`, `:652`)
    7. `; eval a case: a con scrutinee selects + reduces its arm; anything else is stuck` (`:699`, `:709`)
    8. `; (a neutral-scrutinee stuck-case neutral is slice-4 residue).` (`:700`, `:710`)
    9. `        (none (case dflt ((some d) (eval-term env d)) (none stuck)))))` (`:707`, `:717`)
    10. `    (_ stuck))))` (`:708`, `:718`)
    11. `      (_ stuck))))                                    ; type/pi/lit/con/tcon: ill-typed apply` (`:762`, `:772`)
    12. `(declare head-eq (-> Neut Neut Bool))` (`:805`, `:815`)
    13. `  (lam (h h2)` (`:807`, `:817`)
    14. `      ((n-prim n)   (case h2 ((n-prim n2) (str-eq n n2)) (_ false))))))` (`:811`, `:821`)
    15. `      ((v-ne h2 sp2) (and (head-eq h h2) (conv-spine lvl sp sp2)))` (`:816`, `:826`)
    16. `      ((n-prim n)   (spine->apps (t-prim n) lvl sp)))))` (`:888`, `:898`)
    17. `E276`'s `(def neut-top  (lam (h) (case h ((n-var k) (+ k 1)) ((n-global n) 0) ((n-prim n) 0))))`
        (absent at `HEAD`; its SPEC §3 step 1).

    `e170_infer_arms.prog`: `      ((n-prim n)   (case b ((n-prim m)   (str-eq n m)) (_ false))))))`
    (`:187`). If a landed element changed `Neut`, `head-eq`, `quote-neut` or `eval-case` beyond these
    lines, the build reports the text before going on.
  - Make `W` (above). In `W`, write §4's thirteen sources under `tools/test/samples/e278/` and check
    each on the base binary: R1 to R8 and A1 to A4 `OK`; `w.chiral`
    `load: unknown name unresolved` (P8, P9). A different verdict stops the build.
  - Run the check census under the base binary and keep its records.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit `W` was
    made at.
- **Size:** 0 lines.

### Step 1: the neutral, the floor, the fixture, Phase 75, with `E279`
- **Targets and change** (step 0's numbers; this element's edits first, then `E279`'s step 1 in the
  same `W`):
  - `lib/typing/kernel.chiral`, line 1 replaced by:
    ```
      (n-prim   (n Str))                                 ; a stuck extern (matches kernel.py NPrim)
      ; E278 (checker-core/CK42): a case on a neutral, its arms unevaluated in `env`;
      ; and the value of a read the evaluator cannot resolve, equal to nothing.
      (n-kcase   (scrut Value) (env (List Value)) (arms (List KArm)) (dflt (Maybe Term)))
      (n-unresolved))
    ```
  - line 2 edited in place: `(declare unresolved  Value)`.
  - five lines after line 3:
    ```
    (declare fresh-from  (-> I64 I64 (List Value)))
    (declare conv-arms   (-> I64 (List Value) (List KArm) (List Value) (List KArm) Bool))
    (declare conv-dflt   (-> I64 (List Value) (Maybe Term) (List Value) (Maybe Term) Bool))
    (declare quote-arms  (-> I64 (List Value) (List KArm) (List KArm)))
    (declare quote-dflt  (-> I64 (List Value) (Maybe Term) (Maybe Term)))
    ```
  - line 4 replaced by:
    ```
    ; E278: what a read past the end of an environment or a context, a case with no
    ; arm for its constructor, and an ill-typed apply evaluate to. It names no binder,
    ; head-eq equates it with nothing, itself included, and it quotes to t-var -1,
    ; which re-evaluates to itself.
    (def unresolved (v-ne (n-unresolved) nil))
    ; E278: an arm's fields at fresh levels lvl, lvl+1, ...; push-args puts the last
    ; at index 0, so the first field takes lvl.
    (def fresh-from
      (lam (lvl n) (case (<=i n 0) (true nil) (false (cons (fresh lvl) (fresh-from (+ lvl 1) (- n 1)))))))
    ```
  - line 5: `      ((nil) unresolved)                             ; E278: no binder at this index`.
    Line 6: `      ((ctx-nil) unresolved)`.
  - lines 7 and 8 replaced by:
    ```
    ; eval a case: a con scrutinee selects + reduces its arm. E278: a neutral
    ; scrutinee makes a case neutral holding the scrutinee, the env, the arms and the
    ; default, unevaluated; an unresolved scrutinee, any other value, and a con with no
    ; arm and no default are unresolved.
    ```
  - lines 9 and 10 replaced by:
    ```
            (none (case dflt ((some d) (eval-term env d)) (none unresolved)))))
        ((v-ne h sp) (case h ((n-unresolved) unresolved) (_ (v-ne (n-kcase sv env arms dflt) nil))))
        (_ unresolved))))
    ```
  - line 11: `      (_ unresolved))))                               ; type/pi/lit/con/tcon: ill-typed apply`.
  - line 12 replaced by:
    ```
    ; E278: two case neutrals are one when their scrutinees convert, their arms agree
    ; by position, and their defaults agree; each step a `case`, since `and` is a
    ; function and would evaluate the arms of cases whose scrutinees differ.
    ; n-unresolved is equal to nothing, itself included.
    (declare head-eq (-> I64 Neut Neut Bool))
    ```
    line 13: `  (lam (lvl h h2)`.
  - line 14 replaced by:
    ```
          ((n-prim n)   (case h2 ((n-prim n2) (str-eq n n2)) (_ false)))
          ((n-kcase s e ar d)
            (case h2
              ((n-kcase s2 e2 ar2 d2)
                (case (conv lvl s s2)
                  (false false)
                  (true (case (conv-arms lvl e ar e2 ar2)
                          (false false)
                          (true (conv-dflt lvl e d e2 d2))))))
              (_ false)))
          ((n-unresolved) false))))

    ; E278: arms by position, the same constructor at the same arity, each body
    ; evaluated in its own env over the same fresh levels and converted there.
    (def conv-arms
      (lam (lvl e ar e2 ar2)
        (case ar
          (nil (case ar2 (nil true) (_ false)))
          ((cons a r)
            (case ar2
              (nil false)
              ((cons a2 r2)
                (case a ((karm cn nv b) (case a2 ((karm cn2 nv2 b2)
                  (case (and (str-eq cn cn2) (=i nv nv2))
                    (false false)
                    (true (case (conv (+ lvl nv) (eval-term (push-args e (fresh-from lvl nv)) b)
                                                 (eval-term (push-args e2 (fresh-from lvl nv)) b2))
                            (false false)
                            (true (conv-arms lvl e r e2 r2)))))))))))))))
    (def conv-dflt
      (lam (lvl e d e2 d2)
        (case d
          (none (case d2 (none true) (_ false)))
          ((some t) (case d2 (none false) ((some t2) (conv lvl (eval-term e t) (eval-term e2 t2))))))))
    ```
  - line 15: `      ((v-ne h2 sp2) (and (head-eq lvl h h2) (conv-spine lvl sp sp2)))`. The `v-row` line
    under it, Phase 58's MH needle (`tools/test/effect-row.sh:148`), is untouched.
  - line 16 replaced by:
    ```
          ((n-prim n)   (spine->apps (t-prim n) lvl sp))
          ; E278: a case neutral reads back as its case, each arm at fresh levels
          ((n-kcase s e ar d) (spine->apps (t-case (quote-val lvl s) (quote-arms lvl e ar) (quote-dflt lvl e d)) lvl sp))
          ; E278: an index outside every scope, which re-evaluates to unresolved
          ((n-unresolved) (spine->apps (t-var -1) lvl sp)))))
    (def quote-arms
      (lam (lvl e ar)
        (case ar
          (nil nil)
          ((cons a r) (case a ((karm cn nv b)
            (cons (karm cn nv (quote-val (+ lvl nv) (eval-term (push-args e (fresh-from lvl nv)) b)))
                  (quote-arms lvl e r))))))))
    (def quote-dflt
      (lam (lvl e d) (case d (none none) ((some t) (some (quote-val lvl (eval-term e t)))))))
    ```
  - line 17 replaced by:
    ```
    (def neut-top
      (lam (h)
        (case h
          ((n-var k) (+ k 1)) ((n-global n) 0) ((n-prim n) 0)
          ((n-kcase s e ar d) (max-lvl (val-top s) (vals-top e)))
          ((n-unresolved) 0))))
    ```
    The arms' bodies hold only levels their environment holds, so the scrutinee and the environment
    bound every level the neutral can quote (design §5, composition).
  - `tools/test/samples/e170_infer_arms.prog:187` replaced by:
    ```
          ((n-prim n)   (case b ((n-prim m)   (str-eq n m)) (_ false)))
          ((n-kcase s e ar d) false)                 ; E278: no case neutral in this corpus; never the same
          ((n-unresolved)     false))))              ; E278: equal to nothing, as in the kernel
    ```
  - Phase 75: `prog/gate-stuck-case.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-stuck-case-main`, its header listing §4's rows,
    witness bits and mutants; `tools/test/stuck-case.sh`, new, its front end, its `mutant` editing
    `typing/kernel.chiral` with the `edit` of `tools/test/linear-record.sh:48-57`; §4's thirteen
    sources under `tools/test/samples/e278/`. `tools/test/run-tests.sh` gains, after the last phase
    line, `run_phase 75 "a stuck case is its own neutral, and an unresolved variable equals nothing (E278)" stuck-case.sh`.
  - `E279`'s step 1, as its SPEC states, in the same `W`, after the above.
- **This is the one build step, and every piece rides in it.** Phase 12 fails to load the fixture
  until both arms are in; U4 and U5 hold only with `E279`'s fold; `E279`'s poison names `unresolved`.
  A split leaves the suite red between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 75 green, every row
  `ok`, M0's red set empty and the eight mutants' pinned (§4); `E279`'s phase green as its SPEC pins
  it; Phase 12 green; Phases 73 and 74 green (their red sets hold: `E277`'s R7 and R12 refuse under a
  mutant by another message, still red, and no `E276` row holds a case in a type). The full suite
  matches step 0's baseline plus the two new phases. The check census moves only the predicted
  movers, this element's and `E279`'s. `tools/test/registration.sh` green with `stuck-case.sh`
  dispatched; if its reach census moved, record it with `--record`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 75, `E279`'s phase,
  Phase 12 and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree,** as `E276` §3 step 1's land, through a scratch index from `$H`'s tree
  and `W`'s blobs, master moved by `update-ref` with `$H` as the old value, one commit for both
  elements, its message naming `E278` and `E279`. `G` is `git -C /workspace/chirality`, `T` a fresh
  scratch directory, and `L` the union of this list and `E279`'s: `lib/typing/kernel.chiral`,
  `bin/chirality-bin`, `tools/test/samples/e170_infer_arms.prog`, `prog/gate-stuck-case.chiral`,
  `tools/test/stuck-case.sh`, every file under `tools/test/samples/e278/`,
  `tools/test/run-tests.sh`, and `records/census-readings.md` if `--record` wrote it.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds; else stop, report both shas, keep `W`.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md` holds,
     else the build is stale: remake `W` at `$H` and redo steps 0 and 1.
  3. For each `F` in `L`: `$G diff --cached --quiet "$H" -- F` holds, and the shared tree's copy is
     `$H`'s, absent for a new path, or a text file carrying another lane's unstaged edit. A staged
     entry, an existing new path, or a foreign edit to `bin/chirality-bin` stops the land.
  4. Each blob `b=$($G hash-object -w "$W/F")`, each mode from `$G ls-tree "$H" -- F`, `100755` for
     `tools/test/stuck-case.sh` and `100644` for the other new paths:
     ```
     export GIT_INDEX_FILE="$T/index"
     $G read-tree "$H"
     $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
     tree=$($G write-tree)
     unset GIT_INDEX_FILE
     c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
     ```
     For each path with a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"` and
     `$G apply --check "$T/F.patch"`; a patch that does not apply stops the land with nothing moved.
  5. `$G update-ref -m "E278 E279" refs/heads/master "$c" "$H"`; a refusal is reported with both
     shas and nothing else is written.
  6. The shared index takes `--cacheinfo` for each `F`; a clean or absent path takes `W`'s copy; a
     path with a foreign edit takes `$G apply "$T/F.patch"`.
  7. `$G rev-parse HEAD^` is `$H`, master is `HEAD`, the clean paths show no diff against `HEAD`, and
     each foreign-edited path shows only that lane's hunks. Any failure is reported with both shas.

  Then `git worktree remove "$W"`.
- **Size:** M. Compiler source in this element: `kernel.chiral` about +85 −15 (P1), `neut-top` +5 −1;
  the fixture +2 −0 net of three lines for one. The gate about 220 lines of judge, 130 of front end,
  about 110 over thirteen sources; one line of `run-tests.sh`. One commit with `E279`'s. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:531`, `E278` to `built`, Phase 75 named, its text naming
  `n-kcase`, its check rewritten to §4's rows, bits and mutants with each red set as measured;
  `docs/elements/catalog.md:709`, `n-case` to `n-kcase`, in place; the roster row `checker-core/CK42`
  (`docs/arcs/checker-core-arc.md:660`) to `built`; `docs/definitions/status-ledger.md:222`, the
  dependent-types row, naming the case neutral and the fail-closed floor;
  `records/lenses/problems.md`, PRB-148's `state:` to `FIXED` and its `owner:` line naming `E278`,
  Phase 75 and w3v, PRB-16's `owner:` line naming the three sites (`head-eq`, `quote-neut`,
  `subsume`'s message) the arms are evaluated at since `E278`, each edited in place, no line added;
  a row appended at the end of `records/checker-core.md` with the generations' sizes, the census's
  counts and the eight red sets. Each line re-taken by text first.
- **Land:** step 1's land over these files as `L`, commit 1 in place of `$BASE`, check 2 dropped, each
  blob built from `$G show "$H:F"` with this step's edit made in `T`. `E279`'s step 2 may share the
  commit.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion shared with `E279`. Compiler source about 90
lines added and 16 removed in the kernel and 3 for 1 in the fixture, against design §6's about 45
and 2; the difference is five declares, the `fresh-from`, `conv-dflt` and `quote-dflt` helpers,
sequencing by `case` and 20 comment lines, less the `t-refine` clause `E279` replaces. The gate about
460 lines against §6's 120 to 160; the difference is the front end and the witness root.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 75 absent; its three paths
  absent; on the base binary R1 to R8 check `OK`, which is PRB-148, and A1 to A4 `OK` (P9).
- **Expected:** Phase 75 green on one line, every row `ok`, M0 empty, each mutant's red set as
  pinned; Phase 12 green; every other phase as the baseline, plus `E279`'s.
- **Named phase:** 75,
  `run_phase 75 "a stuck case is its own neutral, and an unresolved variable equals nothing (E278)" stuck-case.sh`.
- **Form:** as `E276`'s Phase 73. Every verdict is a row of `prog/gate-stuck-case.chiral`, built by
  `judge_build` with the promoted binary and run as the front end's last command; its import closure
  holds no `typing/` module. The front end resolves each row source into a blob over `lib:prog` with
  no `compile-main` appended, since each holds its own; builds the four compiler mutants; builds
  `w.chiral` over each variant's `lib/` into a `wit` ELF, nine of them; and hands the judge `cc`,
  `fx <row> <blob>`, `wit <label> <elf>`, `mode full`, `mut <label> <compiler> <base-src> <mut-src>`
  for a compiler mutant and `wmut <label> <base-src> <mut-src>` for a witness-only one. The judge
  compiles each blob with each compiler as a child through `gj-run`, reading exit, stderr and the
  output's size, and runs each `wit` ELF for its exit.
- **The row sources.** Each is `(import "prelude/prelude")`, the lines below, then
  `(def compile-main (=> I64 I64) (lam (n) 0))`. The checked defs sit off `compile-main`'s reach, so
  a refusal is the loader's check and a mutant that loses it turns the row into `compiled`. `MM` is
  `load: type mismatch`; `OPND` is `load: refinement operand must be a constant or a bare variable`;
  `ROW` is `load: effectful application outside the ambient row`.

| row | file, lines after the import | route (design probe) | verdict |
|---|---|---|---|
| R1 | `r1.chiral`: `(def g (-> (0 A (type 0)) (w a A) (w b Bool) (case b (true I64) (false Str)))`, `  (lam (A a b) a))` | a codomain branching on a parameter read as `A` (k1) | refused, exit 1, no output, stderr holds `MM` |
| R2 | `r2.chiral`: `(extern g (-> (w b Bool) (case b (true I64) (false Str))))`, `(extern h (-> (w b Bool) (case b (true Str) (false I64)) I64))`, `(def t (-> (w x Bool) I64) (lam (x) (h x (g x))))` | two cases on one variable (k2) | the same, `MM` |
| R3 | `r3.chiral`: `(extern f (-> (w b Bool) (w c Bool) (case c (true I64) (false Str))))`, `(def g (-> (w b Bool) (w c Bool) (case b (true I64) (false Str)))`, `  (lam (b c) (f b c)))` | cases on two parameters (k3) | the same, `MM` |
| R4 | `r4.chiral`: `(import "memory/buf")`, `(def rd (-> (0 n I64) (w h (Harr n)) (w b Bool) (w i (refine I64 (>= 0) (< (case b (true 4000) (false 4000))))) I64)`, `  (lam (n h b i) (harr-get n h i)))` | a case operand at `E259`'s `harr-get` (k4c) | the same, `OPND` |
| R5 | `r5.chiral`: `(data Tag ((n I64)) (tag (v I64)))`, `(def need-tag (=> (w m I64) (Tag m) I64) (lam (m t) m))`, `(def g (=> (w v I64) (w b Bool) (Tag (case b ((true) 5) ((false) 7))) I64)`, `  (lam (v b x) (need-tag v x)))` | a case at a data index (E03) | the same, `MM` |
| R6 | `r6.chiral`: `(extern pick (=> (w b Bool) (case b (true I64) (false Str))))`, `(def g (=> (0 A (type 0)) (w b Bool) A) (lam (A b) (pick b)))` | a stuck case typed as any `A`, pure (a4) | the same, `MM` |
| R7 | `r7.chiral`: `(extern f (-> (0 A (type 0)) (0 B (type 0)) (w c Bool) (case c (true A) (false I64))))`, `(def g (-> (0 A (type 0)) (0 B (type 0)) (w c Bool) (case c (true B) (false I64)))`, `  (lam (A B c) (f A B c)))` | one scrutinee, arms naming `A` and `B` (k8) | the same, `MM` |
| R8 | `r8.chiral`: `(extern f (=> (row (st (case b (true r1) (false r2)))) (0 r1 Region) (0 r2 Region) (w b Bool) I64))`, `(def g (=> (row (st s)) (0 s Region) (0 s2 Region) (w b Bool) I64) (lam (s s2 b) (f s s2 b)))` | a case in a seat's row read as the caller's region (w3v) | the same, `ROW` |
| A1 | `a1.chiral`: `(extern e (-> (w b Bool) (case b (true I64) (false Str))))`, `(def d (-> (w b Bool) (case b (true I64) (false Str))) (lam (b) (e b)))` | a case compared with itself (design A1) | compiled, exit 0, output non-empty |
| A2 | `a2.chiral`: R2's `g`, `(extern h (-> (w b Bool) (case b (true I64) (false Str)) I64))`, `(def t (-> (w x Bool) I64) (lam (x) (+ (h x (g x)) (h true (g true)))))` | two sources, one scrutinee, the same arms; and the reduced call (design A2) | the same |
| A3 | `a3.chiral`: `(def k (-> (w y (case true (true I64) (false Str))) I64) (lam (y) (+ y 1)))` | a case on a constructor reduces (design A3) | the same |
| A4 | `a4.chiral`: `(extern g (-> (0 A (type 0)) (w b Bool) (case b (true A) (false I64))))`, `(def h (-> (0 A (type 0)) (w c Bool) (w b Bool) (case b (true A) (false I64)))`, `  (lam (A c b) (g A b)))` | one arm's text at different indices in different environments: arms compared by value | the same |
| W | `w.chiral`, below, one `wit` ELF per variant | the kernel called directly | exit 0 under M0; each bit a row |

`w.chiral` (checked over P1's kernel, P8):
```
; E278 U1 to U8: the case neutral and the unresolved value, called directly on the
; kernel. Exit is the sum of the bits of the rows that fail, 0 when all hold.
(import "prelude/prelude")
(import "typing/kernel")
(def w-e1 (List Value) (cons (fresh 0) nil))
(def w-e2 (List Value) (cons (fresh 1) (cons (fresh 0) nil)))
(def w-ty (-> Str Term) (lam (n) (t-primty n)))
(def w-bool (-> Term Term Term Term)
  (lam (s a b) (t-case s (cons (karm "true" 0 a) (cons (karm "false" 0 b) nil)) none)))
(def w-is-case (-> Term Bool) (lam (t) (case t ((t-case s a d) true) (_ false))))
(def w-refu (-> I64 Term)
  (lam (k) (t-refine (t-primty "I64") (cons (r-atom (s-lt) (t-var k)) nil))))
(def w-bit (-> Bool I64 I64) (lam (ok b) (case ok (true 0) (false b))))
; U1: a variable past the end of the env does not convert with the first binder
(def u1 Bool (not (conv 1 (eval-term nil (t-var 3)) (fresh 0))))
; U2: unresolved does not convert with itself
(def u2 Bool (not (conv 0 unresolved unresolved)))
; U3: a case neutral quotes to a t-case that re-evaluates to a value it converts with,
; an arm's field read at its own fresh level
(def w-c3 Term (t-case (t-var 0) (cons (karm "some" 1 (t-var 0)) nil) (some (t-var 0))))
(def u3 Bool
  (let (v (eval-term w-e1 w-c3))
    (let (q (quote-val 1 v))
      (and (w-is-case q) (conv 1 v (eval-term w-e1 q))))))
; U4, U5: a refinement whose operand is unresolved poisons both polarities
(def u4 Bool (not (subtype 1 (v-primty "I64") (eval-term w-e1 (w-refu 4)))))
(def u5 Bool (not (subtype 1 (eval-term w-e1 (w-refu 4)) (v-primty "I64"))))
; U6: two cases on one scrutinee differing in one arm do not convert
(def u6 Bool (not (conv 1 (eval-term w-e1 (w-bool (t-var 0) (w-ty "I64") (w-ty "Str")))
                          (eval-term w-e1 (w-bool (t-var 0) (w-ty "I64") (w-ty "I64"))))))
; U7: the same arms over two scrutinees do not convert
(def u7 Bool (not (conv 2 (eval-term w-e2 (w-bool (t-var 0) (w-ty "I64") (w-ty "Str")))
                          (eval-term w-e2 (w-bool (t-var 1) (w-ty "I64") (w-ty "Str"))))))
; U8: a case neutral converts with itself
(def u8 Bool (conv 1 (eval-term w-e1 (w-bool (t-var 0) (w-ty "I64") (w-ty "Str")))
                     (eval-term w-e1 (w-bool (t-var 0) (w-ty "I64") (w-ty "Str")))))
(def compile-main (=> I64 I64)
  (lam (n) (+ (w-bit u1 1) (+ (w-bit u2 2) (+ (w-bit u3 4) (+ (w-bit u4 8)
             (+ (w-bit u5 16) (+ (w-bit u6 32) (+ (w-bit u7 64) (w-bit u8 128))))))))))
```
U8 keeps U6 and U7 from passing on a mutant that makes every case neutral unequal (Shape B). U4 and
U5 read `E279`'s fold: over this element's kernel alone they read 24, the drop the design's MD3
names.

**The mutants.** Each is a literal patch to `typing/kernel.chiral` in a scratch `lib/`, refused
unless its needle occurs on one line and the file changed. A compiler mutant also builds a compiler
from `prog/compiler.prog` over that `lib/` by `$CC`, run over every row. The four witness-only
mutants edit code no row's verdict reads: `nth` past the end, `n-unresolved` against itself, the
fold's bare-head arm and the arms' quote level are reached by no R or A row once `E276` refuses k5,
and a row's mismatch message keeps its first line whatever terms it prints. The judge asserts each
mutant source differs from the base and each mutant compiler from `cc`, runs M0 green, and pins each
mutant's full red set over the rows it runs. The predictions are reasoned from §3's code and were not
run (no build in this stage); the first green run records each set, and a set that differs is
reported with each row's cause before it is pinned. A mutant whose red set is empty fails the phase.

| mutant | kind | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|---|
| M0 | none | none | `cc` | nothing | empty; W exit 0 |
| MC1 | compiler | `(_ (v-ne (n-kcase sv env arms dflt) nil))` | `(_ (fresh 0))` | the alias back | R1 to R8; W exit 100 (U3, U6, U7) |
| MC2 | compiler | `(true (case (conv-arms lvl e ar e2 ar2)` | `(true (case true` | the arms ignored | R2, R7; W exit 32 (U6) |
| MC3 | compiler | `(case (conv lvl s s2)` | `(case true` | the scrutinee ignored | R3; W exit 64 (U7) |
| MC4 | compiler | `(eval-term (push-args e2 (fresh-from lvl nv)) b2))` | `(eval-term (push-args e (fresh-from lvl nv)) b2))` | the second arm read in the first one's environment | A4; W exit 0 |
| MD1 | witness | `((nil) unresolved)` | `((nil) (fresh 0))` | `nth` past the end names the first binder | W exit 17 (U1, U5) |
| MD2 | witness | `((n-unresolved) false))))` | `((n-unresolved) (case h2 ((n-unresolved) true) (_ false))))))` | `unresolved` equal to itself | W exit 2 (U2) |
| MD3 | witness | `E279`'s bare-head arm of `fold-atoms`, recorded at step 0 | its `MK2` replacement, the arm folding on | the poison dropped, today's `:1555` | W exit 24 (U4, U5) |
| MQ1 | witness | `(karm cn nv (quote-val (+ lvl nv)` | `(karm cn nv (quote-val lvl` | an arm quoted at the case's level | W exit 4 (U3) |

Under MC1 every R row reads as it does on the base binary (P9), each case aliasing level 0, and A1
to A4 still compile, both sides aliasing alike. Under MD1 U4 holds: the operand names level 0 and a
want refined on it is not met by a bare `I64`; U5 fails, the got's fact on level 0 forgotten into
`I64`. MC4 moves no R row: R7's two bodies name different levels in either environment, and R2's
arms are closed. No mutant reddens A1 to A3.

- **Done when:** Phase 75 is green with M0 empty and MC1 to MC4, MD1 to MD3 and MQ1 pinned, each red
  set as predicted or reported; Phase 12 green; `E279`'s phase green; the check census moves only the
  predicted movers; the registration witness green; the suite otherwise matching the step 0 baseline,
  under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A closed divergent term in a type: `checker-core/CK14` (`E7` reopened, CK-13; PRB-16, PRB-134),
    required at step 0.
  - The cheap arm comparison: declined (§2). Owed research on conversion fast paths rides with the
    design's `FD` row.
  - Every pure non-operand at a refined seat, a case operand among them: `E279`, same build.
  - A global at a scrutinee never unfolds: design §5 question 6, no row.
  - Arms in a different order: design §5 question 5.
  - A type-level case over linear arms read as unrestricted by `is-linear`: as with `stuck`; no row
    yet, and k7 found no route.
  - The fixture's `ia-heq?` answers `false` on a case neutral, so a future corpus row with a case
    type reads as a mismatch there, which shows red.
- **Holes found, for the session to row:**
  - The catalog row (`docs/elements/catalog.md:709`), the ledger row (`docs/elements/ledger.md:531`)
    and the design name `n-case`, which `lib/typing/erased-nf.chiral:47` holds; step 2 rewrites the
    first two, the design stays as audited.
  - `records/checker-core.md` CK-13's element line says this element compares identical arms
    unevaluated; it does not (§2).
  - The design's §5 MD1 and its ledger row's R6 assume k5 reaches `nth` at the build; after `E276`
    it refuses earlier, and MD1 reddens only the witness.
  - `and` and `or` evaluate both sides, so `conv-struct`'s Pi arm and `subtype` evaluate a codomain
    after its domain has failed: every such comparison is one more door to PRB-16 and a cost, with no
    row.
  - `subsume`'s refusal quotes both types, so a refused comparison evaluates a case neutral's arms
    to print them, and an `unresolved` prints as `#-k` in a mismatch message (`pp-name-at`), a name
    that is no source.
  - `E279`'s SPEC, not yet written, inherits this element's joint-build contract: one `W`, one
    generation chain, one land with `L` the union, MD3 its `MK2`, and a phase after 75.
- **Follow-on:** `E279` (`checker-core/CK43`), same build. `E277`'s revisit (queue MO53) replacing
  D2 with D1 once this builds. `E84` reads conversion over these neutrals through its `CK40` and
  `CK41` dependencies.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK42]],
  [[arcs/parts/checker-core-CK43]], [[arcs/parts/checker-core-CK40]],
  [[arcs/parts/checker-core-CK41]], `E7`, `E259`, `E275`, `E276`, `E277`, `E279`,
  `checker-core/CK14`, `records/lenses/problems.md` PRB-16, PRB-134, PRB-146, PRB-148, PRB-149,
  PRB-150, `records/checker-core.md` CK-13, [[banks/verification]].
