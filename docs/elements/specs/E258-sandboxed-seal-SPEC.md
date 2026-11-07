---
element: E258
slug: sandboxed-seal
title: **The sandboxed seal**
design: arcs/parts/memory-discipline-M9.md
status: audited
updated: 2026-11-06
---

# E258 SPEC: **The sandboxed seal**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M9.md` made the design decisions and an audit gated
> them before this element minted (§8, PASS). An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program that imports `memory/seal` and writes
  `(seal A ρ (lam (s u) body))` compiles. The kernel judges the call against one
  fixed rank-2 type, a pass in `front-load` puts `body` in place of the call before
  closure conversion, and the result runs. A declaration of `seal` at any other
  type, or over a `Unit` that is not one field-less `unit`, is refused at load.
  A block held in a variable, and an unsaturated `seal`, are refused at lowering by
  the existing skip chain. Every program that holds no `seal` call emits the same
  bytes as before.
- **Chosen shape:** Shape C, a known-key extern erased before closure conversion
  (design §4 `:146-176`, the call at §5 `:185-192`), with the `Region` binder and the
  `(row …)` term head of `records/author-calls.md:745` and `:747` (design §7), the
  `Unit` read of §8 F2, the substitution's arms of §8 F4, and the native gate of
  §8.4 per `records/author-calls.md:546`.
