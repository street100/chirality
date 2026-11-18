---
element: E271
slug: refine-empty
title: **An uninhabitable refinement is refused where it is written**
design: arcs/parts/checker-core-CK34.md
status: audited
updated: 2026-11-18
---

# E271 SPEC: **An uninhabitable refinement is refused where it is written**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK34.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a written refinement `(refine I64 a…)` whose base and operands
  `check-refine` accepts is refused at load as `jg-refine-empty`, rendered
  `load: refinement holds no value`, when the `Constraint` its atoms fold to from `c-top`
  is empty by `is-empty`. It is refused at every place a type is written, since all ten
  reach `infer`'s `t-refine` arm. `tools/test/samples/punch/reject_uninhabitable_refinement.prog`
  moves into Phase 12's reject group under a `; want:` line, and a new native Phase 69
  refuses it and three more empty forms, admits two controls, and runs three compiler
  mutants. An empty constraint that narrowing derives in a guarded branch keeps entailing
  everything.
- **Chosen shape:** Shape A, refuse at formation, in `check-refine`'s success arm (design
  §4, §5). The tree settled it: Shape B contradicts `E9`'s decision 3
  (`docs/elements/specs/E09-refinement-SPEC.md:75`), and Shape C reaches a subset of A's
  sites.
- **Non-goals:**
  - `entails`, `satisfies`, `narrow-side` and `is-empty` itself are unchanged.
  - The wrap at the I64 extremes (PRB-17) and `reject_refine_lt_int_min.prog` stay
    `checker-core/CK10`'s (`E9`). That fixture stays in `punch/` with its `gtf-ka` row.
  - Emptiness reached by instantiation, through symbolic atoms or by narrowing is
    outside the rule (design §5, questions 5 and 6).
  - PRB-140, the hole at a floor, is `checker-core/CK10`'s and is not planned here.

## 2. What the code forces

