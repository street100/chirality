---
node: arc-emitted-speed
layer: navigation
related: [arcs/README, goals/emitted-speed, arcs/memory-discipline-arc, arcs/crypto-primitives-arc, benchmarks/crypto-kernel-allocation, benchmarks/OPT-CANDIDATES-2026-09, benchmarks/OPTIMIZATIONS-TODO, implementation/optimizer-inventory, banks/INDEX, banks/memory, banks/erasure, working-discipline, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-07
---

# Arc: what the emitted code costs

- goals: [[goals/emitted-speed]], condition 2: "**Building a product stops
  forcing an allocation.**", condition 1: "**The shipping compiler carries a
  cost figure against a control outside the tree.**" and condition 6: "**Every
  operation the machine offers is named or refused, and every name the `Op` sum
  carries reaches the surface.**"
- reserved element block: **none**. Rows carry arc-local ids `X1` and up per
  [[decisions/decision-work-ids]], where `X` is the emitted artifact's cost.
  The letter is free tree-wide: the twenty-four standing arcs spell `A`, `B`,
  `BA`, `C`, `D`, `E`, `F`, `G`, `H`, `J`, `K`, `M`, `N`, `O`, `P`, `Q`, `S`,
  `T`, `V` and `W`. A band is advisory and an arc without one mints the next
  free number tree-wide.
- build-state authority: [[status-ledger]]

Opened 2026-09-08 on a goal stated the same day. Five artifacts committed on
2026-09-07 and 2026-09-08 are the evidence this arc rests on:
[[implementation/optimizer-inventory]] (`43c7fab`, what the compiler already
does), [[benchmarks/crypto-kernel-allocation]] (`ea31370`, what one kernel
costs), [[benchmarks/OPT-CANDIDATES-2026-09]] (`6188eaa`, 221 candidates, and
`8a865cf`, their typeability), and [[goals/emitted-speed]] itself (`30fec84`).

**Amended 2026-09-08 to take condition 6 as well.** The arc excluded that
condition when it opened, on a reading of `C33` that a measurement of the
backend taken the same day voids. §"Why this roster is nine rows and not 221"
carries the measurement and what it corrected.

**Amended 2026-09-24 to roster the inlining pass.** This compiler inlines
nothing, and the absence is measured from three directions.
`docs/arcs/parts/crypto-primitives-K2.md:132-135` disassembles a five-step
Keccak round and reads "`call 0x408726`, `call 0x408485`, `call 0x40835c`,
`call 0x4080b2` and a tail `jmp 0x407f64`: the four calls and the tail jump are
the five step mappings, standing in the machine code exactly as they stand in
the source. **There is no inlining pass in the lowering.**"
`records/findings.md` `FD-49` prices a step boundary that survives to runtime at
**5.43x** against **1.14x** when `gcc -O3` inlines the same factoring, over nine
builds of Keccak-f[1600] on one host. And `records/findings.md` `FD-51`,
2026-09-24, surveys eight shipped inliners and reports what the decision is made
of. **No roster row in this tree owned that work before today.** Rows `X10` to
`X12` and requirement 7 carry it, at **12 rows and 7 requirements**.

## Why this arc exists

Condition 2 is measured and refuted today. Ten double rounds of ChaCha20
allocate **4,560 B in 90 arena cells per 64-byte block**, the whole block
function allocates **5,776 B**, and the same ARX arithmetic carrying its four
lanes as parameters allocates **zero** and runs **3.1 to 3.4x faster** at quiet
load ([[benchmarks/crypto-kernel-allocation]], 2026-09-07, self-hosted,
`bin/chirality-bin` sha256 prefix `7d971a30c0bfda52fc2d952b`). What it takes to
hold is a change of representation. `is-enum`
(`lib/lowering/tal/erase.chiral:75`) boxes any fielded constructor, `ti-cona`
(`lib/lowering/tal/ir.chiral:23`) is the only way to write a cell's fields and
always allocates, and `ti-ret` (`:43`) carries one `src`, so a four-field value
returned from a function has one slot to travel in and a cell is the only thing
that fits.

Condition 1 is unmeasurable today for a different reason. Every `gcc` ratio in
this tree was taken on `scaffold/chirality/native.py`, and `scaffold/` is absent
from this tree ([[implementation/optimizer-inventory]] §3 and §4). What it takes
to hold is one measurement: a control outside this tree, run against the
shipping binary, written down with its host block, its date and the backend
behind it. ⚑ **The ratio that figure should reach is OWED**, and this arc
invents none. [[goals/emitted-speed]] states why in its own Honest limits, and
requirement 3 below carries the gap instead of a number.

Condition 6 is unobserved by any instrument this tree runs. Three sets carry it.
The `Op` sum (`lib/prelude/prelude.chiral:36-39`) declares fifteen constructors,
the extern block (`:59-72`) binds fourteen, and `op-bytes`
(`lib/lowering/x64/mach.chiral:355-391`) encodes fifteen. `op-mulhi` is the one
difference, and the difference is worse than a missing name. `:377` reaches it
through `x-imul-rcx-1op` (`:321`, `48 F7 E9`), the one-operand **signed**
`imul`, and a grep for the unsigned `F7 /4` form over `lib/lowering/x64/`
returns nothing. The backend therefore holds a signed high-word multiply and
reaches no unsigned one, and the two answers differ whenever either operand's
top bit is set. What it takes to hold is a shape for the widening multiply, a
name for the rotate the measured kernel spends four operations emulating, and a
check that keeps the three sets agreeing once both land.

**The boundary against [[arcs/memory-discipline-arc]].** That arc's `M3`
(`E83`, alloc-reuse) and `M4` (`E84`, alloc-dps) attack the same cells under
[[goals/local-ai]] condition 1, against its requirement 1, whose observable is
peak RSS on the default-scope projection. **The line is the `Alloc` seam.**
`E81` gave allocation a policy dimension over the `Mach` record, and
`emit-instr`'s `ti-cona` arm calls `alo-cell` on whichever policy is bound
(`lib/lowering/mach/emit-core.chiral:151`). A policy decides how a cell is
obtained: reuse writes over one that exists, destination-passing has the caller
supply it. Every policy still emits an allocation site, still stores a tag,
still reads the fields back out. **This arc changes whether `ti-cona` is emitted
at all**, which is decided above that seam by `is-enum` and by the return form.
So `memory-discipline` owns residency and this arc owns construction, and
neither is reachable from the other's rows. ⚑ **If `M3` lands first the two
measurements interact.** A reused cell bumps nothing, so the `sD` delta would
fall without reaching zero, and requirement 1's second observable is what keeps
the halves apart: the ELF site count, which no allocation policy moves.

## What the tree already holds

Measured 2026-09-08 against the artifacts above. Two banks carry the concepts
this arc touches. [[banks/memory]] holds the arena as shard 1 and
space-as-a-grade as shard 8, `E38`, settled on paper with nothing consuming it.
[[banks/erasure]] holds representation-shape erasure as shard E and the uniform
erased word as shard F, both built. **Neither bank holds a shard for an unboxed
product**, which is the gap this arc opens on. A grep of every bank
[[banks/INDEX]] lists for `op-mulhi`, for the `Op` sum and for the primitive set
returns nothing, so **the machine's operation set holds no shard either** and
condition 6 opens on a second absence.

| group | what exists today | where | rung |
|---|---|---|---|
| representation | `is-enum`: every constructor nullary gives an immediate tag, and any fielded constructor boxes the whole type. `Q4` and `St` are both single-constructor | `lib/lowering/tal/erase.chiral:75`, against `lib/crypto/chacha.chiral:42-45,48` | IMPLEMENTED |
| representation | `ti-cona`, the only way to write a cell's fields | `lib/lowering/tal/ir.chiral:23` | IMPLEMENTED |
| representation | the allocation itself: `emit-instr`'s `ti-cona` arm calls `alo-cell` on the bound `Alloc`, and `x-galo` sizes the cell `8 * (1 + fields)`, so a `Q4` is 40 B and an `St` is 136 B | `lib/lowering/mach/emit-core.chiral:151`, `lib/lowering/x64/mach.chiral:515,517` | IMPLEMENTED |
| representation | `tt-word`, the uniform erased word, representation-compatible with every one-word type | `lib/lowering/tal/ssa.chiral:21-22`, matched by `tal-ty=?` at `lib/lowering/tal/check.chiral:68-70` | built, [[banks/erasure]] shard F |
| boundary | the single-slot return: `ti-ret` carries one `src` and `TalSig` one `ret` | `lib/lowering/tal/ir.chiral:43`, `lib/lowering/tal/ssa.chiral:44` | IMPLEMENTED |
| boundary | the hand-written proof that the same arithmetic allocates nothing when the four lanes travel as parameters across a self tail call: `sB`, `qround`'s body verbatim, 0 B over 8,000,000 quarter rounds | `tools/bench/crypto-kernel.sh`, against `lib/crypto/chacha.chiral:50-56` | measured 2026-09-07 |
| operations | the `Op` sum: sixteen constructors, closed, matched exhaustively by every consumer, and every one a scalar 64-bit operation. It was fifteen until `E189` added `op-mulhu` on 2026-09-08 | `lib/prelude/prelude.chiral:36-39` | IMPLEMENTED |
| operations | the extern block, binding all sixteen at the surface. It bound fourteen of fifteen until `E189` added `mulhi` and `mulhu` on 2026-09-08, closing the one difference requirement 5's three-set gate was written against | `lib/prelude/prelude.chiral:59-74` | IMPLEMENTED |
| operations | everything below the surface already accepting `mulhi`: `op-name` gives the string, `op-parse` takes it back, `op-bytes` encodes it, the immediate form dispatches it, and `x64-clobbers` has its entry | `lib/prelude/prelude.chiral:49`, `lib/lowering/tal/erase.chiral:100`, `lib/lowering/x64/mach.chiral:377,1033,1455` | IMPLEMENTED |
| operations | what `op-mulhi` actually emits: `x-imul-rcx-1op`, the bytes `48 F7 E9`, the one-operand **signed** `imul`. `E189` added the unsigned half beside it on 2026-09-08, `x-mul-rcx-1op` at `lib/lowering/x64/mach.chiral:323` emitting `48 F7 E1` | `lib/lowering/x64/mach.chiral:321`, commented at `:313` as the optimizer's magic-division prim | IMPLEMENTED, and `C17`'s demand is now served by `op-mulhu` |
| operations | the rotate as four operations: `rotl32` is `(band (bor (shl x n) (shr x (- 32 n))) M32)`, rotating at 32 bits inside a 64-bit lane, and `qround` is `4 x (add32=2, bxor=1, rotl32=4)` = 28 ops | `lib/crypto/chacha.chiral:24-25`, counted at [[benchmarks/crypto-kernel-allocation]] §3 | measured 2026-09-07 |
| operations | the one built consumer that routed around the gap: Poly1305 sizes its limbs at 26 bits so signed `I64` holds every intermediate and the comment records "no mulhi" as the consequence | `lib/crypto/poly1305.chiral:11-14`, five 26-bit limbs at `:45-57` | built, gated |
| operations | `ti-prim` binary, so a unary operation has no erased representation and `erase-prim` refuses any `Op` without exactly two operands. A rotate is binary and wants none of that, which is why `B6` sits under `C3` to `C6` and under neither of this arc's operation rows | `lib/lowering/tal/ir.chiral:21`, refused at `lib/lowering/tal/erase.chiral:153-157` | IMPLEMENTED |
| pass | `fold`, the one transformation above the erasure seam and the only member of `opt-tfns`. It reads no type fact | `fold` in `lib/lowering/upper/optimize.chiral`, wired at `opt-tfns` in `lib/lowering/compile-back.chiral` | IMPLEMENTED |
| pass | the certificate seam left the shipping path today. `re-check` and the `Checked` sum moved out of `lib/lowering/upper/optimize.chiral` by the author's `PRB-70` ruling of 2026-09-08, and `opt-tfns` adopts `(fold t)` with no verdict to consult | `opt-tfns` in `lib/lowering/compile-back.chiral`, committed at `b613a8f` | IMPLEMENTED, and changed today. See the resume state |
| pass | `ck-fn` judging every TFn the shipping compiler emits, from outside the compiler closure | `lib/lowering/tal/check.chiral:290`, run by `prog/optimizer-census.prog` | built, run by hand |
| pass | `specialize-singletons`, the one monomorphizer in the tree | `lib/lowering/upper/specialize-singleton.chiral:229` | IMPLEMENTED |
| pass | `specialize-raw` and the `rmap-*` SSA renamer, the pregen primitive | `lib/lowering/upper/optimize.chiral` | written, reached by nothing |
| pass | **no inlining pass anywhere in the lowering**, established by disassembly rather than by grep: a five-step Keccak round emits four `call`s and a tail `jmp`, one boundary per step, standing in the machine code as the steps stand in the source | `docs/arcs/parts/crypto-primitives-K2.md:132-135`, over `bin/chirality compile` and `objdump -D` | measured 2026-09-23 |
| pass | `specialize` itself, partial evaluation over the typed tal IR, meaning-preserving, returning a plain `TFn`. Its module has been imported since 2026-09-05 and `opt-tfns` calls `(fold t)` alone, so the pass is reached by nothing | `lib/lowering/upper/optimize.chiral:264-265` against `lib/lowering/compile-back.chiral:247-250`, recorded at `docs/definitions/status-ledger.md:177` | built and unadopted |
| pass | the nearest thing to an occurrence count, and it counts nothing: `uses-instr` accumulates a **list of live registers** and `droppable?` asks `(not (imem dst used))`, which is membership. `dead`'s liveness fixpoint therefore answers "used at all" and never "used once" | `lib/lowering/upper/optimize.chiral:144,155,167` | IMPLEMENTED, and it is a set rather than a count |
| pass | the graded arithmetic an inline would have to preserve, already built and already run on every derivation: `uscale` maps `qmul q` across a usage vector, which is the `q · Γ` scaling the graded substitution lemma accounts a substituted binder's uses with (`records/findings.md` `FD-51` §4) | `lib/typing/qtt.chiral:65-69` | IMPLEMENTED |
| grading | the `dead` exclusion: wired whole the compiler miscompiles itself at `293 passed, 98 failed`, `fold` alone grades `42 passed, 0 failed` and `dead` alone `33 passed, 9 failed`. The measurement was taken by editing the pipeline | the header comment above `opt-tfns`, `lib/lowering/compile-back.chiral` | recorded measurement |
| grading | `tools/test/opt-census.sh` over `prog/optimizer-census.prog`: four rows and four mutants since `38ecdba`, pinning `defs=1518 skipped=10` and `tfns=1548 ok=1517 err=31`. Two rows and two mutants asserted a wiring that was cut the same day | `tools/test/opt-census.sh` | built, unregistered. It takes no phase number and is run by hand |
| grading | three emit entry points, one reached | `lib/lowering/x64/emit.chiral:8,11,14` | `emit` live, `emit-truthful` and `emit-param` built with no caller |
| control | `tools/bench/crypto-kernel.sh`, four modes, over `heap-allocated`, which reads `heapptr - heapbase` and is exact for total bytes ever allocated | `tools/bench/crypto-kernel.sh`, `lib/ports/process.port:36` | built 2026-09-07 |
| control | the harness behind every `gcc` ratio this tree quotes | `scaffold/bench/`, absent | evicted with the Python backend |
| control | the memory machine: every virtual register in a stack slot, `slotd` and `frame` arithmetic, and no register allocator | `lib/lowering/x64/mach.chiral:7-9,45,53` | IMPLEMENTED, and it is why a de-boxed product's fields land in slots |

Two absences hold the same weight as the rows above. There is **no wall-clock or
instruction-count instrument inside `tools/test/run-tests.sh`**, whose wall clock
is printed and sets no bar under the 2026-09-01 ruling at
`docs/benchmarks/README.md:29`. And `perf_event_open` is unavailable in this
microVM, which [[benchmarks/OPT-CANDIDATES-2026-09]] carries as `B13`, the one
category-C floor on its list that binds.

## What is missing, and its structure

Six groups, in dependency order.

| group | owns |
|---|---|
| `representation` | whether a single-constructor product is a cell, and where its fields live when it is not |
| `boundary` | how such a product crosses a call, given one return slot, and how many words a tail call carries before it stops being one |
| `operations` | which of the machine's operations the language names, what shape a name takes when the machine's answer does not fit one slot, and what keeps the three in-tree sets agreeing |
| `pass` | the transformation that removes the construction, the transformation that removes the call boundary, which written transformation is adopted at all, and where each sits against the erasure seam |
| `grading` | one transformation measured alone against the self-hosting fixpoint |
| `control` | a figure against something outside this tree, and the residual inside it |

### The edges that run against the order

Six were drawn and five stand, and an ordering with no back-edges reads as a schedule.

- **`grading` runs backward into `pass`.** `dead` is compiled into the shipping
  binary and left out of `opt-tfns` because wiring it whole makes the compiler
  miscompile itself, and that measurement was taken by editing the pipeline.
  A new transformation with no switch repeats the same session. The switch is a
  precondition for shipping the pass, and the group order puts it last.
- **`control` runs backward into every other group.** The outside-control figure
  has to be taken **before** the pass lands. Taken afterward it is one number
  spanning two changes and neither half can be read out of it. `X5` is therefore
  last in the dependency order and first in time.
- **`boundary` runs backward into `representation`.** The return form decides
  whether a transparent product is representable at all, so `X2` constrains `X1`
  instead of following it.
- **`operations` runs backward into `boundary`.** `C38` wants one operation
  defining two slots and names `B15`, the single-slot return, as what it depends
  on. `X2` is the row that decides what a function may return. So `X7` cannot
  settle before `X2` has answered, and the two rows are settling one thing from
  opposite ends. That edge is why condition 6 sits in this arc. `X14` rides the same edge: a `Pool` read returning two words is a revisit of `X2` question 8 (`docs/arcs/parts/emitted-speed-X2.md:391`).
- **`pass` runs backward into `boundary`, the edge the 2026-09-24 amendment
  added. ⚑ It does not stand.** It read `X11` as reaching requirement 1's
  observable without `X2`, since an inlined callee returns nothing, and cited
  `sB`'s 0 B over 8,000,000 quarter rounds as that shape. Measured 2026-11-07
  by `X3`'s design (`docs/arcs/parts/emitted-speed-X3.md:447-456`): `qround`
  has eight call sites (`lib/crypto/chacha.chiral:87-94`), so a called-once
  rule leaves all 80 `Q4` cells a block; `dround` has one, and inlined into
  `rounds` its `St` still crosses `rounds`'s self tail call every iteration;
  and `sB` carries the four lanes as parameters across a self tail call, which
  is `X3`'s argument flattening and no inline. So `X11` serves requirements 2
  and 7, and requirement 1 is reached by `X3` over `X2`, with `X13` for `St`.
- **`X12` runs backward into `X11`.** `FD-51` §2 finds that seven of eight
  surveyed inliners fire unconditionally on a binding used once, and §4 finds
  that a declared quantity **is** that count, stated rather than inferred. So a
  ruling that the inliner reads `Qty` would replace the occurrence counter
  `X11` builds, and a ruling that it does not leaves the counter standing. The
  decision is downstream of the pass in dependency order and upstream of it in
  cost, and §7 of `FD-51` says no published source describes an inliner that
  reads a declared quantity, so nothing outside settles which way it goes.

### Why this roster is nine rows and not 221

[[benchmarks/OPT-CANDIDATES-2026-09]] lists 221 candidates over seven pinned
catalogues and says in its own closing section that it ranks nothing, estimates
nothing and orders nothing, with a triage and an evaluation stage standing
between it and any scheduled work. This arc **selects from that list**, and the
selection rule is [[working-discipline]]'s: a row is scheduled iff building it
requires choosing between shapes the codebase does not already settle.

Two examples mark the line. `C13`, an unsigned less-than, settles nothing: the
sum already carries the signed `op-lti` with its encoding at
`lib/lowering/x64/mach.chiral:373`, so the unsigned row copies a shape the tree
has into a new constructor and edits the four places bucket C's own preamble
names. That is a finishing job and it is consumed as ordinary work. `B3`, a
location vocabulary, is genuine design: it decides whether the IR can name a
place other than a slot, and nothing in the tree settles it.

⚑ **This arc used `C33` as the finishing-job example when it opened, and that
reading was measured wrong.** It said a surface binding for `mulhi` was one
`extern` the surface never got, because everything below the surface already
accepts the string. Measured 2026-09-08: `x-imul-rcx-1op`
(`lib/lowering/x64/mach.chiral:321`) is the bytes `48 F7 E9`, the one-operand
**signed** `imul`, `:377` is where `op-mulhi` reaches it, and grep finds no
unsigned `F7 /4` form anywhere under `lib/lowering/x64/`. Binding what is there
therefore ships a primitive whose high word differs from the unsigned one
whenever either operand's top bit is set, and the unsigned high word is what
`C17` asks for. `C33` requires choosing between shapes the codebase does not
settle, so on this arc's own test it is a roster row. It is `X7`, and the
exclusion of bucket C that rested on the old reading is void.

Three families the candidate list holds are deliberately **out of this arc**.
`B4`'s wider family beyond the measured cells, the Bytes-path tail (`C27`,
`C28`, `D11`, the 944 B of `pack-u32` and `bcat` in `chacha-block`) and the
whole enabler table serve condition 3, which stays unopened. `C27` and `C28`
are bucket C rows, so requirement 6 below counts them as scheduled by name
under a condition this arc does not take. That disposes of them and leaves them
unnamed.
⚑ **`rd-packed` wants a change nobody had recorded.**
[[benchmarks/OPTIMIZATIONS-TODO]] names it the campaign's resumption entry point
with its certificate format ratified and zero code written, and the inventory
establishes that the IR has no location vocabulary, so `B19` depends on `B3`.
That belongs to condition 3 and is written here so the arc that opens it starts
from the dependency instead of rediscovering it.

