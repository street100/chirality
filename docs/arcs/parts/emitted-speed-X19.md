---
row: emitted-speed/X19
arc: emitted-speed
title: `rd-packed`, the fourth register discipline: slots retired, every lowered SSA vreg placed in a register by an untrusted allocator and the frame shrunk to spill slots alone, emission consuming only a placement certificate a small trusted checker has verified (`docs/implementation/reg-disciplines.md` tier rule, call 2; `docs/implementation/rd-packed-cert.md`, option A ratified 2026-08-02, zero code). The measured reason: half of every retired instruction in the ChaCha20 block is a slot load or store (`docs/benchmarks/crypto-kernel-allocation.md` §4, 13,680 of 27,360 per block), because `lib/lowering/x64/mach.chiral:7-9` gives every virtual register a stack slot and no discipline below this one removes them. Enabler `B3` (a location vocabulary: move, spill, reload) and the certificate format `B19` of `docs/benchmarks/OPT-CANDIDATES-2026-09.md` are this row's to settle; `rd-param`'s residency map in `lib/lowering/mach/emit-core.chiral:71-76` is the shape it generalizes. Opened 2026-11-08 at the author's direction to build the highest-value optimizations first
kind: primitive
origin: new
req: 2, 3, 4
status: blocked
updated: 2026-11-08
---

