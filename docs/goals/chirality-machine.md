---
node: goal-chirality-machine
layer: navigation
related: [goals/README, goals/enforcement, goals/independent-judgment, goals/ownership-and-trust, goals/self-hosting, goals/native-stack, arcs/enforcement-arc, arcs/independent-judgment-arc, arcs/ownership-and-trust-arc, trust-boundary, certificate-discipline, decisions/decision-split-checker, decisions/decision-reflective-floor, decisions/decision-grade-factors, decisions/decision-scope, status-ledger, index]
status: current
updated: 2026-10-01
---

# Goal: the chirality machine, silicon whose instruction set is the typed assembly

Stated by the author 2026-10-01, in session, and recorded verbatim as MC1 and
MC2 in `.planning/CHIRALITY-MACHINE-DISCUSSION.md:11-12`. It is an author-stated
ambition and a derivation at once. The tracked documents below already seat the
typed assembly floor directly above the metal, already put the physical
guarantees on silicon, and already leave open three limits that a machine
enforcing chirality's rules would close. This section cites them first and the
relay second.

The machine runs chirality's typed assembly as its native instruction set and
enforces in hardware linearity, zeroing on drop, capabilities and ports,
crossings, grades and sealed memory compartments. It gets there by fully
enforcing the typed assembly layer first, so that layer becomes the model the
silicon translates.

## The claim, and where the project makes it

**The principles.**

- `PRINCIPLES.md:25-28`, §1: *"You can only mediate what the framework can
  express"*, so total control needs a substrate whose every action is named.
  `:45-49` gives the case: *"A seccomp filter is only as complete as the syscall
  table it enumerates"*, and the fix is *"a model that covers the whole
  surface"*. A processor that executes instructions the typed model does not
  describe is that hole at the bottom of the stack. A machine whose instruction
  set is the typed assembly makes the model and the machine one surface.
- `PRINCIPLES.md:78-85`, §3: the ports to the world are *"closed and named"*, and
  *"The port-check is the type-check."* `:107-110` is its honest limit: timing,
  cache pressure and speculation are effects with no explicit port, *"P1's
  seccomp hole one level down"*. Those channels live in the machine's
  microarchitecture, and this goal puts the design of that machine inside the
  tree.
- `PRINCIPLES.md:151-152`, §5: *"DMA, raw pointers, hardware that writes memory
  with no MMU in the path"* cannot be brought under a type as a proof. `:200-204`
  is the limit this goal is built to close: *""zeroed on drop" is a
  language-semantics promise the machine can break"*, through register spills,
  compiler copies, swap and dead-store elimination, and *"carrying zeroing as a
  property checked down to the typed-assembly floor is the intended answer,
  unfinished"*. A zeroing write the hardware performs at drop is one no
  compiler can elide, spill or copy.
- `PRINCIPLES.md:249-257`, govern the mediator: the checker is *"the
  maximal-authority process"*, self-hosting makes its trust circular, and the
  answer is *"a small trusted core that re-checks untrusted producers'
  certificates"*. [[decisions/decision-split-checker]] separates that core from
  *"the genuinely-unprovable physical substrate"*
  (`docs/decisions/decision-split-checker.md:33-35`), and
  [[certificate-discipline]] states the house pattern as *"A small trusted
  checker plus arbitrarily many untrusted producers"*
  (`docs/definitions/certificate-discipline.md:11-13`). Silicon that checks each
  instruction's tags is that pattern carried into the substrate.
- [[decisions/decision-reflective-floor]]: a judgment is *"staged-in, never
  granted-to"*, and it stays fixed once staging completes
  (`docs/decisions/decision-reflective-floor.md:27-28`), and in-place mutation is
  forbidden as unsound (`:37-40`). Rules carried in silicon are a judgment
  frozen when the part is made, and this decision is the rule they answer to.

**The tracked design.**

- [[glossary]] gives altitude three levels: *"upper, the typed assembly floor
  (tal), and the metal"* (`docs/definitions/glossary.md:54-55`). The typed
  assembly floor is the level directly above the machine. The CHERI floor is
  *"Optional hardware enforcement of the B type mark down to silicon"* (`:94`).
- [[trust-boundary]] names the target trusted base as *"the register root,
  measured boot, CHERI bounds"* (`docs/definitions/trust-boundary.md:11-12`),
  and says the register root and CHERI bounds *"move the final, physical
  guarantees off "the OS will not let it" onto silicon. On CHERI the type does
  not die at the trusted drop"* (`:108-111`). Rung 2 moves *"the secret root and
  the physical guarantees"* onto silicon (`:131-136`).
