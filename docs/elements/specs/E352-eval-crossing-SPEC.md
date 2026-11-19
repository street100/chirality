---
element: E352
slug: eval-crossing
title: "**A crossing in the reference evaluator: tal-eval records each crossing as an event of its name, arguments and result, replays each value …"
design: arcs/parts/enforcement-N86.md
status: audited
updated: 2026-11-19
---

# E352 SPEC: **A crossing in the reference evaluator: tal-eval records each crossing as an event of its name, arguments and result, replays each value …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N86.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-19 against `8b488c34`, `bin/chirality-bin` `efb42830…`
(2,150,776 B). The design was measured at `c2265a6a` and audited at `622b3c4e`;
no file it cites moved since. Every measurement below is one `bin/chirality`
call under `tools/contain/contain.sh`, `ulimit -s unlimited`, from a scratch
probe outside the tree. No generation was built, the suite was not run, and
nothing in the tree was written but this file.

`E218`, `E343` and `E348` are audited and unbuilt, and this element builds after
all three (design Q16; the builds-ahead list). So §2 reads the live file for
what it holds today and each of those SPECs for what its build adds, and step 0
re-reads every name from the landed tree.

## 1. Deliverable

- **After this runs:** `tal-eval` takes a world, an ordered list of `Val`. An
  `i-prim` whose op `cw-lookup crossing-wraps` finds is a crossing. `exit` and
  `halt` are tested first and end the run as `ev-halt` after a last event that
  carries no result. A crossing typed `Unit` by `is-unit-ty` answers
  `(ev-con "unit" nil)` and consumes nothing. Any other crossing takes the
  world's next answer, tested against the `i-prim`'s type, and an empty or
  misfitting world is an `ev-err` naming the crossing. Every crossing appends one
  event to a tape of events and remaining world that threads with the `Store`
  and rides `ev-ok`, `e-ok`, `ev-halt` and `e-halt`. `E343`'s rendering carries
  the trace and its `crossing` class retires, so Phase 140 reads `dead`'s
  dropped `put`s as a disagreement. Phase 149, a native judge on `E208`'s floor,
  holds a hand-written class table of all 46 crossings beside a set-equality row
  over `crossing-wraps`, one vector per crossing, fit and threading rows, and
  eleven run mutants.
- **Chosen shape:** the design's call (`enforcement-N86.md:235-243`): Axis 1
  X-T, a trace with results replayed from a world given as input; Axis 2 T-a,
  the tape on the ok and halt outcomes only. Questions 1 to 9 and 14 to 16
  (`:247-262`), with the audit's two amendments: the terminal test before the
  Unit test, and a terminal event `xend` with no result (`:264`). The
  `heap-allocated` replay limit stands as named (`:268`).
