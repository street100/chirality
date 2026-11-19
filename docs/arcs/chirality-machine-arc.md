---
node: arc-chirality-machine
layer: navigation
related: [arcs/README, goals/chirality-machine, status-ledger, index, arcs/enforcement-arc, arcs/independent-judgment-arc, arcs/ownership-and-trust-arc, arcs/concurrency-arc, arcs/crypto-primitives-arc, banks/verification, banks/effect-and-alarm, banks/erasure, banks/memory, decisions/decision-split-checker, decisions/decision-reflective-floor, decisions/decision-grade-factors, certificate-discipline, decisions/decision-work-ids]
status: current
updated: 2026-10-01
---

# Arc: chirality-machine

- goals: [[goals/chirality-machine]], conditions 3 to 7 and 9 to 11 whole, and
  the halves of 8 and 12 that no standing arc holds: **3** "The golden model is
  a step machine" (`docs/goals/chirality-machine.md:197`), **4** "A typed
  assembly program has a binary encoding" (`:202`), **5** "Crossings are in the
  model" (`:209`), **6** "Tags are state in the semantics" (`:217`), **7** "A
  hardware event enters the effect row as an alarm crossing" (`:226`), **8**
  "The model defines reset, boot and privilege" (`:233`), **9** "The model
  states what concurrent access means" (`:241`), **10** "The direct translation
  simulates against the golden model" (`:246`), **11** "An optimized core is
  held by a differential gate" (`:253`), and **12** "The silicon enforces the
  rules with no software check in the path" (`:258`).
- reserved element block: **none**. Rows carry arc-local ids per
  [[decisions/decision-work-ids]] spelling `CM`, for chirality machine:
  `chirality-machine/CM1` upward. `MC` is taken by the author's rulings in
  `.planning/CHIRALITY-MACHINE-DISCUSSION.md:11-12`. A grep for `CM` followed by
  a digit over `docs/arcs/*.md` returns nothing, measured 2026-10-01.
- build-state authority: [[status-ledger]]
- checklist: none yet. No `records/chirality-machine` file exists.

**The boundary.** Three standing arcs hold the goal's other conditions, and this
arc rosters none of their rows. Condition 1 is [[arcs/enforcement-arc]]
requirement 2 (`docs/arcs/enforcement-arc.md:53`) and row `enforcement/N8`
(`:552`). Condition 2 is `enforcement/N35` (`:579`) and
`independent-judgment/J9` (`docs/arcs/independent-judgment-arc.md:113`). The
register root in condition 8 is `ownership-and-trust/O14`
(`docs/arcs/ownership-and-trust-arc.md:67`), and the bounds half of condition
12 is `ownership-and-trust/O11`, `E63` (`:64`). [[decisions/decision-scope]]
defers that track's build (`docs/decisions/decision-scope.md:32-37`) and leaves
its planning open (`:52-67`).

## Why this arc exists

The goal's shape condition governs every row here: *"the typed assembly layer is
the machine's architecture"* (`docs/goals/chirality-machine.md:126`). The
principle behind it is `PRINCIPLES.md:25-28`, *"You can only mediate what the
framework can express"*, with the fix at `:47-49`, *"a model that covers the
whole surface"*. A processor that runs instructions the typed model does not
describe is that hole at the bottom of the stack. So the model comes first and
whole: a step machine (condition 3), its instructions as bits (4), its crossings
(5), its rules as state (6), its events and privilege (7, 8) and its concurrent
store (9). Only then does a hardware description enter the tree
(`docs/goals/chirality-machine.md:146-152`).

