---
element: E276
slug: lets-inferred-type-does-not
title: **A let's inferred type does not outlive its binder**
design: arcs/parts/checker-core-CK40.md
status: draft
updated: 2026-11-07
---

# E276 SPEC: **A let's inferred type does not outlive its binder**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK40.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `d7b4a173`; `HEAD` reached `39a64d38` while this ran, with no change under
`lib`, `prog`, `bin` or `tools`. `lib/typing/kernel.chiral` last changed at `5fb30345`,
`lib/typing/refine.chiral` at `c6e2c5da` and `lib/typing/diag.chiral` at `4171db0c`, all
before the design's `eaa21de8`, so every `lib/` line the design cites still holds. Every
`lib/` and `tools/` line below was read by `git show HEAD:`, since the shared working tree's
`lib/` and `prog/` carry another lane's uncommitted edits. The probes in §2 ran on `HEAD`'s
`bin/chirality-bin`, sha256 `17a6769dc042…` (the binary the design probed), over a
`git archive` of `bin`, `lib` and `prog` at `HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e276s/`,
each a single `bin/chirality check`. No program was run.

## 1. Deliverable

- **After this runs:** a `let` whose body's inferred type names the `let`'s binder anywhere
  in it, a refinement fact, a data index or a closure, in a codomain or a domain, is refused
  as `let body type mentions the let's binder`, at every quantity; the shared escape check
  that `let` sites and case arms both run refuses any level the outer context lacks, whether
  the quote would show it below 0 or capture it under the type's own binder; an inferred
  type that names no leaving binder is unchanged.
- **Chosen shape:** Shape A of the design (§4, called at §5): `infer-let3` runs
  `ensure-escapes` with `outer = c` and `inner = ctx-bind q vty c`, refusing with a new arm
  `jg-let-escapes`; `ensure-escapes` takes its refusal as a parameter; the dangling-level
  clause lives inside `ensure-escapes`. Design §3 item 2 and §7 R4 left the clause's
  mechanism to this SPEC: it is the quote started above every level the value holds (§2).
- **Non-goals:**
  - Weakening a covariant fact instead of refusing (design Shape B) and substituting a
    literal binder (Shape C′, which would admit L1): design §5 questions 1 and 5.
  - `nth`'s and `eval-case`'s `stuck` aliasing level 0 for every other caller:
    `checker-core/CK42` (PRB-148), design §5 question 3.
  - A refined seat's fact dropped for a pure non-operand argument (C01): `checker-core/CK43`
    (PRB-149).
  - An effectful argument copied into a dependent result: `checker-core/CK41` (PRB-147).
  - A refined want pushed into a `let`'s body: `checker-core/CK39`.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `infer-let3`, `lib/typing/kernel.chiral:1103-1110` | one case of about 4 lines | the body is inferred at `:1105` in `ctx-bind q vty c`, its usage closed at `:1108`. The escape check goes between them, as `proc-branch2` runs `ensure-escapes` (`:1488`) before `branch-finish`'s usage check. `bty2`, the shifted type, is what `tc-ok` returns | agrees: 3 lines and a 2-line comment |
