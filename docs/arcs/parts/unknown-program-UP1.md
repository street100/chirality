---
row: unknown-program/UP1
arc: unknown-program
title: the metered evaluator. A program nobody trusted runs on a step machine over the lower level's typed IR, its fuel threaded through every step and charged at each block's entry from one price table in counted steps and arena words, the callee's spend reducing the caller's remaining fuel, running out answered as a value at a fixed point, and each crossing checked against a named effect row and recorded allowed or denied. Each battery run it makes is one `E380` observation
kind: primitive
origin: bind
req: 1
status: draft
updated: 2026-11-22
---

# unknown-program/UP1: the metered evaluator

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Measured 2026-11-22 at `HEAD` `fcd37698`. `git status` showed no change under
> `lib/`, `bin/`, `tools/contain/` or any SPEC cited here, so the working tree was
> read. No probe was run. The scaffold was written by hand and `pack.py --start`
> was not run, because the orchestrating session holds the arc file and sets the
> row's state cell.
>
> Audited 2026-11-22 at `HEAD` `9030138e` (`pipeline-audit`, DESIGN level). Of the
> files cited here only `docs/arcs/enforcement-arc.md` carries another session's
> uncommitted edit, and its cited lines read as quoted. The audit found the
> evaluator's own register file, store and cells priced flat while their host
> work grows, a loop form (`E319`'s jump) with no charge point, and the queue on
> `eval.chiral` longer than six; the fixes are in place below.

## 1. The obligation

A program whose source nobody trusted runs under fuel that every step spends,
priced in the cost grade's counted units, so that running out ends the run as a
value at a point the program and its fuel fix, and every crossing it attempts is
checked against a named effect row and recorded. The battery's runs of the
program (`E359` stage 2) and its use runs at the fuel bound (stage 3) both rest
on this meter.

It serves requirement 1 of [[arcs/unknown-program-arc]], "Running out is a
value" (`docs/arcs/unknown-program-arc.md:117-121`), observed as a non-halting
fixture answering fuel-out inside `tools/contain/contain.sh` under its cap, and a
mutant that stops charging fuel convicted by the time cap. It realizes
`enforcement/N74`'s evaluator (`docs/arcs/enforcement-arc.md:1665`, built in this
arc per `:1668`): an evaluator of arbitrary code that takes a fuel count, answers
an error value when it runs out, and whose own cost is bounded in the fuel. The
goal is [[goals/enforcement]] condition 6 (`docs/goals/enforcement.md:243`).

## 2. What the tree holds