- **Non-goals:** the eleven region-buffer allocators and their cells (`E353`,
  the same design's second element); a world drawn from types inside each
  compile (`enforcement/N43`, design Q8); the source evaluator's crossing and
  the pointwise relation of the two traces (`lowering-and-emit/LE32`, Q14); the
  floor spec's `obs-sys` (`chirality-machine/CM8`, Q15); a semantic model per
  crossing (Shape X-M, refused); `tal-eval` against a native run (unrostered,
  `E218-eval-ops-SPEC.md:442-443`). Residue lives in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| 1. the crossing set, `lib/lowering/tal/crossing-wraps.chiral:22-69`, `cw-lookup` `:71-76` | 46 rows, importable beside `eval.chiral` (Q1, probe `n86p1`) | 46 distinct keys at `8b488c34`. Probe `e352p1`, importing `lowering/tal/ssa`, `lowering/tal/eval`, `lowering/tal/erase`, `lowering/tal/crossing-wraps` and `ports/stdio`, prints `crossings 46` and runs at a 44 MB peak. The keys are disjoint from the 82 names `op-parse` and `prim2lib-table` quote (`lib/lowering/tal/erase.chiral:136-202`, compared by `comm`), so the crossing test meets no op `E218` gives an arm | agrees |
| 2. the Unit rule, `erase.chiral:335-336`, `:343-348` | the evaluator tests `is-unit-ty` as erase does (Q3) | `is-unit-ty` is a def of `erase.chiral`, which imports `ssa`, `typing/erased-nf`, `crossing-wraps` and `upper/optimize` (`:23-27`). Probe `e352p1` loads `erase` beside `eval` and prints `unit true` for `(tt-data "Unit" nil)` and `i64 false` for `(tt-i64)`; `str-mem` (`:41-42`) answers `true` on `"halt"` in `("exit" "halt")` | **constrains**: `eval.chiral` imports `lowering/tal/erase` and calls its `is-unit-ty` and `str-mem`, so the Unit rule has one statement. `eval` stays outside `prog/compiler.prog`'s closure, since the import runs from `eval` to `erase`. `E218` measured a closure holding `eval`, `erase` and `compile-back` free of collisions (`E218-eval-ops-SPEC.md:71`); step 0 re-measures it on the landed names |
| 3. what a crossing answers today, `lib/lowering/tal/eval.chiral:93-106`, `:168-170` | a word today, `ev-err` under `E218` (design §3 item 1) | probe `e352p1`: a one-instruction TFn `(i-prim 1 "put" (0) Unit)` over `v-str` answers `ok i0`. Under `E218`, every name with no arm reaches one line, `(evp-err (str-cat "eval-prim: unknown op " op))` (`E218-eval-ops-SPEC.md:224-227`) | **constrains**: the crossing test goes in `eval-instr`'s `i-prim` arm after `gather` and before `eval-prim`, since it needs the `ty`, the tape and the destination, and `E218`'s `EvP` dispatch sees none of them. After this element no crossing reaches the unknown-op line, so `E343`'s `M-vacuous`, whose needle is that line (`E343-rewrite-check-SPEC.md:422`), loses its red set: step 2 moves its needle to this element's Unit line |
| 4. the spine, `eval.chiral:130-137`, `:147-148`, `:171-182` | the tape threaded like the `Store` (Q6) | `tal-eval` is the outer entry and is also what the `i-call` arm calls for a callee (`:177`). `E218` adds `lits` after `Prog` (`E218-eval-ops-SPEC.md:209-211`); `E348` adds `datas` after `lits` on `tal-eval` and `datas` then `fname` on the five inner functions (`E348-preserve-t1-SPEC.md:177-181`) | **constrains**: a callee continues its caller's tape, so the body of today's `tal-eval` becomes an inner entry `ev-call-tfn` taking a `Tape`, which the `i-call` arm calls, and `tal-eval` wraps it, starting `(tape nil world)`. The world sits after the last table argument and before `Store`; inner functions take the tape after `store`. Events are kept newest first while running and `tal-eval` reverses them once on the way out (`tape-out`), so a long run pays no append per event. Q6's "after the literal table" holds with `datas` between |
| 5. the outcomes, `eval.chiral:34-35` | `e-ok`, `ev-ok`, `e-halt`, `ev-halt` each gain the tape (T-a) | `E218`: `ev-ok (vs st)`, `ev-err`, `ev-oot`, `ev-halt (why)`; `ER` `e-ok (rf st)`, `e-err`, `e-oot`, `e-halt (why)` (`E218-eval-ops-SPEC.md:199-204`). `E348` adds `ev-blame` and `e-blame (fn dst ty)` (`E348-preserve-t1-SPEC.md:174-176`). A `case` missing a constructor refuses at load (`E218-eval-ops-SPEC.md:70`) | agrees: four constructors gain `(tp Tape)` last; `ev-err`, `ev-oot` and the blame pair carry none (T-a, `enforcement-N86.md:176-181`) |
| 6. a value's fit, Q4 | `tt-data` fits an `ev-con` | `E348` adds `ev-cast-ok`, which tests an `ev-con` against `dn`'s constructors in `datas` and answers `evc-err` for a `dn` absent from the table (`E348-preserve-t1-SPEC.md:182-190`). Every caller but `E348`'s own passes `datas` as `nil` (`:197-199`) | agrees with Q4 as written: the fit is by kind (`tt-i64` a `v-i64`, `tt-str` a `v-str`, `tt-bytes` a `v-bytes`, `tt-data` an `ev-con`, `tt-word` any), its own small function `ev-fits`. Calling `ev-cast-ok` would refuse every data answer under a `nil` table. A constructor outside `dn`'s set passes, a named limit (§5) |
| 7. the 46 declarations, the class table's source (Q9) | "written by hand from the 46 declarations" | 41 in `lib/ports/*.port`; `close` at `lib/module/resolve.chiral:50` and `lib/protocol/term.chiral:137`; `run-elf` at `lib/evidence/test-floor.chiral:97`; `raw-proc-spawn` and `wait` at `lib/runtime/proc.chiral:193`, `:201`; `poll` only at `tools/test/samples/punch/runs_profile_wrapper_alias_poll.prog:2`. By declared result: `unit` 8 (`put`, `print`, `trace`, `close`, `sock-close`, `lsock-close`, `fd-close`, `pool-close`); `terminal` 2 (`exit`, `halt`, `lib/ports/process.port:13-14`); `value` 36, of which `I64` 18, `Bytes` 5 (`read`, `read-key`, `nb-winsz-raw`, `nb-tcgets-raw`, `nb-ptsno-raw`) and data 13 (`run-elf`, `sock-send`, `sock-recv`, `socketpair`, `sock-connect`, `sock-listen`, `sock-accept`, `nb-sock-connect-in`, `pool-create`, `pool-write`, `pool-read`, `raw-proc-spawn`, `wait`) | **constrains**: each class row cites its declaration at `file:line`; `heap-allocated` (`process.port:36`) is `value I64` marked `internal-state` (`enforcement-N86.md:268`). No crossing declares a `Str` result, so the `tt-str` fit is reached only by a fit row |
| 8. crossing rows other elements add | `E349`'s `pool-rw-` rows redden the set row until classed (audit note `:272`) | `E349` (SPEC draft, `c9d5a69d`) adds seven rows after `"pool-close"`; `E199` one after `"sock-recv"`; `E339` one after `"sock-send-fd"` (`docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md:175`); `E262` turns the table into `(kx-cross-pairs known-externs)` (`:119`) | **constrains**: whichever of each pair lands second adds the class rows and vectors; with `E262` landed, `crossing-wraps` and `cw-lookup` are read as landed and nothing else moves |
| 9. the consumers of `eval.chiral` | the files `E218` moves, `M23`, `E343`'s module, `E348`'s module if landed (size table, `:306-309`, `:315`) | after the three builds: `prog/e263-n-ary-return.prog:96-100` (`RunR`), `tools/test/samples/e314/e314_eval.prog:10-11` (`ER`) and `:16` (`eval-instr`'s arguments), `tools/test/samples/e314/mut/M23.old` and `.new` (`eval-instr` whole, `tools/test/guard-audit.sh:144`), `prog/e218-eval-ops.prog`, `lib/lowering/tal/rewrite-check.chiral` and `prog/rewrite-check.prog`, `lib/evidence/t1-bridge.chiral` and `prog/t1-agree.prog`, and `prog/e264-unbox.prog` where `E264` landed (`E348-preserve-t1-SPEC.md:85`) | **constrains**: every consumer moves in step 1's commit, each passing `nil` for the world; `M23`'s two texts move together so the needle matches once |
| 10. `E343`'s renderer and classes (`E343-rewrite-check-SPEC.md:168-177`, `:181`, `:205`, `:249-256`, `:262-268`) | `rc-run-text` appends the trace; the `crossing` class goes; corpus entries carry a world (Q7, Q8) | `rc-run-text` renders `ok <v>,...`, `err`, `oot`, `halt <hex why>`, values `i`, `s`, `b`, `c`, `k<cn>(...)`; `rc-err-class` reads `unknown op <op>` as `crossing <op>` when `cw-lookup` finds it; `RcEntry` is `(fn args)`; stdin entry lines are `entry\t<tfn>\t<arg>...` with `i<n>` and `s<hex>` only; residue classes include `vacuous-crossing`, owner `N86` | **constrains**: no decoder for `b` or `k` tokens exists, so step 2 adds `rc-val-of` beside `rc-run-text` in the same module, one encoder and one decoder. The trace renders only when it is non-empty, so a run that crosses nothing keeps today's text and `E218`'s and `E348`'s readers see no change |
| 11. `E343`'s judge, `E343-rewrite-check-SPEC.md:303-311`, rows `:414-422` | the comparison is value and trace (Q7) | a `halt` is compared by its first word, the payload shown on failure; `VAC` asserts `e343-cx` reads `vacuous-crossing`; `MD`'s red set reads `ez-line`'s dropped `put`s as `RES` | **constrains**: a halt compares its first word and its trace field, never `why`; `VAC` becomes a row asserting agreement with a trace; `MD` re-pins with `V` and `P` red through `e343-line`; the census gate refuses the stale `vacuous-crossing` entries until the same commit deletes them (`docs/decisions/decision-census-gates.md:32-51`) |
| 12. `E348`'s classes, `E348-preserve-t1-SPEC.md:81`, `:326` | `E348` takes `nil` and the tape fields; the relation lands with `LE32` (audit correction (2), `enforcement-N86.md:315`) | a definition whose type crosses is classed `vacuous-source-crossing` before any run (`:81`), so no target run of `E348` meets a crossing; its `vacuous-crossing` class keys on `rc-err-class`'s `crossing` answer (`:326`) | **constrains**: the class can no longer arise once step 2 removes that answer, so it leaves `E348`'s judge where the judge lists it; `E348`'s cell lines (`:84`, `:329`) are `E353`'s |
| 13. the gate's floor and populations | a native judge importing nothing under `lowering/` (Q9) | `records/author-calls.md:545`, `:698`: a judge is a raw `.chiral` module, entry a def; `E208`'s reach census reddens on a `prog/*.prog` no run-set script names (`tools/test/census/gate-reach.chiral:14-17`); `E332` and `E344` count every `compile-main` root (`E218-eval-ops-SPEC.md:77`, row 19) | **constrains**: table, generator, judge, front end and phase line land in one commit; the generator has no `compile-main` and is resolved through `judge_blob` as `E218`'s is |
| 14. the compiler closure | `eval.chiral` outside it (`enforcement-N86.md:48-52`) | `E218` measured 0 occurrences of `(def tal-eval` and `(def eval-prim2` in the compiler blob (`E218-eval-ops-SPEC.md:73`) | agrees: no generation is owed; the blob hash, non-empty-checked, is each step's evidence, and a moved hash stops the step |
| 15. the phase number | the first free (`records/author-calls.md:73`) | claimed through 148: 140 `E343`, 142 `E218`, 146 `E348`, 147 `E350`, 148 `E349`; `Phase 149`, `phase 149` and `run_phase 149` occur nowhere in `tools/`, `docs/`, `records/`, `.planning/`, `prog/` or `lib/`, working tree included (grepped at `8b488c34`) | **constrains**: Phase 149; step 0 re-greps |
| 16. `E330`'s rename | either order (Q16) | `lib/lowering/tal/` to `lib/lowering/lower/`, `tal-eval` to `lower-eval` (`E343-rewrite-check-SPEC.md:75-79`) | **constrains**: whichever lands second takes the other's names; no name or message added here carries `tal` |

**Names this element adds**, each counted with `grep -rnw` over `lib/` and
`prog/` at `8b488c34`, 0 occurrences each: `XEv`, `xev`, `xend`, `Tape`, `tape`,
`ev-terminal`, `ev-cross`, `ev-fits`, `ev-call-tfn`, `tape-out`, `rc-val-of`,
`rc-world-of`, `rc-ev-text`. Step 0 repeats the count over the resolved closure
of `E343`'s subject, the scan `E343` and `E218` used.

- **Constraints carried into §3:** step 0 stops unless `E218`, `E343` and `E348`
  are built; `eval` imports `erase` for `is-unit-ty` and `str-mem` (row 2); the
  crossing test sits before `eval-prim` (row 3); an inner entry carries the tape
  across `i-call`, events newest first and reversed once (row 4); the plumbing
  lands before any behaviour moves, since a crossing answering anything new
  stales `E343`'s residue (rows 3, 11), so step 1 moves arity alone and step 2
  moves behaviour, renderer, classes, residue and pins together; the trace
  renders only when non-empty (row 10); Phase 149.
- **Refusals:** none. Every target admits the chosen shape and the design needs
  no revisit before this builds.

### Prior art

- **The observable is the trace of external calls, each with its result.**
  CompCert's behaviors carry "a trace of the input-output operations (system
  calls) performed during the execution", and preservation is both programs
  having "exactly the same observable behaviors" (`COMPCERTCACM:137-148`, `:157`,
  pinned by FD-20, `records/findings.md:206`, and quoted in FD-55, `:1475`,
  `:1513`). Necula's
  validator compares "observable behaviors where the set of observable events
  are function calls and returns" (`TVPLDI:455-457`, FD-23 item 5). Both are the
  design's sources (`enforcement-N86.md:74-102`) and this element's shape.
- **A result is fixed by the world and constrained by its type.** The design
  cites CompCert's `common/Events.v` determinism clause, CakeML's FFI oracle and
  the WebAssembly host-function rule, all three read live and unpinned.
  `records/findings.md` was grepped for `Events.v`, `ffi.lem`, `trace_oracle`
  and `Host Functions`: no row pins them. **Owed research, not blocking**: one
  `research` run pinning the three (`enforcement-N86.md:95-100`, residue
  `:346-347`). Nothing here quotes them.
- **An evaluator per pass's language as the rewrite check:** FD-55 §1 and §4
  (`records/findings.md:1475`), the ground `E343` already stands on.

## 3. Change plan (ordered, commit-sized)

Every step edits `eval.chiral`, `E343`'s or `E348`'s files outside the compiler
closure, or files outside `lib/` (§2 row 14), so the build rule's generations
are not owed. The compiler blob's hash, equal to step 0's after each step, is
the evidence. A hash that moves stops the step: the closure has grown, and
[[working-discipline]]'s generations come first.

### Step 0: base, order, re-reads (no edit)

- Build in a worktree of HEAD where other lanes hold uncommitted `lib/`, `prog/`
  or `tools/test/` hunks. Record HEAD and `bin/chirality-bin`'s hash.
- **`E218`, `E343` and `E348` built, or stop.** Read from the landed files:
  `tal-eval`'s signature (`lits`, `datas`), the inner functions' (`datas`,
  `fname`), `RunR` and `ER` with every constructor and field, `v-bytes`, `EvP`,
  the unknown-op line, `ev-cast-ok`; `rewrite-check.chiral`'s `rc-run-text`,
  `rc-err-class`, `RcEntry`, `rc-run-tfn`, `rc-run-pass` and the nullary
  constructor's rendering; `prog/rewrite-check.prog`'s entry-line reader;
  `tools/test/samples/e343/` and `corpus.txt`; `tools/test/census/rewrite-residue.chiral`'s
  `vacuous-crossing` entries; `prog/gate-rewrite-check.chiral`'s halt comparison,
  its `VAC` row and its `MD` and `MV` pins; `t1-bridge.chiral` and
  `t1-agree.prog`'s `tal-eval` calls and `gate-t1-agree.chiral`'s class list. A
  landed spelling that differs from its SPEC is taken as landed.
- **Order-conditional reads**, each on the landed tree:
  - `E353` landed first: the `Store`'s cell is its sum and `E343`'s renderer
    carries word cells; the tape threads beside them unchanged.
  - `E345` landed: its `i-cast` arm (with `E348`'s test) returns `e-ok`, which
    gains the tape; nothing else in it moves.
  - `E330` landed: every path and name takes its new spelling.
  - `E264`, `E334`, `E294` landed: their consumer file and `ssa.chiral` forms are
    taken as landed.
  - `E349`, `E199`, `E339`, `E262` landed: re-count `crossing-wraps`; each new
    key gets a class row from its declaration and a vector before step 3.
  - `E266`, `E310`, `E176`, `E315` b to d, `E328`, `E283`, `E331`, `E332`, `E335`,
    `E337`, `E333`, `E344`, `E345`: re-read every `file:line` in §2; a change to
    `crossing-wraps`, `erase.chiral:335-348`, `eval.chiral` or `E343`'s files
    re-derives its row before step 1.
- Re-grep `run_phase 149`, `Phase 149` and `phase 149` in `run-tests.sh` and every
  SPEC, design, `records/` and `.planning/` file; on a collision take the next
  free number everywhere this SPEC names it.
- Take the compiler blob's hash with a non-empty check:
  `chirality_blob_file "lib:prog" prog/compiler.prog > B && [ -s B ] && sha256sum B`.
- Re-run probe `e352p1` (§2 rows 1 to 3) on the landed names: the 46, the load
  of `eval` beside `erase`, and `put` answering `ev-err "eval-prim: unknown op put"`.
  Re-run the closure name scan for every name above.

### Step 1: the tape, threaded, with no behaviour moved (one commit)

- **Target:** `lib/lowering/tal/eval.chiral` and every consumer of §2 row 9.
- **Change:**
  - Two sums after `Val`: `(data XEv () (xev (op Str) (args (List Val)) (res Val)) (xend (op Str) (args (List Val))))`
    and `(data Tape () (tape (evs (List XEv)) (rest (List Val))))`.
  - `ev-ok`, `ev-halt`, `e-ok` and `e-halt` gain `(tp Tape)` last.
  - Inner functions (`eval-block`, `eval-instrs`, `eval-instr`, `ev-term`,
    `eval-branches`) take `(tp Tape)` after `store` and return it on `e-ok` and
    `e-halt`; every arm that answers `e-ok` today passes the tape it received.
  - `ev-call-tfn : I64 Prog (List Str) (List EvData) Store Tape TFn (List Val) -> RunR`
    is today's `tal-eval` body with the tape. The `i-call` arm calls it with the
    caller's tape and binds the callee's returned tape (`ev-ok vs st tp`);
    `ev-halt why tp` propagates as `e-halt why tp`.
  - `tal-eval` takes `(world (List Val))` before `Store` and answers
    `(tape-out (ev-call-tfn ... (tape nil world) fn args))`; `tape-out` reverses
    `evs` on `ev-ok` and `ev-halt` and passes every other outcome through.
  - `eval.chiral` imports `lowering/tal/erase` and `lowering/tal/crossing-wraps`
    in this step, unused until step 2, so step 1 measures the load.
  - Consumers, each passing `nil` for the world and gaining the field in each
    arm it cases on: `e263-n-ary-return.prog`, `e314_eval.prog` (`:16` passes
    `(tape nil nil)`), `M23.old` and `M23.new` (the new `eval-instr` text,
    differing exactly as before), `e218-eval-ops.prog`, `rewrite-check.chiral`
    (both runs pass `nil`; the renderer reads the new arity and renders nothing
    new), `t1-bridge.chiral` and `t1-agree.prog`, and `e264-unbox.prog` where
    landed.
- **Check:** blob hash equal to step 0's; Phases 65, 116, 140, 142 and 146 read
  exactly as before (no crossing behaviour moved, so `E343`'s residue holds);
  `M23` on its pinned red set.
- **Size:** M. About +45 lines in `eval.chiral`, about 30 over the consumers.

### Step 2: the crossing, and `E343` and `E348` re-pinned (one commit)

- **Target:** `eval.chiral`'s `i-prim` arm; `M23.old` and `M23.new`;
  `rewrite-check.chiral`, `prog/rewrite-check.prog`, `tools/test/samples/e343/`,
  `tools/test/census/rewrite-residue.chiral`, `prog/gate-rewrite-check.chiral`,
  `tools/test/rewrite-check.sh`; `E348`'s class list.
- **Change, in `eval.chiral`:**
  - `(def ev-terminal (List Str) (cons "exit" (cons "halt" nil)))`.
  - `ev-fits : TalTy Val -> Bool`, by kind as §2 row 6 states.
  - `ev-cross : I64 Str (List Val) TalTy Store Tape (List (Pair I64 Val)) -> ER`
    over `dst op vals ty`, in this order:
    1. a `v-cell` among `vals` answers `e-err "crossing: a cell argument"`;
    2. `(str-mem op ev-terminal)` answers `(e-halt (str-cat "crossing " op) tp')`,
       `tp'` the tape with `(xend op vals)` consed on;
    3. `(is-unit-ty ty)` binds `dst` to `(ev-con "unit" nil)` and conses
       `(xev op vals (ev-con "unit" nil))`, `rest` untouched. This line is the
       needle of `MX-unit` and of `E343`'s re-targeted `M-vacuous`, so its text
       occurs once in the file;
    4. otherwise `rest` empty answers
       `e-err (str-cat "crossing: the world has no answer for " op)`; a head that
       fails `ev-fits` answers
       `e-err (str-cat (str-cat "crossing: the world's answer for " op) " does not fit its type")`;
       a fitting head binds `dst`, conses `(xev op vals a)` and drops the head.
  - The `i-prim` arm: after `gather`, `(cw-lookup crossing-wraps op)` some goes to
    `ev-cross`, none to `E218`'s `eval-prim` path unchanged. The arm sits inside
    `eval-instr`, whose whole text is `M23`'s needle, so `M23.old` and `M23.new`
    are re-cut over the new text in this commit, differing exactly as before.
  - A header paragraph after `E348`'s: the crossing set by erase's test, the
    order (terminal, Unit, value), the tape, the world, the `heap-allocated`
    limit, and the source side's contract owned by `LE32`
    (`enforcement-N86.md:260`).
- **Change, in `E343`'s files:**
  - `rc-run-text`: `ok` and `halt` append ` t <ev> <ev> ...` when `evs` is
    non-empty; an event is `x<hex op>(<v>,...)=<v>`, a terminal one
    `z<hex op>(<v>,...)`, each value in the module's own form. `rc-ev-text`
    renders one.
  - `rc-val-of : Str -> (Maybe Val)` decodes `i<n>`, `s<hex>`, `b<hex>` and
    `k<cn>(<v>,...)`, refusing `c` (a world never answers a cell, §2 row 6 and
    `enforcement-N86.md:266`); `rc-world-of` decodes a token list.
  - `RcEntry` gains `(world (List Val))`; `rc-run-tfn` and `rc-run-pass` hand
    each entry's world to both sides.
  - `rc-err-class` loses the `crossing <op>` answer: `unknown op <op>` is
    `op <op>`; the two `crossing:` messages and the cell one are `other` (Q4).
    The `crossing-wraps` import goes if nothing else in the module reads it.
  - `prog/rewrite-check.prog`: a line `world\t<tok>...` after an `entry` line is
    that entry's world, absent meaning `nil`; a token `rc-val-of` refuses prints
    `world-bad\t<k>\t<ix>`, which `C0` reads red.
  - `trap.prog` gains `e343-hx (=> I64 I64)` =
    `(case (<i 3 4) (true (+ (heap-allocated unit) a)) (false a))`, a `fold`
    rewrite whose input side takes a value crossing's answer from the world
    (the call form as `prog/e265-self-heap.prog:19`; `trap.prog` imports
    `ports/process`, `heap-allocated`'s registry, `lib/ports/process.port:36`,
    where it does not already). `corpus.txt` gives it entries `1` with world
    `i4096` and `5` with world `i0`, each as a line `world <tok>...` after its
    `entry` line, and the judge writes that line into the member's stdin as
    `world\t<tok>...` after the entry's line. If the step's first
    run shows `fold` leaving it unchanged, it takes `e343-cx`'s exact shape with
    the `put` replaced.
  - The judge: a `halt` compares its first word and the text from ` t` on;
    `why` stays shown, never compared. A disagreement's view names the first
    differing event by index beside both runs (Q7). Row `VAC` becomes `X`:
    `e343-cx`'s rewrite agrees, every entry's run holding one `put` event. New
    row `XW`: `e343-hx`'s rewrite agrees at both entries, each run holding one
    `heap-allocated` event whose result is its entry's world. `MD`'s pin: `V`
    and `P` (`e343-ud` and `e343-um` as before, and `e343-line` at `1` and `7`,
    whose trace loses `ez-line`'s `put`s), `RES` only for unreached unlisted
    sites. `MV`'s needle moves to step 2's Unit line, answering `(v-i64 0)` in
    place of the unit constructor; its red set `X` (the `unit` case on `put`'s
    answer errs, so `e343-cx` turns `vacuous-other`) and `RES`. The `edit` that
    applies `MV` lives in `tools/test/rewrite-check.sh`, which takes the new
    needle and replacement. The header's pins say why each moved, as
    `prog/gate-n-ary-return.chiral:50-52` does.
  - The residue: `vacuous-crossing` leaves the header's class list; every entry
    of that class the base leg turns stale is deleted, each named by the gate's
    view (`e343-cx`'s at least).
- **Change, in `E348`'s files:** `vacuous-crossing` leaves the class list in
  `t1-residue.chiral`'s header (`E348-preserve-t1-SPEC.md:324-330`) and every
  other `E348` file that names the class (`gate-t1-agree.chiral`, and the
  code mapping `rc-err-class`'s `crossing` answer to it), as landed; an entry of
  that class in `t1-residue.chiral`, if the gate names one stale, is deleted.
- **Check:** blob hash equal to step 0's; Phase 140 green with `X` and `XW`
  passing and `MD` and `MV` each on its new pin; Phases 65, 116, 142 and 146 as
  before; a scratch probe reads `put` over `"hi"` as
  `ok kunit() t x707574(s6869)=kunit()` (the nullary form as landed) and `read`
  with an empty world as `err` naming `read`.
- **Size:** M. About +55 lines in `eval.chiral`; +40 to +60 over `E343`'s
  module and subject; +20 to +40 in its judge; fixture and corpus about 10;
  residue and `E348` a few lines.

### Step 3: the table, the generator, the judge, the front end, Phase 149 (one commit)

**`tools/test/samples/e352/crossings.tsv` (new), the constants.** Plain bytes,
tab-separated, written by hand from the declarations, never computed by a tool.
Header lines `law <id> <text>`: `unit-rule` (erase discards the wrapper's
result, `erase.chiral:343-348`), `terminal` (`process.port:13-14`), `world`
(Q4), `fit` (Q4), `trace` (Q2, Q6), `internal-state` (`enforcement-N86.md:268`).
Two row kinds:

- `class <name> <unit|value|terminal> <ty> <decl-file:line> <note>`, 46 rows,
  `<ty>` one of `unit`, `i64`, `bytes`, `data:<Dn>`, `word` (the terminal rows),
  from §2 row 7's split.
- `vec <id> <op> <ty> <args> <world> <expect-run> <expect-rest> <law>`: tokens
  space-separated in `E343`'s value form, `-` for none; `<expect-run>` the text
  `rc-run-text` prints, or `err <prefix>`, the prefix the message's fixed text
  through the op's name, so an error from another line (`E218`'s unknown-op
  line among them) never passes it; `<expect-rest>` the world left over.
  One vector per class row: a `unit` crossing over its arguments with a world of
  one spare answer, which must survive; a `value` crossing with a world of its
  answer and one spare; each terminal crossing twice, at `unit` and at `i64`,
  each `halt` ending in its `z` event. About 50 vector rows.

**`prog/e352-crossings.prog` (new), the generator.** Imports `prelude/prelude`,
`prelude/string`, `ports/stdio`, `ports/fd`, `lowering/tal/ssa`,
`lowering/tal/eval`, `lowering/tal/crossing-wraps`, `lowering/tal/rewrite-check`;
entry `e352-crossings-main`, resolved by the front end through `judge_blob`. It
judges nothing. Per stdin row `<id> <op> <ty> <args> <world>` it builds the TFn
over parameters `0` to `k-1`, `(i-prim k op (0 .. k-1) ty)`, `(t-ret (k))`,
runs `tal-eval` at fuel 10 with every table `nil` and the decoded world, and
prints `<id>\t<run>\t<rest>`. Fixed rows after the stdin rows:

- `S <name>`: every key of `crossing-wraps`, read as a value;
- `Q1`: `put`, `read`, `put` in one block, world `b41 i9`: three events in
  order, `read` answering `b41`, rest `i9`;
- `Q2`: a caller that crosses, calls a callee that takes a value crossing's
  answer, and crosses again: the trace caller, callee, caller and the world
  consumed across the call;
- `Q3`: a caller that crosses, then calls a callee that `exit`s at an `i64`
  position: the caller halts with its own event, then the `z` event, and none
  of its later crossings (the caller's event is what `MX-call` loses, and the
  `i64` type keeps `MX-order` off this row);
- `Q4`: `exit` typed `Unit` halts (the audit's order, `enforcement-N86.md:264`);
- `Q5`: `i-bnew` then `put` of the cell: `err crossing: a cell argument`;
- `Q6`: `read` with an empty world: `err` naming `read`;
- `Q7a` to `Q7d`: a misfit per kind (`i64` given `s`, `bytes` given `i`, `str`
  given `b`, `data` given `i`), each `err` naming the op;
- `Q8a` to `Q8d`: `word` accepting `i`, `s`, `b` and `k`; `Q8e`: `str` accepting
  `s`, the one `tt-str` fit no declaration reaches (§2 row 7).

**`prog/gate-crossings.chiral` (new), the judge.** A raw entry module on
`E208`'s floor, entry `gate-crossings-main`, imports as
`prog/gate-n-ary-return.chiral` does and nothing under `lowering/`
(`records/author-calls.md:545`, `:698`). Stdin:

```
tmp <dir>
table <path>                    tools/test/samples/e352/crossings.tsv
leg base <compiler> <blob>      the generator resolved over lib/
mut <label> <compiler> <blob>   the eleven mutants of §4, in order; an edit
                                refused leaves <blob> empty and the leg red
```

Per leg it compiles the generator blob with the compiler as a child and runs it
once on the vector rows. Every value check is
`(ex (obk-given <row>) (ob-stdout <want>) (pv-meaning <law>))`; the table read is
`pv-fixed` with its path and an empty digest (`E333`'s labelling,
`docs/elements/specs/E333-fold-rules-SPEC.md:67`). Values compare as text; the
judge computes nothing on an operand. Deadlines are the judge's: compile 120 s,
run 20 s.

**`tools/test/crossings.sh` (new), the front end.** `tools/test/eval-ops.sh`'s
shape (`E218-eval-ops-SPEC.md` step 4): it sources `judge.sh`, exports
`CHIRALITY_NO_CACHE=1`, resolves the generator over `lib/` and over a fresh
scratch copy per mutant with one `edit` each (needle once, file changed, else
the blob is emptied and the leg reads red), removes each scratch tree once its
blob exists, builds the judge with `judge_build
"$REPO/prog/gate-crossings.chiral" gate-crossings-main "$S/judge"` and runs it
last under `ulimit -s unlimited`. No compiler generation, no `timeout`, no
stderr file (`records/author-calls.md:546`, `:547`).

**`tools/test/run-tests.sh`:** one line, `run_phase 149 "the reference evaluator
records every crossing as an event and replays its result from a world (E352)"
crossings.sh`. Where the working copy carries another lane's hunks in that
file, the commit carries this hunk alone (`git apply --cached`, commit without a
pathspec).

- **Size:** L. Table 100 to 120 rows; generator 160 to 220 lines; judge 280 to
  350; front end 100 to 140; one phase line.

### Step 4: measure, pin, record

- Run Phase 149 alone through `tools/contain/contain.sh`, one heavy job on the
  machine; probe `e352p1`'s closure compiled at a 44 MB peak, so twelve legs fit
  under `E218`'s per-leg figure (0.83 s, 77 MB, `E218-eval-ops-SPEC.md` step 5).
  Record wall time and peak in the commit message.
- Pin each mutant's red set from the run, each a subset of the family §4
  predicts; a red outside its family is a defect in the arm or the mutant, fixed
  before the pin.
- On the way out: `docs/elements/ledger.md` E352 to `built` naming Phase 149;
  the catalog row's state column; `docs/definitions/status-ledger.md` at its
  rung; the roster row `enforcement/N86` notes E352 built and moves to `built`
  only when `E353` is built too; `records/lenses/problems.md` PRB-231 (`:3026`)
  to `FIXED`, citing Phase 140's `X` row and `MD` pin; the `LE32` row
  (`docs/arcs/lowering-and-emit-arc.md:309`) cites question 14's contract
  (`enforcement-N86.md:260`), the stale line the audit found; a
  `records/enforcement-arc.md` row, six fields, for §2 rows 3, 4 and 10.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase evaluates a crossing. At HEAD `put` answers `ok i0`
  (probe `e352p1`); under `E218` every crossing answers
  `ev-err "eval-prim: unknown op <op>"`, and Phase 140 reads every effectful
  rewrite `vacuous-crossing`, `dead`'s dropped `put`s included
  (`E343-rewrite-check-SPEC.md:447-449`).
- **Named phase:** Phase 149, `tools/test/crossings.sh`; Phase 140 re-pinned at
  step 2.
- **Rows** (counts pinned at step 4):

  | row | checks |
  |---|---|
  | K1 | the table reads, non-empty, its header's laws cover every row's law id (`pv-fixed`) |
  | R0 | the base leg exits 0 and prints one line per row it was handed |
  | SET | the `S` names equal the 46 `class` names as sets |
  | CLS | every `class` row has a vector of its class and type; each terminal row two, at `unit` and `i64` |
  | XU | the 8 unit vectors: run `ok kunit()` with one `x` event of its arguments, rest unchanged |
  | XV | the 36 value vectors: the world's answer as result and in the event, rest one shorter |
  | XT | the 4 terminal vectors: `halt`, the trace ending in the `z` event |
  | XF | `Q5` to `Q8e`: the cell, the empty world, the four misfits, the five fits |
  | XQ | `Q1` to `Q4`: order, threading across a call, a halt in a callee, `exit` at `Unit` |
  | MU1 to MU11 | each mutant's red set equals its pin |

- **Mutants**, one edit each in a scratch copy, the generator rebuilt over it:

  | mutant | edit | must redden |
  |---|---|---|
  | MX-drop | a value crossing binds its answer and conses no event | XV, XQ, XF's five fits |
  | MX-unit | the Unit line also drops the world's head | XU (rest), XQ |
  | MX-term | the terminal test removed | XT, XQ (`Q3`, `Q4`) |
  | MX-order | the terminal test moved after `is-unit-ty` | XT's `unit` rows, `Q4`; XT's `i64` rows and `Q3` stay green |
  | MX-fit | `ev-fits` answers `true` | XF's four misfits |
  | MX-args | every event records `nil` arguments | every row whose run holds an event over a non-empty argument list: XU, XV, XT, XQ, XF's five fits |
  | MX-unseen | the crossing test skips `read` | every row that crosses on `read`: XV's `read` row, `Q1`, `Q6` (the unknown-op error fails its prefix) |
  | MX-call | the `i-call` arm starts its callee on `(tape nil nil)` | `Q2`, `Q3` |
  | MX-rev | `tape-out` leaves the events newest first | every row whose run holds two or more events: `Q1`, `Q2`, `Q3` |
  | MX-cell | the cell test removed | `Q5` |
  | MX-set | `crossing-wraps` gains `(pair "e352-extra" "wrap-put")` | SET alone |

  The design's six (`enforcement-N86.md:255`) are MX-drop, MX-unit, MX-term,
  MX-fit, MX-args and MX-unseen; MX-order holds the audit's amendment, MX-call
  and MX-rev the inner entry and `tape-out` of §2 row 4, MX-cell question 2's
  refusal, MX-set the set row. `N49` derives more.
- **Expected:** `crossings: N passed, 0 failed`, N pinned at step 4; Phase 140
  green with `X`, `XW` and its six mutants on their pins.
- **Done when:** `bash tools/test/crossings.sh` run contained prints `0 failed`
  with every MU row green, Phase 149 is dispatched by `run-tests.sh`, Phase 140
  reads green with `MD` reddening `V` through `e343-line`, Phases 65, 116, 142
  and 146 read as before, and the compiler blob's hash equals step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the allocator cells: `E353`, the same design's second element; either lands
    second over the other's forms, never both in flight
    (`docs/decisions/decision-dispatch-cadence.md`);
  - a world inside each compile, drawn from each value crossing's result type:
    `enforcement/N43` (`records/author-calls.md:117`,
    `docs/arcs/enforcement-arc.md:597`), with the precondition `:117` leaves open
    (`enforcement-N86.md:270`); the position sweep for the world decoder is owed
    when `N43` brings `tal-eval` into every compile (`:359`);
  - the source evaluator's crossing and the pointwise relation of the two
    traces: `lowering-and-emit/LE32`, against question 14's contract; `E348`'s
    `vacuous-source-crossing` retires there;
  - `obs-sys` at syscall grain: `chirality-machine/CM8`;
  - a data answer's constructor tested against its type (§2 row 6): rides
    `N43`'s type-drawn world, where the data table is in hand;
  - `heap-allocated`'s native answer: no claim, by design (`:268`);
  - the bank shard: a `doc-audit` of [[banks/verification]] adds the crossing
    in the evaluator when this builds (`enforcement-N86.md:348-349`);
  - the three unpinned sources: one `research` run (§2 prior art).
- **Follow-on:** `E353` composes its word cells with this rendering; `E349`,
  `E199`, `E339` and `E262` each class their new crossings in Phase 149's table
  when they land second (§2 row 8); `enforcement/N7`'s repair of `dead` is now
  convicted by Phase 140's `V` row through the trace.
- **NEEDS-AUTHOR:** none. Every disposition rests on the audited design, a
  settled document or a measured file.
- **Related:** [[arcs/parts/enforcement-N86]] · [[arcs/enforcement-arc]] rows
  `N86`, `N23` (`E343`), `N13` (`E348`), `N35` (`E218`), `N43`, `N49`, `N7` ·
  `lowering-and-emit/LE32` · `chirality-machine/CM8` · [[banks/verification]] ·
  [[banks/port]] · [[tal-spec]] · [[records/findings]] FD-23, FD-55 · PRB-231 ·
  E208, E218, E261, E262, E264, E330, E333, E338, E343, E345, E348, E349, E353.