# emitted-speed/X19: `rd-packed`, the fourth register discipline

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `ea0adf5a` on `bin/chirality-bin` sha256 prefix
`ff0f419d6e1920a40b667c36` (2,048,376 B, `E272`'s promotion). The working tree
carried other sessions' edits under `lib/`; every `lib/` line cited below was
read in the working tree and matches `git show HEAD:` for the files cited.

## 1. The obligation

- **The row:** a program compiled under `rd-packed` keeps each lowered virtual
  register in a machine register or a spill slot that an untrusted allocator
  chose, its frame holds spill slots and nothing else, and emission takes a
  placement only after a trusted checker has accepted it for that def; a
  refused placement emits the def under `rd-param` and is reported.
- **Serves:** requirement 4 of [[arcs/emitted-speed-arc]] (`:274`), "What the
  change bought is measured on this tree's own terms", whose observable names
  "the stack-slot traffic the de-boxed lanes take" and the memory machine that
  "puts every virtual register in a slot"; requirement 3 (`:267`), "The shipping
  compiler carries a figure against a control outside this tree", whose figure
  this row moves (69.7x by the per-block slope,
  `docs/benchmarks/chacha20-gcc-control.md:22`); requirement 2 (`:261`), since
  the discipline is a transformation graded alone through `E280`'s pass set.
  The roster cell reads `2, 3, 4` (`docs/arcs/emitted-speed-arc.md:582`),
  amended from `1, 3`: requirement 1 counts allocation, which a placement does
  not touch.
- **Goal:** [[goals/emitted-speed]] condition 1 (`docs/goals/emitted-speed.md:52`)
  through requirement 3, and condition 3 (`:79`), unopened: this row builds
  `B19` and `B3` of the nine enablers
  (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:272`, `:288`), `B3` without the
  phi its row lists, which only `X18`'s joins would need.

## 2. What the tree holds

**Bank.** No bank under `docs/banks/` holds register placement. A grep of every
bank for `register alloc`, `rd-param`, `rd-packed`, `reg-disciplines`,
`placement cert` and `stack slot` returned nothing on 2026-11-08.
`docs/implementation/reg-disciplines.md:9-17` carries the refraction itself,
five shards (truthfulness tier, residency, clobber model, placement, trust
placement) each with a home, and this design reads it as the bank. A bank
built from it is owed and is outside this run's one writable file (§7). The
nearest banks: [[banks/verification]] names the producer and checker pattern
(`docs/banks/verification.md:756`), defined at
`docs/definitions/certificate-discipline.md:9-17`; [[banks/unboxed-products]]
carries the one position class this row touches (§5i).

| what exists | where | rung | reached by |
|---|---|---|---|
| the four disciplines, the tier rule and three settled calls: no default decided, a truthfulness-breaking tier takes the certificate shape, compile parameter now and profile clause later | `docs/implementation/reg-disciplines.md:19-56` | DESIGNED | the author, 2026-08-02 |
| the move-script certificate, option A: a step per instruction point keyed by the preorder walk of `TCode`, `pre` moves, `src` and `dst` locations, a spill count per function, checked by one forward walk; option B (intervals) and C (block contracts) rejected | `docs/implementation/rd-packed-cert.md:3-6`, `:69-116` | DESIGNED, ratified, zero code | nothing |
| the sub-calls: checked per compile, allocator deterministic, first-cut pool caller-saved (`rdx rsi rdi r8 r9 r10 r11`) with `rax`/`rcx` the ALU staging pair, callee-saved "a later increment" because "nothing in the measured residual needs it" | `docs/implementation/rd-packed-cert.md:118-139` | DESIGNED | nothing |
| the constant env: "register r holds constant v" threaded down the walk, a known second operand emitting the immediate form | `lib/lowering/mach/emit-core.chiral:18-68`, consumed at `:156-165` | IMPLEMENTED | every compile |
| the `rd-param` residency map: vreg resident in argreg i, killed by redefinition and by the clobber table; `res-init` empty unless its flag is on | `lib/lowering/mach/emit-core.chiral:70-141` | IMPLEMENTED, unreached | `emit-with-param` `:576-579` → `emit-param` `lib/lowering/x64/emit.chiral:14`, no caller (`docs/implementation/optimizer-inventory.md:290`) |
| `rd-param`'s five register-form Mach ops | `binr`, `binir`, `fcpr`, `fcir`, `ldr` at `lib/lowering/mach/mach.chiral:63-67`; `x-binr` `lib/lowering/x64/mach.chiral:1552`, `x-binir` `:1562`, `x-fcpr` `:1570`, `x-fcir` `:1576`, `x-ldr` `:1584` | IMPLEMENTED, unreached | as above |
| the clobber table: op key to argument-register INDICES (0=rdi..5=r9); calls and syscalls all six, the division family `{0,1,2,3,4}`, `mulhi`/`mulhu`/`bpt`/`spt` `{2,3}`, a proven-clean set, default `{3}`; `rax` outside it ("the accumulator cache's problem"), `r10`/`r11` and the callee-saved registers outside its universe | `lib/lowering/x64/mach.chiral:1395-1484`; the face `lib/lowering/mach/mach.chiral:62` | IMPLEMENTED | `emit-code`'s kills `lib/lowering/mach/emit-core.chiral:466`, `:490`, `:509`, live only with residency on |
| the memory machine: `slotd` `[rbp - 8(r+1)]`, `frame` rounding `8 * nregs` to 16, the prologue | `lib/lowering/x64/mach.chiral:7-9`, `:45`, `:53`, `:65` | IMPLEMENTED | every compile |
| the call: register args loaded from slots, a stack zone past six reserved and released inside the call's own sequence, the result stored | `x-cal` `lib/lowering/x64/mach.chiral:1668-1694` | IMPLEMENTED | every call |
| the tail call: `(t-seq (ti-call d f args) (ti-ret d))`, args placed, frame torn down, `jmp`; demoted past six args | `tail-call-of` `lib/lowering/mach/emit-core.chiral:423-446`; `x-tca` `lib/lowering/x64/mach.chiral:1075` | IMPLEMENTED | every compile |
| the emitter's walk: tree-shaped, each branch handed its parent's facts, fused compare, lookup table, jump table | `emit-code` `lib/lowering/mach/emit-core.chiral:448-522`; `fused-of` `:385`, `table-of` `:294`, `jtb-codes` `:343` | IMPLEMENTED | every compile |
| the erased IR the certificate ranges over: `TInstr` fourteen constructors, `TCode` three, `TIFn` with `nparams` and `nregs` | `lib/lowering/tal/ir.chiral:20-37`, `:44-49`, `:51-52` | IMPLEMENTED | every compile |
| the typed SSA IR and its checker: `Block`, `TalTerm`, `TFn`, `TalSig`; `ck-fn` threading a register environment down the tree; outside the compiler closure by PRB-70 | `lib/lowering/tal/ssa.chiral:27-47`; `lib/lowering/tal/check.chiral:276`, `:299`, `:335`; `docs/benchmarks/OPT-CANDIDATES-2026-09.md:490-494` | IMPLEMENTED | `prog/optimizer-census.prog` |
| the shipping emit entry and the byte peephole: `emit` is `emit-with-peep … x64-peep`; pattern A drops a reload of the slot just stored, pattern B turns it into `mov rcx, rax`, both sound on any fall-through pair | `lib/lowering/x64/emit.chiral:11`; `lib/lowering/compile-emit.chiral:394`; `x64-peep` `lib/lowering/x64/mach.chiral:1251-1263`, `:1341` | IMPLEMENTED | every compile |
| the arena's grow stub saves and restores `rcx rsi rdi rdx r8 r9 r10 r11` around `nb-arena-grow`, so `galo`/`gbnw` clobber `rax` and `rcx` alone; `nb-arena-grow` is hand TAL | `lib/lowering/x64/mach.chiral:545-561`; `lib/lowering/tal/sys.chiral:177` | IMPLEMENTED | every growing allocation |
| the rule that no encoding touches `rbx` or `r12`-`r15`, stated in the division fixup's comment; that every encoding honours it is unmeasured, and gate row T measures it (§5h) | `lib/lowering/x64/mach.chiral:167-169` | stated | every compile |
| the residual tracer: slot loads and stores classed as REX.W `8b`/`89`/`8d` on `[rbp+disp32]` | `tools/bench/step-count.py`; `tools/bench/crypto-kernel.sh trace`; `docs/benchmarks/crypto-kernel-allocation.md:342-437` | built, `E282` | by hand |
| the pass set as a value with `p-peep` and `p-param`, one emit entry `emit-opt peep rp` | `docs/elements/specs/E280-pass-set-grade-SPEC.md:79-80`, `:90` | specced, `E280` | nothing yet |
| the n-ary return: results 0 to 6 in `rax rdx rdi rsi rcx r8 r9`, then the zone | `docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:121-125` | specced, `E263` | nothing yet |
| the tail area: a tail call past six writes its stack arguments into its own incoming area | `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:34-50` | specced, `E266` | nothing yet |
| product unboxing across direct calls over `E263`'s return; the transparent one-field type | `docs/elements/ledger.md:517-518` | specced, `E264`, `E265` | nothing yet |
| join points: lexical, non-recursive; the X18 design names this row's checker as owing option C's entry map at each join, "about 40 lines" | `docs/arcs/parts/emitted-speed-X18.md:269` | designed, `X18` | nothing |
| the called-once inliner, blocked on F1: an inline adds the callee's `nregs` slots to a recursive caller's frame | `docs/arcs/parts/emitted-speed-X11.md` §8 F1; `records/author-calls.md:767` | designed, blocked | nothing |
| a lowering skip carried as a value with the def's name and a closed reason | `lib/lowering/skip-diag.chiral:15-16` | IMPLEMENTED | every compile |

**Three citations in the ratified document are stale, measured today.** Fact 1
cites `lib/tal-ir.chiral:41-46`; `TCode` is at `lib/lowering/tal/ir.chiral:44-49`.
Fact 2's single-assignment evidence is `optimize.py`'s
`_check_single_assignment` (`docs/implementation/rd-packed-cert.md:37-39`),
evicted with the Python backend; the tree states the property only in a
comment, "lowered SSA never does" (`lib/lowering/mach/emit-core.chiral:73-74`).
Fact 3 cites `mach-x64.chiral`; the table is at
`lib/lowering/x64/mach.chiral:1463`. The homes and the gate it names,
`scaffold/chirality/regalloc.py` and `test_regdisc.DISCIPLINES`
(`:134-139`), are gone (`docs/implementation/optimizer-inventory.md:328`). The
format the author ratified is unaffected; its ground moved.

### Probe 1: where sB's slot moves are, function by function

`sB` (`tools/bench/crypto-kernel.sh:42-53`) is `qround`'s arithmetic with the
four lanes as parameters across a self tail call: one `arx` body per quarter
round, which calls `add32` four times and `rotl32` four times
(`lib/crypto/chacha.chiral:23-29`), each of which calls the top-level
constant `M32` (`:21`) as a function. `arx` alone in a program was compiled by
`bin/chirality compile` under `tools/contain/contain.sh` (21 MB peak), the ELF
disassembled linearly with `objdump -D -b binary`, functions split at
`push rbp; mov rbp, rsp`, and slot moves classed exactly as `E282` classes
them. Two compiles, under binaries with sha256 prefixes `05e5a733` and `ff0f419d`,
gave byte-identical ELFs.

| function | runs per quarter round | instructions | slot loads | slot stores |
|---|---|---|---|---|
| `arx`, taken path | 1 | 82 | 31 | 24 |
| `add32` | 4 | 18 | 4 | 5 |
| `rotl32` | 4 | 31 | 9 | 9 |
| `M32` | 8 | 8 | 0 | 1 |
| per quarter round | | 342 | 83 | 88 |
| per block, x 80 | | **27,360** | **6,640** | **7,040** |

The products reproduce `sB`'s traced row exactly (`docs/benchmarks/crypto-kernel-allocation.md:383`):
27,360 instructions, 6,640 loads and 7,040 stores per block. So the static
model accounts for every traced slot move, and a prediction built on it is a
count, with no attribution left over. Two facts follow. **The hot loop calls**:
eight calls per `arx` body and one more inside each callee, so the ratified
sub-call's premise, "the hot loops are self-tail-calls; calls that kill
caller-saved are outside them" (`docs/implementation/rd-packed-cert.md:130-133`),
is false on the workload this row exists for. And `arx`'s frame is 240 B
(`sub rsp, 0xf0`) for at most four values live across any one call.

### Probe 2: the compiler's own image

A linear `objdump` of `bin/chirality-bin` (`ff0f419d…`) decodes 346,323
instructions, 57,449 of them slot loads and 46,379 slot stores, by the same
class: 30% of the instructions, and at 7 B each about 727 KB of the 2,048,376 B
file. Data regions are decoded too, so the instruction total is an
overcount; the slot pattern is specific enough that the slot counts are not.

### Prior art

- **CompCert validates an untrusted allocator per function**, pinned:
  `COMPCERTALLOC:13 "(** Register allocation by external oracle and a posteriori validation. *)"`,
  `:1355 "Parameter regalloc: RTL.function -> res LTL.function."`, cited in
  `records/findings.md` FD-19 (`:196`). Its validator works over equations
  between pseudo-registers and locations (`COMPCERTALLOC:363-365`) solved
  backward to a fixpoint, `:1252 "(** The backward dataflow solver is an instantiation of Kildall's algorithm. *)"`,
  because its code has joins and loops. Those two lines are in the pin and in
  no FD row yet. The tree's code has neither (fact 1), which is why option A's
  check is one forward walk with no fixpoint. The Rideau and Leroy paper itself
  is unpinned, research owed (§7).
- **The SysV callee-saved set**, pinned: `PSABILEVELS:457-459`, "Registers
  \RBP, \RBX and \reg{r12} through \reg{r15} ``belong'' to the calling function
  and the called function is required to preserve their values", with the
  register table at `:735-770`. No FD row cites `:457-459` yet.
- Linear scan over SSA or a tree, the Linux kernel's syscall clobbers, LLVM's
  and GCC's call-clobber tables, a sequential schedule for a parallel move, and
  Cranelift's allocation checker are unpinned, research owed (§7). No claim
  below rests on them.

## 3. The delta

Subtracting §2, what is missing:

1. **A location vocabulary** (`B3`). `TInstr` names vregs; nothing names a
   machine register, a spill slot or an incoming stack word as the place a
   value lives, and no IR has a move (`docs/implementation/optimizer-inventory.md:138-139`).
2. **The certificate as data** (`B19`): the `Loc`, move, step and per-function
   types option A describes, in chirality.
3. **The checker**: trusted, in the compiler closure (it runs per compile, so
   PRB-70's exclusion of `lowering/tal/check` does not cover it), sound without
   relying on single assignment, since fact 2's evidence is spent.
4. **The clobber table over the whole register file**: `rax`, `r10`, `r11`
   and the callee-saved registers enter the universe; the face changes from
   argument indices to machine registers, and `rd-param`'s kill test maps
   through the argument order.
5. **The allocator**: untrusted, pure, deterministic, with callee-saved homes,
   because Probe 1 measures calls inside the hot loop.
6. **Emission that consumes a placement**: Mach operands that name a location,
   one move op, a frame sized by spill words, and an emit mode that checks
   before it emits and falls back per def.
7. **A native gate** (`records/author-calls.md:546`) with run mutants on the
   checker (`:549`), and the measurement requirement 4 asks for.

What is built and reused unchanged: the walk order and its shape predicates
(`tail-call-of`, `fused-of`, `table-of`, `jtb-codes`), the constant env,
`rd-param` as the fallback, `x64-peep`, `op-bytes`, the tracer.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: the ratified move script, one element, the checker built first

- **Form:** option A as ratified (`docs/implementation/rd-packed-cert.md:69-100`),
  in chirality: types in a leaf module, a trusted checker, an untrusted
  allocator, and an emit mode that runs the checker on each def's certificate
  and emits it, or emits the def under `rd-param` and records the refusal.
  Built in the order checker, allocator, emission, each step gated.
- **Costs:** about 2,400 lines over fourteen files and a samples directory
  (§6); every image changes once the discipline ships (§5g); compile time grows by an allocator and a checker
  per def, unmeasured.
- **Forbids:** a placement reaching bytes unchecked; liveness, intervals or
  dominance inside the trusted base; a default chosen silently.

Two forks sit inside Shape A, and each has its own candidates.

**A-i, how a Mach operand names a location.**

| candidate | form | cost | forbids |
|---|---|---|---|
| A-i-1, a `Loc` sum through the existing ops | every slot-taking Mach field takes `Loc`; the truthful disciplines pass `(l-slot r)`, which encodes the bytes they emit today; about eight x64 leaf encoders (`x-load-rax`, `x-store-rax`, `x-load-rcx`, `x-load-rdx`, `x-load-arg`, `x-store-arg`, `x-load-sysarg`, `x-alo-fields`) dispatch on it; one new field `mv` | about 30 field types retyped on two conformers; emit-core's call sites wrap | a register confused with a slot, by type |
| A-i-2, `I64` codes through the existing ops | a negative operand means a register | the smallest edit | nothing by type: a sign convention between two trusted files |
| A-i-3, a parallel register-form family | the `binr` precedent extended to every op | about 30 new fields per conformer | nothing new; duplicates every op |

**A-ii, the register pool.**

| candidate | homes | cost | sB slot moves per block (Probe 1 model) |
|---|---|---|---|
| A-ii-1, caller-saved only, as ratified | `rdx rsi rdi r8 r9 r10 r11` | the ratified first cut | 3,040 |
| A-ii-2, plus callee-saved | also `rbx r12 r13 r14 r15` | the checker's exit obligation, about 20 lines (§5b O5) | 1,920 |

### Shape B: the checker only, the allocator later

- **Form:** this element builds the vocabulary, the checker and the emit mode;
  the only certificates are the identity placement (every vreg in its own slot)
  and `rd-param`'s residency restated as a certificate. The allocator is a
  second row.
- **Costs:** two elements and two promotions; zero slot moves removed by the
  first, so requirement 4's measurement has nothing to measure until the
  second lands.
- **Forbids:** nothing Shape A permits. It defers the bytes the author named as
  the highest-value change, and Shape A already builds the checker first and
  gates it alone at step 1.

### Shape C: a trusted allocator, no certificate

- **Form:** a fifth plugin under the trusted-emitter story: the allocator's
  output goes straight to the Mach.
- **Costs:** about 460 lines less (no checker, no types); the allocator's
  liveness and spill logic, about 550 lines of heuristic, enters the trusted
  base, and a liveness defect is a silent miscompile caught only by the
  differential corpus.
- **Forbids:** swapping the strategy without re-trusting it.
- **Refused by the tier rule:** "truthfulness-breaking tiers (rd-packed)
  graduate to the certificate shape ... outside the TCB"
  (`docs/implementation/reg-disciplines.md:48-51`), and the author ratified
  the certificate over it (`docs/implementation/rd-packed-cert.md:3-6`).

## 5. The call

- **Chosen:** Shape A, with A-i-1 and A-ii-2. Shape A is the ratified format
  built whole, checker first. A-i-1 holds the register and slot distinction in
  the type at the one seam both trusted halves meet (`PRINCIPLES.md` §4, the
  safe path the cheap path),
  for about thirty one-line retypes. A-ii-2 because the sub-call that deferred
  callee-saved homes states its own condition, "nothing in the measured
  residual needs it", and Probe 1 measures that the residual does.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does `rd-packed` become the shipping discipline for lowered defs once Phase 98 is green? | **NEEDS-AUTHOR** (`records/author-calls.md:776`) | `docs/implementation/reg-disciplines.md:40-44`, "A default gets chosen only when some tier forces a real cost." This tier forces one: slots stop being truthful, and the audit and DDC discipline (`rd-truthful`, `:21-23`) becomes a named non-default. **Recommended: yes**, for lowered defs, with `rd-truthful` and `rd-param` kept in `E280`'s pass set. Steps 1 to 4 of §6 do not depend on the answer; step 5 does |
| 2 | The certificate's content and grain | RESOLVED: §5a | `docs/implementation/rd-packed-cert.md:69-84`, ratified |
| 3 | Callee-saved homes in this element | RESOLVED: yes (A-ii-2) | the sub-call's condition at `docs/implementation/rd-packed-cert.md:130-133` is measured false by Probe 1; the obligation is the `csv` exit check of §5b, small enough to sit in the first cut |
| 4 | How a Mach operand names a location | RESOLVED: A-i-1 | §4 table; the ratified TCB delta is "a handful of new reg-form Mach ops" (`:63-64`), and a retyped operand is fewer than a parallel family |
| 5 | Where the checker lives | RESOLVED: `lib/lowering/mach/place-check.chiral`, in the compiler closure | it runs per compile (`:120-121`); PRB-70 kept `lowering/tal/check` out because nothing on the shipping path calls it (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:490-494`); this checker is called |
| 6 | What a refused certificate does | RESOLVED: that def emits under `rd-param`, and the refusal travels as a value with the def's name, the walk index and the reason, reported where `E97`'s skips are (`lib/lowering/skip-diag.chiral:15-16`) | the ratified "Rejection is an alarm at compile time, never a miscompile" (`:92-94`) holds: the alarm is the report and gate row A2, and no unchecked placement reaches bytes |
| 7 | Single assignment | RESOLVED: the checker does not assume it | a def kills every other location naming its vreg, the cenv rule (`lib/lowering/mach/emit-core.chiral:21-23`). The scope stays the ratified one, lowered defs only, with the hand library on its own emission (`docs/implementation/rd-packed-cert.md:40-43`): the emit mode hands no hand-TAL def to the allocator, whether or not it happens to be single-assignment, and the allocator also declines any lowered def that is not |
| 8 | How the discipline is named | RESOLVED: `p-packed` in `E280`'s `Pass` sum and a fifth arm of `emit-opt` | call 3, compile parameter now (`docs/implementation/reg-disciplines.md:52-56`); `E280` is the parameter (`docs/elements/specs/E280-pass-set-grade-SPEC.md:79-80`). The `(regs …)` clause stays `records/author-calls.md:769`'s |
| 9 | Order against the specced elements | RESOLVED: after `E263`, `E266`, `E265`, `E264` and `E280`; before `X18` | every one edits `emit-core`, a Mach or `x64/mach` (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:24-27`); `X18` lands after this row by its own recommendation (`docs/arcs/parts/emitted-speed-X18.md:269`) |
| 10 | A bank for register placement | DEFERRED(§7, the session) | the skill builds one before continuing; this run writes one file. `reg-disciplines.md:9-17` stands in |
| 11 | Which registers form the reserved class O9 keeps from lowered code, and how many | **RESOLVED 2026-11-08** by [[decisions/decision-register-schema]] (`records/author-calls.md:777` ruled): `R` is empty in the general registers; the vault is `DR0` to `DR3` at ring 0, outside the allocator's file, so O9 holds by construction and the prediction stays at 1,920, raised by the DESIGN audit 2026-11-08; blocks the mint | the register schema, `docs/decisions/decision-register-schema.md`, not yet written; the direction is the register root of `ownership-and-trust/O14` (`docs/arcs/ownership-and-trust-arc.md:67`) and the vault proposal at `records/author-calls.md:662`, `unreviewed`. O9 cites the schema by path once it exists. Its size moves §5f's prediction |
| 12 | Where the secrecy label reaches an erased vreg, so O10 has a set to check | **RESOLVED 2026-11-08** as policy by [[decisions/decision-register-schema]] (`records/author-calls.md:778` ruled): never, under any profile; the mechanism is this design's: a label bit on the lowered type set by the lowering from the surface secrecy type (option a), owed to the SPEC, raised by the DESIGN audit 2026-11-08; blocks the mint | `TIFn` carries no label (`lib/lowering/tal/ir.chiral:51-52`); the label's shape is open at `records/author-calls.md:680` and its interim source, a declared table of secret inputs, at `:726`, both `unreviewed`. Until a producer exists the set is empty and O10 checks nothing |

### 5a. The certificate: content and grain

A leaf module `lib/lowering/mach/place.chiral`, imported by checker, allocator
and emitter:

    Loc  := (l-reg r)      ; machine register, x86 number 0..15
          | (l-slot s)     ; frame word s: [rbp - 8(s+1)], slotd's formula
          | (l-inarg k)    ; the caller's stack word for argument k >= 6: [rbp + 16 + 8(k-6)]
          | (l-imm)        ; the operand the emitter takes as its known constant
    Mv   := (mv v from to) ; vreg v moves; v < 0 names a callee-saved register's entry value
    Step := (step pre srcs dsts)   ; (List Mv) (List Loc) (List Loc)
    Cert := (cert nspill entry steps)  ; I64 (List Mv) (List Step)

- **Grain:** one `Step` per point of the canonical preorder walk `emit-code`
  already takes (`lib/lowering/mach/emit-core.chiral:448-522`): an instruction
  of a `t-seq`; a `ti-ret`; a tail-call pair as one step; a `ti-tcase`'s
  dispatch, then for each arm one step whose `dsts` are the bind locations and
  whose `pre` runs after the binds, then the arm's own steps; then the
  default. The walk shape is decided by the emitter's own predicates, which
  the checker and the allocator import, so the three agree by construction.
- **Per instruction point:** `pre` moves run first, each one a single move;
  `srcs` name where each operand is read; `dsts` where each result lands. The
  map from vreg to location at any point is what the walk computes from the
  entry map and the steps, so the certificate states the moves and the
  checker derives the map, as ratified (`:75-80`).
- **At a call:** the args sit in their argument registers after `pre` (args
  past six in any location, which the Mach copies to the zone); `dsts` 0 to 6
  are the result registers, `rax` for one result and `E263`'s order for
  several. A result past the seventh is read by the Mach out of the zone into
  its `dsts` location inside the call's own sequence, before the zone is
  popped, as `E263` has the caller read it at `[rsp + 8(k-7)]`
  (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:121-125`), so
  that `dsts` entry may be any location O7 admits. The next step's `pre` moves
  results out.
- **At a return and a tail call:** `pre` places results (or arguments) and
  restores callee-saved values. Result `k` past the seventh is placed in
  `(l-inarg (k-1))`, which is `E263`'s `[rbp + 16 + 8(k-7)]`. The parallel
  move is a sequence of single moves, each checked, a cycle broken through a
  scratch location (`:81-84`).
- **At entry:** `entry` moves place parameters from their ABI locations and
  save the callee-saved registers the def uses into spill slots, so the tracer
  counts the saves as the slot moves they are.
- **Rematerialization:** `(mv v (l-imm) to)` writes a constant, admitted when
  the constant env knows `v` (`docs/implementation/rd-packed-cert.md:143-146`, the ratified residue, now in).

**Departures from option A as ratified.** Each is named with its reason; none
changes the format's shape (a move script keyed by the preorder walk, checked
by one forward walk).

