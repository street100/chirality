---
element: E398
slug: default-only-case-lowers-default
title: **A default-only case lowers to its default**
design: arcs/parts/lowering-and-emit-LE89.md
status: audited
updated: 2026-11-22
---

# E398 SPEC: **A default-only case lowers to its default**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE89.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `68b95881`, 2026-11-22. `git status --short lib/ prog/compiler.prog bin/` was
empty. Since the design's base `d1de68cc`, `lib/` moved only by `E339`'s promotion
(`3e3f3f2c`: `sys.chiral`, `crossing-wraps.chiral`, the manifest, `sock.port`), so every
`lower.chiral` line the design cites stands, and `bin/chirality-bin` is now 2,232,703 B, not the
design's 2,183,551 B. The design's §6 marked the row `direct`; this SPEC was dispatched anyway,
and §2 records what the live code forced that a `direct` build would have missed.

Every build and probe for this SPEC ran on shredtower through `tools/contain/remote.sh -c HEAD`
(`tools/contain/remote.sh:6-8`: builds do not run on the VM), three runs, peak 656 MB under a
3072 MB cap. Sources, the variant generators, the per-fixture logs and each run's stdout are in
`records/probes/session-5ac3cc62-e398-spec.tar.xz` (`e398-spec/`, its `README.txt` maps it); no
ELF is archived. The bundle came from `tools/pack/pack.py E398 --spec --start --no-index`, which
left the roster row alone (owed: `lowering-and-emit/LE89` to `specced`).

## 1. Deliverable

- **After this runs:** a `case` the kernel accepted, with a default and no constructor arm,
  whose scrutinee the lowering types as the word, lowers to its scrutinee's instructions and then
  its default in `expr-case` and `tail-case`, where today both refuse it `case on non-data`
  (`lib/lowering/upper/lower.chiral:365`, `:414`); the case with an arm and the case with neither
  arm nor default still refuse with that text.
- **Chosen shape:** the arm in both walkers, `direct` (design §5, decision 1): the default
  lowered in the enclosing environment with no binder, after the scrutinee's instructions
  (decision 2), at the default's own type when nothing is expected (decision 4). §2 adds one
  helper so each site keeps a single refusal producer; the shape is unchanged.
- **Prior art:** carried from the design's §Prior art. GHC's Core `case` with only a `DEFAULT`
  alternative still evaluates its scrutinee; no `FD` row pins it (queries `case elimination`,
  `DEFAULT`, `case-of-known` over `records/findings.md`, rerun here: no row), so it stays owed to a
  `research` run, and the call rests on the kernel's own rule (`lib/typing/kernel.chiral:1748-1770`:
  `finish-case`, `case-with-default`, `finish-join` add the scrutinee's usage to the default's).