## REQUIREMENTS

1. **The round subject allocates nothing.** Observed:
   `tools/bench/crypto-kernel.sh alloc` reporting a **zero delta** for `sD`'s ten
   double rounds, against the 4,560 B per 64-byte block measured 2026-09-07
   ([[benchmarks/crypto-kernel-allocation]] §1a), **and**
   `tools/bench/crypto-kernel.sh sites` finding the block subject's 40-byte allocation site count equal to that of the same closure without `crypto/chacha`, which is `Q4`'s one site gone.
   ⚑ This read "no 40-byte `Q4` allocation site ... where it counted one on that date". The instrument reads a cell's size and not its type, and on 2026-11-07 it counted seven 40 B sites on `bin/chirality-bin` sha256 prefix `de80e2bae70342274f25b6ec`, six of them from the `prelude`, `stdio` and `process` closure (`docs/arcs/parts/emitted-speed-X3.md:79-87`). The second
   half is what distinguishes this from a residency change.
2. **Every transformation this arc adds is graded alone before it ships, and the
   compiler still reproduces itself.** Observed: a grade for the pass by itself
   in the form the header above `opt-tfns` already carries for `dead` and
   `fold`, taken without editing the pipeline; `tools/test/run-tests.sh` green;
   `tools/test/opt-census.sh` re-pinned; and the BUILD RULE's fixpoint
   converging by `C4`.
