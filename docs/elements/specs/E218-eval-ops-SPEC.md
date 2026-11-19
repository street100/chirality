---
element: E218
slug: eval-ops
title: **The reference tal interpreter computes every op the lowering emits, from its definition**
design: arcs/parts/enforcement-N35.md
status: audited
updated: 2026-11-18
---

# E218 SPEC: **The reference tal interpreter computes every op the lowering emits, from its definition**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N35.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-18 against `c70595ae`, `bin/chirality-bin` `efb42830…`
(2,150,776 B). The design was measured at `47ac3a8` on 2026-10-03 and audited
at `cbeccad`; every citation it makes was re-taken at this HEAD and §2 lists
each one that moved. Every measurement below is a single `bin/chirality` call
under `tools/contain/contain.sh`, `ulimit -s unlimited`, from scratch probes
outside the tree. No generation was built, the suite was not run, and nothing
under the tree was written but this file.

## 1. Deliverable

- **After this runs:** `tal-eval` answers every op the lowering emits that the
  evaluator models from that op's definition, halts where the definition halts,
  answers `ev-err` naming the op where the program has no meaning or the op is
  not modelled, and reads a `tt-str` constant through the lowering's literal
  table. Phase 142, a native judge on E208's floor, checks each op class against
  constants written from the definitions (E333's table for the three arithmetic
  and comparison classes, this element's table for the rest) and reddens on each
  of seventeen mutants.
- **Chosen shape:** the design's five calls (`enforcement-N35.md` §5): Axis 1 H2,
  a halt beside the error; Axis 2 V2, a `v-bytes` constructor; Axis 3 L1, the
  literal table a parameter of `tal-eval`; Axis 4 W3, the host op guarded, with an
  own arm only where the host is measured wrong; Axis 5 RC, constants written
  from the definitions, judged natively (`records/author-calls.md:546`, `:547`).
  The gate is G1 to G5 and the seventeen mutants of §5.
- **Non-goals:** the eleven region-buffer allocators (`enforcement/N86`, which
  the arc already gives them, `docs/arcs/enforcement-arc.md:1693`); a crossing
  model (`N86`); `tal-eval` against a native run (design residue, unrostered);
  any `lib/` file besides `eval.chiral`; `spec.chiral` (E71, Shape RS refused);
  `interp`'s prim dispatch (`lowering-and-emit/LE32`, design decision 9); the
  `tal.py` sentences of `eval.chiral`'s header, which E330 owns (§2). Residue
  lives in §5.

## 2. What the code forces

The design stands. No target refuses its shape. Seven of its claims no longer
hold at HEAD; each is rows 1 to 7 below, and none changes an axis: each is a
line that moved, an owner a settled document names (rows 1, 7), or the
design's own conditional rule meeting a changed floor (row 5 by Axis 4 W3, row
6 by decision 4). Row 4 falsifies a sentence of V3's case and leaves V2's reason,
the typed IR keeping `tt-str` and `tt-bytes` apart, standing.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| 1. the lowerable op set, `lib/lowering/tal/erase.chiral:136-155` (`op-parse`), `:157-202` (`prim2lib-table`), `lib/lowering/compile-back.chiral:289-299` (`lowerable-prim?`) | 40 names: 16 parsed, 24 table rows, three admitted again by name (design §2, `erase.chiral:91-143`) | **54**. `op-parse` holds the same 16; the table holds the 24 plus E259's eleven allocators (`buf-`, `hbuf-`, `bbuf-` `new`, `grow`, `snapshot`, `buf-from-arr`, `hbuf-from-arr`, `:194-199`) and the seal's three exits (`"seal-arr exit"`, `"seal-bytes exit"`, `"seal-harr exit"`, `:200-201`). `lowerable-prim?`'s three names are table rows already | **constrains**. The eleven allocators are `enforcement/N86`'s by the arc (`enforcement-arc.md:1693`: "the eleven region-buffer allocators ... which sit outside `E218`'s census"); they keep a row each that expects `ev-err` "not modelled", so G2's set equality still covers all 54. The three exits are identity on one operand (`nb-id`, `erase.chiral:200-201`) and join C12. Modelled: 43 names in 13 classes |
| 2. `eval-prim`, `lib/lowering/tal/eval.chiral:89-106` | `(-> Str (List Val) Val)`, five arms in `:85-95` | the same type, split: `eval-exit?` (`:91-92`) answers each exit's first operand, `(v-i64 0)` on none (`:95`); `eval-prim2` (`:97-106`) computes `+ - * / %` and answers `(v-i64 0)` for every other name (`:99`, `:106`). Measured: `=i`, `band` and `nosuchop` over `3, 3` answer `v-i64 0`; `"seal-arr exit"` answers 3 | agrees. 46 of 54 answer 0 at HEAD (E343 §2 measured the same) |
| 3. the spine, `eval.chiral:130-247` | `tal-eval` at `:98`/`:111-112`; `RunR` and `ER` of three constructors; `i-const` at `:131` | `tal-eval` declared `:130`, defined `:147-148`; `RunR` `:34` is `(r-ok (vs (List Val)) (st Store))`, n results since E263; `ER` `:35`; `i-const` `:167`; `i-prim` `:168-170`; `i-call` `:171-182` binds a list of destinations; E259 added `i-sget` and `i-sput` (`:212-231`) over `v-cell`. Measured: `(i-const 0 (tt-str) 7)` answers `v-i64 7`; `(i-prim 2 "/" (0 1))` over `3, 0` kills the probe, SIGILL, exit 132 | agrees; the halt threads through the three sites that case on a result (`:150-155`, `:157-163`, `:177-182`) and the `i-prim` arm; `eval-term` and `eval-branches` (`:233-247`) return `eval-block`'s result and case on none |
| 4. "the cell machinery is reached by no lowered code" (design §2 table, Axis 2 V3) | `i-bnew`, `i-bget`, `i-bput`, `i-blen` unreached | `lib/lowering/upper/lower.chiral:220-276` lowers `bbuf-get` to `i-bget`, `bbuf-put` to `i-bput`, and the `buf`/`hbuf` reads and writes to `i-sget`/`i-sput`, so lowered code reaches the cells. Every cell an op allocates comes from an `N86` allocator | **constrains** without moving Axis 2: V2 is chosen for `Bytes` and `Str` values, which are no cell, and V3's cost stands. The cells stay `Store` cells; no arm of this element allocates one |
| 5. `i64->str`, Axis 4 W3 and design decision 5 | an own arm over the unsigned magnitude, since the host routine dies on `INT_MIN` (PRB-78) | PRB-78 reads `state: FIXED` (`records/lenses/problems.md:1095-1097`); E273 built `nb-i64s` over the unsigned magnitude (`docs/elements/ledger.md:526`, `lib/lowering/tal/bytes.chiral:263-327`). Measured with the operand opaque, `(bor (band n 0) x)`: `INT_MIN` prints `-9223372036854775808`, `INT_MAX`, `-42` and `0` print themselves | **constrains** by W3's own rule, "an own arm where the host is measured wrong": the host is no longer measured wrong there, so the C10 arm calls the host and the 25-line own arm is not written. The `INT_MIN` vector stays and convicts a regression. Zero divisor is the one place left where the host is unusable |
| 6. C8 and design decision 4, `nb-bslice` (`bytes.chiral:147-162`) | an inverted slice is empty; `i < 0` or `j > len` has no meaning, so `r-err` until `E176` defines one | E176 (SPEC `audited`, ahead of this element in the landing order) makes `i < 0`, `j < i` and `j > len` end the process, status 70, the line `bounds: nb-bslice start`, `order` or `end` (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:18-29`), for `str-sub` and `bslice` alike | **constrains**, as decision 4 provides ("when `E176` gives the floor a defined answer ... the evaluator's arm and its vectors follow it"): the three cases are halts, `j < i` included. `bget`, `nb-unpack32`, `nb-unpack16` and `nb-brepeat` stay outside E176 (`:42-43`, `:510-511`), so their out-of-range rows stay `ev-err` |
| 7. the header's stale `tal.py` lines, `eval.chiral:1-8`, `:19-22` (design §6 size table) | this build rewrites them | E330 (SPEC `audited`) counts five cut-Python lines in `eval.chiral` and rewrites them with the rest of the level's comments (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:309`) | **constrains**: those sentences are E330's. This element adds a header paragraph for its own surface and leaves them, so the file has one writer per sentence |
| 8. the literal table, `lib/lowering/tal/ssa.chiral:54`, `lower.chiral:292-295`, `compile-back.chiral:130-131`, `:278-281` | `CEnv`'s `lits` at `ssa.chiral:50`; `br-ok` returns it (`compile-back.chiral:249-258`); a string literal lowers to `(i-const d (tt-str) ix)` at `lower.chiral:241-244` | as assumed, moved: `CEnv` `:54`; `lc-lit-s` finds the index with `str-index (ce-lits ce) v 0` (`lower.chiral:292-295`), so indices count from 0; `program-lits` `:130-131`; `br-ok` carries `lits` at `:281` and `:445` | agrees |
| 9. the other constants, `lower.chiral:240`, `:291`, `:310`, `:395`, `:461` | `tt-i64` and the `tt-word` placeholder `0`, none `tt-bytes` or `tt-data` | as assumed, at the new lines; `:240` is E259's `bbuf-used` slot index `-1` | agrees |
| 10. fold, `lib/lowering/upper/optimize.chiral:59`, `:61-67`, `:69-73`, `:92`, `:146` | `bool->cn`, `fold-prim`, `fold-cmp`, the folded `Bool` constructor, eight ops | as assumed, one line down: `fold-cmp` answers `"true"` or `"false"` through `bool->cn`, and `fold-prim-instr` writes `(i-con dst "Bool" cn nil ty)` (`:92`). `fold` is `:146` | agrees: C3 answers `(ev-con "true" nil)` or `(ev-con "false" nil)`, the value fold writes, and a `tt-case` on it takes the arm |
| 11. the comparison and arithmetic definitions, E333 (`docs/elements/specs/E333-fold-rules-SPEC.md`, `audited`) | the RC table writes C1 to C3 itself | E333's step 1 commits `tools/test/samples/e333/fold-table.tsv`: 512 rows over eight boundary operands and `+ - * / % =i <i <=i`, each labelled with its law, comparisons printed 1 or 0, the 16 zero-divisor rows `trap` (`:218-245`). Its residue reads "`E218`'s SPEC, written second, reads this table or checks the shared pairs agree" (`:424-425`) | **constrains**: E218 reads E333's table for C1 to C3, so the definition of the eight ops is written once. E333 builds ahead of this element; step 0 stops if its table has not landed |
| 12. the consumers of `eval.chiral` | zero importers (design §2 table) | two: `prog/e263-n-ary-return.prog:97-100` cases `RunR` with three arms; `tools/test/samples/e314/e314_eval.prog:10-11` cases `ER` and `:16` calls `eval-instr` with five arguments. Phase 116's mutant `M23` replaces the whole `eval-instr` def (`tools/test/samples/e314/mut/M23.old`, `.new`, applied by `tools/test/guard-audit.sh:144`). A `case` missing a constructor is refused at load: measured, `load: non-exhaustive case` | **constrains**: each new constructor of `RunR` and `ER` and the literal parameter move the three files in the same commit, and `M23`'s two texts move together so the needle matches once and the mutant still differs |
| 13. the names E343 renames, `eval.chiral:32`, `:34`, `:134` | (not in the design) | E343 step 1 renames `r-ok`, `r-err`, `r-oot`, `v-con` and `eval-term` to `ev-ok`, `ev-err`, `ev-oot`, `ev-con`, `ev-term`, because they collide with `sexp` and `kernel` beside `compile-front`, and skips "a name `E218` or `E330` already renamed" (`docs/elements/specs/E343-rewrite-check-SPEC.md:62`, `:139-147`). E343 waits on this element (its step 0) | **constrains** the names and the order. This element's closure has no collision: measured, a root importing `lowering/tal/eval`, `lowering/upper/optimize`, `lowering/tal/erase` and `lowering/compile-back` loads and runs. But this element rewrites every `RunR` arm and all three consumer files anyway, so step 1 takes E343's five renames verbatim and E343's step 1 finds them done. Every name this element adds is in that family and absent from E343's subject closure (below) |
| 14. E330's level rename (`records/author-calls.md:782`, ruled) | (not in the design) | E330 moves `lib/lowering/tal/` to `lib/lowering/lower/`, renames `tal-eval` to `lower-eval` and `TalTerm` to `LowerTerm`, and rewrites the message `"call: unknown tal function"` at `eval.chiral:174` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:417-422`) | **constrains**: whichever lands second takes the other's names at its HEAD. No identifier or message this element adds carries `tal`, so E330's sweep finds nothing new from it |
| 15. the compiler closure, design §2 reading 4 | `eval.chiral` outside it | measured: `chirality_blob_file "lib:prog" prog/compiler.prog` is 1,119,243 B, sha256 `79e40b64…`, with 0 occurrences of `(def tal-eval` or `(def eval-prim2` and 1 of `(def fold-cmp` | agrees. No generation is owed; the blob hash is each step's check |
| 16. the judge's file kind (pack's target `prog/gate-eval-ops.prog`) | a `.prog` judge (design §6, before `:698`) | `records/author-calls.md:698` ruled a judge `.chiral` with its crossings imported from a `.port`, entry a def; the tree's judges are `prog/gate-<name>.chiral` (`prog/gate-n-ary-return.chiral`, E333's `prog/gate-fold-rules.chiral`) | **constrains**: `prog/gate-eval-ops.chiral`, entry `gate-eval-ops-main` |
| 17. how G1's probe gets its vectors (design §5 G1, "generated ... on `N24`'s Axis 2 choice") | a probe generated from the fixture, so no pass folds an operand | in `tal-eval` an operand is a `Val` handed at run time, which no pass sees. The tree's precedent for a generator importing what it measures and a judge judging its lines is E263's (`prog/e263-n-ary-return.prog:1-20`, resolved through `tools/test/judge.sh` `judge_blob` over each mutant's scratch `lib/`) | **constrains** the mechanism: one tracked generator reads the vectors on stdin and builds a TFn per vector. N24's reason for generating source does not arise. The judge still holds every constant. The design's "halt rows run in the same process" moves too: the C2 and C8 halt rows run in a process each (step 4), so `M-halt`'s death leaves the value rows read |
| 18. the phase number, `tools/test/run-tests.sh` and every SPEC, design, `records/` and `.planning/` file | (by `records/author-calls.md:73`) | claimed through 141: 128 to 135, 136 E339, 137 E340, 138 E341, 139 E342, 140 E343, 141 E344. `Phase 142` and `run_phase 142` occur nowhere (re-grepped at `c70595ae`, untracked files included) | **constrains**: Phase 142; step 0 re-greps |
| 19. the gate's populations | (not in the design) | `E208`'s reach census reddens on a `prog/*.prog` no run-set script names (`tools/test/census/gate-reach.chiral:14-17`); a judge no `judge_build` reaches reddens the registration witness (`prog/gate-registration.chiral:31-38`); `E332` and `E344` count every `compile-main` root under `prog/` and `tools/test/samples/` (E343 §2) | **constrains**: generator, judge, table, front end and phase line land in one commit, and the generator must peel and check clean in whichever of those censuses has landed |
| 20. the written cast, `lib/lowering/tal/ssa.chiral:27-37` | (not in the design) | `Instr` holds no `i-cast` at HEAD. `E345` (SPEC unfilled; its ledger row names `lowering/tal/eval` among its modules, `docs/elements/ledger.md:598`) adds `i-cast` with an identity arm in `eval-instr`, one of `Instr`'s four exhaustive matchers (`docs/arcs/parts/enforcement-N15.md:312`, `:314`). The test of the value against the target, the blame result and a data-table argument beside this element's literal table are `enforcement/N13`'s element, after `E345`, `E218` and `E343` step 1 (`docs/arcs/parts/enforcement-N13.md` §7.1 item 5, size table); passing that argument and answering the blame at `E343`'s call site is owed by `E343`'s SPEC (the same item, `records/enforcement-arc.md` EN-89) | **constrains**: no `i-cast` arm is this element's. Where `E345` landed first, its arm takes `lits` and the halt as every arm does (step 2) and stays the identity; where it lands after, it is written over this element's signature |