| `ensure-escapes`, `:1449-1455`, its declare `:531`, its one caller `:1488` | takes its refusal as a parameter | it builds `(esc-err (r-judged (subj-none) (jg-esc-binders)))` at `:1454`; `EscR` (`:435`) carries a `Reason`. A fourth parameter of type `Judg` (imported from `typing/diag`, `:21`) and the caller passing `(jg-esc-binders)` keep the case message byte for byte, which C26 reads (`prog/gate-effect-row.chiral:262`, `tools/test/samples/e39/corpus.tsv:39`) | agrees |
| the dangling-level clause, design §3 item 2, §7 R4 | a walk over `Value` beside `ub-at`, or a quote that starts the type's own binders above every level held; the SPEC picks | `quote-val` gives a Pi's or a lambda's binder the level `lvl` (`:865-868`) and quotes a free level `k` as `t-var (lvl-1-k)` (`:886`; facts the same way, `sym-atoms` `:1563-1565`). Quoted at `top`, any number at or above every level the value holds, a binder introduced by the quote can collide with nothing, and a level `k` in `[outer, top)` reads at depth `d` as an index in `[d, d + top - outer)`. `ub-at` already refuses exactly that band (`:1388`), `sc-at` already shifts by it (`:1417`). So the clause is three changed lines in `ensure-escapes` (`top`, `nb = top - outer`, the quote at `top`) and one walk, `val-top`, for "one more than the highest level held". A walk that refused a held level directly would read closure environments, which `env-of` fills with every level of the context (`:657-664`), so a closure that holds a binder it never mentions would refuse; the quote reads only what a closure's body reaches | constrains: the quote, and `val-top` beside `sc-at` (§3) |
| `val-top`'s reach | nothing said | levels sit in `n-var` heads (`Neut`, `:40-43`), in closure environments (`Clos`, `:37`; a Pi's seat closure `VSeat`, `:39`) and in a constraint's `sym` list (`lib/typing/refine.chiral:18`). Any value's every arm must be walked; an over-count only raises `top`, which changes no answer. `max-lvl` exists (`:666-667`). The kernel refuses a case with a missing arm (probe P2c), so a walk with no `_` arm makes any new `Value` or `Neut` arm a load failure until it is walked | constrains: no `_` in `val-top` or `neut-top`; six `declare`s, since the walk is mutually recursive and the kernel's untyped defs need one each (`:531-543`) |
| behaviour where nothing dangles | "no inferred type that names no binder changes" | where every held level is below `inner`, `top = inner` and the quote, `nb` and the shift are today's. Where a closure holds a level at or past `inner` that its body never reaches, `top > inner` and the result is the same term evaluated in the same env. So the case arm changes only where it referenced a dangling level, which it used to re-aim (A11) or capture (D12) | agrees |
| which checked positions reach `infer-let3` | the ledger's admits A1 `(let (n 1000) (lt-of 1000 5))`, A2 `(let (n 1000) n)`, A3 a `let` in an argument | `check-body` sends a `let` in a checked position to `check-let` (`:1150`), which returns no type; an argument is checked against its seat. So A1 and A2 as written, in a def's body, and A3 never reach `infer-let3` and would pass by looking at nothing. `infer-let3` is reached from `infer`'s `t-let` arm (`:946`): a `let`'s value, a scrutinee, an application head, a constructor argument whose type is inferred, and `check-against`'s whole-term `infer` (`:1637`) under a refined want | constrains: A1 and A2 sit as a `let`'s value (§4); A3 stays as the ζ regression row it was in the design (A16); A5 added, a fact on an outer binder carried through the shift |
| L1, `(the (refine I64 (< 1000)) (let (n 1000) (lt-of n 5)))` | "stays refused" | today `check-against` checks the `let` against `I64` (`:1634`), then infers it whole (`:1637`) and fails `entails`: `cannot prove refinement`. With this element that infer reaches `infer-let3` and refuses first, so the message becomes the `let` message. `checker-core/CK39`, designed, routes a refined want over a `t-let` to `check-let` and so moves it back | constrains: L1's expected line is the one step 0 measures (§4) |
| MT1's red set, design §5 | R1 to R15 admitted | with the clause in `ensure-escapes` and MT1 removing only the `let` site's call, R9 (A11) and R15 (D12) leak their level into the arm, and the arm's own check now refuses it as `case branch type mentions branch binders`. Each still reads red, since every R row pins the `let` message | constrains: MT1's prediction (§4) |
| `Judg`, `lib/typing/diag.chiral:99-116`, renderer `:447` | the arm and its message, 2 lines, 46 arms | 46 arms at `HEAD`, three to a line; the renderer is the one exhaustive `case` over `Judg` (`:434-483`). Phase 24 counts the arms and wants 46 (`tools/test/arity.sh:547-549`); its mutant M7 replaces the sum's last line (`:567`) and wants 47 (`:571`). `E270` and `E271` (audited, unbuilt) each add one arm on a line of their own and `E262` takes five out | constrains: the arm on a line of its own after `:103`, so M7's needle still matches once; Phase 24's count and M7's each rise by one from what they read at the build's base, the row text naming `E276` |
| names | nothing said | `git grep` finds no `jg-let-escapes`, `val-top`, `vals-top`, `clos-top`, `neut-top`, `vents-top` or `sym-top` under `lib/`, `prog/` or `tools/` at `HEAD` | agrees |
| the gate's home, design §5 question 7 and MT3's direct call | deferred to here | `records/author-calls.md:546` rules every gate native. The template is `tools/test/linear-record.sh` with `prog/gate-linear-record.chiral` (kernel refusals, mutant compilers over a scratch `lib/`), as `E275` follows it. MT3's witness calls `ensure-escapes` on constructed values, so it is a run root importing `typing/kernel`, built once per compiler variant over that variant's `lib/` (the mutant edits the kernel source the witness links) and run by the judge for its exit | constrains: Phase 73, §4 |
| the phase number, `tools/test/run-tests.sh:353-357` | none | "a gate takes the first number that collides with nothing". Registered at `HEAD`: 61 the highest (`:412`); the working tree adds `run_phase 46`, uncommitted. Claimed in `docs/elements/specs/`: 62 to 71 as `E275` §2 lists them, and 72 by `E275`. `grep -rE '(Phase|phase|run_phase) 73'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 73 |
| the build's sources | nothing said | as `E275` §2 measured: the judge imports `runtime/proc` and `evidence/gate-judge`, which carry foreign uncommitted edits, and four suite scripts read `git show "$BASE_REV:…"` | constrains: every build and suite run in a `git worktree` of `HEAD` (§3) |
| `E275`, `CK39`, `CK41`, `CK42`, all on `kernel.chiral` | serial builds, each re-taking lines at step 0 (design §5, composition) | `E275` step 1 adds four declares after `:562` and edits `:1644` in place, then about 36 lines after `:1644`. Every target here after `:562` moves by 4 if it lands first: `infer-let3` `:1103-1110` to `:1107-1114`, the walk's insertion point `:1447` to `:1451`, `ensure-escapes` `:1448-1455` to `:1452-1459`, the caller `:1488` to `:1492`, `check-against`'s infer `:1637` to `:1641`; `:531` and `:543` stay. Its block after `:1644` lies below every target here. `CK39` edits `check` `:1130-1134`, between `infer-let3` and the escape block; `CK41` edits `infer-app2` `:1074-1085`, above both; `CK42` edits `Neut` `:40-43`, `:575` and `quote-neut` `:883-888`, and grows `Neut` to five arms, which `neut-top` must then walk | constrains: step 0 re-takes every target by its text, not its number (§3) |

**Probes, this run.** Each one `bin/chirality check` on the binary above.

| # | probe | result |
|---|---|---|
| P1 | a root importing `typing/kernel` holding §3's walk and new `ensure-escapes` under renamed copies, MT2's replacement expression in a typed def, the string `"let body type mentions the let's binder"`, and §4's witness logic over the copies | `OK`. Three controls, an `I64` for the `Judg` argument, a `SymOp` for the level in `sym-top`, an `I64` for the message string: each `load: type mismatch` |
| P2 | P1 with the walk written with no `_` arm (the text of §3) | `OK`; its control, `neut-top` without its `n-prim` arm, `load: non-exhaustive case` |
| P3 | §4's witness `w.chiral` against `HEAD`'s three-argument `ensure-escapes`; the same text over P2's copies | `load: cannot apply a non-function`; `OK` |
| P4 | §4's twenty-one row sources | R1 to R15 `OK`; A1, A2, A3, A5 `OK`; A4 `load: case branch type mentions branch binders`; L1 `load: cannot prove refinement`. A5's control, `(need-lt 3 z)`, `load: cannot prove refinement` |

**Constraints carried into §3:** the check between the body's infer and its usage close;
the refusal as a fourth parameter; the clause as a quote at `top` with a wildcard-free
`val-top` and six declares; the arm on a line of its own; Phase 24's two counts; A1 and A2
as `let` values, A5 added; L1's line by step 0; Phase 73 with MT3's witness a run root per
compiler; the build in a worktree of `HEAD`; targets re-taken by text.

**Refusals:** none. The code admits Shape A as the design states it.

### Prior art

`records/findings.md` at `d7b4a173`: `Dunfield`, `Rondon`, `zeta`, `ζ`, `scope escape`,
`escape check`, `skolem` and `locally nameless` return 0; `Krishnaswami` 3 and `Liquid` 16,
none on a `let`'s well-formedness; `avoidance` 2 and `well-formed` 7, on other subjects
(JVM, WebAssembly, CakeML, layout). The design's sources stay unpinned and owed to a
`research` run, an `FD` row: Rondon, Kawaguchi and Jhala, "Liquid Types" (PLDI 2008), the
well-formedness of a `let`; Dunfield and Krishnaswami (ICFP 2013; "Bidirectional Typing",
2021), the context discipline; a dependent kernel's ζ rule; and the polarity-aware answer
to a variable leaving scope (design §7). The quote-above-the-held-levels device is the
de Bruijn level discipline itself (`env-of`'s comment, `:655-656`); no published source is
leaned on for it.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green
> gate.

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached
worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`. The landed
commit is made in the shared tree by copying exactly step 1's paths across and committing
with a pathspec (step 1, *Land*). `git worktree remove "$W"` follows the commit.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks (399 at `HEAD` by `E275`'s count,
re-counted at step 0), through `bin/chirality check`; a root's record is its exit and first
diagnostic line. This element adds refusals, so any root can move: every root is checked
under the base binary at step 0 and again under the candidate (`CHIRALITY_COMPILE`) at
step 1. Predicted movers, all under `tools/test/samples/e276/`: R1 to R15, `OK` to the `let`
message; L1, if step 0 read `cannot prove refinement`, to the `let` message; `w.chiral`,
`cannot apply a non-function` to `OK`. Nothing else moves (design §7, the census over every
binder). Any other mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - The shared tree's `tools/test/run-tests.sh` carries no uncommitted line from another
    lane. At `d7b4a173` it carries `run_phase 46` for the untracked `peel-index.sh`
    (`git diff tools/test/run-tests.sh`). Until that lands or leaves, stop and report with
    nothing written: the commit pathspecs `run-tests.sh` whole, as `E275`'s step 0 states for
    the same line.
  - `git -C /workspace/chirality status --short --` over `lib/typing/kernel.chiral`,
    `lib/typing/diag.chiral`, `bin/chirality-bin`, `prog/gate-let-escape.chiral`,
    `tools/test/let-escape.sh`, `tools/test/samples/e276`, `tools/test/arity.sh` and
    `records/census-readings.md` prints nothing.
  - Phase 73 is still free: no `run_phase 73` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say
    so.
  - No def of §2's seven names under `lib/`, `prog/` or `tools/`.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`), and its number is recorded beside the `HEAD` number here; a line that
    matches other than once stops the build and is reported. `kernel.chiral`:
    `(declare ensure-escapes  (-> Ctx Ctx Value EscR))` (`:531`);
    `(declare sc-mb           (-> I64 I64 (Maybe Term) (Maybe Term)))` (`:543`);
    `(def infer-let3` (`:1103`); `; _ensure_escapes: a branch-inferred type must make sense in the outer context.`
    (`:1448`, the walk goes on the line before it, after the blank that ends `sc-mb`);
    `(case (ensure-escapes c ctx2 rt)` (`:1488`). `diag.chiral`:
    `  (jg-esc-binders)        (jg-dup-branch)       (jg-branch-nonctor)` (`:103`);
    `        ((jg-esc-binders)       "case branch type mentions branch binders")` (`:447`).
    `arity.sh`: the line holding `if [ "$narm" = "` (`:548`) and the one holding
    `[ "$m7a" = "` (`:571`); record the two counts they want. If `E275` landed first the
    kernel numbers past `:562` read 4 higher (§2); if `CK39`, `CK41` or `CK42` landed, by
    their own deltas; if `E270`, `E271` or `E262` landed, the two `arity.sh` counts differ
    from 46 and 47.
  - If `CK42` landed, `Neut` has more than three arms: `neut-top` (§3 step 1) takes each,
    walking every level, value and closure the new neutral holds, and the build reports the
    arms' text.
  - Make `W` (above). In `W`, write §4's twenty-two sources under `tools/test/samples/e276/`
    and check each on the base binary: R1 to R15, A1, A2, A3, A5 `OK`; A4
    `load: case branch type mentions branch binders`; L1 refused, its line recorded as
    `L1-LINE` (`load: cannot prove refinement` unless `CK39` landed); `w.chiral`
    `load: cannot apply a non-function` (P3, P4). A different verdict stops the build.
  - Run the check census under the base binary and keep its records.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the check, the clause, the arm, Phase 73
