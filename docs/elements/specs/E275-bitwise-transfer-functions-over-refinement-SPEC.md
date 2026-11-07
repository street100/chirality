---
element: E275
slug: bitwise-transfer-functions-over-refinement
title: **Bitwise transfer functions over the refinement domain**
design: arcs/parts/checker-core-CK36.md
status: audited
updated: 2026-11-07
---

# E275 SPEC: **Bitwise transfer functions over the refinement domain**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK36.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `f8e2a6b5`. `lib/typing/kernel.chiral` and `lib/typing/refine.chiral` last
changed at or before `5fb30345`, and `git log 5d0dcb77..HEAD` touches only three SPECs, so
every `lib/` line the design cites still holds. Every `lib/` line below was read by
`git show HEAD:`, since the shared working tree's `lib/` carries another lane's uncommitted
edits (`lib/lowering/tal/sys.chiral`, `lib/runtime/proc.chiral`, `lib/evidence/*`). The probes
in §2 ran on `HEAD`'s `bin/chirality-bin`, sha256 `17a6769dc042…` (the binary the design
probed), over a `git archive` of `bin`, `lib` and `prog` at `HEAD` in the session scratchpad,
one at a time.

## 1. Deliverable

- **After this runs:** an application of `band`, `bor`, `bxor`, or `shr` at a literal count
  from 1 to 63, checked against a refinement that its inferred type does not entail, is
  admitted when the range its operands give it, always `[0, h]` with `h >= 0`, entails the
  wanted one. `(band v 255)` with `v` bare proves a byte; `(band v -1)` still refuses.
- **Chosen shape:** Shape B of the design (§4, called at §5): a pure walk `bt-rng` over the
  term, called only on `check-against`'s refused branch, with the four rules and the smear in
  `lib/typing/refine.chiral` and the walk and the hook in `lib/typing/kernel.chiral`.
- **Non-goals:**
  - `+ - * / %`: design §5 question 3, GAP-23's remainder.
  - A refined want pushed into a `case`'s arms or a `let`'s body (design Q2, Q3):
    `checker-core/CK39`.
  - An application admitted inside a refinement atom: `enforcement/N22`.
  - Any inferred type. Nothing changes in `infer`; a let-bound intermediate keeps losing its
    range, and the written route stays `(the (refine I64 …) e)`.
  - `E84`'s site rewrites, the `utf8` floor guard among them (PRB-145).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `check-against`, `lib/typing/kernel.chiral:1632-1644` | the hook sits on the refused branch at `:1644` | the refused branch splits at `:1642`: a bare literal (`unann-lit`, `:1630-1631`) is decided by `satisfies` at `:1643`, anything else refuses at `:1644`. The walk hooks only the `none` arm at `:1644`. A literal that fails `satisfies` cannot be rescued, since `[0, k]` holds `k` | agrees |
| the declare block, `:439-571`, its VRefine group `:544-565` | nothing said | the kernel's defs at `:1632` and after are untyped `(def name (lam …))` against a `declare` in the block (`check-against` at `:562`). A use ahead of its declare fails: probe P4 below answers `load: unknown name f2` | constrains: four `declare` lines after `:562` |
| a variable operand, `infer`'s `t-var` arm `:941`, `ctx-lookup` `:648-652` | a variable reads its binder through `base-cns` (`:1666-1670`), any other leaf infers | `infer` on `(t-var ix)` returns `ctx-ty c ix`, the binder's type as narrowing left it. One leaf rule, infer then `base-cns`, reads both | constrains: one leaf, `bt-leaf`, the same reading |
| a literal operand, `infer`'s `t-lit-i` arm `:951` | a literal is its own point | `infer` gives a literal bare `I64` (`:951`), so the walk matches `(t-lit-i k)` ahead of the leaf. A literal under `the` reaches the leaf and `infer-ann`'s declared type (`:1113`); the `shr` count is matched as a bare `t-lit-i` only, as the design audit states (design §7, *`shr` counts*) | agrees |
| `base-cns`, `:1666-1670` | bare `I64` has no floor, refined `I64` reads its constraint | bare `I64` answers `c-top` (`:1668`), refined `I64` its `cns` (`:1669`), anything else `none` (`:1670`) | agrees |
| the prim spine, `lib/surface/syntax.chiral:27`, `:32`; `resolve`, `lib/surface/surface.chiral:182-196` | `(op a0 a1)` is `(t-app (t-app (t-prim op) a0) a1)` | a name reaches `c-prim` only when no binder, constructor, data or global holds it (`:183-195`); narrowing already matches this spine (`kernel.chiral:1714-1716`) | agrees |
| the rules, `lib/typing/refine.chiral:13-18`, `:93-102` | each rule tests its operands for non-negativity | each rule takes an operand already read as `(Maybe I64)`, `some h` non-negative with `h >= 0` or `none`. The non-negative tests live in the two readers, `bt-lit` for a literal and `bt-nn` for a constraint. `git grep` finds no `bt-` name under `lib/` or `prog/` at `HEAD` | constrains: MT1 patches `bt-lit`'s test, MT4 `bt-nn`'s ceiling test |
| the mutant `edit`, `tools/test/linear-record.sh:48-57` | each mutant a literal patch | `edit` replaces a needle inside one line (`awk` over `$0`) and refuses a needle that matches other than once | constrains: the smear is one line, `bt-bor`'s both-operands test is one expression, and MT3's red set grows to R2 and R4 (§4) |
| additivity, every caller of `check` in `lib/typing/kernel.chiral` and `lib/module/loader.chiral` | design §4: "it changes no inferred type", so every program that checks today still checks | no `(ck-err x)` arm in either file does anything but return the error (a scan of every `((ck-err` arm), and no caller elsewhere under `lib/` cases on `check`. A refusal at `:1644` ends the compile, so the walk runs only on a compile that was failing at that site | agrees |
| the gate's home, design §5 question 7 | deferred to here | `records/author-calls.md:546` rules every gate native. The template is `tools/test/linear-record.sh` and `prog/gate-linear-record.chiral` (kernel-side refusals, mutant compilers over a scratch `lib/`), with ELF runs read the way `prog/gate-region-buffer.chiral:21-25` reads them | constrains: Phase 72, §4 |
| the phase number, `tools/test/run-tests.sh:353-357` | none | the rule is "a gate takes the first number that collides with nothing" (`:356`). Registered at `HEAD`: 61 the highest (`:412`); the working tree adds `run_phase 46`, uncommitted. Claimed in `docs/elements/specs/`: 62 (`E262`, `E271`, `E274`, `E82`), 63 (`E82`), 64 (`E260`), 65 (`E263`), 66 (`E266`), 67 (`E269`), 68 (`E270`), 69 (`E271`), 70 (`E272`), 71 (`E273`). `E274` takes none (`E274-unwired-crossings-SPEC.md:74`, "No Phase 72"). Nothing under `docs/`, `records/`, `tools/`, `prog/` or `.planning/` claims 72 | constrains: Phase 72 |
| the build's sources | nothing said | the judge imports `runtime/proc` and `evidence/gate-judge` (`prog/gate-linear-record.chiral:32-38`), both carrying foreign uncommitted edits in the shared tree, and `judge_build` resolves over the tree it runs in. Four suite scripts read `git show "$BASE_REV:bin/chirality-bin"` (`apply-spine.sh`, `apply-word.sh`, `closure-dispatch.sh`, `defunc-blame.sh`) and `registration.sh --record` reads `git rev-parse HEAD`; `shape-census.sh` calls `git ls-files` and is held out of the suite (its `not-a-phase:` line). So a `git archive` cannot host the suite | constrains: every build and every suite run happens in a `git worktree` of `HEAD` (§3 step 0) |
| `E271`, audited and unbuilt | nothing said | `E271` edits `check-refine` at `:1608` and patches `refine.chiral` at the needles `(case (is-empty c1)` and `(some (min-hi hi k))` (`E271-refine-empty-SPEC.md` §4). In `refine.chiral` with this element's block appended, each still occurs once, and none of this element's five needles occurs in `E271`'s added text | agrees: either lands first; the second re-takes kernel lines at its step 0 |

