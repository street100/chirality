---
element: E343
slug: rewrite-check
title: "**The per-rewrite value check: every rewrite opt-tfns adopts agrees with its input under tal-eval over a named corpus, or is refused**"
design: arcs/parts/enforcement-N23.md
status: draft
updated: 2026-11-18
---

# E343 SPEC: **The per-rewrite value check: every rewrite opt-tfns adopts agrees with its input under tal-eval over a named corpus, or is refused**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N23.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-18 against `117bde65` (`lib/` as `25b0c242`, E270 landed,
`bin/chirality-bin` `6b355a06`). Every measurement below is a single
`bin/chirality` call under `tools/contain/contain.sh`, `ulimit -s unlimited`, from
scratch probes outside the tree; none is committed and no generation was built.

## 1. Deliverable

- **After this runs:** Phase 140 runs every rewrite the shipping path adopts, over
  a named corpus, under the reference evaluator on its input and on its output,
  and reddens on a disagreement, on a vacuous, unreached or exhausted rewrite no
  residue entry accounts for, and on each of six run mutants; `M-dead`, the
  shipping loop adopting `(dead (fold t))`, reddens it.
- **Chosen shape:** the design as ruled (§7.1, §7.4, §7.6): Axis 1 Shape P, built
  after `E218`; Axis 2 Shape W at two grains, per TFn and per pass; Axis 3 Arm B,
  the gate, with the in-compile half `enforcement/N43`'s
  (`records/author-calls.md:117`, ruled 2026-09-29; `:558`). Three pieces, as the
  design's corrected size table splits them (`enforcement-N23.md:483-487`): a run
  module that renders both sides and judges nothing, a subject root that prints
  both renderings per rewrite and entry, and a native judge on `E208`'s floor
  importing nothing under `lowering/`, holding the verdict and a census-gate
  residue under `docs/decisions/decision-census-gates.md`.
- **Which TFns it checks, and why (the round question).** The subject follows
  `ca-round`'s rounds (`lib/lowering/compile-all.chiral:33-64`) as `E344` does
  (`docs/arcs/parts/enforcement-N12.md:191`, Q2, Shape B), and checks the TFns of
  the `(TFn, NFn)` pairs `prune-fix` leaves in the round that emits, or in the
  last round of a root that refuses (`:202`, Q13). Each round's lines print before
  that round emits, and the judge reads the last round (`:203`, Q14), because
  `emit-elf-m` aborts the process on an unknown label. The design's §7.1 "before
  side" read `lower-pool` and `prune-fix` once (`enforcement-N23.md:381-392`),
  which is round one; six `e256` fixtures ship from rounds 2 and 3
  (`enforcement-N12.md:137-140`, `:416`), so round one alone would check TFns that
  do not ship and miss TFns that do. The rewrite is the same `opt-tfns` in every
  round (`lib/lowering/compile-back.chiral:275`, inside `lower-pool`, which
  `back-program-x` calls at `:442`); following the rounds changes which TFns are
  read, never what a rewrite is. A byte witness binds the read TFns to what
  `compile-all` ships, as `E344`'s does.