**Names this element adds**, each counted in the resolved blob of a root
importing `lowering/compile-all`, `lowering/compile-front`, `lowering/upper/optimize`,
`evidence/blob-owner`, `lowering/tal/ssa`, `lowering/tal/erase`,
`lowering/compile-back`, `ports/stdio`, `ports/file` and `prelude/string`
(1,133,945 B), E343's subject closure plus this element's: `ev-halt`, `e-halt`,
`v-bytes`, `EvP`, `evp-val`, `evp-halt`, `evp-err`, `ev-lit`, and E343's five
targets, 0 occurrences each. `Val`, `RunR`, `ER` and `Store` are defined nowhere
else in it (`Value` is `kernel`'s).

- **Constraints carried into §3:** step 0 stops unless E176 and E333 have
  landed; step 1 is E343's rename, before any behaviour moves; the three
  consumer files move with every change to `RunR`, `ER` or `eval-instr`'s
  parameters; the eleven allocators keep rows expecting "not modelled"; the
  three exits join C12; no `i-cast` arm is written here (row 20); `i64->str`
  calls the host; the C8 slices halt on E176's
  three cases; the header's `tal.py` lines stay E330's; no new name or message
  carries `tal`; judge `.chiral`, generator tracked, Phase 142, one commit for
  the gate.
- **Refusals:** none. The design needs no revisit before this builds. Rows 1, 4,
  5, 6, 7, 16 and 17 are drift a `records/enforcement-arc.md` row records on the
  way out (§3 step 5), so the design's text and this SPEC are reconciled in the
  tree.

### Prior art

- **Trap, error and exhaustion as three outcomes** (Axis 1 H2): the tree's own
  `docs/definitions/tal-spec.md:43-47` keeps `obs-halt` apart from a value.
  FD-63 pins WebAssembly's execution specification reducing an out-of-bounds
  load to `TRAP`, a configuration apart from a value, and a trap aborting
  execution where the program cannot handle it (`records/findings.md:1995`,
  `:2009`): the halt as its own outcome, and a bounds failure as a halt, C8's
  shape. The further split sought, the reference interpreter's trap, crash on
  ill-typed code and resource exhaustion as three outcomes, is unpinned.
  **Owed research, not blocking**: `records/findings.md` was grepped for
  `Exhaustion`, `Crash`, `spec interpreter` and `reference interpreter`, and no
  pinned source holds the WebAssembly reference interpreter. Nothing here quotes
  it; one `research` run pins it.
- **An evaluator per pass's language as the check on rewrites**: FD-55 §1,
  nanopass, and §4, Alive2 (`records/findings.md:1475`, cited by E343 at
  `:1479-1486`).
- **The `I64` promise**: FD-57 §1, two's-complement wrap and Euclidean division,
  and §6, `INT64_MIN` over the unsigned magnitude (`records/findings.md:1591`,
  `:1615`), now the floor's own routine (row 5).
- **A bounds failure as a defined stop naming the routine**: FD-137, Go and Rust
  calling an out-of-line routine that names the failure (`records/findings.md:4473`),
  which is E176's shape and so C8's halt.
- **Constants beside a generator**: E333's table under `pv-meaning` and
  `pv-fixed` (`docs/elements/specs/E333-fold-rules-SPEC.md:67`), E263's generator and judge apart
  (`prog/e263-n-ary-return.prog:1-9`, `prog/gate-n-ary-return.chiral:15-21`).

## 3. Change plan (ordered, commit-sized)

Every step edits `lib/lowering/tal/eval.chiral` or files outside `lib/`. None
is in `prog/compiler.prog`'s closure (row 15), so the build rule's generations
are not owed; the compiler blob's hash, equal to step 0's after each step, is
the evidence. A hash that moves stops the step: the closure has grown, and
[[working-discipline]]'s generations come first.

### Step 0: base, order, re-reads (no edit)

- Build in a worktree of HEAD where other lanes hold uncommitted `lib/`, `prog/`
  or `tools/test/` hunks (another lane's working copy drops `run_phase 65` from
  `run-tests.sh` at the time of writing; Phase 65 runs here as
  `bash tools/test/n-ary-return.sh`). Record HEAD and `bin/chirality-bin`'s hash.
- **E176 and E333 landed, or stop.** Read E176's landed `nb-bslice` (the three
  conditions, the exit status, the three line texts) and E333's landed
  `tools/test/samples/e333/fold-table.tsv` (its header's `law` lines, its row
  form `<op> <a> <b> <expect> <law>`, the 16 `trap` rows). A different form is
  taken as landed, never reconstructed.