Every `lib/` file below carries no working-tree edit at this run's start (the session's
`git status` lists none of `kernel.chiral`, `diag.chiral`, `refine.chiral`,
`loader.chiral`), and neither do `tools/test/arity.sh`, `tools/test/test-floor.sh` or
`prog/gate-test-floor.chiral`. Read 2026-11-07 at `24b3d8d0`; ⚑ every citation below re-taken
2026-11-18 at `1e4fa624`, in a worktree of HEAD where none of these files carries an edit.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/typing/kernel.chiral:1806-1818`, the success arm at `:1815` | `check-refine` keeps `check-ratoms`'s answer and asks `is-empty` of the fold on `tc-ok` | `:1815` reads `(true  (check-ratoms sig c atoms))`, a tail call whose `TcR` can be cased in place | agrees |
| `fold-atoms`, `:1754-1764` | the fold runs over the judged atoms | ⚑ this read "skips an operand" until 2026-11-18: since `E279` the fold answers `(Maybe Constraint)` (declared `:560`) and is `none` on an operand that is neither a literal nor a bare variable (`:1762-1764`); `check-ratoms` refuses exactly those (`:1828-1830`) | constrains: the fold runs after `check-ratoms` answers `tc-ok`, where it is always `some`; its `none` arm is unreachable there and answers that `tc-ok` |
| `is-empty`, `c-top`, `fold-atoms` in scope at `:1806` | callable from `check-refine` | `(import "typing/refine")` at `:18` brings `is-empty` and `c-top`; `c-top` is already read at `:793`, where `eval-term`'s `t-refine` arm cases the same `Maybe`; `fold-atoms` is declared at `:560` and defined at `:1754` | agrees; no new top-level name |
| the relay from formation to the loader | every place a type is written relays the refusal | `load-def` (`lib/module/loader.chiral:395-396`), `load-extern` (`:647-648`) and `check-dfields` (`:703-704`) pass `m` on unchanged, and so do `infer-pi` (`kernel.chiral:1153-1154`) and `infer-pi2` (`:1174-1175`); `dg-msg`'s `r-judged` arm renders `dg-judg-msg` (`lib/typing/diag.chiral:357`) | agrees: R1 to R4 each read the arm's own text |
| the `Judg` sum, `lib/typing/diag.chiral:100-119`, and `dg-judg-msg`, `:457-510` | one arm and one message line | `dg-judg-msg` cases every arm, so a new arm without its line breaks the renderer. Line `:119`'s text is Phase 24's M7 needle (`tools/test/arity.sh:568`) | constrains: the arm goes on a line of its own after `:109`, as `E279`'s `(jg-refine-opnd-bind)` does, and `:119` stays byte-identical |
| Phase 24's arm count, `tools/test/arity.sh:549-550`, and M7's, `:562-577` | none named | G7 asserts `Judg` has exactly 50 arms and M7 reads 51 with one arm put back (⚑ 46 and 47 until 2026-11-18: `E276` added two, `E277` and `E279` one each) | constrains: both move by one in the step that adds the arm. `E270` (specced, unbuilt) adds `jg-entry-type` and `E262` (audited, unbuilt) takes five arms out (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:76`), so the base count is re-taken at step 0. The arm's subject is `subj-none`: `G3_WANT` (`:265`) and M10 count `Subject` arms, which `E269` moves and this element does not |
| narrowing, `narrow-side`, `kernel.chiral:1934-1942` | its `v-refine` is built outside `check-refine` | the constructor at `:1940-1941` builds the value directly; no `t-refine` is formed | agrees: A2 holds by the vacuous answer |
| Phase 12's selectors, `tools/test/test-floor.sh:108-111`, and its judge, `prog/gate-test-floor.chiral` | design question 7 left the home open | the reject group is every `*_reject_*.prog` under `tools/test/samples/`, found by `find` and so reaching subdirectories (`test-floor.sh:110`); each row is `chirality check` read on exit and needle (`gtf-rej-row`, `prog/gate-test-floor.chiral:371-392`). Phase 12's mutants edit fixture text and never the compiler (the judge's header `:86-99`, `gtf-muts` `:520`). A refused punch row is red, and so is a `KNOWN_ACCEPT` entry whose site is gone (the judge's header `:72-79`) | constrains: Phase 12 takes the refusal fixture by a rename and has no slot for an admit control or a compiler mutant |
| an existing refinement phase | `E9`'s phase, or `CK27`'s `refine-op.sh` | no `run_phase` line in `tools/test/run-tests.sh:152-431` gates `E9`; its one assertion is `jg-refine-unproved` inside `E197`'s Phase 30 (`tools/test/recording.sh:278`). `refine-op.sh` is unbuilt and its row is `designed` (`docs/arcs/checker-core-arc.md:258`); its design writes it as a shell gate (`docs/arcs/parts/checker-core-CK27.md:243`), which `records/author-calls.md:546` strikes | constrains: a new native phase. `E269` (67) and `E270` (68) claim numbers in their SPECs, 70 to 75, 77 and 79 are registered (`E272` to `E284`), and `E274` places its rows in `E262`'s Phase 62, so this one is 69, the first free |
| `tools/test/run-tests.sh` | none named | ⚑ until 2026-11-18 this row read an uncommitted `run_phase 46` as this element's blocker. At `1e4fa624` HEAD's file holds no `run_phase 46`; the main tree's uncommitted hunks (`run_phase 46` for the untracked `peel-index.sh`, and 65, 81 and 90 moved) are another lane's | constrains: the build runs in a worktree of HEAD and its commit pathspecs that worktree's `run-tests.sh` (step 0) |
| Phase 7, `tools/test/run-tests.sh:181-188` | none named | it compiles every `compile-main` root under `lib/` and `prog/` and skips `*_reject_*` by name; nothing under `tools/test/samples/` is in it | agrees: Phase 69's samples and the moved fixture are outside Phase 7 |
| `bin/chirality check` | a refusal reads on exit and stderr | `check` compiles and throws the ELF away (`bin/chirality:11`), so a load refusal is exit 1 with the `load: ` line, as `e170_reject_recv_zero.prog:16` asserts for its sibling arm | agrees |

- **Constraints carried into §3:** the fold after `check-ratoms`, cased on its `Maybe`; the arm on its own line;
  Phase 24's two counts moved in the same commit; Phase 69, with no sample named
  `*_reject_*`; the `run-tests.sh` precondition.