**Probes, this run.** Each one compile, run or check by `bin/chirality` on the binary above.
`byte` is `(refine I64 (>= 0) (< 256))`.

| # | probe | result |
|---|---|---|
| P1 | §3's `refine.chiral` block, verbatim, in a root importing `typing/refine`, asserting nineteen values: `bt-smear` of 2^62 is 2^63 - 1; `bt-shr none 8` is 2^56 - 1; `bt-shr none 64` and `bt-shr none 0` are `none`; `(shr -1 c)` with `c` 64 through a variable is -1; `bt-nn` of `[0, -1]` and of `c-top` are `none`, of `[128, +inf)` is 2^63 - 1; `entails` of `bt-ceil-c 255` at `byte` true, of `bt-ceil-c 256` false; A6's chain `bt-bor (some 192) (bt-shr (some 2047) 6)` is 255; R5's is 2^45 - 1 | exit 0, all nineteen hold |
| P2 | each mutant's patched helper beside the base ones, over R1 to R8's operand readings | exit 0: under the base helpers R1 to R8 each read no range or one that fails its want; MT1 admits R1, MT2 R3, MT3 R2 and R4, MT4 R7, MT5 R8, and MT3 leaves R5 refused |
| P3 | §3's kernel block, its four declares and a copy of `check-against` with the new `:1644` arm, in a root importing `typing/kernel`, through `chirality check` | `OK`. The control, `(bt-lit sig)` for `(bt-lit k)`, answers `load: type mismatch` |
| P4 | a def whose body calls a name declared on a later line | `load: unknown name f2` |
| P5 | §4's fourteen row sources, through `chirality check` | each `load: cannot prove refinement`, exit 1: A1 to A6 are red before the rule |
| P6 | A1 to A6 with the bitwise term replaced by a literal of its value, or A4's by `a`, run | exits 255, 240, 251, 170, 169, 195: the bitwise term is each A row's only refusal site |
| P7 | §4's run root I1, run; then I1 with row 18's expected value moved by one | exit 0; exit 18 |

**Constraints carried into §3:** four declares after `:562`; one leaf rule; the literal
matched bare; the non-negative tests in `bt-lit` and `bt-nn`; every mutant needle on one
line; the build and the suite in a worktree of `HEAD`; Phase 72.

**Refusals:** none. The code admits Shape B as the design states it.

### Prior art

