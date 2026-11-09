---
node: decision-register-schema
layer: decision
related: [arcs/parts/emitted-speed-X19, arcs/emitted-speed-arc, arcs/ownership-and-trust-arc, goals/key-custody, goals/chirality-machine, implementation/reg-disciplines, implementation/rd-packed-cert, records/author-calls, records/findings]
status: settled
updated: 2026-11-08
---

# Decision: the register schema, and where a key lives

Ruled by the author in session, 2026-11-08, on the two questions the
`emitted-speed/X19` DESIGN audit raised (`records/author-calls.md:777`,
`:778`). Written the same day. Every line cited was read at `72478a26`.

## 0. The two rulings

1. **No general register is reserved for keys.** The vault is the debug
   registers, `DR0` to `DR3`, 256 bits on x86-64, as the session's discussion
   settled before the audit asked: the author's words, *"we had a whole
   conversation about using debug registers for keys."* The allocator's register
   file is the whole general-purpose set the calling convention leaves it.
2. **A secret-labelled value never spills.** *"Obviously never."* Under every
   profile and every discipline, a certificate that places a secret-labelled
   value in a stack slot is refused, and a function that cannot keep its secrets
   in registers is refused, not spilled.

## 1. The register classes on x86-64

| class | registers | rule for the allocator and its checker |
|---|---|---|
| fixed | `rsp`, `rbp` | never allocated |
| scratch | `rax`, `rcx`, `r10`, `r11` | free within one step, dead at every boundary; `rcx` and `r11` are destroyed by `SYSCALL` and `rax` carries its result (FD-190) |
| argument and result | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9`; `rax`, `rdx` | allocatable between calls; the convention owns them at a call and a return (FD-189) |
| callee-saved | `rbx`, `r12`, `r13`, `r14`, `r15` | the allocator's pool for values that live across calls and loop back-edges; a function that uses one saves and restores it (FD-189) |
| vector, mask, x87, flags | `xmm0` to `xmm15` and the rest | clobbered by every call into non-chirality code; no chirality value lives in them today (FD-189) |
| vault | `DR0` to `DR3` | not in the allocator's file at all; readable and writable in ring 0 only, so a vault on the canonical machine and nothing in a user-space process (FD-191) |

## 2. The never-spill rule

The checker's obligation O10 of `emitted-speed/X19`: a value carrying the
secrecy label has no stack-slot location in any certificate, at any program
point, under any discipline. How the label reaches an erased vreg is the
design's mechanism to choose; the policy is this ruling. A def the allocator
cannot place without spilling a labelled value is refused at compile time with
the def and the value named.

## 3. What the vault defends, so nobody reads "vault" as "secure"

The debug registers hold a key out of RAM, which defeats memory disclosure:
cold boot, DMA memory dumps, hibernation files, core dumps (TRESOR, FD-191).
They do not defeat code running at ring 0, firmware below it, a hypervisor
underneath, or a probe on the die (TRESOR-HUNT, FD-191). The kernel copies the
general registers to its own stack on every entry, not only at a context switch
(FD-190), so in a user-space process no register is a vault; there the schema
gives only the never-spill rule, which keeps secrets out of the stack, swap
and core dumps. The vault is real on the canonical machine
([[goals/chirality-machine]], rung 2), where chirality owns ring 0 and
preemption is off inside a critical section ([[arcs/ownership-and-trust-arc]]
O14). Key Locker, where the hardware has it, is the same vault behind an
instruction (FD-191).

## 4. What this settles and what it leaves

- `:777` is ruled: the reserved set `R` is empty in the general registers; the
  vault is `DR0` to `DR3` at ring 0.
- `:778` is ruled as policy, never; the mechanism (a label bit on the lowered
  type, or a per-def set) is the X19 design's call and its SPEC's to build.
- `:776`, whether `rd-packed` ships as the default once its gate is green, stays
  the author's.
- `:769`, the `(regs …)` profile clause, stays open; this schema names the
  disciplines the clause would bind.
- The custody rows that cite rung 1 against rung 2 (`:600`) read this note for
  what a user-space build can and cannot promise.