**The banks.** No bank is named for metering. Its shards sit in three banks:
the position in [[banks/attack-position]] Shard 8, swept 2026-11-08
(`docs/banks/attack-position.md:142-173`), whose first row is this one ("a run
that never halts, or exhausts the host", held by "`N74`'s fuel, priced from the
cost grade's own units", `:148`); the evaluator in [[banks/runtime]]; the counted
units in [[banks/benchmarking]] (`:273`). The census below is the sum.

| shard | what exists | where | state |
|---|---|---|---|
| the reference evaluator of the lower level | a big-step interpreter over the typed IR, register file and store threaded, pure; fuel falls by one at each `i-call` and is checked only there; the callee runs on `fuel - 1` and the caller continues on its own unchanged `fuel`, so the callee's spend is never returned and fuel bounds call depth alone. A function making two calls does `2^fuel` work | `lib/lowering/tal/eval.chiral:147-148`, `:171-182`; header `:6-8` | SEEDED |
| its outcomes | `r-ok`, `r-err`, `r-oot` (fuel out) | `eval.chiral:34` | SEEDED |
| its host recursion | `i-call` calls `tal-eval` from inside `eval-instr` (`:177`), a non-tail call, so each lower-level call is a stack of host frames; `bin/chirality` runs programs under `ulimit -s unlimited` (`bin/chirality:155`), so deep recursion grows the evaluator's own stack until the memory cap | `eval.chiral:177`; `bin/chirality:155`; stack exhaustion unenforced, `docs/definitions/bug-classes.md:57` | reasoning, unmeasured |
| its per-step host cost | registers are an association list (`reg-get`, `reg-set`, `:38-45`), the store a list searched by id (`:59-64`), `store-count` and `store-set` recursing once per cell outside tail position, and a byte write copies the cell (`bput-bytes`, `:71-72`), a slot write eight times (`le-write`, `:115-119`); a call searches every function by name (`find-tfn`, `:74-77`), a case every branch (`:241-247`). So host work per step grows with the frame's registers, the live cells, the touched cell's length and the program's size, each of which a program raises at a price of one step per instruction | `eval.chiral:38-77`, `:115-119`, `:241-247` | SEEDED |
| what the queued arms add to it | after `E353` a word cell is a `List Val` indexed by walking it (`E353-eval-cells-SPEC.md:202`); after `E218` a string constant indexes the literal table, a `List Str` (`E218-eval-ops-SPEC.md:66`, `:210`); after `E348` a cast tests a constructor value through every field, recursively (`E348-preserve-t1-SPEC.md:182-190`) | the SPECs | specced |
| a persistent ordered map | `E27`: an AVL map, pure, lookup and insert logarithmic | `lib/prelude/map.chiral:1-6`, `m-lookup` `:86`, `m-insert` `:99` | built |
| its op table | `eval-prim2` answers `(v-i64 0)` for every op past `+ - * / %` (`:97-106`); `(i-prim 2 "/" (0 1))` over `3, 0` kills the probe with SIGILL, exit 132 | `eval.chiral:97-106`; `docs/elements/specs/E218-eval-ops-SPEC.md:61` | SEEDED; `E218` (`enforcement/N35`) specced, audited: 54 lowerable names, a zero divisor a halt (`:221`), `bget` out of range an error (`:256`), the slices halting as `E176` names (`:257`) |
| the evaluator's cell reads | `i-bget` checks no index (`eval.chiral:189-195`) while `i-bput` does (`:202`); the host `bget` is unchecked (bounds bank row G, `docs/banks/bounds.md:82`) | `eval.chiral:189-195` | SEEDED; `E353` (`enforcement/N86`) specced: `i-bget` reads a byte cell only at `0 <= ix < blen b` (`docs/elements/specs/E353-eval-cells-SPEC.md:208`) |
| crossings in the evaluator | none: a crossing lowers as `i-prim <crossing>` (`lib/lowering/tal/crossing-wraps.chiral:2-4`), 47 table rows (`:22-70`, counted), and `eval-prim2` answers it 0 | `crossing-wraps.chiral`; `eval.chiral:97-106` | none; `E352` (`enforcement/N86`) specced: `tal-eval` takes a world, each crossing takes the world's next answer, and each appends an event of name, arguments and result to a tape threaded beside the store (`docs/elements/specs/E352-eval-crossing-SPEC.md:30-37`) |
| writers queued on `eval.chiral` | `E218`, `E343`'s renames, `E345`'s `i-cast`, `E348`'s data table, `E352`, `E353`, one writer at a time; three consumer files move with every result constructor. Five more specced elements change the forms its arms match: `E319` adds `t-cont` and `t-jump` and runs a jump for one unit of fuel by recursing into the body; `E363` adds the ghost copy `i-gcopy` and its arms; `E294`, `E334` and `E346` add fields its arms bind | `E353-eval-cells-SPEC.md:82` (Q16); `E218-eval-ops-SPEC.md:70-71`, `:78`; `E352-eval-crossing-SPEC.md` §2 row 4 (`E348`'s `datas`); `E319-checked-continuation-primitive-lower-level-SPEC.md:192-197`; `E363-upper-refinements-carried-into-lowered-SPEC.md:36`, `:184-185`; `E294-constructor-resolved-through-own-data-SPEC.md:74`; `E334-calling-convention-on-functions-type-SPEC.md:292`; `E346-checked-proof-each-index-at-SPEC.md:192` | specced, audited |
| a consumer's fuel figure | `E348` runs `tal-eval` at fuel 10,000 under its depth meaning | `docs/elements/specs/E348-preserve-t1-SPEC.md:290` | specced |
| the step machine | `chirality-machine/CM2`: a new module `lib/lowering/tal/step.chiral`, state of program counter (function, block path, instruction index), a call stack of frames, register file, store and step count; one instruction or terminator per step; fuel decreasing per step; outcomes value, error or fuel out. `CM3` gates it against `tal-eval`; `CM8` adds its crossing arm with a refusal; `CM12` checks its counts against declared budgets | `docs/arcs/chirality-machine-arc.md:224`, `:225`, `:230`, `:234` | open, unminted |
| the typed IR | `Instr` of ten constructors, `TalTerm` of `t-ret` and `tt-case`, a `TFn` carrying `nregs`; no loop form at `HEAD`, so a block is straight-line and only a call or a case leaves it | `lib/lowering/tal/ssa.chiral:27-37`, `:41`, `:43` | built |
| the loop form queued | `E319`: a recursive group of continuations bound by `t-cont`, entered by `t-jump`, a body that may jump to itself; `emitted-speed/X20` produces it as a loop with no call, `E320` as a non-tail case's join | `E319-checked-continuation-primitive-lower-level-SPEC.md:22-30`, `:306-307`; `docs/arcs/emitted-speed-arc.md:583` | specced, audited |
| the op set the lowering emits | 16 native ops (`lib/lowering/tal/erase.chiral:137-154`) and the byte-library table (`:156` onward); 54 names in all with the eleven allocators and three exits | `E218-eval-ops-SPEC.md:59` | built |
| the cost units | steps "one per application, one per case scrutiny and one per primitive operation, on the kernel's `Term`"; heap in arena words, `1 + k` for a constructor of `k` fields; an extern by its table entry, top where it has none | `docs/arcs/parts/enforcement-N30.md:193-201`; step unit `:213`, heap `:214`, the extern table deferred to `E262` at `:222`; author ruling `records/author-calls.md:770` (counted units, steps and heap cells, never seconds; zeroing charged to steps) | DESIGNED, N30 `status: blocked`; `E38`'s SPEC triaged dead (`docs/elements/specs/E38-graded-cost-SPEC.md:13-16`) |
| the bound form | `(cost-fuel k)` spells the bound over fuel; no reader or checker takes a `cost` item at `HEAD` (a grep for `cost-fuel` under `lib/` finds nothing), the item being `N30`'s build | `records/author-calls.md:759` | ruled, unbuilt |
| seconds | each counted unit mapped to time per target, calibrated | `enforcement/N72`, `E285` specced (`docs/arcs/enforcement-arc.md:1656`) | specced |
| the checker's fuel verdict | `v-fuel` reserved; conversion carries no fuel in this build | `lib/typing/kernel-core.chiral:18-22`, `:43` | DESIGNED; `UP13` meters checking |
| the admission's fuel | `AdmTerm` holds fuel left, runs left and a deadline; `adm-draw` spends one run and its fuel and answers the first limit reached, fuel first | `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:265-269` | specced |
| what the admission assumes of a fuel run | "a run under fuel is reproducible, so the same bytes give the same verdict" | `docs/arcs/parts/unknown-program-UP25.md:349`, `:503` | specced as `E359` |
| the floor's effect row | `AdmFloor` carries effect names as a `List Str`; a name absent from `crossing-wraps` is refused | `E359-unchecked-code-runs-only-under-SPEC.md:271`, `:282` | specced |
| the verdict record | `E380`: `BvVerdict` minted only from producers' observations; `BvObs` has one arm per producer, a run from the run cell and the metered evaluator among them; each producer owes an observation type with a kept constructor and accessors for gate, subject digest, admission run id, cell digest, inputs digest and count, fuel given and spent, the end and the trace digest, made from a request naming only the gate and the admission | `docs/arcs/parts/unknown-program-UP3.md:218-231`, `:474-480` | minted `E380` |
| what the trace digest covers | deferred by `E380` to this row and `UP2`; the digest is SHA-256 and the per-run detail sits in the store under it | `unknown-program-UP3.md:334` | open here |
| fuel-out in a verdict | "fuel-out is an observation a gate judges; a host stop and an envelope alarm are neither observation nor verdict" | `unknown-program-UP3.md:331`; `lib/evidence/host-stop.chiral:1-6` | minted `E380` |
| the host watchdog | a cgroup memory cap, a time cap, its own pid namespace, one line on exit | `tools/contain/contain.sh:1-30` | tooling |
| the image's caps | `UP2`: an emitted image run under a memory cap and "a step and time cap" | `docs/arcs/unknown-program-arc.md:164` | open |
| the pairing | `UP20`: evaluator and image on the same inputs, the evaluator fixing overflow and division; `UP16`: the image's crossings replayed into the evaluator | `unknown-program-arc.md:182`, `:178` | open |
| what lowers | the author, 2026-11-22: *"Make everything lower properly dont leave it for more enforcement work."* Every def failing to lower is `lowering-and-emit`'s, `E367` holding the skip count to shrink only | `docs/arcs/lowering-and-emit-arc.md`, its last section | direction |