| ratified | here | reason |
|---|---|---|
| first-cut pool caller-saved, callee-saved "a later increment" (`docs/implementation/rd-packed-cert.md:126-133`) | callee-saved homes in the first cut, O5's exit check | the sub-call's own condition, "nothing in the measured residual needs it", is measured false by Probe 1; the sub-calls are filed as "decidable; checked against code, not taste" (`:118`) |
| `loc := (reg r) \| (slot s)` (`:78`) | adds `(l-inarg k)` and `(l-imm)` | incoming stack words are homes and `E266`'s tail area is written through them; `(l-imm)` carries the constant env's immediates and rematerialization |
| `dst: loc`, one result (`:77`) | `dsts`, a list | `E263`'s n-ary return and the binds of an arm |
| per function `spill-slots n` and the used register set (`:80-81`) | `nspill` and `entry` moves; no used-register set | the saves are explicit moves the checker sees, and O5 checks every callee-saved register at every exit, so a used set adds nothing to check |
| remat "addable later" (`:143-146`) | in the first cut | `(l-imm)` already exists for operands; the move form is one more arm |
| checker "beside the tal checker", allocator `scaffold/chirality/regalloc.py`, gate `test_regdisc.DISCIPLINES` (`:134-139`) | `lib/lowering/mach/place-check.chiral` and `place-alloc.chiral`, Phase 98 | the tal checker is outside the compiler closure (PRB-70) and this checker runs per compile; the Python homes and the gate are gone (`docs/implementation/optimizer-inventory.md:328`) |
| "result in rax" in the property (`:55`) | `E263`'s seven result registers and the zone | `E263` is ordered before this element (question 9) |