- [[decisions/decision-deployment-custody]] puts physical key levels and
  register custody on rung 2, *"Out of scope until metal, by design"*
  (`docs/decisions/decision-deployment-custody.md:63-66`), and states that *"At
  rung 1 the whole model is discipline on a Linux we do not control"*, which
  only metal converts (`:87-88`).
- [[decisions/decision-grade-factors]] rules six grade factors on 2026-10-01:
  usage, time, space, information flow, authority and availability
  (`docs/decisions/decision-grade-factors.md:64-73`). Those are the quantities a
  machine's tags and counters would carry.

**The layer the machine starts from.**

- `lib/lowering/tal/ssa.chiral:1-2` is *"the ONE shared definition of the
  type-annotated assembly floor that lowering PRODUCES and the checker +
  interpreter CONSUME"*.
- `lib/lowering/tal/check.chiral:1-4` is the typed-assembly floor checker, which
  *"Re-verifies every lowered instruction against its type annotation,
  INDEPENDENTLY of the kernel"*.
- `lib/lowering/tal/eval.chiral:1-2` is *"the reference tal interpreter -- the
  Category-A oracle that defines what checked programs MEAN"*, and `:10-11`
  states its soundness link: *"no ck-ok program ever evaluates to r-err"*.

**The planning tier**, session-written and supporting.

- `.planning/RUNG-2-MAP.md:18-22` lists rung 2 as the register root, critical
  sections and *"CHERI bounds carrying the B mark into silicon"*, and `:66` homes
  the CHERI floor at `E63`, *"docs-only, hardware-gated"*.
- `.planning/ROADMAP.md:136-141`, Stage 8, *"Substrate and silicon"*: the CHERI
  floor enforcement and the secure datum model, *"rung 2, seated not
  scheduled"*.

**The relay.**

- MC1, `.planning/CHIRALITY-MACHINE-DISCUSSION.md:11`: *"the silicon is natively
  an interpreter of chirality. that was kinda the point of the homebrewed typed
  assembly being a first step toward (in addition to verification and a rawer
  layer to be able to code from if desired). Like, cheri enforces types? what if
  our silicon enforced chiralities way. I think the pieces fit right?"*
- MC2, `:12`: *"that needs to be clearly noted. This would mean if we can finish
  the tal layer fully enforced we directly have a model to translate to
  silicon? like directly too"*
- The relay maps each rule to its hardware mechanism (`:29-37`) and answers MC2
  as yes for the architecture, with the microarchitecture a second design
  (`:51-55`).

## The shape condition

Stated by the author 2026-10-01 in MC2, and it governs every arc under this
goal: **the typed assembly layer is the machine's architecture.** The silicon is
derived from a fully enforced typed assembly layer. The layer fixes what each
instruction does. Pipeline, caches, the memory interface and the storage of tags
decide how fast, and they are a second design
(`.planning/CHIRALITY-MACHINE-DISCUSSION.md:56-60`). The relay seats
`lib/lowering/tal/eval.chiral` as the golden model every implementation is held
to (`:20`, `:59-60`). Three consequences, each checkable:

1. **The direct translation is the golden model rendered as hardware.** The
   golden model's step function becomes a hardware description, and the result
   is a simple core, correct against the model by construction and slow
   (`:59`). Observed by a cycle-by-cycle simulation of that description agreeing
   with the golden model over a named corpus, and by a mutant in the description
   that the simulation convicts. Condition 10.
2. **Every other implementation is held to the golden model by a differential
   gate.** A pipelined core is designed separately and compared against the
   model (`:60`). `crypto-primitives/K15` is the pattern, two representations of
   one object that must agree on every input a rung covers
   (`docs/arcs/crypto-primitives-arc.md:216`). Observed by the gate reddening on
   a mutant core. Condition 11.
3. **Neither translation starts until the layer carries the whole machine.** The
   relay lists six pieces the layer lacks (`:62-71`): a binary encoding,
   crossings in the model, tags in the semantics, interrupts and alarms,
   privilege and boot, and a memory model. Conditions 4 to 9 state each as an
   observation. Observed by no hardware description entering the tree before
   those six hold. `git ls-files` lists zero `.v`, `.sv`, `.vhd` or `.vhdl` files,
   measured 2026-10-01.

**A seventh piece, measured by this run.** The direct translation renders a step
function, and the relay calls `eval.chiral` *"a state machine"* that runs *"one
step at a time"* (`:23-25`). The evaluator is big-step. `tal-eval` hands a whole
block to `eval-block`, and a call re-enters `tal-eval` recursively
(`lib/lowering/tal/eval.chiral:111-112`, `:135-144`), so the call stack is the
host's recursion. The register file is a per-call association list
(`:34-39`, `:107`), and fuel decreases at each call (`:7`, `:141`) where a cycle
counter counts steps. Condition 3 states the step machine.

