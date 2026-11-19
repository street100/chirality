---
row: enforcement/N86
arc: enforcement
title: the reference evaluator models a crossing, so a rewrite of an effectful TFn is checked and not read vacuous; the same row owns the eleven region-buffer allocators the evaluator models none of
kind: law
origin: new
req: 7, 6
status: audited
updated: 2026-11-19
---

# enforcement/N86: a crossing and the region-buffer allocators in the reference evaluator

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-19 at `c2265a6a` (no file this design cites moved since
`fbfd000a`). Every probe is one `bin/chirality` call, or one run of the ELF it
built, under `tools/contain/contain.sh`, `ulimit -s unlimited`, from scratch
files outside the tree. No generation was built and the suite was not run.

## 1. The obligation

- **The row:** `tal-eval` runs a TFn that holds a crossing to a result a
  rewrite check can compare, so `opt-tfns`' rewrite of an effectful TFn is judged
  by value and the order and content of what it crosses; and `tal-eval` answers
  the eleven region-buffer allocators from their definitions, so a rewrite of a
  TFn that allocates a buffer is judged too.
- **Serves:** requirement 7 of [[arcs/enforcement-arc]], "Every rewrite the
  optimizer adopts, and every translation that changes emitted code, carries
  evidence that its output means what its input meant"
  (`docs/arcs/enforcement-arc.md:487-488`). The roster row's `req` cell reads 6
  (`:1693`): each `vacuous-crossing` and `vacuous-alloc` residue entry `E343`
  lists is a premise no fixture reaches, and this row turns them into checked
  rows, so requirement 6's residue shrinks with it.
- **Goal:** [[goals/enforcement]], condition 3, "every adopted rewrite is
  checked" (`docs/goals/enforcement.md:46-51`).

## 2. What the tree holds

- **Bank:** [[banks/verification]] carries the evaluator as shards 2 and 9 and
  the coverage map's `interp` vs `tal-eval` and `tal-eval` vs native legs
  (`docs/banks/verification.md:484-485`). No shard names a crossing in the
  evaluator or a trace of effects; the bank is silent on this row's subject,
  which is a missing shard of an existing concept and no new concept.
  [[banks/port]] defines a port as "a typed crossing in a process's membrane",
  which is the object the event below records.
- **Position sweep:** not owed. The row designs no shipped primitive. `eval.chiral`
  sits outside `prog/compiler.prog`'s closure (`E218`'s and `E343`'s SPECs each
  check the blob hash unchanged across edits to it,
  `docs/elements/specs/E218-eval-ops-SPEC.md:73`), so nothing here builds,
  formats, parses, frees, indexes or crosses on the shipping path.

