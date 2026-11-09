---
element: E293
slug: data-types-universe-bounds-fields
title: **A data type's universe bounds its fields**
design: arcs/parts/checker-core-CK46.md
status: audited
updated: 2026-11-08
---

# E293 SPEC: **A data type's universe bounds its fields**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK46.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured at `HEAD` `8fe4d65c`. `lib/` and `bin/` carry no working-tree change there
(`git status --short` lists `docs/elements/specs/E83-…`, `records/lenses/problems.md`,
`tools/test/run-tests.sh` and untracked files, none under `lib/` or `bin/`), so the design's §7
binary, sha256 `05e5a73390ca9ce6…`, is the one every probe below ran on. Each probe is one
`bin/chirality check`, contained at 1024 MB, each under 1 s with a peak of 17 MB or less. No
compiler was built.

## 1. Deliverable

- **After this runs:** `check-dfields` refuses a constructor field whose type infers at
  `(type l)` with `l` above 0, before the positivity walk, as
  `load: field type is above (type 0), the universe of every data type: <field>`, and Phase 96
  reads that refusal on fifteen rows, keeps ten other rows at their verdicts, and runs six
  mutants, each red.
- **Chosen shape:** Shape A, every data type stays `Type 0` and the rule makes that answer true
  (design §4 Shape A, §5 the call; audited PASS at §7).
- **Non-goals:**
  - A data type above `Type 0`, inferred (Shape B) or declared (Shape C): design §5 question 5,
    no row opened.
  - Universe-polymorphic data: design §5 question 3.
  - A constructor's solved type arguments checked against their parameters' kinds
    (`solve-con-params`, `lib/typing/kernel.chiral:1299`): `checker-core/CK56`
    (`docs/arcs/checker-core-arc.md:674`), design §5 question 10. Its probes t4 and r1 stay
    admitted and stay out of this gate.
  - `CK35`'s quantity on the universe: design §5 question 6.
  - The kernel, `finish-tcon` (`lib/typing/kernel.chiral:1267-1273`) and the `DataDecl`
    carrier (`lib/surface/data.chiral:34`) are unedited.
  - The message wording stands open to the author's veto, as `E276`'s and `E279`'s do.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `check-dfields`, `lib/module/loader.chiral:692-711` | the field's level is bound as `l` at `:701` and dropped; `walk` at `:702` | as stated: `((v-type l)` alone on `:701`, `(case (walk spc (pt-name comp) 0 fty)` on `:702`, the arm's nine closing parens on `:710`, `jg-field-nontype` on `:711`. `l` is an `I64` (`v-type (n I64)`, `lib/typing/kernel.chiral:26`), so the comparison is one `<=i` against a literal, with no level variable to solve | agrees |
| both install paths | one site, `check-dctors` from `load-data` and `grp-check-go` | `load-data` (`:742`) calls `check-dctors` at `:753`; `grp-check-go` (`:771`) calls it at `:779`; `check-dctors` (`:712-720`) calls `check-dfields` at `:718` | agrees |
| the parameter exemption | `check-dparams` (`:682-691`) is left alone | `check-dparams` binds `l` at `:690` and reads nothing else from it; `params-ctx` (`:677-680`) binds each parameter at its kind, so a field naming a parameter of kind `(type 1)` infers at `(type 1)` | agrees |
| the `Judg` sum, `lib/typing/diag.chiral:99-117` | one arm added "at `:117`" (ledger row, `docs/elements/ledger.md:546`) | `:117` is `  (jg-not-positive)       (jg-linear-field-decl) (jg-field-nontype))`, the line that closes the form, and Phase 24's M7 patches that exact text (`tools/test/arity.sh:567`). `E277` and `E279` keep the line for the same reason (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:62`, `docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:69`) | constrains: the arm goes on a new line between `:116` and `:117`, and `:117` stays byte-identical |
| the renderer, `dg-judg-msg`, `lib/typing/diag.chiral:435-486` | the message "beside `:486`" | the one exhaustive `case` over `Judg` (`:433-434` say a missing arm does not compile); `:486` is the last arm and closes the form. No other `case` over `Judg` exists under `lib/`, `prog/` or `tools/` (`git grep` for `jg-dparam-nontype` and `jg-buf-unit` lists only `diag.chiral`, `loader.chiral`, `lib/memory/buf.chiral` comments, `prog/gate-region-buffer.chiral` needles, the header comments of two `tools/test/samples/e259/` sources, and `arity.sh`). `subj-field n` renders `n` (`:177`), `subj-none` renders `""` (`:170`) | constrains: the message goes on a new line before `:486`, which stays byte-identical |
| Phase 24, `tools/test/arity.sh` | the design names no gate on the arm count | `judg_arms` counts every `(jg-` head inside `(data Judg ()` (`:537-546`); `:548` wants `48` and `:571` wants M7's `49` | constrains: `arity.sh` is a third file; its two counts rise by one in place |
| a free name | `jg-` plus a field word | `git grep` for `jg-field-large` and `field-large` under `lib/`, `prog/`, `tools/`, `docs/`: empty | agrees: `jg-field-large` |
| `<=i` and `or` in the loader | a comparison | `<=i` is a primitive (`lib/prelude/prelude.chiral:48`, `op-lei`); `or` is already called in the loader (`lib/module/loader.chiral:605`) | agrees |
| E39's erased-kind check, `:708` | untouched | `Region` and `Row` are each `Type 0` (probes k1 `(def a (type 0) Region)` and k2 the same with `Row`: OK; k3 `(data D () (mk (0 r Region)))` and k4 with `Row`: OK), so a Region or Row field passes the comparison and reaches `:708` as today | agrees |
| the gate's form | "modelled on Phase 81" | `records/author-calls.md:546` rules every new gate native; Phase 81 is a front end that judges nothing (`tools/test/positivity.sh:5-9`) and a native judge (`prog/gate-positivity.chiral:1-33`), its mutants compilers over a scratch `lib/` with one edit to one module (`positivity.sh:65-86`) | constrains: this gate's mutants edit two modules, so the front end's `mutant` takes the module as an argument |
| the phase number | none | registered phases end at 81 (`tools/test/run-tests.sh`, `run_phase` lines); 72 to 94 are claimed in `docs/elements/specs/`, and Phase 95 by `E241` (`docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md:287`); no file under `docs/`, `records/` or `tools/` names 96 | constrains: Phase 96, re-checked at step 0 |

