---
element: E371
slug: case-with-no-arm-scrutinee
title: **A case with no arm for its scrutinee never runs on to a value**
design: arcs/parts/enforcement-N82.md
status: audited
updated: 2026-11-19
---

# E371 SPEC: **A case with no arm for its scrutinee never runs on to a value**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N82.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `c4bb4112`, 2026-11-19, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there, and no `lib/` file has moved since the mint at
`c18d7d3c`. `bin/chirality-bin` sha256 prefix `4014882bddb5c4685c9a9bbe`, last changed at
`291543b2`. The design is audited PASS at `8b2dd7f1`; its lines below are that file's own,
with FD-236's residue appended at `:146-152`. Audited at `6bcf8e12`, every `lib/` line re-read
there; no `lib/` file moved since `c4bb4112`.

**Two steps, two different waits.** Step 1 (the lowering's coverage test) waits on no
element; it serializes behind the promotions ahead of it in the lock turn, `E176` steps 1
and 2 first. Step 2 (the emitter's two tails) waits on `enforcement/N76` built, which waits
on `records/author-calls.md:809` and `:810`, and on `diagnostics/L9` declaring the
`invariant` class. Step 0 names every order-conditional re-read.

## 1. Deliverable

- **After this runs:** a no-default case whose arms miss a constructor of its scrutinee's
  declared data never lowers: `tail-case` and `build-outline` skip the def with
  `case on <data> misses <c1>, <c2>`, so under `E256`'s M10 the fixtures of Phase 57's R8,
  R9, R12, R13 and R23 are refused by a skip chain ending at `#(applyn:1)` where today they
  run to 43, 14, 150, 8 and 96; `E256`'s probe lowers as today; and (step 2) a case the
  emitter reaches with no arm for its tag exits through `N76`'s `invariant` alarm where today
  it returns the scrutinee word.
- **Chosen shape:** Shape C (design `:199-214`, called at `:226-236`): step 1 a refusal at
  the lowering, step 2 the emitter's tail as the floor. Question 3's placement is (a) here
  (§2): the probe's case takes a default and the test sits where both lists already are.
- **Non-goals:** a bounds compare on `x-ltb` or `x-jtb` (question 5, a named limit owned by
  `enforcement/N8` and `N50`); `covers-all?` on the shipping path (Shape D, ruled out with
  PRB-70); the `invariant` class's line and status (`diagnostics/L9`); the alarm's spelling
  (`N76`); hand-written `TIFn`s rewritten onto the guard (`N77`, `E365`); the lowering's
  constructor resolution for a word-typed scrutinee (`E294`).

**Prior art.** FD-236 (`records/findings.md:6724`, design `:146-152`): OCaml 5.2.0, GHC
9.10.1, Rust 1.82.0 and LLVM 19.1.0 each refuse only source matches, or none; GHC skips the
checker for generated code (NMGHCBASIC:717) and calls Core coverage too hard for Lint
(NMGHCCORE:590), its reason a case floated from its context. Step 1 runs at the one site a
case lowers, holding the arms and the declaration, before any motion, so no published
system meets the fork and GHC's obstacle does not reach it. Step 2 sides with OCaml native's
fault on a proved-dead path and rustc's `trap_unreachable` default against GHC's and LLVM's
undefined no-default switch. All four drop the table's bounds compare when the default is
unreachable, which question 5 matches; LLVM's 2023 return of the compare under
branch-target enforcement is the reopening condition. FD-137 (`:4473`) is the one
out-of-line fail routine; FD-149 (`:4984`) the arity dispatcher, silent on a missing arm.
Nothing owed.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `tail-default`, `lib/lowering/upper/lower.chiral:428-431`, declared at `:285` | takes neither list; the test passes both in or sits at its two callers (`:68`) | callers are `build-outline` (`:384`) and `tail-case` (`:411`), each after `tail-branches` returned `tb-ok`, each holding `ctors` and `arms`; `tail-case` holds `dn` (`:407`), `build-outline` `(data-dn sty)` (`:380`). No other caller in `lib/` or `prog/` | **constrains**: `tail-default` gains `dn`, `ctors`, `arms` and the recovered bit (question 2's row); its `none` arm runs the test. The test runs after every arm named a constructor (`:420`) and after every arm body lowered, so a probe whose arm fails still reports its arm's own cause |
| the skip reason | "naming the data and the missing constructors" (`:201-204`) | `TD` carries `(td-skip (reason Str))` (`:129`); `lower-pool` wraps it `(sk-extern er)` (`compile-back.chiral:273-274`) and `blame-chain` renders an extern leaf as `<def>: extern does not lower: <reason>` (`lib/lowering/skip-diag.chiral:92-94`, `:108-110`), as it renders `branch not a ctor` today | **constrains**: the reason is `case on <dn> misses <c1>, <c2>`, the missing constructors in declared order, beside `case on unknown data` and `case on non-data`; it prints after `extern does not lower: `. A typed reason is `E184`'s (SPEC draft) |
| names | a helper or two | `cov-` is taken (`lib/surface/data.chiral:38-42`, `:76-87`, one global namespace per blob); `str-join` (`lib/prelude/string.chiral:215`) is already in `lower.chiral`'s blob through `lowering/label`'s import (`label.chiral:6`), though `lower.chiral` does not import `prelude/string` itself (`:17-21`) | **constrains**: prefix `lcov-`, free in `lib/`, `prog/` and `tools/`; the names joined by `str-join ", "` under a direct `(import "prelude/string")`, which adds no module to the blob |
| question 2, `ctor-data`'s recovery (`lower.chiral:171-182`, `case-sty` `:183-191`) | the SPEC tests a name two types declare | a word-typed scrutinee takes the first data declaring the first arm's name. With `A (x y z)` loaded before `B (x y)` and a case on `B` arms `x`, `y`, `tail-branches` finds both in `A` (`:419`) and the base lowers it; a test against `A`'s list would refuse it, a new refusal. Constructor names two loaded types declare are real (`ports/ports`, `runtime/proc`, `E322` SPEC `:23-27`) | **constrains**: a miss is excused only when the scrutinee's type was recovered (the expression's type not `tt-data`, so `case-sty` took `ctor-data`'s answer) and another loaded data declares every arm's name with all of its own constructors among the arms, so the case covers the type the kernel may have checked. A case on a declared type is never excused: the recovered bit is passed to `tail-default` by `tail-case` (its `sty`, `:406`) and by `expr-case` (`:363`) through `outline` and `build-outline`, which see only the recovered type. The kernel requires every constructor of the checked type (`all-covered?`, `lib/typing/kernel.chiral:1541-1542`, refusal `:1756`), so for a recovered case the checked type is such a data whenever it is in `ds`; the excuse admits no miss a kernel-checked case can have. `ds` is the lowered list: a type the front drops whole (`compile-front.chiral:372-373`) is absent, so a recovered case over a dropped type whose arms another type declares in part is refused where the base lowers it against that other type; measurement (ii) reports any such hit, and `E294`'s drop list is the exact answer. Invented names (`lbl-clo` `#(clo)`, `lbl-k`, `lbl-p`, `lib/lowering/label.chiral:12-14`; `E310`) are spelled by no source type, and every synthesized case's scrutinee is declared (next rows), so the excuse never fires on one. Rows R6 and R7, mutants M6 and M8. `E294` (SPEC `audited`, unbuilt) deletes `ctor-data` and makes `case-sty` answer one type or refuse (`E294` SPEC `:251-253`); R6's case fits two types there and `E294` refuses it (its SPEC `:322`'s form). Step 0 branches on it |
| the probe, `compile-back.chiral:393-404`, body `:395` | placement (a), "the probe's case takes a default" (`:242`) | `(nc-case scrut (cons a nil) (none))` under `n+1` lambdas; `NCore` has `nc-lit-i` (`lib/lowering/lowspec.chiral:42`), which lowers to one `i-const` (`lower.chiral:291`) and erases (`erase.chiral:303` refuses only a data-typed constant). No return type is compared in the lowering's `tail` (`:398-400`) or by `erase-fn` (`erase.chiral:509-520`), and the probe is never emitted: its pool feeds only `prune-fix` (`compile-back.chiral:449`) | **agrees**: the default is `(some (nc-lit-i 0))`. It calls nothing, so the prune and `probe-pruned`'s blame read what they read today. A transparent `#(clo)` erases its one branch and ignores the default (`erase.chiral:378-383`) |
| placement (b), `lower-pool` (`compile-back.chiral:260-273`) | a second statement of one rule over `TFn`s or `NCore` (`:242`) | as stated | not taken: (a) admits the shape with one line, (b) costs a second statement |
| `$applyn1`, `lib/lowering/upper/closconv.chiral:1461-1463` | covered by construction (`:241`) | arms from `u-arms` over `gs`, the data from `u-ctors` over the same `gs` (`closconv-driver.chiral:248-258`); the scrutinee is typed `(nt-data lbl-clo nil)` (`:249`), so `case-sty` takes the declared type and never recovers | **agrees** |
| post-kernel case writers | `$applyn1` and the probe (`:65-67`) | grep of `c-case`, `nc-case`, `lc-case`, `t-case` constructions in `lib/`: `closconv.chiral:1462` and `compile-back.chiral:395` write cases after the kernel; `compile-front.chiral:173`, `closconv-driver.chiral:59` and `loader.chiral:51` translate cases the kernel checked; `n > 1` dispatchers take a default (`closconv.chiral:1463`) | **agrees**; `optimize.chiral:130-135` and `:197` rebuild a `tt-case` with every branch kept (`dispatch` replaces a case only by a branch or its default), `eff-lower.chiral:87` reads one, and `erase.chiral:388` and `lib/lowering/tal/reify.chiral:45` translate one. One writer is unbuilt: `E264` (SPEC `audited`) writes a `tt-case` split on a `FLAT` product after the prune (its SPEC `:186-203`), outside step 1's site; a product has one constructor and the split its one arm, and step 2's tail is its floor. Beside the back, `prog/optimizer-census.prog:160` and `prog/e259-region-buffer.prog:126` call `compile-fn` and read step 1 under their phases. The build's measurement is the rest of the claim |
| the refusal path | a reachable skip refuses by name (`:70`) | `compile-all`'s round re-runs only on new probe failures, else answers `m | format-blame entry skips` (`lib/lowering/compile-all.chiral:57-63`); under M10 with step 1 the probes of `#(applyn:1)`'s arms all lower, so no exclusion grows and the chain ends `#(applyn:1): extern does not lower: case on #(clo) misses …` | **agrees** |
| Phase 57, `tools/test/closure-dispatch.sh:148`, `prog/gate-closure-dispatch.chiral:357-361`, `:374` | R4, "Phase 57's R15 to R29 unchanged" | every mutant runs every row and its whole red set is pinned (judge header `:43-48`); M10's mutant compiler is built from `lib/` plus one edit, so after step 1 it holds the test | **constrains**: M10's red set moves (rows applying `#(applyn:1)` now refuse, and any fixture whose `#(clo)` has a `t > 0` constructor refuses where today it ran right). Step 1's commit re-pins M10 at `:374` and rewrites `:357-361`. Any other Phase 57 pin moving is a finding |
| emit-core's tails, `lib/lowering/mach/emit-core.chiral:482`, `:529` | each becomes the alarm | both read `(case dflt ((some d) d) (none (ti-ret src)))`; the fused one sits after `emit-fused-branches` (`:478-481`), the chain one after `emit-branches` (`:527-528`); the comments `:255-256`, `:326-330`, `:403-404` describe them | **agrees**, the `TCode` from `N76`'s `tg-guard` ending. The comments at `:403-404` and `:255-256` change with them |
| hand-written no-default cases (question 6) | a count | 185 `ti-tcase` forms in `lib/lowering/tal/bytes.chiral` (20) and `sys.chiral` (165), every one with `none` as its default, by a paren-matched read at `c4bb4112` | **agrees**: each gains step 2's dead tail; no source changes |
| the census (`E365`, EN-103) | one entry per tail at step 2 (`:246`) | `records/enforcement-arc.md:1017-1021`: "`N82` step 2's commit adds the two entries", owner `enforcement/N8`; `E365` SPEC `:107`, `:134-135`, `:176-177` carry the same | **constrains**: step 0 branches on whether `E365` is built |
| the phase | "beside Phase 57" (`:281`) | Phase 57's judge runs every row under fifteen compiler mutants and M0 pins exactly fifteen labels (`gate-closure-dispatch.chiral:430`, `:447-448`); rows added there multiply across `E256`'s mutants and move its pins. This element's rows run a small subject, and its mutants are libs the subject is built over (`E369`'s form, its SPEC `:194-205`) | **constrains**: a phase of its own, Phase 169, grepped free as `Phase 169`, `phase 169` and `run_phase 169` across `tools/`, `docs/`, `records/`, `prog/` and `.planning/` (168 is `E369`'s, the highest claimed). It reads Phase 57's fixtures and leaves Phase 57 as is but for M10's pin |

- **Constraints carried into §3:** the new signatures and declares of `tail-default`,
  `outline` and `build-outline`, the last two carrying the recovered bit; the reason text;
  the `lcov-` prefix and `str-join` under a direct import; the excuse for a recovered type
  until `E294`; the probe's `(some (nc-lit-i 0))`; M10's re-pin in Phase 57; Phase 169.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule in [[working-discipline]].
Step 1 changes no emission for anything that compiled, so its first agreement is expected
at `C1 == C2`; a disagreement there means step 1 dropped a def the old compiler emitted, a
new refusal, and stops the step. Step 2 changes emission, so its first agreement is at
`C2 == C3`. Every heavy run goes through `tools/contain/contain.sh` under the fixed 3072 MB
cap, one at a time.

### Step 0: preconditions (no commit)

- **The lock**, the promotion lock on `bin/chirality-bin`, taken and released as `E176` SPEC
  `:221-227` states it, for steps 1 and 2.
- **A worktree of HEAD**, outside the shared tree; no other session's hunk staged.
- **`E176` steps 1 and 2** land before step 1 (the lock turn's order). Step 1 does not read
  their files; their landing moves line numbers only.
- **Order-conditional re-reads**, each by name, a moved line re-pinned and never re-decided:
  - **`E294` landed** (`case-sty` answers `CaseTy`, `ctor-data` deleted, `tt-case` carries
    `dn`): neither the excuse nor the recovered bit is written; R6 is kept and reads
    `E294`'s refusal of a case whose arms fit two types (its SPEC `:322`'s form), which is
    `E294`'s and not this element's; R7 is kept; M6 and M8 are dropped. **`E294` not
    landed:** the excuse, the bit, M6 and M8 go in, and §5's relay to `E294`'s SPEC stands.
  - **`E320` landed** (the non-tail case as a continuation): its step 1 gives `expr-case` a
    third call of `tail-default` under the switch (its SPEC `:142-149`), which passes
    `dn ctors arms` and the bit as the other two do; `build-outline` is gone once its step 3
    ships `p-cont`. R1o runs through whichever non-tail site ships, and M5 moves to that
    site's call, said in the commit.
  - **`E184` landed** (a typed skip reason): the reason is that sum's constructor carrying
    the same text.
  - **`E365` built before step 2:** step 2's commit adds the two tail entries to
    `tools/test/census/hand-checks.chiral` (EN-103). **Step 2 first:** `E365`'s build counts
    them; step 2 records that in its commit.
- **Step 2's blocks**, all three required: `N76` built with its `tg-guard` ending and decision
  3's call to the class's fail routine (`docs/arcs/parts/enforcement-N76.md:290-293`,
  `:312-317`); `diagnostics/L9` declaring `invariant` and its status
  (`docs/arcs/diagnostics-arc.md:310`); `E176` step 1's routine shape. R5 reads `invariant`'s
  status: if it equals 2 (R5's scrutinee tag) the fixture takes another tag, stated.
- **Revisit trigger** (design question 5): if neither `enforcement/N8` nor `N50` is built
  when step 2 builds, a `revisit` of the design's question 5 is registered before step 2
  lands.
- **Names** `lcov-missing`, `lcov-recovered?`, `lcov-excused?`, `lcov-reason`, the gate's
  files and the subject grepped free under `lib/`, `prog/` and `tools/` (free at HEAD).
- **One heavy slice measured:** one build of the subject (step 1's form, importing
  `lowering/upper/lower` and `lowering/compile-back`) under `contain.sh`, time and peak
  recorded. Phase 169 builds it once per lib (base, M1, M2, M4, M5, M6, M8, M9) and builds
  one full compiler (F). If that puts the phase past the suite's budget, the mutant tier runs in
  the expensive tier under `records/author-calls.md:549`, every mutant still run.
- **Baselines taken:** `run-tests.sh`'s summary line; Phase 57's tally and its fifteen red
  sets; the self-compile's time and image size.

### Step 1: the coverage test, the probe's default, Phase 169's step-1 rows

- **Target and change:**
  - `lib/lowering/upper/lower.chiral`:
    - `lcov-missing ctors arms`: the names of `ctors` (each `dctor cn ftys`, declared order)
      with no `lc-arm` of that name.
    - `lcov-recovered? ty`: `false` for a `tt-data`, else `true`.
    - `lcov-excused? ds dn arms`: some `ddata dn2 cs` in `ds`, `dn2` not `dn`, whose every
      constructor names an arm and which declares every arm's name.
    - `lcov-reason dn missing` = `case on <dn> misses ` then `(str-join ", " missing)`;
      `(import "prelude/string")` beside the file's imports (`:17-21`).
    - `tail-default`'s declare (`:285`) and def (`:428-431`) take `dn ctors arms rcv` after
      `env`, `rcv` a `Bool`; its `none` arm answers `td-ok (none) st` when `lcov-missing` is
      `nil`, or `rcv` holds and `lcov-excused?` holds, else
      `td-skip (lcov-reason dn missing)`. The `some` arm is unchanged.
    - `tail-case` (`:411`) passes `dn ctors arms (lcov-recovered? sty)`, `sty` the
      scrutinee's own type (`:406`). `outline` and `build-outline` (declares `:282-283`,
      defs `:367`, `:378`) take `rcv` after `dflt`; `expr-case` (`:364`) passes
      `(lcov-recovered? sty)`, `outline` hands it on (`:369`), and `build-outline` (`:384`)
      passes `(data-dn sty) ctors arms rcv`.
    - One comment block above the helpers: the rule, the reason the excuse exists, its owner
      `E294`, and that a synthesized case's invented names never meet it.
  - `lib/lowering/compile-back.chiral:395`: the probe's `(none)` becomes
    `(some (nc-lit-i 0))`, with one comment line: the default is the probe's exemption from
    the coverage test, it calls nothing, the probe is never emitted.
  - `prog/gate-closure-dispatch.chiral`: M10's pin at `:374` set to the measured red set;
    the comment at `:357-361` rewritten from the observations (which rows now refuse, and
    the cause each prints). A ⚑ line appended to `E256`'s SPEC §4 naming the move and this
    element.
  - Phase 169 (§4): `prog/e371-case-coverage-subject.chiral`, the judge
    `prog/gate-case-coverage.chiral` (entry `gate-case-coverage-main`), the front end
    `tools/test/case-coverage.sh`, and
    `run_phase 169 "a case with no arm never runs on (E371)" case-coverage.sh` after the last
    `run_phase` line present when it lands.
- **The subject**, on `E369`'s subject form, built with `$CC` over a `lib/`, reads one
  command on stdin and prints one verdict line:
  - `lower <row>` builds a `CEnv` holding the row's data list and calls `compile-fn` on a
    hand-built `LCore` def; prints `ok` or `skip: <reason>`.
  - `probe` calls `probe-arms` on a hand-built two-arm dispatcher body over a
    two-constructor sum, each arm lowering; prints `fails <k> live <m>` then each fail's
    text.
- **The measurement, run once and recorded in the commit** (question 2, "zero new
  refusals, any one a finding"): (i) the self-compile reaching `C1 == C2`; (ii) a probe
  under `records/probes/`, built over the step-1 lib, that runs the front and
  `back-program-x` over a blob and prints every skip record whose reason starts
  `case on ` and holds ` misses `, run over `prog/compiler.prog`'s blob and every resolvable
  root under `prog/` and `tools/test/samples/`: expected empty; (iii) the suite, every phase
  at its baseline but Phase 57's M10 pin and the new Phase 169. Any hit in (ii), or any other
  pin moving in (iii), stops the step and is reported with its def and data; it is not
  excused in code.
- **Size:** `lower.chiral` ~40 lines, `compile-back.chiral` 2, the judge's pin and comment
  ~8, the subject ~90, the judge ~150, the front end ~90. M.

### Step 2: the emitter's two tails, Phase 169's step-2 rows. Waits on `N76` and `L9`

- **Target and change:**
  - `lib/lowering/mach/emit-core.chiral:482` and `:529`: `(none (ti-ret src))` becomes
    `(none <alarm>)`, `<alarm>` the `TCode` `N76`'s `tg-guard` ending yields for the
    `invariant` class at site "a case with no arm for its tag", as `N76` spells it. The
    comments at `:403-404` (the fused tail "never executes") and `:255-256`, `:326-330`
    (the tables' "coverage is total") restated: the tail is the floor; the tables' trust is
    the named limit owned by `N8` and `N50`.
  - The subject gains `image <row> <out>`: a hand-built `NFn` list handed to `emit-elf-m`
    (`lib/lowering/compile-emit.chiral:450`), the ELF written to `<out>`, as `E369`'s `image`.
  - The census entries per step 0's branch.
- **Size:** `emit-core.chiral` ~10 lines with comments; subject ~40; judge ~40. S.

## 4. Conformance gate

- **Baseline:** no phase reads a synthesized case's coverage. Phase 57's M10 is pinned to 13
  rows, `R4 R5 R6 R7 R8 R9 R11 R12 R13 R14 R23 R27 R28` (`gate-closure-dispatch.chiral:374`),
  among them five wrong values and R28's fixture running to 11 (`:357-361`, the six beyond
  `E256`'s prediction). Phase 169 does not exist. R3 has no mutant of its own: F is one
  compiler build, and its falsifier is the tree before step 1, where F over HEAD's `lib/`
  runs the five to 43, 14, 150, 8 and 96.
- **Named phase:** Phase 169, `tools/test/case-coverage.sh` behind
  `prog/gate-case-coverage.chiral`. Inputs: `$CC`; the subject built over `lib/` and over
  each mutant's scratch `lib/`; F, a compiler built from `prog/compiler.prog` over a scratch
  `lib/` holding `E256`'s M10 edit (`closure-dispatch.sh:148`'s needle); the blobs of
  `tools/test/samples/e256_over_applied`, `e256_under_applied`, `e256_map_fns`,
  `e256_memberless` and `e256_triple`, resolved once under `lib:prog`.
- **Rows:**

  | row | step | subject or compiler | expected |
  |---|---|---|---|
  | R1 | 1 | `lower`: `D (a b c d)`, a tail case on a `D` parameter, arms `a` and `c`, no default | `skip: case on D misses b, d` |
  | R1o | 1 | `lower`: the same case in non-tail position (an `lc-let` binding it), through `outline` and `build-outline` | the same reason |
  | R2 | 1 | `lower`: R1's case with a default; and arms `a b c d` with no default | `ok`, both |
  | R3 | 1 | F on the five fixtures; `$CC` on the same five as control | F: each refused, stderr holding `#(applyn:1): extern does not lower: case on #(clo) misses `, no ELF; `$CC`: exit 16, 33, 29, 60, 46 |
  | R4 | 1 | `probe` | `fails 0 live 2` |
  | R6 | 1 | `lower`: `A (x y z)` loaded before `B (x y)`, a case on a word-typed parameter, arms `x` and `y`, no default | `ok` |
  | R7 | 1 | `lower`: R6's two types, the same case on an `A`-typed parameter | `skip: case on A misses z` |
  | R5 | 2 | `image`: `compile-main` cases an unboxed value 2 over arms tagged 0 and 1, no default, each arm returning a constant; written and run | `invariant`'s status, and stderr `L9`'s line for it |
  | R5f | 2 | `image`: a comparison immediately cased with only its tag-1 arm, the comparison false; written and run | the same |

- **Mutants**, each a scratch `lib/` with one edit whose needle matches once
  (`closure-dispatch.sh`'s `edit`), the subject built over it, every subject row run, the
  whole red set pinned; F is not rebuilt per mutant:

  | mutant | step | edit | red set (prediction; the build pins the measured one) |
  |---|---|---|---|
  | M1 | 1 | `lcov-missing` answers `nil` | R1, R1o, R7 |
  | M2 | 1 | `lcov-missing` reads only the first constructor | R1, R1o, R7 (`a` and `x` have arms, so nothing is missing) |
  | M4 | 1 | the probe's default back to `(none)` | R4 (each live arm fails `its arm does not lower: case on … misses …`) |
  | M5 | 1 | `build-outline`'s call passes `nil` for `ctors` | R1o |
  | M6 | 1 | `lcov-excused?` answers `false` (only while `E294` is unbuilt) | R6 |
  | M8 | 1 | `tail-default`'s `rcv` test dropped, the excuse read for every case (only while `E294` is unbuilt) | R7 |
  | M9 | 1 | `lcov-missing` answers `ctors` whole | R2 (the four-arm case refused), R1, R1o, R7 (their reasons list every constructor) |
  | M3 | 2 | `:529`'s tail back to `(ti-ret src)` | R5 (the run exits 2, the scrutinee) |
  | M7 | 2 | `:482`'s tail back to `(ti-ret src)` | R5f (the run returns an unwritten slot) |

  M0: the mutant labels are handed in once each, in order. A mutant whose red set is empty
  fails; one whose set misses its pin prints each red row's observation (Phase 57's form,
  PRB-126).
- **Phase 57**, re-run on step 1's tree: green, its fifteen red sets at their pins with M10
  re-pinned, R15 to R29 unchanged.
- **Expected:** step 1, Phase 169's R1 to R4, R6 and R7 green and M1, M2, M4, M5, M6, M8,
  M9 killed at their pins; the suite at its baseline but Phase 57's M10 pin and the new
  phase. Step 2 adds
  R5, R5f, M3 and M7.
- **Done when:** Phase 169 reports every row green and every mutant killed at its pinned red
  set, Phase 57 holds with M10 re-pinned, and step 1's measurement found no new refusal.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The tables' trust for a tag outside the sum (design question 5): a named limit. A lying
    tag is a typing fault at TAL, `enforcement/N8`'s, or a fault in `erase-fn`'s
    constructor-to-tag map, `enforcement/N50`'s; the compare chain's tail catches either
    after step 2.
  - The `invariant` class's line and status: `diagnostics/L9`. The alarm's spelling and the
    question whether `invariant` is carried in types under `records/author-calls.md:809`
    option (b): `enforcement/N76`.
  - The excuse for a recovered type is a stand-in for an exact resolution while `E294` is
    unbuilt: owed relay, a `revisit` of `E294`'s SPEC against this element, so its build
    deletes `lcov-excused?`, `lcov-recovered?`, the `rcv` parameter through `outline` and
    `build-outline`, M6 and M8 with `ctor-data` when step 1 landed first, and R6 moves to
    its ambiguity refusal. Orchestrator to register.
  - The skip reason rides `sk-extern` and prints after `extern does not lower: `, as every
    lowering skip does today: `E184`, the typed fate.
  - Hand-written `TIFn`s (185 no-default `ti-tcase` forms) keep their cases; moving them
    onto the guard is `enforcement/N77` (`E365`), and the two tails' census entries follow
    EN-103.
- **Follow-on:** `E365` (the census), `enforcement/N76`, `diagnostics/L9`,
  `enforcement/N8`, `enforcement/N50`, `enforcement/N13` (the reference interpreter and
  native code computing one value).
- **Related:** [[arcs/parts/enforcement-N82]], [[arcs/enforcement-arc]],
  [[arcs/parts/enforcement-N76]], [[arcs/parts/enforcement-N77]], `E256`, `E294`, `E320`,
  `E322`, `E365`, `E369`, PRB-129, FD-236, FD-137, FD-149.
