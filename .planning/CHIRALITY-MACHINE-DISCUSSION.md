# The chirality machine: the discussion

Opened 2026-10-01 from the key-stall session. Silicon that runs chirality's
typed assembly natively and enforces chirality's rules in hardware. Worked
through with the author in session.

## The author's direction, verbatim

| # | ruling |
|---|---|
| MC1 | *"the silicon is natively an interpreter of chirality. that was kinda the point of the homebrewed typed assembly being a first step toward (in addition to verification and a rawer layer to be able to code from if desired). Like, cheri enforces types? what if our silicon enforced chiralities way. I think the pieces fit right?"* |
| MC2 | *"that needs to be clearly noted. This would mean if we can finish the tal layer fully enforced we directly have a model to translate to silicon? like directly too"* |

## What the tree already holds

| a chirality machine needs | the tree holds |
|---|---|
| an instruction set that carries types | the typed assembly, `lib/lowering/tal/ssa.chiral`. ⚑ Corrected 2026-10-01 by the `goal-open` run: this read `ir.chiral`, which is the type-erased IR the emitter consumes, *"tal is typed, so no runtime tagging exists"* (`ir.chiral:8`, `ssa.chiral:9-13`) |
| a checker that proves a program well-typed | `lib/lowering/tal/check.chiral` |
| a golden model that defines each instruction's meaning | `lib/lowering/tal/eval.chiral`, *"the reference tal interpreter -- the Category-A oracle that defines what checked programs MEAN"*. Its register file and store are explicit and threaded, and fuel makes it total |
| a soundness link between checker and model | the cross-check at `eval.chiral:10-11`, *"no ck-ok program ever evaluates to r-err"* |

⚑ Corrected 2026-10-01 by the `goal-open` run. This said `eval.chiral` is a
state machine that runs one step at a time. It is a big-step evaluator: a call
re-enters `tal-eval` recursively (`eval.chiral:111-144`), the register file is
per call, and fuel drops per call. The direct translation needs a step function,
which does not exist, and `docs/goals/chirality-machine.md` carries it as a
seventh missing piece. `eval-prim` also answers 0 for `=i`, `<i` and `<=i`
(`eval.chiral:86-95`), so the model is wrong on comparisons today, and
`docs/definitions/status-ledger.md:202` files the floor as SEEDED.

## The rules, in silicon

| chirality rule | the silicon enforces it by |
|---|---|
| linearity | a tag on each register and memory word. A move clears the source, so a copy is refused |
| zeroed on drop | zeroing in hardware at drop, which no compiler can elide, spill or copy. It closes the honest limit `PRINCIPLES.md` §5 names for zeroed-on-drop |
| capabilities and ports | unforgeable tagged capabilities in CHERI's shape, extended so a port is a capability |
| crossings and the effect row | only a crossing instruction reaches I/O, and it checks its capability |
| grades | hardware counters for multiplicity, and a cycle counter for time as a port, which is `eval.chiral`'s fuel in hardware |
| compartments | sealed by the memory controller, with keys in write-only registers feeding a permutation unit (`.planning/KEY-STALL-DISCUSSION.md` A15 to A17, and the register root of A18) |
| enforcement by agreement | the type at compile time, the crypto witness at run time, the silicon tag in hardware: three independent enforcements of one rule (`.planning/SEMIRING-MODELS-DISCUSSION.md` M3, `PRINCIPLES.md` §5) |

## What history says, and why typed assembly avoids it

Machines that interpreted a high-level language directly, the Lisp machines and
the Java bytecode processors, lost to RISC cores running compiled code. The
designs that lasted put simple instructions beside tags, which is CHERI's shape.
Typed assembly sits at that level: low-level instructions carrying type
information, with surface chirality compiled away above it. A load step that
checks the program's types lets the silicon enforce only what cannot be proven
ahead of time.

## MC2: does a fully enforced typed assembly layer translate straight to silicon

**Yes for the architecture, and the microarchitecture is a second, separate
design.** The typed assembly layer fixes what each instruction does, which is
the architecture. How fast it does it (pipeline, caches, the memory interface,
how the tags are stored) is the microarchitecture, and the typed assembly layer
does not decide it.

| translation | what it yields |
|---|---|
| direct | `eval.chiral`'s step function rendered into a hardware description, by hand or by a chirality backend that emits one. The result is a simple core that runs one step per few cycles. It is correct by construction against the golden model, and slow |
| optimized | a pipelined core designed separately and held to `eval.chiral` by a differential gate, the same pattern as `crypto-primitives/K15`: two representations of one object that must agree |

**What the typed assembly layer still needs before either translation.**

| missing | why the silicon needs it |
|---|---|
| a binary instruction encoding | hardware decodes bits. The typed assembly IR is a data structure today |
| crossings in the model | `eval.chiral:11` omits them: *"Sysface (sys/bptr) omitted (pure floor)"*. A machine needs I/O |
| tags written into the semantics | linearity, capabilities and grades are checked statically today. For the hardware they become state each instruction reads and writes |
| interrupts and alarms | a hardware event enters the effect row as an alarm crossing (`.planning/RUNG-2-MAP.md` Cluster 1) |
| privilege and boot | what runs first, and how the register root is established |
| a memory model | what concurrent access means, once there is more than one core |

## The path

| step | needs hardware |
|---|---|
| finish and fully enforce the typed assembly layer, with the six missing pieces above | no |
| `eval.chiral` as the golden model, extended to the full machine | no |
| the direct translation into a hardware description | no |
| simulate it cycle by cycle against the golden model | no |
| an FPGA prototype | yes, the step the author is deferring |
| silicon through an open shuttle | yes |

## Open

- **Which object is the golden model.** `lib/lowering/tal/spec.chiral:9-11` records E71's provisional ruling that *"The golden object is a spec"*, with every executor *"first-among-producers"*. This relay seated `eval.chiral`. Registered in `records/author-calls.md`.
- **Whether the silicon re-enforces every rule or only the residue.** The rules table makes the silicon tag one of three independent enforcements, and the history section says the silicon enforces only what cannot be proven ahead of time. The two readings disagree, and the goal carries it as a limit.
- Whether the hardware description is written by hand or emitted by a chirality backend.
- The tag format and its cost in memory.
- How this joins the register root (A18) and the RISC-V route, where a stock RISC-V board is the interim and the chirality machine is the destination.