`records/findings.md` FD-152 row 38 (`:5090`) pins the failure the invariant is built against:
the eBPF verifier's ALU32 bounds for `AND`, `OR`, `XOR` reaching an inverted interval,
CVE-2021-3490 (`LXEBPF049C:16`). Here an inverted interval is empty and `entails` answers true
from it (`lib/typing/refine.chiral:97-98`); `bt-ceil-c` only ever receives `h >= 0`, and MT1
and MT4 are that class run. CWE-1335, "Incorrect Bitwise Shift of Integer"
(`records/findings.md:3300`, `CVCWECSV:917`), is the class the `shr` window of 1 to 63
answers, with R3 and MT2. Queries re-run over `records/findings.md` at `HEAD`: `KnownBits`,
`known bits`, `ConstantRange`, `Data.Bits`, `range analysis`, `value range` return 0; `tnum`
returns two hits on `:273`, neither the eBPF tracker; `bitwise` returns 15, none on range
transfer. Still unpinned and owed to a `research` run, as the design left them: the eBPF
verifier's `tnum` and scalar bounds for `AND`, `OR`, `XOR`, `RSH`; LLVM's `KnownBits` and
`ConstantRange` for `and`, `or`, `xor`, `lshr`; Liquid Haskell's `Data.Bits` specifications.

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