- **Order-conditional reads**, each on the landed tree:
  - E330 landed: every path and name takes its new spelling
    (`lib/lowering/lower/eval.chiral`, `lower-eval`, `LowerTerm`, the call
    message at its new text), and the `tal.py` lines are gone.
  - E343 landed first (out of order): its step 1 names are in place; step 1
    below is skipped and its check run.
  - E345 landed: `eval-instr` holds an `i-cast` identity arm; step 2 threads
    `lits` and the halt through it and changes nothing else in it (row 20).
  - E334 landed: its `tfn` matches at `eval.chiral:77`, `:148` and in
    `prog/e263-n-ary-return.prog` (E334 SPEC, its `tfn`-match step) are taken
    as landed. E294 landed: the field it carries through `eval-branches`'
    name match is taken as landed. E264 landed: `prog/e264-unbox.prog`
    imports `lowering/tal/eval` and joins row 12's consumers, moving with each
    rename and each constructor it cases on.
  - E338, E310, E266, E315 b to d, E328, E283, E331, E332, E335, E337: re-read
    every `file:line` in §2. A change to `eval.chiral`, `erase.chiral`'s two
    tables, `lowerable-prim?`, `lower.chiral`'s constants or `optimize.chiral`'s
    fold re-derives that row before step 1. A lowerable name added since this
    SPEC is classed (a modelled class with its definition, or `N86`'s list with
    the arc's word for it) before step 2; with no definition and no owner it is
    a stop.
- Re-grep `run_phase 142`, `Phase 142` and `phase 142` in `run-tests.sh` and every
  SPEC, design, `records/` and `.planning/` file; on a collision take the next
  free number everywhere this SPEC names it.
- Take the compiler blob's hash with a non-empty check:
  `chirality_blob_file "lib:prog" prog/compiler.prog > B && [ -s B ] && sha256sum B`.
- Re-run §2's readings as scratch probes: the five answers of row 2, the literal
  and the SIGILL of row 3, the host `i64->str` on `INT_MIN` of row 5, the
  closure scan of row 13. A moved reading is recorded and carried forward.

### Step 1: E343's names, before any behaviour moves

- **Target:** `eval.chiral` `RunR` (`:34`): `r-ok`, `r-err`, `r-oot` to `ev-ok`,
  `ev-err`, `ev-oot`; `Val`'s `v-con` (`:32`) to `ev-con`; `eval-term` (`:134`,
  `:155`, `:233`) to `ev-term`. `prog/e263-n-ary-return.prog:97-100`; `M23.old`
  and `M23.new`, the same renames in both.
