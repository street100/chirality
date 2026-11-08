---
element: E286
slug: refined-want-pushed-through-case
title: **A refined want pushed through case arms and let bodies**
design: arcs/parts/checker-core-CK39.md
status: audited
updated: 2026-11-08
---

# E286 SPEC: **A refined want pushed through case arms and let bodies**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK39.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `cbd1680e`. `git rev-list 92e74bd9..HEAD -- lib prog bin` is empty, so
`lib/typing/kernel.chiral` last changed at `5fb30345` and every `lib/` line the design and
its audit cite still holds. Every `lib/` and `tools/` line below was read by `git show HEAD:`,
since the shared working tree's `lib/` and `prog/` carry another lane's uncommitted edits.
The probes in §2 ran on `HEAD`'s `bin/chirality-bin`, sha256 `17a6769dc042…` (the binary the
design probed), over a `git archive` of `bin`, `lib` and `prog` at `HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e286s/`,
each a single `bin/chirality check`, one at a time. No program was run and nothing was built.

## 1. Deliverable

- **After this runs:** a `case` or a `let` checked against a refinement `(v-refine base cns)`
  is checked arm by arm: every arm in its guard-narrowed, field-bound context, the default
  arm in the outer context, and the `let` body with its binder bound, each against the
  refinement. So a function whose body branches over literals and guarded variables can be
  declared to return `byte`, and an arm, a default arm or a `let` body outside the refinement
  is refused as `cannot prove refinement`. Every other term checked against a refinement
  goes to `check-against` as today, and no inferred type changes.
- **Chosen shape:** Shape A of the design (§4, called at §5 question 1): `check`'s `v-refine`
  arm sends a `t-case` or a `t-let` to `check-body` with the refinement as the want, which
  already dispatches them to `check-case` with `(some want)` and to `check-let`.
  `check-let`'s comment, "routing through `check` so an expected refinement still fires"
  (`lib/typing/kernel.chiral:1171-1173`), becomes reachable as written.