- **The gate is extended past design §6's one mutant.** Design §6 names rows A1 and A2 with
  no mutant to redden them. `records/author-calls.md:549` reads a row with no run mutant as
  gated and unproven, so §4 adds M2, which reddens A2 when the empty left side stops
  entailing (Shape B's reach), and M3, which reddens A1 when the fold over-tightens a
  bound. The rule, the arm, the rows and M1 are design §6's as written.
- **Refusals:** none. The status stays `draft`.
- **Probes**, run by the SPEC audit 2026-11-07 with `(ulimit -s unlimited; ORIG_DIR=<dir>
  bin/chirality check FILE)` on `bin/chirality-bin`, 1,757,560 B, sha256 prefix
  `17a6769dc042e467`, from §4's six sources written afresh: R1 to R4 answer OK at exit 0 and
  compile; A1 and A2 compile and exit 42. The sibling arm `jg-refine-i64`, raised by
  `check-refine` at a `def` domain, a data field and an extern codomain, renders
  `load: scaffold refinements are over I64 only` at exit 1 at all three, the path the new
  arm's text takes. ⚑ Re-run 2026-11-18 at `1e4fa624` on `bin/chirality-bin`, 2,109,816 B,
  sha256 prefix `b86dbacfcf914cd2`, through `tools/contain/contain.sh`: the same nine answers.

### Prior art

Design §2 states it and this run adds nothing to the rule's fork. Liquid Haskell's issue
2410 reports an inferred `False` that "makes all the checks pass", PRB-133's mechanism, and
an explicit `False` against a constant's body refused at compile time (`LHI2410:85`, FD-152
row 21, `records/findings.md:5073`). Ada keeps a null range legal as a slice bound
(`ADARMSLICE:79-81`, FD-40). The gate-home fork is internal: its precedent is `E260`'s move
of a punch fixture into Phase 12 by rename beside a phase of its own
(`docs/elements/specs/E260-closure-linear-SPEC.md:350-355`). FD-164 (`records/findings.md:5338`)
pins the three: Liquid Haskell, Ada (RM 3.5, GNAT warning the site) and F* each accept
the uninhabitable refinement as a vacuous type; none refuses where it is written.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 touches no
> emission, so its promotion should converge at `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char.

**The check census**, used at step 1: every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/`, less symlinks, through `bin/chirality check`, under the
promoted binary at the base and under the candidate after (`CHIRALITY_COMPILE`). A root's
record is its exit and its first diagnostic line. Every record agrees except the one mover,
the fixture, compared at its old path under the old binary against its new path under the
new. Any other mover stops the build and is reported with its first diagnostic: the
design's census found no other empty written refinement (design §2, *The census*; audit
§7). No byte census is taken: lowering is untouched, so a root that loads under both
binaries lowers through the same code.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - The build runs in a worktree of HEAD, whose `run-tests.sh` carries no uncommitted line;
    the commit pathspecs it whole. ⚑ Until 2026-11-18 this step stopped on the main tree's
    uncommitted `run_phase 46`, another lane's hunk, which never enters this commit.
  - If `E269` has landed, re-take by needle every `kernel.chiral`, `diag.chiral` and
    `arity.sh` line below: it adds lines in `check-case` above `check-refine`, one `Subject`
    line above `Judg`, rows in tables above `dg-judg-msg`, and edits `arity.sh` above G7.
    If `E322` has landed, or lands while this build is in flight, the build is re-run on
    HEAD: it touches lowering alone, and moves `check` records only by its own movers,
    which the base census taken on that HEAD absorbs; its `run_phase 122` line is re-read.
  - Phase 69 is still free: no `run_phase 69` in `run-tests.sh` and none claimed in
    `docs/elements/specs/`. If it is taken, use the next free number and say so.
  - Re-take `Judg`'s count with `arity.sh`'s `judg_arms` over `lib/typing/diag.chiral`:
    50 at `1e4fa624` (⚑ 46 at `24b3d8d0`), one more if `E270` has landed, five fewer if
    `E262` has; `E269` and `E322` add none. Step 1 writes that number plus one.
  - Re-take the census: no `(refine …)` form under `lib/`, `prog/` or `tools/test/samples/`
    whose constant atoms fold empty, other than the fixture at
    `punch/reject_uninhabitable_refinement.prog:4`. This also settles the audit's residue R2,
    the count differing by one form.
  - Phase 12 is green with the fixture `known-accept` at `prog/gate-test-floor.chiral:303`,
    one of six `gtf-ka` rows closed by nine parentheses at `:306` (⚑ `:235`, nine rows and
    `:238` until 2026-11-18; `E7` took two, `E260` one). If `E269` has landed, its
    two PRB-130 rows (`:304-305`) are gone: this row stays at `:303`, one of four, closed by
    seven at `:304`;
    `tools/test/samples/e271_reject_uninhabitable_refinement.prog` and
    `tools/test/samples/e271/` do not exist.
  - Write §4's six row sources in the scratchpad and run them on the base binary: R1 to R4
    answer OK and A1 and A2 compile, run and exit 42.
  - Save the `gate-check` baseline at the base commit.
