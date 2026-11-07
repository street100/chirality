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
The DESIGN audit re-read every `lib/` citation at `d189dbbd`, where `lib/`
and `prog/` are unchanged from `75d82678`, and added the probes marked
"audit" below.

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
| `lda`, the outgoing-argument piece the tail arm uses, halts past position 5 | `lib/lowering/x64/mach.chiral:1690-1692` | IMPLEMENTED | `emit-args-res`, `emit-core.chiral:178-187` |
| the call past six: registers first, then `sub rsp, frame(n-6)`, the stack arguments stored at `[rsp+8*(i-6)]`, `call`, `add rsp`. `sub rsp` and `add rsp` are 7 bytes each, imm32 | `x-cal-regs` `:1608`, `x-cal-stack` `:1626-1644`, `x-cal` `:1648-1674`, the reservation `frame (- n 6)` at `:1662`; `x-sub-rsp` `:1594-1596`, `x-add-rsp` `:1598-1600` | IMPLEMENTED | `cal` at `:1704` |
| the zone is rounded to 16 bytes by `frame`, so a zone holding one stack word has room for two | `frame`, `lib/lowering/x64/mach.chiral:53-59` | IMPLEMENTED | `x-prologue` `:65-73`, `x-cal` |
| calls the conformer emits itself, outside `cal`: the allocation miss paths call `arena-grow` and `nb-arena-grow` by a bare `e-call` and reserve nothing | `lib/lowering/x64/mach.chiral:522`, `:559`, `:697`; the targets are TIFns in the image (`nb-arena-grow-t`, `lib/lowering/tal/sys.chiral:176`) | IMPLEMENTED | every inline allocation |
| the entry stub: a fixed 224-byte sequence that zeroes `rdi` and calls the entry with nothing reserved, so at entry `[rbp+16]` is the stub's own stack and the process's `argc` and `argv` above it | `entry-stub-v2`, `lib/lowering/compile-emit.chiral:60-107`, the call at `:106-107`, its offsets fixed at `:42`, `:45-46` | IMPLEMENTED | `e_entry` |
| the incoming stack arguments: `stp` past position 5 copies `[rbp+16+8*(i-6)]` into the parameter's frame slot in the prologue, so after entry nothing reads the incoming area again | `stk-arg-disp` `:101`, `stp` `:1686-1689`; `store-params`, `emit-core.chiral:518-522` | IMPLEMENTED | `emit-fn`, `:524` |
| the whole image in one list at emit, where a fixpoint over the call graph can run before any function is emitted | `emit-program`, `lib/lowering/mach/emit-core.chiral:537` | IMPLEMENTED | `emit-with`, `:556` |
| the Mach surface: `stp` and `lda` "may halt past the register args", `cal` "places ALL args", `tca` takes only the name | `lib/lowering/mach/mach.chiral:29-30`, `:34`, `:51` | IMPLEMENTED | both conformers |
| the listing conformer, which writes the same pieces as text | `stp` `:53`, `lda` `:55`, `cal` `:64`, `tca` `:101` of `lib/lowering/listing/mach.chiral` | IMPLEMENTED | the listing |
| `E256`'s dispatchers: one `$applyn<n>` per application arity (`u-apply-name`, `lib/lowering/upper/closconv.chiral:1351`). An arm calls nothing: it is the target's own body with the captures, stored fields and applied arguments substituted (`u-arm` `:1426-1442`, `arm-body` `:1063-1069`), and a site whose lambda chain is shorter than its type is out of the sum (`closconv-driver.chiral:179-183`). So every tail call in a closure's body is a tail call of the dispatcher itself, past six whenever the body's is. The over-application default tail-calls `$applyn1` (`u-onebyone`, `closconv.chiral:1459-1463`) | as named | built, `docs/elements/ledger.md:509` | every closure call |
| `X2`'s results past the registers go in the caller's outgoing zone, the caller reserving the larger of arguments and results and reading the results before `x-cal`'s pop. A multi-word result travels by new erased forms `ti-retn` and `ti-calln`, and `ti-call`/`ti-ret` stay for one word | `docs/arcs/parts/emitted-speed-X2.md:236-243`; the forms at `:228-231` | DESIGNED | `X3` |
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
| `t7m` | audit, 2026-11-07 at `d189dbbd`, same binary: `t7`'s site patched to store the seventh argument into the dying frame at `[rsp]` instead of the incoming slot | `sum=1000015`, exit 0: the same checksum as `t7a`, so `t7` cannot tell a right store from a wrong one. Its seventh argument `f` passes unchanged every iteration (`t7.chiral`'s `(go (- n 1) (+ a 1) b c d e f)`) |
| `t7v` | audit: `t7` with the seventh argument the one that changes, `(go (- n 1) a b c d e (+ f 1))` | exit 139 under 8 MB |
| `t7va` | audit: `t7v`'s demoted site at `0xc61c` to `0xc649` patched as `t7a` was, `mov rax,[rbp-0x90]; mov [rbp+0x10],rax; mov rsp,rbp; pop rbp; jmp go` | `sum=1000015`, exit 0 under 8 MB |
| `t7vm` | audit: `t7va` with the store aimed at `[rsp]`, the frame being torn down, which is the hazard `emit-core.chiral:421-423` names | `sum=15`, exit 0: convicted |
| `c7` | audit: a seven-argument `lp` whose one tail call applies a closure `k`, and `k`'s body (a partial application of `mk`) tail-calls `lp` again with seven, 1M rounds | exit 139 under 8 MB, `sum=1000009` under an unlimited stack. The binary holds two demoted copies of the seven-argument site (`call` then `ret` at `0xc5fd` and `0xd366`) against one in the source: `mk`'s own body and the `$applyn1` arm that inlines it |
| `r0` / `r1` | audit, `gcc -nostdlib -static` on `x-prologue`'s frame: an ordinary one-argument call to a leaf, 100M times, bare and wrapped in `sub rsp,16` / `add rsp,16`, best of seven, two rounds | 1.02 and 1.09 ns, then 0.91 and 0.88 ns per call: within noise on a leaf loop |