The translations are held to the model by the house pattern. `PRINCIPLES.md:253-255`
proves the checker against an external spec and keeps it a small trusted core, and
[[decisions/decision-split-checker]] places *"the genuinely-unprovable physical
substrate"* outside what admits proof (`docs/decisions/decision-split-checker.md:33-35`).
Agreement is reserved for that residue (`PRINCIPLES.md:257-259`), and a
hardware core is that residue. So the direct translation is checked by
simulation against the model (condition 10), and the optimized core by a
differential gate (condition 11), whose writers must be independent
(`PRINCIPLES.md:172`). Condition 12 is the silicon itself, and the author defers
it (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:86-87`).

## What the tree already holds

Measured 2026-10-01 at `5b7ba94`. Bank first: [[banks/verification]] holds the
differential rules and the run-the-mutant machinery, [[banks/erasure]] holds the
typed-to-erased join, [[banks/effect-and-alarm]] the alarm, and [[banks/memory]]
the zeroing. Rungs are [[status-ledger]]'s. The tal floor row is SEEDED
(`docs/definitions/status-ledger.md:202`), and every `lib/lowering/tal/` shard
below that row names inherits it.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 the golden model | the typed IR, one shared definition that lowering produces and the checker and interpreter consume. Eight `Instr` constructors, two terminators | `lib/lowering/tal/ssa.chiral:1-2`, `:26-34`, `:37-41` | SEEDED (`status-ledger.md:202`) |
| G1 | the reference interpreter is big-step. `tal-eval` hands a whole body to `eval-block`, and a call re-enters `tal-eval` with fuel one lower, so the call stack is the host's recursion. The register file is a per-call association list, and the store is explicit and threaded | `lib/lowering/tal/eval.chiral:111-112`, `:135-144`; `:34-42`; `:3-5`, `:29` | SEEDED, zero importers (`status-ledger.md:202`) |
| G1 | the result has three outcomes: a value with its store, an error, and fuel out | `eval.chiral:30` | SEEDED |
| G1 | `eval-prim` answers `(v-i64 0)` for `=i`, `<i` and `<=i`, and for every op it lacks | `eval.chiral:86-95`, the fall-throughs at `:88` and `:95` | SEEDED (`status-ledger.md:204`); `enforcement/N35` holds the repair |
| G1 | the soundness cross-check is stated in the header and run by nothing | `eval.chiral:10-11` | SEEDED; `independent-judgment/J9` holds the run |
| G1 | the spec as data. The golden object is a spec and every executor is first among producers. Two entries, `div` and `byte-zero-read`. The observable vocabulary already carries a value, a fatal halt and a crossing. The machine state holds two integers, and the rule is that a new tal instruction is a new spec entry first | `lib/lowering/tal/spec.chiral:9-11`, `:125-126`, `:28-31`, `:36-37`, `:17-18` | no ledger row; `E71` reads PROVISIONAL (`docs/elements/catalog.md:265`); zero importers (`docs/arcs/ownership-and-trust-arc.md:55`) |
| G1 | the prose spec names itself the trust root | `docs/definitions/tal-spec.md:19` | DESIGNED |
| G1 | a step idiom exists one level up. `E15` evaluates upper terms through a `data Step` the `case` must cover, with the trampoline hop as a tail call | `lib/evidence/interp.chiral:1-5` | zero importers (`docs/elements/catalog.md:115`) |
| G1 | the gate machinery: an `Expect` cannot omit its provenance and a `Gate` cannot be built without a mutant that ran | `docs/banks/verification.md:260-270` (`E168`) | BUILT for gates written on the floor (`verification.md:267`) |
| G1 | a fixture corpus of 16 hand-built TFns with nine REJECT rows and three mutants, run directly and dispatched by no phase | `tools/test/tal-check.sh`; `status-ledger.md:97`, `:202` | SEEDED |
| G2 the encoding | no encoder or decoder for the typed IR. It exists as `data` declarations only | `ssa.chiral:21-41` | absent |
| G2 | an encoding exists for the erased form. The x86-64 emitter consumes `TInstr` after the annotations are dropped | `lib/lowering/tal/ir.chiral:19-34`; `docs/banks/erasure.md:86`; `status-ledger.md:189` | IMPLEMENTED |
| G2 | the checker's instruction case is coverage-checked, so a constructor with no rule is a compile error | `lib/lowering/tal/check.chiral:7-8` | SEEDED |
| G3 crossings | the checker omits the `sys` and `bptr` rules, and the interpreter omits the sysface | `check.chiral:11-13`; `eval.chiral:11` | SEEDED |
| G3 | the typed IR carries a crossing as `i-prim <crossing>`, which erasure rewrites to a wrapper call. The checker refuses an op with no signature, and `eval-prim` answers 0 for it | `lib/lowering/tal/crossing-wraps.chiral:2-3`; `check.chiral:206-209`; `eval.chiral:95` | IMPLEMENTED at erase; SEEDED in the floor |
| G3 | the erased IR carries `ti-sys` and `ti-bptr`, and `E76` checks every `ti-sys` against the swappable permitted set at emit | `ir.chiral:33-34`; `lib/lowering/tal/sys-check.chiral:1-9` | ENFORCED (`status-ledger.md:177`) |
| G3 | the crossings are hand-authored TAL, and lowered pure code has no surface path to `ti-sys` | `lib/lowering/tal/sys.chiral:1-7` | IMPLEMENTED (`status-ledger.md:193`) |
| G4 tags | a runtime value is `v-i64`, `v-str`, `v-cell` or `v-con` and carries no tag. The erased IR states that no runtime tagging exists | `eval.chiral:24-28`; `ir.chiral:8` | SEEDED |
| G4 | usage is a kernel quantity, and the linear discipline is enforced above tal. A `q=0` binder has no runtime presence, and every erased type lowers to the one word `tt-word` | `docs/banks/erasure.md:78`, `:83`; `docs/banks/memory.md:134` | built; ENFORCED above the floor |
| G4 | the typed IR has no drop instruction. A fresh cell is zero-initialised by the model. The emitter's fresh-cell zero contract names a pin that was cut | `ssa.chiral:26-34`; `eval.chiral:148-150`; `lib/lowering/x64/mach.chiral:649-655`, `docs/arcs/memory-discipline-arc.md:109` | SEEDED; the contract unpinned |
| G4 | software zeroing at one site: `nb-pool-zero` fills a pool before `munmap`. Zeroing carried to the tal floor is BUILD | `docs/arcs/custody-executes-arc.md:61`; `docs/banks/memory.md:211-224` | ENFORCED through `pool-close`; the floor half unbuilt (`E56`) |
| G4 | fuel decreases per call and bounds the model operationally | `eval.chiral:6-8`, `:135-136` | SEEDED |
| G4 | six grade factors ruled, with the width reopened the same evening by M1. `E38` locks the list and is unbuilt | `docs/decisions/decision-grade-factors.md:64-73`, `:11-20`, `:36-38`; `docs/arcs/enforcement-arc.md:574` | DESIGNED |
| G5 events and privilege | the halt counter-effect is an extern, and the supervisor treats an alarm as a crossing. The alarm as a typed effect is BUILD on `E26`, gated on `E39` | `lib/ports/process.port:14`; `lib/runtime/supervisor.chiral:8`; `docs/banks/effect-and-alarm.md:154-171` | halt IMPLEMENTED; alarm DESIGNED |
| G5 | interrupt-to-alarm translation and the boot path on metal both hold no catalog element | `.planning/RUNG-2-MAP.md:42-43` | DESIGNED |
| G5 | no privilege level in any machine state. The nearest grant check is the profile's port set at emit | `status-ledger.md:177` | absent in the model |
| G6 memory model | the store is one threaded value, so one execution exists | `eval.chiral:3-5`, `:29` | SEEDED |
| G6 | inside one process races and ordering hold by construction, because no shared-memory threads exist | `docs/definitions/bug-classes.md:107`; `docs/arcs/concurrency-arc.md:103` | held by construction, ungated |
| G7 direct translation | no hardware description. `git ls-files` lists zero `.v`, `.sv`, `.vhd`, `.vhdl`, `.vh` or `.svh` files, and `command -v` finds no `verilator`, `iverilog`, `yosys` or `ghdl` in the sandbox | measured 2026-10-01 | absent |
| G8 optimized core | the one built differential leg, `E166`'s `Mach` to C, was dropped 2026-09-01 as a second target under one formulation, and the criterion became different formulations | `status-ledger.md:25-32` | dropped |
| G8 | a differential covers only what sits below its branch point, and a gate row must run the mutant that falsifies it | `docs/definitions/testing-floors.md:108`, `:287-289` | rule, stated |
| G8 | the pattern this goal names, two representations of one object that agree on every input a rung covers | `docs/arcs/crypto-primitives-arc.md:216` (`crypto-primitives/K15`) | open |
| G9 silicon | the CHERI floor is a design, blocked by having no hardware in the sandbox | `status-ledger.md:220`; `docs/elements/catalog.md:205`; `ownership-and-trust-arc.md:64` | DESIGNED |
| G9 | a published reading of CHERI: provenance, monotonicity, and a root capability handed to firmware at boot | `records/findings.md:2678` (FD-71, pins `CHERIINTRO:251`, `:254`, `:260`) | external, pinned |

Four facts govern the roster. **The model is big-step and wrong on
comparisons**, so every gate that holds anything to it waits on
`enforcement/N35`. **The typed form reaches no shipping path**, and the erased
form the shipping compile runs drops exactly the annotations a tagged machine
would check (`docs/banks/erasure.md:86`). **The crossing and the halt already
have observables** in the spec (`spec.chiral:30-31`), so the model has a
vocabulary to grow into. **Which object is golden is unruled**
(`records/author-calls.md:602`).

## What is missing, and its structure

The groups follow the goal's numbering, which is the order the model is filled
in. The edges after the table are what stop it reading as a build sequence.

| group | owns |
|---|---|
| G1 the golden model | the seat ruled, and the model restated as a step function over explicit machine state, agreeing with the big-step evaluator |
| G2 the encoding | the typed program as bits, with its annotations, decodable back to the same program the checker accepts |
| G3 crossings | a typed crossing form, and the checker and the model both covering it, with a refusal for a crossing outside the program's capability |
| G4 tags | linearity, capability and grade as state each step reads and writes, a drop that zeroes, and which rules the hardware re-checks |
| G5 events and privilege | an alarm as a fourth outcome reached through a declared crossing, and reset, first instruction and privilege stated |
| G6 the memory model | defined outcomes for two step machines sharing one store, checked on a litmus corpus |
| G7 the direct translation | the step function rendered as a hardware description and co-simulated against the model |
| G8 the optimized core | a pipelined design held to the model by a differential gate |
| G9 silicon | the rules enforced on an FPGA or a fabricated part, which the author defers |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| `CM1` to G8 | against | the differential gate compares a core against the golden object, and `records/author-calls.md:602` leaves that object unnamed. Under spec-as-golden the core answers to `eval.chiral` and `eval.chiral` answers to the spec's vectors (`docs/goals/chirality-machine.md:171-173`), so the gate has two legs. `CM21` cannot state its comparison until `CM1` is ruled |
| G4 to G2 | against | the encoding is numbered before the tags and is constrained by them. A tag on each register and word (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:36`) and a drop instruction both change the instruction format and the word width. An encoding fixed before G4 encodes the untagged machine. G3's crossing form and G5's alarm and privileged instructions press on G2 the same way |
| `enforcement/N35` to G1, G7, G8 | against, outside the arc | every gate that holds an implementation to `eval.chiral` inherits its answer of 0 for the three comparisons (`eval.chiral:86-95`). `CM3`, `CM19` and `CM21` each agree with a defect until `N35` lands |
| G5 and G6 to G1 | against | the step function's state and result type are fixed in G1 and widened later. An alarm adds a fourth outcome (`eval.chiral:30`), privilege adds a field, and two cores over one store make the store a shared object where `eval.chiral:29` threads it. G1's state is designed knowing G5 and G6 will widen it |
| G9 to G4 | against | the tag format and its cost in memory are open (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:94`), and they are a microarchitecture question (`:56-60`). The cost a part can bear bounds how many tags G4 can ask the semantics to carry, which is why `CM9` stands before G4 |
| `CM9` to G4 | against | whether the silicon re-checks every rule or only what cannot be proven ahead of time (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:42` against `:49-52`) decides which tags exist at all |

