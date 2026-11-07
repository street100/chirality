---
row: emitted-speed/X13
arc: emitted-speed
title: a tail call past the argument registers stays a jump, its stack arguments written into an incoming area every caller sizes by what the callee can tail-reach
kind: primitive
origin: new
req: 1
status: draft
updated: 2026-11-07
---

# emitted-speed/X13: a tail call past the argument registers stays a tail call

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a tail call whose callee takes more than six arguments, or
  returns more words than the result registers hold, compiles to a jump that
  reuses the stack, so a loop that carries seven or more values runs in
  constant stack. That includes a cycle whose members take different numbers
  of stack arguments.
- **Serves:** requirement 1 of [[arcs/emitted-speed-arc]], "**The round subject
  allocates nothing.**" (`docs/arcs/emitted-speed-arc.md:254`), through `X3`'s
  `St` half: `FLAT(rounds, s)` is refused by `X3`'s tail-call guard until this
  row lifts the demotion (`docs/arcs/parts/emitted-speed-X3.md:412`, `:435`).
  The measured consumer outside the round subject is the neuron loop's `go`,
  which takes seven arguments (`tools/bench/neuron-loop.sh:56`) and runs only
  under `ulimit -s unlimited` (`:24`).
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**", the condition the arc's requirement 1 reaches.

## 2. What the tree holds

Measured 2026-11-07 against `HEAD` `75d82678`, code read with `git show HEAD:`.
Probes ran one at a time on `bin/chirality-bin` extracted from `HEAD`, sha256
prefix `de80e2bae70342274f25b6ec`, 1,675,640 B, with `lib/` and `prog/` from
`git archive HEAD`, on `claude-sandbox`, 12 vCPU, `MemAvailable` 7,241,512 kB,
no swap, `/proc/loadavg` 1.44 to 1.56 with a build running beside. Times are the
best of five wall-clock runs.

- **Bank:** none holds this concept. The arc records that neither
  [[banks/memory]] nor [[banks/erasure]] holds a shard for the boundary
  (`docs/arcs/emitted-speed-arc.md:110-111`), and a calling convention is one
  shard of the emitter. This row adds no bank. The bank `X2` owes for the
  unboxed product (`docs/arcs/parts/emitted-speed-X2.md:54-55`) is where the
  boundary's shards land together, this one included.

### The convention as built

| what exists | where | rung | reached by |
|---|---|---|---|
| the tail call: a `ti-call` followed by a `ti-ret` of its result, with at most six arguments, becomes `emit-args-res` then `tca`. Past six it is demoted to a plain call and return, because the jump tears the frame down before the stack zone is read. The comment names a per-target budget as residue | `tail-call-of`, `lib/lowering/mach/emit-core.chiral:417-440`, the budget at `:435`; the arm in `emit-code`, `:446-452` | IMPLEMENTED | every tail call |
| `tca` on x64: `mov rsp, rbp; pop rbp; jmp` | `x-tca`, `lib/lowering/x64/mach.chiral:1055`, bound at `:1740` | IMPLEMENTED | `emit-code` |
| `lda`, the outgoing-argument piece the tail arm uses, halts past position 5 | `lib/lowering/x64/mach.chiral:1690-1691` | IMPLEMENTED | `emit-args-res`, `emit-core.chiral:178-187` |
| the call past six: registers first, then `sub rsp, frame(n-6)`, the stack arguments stored at `[rsp+8*(i-6)]`, `call`, `add rsp` | `x-cal-regs` `:1608`, `x-cal-stack` `:1626-1644`, `x-cal` `:1648-1675`, the reservation `frame (- n 6)` at `:1662` | IMPLEMENTED | `cal` at `:1704` |
| the zone is rounded to 16 bytes by `frame`, so a zone holding one stack word has room for two | `frame`, `lib/lowering/x64/mach.chiral:53-56` | IMPLEMENTED | `x-prologue` `:65-73`, `x-cal` |
| the incoming stack arguments: `stp` past position 5 copies `[rbp+16+8*(i-6)]` into the parameter's frame slot in the prologue, so after entry nothing reads the incoming area again | `stk-arg-disp` `:101`, `stp` `:1686-1689`; `store-params`, `emit-core.chiral:518-522` | IMPLEMENTED | `emit-fn`, `:524` |
| the whole image in one list at emit, where a fixpoint over the call graph can run before any function is emitted | `emit-program`, `lib/lowering/mach/emit-core.chiral:537` | IMPLEMENTED | `emit-with`, `:556` |
| the Mach surface: `stp` and `lda` "may halt past the register args", `cal` "places ALL args", `tca` takes only the name | `lib/lowering/mach/mach.chiral:29-30`, `:34`, `:51` | IMPLEMENTED | both conformers |
| the listing conformer, which writes the same pieces as text | `stp` `:53`, `lda` `:55`, `cal` `:64`, `tca` `:101` of `lib/lowering/listing/mach.chiral` | IMPLEMENTED | the listing |
| `E256`'s dispatchers: one `$apply_n` per application arity, each arm calling its global with the kept captures and the stored fields before the applied arguments, so an arm's argument count is the closure's whole arity and can pass six where the dispatcher's own is under it | `lib/lowering/upper/closconv-driver.chiral:171-240` | built, `docs/elements/ledger.md:509` | every closure call |
| `X2`'s results past the registers go in the caller's outgoing zone, the caller reserving the larger of arguments and results and reading the results before `x-cal`'s pop | `docs/arcs/parts/emitted-speed-X2.md:236-243` | DESIGNED | `X3` |
| `X3`'s guard: a flattening that would push a tail call past six arguments is refused, "until `X13` lifts the demotion" | `docs/arcs/parts/emitted-speed-X3.md:216`, `:435`; the `St` row of its table at `:412` | DESIGNED | `X3`'s fixpoint |