Every edit, generation, gate run and suite run of step 1 happens under `W`, so a build reads
`HEAD`'s sources plus this element's change and nothing else. The landed commit is made in
the shared tree by copying exactly the paths of step 1 across and committing with a
pathspec (step 1, *Land*). `git worktree remove "$W"` follows the commit.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks (399 at `HEAD`, `git grep -l`),
through `bin/chirality check` under the base binary; a root's record is its exit and first
diagnostic line. Only a root whose base record is `load: cannot prove refinement` can move,
since the walk runs only where `:1644` refuses and every refusal propagates (§2, additivity).
Those roots are re-checked under the candidate (`CHIRALITY_COMPILE`). Predicted movers: A1 to
A6 of `tools/test/samples/e275/`, refused to OK, and nothing else. Any other mover stops the
build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - The shared tree's `tools/test/run-tests.sh` carries no uncommitted line from another
    lane. At `f8e2a6b5` it carries `run_phase 46` for the untracked `peel-index.sh`
    (`git diff tools/test/run-tests.sh`). Until that lands or leaves, stop and report with
    nothing written: the commit pathspecs `run-tests.sh` whole, as `E271`'s step 0 states for
    the same line.
  - `git -C /workspace/chirality status --short --` over `lib/typing/kernel.chiral`,
    `lib/typing/refine.chiral`, `bin/chirality-bin`, `prog/gate-refine-bits.chiral`,
    `tools/test/refine-bits.sh`, `tools/test/samples/e275` and `records/census-readings.md`
    prints nothing.
  - Phase 72 is still free: no `run_phase 72` in `run-tests.sh` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say
    so.
  - No `bt-` def under `lib/` or `prog/` (`git grep -nE '\((def|declare) bt-'`).
  - If `kernel.chiral` or `refine.chiral` moved since `5fb30345` (`E271`, `E270` or `E262`
    landed), re-take `:562`, `:1632-1644` and the block's insertion point, and re-count each
    §4 needle in the post-change `refine.chiral`: once each.
  - Make `W` (above). In `W`, write §4's fifteen sources under `tools/test/samples/e275/` and
    run them on the base binary: A1 to A6 and R1 to R8 refuse with
    `load: cannot prove refinement`; I1 runs and exits 0 (P5, P7).
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the rules, the walk, the hook, Phase 72
- **Targets and change:**
  - `lib/typing/refine.chiral`, line `:7` edited in place, no line added (it is cited by line,
    `E271-refine-empty-SPEC.md` §5):
    `; Non-goal: the full-predicate REFACTOR (solver, inter-variable arith) -> E41. E275's bitwise rules end the file.`
  - `lib/typing/refine.chiral`, appended after `:168`, so no cited line moves:
    ```
    ; ============================================================ E275: bitwise transfer rules
    ; checker-core/CK36. The kernel's walk on check-against's refused branch reads each
    ; operand as (some h), non-negative with ceiling h >= 0, or none, "may be negative",
    ; and each rule answers the same way. Every answer is [0, h] with h >= 0, so none is
    ; empty; no rule adds, subtracts or calls c-atom, so none wraps.
    (def bt-top I64 9223372036854775807)
    (def bt-lit (-> I64 (Maybe I64))
      (lam (k) (case (<i k 0) (true none) (false (some k)))))
    (def bt-nn (-> Constraint (Maybe I64))
      (lam (c) (case c ((constraint lo hi ex sym)
        (case lo
          (none none)
          ((some l) (case (<i l 0)
            (true none)
            (false (case hi
              (none (some bt-top))
              ((some h) (case (<i h 0) (true none) (false (some h)))))))))))))
    (def bt-has (-> (Maybe I64) Bool) (lam (a) (case a (none false) ((some x) true))))
    (def bt-c0 (-> (Maybe I64) I64) (lam (a) (case a (none 0) ((some x) x))))
    (def bt-sm (-> I64 I64 I64) (lam (h k) (bor h (shr h k))))
    (def bt-smear (-> I64 I64)
      (lam (h) (bt-sm (bt-sm (bt-sm (bt-sm (bt-sm (bt-sm h 1) 2) 4) 8) 16) 32)))
    (def bt-band (-> (Maybe I64) (Maybe I64) (Maybe I64))
      (lam (a b) (case a
        (none b)
        ((some x) (case b (none a) ((some y) (case (<i x y) (true a) (false b))))))))
    (def bt-bor (-> (Maybe I64) (Maybe I64) (Maybe I64))
      (lam (a b) (case (and (bt-has a) (bt-has b))
        (false none)
        (true (some (bt-smear (case (<i (bt-c0 a) (bt-c0 b)) (true (bt-c0 b)) (false (bt-c0 a)))))))))
    (def bt-shr (-> (Maybe I64) I64 (Maybe I64))
      (lam (a s) (case (and (<=i 1 s) (<=i s 63))
        (false none)
        (true (case a (none (some (shr -1 s))) ((some h) (some (shr h s))))))))
    (def bt-ceil-c (-> I64 Constraint) (lam (h) (constraint (some 0) (some h) nil nil)))
    ```
    Each rule against design §4: `bt-band` is "either operand non-negative gives
    `[0, min of the non-negative ceilings]`"; `bt-bor` serves `bor` and `bxor`, "both
    non-negative give `[0, 2^b - 1]`" by the six cumulative steps of design §5.1; `bt-shr` is
    "`v` non-negative with ceiling `h` gives `[0, h >> s]`, else `[0, 2^(64-s) - 1]`", with
    `2^(64-s) - 1` computed as `(shr -1 s)`; `bt-nn` reads a missing ceiling over a
    non-negative floor as 2^63 - 1 and a negative ceiling as "may be negative" (design §5.1,
    *No result is empty*). Holes and symbolic facts are dropped (design §5 question 5).
  - `lib/typing/kernel.chiral`, four lines after `:562`:
    ```
    (declare bt-rng          (-> Sig Ctx Value Term (Maybe I64)))
    (declare bt-leaf         (-> Sig Ctx Value Term (Maybe I64)))
    (declare bt-op           (-> Sig Ctx Value Str Term Term Term (Maybe I64)))
    (declare bt-entails?     (-> Sig Ctx Value Term Constraint Bool))
    ```
  - `lib/typing/kernel.chiral`, `check-against`'s `none` arm at `:1644`, edited in place. The
    arm `(none (ck-err (r-judged (subj-none) (jg-refine-unproved))))` becomes
    `(none (case (bt-entails? sig c amb t cns) (true (ck-ok u)) (false (ck-err (r-judged (subj-none) (jg-refine-unproved))))))`,
    the closing parentheses after it unchanged. `jg-refine-unproved` keeps its two
    construction sites in the file.
  - `lib/typing/kernel.chiral`, after `check-against` (`:1644`) and before the narrow hook's
    banner (`:1646`):
    ```
    ; E275 (checker-core/CK36): the bitwise transfer walk, read only on check-against's
    ; refused branch, so no inferred type changes. A bare literal is its own point; band,
    ; bor, bxor and shr at a bare literal count on the prim spine take typing/refine's rule;
    ; any other term infers and reads its refinement, and a failed inference reads none.
    (def bt-rng
      (lam (sig c amb t)
        (case t
          ((t-lit-i k) (bt-lit k))
          ((t-app g a1) (case g
                          ((t-app h a0) (case h
                                          ((t-prim op) (bt-op sig c amb op a0 a1 t))
                                          (_ (bt-leaf sig c amb t))))
                          (_ (bt-leaf sig c amb t))))
          (_ (bt-leaf sig c amb t)))))
    (def bt-leaf
      (lam (sig c amb t)
        (case (infer sig c amb t)
          ((tc-err m) none)
          ((tc-ok ity iu) (case (base-cns ity) (none none) ((some cc) (bt-nn cc)))))))
    (def bt-op
      (lam (sig c amb op a0 a1 t)
        (case (str-eq op "band")
          (true (bt-band (bt-rng sig c amb a0) (bt-rng sig c amb a1)))
          (false (case (or (str-eq op "bor") (str-eq op "bxor"))
            (true (bt-bor (bt-rng sig c amb a0) (bt-rng sig c amb a1)))
            (false (case (str-eq op "shr")
              (true (case a1 ((t-lit-i s) (bt-shr (bt-rng sig c amb a0) s)) (_ none)))
              (false (bt-leaf sig c amb t)))))))))
    (def bt-entails?
      (lam (sig c amb t cns)
        (case (bt-rng sig c amb t) (none false) ((some h) (entails (bt-ceil-c h) cns)))))
    ```
    The walk descends only through `t-app`. It enters no binder, so every subterm is read in
    `check-against`'s own `c`. Each leaf is inferred once; the usage `infer` returns is
    dropped, since `check` at `:1634` already produced `u`.
  - Phase 72, after `prog/gate-linear-record.chiral` and `tools/test/linear-record.sh`:
    `prog/gate-refine-bits.chiral`, new, a raw entry module on `lib/evidence/gate-judge.chiral`,
    its entry `gate-refine-bits-main`, its header listing §4's rows and mutants;
    `tools/test/refine-bits.sh`, new, its front end, its `mutant` editing
    `typing/refine.chiral`; the fifteen sources of §4 under `tools/test/samples/e275/`.
    `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 72 "bitwise transfer functions over the refinement domain (E275)" refine-bits.sh`.