## REQUIREMENTS

Six, each traced to a principle or a tracked decision, each with its observation
beside it, measured 2026-10-01.

1. **One golden object governs, and the model is a step machine checked against
   it.** Traced to `PRINCIPLES.md:253-255`, the checker proven against an
   external spec as a small trusted core, and to
   `docs/definitions/certificate-discipline.md:11-13`, one small trusted checker
   and untrusted producers. Observed as `records/author-calls.md:602` reading
   `ruled` or `dissolved`, and a step function over an explicit program
   counter, call stack, register file, store and step count agreeing with
   `tal-eval` on value and store over a named corpus, with a run mutant step it
   convicts. Today the evaluator is big-step (`eval.chiral:111-144`) and the
   row reads `unreviewed`.

2. **The model names every action the machine can take.** Traced to
   `PRINCIPLES.md:25-28` and `:47-49`, a model that covers the whole surface,
   and to `:84-85`, *"The port-check is the type-check."* Observed as decode
   after encode being the identity over the named corpus, the decoder's case
   coverage-checked against `Instr`'s constructors, the checker accepting the
   decoded form exactly where it accepts the source, the checker and the model
   both covering crossings with a crossing outside the program's capability
   evaluating to a refusal, an interrupt reaching its handler only through a
   declared alarm crossing, and a privileged instruction outside its grant
   refused from a stated reset state. Today none of the six holds:
   `ssa.chiral:21-41` has no encoding, `check.chiral:11-13` and `eval.chiral:11`
   omit crossings, and `eval.chiral:30` has no alarm outcome.

