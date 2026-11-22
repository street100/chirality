---
element: E367
slug: lowerings-refusal-profile
title: **The lowering's refusal profile**
design: arcs/parts/lowering-and-emit-LE70.md
status: blocked
updated: 2026-11-22
---

# E367 SPEC: **The lowering's refusal profile**

> ⚑ Reopened 2026-11-22 (`records/lowering-and-emit.md` LE-32): this plan profiles
> skips as owned refusals that persist; the author's direction makes them lowering debts
> burned to zero. Do not implement it. §6, at the end, holds what stands and what drops.

Read at `fdb401b0`, 2026-11-19. Every `file:line` below is at that commit
unless it says otherwise. The working tree holds other lanes' uncommitted files
(`tools/test/run-tests.sh`, `prog/gate-peel-index.chiral`,
`tools/test/peel-index.sh`, `tools/test/samples/e243/`, `prog/demo/passman-min`);
none is cited, and `run-tests.sh` is read as `git show HEAD:`. `E362` is being
built in a worktree and is not read. `git log 87b96315..HEAD -- lib
prog/compiler.prog` is empty, so the design's four measured lines
(`lowering-and-emit-LE70.md:89-97`) stand at this commit; nothing was
re-run. `E210` and `E361` are unbuilt: `lib/evidence/gate-census.chiral`,
`prog/gate-census.chiral`, `tools/test/refusal-census.sh` and every
`tools/test/census/refusal-*.chiral` are absent, so every target in them is
read from the two audited SPECs.

## 1. Deliverable

- **After this runs:** Phase 161 carries a second refusal profile, `skip`,
  over `SkReason` (`lib/lowering/skip-diag.chiral:15`). It walks the six
  construction sites in `lowering/compile-front`, `lowering/compile-back`,
  `lowering/upper/closconv` and `lowering/upper/closconv-driver`; compiles the
  four bound Phase 57 fixtures in a child and compares each stderr line whole;
  confirms each line's arm within the line after one of two egress frames
  (`bridge-sig`'s and `ca-round`'s); and blocks on a site with no fixture and
  no owned entry, exactly as it blocks for the kernel. The pass view prints
  `skip arms with a dispatched refusal fixture: <n> of 4`. `E361`'s
  `sum.lowering.skip-diag.SkReason` entry and its owner line leave in the same
  commit.
- **Chosen shape:** Shape B, `E210`'s record generalized and today's sum
  profiled (`lowering-and-emit-LE70.md:178-204`, called at `:227-232`). Not
  re-argued.