| what exists | where | rung | reached by |
|---|---|---|---|
| a crossing on the shipping path: `opt-tfns` folds every TFn `compile-fn` emits, inside `lower-pool`, before `filter-erasable` | `lib/lowering/compile-back.chiral:275`, `:182-189` (its comment: "crossings (put/print) erase fine") | IMPLEMENTED | every compile |
| a crossing at TAL: an `i-prim dst op srcs ty` whose `op` has a row in `crossing-wraps`; erase calls the crossing's entry and, when `ty` is `Unit` by `is-unit-ty`, overwrites `dst` with tag 0 whatever the wrapper returned; a value crossing keeps the wrapper's result | `lib/lowering/tal/erase.chiral:335-336`, `:343-348`; the table `lib/lowering/tal/crossing-wraps.chiral:22-69`, `cw-lookup` `:71-76` | IMPLEMENTED | every compile |
| the crossing set: 46 rows, measured by a probe printing `(length crossing-wraps)` beside `tal-eval` (`crossings 46`) | `crossing-wraps.chiral:22-69` | IMPLEMENTED | erase, `sys-linkage`, and `E343`'s run module by import (`E343-rewrite-check-SPEC.md:159-161`) |
| two crossings that never return: `exit` and `halt`, declared to a result that is their own erased type parameter | `lib/ports/process.port:13-14` | IMPLEMENTED | programs that end |
| the evaluator: no crossing, "Sysface (sys/bptr) omitted (pure floor)"; `eval-prim2` answers `(v-i64 0)` for every name outside `+ - * / %` | `lib/lowering/tal/eval.chiral:11`, `:97-106` | SEEDED | `prog/e263-n-ary-return.prog`, `tools/test/samples/e314/e314_eval.prog` (`E218-eval-ops-SPEC.md:70`) |
| what a crossing evaluates to today, measured: a one-instruction TFn `put` over `7`, typed `Unit`, answers `ok i0`, a word where the shipped program holds the `unit` constructor | probe `n86p1`, rc 0, peak 30 MB | measured | nothing |
| the threaded machine state the trace would ride: `Store` of byte cells, `RunR` `r-ok (vs, st)`, `r-err`, `r-oot`; `ER` the same at instruction grain | `eval.chiral:28-35`, spine `:147-247` | SEEDED | the two consumers above |
| `E218` (audited, unbuilt): `ev-ok`/`ev-err`/`ev-oot`/`ev-halt (why)`, `v-bytes`, one dispatch `EvP`; every unmodelled name answers `eval-prim: unknown op <op>`; the eleven allocators answer `eval-prim: not modelled: <op>` from a list `ev-unmodelled`; the three seal exits are identity on one operand; a crossing model is a non-goal owned here | `E218-eval-ops-SPEC.md:40-42`, `:199-230`, `:261`, `:289-290`, `:438-441` | DESIGNED (SPEC audited) | `E343`, `E348` |
| `E343` (audited, unbuilt): renders each run, classes an `err` by message, `unknown op <op>` read `crossing` when `cw-lookup` finds it; residue classes `vacuous-crossing` and `vacuous-alloc`, both owned by this row; its `M-dead` leg reads `dead`'s dropped `put`s as `vacuous-crossing` | `E343-rewrite-check-SPEC.md:168-178`, `:263-268`, `:421`, `:447-458` | DESIGNED (SPEC audited) | Phase 140 when built |
| `E348` (audited, unbuilt): target class `vacuous-crossing` owner this row; a `v-cell` at a cast answers `cast: a cell value`, owner this row; the slot face's length word listed `vacuous-other` under `N35`; the source side's crossing is `vacuous-source-crossing`, owner `lowering-and-emit/LE32` | `E348-preserve-t1-SPEC.md:81`, `:84`, `:326-330`, `:545-546` | DESIGNED (SPEC audited) | its T1 phase when built |
| the source evaluator's crossing model, owed elsewhere | `docs/arcs/lowering-and-emit-arc.md:309` (`LE32`, widened at `4501ca7c`) | open | none |
| the floor spec's crossing observable, at syscall grain: `obs-sys n args`, "the syscall number and its arguments ... what crosses, never the kernel's internal effect" | `docs/definitions/tal-spec.md:45-47`; `lib/lowering/tal/spec.chiral:31`; `chirality-machine/CM8` gives the step model that arm (`docs/arcs/chirality-machine-arc.md:230`) | DESIGNED | `tal-step` when `CM8` builds |
| the eleven allocators: `prim2lib` rows routing each name to a hand routine in `buf-lib`; each routine allocates with `ti-bnew` and fills or copies through slot instructions, so every allocated cell is the routine's own | `erase.chiral:189-199`; `lib/lowering/tal/bytes.chiral:899-997` (`nb-buf-new` ... `nb-hbuf-from`), list `:999-1004` | IMPLEMENTED | images that name one |
| the carriers: `Buf s A n` one word per slot, "I64 and a boxed value are one word"; `Hbuf` 16-bit slots and `Bbuf` byte slots of I64, masked; `Bbuf`'s length word is its used length, set by `bbuf-used`; frozen `Arr` and `Harr`; none has a constructor; the seal's three arms retype the block's result word with no copy | `lib/memory/buf.chiral:4-15`, `:33-37`, `:64`, `:68` | IMPLEMENTED | Phase 61 |
| reads and writes already lower to slot instructions the evaluator models; `bbuf-used` writes slot -1 of the word face | `lib/lowering/upper/lower.chiral:220-256`; `eval.chiral:212-231` (`i-sget`, `i-sput`), `:12-15` (a boxed slot and the length word are `e-err`) | SEEDED | lowered code |
| no host op stands in for an allocator: `seal-bytes exit` and `str->bytes` both erase to `nb-id` while `E218` gives `str->bytes` its own arm, `v-str` to `v-bytes` | `erase.chiral:165`, `:192-201`; `E218-eval-ops-SPEC.md` step 3 class C10 | precedent | `E218` |
| how many shipped TFns hold a crossing or an allocator, measured by probe `n86p2` (per def, `compile-fn` as `prog/optimizer-census.prog:153-163` runs it, counting `i-prim`s whose op `cw-lookup` finds or is one of the eleven) | over `prog/compiler.prog`'s blob: `tfns=2055 with-crossing=7 crossings=9 with-alloc=0 allocs=0 skipped=4` (`compile-main`, `read-fd-go`, `emit-jtb-bodies`, `emit-code`, `check-len`, `resolve-label`, `x64$2`); over `tools/test/samples/e259/g_grow.prog`: `tfns=19 with-crossing=1 with-alloc=3` | measured | nothing |

**Prior art.** CompCert defines a behavior as termination, divergence or going
wrong, each carrying "a trace of the input-output operations (system calls)
performed during the execution", and preservation as both programs producing
exactly the same observable behaviors (`COMPCERTCACM:137-147`, `:157`); a pass is
proved by a simulation whose transitions have "the same observable effects (same
traces of input-output operations, in our case)" (`:1640-1645`, `:1682-1685`).
Read live at `common/Events.v` (unpinned): `Event_syscall` records "the name of
the system call, its parameters, and its result"; an external call produces at
most one event; and external calls are "deterministic up to matching between
traces", formally `t1 = t2 -> vres1 = vres2 /\ m1 = m2`, so a run is fixed once
the results the world returned are fixed. CakeML's FFI semantics (unpinned, read
from the AFP's generated theory `Ffi`) parameterizes the machine by an oracle,
logs each call as an `IO_event` of name and bytes, and recovers the trace
semantics as one oracle instance over a list of events. The WebAssembly core
spec's host-function rule (unpinned, `exec/instructions` §Host Functions) makes
a host call non-deterministic, ending in a trap, an exception or a regular return
that "must consume and produce the right number and types of WebAssembly values".
Each source answers this row's fork the same way: the compared object is the
trace of crossings with their results, the world is an input that fixes each
result, and a result is constrained only by its type. `FD-55` §4 and `FD-200`
already pin translation validation's cost and placement; none of them pins the
event shape. **Owed:** one `research` run pinning `Events.v`'s `event` and
`external_call` determinism clause, CakeML's `ffi.lem` oracle and `trace_oracle`,
and the WebAssembly host-function rule, so §5's citations to them resolve. Not
blocking: the shape rests on `COMPCERTCACM`, which is pinned. Queried and not
found among the pins: how a byte-addressed reference memory holds a boxed value
(the fork in §4 Axis 3); that query rides the same run.