- **Targets and change** (numbers at `HEAD`; use step 0's):
  - `lib/typing/kernel.chiral:531`, edited in place:
    `(declare ensure-escapes  (-> Ctx Ctx Value Judg EscR))`.
  - `lib/typing/kernel.chiral`, six lines after `:543`:
    ```
    (declare val-top         (-> Value I64))
    (declare vals-top        (-> (List Value) I64))
    (declare clos-top        (-> Clos I64))
    (declare neut-top        (-> Neut I64))
    (declare vents-top       (-> (List VEnt) I64))
    (declare sym-top         (-> (List (Pair SymOp I64)) I64))
    ```
  - `lib/typing/kernel.chiral`, `infer-let3` (`:1103-1110`) replaced by:
    ```
    ; E276 (checker-core/CK40): the body's type leaves the binder's scope, so it takes
    ; the escape check a case arm's type takes, refused as jg-let-escapes.
    (def infer-let3
      (lam (sig c amb q v b vty uv)
        (case (infer sig (ctx-bind q vty c) amb b)
          ((tc-err m) (tc-err m))
          ((tc-ok bty ub)
            (case (ensure-escapes c (ctx-bind q vty c) bty (jg-let-escapes))
              ((esc-err m) (tc-err m))
              ((esc-ok bty2)
                (case (close-binder ub q uv)
                  ((ck-err m) (tc-err m))
                  ((ck-ok u) (tc-ok bty2 u)))))))))
    ```
  - `lib/typing/kernel.chiral`, after the blank line that ends `sc-mb` (`:1447`) and before
    the `; _ensure_escapes` banner (`:1448`), then a blank line:
    ```
    ; E276 (checker-core/CK40): one more than the highest level a value holds, closure
    ; environments and symbolic facts included. ensure-escapes quotes at or above it, so
    ; the type's own binders take levels nothing in the value already names. No `_` arm:
    ; a new Value or Neut arm fails to load here until it is walked.
    (def neut-top  (lam (h) (case h ((n-var k) (+ k 1)) ((n-global n) 0) ((n-prim n) 0))))
    (def clos-top  (lam (c) (case c ((clos env bd) (vals-top env)))))
    (def vals-top  (lam (vs) (case vs (nil 0) ((cons x r) (max-lvl (val-top x) (vals-top r))))))
    (def vents-top (lam (es) (case es (nil 0) ((cons e r) (case e ((vent k l as) (max-lvl (vals-top as) (vents-top r))))))))
    (def sym-top   (lam (sym) (case sym (nil 0) ((cons f r) (case f ((pair op k) (max-lvl (+ k 1) (sym-top r))))))))
    (def val-top
      (lam (v)
        (case v
          ((v-type n)        0)
          ((v-pi q s d c)    (max-lvl (val-top d) (max-lvl (clos-top (vseat-row s)) (clos-top c))))
          ((v-lam c)         (clos-top c))
          ((v-ne h sp)       (max-lvl (neut-top h) (vals-top sp)))
          ((v-primty n)      0)
          ((v-lit-i n)       0)
          ((v-lit-s x)       0)
          ((v-con dn cn as)  (vals-top as))
          ((v-tcon dn as)    (vals-top as))
          ((v-refine b cns)  (max-lvl (val-top b) (case cns ((constraint lo hi ex sym) (sym-top sym)))))
          ((v-row tp es vs)  (max-lvl (vents-top es) (vals-top vs))))))
    ```
  - `lib/typing/kernel.chiral`, `ensure-escapes` (`:1449-1455`) replaced, the banner at
    `:1448` kept and three comment lines added under it:
    ```
    ; E276: the quote starts at `top`, at or above every level the value holds, so a level
    ; the inner context lacks reads as an index inside the band [outer, top), never below
    ; 0 and never captured by the type's own binder. The refusal is the calling site's.
    (def ensure-escapes
      (lam (outer inner tyv why)
        (let (top (max-lvl (ctx-len inner) (val-top tyv)))
          (let (nb (- top (ctx-len outer)))
            (let (term (quote-val top tyv))
              (case (ub-at nb 0 term)
                (true  (esc-err (r-judged (subj-none) why)))
                (false (esc-ok (eval-term (env-of outer) (sc-at nb 0 term))))))))))
    ```
  - `lib/typing/kernel.chiral:1488`, edited in place:
    `(case (ensure-escapes c ctx2 rt (jg-esc-binders))`.
  - `lib/typing/diag.chiral`, a new line after `:103`: `  (jg-let-escapes)`; and after the
    renderer's `jg-esc-binders` line (`:447`, `:448` once the first line is in):
    `        ((jg-let-escapes)       "let body type mentions the let's binder")`.
  - `tools/test/arity.sh:548-549`: the count step 0 read rises by one (47 at `HEAD`), in both
    the test and the `bad` line, and the `ok` text appends `; E276 added jg-let-escapes`.
    `:570-575`: M7's wanted count rises by one (48 at `HEAD`), with the same note in its `ok`
    text.
  - Phase 73: `prog/gate-let-escape.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-let-escape-main`, its header listing §4's
    rows and mutants and `L1-LINE` as a constant; `tools/test/let-escape.sh`, new, its front
    end, its `mutant` editing `typing/kernel.chiral` and building each variant's witness
    before the scratch `lib/` is removed; §4's twenty-two sources under
    `tools/test/samples/e276/`. `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 73 "a let's inferred type does not outlive its binder (E276)" let-escape.sh`.
- **This is the one build step, and every piece rides in it.** Phase 24's count moves with
  the arm, and Phase 73's R rows are `OK` before the check (P4), so a split leaves the suite
  red between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 73 green, every
  row `ok`, M0's red set empty and MT1 to MT4's pinned (§4). Phase 24 green at its new counts.
  The full suite matches step 0's baseline plus Phase 73. The check census moves only the
  predicted movers. `tools/test/registration.sh` green with `let-escape.sh` dispatched; if its
  reach census moved, record it with `--record` (`registration.sh:31-33`), which appends to
  `records/census-readings.md`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 73, Phase 24
  and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree.** HEAD has moved under commits in this tree (PRB-150,
  `records/lenses/problems.md`), so the land reads HEAD once, tests that reading, and checks
  the commit after making it. `G` is `git -C /workspace/chirality`.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds. A detached HEAD, or an `$H` that does
     not descend from `$BASE`, stops the land: report both shas, keep `W`, commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo step 0 and step 1.
  3. `$G status --short --` over step 0's paths and `tools/test/run-tests.sh` prints nothing.
  4. Copy from `W` into the shared tree exactly `lib/typing/kernel.chiral`,
     `lib/typing/diag.chiral`, `bin/chirality-bin`, `prog/gate-let-escape.chiral`,
     `tools/test/let-escape.sh`, `tools/test/samples/e276/`, `tools/test/arity.sh`,
     `tools/test/run-tests.sh`, and `records/census-readings.md` if `--record` wrote it.
     `git add --` the new paths, then `git commit -- <those paths>`.
  5. `$G rev-parse HEAD^` is `$H`, and `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`.
     Either failing means HEAD moved between check 1 and the commit: report the commit's sha
     and master's, keep `W`, write nothing more.

  Then `git worktree remove "$W"`.
- **Size:** M. Compiler source about 41 lines over 2 files: `kernel.chiral` 6 declares,
  `infer-let3` 8 lines to 13, the walk 23 and a blank, `ensure-escapes` 7 lines to 8 plus
  3 comment lines, two lines edited in place; `diag.chiral` 2. `arity.sh` 4 lines edited
  in place. The gate about 220 lines of judge, 110 of front end and about 420 over twenty-two
  sources (twenty share a 15-line header); one line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:529`, `E276` to `built`, Phase 73 named, its check
  rewritten to §4's rows and mutants with each red set as measured; the roster row
  `checker-core/CK40` (`docs/arcs/checker-core-arc.md:658`) to `built`;
  `docs/definitions/status-ledger.md:222`, the dependent-types row, naming the escape check at
  an inferred `let` and a case arm, and the refusal of a level the outer context lacks;
  `records/lenses/problems.md`, PRB-146's `state:` to `FIXED` and its `owner:` line naming
  `E276` and Phase 73, PRB-148's `owner:` line naming the escape check's half closed by
  `E276` in both forms, each edited in place, no line added; a row appended at the end of
  `records/checker-core.md` with the generations' sizes, the census's counts and the four red
  sets.
- **Land:** step 1's land checks 1 (commit 1 in place of `$BASE`), 3 and 5 over these five
  files, and a commit by pathspec of exactly them. At `d7b4a173` another lane holds an
  uncommitted edit in `records/lenses/problems.md`: check 3 stops the land while it is there,
  and the run reports it rather than committing around it.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 41 lines over 2
files, against design §6's 2 files and about 24 to 34; the difference is comments, the six
declares the walk's recursion forces, and the walk's eleven explicit arms. The gate about
750 lines against §6's 110 to 160; the difference is the front end, the repeated header and
the witness root.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 73 absent;
  `tools/test/let-escape.sh`, `prog/gate-let-escape.chiral` and `tools/test/samples/e276/`
  absent; Phase 24 green at 46 and 47. On the base binary R1 to R15 check `OK`, which is
  PRB-146 (P4).
- **Expected:** Phase 73 green on one line, every row `ok`, M0 empty, each mutant's red set
  as pinned. Phase 24 green at its counts plus one. Every other phase as the baseline.
- **Named phase:** 73,
  `run_phase 73 "a let's inferred type does not outlive its binder (E276)" let-escape.sh`.
- **Form:** every verdict is a row of `prog/gate-let-escape.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). Its import closure holds no `typing/` module. The front end resolves each row source
  into a blob over `lib:prog` with no `compile-main` appended, since each holds its own (a
  second fails `duplicate label`, `tools/test/linear-record.sh:14-16`), builds the mutant
  compilers, builds the witness for each variant, and hands the judge `cc`, `fx <row> <blob>`,
  `wit <label> <elf>`, `mode full` and `mut <label> <compiler> <base-src> <mut-src>` lines.
  The judge compiles each blob with each compiler as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <out>`, through `gj-run`, and
  reads exit, stderr and the output's size; it runs each `wit` ELF through `gj-run` and reads
  its exit. The row sources import `prelude/prelude` (R14 also `memory/buf` and
  `memory/seal`), which no mutant edits, so one blob serves every compiler. `w.chiral` imports
  `typing/kernel`, which every mutant edits, so the front end blobs it over each variant's
  `lib/` (M0's is `lib/`) and builds it with `$CC` into that variant's `wit` ELF.
- **The row sources.** Every source but R14 and `w.chiral` is the header `H` below, then
  `(def t (=> I64 I64) (lam (u)`, its body on the next line closed by `))`, then
  `(def compile-main (=> I64 I64) (lam (n) 0))`. `u` sits at level 0 and `t` is off
  `compile-main`'s reach, so a refusal is the loader's check of `t` and a mutant that loses it
  turns the row into `compiled`. `H` is the design's header, its §2 and §7 externs together:
  ```
  (import "prelude/prelude")
  (declare lt-of (=> (w n I64) I64 (refine I64 (< n))))
  (def lt-of (=> (w n I64) I64 (refine I64 (< n)))
    (lam (n k) (case (<i k n) (true k) (false (lt-of n (- n 1))))))
  (def need-lt (=> (w a I64) (refine I64 (< a)) I64) (lam (a b) b))
  (data Bx () (bx (k I64)))
  (data Box ((n I64)) (box (k (refine I64 (< n)))))
  (data Tag ((n I64)) (tag (v I64)))
  (def tag-of (=> (w n I64) (Tag n)) (lam (n) (tag 0)))
  (def need-tag (=> (w m I64) (Tag m) I64) (lam (m t) m))
  (extern mk-box (-> (w n I64) (Box n)))
  (extern ltp  (-> (w n I64) I64 (refine I64 (< n))))
  (extern ltp1 (-> (1 n I64) I64 (refine I64 (< n))))
  (extern ltp0 (-> (0 n I64) I64 (refine I64 (< n))))
  (extern need1 (-> (w a I64) (1 b (refine I64 (< a))) I64))
  ```
  `LET` below is `load: let body type mentions the let's binder`; `CASE` is
  `load: case branch type mentions branch binders`.