The audit's sources and binaries are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x13-audit/`,
compiled by the same `bin/chirality-bin` (`lib/` is unchanged from `75d82678`
to `d189dbbd`).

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
within noise of the six-argument loop, at 4.0 ns against 4.2 ns. `t7a`'s
checksum measures the constant stack and not the store: `t7`'s seventh
argument never changes, and `t7m`, which stores it into the dying frame,
prints the same sum. The store is shown by `t7va`, whose seventh argument
changes every iteration and prints the right sum under 8 MB, and `t7vm`, the
same patch aimed at `[rsp]`, which prints `sum=15`.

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

`records/findings.md` `FD-157` (`:5205`, in the working tree and uncommitted
at this audit) is the research the first draft owed. It reads two families.

- **LLVM's x86 lowering** makes every `tailcc` callee pop its whole area,
  LLVMX86CALL:1867 "FuncInfo->setBytesToPopOnReturn(StackSize); // Callee pops
  everything.", on the rule LLVMX86CALL:2919 "/// Callee pop is necessary to
  support tail calls.", and at a growing tail site moves the return address by
  `FPDiff` (LLVMX86CALL:2092). A result too wide for registers rides an `sret`
  pointer (LLVMLANGREF:13827), so the pop never meets a result. Each call site
  sizes from the callee's own prototype. This is Shape C.
- **GHC, MLton and Chez** run on a stack they lay out themselves, with the
  return point at the old end of the argument area, so a tail call that needs
  more words writes them further young and nothing moves. GHC sizes one `Old`
  area per procedure, "the max of all these requirements" over incoming
  parameters, tail-call arguments and results (GHCCMMEXPR:108-117). MLton
  places a tail call's arguments at offset zero of the current frame,
  MLTONBACKEND:1019 "| Tail => (Vector.new0 (), Bytes.zero, NONE)", where the
  callee's entry reads them, MLTONBACKEND:1192 "paramStackOffsets (args, #2,
  Bytes.zero)". Chez counts a tail call's frame variables into the caller's own
  `max-fv` (CHEZCPNANO:4355, :5214). Each sizes locally. This is Shape F.
- **GHC pops to its results.** At a non-tail call the new frame holds the
  arguments, "which are replaced by the return values at the return" point
  (GHCLAYOUT:641), and the continuation finds `Sp` at the youngest result
  (GHCLAYOUT:203). Callee-pops in general leaves multi-word results readable;
  only the full-area pop strands them.