- **Non-goals:**
  - A default-only case on data (design decision 3): it lowers today through `outline`, and its
    bytes stay (`w10`, R9).
  - The with-arm case at the same sites over a type the front dropped (`LE87`'s `b1`): the
    cascade of `LE80` and `LE85`, carried by `E388`'s records.
  - Giving the lowering the kernel's scrutinee type (design §3).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lower.chiral:357-365`, `expr-case` | the `_` arm of `case-sty`'s answer can hold the new arm; `src`, `sty`, `instrs2`, `st2`, `arms`, `dflt`, `expected` are in scope | all seven are bound at `:357` and `:363`; `exty` (`:360`) is the word fallback and the arm passes `expected`, not `exty`, per decision 4 | agrees |
| `lower.chiral:403-414`, `tail-case` | the same, with `tail`'s argument order | `tail` is `(ce env core expected instrs st)` (`:282`, `:390`); the design's call `(tail ce env d expected instrs2 st2)` matches | agrees |
| `lower.chiral:183-191`, `case-sty` | answers the word only when there is no arm | it answers `sty` unchanged both with no arm (`:187`) and when the first arm's constructor is in no kept data type (`:190-191`, `ctor-data` none) | constrains: the arm must test `arms` itself, which the design's diff did; carried |
| the refusal producers at `:365`, `:414` | the design's diff (`sb/le89.diff`) writes `"case on non-data"` twice per site, once for no default and once for an arm | `E388`'s SPEC replaces each site's one producer with `(case-why arms)` (`docs/elements/specs/E388-every-skip-seen-every-compiler-SPEC.md:155`), and `E367`'s SPEC counts twenty originating sites by their producers (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:445-450`) | constrains: a helper `armless-dflt arms dflt` answers the default to lower or `none`, so each site keeps one producer and both counts hold; measured, the same results as the design's diff (archive `out/` against `out2/`) |
| the refusal `armless-dflt` keeps, its `none` | design §5: with no arm and no default the kernel has refused, so the refusal is unreachable | `none` is reached two ways. No arm and no default: no producer makes one, since `term->ncore` maps a kernel `t-case` one to one (`lib/lowering/compile-front.chiral:171-173`) after `finish-case` refused it (`lib/typing/kernel.chiral:1755-1758`, `:1770`), and the only compiler-made case, `probe-arms`'s, carries one arm (`lib/lowering/compile-back.chiral:395`): an internal error. An arm whose constructor no kept data type declares: reached by an accepted program, `LE87`'s `b1` (`f` loads and refuses, `docs/arcs/parts/lowering-and-emit-LE87.md:105`, `:131`) and `x1` here, `b1` with a default, where `datas->n-k` (`lib/lowering/compile-front.chiral:391-396`) dropped `DD` for its `Cap` field | constrains: the refusal stays, and it is a lowering gap with an owner in this lane, not a refusal kept. The with-arm route is the dropped-type cascade of `LE80` (`E383`) and `LE85` (`E389`), both specced (`docs/arcs/lowering-and-emit-arc.md:721`, `:726`); once they build, `DD` is kept, `case-sty` recovers it, and `none` is an internal error alone, `E388`'s fault. Lowering the default there instead discards the arms: under mutant MA, `x1`'s `f` would lower to its default with the `d1` arm gone (`h1`'s `L2`, `L5` read `ok`) |
| the name `armless-dflt` | none | `grep -rn armless lib prog` finds only `harmless`, in six comments (two in `lib/`, four in `prog/`) | agrees |
| `lower.chiral:428-431`, `tail-default` | the default binds nothing and lowers in the enclosing environment | it lowers `d` in `env` with no binder; the data path passes `drop-last-env senv` (`:382`, `:384`), the environment without the scrutinee | agrees; `w12` and `w13` pin it (mutant MB) |
| observing the arms guard from a source program | a fixture can reach a with-arm word case from `compile-main` | any program reaching one carries a type the front dropped, and producing a value of it is skipped first: `x1` refuses `compile-main <- mk: ... con: unknown data` under the base, under this element and under mutant MA alike (archive `out2/x1.MA.log`, `remote-x1-ma.log`) | constrains: the guard is pinned in process, `h1` calling `compile-fn` over hand `LCore` with no data type in scope, built over each scratch `lib/` (the `build_raw LIBDIR` idiom, `tools/test/tal-check.sh:334-342`). `compile-fn` is the shipped entry, the one `lower-pool` calls for every def (`lib/lowering/compile-back.chiral:267`), so `h1` runs the shipped walkers; only the input is hand-made, `(cenv nil nil nil nil)` for `lower-pool`'s `(cenv prims fnsigs datas lits)` and `LCore` for `ncore->core`'s. Its `L2`/`L5` input, a word scrutinee and an arm whose constructor no kept type declares, is what the front hands `b1`'s and `x1`'s `f`; `L3`/`L6` is the input no producer makes |
| the scrutinee's instructions at each site | one mutant, the scrutinee dropped, reddens `w7` | `w7` reaches `tail-case` only; with the scrutinee dropped in `expr-case` alone, `w6` still exits 7 (archive `out/w6.ME.log`) | constrains: an effectful fixture per site, `w11` for `expr-case`, and a mutant per site, ME and MT |
| `E384`'s edit to the same file | no shared file (design §Order) | `E384`'s SPEC edits `lower.chiral:329`, `expr-app`'s head (`docs/elements/specs/E384-every-arrow-typed-head-applies-SPEC.md:283`); its `$applyn<n>` armless cases take the `tt-data` arm and never reach `:414` (`:74`) | constrains the order, either way: no shared hunk, and neither edit moves the other's fixtures (`E384`'s strip acts on an annotated application head, which no fixture here writes: `w5`'s `the` wraps a scrutinee; this arm acts on a word scrutinee, which `E384`'s cases never are), so the two build in any order, in parallel if wanted, and land one at a time; whichever lands second is rebuilt and its suite re-run on HEAD before it lands (`records/author-calls.md:828`, ruled (a)), its edits placed by needle |

- **Constraints carried into §3:** the helper `armless-dflt` after `case-sty`; the arm tests
  `arms` through it; the in-process fixture `h1` for the guard; `w11`, `w12`, `w13` beside the
  design's fixtures; either order with `E384`, landing serial with the re-run on HEAD; the
  `E388`-first branch of step 1.
- **Refusals:** none.

**Measured at `68b95881`** (archive `out/`, `remote.log`). The compiler built from the scratch
`lib/` with step 1's diff reaches C1 == C2 at 2,232,703 B, the base's size; `C0`, built by
`bin/chirality-bin` from HEAD's blob, equals `bin/chirality-bin`. Under it `w1`, `w2`, `w5`,
`w6`, `w12`, `w13` exit 7, `w7` and `w11` print `s` once and exit 7, and `w1`'s and `w5`'s ELFs
are byte-identical to the base compiler's ELF for `w8`, the hand-lowered form. `w8`, `w9`, `w10`
are byte-identical to the base compiler's output. `h1` prints `L1 ok`, `L4 ok` and `skip case on
non-data` for `L2`, `L3`, `L5`, `L6`; under the base every row skips. Every mutant of §4 was built
and run, and its red set is the one §4 pins.

## 3. Change plan (ordered, commit-sized)

Steps 1 to 3 are one source change built once. Every build and every run goes to shredtower
through `tools/contain/remote.sh` (`-w` for the uncommitted working tree, `-o` for each log
brought back), never the VM. Scratch for the build run is a subfolder of its own.

### Step 0: preconditions and the baseline
- **Target:** none in the tree.
- **Change:** (a) build on HEAD, beside any other build in flight; landing to
  `bin/chirality-bin` is one at a time, and if another promotion (`E384`, or any build touching
  `lib/lowering/upper/lower.chiral`) lands first, this build is rebuilt and its suite re-run on
  the new HEAD before it lands (`records/author-calls.md:828`, ruled (a)). Either order with
  `E384` works (§2). (b) Read `E388`'s state: built or not picks step 1's
  branch. (c) Read `E323`, `E390` and `E387`, which edit other hunks of `lower.chiral`
  (`:292-305`, `:319`, `:473`, `:304`); a landed one moves this SPEC's line numbers, so step 1
  places its edits by needle. (d) On the base binary, re-run the archive's `out/run.sh`
  fixtures and `h1`: R1 to R8 refuse `case on non-data` and `h1` skips every row; anything else
  is new information for a `revisit`. (e) Save the suite baseline the way `gate-check` does, and
  record `bin/chirality-bin`'s hash and the base's ELFs for `w8`, `w9`, `w10`. (f) Read the last
  promotion commit (`3e3f3f2c` at this reading) for the re-pins a promotion owes. Logs and sources
  only go to `records/probes/session-<id>-e398-build.tar.xz`.
- **Size:** S (no source).

### Step 1: the helper and the two arms
- **Target:** `lib/lowering/upper/lower.chiral`: after `case-sty` (`:183-191`), `expr-case`'s
  `_` arm (`:365`), `tail-case`'s `_` arm (`:414`).
- **Change, `E388` unbuilt (the preferred order):** after `case-sty`, a comment and
  `(def armless-dflt (-> (List LCArm) (Maybe LCore) (Maybe LCore)) (lam (arms dflt) (case arms (nil dflt) (_ (none)))))`.
  `expr-case`'s `(_ (er-skip "case on non-data"))` becomes
  `(_ (case (armless-dflt arms dflt) ((some d) (expr ce env d instrs2 expected st2)) (none (er-skip "case on non-data"))))`,
  and `tail-case`'s `(_ (tr-skip "case on non-data"))` becomes
  `(_ (case (armless-dflt arms dflt) ((some d) (tail ce env d expected instrs2 st2)) (none (tr-skip "case on non-data"))))`,
  closing parens adjusted (archive `e398.diff`, 13 lines; the file's parens balance). Each needle
  occurs once at `68b95881`.
- **Change, `E388` built first:** the two arms as above around whatever producer `E388` left
  (`(case-why arms)`, `E388` SPEC `:155`). This commit then carries what `E388`'s SPEC hands it
  (`:161-170`): `wd-case-nodata` and its `lwhy-text` arm deleted from `lib/lowering/lwhy.chiral`;
  `case-why`'s nil arm, reached now only with no default, which the kernel refuses
  (`jg-nonexhaustive`, `jg-empty-case`, design §5), answers a new `LFault` constructor
  `wf-case-empty` with the text unchanged, and Phase 184's R5 gains its hand-`LCore` row; Phase
  184's R8 flips to "compiles and exits 7" and mutant MD retires; `h1`'s `h-show` renders
  `(lwhy-text why)`.
- **Size:** S (13 lines; about 30 more on the `E388`-first branch).

### Step 2: build to agreement
- **Target:** none in the tree; scratch on shredtower.
- **Change:** the build rule (`docs/definitions/working-discipline.md:19-52`): the blob from
  `lib:prog` over `prog/compiler.prog`, `C1` from `bin/chirality-bin`, `C2` from `C1`, a
  non-empty check before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`.
  Emission is untouched and no compiler source writes the form, so C1 == C2 is expected, as
  measured. Then, with the converged compiler: the step 0 fixtures read §4's expected column,
  `w8`, `w9`, `w10` are byte-identical to step 0's base ELFs, and `w1`'s and `w5`'s ELFs equal
  `w8`'s.
- **Size:** S (no source).

### Step 3: Phase 193 and its fixtures
- **Target:** new `tools/test/samples/e398/` (`w1`, `w2`, `w5` to `w13` as `.prog`,
  and `h1.prog`, the archive's `out/fx/` verbatim); new
  `tools/test/default-only-case.sh`; new `prog/gate-default-only-case.chiral`, its entry
  `gate-default-only-case-main`; `tools/test/run-tests.sh`, one `run_phase 193` line.
- **Change:** the front end resolves each `w` fixture and compiles it with `$CC`, builds `h1`
  with the promoted binary over `lib/`, builds each mutant of §4 with `tools/test/mutant.sh`'s
  `mutant_build` (`:130`) over a scratch `lib/` with one needle edit refused unless it matches
  once (`tools/test/default-arm.sh`'s `edit`), builds `h1` over that same scratch `lib/`, and
  hands every path to the judge on stdin as lines, the `tools/test/default-arm.sh` form. The judge
  runs each row as a child under its own deadline and pins each mutant's whole red set. Phase 193
  is free: no `Phase 19[1-9]` appears in `tools/test/run-tests.sh`, `.planning/`, `docs/` or
  `records/` at `68b95881`; `E406`'s SPEC holds 190 and `E392`'s took 191
  (`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:78`). Step 0 re-checks.
- **Size:** M (fixtures about 75 lines, front end about 90, judge about 150).

### Step 4: promote and run the suite
- **Target:** `bin/chirality-bin`, and the re-pins step 0 (f) lists.
- **Change:** promote the converged compiler; apply the re-pins a promotion owes; run the whole
  suite once on shredtower through `remote.sh -w`, beside step 0's baseline.
- **Size:** S.

### Step 5: landing records
- **Target:** `docs/elements/ledger.md`, `docs/elements/catalog.md`, the `LE89` roster row,
  `docs/arcs/parts/lowering-and-emit-LE87.md`'s debt table owner (`:104`).
- **Change:** `E398` built with its phase and commit; `LE89` built; the no-arm debt at
  `lower.chiral:365` and `:414` closed, the with-arm cascade's owner moved to `LE80` and `LE85`
  (design §Order). Each edit through the arc's own writer, never by this SPEC.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** at `68b95881`, on `bin/chirality-bin`: `w1`, `w2`, `w5`, `w6`, `w12`, `w13`
  refuse `compile-main <- f: extern does not lower: case on non-data`; `w7` and `w11` refuse
  `compile-main: extern does not lower: case on non-data`; `w8`, `w9` exit 7; `w10` prints `s`
  and exits 7; `h1` prints `skip case on non-data` on all six rows. No Phase 193.
- **Rows:**
  - **R1** `w1` (`LE87`'s `b5`, a nested-case scrutinee, `tail-case`) exits 7, its ELF equal to
    `w8`'s under the same compiler.
  - **R2** `w2` (a scrutinee out of a polymorphic field) exits 7.
  - **R3** `w5` (the scrutinee under `the`) exits 7, its ELF equal to `w8`'s.
  - **R4** `w6` (`w1` as a let's value, `expr-case`) exits 7.
  - **R5** `w7` (an effectful scrutinee, `tail-case`) prints exactly `s` and a newline, exits 7.
  - **R6** `w11` (`w7` as a let's value, `expr-case`) prints exactly `s` and a newline, exits 7.
  - **R7** `w12` (`w2` whose default reads the parameter `k`, `tail-case`) exits 7.
  - **R8** `w13` (`w12` as a let's value, `expr-case`) exits 7.
  - **R9** controls: `w8` and `w9` exit 7, `w10` prints `s` and exits 7.
  - **R10** `h1`, built over the `lib/` under test, prints exactly `L1 ok`, `L2 skip case on
    non-data`, `L3 skip case on non-data`, `L4 ok`, `L5 skip case on non-data`, `L6 skip case on
    non-data`, one per line: `L1`/`L4` no arm with a default (tail, let's value), `L2`/`L5` an arm
    whose constructor no data type holds, with a default, `L3`/`L6` neither.
  - **U1** every other phase's verdict equal to step 0's baseline; `w8`, `w9`, `w10`
    byte-identical to the base's ELFs at promotion (step 2, read once, not a standing row).
- **Expected:** Phase 193 green on the promoted binary, each mutant red at exactly its set.
- **Named phase:** Phase 193, `tools/test/default-only-case.sh`, judged by
  `prog/gate-default-only-case.chiral`.
- **Mutants, each built and run** (measured at `68b95881`, archive `out/`):
  - **M0** an unedited scratch `lib/`: no row red.
  - **ME** `expr-case`'s arm lowers the default after `instrs`, the scrutinee dropped: R6 red
    (no `s`).
  - **MT** `tail-case`'s arm the same: R5 red, and R1, R3 (`w1`'s and `w5`'s ELFs no longer
    `w8`'s).
  - **MA** the guard dropped, `(armless-dflt arms dflt)` to `dflt` at both sites: R10 red (`L2`,
    `L5` read `ok`). No source row can redden it (§2).
  - **MB** the default lowered with the scrutinee bound, `env` to
    `(l-snoc (Pair I64 TalTy) env (pair src sty))` at both sites: R7, R8 red (exit 0).
  - **MRe** `expr-case`'s arm restored to the refusal: R4, R6, R8, R10 (`L4`) red.
  - **MRt** `tail-case`'s arm restored: R1, R2, R3, R5, R7, R10 (`L1`) red.
- **Done when:** the promoted binary passes Phase 193 with M0 green and each mutant red at
  exactly its set, every other phase equals step 0's baseline, and the compiler was generated
  to agreement.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The GHC precedent for a default-only `case` evaluating its scrutinee: unpinned, owed to a
    `research` run (design §Prior art).
  - The with-arm case over a dropped type at the same two sites (`b1`, `x1`), reached by an
    accepted program through `armless-dflt`'s `none`: a lowering gap owned by `LE80` (`E383`)
    and `LE85` (`E389`), both specced, with `E388`'s cascade code until they build (§2).
  - A source-level row for the arms guard: none can exist before `E388` prints a record per
    skipped def; after it, a row of Phase 184 can read `f`'s cascade line for `x1`. Owed to
    `E388`'s SPEC at its next touch.
  - `E367`: no ledger 1 entry clears, since no root writes the form (`INVENTORY.md:89`, 0 / 0);
    its originating-site count holds by §2's helper.
- **Follow-on:** `E388` built after this element adds no `wd-case-nodata`; its `case-why`'s nil
  arm, the no-arm, no-default input no producer makes, answers the fault `wf-case-empty`, the
  end state step 1's `E388`-first branch reaches, so both orders land the same tree (its SPEC
  `:161-170` says each moved code is a new `LFault`; naming `wf-case-empty` and `h1`'s re-render
  through `lwhy-text` are owed to it at its next touch). `E384`, `E323`, `E390`, `E387` share
  the file, build in any order and land one at a time, each re-run on HEAD
  (`records/author-calls.md:828`).
- **Related:** [[arcs/parts/lowering-and-emit-LE89]], [[arcs/parts/lowering-and-emit-LE87]],
  [[arcs/lowering-and-emit-arc]], [[banks/erasure]], `E384`, `E388`, `E367`, `E323`, `E390`,
  `E387`.

## 6. SPEC audit, 2026-11-22

**AUDITED**, no FLAG. Seven FIXes. Read at `9fe77c9b`, where `lib/`, `prog/compiler.prog` and
`bin/` equal `68b95881`. One run on shredtower through `tools/contain/remote.sh -c HEAD`
(peak 655 MB): the SPEC archive's `out/run.sh`, variants and fixtures unchanged, its matrix
identical line for line to the SPEC's `remote.log`, ELF hashes included. Sources and logs, no
ELF, in `records/probes/session-5ac3cc62-e398-audit.tar.xz` (`e398-audit/`).

- **Citation truth.** `lower.chiral:183-191`, `:305`, `:357-365`, `:403-414`, `:428-431`,
  `kernel.chiral:1748-1770`, `E388` SPEC `:155`, `:161-170`, `E367` SPEC `:445-450`, `E384`
  SPEC `:74`, `:283`, `tal-check.sh:334-342`, `mutant.sh:130`, `remote.sh:6-8`, `LE87.md:104`
  hold. HEAD's `lower.chiral` with `e398.diff` applied equals the archive's `var/e398.chiral`;
  the diff leaves the `case on non-data` literals at two and the skip producers at 42. FIX:
  `grep -rn armless` finds six comments (`harmless`), not three.
- **Code-forces honesty.** FIX: §2 had no row for the refusal `armless-dflt` keeps; it now
  splits it. With no arm and no default it is an internal error: `term->ncore` copies the
  kernel's case, which refused it, and `probe-arms`'s case has one arm. With an arm whose data
  type `datas->n-k` dropped it is reached by an accepted program (`b1`, `x1`), a lowering gap in
  this lane owned by `LE80` (`E383`) and `LE85` (`E389`), not a refusal kept; lowering the
  default there would discard the arms, which is what MA does. FIX: §2's `h1` row now states
  that `compile-fn` is the entry `lower-pool` calls (`compile-back.chiral:267`), so `h1` runs
  the shipped walkers with only the input hand-made, and that `L2`/`L5` is the input the front
  hands `x1`'s `f`.
- **Plan sizing.** Unchanged: steps 1 to 3 are one source change built once, under the build
  rule. FIX: the order with `E384` read "after `E384` promotes" in §2, step 0 (a) and §5, under
  the in-flight rule `records/author-calls.md:828` lifted. It now reads either order: no shared
  hunk, neither edit moves the other's fixtures, landing one at a time with the second rebuilt
  and re-run on HEAD. FIX: §5 now names the end state `E388` reaches when it builds second,
  `case-why`'s nil arm the fault `wf-case-empty`, the same as step 1's `E388`-first branch, so
  either order lands one tree.
- **Gate soundness.** Every mutant was built and run, twice (the SPEC's run and this one), and
  each is red at exactly its §4 set: ME `R6`; MT `R1`, `R3`, `R5`; MA `R10` (`L2`, `L5`); MB
  `R7`, `R8`; MRe `R4`, `R6`, `R8`, `R10` (`L4`); MRt `R1`, `R2`, `R3`, `R5`, `R7`, `R10`
  (`L1`). No mutant reddens `R9`, the controls. M0 is the phase's own control and was measured
  as the `e398` row (a C2 equal to its C1). FIX: Phase 193's note said an `E392` run was still
  choosing a number; `E392`'s SPEC took 191 (`:78`), and 192 and 193 are claimed nowhere.
- **Residue.** Every `E#` named is minted. FIX: the with-arm residue now names `E383` and `E389`
  beside their rows.
- **Prior art.** The GHC precedent stays unpinned, owed to a `research` run; no query added.

Next step: step 0 of the build.