### 5b. The checker: obligations and budget

One forward walk in lockstep with the steps, carrying a map from location to
vreg, branches handed copies, no merge (fact 1). Initial map: parameter k in
argument register k, past six in `(l-inarg k)`; each callee-saved register r
holding the pseudo-vreg `-1 - r`. Every failure returns a refusal, the walk
index, the vreg and the location, a closed sum like `SkReason`; nothing halts.

- **O1, every read sees its vreg.** Each `srcs` location holds the operand's
  vreg in the map; an `(l-imm)` source is admitted only where the constant env
  holds it. The checker threads emit-core's own `cenv-step`
  (`lib/lowering/mach/emit-core.chiral:46-62`), the function the emitter
  threads, so the fact it admits an `(l-imm)` on is the fact the emitter
  encodes.
- **O2, every move is from a holder.** A move's `from` holds `v`; `to` then
  holds `v` and loses what it held. A fill from a slot never stored on this
  path fails here.
- **O3, the clobber table at every op, call and syscall.** After the reads, every
  register in the op's widened clobber set is dropped from the map; then the
  `dsts` are written. No source may lie in the op's own clobber set, which
  covers every scratch an encoding writes before it reads an operand (`rax`
  and `rcx` for every ALU op, `rdx rsi rdi r8` for the division family, `rdx`
  for `bpt`/`spt`). A call drops every caller-saved register; a syscall drops
  `rcx`, `r11` and the six syscall argument registers
  (`lib/lowering/x64/mach.chiral:1407-1409`). Every Mach field the walk emits
  answers a key, the shape fields (`lsc`, `lsb`, `cjne`, `fld`, `fcp`, `fjc`,
  `ltb`, `jtb`, `ret`, `tca`) included as they are today
  (`lib/lowering/x64/mach.chiral:1427-1429`), and the new `mv` answers its
  own: a move between two memory locations passes through a staging register,
  which its set names. A step's `dsts` are pairwise distinct, and where the
  encoding writes one `dsts` entry before a later read in the same step (the
  binds of an arm each reading the scrutinee, the zone results a call copies
  out) no earlier `dsts` entry may be a location a later read takes.
- **O4, the calling convention at a call.** Argument k below six is in its
  argument register; `dsts` 0 to 6 are the result registers in `E263`'s order.
- **O5, the calling convention at a return and a tail call.** Results 0 to 6
  are in the result registers and result `k` past them in `(l-inarg (k-1))`;
  every callee-saved register holds its own entry value
  `-1 - r`; a tail call's arguments are placed and a write to `(l-inarg k)`
  has overwritten only a word nothing later reads, which O1 then enforces.
  This one check is all callee-saved homes add.
- **O6, truthfulness.** `rd-packed` declares the tier "never"
  (`docs/implementation/reg-disciplines.md:13`): no slot owes the real state at
  a label or a call, so the convention of O4 and O5 is the whole boundary
  contract, and the checker restores nothing else. O6 adds no refusal and so
  no gate row of its own. The contract is what makes the per-def fallback
  sound in both directions. A packed caller of an `rd-param` or `rd-cache`
  callee meets the convention by O4 and keeps nothing in a caller-saved
  register across the call by O3; the callee preserves the callee-saved
  registers because no encoding it emits touches them, which row T measures.
  A param caller of a packed callee places SysV arguments and reads `rax` and
  `E263`'s registers, which O5 delivers, and holds nothing in a callee-saved
  register, which O5 restores anyway. A tail call either way leaves through
  `x-tca`'s teardown with O5 met.