**Prior art.** FD-175 §2: Wasmtime's fuel interrupts "at the same location in
the" program for the same fuel (WTINTR:206-207) and costs more than epochs
(WTINTR:210); fuel alone does not make a run deterministic, host functions must
be (WTDET:189). Broken Metre: per-instruction gas bears "very little
correlation" to the resources used, and contracts built against it run 100
times slower on average (BROKENMETRE:19-26; FD-175's evidence line corrects the
row's 50x). FD-170: Wasmtime charges 1 fuel per operator by default from an
embedder table with no calibration against time; Ethereum, NEAR and Aptos derive
prices from measured time on reference hardware, and no system holds a price at
or above the slowest run (`records/findings.md:5450`). FD-82: a bound is stated
in counted units, and reaches seconds only through a timing model
(`records/findings.md:3348`). **Unpinned, owed:** where Wasmtime and
`wasm-metering` place the charge (per operator, or summed per basic block) and
where they test it (function entry, loop header); whether the EVM charges an
instruction before it runs. No query was run in this stage.

## 3. The delta

1. **Fuel that bounds work.** Every step spends; the callee's spend comes out of
   the caller's remaining fuel. Today fuel bounds depth (`eval.chiral:171-182`).
2. **A price per step in counted units, for every op.** One table covering
   the ten instructions and two terminators at `HEAD` and the forms queued
   (`E345`'s `i-cast`, `E363`'s `i-gcopy`, `E319`'s `t-cont` and `t-jump`),
   54 lowerable names and 47 crossings, with a size-dependent part wherever the
   work grows with an operand. None exists; `E262`'s cost column is unbuilt and
   `N30` leaves an unlisted extern at top, which a meter cannot charge.
3. **A deterministic stop point that an image can also reach.** Fuel-out at a
   point fixed by the program, its inputs and its fuel, stated so a carrier in
   the emitted image can stop at the same point.
4. **A meter whose own cost is bounded in its fuel.** Host work and host memory
   per step bounded by its price, with no host recursion per lower-level call
   or jump and no search of the program per step. Today three structures grow
   per step, calls and cases search the program, and recursion reaches the host
   stack (§2).
5. **The effect row at the crossing.** A crossing outside the named row
   refused and recorded; one inside answered by `E352`'s world and recorded.
6. **The trace and the observation.** The events a battery gate reads, their
   canonical bytes and digest (`E380` Q10), and the observation type `E380`
   mints from.

`E218`, `E352` and `E353` already give every instruction its meaning; this row
adds none. It does add a representation: the arms' meaning is reused, their
register file, store and cells are not (§5, the meter's own bound).

## 4. The shapes

### Shape A: fuel threaded through the big-step spine

Every function of `eval.chiral`'s spine takes fuel and returns fuel left in
every arm of `RunR` and `ER`; the `i-call` arm continues on the callee's fuel
left; each arm charges its price.

- **Costs:** a rewrite of every arm and both result types of a module six
  specced elements already queue on, one writer at a time (`E353` SPEC row 12),
  and whose forms five more change (§2), moving its three consumer files again
  (`E218` SPEC row 12). `tal-eval`'s fuel changes meaning under `E348`'s figure
  10,000 (`E348` SPEC `:290`). The host recursion per call stays (`:177`), and
  per jump once `E319` lands; the list register file and store and the copied
  cell stay unless factored as Shape B factors them.
- **Forbids:** nothing new. It leaves the evaluator's stack reachable by the
  program's call depth.

### Shape B: the step machine over the per-instruction arms

`CM2`'s machine in a new module: state of program counter, frames on the heap,
store, `E352`'s tape and world, fuel left and counts. One transition per
instruction or terminator. Calls, returns, case dispatch, and `E319`'s
continuation binding and jumps are the machine's; every other instruction runs
on `eval.chiral`'s own meaning for it, so `E218`'s ops, `E352`'s crossing and
`E353`'s cells each keep one definition. Fuel is charged by the machine.

- **Costs:** a second control spine (call, return, case, jump) that must agree
  with `tal-eval`'s, which `CM3`'s gate holds. The non-call arms cannot be
  called as they stand: each takes `eval.chiral`'s association-list register
  file and list store and copies the cell it writes (§2), which the meter's
  bound forbids. So `eval-instr`'s non-call arms are factored once, each arm's
  checks, result, halt and error written over a small interface for reading
  and writing registers and cells, which `tal-eval` instantiates with its own
  lists and the machine with its own maps. That is one write to `eval.chiral`
  that keeps every signature, outcome and consumer, taken in turn after the
  queued writers (§2), and the SPEC measures it.
- **Forbids:** host recursion per lower-level call or jump; a second copy of
  an instruction's meaning; any change to `tal-eval`'s signatures, outcomes or
  consumers.

### Shape C: fuel threaded by a transform of the program

A pass over the typed IR gives every `TFn` a fuel parameter and a fuel result,
tests the fuel at each block entry with a branch to a fuel-out return, and
inserts each sized charge. The transformed program runs under `tal-eval` and
compiles to an image through the unchanged lowering, so both carriers run one
metered program.

- **Costs:** every call site's protocol grows by an argument, a result and a
  status case; the output must pass `ck-prog`; the evaluator half still runs on
  `tal-eval`'s host recursion and depth fuel; the effect row and the trace
  cannot live in the program and still need an evaluator; a pass under
  `lib/lowering/`.
- **Forbids:** carriers that disagree on a charge point.

## 5. The call

**Shape B for the evaluator.** Shape A leaves the meter's host stack under the
program's control, rewrites every signature and both result types of a queued
module and moves its consumers; B's factoring writes the same module once and
keeps all three, and A would need the same factoring anyway, since its arms
keep the lists and the copy. Shape C still
needs an evaluator for the row and the trace and inherits Shape A's stack. B
composes the meanings `E218`, `E352` and `E353` define and is the machine `CM2`
already rosters. **Shape C stays the candidate image carrier** (§5a), which is
`UP2`'s choice.

**The law, the same for every carrier.**

- **Units.** Defined here, for the typed IR: a step is one transition of the
  machine priced at one, and a word is one arena word. They are the counted
  units the author ruled for cost (`records/author-calls.md:770`, steps and
  heap cells, never seconds) and the units `N30`'s design states on the
  kernel's `Term` (`enforcement-N30.md:193-201`); this element takes that text
  as provenance and builds, waits on and adds nothing to `N30`.
- **Charge points.** At a block's entry (a function body, a branch body, a
  default, `t-cont`'s scope, and a continuation body at every `t-jump` that
  enters it) the machine charges the block's static price: the sum of its
  instructions' and terminator's static prices. Fuel left below it ends the run
  at `(function, block path, 0)` with nothing in the block run. At an
  instruction with a size-dependent part, before it runs, the dynamic price is
  charged; the size is compared against fuel left before any multiplication, so
  no charge overflows, and a negative size is the arm's own error or halt
  (`E218` SPEC `:257`). One test per block plus one per sized instruction is
  what an image carrier must emit. Every loop in the IR passes a charge point:
  a call enters a body, a case a branch or default, a jump a continuation
  body, and no other form transfers control.
- **Prices, steps.** Every instruction and terminator is at least one step,
  since each is a primitive operation of the lower level; `N30` counts a
  literal as nothing on `Term` (`enforcement-N30.md:197-198`), and on the typed IR
  the literal's move is work, so a long block of constants cannot run free.
  Ghost forms (`E363`) are no exception. The static price of every instruction
  and terminator is 1 plus the number of registers it names (sources and
  destinations, a branch's bound fields, a jump's arguments), since moving each
  is host work: `i-const`, a native op, `i-bget`, `i-bput`, `i-blen`, `i-sget`,
  `i-sput`, `i-gcopy`, `i-call`, `t-ret`, `tt-case`, `t-cont`, `t-jump` on that
  rule. `i-con` of `k` fields: `1 + (1 + k)`, the arena words `N30` counts
  (`:195`). `i-cast` (`E345`, tested by `E348`): 1 plus the words of its source
  value, read from a size the machine keeps on each constructor value when it
  builds it. `i-bnew n` and each allocator: 1 plus the words the new cell
  occupies (`ceil(n / 8)` for a byte cell, one per slot for a word cell) plus
  the words a grow, snapshot or from-array copies into it; every allocated word
  costs a step, which is this table's rule, the zero fill included. Each
  byte-library routine: 1 plus its worst-case work in words over the operand
  lengths and size operands it reads or writes, the formula set per routine
  from its algorithm in `lib/lowering/tal/bytes.chiral` and checked by the
  gate's growth rows. Each crossing: 1 plus the words of its arguments (a byte
  string's length over 8, a constructor counted through its fields), which its
  event records and the digest encodes; the world's answers are inputs to the
  run, sized with its arguments (§5a).
- **Heap, counted.** Arena words allocated are counted beside steps and
  reported, never budgeted: every allocated word costs at least one step, so
  fuel bounds heap. `UP4`, `UP14` and the witnesses read the count.
- **The table is this element's.** Every op the lowering emits and every
  crossing has a row; a program naming an op with no row is refused before its
  first step. The gate holds the table's op keys equal to `op-parse`'s names,
  `prim2lib-table`'s keys and `crossing-wraps`' keys as the tree reads at run
  (`E262`'s table in their place once it lands), so a row another element adds
  (`E349`'s seven pool crossings, `E352-eval-crossing-SPEC.md` §2 row 8) reddens
  the gate until priced. The machine's dispatch is one exhaustive case over
  `Instr` and `TalTerm`, which the kernel refuses to load when a constructor is
  missing (`E218-eval-ops-SPEC.md:70`), so a form added after this element
  lands cannot run unpriced: whichever of this element and a form's element
  lands second adds the form's arm and price, as `E352` and `E353` settle
  their own order (`E353-eval-cells-SPEC.md:82`). When `E262`'s table gains a
  cost column, the two key sets are compared once (§7 item 6); nothing here
  waits on it.
- **Threading.** One fuel pool for the run; a callee's spend leaves the
  caller's remaining fuel lower. The entry takes a grant and returns fuel left
  on every outcome, so the caller's spend is `grant - left`.
- **Outcomes.** Values, store and tape; a halt (`E218`); a blame at a cast
  (`E348`, kept apart from an error, `E348-preserve-t1-SPEC.md:174-176`); an
  error, which a `ck-ok` program never reaches (`eval.chiral:10-11`); fuel out
  at its point; denied at a crossing and its point. Each carries fuel left,
  heap words and the trace.
- **Determinism.** The outcome, point, fuel left and trace are a function of
  the program, its arguments, the grant, the world and the row. No instruction
  yields fuel, so the program cannot read its meter.
- **The effect row.** At an `i-prim` naming a `crossing-wraps` row: in the row,
  `E352`'s world answers and its event joins the tape; outside it, the run ends
  denied with the attempt as the tape's last event. The cell refuses such an
  attempt and the admission refuses the program (`unknown-program-UP25.md:349`),
  so later attempts change no verdict.
- **The meter's own bound.** Host work and host allocation per transition at
  most a constant times its price, up to a logarithmic factor in the frame's
  registers, the live cells, a cell's length and the program's size. What that
  takes, each a requirement on the machine and not the SPEC's choice to waive:
  the machine keeps its own register file per frame, store and cell contents,
  each read or written in logarithmic time with no copy of a whole cell
  (`E27`'s map, `lib/prelude/map.chiral:86`, `:99`, is the built piece; a cell
  as a map of fixed-size chunks is one such form); frames, the continuation
  chain and the trace live on the heap; the driver advances by a tail call, so
  the host stack is constant in steps; and before the first step the machine
  indexes the program once, functions by name, each case's branches by
  constructor, each continuation group's labels and the literal and data
  tables, in time linear within a logarithm in the program's size, so no
  transition searches the program. That is `N74`'s "about k times the fuel"
  (`enforcement-arc.md:1665`) plus the one-time index. The bound is held by
  this element's gate: the growth rows measure host time and peak per step and
  fix `k`, and a mutant that reverts one structure reddens them. The ruled
  spelling `(cost-fuel k)` (`records/author-calls.md:759`) has no reader at
  `HEAD` (§2), so the module writes no `cost` item; the gate's measurement is
  the whole claim.
- **Named limit.** The arena never frees (`records/author-calls.md:749`), so
  the machine's host peak grows with steps, by at most a constant times each
  transition's price within the logarithm above, and a run's fuel ceiling is
  the memory cap over that figure until reclamation lands
  (`memory-discipline/M2`, `M3`, `M9`, per `records/author-calls.md:770`). The
  SPEC measures the figure.
- **The trace and its digest (`E380` Q10).** The trace is the ordered events:
  each call and return with the function, each allocation with its size, each
  cell read and write with cell id and index, each crossing as `E352`'s event
  with allowed or denied, and the end with its point, fuel left and heap words,
  each event carrying steps spent so far. Its canonical bytes are each event's
  fixed-width encoding in order; the digest is SHA-256 over them (`E248`), and
  the bytes go to the store under it as `E380` fixes. Re-running the inputs at
  the fuel reproduces the digest, which is what a gate-kind record claims
  (`unknown-program-UP3.md:317`).
- **The observation.** One type in this element's module, its constructor
  kept here, with the accessors `E380` names (`unknown-program-UP3.md:474-480`).
  A producer entry takes a request naming only the gate and the admission,
  reads the gate's registered inputs and fuel (`UP23`), reads the program's
  bytes the admission names, digests them as the subject (the digest
  `E380`'s `vd-binds?` compares with the admission's,
  `unknown-program-UP3.md:362`), lowers them itself inside the cell build, so
  no caller hands it an IR that is not the subject's lowering, takes the run id
  from the admission value and the cell digest from `UP2`'s reading at start,
  runs the machine once per registered input at the gate's fuel, and returns
  one observation per run in registration order, each with the whole set's
  inputs digest and count and its own fuel given and spent, end and trace
  digest (`E380` folds several, `unknown-program-UP3.md:232-244`). The battery
  has no other way to make one.

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | Which form is metered | RESOLVED: the typed IR the lowering produces | `UP20` compares the evaluator with the image lowered from it (`unknown-program-arc.md:182`), `UP16` replays the image's crossings into it (`:178`); a meter on `Term` has no step-for-step counterpart in the image |
| 2 | The machine | RESOLVED: Shape B | §4: the host stack (`eval.chiral:177`, `bin/chirality:155`), the writer queue (`E353` SPEC row 12), `CM2` (`chirality-machine-arc.md:224`) |
| 3 | The step on the typed IR | RESOLVED: counted steps and words defined here on the typed IR, every instruction and terminator at least one step plus the registers it names | the author's counted units, steps and heap cells (`records/author-calls.md:770`); `N30`'s rule text as provenance (`enforcement-N30.md:193-201`), whose `:213` leaves the lowering's expansion to the timing model; a zero-priced instruction, or a register list priced flat, breaks the meter's own bound |
| 4 | One budget or two | RESOLVED: fuel in steps; heap counted, not budgeted | allocation charged to steps bounds heap by fuel; `E359`'s term draws one fuel figure (`E359` SPEC `:265`); heap is peak live cells (`records/author-calls.md:770`) |
| 5 | Charge granularity | RESOLVED: block entry plus each sized instruction | the stop point an image can share at one test per block; Wasmtime's stop point is fixed by program and fuel (WTINTR:206-207) |
| 6 | An op with no price | RESOLVED: refused before the first step | the canonical profile is the most hardened (`docs/decisions/decision-ceremony.md:64`); a top price cannot be charged |
| 7 | A denied crossing | RESOLVED: the run ends denied, recorded | `unknown-program-UP25.md:331`, `:349` |
| 8 | Fuel visible to the program | RESOLVED: never | Shard 8, behaviour that changes under observation (`attack-position.md:167`) |
| 9 | The image's carrier and its step cap | DEFERRED(`unknown-program/UP2`) | §5a states what each answer costs |
| 10 | Which figure `adm-draw` takes, grant or spend | DEFERRED(`E359`) | spend is at most the grant, so either holds the term |
| 11 | What a gate concludes from fuel-out | DEFERRED(`E380`) | `unknown-program-UP3.md:331`; §5b's first added class is the constraint |
| 12 | A def of the program that did not lower | RESOLVED: the program is refused before its first step, naming the def; making it lower is `lowering-and-emit`'s | the direction of 2026-11-22 at the end of `docs/arcs/lowering-and-emit-arc.md`; `E367` holds the count |
| 13 | The register file, store and cells the machine runs over | RESOLVED: the machine's own, each access logarithmic with no whole-cell copy, the program indexed once; `eval.chiral`'s non-call arms factored over a register and cell interface so their meaning stays single | `N74` asks a meter whose own cost is about k times its fuel (`enforcement-arc.md:1665`); the arms' lists and copies are linear per step (`eval.chiral:38-77`, `:115-119`); `E27`'s map is built (`lib/prelude/map.chiral:1-6`) |
| 14 | A control form or instruction that lands after this element | RESOLVED: whichever lands second adds the arm and price; a continuation body is a charge point | the kernel refuses a non-exhaustive case at load (`E218-eval-ops-SPEC.md:70`); the either-order precedent of `E353-eval-cells-SPEC.md:82`; `E319`'s jump is a loop with no call (`E319-checked-continuation-primitive-lower-level-SPEC.md:306-307`) |

No NEEDS-AUTHOR. Nothing here waits on or adds work to an `enforcement` row:
`E218`, `E352` and `E353` are specced with their own scope and this element
reads their meaning unchanged, factoring only how the arms reach registers and
cells; `N30` lends its rule text, not its build, and its `cost` item is not
written here; the units, the price table and the meter's bound are carried
here and held by this element's gate.

## 5a. Fuel beside the image's caps, and the pairing with `UP20`

- **One meter.** Fuel is defined once, by §5's law. The step machine is its
  reference carrier. An image carries it only if it charges the same table at
  the same block entries, compiled in: Shape C's transform, or a counter the
  emitter places. That choice is `UP2`'s.
- **If the image carries fuel,** `UP2`'s step cap is this fuel: image and
  machine stop at the same point with the same fuel left, `UP20` compares
  outcome, point and fuel left, and `E359`'s claim that a fuel run is
  reproducible (`unknown-program-UP25.md:349`) reaches the image's runs.
- **If it does not,** the image's step cap is some other count and is not
  fuel. `UP20` then compares only runs the machine completes within its fuel;
  an image run ended by a cap is no comparison. Stage 3's use runs at the fuel
  bound run on the machine.
- **The time and memory caps are backstops.** Each is set from the grant: time
  at least the grant times the host's seconds per step (`E285`'s model, or the
  figure `UP23` measures until it lands) with a margin, plus the one-time
  index over the program's size; memory at least the machine's bytes per step
  times the grant, plus the program, its arguments and the world, which are
  inputs and charged no step, plus the cell's floor. A cap
  firing before fuel-out is a defect of the meter (a price or `k` broken), and
  the run ends failing closed. Requirement 1's mutant, a machine that stops
  charging, runs a non-halting fixture into the time cap and is convicted
  there.
- **Reproducibility.** A run ended by the program or by fuel replays exactly
  given the same world, which in the battery is the harness's fixed world and
  in a use run is the recorded tape (`UP16`). A run ended by a cap does not
  replay, since wall time and host load decide it.

## 5b. Position sweep: Shard 8, and the meter as a target

Copied from `docs/banks/attack-position.md:146-173`. "Holds" is this element's
part; a class held whole by another row says so.

| class | family | held by (bank) | this element |
|---|---|---|---|
| a run that never halts, or exhausts the host | A | `N74`'s fuel, priced from `N30` | **held here**: fuel per step in counted units (§5); the meter's own bound and the backstop caps (§5a) |
| cost that grows faster than its input | A | gate | supplies steps and heap words per run; `UP4` |
| an effect or call outside the declared row, attempted even when denied | B | type; gate | **held here for the machine**: refused at the crossing, recorded; `UP5` reads it |
| a probe for ambient authority | B | gate | the world answers only what the harness put in it; `UP5`, `UP2` |
| a handle leaked, or closed twice | B | type; gate | the tape and cell events at the end; `UP6` |
| outputs that vary with a secret input | C | gate | deterministic runs and the trace; `UP7` |
| run time that varies with a secret | C | gate | steps per run; `UP8` reads wall time on the cell |
| an access pattern or allocation size keyed on a secret | C | gate | the trace's cell and size events; `UP7` |
| a covert output: exit code, allocation size, timing | C | gate | every observable in the trace and outcome; `UP7` |
| a different answer on a second run or another host | D | gate; the evaluator canonicalizes | determinism by construction (§5); `UP9` |
| an output that does not parse at its declared type | D | the port's verify | none; the port |
| a crash, trap or wrong answer at an edge input | D | gate | a halt is an outcome, never a crash of the meter (`E218`, `E353`); `UP10` |
| a declared property that does not hold | D | gate | runs under fuel; `UP10` |
| a construct that triggers an open soundness hole | E | gate | none; `UP11` |
| a checker bomb | E | `N74` applied to checking | none; `UP13` |
| an output bomb | E | gate | crossing argument sizes in the trace; `UP14` |
| an escape: an unsafe extern, a computed jump, a write to code | E | type; limit | the machine has no computed jump and no code store; every op priced and modelled or refused (§5 row 6); `UP15` for the image |
| source written to read differently than it compiles | E | the reader | none; `UP12` |
| a dormant trigger keyed on date, input or environment | E | gate | the world is an input, varied by `UP9` |
| behaviour that changes when it detects observation | E | gate | fuel is unreadable (§5 row 8); the trace is kept outside the program; `UP16` |
| a speculative-execution gadget | F | gate over emitted code | none; `UP17` |
| a cache probe loop | F | gate | none; `UP18` |
| access patterns that hammer adjacent rows | F | as above | none; `UP18` |
| a wrong result under an injected fault | F | gate | the clean run `UP19` compares against |
| a result that differs across platforms | F | the evaluator fixes the semantics | the machine runs `E218`'s definitions (`E218` SPEC `:120`); `UP20` |
| a well-typed lie about the outside world | residue | agreement | none; `UP21` |

**Classes the sweep finds at the meter itself.** CWE lines are rows of the
pinned view (`.planning/sources/CVCWECSV.txt`).

| class | CWE | today | held by |
|---|---|---|---|
| fuel-out aimed at a gate so the class reads passed | 636 (`:541`) | `r-oot` is a constructor no gate reads (`eval.chiral:34`) | construction: fuel-out is its own outcome and observation; `E380` Q7 has the gate judge it (`unknown-program-UP3.md:331`); §7 item 4 |
| a step priced below its real cost, so the host's caps fire before fuel (Broken Metre): a flat price on a cell write that copies the cell, a cast that walks a value, a register list, a grow that copies | 400 (`:345`), 405 (`:350`) | no prices; `eval.chiral:71-72`, `:115-119`; `E348-preserve-t1-SPEC.md:182-190` | the table: sized work priced by the operand lengths and value sizes, every instruction at least one step plus its registers; the growth rows of the gate; a cap first is a meter defect (§5a) |
| the meter's own host exhausted before its fuel: host stack by call or jump depth, host work by registers, cells, a cell's length or a search of the program, host memory by copies | 770 (`:622`), 400 (`:345`) | `eval.chiral:38-77`, `:177`, `:241-247`; `E319`'s jump recursing per iteration (`E319-checked-continuation-primitive-lower-level-SPEC.md:194-197`); `bin/chirality:155` | Shape B's heap frames and continuation chain, the machine's own logarithmic structures, the program indexed once before the first step, a tail-call driver, the per-transition bound measured; the arena limit named in §5 |
| a loop that passes no charge point | 835 (`:671`) | none at `HEAD`; `E319`'s `t-jump` once built | construction: a continuation body is a block charged at every jump that enters it (§5 charge points), and the exhaustive dispatch refuses to load a control form with no arm |
| a charge that overflows or a negative size | 190 (`:165`), 1284 (`:872`) | none | the size compared against fuel left before multiplying; a negative size the arm's error or halt |
| a partial host op on a program value crashing the meter: zero divisor, out-of-range cell read | 369 (`:324`), 125 (`:108`) | SIGILL on `/` by zero (`E218` SPEC `:61`); `i-bget` unchecked (`eval.chiral:189-195`) | `E218`'s halt (`:221`) and `E353`'s range check (`:208`), read unchanged; the gate runs each in the machine |
| a trigger keyed on step count past the fuel the battery ran | 691 (`:589`) | none | the per-run fuel of a stage 3 run held at or below the largest fuel under which the battery saw the program end; `E359`'s, §7 item 5 |

The first four and the last are absent from [[bug-classes]]; §7 item 7.

## 6. The mint packet

- **Elements:** one. It covers `unknown-program/UP1` and carries
  `chirality-machine/CM2`'s machine, since the machine's transitions are the
  meter's charge points and its frames the meter's bound, so each constrains
  the other.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/unknown-program-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **A program nobody trusted runs on a metered step machine: fuel spent by every step from one price table in counted steps and arena words, the callee's spend out of the caller's fuel, running out a value at a fixed point, and each crossing checked against a named effect row and recorded.** A step machine over the lower level's typed IR (chirality-machine/CM2's state: program counter, frames and continuation chain on the heap, store, the E352 world and tape) runs every non-call instruction on the reference evaluator's own meaning for it (E218 ops, E352 crossings, E353 cells), factored once over a register and cell interface, and owns call, return, case and E319's jump, over its own logarithmic register file, store and cells, the program indexed once before the first step. Each block's static price (a function, branch, default, continuation scope or jumped-to body) is charged at its entry and each sized instruction's dynamic price before it runs, the size compared against fuel left first; every instruction and terminator is at least one step plus the registers it names, allocation and copies charged in words to steps, a cast by its value's words, heap words counted beside; an op with no price, or a def that did not lower, refuses the program before its first step. Outcomes: values, halt, blame, error, fuel out at its point, denied at a crossing outside the row; each with fuel left, heap words and the trace. The trace (calls, returns, allocation sizes, cell reads and writes, crossings, the end) is digested by SHA-256 over fixed-width events. One observation type with a kept constructor, made only from a gate and an admission over the subject's bytes the producer lowers itself, is E380's metered-evaluator producer. Host work per step is held within a constant k times its price, k measured by the gate. | primitive | Wasmtime fuel, deterministic interruption (WTINTR); Broken Metre (BROKENMETRE); published gas and fuel schedules (FD-170); counted units (FD-82) | published | records/author-calls.md:758 gives code nobody trusted fuel and the battery; enforcement/N74 asks an evaluator whose own cost is bounded in its fuel; the reference evaluator's fuel bounds call depth only (lib/lowering/tal/eval.chiral:171-182) and recurses on the host stack per call (:177); UP1 §5 | SH |`
- **Ledger row,** appended at the end of `docs/elements/ledger.md` as the last
  rows are:
  `| E<NN> | metered-step | design | Metered step machine over the typed IR: CM2's state, non-call instructions on the reference evaluator's factored arms over the machine's own logarithmic structures, call, case and jump the machine's, block-entry and sized charges from one price table in counted steps and words, one fuel pool returned to the caller, outcomes with point and fuel left, the effect row at each crossing, trace digest, E380's observation, k measured | SH |`
- **Arc edits the mint makes:** `UP1`'s element cell to the `E#`. The
  orchestrating session records `CM2` against this element in its arc (§7
  item 2).
- **Size:** about six files and 800 to 1,100 lines, by analogue, nothing
  measured: the machine, its state, transitions, driver, program index and
  effect-row check, 300 to 400 lines in a new module beside `eval.chiral`
  (`CM2`'s path, renamed with the lower level if `E330`'s sweep lands first,
  `E353` SPEC row 17; no name carries `tal`); its register file, store and
  chunked cells over `E27`'s map, 80 to 120 lines; the price table, 100 to 150
  lines over the instructions and terminators, 54 names and 47 crossings; the
  trace, digest and observation, 60 to 100 lines; the factoring of
  `eval-instr`'s non-call arms over the register and cell interface, 80 to 150
  lines, sized by the arm count once the queued writers land; a native judge
  on the `prog/gate-*.chiral` shape with its `tools/test` script, 180 to 250
  lines.
  Every def in the new modules lowers; the gate compiles them and `E367`'s
  count does not grow.
- **The gate's rows:** a non-halting fixture ends fuel out inside
  `contain.sh` under its cap; a function of two calls at fuel `n` spends
  linearly in its call tree, not `2^n`; the same program, grant and world twice
  give the same point, fuel left and trace digest; a stop exactly at a block
  entry and one inside a sized instruction; a zero divisor and an out-of-range
  cell read end as halts with the machine alive; a negative size and a size
  past fuel left; an unpriced op and an unlowered def refused before step 1; a
  crossing outside the row ends denied and recorded; the table's op keys equal
  to `op-parse`, `prim2lib-table` and `crossing-wraps` as read at run; host
  time and peak against steps over deep recursion, many registers in one
  frame, many cells, repeated writes into one long cell and into a long word
  cell, repeated casts of one long list, instructions naming many registers,
  and a program of many functions, branches and literals, each linear within a
  logarithm, which fixes `k`; once `E319` has landed, a jump loop that never
  calls ends fuel out; agreement with `tal-eval` on value, store, tape, halt
  and blame wherever both end, under a row admitting every crossing the run
  reaches (the half of `CM3` this element can run). Mutants: a machine that
  stops charging, convicted by the time cap; a callee's spend not returned; a
  sized charge dropped, convicted by the growth row; the row check skipped; the
  price of one byte routine set to 1; a cell write that copies the cell,
  convicted by the long-cell row; a call that searches the function list,
  convicted by the many-functions row; once `E319` has landed, a jump that
  skips its body's charge, convicted by the jump loop.
- **Builds after:** `E218`, `E343` step 1, `E345`, `E348`, `E352`, `E353` (the
  arms whose meaning it runs, each specced with its own scope), its factoring
  of `eval.chiral` taking its turn after them, one writer at a time; `E380`'s
  vocabulary leaf for the gate type and `UP23`'s registration for the producer
  entry, the machine and table staging ahead of both. `E319`, `E363`, `E294`,
  `E334` and `E346` land in either order with it: whichever lands second adds
  the arm, price and field its forms need (§5, the table).
- **Related:** [[arcs/unknown-program-arc]], [[arcs/chirality-machine-arc]],
  [[arcs/enforcement-arc]], [[banks/attack-position]], [[banks/runtime]],
  [[banks/benchmarking]].

Every `E#` named here is already minted. Every follow-on is a roster row.

## 7. Residue for the session

1. **`UP1`'s row text** (`docs/arcs/unknown-program-arc.md:163`): the citation
   `:143-175` now reads `:171-182`; "diverging up to 50x" reads 100x on average
   per FD-175's evidence line; "starts from `eval.chiral`" becomes the step
   machine over its per-instruction arms (§5); "priced in `N30`'s counted
   units" and "Depends on `N30` (`E38`)" become the counted steps and words
   this element defines (§5, units), since nothing here waits on `N30`'s build,
   and requirement 1's "priced in `N30`'s units" (`:117-121`) reads the same way.
2. **`chirality-machine/CM2`** is carried by this element; its "fuel decreasing
   per step" becomes priced fuel charged at block entry. `CM3` then gates this
   machine against `tal-eval`. `CM8`'s machine arm, a crossing with a refusal
   outcome, is met here, and `CM8` keeps the checker's capability arm. `CM12`
   reads this machine's counts against declared budgets. The session homes
   these in that arc.
3. **`UP2`:** whether the image carries fuel (§5a), and with it whether the
   step cap is fuel; the cell ends a run at the first refused crossing, as the
   machine does; the time and memory caps sized from the grant; the cell's
   reading of the running image digest, which this element's observation reads.
4. **`E380`:** fuel-out and a cap-ended run reach it as an observation and as
   no observation respectively, so no judge reads either as a pass and a
   fuel-out covers no class in `E359` step 7's count.
5. **`E359` and `UP23`:** stage 3's per-run fuel at or below the largest fuel
   under which the battery saw the program end (§5b, the step-count trigger);
   `adm-draw` takes this element's spend or the grant (§5 row 10); a run ended
   by a cap is a meter defect, not reproducible, so `:349`'s refusal for good
   rests only on runs ended by the program or by fuel. `UP23` registers each
   gate's inputs and fuel and the host's seconds per step.
6. **This lane:** when `E262`'s extern table gains its cost column, one check
   that its key set and this price table's agree. No `enforcement` row carries
   it.
7. **[[bug-classes]]:** five classes absent from the register (§5b): fuel-out
   read as a pass, a step priced below its real cost, the meter's host
   exhausted before its fuel, a loop that passes no charge point, and a
   trigger keyed on step count past the battery's fuel.
8. **Owed research:** the unpinned charge placement of Wasmtime and
   `wasm-metering`, and the EVM's charge order (§2 prior art).
9. **The brief's premise:** the kernel's conversion takes no fuel today;
   `v-fuel` is reserved and conversion is not fuel-threaded
   (`lib/typing/kernel-core.chiral:18-22`). `UP13` carries that work.
10. **No bank for metering.** Its shards are cited across three banks (§2); the
    session decides whether one is owed.
11. **The forms that land in either order** (`E319`, `E363`, `E294`, `E334`,
    `E346`): whichever of each and this element lands second adds the
    machine's arm, price row or field binding, which the kernel's
    exhaustiveness refusal forces at load. `E319`'s jump is the one that
    matters to the meter: its body is a charge point (§5). The session notes
    this where those SPECs' step 0 re-reads the landed tree.