**The golden-model seat meets a provisional ruling.**
`lib/lowering/tal/spec.chiral:9-11` carries E71's provisional direction. The golden
object is the spec, and *"every executor (the Python reference, a chirality
reference, the native floor) is first-among-producers, validated AGAINST these
entries."* `docs/definitions/floor-agreement.md:12-15` carries the
same banner. `eval.chiral` is an executor in that sense. Whether the ruling is
confirmed or replaced is [[goals/ownership-and-trust]] condition 2
(`docs/goals/ownership-and-trust.md:33-35`), row `ownership-and-trust/O2`, on a
build-deferred track. Under spec-as-golden the silicon answers to `eval.chiral`
and `eval.chiral` answers to the spec's vectors. Under the relay's reading
`eval.chiral` is the top of the chain. The author decides which governs, and
this file states both.

## What done means

Twelve conditions. Two sit on standing arcs that serve other goals. Two more
have one half on a build-deferred arc. The rest hold no arc file.

1. **The typed-assembly checker runs on every shipping compile.** Observed by
   `ck-prog` holding a call site on the compile path, and by the ledger's tal
   floor row moving from SEEDED to ENFORCED
   (`docs/definitions/status-ledger.md:202`). This is the first clause of
   [[goals/enforcement]] condition 3 (`docs/goals/enforcement.md:39-44`), and
   that goal's arc holds it: [[arcs/enforcement-arc]] requirement 2
   (`docs/arcs/enforcement-arc.md:53`) and row `enforcement/N8` (`:552`).
2. **The golden model computes every operation the layer emits, and its
   soundness cross-check runs as a gate.** Observed by `eval-prim` answering
   `=i`, `<i` and `<=i`, where today it answers 0 for all three
   (`lib/lowering/tal/eval.chiral:86-95`), and by a gate in which no `ck-ok`
   program evaluates to `r-err` (`:10-11`), with a mutant it convicts.
   [[arcs/enforcement-arc]] row `enforcement/N35`
   (`docs/arcs/enforcement-arc.md:579`) holds the repair, and
   [[arcs/independent-judgment-arc]] row `independent-judgment/J9`
   (`docs/arcs/independent-judgment-arc.md:113`) holds the cross-check run.
3. **The golden model is a step machine.** One instruction per step, over an
   explicit program counter, call stack, register file and store, with fuel
   counting steps. Observed by the step machine and the big-step evaluator
   agreeing on value and store over a named corpus, and by a mutant step the
   comparison convicts. **Unopened, and it holds no arc file.**
4. **A typed assembly program has a binary encoding.** Hardware decodes bits,
   and the typed IR is a set of `data` declarations
   (`lib/lowering/tal/ssa.chiral:21-41`). Observed by decode after encode being
   the identity over a named corpus, by the decoder's case over instructions
   being coverage-checked against `Instr`'s constructors (`:26-34`), and by the
   checker accepting the decoded form exactly where it accepts the source.
   **Unopened, and it holds no arc file.**
5. **Crossings are in the model.** Today the checker omits the `sys` and `bptr`
   rules (`lib/lowering/tal/check.chiral:11-13`), the evaluator omits the
   sysface (`lib/lowering/tal/eval.chiral:11`), and the typed `Instr` has no
   crossing constructor (`lib/lowering/tal/ssa.chiral:26-34`), where the erased
   `TInstr` carries `ti-sys` and `ti-bptr` (`lib/lowering/tal/ir.chiral:33-34`).
   Observed by the checker and the golden model both covering crossings, and by
   a crossing outside the program's capability evaluating to a refusal the
   cross-check reads. **Unopened, and it holds no arc file.**
6. **Tags are state in the semantics.** Linearity, capability and grade become
   state each instruction reads and writes. Today a runtime value is `v-i64`,
   `v-str`, `v-cell` or `v-con` and carries no tag
   (`lib/lowering/tal/eval.chiral:24-28`), the typed IR has no drop instruction
   (`lib/lowering/tal/ssa.chiral:26-34`), and the erased IR says *"tal is typed,
   so no runtime tagging exists"* (`lib/lowering/tal/ir.chiral:8`). Observed by
   the golden model refusing a copy of a linear-tagged register, refusing a
   crossing whose capability tag is absent, and zeroing a cell at its drop, each
   with a mutant that convicts it. **Unopened, and it holds no arc file.**