**The order of the two checks, and the messages.** Per field, in field order, constructor
order and member order (`check-dctors` `:712-720`, `grp-check-go` `:771-781`), the first refusal
stops the group:

| # | check | site after this build | message |
|---|---|---|---|
| 1 | the field type infers | `infer`, `:700` | the inference's own refusal |
| 2 | it infers at a universe | `:711` | `field type is not a type` |
| 3 | **that universe is `(type 0)`, this element** | new, after `:701` | `field type is above (type 0), the universe of every data type: <field>` |
| 4 | strict positivity, `E7` | `walk`, today's `:702` | `not strictly positive: <field>` (`diag.chiral:474`) |
| 5 | linear kind | today's `:706` | `linear field declared non-1: <field>` |
| 6 | erased kind, `E39` | today's `:708` | `<kind> binder must be erased (quantity 0)` |

Check 3 sits before check 4, the order Lean 4's kernel takes on the same domain
(`records/findings.md` FD-180 §1, `:5673`: the universe comparison and then
`check_positivity(binding_domain(t), n, i)`). The order moves one message: a field both large and
non-positive reads check 3's (probe c3, `(data N () (mkn (f (-> N (type 0)))))`, today
`load: not strictly positive: f`). Within a group the order is per field. A group whose first
member holds a negative field and whose second holds a large one reads `not strictly positive`,
since `grp-check-go` judges the first member's every field before the second's. No Phase 81 row
moves: every field in `tools/test/samples/e7/` infers at `Type 0` (design §7, hard test 3).

**The other elements editing `diag.chiral`.** Of the elements named for this file, two add a
`Judg` arm and the rest leave it alone:

| element | state | edits in this element's files | order, and what each re-takes |
|---|---|---|---|
| `E277` | building | `jg-dep-effectful` on a new line after `jg-row-exceeds`' line (today `:114`), a message line, `arity.sh`'s two counts (`E277` SPEC `:62`, `:177`) | lands first; this element's step 0 refuses to start until `run_phase 74` is at `HEAD`, then reads the counts `E277` left |
| `E279` (one build with `E278`) | audited | `jg-refine-opnd-bind` on a new line after `jg-refine-opnd-form`'s (today `:107`), a message line, `arity.sh`'s two counts (`E279` SPEC `:69`, `:179`) | either order with this element. The anchors are three different lines, so neither insertion's needle is the other's; whichever lands second re-takes both counts and its own anchors by text |
| `E278` | audited | none in `diag.chiral` (`E279` SPEC `:69`, "unmoved by `E278`") | no ordering here |
| `E286` | audited | none: "No `Judg` arm is added, so Phase 24's counts stand" (`E286` SPEC `:65`) | no ordering here |
| `E289` | audited | none: `r-mismatch` keeps its two `Term`s (`E289` SPEC `:40`) | no ordering here |
| `E290` | audited | none: "`lib/typing/diag.chiral` is untouched" (`E290` SPEC `:28`) | no ordering here |
| `E291` | audited | no `diag.chiral` edit and no Phase 24 count: "Any `Reason` or `Judg` arm, any `lib/typing/diag.chiral` edit, any change to a Phase 24 assertion" are its non-goals (`E291` SPEC `:36`). It edits `arity.sh` in place at `:16-17`, `:418` and `:424`, two comments and M5's label, keeping the line count (`E291` SPEC `:59`, `:60`), and appends `run_phase 85` (`E291` SPEC `:236`) | either order. Its `arity.sh` lines are text-disjoint from the two count lines, and both elements keep the file's line count, so neither moves the other's anchors |
| `E292` | draft | none: `diag.chiral` and `pretty.chiral` unedited (`E292` SPEC `:45`) | no ordering here |