- **Non-goals:** the check inside every compile (`enforcement/N43`); a crossing in
  the evaluator (`enforcement/N86`); `dead`'s repair (`enforcement/N7`); the
  evaluator's op table, halt and literal table (`E218`); a rewrite at erase over
  `NInstr` (`enforcement/N50`); arguments drawn from types (Shape T, refused for
  the gate, `enforcement-N23.md:217-221`; `N43`'s). Residue lives in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/eval.chiral:34`, `:32`, `:134` | the run module and the subject import `eval` beside `compile-back` (§7.4 size table); the `r-ok`/`r-err` collision was priced against `N43`'s closure only (§7.2, `enforcement-N23.md:422`) | four names collide with the subject's closure. Measured: a root importing `lowering/compile-front`, `lowering/compile-back` and `lowering/tal/eval` fails `load: r-ok checked against a different data type`; with `r-ok`/`r-err` renamed it fails on `v-con`. A name scan over the resolved closure of `compile-all`, `upper/optimize`, `evidence/blob-owner` and `tal/ssa` (1,125,527 B) finds exactly `r-ok`, `r-err` (`RR`, `lib/surface/sexp.chiral:19-21`), `v-con` (`Value`, `lib/typing/kernel.chiral:32`) and the def `eval-term` (`kernel.chiral:449`, `:775`). With all four renamed (`ev-ok`, `ev-err`, `ev-con`, `ev-term`, and `r-oot` to `ev-oot` so `RunR` reads as one family) the evaluator loads beside that closure and `tal-eval` answers `42` on a one-instruction TFn; build 5 s at 676 MB | **constrains**: a rename step before the module, `E263`'s precedent for `zeros` (`eval.chiral:69`) |
| `eval.chiral` consumers | none named | two importers, `prog/e263-n-ary-return.prog:97-100` (`r-ok`, `r-err`, `r-oot`) and `tools/test/samples/e314/e314_eval.prog` (`ER` only, untouched); Phase 116's `M23` needle is the whole `eval-instr` def, text that holds `r-ok`, `r-err`, `r-oot` and `v-con` (`tools/test/samples/e314/mut/M23.new`, `.old`; applied by `tools/test/guard-audit.sh:144`) | **constrains**: the rename carries those three files. `eval.chiral` is outside `prog/compiler.prog`'s closure (`(def tal-eval` and `(def eval-prim2` occur 0 times in its 1,110,879 B blob), so no generation is owed; the blob hash is the check |
| `eval.chiral:93-106`, `:130`, `:147-148` | Shape P: `E218` lands first (§7.1 Axis 1) | at HEAD `eval-prim2` answers `(v-i64 0)` for 46 of 54 op names (`:99`, `:106`), `tal-eval` takes no literal table (`:130`), and `/` evaluates through the prelude's own `/` (`:104`), so a zero divisor reaches the native division with no halt to answer. `E218` is `design` (`docs/elements/ledger.md:489`), has no SPEC, and is not in the landing order this SPEC was handed | **constrains**: step 0 stops unless `E218` is built; every name its build adds (the literal-table parameter, the halt constructors, `v-bytes`, the undefined-op message, the refusal arm `M-vacuous` reverts) is read at step 0, not guessed here |
| `lib/lowering/compile-back.chiral:250-254`, `:259-275`, `:217-223`, `:432-450` | after side through `lower-pool` and `prune-fix`; before side by `compile-fn` under `lower-pool`'s arguments (§7.1) | as assumed, and `back-program-x` builds those arguments at `:434-437` (`program-lits`, `app-ts (nprims->table nprims) prim-table`, `def-sigs`, `ndatas->ddatas`), refuses on `seam-offender` first (`:439-440`), and answers the dispatcher-arm `fails` the next round reads (`:446-450`) | **constrains**: per round the subject calls `back-program-x` for the `BR` and `fails`, and `lower-pool` plus `prune-fix` with the same four arguments for the pairs, as `E344`'s Reading 8 root does |
| `lib/lowering/compile-all.chiral:28-32`, `:33-64` | round one (§7.1) | `exn-new` and `exn-count` are importable; the round test is `emit-elf-m`'s answer (`:51`) | **constrains**: the subject repeats `ca-round`'s control; §1 states why |
| a "fold changed `t`" test | "A TFn `fold` leaves unchanged is skipped" (§4 Shape W, `enforcement-N23.md:156-157`) | no TFn equality or printer exists under `lib/` or `prog/` | **constrains**: the run module carries a canonical TFn text over `lib/lowering/tal/ssa.chiral:22-51`; equal texts are an unchanged TFn. The same text serves the replica row |
| the corpus (§3 item 3: "the program behind E174's G4 rows") | the falsifier runs through pure ops the evaluator lacked (§2 reading 3, "read from source and was never run", `enforcement-N23.md:81-89`) | measured: over G4's nine nodes (`tools/test/row.sh:200-214`) with a pure entry `e343-width` calling `rnd-cols`, `fold` changes **0 of 113** TFns and `(dead (fold t))` changes **5**: `if` loses an unused constant, and `render-to-ansi`, `render-to-ansi-full`, `render-to-ansi-full-faces` and `rnd-emit-headers` each lose every unused `put`. `droppable?` drops any `i-prim` whose destination is unused (`lib/lowering/upper/optimize.chiral:178`), so EN-24's nine G4 failures are row.sh's `ez-line` losing its `put`s (`row.sh:275-281`), an effect, which `tal-eval` cannot see (`eval.chiral:11`) and reads vacuous | **constrains**: a corpus scoped to G4 reddens under `M-dead` through the residue only. `dead` has a second class the evaluator does see: measured on a fixture, `(let (u (/ a b)) a)` lowers to `(i-prim 2 "/" (0 1))` and `dead` drops it (`{P,2,/,0,1;R0}` to `{R0}`), likewise `%`. Under `E218`'s halt on a zero divisor that is a halt against a value, which disagrees. The corpus carries that fixture, so `M-dead` reddens on a disagreement |
| `prog/compiler.prog` as a corpus member | not named | measured, round one: `fold` changes **14 of 2,049** TFns, among them `imm32?`, `pow2-k`, `pow2-k-go`, `I64-MIN`, `x-prologue`, `x-add-rsp`, `x-sub-rsp`, `x-div-imm`, `x-mod-imm`, each over `I64` parameters; front, lower and render 4 s at 994 MB. No `buf-*`, `hbuf-*` or `bbuf-*` op occurs in its shipped pool or the G4 program's | **constrains**: the compiler joins the corpus so the gate reads `fold`'s real shipping rewrites (the G4 program has none); its effectful roots stay out of the entry list. Shape W's cost is 14 rewrites, so Shape R stays deferred (`enforcement-N23.md:404-406`) |
| `lib/evidence/gate-judge.chiral:296-351` | the census-gate residue (§7.6) | `GjEntry`, `GjFinding` and `gj-residue` exist; `E332` keys a site by declaring module and name through `evidence/blob-owner` in the census process (`docs/elements/specs/E332-peel-census-SPEC.md:62`; `lib/evidence/blob-owner.chiral:224-238`) and keeps the residue at `tools/test/census/<name>-residue.chiral` (`:287`) | agrees; this SPEC takes `E332`'s key and file form |
| new `prog/*.prog` and `tools/test/samples/*.prog` roots | not named | `E208`'s reach census reddens on a `prog/*.prog` no run-set script names (`tools/test/census/gate-reach.chiral:14-17`); a judge no `judge_build` reaches reddens G7 and G8 (`docs/elements/specs/E333-fold-rules-SPEC.md:253-255`); `E332` and `E344` count every `compile-main` root under `prog/` and `tools/test/samples/` | **constrains**: subject, judge, front end and phase line land in one commit; the two fixtures enter `E332`'s and `E344`'s populations and must peel and check clean there |

- **Constraints carried into §3:** the four-name rename and its three consumers
  first (step 1); `E218` built before anything else (step 0); names at HEAD where
  `E330` has renamed (`lib/lowering/tal/` to `lib/lowering/lower/`, `tal-eval` to
  `lower-eval`, `lower-pool` to `lowering-pool`, `TalTy` to `LowerTy`,
  `docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:242`, `:409`,
  `:418-421`); the subject repeats the round control; the corpus carries a
  trapping-drop fixture; one commit for subject, judge, front end, residue and
  phase.
- **Refusals:** none. Every target admits the chosen shape. The measured
  mechanism of EN-24's failures contradicts the design's §2 reading 3; that is a
  finding for a `revisit` (§5), and the shape stands, since the design's §7.6
  already reads a dropped crossing as vacuous and owned by `N86`.

### Prior art

The gate half's precedent is pinned in the design: FD-55 §1, nanopass running each
pass's evaluable language (`records/findings.md:1479-1486`), and §4, Alive2 over
LLVM's unit tests (`ALIVE2PLDI:33`); FD-186, regalloc2's checker run on every fuzz
case (`RA2FUZZION:77`, `records/findings.md:5965`). The stale-entry block is
FD-32's (cited by `enforcement-N12.md:424`). Generator and judge apart is the
tree's own `E263` (`prog/e263-n-ary-return.prog:1-9`,
`prog/gate-n-ary-return.chiral:15-21`).