3. **The shipping compiler carries a figure against a control outside this
   tree.** Observed: one doc under `docs/benchmarks/` whose figures name
   `bin/chirality-bin` by sha256, carry a host block and a date, name the
   backend behind them, and quote a band against a named outside control.
   ⚑ **The ratio it should reach is OWED and this requirement states none.** The
   2026-08-02 band measured a backend absent from this tree, so it is a record
   of something else and sets no target.
4. **What the change bought is measured on this tree's own terms.** Observed: a
   dated baseline from `E282`'s trace mode taken before `E264`, `E265` or `E266` promotes, and a dated re-run of `tools/bench/crypto-kernel.sh` on the same host block after them, `E266`'s included because its SPEC carries no trace run, with
   the residual attributed, the arena bytes per block split into cells (`x-galo`) against byte cells (`x-gbnw`) beside the counter's one sum,
   and the stack-slot traffic the de-boxed lanes take. Both are named
   in [[benchmarks/crypto-kernel-allocation]] under "What this does not
   establish", and the memory machine puts every virtual register in a slot, so
   removing a cell moves cost somewhere nothing counts today. ⚑ This read "the counter separating `x-alo` traffic from `x-galo` traffic". `lib/lowering/x64/emit.chiral:9-15` binds `alloc-growing` at every entry, so `x-alo` has zero sites in a shipped subject and in `bin/chirality-bin` sha256 prefix `17a6769dc042e467f5fc6345`, and that split reads a zero by construction; `sA` splits 4,832 B of cells from 944 B of byte cells (`docs/arcs/parts/emitted-speed-X6.md` §2 P2, P3).