⚑ *2026-11-19, DESIGN audit: translation validation answers the fork the same way, pinned. Necula's validator takes "observable behaviors where the set of observable events are function calls and returns" (`TVPLDI:455-457`, read in `FD-23` item 5), the same answer at call grain. The three `Events.v` phrases quoted above were re-read live at CompCert `master` `common/Events.v:40`, `:678`, `:689-693` and hold; the file is still unpinned, so the owed run stands.*

## 3. The delta

1. **The crossing.** `tal-eval` has no notion of one. An `i-prim` naming any of
   the 46 crossings answers a word today and `ev-err` under `E218`; nothing
   records that it crossed, what it passed, or in what order, and nothing
   supplies the result a value crossing returns. So `E343` can only drop an
   effectful entry as `vacuous-crossing`, and `dead`'s dropped `put`s, the
   whole of EN-24's G4 failure, stay invisible to the gate built to convict
   them (`E343-rewrite-check-SPEC.md:447-449`).
2. **The ending.** `exit` and `halt` do not return, and `tal-eval` would run on
   past them.
3. **The allocators.** None of the eleven is answered, and two pieces of the
   cell they make are unmodelled beside them: a boxed value in a `Buf` slot and
   the length word `bbuf-used` writes (`eval.chiral:12-15`). `seal-bytes exit`
   is identity under `E218`, so a sealed `Bbuf` would reach a `Bytes` consumer
   as a cell where `E218`'s byte ops read `v-bytes`.
4. **The consumers' seams.** `E343`'s rendering and error classes, `E348`'s
   class table and cast arm, and `E218`'s eleven `n86` rows each name this row
   for what changes when it lands; the source evaluator's crossing (`LE32`)
   needs the event form fixed here to agree with it.

What is not missing: the crossing set and its test (`cw-lookup`, shared with
erase), the Unit rule (`is-unit-ty`), the slot instructions, the routines that
define each allocator, and the gates' floor (`E208`, `E343`'s judge form).

**Verdict:** a real delta, in two independent parts (§6).

## 4. The shapes

### Axis 1: what a crossing evaluates to

#### Shape X-T: a trace of crossings, results replayed from a world given as input
- **Form:** `tal-eval` takes a world, an ordered list of `Val`, beside its
  arguments. An `i-prim` whose op `cw-lookup crossing-wraps` finds (the test
  erase makes at `erase.chiral:343`) is a crossing. A crossing typed `Unit` by
  `is-unit-ty` answers `(ev-con "unit" nil)` and consumes nothing, as erase
  discards the wrapper's result (`:346`). A value crossing consumes the world's
  next answer, which must fit the `i-prim`'s `ty`. `exit` and `halt` record
  their event and end the run. Every crossing appends one event, its name, its
  argument values and its result, to a trace that both sides' runs carry, and a
  rewrite check compares the trace with the value.
- **Costs:** the tape threaded through the spine and carried on the outcomes
  that end a run; a world per corpus entry that reaches a value crossing; every
  consumer of `RunR` and `ER` moves once more after `E218`'s move.
- **Forbids:** a rewrite that drops, adds, reorders or changes the arguments of a
  crossing agreeing with its input; a run inventing a result the world did not
  give.

#### Shape X-M: a model per crossing, drawn from the syscall manifest or the port declarations
- **Form:** each of the 46 crossings gets a semantic arm over a modelled world
  state: a stdout buffer for `put`, an fd table for `open-ro` and `read`, sockets,
  ptys, a process table.
- **Costs:** a second implementation of every wrapper's effect. The manifest
  gives syscall numbers for wrappers and nothing about meaning
  (`lib/lowering/tal/target-linux.manifest:20-74`), several crossings are many
  syscalls (`sock-listen` is guard, socket, bind and listen,
  `crossing-wraps.chiral:50`), and the port declarations give types only, which
  X-T already reads.
- **Forbids:** nothing more for a rewrite check. Both sides run one IR under one
  world, so any deterministic world separates them exactly as a replayed one
  does. The model earns its cost only against a native run, which is the
  unrostered `tal-eval` vs native leg (`E218-eval-ops-SPEC.md:442-443`).

#### Shape X-R: every effectful rewrite stays named residue
- **Form:** `E343` as audited: `vacuous-crossing`, owner this row, forever.
- **Costs:** nothing to build.
- **Forbids:** checking any rewrite of the 7 effectful TFns in the compiler's own
  blob and of every effectful corpus TFn, and convicting `dead`'s dropped crossing
  through the trace. Requirement 7 then cannot close.

### Axis 2: which outcomes carry the trace

#### Shape T-a: the tape rides `e-ok`, `ev-ok`, `e-halt` and `ev-halt`
- **Form:** a `Tape` of the events so far and the world remaining, threaded like
  the `Store`; the two outcomes a check compares carry it. `ev-err` and
  `ev-oot` carry none.