- **Size:** 0 lines.

### Step 1: the rule, the arm, Phase 69, Phase 12's move
- **Targets and change:**
  - `lib/typing/kernel.chiral`, `check-refine`'s success arm at `:1815`, becomes:
    ```
    (true  (case (check-ratoms sig c atoms)
             ((tc-err m) (tc-err m))
             ((tc-ok rt ru)
               (case (fold-atoms (env-of c) c-top atoms)
                 (none (tc-ok rt ru))
                 ((some fc) (case (is-empty fc)
                   (true  (tc-err (r-judged (subj-none) (jg-refine-empty))))
                   (false (tc-ok rt ru))))))))
    ```
    The `tc-ok` returned is `check-ratoms`'s own, so the type and usage stay
    `(v-type 0)` and `uzero`. The `none` arm is unreachable after `tc-ok` (§2) and leaves
    `none` to `eval-term`'s reader (`:793`). The needle `(is-empty fc)` occurs once in the
    file, for M1. ⚑ Until 2026-11-18 this read `(is-empty (fold-atoms …))`, which no longer
    types since `E279` made the fold a `Maybe`.
  - `lib/typing/diag.chiral`: `(jg-refine-empty)` on a new line after `:109`, inside the
    `Judg` sum, and `((jg-refine-empty)      "refinement holds no value")` after `:484` in
    `dg-judg-msg`. `:119` is untouched.
  - `tools/test/arity.sh`: G7's count at `:549-550` to step 0's number plus one, its text
    naming `E271`'s `jg-refine-empty`; M7's expected count at `:572` and its `ok` text at
    `:573` up by one.
  - Phase 12's move: `tools/test/samples/punch/reject_uninhabitable_refinement.prog` moves
    to `tools/test/samples/e271_reject_uninhabitable_refinement.prog`, inside the reject
    glob and outside the punch one (`tools/test/test-floor.sh:110-111`), gaining two header
    lines above its imports: `; E271: an empty written refinement is refused where it is
    written (PRB-133).` and ``; want: exit 1, `load: refinement holds no value` ``. Its
    `KNOWN_ACCEPT` row, `prog/gate-test-floor.chiral:303`, goes, and one closing parenthesis
    leaves the list's last line, `:306` (`:304` after `E269`). `punch/README.md` lists no
    entry for it. `reject_refine_lt_int_min.prog` and its row at `:300` stay.
  - Phase 69: `prog/gate-refine-empty.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral` after `prog/gate-linear-record.chiral`, its entry
    `gate-refine-empty-main`, its header listing §4's rows and mutants;
    `tools/test/refine-empty.sh`, new, its front end after `tools/test/linear-record.sh`,
    with `mutant` taking the module it edits; the five samples
    `tools/test/samples/e271/r2_inverted.chiral`, `r3_field.chiral`, `r4_extern.chiral`,
    `a1_one_point.chiral`, `a2_narrowed.chiral`, none named `*_reject_*`.
    `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 69 "an uninhabitable refinement refused where it is written (E271)" refine-empty.sh`.
    `registration.sh` reads the new script, and a move of its reach census is recorded
    with `--record`.
- **This is the one build step, and every piece rides in it.** The promotion that refuses
  the fixture reddens its `KNOWN_ACCEPT` row (`prog/gate-test-floor.chiral:72-75`), the arm
  moves Phase 24's count, and Phase 69's R rows are red before the rule, so a split leaves
  the suite red between two commits.
- **Check:** promotion, `C1 == C2`. The check census agrees on every root but the fixture.
  Phase 69 green with M0 to M3 pinned; Phase 12 green with the moved fixture refused on its
  `; want:` line and one `KNOWN_ACCEPT` row fewer than step 0 read (five at `1e4fa624`, three
  after `E269`); Phase 24 at the new count with M7 one above it; Phase 13 green (G6 reads
  the new arm defined once); Phase 30 green (`jg-refine-unproved` unmoved); Phase 58's
  corpus unmoved, since no recorded blob's closure holds `typing/kernel` or `typing/diag`;
  the registration witness green; every other phase as the step 0 baseline.