7. **A hardware event enters the effect row as an alarm crossing.** The model's
   result has three outcomes, a value, an error and fuel out
   (`lib/lowering/tal/eval.chiral:30`). Observed by a fourth outcome for an
   alarm, and by an interrupt in a test program reaching its handler only
   through a declared alarm crossing. `.planning/RUNG-2-MAP.md:43` lists the
   interrupt-to-alarm translation with *"no catalog element"*. **Unopened, and
   it holds no arc file.**
8. **The model defines reset, boot and privilege.** Observed by a stated reset
   state, a stated first instruction, a stated point at which the register root
   is established, and a program reaching a privileged instruction outside its
   grant being refused. The register root itself is [[goals/ownership-and-trust]]
   condition 7, held by `ownership-and-trust/O14` on
   [[arcs/ownership-and-trust-arc]] (`docs/arcs/ownership-and-trust-arc.md:67`),
   build-deferred. The reset, boot and privilege half is unopened and holds no
   arc file.
9. **The model states what concurrent access means.** Observed by a memory model
   under which two cores sharing one store have defined outcomes, checked on a
   named litmus corpus. Today the store is one threaded value
   (`lib/lowering/tal/eval.chiral:3-5`, `:29`). **Unopened, and it holds no arc
   file.**
10. **The direct translation simulates against the golden model.** A hardware
    description rendered from condition 3's step machine, by hand or by a
    chirality backend, which the relay leaves open
    (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:93`). Observed by a
    cycle-by-cycle simulation agreeing with the golden model over a named
    corpus, and by a mutant in the description that the simulation convicts. It
    needs no hardware (`:77-80`). **Unopened, and it holds no arc file.**
11. **An optimized core is held by a differential gate.** Observed by a
    pipelined design agreeing with the golden model on every input of a named
    corpus, and by a mutant core the gate convicts, in the pattern
    `crypto-primitives/K15` states (`docs/arcs/crypto-primitives-arc.md:216`).
    **Unopened, and it holds no arc file.**
12. **The silicon enforces the rules with no software check in the path.**
    Observed on an FPGA or a fabricated part: a copy of a linear-tagged word
    traps, a crossing without its capability traps, a dropped cell reads zero
    with no zeroing write in the compiled code, a B access outside its bounds
    traps, a sealed compartment reads only through its key, and a grade counter
    stops a program at its declared budget. The bounds half is
    [[goals/ownership-and-trust]] condition 8
    (`docs/goals/ownership-and-trust.md:73-78`), held by
    `ownership-and-trust/O11` and `E63` on [[arcs/ownership-and-trust-arc]]
    (`docs/arcs/ownership-and-trust-arc.md:64`), build-deferred. The rest is
    unopened and holds no arc file.

## Arcs

No arc names this goal in its goal field, so `ledger-lint` check V reads it as a
goal with no arc until one does. The conditions it shares sit on three standing
arcs:

- [[arcs/enforcement-arc]], conditions 1 and 2. Its goal field names
  [[goals/enforcement]].
- [[arcs/independent-judgment-arc]], condition 2's cross-check. Its goal field
  names [[goals/independent-judgment]].
- [[arcs/ownership-and-trust-arc]], the register root in condition 8 and the
  bounds half of condition 12. Its goal field names [[goals/ownership-and-trust]],
  and [[decisions/decision-scope]] defers its build.

Conditions 3 to 7 and 9 to 11, and the other halves of 8 and 12, hold no arc
file.

This section carries no element rows and no roster.

## State

Dated 2026-10-01.

- **Nothing of the machine exists.** The tree tracks no hardware description
  file (`git ls-files` over `.v`, `.sv`, `.vhd` and `.vhdl` returns zero), and no
  simulation and no FPGA gate.
- **The typed assembly layer is SEEDED.** [[status-ledger]] files the tal floor
  under SEEDED (`docs/definitions/status-ledger.md:196`, `:202`), moved from
  IMPLEMENTED the same day. The checker is gated on its own fixtures by
  `tools/test/tal-check.sh`, `21 ok, 0 FAIL`, which no phase dispatches, and
  nothing imports `lib/lowering/tal/eval.chiral`
  (`docs/definitions/status-ledger.md:202`). Floor agreement of
  the arithmetic prims was demoted from ENFORCED the same day, because the
  reference machine is reached by nothing and its comparisons answer 0
  (`docs/definitions/status-ledger.md:204`).
- **The shipping compile runs the erased IR.** The x86-64 emitter consumes
  `TInstr` (defined at `lib/lowering/tal/ir.chiral:19`), and the typed
  IR joins it by erasure (`lib/lowering/tal/ssa.chiral:9-13`). The typed form that carries the
  rules a machine would enforce reaches no shipping path.
- **Software zeroing is partial.** `nb-pool-zero` zero-fills a pool before
  `munmap`, at ENFORCED through `pool-close`
  (`docs/arcs/custody-executes-arc.md:61`). The fresh-cell zero contract at
  `lib/lowering/x64/mach.chiral:649-655` names a pin that was cut, so nothing
  reddens if a fresh payload reads stale
  (`docs/arcs/memory-discipline-arc.md:109`).
- **The grade factors are ruled and partly reopened.** Six were ruled
  2026-10-01, and M1 reopened the fixed width the same evening
  (`docs/decisions/decision-grade-factors.md:11-20`).
- **The CHERI floor is a design.** `E63` reads *"docs-only,
  hardware-dependent; out of the CPU/RAM-only sandbox"*
  (`docs/elements/catalog.md:205`).

## Honest limits

- **Nothing of the silicon exists.** Conditions 3 to 12 are unbuilt, and
  conditions 1 and 2 are open rows on another goal's arc. The goal states a
  destination and the path to it.
- **The typed assembly layer lacks six pieces before either translation**: a
  binary encoding, crossings in the model, tags in the semantics, interrupts and
  alarms, privilege and boot, and a memory model
  (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:69-76`). This run measured a
  seventh, the step machine, which the relay's description of `eval.chiral`
  assumes and the file lacks (`lib/lowering/tal/eval.chiral:111-144`).