- **Costs:** four constructors gain a field.
- **Forbids:** reading a trace prefix off an error or an exhausted run.

#### Shape T-b: every outcome carries the trace
- **Form:** CompCert's behaviors, the trace on going-wrong and divergence too.
- **Costs:** the two further constructors and every match on them.
- **Forbids:** nothing T-a allows. No consumer compares a prefix: `E343` drops an
  entry whose input side errs or runs out and reads an output-side error as a
  disagreement and an output-side `oot` as exhausted, whatever either crossed
  (`E343-rewrite-check-SPEC.md:303-308`).

### Axis 3: what an allocator makes

#### Shape A-K: own arms over typed cells
- **Form:** each allocator answered by its own arm in `eval-prim`, written from
  its routine (`bytes.chiral:899-997`), making a fresh `Store` cell. A cell holds
  either word slots as `Val`s (`Buf`, and `Arr` by `seal-arr exit` and
  `buf-snapshot`) or byte slots with a length word (`Hbuf`, `Bbuf`, `Harr`).
  `i-sget`/`i-sput` at `sw64` index a word cell; at `sw16` and on the byte face
  they read and write bytes as today; slot -1 of a byte cell is its length word,
  which `i-blen` reads and `bbuf-used` writes within the capacity; `seal-bytes
  exit` dereferences a byte cell to the `v-bytes` of its first length-word bytes,
  as `E218` gives `str->bytes` an arm where erase writes `nb-id`.
- **Costs:** `Store`'s cell becomes a sum and every store reader cases on it;
  eleven arms; the cast arm and `E343`'s renderer each learn a word cell.
- **Forbids:** a boxed slot or a used length reading as an error the program
  cannot produce.

#### Shape A-B: own arms over byte cells only
- **Form:** as A-K with every cell `Bytes`; a boxed slot and the length word stay
  `e-err`.
- **Costs:** eleven arms.
- **Forbids:** checking any `Buf` of a boxed type and any sealed `Bbuf`; each such
  run reads `vacuous-other`, which `E348` today assigns to `N35` for the length
  word (`E348-preserve-t1-SPEC.md:329`), a row whose SPEC builds neither.

#### Shape A-L: run the routines' own definitions
- **Form:** lift each `buf-lib` TIFn into the SSA IR and `tal-eval` it, so the
  definition is the routine.
- **Costs:** a lift that cannot be written as one module, since `tal-ssa` and
  `tal-ir` reuse the constructor names `TIFn`, `ti-fn`, `ti-ret`, `ti-tcase`
  (`lib/lowering/tal/reify.chiral:5-8`), and a seam between the routines' integer
  tags (`ti-tcase 4 false ((0 nil) ...)`, `bytes.chiral:870-880`) and the
  evaluator's constructor names. That is an evaluator over the erased form, which
  is `enforcement/N50`'s subject (`docs/arcs/enforcement-arc.md:604`).
- **Forbids:** nothing A-K allows, at the price of a second IR in the oracle.

#### Shape A-R: the allocators stay residue
- **Form:** `E218`'s `not modelled` rows and `E343`'s `vacuous-alloc`, owner this
  row, forever.
- **Forbids:** checking any rewrite of a buffer program; 3 of 19 TFns in the one
  buffer fixture measured.

## 5. The call