3. **The rules are state each step reads and writes.** Traced to
   `PRINCIPLES.md:200-204`, zeroing carried to the typed-assembly floor as the
   intended answer, to `:186-187`, shares that are move-only and zeroed on drop,
   to `:60-64`, every unit of fuel in the type, and to
   `docs/decisions/decision-grade-factors.md:64-73`. Observed as the model
   refusing a copy of a linear-tagged register, refusing a crossing whose
   capability tag is absent, reading zero from a dropped cell, and stopping a
   program at its declared budget, each with a run mutant
   (`docs/definitions/testing-floors.md:287-289`). Today a value carries no tag
   (`eval.chiral:24-28`) and the typed IR has no drop (`ssa.chiral:26-34`).

4. **Concurrent access has defined outcomes.** Traced to `PRINCIPLES.md:25-28`,
   anything outside the framework is ungoverned, and to `:107-110`, two
   processes signalling through a shared cache as the hole one level down.
   Observed as a stated memory model under which two step machines over one
   store produce exactly the outcome set the model allows on each test of a
   named litmus corpus, with a run mutant that reorders and is convicted. Today
   the store is one threaded value (`eval.chiral:29`).

5. **Every hardware rendering is held to the model by independent agreement.**
   Traced to `PRINCIPLES.md:257-259`, agreement reserved for the unprovable
   residue, to `docs/decisions/decision-split-checker.md:33-35`, the physical
   substrate as that residue, to `PRINCIPLES.md:172`, which asks that the
   writers of compared copies be independent as well, and to `:159-162`, which names agreement
   detection. Observed as a cycle-by-cycle co-simulation of the direct
   translation agreeing with the step machine over the named corpus, a
   differential gate holding a pipelined core to the golden object on every
   input of a named corpus, and a run mutant in each design that its gate
   convicts. Today the tree tracks no hardware description and the sandbox
   holds no simulator.

