---
element: E348
slug: preserve-t1
title: "**The preserve-check's T1 rung: the source program and the program the compiler ships agree in value over every first-order definition that …"
design: arcs/parts/enforcement-N13.md
status: audited
updated: 2026-11-19
---

# E348 SPEC: **The preserve-check's T1 rung: the source program and the program the compiler ships agree in value over every first-order definition that …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N13.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-19 against `bd99aa28`, `bin/chirality-bin` `efb42830…`
(2,150,776 B, equal to HEAD's). The design was audited at `c974db45`. Every
measurement below is a single `bin/chirality-bin` call under
`tools/contain/contain.sh`, `ulimit -s unlimited`, from scratch probes outside
the tree. No generation was built, the suite was not run, and nothing in the
tree was written but this file. SPEC audit 2026-11-19 at `cf7c20b9`: fixes in
place; the target half (steps 1 to 4) is implement-ready, steps 5 and 6 wait on
a `revisit` once `LE19`'s widening and `LE32` are built (§1).

## 1. Deliverable

- **After this runs:** Phase 146 runs every first-order definition that lowers,
  in every compile root, on arguments drawn from its parameter types at the
  checked `Sig`, once through the source evaluator and once through `tal-eval`
  over the shipped TFns, and reddens on a disagreement, on a cast blame, and on
  a vacuous or unreached site no residue entry accounts for. `tal-eval`'s
  `i-cast` arm tests each value against its cast's target and answers a blame
  naming the TFn, the destination register and the target. E188's `M1`,
  `M-cast-target` and `M-cast-id` each redden the phase.
- **Chosen shape:** the design as ruled (§7.1): Axis 1 Shape K, the source read
  at the `Sig` `port-gate` accepted; Axis 2 Shape T, kernel `Term` translated
  into `interp`'s own `Term`; Axis 3 P with W (`records/author-calls.md:552`);
  Axis 4 Arm B, the gate, with the in-compile half `enforcement/N43`'s (`:117`);
  item 5, the cast site; item 6, the relation's arms; item 7, the gate. Not
  re-argued here.
- **Built in two halves.** Steps 1 to 4 are the target half: the cast test, the
  blame, the data table, the draw and the target runs, and Phase 146 with its
  cast rows. They need `E345`, `E218` and `E343`, all in the landing order.
  Steps 5 and 6 are the source half: the translator, the source renderer and the
  T1 rows. They need `lowering-and-emit/LE19`'s widening (fuel and a closed
  result) and `LE32` (the extern face), neither minted nor in the landing order
  this SPEC was handed (§2 row 1). Step 5 stops until both are built.