- **This is the one build step, and every piece rides in it.** Phase 72's A rows are red
  before the rule (P5), so a split leaves the suite red between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 72 green, every
  row `ok`, M0's red set empty and MT1 to MT5's pinned (§4). The full suite matches step 0's
  baseline plus Phase 72. The check census moves A1 to A6 only. `tools/test/registration.sh`
  green with `refine-bits.sh` dispatched; if its reach census moved, record it with
  `--record` (`registration.sh:31-33`), which appends to `records/census-readings.md`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 72 and the
  suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree.** HEAD has moved under commits in this tree (`47b64553` and
  `3461aaaf` re-land work orphaned when it moved), so the land reads HEAD once, tests that
  reading, and checks the commit after making it. `G` is `git -C /workspace/chirality`.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds. A detached HEAD, or an `$H` that does
     not descend from `$BASE`, stops the land: report both shas, keep `W`, commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo step 0 and step 1.
  3. `$G status --short --` over step 0's paths and `tools/test/run-tests.sh` prints nothing.
  4. Copy from `W` into the shared tree exactly `lib/typing/kernel.chiral`,
     `lib/typing/refine.chiral`, `bin/chirality-bin`, `prog/gate-refine-bits.chiral`,
     `tools/test/refine-bits.sh`, `tools/test/samples/e275/`, `tools/test/run-tests.sh`, and
     `records/census-readings.md` if `--record` wrote it. `git add --` the new paths, then
     `git commit -- <those paths>`.
  5. `$G rev-parse HEAD^` is `$H`, and `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`.
     Either failing means HEAD moved between check 1 and the commit: report the commit's sha
     and master's, keep `W`, write nothing more.

  Then `git worktree remove "$W"`.
- **Size:** M. Compiler source about 72 lines over 2 files: `refine.chiral` 35 appended and
  one edited in place, `kernel.chiral` 4 declares, 31 lines of walk and one arm edited in
  place. The gate about 220 lines of judge, 95 of front end and 75 over fifteen sources; one
  line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:528`, `E275` to `built`, Phase 72 named, its check
  rewritten to §4's rows, run root and mutants with MT3's red set as measured; the roster row
  `checker-core/CK36` (`docs/arcs/checker-core-arc.md:654`) to `built`;
  `docs/definitions/status-ledger.md:224`, the refinement row, naming the four bitwise rules
  on `check-against`'s refused branch; GAP-23's owner line (`records/lenses/gaps.md:324`)
  edited in place, no line added, the bitwise part built by `E275`, `+ - * / %` still open;
  a row appended at the end of `records/checker-core.md` with the generations' sizes, the
  census's counts and the six red sets.
- **Land:** step 1's land checks 1 (commit 1 in place of `$BASE`), 3 and 5 over these five files, and a commit by pathspec
  of exactly them. At `3461aaaf` another lane holds uncommitted edits under `records/`
  (`records/findings.md`, `records/lenses/problems.md`): the pathspec keeps them out, and
  check 3 stops the land if one of the five carries such an edit.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 72 lines over 2
files, against design §6's 2 files and about 50; the difference is comments, four declares
the kernel's declare-before-use forces, and one-line forms the mutant needles need. The gate
about 390 lines against §6's 120 to 170; the difference is the front end, the run root's
text and the ELF runs of the A rows.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 72 absent;
  `tools/test/refine-bits.sh`, `prog/gate-refine-bits.chiral` and
  `tools/test/samples/e275/` absent. On the base binary A1 to A6 refuse with
  `load: cannot prove refinement` (P5).
- **Expected:** Phase 72 green on one line, every row `ok`, M0 empty, each mutant's red set as
  pinned. Every other phase as the baseline.
- **Named phase:** 72,
  `run_phase 72 "bitwise transfer functions over the refinement domain (E275)" refine-bits.sh`.
- **Form:** every verdict is a row of `prog/gate-refine-bits.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). Its import closure holds neither `typing/kernel` nor `typing/refine`. The front end
  resolves each source into a blob over `lib:prog` with no `compile-main` appended, since each
  source holds its own (a second one fails `duplicate label`, `tools/test/linear-record.sh:14-16`),
  builds the mutant compilers, and hands the judge `cc`, `tmp`, `fx <row> <blob>`, `mode full`
  and `mut` lines. The judge compiles each blob with each compiler as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <out>`, through `gj-run`, reads
  exit and stderr, and runs each emitted ELF of an A row and of I1 through `gj-run`, reading its
  exit. Every source imports `prelude/prelude` alone, which no mutant edits, so one blob serves
  every compiler. Every row source opens with these two lines, then a one-line `; E275 <row>:`
  header:
  ```
  (import "prelude/prelude")
  (def p (-> (refine I64 (>= 0) (< 256)) I64) (lam (x) x))
  ```
  `B` below is `(refine I64 (>= 0) (< 256))` written out; `Z` is
  `(def compile-main (=> I64 I64) (lam (n) 0))`. A refused row's def is off `compile-main`'s
  reach, so a mutant that loses the refusal turns it into `compiled`.

| row | source, after the two lines | route | verdict |
|---|---|---|---|
| A1 | `a1.chiral`: `(def a1 (-> I64 B) (lam (v) (band v 255)))`; `(def compile-main (=> I64 I64) (lam (n) (a1 -1)))` | a def's refined return | compiles, runs, exits 255 |
| A2 | `a2.chiral`: `(def a2 (-> I64 B) (lam (d) (band (shr d 8) 255)))`; main `(a2 -4096)` | return | exits 240 |
| A3 | `a3.chiral`: `(def a3 (-> I64 B) (lam (v) (band 255 v)))`; main `(a3 -5)` | return | exits 251 |
| A4 | `a4.chiral`: `(def a4 (-> B B B) (lam (a b) (bxor a b)))`; main `(a4 170 15)` | return, two byte binders | exits 165 |
| A5 | `a5.chiral`: `(def a5 (-> I64 B) (lam (cp) (bor 128 (band cp 63))))`; main `(a5 233)` | return | exits 169 |
| A6 | `a6.chiral`: `(def a6 (-> I64 I64) (lam (cp) (case (<i cp 128) (true 0) (false (case (<i cp 2048) (true (p (bor 192 (shr cp 6)))) (false 0))))))`; main `(a6 233)` | an argument at `p`, under design Q7's nested guards | exits 195 |
| R1 | `r1.chiral`: `(def r1 (-> I64 B) (lam (v) (band v -1)))`; `Z` | return | refused, exit 1, stderr holds `load: cannot prove refinement` |
| R2 | `r2.chiral`: `(def r2 (-> I64 B) (lam (v) (bor 128 v)))`; `Z` | return | refused, the same text |
| R3 | `r3.chiral`: `(def r3 (-> I64 (refine I64 (>= 0) (<= 0))) (lam (v) (shr v 64)))`; `Z` | return | refused, the same text |
| R4 | `r4.chiral`: `(def r4 (-> I64 B) (lam (v) (bxor v 255)))`; `Z` | return | refused, the same text |
| R5 | `r5.chiral`: `(def r5 (-> I64 I64) (lam (cp) (case (<i cp 65536) (true 0) (false (p (bor 240 (shr cp 18)))))))`; `Z` | an argument at `p`, `cp` floored at 65536 by narrowing | refused, the same text |
| R6 | `r6.chiral`: `(def r6 (-> I64 B) (lam (v) (band v 256)))`; `Z` | return | refused, the same text |
| R7 | `r7.chiral`: `(def r7 (-> (refine I64 (>= 0)) I64) (lam (v) (case (<i v 0) (true (p (band v 4096))) (false 0))))`; `Z` | an argument at `p`, `v` narrowed to `[0, -1]` (design Q11) | refused, the same text |
| R8 | `r8.chiral`: `(def r8 (-> (refine I64 (>= 0) (<= 4611686018427387904)) (refine I64 (>= 0) (<= 4611686018427387904)) (refine I64 (>= 0) (<= 9223372036854775806))) (lam (a b) (bor a b)))`; `Z` | return | refused, the same text |
| I1 | `i1.chiral`, below | none: the instructions the rules lean on | compiles, runs, exits 0 |

An A row's exit is its byte, so the run reads a value in 0 to 255 off the instruction the row
was proven over. R5 holds the ceiling guard design §6 names for `utf8`'s four-byte arm.

**I1**, the run root, design §5.1's semantics asserted natively. Rows 1 to 9 are Q10's nine
identities as design §2 lists them; rows 10 to 26 are Q12's seventeen, reconstructed from Q12's
description (masks 2^31, 2^32 - 1, 2^62 and 2^63 - 1 on either side; `bor` at 2^31; `bxor` at
2^32 and 2^31; `shr` at the literal counts 1, 63, 0, 64 and -1 and at 0 and 64 through a
variable). Every operand the folder could read is computed from `n`
(`lib/lowering/upper/optimize.chiral:61-66` folds `%` at two constants). Exit 0 when every row
holds, else the first failing row's number (P7):

```
; E275 I1: the instruction semantics the four rules lean on (design §5.1, Q10, Q12).
(import "prelude/prelude")