6. **The silicon enforces the rules with no software check in the path.**
   Traced to `docs/definitions/trust-boundary.md:108-111`, the physical
   guarantees moved onto silicon, to
   `docs/decisions/decision-deployment-custody.md:87-88`, which only metal
   converts, and to `docs/decisions/decision-reflective-floor.md:27-28` and
   `:37-40`, a judgment frozen once staged, which rules carried in silicon are.
   Observed on an FPGA or a fabricated part by the five traps and the zero read
   `docs/goals/chirality-machine.md:258-263` lists, the bounds trap excluded,
   which `ownership-and-trust/O11` holds. Waits on the author
   (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:86`).

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `chirality-machine/CM1` | the golden object ruled: the spec (`docs/definitions/tal-spec.md`, `lib/lowering/tal/spec.chiral`) or `lib/lowering/tal/eval.chiral`, carried from `records/author-calls.md:602`. One ruling also closes `ownership-and-trust/O2` (`docs/arcs/ownership-and-trust-arc.md:55`), which holds the same fork. **Waits on** the author | G1 | decision | connect | 1 | open | `unminted` |
| `chirality-machine/CM2` | the step machine: a new module `lib/lowering/tal/step.chiral` over `ssa.chiral`, defining a machine state of program counter (function, block path, instruction index), a call stack of frames (destination register, the caller's register file, the return point), the register file, the store and a step count, and `tal-step` taking one state to the next state or to a value, an error or fuel out. One `Instr` or terminator per step, fuel decreasing per step | G1 | primitive | new | 1 | open | `unminted` |
| `chirality-machine/CM3` | the step agreement gate: `tal-step` iterated to an outcome and `tal-eval` agreeing on value and store over the 16 TFns of `tools/test/tal-check.sh` plus a recursion corpus deep enough to exercise the call stack, built on `E168`'s `Gate`, with a run mutant step convicted. **Waits on** `enforcement/N35` for the comparison ops | G1 | tool | new | 1 | open | `unminted` |
| `chirality-machine/CM4` | the spec covering the instruction set: one `SpecEntry` per `Instr` constructor and per terminator of `ssa.chiral:26-38`, `MState` widened to `CM2`'s state, and `conform-vecs` (`spec.chiral:71`) run with `tal-step` as the executor. **Waits on** `CM1` reading spec-as-golden | G1 | law | bind | 1 | open | `unminted` |
| `chirality-machine/CM5` | the binary encoding: `tal-encode` from `Prog` to `Bytes` and `tal-decode` from `Bytes` to `(Maybe Prog)`, covering `TalTy`, `Instr`, `TalTerm`, `Branch` and `TFn` with every type annotation kept, so the decoded form is the typed IR of `ssa.chiral:21-41`. The word format is the design's call, and `CM9` and G4 constrain it | G2 | primitive | new | 2 | open | `unminted` |
| `chirality-machine/CM6` | the encoding gate: decode after encode the identity over `CM3`'s corpus, `ck-prog` (`check.chiral:309`) accepting the decoded program exactly where it accepts the source, and a run mutant decoder that swaps two opcodes, convicted | G2 | tool | new | 2 | open | `unminted` |
| `chirality-machine/CM7` | the typed crossing form: an instruction in `ssa.chiral` naming the crossing, its argument registers, its result type and the capability register it spends, produced where lowering emits `i-prim <crossing>` today (`crossing-wraps.chiral:2-3`) and erased to `ti-sys` or the wrapper call as now | G3 | primitive | bind | 2 | open | `unminted` |
| `chirality-machine/CM8` | crossings in the checker and the model: a `check.chiral` arm checking the capability register against the crossing's entry in `E76`'s permitted set (`sys-check.chiral:1-9`), a `tal-step` arm yielding the spec's crossing observable (`spec.chiral:31`), and a refusal outcome for a crossing outside the program's capability, which `independent-judgment/J9`'s cross-check reads | G3 | law | connect | 2 | open | `unminted` |
| `chirality-machine/CM9` | which rules the silicon checks: every rule as a third independent enforcement (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:42`) or only what the load-time check cannot prove (`:49-52`). Decides the tag set `CM10` to `CM12` carry. **Waits on** the author, and the fork holds no `records/author-calls.md` row yet | G4 | decision | new | 3 | open | `unminted` |
| `chirality-machine/CM10` | usage and capability tags: each register and store cell in `CM2`'s state carries a usage tag read from the kernel quantity the erasure drops (`docs/banks/erasure.md:78`) and the set of capabilities it holds. A move clears the source tag, a copy of a linear-tagged register refuses, and a crossing whose capability tag is absent refuses | G4 | primitive | bind | 3 | open | `unminted` |
| `chirality-machine/CM11` | the drop: an instruction in `ssa.chiral` that ends a register's or a cell's life, which the model executes by zero-filling the cell and clearing its tag, and which lowering emits where a linear binder's scope ends. The emitted zeroing stays `E56`'s (`bridge/C4`) | G4 | primitive | new | 3 | open | `unminted` |
| `chirality-machine/CM12` | grade counters: the step count as the time grade and the bytes `i-bnew` allocates as the space grade, each checked against a budget the function's annotation declares, stopping the program at the budget with its own outcome. The declared budget is `E38`'s (`enforcement/N30`), and the factor width is open on M1 (`docs/decisions/decision-grade-factors.md:11-20`) | G4 | primitive | bind | 3 | open | `unminted` |
| `chirality-machine/CM13` | the tag gate: four fixtures, a copy of a linear register, a crossing without its capability, a read of a dropped cell, and a loop past its budget, each refused or reading zero as `CM10` to `CM12` state, each with a run mutant on `E168`'s `Gate` | G4 | tool | new | 3 | open | `unminted` |
| `chirality-machine/CM14` | the alarm: a fourth outcome of `tal-step` for an alarm, an alarm crossing in the model, and an interrupt injected between two steps that reaches its handler only through a declared alarm crossing, with an undeclared one refused. The alarm's effect-row entry is `enforcement/N25`'s, and its escape at a boundary is `errors-as-values/EV16`'s | G5 | primitive | new | 2 | open | `unminted` |
| `chirality-machine/CM15` | reset, boot and privilege: a stated reset state (an empty store, the program counter at a named entry), the first instruction, a privilege field in the machine state, a class of privileged instructions refused outside the program's grant, and the step at which the register root is established, which `ownership-and-trust/O14` builds ⚑ **2026-11-18, from `lowering-and-emit/LE56`'s DESIGN audit:** the row owes the kernel-side syscall entry, the step at which the machine enters the kernel from a user block, and the block convention that boundary declares (`E334`'s records) | G5 | law | new | 2 | open | `unminted` |
| `chirality-machine/CM16` | the memory model: two `CM2` machines over one store under a stated interleaving, the model named at design (sequentially consistent or a weaker named one), with each litmus test's allowed outcome set written down beside it. Gives `concurrency/CC4`'s commit and release (`docs/arcs/concurrency-arc.md:150`) a meaning on two cores | G6 | law | new | 4 | open | `unminted` |
| `chirality-machine/CM17` | the litmus gate: a named litmus corpus (store buffering, message passing, load buffering and their fenced forms) whose outcome sets under `CM16` match the stated sets, with a run mutant that permits a forbidden reordering, convicted | G6 | tool | new | 4 | open | `unminted` |
| `chirality-machine/CM18` | the direct translation: `tal-step` rendered as a hardware description, by hand or by a backend that emits one, which `.planning/CHIRALITY-MACHINE-DISCUSSION.md:93` leaves open. **Waits on** G2 to G6 holding (`docs/goals/chirality-machine.md:146-152`) | G7 | primitive | new | 5 | open | `unminted` |
| `chirality-machine/CM19` | the co-simulation gate: a simulator runs `CM18` cycle by cycle beside `tal-step` over `CM3`'s corpus, comparing the architectural state at each retired step, with a run mutant in the description convicted. The sandbox holds no simulator, so the design names one | G7 | tool | new | 5 | open | `unminted` |
| `chirality-machine/CM20` | the optimized core: a pipelined design of the same architecture, written apart from `CM18` so the two writers are independent (`PRINCIPLES.md:172`) | G8 | primitive | new | 5 | open | `unminted` |
| `chirality-machine/CM21` | the differential gate: `CM20` against the golden object on every input of a named corpus, comparing the retired instruction stream and the final state, with a run mutant core convicted, in `crypto-primitives/K15`'s pattern. **Waits on** `CM1` | G8 | tool | new | 5 | open | `unminted` |
| `chirality-machine/CM22` | the FPGA prototype: `CM18` or `CM20` on an FPGA, observed by `docs/goals/chirality-machine.md:258-263` less the bounds trap. **Waits on** the author (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:86`) | G9 | port | new | 6 | open | `unminted` |
| `chirality-machine/CM23` | the fabricated part through an open shuttle, observed as `CM22` is. **Waits on** the author (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:87`) | G9 | port | new | 6 | open | `unminted` |
| `chirality-machine/CM24` | chirality raw: `records/author-calls.md:782` (ruled 2026-11-18) names a level, *"chirality raw for machine instruction level overhaul on specialized hardware"*, below chirality upper and chirality lower. The goal's shape condition makes the lower level the machine's architecture (`docs/goals/chirality-machine.md:125-132`), and condition 4 gives it a binary encoding (`:202-208`). The row's design settles what raw is against both: lower's encoding as the specialized hardware decodes it, or its own instruction level with a checked drop from lower, and states which conditions it serves (4, 10, 12). The spelling `raw` is used today by unrelated identifiers (`RawCall`, `raw-call`, `raw-proc-spawn`, about 100 uses), so the design names the code stem. ⚑ *The word was also held by `records/author-calls.md:543` and `:61` for plain `.chiral` chirality; the author resolved it at `:782` on 2026-11-18: raw goes to this level, and `E330`'s sweep rewords the older use.* **Blocking condition**: none to design; its build waits on condition 4's encoding | G2 | law | new | 2 | open | `unminted` |

### Coverage

Run 2026-10-01 over 23 rows and six requirements.

- **Every requirement is named by a row.** 1: `CM1` to `CM4`. 2: `CM5` to
  `CM8`, `CM14`, `CM15`. 3: `CM9` to `CM13`. 4: `CM16`, `CM17`. 5: `CM18` to
  `CM21`. 6: `CM22`, `CM23`. None is unscheduled.
- **Every row names a requirement.** Each row's `req` cell holds one.
- **Every `origin` is defensible from §3.** The `new` rows each name something
  §3 measures absent: a step function, an encoder, a drop instruction, an alarm
  outcome, a privilege field, a second store user, a hardware description, a
  simulator, a differential gate. `CM4` binds `spec.chiral`'s two entries,
  `CM7` binds the crossing the typed IR already carries as `i-prim`, `CM10`
  binds the kernel quantity erasure drops, and `CM12` binds the fuel the model
  already counts per call. `CM1` and `CM8` connect built shards: the spec and
  the evaluator, and `E76`'s registry with the spec's crossing observable.
  `CM9` is a fork with no tracked answer.

## Needed elsewhere

Named with evidence. This run writes into no other arc's file.

1. **`enforcement/N35`** (`docs/arcs/enforcement-arc.md:579`). Its widened scope
   already covers the op `eval-prim` lacks. The need here is order: `CM3`,
   `CM19` and `CM21` cannot be green against a model answering 0 for `=i`.
2. **`ownership-and-trust/O2`** (`docs/arcs/ownership-and-trust-arc.md:55`).
   It holds the same golden-semantics fork as `records/author-calls.md:602`. One
   ruling has to close both rows, or the two arcs answer it differently.
3. **A `records/author-calls.md` row for `CM9`.** The re-check-every-rule fork
   is carried as a limit in `docs/goals/chirality-machine.md:358-363` and held by
   no row. Opening it is clerical and this run's write limit excludes the file.
4. **`enforcement/N30`** (`docs/arcs/enforcement-arc.md:574`). `CM12` reads a
   declared budget that only `E38` gives a program.
5. **`docs/banks/verification.md:486`** reads `E166` *"BUILT + GATED"*, where
   `docs/definitions/status-ledger.md:25-26` records it dropped 2026-09-01. A
   `doc-audit` of the bank owes the cell.
6. **`docs/goals/chirality-machine.md`** cites
   `.planning/CHIRALITY-MACHINE-DISCUSSION.md` five lines early throughout,
   after the correction block at `:23-30` shifted the file. Its `:81` for the
   hardware deferral is `:86`, `:62-71` for the six pieces is `:67-76`, `:59`
   and `:60` for the two translations are `:64` and `:65`, `:86` for hand or
   backend is `:93`, and `:37` for the three enforcements is `:42`. Its limit
   at `:339-340`, that `records/findings.md` holds no row naming CHERI, was
   true at `0e264b7` and is stale since `5b7ba94` landed FD-71
   (`records/findings.md:2667`, `:2678`). A `revisit` of the goal owes both.
7. **`docs/banks/effect-and-alarm.md:154-171`** cites
   `lib/runtime/supervisor.chiral` *"An alarm is a CROSSING"* at `:9`, and the
   line is `:8`. Minor, for the same bank's next `doc-audit`.

## Resume state

Dated 2026-10-01. Opened by one `arc-open` run at `5b7ba94`. No row is designed
and nothing is minted.

| row | next stage | blocked by |
|---|---|---|
| `CM1` | `reconcile` over `records/author-calls.md:602`, then the author's batch if it `STANDS` | the author |
| `CM2` | `element-design` | none. `lib/evidence/interp.chiral:1-5` is the in-tree step idiom to read first |
| `CM3` | `element-design` after `CM2` | `enforcement/N35` for a green run |
| `CM4` | waits | `CM1` |
| `CM5` | `research` on published instruction encodings and formal ISA models, then `element-design` | `CM9` and G4 before the format settles |
| `CM6` | `element-design` after `CM5` | `CM5` |
| `CM7` | `element-design` | none |
| `CM8` | `element-design` after `CM7` | `CM7` |
| `CM9` | an author-calls row, then `reconcile` | the author |
| `CM10` | `element-design` | `CM9` for the tag set |
| `CM11` | `element-design` | `CM9`; the emitted half is `E56`'s |
| `CM12` | `element-design` | `CM9`; `enforcement/N30` for the declared budget |
| `CM13` | `element-design` after `CM10` to `CM12` | those rows |
| `CM14` | `element-design` | `enforcement/N25` for the effect-row entry |
| `CM15` | `element-design` | the register-root step is `ownership-and-trust/O14`'s, build-deferred |
| `CM16` | `research` on published memory models and litmus suites, then `element-design` | none |
| `CM17` | `element-design` after `CM16` | `CM16` |
| `CM18` | `research` on hardware description languages and simulators, then `element-design` | G2 to G6 before any description enters the tree |
| `CM19` | `element-design` after `CM18` | `CM18`; a simulator the sandbox lacks |
| `CM20` | `element-design` | G2 to G6 |
| `CM21` | `element-design` after `CM20` | `CM1` |
| `CM22` | waits | the author's hardware deferral |
| `CM23` | waits | the author's hardware deferral |

The first wave that needs nothing from the author is `CM2`, `CM7` and the
`research` runs for `CM5`, `CM16` and `CM18`.

## Resume, 2026-10-02

Two forks gate this arc, both registered at the end of `records/author-calls.md`:
which object is the golden model (`:602`, `CM1`), and whether the silicon re-checks
every rule or only the residue (`:601`, `CM9`). The author's Q3 ruling at `:606`
replaces root logic with verification built into the structure, which bears on
`CM9`: the silicon tag is one more distinct piece checking a distinct seam.
`.planning/ROOT-AUDIT.md` R41 names `CM15`'s reset privilege as an authority root,
and `key-custody/KC77` owns its resolution. The first wave is unchanged.