| row | file, body | route (design probe) | verdict |
|---|---|---|---|
| R1 | `r1.chiral`: `(let (z (let (n 1000) (lt-of n 5))) (need-lt z z))` | a fact onto the outer binder (A01, P15) | refused, exit 1, no output, stderr holds `LET` |
| R2 | `r2.chiral`: `(let (z (let (a 0) (let (n 1000) (lt-of n 5)))) (let (w 3) (need-lt w z)))` | onto a later binder (A03) | the same |
| R3 | `r3.chiral`: `(let (z (let (a 0) (let (n 1000) (lt-of n 5)))) ((the (=> I64 I64) (lam (w) (need-lt w z))) 3))` | onto a lambda parameter (A08) | the same |
| R4 | `r4.chiral`: `(let (z (let (a 0) (let (1 n 1000) (ltp1 n 5)))) (let (w 3) (need1 w z)))` | inner binder at `1` (B01) | the same |
| R5 | `r5.chiral`: `(let (z (let (0 n 1000) (ltp0 n 5))) (need-lt z z))` | inner binder at `0` (B02) | the same |
| R6 | `r6.chiral`: `(let (1 z (let (a 0) (let (n 1000) (ltp n 5)))) (let (w 3) (need1 w z)))` | outer binder at `1` (B04) | the same |
| R7 | `r7.chiral`: `(let (g (let (a 0) (let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x)))))) (let (w 3) (need-lt w (g 5))))` | a Pi codomain (A13) | the same |
| R8 | `r8.chiral`: `(let (t (let (a 0) (let (n 1000) (tag-of n)))) (let (w 3) (need-tag w t)))` | a data index (A14) | the same |
| R9 | `r9.chiral`: `(let (z (case (bx 7) ((bx k) (let (n 1000) (lt-of n 5))))) (need-lt u z))` | an inferred `let` in a case arm (A11) | the same |
| R10 | `r10.chiral`: `(case (let (n 1000) (mk-box n)) ((box k) (need-lt k k)))` | a scrutinee, the index typing the field (D01) | the same |
| R11 | `r11.chiral`: `(case (some (let (n 1000) (lt-of n 5))) ((some k) (need-lt k k)) ((none) 0))` | a constructor argument (D03) | the same |
| R12 | `r12.chiral`: `(let (z ((let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x)))) 5)) (need-lt z z))` | an application head (D05) | the same |
| R13 | `r13.chiral`: `(let (g (let (a 0) (let (n 0) (the (=> (refine I64 (< n)) I64) (lam (x) (need-lt n x)))))) (let (w 99999) (g (lt-of w 5))))` | a Pi domain (D10) | the same |
| R14 | `r14.chiral`, below | an `E259` `Bbuf` index inside `seal` (D08) | the same |
| R15 | `r15.chiral`: `(let (g (case (bx 7) ((bx k) (let (n 1000) (the (=> I64 (refine I64 (< n))) (lam (x) (lt-of n x))))))) (need-lt 3 (g 3)))` | a case arm's Pi codomain the quote would capture (D12) | the same |
| A1 | `a1.chiral`: `(let (z (let (n 1000) (lt-of 1000 5))) (need-lt 1000 z))` | an inferred `let` whose type names no binder | compiled, exit 0, output non-empty |
| A2 | `a2.chiral`: `(let (z (let (n 1000) n)) (need-lt z (lt-of z 5)))` | an inferred `let` returning its binder at `I64` | the same |
| A3 | `a3.chiral`: `(need-lt 1000 (lt-of (let (n 1000) n) 5))` | ζ in an argument (A16); reaches `check-let`, not `infer-let3` | the same |
| A4 | `a4.chiral`: `(let (z (case (bx 1000) ((bx k) (lt-of k 5)))) (need-lt z z))` | the case arm's own refusal (A10, C26's message) | refused, exit 1, no output, stderr holds `CASE` |
| A5 | `a5.chiral`: `(let (z (let (n 1000) (lt-of u 5))) (need-lt u z))` | a fact on an outer binder carried through the quote and the shift | compiled, exit 0, output non-empty |
| L1 | `l1.chiral`: `(let (z (the (refine I64 (< 1000)) (let (n 1000) (lt-of n 5)))) (need-lt 1000 z))` | the honest annotation (A09): the binder stays opaque | refused, exit 1, no output, stderr holds `L1-LINE`: `LET` when step 0 read `cannot prove refinement`, `load: cannot prove refinement` when `CK39` had landed |
| W1, W2 | `w.chiral`, below, one `wit` ELF per variant | the clause, called directly: a level the inner context lacks, below 0 (W1, A11's form) and captured under the type's own Pi binder (W2, D12's form) | exits 0: W1 is the exit mod 3, W2 the exit divided by 3, each 0 |

`r14.chiral`:
```
(import "prelude/prelude")
(import "memory/buf")
(import "memory/seal")
(def lt0-of (-> (w n I64) I64 (refine I64 (>= 0) (< n)))
  (lam (n k) (case (<i k 0) (true (lt0-of n 0)) (false (case (<i k n) (true k) (false (lt0-of n (- n 1))))))))
(def f (-> I64 I64) (lam (q) (seal I64 (row) (lam (s u)
  (let (i (let (a 0) (let (n 1000) (lt0-of n 999))))
    (let (m (the (refine I64 (>= 0) (< 576460752303423488)) 4))
      (let (b (bbuf-new s m 0))
        (case (bbuf-put s m b i 65) ((unit) 0)))))))))
(def compile-main (=> I64 I64) (lam (n) 0))
```

`w.chiral`, the MT3 witness (design §5 question 7, §7 R4):
```
; E276 W1, W2: the shared escape check refuses a level the inner context lacks,
; called directly (no checked program reaches the clause once infer-let3 runs it).
; outer is [u], inner [u, k]; level 2 is past both. Exit w1 + 3 * w2, each
; 0 when the escape is refused and its control (level 0) admitted, 1 when the
; escape is admitted, 2 when the control is refused.
(import "prelude/prelude")
(import "typing/kernel")
(def w-outer Ctx (ctx-bind (qw) (v-primty "I64") ctx-nil))
(def w-inner Ctx (ctx-bind (qw) (v-primty "I64") w-outer))
; W1: a fact on level k, quoted at the inner length as an index below 0 when k is 2
(def w-fact (-> I64 Value)
  (lam (k) (v-refine (v-primty "I64") (constraint none none nil (cons (pair (s-lt) k) nil)))))
; W2: I64 -> {< level k}, the codomain closure holding k, captured by the Pi's own binder when k is 2
(def w-pi (-> I64 Value)
  (lam (k) (v-pi (qw) (vseat (clos nil (t-row false nil nil))) (v-primty "I64")
             (clos (cons (fresh k) (cons (fresh 1) (cons (fresh 0) nil)))
                   (t-refine (t-primty "I64") (cons (r-atom (s-lt) (t-var 1)) nil))))))
(def w-esc (-> Value EscR) (lam (v) (ensure-escapes w-outer w-inner v (jg-esc-binders))))
(def w-verdict (-> EscR EscR I64)
  (lam (hit ctl)
    (case hit
      ((esc-ok v) 1)
      ((esc-err m) (case ctl ((esc-err m2) 2) ((esc-ok v2) 0))))))
(def compile-main (=> I64 I64)
  (lam (n) (+ (w-verdict (w-esc (w-fact 2)) (w-esc (w-fact 0)))
              (* 3 (w-verdict (w-esc (w-pi 2)) (w-esc (w-pi 0)))))))
```
Under today's quote at the inner length, W1's fact reads `t-var -1` and passes `ub-at`, and
W2's reads `t-var 0` under the Pi and passes as internal: both admitted, exit 4. Under §3 both
quote at `top = 3` and read inside the band. Each control's level 0 is outer, so `top` is the
inner length and the control is admitted under every variant.

**The mutants.** Each is a literal patch to `typing/kernel.chiral` in a scratch `lib/`, refused
unless its needle occurs once and the file changed (`tools/test/linear-record.sh:48-57`); a
compiler built from `prog/compiler.prog` over that `lib/` by `$CC`, run over every row; and a
`wit` ELF built from `w.chiral` over that `lib/`. A refused edit hands in the base source as its
own, which the judge reads red. The judge asserts each mutant compiler differs from `cc` and its
source from the base, runs M0 green on every row, and pins each mutant's FULL red set, W1 and W2
included. Each mutant only admits more, so each still compiles the compiler's own source. The
predictions are reasoned from §3's code, not run (no build in this stage); the first green run
records each set end to end, and a set that differs from the prediction is reported with each
row's cause before it is pinned. A row reads red when it compiles or when its stderr lacks its
pinned line, so a refusal moved to another site is red. A mutant whose red set is empty fails
the phase. The front end builds four mutant compilers and five witnesses, serially.

| mutant | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` itself | nothing | empty |
| MT1 | `(case (ensure-escapes c (ctx-bind q vty c) bty (jg-let-escapes))` | `(case (esc-ok bty)` | the `let` site's check, today's code | R1 to R15, and L1 when `L1-LINE` is `LET`. R9 and R15 refuse at the arm as `CASE` (§2), the rest compile |
| MT2 | `(case (ub-at nb 0 term)` | `(case (ub-at nb 0 (case term ((t-refine tb tats) (t-refine (t-primty "I64") tats)) (_ (t-primty "I64"))))` | the check reads a top-level refinement's facts only, a fact-only fix | R7, R8, R10, R12, R13, R15 and W2, exit 3. Several of the six may refuse downstream (`load: cannot prove refinement` or `load: type mismatch`) rather than compile, since `sc-at` shifts the skipped band index into a capture or below 0; red either way |
| MT3 | `(let (top (max-lvl (ctx-len inner) (val-top tyv)))` | `(let (top (ctx-len inner))` | the dangling-level clause: the quote at the inner length, today's | W1 and W2, exit 4. No R row: each refuses at its inner `let`, where nothing dangles |
| MT4 | `bty (jg-let-escapes))` | `bty (jg-esc-binders))` | the `let` site reuses the case arm's refusal, design §5 question 2 | R1 to R15, and L1 when `L1-LINE` is `LET`: each refused as `CASE` |

No mutant reddens A1 to A5: each patch only widens what the check admits or renames a refusal
none of them reaches, and A4's refusal is the arm's own, before any `let` site. MT4 is not in
the design's packet; it witnesses that the R rows read the message, which design question 2
rests on.

- **Done when:** Phase 73 is green with M0 empty and MT1 to MT4 pinned, each red set as
  predicted or reported; Phase 24 green at its counts plus one; the check census moves only
  the predicted movers; the registration witness is green; and the suite otherwise matches the
  step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Weakening a covariant fact (Shape B) and a literal binder's substitution (Shape C′, L1):
    design §5 questions 1 and 5; a later row with a measured consumer.
  - `stuck` aliasing level 0 for every other caller of `nth` and for `eval-case`: PRB-148,
    `checker-core/CK42`. Its design grows `Neut` to five arms and lists the exhaustive matches
    on it (`docs/arcs/parts/checker-core-CK42.md:96-97`, `:164-166`); `neut-top` here is one
    more, with no `_` arm, so each new arm fails to load until `neut-top` walks it, and a
    neutral that holds a case's arms must walk their closures too. `CK42`'s design size does
    not count it.
  - A refined seat's fact dropped for a pure non-operand: PRB-149, `checker-core/CK43`.
  - An effectful argument at a dependent seat: PRB-147, `checker-core/CK41`.
  - A dangling level refused at a case arm prints `case branch type mentions branch binders`,
    though the level is no branch binder. No producer of one is known once this element lands
    (design §3 item 1), so the message is latent; a site-neutral refusal is a row's to own.
  - The prior-art sources unpinned in §2: a `research` run, an `FD` row.
  - The arc's roster cell text for `CK40` (`docs/arcs/checker-core-arc.md:658`), which names
    refinement facts only (design §6, roster cell, for the arc's owner).
- **Follow-on:** `E84` consumes this rule; its SPEC takes `CK36`, `CK39`, `CK40` and `CK41` at
  step 0 (design §1). `E275`, `E270` and `E271` cite `kernel.chiral` lines past `:543`, which
  move by 6, past `:1110` by 11, past `:1447` by 35 and past `:1455` by 39; `E270` and `E271`
  cite `diag.chiral` past `:103` and `:447`, each moving by one. Each re-takes them at its step
  0. `CK39`'s and `CK41`'s SPECs, when written, re-take the same.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK40]],
  [[arcs/parts/checker-core-CK39]], [[arcs/parts/checker-core-CK41]],
  [[arcs/parts/checker-core-CK42]], `E6`, `E84`, `E259`, `E270`, `E271`, `E275`,
  `checker-core/CK39`, `checker-core/CK41`, `checker-core/CK42`, `checker-core/CK43`,
  `records/lenses/problems.md` PRB-146, PRB-147, PRB-148, PRB-149, PRB-150,
  [[banks/erasure]], [[banks/attack-position]].