- **Chosen: X-T with T-a, and A-K, as two elements.** X-T is the shape every
  published semantics surveyed in §2 takes for an external call, and the only one
  whose cost buys discrimination for a same-IR check; X-M spends a second
  operating system on a distinction no rewrite can make, and X-R and A-R leave
  requirement 7 open by construction. T-a carries the trace exactly where a
  consumer reads it. A-K is the carrier's own definition at the evaluator's level
  (`buf.chiral:4-8`: "I64 and a boxed value are one word", the length word "its
  used length"), where A-B leaves the two pieces every sealed `Bbuf` and every
  boxed `Buf` reach as errors, and A-L imports a second IR.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | what a crossing is to the evaluator | RESOLVED | the test erase applies: `cw-lookup crossing-wraps op` (`erase.chiral:343`). `eval.chiral` imports `lowering/tal/crossing-wraps`, measured to load beside it (probe `n86p1`), so the evaluated crossing set is the shipped one by construction |
| 2 | the event | RESOLVED | `(xev (op Str) (args (List Val)) (res Val))`: the crossing's name, the `srcs` values in order, and the result the run bound. The name is the entry label's grain, which `H8` compares (`crossing-wraps.chiral:12-18`), and CompCert's `Event_syscall` triple. A `v-cell` argument answers `ev-err "crossing: a cell argument"`, a value no typed program passes, since a buffer leaves its block only through a seal arm (`buf.chiral:10-14`) |
| 3 | a Unit crossing's result | RESOLVED | `(ev-con "unit" nil)`, no world answer consumed, under the predicate erase uses (`is-unit-ty`, `erase.chiral:335-336`, `:346`): the shipped program holds tag 0 whatever the wrapper returned. The constructor name is the one `lower.chiral:230-231` writes |
| 4 | a value crossing's result | RESOLVED | the world's next answer, tested against the `i-prim`'s `ty`: `tt-i64` a `v-i64`, `tt-str` a `v-str`, `tt-bytes` a `v-bytes`, `tt-data` an `ev-con`, `tt-word` any. An empty world answers `ev-err "crossing: the world has no answer for <op>"`, a misfit `ev-err "crossing: the world's answer for <op> does not fit its type"`. No default is invented (the honest default is no answer); `E343`'s `rc-err-class` reads both `other`, the corpus's input, owner `enforcement/N23` (`E343-rewrite-check-SPEC.md:172-177`, `:263-268`) |
| 5 | the two that never return | RESOLVED | `exit` and `halt`, whose declared result is their own erased type parameter (`process.port:13-14`), append their event and end the run as `ev-halt` with why `crossing <op>`. `E218` makes `why` diagnostic and compares a halt by its first word (`E218-eval-ops-SPEC.md:200-202`); the trace's last event carries the code or the message, so an exit and a trap stay apart. The set is a two-name list in `eval.chiral`, held to the declarations by the gate's class table (question 9) |
| 6 | where the trace rides | RESOLVED | T-a: `Tape` = `(tape (evs (List XEv)) (rest (List Val)))`, threaded with the `Store`; `e-ok`, `ev-ok`, `e-halt`, `ev-halt` each gain it. `tal-eval` takes the world after the literal table `E218` adds, and every consumer of `RunR` and `ER` moves in the same commit, as `E218` step 2 moves them (`E218-eval-ops-SPEC.md:70`, `:231-234`) |
| 7 | the comparison | RESOLVED | two runs agree when value and trace agree, event by event; the first differing event is the disagreement's evidence. `E343`'s `rc-run-text` appends the trace to `ok` and `halt` renderings, and its classes lose `crossing` for every name the table classes. Owner of the edit: this element, which lands after `E343` so Phase 140 is its acceptance evidence: the `M-dead` leg's dropped `put`s move from `vacuous-crossing` residue to `V`, and the census gate refuses the stale entries until this commit removes them (`docs/decisions/decision-census-gates.md:32-51`) |
| 8 | where a world comes from | RESOLVED for the gate, DEFERRED for the compile | the gate: each corpus entry carries an ordered world in the value text form `E343` renders (`i<n>`, `s<hex>`, `b<hex>`, `k<cn>(...)`). In each compile: `enforcement/N43` draws a world from each value crossing's result type as it draws arguments (`records/author-calls.md:117`, `docs/arcs/enforcement-arc.md:597`) |
| 9 | the gate | RESOLVED | a phase at the first free number (`records/author-calls.md:73`), a native judge on `E208`'s floor importing nothing under `lowering/` (`:545-547`), a table written by hand from the 46 declarations classing each crossing `unit`, `value <ty>` or `terminal`, and a set-equality row against the `crossing-wraps` names the generator prints, so a 47th crossing reddens until classed, as `E218`'s G2 holds its 54 ops (`E218-eval-ops-SPEC.md:59`). Vectors per class; mutants at least: the event dropped, a Unit crossing consuming an answer, a terminal crossing continuing, the fit test removed, the arguments not recorded, one crossing name unseen by the evaluator. `N49` derives more |
| 10 | the allocator cells | RESOLVED | A-K. Each arm follows its routine: `new (n, fill)`, `grow (m, b, fill)` copying `b`'s slots then filling, `snapshot (b)` a fresh copy, `from-arr (n, a)` a fresh copy (`bytes.chiral:899-997`); `Hbuf` writes mask to 16 bits and `Bbuf` to 8 as `le-write` and `bput-bytes` do (`eval.chiral:71-72`, `:115-119`). A `bbuf-used` beyond the capacity answers `ev-err`, a value the refinement `(<= n)` excludes (`buf.chiral:64`) |
| 11 | the gate for the allocators | RESOLVED | `E218`'s own table and Phase 142: its eleven `n86` rows become a class of modelled rows with vectors, as its residue provides (`E218-eval-ops-SPEC.md:438-441`); mutants at least: grow without the copy, snapshot sharing its source, `i-blen` ignoring the length word, a word cell refusing a boxed value, `seal-bytes exit` ignoring the length word, `bbuf-snapshot` answering a cell |
| 12 | the length word's owner | RESOLVED | this row, with the cells: `bbuf-used` is its only writer (`lower.chiral:240`) and only an allocator makes a cell lowered code reaches (`E218-eval-ops-SPEC.md:62`). `E348`'s class table lists it under `N35` (`:329`); that line moves with this element |
| 13 | a cell at a cast | RESOLVED | a cell passes a cast to `tt-word` or to the carrier its kind names, word cells to `Buf` and `Arr`, byte cells to `Hbuf`, `Bbuf` and `Harr` (`buf.chiral:33-37`), and blames any other target. The arm goes in `E348`'s deep test, by this element if `E348` has landed, else carried in `E348`'s build; `E348`'s `cast: a cell value` line (`:84`) retires with it |
| 14 | the source evaluator's seam | DEFERRED (`lowering-and-emit/LE32`) | the contract this element fixes and `LE32`'s crossing model meets: an event is a crossing name, its argument values and its result; a world is one ordered list of answers in the text form of question 8, decoded by each evaluator into its own values; a `Unit` crossing answers `unit` and consumes nothing; `exit` and `halt` end the run after their event. `E348` then relates the two traces pointwise by name equality and its value relation, and `vacuous-source-crossing` retires there |
| 15 | the floor spec's `obs-sys` | DEFERRED (`chirality-machine/CM8`) | a different grain: `obs-sys` is a syscall number and arguments in the step model (`tal-spec.md:45-47`); this event is a crossing, one entry label, which a wrapper refines into its syscalls (`crossing-wraps.chiral:12-18`). No conflict; `CM8` owns its own arm |
| 16 | landing order | RESOLVED | both elements after `E218`, whose sums and dispatch they extend; the crossing element after `E343` (question 7); the two never in flight together, one writer of `eval.chiral` at a time (`docs/decisions/decision-dispatch-cadence.md`). `E330`'s rename, whichever lands first, moves `lib/lowering/tal/` to `lib/lowering/lower/` and `tal-eval` to `lower-eval` (`E343-rewrite-check-SPEC.md:75-79`) |

⚑ *2026-11-19, DESIGN audit, questions 3 and 5: the terminal test comes first. `exit` and `halt` take their own type parameter as result (`process.port:13-14`), so at a Unit position the `i-prim`'s `ty` is `Unit` and erase classes them Unit crossings (its comment lists `halt` among them, `erase.chiral:333-334`). The evaluator tests the two-name list before `is-unit-ty`, so a Unit-typed `exit` still ends the run. A terminal event has no result, so the event is a two-arm sum, `(xev (op Str) (args (List Val)) (res Val))` for a crossing that returns and `(xend (op Str) (args (List Val)))` for the last event of a terminal run. That way no placeholder result is invented.*

⚑ *2026-11-19, DESIGN audit, questions 2 and 10: `bbuf-snapshot` is declared to `Bytes` (`lib/memory/buf.chiral:63`), not to a carrier. Its arm therefore answers the `v-bytes` of a fresh copy, as `seal-bytes exit` does. A `Bbuf`'s grow and snapshot read the length word and never the capacity: `nb-bbuf-grow` copies `ti-blen` bytes and fills from there, and `nb-bbuf-snap` copies `ti-blen` bytes (`bytes.chiral:946-952`, `:975-981`). After a `bbuf-used`, a grow loses the bytes between the used length and the capacity, and so does the evaluator. `i-bget` and `i-bput` keep testing the capacity, which is the refinement's bound (`buf.chiral:60-61`). With both byte exits answering `v-bytes`, question 2's claim holds: no port declares a buffer carrier (`grep Buf lib/ports/*.port` finds nothing), so a cell reaches a crossing only through a defect. Question 11 gains the mutant "`bbuf-snapshot` answers a cell".*

⚑ *2026-11-19, DESIGN audit, a named limit of replay: `heap-allocated` reads the program's own arena cursor (`lib/ports/process.port:20-24`, `:36`). Its native answer changes with every rewrite that changes allocation, and under one world both sides receive the same answer. The class table marks it `value I64, internal state`, and its vectors check only the event. This is correct for a rewrite check, since an optimizer is expected to change allocation. It is no claim about the native answer.*

⚑ *2026-11-19, DESIGN audit, question 8: the in-compile half is the `:117` ruling (both placements), which `N43` carries with the precondition `:117` leaves open: whether type-drawn inputs count as evidence. A world drawn from a result type inherits that precondition. `:552` is the T1 rung's domain ruling and does not scope this question.*

⚑ *2026-11-19, DESIGN audit, the seam with `E218`: the allocator rows in Phase 142 need no revisit of `E218`'s SPEC. Its residue hands the eleven `n86` rows to this row (`E218-eval-ops-SPEC.md:439-441`, rows at `:289-290`), and the cells element lands after `E218` is built (question 16), so its SPEC edits the built table, generator and judge. One cost the size table leaves out: `E218`'s generator builds a one-instruction TFn per row, and its operand forms (`i:`, `s:`, `b:`, `cover:`, `pix:`) and print forms carry no cell (`:281-285`, `:304-308`). An allocator vector is a sequence, new then put then grow then get, so the cells element's SPEC adds a multi-instruction row form, or a cell operand and a cell print form. Each other element that adds a `crossing-wraps` row (`E349`'s `pool-rw-` crossings, by its ledger row) reddens question 9's set-equality row until it is classed, whichever of the two lands second.*