### Probes

Each probe is a source file compiled once and run under `ulimit -s 8192`.
Sources and binaries are kept under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x13/`.

| probe | what | result |
|---|---|---|
| `t6` | a six-argument self tail call, 1M iterations | `sum=1000010`, exit 0, 12.4 ms |
| `t7` | the same loop with seven arguments | exit 139. Under an unlimited stack: `sum=1000015` in 145 ms |
| `m78` | `f` of seven arguments tail-calls `g` of eight, which tail-calls `f`, 1M transitions | exit 139 |
| `t7a` | `t7`'s binary with its demoted site patched by hand to write the seventh argument into its own incoming slot and jump (below) | `sum=1000015`, exit 0, 14.2 ms |
| `t6b` / `t7ab` | `t6` and `t7a` at 100M iterations | 0.423 s and 0.395 s: 4.2 and 4.0 ns per iteration |

**What the demotion costs, read out of `t7`.** The demoted site disassembles to
`sub rsp,0x10; mov rax,[rbp-0x38]; mov [rsp],rax; call go; add rsp,0x10;
mov [rbp-0x98],rax; mov rsp,rbp; pop rbp; ret` (file offsets `0xc61c` to
`0xc649`). Each iteration holds `go`'s 160-byte frame (`sub rsp,0xa0` at
`0xc4c2`), the saved `rbp` and return address and the 16-byte zone: 192 B, so
8 MB lasts about 43,700 iterations. The prologue copies the stack argument at
`[rbp+0x10]` into the slot `[rbp-0x38]` (`0xc4f3` to `0xc4fa`), which is
`stp`'s behaviour above. Under an unlimited stack the demoted loop runs about
11.7 times slower than the patched one at 1M (145 ms against 14.2 ms, nearly
all of it in faulting in 192 MB of stack).

**The in-place form, built by hand.** `t7a` replaces those 46 bytes with
`mov rax,[rbp-0x38]; mov [rbp+0x10],rax; mov rsp,rbp; pop rbp; jmp go` and NOP
padding. It is sound in this order because of `stp`: every incoming stack
argument was copied into a frame slot at entry, so writing over `[rbp+16..]`
destroys nothing the tail call still reads, and the stores use `rax`, which no
argument register aliases. The register arguments are loaded before the
patched stores, as `emit-args-res` already places them. Per iteration it is
within noise of the six-argument loop, at 4.0 ns against 4.2 ns.

**What a growing tail call costs, three ways, written in assembly.** No shape
for a callee that takes more stack words than its caller's area holds can be
built in the tree without a compiler build, so the three were written as
`gcc -nostdlib -static` programs (`asm/g.S` under the scratch directory) on the
frame layout `x-prologue` emits. `f` holds one stack word in a 16-byte area and
tail-calls `g`, which takes three in a 32-byte area and tail-calls `f`, for
100M transitions, each returning the checksum 1 under an 8 MB stack:

| mode | the shape | per transition |
|---|---|---|
| 1 | the area reserved once at 32 bytes by the outside caller, every tail call in place | 1.27 ns |
| 2 | callee pops: `g`'s entry from `f` moves the return address down 16 bytes and `ret 32` pops, `f`'s from `g` moves it up | 1.33 ns |
| 3 | a trampoline: each step stores its arguments in a block and returns the next routine to a driver loop | 2.41 ns |

`m78` is the case the zone's rounding already covers: one stack word and two
both fit in `frame(1) = frame(2) = 16` bytes, so the area `compile-main`
reserves for `f` holds `g`'s arguments. Its overflow today is the demotion
alone.

### Prior art

`records/findings.md` `FD-153` (`:5119`) pins GHC's convention and MLton's
backend for returns. Read for this row in the same pins:

- **GHC** keeps its own stack pointer in a register, `REG_Sp` in `rbp`
  (`GHCX86REGS:98`), apart from the machine's `rsp` (`:107`), and assigns stack
  parameters at word offsets from it (`GHCCALLCONV:130-136`). A tail call is a
  jump with the arguments written at `Sp` offsets, which is legal because the
  stack is GHC's to lay out.
- **LLVM** states both forks as calling conventions. Under the C convention a
  `musttail` call needs caller and callee prototypes that match
  (`LLVMLANGREF:13806-13823`), which is the in-place form with growth refused.
  Under `tailcc` "tail calls will be produced whenever possible"
  (`LLVMLANGREF:498-505`), and `swifttailcc` names how: "the callee pops the
  argument area of the stack so that mandatory tail calls are possible as in
  `tailcc`" (`:512-515`), with prototypes no longer required to match
  (`:13825-13830`).
- **The psABI** places memory arguments at `8n+16(%rbp)` in the caller's frame
  (PSABILEVELS:485-500), the layout `stk-arg-disp` follows, and the caller
  removes them.

⚑ **Owed research.** `LLVMLANGREF` is pinned but no `FD` row reads it for tail
calls, and the MLton line that places a tail call's arguments in its frame was
not located in `MLTONBACKEND` this run. A `research` run owes one `FD` row on
how GHC, MLton, LLVM's `tailcc`, and a Scheme with guaranteed tail calls (Chez
is the candidate) size the argument area of a callee that takes more stack
arguments than its caller.

## 3. The delta

Measured as missing once §2 is subtracted:

1. **An in-place stack-argument store at the tail site.** No Mach piece writes
   an outgoing argument into the incoming area. `lda` halts past position 5 and
   `tca` takes only a name.
2. **An area large enough for every callee a function can tail-reach.** Today
   the area a function sits in is sized by its own arguments at the call site
   (`frame (- n 6)`, `x64/mach.chiral:1662`) and is absent when it takes six or
   fewer. Nothing computes what a function's tail calls will need.
3. **The demotion removed**, and with it `X3`'s guard, whose only reason is the
   demotion.
4. **`X2`'s results past the registers inside the same area.** A tail callee
   returns to the original caller, which reserved its zone for the first
   callee's results, so a tail call's area must hold the larger of its
   arguments and its results.

The prologue's copy of the incoming arguments (`stp`) and the whole image at
`emit-program` are already there, so neither the overlap nor the whole-image
analysis needs new machinery.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: in place when it fits, demoted otherwise
- **Form:** `tail-call-of` takes the current function's own stack words. Where
  `frame(callee) <= frame(caller)` the stack arguments are written into the
  incoming area and the call jumps. Otherwise it stays demoted. This is
  `musttail` under the C convention, loosened by the zone's rounding.
- **Costs:** the tail-site store piece, the own-arity fit test. About 40 lines.
  Measured at the tail site: `t7ab` 4.0 ns against `t6b` 4.2 ns.
- **Forbids:** constant stack for a tail cycle that grows past the rounding
  (mode 1's `f` to `g`, one word into three), and for every `E256` arm whose
  target's arity passes its dispatcher's. A function of six or fewer arguments
  that tail-calls one of seven has no area at all, so a wrapper loop through it
  still grows. Unwanted: the row's design question is exactly this case.

### Shape B: the area sized by what a function can tail-reach
- **Form:** at `emit-program`, a least fixpoint over the tail-call edges of the
  image: `need(f)` is the larger of `f`'s own stack argument words and stack
  result words, and `area(f) = max(need(f), area(g))` over every `g` that `f`
  tail-calls. Every call to `f` reserves `frame(area(f))`, including a call
  with six or fewer arguments when `area(f)` is positive, and reads `X2`'s
  results from the zone before the pop as `X2` designs. Every tail call then
  fits: `f` sits in an area of at least `area(f)`, which is at least `area(g)`,
  which holds `g`'s arguments and results, and `g` now sits in that same area.
  No tail call is demoted. The entry routine is reached from outside the image,
  so its area is reserved by the start sequence, or the fixpoint is seeded so
  the entry's area is zero and its tail calls past it stay plain calls, one
  frame deep and not per iteration.
- **Costs:** Shape A's store piece, the fixpoint (monotone over a finite set of
  words, so it terminates), `cal` taking the reservation, the listing conformer.
  At a tail site it emits Shape A's bytes, and mode 1 measures the growing
  cycle at 1.27 ns per transition. A call of six or fewer arguments into a
  function with a positive area gains a `sub rsp` and an `add rsp`, unmeasured
  on the compiler's own image. A `$apply_n` call reserves the largest area over
  every target of that dispatcher.
- **Forbids:** a function whose area grows silently. That is the cost of a
  whole-image convention, and the image is already whole at `emit-program`.
  Caller-pops is kept, so the psABI's stack layout holds at every call site.

### Shape C: callee pops, the return address moved on growth
- **Form:** every function with stack arguments returns with `ret imm16` over
  its own area, and `x-cal` drops its `add rsp`. A tail call to a callee with a
  larger area moves the return address and saved `rbp` down and writes the
  arguments, and a smaller one moves them up. This is `tailcc` and
  `swifttailcc`.
- **Costs:** a new return encoding, the shift sequence at every tail site whose
  areas differ, the `ret` piece taking a size. No whole-image analysis. Mode 2
  measures 1.33 ns per transition, near Shape B's.
- **Forbids:** reading results from the zone after the call, since the callee
  has popped it and the words sit under `rsp`, past the 128-byte red zone for a
  large enough return. That breaks `X2`'s results past the registers, which the
  caller reads from the zone before the pop
  (`docs/arcs/parts/emitted-speed-X2.md:239-243`). It also departs from the
  psABI's caller-removes layout, which every `x-cal` past six follows today.

### Shape D: a trampoline
- **Form:** a tail call past six returns the next routine and leaves its
  arguments in a block, and a driver loop calls it.
- **Costs:** a return and an indirect call per transition, measured at 2.41 ns
  in mode 3, about 1.9 times Shape B, and a second calling form at every site
  past six.
- **Forbids:** a direct jump for the loops the row is for. Unwanted.

### Shape E: refusal
- **Form:** the demotion stays, and the compiler reports a tail call past six
  as an error or a diagnostic.
- **Forbids:** the neuron loop under an 8 MB stack and `X3`'s `St` half, which
  is requirement 1. Unwanted.

## 5. The call

- **Chosen:** Shape B. It is the only shape here under which every tail cycle
  runs in constant stack whatever its arities, which is the row's design
  question; it keeps caller-pops, so `X2`'s results stay readable from the zone
  before the pop; at a tail site it emits Shape A's bytes, measured within
  noise of a six-argument loop, and on a growing cycle it is the fastest of the
  three growth forms measured. Shape A is Shape B with every area equal to the
  function's own words and the demotion kept, so building B builds A's piece.
  Shape C is refused by `X2`'s design, not by preference.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the incoming area always large enough? | RESOLVED: yes under Shape B, by construction | `area(f) >= area(g)` on every tail edge (§4 B). The zone is rounded to 16 bytes (`frame`, `x64/mach.chiral:53-56`), so the fit is compared in rounded bytes, which `m78` shows covers seven-to-eight already |
| 2 | What does a callee with more stack arguments than its caller do? | RESOLVED: nothing at the tail site. The area every caller reserved already holds it | Shape B. Mode 1 at 1.27 ns per transition against callee-pops at 1.33 ns and a trampoline at 2.41 ns |
| 3 | Overlap between the stores and the values they read | RESOLVED: none, the stack stores come first and read frame slots only | `stp` copies every incoming stack argument into a slot at entry (`x64/mach.chiral:1686-1689`, read in `t7` at `0xc4f3`); the stores use `rax`; `t7a` runs correct |
| 4 | `X2`'s results past the registers under a tail call | RESOLVED: `need(f)` counts result words as well as argument words, and the caller reads them before the pop as `X2` designs | `docs/arcs/parts/emitted-speed-X2.md:239-243`. A tail callee's result count equals its caller's, since the caller returns the callee's result unchanged (`tail-call-of`'s `=i dst rr`, `emit-core.chiral:434`) |
| 5 | `X3`'s guard past six arguments | DEFERRED to `emitted-speed/X3`: the guard drops when this element lands | `docs/arcs/parts/emitted-speed-X3.md:435` already reads "refused until `X13` lifts the demotion" |
| 6 | `E256`'s dispatchers | RESOLVED: no special case. Dispatchers and their targets are TIFns in `emit-program`'s list and enter the fixpoint like any function | `closconv-driver.chiral:171-240`; `emit-program`, `emit-core.chiral:537`. Their areas are the measurement owed in question 8 |
| 7 | The entry routine, called from outside the image | RESOLVED in scope: the start sequence reserves the entry's area, or the entry is seeded at zero and its tail calls past it are plain calls, one frame and not per iteration | The SPEC reads the start sequence and takes whichever form the start sequence already allows |
| 8 | How many tail sites past six the compiler's own image holds, how many grow past rounding, and what areas the `$apply_n` dispatchers get | DEFERRED to this element's SPEC as its first measurement | It needs the compiler's image in erased TAL. No build ran in this stage |
| 9 | The per-target budget of six | RESOLVED: out of scope, kept as the residue the comment names | `emit-core.chiral:425-427`. Shape B reads the budget where `x-cal` reads it today |
| 10 | Prior art for the growing case outside LLVM | Owed research, §2 | A `research` run, one `FD` row |

No NEEDS-AUTHOR question.

## 6. The mint packet

- **Elements:** one. The tail-site store, the area fixpoint and the
  reservation in `cal` constrain each other: the store is sound only where the
  reservation was made, and the reservation is sized for the store, so they
  cannot ship apart.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md`, the bundle's header) and mints the next
  free number tree-wide.