`E276` is built and already in `HEAD`'s counts: the `ok` texts at `arity.sh:548` and `:572` name
`jg-let-escapes` and `jg-esc-dangling`. In any order, the builds above leave Phase 24 at 51 and M7
at 52: 48 and 49 at `HEAD`, one each for `E277`, `E279` and this element, none for `E278` and
`E291`.

None of the eight edits `lib/module/loader.chiral`. All but `E277`'s and `E279`'s diag lines
edit `lib/typing/kernel.chiral`, which this element reads and does not edit, so the remaining
contention is the promoted `bin/chirality-bin` and the suite baseline: one build at a time, each
on the binary the one before promoted. No row below reads a message those builds change: every
refusal row stops at the data group before any `def`, and the three rows that reach the kernel
(R-q1, R-t1 at `check-tparams`, and the admits) use written type arguments, which `E290` and
`E291` leave alone (`solve-slots` and `con-with-targs` only).

**Decisions.**

| # | Question | Disposition |
|---|---|---|
| 1 | The arm's name and wording | RESOLVED: `jg-field-large`, `field type is above (type 0), the universe of every data type: <field>`. The subject is `(subj-field fname)`, as the positivity refusal names its field (design §4 Shape A). The message holds no apostrophe, so every shell needle on it can sit in single quotes. Open to the author's veto, as `E276`'s and `E279`'s wordings are |
| 2 | Where the arm and message lines go | RESOLVED: new lines before `diag.chiral:117` and before `:486`, each keeping Phase 24's M7 needle and the renderer's closing line intact (the table above) |
| 3 | The `true`/`false` order of the new `case` | RESOLVED: `false` first, the refusal, then the admitted path; chirality's `case` matches by constructor name |
| 4 | t4 and r1 (design §7) as admit rows | RESOLVED: left out. Pinning a known hole green would turn this gate red when `CK56` closes it |
| 5 | A dynamic census at build time | RESOLVED: the check census below, as `E276` and `E291` run one. The design's census is static (design §2: 0 large fields in 1,054 forms), and the build compiles every root |

### Prior art

FD-180 (`records/findings.md:5669`) carries every system the call leans on: Lean 4's kernel
compares each non-parameter field's sort against the inductive's and then runs positivity on the
same domain (§1), Rocq compares "for each (non parameter) constructor argument" (§3), Agda
refuses against the written `Set` (§4). FD-152 (`records/findings.md:5045`) rows 31 to 33 pin the
positivity neighbour. This run makes no new outside claim.

## 3. Change plan (ordered, commit-sized)

**The order.** `E277` lands first. This element builds on the binary `E277` promotes. `E279`
(with `E278`) builds either side of it; whichever lands second re-takes the `Judg` counts.