- **O7, the frame and the register file.** Every `(l-slot s)` has
  `0 <= s < nspill`; every `(l-inarg k)` names an argument the def has, or a
  word of `E266`'s area, `area(f)`, the largest stack-argument or
  stack-result need over the functions `f` reaches by tail calls, `f` included
  (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:48-50`),
  at a tail call or a return; every `(l-reg r)` names a register of the widened
  clobber table's universe, which holds neither `rsp` nor `rbp`, so no
  certificate parks a value in the frame's own pointers.
  The Mach maps slot s by `slotd` inside `frame nspill`, and the call zone is
  below `rsp` inside a call's own sequence (`lib/lowering/x64/mach.chiral:1668-1694`),
  so the spill words are disjoint from both by arithmetic.
- **O8, the shape.** The step list matches the walk: a short, long or
  mis-shaped list (an arm count, a bind count) is a refusal.
- **O9, the reserved class.** ⚑ Owed before mint (question 11). The schema
  names a set R of registers lowered code never touches. Every `(l-reg r)` in
  a certificate lies outside R, and the checker refuses any def whose steps
  take an op whose widened clobber set meets R, since an encoding that writes
  a vault register breaks it whether or not the allocator chose it. So R must
  be disjoint from every register an encoding writes: today that leaves the
  callee-saved registers and the register files no encoding names (vector,
  debug), and row T measures the disjointness. R comes out of the pool before
  the allocator runs; the checker reads R from the Mach, the one place the
  schema's register names land.
- **O10, the never-spill class.** ⚑ Owed before mint (question 12). Given the
  def's set L of labelled vregs, the checker refuses a certificate that puts a
  member of L in an `(l-slot s)`, an `(l-inarg k)`, a call's zone or a result
  past the seventh. The check is not local in two places, and both are part of
  O10. A callee saves the callee-saved registers it uses into its own frame
  (§5a, entry), and no callee can see its caller's labels, so a member of L
  live across a call may sit only in R; in any other callee-saved register a
  callee would spill it. And the arena grow stub pushes `rcx rsi rdi rdx r8 r9
  r10 r11` (`lib/lowering/x64/mach.chiral:545-561`), so at an `alo` or `bnw`
  step no member of L may sit in those registers. A preemption that writes the
  register file to kernel memory is out of the checker's reach; `O14`'s
  preemption-disabled critical sections own it.

Liveness is the allocator's: a value dropped too early fails O1 at the read
that needed it, with the walk index (`docs/implementation/rd-packed-cert.md:96-100`).

**Budget, as a trusted piece:** the checker and the types at most 460 lines,
counted by `wc -l` when built; the reference sizes are the residency map and
constant env together, about 125 lines (`lib/lowering/mach/emit-core.chiral:18-141`),
and the typed TAL checker, 357 lines (`lib/lowering/tal/check.chiral`). An
overrun is reported by the step that causes it and re-sized in the SPEC.
O9 and O10 add about 40 lines inside the same 460.
The checker is not the whole trusted delta. The emission edits of steps 3 and
4 (about 490 lines over `mach.chiral`, `x64/mach.chiral`,
`listing/mach.chiral`, `emit-core.chiral` and `emit-packed.chiral`) and the
widened clobber table (about 60) are trusted as the Mach and emit-core are
today, by conformance and the differential rows; the ratified text counts
that part as "a handful of new reg-form Mach ops"
(`docs/implementation/rd-packed-cert.md:63-64`), and A-i-1 makes it about
thirty retyped fields instead. The allocator, about 550 lines, stays outside
the trusted base, as the tier rule requires
(`docs/implementation/reg-disciplines.md:48-51`).

### 5c. The allocator

`lib/lowering/mach/place-alloc.chiral`, a pure function from a `TIFn` and the
Mach's tables to `(Maybe Cert)`, deterministic for D-2
(`docs/implementation/rd-packed-cert.md:122-125`). Untrusted: it may be wrong,
and the checker refuses it.

- **Liveness in one pass:** with no joins, live-in of a sequence is the rest's
  live-in less the def plus the uses, and of a case the scrutinee plus each
  arm's live-in less its binds. One bottom-up pass, no fixpoint. Under `X18`'s
  joins, non-recursive and lexically scoped, a join body is analysed before
  its scope and the pass stays single.
- **Assignment, linear scan over the tree first:** top-down along each path;
  a def takes a free register, hinted toward its next use's ABI position; a
  value live across a call takes a free callee-saved register, else a spill
  slot; under pressure the value with the furthest next use spills. Each arm
  starts from its parent's assignment, so no reconciliation exists to get
  wrong. Spill slots are reused across disjoint lifetimes, which is `A92`'s
  frame compaction.
- **Declines** a def that is not single-assignment. Hand-TAL defs never reach
  it: the emit mode keeps them on their own emission by origin, the ratified
  scope (`docs/implementation/rd-packed-cert.md:40-43`), since a hand def that
  happens to be single-assignment is still not a lowered one.
- **Swappable:** any function of the same type replaces it; the gate's mutant
  allocators are such functions.

### 5d. Emission

- **The Mach** (`lib/lowering/mach/mach.chiral:31-69`): slot-taking fields
  take `Loc` (A-i-1), one field `mv` moves a location to a location, `pro`
  takes a frame-word count. The x64 conformer's leaf encoders dispatch on the
  `Loc`: a register is a 3-byte `mov`, a slot keeps today's 7-byte form, an
  incoming word uses `x-load-rax-rbp`'s displacement (`:97`, `:101`), and
  same-register moves emit nothing. `rax` and `rcx` stay the staging pair, so
  `op-bytes` and every op body are reused unchanged
  (`docs/implementation/rd-packed-cert.md:126-130`). The listing conformer
  prints the `Loc`.
- **The walker** stays one: `emit-code` takes each instruction's operand
  locations from the placement. Under `rd-cache` and `rd-param` the placement
  is the identity, every vreg in `(l-slot r)` with no moves, which encodes
  today's bytes; under `rd-packed` it is the certificate's step, `pre` moves
  emitted through `mv` before the instruction.
- **The mode beside `rd-param`:** `lib/lowering/mach/emit-packed.chiral` runs the
  allocator and the checker per def and hands an accepted certificate to the
  walker, or emits the def under `rd-param` with the refusal recorded. The
  checker sits inside the consumer, so no route from allocator to bytes skips
  it. emit-core imports neither new module, so there is no import cycle.

### 5e. Interactions

- **`x64-peep`:** patterns A and B match a slot store and a reload of the same
  slot on a fall-through pair (`lib/lowering/x64/mach.chiral:1251-1263`); under
  `rd-packed` they fire on a spill and its adjacent fill and stay sound. A
  pattern for `mov rax, r` after `mov r, rax` is residue (§7).
- **The constant env:** keyed by vreg, valid at every location; a constant
  operand taken as an immediate is `(l-imm)` in the certificate and needs no
  register, so constants used only as immediates take no home.
- **Tail calls and `E266`'s stack-argument area:** incoming stack parameters
  are `(l-inarg k)` and may stay there as homes; a tail call past six writes
  `(l-inarg k)` through `pre` moves, each checked, so the overlap between
  outgoing writes and still-needed incoming words is O1's to refuse.
- **`E263`'s n-ary return:** a call's `dsts` and a return's sources are the
  result registers in `rax rdx rdi rsi rcx r8 r9` order, then the zone. `rcx`
  is result 4 and the staging register: every op's clobber set holds it, so a
  result left there past the next op is refused at its read.
- **`E264`'s unboxed products:** the fields cross as ordinary arguments, the
  first six in `rdi rsi rdx rcx r8 r9` and the rest in the zone, and come back
  as `E263`'s results. No obligation is added; the fields live in registers on
  both sides, which is where this row and `E264` compound.
- **`E265`:** a transparent one-field value is one word, placed like any other.
- **Without `X18`:** every non-tail `case` is outlined into its own function,
  so it is a call boundary (`docs/arcs/parts/emitted-speed-X18.md` §2); values
  live across it take callee-saved homes or spill. **With `X18`:** a join keeps
  the continuation in the same function, its parameters carried by `pre` moves
  in registers, and the checker owes an entry map per join, option C
  (`docs/implementation/rd-packed-cert.md:111-116`), which `X18`'s element builds.
- **What a call boundary costs under `rd-packed`, for `X11`:** each value live
  across a call costs nothing more where it holds a callee-saved register,
  whose save and restore are paid once per activation, or one spill store per
  def and one fill per later use. An argument costs a register move, a fill, or
  nothing when it already sits in position. The frame is the spill words and
  the saves: Probe 1's `arx` has at most four values live across any call, so
  240 B becomes 32 B. An inline into a recursive caller then grows the frame
  only by the spill words the merged body adds beyond the callee-saved
  registers, which F1's premise, "this backend gives every register its own
  slot", no longer describes. `X11` revisits F1 against that once this ships.

### 5f. Predicted drop, on the row's own figure

From Probe 1's model, per quarter round, then per block:

| function | runs per qr | today ld + st | A-ii-1, caller-saved | A-ii-2, chosen |
|---|---|---|---|---|
| `arx` | 1 | 55 | 22: four parameters and seven results spilled, eleven fills | 8: four callee-saved saves at entry, four restores before the tail `jmp` |
| `add32` | 4 | 9 | 2: one value across the `M32` call | 2 |
| `rotl32` | 4 | 18 | 2 | 2 |
| `M32` | 8 | 1 | 0 | 0 |
| per qr | | 171 | 38 | 24 |
| **per block** | | **13,680** | **3,040** | **1,920** |

**Prediction: `sB`'s slot moves fall from 13,680 to 1,920 per block, 86%,**
with four callee-saved homes free. O9 takes R out of the pool first: if R
leaves fewer than four of `rbx r12 r13 r14 r15`, `arx`'s values live across
a call spill as under A-ii-1, and the figure lies between 1,920 and 3,040,
fixed once question 11 names R. `sB`'s lanes carry no label today, so O10
does not touch the prediction; labelled lanes would have to sit in R across
every call.

Instructions per block stay near 27,360, within 10%: under the staging pair a
removed slot move becomes a register move, and the saving is memory traffic
and store-to-load latency on the loop-carried chain
(`docs/implementation/rd-packed-cert.md:25-29`). No wall-clock figure is
predicted. Two refinements would go further and are residue: a self tail call
entering after the saves (1,280 per block), and `M32` evaluated once as data
(`D9`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:381`). `sA`, the whole block,
is not predicted: its serialization tail runs through hand TAL, which this row
leaves on its own emission, and the ELF has no symbols to apportion it
(`docs/benchmarks/crypto-kernel-allocation.md:431-433`). It is measured.