5. **The three in-tree operation sets agree, and a gate checks the agreement.**
   Observed: one check over the `Op` sum (`lib/prelude/prelude.chiral:36-39`),
   the extern block (`:59-72`) and `op-bytes`
   (`lib/lowering/x64/mach.chiral:355-391`) that fails when they disagree
   constructor for constructor, registered in `tools/test/run-tests.sh` under a
   phase number so it runs without anyone remembering to run it. ⚑ It no longer
   fails today: the `op-mulhi` difference the three sets held is spent (measured
   2026-11-07 by the `X9` design, `docs/arcs/parts/emitted-speed-X9.md` §2), and a check
   that cannot fail on the difference already present measures nothing.
6. **The operations the measured workload asks for carry a name a program can
   write, and every other bucket C row carries a disposition.** Observed in two
   halves. First, a rotate and a widening multiply reachable from surface
   source, and `qround` re-counted against the 28 operations
   [[benchmarks/crypto-kernel-allocation]] §3 records, with the residue against
   the 12 [[goals/emitted-speed]] condition 6 computes attributed to the 32-bit
   lane `C32` names, which this arc does not schedule. Second, every one of the
   38 bucket C rows reading as a named operation, as a row scheduled by name
   under another condition, or as a refusal citing the baseline.
   ⚑ **The baseline is OWED and this requirement invents none.** `C10` and `C11`
   record BMI2 availability as a target question this tree has not asked and
   `C34` records that no document states what a shift by 64 or more means, so a
   refusal has nothing to cite until `docs/decisions/` names the instruction set
   the emitted code may assume.