(def iq (-> I64 I64 I64 I64 I64)
  (lam (i got want rest) (case (=i got want) (true rest) (false i))))

(def ids (-> I64 I64)
  (lam (n)
    (let (z (- n n))
    (let (m1 (- z 1))
    (let (m5 (- z 5))
    (let (mn (- (- z 9223372036854775807) 1))
    (let (c64 (+ z 64))
      (iq 1 (band m5 255) 251
      (iq 2 (band m1 255) 255
      (iq 3 (band mn 255) 0
      (iq 4 (% m5 256) 251
      (iq 5 (% m1 256) 255
      (iq 6 (% mn 256) 0
      (iq 7 (% m1 7) 6
      (iq 8 (shr m1 56) 255
      (iq 9 (band 255 m5) 251
      (iq 10 (band m1 2147483648) 2147483648
      (iq 11 (band 2147483648 m1) 2147483648
      (iq 12 (band m1 4294967295) 4294967295
      (iq 13 (band m1 4611686018427387904) 4611686018427387904
      (iq 14 (band mn 4611686018427387904) 0
      (iq 15 (band m1 9223372036854775807) 9223372036854775807
      (iq 16 (band 9223372036854775807 mn) 0
      (iq 17 (bor z 2147483648) 2147483648
      (iq 18 (bxor m1 4294967296) -4294967297
      (iq 19 (bxor m1 2147483648) -2147483649
      (iq 20 (shr m1 1) 9223372036854775807
      (iq 21 (shr m1 63) 1
      (iq 22 (shr m1 0) -1
      (iq 23 (shr m1 64) -1
      (iq 24 (shr m1 -1) 1
      (iq 25 (shr m1 z) -1
      (iq 26 (shr m1 c64) -1
        0)))))))))))))))))))))))))))))))))