- **The golden model is wrong today on comparisons.** `eval-prim` answers 0 for
  `=i`, `<i` and `<=i` (`lib/lowering/tal/eval.chiral:86-95`). A machine held to
  this model would be held to a defect until `enforcement/N35` lands.
- **`E63` is SPEC-tier and docs-only** (`.planning/RUNG-2-MAP.md:66`,
  `docs/elements/catalog.md:205`). Its row is blocked by *"no CHERI hardware in
  the CPU-only sandbox, which outlives the track deferral"*
  (`docs/arcs/ownership-and-trust-arc.md:64`). CHERI's own design is pinned since
  `5b7ba94` in [[records/findings]] FD-71, which places CHERI among nine
  capability models as *"a tagged fat pointer: address, bounds, permissions,
  object type"* (`records/findings.md:2678`).
- **No FPGA step is scheduled.** The author is deferring hardware
  (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:86`), and every step through
  simulation needs none (`:77-80`). Condition 12 waits on that.
- **History limits how the claim may be read.** The relay records that machines
  interpreting a high-level language directly, the Lisp machines and the Java
  bytecode processors, lost to RISC cores running compiled code, and that the
  designs that lasted put simple instructions beside tags
  (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:46-48`). The relay pins no source
  for it and `records/findings.md` holds no row for it. So the claim reads as a
  machine at the typed assembly level with tags beside its instructions. It
  carries no evidence that such a machine performs well. Its speed is
  unmeasured, and the direct translation is slow by the relay's own account
  (`:59`).
- **The golden-model seat is contested.** E71's provisional spec-as-golden
  ruling (`lib/lowering/tal/spec.chiral:9-11`) and the relay's executor-as-golden
  reading (`.planning/CHIRALITY-MACHINE-DISCUSSION.md:20`, the golden-model row) disagree on what sits
  at the top. The shape condition above states both.
- **The relay holds two readings of what the silicon checks.** `:37` makes the
  silicon tag one of *"three independent enforcements of one rule"*, beside the
  type and the crypto witness. `:45-47` lets the silicon *"enforce only what
  cannot be proven ahead of time"*. The first re-checks what the type proved and
  the second leaves it to the load step. Which governs the hardware's cost is
  unruled.
- **Half the hardware rules sit on a build-deferred track.** The register root,
  the CHERI floor and the secure datum model are the ownership-and-trust track
  (`docs/decisions/decision-scope.md:32-34`), and its build is deferred
  (`:36-37`). Conditions 8 and 12 overlap it. Whether this goal moves any of
  that build into current work is the author's call. Planning it is open
  (`docs/decisions/decision-scope.md:52-67`).
- **The covert channels stay open.** `PRINCIPLES.md:107-110` names timing, cache
  and speculation as effects with no port. No condition here closes them, and a
  machine designed in the tree is where a later condition could.

## State, 2026-10-02

[[arcs/chirality-machine-arc]] holds rows `CM1` to `CM23`. Its two author forks
are registered (`records/author-calls.md:601`, `:602`). The no-root rulings at
`:599` and `:604` to `:606` reach `CM9` and `CM15` through `.planning/ROOT-AUDIT.md`.
Nothing is built and no hardware simulator is installed in this sandbox.