- **No surveyed compiler computes a whole-image area.** None needs one: with
  the return point old, growth goes young. Under the psABI's `call`, the return
  address sits younger than the stack arguments, so growth must either move it
  (LLVM, Shape C) or have been reserved by the original caller. Shape B is the
  caller-pops answer to the layout LLVM answers callee-pops, and the fixpoint is
  what reserving ahead costs once the reservation has to cover every function
  the callee can tail-reach.

FD-157's residue stands as its own `NOT SETTLED` list: Chez's frame-pointer
restore and overflow check, MLton's amd64 entry, LLVM's x86 lowering of a wide
`tailcc` result, GHC's `SpLim` check for a grown `Old` area, and no measured
cost on an ordinary call in any source. None of it bears on Shape B's
soundness.

## 3. The delta

Measured as missing once §2 is subtracted:

1. **An in-place stack-argument store at the tail site.** No Mach piece writes
   an outgoing argument into the incoming area. `lda` halts past position 5 and
   `tca` takes only a name.
2. **An area large enough for every callee a function can tail-reach.** Today
   the area a function sits in is sized by its own arguments at the call site
   (`frame (- n 6)`, `x64/mach.chiral:1662`) and is absent when it takes six or
   fewer. Nothing computes what a function's tail calls will need. Two entries
   reach a function outside `cal` and reserve nothing: the entry stub's `call`
   (`compile-emit.chiral:106-107`) and the conformer's own `e-call`s on the
   allocation miss paths (`x64/mach.chiral:522`, `:559`, `:697`).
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
  No tail call is demoted. The argument holds only if every entry into `f` is
  a `cal` that reserved `frame(area(f))` or a tail call from a function whose
  area is at least `area(f)`. Two entries are neither today. The entry stub's
  `call` reserves nothing (`compile-emit.chiral:106-107`), so the stub reserves
  `frame(area(entry))` before it calls. The conformer's own `e-call`s to
  `arena-grow` and `nb-arena-grow` reserve nothing (`x64/mach.chiral:522`,
  `:559`, `:697`), so emit halts by name when either target's area is
  positive.
- **The fixpoint, in closed form:** `area(f)` is the largest `need` over every
  function `f` reaches by tail calls, `f` included. It is least, monotone and
  bounded by the image's largest `need`, so it terminates. Every member of a
  tail cycle gets the same area. Iterating to no change over a list costs up to
  one pass per function in the longest tail chain, and one pass over the
  strongly connected components in reverse topological order computes it
  exactly.
- **Costs:** Shape A's store piece, the fixpoint, `cal` taking the reservation,
  the entry stub's reservation, the listing conformer. At a tail site it emits
  Shape A's bytes, and mode 1 measures the growing cycle at 1.27 ns per
  transition. A call of six or fewer arguments into a function with a positive
  area gains a `sub rsp` and an `add rsp`, 14 bytes at the site, within noise
  of a bare call on a leaf loop (`r0`/`r1`), and `frame(area)` more stack for
  every level of non-tail recursion through it, unmeasured on the compiler's
  own image. Since an arm inlines its target's body, a `$applyn<n>` takes the
  largest area over every closure body of its arity, every closure call
  reserves it, and every function that tail-calls a closure inherits it.
- **Forbids:** a function whose area grows silently. That is the cost of a
  whole-image convention, and the image is already whole at `emit-program`. No
  surveyed compiler takes it (FD-157 §6), because each lays out its own stack
  with the return point old. Caller-pops is kept, so the psABI's stack layout
  holds at every call site.

### Shape C: callee pops, the return address moved on growth
- **Form:** every function with stack arguments returns with `ret imm16` over
  its own area, and `x-cal` drops its `add rsp`. A tail call to a callee with a
  larger area moves the return address and saved `rbp` down and writes the
  arguments, and a smaller one moves them up. This is `tailcc` and
  `swifttailcc`, lowered on x86 as a full-area pop (LLVMX86CALL:1867).
- **Costs:** a new return encoding, the shift sequence at every tail site whose
  areas differ, the `ret` piece taking a size. No whole-image analysis. Mode 2
  measures 1.33 ns per transition, near Shape B's.