- **Change:** a rename, E343 step 1's list exactly
  (`docs/elements/specs/E343-rewrite-check-SPEC.md:139-147`). A header line beside `:69`'s names the five and the
  reason (they collide with `sexp` and `kernel`, which load with `compile-front`).
- **Check:** blob hash equal to step 0's; Phase 65 and Phase 116 read as before,
  `M23` still on its pinned red set; a scratch root importing
  `lowering/compile-all`, `lowering/upper/optimize`, `evidence/blob-owner` and
  `lowering/tal/eval` loads.
- **Size:** S. About 30 lines over four files.

### Step 2: the result sums, the literal table, and the eight built ops

- **Target:** `eval.chiral` `Val`, `RunR`, `ER`, `eval-prim` and `eval-prim2`
  (`:89-106`), the spine (`:130-247`); the three consumer files of row 12.
- **Change:**
  - `Val` gains `(v-bytes (b Bytes))` (V2). `RunR` gains `(ev-halt (why Str))`,
    `ER` gains `(e-halt (why Str))` (H2). `why` is diagnostic and no part of the
    observable, since `obs-halt` carries none (`docs/definitions/tal-spec.md:44`),
    so this element's judge compares `halt` alone. E343 reads the payload from
    the landed file at its step 0 and renders it (`E343-rewrite-check-SPEC.md:111-115`,
    `:171`).
  - A new sum `(data EvP () (evp-val (v Val)) (evp-halt (why Str)) (evp-err (msg Str)))`.
    `eval-prim` becomes `(-> Str (List Val) EvP)`, one dispatch on the name;
    `eval-exit?` and `eval-prim2` fold into it, and `two-i64` stays its operand
    reader.
  - The literal table (L1): `tal-eval`, `eval-block`, `eval-instrs`,
    `eval-instr`, `ev-term` and `eval-branches` take `(lits (List Str))` after
    `Prog`. `i-const` answers by its type: `tt-i64` and `tt-word` to `v-i64`;
    `tt-str` to `(v-str s)` for the `s` at index `v` counted from 0 (`ev-lit`),
    or `e-err "const: string index outside the literal table"`; `tt-bytes` and
    `tt-data` to `e-err "const: no constant of this type"` (the lowering emits
    neither, row 9).
  - The `i-prim` arm maps `evp-val` to the register, `evp-halt` to `e-halt`,
    `evp-err` to `e-err`. `e-halt` and `ev-halt` propagate through
    `eval-block`, `eval-instrs` and the `i-call` arm as `e-oot` does (row 3);
    `ev-term` and `eval-branches` pass `eval-block`'s result through.
  - The eight built names move onto `EvP`: `+ - *` unchanged; `/` and `%` guard
    `b = 0` to `evp-halt "div: zero divisor"` and `"mod: zero divisor"` before
    the host op; the three exits answer their one operand and `evp-err` on any
    other count.
  - Every name not yet given an arm answers on one line,
    `(evp-err (str-cat "eval-prim: unknown op " op))`. This line is the needle of
    `M-unknown` (§4) and of E343's `M-vacuous`, both replacing it with
    `(evp-val (v-i64 0))`, so the edit is defined once. The eleven `N86` names
    answer `(evp-err (str-cat "eval-prim: not modelled: " op))` through a list
    `ev-unmodelled`. An operand list of the wrong length or kind answers
    `(evp-err (str-cat "eval-prim: operands do not fit " op))`.
  - Consumers: `prog/e263-n-ary-return.prog:97-100` passes `nil` for `lits` and
    gains an `ev-halt` arm answering `nil`; `e314_eval.prog:16` passes `nil` and
    `:11` gains an `e-halt` arm printing `e-halt <why>`; `M23.old` and `M23.new`
    carry the new `eval-instr` text, differing exactly as before.
  - A header paragraph after `:22`: the op table, the halt, `v-bytes`, the
    literal table, the `N86` names. The `tal.py` sentences are untouched (row 7).