| | re-takes after the one before lands |
|---|---|
| this element, after `E277` | Phase 24's two counts as `E277` left them (49 and 50 if nothing else landed); `diag.chiral:116`, `:117` and `:486` by text, each moved by `E277`'s one or two lines; `run-tests.sh`'s last phase line |
| `E279`, if after this element | its two counts one higher than its SPEC reads (`E279` SPEC `:239`); its anchors by text |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts. Step 1 touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3`
> agreement is correct and is reported with sizes.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`), as `E276` and `E291` build.
Every heavy step runs under `tools/contain/contain.sh -m 2048`.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary; a root's record is its exit and first diagnostic line. Each root is re-checked under
the candidate. Predicted movers: the fifteen R rows of §4 whose *today* column reads `OK` or
`not strictly positive`, refused to (or compiled to) refused with the new message, and nothing
else (design §2's census). Any other mover stops the build and is reported with its first
diagnostic and its repro.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E277` has landed: `git grep -n 'run_phase 74' HEAD -- tools/test/run-tests.sh` prints its
    line. Absent, stop and report.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/module/loader.chiral`, `lib/typing/diag.chiral`, `tools/test/arity.sh`,
    `prog/gate-data-universe.chiral`, `tools/test/data-universe.sh` and
    `tools/test/samples/e293` prints nothing. Another lane's uncommitted edit in a text file this
    element commits does not stop the build; the land carries it. At `8fe4d65c` that is
    `tools/test/run-tests.sh`, which carries `run_phase 46` and a moved `run_phase 81`. Record
    each such path.
  - Phase 96 is still free: no `run_phase 96` at `HEAD` and none claimed in
    `docs/elements/specs/` or `records/`. If taken, use the next number that collides with
    nothing and say so.
  - **Re-take the targets by text.** Each line matches exactly once in `W`'s file (`grep -nxF`),
    its number recorded beside the `8fe4d65c` number here; a line matching other than once stops
    the build. `loader.chiral`: the banner's second line
    `; field strictly positive in the type, linear-kind judged where concrete --------` (`:673`);
    `              (case (walk spc (pt-name comp) 0 fty)           ; strict positivity in the component`
    (`:702`), and the line above it, which reads `            ((v-type l)` (`:701`). That text
    also stands at `:399`, so it is checked at its place above `:702` and not by a whole-file
    match; `                               (false (check-dfields s pctx comp spc rest)))))))))`
    (`:710`). `diag.chiral`: `  (jg-buf-type)           (jg-buf-ctor)          (jg-buf-unit)`
    (`:116`); `  (jg-not-positive)       (jg-linear-field-decl) (jg-field-nontype))` (`:117`);
    `        ((jg-field-nontype)     "field type is not a type")))))` (`:486`). Record Phase 24's
    two counts (`arity.sh`, the lines holding `if [ "$narm" = "` and `[ "$m7a" = "`).
  - In `W`, write §4's twenty-five sources under `tools/test/samples/e293/` and check each on the
    base binary: each reads its *today* column. A different reading stops the build.
  - `docs/definitions/bug-classes.md` holds no row for a type holding its own universe
    (`grep -n 'universe' docs/definitions/bug-classes.md`; at `8fe4d65c` it prints nothing). If one exists, step 2 cites it in place of adding one.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: the comparison, the arm, Phase 96
- **Targets and change** (numbers at `8fe4d65c`; use step 0's):
  - `lib/module/loader.chiral`, `check-dfields`' `(v-type l)` arm (`:701-710`): three lines inserted
    after `:701`, the nine lines `:702-710` moved four columns right under a new `true` arm, two
    parens added at `:710`'s end. In full, `:701` to the line before `:711`:
    ```
                ((v-type l)
                  (case (<=i l 0)                                 ; E293: every data type is Type 0
                    (false (bad! (r-judged (subj-field fname) (jg-field-large))))
                    (true
                      (case (walk spc (pt-name comp) 0 fty)           ; strict positivity in the component
                        ((pos-bad r) (bad! (r-judged (subj-field fname) (jg-not-positive))))
                        ((pos-ok)
                          (let (fv (eval-term (env-of pctx) fty))
                            (case (linear-bad? s q fv)
                              (true  (bad! (r-judged (subj-field fname) (jg-linear-field-decl))))
                              (false (case (erased-kind-bad (i->qty q) fv)     ; E39: Region and Row fields at 0
                                       (true  (bad! (r-judged (subj-field fname) (jg-kind-not-erased (erased-kind-name fv)))))
                                       (false (check-dfields s pctx comp spc rest)))))))))))
    ```
    `:711` is unchanged. The banner above the data driver (`:672-673`) gains one line after `:673`,
    `; E293: a field above (type 0) is refused before the walk; parameters are not compared.`
  - `lib/typing/diag.chiral`: one line before `:117`, `  (jg-field-large)`; one line before
    `:486`,
    `        ((jg-field-large)       (str-cat "field type is above (type 0), the universe of every data type: " n))`.
  - `tools/test/arity.sh`: the line holding `if [ "$narm" = "` takes step 0's count plus one in
    both places it spells it, and its history text gains `; E293 added jg-field-large`; the line
    holding `[ "$m7a" = "` takes step 0's M7 count plus one, and M7's `ok` text the same two
    numbers. Each in place, the file's line count kept, since other gates cite `arity.sh` by line
    (`E291` SPEC `:59`).
  - Phase 96: `tools/test/samples/e293/`, §4's sources; `prog/gate-data-universe.chiral`, new, a
    raw entry module on `lib/evidence/gate-judge.chiral`, its entry `gate-data-universe-main`,
    every name `gdu-` prefixed, its header listing §4's rows and mutants, on the frame of
    `prog/gate-positivity.chiral` (refuse rows by `ex-has` on stderr, admit rows by
    `ran exit 0`, each mutant's full red set pinned, M0 the six names handed in once);
    `tools/test/data-universe.sh`, new, mode `100755`, on the frame of
    `tools/test/positivity.sh`, its `mutant` taking `LABEL MOD NEEDLE REPLACEMENT` with `MOD`
    `module/loader.chiral` or `typing/diag.chiral`, each edit refused unless its needle matches
    once and the file changed (`positivity.sh:42-51`). `tools/test/run-tests.sh` gains, after
    the last phase line:
    `run_phase 96 "a data type's universe bounds its fields (E293)" data-universe.sh`.
- **One build step.** Fifteen of the judge's rows are red on the base binary, so the gate and the
  loader change land together.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
  C1 building C2 is itself a check: the compiler's own data declarations pass the new rule.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 96 green, every row
  `ok`, M0 empty and MU1 to MU6 at §4's red sets. Phase 24 green at step 0's counts plus one,
  M7 convicting. Phase 81 green, unchanged. Phase 12 green. Phase 58 green; if its `prose-lint`
  row moved, re-record with `tools/test/effect-row.sh --record` and confirm that row alone
  changed in `corpus.tsv`. The full suite matches step 0's baseline plus Phase 96. The check
  census moves only the predicted movers. `tools/test/registration.sh` green with
  `data-universe.sh` dispatched; if its reach census moved, record it with `--record`
  (`registration.sh:31-33`). PRB-175 (`CHIRALITY_COMPILE` does not reach a judge's children)
  applies: the rows run under the `cc` line the front end hands in, so name the candidate there.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 96, Phase 24 and
  the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree:** `E276`'s land, steps 1 to 7
  (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:289-338`), with `L` the list
  `lib/module/loader.chiral`, `lib/typing/diag.chiral`, `bin/chirality-bin`,
  `prog/gate-data-universe.chiral`, `tools/test/data-universe.sh`, every file under
  `tools/test/samples/e293/`, `tools/test/arity.sh`, `tools/test/run-tests.sh`,
  `tools/test/samples/e39/corpus.tsv` if re-recorded, and `records/census-readings.md` if
  `--record` wrote it; `-m "E293"` on the `update-ref`; `100755` for
  `tools/test/data-universe.sh`. Then `git worktree remove "$W"`.
- **Size:** S in source. `loader.chiral` 4 lines added (three inserted, one banner), 9 moved four
  columns, one line's parens; `diag.chiral` 2 added; `arity.sh` 2 lines in place. The gate:
  about 230 lines of judge (`gate-positivity.chiral` is 261 over 25 rows and 9 mutants), about
  100 of front end (`positivity.sh` is 101), twenty-five sources of 2 to 4 lines, one line of
  `run-tests.sh`. Commit 1.

### Step 2: the tree reads the change
- **Target:**
  - `docs/elements/ledger.md`, `E293`'s row (`:546`) to `built`, its check text replaced by
    Phase 96's rows and measured red sets, its citations re-pointed to the landed lines.
  - The roster row `checker-core/CK46` (`docs/arcs/checker-core-arc.md:664`) to `built`.
  - `records/lenses/problems.md`: PRB-163's `state:` to `FIXED` for the large-field route, its
    `owner:` line naming `E293` and Phase 96, in place with no line added; the solved-argument
    route stays with `CK56`.
  - `docs/definitions/bug-classes.md`: a row beside `:83`, a type that holds its own universe,
    J `jg-field-large`, R the loader line, P Phase 96's admit rows, N its R rows, G Phase 96,
    M MU1 to MU6, rung ENFORCED, owner `checker-core/CK46` (E293), as design §6 *Size* owes;
    and `:83`'s `loader.chiral:702-703` re-pointed to the moved walk.
  - `docs/definitions/status-ledger.md:226`, the loader's walk line (`702`) re-pointed; a note on
    the kernel row naming the rule and Phase 96, as `E276`'s note on `:223` does.
  - A row appended at the end of `records/checker-core.md`, after CK-18, with the generations'
    sizes, the census's counts and movers, and the six red sets.
  - `tools/ledger-lint/ledger-lint.py` once over the tree; any check R or G finding on a
    citation into `loader.chiral` at or past `:674` or into `diag.chiral` at or past `:117` is
    re-pointed. The banner line moves every loader line below `:673` by one and the arm moves every
    line past `:701` by three more; the two `diag.chiral` lines move `:117` to `:485` by one and
    everything from `:486` by two.
- **Land:** step 1's land over these files as `L`, commit 1 in place of `$BASE`, with check 2
  dropped and each blob built from `$H`'s version with this step's edit made to it in a scratch
  directory, as `E276`'s step 2 lands (its `:357-363`).
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion.

## 4. Conformance gate

- **Baseline:** no Phase 96. Phase 24 green at step 0's counts. Phase 81 green, 35/0. The
  twenty-five sources read the *today* column below on the base binary (measured 2026-11-08 at
  `8fe4d65c`, `bin/chirality check`).
- **Expected:** Phase 96 green on one line: twenty-five rows `ok`, M0 empty, MU1 to MU6 at their
  red sets. Phase 24 green at its counts plus one. Phase 81 unchanged.
- **Named phase:** Phase 96, `tools/test/data-universe.sh`, judged by
  `prog/gate-data-universe.chiral`.

**The sources.** Each is `tools/test/samples/e293/<row>.chiral`: the row's forms, then
`(def compile-main (=> I64 I64) (lam (n) 0))`. No row imports anything. `M` below is
`field type is above (type 0), the universe of every data type`.

| row | forms | probe | today (measured) | wanted |
|---|---|---|---|---|
| R-u1 | `(data V () (mk (t (type 0))))` `(def v V (mk V))` `(def proj (-> V (type 0)) (lam (x) (case x ((mk t) t))))` | u1, PRB-163 | OK | `load: M: t` |
| R-u2 | `(data W () (mkw (f (-> (type 0) I64))))` `(def w W (mkw (lam (t) 0)))` | u2 | OK | `load: M: f` |
| R-u4 | `(data B ((A (type 1))) (mkb (x A)))` `(def bb (B (type 0)) (mkb I64))` | u4, a large parameter as a field | OK | `load: M: x` |
| R-u6 | `(data U () (mku (t (type 1))))` `(def ty0 (type 0) U)` | u6, two levels up | OK | `load: M: t` |
| R-q5 | `(data D ((F (-> I64 (type 1)))) (mkd (x (F 3))))` | q5, a family applied | OK | `load: M: x` |
| R-q7 | `(data D ((A (type 1))) (mkd (x (-> A I64))))` | q7, the Pi's max | OK | `load: M: x` |
| R-q8 | `(data E ((A (type 1))) (mke (x (-> I64 A))))` `(def e (E (type 0)) (mke (lam (n) I64)))` | q8 | OK | `load: M: x` |
| R-q9 | `(data M1 () (m1 (x M2)))` `(data M2 () (m2 (t (type 0))) (m0))` | q9, the mutual block | OK | `load: M: t` |
| R-q11 | `(data Bx ((A (type 0))) (mk (v A)))` `(data V () (mkv (t (type 0))))` `(def b (Bx V) (mk (mkv I64)))` | q11 | OK | `load: M: t` |
| R-t3 | `(data Bo () (tt) (ff))` `(data D ((b Bo)) (mkd (x (case b ((tt) (type 0)) ((ff) (type 0))))))` `(def d (D (tt)) (mkd I64))` | t3, a universe only after substitution | OK | `load: M: x` |
| R-u7 | `(data P () (mkp (f (the (type 1) I64))))` `(def p P (mkp 3))` | u7, the named limit (design §5 question 8) | OK | `load: M: f` |
| R-c2 | `(data L ((A (type 0))) (nl) (cs (h A) (t (L A))))` `(data P () (mkp (f (the (type 1) (L I64)))))` | c2, the limit over a data type | OK | `load: M: f` |
| R-c3 | `(data N () (mkn (f (-> N (type 0)))))` | c3, large and non-positive | `load: not strictly positive: f` | `load: M: f` |
| R-l1 | `(data R () (mk (1 t (type 0))))` | the record form, a linear record (`E242`) holding a type | OK | `load: M: t` |
| R-e0 | `(data R () (mk (0 t (type 0)) (1 n I64)))` `(def r R (mk I64 3))` | the record form, an erased type beside a value | OK | `load: M: t` |
| R-k1 | `(record R () (t (type 0)))` | the `record` head, design §7 hard test 2 | `load: unsupported toplevel form record` | as today |
| R-q1 | `(data Bx ((A (type 0))) (mk (v A)))` `(def b (Bx (type 0)) (mk I64))` | q1, the exemption's premise at `check-tparams` | `load: type mismatch` | as today |
| R-t1 | `(data Bx ((A (type 0))) (mk (v A)))` `(data D ((A (type 1))) (mkd (x (Bx A))))` | t1, the same inside a field | `load: type mismatch` | as today |
| R-q4 | `(data D ((A (type 2)) (a A)) (mkd (x a)))` | q4, check 2 ahead of check 3 | `load: field type is not a type` | as today |
| A-ctl | `(data L ((A (type 0))) (nl) (cs (h A) (t (L A))))` `(def n (L I64) (nl))` | ctl | compiled | compiled, exit 0, output non-empty |
| A-u8 | `(data Ph ((A (type 1))) (mkph (x I64)))` `(def ph (Ph (type 0)) (mkph 3))` | u8, a phantom large parameter | compiled | the same |
| A-q3 | `(data Ph ((A (type 1))) (mkph (x I64)))` `(data D ((A (type 1))) (mkd (y (Ph A))))` `(def d (D (type 0)) (mkd (mkph 3)))` | q3, a large parameter under another data type's application | compiled | the same |
| A-c1 | `(data L ((A (type 0))) (nl) (cs (h A) (t (L A))))` `(def k (type 1) (L I64))` | c1, cumulativity | compiled | the same |
| A-a4 | `(data A () (mk-a (f (the (type 0) (-> I64 A)))))` | `E7`'s a4, an arrow annotated at `Type 0` | compiled | the same |
| A-pt1 | `(porttype P (A (type 1)))` | pt1, the porttype route: a parameter above `Type 0` on a data with no constructor | compiled | the same |

The four probe families the audit ran are covered: the large field (R-u1 to R-q8, R-u7, R-c2),
a field reaching a universe after substitution (R-t3, R-q5), the mutual block (R-q9, R-q11), and
the record form (R-k1 the head chirality lacks, R-l1 and R-e0 the record as chirality writes one).

Every route that makes a data type has a row. `git grep '(data-decl '` under `lib/` and `prog/`
finds three construction sites. The `data` head (`elab-data-decl`, `lib/surface/parse.chiral:1457`)
feeds the one group both loaders install (`lib/surface/parse.chiral:1533`,
`lib/module/load-batch.chiral:112`) whatever file of the blob the form came from, so a `.port` or
`.prog` file's `data` takes this route, and every row with two data forms is its mutual case. The
indexed `porttype` installs through `load-data` with no constructor
(`lib/surface/parse.chiral:791`), so it has no field to compare and only its parameters are
judged; A-pt1 pins that exemption and MU3 reddens it. `$clo`
(`lib/lowering/upper/closconv-driver.chiral:258`) is made by lowering after the judgment, and no
source writes it (design §7, hard test 2). A-pt1 was measured `OK` under `bin/chirality check` at
`HEAD` `88ce5ad6`, whose `lib/` and `bin/` are `8fe4d65c`'s.
u9, u3, q2, q6, q12, r2 and r4 refuse today at a site this element does not reach and are left to
the design's §7; t4 and r1 are `CK56`'s (§2 decision 4).

**The mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/` with one
edit to the named module, run over every row, its source asserted to differ from the base, its
whole red set pinned. Red sets are predicted from the rows' levels (every R row through R-e0
infers at level 1 except R-u6 at 2) and measured at step 1; a measured set that differs stops the
build and is reported beside its prediction.

| mutant | module | needle and replacement | breaks | red set (predicted) |
|---|---|---|---|---|
| MU1, the comparison removed | `module/loader.chiral` | `(case (<=i l 0)` to `(case (<=i 0 0)` | every field passes check 3 | R-u1 R-u2 R-u4 R-u6 R-q5 R-q7 R-q8 R-q9 R-q11 R-t3 R-u7 R-c2 R-c3 R-l1 R-e0 |
| MU2, the bound at 1 | `module/loader.chiral` | `(case (<=i l 0)` to `(case (<=i l 1)` | a field at level 1 passes | MU1's set less R-u6 |
| MU3, parameters read | `module/loader.chiral` | `((v-type l) (check-dparams s (ctx-bind (q0) (eval-term (env-of ctx) pk) ctx) rest))` to `((v-type l) (case (<=i l 1) (false (bad! (r-judged (subj-none) (jg-field-large)))) (true (check-dparams s (ctx-bind (q0) (eval-term (env-of ctx) pk) ctx) rest))))` | a parameter whose kind lies above `Type 0` counts toward the data type's universe, Lean's and Rocq's exemption dropped (FD-180 §1, §3) | R-u4 R-q5 R-q7 R-q8 R-t1 R-q4 A-u8 A-q3 A-pt1 |
| MU4, the walk first | `module/loader.chiral` | `(case (<=i l 0)` to `(case (or (<=i l 0) (case (walk spc (pt-name comp) 0 fty) ((pos-bad r) true) ((pos-ok) false)))` | a non-positive field skips check 3 and reads check 4's message | R-c3 |
| MU5, the message | `typing/diag.chiral` | `(str-cat "field type is above (type 0), the universe of every data type: " n)` to `"field type is not a type"` | the arm renders as check 2's | MU1's set |
| MU6, the field unnamed | `module/loader.chiral` | `(false (bad! (r-judged (subj-field fname) (jg-field-large))))` to `(false (bad! (r-judged (subj-none) (jg-field-large))))` | the refusal names no field | MU1's set |

MU3 keeps parameters of kind `(type 0)` legal (level 1), so the prelude-shaped `L` and `Bx` rows
stay green under it and the red set isolates the exemption. Phase 24's M7 convicts with its
needle unchanged (§2).

- **Done when:** Phase 96 is green with M0 empty and MU1 to MU6 at their measured red sets, Phase
  24 is green at step 0's counts plus one, Phase 81 reads 35/0, and the suite equals step 0's
  baseline plus Phase 96.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Large data types, inferred or declared: design §5 question 5, no row until a program needs
    one.
  - A constructor's solved type arguments unchecked against their kinds, t4 and r1, PRB-189:
    `checker-core/CK56`.
  - `CK35`'s `(type n q)`: whichever of `CK35` and this element lands second re-bases its edit on
    the `(v-type l)` arm (design §5 question 6).
  - The wording, open to the author's veto (§2 decision 1); a veto opens a `revisit` on
    `docs/arcs/parts/checker-core-CK46.md` and re-pins Phase 96's fifteen needles and MU5.
  - A bank for the judgment: none exists (`docs/arcs/checker-core-arc.md:68`), and this element
    adds none.
- **Follow-on:** `E279` re-takes the `Judg` counts if it lands after this element. `CK56` builds
  over `solve-con-params` with `E290` and `E291`.
- **Related:** [[arcs/parts/checker-core-CK46]], [[arcs/checker-core-arc]],
  [[records/findings]] FD-180, FD-152; `docs/elements/specs/E07-strict-positivity-over-components-SPEC.md`
  (Phase 81), `docs/elements/specs/E182-arity-evidence-SPEC.md` (Phase 24), `E276`, `E277`,
  `E279`; `records/lenses/problems.md` PRB-163, PRB-175.

## 6. SPEC audit, 2026-11-08

Read at `HEAD` `88ce5ad6`. `git diff --stat 8fe4d65c HEAD -- lib bin` is empty and neither has a
working-tree change, so `bin/chirality-bin` is sha256 `05e5a73390ca9ce6…`, the binary §2 measured.
Probes ran under the session scratchpad's `rows/` and `a293/`, each `bin/chirality check` or one
`bin/chirality-bin` run under `tools/contain/contain.sh -m 1024 -t 60`, each under 60 s with a peak
of 107 MB or less. `a293/lib/` is `HEAD`'s `lib/` with step 1's loader block, banner line and two
diag lines applied by a script that reads them out of this file (`a293/apply.py`), each anchor
matched once. No compiler was built, no suite or census ran, and nothing compiled was executed.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | opened at `HEAD` and holding: `loader.chiral:672-673`, `:677-680`, `:682-691`, `:690`, `:701`, `:702`, `:706`, `:708`, `:710`, `:711`, `:718`, `:742`, `:753`, `:771`, `:779`, `:605`; `diag.chiral:99-117`, `:116`, `:117`, `:170`, `:177`, `:433-434`, `:435-486`, `:474`, `:486`; `kernel.chiral:26`, `:1267-1273`, `:1299`; `data.chiral:34`; `prelude.chiral:48`; `arity.sh:548`, `:567`, `:571`; `positivity.sh:5-9`; `gate-positivity.chiral:1-33`; `author-calls.md:546`; FD-180 `:5669`, `:5673`; FD-152 `:5045`; `checker-core-arc.md:68`, `:664`, `:674`; `bug-classes.md:83`; `status-ledger.md:223`, `:226`; `E276` SPEC `:289-338`, `:357-363`; `E277` SPEC `:62`, `:177`; `E279` SPEC `:69`, `:179`, `:239`; `E286` `:65`, `E289` `:40`, `E290` `:28`, `E291` `:36`, `E292` `:45`, `E241` `:287`. FIX: `check-dctors` is `:712-720`, `grp-check-go` `:771-781`, `judg_arms` `:537-546`, `positivity.sh`'s `edit` `:42-51` and `mutant` `:65-86`. FIX: the `jg-dparam-nontype`/`jg-buf-unit` grep also lists two `tools/test/samples/e259/` header comments. FIX: `grep -n 'universe' docs/definitions/bug-classes.md` prints nothing |
| 2 | Code-forces honesty | every §2 target opened. Phase 96 is free: `run_phase` at `HEAD` and in the working tree ends at 81; across `docs/`, `records/`, `tools/` and `.planning/`, `Phase 95` is `E241`'s and `records/enforcement-arc.md`'s, and `Phase 96` occurs in this file alone. The step 1 loader block is paren-balanced, its nine moved lines are `:702-710` shifted four columns, and its last line is `:710` plus two parens. FIX: `            ((v-type l)` matches `:399` and `:701` as a whole line, so step 0's re-take would have stopped every build; `:701` is now checked as the line above `:702`, and the banner anchor `:673` joins the re-take list |
| 3 | Plan sizing | one build commit, one docs commit. FIX: the block inserts three lines where the plan said two, so the loader gains four with the banner. FIX: step 2's lint re-point covered only the edited spans; the banner moves every loader line past `:673` and the diag lines every line past `:116`, so the scope now names both |
| 4 | Gate soundness | all twenty-four §4 sources re-read their *today* column on the base binary. The edited `lib/` type-checks (a root importing `module/loader`, `OK`), and a control replacing `(<=i l 0)` with `(<=i l fname)` reads `load: type mismatch`, so the check reaches the new arm. MU1, MU3, MU4, MU5 and MU6 each match once over the whole blob of that root and each mutant source type-checks; MU2 shares MU1's needle. The red sets follow from the levels: every R row through R-e0 infers at 1 and R-u6 at 2; under MU3 a kind `(type 0)` sits at level 1 and passes, `(type 1)` at 2 and `(type 2)` at 3 refuse with an empty subject, which no `M: <field>` needle contains. FIX: the `porttype` route had no row; A-pt1 added (`(porttype P (A (type 1)))`, `OK` today, red under MU3 alone, since `handle-porttype` reaches `check-dparams` through `load-data`), with the route paragraph after the sources; counts move to twenty-five rows and ten kept |
| 5 | Residue | every `E#` named is minted (`E7`, `E39`, `E182`, `E241`, `E242`, `E276` to `E279`, `E286`, `E289` to `E292`). `CK56`'s gap is held out: §1 non-goals and §5 name PRB-189 with `checker-core/CK56`, decision 4 keeps t4 and r1 out of the gate, and step 2 marks PRB-163 fixed for the large-field route only, whose claim (a data type's universe at least every field's) this rule makes true while PRB-189 stays `OPEN` |

**The `arity.sh` composition.** `HEAD` reads 48 and 49 with `E276`'s two arms in them. `E277` and
`E279` each add one arm on a line of their own, at anchors (`:114`, `:107`) text-disjoint from this
element's (`:116`, `:117`, `:486`), and each re-takes the counts from the file. `E278` adds no arm
(`E278` SPEC `:207`). FIX: `E291` edits `arity.sh` at `:16-17`, `:418` and `:424` in place, which
§2's table had as no edit; those lines are text-disjoint from the two count lines and both
elements keep the line count. Any order ends at 51 and 52, now stated under the table.

**Routes.** Three sites construct a `DataDecl` (`lib/surface/parse.chiral:791`, `:1457`;
`lib/lowering/upper/closconv-driver.chiral:258`), and two add one to the signature
(`loader.chiral:751`, `:769`), each followed by `check-dctors`. The `data` head reaches the one
group per blob in both loaders, so `.port`, `.prog`, mutual and record-shaped data are one route
with rows R-q9, R-q11, R-l1, R-e0; the `record` head is refused (R-k1); `porttype` is A-pt1;
`$clo` is unjudged and unwritable. Other gates' needles on the moved lines: `git grep` over
`tools/` and `prog/gate-*.chiral` for the moved loader texts finds none, and `arity.sh:567` keeps
its line.