### 5g. Bytes expected to move

Under question 1's recommendation every image changes when step 5 lands, so the
BUILD RULE's first agreement is `C2 == C3`
(`docs/definitions/working-discipline.md:36-41`). Steps 1 to 4
leave emitted bytes unchanged and agree at `C1 == C2`. The compiler's image is
predicted to shrink, bounded above by 415 KB: 103,828 slot moves (Probe 2) at
7 B each becoming 3 B moves. Spills, fills and saves keep some at 7 B, so the
figure is a ceiling and the promotion measures it. Every image pin moves with
it: `corpus.tsv`'s `elf-sha256` column, Phase 61's `Q`, Phase 25's base
revision (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:29-31`).

### 5h. The gate

Phase 98, the next free number: `run_phase` lines reach 95 in
`tools/test/run-tests.sh` with the working tree's 46; Phase 96 is claimed by
`E293`'s SPEC and Phase 97 by `E294`'s; a grep of `tools/`, `docs/`,
`.planning/` and `records/` for Phase 98 and above finds none. A native judge
`prog/gate-rd-packed.chiral` with the shell front end `tools/test/rd-packed.sh`
and samples under `tools/test/samples/e<NN>/`, built through `judge_build`
(`records/author-calls.md:546`).

- **K, the checker refuses each class, one mutant allocator per class.** Each
  mutant is the shipping allocator with one decision corrupted, run on a
  hand-built `TIFn` that exhibits the class; the row asserts the refusal's
  constructor and walk index. K1 a source naming a register that holds another
  vreg. K2 a value left in a caller-saved register across a call. K3 a value
  left in `rdx` across `mulhu`, and in `rsi` across a division. K4 an operand
  read from the op's own clobber set. K5 a fill from a slot stored only on the
  other arm. K6 two vregs in one register, the first read after the second's
  def. K7 a call argument outside its argument register. K8 a result outside
  `rax` at a return. K9 a callee-saved register not restored at a return, and
  at a tail call. K10 a cyclic tail shuffle done as two moves with no scratch.
  K11 a slot index at `nspill`. K12 a step list one short, and one arm
  mis-shaped. K13 a value in `r11` across a `ti-sys`. K14 an incoming stack word
  overwritten while still read, over `E266`'s area, which lands first
  (question 9). K15 a value parked in `rbp`, and one in `rsp`. K16 an
  `(l-inarg k)` past the def's arguments and its `E266` area. K17 a bind
  written over the scrutinee's register while a later bind still reads it.
  K18 a value placed in a register of R, and a def taking an op whose clobber
  set meets R. K19 a labelled vreg in a spill slot, in a callee-saved register
  outside R across a call, in a register the grow stub pushes at an `alo`, and
  in the zone.
  K8 also carries a result past the seventh left outside its `(l-inarg (k-1))`
  word, and K7 a call's result read from a register other than `E263`'s.
  O6 adds no refusal and carries no K row (§5b).
- **A, the checker accepts what is right.** A1 the identity placement on every
  def of the compiler's image. A2 the shipping allocator's certificate on every
  def it does not decline, refusals 0: a refusal here is an allocator defect
  the fallback would hide, and this row is where it shows.
- **B, byte identity of a program's output.** The differential corpus
  `docs/implementation/reg-disciplines.md:60-62` names (division edges with
  `INT_MIN`, tail-call loops with shuffled arguments, fused guards, both table
  kinds), plus calls and tail calls past six arguments, `mulhi`/`mulhu`, the
  RFC 8439 block, and `sB` at small N: each compiled under `rd-cache`,
  `rd-param` and `rd-packed` by one root reading the discipline from its input
  over `E280`'s `compile-all-p`, run, stdout and exit status equal to the
  `rd-cache` run's. These are the first native rows over `rd-param`.
- **D, determinism.** One program compiled twice under `rd-packed`,
  byte-identical.
- **E, the walker unchanged under the identity.** The compiler's blob compiled
  by the new walker at `shipping-passes`, byte-identical to the promoted
  binary's output (`E280`'s R1 shape).
- **S, the slot moves in the bytes.** The judge counts `[rbp+disp32]` moves in
  `sB`'s ELF under `rd-cache` and `rd-packed` and holds the second below the
  first, printing both.
- **T, the widened clobber table against the encodings.** The table enters the
  checker's trust as data, so each key's set is measured: for every key the
  table answers, a program built from a hand certificate parks a distinct
  sentinel in every register outside that key's widened set, `rbx` and
  `r12`-`r15` included, runs the op on inputs that take each of its paths (the
  division edges with `INT_MIN`, a growing allocation), and exits with the
  count of sentinels changed; zero is wanted. The `cal` row runs against an
  `rd-param` callee and an `rd-cache` callee, which measures §2's stated rule
  that no encoding touches the callee-saved registers.
- **Run mutants on the trusted half** (`records/author-calls.md:549`): MC1 the
  clobber kill skipped reddens K2, K3, K13; MC2 the read check always true
  reddens K1, K5, K6; MC3 the convention checks skipped redden K7, K8; MC4 the
  callee-saved exit check skipped reddens K9; MC5 the slot bound skipped
  reddens K11; MC6 the emitter's `mv` with its operands swapped reddens B; MC7
  an allocator that drops one spill reddens A2 and leaves B green, which proves
  the fallback; MC8 the move check of O2 always true reddens K5, K10; MC9 the
  own-clobber source rule skipped reddens K4; MC10 the shape check skipped
  reddens K12; MC11 the register-universe, area and `dsts` order checks skipped
  redden K15, K16, K17; MC12 one key's widened set narrowed by a register its
  encoding writes reddens T; MC13 the checker's initial map with parameter k
  one register off reddens A1 and A2; MC14 the `(l-slot s)` encoder one word
  off reddens E and B; MC15 a placed register emitted through its slot form
  reddens S and leaves B green; MC16 O9 skipped reddens K18; MC17 O10 skipped
  reddens K19. D carries a `no-mutant:` line
  (`records/author-calls.md:549`): the allocator's type is a pure function, so
  no allocator of that type can answer twice differently, and the row is
  gated and unproven.
- **The measurement** sits outside the gate: the tracer is a bench tool under
  `ptrace`. `tools/bench/crypto-kernel.sh trace` runs before step 1 on the tree
  the build starts from and after step 4 under `p-packed`, and the two land as
  a section of `docs/benchmarks/crypto-kernel-allocation.md` and an ES row in
  `records/emitted-speed-arc.md`, `sB` held against §5f's 1,920 with the
  residual attributed and `sA`'s figure beside it. `crypto-kernel.sh gcc`
  re-runs after step 5 for requirement 3.

### 5i. Position sweep

The row builds no primitive a program calls: it builds, formats, parses,
frees, indexes and crosses nothing, so [[banks/attack-position]] has no shard
for it. One class touches it: secret residue in frame words and registers,
recorded as a limit owed to custody at `docs/banks/unboxed-products.md:176`
([[banks/memory]] Shard 9). Under `rd-packed` fewer values reach frame words
than today, and caller-saved registers carry values past a return. The limit
is carried unchanged.

## 6. The mint packet

- **Elements:** one. The checker, the allocator and the emit mode constrain
  each other through the certificate's shape and the walk, and no part buys a
  measured byte alone (Shape B).
- **Band:** `UNASSIGNED`; the arc holds no reserved block and mints the next
  free number tree-wide (`docs/arcs/emitted-speed-arc.md`, header; E296 at this
  reading, if nothing mints first).
- **Catalog row:**
  `| E<NN> | **A placement is checked before it is emitted.** rd-packed, the fourth register discipline: an untrusted allocator (lib/lowering/mach/place-alloc.chiral, linear scan over the tree-shaped TCode, caller-saved and callee-saved homes, spill slots reused) proposes a move-script certificate per lowered def; a trusted checker (lib/lowering/mach/place-check.chiral, one forward walk, obligations O1 to O10 with a reserved register class no lowered code touches and a never-spill class for labelled values, at most 460 lines with its types) accepts it or refuses it with the walk index; emission takes Loc operands through the Mach and emits an accepted def from its certificate, a refused one under rd-param with the refusal reported; the frame holds spill words alone. Named p-packed in E280's pass set | primitive | the move-script certificate ratified 2026-08-02 (docs/implementation/rd-packed-cert.md option A); CompCert's a-posteriori allocation validator (COMPCERTALLOC:13, :1355, FD-19); the SysV callee-saved set (PSABILEVELS:457-459) | OURS | requirement 4 of the emitted-speed arc: 13,680 of sB's 27,360 instructions per ChaCha20 block are slot moves (crypto-kernel-allocation.md:383, :397), accounted function by function by the X19 design's Probe 1; predicted 1,920 under this element | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | rd-packed: Loc, Mv, Step and Cert in lib/lowering/mach/place.chiral; the trusted checker place-check.chiral (O1 to O10, O9 the reserved class R read from the register schema, O10 the never-spill class); the untrusted allocator place-alloc.chiral; the clobber table over the whole register file with rd-param's kill test mapped through the argument order; Mach slot fields retyped to Loc with mv on both conformers; emit-core's walker on a placement, the identity for rd-cache and rd-param; emit-packed.chiral with the per-def fallback; p-packed in E280's Pass. Check: a native gate at Phase 98, prog/gate-rd-packed.chiral behind tools/test/rd-packed.sh, rows K1 to K19 (one mutant allocator per refusal class), A1 and A2 (identity accepted, zero refusals over the compiler's image), B (program output byte-identical under rd-cache, rd-param and rd-packed over the differential corpus), D (no-mutant line), E (identity walker byte-identical to the promoted binary), S (static slot moves in sB fewer under rd-packed), T (every key's widened clobber set measured against its encoding by sentinels); run mutants MC1 to MC17 each on its predicted red set; the E282 trace before and after recorded against the predicted 1,920 slot moves per block in sB; BUILD RULE at C1 == C2 for steps 1 to 4, and at C2 == C3 when p-packed enters shipping-passes | SH |`
- **Steps, sized** (lines from the reference sizes in §5b and the gates
  `prog/gate-op-agree.chiral` 437 lines, `tools/test/op-agree.sh` 143):
  1. **The checker:** `place.chiral` (about 60), `place-check.chiral` (about
     400), the clobber table widened in `x64/mach.chiral` and its listing twin
     (about 60), `rd-param`'s kill test mapped (about 10). Phase 98 with K1 to
     K19 over hand-built certificates and MC1 to MC5, MC8 to MC11, MC16, MC17. Emitted
     bytes unchanged, `C1 == C2`.
  2. **The allocator:** `place-alloc.chiral` (about 550), caller-saved pool,
     then callee-saved homes. The K rows move onto mutant allocators; A2 added.
     `C1 == C2`.
  3. **The emit walker on a placement:** the Mach's slot fields retyped to `Loc`
     and `mv` added on both conformers (about 40 in `mach.chiral`, 150 in
     `x64/mach.chiral`, 40 in `listing/mach.chiral`), `emit-core` on the
     identity placement (about 180). Row E and MC14: byte-identical,
     `C1 == C2`.
  4. **The mode:** `emit-packed.chiral` (about 80), `p-packed` and the
     `emit-opt` arm (about 15 over `passes.chiral`, `x64/emit.chiral`,
     `compile-emit.chiral`). Rows A1, B, D, S, T, MC6, MC7, MC12, MC13, MC15;
     the trace before and after. `C1 == C2`, since shipping is unchanged.
  5. **Shipping**, on question 1's answer: `p-packed` into `shipping-passes`,
     `C2 == C3`, the image pins re-recorded, `crypto-kernel.sh gcc` re-run.
  Total about 2,400 lines, gate included (code about 1,585; judge about 400,
  front end 150, samples 300), over fourteen files and a samples directory:
  four new modules, seven edited ones, the judge, the front end and the
  `run_phase` line. Row T and the added K rows sit inside the judge's
  estimate, which the SPEC re-sizes.
- **What the SPEC owes:** the `Loc` encoders byte for byte; how a fused compare,
  a lookup table and a jump table appear as steps; the step for a table return;
  the refusal sum's constructors; the seat where a refusal reaches the compile's
  report; the corpus list for B with each program's expected output's origin
  (`records/author-calls.md:547`); the root that reads its discipline; the
  compile-time cost of steps 4 and 5, recorded with no bar
  (`docs/benchmarks/README.md:29`); re-pinning every line cited here after
  `E263` to `E280` land; the synthesized dead tail after a fused compare,
  which reads a bool nothing wrote (`lib/lowering/mach/emit-core.chiral:380-383`,
  `:469`), stated as a step form that keeps O1 whole; where the emit mode reads
  which defs are hand TAL; how row T builds a sentinel program per key.
- **Related:** [[arcs/parts/emitted-speed-X6]], [[arcs/parts/emitted-speed-X11]],
  [[arcs/parts/emitted-speed-X13]], [[arcs/parts/emitted-speed-X18]],
  [[implementation/reg-disciplines]], [[implementation/rd-packed-cert]].

Every `E#` named above is minted except this row's own, which the mint assigns.

## 7. Residue for the session

- **NEEDS-AUTHOR 11 and 12, raised by the DESIGN audit, block the mint.**
  *Which registers form the reserved class lowered code never touches, and how
  many?* The answer is `docs/decisions/decision-register-schema.md`, not yet
  written; O9 and §5f cite it by path once it exists. *Where does the secrecy
  label reach an erased vreg, so O10 has a set to check?* `TIFn` carries none,
  and `records/author-calls.md:680` and `:726` are `unreviewed`. Rows in
  `records/author-calls.md`, appended at the end, are owed for both.
- **NEEDS-AUTHOR 1, verbatim:** *Does `rd-packed` become the shipping discipline
  for lowered defs once Phase 98 is green?* Recommended yes, with `rd-truthful`
  and `rd-param` kept named in `E280`'s pass set. Registered at
  `records/author-calls.md:776`. Steps 1 to 4 do not wait on it; step 5 does.
- A bank for register placement, built from `docs/implementation/reg-disciplines.md:9-17`
  through `doc.py new-bank`.
- `docs/implementation/rd-packed-cert.md` carries three stale citations and two
  evicted homes (§2); a `doc-audit` run, or a dated note beside the ratified
  text, without changing what was ratified. The note also names §5a's seven
  departures, its callee-saved sub-call superseded by Probe 1 (question 3)
  among them.
- `X11`'s F1 gains an input: under `rd-packed` the frame is spill words, and
  `arx` goes from 240 B to 32 B (§5e).
- Residue past this element: a self tail call entering after the saves (an
  entry map at the loop head, the same check `X18` owes); reg-reg ALU forms
  dropping the `rcx` staging move; a peephole for `mov rax, r` after
  `mov r, rax`; `M32`-style constant defs as data (`D9`).
- **Research owed, as FD rows to fetch** (none asserted above):
  1. How linear scan allocates over a tree-shaped or SSA control-flow graph,
     and the result that furthest-next-use spilling is optimal on straight-line
     code: Poletto and Sarkar's linear scan, Wimmer and Franz's linear scan on
     SSA form, Belady's MIN, Hack, Grund and Goos on SSA allocation. Unpinned.
  2. How CompCert validates register allocation with a checker: the Rideau and
     Leroy CC 2010 paper, and `COMPCERTALLOC:363-375`, `:886`, `:925`,
     `:1077-1088`, `:1252` (equations, callee-save, calls, the solver), which are
     in the pin and in no FD row. Partly pinned.
  3. What LLVM's and GCC's calling-convention clobber tables look like: LLVM's
     `X86CallingConv.td` callee-saved lists, GCC's `CALL_USED_REGISTERS` for
     i386. Unpinned. `PSABILEVELS:457-459`, `:735-770` pinned and uncited.
  4. The Linux kernel's syscall clobbers (`rcx`, `r11`), stated in a comment at
     `lib/lowering/x64/mach.chiral:1407-1409` with no source. Unpinned.
  5. A sequential schedule for a parallel move: Rideau, Serpette and Leroy on
     parallel moves. Unpinned.
  6. Cranelift's allocation checker, a production instance of the same shape.
     Unpinned.

## 8. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `fefd808d`. **Verdict: BLOCKED.** Nothing
is minted and the roster row stays `designed`. Between `ea0adf5a`, where §2 was
measured, and `fefd808d`, nothing under `lib/` moved and the working tree holds
no `lib/` edit, so §2's `lib/` lines stand.

**What blocks.** Two obligations the orchestrator required of this design,
both checker obligations and not allocator courtesies, were absent: a reserved
register class lowered code never touches (O9), and a never-spill class for
values carrying the secrecy label (O10). The audit wrote both into §5b as owed,
with their gate rows (K18, K19, MC16, MC17), and registered the two questions
they rest on as §5 rows 11 and 12. Neither can be answered here: R is the
register schema's (`docs/decisions/decision-register-schema.md`, not yet
written; `records/author-calls.md:662`, `unreviewed`), and the label's carrier
into `TIFn` is open (`:680`, `:726`, `unreviewed`). Question 1 (`:776`) blocks
step 5 alone and not the mint.