- **Size:** M. Compiler source about 11 lines in 2 files (`kernel` 8 with the `Maybe` case, `diag` 2 plus the
  message); `arity.sh` 4 text edits; the fixture moved with 2 lines; about 110 lines of
  judge, 70 of front end and 25 over five samples. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:524` to `built`, Phase 69 named, its check rewritten
  to §4's rows and mutants; the roster row `checker-core/CK34`
  (`docs/arcs/checker-core-arc.md:234`) to `built`; `docs/definitions/status-ledger.md:231`,
  the refinement row, naming the refusal of an empty written refinement; PRB-133's `state:`
  and `evidence:` lines (`records/lenses/problems.md:1864`, `:1871`), edited in place with
  no line added, the evidence repointed to the moved fixture and Phase 69; a row appended at
  the end of `records/checker-core.md` with the check census's counts and the three
  mutants' red sets. PRB-17 is not edited.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 11 lines over 2
files, against design §6's 2 files and about 8 lines; the gate about 205 lines against
§6's 40 to 60, the difference being the front end, the judge's mutant machinery and two
mutants §6 did not name.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0. Phase 12 green with the fixture
  `known-accept`; Phase 24 at step 0's count; `tools/test/refine-empty.sh` and
  `prog/gate-refine-empty.chiral` absent.
- **Expected:** Phase 69 green on one line, every row `ok`, every mutant's red set as
  pinned. Phase 12 green with `e271_reject_uninhabitable_refinement.prog` in its reject
  group on its `; want:` line and `reject_refine_lt_int_min.prog` still `known-accept`
  under PRB-17. Phase 24 at step 0's count plus one, M7 one above. Every other phase as the
  baseline.
- **Named phase:** 69,
  `run_phase 69 "an uninhabitable refinement refused where it is written (E271)" refine-empty.sh`.
- **Form:** every verdict is a row of `prog/gate-refine-empty.chiral`, built by
  `judge_build` with the promoted binary and run as the front end's last command
  (`records/author-calls.md:545`, `:546`). Its import closure holds none of `typing/kernel`,
  `typing/refine` and `typing/diag`. The front end resolves each sample into a blob over
  `lib:prog` and appends `(def compile-main (=> I64 I64) (lam (n) 0))` to R2, R3 and R4;
  R1 is the moved fixture, which holds its own `compile-main` and is not appended (a second
  one fails `duplicate label`, `tools/test/linear-record.sh:14-16`). It builds the mutant
  compilers and hands the judge their paths as lines. The judge compiles each blob with each
  compiler as a child through `gj-run` and reads exit and stderr, or runs the ELF and reads
  its exit. A refused row holds its defs off `compile-main`'s reach, so a mutant that loses
  the refusal turns it into `compiled`. The samples import `prelude/prelude` alone; R1
  imports `ports/stdio` as the fixture does. `p` below is
  `(def p (=> (refine I64 (> 0)) I64) (lam (x) x))`.

| row | form | verdict |
|---|---|---|
| R1 | `tools/test/samples/e271_reject_uninhabitable_refinement.prog`, `q`'s domain `(>= 0) (<= 0) (<> 0)`, `[0,0]` minus `0`, a Pi domain in a `def` type | refused, exit 1, stderr holds `load: refinement holds no value` |
| R2 | `r2_inverted.chiral`: `p`; `(def q (=> (refine I64 (> 5) (< 3)) I64) (lam (x) (p x)))`, `[6,2]` | refused, the same text |
| R3 | `r3_field.chiral`: `(data B () (mk-b (f (refine I64 (> 5) (< 3)))))`, a data field | refused, the same text, through `check-dfields` (`lib/module/loader.chiral:703`) |
| R4 | `r4_extern.chiral`: `p`; `(extern e (-> I64 (refine I64 (> 5) (< 3))))`; `(def r4 (=> I64 I64) (lam (n) (p (e n))))`, an extern's codomain | refused, the same text, through `load-extern` (`:647`) |
| A1 | `a1_one_point.chiral`: `(def p0 (=> (refine I64 (>= 0)) I64) (lam (x) (+ x 41)))`; `(def q (=> (refine I64 (>= 0) (<= 1) (<> 0)) I64) (lam (x) (p0 x)))`; `(def compile-main (=> I64 I64) (lam (n) (q 1)))`, `{1}`, one hole away from R1 | compiles, runs, exits 42 |
| A2 | `a2_narrowed.chiral`: `p`; `(def a2 (=> (refine I64 (>= 0)) I64) (lam (x) (case (<i x 0) ((true) (p x)) ((false) 42))))`; `(def compile-main (=> I64 I64) (lam (n) (a2 3)))`, the true branch narrowed to `[0,-1]` | compiles, runs, exits 42 (the vacuous answer, `lib/typing/refine.chiral:97-98`) |

**The mutants.** Each is a literal patch to one module of a scratch `lib/`, refused unless
its needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`), and each
is a compiler built from `prog/compiler.prog` over that `lib/` and run over every row. A
refused edit hands in the base source as its own, which the judge reads red. The judge
asserts each mutant's source differs from the base, runs M0 green on every row, and pins
each mutant's FULL red set. The first green run records each set; a recorded set that
differs from the prediction below is reported with each row's cause before it is pinned. A
mutant whose red set is empty fails the phase.