**Owed research, not blocking:** how published optimizers treat an unused
instruction that may trap. `records/findings.md` was grepped for `binaryen`,
`implicit trap`, `traps-never`, `isSafeToSpeculat`, `trivially dead` and
`trapping`; no row pins it. It bears on `enforcement/N7`'s repair of `dead`
(Binaryen's traps-never-happen mode, LLVM's treatment of `sdiv` under undefined
behaviour) more than on this gate, whose verdict follows `E218`'s definition of
`/` and `%`.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, order, re-reads (no edit)

- Build on the tree as it stands, in a worktree of HEAD if other lanes hold
  uncommitted `lib/`, `prog/` or `tools/test/` hunks. Record HEAD and
  `bin/chirality-bin`'s hash.
- **`E218` built, or stop.** Read its landed `eval.chiral`: the `tal-eval`
  signature with the literal table (its Axis 3 L1, `enforcement-N35.md:325`), the
  halt constructors and their payload, `v-bytes`, the undefined-op message and
  the op name it carries, and the arm that refuses an undefined op (the text
  `M-vacuous` reverts). Every later step uses those names.
- **Order-conditional reads**, each on the landed tree:
  - `E330` landed: take every renamed path and name.
  - `E344` landed: read `prog/tfn-census.prog`'s round control. If it lives in an
    importable `lib/` module, step 3 imports it; if it is in the root, step 3
    repeats it, guarded by its own witness. Read `E344`'s residue file and judge
    for helpers step 3 can reuse.
  - `E333` landed: read its mutant table for a `fold-cmp` edit; `MF` (§4) takes
    the same needle and replacement where one exists, so the edit is defined once.
  - `E266`, `E176`, `E315` b to d, `E328`, `E283`, `E331`, `E332`, `E335`, `E337`,
    `E338`: re-read every `file:line` in §2. A change to `compile-back`,
    `compile-all`, `compile-front`, `optimize` or `eval` re-derives the row it
    touches before step 1.