NEEDS-AUTHOR: none. Every disposition rests on a settled document, the code
erase already runs, or a SPEC already audited.

## 6. The mint packet

- **Elements: two.** The crossing trace and the allocator cells share a file and
  constrain nothing in each other: one changes the outcomes and the spine's
  parameters, the other the `Store`'s cell and the `eval-prim` arms; each has its
  own gate (a new phase, and `E218`'s Phase 142). Split per the skill's rule.
- **Band:** `E184-E189` is spent and an arc with no band takes the next free
  number tree-wide (`docs/decisions/decision-lane-split.md:31-35`, `:60-62`);
  the highest minted at `c2265a6a` is `E349`, and `pack.py --mint` recomputes
  `E<NN>`.

⚑ *2026-11-19, DESIGN audit: `E350` and `E351` are minted too (`E351` at `c2265a6a` itself), so the highest at `622b3c4e` is `E351`. `pack.py --mint` mints one element: it takes the first two packet rows as the catalog row and the ledger row (`tools/pack/pack.py:1386-1395`), writes the roster's element cell to that one number (`:1399`, `:1270-1271`), and refuses a second run on the row (`:1343-1345`). The crossing trace's two rows come first, so `--mint` mints it. The allocator cells are then minted by hand under the same rule, the precedent of `emitted-speed/X16` (`E296`, `E297`) and `text-tools/P6` (`E302`, `E304`): take the next number free in the catalog and the ledger, append its two rows below at the end of each, and set the roster cell to list both numbers, `` `E<a>`, `E<b>` ``, the form `row_elements` reads (`pack.py:217`, `:220-233`).*

### The crossing trace

- **Catalog row:**

`| E<NN> | **A crossing in the reference evaluator: tal-eval records each crossing as an event of its name, arguments and result, replays each value crossing's result from a world given as input, and a rewrite agrees with its input only when value and trace agree.** The crossing set is crossing-wraps by the test erase applies; a Unit crossing answers unit and consumes nothing, as erase discards the wrapper's result; a value crossing takes the world's next answer, tested against the i-prim's type, and an empty or misfitting world is an error naming the crossing; exit and halt, tested before the Unit rule, end the run after an event with no result. A tape of events and remaining world threads with the Store and rides the ok and halt outcomes. E343's rendering carries the trace and its crossing class retires; a native judge on E208's floor with a phase number holds a hand-written class table of every crossing beside a set-equality row over crossing-wraps, vectors per class and run mutants. The source evaluator's crossing is lowering-and-emit/LE32, against the contract this element fixes | Not built. Rests on E218 (the outcome sums and the op dispatch) and lands after E343, whose Phase 140 residue entries for dropped crossings go stale with it | OURS (eval.chiral's threaded Store; erase.chiral:343-348 as the crossing rule); CompCert's observable behaviors as traces of I/O events (PAPER, COMPCERTCACM), external calls deterministic given the trace (Events.v, owed pin); Necula's translation validation, calls and returns as the observable events (PAPER, TVPLDI via FD-23); CakeML's FFI oracle and the WebAssembly host-function rule (owed pins) | SH |`

- **Ledger row:**

`| E<NN> | eval-crossing | design | tal-eval crossing model: event of name, arguments and result per crossing-wraps row, world replayed by result type, Unit answered unit, exit and halt end the run; tape on ok and halt outcomes; E343 renders and compares the trace; native judge with class table, set equality over crossing-wraps, phase number and mutants | enforcement/N86 | SH |`

- **Size**, estimated from `E218`'s step 2 threading the literal table and a halt
  through the same spine (about +90 lines, `E218-eval-ops-SPEC.md:241`) and from
  `E343`'s and `E218`'s gate pieces:

  | file | change | lines | in the compiler closure |
  |---|---|---|---|
  | `lib/lowering/tal/eval.chiral` | `XEv`, `Tape`, the world parameter, the tape threaded and on four constructors, the crossing arm, the terminal list | +80 to +120 | no |
  | `prog/e263-n-ary-return.prog`, `tools/test/samples/e314/e314_eval.prog`, `prog/e264-unbox.prog` if landed, `M23.old`/`M23.new` | the new fields and parameter | about 20 | no |
  | `lib/lowering/tal/rewrite-check.chiral` and `prog/rewrite-check.prog` (`E343`) | the trace rendered and compared; world tokens on corpus entries; the crossing class dropped; residue entries removed | +30 to +60 | no |
  | `E348`'s relation module, if landed | the trace related pointwise; the target `vacuous-crossing` class retired | +10 to +30 | no |
  | `tools/test/samples/e<NN>/crossings.tsv` (new) | 46 class rows written from the declarations, vectors per class | 70 to 110 rows | no |
  | `prog/e<NN>-crossings.prog` (new) | the generator: prints the crossing-wraps names and each vector's run | 100 to 160 | no |
  | `prog/gate-crossings.chiral` (new) | the judge on `E208`'s floor | 250 to 350 | no |
  | `tools/test/crossings.sh` (new), `tools/test/run-tests.sh` | the front end; one `run_phase` line | 60 to 100; 1 to 3 | no |

  ⚑ *2026-11-19, DESIGN audit, three corrections to the size table. (1) `E218`'s generator `prog/e218-eval-ops.prog` calls `tal-eval` (`E348-preserve-t1-SPEC.md:85`), so it moves with the consumers row. (2) `E348` classes every definition whose type crosses as `vacuous-source-crossing` before any run (`E348-preserve-t1-SPEC.md:81`, `:545-546`), so this element's trace never meets `E348`'s relation. `E348`'s module takes the new world parameter as `nil` and the tape fields as a consumer of `RunR`. The pointwise trace relation and the retirement of `vacuous-source-crossing` land with `LE32` (question 14). (3) `E343`'s `M-dead` row pins a red set that reads the dropped `put`s as `RES` (`E343-rewrite-check-SPEC.md:421`). This element re-pins that row with `V` red, in the same commit that deletes the residue entries.*

### The allocator cells

- **Catalog row:**

`| E<NN> | **The region-buffer allocators in the reference evaluator: tal-eval answers buf-, hbuf- and bbuf- new, grow and snapshot and buf- and hbuf-from-arr from their routines, over cells that hold a boxed slot and a used length.** A Store cell is word slots as values (Buf, and Arr through seal-arr and snapshot) or byte slots with a length word (Hbuf, Bbuf, Harr); sget and sput index a word cell at sw64 and bytes otherwise; slot -1 of a byte cell is its length word, read by blen and written by bbuf-used within the capacity; a Bbuf's grow copies only the bytes its length word covers; seal-bytes exit and bbuf-snapshot, both declared to Bytes, answer the bytes its length word covers; a cell passes a cast to the word or to its own carrier. E218's eleven not-modelled rows become a modelled class in its Phase 142 with vectors and run mutants | Not built. Rests on E218 (the op dispatch, v-bytes and Phase 142's table) | OURS (bytes.chiral's buf-lib routines as the definition; eval.chiral's slot face; E218's own-arm rule) | SH |`

- **Ledger row:**

`| E<NN> | eval-cells | design | tal-eval region-buffer allocators from buf-lib's routines: word cells holding values, byte cells with a length word, bbuf-used and blen on it, Bbuf grow by the length word, seal-bytes exit and bbuf-snapshot to bytes, a cell at a cast by carrier; E218's eleven not-modelled rows become a modelled class in Phase 142 with mutants | enforcement/N86 | SH |`

- **Size**, estimated from the routines' bodies (eleven of 5 to 11 instructions
  each, `bytes.chiral:899-997`) and the slot face's existing 40 lines
  (`eval.chiral:108-127`, `:212-231`):

  | file | change | lines | in the compiler closure |
  |---|---|---|---|
  | `lib/lowering/tal/eval.chiral` | the cell sum, every store reader cased on it, eleven arms, the length word, `seal-bytes exit` | +100 to +150 | no |
  | `tools/test/samples/e218/eval-ops.tsv`, `prog/e218-eval-ops.prog`, the Phase 142 judge (`E218`) | the class replacing eleven rows, about 40 vectors, five or more mutants | +30 to +50 rows; +20 to +40; +20 to +40 | no |
  | `lib/lowering/tal/rewrite-check.chiral` (`E343`), if landed | a word cell rendered | about 10 | no |
  | `E348`'s cast arm and class table, if landed | the cell arm; the length word's owner line | +10 to +20 | no |