**What holds.** Every §2 citation was opened at `HEAD` and says what §2 says,
apart from the FIXes below. Probe 1 was reproduced on `bin/chirality-bin`
`ff0f419d…`: `sB` rebuilt from `tools/bench/crypto-kernel.sh:45-53` and
compiled under `tools/contain/contain.sh`; `arx`'s taken path is 82
instructions, 31 slot loads and 24 stores, `sub rsp, 0xf0`; `add32` 18, 4, 5;
`rotl32` 31, 9, 9; `M32` 8, 0, 1. `tools/bench/step-count.py` at N = 1 and 3
gave `(82,136 - 27,416) / 2 = 27,360` instructions, 6,640 loads and 7,040
stores per block, so the static model is a count. §5f's model checks
function by function: four values (three lanes and `n`) live across each of
`arx`'s eight calls, eleven spills and eleven fills under A-ii-1. Probe 2's
346,323 instructions and 46,379 stores reproduce. The tier rule holds: the
allocator is outside the trusted base, and the 460-line budget is plausible
against `check.chiral`'s 357 lines. Phase 98 is free: `run_phase` lines reach
95, Phases 96 and 97 are `E293`'s and `E294`'s, and no file under `tools/`,
`docs/`, `.planning/`, `records/` or `prog/` names 98 except this design and
its own row at `records/author-calls.md:776`. `E296` is the next free number.

