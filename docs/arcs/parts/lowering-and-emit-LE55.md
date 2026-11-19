---
row: lowering-and-emit/LE55
arc: lowering-and-emit
title: residency and zeroization as checked placement requirements, the value grain of `records/author-calls.md:769`: a value whose type marks it secret is placed only in registers, the compiler introduces no spill of it, a secret that does not fit fails the compile with its reason, and every register that held it is zeroed at exit; the placement certificate's checker verifies all of it. **Blocking condition**: `X19` designed, the secrecy label
kind: law
origin: new
req: 4, 6
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE55: residency and zeroization as checked placement requirements

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `6f08b699`, 2026-11-18. The working tree carried other
sessions' edits; the one this design reads is the sibling design
`docs/arcs/parts/lowering-and-emit-LE54.md` (`status: draft`, uncommitted,
still being written), cited by section and obligation name, since its lines
moved during this run. Paths are cited under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and the level
is named chirality lower (`records/author-calls.md:782`). This run wrote this
file alone: the roster row still reads `open`, and
`python3 tools/pack/pack.py lowering-and-emit/LE55 --start` moves it to
`designed`, leaving this file as it is (`tools/pack/pack.py:1238-1247`).

## 1. The obligation

- **The row:** a value whose type carries the secrecy label has a residency
  requirement the compiler keeps and a small trusted checker proves on every
  compile. Its words live in registers alone: no compiler spill, no store by
  the program into memory unless the type states the memory rung, no
  crossing into a callee that could save it. A secret that cannot be kept
  that way is a compile refusal naming the def, the value and the reason.
  Every register and the flags that held secret bits are zero at each point
  where control leaves the def's checked code. `records/author-calls.md:776`
  sends "the secret-placement half (no secret spilled, zeroized at exit,
  FD-202)" to "the crypto gap's own handling under `key-custody/KC95` and
  `:769`"; this row is that half at the floor, and it closes the zeroing gap
  `PRINCIPLES.md:201-203` names ("register spills, compiler-introduced copies
  ... dead-store elimination of the zeroing write itself").
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says": `LE51`'s definition seats the value grain on `TalTy` and names this
  row as the code behind the seat (`docs/arcs/parts/lowering-and-emit-LE51.md:204-217`,
  `:349`). Requirement 6, "What the emitter decided is read by a second
  instrument that a phase reaches": the zeroing and the residency the
  allocator decides are read back by the placement checker on every compile.
- **Goal:** [[goals/self-hosting]] condition 5, through the arc. The
  guarantee serves [[goals/enforcement]] and [[goals/key-custody]] through
  `KC95`'s ladder; the program grain that composes it is `LE58`.

## 2. What the tree holds

- **Bank:** no bank holds register placement. `emitted-speed/X19` deferred it
  (`docs/arcs/parts/emitted-speed-X19.md:290`) and `LE54` owes it again
  (`docs/arcs/parts/lowering-and-emit-LE54.md` §7). The concept this row
  adds to it, residency of a secret, is refracted across three banks today:
  [[banks/memory]] Shard 9, "zeroize / register-root custody", says carrying
  zeroing down to the floor is "unfinished" (`docs/banks/memory.md:211-231`);
  [[banks/custody]] Shard 9, "no clear byte in RAM", holds the register vault
  and masked window as a proposal (`docs/banks/custody.md:339-363`);
  [[banks/unboxed-products]] names "a secret field moved from a cell into
  slots, result registers and the zone" as a limit owed to custody
  (`docs/banks/unboxed-products.md:176`). [[banks/attack-position]] holds no
  shard for a secret value's placement (§5a).

### The never-spill half, designed and specced in another lane

| what exists | where | rung | reached by |
|---|---|---|---|
| the policy: a secret-labelled value never spills, under every profile and discipline, and a function that cannot keep its secrets in registers is refused | `docs/decisions/decision-register-schema.md:22-25`, `:38-45`; `records/author-calls.md:778` | ruled | `E301` |
| no general register reserved for keys; the vault is `DR0` to `DR3` at ring 0, outside the allocator's file | `docs/decisions/decision-register-schema.md:17-21`, `:36`; `records/author-calls.md:777` | ruled | `E301`'s O9 |
| what the vault and the never-spill rule defend at each rung: in a user-space process no register is a vault, and the schema gives only the never-spill rule | `docs/decisions/decision-register-schema.md:47-60` | ruled | this row's §5c |
| O10, the never-spill check: a member of the labelled set L in an `(l-slot)`, an `(l-inarg)`, a call's zone or a result past the seventh is refused; a member of L live across any call is refused, since a callee saves what it uses and sees no caller's labels; at an `alo` or `bnw` step none sits in the grow stub's pushed set | `docs/arcs/parts/emitted-speed-X19.md:455-490` | DESIGNED | `E301` SPEC |
| the label's carrier: `(tt-sec (t TalTy))` on `TalTy`, `tt-strip`, `tt-label`; `n-fn` gains `(secret (List I64))`, collected by `erase-fn-code` from labelled parameters, result annotations and bind fields | `docs/elements/specs/E301-rd-packed-SPEC.md:450-455` | DESIGNED | no producer: "every bit stays clear" (`:455`) |
| a labelled def has no fallback: any discipline but `rd-packed`, or a refused certificate, is `pk-refuse` naming the def, its labelled vregs and the discipline, turned into an `elf-err` with no bytes | `docs/elements/specs/E301-rd-packed-SPEC.md:33-34`, `:443-449` | DESIGNED | `E301` step 4 |
| gate K19 (a to h) and mutants MC17, MC18, MC22 over hand-set labels | `docs/elements/specs/E301-rd-packed-SPEC.md:550-566`, `:636-642` | DESIGNED | Phase 98 |
| the residue `E301` leaves: a producer of the label; "the rule that a labelled argument meets a labelled parameter"; caller-saved registers carrying values past a return; the kernel copying the register file | `docs/elements/specs/E301-rd-packed-SPEC.md:651-659` | named unbuilt | this row |
| the measured consequence for crypto: were `sB`'s lanes labelled, "`arx`'s lanes live across eight calls per body and the def would be refused", so a labelled kernel needs its calls inlined or its labelled values dead at every call | `docs/arcs/parts/emitted-speed-X19.md:626-628` | DESIGNED | §5 row 7 |

`E301` is `emitted-speed/X19`'s element, `specced` at
`docs/arcs/emitted-speed-arc.md:582`, its SPEC `status: audited`, no code.

### The function grain, designed beside this run

| what exists | where | rung |
|---|---|---|
| `Conv := (conv args rets saved kept align)`; a callee's `kept` registers are never written, and no move names their entry pseudo-vreg | `docs/arcs/parts/lowering-and-emit-LE54.md` §5.0, §5.1 C3 | DESIGNED (draft) |
| C1: a call drops every register outside `Rg.saved ∪ Rg.kept`, so a value survives a call only where the callee saves or keeps it | `LE54.md` §5.1 C1 | DESIGNED (draft) |
| `conv-own.kept` is empty; `conv-linux-sys.kept` is every register but `rax`, `rcx`, `r11` | `LE54.md` §5.0, the records table | DESIGNED (draft) |
| question 6, secrets across a call: "whether `E301`'s O10 admits it there, and what a syscall's copy of the register file into kernel memory (FD-190) means for it, is the value grain's" | `LE54.md` §5.3 row 6 | DEFERRED to this row |

### The surface label, open in another lane

| what exists | where | rung |
|---|---|---|
| the secrecy label on `Bits n`: states what the label must refuse, "a grade in and out of a signature, and composition takes the weaker"; its carrier waits on `GS2` | `docs/arcs/crypto-primitives-arc.md:1346` (`crypto-primitives/K68`, `open`) | absent |
| `GS2`, the grade signature decision | `docs/arcs/enforcement-arc.md:610` (`enforcement/N56`, `open`) | absent |
| the integrity part of the label, and constant time before or after it | `records/author-calls.md:680`, `:726`, both `unreviewed` | open |
| `Secret`, an opaque linear porttype whose bytes leave only through `secret-reveal`; "once revealed the Bytes are ordinary and untracked" | `lib/capability/secret.chiral:1-13`, `:21` | type-level only, "does not lower" (`docs/definitions/status-ledger.md:253`) |

No surface type carries the label (`docs/arcs/parts/emitted-speed-X19.md:292`),
so L is empty on every def the tree compiles.

### The machine facts the requirement meets

| fact | where |
|---|---|
| every lowered virtual register has a stack slot today | `lib/lowering/x64/mach.chiral:7-9` |
| every ALU encoding writes `rax` and `rcx` as scratch before it reads an operand; the division family `rdx rsi rdi r8` | `docs/arcs/parts/emitted-speed-X19.md:375-378` |
| the arena grow stub pushes `rcx rsi rdi rdx r8 r9 r10 r11` onto the stack | `lib/lowering/x64/mach.chiral:545-561`, `docs/arcs/parts/emitted-speed-X19.md:76` |
| no value lives in a vector register, and no value crosses a step in the flags: a fused compare consumes them where it sets them | `docs/arcs/parts/emitted-speed-X19.md:384-393` |
| the kernel saves every general register into `pt_regs` on its own stack at each entry | `records/findings.md:5811` (FD-190) |
| the only signal dispositions the tree sets are `SIG_DFL` and `SIG_IGN`, so no handler frame is written to the user stack | `lib/lowering/tal/sys.chiral:723-737` |
| freed heap words are zeroed at the free, a store the optimizer may not drop, under `E83`'s design | `docs/banks/attack-position.md` Shard 5, row "bytes left in a reused cell" |

### Prior art

FD-202 is the pinned survey (`records/findings.md:5961-5984`). Jasmin is the
one published compiler that never spills: every variable declares `reg` or
`stack` (§4, JASMINSCT23:1056-1057), the allocator fails when no mapping
exists (JASMINCCS:2987), and a pass zeroizes the stack and, on request, the
registers and flags at an export function's exit, under 2% except short inputs
to fast symmetric routines (§5, JASMINZERO24:35-36, :909). Register zeroing
there "was checked by reading output" (JASMINZERO24:1334). FD-202's NOT FOUND
(`:5979`): no compiler spills public values while refusing a labelled secret,
and no validator checks register zeroization, so this row's narrowing and its
zero check have no precedent and their gate rows are their whole evidence.
FD-202 bearing (e) (`:5981`) infers the register half of zeroization as "one
more condition at O5's exit point in the same walk". FD-191 (`:5820`) pins
TRESOR's registers and what defeats them; FD-190 the kernel's copy. Sources
still unpinned are returned in §7.

**Ledger rung:** [[status-ledger]] names secret custody as type-level only
(`docs/definitions/status-ledger.md:253`) and names no residency or zeroing
row. On the four rungs the value grain is DESIGNED in `E301`'s SPEC for its
never-spill clause alone.

## 3. The delta

Subtracting §2, `E301` builds the carrier bit and the never-spill check over
certificate locations. Missing:

1. **What the label means for placement.** `E301` treats every labelled vreg
   alike and says nothing about a labelled value whose representation is a
   heap cell. A secret `Bytes` or a secret record has its content in memory by
   representation, and K68's label is meant to reach such data
   (`crypto-primitives/K49`'s compression context, `records/author-calls.md:680`).
   No rule says whether that is admitted, refused, or admitted with the
   shortfall visible.
2. **Stores the program writes.** O10 checks only locations the certificate
   introduces. An `i-bput`, `i-sput` or `i-con` that writes a labelled word
   into a heap cell puts it in memory with no compiler spill at all
   (`lib/lowering/tal/ssa.chiral:27-37`). Nothing refuses it.
3. **The call boundary.** `E301` refuses every labelled value live across any
   call and owes "a labelled argument meets a labelled parameter". `LE54`'s
   `kept` gives a location that survives a call untouched, and defers to this
   row whether a secret may use it (`LE54.md` §5.3 row 6). Nothing checks a labelled
   argument against the callee's parameter, or a labelled result against the
   caller's destination.
4. **Zeroization.** Absent everywhere. The map-based condition FD-202 (e)
   infers misses two copies the machine keeps: the scratch `rax` and `rcx`
   every ALU op writes from secret operands, which O3 drops from the map
   without clearing, and a labelled vreg's register after its last use, which
   still holds the bits. The flags after an arithmetic op on a secret are a
   third.
5. **The refusal's reason.** `E301`'s `pk-refuse` names the def, its labelled
   vregs and the discipline. "A secret that does not fit fails the compile
   with its reason" needs the cause stated: the representation, the pressure
   point, the call, the parameter.
6. **The honest rung,** stated for what the checked guarantee holds against
   and what it leaves to `KC95`, `O14` and the kernel.

**Verdict:** a real delta. The carrier and O10 exist on paper; the meaning,
the stores, the boundary, the zeroing and the reasons do not.

## 4. The shapes

Two forks, one about what the type says and one about how zeroing is checked.

### Shape A: residency is the label, every labelled type register-represented

- **Form:** any labelled value must lower to words. A labelled boxed type is
  refused at lowering. Zeroization is FD-202 (e) as written: at a return or a
  tail call, no caller-saved register but a result holds a member of L in the
  checker's map.
- **Costs:** smallest rule. No new datum beside `E301`'s bit.
- **Forbids:** every labelled heap value, so K49's compression context, a key
  buffer read from a file and a secret record cannot carry the label at all,
  and K68's label loses half its reach. The zero check passes a def that
  leaves secret-derived bits in `rax` after an ALU op and in a dead vreg's
  register, because the map no longer names them. Unsound for its own claim.

### Shape B: a residency mark of its own, beside the label

- **Form:** a separate type former, say `(Resident t)`, with its own rules for
  what an operation on a resident value yields, buildable before K68.
  Zeroization by Jasmin's register form: at every exit of a marked def, every
  register outside the live-out set is zeroed, no analysis.
- **Costs:** a second flow rule beside K68's join, stated twice; a resident
  value derived from a key carries key information whether or not the label
  says so, so the two marks must agree by hand. The blanket zero emits a full
  register sweep at every call, syscall, allocation and exit of a marked def.
- **Forbids:** nothing the label does not, and lets the two drift. A mark
  without propagation would leave every derived value unmarked and spillable,
  which makes residency hollow.

### Shape C: the label's placement reading, with a residency rung, stores refused, and a dirty-content state in the same walk

- **Form:**
  - The label K68 builds carries one residency component with two values:
    `reg`, the default, and `mem`, stated. Combining labels takes the stronger
    requirement, `reg`. A value read out of a `mem` cell is `mem`; raising
    `mem` to `reg` by ascription is admitted; nothing lowers `reg` to `mem`.
    A boxed representation admits only `mem`, so a labelled `Bytes` written
    without it is refused with the reason and the remedy.
  - Every labelled word vreg is in L whatever its rung, so `E301`'s O10 never
    spill applies to all of them (`decision-register-schema.md:22-25`). The
    rung governs stores: a store step whose stored operand is a `reg` member
    of L is refused.
  - At a call, a member of L moves only into a parameter the callee labels at
    an equal or stronger rung, crosses the call only in a register in the
    callee's `kept`, and a labelled result lands only in a labelled
    destination.
  - The checker carries, beside its location map, a content state per
    register (holds a vreg, holds its entry value, zero, clean, dirty) and one
    for the flags. A step with a labelled source makes its clobbered scratch
    dirty. At each step where control leaves the def's checked code, every
    dirty register and every member of L the step does not hand on must be
    zero. The allocator inserts the zero steps; the checker only compares.
- **Costs:** one two-valued component on K68's label; about 90 checker lines
  over `E301`'s budget; zero steps in labelled defs only. A def with L empty
  never meets a dirty register, so today's tree emits the same bytes.
- **Forbids:** a compiler copy of a secret word anywhere in the program's
  memory; a program copy of a `reg` secret into memory; a secret handed to
  hand code, a conformer label or a polymorphic parameter that could store it;
  stale secret bits in a register or the flags at a call, a syscall, an
  allocation, a return or a tail call. It admits a labelled heap value with
  its memory residency written in its type, which is `PRINCIPLES.md:194-196`'s
  "the shortfall is a visible fact in the type".

### The zero check, three forms inside any shape

| form | check | cost | verdict |
|---|---|---|---|
| Z1, map only (FD-202 (e)) | at an exit no register the map names holds a member of L | none emitted | misses scratch and dead copies, §3 item 4 |
| Z2, dirty state | a content state per register, dirty set by a labelled source, cleared by a clean write or a zero step; checked at each leak step | zero steps where a secret touched | sound, one state per register in the same forward walk |
| Z3, sweep | every register not live out zeroed at every leak step of a labelled def (Jasmin's form, JASMINZERO24:909) | a full sweep per call and exit | sound, pays where no secret touched |

## 5. The call

- **Chosen:** Shape C with Z2. A keeps the rule small and is unsound for its
  own claim while it forbids K68's heap uses. B states the flow rule twice,
  which is the drift this tree's spine was emptied to close (`CLAUDE.md`),
  and an abstraction that only restates another constrains nothing
  (`PRINCIPLES.md` §6). C reads K68's one label, carries Jasmin's per-variable
  storage class (JASMINSCT23:1056-1057) as a rung of it, narrowed to labelled
  values, and puts the shortfall in the type as `PRINCIPLES.md:194-196` asks.
  Z2 over Z3 because it pays only where a secret touched, the cost lands on
  the safe path (`PRINCIPLES.md` §4), and its extra trusted logic is one
  content state per register in the walk `E301` already runs.

### 5a. The obligations, V1 to V7

Named V to stay clear of `E301`'s O1 to O10 and `LE54`'s C1 to C7. V1 runs at
the lowering seat that produces the bit; V2 to V6 run in `E301`'s checker
walk; V7 is `E301`'s existing guard.

- **V1, the representation, at lowering.** The seat that sets `tt-sec` from
  the surface label (`lib/lowering/upper/lower.chiral`) also sets the rung,
  and refuses a `reg` label on a type whose lowered form is a cell pointer
  (`tt-str`, `tt-bytes`, a `tt-data` with fields;
  `lib/lowering/tal/ssa.chiral:21-22`). Words, immediate tags and the
  products `E264` and `E265` flatten are word-represented. `NFn`'s `secret`
  field (`E301-rd-packed-SPEC.md:452`) becomes a list of pairs, vreg and rung,
  so the checker reads L and its `reg` subset.
- **V2, stores.** A step whose op writes an operand into memory (`con`'s
  fields, `bput`, `spt`, `sput`) refuses a `reg` member of L as that operand.
  A `mem` member of L is admitted into a cell; that cell's content is the
  program's acknowledged memory, outside this row's guarantee (§5c).
- **V3, a call or a tail call to `g`** (generalizes O10's call clause through
  `LE54`'s C1). Argument k in L sits only at a parameter `g`'s signature
  labels, with `g`'s rung at least the argument's. A result `g` labels lands
  in a destination in L at that rung, and a labelled destination reads only a
  labelled result. A member of L live across the call sits only in a register
  of `Rg.kept`; `saved` is excluded, since a saving callee writes the value to
  its frame. Every hand, conformer or refused label is `cv-own`
  (`LE54.md` §5.1 C6), whose `kept` is empty and whose parameters carry no
  label, so O10's refusal stands for each. A tail call adds: every result
  `g` labels is labelled by `f` at that rung.
- **V4, a syscall.** No member of L is an argument (`conv-linux-sys` labels
  none). A member of L live across a syscall sits in `conv-linux-sys.kept` by
  C1, and is admitted with the copy into `pt_regs` named as the rung-1 limit
  of §5c, as the schema states it (`decision-register-schema.md:53-56`).
- **V5, zeroization.** The walk carries a content state for each of the
  sixteen general registers and one for the flags.
  - States: holds vreg `v`; holds its entry value `-1 - r`; zero; clean;
    dirty.
  - Transfer: a step with any source in L marks every register of its clobber
    set that holds no destination dirty, and the flags dirty when the op sets
    them. A destination in L is tracked as its vreg. A step with no source in
    L leaves a dirty register in its clobber set dirty, since the clobber
    table is a superset of what an encoding writes (`emitted-speed-X19.md:375-383`),
    and marks every other register it clobbers clean; a destination it writes
    is tracked as that vreg, which clears dirt; the flags it sets become
    clean. A zero step `(z r)` sets `r` zero and the flags clean. A vreg that dies keeps its
    register's state as that vreg, so a dead secret still counts. A call's
    clobber marks registers clean, by the induction below.
  - The leak steps: a call, a tail call, a return, a syscall, and an `alo` or
    `bnw` step that may enter the grow stub.
  - The check at a leak step: every register that is dirty, or holds a member
    of L that V3 or V4 does not admit at that step, is zero; and the flags are
    clean.
  - Continuations (`E319`, `docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:201-210`):
    a register the entry placement does not name enters dirty, so the walk
    stays one forward pass.
  - The induction that makes a call's clobber clean: each def is checked
    against its own V5, so a checked callee zeroes its own dirt before it
    returns; a hand or conformer callee receives no member of L by V3 and is
    entered with no dirty register, so it holds no secret bits to leave. This
    is `LE54`'s assume-guarantee (`LE54.md` §5.1, its opening paragraph) carried to content.
  - A def with L empty never makes a register dirty, so V5 adds no step to
    it.
- **V6, the zero step.** `place.chiral`'s steps gain `(z loc)` for a register
  `loc`; the allocator inserts it, the Mach encodes it through a new key `zr`
  as `xor r32, r32` (which also sets the flags to fixed values), and its
  clobber-table row is `r` and the flags. No peephole rule matches `zr`, and
  a gate mutant that drops it reddens.
- **V7, no fallback.** `E301`'s guard, unchanged
  (`E301-rd-packed-SPEC.md:443-449`).

### 5b. The refusal and its reasons

A closed sum beside `E301`'s `PlWhy`, each carrying the def's name and the
walk index or source binder, reported through `pk-refuse` as an `elf-err`
with no bytes (`E301-rd-packed-SPEC.md:446-449`).

| reason | raised by | names | the remedy it prints |
|---|---|---|---|
| `rf-boxed` | V1, at lowering | the binder and its type | unbox to words, or state the `mem` rung |
| `rf-pressure` | the allocator | the walk index, the live members of L there, their count against the registers free at that point | fewer live secrets, inline (`emitted-speed/X22`), or a per-callee convention (`X23`) |
| `rf-across` | the allocator, V3 | the callee and the value | a callee whose record keeps a register (`X23`, `LE54`), or the value dead at the call |
| `rf-param` | V3 | the callee, the argument index, the parameter's label and rung | a labelled parameter; a polymorphic callee waits on K68's label polymorphism |
| `rf-result` | V3 | the callee and the result index | label the destination |
| `rf-store` | V2 | the op and the operand | state `mem`, or keep the value in registers |
| `rf-zero` | V5 | the leak step and the dirty register | an allocator defect: the zero step it omitted |
| `rf-discipline` | V7 | the discipline | `rd-packed` |

`rf-pressure` and `rf-across` come from the untrusted allocator. A false
refusal from it costs a compile and admits nothing, so they need no checker.

### 5b'. The interface with `LE54`

| `LE54` provides | `LE55` reads it as |
|---|---|
| `Rg.kept`: the callee writes none of it and moves none of it (C3, `LE54.md` §5.1) | the one location a member of L may hold across a call (V3) |
| `Rg.saved` | excluded for a member of L: the callee writes it to its frame |
| `conv-own.kept` empty | O10's across-call refusal stands for every `cv-own` callee, hand code and conformer labels included |
| `conv-linux-sys.kept` | V4 admits a member of L there with the rung-1 limit |
| C4, a tail call returns through the caller's record | V3 adds that `g`'s labelled results are labelled by `f` |
| the convention kind reaches emit in `NFn` beside `E301`'s labelled set (`LE54.md` §5.3 row 3) | each table entry also carries the callee's labelled argument and result positions with their rungs, read off its `TalSig`'s `tt-sec` |
| question 6 deferred here (`LE54.md` §5.3 row 6) | answered by V3 and V4 |

A secret crossing a call therefore has three legal forms: as a labelled
argument, as a labelled result, or untouched in a kept register. Per-callee
records with non-empty `kept` are `X23`'s; until it builds, the first two
forms and inlining are what a labelled kernel has (`emitted-speed-X19.md:626-628`).

### 5c. The rung this reaches, and what it does not claim

On `PRINCIPLES.md` §5's secrecy axis (`:166`), V1 to V7 hold at T0 for the
program's own memory: one copy of each secret word, in a register, proved per
compile by the checker, for typeable code alone (`:172`). The register file
itself is B by `docs/definitions/axis-typeability.md:21-23` ("the register
root, bare hardware"), and what reads it is outside every type.

| observer | at trust rung 1, a Linux process (`docs/definitions/trust-boundary.md:123-129`) | at rung 2, chirality on metal (`:131-135`) |
|---|---|---|
| a read of the program's stack, heap, or call zone | holds: no compiler or program copy of a `reg` secret word | holds |
| a dump of the program's pages: cold boot, DMA, swap, hibernation | holds for `reg` words; `mem` content is in those pages by its type | holds, with `O14`'s register root beside it |
| the kernel's copy of the registers at a syscall or an interrupt (FD-190) | does not hold: a live secret is copied into `pt_regs`; V5 zeroes the dead ones before a syscall, an interrupt is unpredictable | holds inside `O14`'s preemption-disabled critical sections (`docs/arcs/ownership-and-trust-arc.md:67`) |
| a core dump or a debugger reading registers | does not hold; disabling dumps at the entry is a program-grain requirement, `LE58`'s | `KC62`'s register root (`docs/arcs/key-custody-arc.md:343`) |
| ring 0, firmware, a hypervisor | does not hold (`decision-register-schema.md:51-53`) | ring 0 is chirality's; firmware below it and a probe on the die do not hold |
| an observer of every CPU happening, registers included (`key-custody/KC95`, `docs/arcs/key-custody-arc.md:692`) | does not hold | does not hold: the register is where the secret sits. What holds there is shares on independent devices operated on without reassembly (T2, T3), computation on ciphertext, or hardware the observer cannot see, `KC95`'s to research |
| microarchitectural state: the physical register an architectural zero leaves, transient execution | not claimed: V5 zeroes architectural registers | not claimed |

Constant time is untouched by V5: the dirty set and the zero steps are fixed
at compile time and depend on no run's data, the condition COMPCERTCT20:1109
states for a pass that erases leakage. Speculation: a labelled value never
reaches a slot, so SNIP's spill case cannot carry one; SNIP's case of a
public spill overwritten speculatively is `records/author-calls.md:726`'s
scope (FD-202 bearing (g)).

### 5d. Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The mark | RESOLVED: K68's label, carrying a residency rung `reg` (default) or `mem` (stated) | one flow rule (Shape B rejected); the rung puts the shortfall in the type (`PRINCIPLES.md:194-196`); Jasmin's storage class is the precedent (FD-202 §4) |
| 2 | How the rung is spelled at the surface | DEFERRED(`crypto-primitives/K68`, `enforcement/N56`) | the carrier is `GS2`'s (`docs/arcs/crypto-primitives-arc.md:1346`); this design states the two values, the default, the join and the boxed rule K68 must carry |
| 3 | A labelled boxed type without `mem` | RESOLVED: refused, `rf-boxed` | "a secret that does not fit fails the compile with its reason" (`records/author-calls.md:769`); the stated rung is the visible shortfall (`PRINCIPLES.md:194-196`) |
| 4 | Lowering `reg` to `mem` | RESOLVED: no form | a value that must persist is stated `mem` where it is made; writing a `reg` word to memory is the copy the requirement exists to refuse; ciphertext leaves through K68's declassification, which drops the label |
| 5 | Does a `mem` word spill | RESOLVED: never | every labelled value, any rung (`decision-register-schema.md:22-25`) |
| 6 | A member of L across a syscall | RESOLVED: admitted in a kept register, dead ones zeroed, the copy named | the schema places the kernel's copy below the line at rung 1 (`decision-register-schema.md:53-56`); rung 2 has no Linux syscall |
| 7 | A labelled kernel whose state exceeds the general registers | RESOLVED: refused with `rf-pressure`; vector homes are an owed row in another lane (§7) | ruling 2 refuses a spill (`decision-register-schema.md:22-25`); `Loc` names the sixteen general registers alone (`emitted-speed-X19.md:384-393`), and `E301` says an element placing values in vector registers owes them in the universe and every clobber set; that element is another lane's and has no row |
| 8 | Label polymorphism at a call | DEFERRED(`crypto-primitives/K68`) | until K68 states it, V3 refuses a labelled argument into an unlabelled parameter (`rf-param`) |
| 9 | Where V2 to V6 live | RESOLVED: `E301`'s checker | it is on the shipping path every compile (`emitted-speed-X19.md:285`); the typed lower-level checker is off it |
| 10 | Hand-written lower-level blocks holding secrets | DEFERRED(`lowering-and-emit/LE56`) | a block names its registers; its labelled registers meet V2 to V5 through the same walk |
| 11 | A profile's placement requirement, such as no `mem` secret in the program, or disabled dumps | DEFERRED(`lowering-and-emit/LE58`) | the program grain; this row exports per def whether L is non-empty and whether any `mem` label appears |

No question here is the author's alone.

### 5e. Position sweep: a secret value's placement

[[banks/attack-position]] has no shard for this position. The nearest are
Shard 1's residue row (`docs/banks/attack-position.md:78`), Shard 5's freed
words, and Shard 7, the crossing (`:224-239`). The table below is assembled
from FD-202, FD-190, FD-191 and the pinned CWE view (`CVCWECSV`), and is owed
to the bank as a shard by the session (§7).

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| the compiler spills a secret to the stack | 316 (`:275`), 226 (`:196`) | every vreg has a slot (`mach.chiral:7-9`) | type and gate: `E301`'s O10, K19, MC17 |
| the program writes a register secret into a heap cell | 316 (`:275`), 212 (`:186`) | nothing refuses it | gate: V2, `rf-store`, its mutant |
| a callee saves a caller's secret in its frame | 316 (`:275`) | O10 refuses any secret across a call | gate: V3 admits `kept` alone; V5 zeroes dirty registers before the call |
| the grow stub pushes registers holding secret bits | 316 (`:275`) | O10 covers live members of L | gate: V5 at `alo` and `bnw` |
| secret bits left in a register or the flags at return | 226 (`:196`), 212 (`:186`) | nothing clears them | gate: V5, `rf-zero`, a mutant per leak-step kind |
| ALU scratch holding secret-derived bits | 226 (`:196`) | O3 drops `rax`, `rcx` from the map without clearing | gate: V5's dirty transfer |
| the compiler removes the clearing code | 14 (`:10`) | no clearing code exists | construction and gate: the zero step is in the certificate the checker verifies, its Mach key `zr` matched by no peephole rule, a mutant dropping it |
| a secret handed to code that stores it: hand TAL, an extern, a polymorphic parameter | 212 (`:186`) | nothing checks a labelled argument | gate: V3, `rf-param` |
| the kernel copies the registers at a syscall or interrupt | 316 (`:275`) | FD-190 | limit at rung 1, §5c; V5 zeroes the dead ones before a syscall; `O14` at rung 2 |
| a core dump or a debugger reads registers | 528 (`:450`) | default dispositions only (`sys.chiral:723-737`) | limit; `LE58`'s entry; TRESOR patched `ptrace` (FD-191) |
| secret pages swapped or hibernated | 591 (`:506`) | every vreg in the stack today | V1 to V5 keep `reg` words out of the program's pages; `mem` content is custody's (`KC89`) |
| a spilled value read under speculation | 1342 (`:922`), 1420 (`:936`) | slots everywhere | construction for labelled values: none reaches a slot; the public-spill case is `:726`'s |
| the zeroing's timing varies with a secret | 208 (`:182`) | none | construction: the zero steps are fixed at compile time (COMPCERTCT20:1109) |
| a released heap secret read later | 226 (`:196`), 244 (`:213`) | a released buffer keeps its bytes | `mem` rung, outside this row: `E83` zeroes freed words (Shard 5), `KC89` the window |
| the physical register file or a microarchitectural buffer keeps the bits an architectural zero cleared | 1342 (`:922`), 1421 (`:937`), 1303 (`:891`) | below the language | limit, `KC95`; owed research (§7) |
| a hardware observer reads the register | 1300 (`:888`), 1239 (`:827`) | below the language | limit, `KC95` |
| a vector register holds secret bits | 226 (`:196`) | no value lives in one (`emitted-speed-X19.md:384-393`) | construction today; the owed vector-homes row owes them in V5's universe |

Three classes here are absent from [[bug-classes]] by name: a program store
of a register-resident secret, ALU scratch residue, and the physical register
left after an architectural zero. They are named for the register.

## 6. The mint packet

- **Elements:** one. The rung, the stores, the call rule and the zeroing
  constrain each other: V5's leak steps are V3's and V4's boundaries, V3's
  rung check reads V1's rung, and V2 is what makes the `reg` rung mean
  anything. One element covers them.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` frontmatter).
- **Catalog row:**
  `| E<NN> | **A secret stays in registers and leaves none behind**: the secrecy label's placement reading. The label carries a residency rung, reg by default and mem stated; a reg label on a boxed representation is refused at lowering; NFn's labelled set carries each vreg's rung. E301's checker gains V2 to V6: a store of a reg secret into memory refused; at a call a labelled argument meets a labelled parameter at an equal or stronger rung, a labelled result a labelled destination, and a secret crosses only in a register the callee keeps (LE54's kept); a content state per register and for the flags, dirty after a step with a labelled source, so at every call, tail call, return, syscall and grow-stub step each dirty register and each secret not handed on is zero, by an allocator-inserted zero step the Mach encodes as xor and no peephole touches. Each refusal names its reason (rf-boxed, rf-pressure, rf-across, rf-param, rf-result, rf-store, rf-zero). A def with no label emits the same bytes | law | Jasmin's reg and stack storage classes and its no-spill allocator (JASMINSCT23, JASMINCCS), its stack and register zeroization (JASMINZERO24); CompCert's validated allocation (FD-186, FD-202); TRESOR's register vault and its limits (FD-191); the Linux register copy (FD-190) | PAPER | records/author-calls.md:769's value grain under :776's shipping default, the crypto gap's placement half: E301 keeps a labelled value out of every slot; this element makes the label mean residency, refuses the program's own copies, carries a secret across a call only where nothing can save it, and zeroes what it leaves, each checked per compile. Holds at T0 for the program's memory at trust rung 1; the kernel's register copy is O14's, the full hardware observer KC95's. Designed by lowering-and-emit/LE55 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Secret residency and zeroization: the rung on tt-sec and NFn's secret pairs (ssa, erase, erased-nf, reify); V1's rf-boxed at lower.chiral's label seat (waits on crypto-primitives/K68); place.chiral's (z loc) step and RfWhy arms; place-check.chiral V2 to V6 (stores, the call rule reading LE54's kept and the callee's labelled positions, the content state and the leak-step check); place-alloc.chiral inserting zero steps and keeping secrets in kept registers across calls; the zr Mach key in x64/mach.chiral and listing/mach.chiral | SH |`
- **The gate**, rows added to `E301`'s Phase 98 over hand-built certificates
  and label maps in K19's pattern, since no compiled program carries a label
  until K68 builds:
  - **A1:** the compiler rebuilt converges `C1 == C2`, equal to the committed
    binary, every label clear.
  - **R1 to R8**, each a refusal with a mutant that removes its check and
    reddens it: a `reg` secret in a `bput`, an `spt` and a `con` field (V2);
    a secret argument into an unlabelled parameter, and a `reg` argument into
    a `mem` parameter (V3); a secret across a call in a `saved` register
    (V3); a dirty `rax` after an ALU op on a secret, at a return, a call, a
    syscall and an `alo` step, one row each (V5); dirty flags at a return
    (V5); a dead secret's register at a tail call (V5); a continuation entry
    leaving a register unnamed and the next leak step unzeroed (V5).
  - **P1 to P4**, accepting rows: a secret across a call in a register the
    callee's record keeps; a labelled argument and result through a
    labelled callee; a `mem` secret stored into a cell; the same def with its
    zero steps, its bytes read back to show each `xor` present.
  - **E1**, executed: a hand-built labelled def that computes on a sentinel
    word, returns, and a probe that reads every general register and the
    flags at the return and exits 42 when none holds the sentinel; its
    mutant drops one zero step and the probe exits otherwise.
  - **L1**, after K68: a surface-labelled root reaching L end to end, and a
    labelled `Bytes` without `mem` refused with `rf-boxed`.
- **Size:** about 290 lines and 260 of gate, over about nine files.
  `place-check.chiral`, about 90 for V2 to V5, reported against `E301`'s
  460-line budget (`emitted-speed-X19.md:493-498`, where O10 is about 30);
  `place-alloc.chiral`, about 70 for zero insertion and kept placement;
  `place.chiral`, about 15 for the step and the reasons; the `zr` key in two
  Mach files, about 25; the rung on `tt-sec` and `NFn`, about 30 over the
  files `E301`'s label touches (`E301-rd-packed-SPEC.md:481`, 60 lines for the
  bit); V1 at the label seat, about 60, built when K68's carrier exists.
  Basis: `E301`'s and `LE54`'s estimates for the same files and walk.
- **Order:** after `E330`, `E301` and `LE54`'s element build; V1 and L1 after
  `crypto-primitives/K68`. The definition `E330` writes
  (`docs/definitions/lower.md`, `E330-chirality-lower-defined-built-SPEC.md:343-358`)
  gains the value grain's paragraph from §5a and §5c.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE52`
  (`E319`), `LE54`, `LE56`, `LE58`; [[arcs/emitted-speed-arc]] `X19`
  (`E301`), `X22`, `X23`; [[arcs/crypto-primitives-arc]] `K68`, `K54`, `K49`;
  [[arcs/enforcement-arc]] `N56`; [[arcs/key-custody-arc]] `KC62`, `KC89`,
  `KC95`; [[arcs/ownership-and-trust-arc]] `O14`;
  [[decisions/decision-register-schema]]; [[banks/attack-position]],
  [[banks/memory]], [[banks/custody]], [[banks/unboxed-products]];
  `records/author-calls.md:680`, `:726`, `:769`, `:776`, `:777`, `:778`,
  `:782`; FD-186, FD-190, FD-191, FD-202.

Every `E#` named here is minted. `LE54`, `LE56`, `LE58`, `X22`, `X23`, `K68`,
`N56`, `KC62`, `KC89`, `KC95` and `O14` are roster rows.

## 7. Residue for the session

- **The roster state.** This run wrote this file alone; `pack.py
  lowering-and-emit/LE55 --start` moves the row to `designed` and leaves the
  file.
- **A bank shard is owed** for the position "a secret value's placement" in
  [[banks/attack-position]]; §5e is its draft. The register-placement bank
  `X19` and `LE54` owe would hold this row as its value-grain shard.
- **A roster row is owed in [[arcs/emitted-speed-arc]]:** vector registers as
  homes in `E301`'s `Loc`, owed in every clobber set and in V5's universe
  (`emitted-speed-X19.md:384-393`). Without it a labelled kernel whose live
  state exceeds the general registers is refused with `rf-pressure`; the refusal of
  a labelled `sB` is measured for its calls alone
  (`emitted-speed-X19.md:626-628`); its register pressure under a label is
  unmeasured.
- **K68's design reads §5d rows 1 to 5** for the rung its carrier must hold.
- **Owed research, one `FD` row:** whether an x86 zero idiom overwrites the
  physical register that held the value or only renames it; which register
  notes a Linux core dump writes; what `ptrace` reads of a stopped thread.
  None is pinned, and §5c and §5e claim none of them.
- **[[bug-classes]]** lacks the three classes §5e names.