- **Related:** [[arcs/enforcement-arc]] rows `N23` (`E343`), `N13` (`E348`),
  `N35` (`E218`), `N43`, `N49`, `N50`; `lowering-and-emit/LE32`;
  `chirality-machine/CM8`; `E208`, `E259`, `E261`, `E330`, `E345` ·
  [[banks/verification]] · [[banks/port]] · [[tal-spec]] · [[records/findings]]
  FD-55, FD-200 · PRB-231.

## Residue

- **Owed research:** one `research` run, §2's three unpinned sources and the
  boxed-value query. Not blocking.
- **Owed documentation:** [[banks/verification]] has no shard for a crossing in
  the evaluator; a `doc-audit` of the bank adds it when the first element builds.
- **Register drift found:** `records/lenses/problems.md` holds two headings
  numbered `PRB-231` (`:3026`, this row's, and `:3035`, the loader's cat-A fence).
  The roster row's `req` cell reads 6 where its subject is requirement 7 (§1).
- **Unmeasured:** how many TFns `E343`'s corpus ships with a crossing, and how
  many of those `fold` changes. The compiler blob holds 7 of 2,055 with a
  crossing and none with an allocator (§2); `fold` changing any of the seven was
  not measured, since a TFn equality the probe could use does not exist outside
  `E343`'s unbuilt `rc-tfn-text`.