- **Non-goals:** the buffer and its operations, `seal-arr`, `seal-bytes` and the
  float-out rows, which are `memory-discipline/M8`'s (design §5 Obligations 1 and 3).
  Freeing at the seal's exit, which is `memory-discipline/M2`'s (design §5, "The seal
  frees nothing"). A block passed in a variable, which waits on the unrostered
  erased-argument repair (design §6, needed and unrostered; `E256`'s h2). No kernel
  rule, no `Term` arm, no new kind: the kinds and the row form are `E39`'s.

## 2. What the code forces

Read at `a68acaaf`, every `lib/` file as committed, whose `lib/` is `9bb5f96c`'s
(`E39` step 2). `E39` step 3 landed at `b2386127` after this SPEC was written,
touching `lib/surface/parse.chiral` and `lib/surface/surface.chiral` alone; the
SPEC audit re-read every citation into the two at `b2386127`. `E258` edits
neither. Probes
P1 to P3 ran `compile` on the promoted `bin/chirality-bin`, one at a time, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e258-spec/`,
with the binder at `(0 s (type 0))` and no row argument, since `Region` and
`(row …)` are `E39` step 4's.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the pass's site, `lib/lowering/compile-front.chiral:510-517` | the call sits in `front-load` beside `specialize-singletons` and runs once, ahead of `E256`'s rounds (design `:389`, §7.2) | `front-load` ends `((tot-proven) (fl-ok (specialize-singletons sig)))` (`:517`); `front-round` re-runs `closconv-sig-x` alone (`:518-519`); `tot-gate` reads the loader's bodies first (`:497-498`) | agrees. The call wraps `specialize-singletons`'s result, so `tot-gate` still reads the stored bodies |
| the substitution's model | `sp-rw` for the walk, `closconv`'s `rm` for the cutoff (design `:389`, §8.2 F4) | `sp-rw` falls to `(_ t)` (`lib/lowering/upper/specialize-singleton.chiral:141`) and has no depth. The kernel already holds an exhaustive, defaultless `Term` walk with a cutoff, `sc-at` (`lib/typing/kernel.chiral:1363-1395`): the seat row and `cod` at `depth + 1`, a `t-let` body at `depth + 1`, a case arm at `depth + nvars`, the default branch, `t-refine`'s base and atoms, and `t-row`'s entries' arguments and variables at `depth`. It shifts and does not substitute | constrains: the substitution copies `sc-at`'s arm list and cutoffs, 17 arms and five helpers, with the replacement at the `t-var` arm. `sc-at` cannot be reused, since its delta moves index `d` to `d - 2`. The design's depths agree with it |
| the redex | a saturated `seal` with a literal two-binder block (design `:162`) | an extern reference is `(t-prim n)` (`lib/surface/syntax.chiral:32`), applications are `t-app` spines, and a lambda is `(t-lam body)` with no binder record (`:26-27`). P1, P2, P3: the elaborator stores each form as written, and lowering refuses each by name | constrains: the match is `(t-app (t-app (t-app (t-prim "seal") a) r) (t-lam (t-lam b)))`. A block under `the` is `t-ann` and is not literal; it is refused at lowering as a variable block is |
| the flat label namespace | names unstated | `se-` is taken by `SEnv`'s accessors (`lib/surface/surface.chiral:95-100`), and two co-blobbed modules cannot define one name (`tools/test/diag.sh:296-299`, E154). `sle-` and `seal-erase` are bound nowhere under `lib/` or `prog/` | constrains: the pass's names take `sle-` |
| the load check's site, `lib/module/loader.chiral:475-486` | about 33 lines beside `load-extern-honest` (design §8.4) | `load-extern` infers the declared type, then calls `load-extern-honest` (`:485`). Phase 37's M1 patches `load-extern-honest`'s text at `:474` literally (`tools/test/extern-honesty.sh:215-216`) | constrains: the check sits in `load-extern`, between the `v-type` arm and `load-extern-honest`, and `:467-474` keep their text |
| the type comparison | the loader refuses a type that differs (design `:167`) | `conv` is exported at `(-> I64 Value Value Bool)` (`lib/typing/kernel.chiral:436`) and compares quantities, and rows by mutual inclusion since `E39` step 2 (`:770-776`). `build-pis` puts an arrow's row on the innermost Pi alone (`lib/surface/surface.chiral:143`); an unnamed domain binds at quantity 2, `qw` (`lib/surface/parse.chiral:441`, `lib/typing/kernel.chiral:1150-1151`) | constrains: the fixed type is a `Term` literal in the loader, compared by `conv 0` over both types evaluated at `nil`. Its shape is in §3 step 1 |
| the `Unit` read | the check reads that `Unit` has one constructor `unit` with no field (§8 F2) | `sig-data` returns a `DataDecl` (`lib/typing/kernel.chiral:411`), `(data-decl dname params ctors)` over `(ctor cname fields)` (`lib/surface/data.chiral:33-34`); prelude's is `(data Unit () (unit))` (`lib/prelude/prelude.chiral:17`). A `Unit` not yet declared fails the type's own inference first | agrees |
| the refusal's text, `lib/typing/diag.chiral:99-113`, `:431-472` | `diag.chiral` about 5 lines (design §8.4) | `Judg` is closed and exhaustively cased, and an arm owes its declaration and one `dg-judg-msg` line. Phase 24 pins the arm count (`tools/test/arity.sh:548`) and its M7 the count plus one, anchored on the last `Judg` line, `:113` (`:568-572`). `E39` step 4 moves the pins to 41 and 42 | constrains: two arms, `jg-seal-type` and `jg-seal-unit`, above `:113`; `arity.sh` reads 43 at `:548` and 44 in M7, in the build commit |
| refusals at lowering | a variable block and an unsaturated `seal` are refused by name (design §5 question 5, §7.2 S5) | S5 at `9bb5f96c`: `extern does not lower: seal`. P3, `(let (f (seal I64)) (f (lam (s u) 7)))` in `compile-main`: `extern does not lower: prim stays upper`. P2, a def returning `(seal I64)` unapplied: `extern does not lower: body is not a lambda chain`. P1, the same as an eta-reduced def: the same text. S1, a literal block with no pass: `extern does not lower: lambda stays upper` | constrains: the unsaturated row pins P3's form and text. The pass-off mutant reads S1's text, as §8.4's table records (`:544`) |
| the probe, `prog/e256-closure-dispatch.prog:69-76` | a probe of that form runs `front-load`, so the pass is in its path (§8.4) | it calls `load-source-batched`, `specialize-singletons` and `closconv-sig` itself and never calls `front-load` | constrains: `E258`'s probe calls `front-load`, then `closconv-sig` on its `fl-ok` signature, and counts `$clo`'s `$k` constructors, the lambda sites (`lib/lowering/upper/closconv.chiral:1340-1350`) |
| the census, and Phase 58's record | *"Existing programs' bytes do not change, since the pass fires on one name"* (design `:389`) | `E39`'s corpus declares a test-local `extern seal` at the fixed type and calls it in defs `compile-main` never reaches (`docs/elements/specs/E39-effect-row-SPEC.md:418-426`, C8 to C11 at `:438-441`). `E256` puts every lambda site of the program into one `$clo` sum, reached or not (same SPEC, §2's seal row). The pass erases those blocks too, so a compiling root among them may emit a smaller sum | constrains: every root without a `seal` call agrees; a root holding one may move its ELF, and Phase 58's `corpus.tsv` rows for those roots are re-recorded in the build commit, each named with its cause. `E39`'s declaration is textually the fixed type, so it loads under the check, and a literal that disagreed would redden those rows as well |
| the gate's form | a judge built by `judge_build`, a front end, one `run_phase` line (§8.4) | `tools/test/effect-row.sh:1-59` and `prog/gate-effect-row.chiral:1-60` are the pattern; a mutant compiler is built from `prog/compiler.prog` over a scratch `lib/` (`tools/test/closure-dispatch.sh:109-143`); the registration witness admits a front end holding a `judge_build` call (`prog/gate-registration.chiral:845-862`) | agrees |
| the phase number, `tools/test/run-tests.sh:395-405` | unstated | 56, 57 and 58 are registered; `E257` claims 59 (`docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md`); a grep for `Phase 60` and `run_phase 60` over `docs/`, `records/`, `.planning/` and `tools/` returns nothing. The working tree holds another lane's uncommitted `run_phase 46` line (`:401`) | constrains: Phase 60, `tools/test/seal.sh`. The build stages its own line alone (§3 step 1) |
| ordering, `docs/elements/specs/E39-effect-row-SPEC.md:288-346` | the build waits on `E39` step 4 (design §7.3) | `Region`, `Row`, the `(row …)` head, the expansion of a bare `=>` and rule 5 all land in step 4, one promotion; step 3, which lets the elaborator read `s`'s kind off the seal's declared domain, is building now; `docs/elements/ledger.md:116` reads `design` | constrains: step 0 is a stop until `E39` reads built |

- **Constraints carried into §3:** the call wraps `specialize-singletons` in
  `front-load`; the substitution on `sc-at`'s arms and cutoffs; the four-node match;
  the `sle-` prefix; the check in `load-extern` with `load-extern-honest`'s text
  kept; `conv 0` against a `Term` literal; two `Judg` arms above `:113` and Phase 24
  at 43 and 44; the unsaturated row at P3's text and the pass-off mutant at S1's;
  the probe through `front-load`; Phase 58's moved rows re-recorded; Phase 60, its
  line staged alone; step 0 stops until `E39` is built.
- **Refusals:** none. Every target admits Shape C.

### Prior art

The design pins the shape: GHC's known key, `GHCSTHS:133` and `GHCCOREPREP:1303`, and
FD-62 and FD-143 for the soundness argument (`records/findings.md:1964`, `:4594`).
The one fork the code raised is where the substitution's model lives, and no
published system bears on it. GHC places `runRW#` late, `GHCCOREPREP:1303`, and this
tree places the body early; the design took that exposure at Obligation 1 and gave
the guard to `M8`'s gate. Queried: `wired` over `records/findings.md`, no hit on a
compiler-known primitive. Owed research is the design's, and none of it blocks:
FD-62 item 5(e), and Flix's OOPSLA papers.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-69`): build-new,
> test, promote, generations from the same blob until two consecutive agree, a
> non-empty check before every `cmp`, a stop at `C4`. A comment-only edit counts.
> No emitter changes here and the compiler's own source holds no `seal` call, so
> step 1 should converge at `C1 == C2`. A `C2 == C3` agreement is reported with sizes
> and the first differing byte.

### Step 0: the precondition and the baseline
- **Check:** `E39` is built: `docs/elements/ledger.md:116` reads `built`, Phase 58 is
  in `tools/test/run-tests.sh` and green with MA to MI pinned, and
  `tools/test/samples/e39/corpus.tsv` exists, and Phase 24 reads 41 and 42
  (`E39` step 4's three arms). Save the `gate-check` baseline at that commit.
- **If `E39` is not built:** stop and report, with nothing written. Without step 4
  the seal's type cannot be written. `(0 s Region)` does not parse to a kind, and
  `(row e)` is not a term. A bare `=>` in a block holds no `st s`, so a closure over
  a handle typed bare would leave, which is S4's leak (design §7.1). On 2026-11-06
  step 3 is promoted (`b2386127`) and step 4 is not, so this step stops today.
- **Rerun on `E39`'s binary**, each a single `compile` of a scratch root declaring
  `(extern seal (=> (row e) (0 A (type 0)) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit A)) A))`
  over prelude's `Unit`: S5, the variable block, answering
  `extern does not lower: seal`; P3 with `(row)`, answering
  `extern does not lower: prim stays upper`; S1 with `(row)`, answering
  `extern does not lower: lambda stays upper`; and the declaration loading under
  `check`. Each answer is a row text of §4. A different text goes into the row.
  A load refusal of the declaration itself is a code-forces refusal against design
  §4: stop and report it.
- **Size:** 0 lines.

### Step 1: the seal, the pass, the load check and Phase 60, one promotion
- **Why one commit:** the extern without the check is a trust root nothing pins
  (design §3 item 3), the check without the pass declares a seal that cannot run
  (S1), and the gate is the evidence for both. `E39` steps 2 and 4 and `E255` land
  their judges in the promotion they check.
- **Targets and change:**
  - `lib/memory/seal.chiral`, new, about 12 lines: imports `prelude/prelude`, and
    holds one declaration,
    `(extern seal (=> (row e) (0 A (type 0)) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit A)) A))`,
    with a header naming the pass and the check.
  - `lib/lowering/upper/seal-erase.chiral`, new, about 70 lines, importing
    `module/loader` as `specialize-singleton.chiral` does:
    - `sle-sub (-> I64 Term Term)`, the substitution at cutoff `d`: `(t-var i)` at
      `i < d` stays, at `d` becomes `(t-con "Unit" "unit" nil)`, at `d + 1` becomes
      `(t-tcon "Unit" nil)`, above `d + 1` becomes `(t-var (- i 2))`. Every other arm
      follows `sc-at` (`lib/typing/kernel.chiral:1363-1395`) at its cutoff, with
      `sle-sub-l`, `sle-sub-ents`, `sle-sub-atoms`, `sle-sub-arms` and `sle-sub-mb`.
      There is no default arm, so a later `Term` arm is refused until it is handled.
      Both replacements are closed, so neither is shifted.
    - `sle-rw (-> Term Term)`, the walk: it rewrites every child first, then tests
      the node against the four-node match and answers `(sle-sub 0 b)` on a hit.
      Children are rewritten first, so an inner seal is placed before the outer
      seal's substitution walks it. The walk is defaultless too, and its binders
      move no index, since it substitutes nothing itself.
    - `seal-erase (-> Sig Sig)`: maps `sle-rw` over every global's body in
      `sig-globals` and rebuilds the `mk-sig` with the other eight fields unchanged,
      as `sp-finish` does (`lib/lowering/upper/specialize-singleton.chiral:230-232`).
      Types are not walked, since a type holds no seal call.
  - `lib/lowering/compile-front.chiral`: one import line after `:20`, and `:517`
    becomes `((tot-proven) (fl-ok (seal-erase (specialize-singletons sig))))`.
    2 lines.
  - `lib/module/loader.chiral`, about 35 lines:
    - `seal-fixed-ty Term`, the declaration's elaborated form, with `q0`, `q1` and
      `qw` from `lib/typing/qtt.chiral:14` and the row on each arrow's innermost Pi:
      ```
      (t-pi (q0) (seat (t-row false nil nil)) (t-type 0)                 ; A
       (t-pi (q0) (seat (t-row false nil nil)) (t-primty "Row")          ; e
        (t-pi (q1) (seat (t-row false nil (cons (t-var 1) nil)))         ; k, row {e}
          (t-pi (q0) (seat (t-row false nil nil)) (t-primty "Region")    ; s
            (t-pi (qw) (seat (t-row false
                               (cons (rent (ek-region) "st" (cons (t-var 1) nil)) nil)
                               (cons (t-var 2) nil)))                    ; {st s, e}
              (t-tcon "Unit" nil) (t-var 3)))                            ; Unit -> A
          (t-var 2))))                                                   ; A
      ```
      The literal is the shape step 4's elaborator gives the declaration in
      `lib/memory/seal.chiral`. If the two differ, every control row of §4 reddens,
      and so do Phase 58's seal rows, since neither declaration then loads.
    - `seal-unit-ok? (-> Sig Bool)`: `sig-data s "Unit"` is
      `(some (data-decl "Unit" nil (cons (ctor "unit" nil) nil)))`.
    - `load-extern`'s `v-type` arm (`:485`) calls `load-extern-seal s name tyt`
      in place of `load-extern-honest s name tyt`. For a name other than `"seal"` it
      is `load-extern-honest`. For `"seal"` it refuses
      `(r-judged (subj-extern name) (jg-seal-type))` unless
      `(conv 0 (eval-term nil tyt) (eval-term nil seal-fixed-ty))`, then
      `(jg-seal-unit)` unless `seal-unit-ok?`, and only then calls
      `load-extern-honest`. `:467-474` keep their text.
  - `lib/typing/diag.chiral`: `(jg-seal-type) (jg-seal-unit)` on a line above
    `:113`, and two `dg-judg-msg` lines: `jg-seal-type` reads "seal must be declared
    at its fixed type, (=> (row e) (0 A (type 0)) (0 e Row) (1 k (=> (row (st s) e)
    (0 s Region) Unit A)) A): " plus the name; `jg-seal-unit` reads "seal's Unit must
    be one constructor unit with no field: " plus the name. 4 lines.
  - `tools/test/arity.sh`: `Judg` reads 43 at `:548` and M7's 44 at `:571`, each
    row's text naming `E258`'s two arms. 2 lines.
  - Phase 60. `prog/gate-seal.chiral`, new, the judge, about 250 lines, its entry
    `gate-seal-main`, after `prog/gate-effect-row.chiral`'s input lines (`cc`,
    `tmp`, `fx`, and `probe` and `mut` as `prog/gate-closure-dispatch.chiral`
    reads them). `tools/test/seal.sh`, new, the front end, about 110 lines, after
    `tools/test/effect-row.sh` with `closure-dispatch.sh`'s `edit` and `mutant`
    (`:109-143`); it builds and judges nothing itself. `prog/e258-seal-probe.prog`,
    new, about 70 lines, on `prog/e256-closure-dispatch.prog`, through `front-load`.
    About 20 roots under `tools/test/samples/e258/`, about 160 lines.
  - `tools/test/run-tests.sh`: one line after the last `run_phase` line:
    `run_phase 60 "the sandboxed seal (E258)"   seal.sh`. The working tree holds
    other lanes' uncommitted lines (Phase 46 today), so the line is added to the
    working file and staged alone. `git add -p` is interactive and unavailable here,
    so: `git show HEAD:tools/test/run-tests.sh` to a scratch file, add the one line
    there, then `git update-index --cacheinfo 100755,"$(git hash-object -w <scratch>)",tools/test/run-tests.sh`.
    `git diff --cached tools/test/run-tests.sh` shows that one line, and nothing
    else, before the commit. The commit then takes the index: `git commit -i`
    over the step's other paths, with `run-tests.sh` not among them. A plain
    pathspec commit is `--only`: it takes a named path from the working file,
    Phase 46 with it, and leaves out a staged path it does not name.
    `git diff --cached --name-only` lists this commit's files alone first.
  - `tools/test/samples/e39/corpus.tsv`: the rows whose roots hold a literal `seal`
    block and whose ELF moved, re-recorded by `effect-row.sh --record`. The commit
    names each row and says the pass removed its block's `$clo` member.
    `registration.sh --record` too, if the new judge and front end move its census.
- **Byte census:** `E39`'s (`docs/elements/specs/E39-effect-row-SPEC.md:132-137`).
  Every root agrees except those holding a `seal` call, found by
  `grep -rl '(seal ' tools/test/samples prog lib`. Each of those is listed with
  its cause.
- **Size:** L. About 125 lines of compiler source in 5 files (`seal-erase` 70,
  `loader` 35, `seal` 12, `diag` 4, `compile-front` 2), 2 in `arity.sh`, about 430
  of gate across the judge, the front end and the probe, 1 in `run-tests.sh`, and
  about 20 roots. Promotion. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:511` to `built` with Phase 60 named;
  `docs/definitions/status-ledger.md`, `E258`'s rung; the roster row
  `memory-discipline/M9` (`docs/arcs/memory-discipline-arc.md:108`) to `built`;
  `docs/banks/memory.md`, which holds no seal (design §2), gets the seal under its
  region shard through a `doc-audit`, not here.
- **Size:** S, docs only. Commit 2.

**Totals:** two commits, one promotion. 10 files: 5 under `lib/`, 2 under `prog/`,
and `seal.sh`, `run-tests.sh` and `arity.sh` under `tools/test/`. The roots and
the re-recorded `corpus.tsv` sit outside the count. Against design §8.4's 9 files
and 550 lines: `arity.sh` holds the pin two new arms move, and the compiler side is
5 lines larger for the walk's own defaultless arms.

## 4. Conformance gate

- **Baseline:** the step 0 `gate-check` baseline, Phase 58 green. `tools/test/seal.sh`,
  `prog/gate-seal.chiral` and `lib/memory/seal.chiral` absent.
- **Expected:** Phase 60 green on one line, every row `ok`, every mutant's red set as
  pinned. Phases 24, 36, 37, 57 and 58 green, with Phase 24 at 43 and 44 and Phase
  58's moved rows re-recorded, and the registration witness green. Every other
  phase as the baseline. The census as step 1 states it.
- **Named phase:** 60, `run_phase 60 "the sandboxed seal (E258)"   seal.sh`.
- **Form:** each verdict is a row of `prog/gate-seal.chiral`, built by `judge_build`
  with the promoted binary and run as `seal.sh`'s last command. The front end passes
  each root's blob, the probe's blob, and each mutant compiler as lines. The judge
  compiles each root with the compiler under test (`CHIRALITY_COMPILE` when set,
  else the promoted binary), runs every ELF through `gj-run`, and reads the exit,
  stdout and refusal text.

**The test-local pieces.** Roots import `prelude/prelude` and `memory/seal`, except
the lying-declaration roots and `U`, which declare their own `seal`. A handle is
`(data H ((s Region)) (h (v I64)))`, with `h-new` at `(=> (row (st s)) (0 s Region) I64 (H s))`
and `h-get` at `(=> (row (st s)) (0 s Region) (H s) I64)`, over pure bodies, as
design `:388` allows. `tick` is a bare `=>` def over a pure body. `mk` is `E39`'s C6,
`(-> (0 s Region) (H s) (=> I64 I64))`.

**Refused by the kernel, at load** (the kernel's half is `E39`'s C8 to C12; these
rows run it over the real `seal`):

| row | form | verdict |
|---|---|---|
| R1 | `(seal (H s) (row) (lam (s u) (h-new s 1)))` | `unknown name s` |
| R2 | a block at `(row)` calling `tick` | `effectful application outside the ambient row` |
| R3 | a closure over the handle annotated bare `=>`, returned through `A := (=> I64 I64)` | refused at the block's result |
| R4 | the same closure annotated `(=> (row (st s)) I64 I64)` | refused at the block's result |
| R5 | a closure annotated bare that reads no `s` | refused at the block's result (`E39` C10) |
| R6 | `mk`'s closure returned through the seal | refused at the block's result (`E39` C8) |
| R7 | `(seal I64 (row (st s)) …)` | `unknown name s` |
| R8 | an outer block over `s1` holding `(H2 s1)` with a field `(f (=> I64 I64))`; an inner block over `s2` storing a closure over its own handle into it | refused: the field's row holds `st s1` and no `st s2` |

A row whose verdict quotes no text, R3 to R6 and R8, pins the refusal text its
first run measures, and the judge matches that text. A refusal of any other text
is red, so a root that fails for an unrelated cause does not pass as the verdict.

**Refused by the load check:**

| row | form | verdict |
|---|---|---|
| D1 | `seal` declared with its own row `(row)` in place of `(row e)`, called from a `->` def with a block at `(row top)` that calls `tick` | `jg-seal-type` text |
| D2 | the same with the seal's own arrow `->`, `(-> (0 A (type 0)) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit A)) A)` | `jg-seal-type` text |
| D3 | the fixed type with `k` at `(=> (row e) (0 s (type 0)) Unit A)` | `jg-seal-type` text |

D3 drops `(st s)` with the kind. Kept, `(st s)` over a `(type 0)` binder is
refused by the kernel before the check runs: `E39` step 4's `infer-pi2` infers the
seat's row, and an `st` argument checks at `Region` (`lib/typing/kernel.chiral:952-977`,
`docs/elements/specs/E39-effect-row-SPEC.md:319-320`). That root would answer the
kernel's text, and MS3 would not move it.
| U | no prelude; `(data Unit () (unit (x I64)))`; the fixed type; a block reading `x` out of `u` (design §8.2, U1) | `jg-seal-unit` text |

**Refused at lowering:**

| row | form | verdict |
|---|---|---|
| V | `run` passing its block parameter to `seal`; `compile-main` calling `run` with a literal block (S5) | `extern does not lower: seal`, the skip chain naming `run` |
| N | `(let (f (seal I64 (row))) (f (lam (s u) 7)))` in `compile-main` (P3) | `extern does not lower: prim stays upper` |

**Controls, compiled and run:**

| row | form | verdict |
|---|---|---|
| K1 | `(def f (-> I64 I64) (lam (n) (seal I64 (row) (lam (s u) (h-get s (h-new s n))))))`, `compile-main` at `(f 7)` | exit 7: a `->` caller at `(row)` |
| K2 | `(seal (=> I64 I64) (row) (lam (s u) (lam (x) (+ x 1))))` applied to 41 | exit 42: an unannotated closure that reads no `s` leaves (`E39` C9) |
| K3 | a block reading a parameter `n`, a `let` binder `m` and a case binder `c`, all bound outside it, at `n = 10`, `m = 20`, `c = 3` | exit 33 |
| K4 | `(data Lin () (lin (1 v I64)))`; `(let (l (lin 5)) …)` outside the block, `l` consumed once by a case inside it | exit 5 (Q1) |
| K5 | `(row top)` with a block calling `tick` on the def's parameter `n`, in a `=>` def; the same in a `->` def | the first runs to its value; the second refused, `jg-pure-crossing` text |
| K6 | an outer block at `(row)` over `s1` holding `h1`; an inner `(seal I64 (row (st s1)) (lam (s2 u2) (h-get s1 h1)))`; the same inner seal at `(row top)` | the first runs to `h1`'s value; the second refused, `effectful application outside the ambient row` (design §8.2, nested seals) |
| K7 | `(case (seal Unit (row) (lam (s u) u)) ((unit) 9))` | exit 9: the block's `u` placed as `(unit)` |
| P | the probe over a root holding K1's block and one ordinary closure `(lam (x) (+ x 1))` passed to a higher-order def | `==E258== $k 1`: the literal block is no member of `$clo` |

**The mutants.** Each is a literal patch to a scratch `lib/`. An edit is refused
unless its needle occurs once and the file changed (`tools/test/zero-contract.sh:51-60`).
Each mutant compiler is built from `prog/compiler.prog` over its scratch `lib/`, the
judge checks it differs from the base binary, and it runs over every row and the
probe resolved over its scratch `lib/`. The first green run records each FULL red set,
and a set that differs from the prediction is reported with each row's cause before
it is pinned. A mutant whose red set is empty fails the phase.

| mutant | patch | predicted red set |
|---|---|---|
| MS1, the match | the `(str-eq n "seal")` test in `sle-rw` answers false | K1 to K7, each `extern does not lower: lambda stays upper` (S1), K5's and K6's first halves among them; their second halves are the kernel's and hold; P reads `$k 2` |
| MS2, the index step | the `t-var` arm above `d + 1` returns `(t-var i)` | K3, and every control whose block reads an outer binder: K1 (`n`), K4 (`l`), K5's first half (`n`), K6 (`h1`) |
| MS3, the type comparison | `load-extern-seal`'s `conv` test answers true | D1, D2 and D3 load, each red; D1 and D2 compile, the laundered `tick` inside a `->` def |
| MS4, the `Unit` read | `seal-unit-ok?` answers true | U compiles |
| MS5, the two replacements | `d` gives `(t-tcon "Unit" nil)` and `d + 1` gives `(t-con "Unit" "unit" nil)` | K7, refused at lowering with `body: Unit` (D2's text) |

MS5 is beyond §8.4's four. Without it, swapping the two replacements would change
no row, since `s` sits only at erased positions. The kernel's refusals over the real
`seal` are opened by `E39`'s MA and MG, which Phase 58 runs, and this gate does not
run them again.

- **Done when:** Phase 60 is green with MS1 to MS5 pinned, Phase 24 reads 43 and 44,
  Phase 58 is green with each re-recorded row named in the commit, the registration
  witness is green, the suite matches the step 0 baseline elsewhere, the census
  shows no mover beyond the roots holding a `seal` call, and the fixpoint agreed.

## 5. Residue and links

- **Deliberately unbuilt:** the buffer, its operations, `seal-arr`, `seal-bytes`,
  `buf-snapshot`, `buf-from-arr` and the float-out rows, `memory-discipline/M8`;
  the seal's freeing and a reset inside a live block, `memory-discipline/M2`; the
  alarm's re-entry fixture, `E26`; threads, `concurrency/CC1` and `concurrency/CC4`;
  the inline spelling of a crossing closure that reads no `s`, `enforcement/N62`;
  a block passed in a variable, the erased argument through a closure application,
  unrostered (design §6, a row on [[arcs/lowering-and-emit-arc]] for the
  orchestrator to open).
- **Owed outside this SPEC:** a `doc-audit` of [[banks/memory]], which holds no seal
  (design §2), after the build.
- **Follow-on:** `memory-discipline/M8`, whose audit follows this row's (design §7.3,
  [[records/memory-discipline]] MD-07); `enforcement/N61` keeps `E39`'s corpus record,
  which this build re-records.
- **Related:** [[arcs/parts/memory-discipline-M9]], [[arcs/memory-discipline-arc]],
  `docs/elements/specs/E39-effect-row-SPEC.md`, `E256`, `E171`, `E204`, `E255`,
  [[records/author-calls]] `:546`, `:745`, `:747`, [[records/findings]] FD-62, FD-143,
  [[decisions/decision-census-gates]], [[working-discipline]].