(def compile-main (=> I64 I64) (lam (n) (ids n)))
```

**The mutants.** Each is a literal patch to `typing/refine.chiral` in a scratch `lib/`, refused
unless its needle occurs once and the file changed (`tools/test/linear-record.sh:48-57`), and
each is a compiler built from `prog/compiler.prog` over that `lib/` by `$CC` and run over every
row. A refused edit hands in the base source as its own, which the judge reads red. The judge
asserts each mutant compiler differs from `cc` and its source from the base, runs M0 green on
every row, and pins each mutant's FULL red set. Each mutant only admits more, so each still
compiles the compiler's own source. The predictions rest on P2, which ran each patched helper;
the first green run records each set end to end, and a recorded set that differs from the
prediction is reported with each row's cause before it is pinned. A mutant whose red set is
empty fails the phase. The front end builds five compilers, serially.

| mutant | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` itself | nothing | empty |
| MT1 | `(case (<i k 0) (true none) (false (some k)))` | `(some k)` | a negative literal reads non-negative: R1's mask `-1` gives `[0, -1]`, empty, which entails every refinement | R1 |
| MT2 | `(case (and (<=i 1 s) (<=i s 63))` | `(case (and (<=i 0 s) (<=i s 64))` | `shr` fires at counts 0 and 64, where `(shr -1 s)` is -1 (I1 rows 22, 23, 26) and the range `[0, -1]` is empty | R3 |
| MT3 | `(case (and (bt-has a) (bt-has b))` | `(case (or (bt-has a) (bt-has b))` | `bor` and `bxor` fire with one operand non-negative, and the other's bit 63 is lost | R2, R4. The design's ledger row names R4; R2, `(bor 128 v)`, is admitted by the same patch |
| MT4 | `((some h) (case (<i h 0) (true none) (false (some h))))` | `((some h) (some h))` | a narrowed operand at floor 0 and ceiling -1 reads non-negative with ceiling -1, so `band` answers `[0, -1]` | R7 |
| MT5 | `(bt-sm (bt-sm (bt-sm (bt-sm (bt-sm (bt-sm h 1) 2) 4) 8) 16) 32)` | `(bor h (bor (shr h 1) (bor (shr h 2) (bor (shr h 4) (bor (shr h 8) (bor (shr h 16) (shr h 32)))))))` | the smear as one OR of shifts of the original ceiling: from 2^62 it answers 8376765676727042048, below 2^63 - 2 (P1, P2), where `(bor 2^62 (2^62 - 1))` is 2^63 - 1 | R8 |

No mutant reddens an A row or I1: each patch only widens what the rules admit, and the A rows'
values are fixed by the binary under test. MT5 leaves A5 and A6 admitted at 232 and 252.

- **Done when:** Phase 72 is green with M0 empty and MT1 to MT5 pinned, each red set as
  predicted or reported; the check census moves A1 to A6 only; the registration witness is
  green; and the suite otherwise matches the step 0 baseline, under the candidate and again
  under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `+ - * / %` over the refinement domain: GAP-23's remainder, open, the constant sum read as
    `E41`'s (`records/lenses/gaps.md:324`).
  - A refined want checked through a `case`'s arms and a `let`'s body (design Q2, Q3):
    `checker-core/CK39` (`docs/arcs/checker-core-arc.md:657`). `E84`'s `esc-char` sites and
    ChaCha's `cc-at` wait on it beside this element.
  - The infer-side form (design Shape C), which needs the first-arm join repaired: PRB-48,
    `checker-core/CK10` (`E9`).
  - An application admitted inside a refinement atom: `enforcement/N22` (PRB-82).
  - The malformed `\u` escape decoding to `0xEF` and the floor guard `utf8` needs under this
    rule: PRB-145, owner `E84`.
  - The prior-art sources unpinned in §2: a `research` run, an `FD` row.
- **Follow-on:** `E84` consumes this rule. Its design's §10.5 K-a and §10.6 question 16 read
  the range as inferred and every computed byte as masked; under this element the range is
  derived where a refinement is checked, a let-bound intermediate loses it, and `bor`, `bxor`
  and `shr` need no mask (design §7 residue R3), for `E84`'s `design-to-spec` run to read.
  `E271` and `E270` cite `kernel.chiral` lines past `:562`, which move by four, and past
  `:1644`, which move by about 36; each re-takes them at its step 0.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK36]],
  [[arcs/parts/memory-discipline-M4]], `E9`, `E10`, `E41`, `E84`, `E270`, `E271`,
  `checker-core/CK10`, `checker-core/CK39`, `enforcement/N22`, `records/lenses/gaps.md` GAP-23,
  `records/lenses/problems.md` PRB-17, PRB-48, PRB-145, [[records/findings]] FD-152,
  [[banks/erasure]], [[banks/attack-position]].

## Audit, SPEC level, 2026-11-07