- Re-grep `run_phase` lines and every SPEC for `Phase 140`, `phase 140` and
  `run_phase 140`. On a collision take the next free number in every file this
  SPEC names.
- Take the compiler blob's hash with a non-empty check:
  `chirality_blob_file "lib:prog" prog/compiler.prog > B && [ -s B ] && sha256sum B`.
  Steps 1 to 3 compare against it.
- Re-measure §2's three readings with scratch probes outside the tree: the
  collision scan; `fold`'s changed-TFn count over the compiler's round one (14);
  `(dead (fold t))`'s over the G4 program (5) and over the trap fixture's
  unused `/` and `%`. A moved count is recorded and carried into step 3's pins.

### Step 1: the evaluator's colliding names renamed

- **Target:** `lib/lowering/tal/eval.chiral` (`RunR` at `:34`: `r-ok`, `r-err`,
  `r-oot` to `ev-ok`, `ev-err`, `ev-oot`; `Val`'s `v-con` at `:32` to `ev-con`;
  `eval-term` at `:134`, `:233`, `:155` to `ev-term`), plus any name `E218` added
  that the step 0 scan finds colliding; `prog/e263-n-ary-return.prog:97-100`;
  `tools/test/samples/e314/mut/M23.new` and `M23.old`, the same renames in both,
  so the needle still matches and the mutant still differs. A name `E218` or
  `E330` already renamed is skipped.
- **Change:** a rename; no behaviour moves. A header line beside `:69`'s names the
  four and why (they collide with `sexp` and `kernel`, which load with the front).
- **Check:** the compiler blob's hash equals step 0's (eval is outside the closure,
  so no generation is owed); Phase 65 (`n-ary-return.sh`), Phase 116
  (`guard-audit.sh`) and `E218`'s phase read as before, `M23` still on its pinned
  red set; a scratch root importing `lowering/compile-all`, `lowering/upper/optimize`,
  `evidence/blob-owner` and `lowering/tal/eval` loads.
- **Size:** S. About 30 changed lines across four files.

### Step 2: the run module

- **Target:** `lib/lowering/tal/rewrite-check.chiral` (new), imports
  `prelude/prelude`, `prelude/string`, `lowering/tal/ssa`, `lowering/tal/eval`,
  `lowering/tal/crossing-wraps`. It judges nothing.