- **Check:** blob hash unchanged; Phase 65 and Phase 116 as before; a scratch
  probe reads `=i`, `band` and `nosuchop` as `ev-err` naming each (their arms are
  step 3's), `+` as 6, the exit as 3, the literal row as `v-str`, and the zero
  divisor as `ev-halt` with the probe alive.
- **Size:** M. About +90 lines in `eval.chiral`, about 10 over the consumers.

### Step 3: the thirty-five arms

- **Target:** `eval-prim`'s dispatch.
- **Change:** one arm per name, by class, each the host op of the same name
  over unwrapped operands (W3), guarded where §2 says, from the census
  definitions (`enforcement-N35.md` §2 op census) as amended by rows 1, 5 and 6:

  | class | names | operands to result | guard and edge |
  |---|---|---|---|
  | C3 | `=i <i <=i` | two `v-i64` to `(ev-con "true" nil)` or `(ev-con "false" nil)` | none; signed order |
  | C4 | `mulhi mulhu` | two `v-i64` to `v-i64` | none |
  | C5 | `shl shr sar` | two `v-i64` to `v-i64` | none; the host takes the count mod 64 (reading 3) |
  | C6 | `band bor bxor` | two `v-i64` to `v-i64` | none |
  | C7 | `str-len`, `blen`, `bget` | `v-str` or `v-bytes` (`bget` with a `v-i64`) to `v-i64` | `bget` outside `0 <= i < len` answers `evp-err` (no meaning; `diagnostics/L7` owns the floor's) |
  | C8 | `str-sub`, `bslice`, `str-cat`, `bcat`, `brepeat` | `v-str` for the `str-` pair, `v-bytes` for the rest | `str-sub` and `bslice`: `i < 0`, `j < i`, `j > len` halt as E176 names them (`bounds: nb-bslice start`, `order`, `end`); `brepeat` with `n < 0` answers `evp-err` |
  | C9 | `str-eq`, `str-find`, `str-find-from` | `v-str` operands; `str-eq` to a `Bool` constructor, the finds to `v-i64` | `str-find-from` with `start < 0` answers `evp-err` (the routine reads before the cell, `bytes.chiral:354-380`); `start > len` answers -1, the routine's defined answer |
  | C10 | `i64->str`, `str->bytes`, `bytes->str` | `v-i64` to `v-str`; `v-str` to `v-bytes`; back | none; the host `i64->str` (row 5) |
  | C11 | `pack-u32 pack-u16`, `unpack-u32 unpack-u16` | `v-i64` to `v-bytes`; `v-bytes` and an offset to `v-i64` | an unpack whose `off < 0` or `off + 4` (or `+ 2`) `> len` answers `evp-err` |
  | C12 | `adopt-fd`, `backend-open`, `be-base`, `backend-close`, `be-peek`, the three exits | identity on one operand; `backend-close` to `(ev-con "unit" nil)`; `be-peek` to `(ev-con "be-peek-r" (h h))` | none |
  | C13 | `bover` | `v-bytes`, `(ev-con "cover" (v-bytes))`, `(ev-con "pix" (v-bytes))` to `v-bytes` | none; the routine takes `n = min(blen cover, blen dst / 4)` |

  C1 and C2 are step 2's. Each host call that slices (`str-sub`, `bslice`) is
  reached only past its guard.
- **Check:** blob hash unchanged; Phase 65, Phase 116 as before; a read-only run
  of `tools/bounds-census/census.py` over the worktree in scratch classes each new
  `str-sub` and `bslice` site in `eval.chiral` C2 and none C3. The committed
  census table is a snapshot keyed to its own trees (`census.tsv:1`) and is not
  rewritten; the result goes in the commit message.
- **Size:** M to L. About +120 to +160 lines.

### Step 4: the table, the generator, the judge, the front end, Phase 142 (one commit)

**`tools/test/samples/e218/eval-ops.tsv` (new), the constants.** Plain bytes,
tab-separated, written by hand from the census definitions, never computed by a
tool (a computing tool is a second implementation, outside Axis 5's RC). Header
lines `law <id> <text>`, one per law the rows cite. Rows
`<id> <class> <op> <operands> <expect> <rank> <law-or-why>`:

- operands space-separated, each `i:<dec>`, `s:<hex>`, `b:<hex>`,
  `cover:<hex>`, `pix:<hex>`;
- `<expect>` the generator's print form: `i <dec>`, `s <hex>`, `b <hex>`,
  `c <cn>` or `c <cn> (<field> ...)`, `halt`, or `err <text>` compared as a
  prefix;
- `<rank>` `3` with a law id (`pv-meaning`), or `4` with the native measurement
  it copies and its date (`pv-derived`), for the rows where the definition is
  silent: the empty needle, a negative `pack` operand, a count of 64 or -1;
- the eleven `N86` names, one row each, class `n86`, expecting
  `err eval-prim: not modelled: <op>`, `law owner enforcement/N86`.

About 120 to 180 rows over C4 to C13 and `n86`: `mulhi`/`mulhu` from
`tools/test/mul-widen.sh` R1 to R6's products, rewritten as constants; C5 at
counts 0, 1, 63, 64, -1 over 1, -8, -1, `INT_MIN`; C6 over 0, -1, `INT_MIN`,
`INT_MAX`; C7 to C11 from the census edges and reading 3; C8's six halt rows;
C13 at coverage 0, 255, one interior byte, and the extent rows of
`tools/test/span-over.sh` G4, read at this step. C1 to C3 come from E333's table,
read in place.

**`prog/e218-eval-ops.prog` (new), the generator.** Imports `prelude/prelude`,
`prelude/string`, `ports/stdio`, `ports/fd`, `lowering/tal/ssa`,
`lowering/tal/eval`, `lowering/tal/erase`, `lowering/upper/optimize`,
`lowering/compile-back`; entry `e218-eval-ops-main`, resolved by the front end
through `judge_blob`. It judges nothing. It reads rows on stdin
(`<id> <op> <operands>`, its own stdin reader, not named `read-fd-all` or
`slurp-fd`, which `compile-all` and `module/resolve` define), and per row builds
a one-instruction TFn over parameters 0 to k, runs `tal-eval` at fuel 10 with
`lits` nil, and prints `<id> <observable>`. Fixed rows it prints after the
stdin rows:

- `G2k <name> ...`: the keys of `prim2lib-table`, read as a value;
- `G2l <id> <bool>`: `lowerable-prim?` on each op it read;
- `G3a` an unknown name, `G3b-<class>` one wrong-arity call per class, `G3d`
  `+` over a `v-str`;
- `G4a` a `tt-str` constant at index 1 of a three-string table, `G4b` at index
  3, `G4c` a `tt-word` 0, `G4d` a `tt-bytes` constant, `G4e` a `tt-i64` -5;
- `G3c` `=i` feeding a `tt-case` on `true` and `false` arms answering 1 and 0;
- `G5 <id> <before> <after>`: for each non-trap row of E333's table, the TFn
  `(i-const 0 a) (i-const 1 b) (i-prim 2 op (0 1))` evaluated, then evaluated
  after `fold`.

**`prog/gate-eval-ops.chiral` (new), the judge.** A raw entry module on E208's
floor, entry `gate-eval-ops-main`, imports as `prog/gate-n-ary-return.chiral`
does and nothing under `lowering/` (`records/author-calls.md:545`, `:698`).
Inputs on stdin:

```
tmp <dir>
table <path>                    tools/test/samples/e218/eval-ops.tsv
fold-table <path>               tools/test/samples/e333/fold-table.tsv
src <path>                      the leg's erase.chiral and compile-back.chiral, read as text
leg base <compiler> <blob>      the generator resolved over lib/
mut <label> <compiler> <blob> <src-erase>
                                the seventeen mutants of §4, in order; an edit
                                refused leaves <blob> empty and the leg red
```

Per leg it compiles the generator blob with the compiler as a child, runs it
three times: on the value rows (both tables' non-halt rows), on the C2 halt
rows alone, on the C8 halt rows alone, each in its own process so a mutant that
kills one leaves the other two read. E333's rows map `1` to `c true` and `0` to
`c false` for the comparisons and `trap` to `halt`. Every value check is
`(ex (obk-given <row>) (ob-stdout <want>) (pv-meaning <law>))` or `pv-derived`
by the row's rank; each table read is a `pv-fixed` row with its path and an
empty digest (E333's labelling, `docs/elements/specs/E333-fold-rules-SPEC.md:67`). Values compare as text;
the judge computes nothing on an operand. Deadlines are the judge's: compile 120
s, run 20 s.

**`tools/test/eval-ops.sh` (new), the front end.** `n-ary-return.sh`'s shape: it
sources `judge.sh`, exports `CHIRALITY_NO_CACHE=1`, resolves the generator over
`lib/` and over a fresh scratch copy per mutant with one `edit` each (needle once,
file changed, else the blob is emptied and the leg reads red), removes each
scratch tree once its blob exists, builds the judge with `judge_build
"$REPO/prog/gate-eval-ops.chiral" gate-eval-ops-main "$S/judge"` and runs it last
under `ulimit -s unlimited`. No compiler generation: every mutant reaches the
generator through its imports. No `timeout` and no stderr file (`:546`, `:547`).

**`tools/test/run-tests.sh`:** one line, `run_phase 142 "the reference evaluator
answers every lowerable op from its definition (E218)" eval-ops.sh`. Where the
working copy carries another lane's hunks in that file, the commit carries this
hunk alone (`git apply --cached`, commit without a pathspec).

- **Size:** L. Table 120 to 180 rows; generator 200 to 280 lines; judge 400 to 500
  (E333's 450 to 550 on the same floor); front end 120 to 160.

### Step 5: measure, pin, record

- Run Phase 142 alone through `tools/contain/contain.sh`, one heavy job on the
  machine. Measured parts: the generator's closure compiles uncached in 0.83 s at
  a 77 MB peak, so eighteen legs are about 15 s plus the judge. Record wall time
  and peak in the commit message.
- Pin each mutant's red set from the run, each a subset of the families §4
  predicts; a red outside its family is a defect in the arm or the mutant, fixed
  before the pin.
- On the way out: the roster row `enforcement/N35` to `built` with the date and
  what was measured; `docs/elements/ledger.md` E218 to `built` naming Phase 142;
  the catalog row's state column, where its "40" and `r-err` read 54 (43
  modelled, 11 `N86`'s) and `ev-err`; `docs/definitions/status-ledger.md` at its
  rung; a `records/enforcement-arc.md` row, six fields, for §2 rows 1, 4, 5, 6,
  7, 16 and 17 against the design's text.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase runs `tal-eval` on an op. At HEAD 46 of the 54
  lowerable names answer `v-i64 0`, a zero divisor kills the evaluator (SIGILL,
  exit 132), and a string constant reads as its index (§2 rows 2 and 3).
- **Named phase:** Phase 142, `tools/test/eval-ops.sh`.
- **Rows** (counts pinned at step 5):

  | row | checks |
  |---|---|
  | K1, K2 | each table reads, non-empty, its header's laws cover every row's law id (`pv-fixed`) |
  | R0, R0h2, R0h8 | each base-leg run exits 0 and prints one line per row it was handed |
  | V-C1 to V-C13 | every value row of the class agrees, E333's 496 non-trap rows under C1 to C3 |
  | H2 | E333's 16 zero-divisor rows answer `halt` with the process alive |
  | H8 | C8's six bounds rows answer `halt` |
  | N86 | each of the eleven names answers `err eval-prim: not modelled: <op>` |
  | G2 | `G2k`'s keys, together with the quoted names in the leg's `op-parse` and `lowerable-prim?` text, equal the op set of both tables, the `n86` rows included |
  | G2l | every table op is `lowerable-prim?` |
  | G3a, G3b, G3d | an unknown name, a wrong count per class and an ill-kinded operand answer `err` naming the op |
  | G3c | `=i`'s answer takes a `tt-case` arm |
  | G4a to G4e | the literal table and the constant types |
  | G5 | each of fold's 496 rows evaluates to one observable before and after `fold` |
  | MU1 to MU17 | each mutant's red set equals its pin |

- **Mutants**, one edit each in a scratch copy, the generator rebuilt over it:

  | mutant | edit | must redden |
  |---|---|---|
  | MC1 | `*` computes `(+ a b)` | V-C1, G5 |
  | MC2 | `/` swaps its operands ahead of its guard, so a zero first operand halts and the value run lives | V-C2, G5 |
  | MC3 | `<i` computes `(<=i a b)` | V-C3, G5 |
  | MC4 | `mulhu` calls `mulhi` | V-C4 |
  | MC5 | `shr` calls `sar` | V-C5 |
  | MC6 | `bxor` calls `bor` | V-C6 |
  | MC7 | `blen` answers one more | V-C7 |
  | MC8 | `str-cat` swaps its operands | V-C8 |
  | MC9 | `str-find-from` ignores its start | V-C9 |
  | MC10 | `str->bytes` answers `v-str` | V-C10 |
  | MC11 | `pack-u16` calls `pack-u32` | V-C11 |
  | MC12 | `be-peek`'s second field the empty string | V-C12 |
  | MC13 | `bover` passes `pix` where `cover` goes | V-C13 |
  | M-unknown | the unknown-op line answers `(evp-val (v-i64 0))` (E343's `M-vacuous`) | G3a |
  | M-lit | `i-const` answers `v-i64` whatever its type | G4a, G4b, G4d |
  | M-halt | `/` drops its zero-divisor guard | H2, R0h2 (the process dies) |
  | M-oplist | `erase.chiral`'s `prim2lib-table` gains `(pair "e218-extra" "nb-id")` | G2 alone |

  Seventeen, as the design counts them (`enforcement-N35.md` §5): one per class,
  and the four its gate names.
- **Expected:** `eval-ops: N passed, 0 failed`, N pinned at step 5.
- **Done when:** `bash tools/test/eval-ops.sh` run contained prints `0 failed`
  with every MU row green, Phase 142 is dispatched by `run-tests.sh`, Phases 65
  and 116 read as before, and the compiler blob's hash equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the eleven region-buffer allocators and a crossing model in the evaluator:
    `enforcement/N86` (`docs/arcs/enforcement-arc.md:1693`), which replaces the
    eleven `n86` rows when it lands;
  - `tal-eval` against a native run over this table, the 32 ops outside fold's
    eight: unrostered (design residue, `docs/banks/verification.md:485`, `:643`);
  - a defined answer for `bget`, the unpacks and `brepeat` out of range:
    `diagnostics/L7` and E176's residue (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:510-511`); the arms and
    rows follow when one lands, as decision 4 provides;
  - the header's `tal.py` sentences: E330;
  - one prim dispatch shared with `interp`: `lowering-and-emit/LE32`;
  - the golden-model question, `records/author-calls.md:602`, unreviewed and not
    blocking (design decision 8);
  - the WebAssembly reference interpreter's outcomes pinned: one `research` run
    (§2 prior art).
- **Follow-on:** E343 builds on this (its step 0 reads the names above; its step
  1 finds its renames done); E333's table is shared, so a change to a C1 to C3
  definition changes one file; `enforcement/N23`'s verdict and `enforcement/N13`'s
  relation each read `ev-halt` and `v-bytes`; `E345` owns the `i-cast` identity
  arm and `N13`'s element its test, blame and data table, beside `lits` (§2 row
  20); `independent-judgment/J9`'s check
  reads `ev-err` alone as a failure.
- **NEEDS-AUTHOR:** none. Every disposition above rests on a settled document or
  the design's own rule.
- **Related:** [[arcs/parts/enforcement-N35]] · [[arcs/enforcement-arc]] ·
  [[banks/verification]] shards 7 and 9 · [[records/findings]] FD-55, FD-57,
  FD-63, FD-137 · [[tal-spec]] · E18, E71, E176, E208, E259, E263, E264, E273,
  E294, E314, E330, E333, E334, E343, E345.