- **Forbids, as written:** reading results from the zone after the call, since
  a `ret imm16` over the whole area leaves the words under `rsp`, past the
  128-byte red zone for a large enough return. That breaks `X2`'s results past
  the registers, which the caller reads from the zone before the pop
  (`docs/arcs/parts/emitted-speed-X2.md:239-243`). LLVM avoids the conflict by
  sending a wide result through `sret` (LLVMLANGREF:13827), which `X2` does
  not take. The refusal holds of the full-area pop and not of callee-pops in
  general: GHC's callee pops down to its results and leaves them above `Sp`
  (GHCLAYOUT:641, :203). The x86 form of that is a `ret` popping the area less
  the result words, with the results at the area's old end and removed by the
  caller after it reads them. That variant is undesigned and unmeasured here.
  Both forms depart from the psABI's caller-removes layout, which every `x-cal`
  past six follows today.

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

### Shape F: an own-stack layout, the return point at the old end
- **Form:** GHC's. The compiler keeps its own stack pointer, a call is a jump
  with the continuation's return point at the old end of the callee's area, and a
  procedure sizes one area as the largest of its incoming arguments, its tail
  calls' arguments and its results (GHCCMMEXPR:108-117, GHCX86REGS:98, :107).
  A tail call that needs more words writes them further young and nothing
  moves. MLton and Chez take the same layout (FD-157 §4, §5).
- **Costs:** a second calling convention under every function: call sites,
  prologues, returns and both conformers rewritten, and no whole-image
  analysis. Not measured.
- **Note on the layout:** the return point sits just older than the area
  (GHCCMMEXPR:108-109), which is what lets growth go young.
- **Forbids:** the psABI's `call`/`ret` and its stack layout, which every
  conformer site follows today, and with them the seams that assume it: the
  entry stub's `call` (`compile-emit.chiral:106-107`), the conformer's own
  `e-call`s (`x64/mach.chiral:522`, `:559`, `:697`), and `X2`'s two-word
  result laid out as a two-INTEGER C struct return wherever a foreign seam
  reads one (`docs/arcs/parts/emitted-speed-X2.md:233-235`). Each would need a
  bridge back to the psABI. Out of scope for a row that lifts one demotion.

## 5. The call

- **Chosen:** Shape B. It is the only shape here that keeps the psABI's
  `call`/`ret` and caller-pops and still runs every tail cycle in constant
  stack whatever its arities, which is the row's design question; Shapes C and
  F reach the same bound by leaving one or the other. Caller-pops keeps
  `X2`'s results readable from the zone before the pop; at a tail site it emits Shape A's bytes, measured within
  noise of a six-argument loop, and on a growing cycle it is the fastest of the
  three growth forms measured. Shape A is Shape B with every area equal to the
  function's own words and the demotion kept, so building B builds A's piece.
  Shape C as written, LLVM's full-area `ret imm16`, is refused by `X2`'s
  design, not by preference. That refusal does not reach callee-pops in
  general: a pop down to the results, GHC's form (GHCLAYOUT:641, :203), keeps
  `X2`'s results readable and is undesigned and unmeasured here. Shape B is
  taken over it because it keeps the psABI's caller-removes layout and measured
  faster than mode 2's pop. Shape F is out because it leaves the psABI's
  `call`/`ret` and every seam that assumes it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the incoming area always large enough? | RESOLVED: yes under Shape B, by construction | `area(f) >= area(g)` on every tail edge (§4 B). The zone is rounded to 16 bytes (`frame`, `x64/mach.chiral:53-56`), so the fit is compared in rounded bytes, which `m78` shows covers seven-to-eight already |