- **Change:**
  - `rc-tfn-text : TFn -> Str`, canonical, tab-free and newline-free: every
    constructor of `TalTy`, `Instr` (all ten, `i-sget`/`i-sput` with their
    `SlotW`), `Block`, `TalTerm`, `Branch` and `TFn` with every field, in
    declaration order, op names and constructor names written as hex where they
    may hold a space (`"seal-arr exit"`).
  - `rc-run-text : RunR -> Str`: `ok <v>,...`, each value `i<n>`, `s<hex>`,
    `b<hex>` for `v-bytes`, `c<hex>` for a cell **dereferenced through its own
    side's store** (cell ids are allocation order, `eval.chiral:188`), `k<cn>(...)`
    for `ev-con`; `err <hex msg>`; `oot`; `halt <name>` per `E218`'s constructor.
  - `rc-err-class : Str -> Str` over an `err` message: the op `E218`'s
    undefined-op message names, classed `crossing <op>` when `cw-lookup` finds it
    in `crossing-wraps` (`lib/lowering/tal/crossing-wraps.chiral:22`, `:70`),
    `alloc <op>` for the eleven region-buffer rows
    (`lib/lowering/tal/erase.chiral:194-199`), `op <op>` for any other op, and
    `other` for a message naming no op.
  - `rc-swap : (List TFn) TFn -> (List TFn)`, by name; `rc-reaches : (List TFn)
    Str Str -> Bool`, the static `i-call` graph from an entry (the walk
    `block-calls` does, `compile-back.chiral:159-166`).
  - `RcEntry` = `(rc-entry (fn Str) (args (List Val)))`; `RcObs` = an entry index,
    both renderings and the input side's class.
  - `rc-run-tfn : I64 (List Str) (List TFn) TFn (List RcEntry) -> (List RcObs)`:
    the per-TFn grain. For each entry that reaches the rewritten TFn, `tal-eval`
    under `(prog (rc-swap shipped before))` and under `(prog shipped)`, the entry
    looked up in each side's own list.
  - `rc-run-pass : I64 (List Str) (List TFn) (List TFn) (List RcEntry) -> (List
    RcObs)`: the per-pass grain, every entry under the pool before and the pool
    after. `N43` and the pool passes reuse both (`enforcement-N23.md:340-344`,
    `:365-380`).
  - The fuel is a parameter; the subject passes 10,000. Fuel bounds call depth
    (`eval.chiral:177`), and the deepest corpus recursion measured from source is
    `pow2-k-go`'s, under 64.