**Verdict: PASS.** No question goes to the author. Read at `3461aaaf`; `git diff f8e2a6b5
3461aaaf -- lib prog bin tools` is empty and `bin/chirality-bin` is still sha256
`17a6769dc042…`, so every `lib/` and `tools/` line above holds at this HEAD. Code read by
`git show HEAD:`. Probes on that binary over a `git archive` of `bin`, `lib` and `prog`,
one at a time, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e275a/`.

**Fixes in place.**

- **Citations.** `ctx-lookup` is `kernel.chiral:648-652`; the declare block runs
  `:439-571`, its VRefine group `:544-565`. The suite's `git` readers are four scripts by
  `git show "$BASE_REV:…"` and `registration.sh` under `--record`; `shape-census.sh` is held
  out of the suite. The worktree conclusion stands.
- **The land.** Step 1's land read `git diff "$BASE" HEAD` over the build paths and nothing
  else, so a HEAD detached or moved to a line that does not descend from `$BASE` passed it,
  and the commit could be orphaned the way `47b64553` and `3461aaaf` record. It now reads
  HEAD once as `$H`, requires `refs/heads/master` and `$BASE` an ancestor of `$H`, diffs
  against `$H`, adds `tools/test/run-tests.sh` to the status check (the land copies it
  whole), `git add`s the new paths before the pathspec commit, and after the commit checks
  `HEAD^` is `$H` and master is HEAD; any failure keeps `W` and stops. A stale build redoes
  step 0 too, since the baseline, the phase number and the needle counts are step 0's. Step 2
  gains the same checks over its five files.

**Checked and holding.**

- Every `file:line` in §2 to §5 at `3461aaaf`: `kernel.chiral:562`, `:941`, `:951`, `:1113`,
  `:517`'s `base-cns` declare (the walk's call ahead of `:1666` resolves), `:1630-1644`,
  `:1666-1670`, `:1714-1716`; `refine.chiral:7`, `:13-18`, `:93-102`, `:97-98`, 168 lines;
  `syntax.chiral:27`, `:32`; `surface.chiral:182-196`; `linear-record.sh:48-57`;
  `run-tests.sh:353-357`, `:412`; `registration.sh:31-33`; `optimize.chiral:61-66`;
  `gate-linear-record.chiral:32-38`; `gate-region-buffer.chiral:21-25`;
  `author-calls.md:545`, `:546`; `findings.md:5090`, `:3300` (`CVCWECSV:917`), `:273`;
  `LXEBPF049C:16`; `working-discipline.md:15-72`; `E274-unwired-crossings-SPEC.md:74`;
  `ledger.md:528`; `checker-core-arc.md:654`, `:657`; `status-ledger.md:224`;
  `gaps.md:324`. The census count is 399, no symlink among them. `band`, `bor`, `bxor` and
  `shr` are `extern`s at `prelude.chiral:67-71`, so they resolve to `c-prim`, and no def
  shadows them under `lib/` or `prog/`.
- **Needles.** In `refine.chiral` at `HEAD` with line 7 edited and the block appended, each of
  MT1 to MT5's needles matches one line (`grep -cF`, the count `edit` takes), as do `E271`'s
  `(case (is-empty c1)` and `(some (min-hi hi k))`; none of the five occurs in the kernel
  block or in `E271`'s SPEC. The `:1644` arm's old text matches one line of `kernel.chiral`;
  `:1643` differs by its `false`.
- **The red sets.** A probe applied each mutant to the block by the same line-unique
  replacement, renamed each copy, and asserted all 84 cells of six helper sets by A1 to A6
  and R1 to R8, reading operands as the checker hands them (`c-top` for a bare binder, the
  narrowed `[0, -1]`, `[65536, +inf)`, `[128, 2047]`, `[0, 2^62]`): exit 0. M0 admits A1 to
  A6 and no R row; MT1 adds R1, MT2 R3, MT3 R2 and R4, MT4 R7, MT5 R8; every mutant keeps
  A1 to A6. Its control, MT3's R5 cell flipped, exits 53, that cell's number. Each mutated
  block compiles, so each mutant compiler's source checks.
- **The rows.** All fourteen refuse on the base binary with `load: cannot prove refinement`
  (P5). Each R row with its bitwise term replaced by a literal checks OK, so the term is
  each R row's only refusal site, which the red-set predictions need. Narrowing gives `cp`
  exactly `[128, 2047]` in A6 and `[65536, +inf)` in R5 (`the` at the bound checks, one past
  it refuses), and R7's `(p v)` checks, so `v` is the empty `[0, -1]` MT4 reads. I1 exits 0;
  row 18 moved by one exits 18, row 23 set to 0 exits 23. A2 and A4's controls exit 240 and
  170. The kernel block, its declares and the edited `check-against` check OK in a root
  importing `typing/kernel`; `(bt-lit sig)` for `(bt-lit k)` answers `load: type mismatch`.
- **Phase 72.** Registered at `HEAD`: 3 to 6, 12 to 20, 24 to 33, 36 to 38, 41 to 45, 50,
  56 to 58, 60, 61. Every gap below 72 is claimed: 7 to 11 by older SPECs and the
  owed ports, 21 to 23 by Lane B, 34, 35, 39, 40, 47 to 49, 51 to 55 and 59 by SPECs from
  `E201` to `E257`, 46 by the uncommitted `peel-index.sh` line, 62 to 71 as §2 lists.
  `git grep` finds `Phase 72` only in `E274`'s "No Phase 72" and here.
- **The build rule.** Step 1 states build-new, test, promote, generations from one blob,
  `[ -s ]` before every `cmp`, `(ulimit -s unlimited; …)` on every build, the stop at `C4`,
  and expects `C1 == C2` since emission does not move; `working-discipline.md:23-50` says
  the same. The worktree is the isolation the build rule does not state; the land's diff over
  `lib prog bin tools/test records/census-readings.md` is the rebuild trigger.
- **Step 0's stop.** `git diff tools/test/run-tests.sh` still shows `run_phase 46` at
  `3461aaaf`, so the implement run stops at step 0 until that line lands or leaves.

**Holes, for the session to row.**

- R5 and R6 are witnessed by no mutant. `bt-nn`'s missing-ceiling arm and `bt-ceil-c`'s
  bound have no needle, so a missing ceiling read small or a ceiling off by one passes
  Phase 72. Probed under the same harness: `(none (some bt-top))` to `(none (some 255))`
  reddens R5 alone; `(constraint (some 0) (some h) nil nil)` to
  `(constraint (some 0) (some (- h 1)) nil nil)` reddens R6 and R8; each needle matches one
  line and neither touches an A row.
- `working-discipline.md` has no rule for building in a worktree and landing into the shared
  tree, nor for detecting that HEAD moved before or after a commit. `E271` and this SPEC
  each state their own land; the next SPEC will state a third.
- `registration.sh --record` in `W` writes `commit` as `$BASE`'s short sha, which is not the
  parent of the landed commit when HEAD moved over paths outside the land's diff.