| 2 | What does a callee with more stack arguments than its caller do? | RESOLVED: nothing at the tail site. The area every caller reserved already holds it | Shape B. Mode 1 at 1.27 ns per transition against callee-pops at 1.33 ns and a trampoline at 2.41 ns |
| 3 | Overlap between the stores and the values they read | RESOLVED: none, the stack stores come first and read frame slots only | `stp` copies every incoming stack argument into a slot at entry (`x64/mach.chiral:1686-1689`, read in `t7` at `0xc4f3`); the stores use `rax`, which no argument register aliases, and address `[rbp+16+8k]`, which no slot below `rbp` overlaps. `t7va` prints the right sum with its seventh argument changing every iteration; `t7vm`, the store aimed at the dying frame, prints `sum=15`. `t7a` alone does not show it, since `t7m` prints `t7a`'s sum |
| 4 | `X2`'s results past the registers under a tail call | RESOLVED: `need(f)` counts result words as well as argument words, and the caller reads them before the pop as `X2` designs | `docs/arcs/parts/emitted-speed-X2.md:239-243`. A tail callee's result count equals its caller's, since the caller returns the callee's result unchanged (`tail-call-of`'s `=i dst rr`, `emit-core.chiral:434`). The callee writes its results at the area's base, where its caller's caller reads them, whatever the area's size. `tail-call-of` matches the one-word `ti-call`/`ti-ret` pair only, and `X2` carries a multi-word result by `ti-calln`/`ti-retn` (`emitted-speed-X2.md:228-231`), so a tail call with results past the registers arises only once `tail-call-of` matches `X2`'s pair as well. Whichever of `X2` and this element lands second writes that arm |
| 5 | `X3`'s guard past six arguments | RESOLVED: the guard is `X3`'s, its design already conditions it on this element, and this element writes nothing in it | `docs/arcs/parts/emitted-speed-X3.md:435` reads "refused until `X13` lifts the demotion"; `X3` is an unminted row, so nothing is deferred to it |
| 6 | `E256`'s dispatchers | RESOLVED: no special case. Dispatchers are TIFns in `emit-program`'s list and enter the fixpoint like any function. An arm inlines its target's body, so a closure body's tail calls are the dispatcher's own tail edges, and every closure call reserves the dispatcher's area | `u-arm`, `lib/lowering/upper/closconv.chiral:1426-1442`, `arm-body` `:1063-1069`; `emit-program`, `emit-core.chiral:537`. `c7` measures the path: a seven-argument tail call reached through `$applyn1` exits 139 under 8 MB today. Their areas are the measurement owed in question 8 |
| 7 | The entry routine, called from outside the image | RESOLVED: the entry stub reserves `frame(area(entry))` before its `call` and removes it after. Seeding the entry at zero is refused: it keeps a demotion on every entry tail edge into a positive area, against this design's "no tail call is demoted", and the entry's `[rbp+16]` is the stub's stack with `argc` and `argv` above it | `entry-stub-v2`, `lib/lowering/compile-emit.chiral:60-107`, the call at `:106-107`; the stub's length and call offset are fixed constants (`:42`, `:45-46`) that move with the reservation |
| 8 | How many tail sites past six the compiler's own image holds, how many grow past rounding, what areas the `$applyn<n>` dispatchers get, how many ordinary call sites gain a reservation and at what bytes, and how deep the self-compile's stack runs under the reservations | DEFERRED to this element's SPEC as its first measurement, before any build step | It needs the compiler's image in erased TAL. No build ran in this stage. `r0`/`r1` put the instructions within noise on a leaf loop, so the costs to measure are the 14 bytes per reserving site, the `frame(area)` per level of non-tail recursion, and the self-compile's time and peak stack against `C1` |
| 9 | The per-target budget of six | RESOLVED: out of scope, kept as the residue the comment names | `emit-core.chiral:425-427`. Shape B reads the budget where `x-cal` reads it today |
| 10 | Prior art for the growing case outside LLVM | RESOLVED: no surveyed compiler uses a whole-image area, and none contradicts one; each that sizes locally owns its stack with the return point old | `records/findings.md` `FD-157` (`:5205`), §2 Prior art |
| 11 | Calls the conformer emits outside `cal` | RESOLVED: their targets enter the fixpoint, and emit halts by name when a target the conformer calls by itself has a positive area, since those sites reserve nothing | `x64/mach.chiral:522`, `:559`, `:697`; `nb-arena-grow-t`, `lib/lowering/tal/sys.chiral:176` |
| 12 | A C or kernel caller reserves nothing | RESOLVED: the image is called from outside only through the entry stub (question 7), and calls nothing outside it; any later exported entry takes question 7's reservation in its own stub | `entry-stub-v2`, `compile-emit.chiral:60-107`; the conformer's calls are `cal`, `tca` and the `e-call`s of question 11 |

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
  `| E<NN> | **A tail call past the argument registers stays a jump.** At emit, a least fixpoint over the image's tail-call edges gives each function an area: the larger of its own stack argument and stack result words and the area of everything it tail-calls. Every call to a function reserves its area in the outgoing zone and stays caller-pops, so X2's results past the registers are read before the pop; the entry stub reserves the entry's area, and emit halts by name where a call the conformer makes by itself meets a positive area. A tail call writes its stack arguments into its own incoming area, which the prologue has already copied to slots, tears the frame down and jumps; no tail call is demoted. The E256 dispatchers enter the fixpoint like any function, carrying the tail edges of the bodies their arms inline | primitive | GHC's own Sp and its per-procedure Old area (GHCX86REGS:98, :107; GHCCALLCONV:130-136; GHCCMMEXPR:108-117); LLVM musttail's matching prototypes under the C convention and tailcc's guaranteed tail calls with the callee popping the whole area on x86 (LLVMLANGREF:498-505, :512-515, :13806-13830; LLVMX86CALL:1867, :2919); MLton's tail-call arguments at its frame's base (MLTONBACKEND:1019, :1192); the psABI's memory arguments at 8n+16(%rbp) (PSABILEVELS:485-500); FD-153, FD-157; none of them sizes the area over the whole image | published-pattern | requirement 1 of the emitted-speed arc through X3's St half; a seven-argument self tail call exits 139 at 1M iterations under 8 MB, 192 B a demoted iteration, and runs in 4.0 ns per iteration patched in place against 4.2 ns for six, the patched store shown correct by a changing seventh argument and its dying-frame mutant convicted; a seven-argument tail call through $applyn1 exits 139 the same way; a growing two-function cycle at 1.27 ns per transition in place, 1.33 ns callee-popped and 2.41 ns trampolined, measured 2026-11-07; designed by emitted-speed/X13 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Stack-argument tail calls: the tail-call area fixpoint before emit-program, tail-call-of without the six-argument demotion, a Mach piece writing a stack argument into the incoming area on both conformers, cal reserving the callee's area at every call, the entry stub reserving the entry's area, emit halting by name where a conformer-made call meets a positive area. Check: a native gate, the judge prog/gate-tail-stack.chiral built by judge_build and its front end tools/test/tail-stack.sh (records/author-calls.md:545-546), with rows: a seven-argument self tail call whose seventh argument changes every iteration, at 1M iterations under 8 MB, printing its checksum; a cycle of one stack word into three at 1M under 8 MB; a six-argument wrapper tail-calling a seven-argument loop at 1M under 8 MB; a closure body tail-calling a seven-argument function through $applyn1 in a 1M loop under 8 MB; a two-word X2 result through a tail call past six read correct, once X2's ti-calln is matched; the listing showing a jmp and no call at each site; mutants for the demotion restored (the first row exits 139), the area fixed at a function's own words with the fit-test demotion kept (the cycle row exits 139) and the tail-site stores addressed at [rsp] in the frame being torn down (the first row's checksum differs), each convicted; every suite subject's output unchanged; BUILD RULE to C2 == C3, since the compiler's own emission changes (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** about six files and 200 lines: `emit-core.chiral` (the fixpoint
  about 50, `tail-call-of` and the tail arm about 20), `x64/mach.chiral` (the
  store sequence and `x-cal`'s reservation about 30), `mach.chiral` (the piece
  and accessors about 10), `listing/mach.chiral` (about 10), the entry stub in
  `compile-emit.chiral` (about 10, its fixed length and call offset with it),
  and the judge with its front end and probes (about 80). The basis is the
  line counts of the pieces it extends, `x-cal` at 27 lines
  (`x64/mach.chiral:1648-1674`) and `tail-call-of` at 13 (`emit-core.chiral:428-440`),
  and `t7a`'s patch, which is five instructions at the tail site.
- **Order:** serial with every element that edits the `Mach` record, both
  conformers or `emit-core.chiral`, one at a time: after `E259`, an audited SPEC
  that adds the slot pieces to `Mach` and is being built in the working tree at
  this audit (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:59-60`),
  and after or before `E82`, an audited SPEC on the same record
  (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:130-133`),
  never beside it. After `X2`, whose results-past-the-registers zone this
  sizes and whose `ti-calln` `tail-call-of` must then match (§5 question 4).
  Before `X3`'s `St` half, which drops its guard on this element. The SPEC
  re-reads every `x64/mach.chiral` and `emit-core.chiral` line above once those
  land.
- **Related:** [[arcs/parts/emitted-speed-X2]], [[arcs/parts/emitted-speed-X3]],
  `records/findings.md` `FD-153`, `FD-157`.

Every `E#` named here is already minted: `E82`, `E256`, `E259`. The research
the first draft owed is `FD-157`.