- **Check:** outside the closure (the blob hash equals step 0's); a scratch root
  (not committed) importing it beside `lowering/compile-all` builds and renders a
  hand-built TFn and a run. The module has no importer until step 3; no gate
  counts `lib/` modules by importer.
- **Size:** M. 160 to 220 lines.

### Step 3: subject, corpus, judge, front end, residue, Phase 140 (one commit)

**`prog/rewrite-check.prog` (new), the subject.** Imports `prelude/*`,
`ports/stdio`, `ports/fd`, `ports/ports`, `lowering/compile-all` (which carries
`compile-front`, `compile-back` and `compile-emit`), `lowering/tal/rewrite-check`,
`evidence/blob-owner`. It judges nothing. Stdin: lines `entry\t<tfn>\t<arg>...`
(`i<n>` or `s<hex>`), a line `blob`, then the corpus program's resolved blob.
Per round `k`, as `ca-round` (`compile-all.chiral:33-64`), entry `compile-main`:

1. `front-round`, then `back-program-x` for the `BR` and `fails`; on `seam-offender`
   or `br-err`, print `refused\t<k>\t<hex msg>` and stop.
2. `lower-pool` and `prune-fix` under `back-program-x`'s four arguments
   (`compile-back.chiral:434-437`): the shipped pairs. For each def,
   `compile-fn` under the same `cenv` gives the before side, as
   `prog/optimizer-census.prog:153-163` does.
3. Print, tab-separated:
   - `round\t<k>`;
   - per shipped TFn: `t\t<k>\t<name>\t<owner>\t<before>\t<shipped>\t<replica>`,
     the texts `rc-tfn-text` of the before TFn, the shipped TFn and `(opt-tfns
     (cons before nil))`'s TFn; `<owner>` is `bo-owner` of the name, or of its
     prefix before the first `$` when non-empty, else the root's path
     (`E332`'s rule, `E332-peel-census-SPEC.md:62`);
   - per shipped TFn whose before text differs from its shipped text, per entry
     that reaches it: `e\t<k>\t<name>\t<ix>\t<before-run>\t<after-run>\t<class>`
     from `rc-run-tfn`; with no reaching entry, `u\t<k>\t<name>`;
   - per entry, the pass grain over the whole round: `p\t<k>\t<ix>\t<before-run>\t<after-run>\t<class>`;
   - per entry not found in the shipped set: `entry-missing\t<k>\t<name>`.
4. `emit-elf-m` on the shipped pairs' NFns; on `elf-ok` write `<k>.elf` in the
   working directory and print `emit\t<k>\tok`; on `elf-err`, `exn-new` the
   `fails`, re-round when the count grew, else print `emit\t<k>\trefused`.
5. After the last round, `compile-all` over the same source and entry: `ca.elf`
   and `ca\tok`, or `ca\trefused`.

**Size:** L. 220 to 300 lines (`E344`'s round root measured 107 lines; this adds
the before side, the texts, the entries and the two grains).

**The corpus, `tools/test/samples/e343/` (new).**

- `widths.prog`: G4's nine nodes as `row.sh:200-214` writes them, `ez-pick` over
  1 to 9, the pure entry `e343-width (-> I64 I64)` = `rnd-cols (ez-pick i)`, and a
  `compile-main` in `row.sh:275-281`'s `ez-line` form, so `dead`'s `put` drop is
  in the corpus by construction.
- `trap.prog`: `e343-ud` = `(let (u (/ a b)) a)`, `e343-um` = `(let (u (% a b)) (+ a
  1))`, `e343-cmp` = `(case (<i 3 4) (true (+ a 1)) (false a))` (a folded
  comparison and a case on a known constructor, `optimize.chiral:69-74`, `:92`,
  `:146`), and `e343-cx (=> I64 I64)` = the same case with a `put` in its true
  arm, a `fold` rewrite whose input side reaches a crossing. Measured at HEAD:
  `fold` changes `e343-cmp`; `(dead (fold t))` changes all four of
  `e343-ud`, `e343-um`, `e343-cmp` and `compile-main`.
- `corpus.txt`: `prog <path> <label>` lines, each followed by its `entry <tfn>
  <args>` lines. Members: `widths` (`e343-width` at 1 to 9); `trap` (`e343-ud` at
  `7 0`, `7 2`; `e343-um` at `7 0`, `7 3`; `e343-cmp` at `0`, `5`, `-1`;
  `e343-cx` at `1`); `compiler`, `prog/compiler.prog`, entries at each `fold`
  rewrite of §2 whose parameters are all `I64` (`imm32?` at -2147483649,
  -2147483648, 0, 2147483647, 2147483648; `pow2-k` and `pow2-k-go` at 0, 1, 2, 6,
  4096, -8; `I64-MIN`; `x-prologue`, `x-add-rsp`, `x-sub-rsp` at 0, 8, 4096;
  `x-div-imm`, `x-mod-imm` at 2, 7, 4096), each signature re-read from the `t`
  lines at step 0; `e256`, `tools/test/samples/e256_lam_names_refused.prog`, which
  ships from round 3 (`enforcement-N12.md:416`), no entries.

**`tools/test/census/rewrite-residue.chiral` (new, key `rewrite-residue`).** The
`gate-reach.chiral` form: a header naming E343 and this SPEC, the owners read and
cited, and `(def rewrite-residue-entries (List GjEntry) ...)`. A site is `<label>
<owner>::<name> <class>`, the class one of `vacuous-crossing`, `vacuous-op`,
`vacuous-alloc`, `vacuous-other`, `unreached`, `exhausted`. Owners by class
(`enforcement-N23.md:524`): `vacuous-crossing`, `enforcement/N86`
(`docs/arcs/enforcement-arc.md:1693`); `vacuous-op`, `enforcement/N35`;
`vacuous-alloc`, the row §5 says is owed; `vacuous-other` (the input side errs
on a corpus argument for no op) and `exhausted`, `enforcement/N23`, this row's
corpus; `unreached`, `enforcement/N43` (`:597`). The entries are written from
the base leg's first run, each with its reason.

**`prog/gate-rewrite-check.chiral` (new), the judge.** A raw entry module, entry
`gate-rewrite-check-main`, imports `prelude/*`, `ports/*`, `runtime/proc`,
`evidence/gate-judge` and `rewrite-residue`; nothing under `lowering/`
(`records/author-calls.md:545`). Stdin lines from the front end:

```
tmp <dir>
corpus <path>                         tools/test/samples/e343/corpus.txt
blob <label> <path>                   each member resolved once over lib/
subject base <elf>
mut <label> <elf> <base-src> <mut-src>    an absent <elf> or an empty <mut-src> reads red
```

Per leg it writes each member's stdin under `tmp` (the entries, `blob`, the blob)
and runs the subject as a child in a directory of its own (`E263`'s form),
deadline 300 s for `compiler` and 60 s for the rest, every deadline here. The base
leg runs all four members; a mutant leg runs `widths`, `trap` and `e256`. It reads
the last round's lines and computes, per rewrite site: drop each entry whose
before-run is `err` or `oot`; with none left, the site is vacuous of the first
dropped entry's class, or `unreached` on a `u` line; otherwise, over the
remaining entries, a before-run against an after-run `oot` is `exhausted`, against
an after-run `err` or an unequal run it is a disagreement, and equal runs agree;
disagree outranks exhausted, which outranks agree. The `p` lines take the same
rule per entry.

**`tools/test/rewrite-check.sh` (new), the front end.** Header in the form of
`tools/test/registration.sh:1-30`: suite phase 140, what it lists, no `timeout`
and no stderr file (`records/author-calls.md:546`, `:547`). It sources
`tools/test/judge.sh`, exports `CHIRALITY_NO_CACHE=1`, builds the subject with
`$CC` (default `bin/chirality-bin`) from `prog/rewrite-check.prog` over `lib/`
as a program under test (`E332`'s census role), resolves each corpus member once
over `lib/`, builds each mutant's subject over a scratch copy with one edit
(`edit`: the needle occurs once and the file changed, else the source is emptied
and the leg reads red), removes each scratch tree once its ELF exists, then
`judge_build "$REPO/prog/gate-rewrite-check.chiral" gate-rewrite-check-main
"$S/judge"` and runs it last under `ulimit -s unlimited`. No compiler generation:
every mutant reaches the subject through its imports (`enforcement-N23.md:520`).

**`tools/test/run-tests.sh`:** one line, `run_phase 140 "every rewrite the
shipping path adopts agrees with its input under the reference evaluator (E343)"
rewrite-check.sh`. Where the working copy carries another lane's hunks in that
file, the commit carries this hunk alone (`git apply --cached`, commit without a
pathspec).

- **Size:** L. Subject 220 to 300, judge 450 to 550 (`E333`'s 450 to 550 on the
  same floor), front end 120 to 160, fixtures and corpus about 80, residue 20 to
  40 lines.
- **Check:** §4.

> Steps 1 and 2 touch `lib/` files outside `prog/compiler.prog`'s closure; the
> build rule's generations are owed on a change to the compiler's own sources, and
> the blob hash, equal to step 0's after each step, is the evidence none changed.
> A hash that moves stops the step: the closure has grown, and the generations of
> [[working-discipline]] are owed before anything else.

## 4. Conformance gate

- **Baseline:** no phase evaluates a rewrite. `tools/test/opt-census.sh` types the
  folded TFns under `ck-fn`, is dispatched by no phase and fails at HEAD (PRB-226,
  owner `E344`); nothing under `prog/` or `tools/` imports `eval` beside the
  lowering.
- **Expected:** Phase 140 green, the rows below passing on the base leg and each
  mutant leg reddening its pinned set.

| row | asserts |
|---|---|
| C0 | the subject ran over every member, printed a `round` line and an `emit` line, and no `entry-missing` |
| W | per member, the last round's `<k>.elf` equals `ca.elf` byte for byte, both non-empty (`E344`'s witness; blind to a TFn difference erasure drops) |
| REP | every `t` line's replica text equals its shipped text |
| F | `trap`'s `e343-cmp` rewrite agrees, three entries evaluated |
| VAC | `trap`'s `e343-cx` rewrite reads `vacuous-crossing`, the op `put` |
| P | no `p` line disagrees |
| V | no rewrite disagrees; a failure prints the member, the TFn, the first differing entry and both runs |
| RES | `gj-residue` over the base leg's sites and `rewrite-residue-entries` finds nothing; on failure the view of `decision-census-gates.md:48-51`, member then module then TFn, each with why it blocks and the line to add or delete; on a pass the full tree |

| mutant | edit | red set, at least |
|---|---|---|
| MD (`M-dead`) | `compile-back.chiral:254`, `(cons (fold t) (opt-tfns r))` to `(cons (dead (fold t)) (opt-tfns r))` | V and P (`e343-ud` and `e343-um` at `7 0`: a halt against a value), RES (the `put` drops read `vacuous-crossing`, unlisted) |
| MV (`M-vacuous`) | `eval.chiral`, `E218`'s undefined-op arm answers `(v-i64 0)` | VAC (`e343-cx` agrees), RES (its entry goes stale) |
| MF | `optimize.chiral`, `fold-cmp`'s `<i` arm answers the inverse (`E333`'s needle where it has one) | F, V, P |
| MR | `prog/rewrite-check.prog`, the before side's `cenv` built with an empty literal table | REP |
| MW | `prog/rewrite-check.prog`, the re-round arm stops after round one | W (`e256` refuses at round one while `compile-all` emits) |
| MU | `prog/rewrite-check.prog`, `rc-reaches` called with the entry's own body only, no callees | RES (transitively reached rewrites turn `unreached`, unlisted) |

Each mutant's whole red set is pinned in the judge's header from the first run;
where it differs from this table's column, the header says why, as
`prog/gate-n-ary-return.chiral:50-52` does. `N49` derives more from the code.

- **Named phase:** Phase 140, `tools/test/rewrite-check.sh`.
- **Mutant:** MD, the design's falsifier. It reddens V through `dead`'s dropped
  trapping division, the class the evaluator sees once `E218` halts on a zero
  divisor, and RES through the dropped `put`s it cannot see, which
  `enforcement/N86` owns.
- **Done when:** Phase 140 reads green on HEAD with every row passing, each of the
  six mutant legs reddens exactly its pinned set, Phases 65 and 116 read as before
  step 1, and the compiler blob's hash equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The check inside every compile: `enforcement/N43`
    (`docs/arcs/enforcement-arc.md:597`; `records/author-calls.md:117`, `:558`).
    It reuses `rc-run-tfn` and `rc-run-pass`. Every `unreached` site is its.
  - A crossing in the evaluator: `enforcement/N86` (PRB-231). Until it lands,
    `dead`'s dropped `put`s, the whole of EN-24's G4 failure, read
    `vacuous-crossing` and block only as unlisted sites.
  - `dead`'s repair: `enforcement/N7` (`docs/arcs/enforcement-arc.md:561`).
    Measured here: `droppable?` (`optimize.chiral:174-182`) drops an unused
    crossing and an unused `/` or `%`. EN-24's `row.sh` re-measure under `dead`
    needs a compiler generation, which this gate never builds, and moves to `N7`.
  - The eleven region-buffer allocators answered or refused by a row: **owed, no
    row yet** (the design's residue, `enforcement-N23.md:544`, "a revisit of `N35`
    against `E259`'s names"). No corpus member reaches one today (§2), so no
    entry is owed now; a `vacuous-alloc` site would block as unowned until the
    row is opened, which is clerical.
  - The pool passes enter by the pass grain when they ship: `E264`, `E296`,
    `E318`, `E326` (`E296` SPEC `:92`, `E318` SPEC `:379`, `E326` SPEC `:264`),
    each as a function from the shipped pool to a pool.
  - A rewrite at erase: `enforcement/N50` (`:604`).
- **Follow-on:**
  - A `revisit` of `docs/arcs/parts/enforcement-N23.md` §2 reading 3 against this
    SPEC's measurement: the falsifier's path runs through a dropped crossing, not
    through the pure ops the reading names. The verdict looks like AMEND; the
    shape holds.
  - The roster row's text against the ruling (`enforcement-N23.md:501`).
  - The owed research of §2.
  - Shape R, if Shape W's measured cost ever asks for it (14 rewrites today).
- **Related:** [[arcs/parts/enforcement-N23]] · [[arcs/parts/enforcement-N12]]
  (`E344`) · [[arcs/parts/enforcement-N35]] (`E218`) · `E208`, `E263`, `E330`,
  `E332`, `E333` · [[decisions/decision-census-gates]] · [[records/findings]]
  FD-55, FD-186 · PRB-226, PRB-231.