- **Non-goals:**
  - A let-bound literal read at its point, so `(let (x 10) x)` at `byte` stays refused
    (design §3 item 3, §5 question 2). Row L1 pins it.
  - The join of an inferred `case`'s arms, PRB-48's own trigger (design §5 question 3):
    `checker-core/CK48`.
  - The escape check on an inferred `let` (design hole H1): `E276`, `checker-core/CK40`.
  - Declaring sexp's `CH-NL` and `CH-TAB` at `byte`, and narrowing `bget`: `E84`.
  - A fallback on `check-against`'s refusal (Shape B), point-typed literals (Shape C) and
    per-arm annotations (Shape D): design §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `check`, `lib/typing/kernel.chiral:1130-1134`, its comment `:1127-1129` | about 4 lines in the `v-refine` arm (`:1133`): a `t-case` or `t-let` to `check-body`, the rest to `check-against` | the arm can hold a nested `case` on `t` with `t-case`, `t-let` and `_` arms (`Term`'s arities read off `:946`, `:955`). But MT1 swaps the routed want for `base`, and the gate's mutant edit takes one line that its needle matches exactly once (`tools/test/linear-record.sh:48-57`); two routed arms are two lines carrying the same call. A predicate `refine-pushes?` holding both patterns on one line leaves one routed call, `(true  (check-body sig c amb t want))`, so MT1 is one needle, and MT4 and MT5 each take one pattern. The kernel refuses an untyped def with no prior `declare` (probe K1's control: `load: def body with no prior declare: refine-pushes?`), so the predicate takes one beside `check-body`'s (`:460`) | constrains: the predicate and its declare (§3); 12 lines added, 4 removed |
| `check-body`, `:1135-1157` | dispatches a `t-let` to `check-let` (`:1150`) and a `t-case` to `check-case` with `(some want)` (`:1156`) | as assumed; neither arm inspects `want`, so a refinement passes through unchanged | agrees |
| `check-let` to `check-let3`, `:1174-1190` | checks the body against the want with the binder bound | `check-let3` checks `b` against `want` in `ctx-bind q vty c` (`:1188`). A want is a value over levels; binding at `ctx-len c` shifts nothing, so `cns` names the same variables in the body | agrees |
| `check-case` `:1503-1516`, `proc-branch2` `:1481-1493`, `case-with-default` `:1527-1535` | each arm checked against the threaded type, narrowed and field-bound; the default arm unnarrowed | `(cst expected none nil)` at `:1513`; the arm's context `ctx2` is built at `:1483`, before the `rty` split, and the checked arm runs `(check sig ctx2 amb body rtv)` at `:1491`; the default arm is checked in `c` at `:1533` | agrees |
| MT2 and MT3, design §5.1 and ledger row | MT2 inverts the guard's polarity "for the checked path", MT3 checks the pushed arms unnarrowed | `narrow-branch` (`:1709-1721`) has one caller, `:1483`, shared by the inferred and the checked arm. A patch there would also move inferred arms. The checked arm's line `:1491` is unique (probe K2), so both mutants replace `ctx2` on that line alone: MT3 with `(bind-fields c fts)`, MT2 with the same narrowing taken under the other constructor name | constrains: both needles on `:1491` (§4) |
| `cond`, rows A4, A5, R2 | the JSON `esc-char` and `cc-at` forms reach the `case` route | `cond-to-case` lowers each clause to an `s-case` with a `true` and a `false` arm and the next clause in the `false` arm (`lib/surface/surface.chiral:403-416`), so a `cond` is a nest of `t-case`s and every level is pushed | agrees |
| narrowing in the rows | P4's guard narrows `x` | `narrow-2` narrows only when both operands are a literal or a variable (`:1704-1708`, `oper-of` `:1653-1657`); `(<i i (blen bs))` in A5 narrows nothing, and A5 passes on its `byte` parameter | agrees |
| MT2's red set, design §7 FIX (5) | "A3 refuses under it as R3 is admitted" | R2 is admitted as well. R2's `(else c)` is the `false` arm of five nested guards `(=i c k)`; inverted, it learns `c = k` from each, a constraint inside `byte` or empty, and an empty context admits by emptiness (the audit's h01). Measured on the model (P3, `m2/r2`): `OK` | constrains: MT2's set is A3, R2, R3 (§4) |
| the rows, design §6 ledger row | 13 rows, three mutants | the ledger row's A1 to A7, R1 to R5 and L1, written out (§4), plus A8 and R6, a `let` whose body is a `case`: the route reached twice, through `check-let3`'s own `check` (`:1188`), the induction §5.1 runs on. Two more mutants, MT4 and MT5, each drop one of the predicate's two patterns, so each half of the route is shown read by the gate | constrains: 15 rows, five mutants (§4) |
| the gate's home, design §5 question 6 | deferred to here | `records/author-calls.md:545`, `:546` rule every gate native. The template is `tools/test/linear-record.sh` with `prog/gate-linear-record.chiral`, as `E275` and `E276` follow it. Every verdict here is a checked program's, so there is no witness root; the rows import `prelude/prelude` alone and every mutant edits only `typing/kernel.chiral`, so one blob per row serves every compiler | constrains: Phase 83, §4 |
| the phase number, `tools/test/run-tests.sh:359` | none | "a gate takes the first number that collides with nothing". Registered at `HEAD`: 61 the highest (`:415`); the working tree adds `run_phase 46`, uncommitted. Claimed in `docs/elements/specs/`, the untracked file included: 62 to 82, 82 by `E285` (`E285-timing-model-SPEC.md:24`). `grep -rnE '(Phase\|phase\|run_phase) 8[3-9]'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 83 |
| names | nothing said | `git grep` finds no `refine-pushes?`, `gate-refine-push`, `refine-push.sh` or `samples/e286` under `lib/`, `prog/`, `tools/` or `docs/` at `HEAD` | agrees |
| other gates on the kernel's text | nothing said | `arity.sh`, `diag.sh`, `membrane.sh`, `linear-mint.sh`, `effect-row.sh` and `mutant.sh` (`:290-298`) read or patch `kernel.chiral`; none names `check`'s lines, and no SPEC under `docs/elements/specs/` holds a needle on them (`grep` for the three changed texts: empty). No `Judg` arm is added, so Phase 24's counts stand | agrees |
| the build's sources | nothing said | as `E275` §2 and `E276` §2 measured: the judge imports `runtime/proc` and `evidence/gate-judge`, both carrying foreign uncommitted edits in the shared tree at `cbd1680e`, and several suite scripts read `git show "$BASE_REV:…"` | constrains: every build and suite run in a detached worktree (§3) |
| emission | nothing said | the change is in the checker. The design's scan (§2) and its audit's walk over 694 files find no def, `the` or argument in `lib/`, `prog/` or `tools/test/` that puts a `case` or `let` at a refinement, so the compiler's own check takes no new branch and its output cannot move | constrains: expect `C1 == C2` |
| `E276`'s gate, `docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:446`, `:526` | if `E276` lands first, this build re-pins its L1 to `load: cannot prove refinement` and drops L1 from its MT1 red set | the same condition is written on `E276`'s MT4 too: "R1 to R15, and L1 when `L1-LINE` is `LET`" (`:529`). With this element in, `E276`'s L1 is a refined want over a `let`, routed to `check-let` and never to `infer-let3`, so it reads `load: cannot prove refinement` under M0, MT1 and MT4 alike (probe X1, by model) | constrains: the re-pin takes L1 out of MT1's and MT4's sets (§3 step 1) |
| `E275` to `E279`, all on `kernel.chiral` | the edit lands by text in any order (design §7, *Composition*) | applied to the `E279` audit's composed kernel, each old text matches once and `(def check` reads `:1268` (probe K3; `:1262` before this edit's six lines above it). The five mutant needles match one line each there (K2) | constrains: step 0 re-takes every target by text |

**Probes, this run.** Each one `bin/chirality check` on the binary above. A *model* measures
a kernel this run cannot build on today's binary, by a source transformation equivalent to
it: the pushed model writes `(the W …)` on every arm, default arm and `let` body, the design's
§2 method (`infer-ann` checks its term in the same narrowed context, `:1113-1125`); MT1's model
puts the codomain at `I64`, which is what checking the routed term at `base` decides; MT2's swaps
the bodies of every `true`/`false` pair, which is the inverted narrowing since each arm is
checked alone against one want; MT3's makes each guard's second operand a non-operand
`(+ k 0)`, which `narrow-2` does not narrow; MT4's and MT5's leave the unrouted form as it is
today and push the other.

| # | probe | result |
|---|---|---|
| P1 | §4's fifteen row sources, as written | every one refused, exit 1, `load: cannot prove refinement` |
| P2 | the pushed model of each | A1 to A8 `OK`; R1 to R6 and L1 refused, `load: cannot prove refinement` |
| P3 | the five mutant models of each | MT1: all fifteen `OK`. MT2: A3 refused; R2, R3 `OK`; the rest as P2. MT3: A3 refused; the rest as P2. MT4: A2, A8 refused; the rest as P2. MT5: A1, A3, A4, A5, A6, A7, A8 refused; A2 `OK`; the rest as P2 |
| K1 | §3's kernel text applied to `HEAD`'s (each old text matched once), in a scratch `lib/`, under a root importing `typing/kernel` | `OK`; `HEAD`'s kernel `OK`. Controls: the predicate's pattern as `(t-case sc arms)`, `load: branch binds the wrong number of names`; the declare dropped, `load: def body with no prior declare: refine-pushes?` |
| K2 | MT1 to MT5's needles, `grep -cF`, then each applied by `linear-record.sh`'s `awk` edit to K1's kernel, the same root checked | one line each in K1's kernel and in K3's; MT2's and MT3's also one at `HEAD`, MT1's, MT4's and MT5's none. All five mutant kernels `OK` |
| K3 | §3 applied to the `E279` audit's composed kernel, `HEAD`'s with `E275` to `E279`'s step 1 (`scratchpad/e279a/r2/joint/lib/typing/kernel.chiral`) | each old text matched once; 1932 lines; the declare at `:465`, `(def check` at `:1268` |
| X1 | `E276`'s L1 source (its `H` header and body, `E276` SPEC `:446`), on the base binary and as the pushed model; `E276`'s header `lt-of` as the pushed model | L1 `load: cannot prove refinement` both ways; `lt-of` `OK` |

**Constraints carried into §3:** the predicate `refine-pushes?` with its declare, so each
mutant is one needle; MT2 and MT3 on `:1491` alone; MT2's set widened by R2; A8, R6, MT4 and
MT5 added; Phase 83; the build in a worktree of `HEAD`; targets re-taken by text; `E276`'s
L1 re-pinned in three places when `E276` is in the base.

**Refusals:** none. The code admits Shape A as the design states it.

### Prior art

`records/findings.md` at `cbd1680e`: `Dunfield`, `Rondon`, `Local Type Inference`, `check mode`
and `checking mode` return 0; `Krishnaswami` 3, on productivity and unreachable sources (`:2186`,
`:3279`, `:3286`); `bidirectional` 14, every one on Unicode bidirectional controls; `Liquid` 16 and
`Pierce` 2, none on checking a branch against the context's type. The design's sources stay
unpinned and owed to a `research` run, an `FD` row: Dunfield and Krishnaswami, "Bidirectional
Typing" (ACM Computing Surveys, 2021), an elimination's branches checked against the type the
context supplies; Pierce and Turner, "Local Type Inference" (TOPLAS, 2000); Rondon, Kawaguchi and
Jhala, "Liquid Types" (PLDI, 2008), each branch of a conditional checked under its path
condition, which is P4's and A3's combination. This SPEC leans on none of them for a verdict: the
mechanism is `check-body`'s, already in the kernel.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green
> gate.

**Order.** This element builds after `E276` and `E278` (design §7, *Order*). Before them a
want can carry a level past its own context (PRB-146's leak, PRB-148's `stuck`), and a pushed
arm whose type names a field at that level could match it where today `ensure-escapes`
refuses the whole case. No verdict in §4 depends on the order; the class is theirs, and this
element would widen its reach. `E275`, `E277` and `E279` may stand either side: the edit
lands by text over any of them (K3), and no row of theirs moves (design §7). The queue already
runs `E278` and `E279` before this element, and `E84`'s step 0 waits on this one
(`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:215-216` at `25191147`, `built` for `E286` among the five it names, since `E84`'s audit `70302af2`).

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached
worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`. The landed commit
is built through a scratch index from `HEAD`'s tree and `W`'s blobs (step 1, *Land*).
`git worktree remove "$W"` follows the land.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks (399 at `cbd1680e`, none a symlink;
re-counted at step 0, with §4's fifteen sources once written), through `bin/chirality check`; a
root's record is its exit and first diagnostic line. Checked under the base binary at step 0
and under the candidate (`CHIRALITY_COMPILE`) at step 1. Predicted movers: A1 to A8 under
`tools/test/samples/e286/`, `load: cannot prove refinement` to `OK`; with `E276` in the base,
`tools/test/samples/e276/l1.chiral`, `load: let body type mentions the let's binder` to
`load: cannot prove refinement`. Nothing else moves (design §2's scan, the audit's 694-file
walk). Any other mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `docs/elements/ledger.md` reads `built` for `E276` and `E278`, and `HEAD` holds
    `prog/gate-let-escape.chiral`. Either missing stops the build with nothing written
    (*Order*, above). Record which of `E275`, `E277` and `E279` read `built`.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `prog/gate-refine-push.chiral`, `tools/test/refine-push.sh` and
    `tools/test/samples/e286` prints nothing: a binary cannot take two lanes' changes, and
    the three new paths must not exist. Another lane's uncommitted edit in a text file this
    element commits does not stop the build; the land commits around it (step 1, *Land*). At
    `cbd1680e` that is `tools/test/run-tests.sh` (`run_phase 46` for the untracked
    `peel-index.sh`) and `records/lenses/problems.md`, which step 2 edits. Record each such
    path.
  - Phase 83 is still free: no `run_phase 83` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say so.
  - No def of `refine-pushes?` under `lib/`, `prog/` or `tools/`.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`), and its number is recorded beside the `cbd1680e` number here; a line that
    matches other than once stops the build and is reported. `kernel.chiral`:
    `(declare check-body  (-> Sig Ctx Value Term Value CkR))` (`:460`);
    `; check: if the EXPECTED type is a refinement, route to check-against (refine.py`
    (`:1127`, the first of the comment's three lines, `:1127-1129`);
    `      ((v-refine base cns) (check-against sig c amb t base cns))` (`:1133`);
    `        ((some rtv) (case (check sig ctx2 amb body rtv)` (`:1491`, MT2's and MT3's
    needle). With `E275` to `E279` all in, `(def check` reads `:1262` (design §7); with some,
    by their own deltas.
  - **`E276`'s gate, by text.** In `prog/gate-let-escape.chiral`, the constant `L1-LINE`
    (`E276` SPEC `:270`, §3 step 1, *Phase 73*; its value fixed at `E276`'s step 0, `:176`,
    by L1's rule at `:446`) and the pinned red sets of MT1 and MT4
    (`E276` SPEC `:526`, `:529`), each found once; record the three texts. `L1-LINE` reads
    `load: let body type mentions the let's binder` and both sets hold L1, since `E276`'s
    step 0 read `load: cannot prove refinement` on a base without this element. Any other
    reading, or a text found other than once, stops the build and is reported with the text.
  - Make `W` (above). In `W`, write §4's fifteen sources under `tools/test/samples/e286/` and
    check each on the base binary: every one refused, exit 1, `load: cannot prove refinement`
    (P1). Check `tools/test/samples/e276/l1.chiral`: `load: let body type mentions the let's
    binder`. A different verdict stops the build.
  - Run the check census under the base binary and keep its records.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the route, Phase 83, and `E276`'s L1 re-pinned
- **Targets and change** (numbers at `cbd1680e`; use step 0's):
  - `lib/typing/kernel.chiral`, one line after `:460`:
    `(declare refine-pushes? (-> Term Bool))`.
  - `lib/typing/kernel.chiral`, `:1127-1134`, the comment and `check`, replaced by:
    ```
    ; check: if the EXPECTED type is a refinement, a `case` or a `let` goes to
    ; check-body, which pushes it into every arm (guard-narrowed, fields bound), the
    ; default arm and the let body (E286, checker-core/CK39); any other term routes to
    ; check-against (refine.py _check_against, a check_hook that fires on the expected
    ; value form). Else the normal term dispatch. Intro forms (lam) check directly;
    ; everything else infers.
    (def refine-pushes?
      (lam (t) (case t ((t-case sc arms df) true) ((t-let q v b) true) (_ false))))
    (def check
      (lam (sig c amb t want)
        (case want
          ((v-refine base cns) (case (refine-pushes? t)
                                 (true  (check-body sig c amb t want))
                                 (false (check-against sig c amb t base cns))))
          (_ (check-body sig c amb t want)))))
    ```
    The kernel grows 1721 to 1729 lines (K1): past `:460` every line reads 1 higher, past
    `:1133` 8 higher (`check-let` `:1182`, `proc-branch2` `:1489`, `check-against` `:1640`).
  - Phase 83: `prog/gate-refine-push.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-refine-push-main`, its header listing
    §4's rows, mutants and red sets; `tools/test/refine-push.sh`, new, its front end, its
    `mutant` editing `typing/kernel.chiral` in a scratch `lib/` and building each variant's
    compiler before that `lib/` is removed; §4's fifteen sources under
    `tools/test/samples/e286/`. `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 83 "a refined want pushed through case arms and let bodies (E286)" refine-push.sh`.
  - `prog/gate-let-escape.chiral`, the three texts step 0 recorded, edited in place:
    `L1-LINE` reads `load: cannot prove refinement`; MT1's and MT4's pinned sets lose L1; the
    header's lines naming L1's verdict and those two sets say the same, with
    `E286 routes L1's refined let to check-let` as the reason. No other row of Phase 73 moves
    (design §7: "No other `E276` row holds a `let` or `case` at a refined want"); X1 is the
    measured basis for L1.
- **This is the one build step, and every piece rides in it.** Phase 83's A rows are refused
  before the route (P1), and Phase 73's L1 moves with it, so a split leaves the suite red
  between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 83 green, every
  row `ok`, M0's red set empty and MT1 to MT5's pinned (§4). Phase 73 green with L1 re-pinned.
  The full suite matches step 0's baseline plus Phase 83. The check census moves only the
  predicted movers. `tools/test/registration.sh` green with `refine-push.sh` dispatched; if its
  reach census moved, record it with `--record` (`registration.sh:31-33`), which appends to
  `records/census-readings.md`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 83, Phase 73
  and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree.** HEAD moves under commits in this tree, so the land reads HEAD
  once, tests that reading, and checks the commit after making it. Another lane may hold an
  uncommitted edit in a file this commit takes, so the commit is built through a scratch index
  from HEAD's tree and this element's blobs, never from the shared working tree, and never
  through the shared index, which may hold another lane's staged entries that a plain
  `git commit` would sweep in. `G` is `git -C /workspace/chirality`; `T` is a fresh scratch
  directory; `L` is the list `lib/typing/kernel.chiral`, `bin/chirality-bin`,
  `prog/gate-refine-push.chiral`, `tools/test/refine-push.sh`, every file under
  `tools/test/samples/e286/`, `tools/test/run-tests.sh`, `prog/gate-let-escape.chiral`, and
  `records/census-readings.md` if `--record` wrote it.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds. A detached HEAD, or an `$H` that does
     not descend from `$BASE`, stops the land: report both shas, keep `W`, commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo step 0 and step 1. Holding,
     `W`'s copy of every path in `L` is `$H`'s version plus this element's change.
  3. For each path `F` in `L`: `$G diff --cached --quiet "$H" -- F` holds (nobody has staged
     it), and the shared tree's copy is one of: equal to `$H`'s (`$G diff --quiet "$H" -- F`),
     absent for a new path, or a text file carrying another lane's unstaged edit. A staged
     entry, a new path that already exists, or a foreign edit to `bin/chirality-bin` stops
     the land: report the path, commit nothing.
  4. Build the commit. Each blob is `b=$($G hash-object -w "$W/F")`; each mode is the one
     `$G ls-tree "$H" -- F` prints, `100755` for `tools/test/refine-push.sh` and `100644` for
     the other new paths.
     ```
     export GIT_INDEX_FILE="$T/index"
     $G read-tree "$H"
     $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
     tree=$($G write-tree)
     unset GIT_INDEX_FILE
     c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
     ```
     For each path check 3 found carrying a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"`
     and `$G apply --check "$T/F.patch"` against the shared tree; a patch that does not apply
     stops the land with nothing moved: report the path and its hunks.
  5. `$G update-ref -m "E286" refs/heads/master "$c" "$H"`. The old-value argument refuses
     the move if master is no longer `$H`; a refusal is reported with both shas and nothing
     else is written.
  6. Bring the shared tree to the commit, path by path, touching nothing outside `L`: the
     shared index takes `$G update-index --add --cacheinfo "<mode>,<b>,<F>"` for each `F`;
     a path that was clean or absent takes `W`'s copy; a path with a foreign edit takes
     `$G apply "$T/F.patch"`, so the other lane's edit stays and now sits on this element's
     change, and its own later commit carries both.
  7. `$G rev-parse HEAD^` is `$H`, `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`,
     `$G diff --quiet HEAD -- <the paths that were clean or absent>` holds, and for each path
     with a foreign edit `$G diff HEAD -- F` shows only that lane's hunks. Any failure is
     reported with the commit's sha and master's; keep `W`, write nothing more.

  Then `git worktree remove "$W"`.
- **Size:** M. Compiler source 12 lines added and 4 removed in 1 file, `kernel.chiral` (K1).
  `prog/gate-let-escape.chiral` about 4 lines edited in place. The gate about 150 lines of
  judge, 90 of front end and 75 over fifteen five-line sources; one line of `run-tests.sh`.
  One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:539`, `E286` to `built`, Phase 83 named, its check
  rewritten to §4's rows and mutants with each red set as measured; `docs/elements/ledger.md:529`,
  `E276`'s row, MT1's and MT4's sets without L1 and L1's line `load: cannot prove refinement`,
  naming `E286`; the roster row `checker-core/CK39` (`docs/arcs/checker-core-arc.md:657`) to
  `built`; `docs/definitions/status-ledger.md:224`, the refinement row, naming the push of a
  refined want into a `case`'s arms and a `let`'s body; `records/lenses/problems.md`, PRB-48's
  `owner:` line (`:680`) naming `E286` and Phase 83 as narrowing it at refined wants, edited
  in place, no line added; a row appended at the end of `records/checker-core.md` with the
  generations' sizes, the census's counts and the five red sets.
- **Land:** step 1's land over these five files as `L`, commit 1 in place of `$BASE`, with
  check 2 dropped and check 4's blobs built from `$H`'s versions: each file is
  `$G show "$H:F"` with this step's edit made to it in `T` (an append at the end of
  `records/checker-core.md`, the in-place lines elsewhere), hashed from `T`. At `cbd1680e`
  another lane holds an uncommitted edit in `records/lenses/problems.md`; check 3 admits it,
  check 4's patch carries PRB-48's line onto it, and check 7 confirms the other lane's hunks
  are what remains.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source 8 lines net in 1 file,
against design §6's about 4; the difference is the predicate, its declare and three comment
lines, which one-needle mutants force (§2). The gate about 320 lines against §6's 80 to 120;
the difference is the front end, the five mutants and the two composition rows.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 83 absent;
  `tools/test/refine-push.sh`, `prog/gate-refine-push.chiral` and `tools/test/samples/e286/`
  absent; Phase 73 green with L1 at `load: let body type mentions the let's binder`. On the
  base binary every row source is refused as `load: cannot prove refinement` (P1).
- **Expected:** Phase 83 green on one line, every row `ok`, M0 empty, each mutant's red set
  as pinned. Phase 73 green with L1 at `load: cannot prove refinement` and L1 out of its MT1
  and MT4 sets. Every other phase as the baseline.
- **Named phase:** 83,
  `run_phase 83 "a refined want pushed through case arms and let bodies (E286)" refine-push.sh`.
- **Form:** every verdict is a row of `prog/gate-refine-push.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). Its import closure holds no `typing/` module. The front end resolves each row source
  into a blob over `lib:prog` with no `compile-main` appended, since each holds its own (a
  second fails `duplicate label`, `tools/test/linear-record.sh:14-16`), builds the mutant
  compilers, and hands the judge `cc`, `fx <row> <blob>`, `mode full` and
  `mut <label> <compiler> <base-src> <mut-src>` lines. The judge compiles each blob with each
  compiler as a child, `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <out>`,
  through `gj-run`, and reads exit, stderr and the output's size. The rows import
  `prelude/prelude` only, which no mutant edits, so one blob serves every compiler.
- **The row sources.** Each is five lines: `(import "prelude/prelude")`, then
  `(def t TYPE`, `  (lam PARAMS`, `    BODY))`, then
  `(def compile-main (=> I64 I64) (lam (n) 0))`. `t` is off `compile-main`'s reach, so a
  refusal is the loader's check of `t`, and a mutant that loses it turns the row into
  `compiled`. Below, `B` is `(refine I64 (>= 0) (< 256))` and `N` is `(refine I64 (>= 0))`,
  written out in full in each file. `REF` is `load: cannot prove refinement`.

| row | file: TYPE, PARAMS, BODY | route (design probe) | verdict |
|---|---|---|---|
| A1 | `a1.chiral`: `(-> I64 B)`, `(c)`, `(case (=i c 110) (true 10) (false 92))` | literal arms (P1, Q2) | compiled, exit 0, output non-empty |
| A2 | `a2.chiral`: `(-> I64 B)`, `(c)`, `(let (x c) 10)` | a `let` body (P3) | the same |
| A3 | `a3.chiral`: `(-> N B)`, `(x)`, `(case (<i x 256) (false 0) (true x))` | the guard's ceiling meets the parameter's floor (P4) | the same |
| A4 | `a4.chiral`: `(-> B B)`, `(c)`, `(cond ((=i c 110) 10) ((=i c 116) 9) ((=i c 114) 13) ((=i c 98) 8) ((=i c 102) 12) (else c))` | JSON `esc-char` (P6) | the same |
| A5 | `a5.chiral`: `(-> Bytes I64 B B)`, `(bs i b)`, `(cond ((<i i 0) 0) ((<i i (blen bs)) b) (else 0))` | `cc-at` over a `byte` read (P8) | the same |
| A6 | `a6.chiral`: `(-> (Maybe I64) B)`, `(m)`, `(case m ((some v) 10) (_ 20))` | a default arm (P9) | the same |
| A7 | `a7.chiral`: `(-> N N N)`, `(a b)`, `(case (<i a b) (true a) (false b))` | PRB-48's first-arm join at a refined want (P13) | the same |
| A8 | `a8.chiral`: `(-> I64 B)`, `(c)`, `(let (x c) (case (=i x 110) (true 10) (false 92)))` | a `let` whose body is a `case`, routed twice (audit h02) | the same |
| R1 | `r1.chiral`: `(-> I64 B)`, `(c)`, `(case (=i c 110) (true 10) (false 300))` | an arm outside (P11) | refused, exit 1, no output, stderr holds `REF` |
| R2 | `r2.chiral`: `(-> I64 B)`, `(c)`, A4's body | `(else c)` with `c` unbounded (P7) | the same |
| R3 | `r3.chiral`: `(-> N B)`, `(x)`, `(case (<i x 256) (true 0) (false x))` | the wrong arm: the false arm learns `x >= 256` (P5) | the same |
| R4 | `r4.chiral`: `(-> I64 B)`, `(c)`, `(let (x c) 300)` | a `let` body outside (P12) | the same |
| R5 | `r5.chiral`: `(-> (Maybe I64) B)`, `(m)`, `(case m ((some v) 10) (_ 300))` | a default arm outside (P10) | the same |
| R6 | `r6.chiral`: `(-> I64 B)`, `(c)`, `(let (x c) (case (=i x 110) (true 10) (false 300)))` | A8 with an arm outside | the same |
| L1 | `l1.chiral`: `(-> I64 B)`, `(c)`, `(let (x 10) x)` | the limit: a let-bound literal keeps `I64` (P2, Q3) | the same |

**The mutants.** Each is a literal patch to `typing/kernel.chiral` in a scratch `lib/`, refused
unless its needle occurs on one line and the file changed (`tools/test/linear-record.sh:48-57`);
a compiler built from `prog/compiler.prog` over that `lib/` by `$CC` and run over every row. A
refused edit hands in the base source as its own, which the judge reads red. The judge asserts
each mutant compiler differs from `cc` and its source from the base, runs M0 green on every
row, and pins each mutant's FULL red set. A row reads red when its verdict differs from the
table's: an A row that is refused, an R or L row that compiles or whose stderr lacks `REF`.
A mutant whose red set is empty fails the phase. Every mutant kernel loads (K2), so `$CC`
builds each mutant compiler; a mutant's own checker runs only over the row blobs. MT2 and MT3
change the narrowing of every checked arm, a line the compiler's own source reaches, but no
mutant compiler compiles that source, and the rows' one import, `prelude/prelude`, imports
nothing and holds no refinement outside a comment (`lib/prelude/prelude.chiral:122`), so its
check moves under no mutant: narrowing moves a verdict only against a refinement. The
predicted sets were measured at
`cbd1680e` on P3's models, not on a built mutant (no build in this stage); `E276` and `E278`
are in the base at step 0 and no row here reaches what they change (design §7). `E275`,
`E277` or `E279` in the base moves no row either: `E275`'s walk hooks only `check-against`'s
non-literal refusal, and reads a whole `case` or `let` (under MT4, MT5) by its inferred type,
bare `I64` from every row's first arm or an infer error (A7), and a pushed arm that refuses
is a literal (decided by `satisfies` before the hook), an unbounded `c`, or an `x` with no
ceiling, so it rescues nothing under M0 or any mutant; no row puts a term at a dependent seat
(`E277`) or a want with a non-constant operand (`E279`). The first
green run records each set end to end, and a set that differs from the prediction is reported
with each row's cause before it is pinned. The front end builds five mutant compilers,
serially.

| mutant | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` itself | nothing | empty |
| MT1 | `(true  (check-body sig c amb t want))` | `(true  (check-body sig c amb t base))` | the route checks at the base, dropping the refinement (design MT1) | R1 to R6 and L1, each compiled |
| MT2 | `((some rtv) (case (check sig ctx2 amb body rtv)` | `((some rtv) (case (check sig (bind-fields (narrow-branch c scrut (case (str-eq cn "true") (true "false") (false "true"))) fts) amb body rtv)` | a checked arm sees the other arm's guard (design MT2, §5.1) | A3, refused; R2 and R3, compiled. R2 corrects the design audit's set (§2) |
| MT3 | `((some rtv) (case (check sig ctx2 amb body rtv)` | `((some rtv) (case (check sig (bind-fields c fts) amb body rtv)` | a checked arm loses its guard (design MT3) | A3, refused |
| MT4 | `((t-let q v b) true)` | `((t-let q v b) false)` | the `let` half of the route: a refined `let` goes back to `check-against` | A2 and A8, refused |
| MT5 | `((t-case sc arms df) true)` | `((t-case sc arms df) false)` | the `case` half of the route | A1, A3, A4, A5, A6, A7 and A8, refused. A8's `let` is routed and its body `case` is not |

MT2's replacement takes the narrowing under the other constructor name for every arm on the
checked path; a constructor other than `true` or `false` maps to `"true"`, and `narrow-branch`
narrows only a comparison of operands, which no non-`Bool` scrutinee is, so such an arm is
unmoved. No mutant reddens a row outside its set: MT1 only widens what the route admits, MT2
and MT3 move only an arm whose verdict needs its guard (A3, and under MT2 the arms R2 and R3
put outside the refinement), and MT4 and MT5 each restore today's dispatch for one form, which
refuses every A row of that form (P1) and admits no R or L row, since `check-against` refuses
each of them today. MT4 and MT5 are not in the design's packet; they witness that the gate
reads each of the predicate's two patterns.

- **Done when:** Phase 83 is green with M0 empty and MT1 to MT5 pinned, each red set as
  predicted or reported; Phase 73 green with L1 re-pinned; the check census moves only the
  predicted movers; the registration witness is green; and the suite otherwise matches the
  step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A let-bound literal read at its point (Q3, L1): design §3 item 3 and §5 question 2 refuse
    it, since it changes an inferred type and no `E84` site needs it. No row holds it; one
    opens only with a measured consumer.
  - The join of an inferred `case`'s arms, PRB-48's own trigger (design P14):
    `checker-core/CK48`, opened 2026-11-08 (`docs/arcs/checker-core-arc.md:666`).
  - sexp's `CH-NL` and `CH-TAB` at `byte` (`lib/surface/sexp.chiral:61-62`) and `bget`
    narrowed to a `byte`, without which sexp's `esc-char` and the real `cc-at` stay refused:
    `E84`'s rewrite (design §3 item 4).
  - The prior-art sources unpinned in §2: a `research` run, an `FD` row.
- **Follow-on:** `E84` consumes this rule; its step 0 waits on `E286` reading `built`
  (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:215-216` at `25191147`), and its
  §2 names `E286` at Phase 83, after `E276` and `E278` (`:87`). `E275`, `E277` and `E279` cite
  `kernel.chiral` lines past `:460`, which move by 1, and past `:1133` by 8 (K1); each re-takes
  them at its step 0. `E276` and `E278` are in the base before this element builds.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK39]],
  [[arcs/parts/checker-core-CK36]], [[arcs/parts/checker-core-CK40]], `E9`, `E10`, `E84`,
  `E275`, `E276`, `E277`, `E278`, `E279`, `checker-core/CK10`, `checker-core/CK48`,
  `records/lenses/problems.md` PRB-17, PRB-48, PRB-146, PRB-148, [[banks/erasure]],
  [[banks/attack-position]].

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** No question goes to the author. Read at `HEAD` `25191147`;
`git rev-list cbd1680e..HEAD -- lib prog bin tools` is empty, and `bin/chirality-bin` at `HEAD`
is sha256 `17a6769dc042…`, so every `lib/` and `tools/` line above holds. Code read by
`git show HEAD:`. Probes on `git show HEAD:bin/chirality-bin` over a `git archive` of `bin`,
`lib` and `prog`, each one `bin/chirality check`, one at a time, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e286a/`.
No program was run and nothing was built.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| B1 | §4's fifteen row sources, rewritten from the table | byte-identical to §2's; every one exit 1, `load: cannot prove refinement` (P1) |
| B2 | §2's ninety model sources (pushed, MT1 to MT5), each transformation read against the mutant it models | every verdict P2 and P3 record; every refusal is `load: cannot prove refinement` |
| B3 | §3's step 1, taken from this file, applied to `HEAD`'s kernel and to the `E279` audit's composed kernel (`scratchpad/e279a/r2/joint/`) | each old text once in each; byte-identical to K1's and K3's; 1729 and 1932 lines; declare `:461` and `:465`, `(def check` `:1136` and `:1268`; `check-let` `:1182`, `proc-branch2` `:1489`, `check-against` `:1640` on K1 |
| B4 | the five needles, taken from §4's table, `grep -cF` in `HEAD`'s, K1's, the composed and K3's kernel; then each applied by `linear-record.sh`'s `awk` to K1 and K3 | MT1, MT4, MT5: 0, 1, 0, 1. MT2, MT3: 1 in all four. Each patch changes one line. All ten mutant kernels and both K1 and K3 load under a root importing `typing/kernel`, K3's over the composed `lib/`; control, the predicate's pattern at arity 2, `load: branch binds the wrong number of names` |
| B5 | step 0's four re-take texts, `grep -nF` | `HEAD` `:460`, `:1127`, `:1133`, `:1491`; composed `:464`, `:1259`, `:1265`, `:1659`, once each |
| B6 | `E276`'s L1 under its full header `H` (`E276` SPEC `:403-418`), base and pushed; `lt-of` pushed | L1 `load: cannot prove refinement` both ways; `lt-of` `OK` (X1) |

**Checked and holding.** Every `kernel.chiral` citation in §1 and §2 at `HEAD`, and
`surface.chiral:403-416`, `sexp.chiral:61-62`, `linear-record.sh:14-16`, `:48-57`,
`run-tests.sh:359`, `:415`, `registration.sh:31-33`, `author-calls.md:545`, `:546`,
`E285` SPEC `:24`, `ledger.md:529`, `:539`, `checker-core-arc.md:657`, `:666`,
`status-ledger.md:224`, PRB-48's `owner:` at `problems.md:680`, `working-discipline.md:15-72`.
MT2's replacement names only `proc-branch2`'s parameters, the same in the composed kernel.
The red sets re-derived by reading the kernel, each matching B2: MT2 sends each arm's body to
the other polarity, which the swapped model holds pair for pair; MT4 and MT5 send A2, A8 and the
case rows back to `check-against`, whose whole-term infer gives bare `I64` or, for A7, an
infer error. Phase 83: across all 195 SPECs (none untracked now) the claims run 62 to 82, and
83 appears only as this element's, in `E84` `:963`, `:1033` and the queue. The check census
reads 399 roots at `HEAD`, no symlink. No other SPEC's needle meets this element's added text.
Gate scripts' embedded sources (`recording.sh:264`, `pretty.sh:191`) hold no `case` or `let`
at a refined want, beyond the design's 694-file walk. The land is `E276`'s word for word, with
this element's paths and `prog/gate-let-escape.chiral` added to `L`. The re-pin covers `E276`
SPEC `:446` (L1's line), `:526` and `:529` (MT1's and MT4's sets): with this element in, L1
reaches `check-let`, never `infer-let3`, under M0 and every `E276` mutant, and no other
`E276` row holds a `case` or `let` at a refined want (read across R1 to R15, A1 to A5).

**Fixes in place.**

- `E84`'s step 0 and §2 moved at `70302af2`: §3 *Order* and §5 cite `:215-216`, which reads
  `built` for `E286`, and `:87`, which names `E286` at Phase 83. The "uncommitted edit" and
  "still reads `designed`, `unminted`" were stale.
- §2's gates on the kernel's text add `mutant.sh` (`:290-298`); its two needles do not meet
  this element's text.
- Step 0 cites `L1-LINE` at `E276` SPEC `:270`, its value at `:176` by the rule at `:446`.
- §4: the claim that each mutant "still compiles the compiler's own source, which reaches
  none of these branches" was false for MT2 and MT3, whose line every checked `case` reaches,
  and beside the point, since `$CC` builds every mutant compiler. It now says why no mutant
  moves the rows' one import. §4 also states that `E275`, `E277` and `E279` in the base move
  no row, which it had said only of `E276` and `E278`.

**Prior art.** Re-queried at `25191147`: `Dunfield`, `Rondon`, `Local Type Inference` 0 in
`records/findings.md`. The three sources stay owed to a `research` run (§5).

**Holes, each owed a row.** `E276` SPEC `:176` records `L1-LINE` as
"`load: cannot prove refinement` unless `CK39` landed", where `:446` sets it to `LET` when
step 0 reads that line, and the base reading is that line whether `CK39` landed or not. The
⚑ note fixes the order, so `:446`'s value governs; step 0 here stops on any other value.

**Next step:** `implement` `E286` once `E276` and `E278` read `built`.