7. **A transformation this tree has already written, or one every surveyed
   compiler ships, reaches the shipping path, and what it did to the emitted
   code is read out of the emitted code.** Observed in two halves. First,
   the shipping path running something besides `fold`, where
   `lib/lowering/compile-back.chiral:251-254` reads `(cons (fold t) (opt-tfns r))`
   today, carrying the per-pass grade requirement 2 demands. Second, the
   five-step probe of `docs/arcs/parts/crypto-primitives-K2.md:119-135`
   re-disassembled and emitting fewer `call`s to pool functions than the source has step mappings (a cell allocation's call to its runtime routine not counted, `docs/arcs/parts/emitted-speed-X11.md`),
   against the four `call`s and one tail `jmp` measured there on 2026-09-23.
   ⚑ **Whether the result is fast enough is unanswerable here, and this
   requirement states no ratio.** Both thresholds a figure would be compared
   against are open author calls, `unreviewed` in `records/author-calls.md`:
   **The target ratio [[goals/emitted-speed]] condition 1 is held to**, and
   **The budget [[goals/emitted-speed]] condition 4 holds a shipped native tool
   to**. `records/findings.md` `FD-49`'s 5.43x and 1.14x are the nearest figures
   the tree holds, and they are `gcc` over C source on another host, so they
   price the absence and set no bar for this tree. A row under this
   requirement produces a measurement and cannot say whether it passed.
8. **A product off the round subject stops costing a cell where its measured consumer meets it.** Observed in two halves. First, `X1`'s probe `w1` (`docs/arcs/parts/emitted-speed-X1.md:121-134`) re-run with a `(List W)` of a one-field type allocating what the same list over `I64` allocates, against 40,008 B and 24,008 B for 1,000 elements on 2026-11-07, and a one-field value through `$apply` at 0 B, against 16,000 B. Second, `tools/bench/neuron-loop.sh alloc`'s `read` subject on `Pool` without its 24 B `PoolReadR` result cell, of the 40 B per read [[benchmarks/neuron-loop-allocation]] §1 measures. It serves [[goals/emitted-speed]] condition 2 directly. Requirement 1 counts the round subject alone, and `X1`'s design narrowed that row to the one-field type, with products of two fields or more left to `X3`; the narrowed row moves none of requirement 1's figures (`docs/arcs/parts/emitted-speed-X1.md:288-297`, `:314-320`); `PoolReadR` is off the ChaCha path too.
## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `emitted-speed/X1` | the transparent single-constructor product: whether a one-constructor data type is a cell at all, what `is-enum` (`lib/lowering/tal/erase.chiral:75`) decides in place of boxing every fielded constructor, and what carries the fields when the value stays unboxed. **Built `E265` on `da685004`, 2026-11-09:** Phase 90 (`tools/test/transparent.sh`, judge `prog/gate-transparent.chiral`) reads `transparent: 42 passed, 0 failed` on `bin/chirality-bin` `c455d4ad…`, 2,060,664 B, the BUILD RULE agreeing at `C2 == C3`: `w1`'s `listW` at 24,008 B equal to `listI64` (40,008 before), `closure` at 0 B (16,000 before), a chain of two at 24,008 B (56,008 before), and ten mutants each on its pinned red set; the self-compile's `heap-allocated` 575,065,576 B before and 569,595,984 B after; `records/emitted-speed-arc.md` ES-11 records the measurement | representation | decision | new | 8 | built | `E265` |
| `emitted-speed/X2` | a product crossing a call with no cell: the multi-value return against a worker-wrapper that keeps the product inside one function, given that `ti-ret` carries one `src` and `TalSig` one `ret`. **Built `E263` on `4ba0f62d`, 2026-11-09:** Phase 65 (`tools/test/n-ary-return.sh`, judge `prog/gate-n-ary-return.chiral`) reads `n-ary-return: 36 passed, 0 failed` on `bin/chirality-bin` `a2fe716b…`, 2,085,240 B, the BUILD RULE agreeing at `C1 == C2` at both promotions: a two-field result crossing a call costs 24,000,000 B over 1M calls as a cell and 0 B as `ti-calln`/`ti-retn` with the sum exact, nine results come back through `rdx`, `rdi`, `rsi`, `rcx`, `r8`, `r9` and the zone, a nine-result `ti-calln`/`ti-retn` tail call runs 1M iterations under an 8 MB stack, the arity judge refuses each miscounted call at emit, and eleven mutants each read their pinned red set; nothing produces the form yet (`X3`), so the ChaCha20 block traces the same, 57,177 instructions and 30,862 slot moves; `records/emitted-speed-arc.md` ES-13 records the measurement | boundary | primitive | new | 1 | built | `E263` |
| `emitted-speed/X3` | the transformation itself: which of scalar replacement, constructed-product-result and argument flattening this is, whether they are one candidate or four, and whether it sits above the erasure seam where `fold` is the only pass today | pass | law | new | 1, 2 | specced | `E264` |
| `emitted-speed/X4` | the per-pass switch: one transformation turned on alone and graded against the self-hosting fixpoint without editing the pipeline, which is how `dead`'s `33 passed, 9 failed` was taken | grading | tool | new | 2 | specced | `E280` |
| `emitted-speed/X5` | the outside control: a `gcc -O2` figure for one real kernel measured against `bin/chirality-bin`, under the host-block, honest-spread and anti-fold conventions `docs/benchmarks/README.md` states. The harness behind every earlier ratio, `scaffold/bench/`, was evicted with the Python backend on 2026-08-31. ⚑ **BUILT 2026-11-08, `E281` on `c7540c46`:** `tools/bench/crypto-kernel.sh gcc` and `docs/benchmarks/chacha20-gcc-control.md`; ChaCha20's block on `bin/chirality-bin` `c529ea96…` runs **69.7x** `gcc -O2` by the per-block slope, band 60.2x to 73.9x, both sides agreeing at four lengths and on the RFC 8439 vector; `records/emitted-speed-arc.md` ES-07 records the measurement | control | tool | new | 3 | built | `E281` |
| `emitted-speed/X6` | the residual instrument: cell traffic (`x-galo`) separated from byte-cell traffic (`x-gbnw`) beside the counter, and the stack-slot traffic a de-boxed product moves, so the claim about what the cells cost is measured. ⚑ This read "`x-alo` traffic separated from `x-galo` traffic in the counter"; `x-alo` has zero sites on the shipping path (`docs/arcs/parts/emitted-speed-X6.md` §2 P2). ⚑ **BUILT 2026-11-08, `E282` on `657fba4e`:** `tools/bench/step-count.py` and `tools/bench/crypto-kernel.sh trace`; on `bin/chirality-bin` `c529ea96…` ChaCha20's block retires **57,177 instructions per block, 30,862 of them slot moves**, and allocates 4,832 B through `x-galo` and 944 B through `x-gbnw`, `x-alo` and `x-bnw` reading 0; ten double rounds with their cells retire 3,011 more instructions than the same arithmetic without (11%); the baseline is `docs/benchmarks/crypto-kernel-allocation.md` §4 and `records/emitted-speed-arc.md` ES-08 | control | tool | new | 4 | built | `E282` |
| `emitted-speed/X7` | the widening multiply's shape, which is `C33`, `C17` and `C38` as one decision because they cannot be settled apart: the tree's high word is signed (`lib/lowering/x64/mach.chiral:321`) where the workload wants unsigned, and `C38`'s two-slot form is what `B15`'s single-slot return stands against. Unsigned alone, signed and unsigned as two constructors, and one operation defining two slots are the live shapes, and this row names the decision without taking it | operations | decision | new | 5, 6 | built | `E189` |
| `emitted-speed/X8` | the rotate's name and its width: `C1` and `C2` name a left and a right rotate and the sum names neither, `C35` recognizes the idiom in the emitter and names no operation, and `rotl32` (`lib/crypto/chacha.chiral:28-30`) rotates at 32 bits inside a 64-bit lane, so what width a named rotate carries is open against `C32` and `B8` | operations | primitive | new | 6 | closed | `unminted` |
| `emitted-speed/X9` | the three-set agreement gate: one check reading the `Op` sum, the extern block and `op-bytes` and failing when they disagree, and whether it reads source text the way `tools/ledger-lint` does or the compiler's own structures the way `prog/optimizer-census.prog` does, given that `tools/test/opt-census.sh` is built and unregistered because it takes no phase number. **Built `E284` on `6dfb5353`, 2026-11-08:** Phase 79 (`tools/test/op-agree.sh`, judge `prog/gate-op-agree.chiral`, probe `tools/test/samples/e284/op-probe.prog`) reads `op-agree: 14 passed, 0 failed` on `bin/chirality-bin` `c529ea96…`: 16 constructors, 16 accepted externs, 16 round trips, 13 `I64` and 3 `Bool` returns, and eight mutants each on its pinned red set; `records/emitted-speed-arc.md` ES-10 records the measurement | operations | tool | new | 5 | built | `E284` |
| `emitted-speed/X10` | adopting `specialize`: the pass is written and hands back a plain `TFn`, meaning-preserving only once its `specialize-raw` stops running `dead` (`docs/arcs/parts/emitted-speed-X10.md` §7) (`lib/lowering/upper/optimize.chiral:270-271`), its module has been imported since 2026-09-05, and `opt-tfns` (`lib/lowering/compile-back.chiral:251-254`) calls `fold` alone, so this row is a call site and the static-argument facts that give it something to bind, and a new driver, about 175 lines over two files, measured by its design (`docs/arcs/parts/emitted-speed-X10.md`). ⚑ **Blocked on `X4`**, because requirement 2 wants it graded alone without editing the pipeline. The interprocedural constant fact once named here is no block: the bindings come from the caller's own folded constants (`docs/arcs/parts/emitted-speed-X10.md` §5 question 2). The audit's two questions, which copies to keep and whether the self-call redirect is built, are `records/author-calls.md:765` and `:766`. Adopting it removes no call: `records/findings.md` `FD-51` §6 finds that a specialiser leaves a smaller callee behind and that the two compilers running both passes aim it at the functions the inliner refuses ⚑ **2026-11-18, `records/author-calls.md:765` and `:766` ruled (b): recursion closure (the self-call redirect, built) and a fixed point, no benefit bar; 17 copies on the compiler at the first round after the audit's re-count (`docs/arcs/parts/emitted-speed-X10.md` §8), FD-204.** | pass | law | connect | 2, 7 | specced | `E318` |
| `emitted-speed/X11` | the called-once slice: a function whose call sites number exactly one, inlined there with no size budget consulted, which is the rule seven of the eight inliners `records/findings.md` `FD-51` §2 surveys fire unconditionally, rustc's MIR inliner being the one without it. It needs a count the tree does not compute: `uses-instr` accumulates a list of live registers and `droppable?` asks `(not (imem dst used))` (`lib/lowering/upper/optimize.chiral:145-146`, `:170-173`), so `dead`'s fixpoint answers "used at all" and never "used once". Termination comes from `FD-51` §3's cheapest mechanism, an ancestor check on the inline stack; the budget bounds only the size of the result. ⚑ **Blocked on `X4` for requirement 2's grade, and on nothing in `representation` or `boundary`.** It reaches none of requirement 1, which this cell named until 2026-11-07: `qround` has eight call sites, and `dround`'s `St`, inlined into `rounds`, still crosses `rounds`'s self tail call (`docs/arcs/parts/emitted-speed-X3.md:447-456`) ⚑ **2026-11-07, its design (`docs/arcs/parts/emitted-speed-X11.md`).** The pass sits on the typed pool after `X10`, counts `i-call`s per pool function, and inlines a one-site callee at a tail call or when its body has one return leaf, deleting the callee; each inline shrinks the pool, so no ancestor check is needed. A non-tail site whose callee returns from two or more leaves is refused until `X18`'s join points land. ⚑ **2026-11-18, SUPERSEDE flagged against `FD-201` and left to the author (`records/emitted-speed-arc.md` `ES-14`).** Contification (`X22`) takes this row's whole slice and the multi-leaf sites it refuses; on a ruling for `X22`, `X22` carries the design's measurements, the SPEC's gate rows and the archived probes, `E306` goes `superseded`, and `records/author-calls.md:767` transfers to `X22`'s design | pass | law | new | 2, 7 | superseded | `E306` |
| `emitted-speed/X12` | whether the inliner reads `Qty`: the quantity a binder declares **is** the usage count `X11`'s rule recounts by hand, and `uscale` (`lib/typing/qtt.chiral:65-69`) is already the `q · Γ` scaling that makes replacing a binding by its right-hand side grade-preserving at every quantity, so the arithmetic is built and runs on every derivation. What breaks is the check rather than the arithmetic: a real inliner updates some use sites and leaves others, GHC's linear-types document heads that "Problem 3: inlining", and its published repair, a usage annotation on the `let` binder, is "only partially implemented" (`records/findings.md` `FD-51` §4). ⚑ **Blocked on `X11`**, since there is no inliner to hand a quantity to, and unprecedented: `FD-51` §7 reports no published source describing an inliner that reads a declared quantity, so the design owes a recorded refusal as readily as a shape ⚑ **2026-11-18, re-audit BLOCKED: the lowering erases less than the kernel; the repair is `lowering-and-emit/LE60`, which this row waits on.** ⚑ **2026-11-18, third DESIGN audit PASS on E325's prototype: f2, f4, f6 exit 7; blocks on E325 built.** | pass | decision | new | 7 | specced | `E326` |
| `emitted-speed/X13` | a tail call with more arguments than the argument registers stays a tail call: today a tail call past six arguments is demoted to a plain call (`lib/lowering/mach/emit-core.chiral:435`), so a loop carrying seven or more values grows the stack every iteration. Measured 2026-11-07 by `emitted-speed/X2`'s DESIGN audit on `ee5f9269…`: a six-argument loop completes 1M iterations under an 8 MB stack and a seven-argument one exits 139; the neuron loop's `go` takes seven (`tools/bench/neuron-loop.sh:56`) and finishes only because the bench runs with `ulimit -s unlimited` (`:24`). No shape of `X2` fixes it. **Wanted**: stack arguments placed in the caller's own incoming argument area so the frame is reused, as GHC and MLton do because each owns its stack (FD-153), under the self-hosting fixpoint. **Design question**: whether the incoming area is always large enough, and what a callee with more stack arguments than its caller does | boundary | primitive | new | 1 | specced | `E266` |
| `emitted-speed/X14` | a read of `Pool` that returns its value with no result cell: `nb-pool-read` builds the two-field `PoolReadR` (24 B per read, `docs/benchmarks/neuron-loop-allocation.md` §1) in hand-written TAL behind a crossing, so `X3`'s pass cannot reach it (`docs/arcs/parts/emitted-speed-X3.md`), and `X2` question 8 keeps every primitive at one result word. Code that moves to `E259`'s buffer pays nothing, since its read returns the value alone; this row is for code that stays on `Pool`. **Design question**: a primitive returning two words through `X2`'s n-word form (a revisit of `X2` question 8), or the read split into a value read and a bounds check that need no product. Opened 2026-11-07 from `X3`'s design. **Order:** after `E259`; `X2` is no longer a prerequisite under the design's Shape D, and `X3` lands on either side | operations | primitive | new | 8 | specced | `E267` |

### Coverage

Every requirement is named by at least one row: 1 by `X2`, `X3` and `X13`;
2 by `X3`, `X4`, `X10` and `X11`; 3 by `X5`; 4 by `X6`; 5 by `X7` and
`X9`; 6 by `X7` and `X8`; 7 by `X10`, `X11` and `X12`; 8 by `X1` and `X14`. Every row names at least
one requirement. ⚑ Until 2026-11-07 requirement 1 also read `X1`, `X11` and `X14`, and none of the three moves a figure it counts (`records/emitted-speed-arc.md` `ES-04`).

**No row of `X1` to `X9` covered inlining or the adoption of `specialize`, and
that was checked row by row before `X10` opened.** `X3` is the nearest and it is
not this: it reads "which of scalar replacement, constructed-product-result and
argument flattening this is", and all three are product-shaped transformations
over a value's representation, none of which erases a call. This section's own
defence of `X3` says so in the line that calls `specialize-raw` "the nearest
built machinery" with "no call site" doing "a different thing", which names the
adoption gap and schedules nobody to close it. `X4` is the switch a pass is
graded through and is a `tool`. `X7`, `X8` and `X9` are the operation set. `X1`,
`X2`, `X5` and `X6` are representation, return form, the outside control and the
residual instrument. So the three rows added 2026-09-24 overlap none of the
nine.

Thirteen of the fourteen `origin` cells read `new` and one reads `connect`, and §3
defends each. `X1` and `X2`: the tree boxes
every fielded constructor and returns one slot, and no shard anywhere holds an
unboxed product. `X3`: `fold` is the only transformation above the erasure seam
and reads no type fact, and `specialize-raw`, the nearest built
machinery, has no call site and does a different thing. `X4`: the `dead`
measurement was taken by editing the pipeline, and `emit-truthful` and
`emit-param` show what a built-and-uncalled alternative entry point buys, which
is nothing without a selector. `X5`: `scaffold/bench/` is absent and
`tools/bench/crypto-kernel.sh` measures against an in-tree control only. `X6`:
the counter reads one number for both allocators and no instrument counts slot
traffic. `X7`: the fifteenth constructor exists and is signed where `C17` asks
unsigned, so binding what is there ships a different high word, and the shape
that replaces it is unsettled between three candidates. `X8`: the sum names
neither rotate, and the tree's one rotate is four operations at a width the sum
does not carry. `X9`: the tree holds two checker idioms and no check over these
three sets, and its nearest built checker is unregistered. `X10` is the one
`connect`: `specialize` is built at `lib/lowering/upper/optimize.chiral:264-265`
and `opt-tfns` is built at `lib/lowering/compile-back.chiral:247-250`, and joining
them is the whole row, which is why it is the cheapest of the three and why it
buys the least. `X11`: §3 records that the lowering holds no inlining pass,
shown by disassembly at `docs/arcs/parts/crypto-primitives-K2.md:132-135`, and
that the nearest occurrence machinery computes a liveness set rather than a
count, so the rule fires on a fact nothing in the tree yet produces. `X12`: the
`Qty` arithmetic is built and the pass that would consume it is not, so the row
is `new` against a substrate that already holds half of it. `X13` and `X14`, opened 2026-11-07, carry their defence in their own cells: the tail-call demotion at `lib/lowering/mach/emit-core.chiral:435`, and a hand-authored `PoolReadR` cell behind a crossing that `X3`'s pass cannot reach.

**Requirement 6's second half is reached without a row of its own.** `X7` and
`X8` take the bucket C rows that require a shape. Of the remainder, `C27` and
`C28` are scheduled by name under condition 3 in §"What is missing", `C35` to
`C37` are the emitter halves of `C1`, `C21` and `C32` and dispose with whatever
names those under [[working-discipline]] section "A capability the substrate
lacks is a finding", and what is left is a disposition column over documented
rows, which is doc-tier work `doc-audit` reaches with no element and no design.
⚑ **The refusals among them are gated on the OWED baseline**, so requirement 6
is reachable and this arc closes it no earlier than that author call.

**Three conditions of this goal are taken and three are left.** Condition 6
joined on 2026-09-08, and it joined this arc because its one genuine design
question and this arc's `X2` settle the same thing. `C38` wants an operation
defining two slots and names `B15`, the single-slot return, as its dependency,
and `X2` is the row that decides what a function may return. A second arc taking
condition 6 would own that decision twice, which is the collision
[[arcs/README]] records from the day two sessions minted `E173` independently.
Condition 3, the
nine enablers, is the whole optimizer program: nine capabilities that about 45
rows specify, over a list its own author says needs a triage and an evaluation
stage first. An arc taking it would be the candidate list transcribed. Condition 4
cannot be observed at all, because its budget is OWED and its observable is a
gate row that fails when the tool exceeds it, which is a gate that cannot fail
under `docs/decisions/decision-scope.md`. Condition 5 is doc-tier work that
`doc-audit` and `ledger-lint` reach with no element and no design. Requirement 3
here obliges this arc's own figures to name their backend and **does not close
condition 5**, which asks it of every doc under `docs/benchmarks/`.

## Resume state

Opened 2026-09-08 with 6 rows and 4 requirements. Amended the same day to take
condition 6, at **9 rows and 6 requirements**. Amended 2026-09-24 to roster the
inlining pass, at **12 rows and 7 requirements**. Amended 2026-11-07 on the designs of `X1`, `X2` and `X3`, at **14 rows and 8 requirements**: `X13` and `X14` opened, requirement 8 added for a product off the round subject, requirement 1's site count restated, and `X11`'s route to requirement 1 withdrawn (`records/emitted-speed-arc.md` `ES-04`).

**State on 2026-09-09.** `X7` is **built** as `E189`: the widening multiply has
two names, `mulhi` signed on `48 F7 E9` and `mulhu` unsigned on `48 F7 E1`, both
`(-> I64 I64 I64)` on the `E108` precedent. It ran the whole pipeline in one
day: design `96b5bdc`, audit PASS `857f99d`, a `revisit` on the already-minted
`E189` returning RESCOPE `35c844c`, SPEC `118bf6d`, build `c86b007`. Fixpoint
landed at `C1 == C2` as predicted, the suite reads 422 passed 0 failed across 21
phases with 94 roots, and phase 32 `mul-widen` reads 10 passed 0 failed with all
four mutants convicted. **Requirement 5's three-set gate now finds zero
differences** for the first time: the `Op` sum carries 16 constructors, the
extern block binds 16, `op-bytes` encodes 16.

`X8` is **designed** at `455bfb4` and awaits `pipeline-audit` at DESIGN level.
Its call is two rotate constructors at 64 bits. The encoding was pinned by local
disassembly: `rol %cl,%rax` is `48 D3 C0`, digit `/0`; `ror` is `48 D3 C8`,
digit `/1`. ⚑ **It buys the measured workload nothing.** A native 64-bit rotate
does not give `rotl32`, because the wrapped bits land at bit 32 and above and a
mask drops them, so ChaCha20's quarter round stays at four operations. Its
scheduled consumer is `crypto-primitives/K2`, whose Keccak-f round runs 25 ρ
rotations plus 5 in θ on 64-bit lanes. `X8` mints fresh rather than claiming
`E115`, which `docs/elements/ledger.md:355` reserves as a slot with no catalog
row and a `?` track that is an author call.

`X1` through `X6` and `X9` stand open.

**State on 2026-09-24.** Three rows opened, `X10` to `X12`, on evidence from
three artifacts and no code change. The absence they answer is that this
compiler erases no call, and `docs/arcs/parts/crypto-primitives-K2.md:132-135`
established it by disassembling a five-step round and reading four `call`s and a
tail `jmp` where the source has five steps. `records/findings.md` `FD-49` priced
that absence in C at 5.43x with the boundary surviving against 1.14x with
`gcc -O3` erasing it, over nine builds of Keccak-f[1600] on one host, and those
are C figures on another host. `records/findings.md` `FD-51`, written the same
day this amendment was, is the principal input: every surveyed inliner runs a
size budget at the call site **and** a usage rule that bypasses the budget for a
function with one call site, seven of the eight carrying that rule; the budget
bounds nothing, and termination comes instead from an ancestor check on the
inline stack, from GHC's structural refusal where the occurrence analyser picks
a loop breaker per SCC and `idUnfolding` then returns `NoUnfolding` for it
outranking every knob, or from GCC's 40% unit growth cap; and no published
source describes an inliner that reads a declared quantity.

⚑ **This arc can measure the change and cannot grade it.** Requirement 7 states
why in full: both thresholds are `unreviewed` author calls, **The target ratio
[[goals/emitted-speed]] condition 1 is held to** and **The budget
[[goals/emitted-speed]] condition 4 holds a shipped native tool to**, and
`FD-49`'s two ratios belong to `gcc` over C source. So `X10`, `X11` and `X12`
each produce a number and none of them can say it passed.

**Next, in order.** `X8`'s DESIGN audit, then its SPEC and build on the path
`E189` proved. Then `X5`, because the back-edge says the outside-control figure
has to exist before a pass lands or the two halves confound each other. Then
`X1`, since `X2` and `X3` both rest on what a single-constructor product is.
`X9` stands outside that chain and (⚑ 2026-11-07) passes against the tree as it is, its one difference spent, so it can
run at any point. Every row runs `element-design` off
`python3 tools/pack/pack.py emitted-speed/X<n>`.

**The three new rows sequence by what each rests on, and they differ in cost by
a lot.** `X10` first: the pass is written, meaning-preserving and called by
nothing, so adopting it needs no new transformation, and what it needs instead
is a source of static-argument bindings and `X4`'s switch. `X11` second: it is a
new pass, and it is the one every surveyed compiler ships, so the shape is not
this tree's to invent. `X12` last, because `FD-51` §7 says nothing published
settles it and there is no inliner to hand a quantity to until `X11` exists.
None of the three blocks on `X1`, `X2` or `X3`, and none of the three moves
requirement 1. ⚑ This read that the fifth back-edge says why, an inlined callee needing no wider return; that edge does not stand (§"The edges that run against the order").

**The pipeline's tooling was repaired on 2026-09-08 and 09, and `E189` is why.**
`pack.py`'s post-mint half read the retired `docs/examples/` tier, so `--spec`,
`--audit spec` and `--mark` all died for a design-minted element while the mint
printed a `Next:` command that could not run. Repaired at `c1829f3` and
`cc8f1db`, each proven against `HEAD` by differential run over the
example-bearing elements. `pack.py:934` also crashed on every bundle reaching
its section 9, fixed at `96b5bdc`.

⚑ **A gate broke under `E189` and the suite could not see it.**
`tools/test/opt-census.sh` takes no phase number and is run by hand, so
`c86b007` reported the suite green while that gate read `2 passed, 2 failed, 4
mutants unmeasured`. Every count had moved by exactly one, the signature of a
clean addition. Re-pinned at `71eb931`, now 8 passed 0 failed. A gate nothing
runs cannot report that it broke.

**Seven lens rows landed 2026-09-09 from an author discussion** and none is a
roster row here: `PRB-79`, `PRB-80`, `GAP-23`, `GAP-24`, `LIM-21`, `UNS-50`,
`UNS-51` at `a1168e5`. They are the numeric-bounds territory, and
[[goals/emitted-speed]] **condition 3** already names the refinement and
quantity drops at the peel among its nine enablers while holding no arc file.
That condition is the next `arc-open`, and this arc does not take it: its six
requirements observe allocation, per-pass grading, an outside control,
instrumentation, three-set agreement and operation names, and none would observe
a fact-carrying lowering.

⚑ **Two of this arc's five sources went stale the day it opened. Both are now
repaired**, `optimizer-inventory.md` by a `doc-audit` at `71eb931` and
`OPT-CANDIDATES-2026-09.md` §F-vi by a `revisit` at `e0e9e4a`, whose finding was
that a citation-repoint pass corrects line numbers and does not read the prose
leaning on them. The record of what went stale follows.** The `chk-ok` guard left the shipping call site by the
author's `PRB-70` ruling of 2026-09-08, landing at `b613a8f` and `38ecdba`, so
`lowering/tal/check` is outside the compiler closure and `opt-tfns` adopts
`(fold t)` with nothing to consult. `docs/implementation/optimizer-inventory.md`
(`43c7fab`) describes the guard as shipping, in its §1 pass table and in its §3
row reading "preserve-check as the transform license: ported and live". The
stage-3 typeability classification in
`docs/benchmarks/OPT-CANDIDATES-2026-09.md` (`8a865cf`) rests on the same fact
in its bucket F-vi. **Both owe a `revisit`**, and this arc cites them as they
stood on their commit dates. `X3` and `X4` sit on the seam that moved, so a
session picking either up reads the code before it reads those two documents.

⚑ **Two thresholds are OWED and no row here may invent one.** Condition 1's
target ratio and condition 4's budget, both stated as owed in
[[goals/emitted-speed]]. **Both now hold a row in `records/author-calls.md` and
both read `unreviewed`**, cited by name because line numbers in that file shift
on every insert: **The target ratio [[goals/emitted-speed]] condition 1 is held
to**, opened 2026-09-08 by that goal, and **The budget [[goals/emitted-speed]]
condition 4 holds a shipped native tool to**, opened the same day. The sentence
this replaces said no row existed and that this arc's opening run could not open
one; the rows were opened and neither has been ruled, so the thresholds are
still owed and requirement 7 is written against their absence. `crypto-primitives/K13` owes the same thing on the crypto side: the
target declaration and the cost model that gives `best` a meaning. The standing
2026-09-01 ruling at `docs/benchmarks/README.md:29` is the reason there is
nothing to inherit: it made the wall clock a recorded number that sets no bar.

⚑ **Condition 6 brings a third owed author call, and it is a disposal instead
of a number.** Which instruction set the emitted code may assume. `C10` and
`C11` record BMI2 availability as a target question this tree has not asked,
`C34` records that no document states what a shift by 64 or more means, and the
control box carries `bmi1`, `bmi2`, `adx` and `popcnt` in `/proc/cpuinfo`, which
is one host and settles no baseline. `records/author-calls.md` holds no row for
it, so **a row there is owed** beside the two above. `X7`, `X8` and `X9` all run
without it. Every refusal among the remaining bucket C rows waits on it.

⚑ **`X4` inherits a standing author decision.**
[[benchmarks/OPTIMIZATIONS-TODO]] lists the `(regs …)` profile clause as open
until two profiles actually diverge. A per-pass switch is the same question in a
different place, and `X4`'s design says whether it is one fork or two.

**The measurement this arc exists to move**, all self-hosted on
`bin/chirality-bin` sha256 prefix `7d971a30c0bfda52fc2d952b`, taken 2026-09-07
on the control box [[goals/emitted-speed]] records: **4,560 B per 64-byte block
in the rounds, 5,776 B in the whole block function, 12.9 to 14.0 MB/s at quiet
load, 178 to 194 cycles per byte by conversion from wall clock with no cycle
counter read, and 3.1 to 3.4x its own non-allocating in-tree control.** The
static count is 35 ops per byte and the measured per-byte time is what 110 to
120 would cost. ⚑ **None of those figures is comparable to the ~1.4x band in
[[benchmarks/language-performance]]**, which measured
`scaffold/chirality/native.py` on 2026-08-02 and belongs to a backend absent
from this tree.

⚑ **2026-10-31: a neuron loop against `gcc -O2` and CPython, on `bin/chirality-bin`.** [[benchmarks/neuron-loop-allocation]] reads `arith` 2.0x and a one-load read 3.3x, and neither figure compares to the retired ~1.4x and 5 to 8x bands. It is candidate evidence for `X5`, with its inputs as constants on the chirality side (A4). It flags that a register allocator holds candidate `A88` and no row here (G4), and that AVX2 buys this loop 1.76x, against `B17` (A3).

## Roster, rows added 2026-11-07

**Inlining's ruling, recorded.** Inlining moves into phase 1 ahead of the crypto build, ruled by the author 2026-10-03, option (a), on FD-49's 5.43x against 1.14x, as the queue records it at `.planning/DISPATCH-QUEUE.md:628`. The type-driven policy beside it in that row is the session's design; whether option (a) adopted it is open at `records/author-calls.md:760`. `X12` closed without it (`docs/arcs/parts/emitted-speed-X12.md`). Secure caching, ruled by the author 2026-10-03, (a) with (b), queue row CI22 (`.planning/DISPATCH-QUEUE.md:630`), had no row.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `emitted-speed/X15` | a callee with more than one call site inlined at each when its counted cost is below the call boundary's: CI20's budgeted path, which `X11` refuses by its cell (`:336`, "no size budget consulted") and `X12` closed without (`docs/arcs/parts/emitted-speed-X12.md` §7, R1). `qround` has eight call sites. The threshold is `enforcement/N30`'s grade (`E38`); each inline is a value-checked rewrite (`records/author-calls.md:558`, `enforcement/N23`, `N43`). Structurally a widening of `X11`'s pass at the same seat (one inliner): an admission clause reading the grade, the callee kept while other sites call it, and the ancestor check returned (`docs/arcs/parts/emitted-speed-X11.md`) | pass | law | new | 7 | open | `unminted` |
| `emitted-speed/X16` | identical pure, total expressions computed once and identical immutable values sharing one cell, automatically, the types proving the sharing unobservable: CI22 part (a). Sharing across compartments needs a dedication, canonical a key and a dedication (`records/author-calls.md:635`). ⚑ 2026-11-07, `memory-discipline/M3` §9: sharing excludes values of a linear type, since a merged linear cell freed once by `E83` would be freed for every holder | pass | law | new | 2, 7 | specced | `E296`, `E297` |
| `emitted-speed/X17` | a pure, total function's results remembered where `enforcement/N30`'s grade shows recomputation costs more than the lookup and the storage, a per-function declaration able to override: CI22 part (b). An entry outside registers is tagged under the cache law (`crypto-primitives/K45`), bound to owner, verifier, epoch and use, and dies with the epoch; a lookup keyed by a secret is a secret-dependent address under `CL7`'s rule, an oblivious structure or no memoization; across programs under the mark of the function and its arguments on the same terms. Its table is a primitive in the index position, swept under [[banks/attack-position]] Shard 6 before its design | pass | law | new | 7 | open | `unminted` |
| `emitted-speed/X18` | ⚑ **RESCOPED 2026-11-18 (`records/emitted-speed-arc.md` ES-16): the primitive is E319 (`lowering-and-emit/LE52`); this row is its first consumer, binding each non-tail case as an E319 group of one in place of the outlined call, the outline behind E280's switch, measured off and on.** ⚑ **2026-11-18, `records/author-calls.md:775` ruled: the join is `lowering-and-emit/LE52`'s checked continuation, the checked form stays a tree, and the emitter lowers its calls to jumps; this row consumes it.** join points in TAL: a control-flow graph with labels and joins, so a branch rejoins where the tree-shaped `Block` and `TCode` forbid it today (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`, enabler `B5`). `X11` refuses a non-tail one-site callee with two or more return leaves for want of it (187 of 435 such sites on the compiler), and jump threading and its kin wait on it (`:540`) | representation | law | new | 7 | specced | `E320` |
| `emitted-speed/X19` | `rd-packed`, the fourth register discipline: slots retired, every lowered SSA vreg placed in a register by an untrusted allocator and the frame shrunk to spill slots alone, emission consuming only a placement certificate a small trusted checker has verified (`docs/implementation/reg-disciplines.md` tier rule, call 2; `docs/implementation/rd-packed-cert.md`, option A ratified 2026-08-02, zero code). The measured reason: half of every retired instruction in the ChaCha20 block is a slot load or store (`docs/benchmarks/crypto-kernel-allocation.md` §4, 13,680 of 27,360 per block), because `lib/lowering/x64/mach.chiral:7-9` gives every virtual register a stack slot and no discipline below this one removes them. Enabler `B3` (a location vocabulary: move, spill, reload) and the certificate format `B19` of `docs/benchmarks/OPT-CANDIDATES-2026-09.md` are this row's to settle; `rd-param`'s residency map in `lib/lowering/mach/emit-core.chiral:71-76` is the shape it generalizes. Opened 2026-11-08 at the author's direction to build the highest-value optimizations first | representation | primitive | new | 2, 3, 4 | specced | `E301` |
| `emitted-speed/X20` | recursive join points, a loop in TAL: a join that jumps to itself, so a tail-recursive local loop compiles to a back edge instead of a call (enabler B2). `X18` (`docs/arcs/parts/emitted-speed-X18.md`) designs only lexically scoped non-recursive joins; a recursive join needs its register-file precondition to hold at the back edge as an invariant, which the checker must verify without computing dominance or must name what it computes. Waits on `X18` and on `records/author-calls.md:775` ⚑ **2026-11-18: its join is E319's recursive continuation group; it waits on E319, and X18 builds first.** ⚑ **2026-11-18, from X22's design: 12 compiler functions with more than six parameters and two or more call sites stay calls until this row's two-phase move carries them.** | tal | law | new | 1 | open | |

| `emitted-speed/X21` | work that stays the same across a loop's iterations computed once before the loop: hoisting a pure, total expression out of a recursive local loop (`X20`) or a tail-recursive def, under `X16`'s admission rules (no linear result, no `tt-word`, a region scope empties the table). Opened from `X16`'s design, which does not hoist | pure | law | new | 2 | open | |

## Roster, rows added 2026-11-18

Two rows, from the author's question of 2026-11-18 on whether inlining is the wrong instrument and calls should be cheap at baseline. A call is costly today because every virtual register has a stack slot (`lib/lowering/x64/mach.chiral:7-9`), half of ChaCha20's retired instructions are slot traffic (`docs/benchmarks/crypto-kernel-allocation.md` §4), a tail call past six arguments is demoted (`X13`), and a mid-function case becomes an outlined call at 89 sites (FD-183). `X19` retires the slots; these two make the call itself cheap or absent. Research MO196 runs first.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `emitted-speed/X22` | contification: a function whose every call returns to the same continuation becomes a checked continuation of that site and its calls become jumps, with no copy of its body and no count of its uses; a function called from one site is the common case, so this takes `X11`'s slice structurally. It consumes the checked continuation primitive of `records/author-calls.md:775` once ruled, and `X12`'s re-check covers it. Fluet and Weeks's contification by dominators (MLton) is cited at FD-183 and unpinned; MO196 pins it. **Blocking condition**: `:775` ruled, MO196 | transform | law | new | 2, 7 | specced | `E321` |
| `emitted-speed/X23` | a calling convention per known callee: the whole program is compiled at once, so each direct call knows its callee, and arguments, results and preserved registers can follow the callee's actual register use and the types at the call (unboxed, multi-value per `X2` and `X3`) where today every call follows one convention. Unknown calls through `$applyN` keep the uniform one. **Blocking condition**: `X19` built, MO196 | emit | law | new | 1 | open | `unminted` |
| `emitted-speed/X24` | vector registers as homes: `E301`'s `Loc` names the sixteen general registers alone (`docs/arcs/parts/emitted-speed-X19.md:38`), so a value that would fit a vector register spills or is refused. The vector registers join `Loc`, every clobber set of `E334`'s convention records, and `LE55`'s dirty-register universe (V5), so a secret parked in one is tracked and zeroed like a general register. Found by `lowering-and-emit/LE55`'s design (`docs/arcs/parts/lowering-and-emit-LE55.md` §5 question 7, §7), where a labelled kernel whose state exceeds the general registers is refused with `rf-pressure` until this lands. Under `records/author-calls.md:776`'s full scope. **Blocking condition**: `X19` designed | emit | law | new | 1 | open | `unminted` |