- **After step 4, what Phase 146 checks and what it does not.** It checks the
  cast claim: every written cast holds at its site on every target run the
  draw and the corpus make (CB), the cast test answers a blame on a failing
  cast (CN), the subject's rounds ship what `compile-all` ships (W, NM), the
  draw's counts (R) and the residue (RES); `M-cast-id`, `M-cast-target`, `MW`
  and `MG` redden it. It checks **no value agreement**: no source side runs,
  `M1` is not run, and a target run that answers a value, a structural `err`,
  a halt or `oot` is printed and counted and judged by nothing until step 6's
  verdict table. That half is owed to `lowering-and-emit/LE19`'s widening and
  `LE32`, both roster rows, so the deferral names rows as
  [[working-discipline]] requires; the element stays `specced` meanwhile (step
  7). Steps 5 and 6 are written against an interface neither row has fixed
  (`LE32`'s term language is its own design, §2 row 1), so they are not
  implement-ready as written: a `revisit` of this SPEC against `LE32`'s landed
  design and `LE19`'s widening runs before step 5 (§5).
- **Non-goals:** the check inside every compile (`enforcement/N43`); a crossing
  in `tal-eval` (`enforcement/N86`); the evaluator's op table, halt and literal
  table (`E218`); the source evaluator's fuel, closed result, extern face, halt
  and crossing model (`LE19`, `LE32`); one compiler entry returning both `Sig`s
  (`LE33`); a cut at `NCore` that names the stage (Shape NK, deferred to a
  measured need, design §5); erase and emit (design Q9). Residue lives in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| 1. the source evaluator, `lib/evidence/interp.chiral:25-38`, `:68-71`, `:100-105` | "Rests on ... `LE19`, `LE32`" (catalog row); the evaluator repairs are other rows (design §6) | unchanged since `c6e2c5da`: seven term forms, no global, no prim, no string, `=>`, sentinel `-1`. `LE19`'s row reads `built` for `E15` and carries the widening unbuilt; `LE32` reads `open`, `unminted` (`docs/arcs/lowering-and-emit-arc.md:296`, `:309`). Whether `LE32` widens `E15`'s `Term` or adds a module is `LE32`'s design (`:309`), so the translator's target language is not yet fixed | **constrains**: the source half waits at step 5 on both rows built; the target half does not touch `interp` beyond the rename. The generator cannot draw into a source value language that does not exist yet, so it draws into the bridge's own sum and two total maps carry each draw to each side; that pair of maps is §3 item 4's relation read constructively, as §7.1 item 3 states it |
| 2. the five names that collide at load, `interp.chiral:25`, `:28`, `:31`, `:55-59`, `:71` | five names, measured by the audit for `Value` and `Term` | a name scan over the resolved closure of a root importing `lowering/compile-all`, `lowering/upper/optimize`, `lowering/tal/eval`, `lowering/tal/check`, `evidence/blob-owner` and `typing/kernel` (1,166,561 B) finds exactly five: `Term` (`lib/surface/syntax.chiral:22`), `Value` (`lib/typing/kernel.chiral:25`), `v-con` (`kernel.chiral:32`, `lib/lowering/tal/eval.chiral:32`), `arm-body` (`lib/lowering/upper/closconv.chiral:1063`), `eval-args` (`kernel.chiral:753`). `eval`, `run`, `eval-step`, `list-nth`, `bind-args`, `Step` and the six other constructors are free. Proposed names `IVal`, `ITerm`, `iv-lit`, `iv-clo`, `iv-con`, `ip-arm-body`, `ip-eval-args`: 0 occurrences each in that closure. The audit re-ran the scan with `lowering/tal/check` and `evidence/gate-judge` added (1,221,913 B): the five still collide, the seven proposed names are free, and so are the names steps 2 and 3 add (`EvFt`, `EvData`, `EvC`, `evf-*`, `evd`, `evc-*`, `ev-blame`, `e-blame`, `ev-cast-ok`, `T1Draw`, `td-*`, every `t1-` name) | **constrains**: step 1, `E343` step 1's precedent; `Value`'s three constructors move together so the sum reads as one family, as `E343` moved `r-oot` |
| 3. the cast arm, `eval.chiral:165-231` (`eval-instr`), `lib/lowering/tal/ssa.chiral:27-37` | `E345` adds `i-cast` with an identity arm; this element tests it (§7.1 item 5) | `Instr` holds no `i-cast` at HEAD. `E345`'s SPEC appends `(i-cast (dst I64) (src I64) (ty TalTy))` (`docs/elements/specs/E345-written-casts-SPEC.md:215`) and writes the identity over `E218`'s signature and `E343`'s `ev-` names (`:109`). Its producer writes 8,354 casts over the compiler's 2,049 TFns (`:91-92`, *probe*) | agrees; step 2 replaces the identity |
| 4. the blame's TFn name, `eval.chiral:130-135`, `:147-148` | the blame names the TFn, the register and the target (§7.1 item 5) | only `tal-eval` holds the TFn (`:148`); `eval-block`, `eval-instrs`, `eval-instr`, `ev-term` and `eval-branches` receive a register file and a block, no name | **constrains**: the name threads beside the data table through the five, and both `ER` and `RunR` carry it, so a callee's blame crosses `i-call` (`:171-182`) with its own name |
| 5. the cast's data table, `eval.chiral:28-32`, `:183-185`; `lib/lowering/compile-front.chiral:375-381`, `:482-487`, `:557-558`; `lib/lowering/upper/closconv-driver.chiral:257`, `:316-331` | the table from the round's `ccout` `Sig` (audit note, §7.1 item 5), passed beside `E218`'s literal table, `N35`'s Shape L1 | as assumed. `v-con` carries a constructor name only (`:32`); `closconv-sig-x` appends `$clo` to the datas (`:258`, `:329`); `front-round` is the one line `(bridge-sig (closconv-sig-x sig ex) name)` (`:558`) and returns only the `FR`; `field-tys->n` keeps every field in declaration order (`:375-381`). `eval.chiral` imports only `prelude` and `ssa` (`:23-24`) | **constrains**: the table's types are declared in `eval.chiral` over prelude types alone, so the evaluator stays independent of the kernel; the bridge builds it from `DataDecl`. Until `LE33` returns the round's `ccout` `Sig`, the subject composes `front-round`'s two calls itself (§5) |
| 6. the checked `Sig`, `compile-front.chiral:519-529`, `:546-556` | the `Sig` `port-gate` accepted, before `specialize-singletons`; owed by `LE33` (design residue `:311`, §7.1 item 1) | `front-load` keeps it local (`:528-529`); its parts are public: `load-source-batched`, `tot-gate`, `port-gate`, `specialize-singletons`, `seal-erase`, `entry-gate` | **constrains**: until `LE33` lands, the subject composes `front-load`'s chain and keeps the port-gated `Sig`; the byte witness `W` and the name witness `NM` bind what it lowers from it to `compile-all`'s output (§4). `LE33`'s entry replaces the composition |
| 7. the first-order share, unmeasured (design §7.4) | every first-order definition that lowers | measured over `prog/compiler.prog`, round one, at HEAD: 2,011 checked-`Sig` globals, 2,055 shipped NFns, 1,965 globals with a shipped NFn of their name; of those, 1,926 take no function-typed parameter (counting function types inside a parameter's data declaration), and 1,909 of those do not cross (`def-crosses`, `kernel.chiral:422-423`). Kept parameters per definition among the 1,909: 279 none, 559 one, 586 two, 247 three, 104 four, 134 five or more, at most 14. Probe built in 3 s, run peak 375 MB | **constrains**: a full product over five integers is 5^14 runs for one definition, so the draw combines parameters by a fixed rule (step 3); the cost of a population run is measured at step 6 before the gate runs whole, as the design requires |
| 8. a crossing definition, `kernel.chiral:331-336`, `:422-423` | an effectful definition reads `vacuous-crossing` (§7.1 item 6); the source crossing model has no row (audit hole 2) | `def-crosses` reads the stored type's arrows, the authority (`:415-421`) | **constrains**: the bridge classes a definition whose type crosses before any run, `vacuous-source-crossing`, owner `lowering-and-emit/LE32` (`docs/arcs/lowering-and-emit-arc.md:309`, widened at `4501ca7c`) |
| 9. a type variable in a kept position, `compile-front.chiral:100` | the draw lists integers, strings, bytes, constructors (§7.1 item 3) | `term->ntalty` lowers `t-var` to `nt-word`; the probe counts 1,320 lowered definitions whose kept types reach a variable, most through a parameterised data type's fields | **constrains**: a variable in a kept parameter is instantiated at `I64` and draws `I64`'s values; the TFn is one body over words, so any instance exercises it, and the instance is printed per definition |
| 10. an indexed parameter, `compile-front.chiral:62-78` | not named | a kind-map flag `false` marks a value index, which the draw cannot honour without the family's index discipline | **constrains**: such a definition is `unreached`, reason `indexed`, owner this row |
| 11. the target values a cast can meet, `eval.chiral:28-32`, `:186-188` | `tt-i64`, `tt-str`, `tt-bytes`, `tt-data`, `tt-word` (§7.1 item 5) | `v-cell` comes only from `i-bnew` (`:186-188`), which `lib/lowering/upper/lower.chiral` never writes (grep), and from `N86`'s allocators, which answer "not modelled" under `E218` | **constrains**: a `v-cell` at a cast answers `ev-err "cast: a cell value"`, class `vacuous-other`, owner `enforcement/N86`, and never a blame |
| 12. the consumers of `eval.chiral` | `prog/e263-n-ary-return.prog`, `tools/test/samples/e314/e314_eval.prog`, the `M23` needle, `E218`'s probe, `E343`'s run module (size table) | as listed: `e263` cases `RunR` (`:96-100`), `e314` cases `ER` (`:10-11`) and calls `eval-instr` (`:16`), `M23` is `eval-instr` whole (`tools/test/guard-audit.sh:144`); after `E218`, `prog/e218-eval-ops.prog` calls `tal-eval`; after `E343`, `lib/lowering/tal/rewrite-check.chiral` renders `RunR` and runs `tal-eval`, and `prog/rewrite-check.prog` calls it per round. A `case` missing a constructor refuses at load (`E218-eval-ops-SPEC.md:70`) | **constrains**: every consumer moves in step 2's commit. `E343`'s SPEC owes the table argument and the blame arm (`E345-written-casts-SPEC.md:50-55`); where `E343` built without them, step 2 writes them |
| 13. the closure, `prog/compiler.prog` | no file inside it changes (catalog row) | `eval.chiral` is outside it (`E218-eval-ops-SPEC.md:73`: 0 occurrences of `(def tal-eval` in the compiler blob); `interp.chiral` has zero importers (`grep -rln 'evidence/interp"' lib prog tools` empty); the new files are outside | agrees: no generation is owed; the compiler blob's hash, non-empty-checked, is each step's evidence |
| 14. the judge size | 150 to 250 lines with its front end (design §6) | `E343`'s judge on the same floor is sized 450 to 550 (`E343-rewrite-check-SPEC.md:332`), `E333`'s likewise | **constrains**: the judge is sized 350 to 450 and the front end 120 to 160 |
| 15. the phase number | a phase number (design Q8) | claimed: 128 to 145 (`E347` 144, `E345` 145 since its audit, `E345-written-casts-SPEC.md:159`, `:201`); `Phase 146`, `phase 146` and `run_phase 146` occur nowhere in `tools/`, `docs/`, `records/`, `.planning/`, `prog/` or `lib/`, working tree included (re-grepped by the audit at `cf7c20b9`) | **constrains**: Phase 146; step 0 re-greps |
| 16. `E330`'s rename (`records/author-calls.md:782`) | either order (design §7.2) | `lib/lowering/tal/` to `lib/lowering/lower/`, `tal-eval` to `lower-eval`, `lower-pool` and `lower-defs` to `lowering-` (`E330-chirality-lower-defined-built-SPEC.md:376-378`, `:403-411`, `:418-422`) | **constrains**: whichever lands second takes the other's names; no name this element adds carries `tal` |

- **Constraints carried into §3:** the five-name rename first (row 2); the TFn
  name and the data table threaded together (rows 4, 5); the table typed over
  prelude types in `eval.chiral` and built in the bridge (row 5); the subject
  composes `front-load`'s chain and `front-round`'s two calls until `LE33`
  (rows 5, 6); the draw into the bridge's own sum, mapped to each side (row 1);
  the combination rule (row 7); crossing, indexed and variable parameters
  classed before any run (rows 8 to 10); every consumer in one commit (row 12);
  the source half gated on `LE19` and `LE32` (row 1).
- **Refusals:** none. Every target admits the chosen shape.

### Prior art

Pinned by the design: FD-20 (`records/findings.md:201`), every published route
to a preservation claim is a function of two programs; FD-55 §1 and §4
(`:1475`), validators beside a compile and corpus-bound checks outside it;
FD-17 item 6 (`:172`), blame lands at the cast that exists, the claim the
`i-cast` arm reads; FD-186, regalloc2's checker on every generated fuzz case;
FD-175 §4, QuickCheck against a noninterference property. The judge reading
two renderings and holding the verdict is `E343`'s form
(`E343-rewrite-check-SPEC.md:286-304`) and `E263`'s generator-and-judge split.

**Owed research, not blocking the target half:** type-directed input
generation, QuickCheck's per-type generators and conditional properties and
SmallCheck's exhaustive small values (design §7.4), now with the combination
rule of step 3 beside them: the base-choice criterion of combinatorial testing,
which step 3 follows when a product is too large. `records/findings.md` grepped
for `QuickCheck`, `SmallCheck`, `LeanCheck`, `Hypothesis`, `base choice`,
`pairwise` and `combinatorial`: no row pins a generator's design or a
combination criterion. A `revisit` of step 3 follows if that research moves the
draw.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, order, re-reads (no edit)

- Build in a worktree of HEAD when other lanes hold uncommitted `lib/`, `prog/`
  or `tools/test/` hunks. Record HEAD and `bin/chirality-bin`'s hash.
- **`E345`, `E218` and `E343` built, or stop.** Read from the landed files:
  `i-cast`'s fields and its identity arm; `tal-eval`'s signature with `lits`,
  the halt constructors and payload, `v-bytes`, the undefined-op and
  not-modelled messages, and every structural `ev-err` message (row 12 of §4's
  classing table needs the list); `E343`'s `rc-tfn-text`, `rc-run-text`,
  `rc-err-class`, `rc-reaches`, its subject's round control, its residue
  file's class names and owners; whether `E343`
  already took the data-table argument and the blame arm.
- **Order-conditional reads**, each on the landed tree: `E330` (every renamed
  path and name); `E344` (`prog/tfn-census.prog`'s round control and its `F2`
  name comparison, reused for `NM`); `E154`, `LE19` or `LE32` (any of the five
  names already renamed, skipped in step 1); `LE33` (its entry replaces the
  compositions of §2 rows 5 and 6); `E338`, `E310`, `E266`, `E176`, `E315` b to
  d, `E328`, `E283`, `E331`, `E332`, `E335`, `E337`, `E333`, `E344`: re-read every
  `file:line` in §2, re-deriving a row whose file moved.
- Re-grep `Phase 146`, `phase 146` and `run_phase 146` everywhere §2 row 15
  names; on a collision take the next free number in every file this SPEC names.
- Take the compiler blob's hash: `chirality_blob_file "lib:prog"
  prog/compiler.prog > B && [ -s B ] && sha256sum B`. Every step compares
  against it.
- Re-run §2 row 2's name scan and row 7's share probe; a moved count is
  recorded and carried into step 4's pins.

### Step 1: `interp`'s colliding names prefixed

- **Target:** `lib/evidence/interp.chiral`: `Value` to `IVal`, its constructors
  `v-lit`, `v-clo`, `v-con` to `iv-lit`, `iv-clo`, `iv-con`; `Term` to `ITerm`;
  `arm-body` to `ip-arm-body`; `eval-args` to `ip-eval-args`. Every use in the
  file. A name `E154`, `LE19` or `LE32` already renamed is skipped.
- **Change:** a rename; no behaviour moves. A header line after `:20` names the
  five and why: each collides at load with `kernel`, `syntax`, `closconv` or
  `eval`, which every T1 root loads.
- **Check:** the compiler blob's hash equals step 0's; a scratch root importing
  `lowering/compile-all`, `lowering/tal/eval` (after `E343`'s renames),
  `typing/kernel` and `evidence/interp` loads.
- **Size:** S. About 25 changed lines in one file.

### Step 2: the cast test, the blame and the data table in `tal-eval`

- **Target:** `lib/lowering/tal/eval.chiral`; the consumers of §2 row 12.
- **Change:**
  - Two sums after `Val` (`:28-32`):
    `(data EvFt () (evf-param (j I64)) (evf-data (dn Str) (args (List EvFt))) (evf-other))`,
    a field's type as the cast test reads it, and
    `(data EvData () (evd (dn Str) (ctors (List (Pair Str (List EvFt))))))`,
    one data name with each constructor's fields in the lowering's order.
  - `RunR` gains `(ev-blame (fn Str) (dst I64) (ty TalTy))`, `ER` gains
    `(e-blame (fn Str) (dst I64) (ty TalTy))`, beside `r-err`/`ev-err` and kept
    apart from it (§7.1 item 5).
  - `tal-eval` takes `(datas (List EvData))` after `lits`; `eval-block`,
    `eval-instrs`, `eval-instr`, `ev-term` and `eval-branches` take `datas` and
    `(fname Str)` after it. `tal-eval` passes its TFn's name. `e-blame` and
    `ev-blame` propagate through `eval-block`, `eval-instrs` and the `i-call`
    arm as `e-halt` does, the callee's name kept.
  - `ev-cast-ok : (List EvData) TalTy Val -> EvC`, with
    `(data EvC () (evc-ok) (evc-blame) (evc-err (msg Str)))`: `tt-word` any
    value; `tt-i64` a `v-i64`; `tt-str` a `v-str`; `tt-bytes` a `v-bytes`;
    `tt-data dn targs` an `ev-con` whose name is one of `dn`'s constructors in
    `datas`, then, when `targs` is non-empty, each field tested against its
    `EvFt` read under `targs` (`evf-param j` the `j`th target, `evf-data`
    the named type over the substituted arguments, `evf-other` no test),
    recursively; a `v-cell` answers `evc-err "cast: a cell value"`; a `dn`
    absent from `datas` answers `evc-err` naming it.
  - The `i-cast` arm: the source register unbound is `e-err "cast: unbound
    source register"`; `evc-ok` binds dst to src's value; `evc-blame` answers
    `(e-blame fname dst ty)`; `evc-err` answers `e-err`.
  - A header paragraph after `E218`'s: the cast test, the table, the blame, its
    subject (the producer's claim, FD-17 item 6), and that `J9`'s statement over
    `ev-err` keeps its subject (`docs/arcs/parts/enforcement-N35.md:67`).
  - Consumers, one commit: `prog/e263-n-ary-return.prog` passes `nil` for
    `datas` and gains an `ev-blame` arm answering `nil`; `e314_eval.prog:16`
    passes `nil` and a name, `:11` gains an `e-blame` arm printing
    `e-blame <fn> <dst>`; `M23.old` and `M23.new` re-cut over the new
    `eval-instr`, differing exactly as before; `prog/e218-eval-ops.prog` passes
    `nil`; `E343`'s `rc-run-text` renders `blame <hex fn> <dst> <ty>`, where its
    `ty` text is `rc-tfn-text`'s for a `TalTy`, `rc-run-tfn` and `rc-run-pass`
    take `datas`, and `prog/rewrite-check.prog` builds the table per round from
    that round's `ccout` `Sig` through step 3's builder (until step 3 lands in
    the same series, step 2's commit passes `nil` there and step 3's commit
    replaces it). The text is `E343`'s `blame <hex payload>` with the payload
    in three fields; `E343`'s judge compares a halt or a blame by its first
    word and prints the payload in its failure view
    (`E343-rewrite-check-SPEC.md:171`, `:309-311`, `:363-369`), so a rewrite
    that moves a blame's register keeps the site's verdict, and a before-run
    `blame` is kept, not dropped as `err` is. Each is skipped where `E343`'s
    build already did it.
- **Check:** the compiler blob's hash equals step 0's; Phase 65, Phase 116,
  `E218`'s Phase 142 and `E343`'s Phase 140 read as before; a scratch probe
  runs three hand-built TFns: a `Bool` constructor cast to `(tt-data "Unit"
  nil)` answers `ev-blame`, a `v-i64` cast to `tt-str` answers `ev-blame`, a
  `cons` of a `v-i64` cast to `(tt-data "List" (cons (tt-i64) nil))` answers
  the value.
- **Size:** M. `eval.chiral` 60 to 80 lines; consumers about 30.

### Step 3: the bridge, target half

- **Target:** `lib/evidence/t1-bridge.chiral` (new), imports `prelude/*`,
  `typing/kernel` (which carries `surface/syntax` and `surface/data`),
  `lowering/tal/ssa`, `lowering/tal/eval`. Every name carries `t1-`.
- **Change:**
  - `t1-datas : (List DataDecl) -> (List EvData)`, the table: per declaration,
    each constructor's fields in the positions the lowering's `i-con` writes
    (read at step 0 from `term->ncore`'s `t-con` arm and `field-tys->n`,
    `compile-front.chiral:375-381`), each field's type to `EvFt`: a variable
    bound by the declaration's parameters to `evf-param` at its position, a
    `t-tcon` to `evf-data`, anything else `evf-other`.
  - `T1Draw`, the bridge's own value sum: `(td-int (n I64))`, `(td-str (s
    Str))`, `(td-bytes (b Bytes))`, `(td-con (dn Str) (cn Str) (fields (List
    T1Draw)))`.
  - `t1-draw-ty : Sig I64 Term -> T1Drawn`, with `(data T1Drawn ()
    (tdn-ok (vs (List T1Draw))) (tdn-none (why Str)))`, the per-type enumeration of
    §7.1 item 3 at depth `d`: `I64` and a word porttype 0, 1, -1, `I64` max,
    `I64` min; `Str` and `Backend` `""` and `"a"`; `Bytes` empty and one zero
    byte; a refinement its base's values (filtered at step 5, when the source
    evaluator can judge an atom); a variable `I64`'s; a data type at depth 0
    its nullary constructors, at depth `d > 0` each constructor with its fields
    drawn at `d - 1` by the combination rule below. Depth 2. A function type, an
    indexed type (§2 row 10) or an empty draw answers `tdn-none` with the
    reason, and the definition is `unreached`.
  - The combination rule over a list of parameters: the full product when it
    holds at most 64 tuples, else the base tuple (each parameter's first value)
    and each tuple that changes one parameter to one of its other values. Fixed
    order, so the verdict is a function of the tree.
  - `t1-to-val : (List EvData) T1Draw -> Val`, the target transport: `td-int`
    to `v-i64`, `td-str` to `v-str`, `td-bytes` to `v-bytes`, `td-con` to
    `ev-con` by name over the fields the table keeps.
  - `t1-def-class : Sig Str -> T1Cls`: `crossing` by `def-crosses`;
    `higher-order` when a kept parameter's type is a function or holds one;
    `indexed`; `first-order` with the kept parameter types otherwise.
  - `t1-draw-text : T1Draw -> Str`, the printed argument (`i<n>`, `s<hex>`,
    `b<hex>`, `k<hex cn>(...)`).
- **Check:** outside the closure (the blob hash equals step 0's); a scratch root
  prints the table for `List`, `Bool` and the `$clo` of a fixture, and the draw
  for `(List I64)`, `Bool` and a three-`I64` definition (125 > 64, so 13 tuples).
- **Size:** M. 140 to 200 lines.

### Step 4: the subject's target half, the fixtures, the judge, the residue, Phase 146 (one commit)

**`prog/t1-agree.prog` (new), the subject.** Imports `prelude/*`, `ports/*`,
`lowering/compile-all`, `lowering/tal/rewrite-check`, `evidence/t1-bridge`,
`evidence/blob-owner`. It judges nothing. Stdin: `slice <i> <n>`, then `entry
<tfn> <arg>...` lines (W), then `blob` and the root's resolved blob. Entry
`compile-main`:

1. The front, composed until `LE33`: `load-source-batched`, `tot-gate`,
   `port-gate`, keeping that `Sig` as the checked `Sig`; `seal-erase` over
   `specialize-singletons`; `entry-gate`. A refusal prints `refused\t0\t<hex
   msg>` and stops.
2. Per round `k`, as `ca-round` (`lib/lowering/compile-all.chiral:33-64`), with
   `E343`'s round control where it is importable: `closconv-sig-x` under the
   round's exclusions, its `ccout` `Sig` kept, then `bridge-sig` over the same
   `CCOut` (the body of `front-round`, `compile-front.chiral:558`);
   `back-program-x`; `lower-pool` and `prune-fix` under its four arguments for
   the shipped pairs.
3. Print, tab-separated:
   - `round\t<k>` and `names\t<k>\tsame|differ`, the shipped pairs' names
     against `br-ok`'s, as sets (`E344`'s `F2`);
   - per checked-`Sig` global with a shipped TFn of its name whose index is `i`
     modulo `n` in this slice: `d\t<k>\t<name>\t<owner>\t<class>\t<ntuples>\t<inst>`,
     `<owner>` by `E332`'s rule (`E332-peel-census-SPEC.md:62`), `<inst>` the
     variable instances;
   - per tuple of a first-order, non-crossing definition: `t\t<k>\t<name>\t<ix>\t<args>\t<run>`,
     `<run>` `rc-run-text` of `tal-eval` at fuel 10,000 over the shipped TFns,
     `lits` from `br-ok`, the table `t1-datas` of the `ccout` `Sig`;
   - per higher-order definition: `h\t<k>\t<name>\treached|unreached`, by
     `rc-reaches` from every first-order definition run and every W entry;
   - per W entry: `w\t<k>\t<ix>\t<run>`;
   - the negative cast rows, once per run, over hand-built TFns and a fixed
     table: `cn\t<id>\t<run>` for `N1` (a `Bool` cast to `Unit`), `N2` (a
     `v-i64` to `tt-str`), `N3` (a `cons` of a `v-str` to `(List i64)`, the deep
     claim), and the controls `P1` (a word holding a `v-i64` to `tt-i64`), `P2`
     (a `cons` of `v-i64` to `(List i64)`).
4. `emit-elf-m` on the shipped NFns; `<k>.elf` and `emit\t<k>\tok`, or `exn-new`
   and re-round, else `emit\t<k>\trefused`. After the last round,
   `compile-all`: `ca.elf` and `ca\tok`, or `ca\trefused`.

**The fixtures, `tools/test/samples/t1/` (new).**

- `apply-spine.prog`: `e188-boxf`, `e188-sib` and `e188-use` as
  `tools/test/samples/e188_apply_spine.prog:52-62` writes them, the annotation
  kept so `def-ctx` fails, and `t1-apply (-> I64 I64 I64 I64)` = `(e188-use
  e188-boxf a x y)`, first-order, with a `compile-main` printing it.
- `casts.prog`: a first-order `t1-twice` calling a higher-order helper with a
  lambda, so the dispatcher's word-to-`$clo` cast runs; a polymorphic `t1-len`
  over `(List A)` called at `(List I64)` by a first-order `t1-len-i`, so an
  absent list meets a present one; a data type with a `q0` field.
- `e256`: `tools/test/samples/e256_lam_names_refused.prog`, which ships from
  round 3, in by reference.
- `corpus.txt`: `prog <path> <label>` lines with their `entry` lines, the small
  members the mutant legs run (`spine`, `casts`, `e256`).

**`tools/test/census/t1-residue.chiral` (new, key `t1-residue`).** The
`gate-reach.chiral` form, a header naming E348 and this SPEC, `(def
t1-residue-entries (List GjEntry) ...)`. A site is `<root> <owner>::<name>
<class>`. Classes and owners:

| class | when | owner |
|---|---|---|
| `vacuous-crossing` | the target errs on an op `rc-err-class` names a crossing | `enforcement/N86` (`docs/arcs/enforcement-arc.md:1693`) |
| `vacuous-op` | the target errs on an op `E218` does not model | `enforcement/N35` |
| `vacuous-alloc` | one of the eleven region-buffer allocators | `enforcement/N86`, as `E343` owns the class (`E343-rewrite-check-SPEC.md:267`, `:452-458`) |
| `vacuous-other` | a target error `E218` lists as a model gap (the slot face's length word, a `v-cell` at a cast) | `enforcement/N35`, `enforcement/N86` for the cell |
| `vacuous-source-crossing` | the definition's type crosses | `lowering-and-emit/LE32` |
| `vacuous-halt` | the target halts and the source result has no halt to answer | `lowering-and-emit/LE19` |
| `vacuous-closure` | the source result is a closure | `enforcement/N13` |
| `exhausted` | source stuck or out of fuel, or target `ev-oot` | `enforcement/N13` |
| `unreached` | a higher-order definition no run reaches; `indexed`; a refinement the source cannot decide; an empty draw | `enforcement/N13` |

Entries are written from the base leg's first run, each with its reason. Until
step 6 no source run exists, so the sites step 4 reads are two kinds:
a definition classed before any run (`vacuous-source-crossing`; `unreached` for
a higher-order definition no run reaches, an indexed parameter or an empty
draw), and a first-order definition every one of whose tuples the target
answers with a residue-class `err` or `ev-oot`, which takes its first tuple's
class, `E343`'s rule for a site with every entry dropped
(`E343-rewrite-check-SPEC.md:302-304`). `vacuous-halt` and `vacuous-closure`
need a source result and have no site before step 6; the refinement reason
needs the source evaluator and has none either. A refined parameter draws its
base's values unfiltered until step 5, and CB holds over those runs as well:
a cast claims its type and a refinement lowers as its base
(`compile-front.chiral:99`), so no cast's truth turns on an atom.

**`prog/gate-t1-agree.chiral` (new), the judge.** A raw entry module, entry
`gate-t1-agree-main`, imports `prelude/*`, `ports/*`, `runtime/proc`,
`evidence/gate-judge` and `t1-residue`; nothing under `lowering/` or
`evidence/interp` (`records/author-calls.md:545`). Stdin from the front end:
`tmp <dir>`, `corpus <path>`, `root <path> <blob>` per root of `E332`'s listing
(`E332-peel-census-SPEC.md:63`), `slices <n>`, `subject base <elf>`, `mut <label>
<elf> <base-src> <mut-src>` (an absent ELF or an empty `<mut-src>` reads red).
Per root and slice it runs the subject as a child in a directory of its own
(`E263`'s form), the deadline and the slice count pinned by the measurement
below and re-pinned at step 6, every deadline here. The base leg
runs every root; a mutant leg runs the corpus members. It reads the last
round's lines. Dedup: a `(owner, name, shipped TFn text)` judged in an earlier
root is skipped.

Rows, step 4:

| row | asserts |
|---|---|
| C0 | every root printed a `round` line and an `emit` or `refused` line |
| W | per root that emits, the last round's `<k>.elf` equals `ca.elf` byte for byte, both non-empty |
| NM | every round reads `names same` |
| CN | `N1`, `N2`, `N3` answer `blame` naming their TFn, register and target; `P1`, `P2` answer their values |
| CB | no `t` or `w` line answers `blame` |
| R | the corpus members' counts as pinned: definitions per class, tuples per definition, higher-order reached and unreached; the population's printed beside them, with the `t` and `w` runs counted by outcome (value, structural `err`, residue-class `err`, `halt`, `oot`) and the first structural `err` per root named. No row judges a value, a structural `err`, a `halt` or an `oot` before step 6 |
| RES | `gj-residue` over the base leg's sites and `t1-residue-entries` finds nothing; on failure the view of `docs/decisions/decision-census-gates.md:48-51`, root then module then definition, each with why it blocks and the line to add or delete |

**`tools/test/t1-agree.sh` (new), the front end.** `tools/test/rewrite-check.sh`'s
form: header naming suite phase 146, no `timeout` and no stderr file
(`records/author-calls.md:546`, `:547`); sources `judge.sh`; exports
`CHIRALITY_NO_CACHE=1`; builds the subject with `$CC` over `lib/` as a program
under test; lists the population as `E332` does and resolves each root once
(where `E332` has not landed, the listing is written here from its row,
`E332-peel-census-SPEC.md:63`, and `E332`'s build moves it onto its own; `NM`'s
set comparison is likewise written in the subject where `E344` has not landed,
so steps 1 to 4 need `E345`, `E218` and `E343` alone);
builds each mutant's subject over a scratch copy with one `edit` (the needle
occurs once and the file changed, else the source is emptied and the leg reads
red); removes each scratch tree once its ELF exists; `judge_build
"$REPO/prog/gate-t1-agree.chiral" gate-t1-agree-main "$S/judge"`, run last
under `ulimit -s unlimited`. No compiler generation: every mutant reaches the
subject through its imports.

**`tools/test/run-tests.sh`:** `run_phase 146 "every written cast holds at its
site over every first-order definition that lowers and every corpus entry
(E348, target half)" t1-agree.sh`, the label naming only what step 4 checks;
step 6 retitles it. Where the working copy carries another lane's hunks, the
commit carries this hunk alone (`git apply --cached`, commit without a
pathspec). The judge's and the front end's headers say the same: the target
half, no value agreement, `M1` unrun, owed to `LE19` and `LE32`.

**Measure before the gate runs whole** (design §7.4), since the base leg
already runs `tal-eval` over every first-order definition of every root: the
subject over one small root, then over `prog/compiler.prog` in one slice, wall
and peak through `contain.sh`; the slice count `n` set so a child stays under
1,500 MB peak; then the whole population once. The child deadline is pinned at
three times the largest child measured, and each figure goes in the judge's
header.

- **Size:** L. Subject 220 to 280, judge 350 to 450, front end 120 to 160,
  fixtures and corpus about 70, residue 20 to 40.
- **Check:** §4, the step 4 rows and mutants.

### Step 5: the bridge, source half (waits on `LE19`'s widening and `LE32` built)

- **Stop unless both are built and a `revisit` of this SPEC against them has
  run** (§1): the text of steps 5 and 6 below guesses at an interface those rows
  fix, and the revisit re-derives it from their landed files. Read their landed files: `interp`'s term
  language with globals, prims, strings, constructors by name and a case
  default; the closed result's constructors; the fuel parameter; whether a
  halt exists; whether a crossing is modelled.
- **Target:** `lib/evidence/t1-bridge.chiral`, now importing `evidence/interp`.
- **Change:**
  - `t1-term : ... Term -> ITerm` (or `LE32`'s module's term), total over the
    seventeen constructors of `lib/surface/syntax.chiral:22-39`: `t-var`,
    `t-lam`, `t-app`, `t-let` and `t-case` structurally; `t-ann` its term;
    `t-global`, `t-prim`, `t-lit-i`, `t-lit-s`, `t-con` into `LE32`'s forms;
    `t-type`, `t-pi`, `t-primty`, `t-tcon`, `t-refine` and `t-row` to one inert
    value, so a type argument keeps its binder and no index shifts.
  - `t1-to-src : T1Draw -> IVal`, the source transport, and the application of
    a global to its kept draws with the inert value at each erased binder.
  - The refinement filter: a drawn value kept when the source evaluator answers
    `true` for every atom under the earlier parameters; an atom it cannot
    decide leaves the definition `unreached`, reason `refinement`.
  - `t1-src-text : (List DataDecl) SrcResult -> Str`, the relation's source
    side, in `rc-run-text`'s text: an integer `i<n>`, a string `s<hex>`, bytes
    `b<hex>`, a constructor `k<cn>(...)` over its fields with each `q0` field
    dropped, a closure `clo`, stuck `stuck`, out of fuel `oot`, and `halt` once
    `LE19` names one. Equal texts are §3 item 4's relation; the judge compares.
- **Check:** outside the closure (blob hash); a scratch root translates and runs
  `t1-apply` at `10 35 15` to `i30`, and renders a constructor with a `q0` field
  in the target's text.
- **Size:** M to L. 150 to 220 lines.

### Step 6: the subject's source half, the T1 rows, the measured population (one commit)

- **Subject:** per tuple of step 4's `t` lines, `s\t<k>\t<name>\t<ix>\t<src>`
  from `t1-src-text` of the source evaluator at the fuel `LE19` takes, over the
  checked `Sig`'s globals; the refinement filter applied before drawing.
- **Judge, the verdict per tuple:**

  | source | target | reads |
  |---|---|---|
  | any | `blame` | disagree |
  | value | value | agree on equal texts, else disagree |
  | value | `halt` | disagree |
  | `halt` | `halt` | agree |
  | `halt` | value | disagree |
  | `stuck` | `halt` | `vacuous-halt` while `LE19` names no halt, else `exhausted` |
  | `stuck` or `oot` | any but `blame` | `exhausted` |
  | value | `oot` | `exhausted` |
  | value | `err`, a structural message (unbound register, scrutinee not a constructor, case fell through, unknown function, result count) | disagree |
  | value | `err` of a model-gap, unmodelled or crossing class | the class of the residue table |
  | `clo` | any | `vacuous-closure` |

  Per site, a tuple that disagrees makes the site disagree, which outranks
  `exhausted`, which outranks agree; a site with no judged tuple takes its first
  tuple's class. The structural messages are the set step 0 read from `E218`'s
  landed file.
- **Rows added:** `F`, `apply-spine`'s `t1-apply` agrees on all 13 tuples;
  `V`, no site disagrees, a failure printing the root, the definition, the first
  differing tuple and both texts.
- **Re-measure before the gate runs whole**, the source runs now added: step
  4's three measurements repeated, `n` and the child deadline re-pinned by the
  same rule, each figure in the judge's header and step 7's `records/` row.
- **Retitle** Phase 146's `run_phase` line to `"every first-order definition
  that lowers agrees with its source, and every written cast holds at its site
  (E348)"`, and drop the target-half note from both headers.
- **Size:** M. Subject about 60 lines added, judge about 120.

### Step 7: pin and record

- Runs after step 4 for the target half, and again after step 6.
- Run Phase 146 alone through `contain.sh`, one heavy job on the machine. Pin
  each mutant's whole red set in the judge's header from that run, with the
  reason where it differs from §4's column.
- `docs/arcs/enforcement-arc.md` row `N13` to `built` with the date and what was
  measured; `docs/elements/ledger.md` E348 to `built` naming Phase 146;
  `docs/definitions/status-ledger.md` at its rung; a `records/enforcement-arc.md`
  row with the population figures, the first-order share, the casts read and
  the residue by class.
- Where step 4 lands and step 5 waits, the roster row reads `specced` with a
  note that the target half is built and Phase 146 carries its rows, and the
  ledger row says the same.

> No step touches a file inside `prog/compiler.prog`'s closure. The build rule's
> generations are owed on a change to the compiler's own sources; the blob hash,
> equal to step 0's after each step, is the evidence none changed. A hash that
> moves stops the step: the closure has grown, and the generations of
> [[working-discipline]] are owed before anything else.

## 4. Conformance gate

- **Baseline:** no phase evaluates a source definition; `interp.chiral` has zero
  importers; `tal-eval` has no `i-cast` arm (`E345` adds the identity) and no
  blame; no phase reads a cast's value.
- **Expected:** Phase 146 green with every row passing on the base leg and each
  mutant leg reddening its pinned set: the step 4 rows and mutants once step 4
  lands, the step 6 rows and mutants added when step 6 lands.
- **Named phase:** Phase 146, `tools/test/t1-agree.sh`.

| mutant | step | edit | red set, at least |
|---|---|---|---|
| `M-cast-id` | 4 | `eval.chiral`, the `i-cast` arm binds dst to src's value whatever `ev-cast-ok` answers | CN (`N1` to `N3` answer values) |
| `M-cast-target` | 4 | `lower.chiral`, `E345`'s `l-coerce` writes a `tt-data` cast's name as `"Unit"` (needle read at step 0) | CB (the `casts` fixture's `$clo` and `List` casts blame). The kill needs `Unit` in the round's table (`lib/prelude/prelude.chiral:17`, which every fixture loads): a name absent from the table answers `evc-err`, which CB does not read, so step 0 confirms `Unit` is in `t1-datas` of the fixture's `ccout` `Sig` |
| `MW` | 4 | `prog/t1-agree.prog`, the re-round stops after round one | W (`e256` refuses at round one while `compile-all` emits) |
| `MG` | 4 | `t1-bridge.chiral`, the combination rule answers the base tuple alone | R (`t1-apply` draws 1 tuple against 13) |
| `M1` | 6 | `closconv.chiral`, `(cspine (c-global g) (spine-args 0 0 fields (+ k d) k m d))` to `(c-lit-i 0)`, `tools/test/apply-spine.sh:309-310`'s edit | F and V (`t1-apply`'s dispatcher arm answers `i0` where the source answers `a + (x - y)`) |
| `MT` | 6 | `t1-bridge.chiral`, `t1-to-val` maps every `td-int` to `(v-i64 0)` | F and V |

- **Mutant:** `M1`, the design's falsifier, re-applied under this driver: the
  source side reads the checked `Sig` before `closconv`, so the literal `0` it
  writes is on the target side alone, which a cut at `NCore` could not see
  (design §2 reading 1). Before step 6, `M-cast-id` and `M-cast-target` are the
  run mutants, each killed by a row that reads only the cast.
- **Done when, the target half:** Phase 146 reads green on HEAD with the step 4
  rows passing, `M-cast-id`, `M-cast-target`, `MW` and `MG` each redden exactly
  their pinned sets, Phases 65, 116, 140 and 142 read as before step 2, and the
  compiler blob's hash equals step 0's. This does not build the element: its
  catalog row requires `M1` to redden (§1).
- **Done when, the element:** the above, and the step 6 rows passing with `M1`
  and `MT` each reddening exactly their pinned sets.

## 5. Residue and links

- **Deliberately unbuilt, with what this element does until each lands:**
  - The source-side halt, `lowering-and-emit/LE19` (`docs/arcs/lowering-and-emit-arc.md:296`,
    widened at `4501ca7c`). Until it lands, a target halt against a source that
    gets stuck reads `vacuous-halt`, listed in the residue under `LE19`; a target
    halt against a source value still disagrees. The build that lands the halt
    adds the relation's `halt` text in `t1-src-text`, and the `vacuous-halt`
    entries it turns into agreements go stale and block Phase 146 until deleted
    (`docs/decisions/decision-census-gates.md`), so `LE19` cannot land green
    without retiring them.
  - The source evaluator's crossing model, `lowering-and-emit/LE32` (`:309`,
    widened at `4501ca7c`). Until it lands, every definition whose type crosses
    reads `vacuous-source-crossing` before any run, listed under `LE32`, and
    `enforcement/N86`'s target model leaves those sites vacuous.
  - The round's `ccout` `Sig` and the checked `Sig` from one compiler entry,
    `lowering-and-emit/LE33` (`:310`, widened at `4501ca7c`). Until it lands,
    the subject composes `front-load`'s chain and `front-round`'s two calls
    (§2 rows 5, 6), and `E343`'s subject composes `front-round`'s for its table;
    `W` and `NM` bind both compositions to `compile-all`'s output. `LE33`'s
    build moves both subjects onto its entry.
  - `LE19`'s fuel and closed result and `LE32`'s extern face: preconditions of
    steps 5 and 6, **unminted and outside the landing order** this SPEC was
    handed. `LE19`'s row reads `built` for `E15` with the widening carried on
    it, so the widening has no element and no pipeline stage yet
    (`docs/arcs/lowering-and-emit-arc.md:296`); `LE32` is `open` (`:309`). The target half stands without them; when both are
    built, a `revisit` of this SPEC re-derives steps 5 and 6 from their landed
    files before step 5 runs.
  - The in-compile half, `enforcement/N43` (`docs/arcs/enforcement-arc.md:597`;
    `records/author-calls.md:117`, `:558`); a crossing in `tal-eval`,
    `enforcement/N86`; `E264`'s n-word arm relating several results to the
    source product it unboxes, owed here when `E264` builds (design §7.1 item 6).
  - Shape NK, the stage-naming cut at `NCore`: deferred to the first
    disagreement whose stage K cannot name (design §5).
- **Hand edits owed after this SPEC, outside it:** the `E169` line to
  `docs/elements/catalog.md:489` and `docs/elements/ledger.md:156`, and
  `docs/banks/verification.md:468` naming E348 (design §8); `E343`'s SPEC
  taking the table argument, the blame arm and the composed round `Sig`
  (step 2 writes them where it did not).
- **Follow-on:** the `revisit` of steps 5 and 6 once `LE19`'s widening and
  `LE32` are built (§1, step 5); the owed research of §2 (generator and combination rule), then
  a `revisit` of step 3 if it moves the draw; a `revisit` of `E343`'s judge if
  its parser refuses a `blame` run.
- **Related:** [[arcs/parts/enforcement-N13]] · [[arcs/parts/enforcement-N35]]
  (`E218`) · [[arcs/parts/enforcement-N23]] (`E343`) · [[arcs/parts/enforcement-N15]]
  (`E345`) · [[arcs/parts/enforcement-N12]] (`E344`) · [[decisions/decision-preserve-check]]
  · [[decisions/decision-preserve-check-line]] · [[decisions/decision-census-gates]]
  · [[decisions/decision-tal-word-top]] · [[records/findings]] FD-17, FD-20,
  FD-55, FD-175, FD-186 · `lowering-and-emit/LE19`, `LE32`, `LE33` · E15, E18,
  E154, E169, E188, E208, E218, E263, E264, E330, E332, E333, E343, E344, E345.