- **What lands, by file:**
  - `lib/evidence/gate-census.chiral` (`E210`'s, extended by `E361`): the
    profile's shape field (nested or flat), the egress list read as pieces,
    the per-arm renderer entries with their name holes, the fit field (whole
    or within), the within-collision walk, the flat arm set, the flat
    profiled-key read in `gc-discover`, and per-profile reading tokens.
  - `tools/test/census/refusal-kernel.chiral` (`E210`'s): its profile record
    restated in the new shape, behaviour unchanged.
  - `tools/test/census/refusal-skip.chiral` (new): the `skip` profile, its
    index, its arm-to-row map and its residue.
  - `tools/test/census/refusal-e210fx.chiral` (`E210`'s): its record restated,
    and the flat fixture profile added.
  - `tools/test/samples/e210/lib/fx/flat.chiral` (new): the flat fixture
    vocabulary.
  - `prog/gate-census.chiral` (`E210`'s judge): the skip profile in the run,
    rows X16 and X17, mutants MF22 to MF27 and MS10 to MS12.
  - `tools/test/refusal-census.sh` (`E210`'s front end): the blob scan over the
    new census module, the mutant needles.
  - `tools/test/census/refusal-sums.chiral` (`E361`'s): two lines out.
  - `records/lowering-and-emit.md`: one row, the survey, before the index
    binds.
  - `docs/definitions/status-ledger.md`: `E367`'s row.
- **Non-goals:**
  - A fixture for any unfixtured site. The `:195` site's fixture is `E303`'s
    (`lowering-and-emit/LE43`); the `:653` site is `LE74`'s deletion.
  - Retyping `SkReason` (`E184`, `enforcement/N1`) or typing the sub-causes it
    carries as text (`compile-fn`'s sentences, `peel-why`, the relayed `why`);
    design Q9.
  - The lowering's positive set (design Q8, residue item 4).
  - Repairing `blame-chain`'s `sk-defunc` walk or the bare `sk-peel` leaf
    (`lowering-and-emit/LE7`, design residue item 7). §2 states how the chain
    template reads them.
  - Any change to a compiler-closure module.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E210`'s `GcProfile` (`E210-gate-census-SPEC.md:216-225`) | a two-arm shape field, nested or flat (`lowering-and-emit-LE70.md:180-187`) | the record holds `container`, `inner`, `judg-renderer` and `dispatch-renderer` as fields of their own; `SkReason` has no container (`skip-diag.chiral:15-16`: `SkRec` is a one-arm record carrying it, outside the sum) | **constrains**: those four fields move into `gc-nested`; `gc-flat` holds the renderer list. `relays`, `vocab`, `sum`, `modules` and `positives` stay top-level. The kernel's and the fixture profile's records are restated in one commit with Phase 161's pins unmoved |
| the egress read (`E210-gate-census-SPEC.md:273-274`) | each egress's arm read as pieces (`lowering-and-emit-LE70.md:181-183`) | `E210` reads the literal first argument of `str-cat` in the arm. `ca-round`'s `elf-err` arm puts a pattern-bound symbol first, `(str-cat m (str-cat " \| " …))` (`lib/lowering/compile-all.chiral:64`), and `m` holds emit's sentence, measured `no emitted label for entry compile-main` (`lowering-and-emit-LE70.md:94`). The `str-cat` sits under a `let` and two `case`s inside the arm (`compile-all.chiral:58-64`) | **constrains**: an egress is the one maximal `str-cat` tree under its arm, at any depth; none or two is a finding. Its pieces are read as `E210` reads a helper's arm, every hole a text hole, since a pattern-bound `m` read as a symbol hole would refuse every measured line. The **frame** is the pieces up to and including the first literal; a frame with no literal is a finding |
| `bridge-sig`'s egress (`lib/lowering/compile-front.chiral:482-492`) | `bridge-sig`'s `fr-err` with its literal first | two `fr-err`s: `glookup`'s `none` arm, `"no such def: "` (`:486`), which carries no `SkRec`, and `has-def`'s `false` arm, `"the entry def does not lower: "` (`:489`). The arm's pattern is the bare symbol `false` | **constrains**: an egress names its arm by pattern head, a bare-symbol pattern included, and that head occurs exactly once among the `def`'s `case` arms, or it is a finding. The two egresses are (`lowering/compile-front`, `bridge-sig`, `false`) and (`lowering/compile-all`, `ca-round`, `elf-err`). `"no such def: "` is outside the profile |
| the per-arm renderers (`skip-diag.chiral:44-57`, `:92-94`, `:117-124`) | a `def` and the ordinal of the `str-cat` tree it renders through (`lowering-and-emit-LE70.md:183-186`) | `defunc-lines` dispatches by `(str-eq (skwhy-tag w) "defunc")` and `"peel"` and holds no `case` over `SkReason`, with two maximal `str-cat` trees in walk order, `:51` and `:55`. `leaf-label` holds one (`:94`), `join-arrows` one (`:124`) | **agrees**: `sk-extern` `leaf-label` 1, `sk-callee` `join-arrows` 1, `sk-defunc` `defunc-lines` 1, `sk-peel` `defunc-lines` 2. An ordinal past the `def`'s tree count, or a `def` absent from `vocab`, is a finding |
| hole classes (`E210-gate-census-SPEC.md:100`, `:270-272`) | the collision check by `E210`'s product walk | `E210` reads a symbol hole only where the arm's pattern or the `let` of `(dg-subject-name w)` binds it; anything else is a text hole. Here the holes are variables the `def` binds (`leaf-label`'s `lam` parameters `name` and `op`; `join-arrows`' `x`, bound by the `(cons x r)` pattern at `:121`) and calls (`skwhy-name`, `skwhy-detail`). Read all as text, the four templates collide pairwise, six pairs. `skwhy-name` returns `op` for `sk-extern` (`:26`), so declaring the accessor a name everywhere would be false | **constrains**: each renderer entry declares its name holes, a variable its `def` binds (a `lam` parameter or a `case` pattern variable) or a call head inside its tree: `leaf-label` `name`, `join-arrows` `x`, both `defunc-lines` trees `skwhy-name`. A name hole is one reader symbol (`is-delim`, `lib/surface/sexp.chiral:74-78`); every other hole is text. A declared name absent from its tree is a finding. With the names declared the four templates are pairwise disjoint: a symbol holds no space and every text hole follows the second space, so two meeting templates must agree on their second space-separated token, a literal in all four, and none do (`extern`, `<-`, `refused:`, `does`). The step's L4 measures it |
| the within-line fit (design Q10, `lowering-and-emit-LE70.md:245`) | confirm within the line after an egress frame | whole-template disjointness does not make a substring fit discriminate. `defunc-lines`' second tree, `S does not lower: T`, occurs inside every `leaf-label` rendering with `S` = `extern`, and the measured `e256_erased_arg` line carries both (`lowering-and-emit-LE70.md:96`). `blame-chain` renders a walked `sk-defunc` record through `join-arrows` as it does a `sk-callee` (`skip-diag.chiral:113-114`), and a `sk-peel` leaf as its name alone (`:111-112`) | **constrains**, the chain template stated as residue item 7 asks. Fit `within`: some split of the line matches the frame as a prefix and the arm's template matches a substring of the rest. A within-fit profile adds a **within-collision** walk: arm X collides into arm Y when X's template can match inside a string of Y's language with every byte of every X literal on a Y literal byte, X's holes free to span either; a match that needs an X literal on a Y hole depends on the hole's content and is the existential residue below. An arm that collides into another owes `<profile>.confirm.<arm>`, `E210`'s key kind (`E210-gate-census-SPEC.md:288-292`). At HEAD that is `skip.confirm.sk-peel` alone, owned by `lowering-and-emit/LE7` (residue item 7). A `<def> <- ` segment confirms `sk-callee` whichever record wrote it, and the bare peel leaf confirms nothing; `sk-peel` confirms through the cause clause |
| the sites (`lowering-and-emit-LE70.md:60-72`) | six sites, four arms, no G3 premise, no maker | grep over `lib/` and `prog/` at HEAD finds the six and a seventh string inside a literal (`prog/gate-closure-dispatch.chiral:390`, not a list). Each sits alone of its arm in its `def`: `peel-globals` (`compile-front.chiral:362`), `filter-erasable` (`compile-back.chiral:189`), `prune-pass` (`:209`), `lower-pool` (`:260`), `u-dsk-fam` (`closconv-driver.chiral:204`), `st-pois-defunc` (`closconv.chiral:647`). Innermost two-arm choices: `peel-def`'s `none` (`compile-front.chiral:368`), `first-nonlowering-op`'s `(some op)` through a one-arm destructure (`compile-back.chiral:194-195`), `first-missing`'s `(some cn)` (`:215`), `compile-fn`'s `(le-skip er)` (`:273`), `find-skip`'s `(none)` (`closconv-driver.chiral:207-208`), `key-in?`'s `false` (`closconv.chiral:650-653`). No def in the four modules has codomain `SkReason` | **agrees**. The `:208` premise the walk reads is `find-skip`'s, inside the `u-site-why` arm the design names; the count is unchanged. Keys, ordinal 1 each, longest `lowering.upper.closconv-driver.u-dsk-fam.sk-defunc.1` at 52 bytes, inside `E210`'s 64 |
| the arm-to-row map and the residue's names (`E210-gate-census-SPEC.md:104`; `E361-refusal-sums-SPEC.md:247-271`) | owners per arm, the `:274` site's entries through the explicit-owner form | `E361` takes `rs-vocab`, `rs-owners`, `rs-e` and `rs-x` in a module the judge imports beside this one | **constrains**: the prefix here is `rsk-`: `rsk-owners`, `(rsk-e <key> <why>)`, `(rsk-eo <key> <why> <owner>)`, `rsk-index`, `rsk-profile`. Step 0 re-checks `(def rsk-` occurs nowhere |
| the `:653` site's owner (design Q5) | `enforcement/N4` "until the deletion has a row" | the deletion has its row: `lowering-and-emit/LE74`, opened at `fdb401b0` (`docs/arcs/lowering-and-emit-arc.md:715`), which moves this profile in its commit | **constrains**: the `:653` entry is `rsk-eo` under `LE74`, by Q5's own condition. `attr.sk-defunc` keeps Q6's `enforcement/N4`. If `LE74` lands first, step 0 finds five sites, `sk-defunc` holds one and `attr.sk-defunc` is not owed; both entries are then absent |
| `E361`'s profiled keys (`E361-refusal-sums-SPEC.md:77`) | the flat shape takes `sum.<vocab>.<sum>` alone (residue item 5) | `gc-discover` seeds its fixpoint with the profiled keys, `sum.<vocab>.<sum>` and `sum.<vocab>.<inner>` per profile | **agrees**, carried as step 1's change. `SkReason` then seeds as profiled, where it was found by C; the 126 keys stand, profiled 3 |
| `E361`'s owner map (`E361-refusal-sums-SPEC.md:188-193`, `:251-253`) | `refusal-sums.chiral` loses one line (`lowering-and-emit-LE70.md:272-273`) | `rs-owners` holds `lowering.skip-diag` for `SkReason` alone, and a map line no entry uses is a finding (stale). `SkRec` is one arm, so neither D nor C finds it | **constrains**: two lines leave, the `rs-e` line and the `lowering.skip-diag` owner line, in one commit |
| fixture blobs (`E210-gate-census-SPEC.md:108`) | the front end resolves fixture blobs | it scans "the two census modules" for `tools/test/samples/…\.(prog\|chiral)` literals | **constrains**: the scan covers `refusal-skip.chiral`. The four fixtures sit at `tools/test/samples/e256_*.prog` and match the pattern |
| the bound lines (`lowering-and-emit-LE70.md:92-97`) | four Phase 57 fixtures, each one stderr line at exit 1 | Phase 57 is dispatched (`git show HEAD:tools/test/run-tests.sh`, line 412); its judge pins R16, R18, R19 and R28 on substrings (`prog/gate-closure-dispatch.chiral:188`, `:192`, `:194`, `:208`). `compiler.prog:20` traces one message | **agrees**: one `GcFix` per site key, four distinct paths. `e256_short_chain` (R17, `:190`) carries the `:208` site's other `why` and is an alternative the survey lists |
| G2 (`enforcement-N48.md:209-210`) | no positive set (design Q8) | `positives` is a list | **agrees**: empty; L6 reads nothing for `skip` |
| the phase | shares Phase 161 (`lowering-and-emit-LE70.md:31`) | `run-tests.sh` at HEAD holds no `run_phase 161`; `E210`'s step 2 adds it (`E210-gate-census-SPEC.md:413`). 162 to 165 are claimed (`E211-mutant-derive-SPEC.md:25`; `E362`'s 163 and `E364`'s 165, `E364-singleton-prune-keeps-every-global-SPEC.md:119`, `:197`; `E363`'s 164, `E363-upper-refinements-carried-into-lowered-SPEC.md:189`) | **agrees**: Phase 161, no new phase |
| the closure (`E210-gate-census-SPEC.md:113`) | no compiler change | every file here sits outside `prog/compiler.prog`'s closure | **agrees**: the blob check stands in for generations |

- **Constraints carried into §3:**
  - `gc-nested` and `gc-flat`; two records restated with the pins unmoved.
  - An egress is the one maximal `str-cat` under its arm, all holes text, its
    frame through the first literal; arms named by pattern head, once per
    `def`.
  - Renderer entries `(arm def ord names)`; name holes declared, the rest text.
  - Fit `whole` for the kernel and `within` for `skip`; the within-collision
    walk owes `confirm.<arm>`, `skip.confirm.sk-peel` under `LE7`.
  - `rsk-` for the profile module's names.
  - `:653` under `LE74`.
  - `gc-discover`'s flat read; two lines out of `refusal-sums.chiral`.
  - The blob scan over `refusal-skip.chiral`.
- **Refusals:** none. `status: draft`.

### Prior art

- **The method.** rustc's tidy check lists every error code and demands a UI
  test for each, the untested ones in a named exemption list (FD-28 §6,
  `records/findings.md:431`, RUSTTIDYEC:11, :35-36). The residue here is that
  list. Go keys a code to its emission sites (FD-24 §2,
  `records/findings.md:302`, GOERRCODES:17-21); `sk-extern`'s two sites fail
  that test, which is why `attr.sk-extern` is owed under `enforcement/N1`.
- **Whole against within.** LLVM FileCheck matches a check line as a
  substring of an output line unless `--match-full-lines` is given, the
  nearest published form of the `whole` and `within` fit.
  `grep -n -i 'filecheck\|match-full-lines' records/findings.md` finds
  nothing, so it is unpinned and owed research; no conclusion here rests on
  it.
- **Coverage of diagnostic codes.** GHC's testsuite check of codes no test
  emits stays owed, as the design returned it (Q11).

## 3. Change plan (ordered, commit-sized)

**The closure check at every step**, as `E210`'s
(`E210-gate-census-SPEC.md:168-176`): resolve `prog/compiler.prog`'s blob
before and after, check it non-empty, `cmp` it with the first. No step touches
compiler source; a differing blob stops the step and owes
[[working-discipline]]'s recipe to `C4`. Every judge is built by
`judge_build` with the promoted binary (`records/author-calls.md:545-547`).
One lib-touching build in flight at a time. Measure through
`tools/contain/contain.sh`, `ulimit -s unlimited`.

### Step 0: re-checks, no commit
- **Target:** the tree, after `E210` step 4 and `E361` step 4.
- **Change:** none. Record in the step's report:
  - Phase 161 reads 58 passed, 25 base and 33 mutant rows (`E361`'s gate).
  - The library's names as built: `GcProfile`, its field order, the egress
    and template readers, `gc-confirm`, `gc-owe`, `gc-discover`, `gc-tokens`,
    the `rk-e` and `rk-eo` forms, `rs-owners`. A moved name is carried into
    steps 1 to 4.
  - `(def gc-flat`, `(data GcShape`, `(def rsk-` occur nowhere in `lib`,
    `prog` or `tools`.
  - The six sites re-taken by the built `gc-sites` with `SkReason`'s arms;
    whether `LE74` has landed (five sites, no `attr.sk-defunc`).
  - The four lines re-taken: each fixture compiled once under `cc` in the
    `E210` child form; a moved line is written in the report and becomes the
    index's pin.
  - The owner rows on their rosters: `lowering-and-emit/LE43`, `LE7`, `LE34`,
    `LE74` (`docs/arcs/lowering-and-emit-arc.md:677`, `:284`, `:311`, `:715`),
    `enforcement/N1` and `N4` (`docs/arcs/enforcement-arc.md:555`, `:558`).
  - Phase 161's contained peak, the baseline for step 3.
- **Size:** S.

### Step 1: the library generalized, both records restated
- **Target:** `lib/evidence/gate-census.chiral`;
  `tools/test/census/refusal-kernel.chiral`;
  `tools/test/census/refusal-e210fx.chiral`.
- **Change:**
  - **The shape.** `GcShape`: `(gc-nested container inner judg-renderer
    dispatch-renderer)` and `(gc-flat renderers)`, `renderers` a
    `(List GcRend)`, `GcRend (arm def ord names)`. `GcProfile (name vocab sum
    shape relays egresses fit modules positives)`; `fit` is `(gc-whole)` or
    `(gc-within)`; `egresses` a `(List GcEgress)`, `GcEgress (module def arm)`.
  - **The arm set.** Nested as built. Flat: `sum`'s arms less `relays`. A
    renderer entry for an arm the sum lacks, or an arm with no entry, is a
    finding.
  - **The egress read.** Per egress: find the `def` in `module`'s source, the
    one `case` arm whose pattern head is `arm`, the one maximal `str-cat` tree
    under it; its pieces as `E210` reads a helper's arm, every hole text; the
    frame through the first literal. Findings: no such `def`, the arm head
    absent or twice, no tree or two, a frame with no literal.
  - **The flat templates.** Per `GcRend`: the `def` in `vocab`, its `ord`-th
    maximal `str-cat` tree in walk order, read as pieces; a hole that is a
    declared name (a variable the `def` binds by `lam` or `case` pattern, or a
    call whose head is a declared name) is a symbol hole, the rest text holes. Findings: the `def`
    absent, `ord` past the tree count, a declared name with no hole.
    Collisions: `E210`'s product walk over every pair of flat templates, a
    meeting pair a finding, as for the kernel.
  - **The fit.** `gc-confirm (-> GcProfile GcTpl Str Bool)`: true when for
    some egress some split of the line matches the frame as a prefix (holes
    one byte or more, no newline) and the rest fits the template, whole under
    `gc-whole`, as a substring under `gc-within`. Under `gc-whole` with the
    kernel's one literal-first egress this is `E210`'s compare
    (`E210-gate-census-SPEC.md:280-281`).
  - **The within-collision walk**, `gc-within` only: for each ordered pair
    (X, Y), whether X's pieces match inside a string of Y's language with every
    byte of every X literal consumed on a Y literal byte, X's holes free to
    span Y's literals or holes. The product walk gains a start-free mode for
    Y and refuses a step that puts an X literal byte on a Y hole; it stays
    bounded by the piece counts. At HEAD this yields `sk-peel` into
    `sk-extern` alone: `" does not lower: "` lies inside
    `": extern does not lower: "`, and no other arm has every literal inside
    another arm's literals.
  - **The owed list.** `gc-owe` gains, for a flat within-fit profile,
    `<profile>.confirm.<X>` for each X that collides into another arm. Its
    other items read the arm set above; a flat profile owes no `confirm.` key
    otherwise.
  - **`E361`'s read** (design residue item 5): `gc-discover`'s profiled keys
    are `sum.<vocab>.<sum>` and `sum.<vocab>.<inner>` for a nested profile,
    `sum.<vocab>.<sum>` alone for a flat one.
  - **The records.** The kernel's: `(gc-nested r-judged Judg dg-judg-msg
    dg-msg)`, one egress (`lowering/compile-front`, `front-load`, `ld-err`),
    `(gc-whole)`. The fixture profile's likewise, field for field.
- **Gate:** Phase 161 reads 58 passed with every pin unmoved, M0 and M1 green.
  Registration passes. The closure blob is unchanged.
- **Size:** M, about 120 native lines, two record edits.

### Step 2: the fixture half
- **Target:** `tools/test/samples/e210/lib/fx/flat.chiral` (new);
  `tools/test/census/refusal-e210fx.chiral`; `prog/gate-census.chiral`;
  `tools/test/refusal-census.sh`.
- **Change:**
  - **`flat.chiral`**, importing nothing of the floor: a flat sum `FxSk` of
    six arms carried only inside a one-arm record, that record carried by a
    vocabulary arm (`fx-err`), so `E361`'s C finds `FxSk` with no profile; a tag-dispatched renderer
    with two trees, as `defunc-lines`; a two-parameter leaf renderer whose
    literal contains the second tree's literal, as `leaf-label` contains
    `" does not lower: "`; a joiner, as `join-arrows`; a pair of renderers
    disjoint with their names declared and meeting with every hole text; two
    egress `def`s, one literal-first and one hole-first with its `str-cat`
    under a `let` and a nested `case`, and one `def` whose named arm holds two
    `str-cat` trees.
  - **The flat fixture profile** in `refusal-e210fx.chiral`: `gc-flat`,
    `gc-within`, the egresses in the order literal-first, hole-first,
    two-tree; one renderer entry per arm, the fifth arm's `ord` past its
    `def`'s trees and the sixth arm's entry declaring a name its tree lacks; an `rsk-eo`-shaped residue holding the
    expected `confirm.` key; pinned lines for X17: one under the hole-first
    frame carrying the joiner's arm, one under no frame.
  - **X16**, fixture mode, the shape and renderers: the flat arm set; each
    entry's pinned piece list, the second tree read for the second arm; the
    declared pair disjoint; the past-`ord`, missing-name and two-tree egress
    findings exactly; `gc-discover` over `flat.chiral` with the flat profile
    in the run lists `FxSk` profiled and owes no `sum.` key for it.
  - **X17**, fixture mode, the egresses and the fit: both frames read; the
    chain line confirms its arm within the line under the hole-first frame;
    the frameless line confirms nothing; the leaf-contains-tree pair owes
    exactly one `confirm.` key and the residue is clean.
  - **Mutants**, each an edit of `evidence/gate-census.chiral` in a scratch
    `lib/` built with `JB_LIB`, run as `E210`'s MF mutants are, red set pinned:
    - MF22 every renderer read at tree 1: X16 (the second tree and the
      past-`ord` finding) and X17 (the leaf no longer contains the read tree,
      so the `confirm.` entry reads stale).
    - MF23 declared names read as text holes: X16 (the declared pair meets).
    - MF24 the egress list read at its first entry only: X16 (the two-tree
      finding vanishes) and X17 (the chain line confirms nothing).
    - MF25 `gc-within` fitted as `gc-whole`: X17.
    - MF26 the within-collision walk answers no: X17 (the `confirm.` entry
      reads stale).
    - MF27 a flat profile contributes no profiled key: X16 (`FxSk` found by C
      and unlisted).
    The design sized three to five; the sixth, MF26, guards the within-collision
    walk §2 adds for residue item 7. Each needle matches once and changes the
    text (`entry-type.sh:50-58`).
  - The front end hands `flat.chiral` on the fixture `src` lines and on a
    `dfx` line for X16's discovery read (`E361-refusal-sums-SPEC.md:86`).
- **Gate:** Phase 161 reads 66 passed: step 1's 58, X16, X17, and MF22 to MF27
  each killed on its pin. Registration passes. The closure blob is unchanged.
- **Size:** M. About 40 fixture lines, 30 fixture-profile lines, 25 judge
  lines, 15 shell lines.

### Step 3: the live profile, the move, the survey
- **Target:** `records/lowering-and-emit.md`;
  `tools/test/census/refusal-skip.chiral` (new); `prog/gate-census.chiral`;
  `tools/test/refusal-census.sh`; `tools/test/census/refusal-sums.chiral`;
  `docs/definitions/status-ledger.md`.
- **Change:**
  - **The survey, before the index.** Enumerate every file fixture a
    dispatched judge holds whose pinned line carries a lowering refusal
    under either frame: path, phase, row id, line, the arms whose templates
    fit within it. Write the count of `SkReason` arms with one, the list, and
    the design's "four with a dispatched Phase 57 fixture, none pinned whole"
    as a `records/lowering-and-emit.md` row, six fields, element `E367`,
    appended at the file's end, before any fixture enters the index.
  - **`refusal-skip.chiral`**, on `refusal-kernel.chiral`'s model, owners
    cited at `file:line` in the header:
    - `rsk-profile`: `skip`, `lowering/skip-diag`, `SkReason`, `gc-flat` with
      (`sk-extern` `leaf-label` 1 `name`), (`sk-callee` `join-arrows` 1 `x`),
      (`sk-defunc` `defunc-lines` 1 `skwhy-name`), (`sk-peel` `defunc-lines`
      2 `skwhy-name`); no relays; the two egresses of §2; `gc-within`; the four
      modules; no positives.
    - `rsk-index`, one `GcFix` per site with a fixture, ids `S<n>`, each
      `want` the whole line the survey measured: `S1` `e256_chain_blame` R28
      `lowering.compile-back.lower-pool.sk-extern.1`; `S2`
      `e256_dispatch_args` R16 `lowering.upper.closconv-driver.u-dsk-fam.sk-defunc.1`;
      `S3` `e256_above_max` R18 `lowering.compile-back.prune-pass.sk-callee.1`;
      `S4` `e256_erased_arg` R19 `lowering.compile-front.peel-globals.sk-peel.1`;
      phase 57 each.
    - `rsk-owners`: `sk-extern` `lowering-and-emit/LE43`
      (`docs/arcs/parts/lowering-and-emit-LE43.md:53`), `sk-callee` `LE7`,
      `sk-defunc` `enforcement/N4`, `sk-peel` `LE34`.
    - The residue, one line per key `gc-owe` returns, five at HEAD:
      `(rsk-e lowering.compile-back.filter-erasable.sk-extern.1 …)`
      (*"erase's refusal reaches no dispatched fixture; `E303` writes it"*);
      `(rsk-eo lowering.upper.closconv.st-pois-defunc.sk-defunc.1 … lowering-and-emit/LE74)`
      (*"no caller since `E256` retired it"*);
      `(rsk-eo skip.attr.sk-extern … enforcement/N1)`
      (*"two sites, one a body-compile sentence filed as an extern, PRB-81"*);
      `(rsk-eo skip.attr.sk-defunc … enforcement/N4)`
      (*"two sites until `LE74` deletes `st-pois-defunc`"*);
      `(rsk-eo skip.confirm.sk-peel … lowering-and-emit/LE7)`
      (*"the peel cause's template occurs inside every extern leaf"*).
  - **The run.** The judge takes `rsk-profile`, `rsk-index` and the residue
    beside the kernel's. L0 to L8 read every profile in the run; the tree view
    prints `skip` under its own head; the pass view prints
    `skip arms with a dispatched refusal fixture: <n> of 4` after the kernel's
    line.
  - **The front end**: the blob scan covers `refusal-skip.chiral`.
  - **The move.** `refusal-sums.chiral` loses the `rs-e` line for
    `sum.lowering.skip-diag.SkReason` and the `rs-owners` line
    `lowering.skip-diag`.
  - **Mutants of the live half**, each a scratch `lib/` handed as `mlib`,
    pins the measured red sets, expected:
    - MS10 a `def` appended to `lib/lowering/compile-back.chiral` building
      `(sk-callee s)` in the `(some s)` arm of a two-arm `case` over a
      `Maybe`: L7 (the unlisted site and `skip.attr.sk-callee`).
    - MS11 `compile-all.chiral:64`'s `" | "` becomes `" ! "`: L8 (no bound
      line matches `ca-round`'s frame).
    - MS12 `skip-diag.chiral:94`'s `": extern does not lower: "` becomes
      `": extern stays upper: "`: L8 (`S1` no longer confirms `sk-extern`)
      and L7 (`skip.confirm.sk-peel` no longer owed, its entry stale).
  - **`E367`'s status-ledger row**, appended at the file's end under its
    rung's heading, keyed `E367 · P161 X16 X17 MF22 … MF27 MS10 MS11 MS12`.
- **Gate:** Phase 161 reads 69 passed, 27 base rows and 42 mutant rows, every
  mutant killed on its pin, M1 green. L9 holds no `sum.` key and finds no
  stale owner line. The printed `skip` figure equals the survey row's.
  Registration passes. The closure blob is unchanged. The contained peak is
  recorded beside step 0's; over 2048 MB the `mlib` mutants move into child
  judges by `E210`'s `mjudge` line before the step lands.
- **Size:** M. About 90 lines of profile module, 15 judge lines, 10 shell
  lines, two lines out, one record row, one ledger row.

### Step 4: the reading tokens and the element's rows
- **Target:** `lib/evidence/gate-census.chiral` (`gc-tokens`);
  `records/census-readings.md`; the roster row, `docs/elements/ledger.md`,
  `docs/definitions/status-ledger.md`.
- **Change:** `gc-tokens` keeps the kernel's tokens as they are and appends,
  per further profile, `<profile>.sites=<n> <profile>.fixtured=<n>
  <profile>.residue=<n> <profile>.arms=<f>of<m>`, then its per-arm
  `<arm>=<s>s<f>f`; `E361`'s tokens read `profiled=3`. `refusal-census.sh
  --record` writes `CR-refusal-<n+1>` through `E210`'s route. The roster row
  `lowering-and-emit/LE70` moves to `built` with the date and the figures;
  the ledger row's state moves on the rung reached.
- **Gate:** X13 holds with MF11 killed. The new reading carries the `skip.`
  tokens. A plain run leaves `git status` clean.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Here the library and the judge sit outside
> the compiler's closure, so the blob check above stands in for generations
> unless it differs.

## 4. Conformance gate

- **Baseline:** Phase 161 at `E361`'s step 4, 58 passed. It holds `SkReason`
  as one `rs-e` line; no lowering refusal line is pinned whole by any
  dispatched gate (`lowering-and-emit-LE70.md:105-110`), and a new skip site
  reddens nothing.
- **Expected:** Phase 161 at 69 passed: X16 and X17 green, MF22 to MF27 and
  MS10 to MS12 each `RUN, killed` on its pin, M0 and M1 green. `skip arms with
  a dispatched refusal fixture: 4 of 4` at the design's measure. The reading
  carries `profiled=3` and the `skip.` tokens.
- **Named phase:** 161, `tools/test/refusal-census.sh`.
- **Mutant:** MS10 adds a `sk-callee` site to a live lowering module and L7
  goes red on an unlisted obligation. MS11 and MS12 break the frame and a
  renderer the bound lines are confirmed through, and L8 goes red. MF22 to
  MF27 break one clause each of the flat read, the fit or the discovery read,
  and redden X16 or X17. Each runs on every suite run, and one that matches
  nothing, fails to build, or leaves every row green fails its own row
  through `gj-mut`.
- **The gate log** (FD-220, `docs/banks/attack-position.md:351`): this
  element reads the same child stderr `E210` reads, through the same 65,536-byte
  bound and `gc-vis` (`E210-gate-census-SPEC.md:101`, `:305-310`); keys are
  checked against `[A-Za-z0-9._-]` and 64 bytes before printing. No new
  channel, so no class is added to `E210`'s and `E361`'s tables.
- **Done when:** a suite run shows Phase 161 at 69 passed with every mutant
  killed on its pin, `refusal-skip.chiral` binds four fixtures by their whole
  lines and owns every other key `gc-owe` returns, `refusal-sums.chiral` holds
  no `lowering.skip-diag` line, and the new `CR-refusal-<n>` carries the
  `skip.` tokens.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The `:195` site's fixture: `E303` (`lowering-and-emit/LE43`).
  - `st-pois-defunc`'s deletion and the stale comment at
    `skip-diag.chiral:11-14`: `lowering-and-emit/LE74`, which moves this
    profile in its commit.
  - `blame-chain`'s walk of a `sk-defunc` record onto its own name, and the
    bare `sk-peel` leaf: `lowering-and-emit/LE7`. Until then a `<def> <- `
    segment confirms `sk-callee` whichever record wrote it, and
    `skip.confirm.sk-peel` stands.
  - The `:274` site's sentence filed as `sk-extern` (PRB-81) and the
    sub-causes carried as text: `enforcement/N1` (`E184` R2, steps 3 to 6).
    `E184`'s SPEC is stale against this sum (design residue item 2).
  - The lowering's positive set: no row; a question for `enforcement/N48`'s
    or `N49`'s revisit (design residue item 4).
  - `E184`, `E303`, `E315` and `lowering-and-emit/LE48` each change
    `SkReason`'s arms or sites and move this profile in their own commits
    (design residue item 6).
  - The within fit is existential: a template inside a relayed `why` fits
    (the `e256_chain_blame` line carries an extern leaf and an arrow inside
    `hh`'s cause). The repair is typed sub-causes, `enforcement/N1`.
  - Owed research, unpinned: LLVM FileCheck's substring match and
    `--match-full-lines`; GHC's diagnostic-code coverage test. One `research`
    run each before any conclusion leans on them.
- **Follow-on:** `E210` and `E361`, minted, SPECs audited, build first.
  `E184` and `E303`, minted, each move this profile when they land.
- **NEEDS-AUTHOR:** none. The name holes, the frame and the within-collision
  walk follow from the design's call, its Q10 and residue item 7, and the live
  code; the `:653` owner follows from Q5's own condition.
- **Related:** [[arcs/parts/lowering-and-emit-LE70]];
  [[arcs/parts/enforcement-N48]]; [[arcs/parts/enforcement-N90]];
  [[decisions/decision-census-gates]]; [[banks/attack-position]] Shard 3
  (FD-220); `records/findings.md` FD-24, FD-28;
  `records/lenses/problems.md` PRB-81;
  `docs/elements/specs/E210-gate-census-SPEC.md`;
  `docs/elements/specs/E361-refusal-sums-SPEC.md`;
  `docs/elements/specs/E184-def-fate-sum-SPEC.md`.

## 6. ⚑ Reopened, 2026-11-22

- **Trigger.** The author's direction of 2026-11-22, verbatim: *"Enforcement
  is half bug fixes half making everything actually lower. Make everything
  lower properly dont leave it for more enforcement work."* Its tracked home is
  owed (`records/lowering-and-emit.md` LE-32).
- **What this SPEC said.** Every skip arm and site is held by a gate that owes
  it: four Phase 57 refusal lines bound whole, five residue entries, owners
  `LE43`, `LE7`, `LE34`, `LE74`, and on the enforcement lane `enforcement/N1`
  (the `:274` site, `attr.sk-extern`, the text sub-causes, non-goal `:70-72`)
  and `enforcement/N4` (`sk-defunc`, `attr.sk-defunc`) (step 3, `:297-310`).
  The census reads a skip as a refusal that persists under an owner.
- **What holds under the direction.** A skip is a def the lowering fails to
  lower, and the end state is none. Read at `424bfa83`, `lib/` unmodified:
  - The six `SkReason` sites relay causes built elsewhere: twenty originating
    sites in `lib/lowering/upper/lower.chiral` (`(er-skip`, `(ea-skip`,
    `(bo-skip`, `(tr-skip`, `(le-skip` over a literal or `str-cat`, `:290-473`;
    `"higher-order application"` `:336`, `"body is not a lambda chain"` `:473`,
    `"reference stays upper: "` `:297`, `:302`), `peel-why`
    (`lib/lowering/compile-front.chiral:345-357`) and `u-site-why`
    (`lib/lowering/upper/closconv-driver.chiral:192-193`). This SPEC left them
    as text under `enforcement/N1`.
  - A skip is non-fatal and a def nothing reaches is dropped with no message
    (`lib/lowering/compile-back.chiral:268-272`). A new skipped def reddens
    nothing today.
  - The one count of skipped defs over the compiler's own pool,
    `prog/optimizer-census.prog`'s `skipped=` (`:41`, `:161`), counts
    `compile-fn`'s refusals alone, pins a bare number, `skipped=10`
    (`tools/test/opt-census.sh:58`, `:144`), and no phase dispatches it
    (`git show HEAD:tools/test/run-tests.sh` names no `opt-census.sh`).
- **The gate's new shape**, the obligation the re-run `element-design` starts
  from. No skip enters the tree, and every skip present is a debt a
  `lowering-and-emit` row pays by making its def lower.
  - *Ledger 1, skipped defs.* Every `SkRec` a root's compile produces, reached
    or not, keyed by root and def, its arm and originating cause recorded
    beside. A skip with no entry fails the build. An entry whose skip no longer
    occurs fails as stale, so the commit that makes a def lower removes its
    entry and the list only shrinks. That is rustc tidy's exemption list, which
    errors on an exempted code that now has its test
    (`.planning/sources/RUSTTIDYEC.txt:258-262`) and whose header says *"This
    list will eventually be removed"* (`:35`, FD-28 §6). It reads the skip list
    `lower-defs` already returns (`compile-back.chiral:281`) with the peel and
    defunctionalization records, and needs nothing of `E210`. The roots it
    covers and how it reads them, in process or from a compiler output, are
    the design's, with the cost slice-measured first.
  - *Ledger 2, skip sites.* Every construction of a skip arm: `SkReason`'s six
    (`lowering-and-emit-LE70.md:60-72`) and the originating sites above. A new
    site fails; a deleted site whose entry stays fails as stale.
  - *Owners, lowering rows only.* Known now: `:195` `LE43` (`E303`); `:368`
    `LE34` (`E243`); `:653` `LE74` (`E375`); `"body is not a lambda chain"`
    `LE57` (`E323`). Four sites are cascades with no cause of their own:
    `sk-callee` at `:215`, `"reference stays upper: "` (`lower.chiral:297`,
    `:302`) and `"call target not lowered: "` (`:334`). Their entries take the
    owner of the callee's root skip and burn down with it. Of the four measured
    Phase 57 lines (`lowering-and-emit-LE70.md:92-97`), `e256_erased_arg` roots
    in the peel (`LE34`) and `e256_chain_blame` in `"body is not a lambda
    chain"` (`LE57`); `e256_dispatch_args` and `e256_above_max` root in
    `"higher-order application"` (`:336`), behind the `:208` site in the first,
    which has no lowering row. Every cause without a row gets one before the
    ledger binds. No entry names an enforcement row.
  - *The end.* With both ledgers empty, one lowering row deletes `SkReason`,
    `lib/lowering/skip-diag.chiral`, the skip arms of `ExprR`, `LowE` and their
    relays, and `lower-pool`'s skip branch (`compile-back.chiral:273`).
    `compile-fn` then has no refusal to return, the invariant sits in its
    type, and the gate retires with the sum.
- **What the profile machinery still earns.**
  - Kept: `E210`'s construction-site walk and its stale-entry rule, for
    ledger 2, over the four modules here plus `lowering/upper/lower`; an owner
    map of the `rsk-owners` form; `E361`'s `sum.lowering.skip-diag.SkReason`
    entry and its owner line leave in the commit that binds ledger 2.
  - Dropped: the flat `GcShape`, the egress list, the per-arm renderers and
    their name holes, the `within` fit and the within-collision walk, the
    whole-line index, X16, X17, MF22 to MF27, MS11, MS12 and the `skip arms
    with a dispatched refusal fixture` figure. Each exists to confirm a refusal
    line. The four lines it would bind are Phase 57 refusals of programs the
    direction makes lower, so each pin would be re-pinned by the row that
    lowers its program and then deleted.
- **Order.**
  - `E375` (`LE74`) is free to land first. It pays one ledger 2 debt, and its
    SPEC's "leaving `E367`'s profile" becomes leaving the ledger.
  - Ledger 1 lands before the first lowering row that makes a skipped def
    lower, so each landing pays a visible entry, and waits on neither `E210`
    nor `E361`.
  - Ledger 2 lands after `E210` step 3 and `E361`, since it reads `E210`'s walk
    and edits `E361`'s census file.
  - No lowering row waits on either ledger.
- **Prior art.** Queries over `records/findings.md` for `ratchet`, `only
  shrink`, `allowlist`, `burn.down`, `baseline file`: FD-93 holds a program to
  its own performance history and no list. ESLint's bulk suppressions and the
  type checkers' baseline files are unpinned, owed research; no conclusion
  rests on them.
- **Replaced on the re-run.** When the re-run's SPEC exists, this file takes
  `replaced_by:` and stays as the record.

⚑ *2026-11-22: `e256_dispatch_args`'s ledger entry is owned by `E395` (`lowering-and-emit/LE83`).*