- **Catalog row:**
  `| E<NN> | **A tail call past the argument registers stays a jump.** At emit, a least fixpoint over the image's tail-call edges gives each function an area: the larger of its own stack argument and stack result words and the area of everything it tail-calls. Every call to a function reserves its area in the outgoing zone and stays caller-pops, so X2's results past the registers are read before the pop. A tail call writes its stack arguments into its own incoming area, which the prologue has already copied to slots, tears the frame down and jumps; no tail call is demoted. The E256 dispatchers enter the fixpoint like any function | primitive | GHC's own Sp and word-offset stack parameters (GHCX86REGS:98, :107; GHCCALLCONV:130-136); LLVM musttail's matching prototypes under the C convention and tailcc's guaranteed tail calls with swifttailcc's callee-popped area (LLVMLANGREF:498-505, :512-515, :13806-13830); the psABI's memory arguments at 8n+16(%rbp) (PSABILEVELS:485-500); FD-153 | published-pattern | requirement 1 of the emitted-speed arc through X3's St half; a seven-argument self tail call exits 139 at 1M iterations under 8 MB, 192 B a demoted iteration, and runs in 4.0 ns per iteration patched in place against 4.2 ns for six; a growing two-function cycle at 1.27 ns per transition in place, 1.33 ns callee-popped and 2.41 ns trampolined, measured 2026-11-07; designed by emitted-speed/X13 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Stack-argument tail calls: the tail-call area fixpoint in emit-program, tail-call-of without the six-argument demotion, a Mach piece writing a stack argument into the incoming area on both conformers, cal reserving the callee's area at every call, the start sequence reserving or seeding the entry's area. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: a seven-argument self tail call at 1M iterations under 8 MB printing its checksum; a cycle of one stack word into three at 1M under 8 MB; a six-argument wrapper tail-calling a seven-argument loop at 1M under 8 MB; an E256 arm whose target's arity passes its dispatcher's in a 1M loop under 8 MB; a two-word X2 result through a tail call past six read correct; the listing showing a jmp and no call at each site; mutants for the demotion restored (the first row exits 139), the area reserved at a function's own words (the cycle row fails) and the stack stores ordered after a slot they overwrite (a checksum differs), each convicted; every suite subject's output unchanged; BUILD RULE to C2 == C3, since the compiler's own emission changes (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** about six files and 200 lines: `emit-core.chiral` (the fixpoint
  about 50, `tail-call-of` and the tail arm about 20), `x64/mach.chiral` (the
  store sequence and `x-cal`'s reservation about 30), `mach.chiral` (the piece
  and accessors about 10), `listing/mach.chiral` (about 10), the start sequence
  (about 10), and a gate script with its probes (about 80). The basis is the
  line counts of the pieces it extends, `x-cal` at 28 lines
  (`x64/mach.chiral:1648-1675`) and `tail-call-of` at 13 (`emit-core.chiral:428-440`),
  and `t7a`'s patch, which is five instructions at the tail site.
- **Order:** with or after `X2`, whose results-past-the-registers zone this
  sizes; before `X3`'s `St` half, which drops its guard on this element.
- **Related:** [[arcs/parts/emitted-speed-X2]], [[arcs/parts/emitted-speed-X3]],
  `records/findings.md` `FD-153`.

Every `E#` named here is already minted. The research owed in §2 is a
`research` run, not an element.