**FIXes made here.**
- §1: the roster cell reads `2, 3, 4` now; the ⚑ and the §7 residue for it
  removed. `B3` is built without the phi its row lists.
- §2: `§5j` to `§5i`. The callee-saved row claimed every encoding avoids `rbx`
  and `r12`-`r15` on a comment about the division fixup alone; it now reads as
  a stated rule that row T measures.
- §4 and §6: the step sizes sum to about 2,435 lines, not 2,200, over fourteen
  files and a samples directory, not twelve; `§5h` to `§5g` for the bytes.
- §5 question 7 and §5c: the allocator's single-assignment test does not
  exclude the hand library, since a hand def may be single-assignment. The
  scope is now the ratified one, lowered defs only, by origin
  (`docs/implementation/rd-packed-cert.md:40-43`).
- §5a: results past the seventh had no location in the format; they now cross
  as `E263` places them, read out of the zone inside the call's sequence and
  written to `(l-inarg (k-1))` at a return. A table names the seven departures
  from option A, the callee-saved homes first, each with its reason.
- §5b: O1 threads emit-core's own `cenv-step`. O3 keys every field the walk
  emits, `mv` included, and orders a step's `dsts` against its later reads (a
  bind over the scrutinee was accepted before). O4 and O5 cover results past
  seven. O6 states the fallback's soundness in both directions. O7 bounds
  `(l-reg r)` to the table's universe, so no certificate parks a value in `rbp`
  or `rsp`, and bounds `(l-inarg k)` by `E266`'s `area(f)`. The budget
  paragraph counts the trusted emission edits, about 550 lines beside the
  checker.
- §5h and §6: K15 to K17 for the new refusal classes; row T measures the
  widened clobber table against the encodings by sentinels, since the table
  enters the checker's trust as data; MC8 to MC15 give O2, the own-clobber
  rule, O8, O7's new bounds, T, A1, E and S a run mutant each; D carries a
  `no-mutant:` line under `records/author-calls.md:549`. K14 moves into step 1,
  since `E266` lands first. The SPEC owes the fused compare's dead tail, which
  reads a bool nothing wrote.

**FLAGs.**
- F1, question 11: *Which registers form the reserved class lowered code never
  touches, and how many?* Blocks the mint. O9 and §5f cite
  `docs/decisions/decision-register-schema.md` by path once it is written.
- F2, question 12: *Where does the secrecy label reach an erased vreg, so O10
  has a set to check?* Blocks the mint. Until a producer exists O10 checks an
  empty set.

**Prior art.** CompCert's a-posteriori validator is pinned in FD-19 and
quoted at `COMPCERTALLOC:13`, `:1355`; `:363-365` and `:1252` are in the pin
and in no FD row. The SysV callee-saved set is pinned at
`PSABILEVELS:457-459`, uncited by any FD row. The six sources at §7 are owed
as FD rows; nothing in §5 rests on them.

⚑ *2026-11-08, pins landed:* FD-186 FD-187 FD-188 in `records/findings.md`: CompCert and regalloc2 validate single moves and the allocator sequences its own parallel moves, so O5's callee-saved homes, the immediate rematerialization and the per-def fallback have no published validator and are this element's own obligations; a tree with no joins meets Wimmer and Franz's conditions, liveness in one pass, no resolution phase until X18; furthest-next-use is a heuristic (spilling is NP-hard per block), so §7's "optimal on straight-line code" is withdrawn; a parallel move needs one scratch per class outside its sources and destinations, picked per move since `rcx` is an argument at a call and `rax`, `rcx` are E263 results at a return.

⚑ *2026-11-08, pins landed:* FD-189 FD-190 FD-191: a SysV call clobbers `rax`, `rcx`, `rdx`, `rsi`, `rdi`, `r8` to `r11`, every vector, mask and x87 register and the flags, preserves `rbx`, `rbp`, `r12` to `r15`, `rsp`; the red zone does not survive a call, so O3 needs a rule for vector state and flags at a call into a non-chirality callee; `SYSCALL` writes `rcx` and `r11` and the result lands in `rax`, every other register restored and the user stack untouched, so O3's syscall rule is a sound superset once `rax` drops at the step; the debug registers fault outside ring 0, so O9's debug-register option is for the canonical machine alone, and the kernel copies the general registers to its stack on every entry, not only at a context switch, which bounds what a user-space vault defends.

⚑ *2026-11-08, after the audit:* rows 11 and 12 are ruled in [[decisions/decision-register-schema]]; O9 is satisfied by construction (no general register reserved) and O10 is policy with the label-bit mechanism owed to the SPEC. The design re-enters DESIGN audit for those two rows alone.