⚑ *2026-11-19, DESIGN audit, residue: the position sweep is skipped only while `eval.chiral` stays outside the compiler closure. `N43` brings `tal-eval` into every compile (`records/author-calls.md:117`), and when it does the sweep is owed for the world decoder and the cell arms. Two stale entries outside this file: the `LE32` row (`docs/arcs/lowering-and-emit-arc.md:309`) does not yet cite question 14's contract, and the `N86` roster cell still reads `req` 6.*

## Audit

`pipeline-audit` at DESIGN level, 2026-11-19, at `622b3c4e`. **Verdict: PASS, not minted** (the caller holds the mint). All six checks ran. Check 1 passes after five citation fixes: `E218` SPEC `:203-227` to `:199-230`, `:265` to `:261`, and `:82` to `:70` twice, plus `bytes.chiral` `:1000-1004` to `:999-1004`. Check 2: §3's four parts are not covered by any shard of [[banks/verification]] and are not built (`eval.chiral:89-106`, `:212-231`). Check 3: three axes, nine distinct shapes, and none of them settled by the tree. Check 4: every RESOLVED cites code or a ruled call, and every DEFERRED names a roster row (`N43`, `LE32`, `CM8`). Question 8's citation was moved from `:552` to `:117`. Check 5: the band is open, all four rows are complete (5 and 6 cells), the split holds (two gates and two files of state), and every `E#` named is minted. The mint takes two steps (the §6 note). Check 6: not owed, the reason is in the residue note. The `⚑` notes add the following: the terminal test runs before the Unit test, and a terminal event carries no result; `bbuf-snapshot` answers `Bytes`; a `Bbuf` grows by its length word; the `heap-allocated` replay limit; three corrections to the size table; the `E218` generator's row form; and Necula pinned as prior art. No question needs the author. Next: `python3 tools/pack/pack.py enforcement/N86 --mint` for the crossing trace, then the allocator cells by hand.