| mutant | module | patch | predicted red set |
|---|---|---|---|
| M0 | none | a compiler built by M1's path over an unedited scratch `lib/` | empty |
| M1 | `typing/kernel.chiral` | `(is-empty fc)` becomes `false` (⚑ the needle until 2026-11-18 was the pre-`E279` fold): the rule disabled | R1 to R4: each compiles. Measured on the base binary, which lacks the rule: all four `chirality compile` at exit 0, R4's extern unreached |
| M2 | `typing/refine.chiral` | `(case (is-empty c1)` becomes `(case false` in `entails` (`:97`): an empty left side no longer entails | A2: refused, `load: cannot prove refinement`, since `[0,-1]` does not reach `(> 0)` by `lo-ok`. This is Shape B's reach, so A2 holds the design's exclusion of B |
| M3 | `typing/refine.chiral` | `(some (min-hi hi k))` becomes `(some (min-hi hi (- k 1)))` in `c-atom`'s `s-le` arm (`:119`): the fold over-tightens a ceiling | A1: refused, `load: refinement holds no value`, since `(<= 1)` folds to `[0,0]` minus `0`. R1 stays refused at `[0,-1]` |

- **Done when:** Phase 69 is green with M0 to M3 pinned and each red set as predicted or
  reported; Phase 12 reads the moved fixture refused on its `; want:` line with one
  `KNOWN_ACCEPT` row fewer than step 0 read; Phase 24 reads step 0's count plus one; the registration witness is
  green; the check census agrees on every root but the fixture; and the suite otherwise
  matches the step 0 baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - PRB-17's wrap at the I64 extremes and `punch/reject_refine_lt_int_min.prog`, with its
    `gtf-ka` row at `prog/gate-test-floor.chiral:300`: `checker-core/CK10` (`E9`). If `CK10`
    folds an out-of-range bound to an empty constraint, this rule refuses both PRB-17 forms
    with no further site (design §5, question 4), and that fixture moves as this one does.
  - PRB-140, the hole at a floor or ceiling: `checker-core/CK10`.
  - Symbolic emptiness, `(> n) (< n)`: outside this row (design §5, question 6).
    `lib/typing/refine.chiral:7` names `E41` for inter-variable arithmetic, while the
    catalog's `E41` row reads region types (`docs/elements/catalog.md:171`); the mismatch is
    a `doc-audit`'s.
  - The extern's refined result, including the empty type an instantiation collapses to:
    E-F8, no element's (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:322-326`),
    the neighbour PRB-132 names.
- **Follow-on:** `checker-core/CK19` reads the new arm into requirement 1's denominator;
  `checker-core/CK26`'s per-arm rule mutant is M1 for this arm; `checker-core/CK27`
  (`designed`) is the other refinement-formation row; `E270` (specced) and `E262` (audited)
  also move Phase 24's count, and `E269` (audited) the `gtf-ka` list, as `E260` (built, `2409f649`) did.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK34]], `E9`, `E10`,
  `E260`, `checker-core/CK10`, `records/lenses/problems.md` PRB-17, PRB-132, PRB-133,
  PRB-140, [[records/findings]] FD-152, FD-40.
