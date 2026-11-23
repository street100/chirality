---
row: lowering-and-emit/LE65
arc: lowering-and-emit
title: a user-level context switch at the block grain, a block that moves `rsp` and `rbp` under a convention whose register universe holds them, with a checker rule for the switch
kind: primitive
origin: new
req: 4
status: blocked
updated: 2026-11-19
---

# lowering-and-emit/LE65: a user-level context switch at the block grain

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `9995d6ef`, 2026-11-19. Another lane has uncommitted hunks in
`lib/lowering/tal/sys.chiral`, `crossing-wraps.chiral` and
`target-linux.manifest`; every citation into those three files reads
`git show HEAD:<path>`. The manifest hunk adds one row (`nb-sock-send-rest`,
44) and touches none this design reads. `ssa.chiral`, `ir.chiral` and
`lib/lowering/x64/` carry no working-tree edit.

**Blocked twice.** The row's blocking condition is "`LE56` minted"
(`docs/arcs/lowering-and-emit-arc.md:706`); `LE56` reads `designed`,
`unminted` (`:697`), held on `records/author-calls.md:788`, `unreviewed`. And
§5 question 9 is this row's own NEEDS-AUTHOR: no consumer of a stackful
switch exists in the tree, and `docs/decisions/decision-primitive-with-consumer.md`
holds a primitive to its consumer.

## 1. The obligation

- **The row:** a block can switch the running computation onto another stack
  and back: the switch saves what the suspended side needs, loads the other
  side's stack pointer, and resumes it, and the lower level's checker refuses
  a switch that loads a stack pointer it did not get from a switch, resumes a
  context twice, or leaves the suspended side's registers or a secret where the
  other side reads them. The convention the switch obeys is a record of
  `E334`'s form whose universe holds `rsp` and `rbp`, judged by `E334`'s
  well-formedness judge.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says." `LE56`'s roster row claims its surface makes "any placement a computer
  needs, a context switch or a syscall entry, ... expressible and checked"
  (`docs/arcs/lowering-and-emit-arc.md:697`), and `LE56`'s design deferred the
  context switch here because no form it carries can move `rsp`
  (`docs/arcs/parts/lowering-and-emit-LE56.md:362`, owed row (3) at
  `:564-567`). This row makes the claim's context-switch half true, or the
  claim is narrowed.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc.

## 2. What the tree holds

- **Bank.** [[banks/register-placement]] holds the row as cell 34: "a block
  that moves `rsp` and `rbp`, a context switch | a record whose universe holds
  them | a checker rule for the switch | open"
  (`docs/banks/register-placement.md:160`). Its cell 17 is the invariant the
  row runs against, "`rsp` and `rbp` outside the universe; every slot inside
  the frame" (`:133`), and Shard 4 (`:162-179`) is the secret's residency
  across calls. [[banks/attack-position]] holds no shard for a stack switch:
  Shard 9 (`docs/banks/attack-position.md:260-284`) covers a secret across a
  call, a syscall and the grow stub, and no shard names a stack pointer, a
  second stack or a context. §5b sweeps the position for this design; the bank
  shard is owed (§6).

### The universe and the frame

| what exists | where | rung | reached by |
|---|---|---|---|
| the target's register universe, `0` to `15` less `4` (`rsp`) and `5` (`rbp`); every record's registers must sit in it | `x64-univ`, `docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:234`; the rule at `docs/arcs/parts/lowering-and-emit-LE54.md:312-316` | specced (`E334`) | `conv-wf` |
| the well-formedness judge takes the universe as its first argument: `conv-wf : (List I64) -> Conv -> (Maybe Str)` | `E334 SPEC:225-229` | specced | J7, which refuses `rsp` in `args` under `x64-univ` (`:508`) |
| `conv-own`: args `7 6 2 1 8 9`, saved `3 12 13 14 15`, kept none; `conv-linux-sys` beside it | `E334 SPEC:235-236`, `:244-246` | specced | every call, return and syscall encoder; `E301`'s checker |
| the allocator's file excludes the frame's pointers: "every `(l-reg r)` names a register of the widened clobber table's universe, which holds neither `rsp` nor `rbp`, so no certificate parks a value in the frame's own pointers" | O7, `docs/arcs/parts/emitted-speed-X19.md:425-435`; O9 at `:439-442` | specced (`E301`) | K15 refuses a value in either (`docs/elements/specs/E301-rd-packed-SPEC.md:545`) |
| the frame: `push rbp; mov rbp, rsp; sub rsp, frame`, every slot at `[rbp - 8(r+1)]`, `frame` rounded to 16 | `lib/lowering/x64/mach.chiral:52-56`, `:65-71` | built | every function |
| every call at stack residue 0: the kernel hands a 16-aligned `rsp` and the entry stub moves none before its `call`; `arena-grow` alone calls at residue 8 | `docs/arcs/parts/lowering-and-emit-LE54.md:136-145` | built | every call |
| every form that writes `rsp` in `bin/chirality-bin` at `54c9fb01` (sha256 `68a8914b`, landed `bc5a1a94`): `sub rsp, imm32` 2,430 times (2,230 prologue frames, largest 9,584 B, seven over 4,096 B; 199 call zones, largest 144 B; the entry stub's `sub rsp, 0`), `add rsp, imm32` 198, `mov rsp, rbp` 9,679, `push`, `pop`, `call`, `ret`. No `sub rsp, reg`, `lea`, `and`, `xchg`, `enter`, `leave` or other `mov` into `rsp`, so every step down is a constant. No access below `rsp`: no negative `rsp` displacement. The largest span from a frame's base to the first write the frame permits below it, frame plus the function's largest call zone plus a call's 8 B, is 9,592 B | `objdump -D -b binary` linear sweep under `tools/contain/contain.sh -m 512 -t 120` (peak 29 MB), every instruction whose destination is `rsp`, `esp` or `sp`; the 32-bit decodes (about 100) all fall in strings or a jump table at `0x115d4a` | measured | the guard size of §5a, S8 |
| no MXCSR, x87 control word or direction-flag write in the encoder: `grep 'mxcsr\|fldcw\|ldmxcsr\|cld\|std'` over `lib/lowering/x64/mach.chiral` returns nothing | measured here | built | what a switch must save (§5 question 3) |

⚑ *2026-11-19, from FD-227 (`records/findings.md:6555`): the frame row read
only `55 48 89 e5 48 81 ec imm32` prologues (2,227 at `9995d6ef`), which a
subtraction by a register or a call zone escapes. Re-measured over every
`rsp`-writing form at `54c9fb01`: no register-sized step exists, and the
largest frame is unchanged.*

### The forms

- **No form moves `rsp`.** `TInstr` is fifteen forms ending in `ti-sys` and
  `ti-bptr` (`lib/lowering/tal/ir.chiral:21-39`); `Instr` is ten
  (`lib/lowering/tal/ssa.chiral:27-37`); `TalTerm` is a return or a case
  (`:41`). Only the encoder's own sequences touch `rsp`, at the prologue, the
  call areas and `arena-grow` (`x64/mach.chiral:550-570`).
- **`LE56`'s block surface**, designed: `LowerBlock` and `BConv`
  (`docs/arcs/parts/lowering-and-emit-LE56.md:399-402`), admission B1 to B9
  (`:404-417`), `tt-addr` and `tt-raw` related to themselves alone so neither
  passes `tt-word`'s wildcard (`:382-389`), the connector J (`:419-432`). B6
  reserves labels a program may not take (`:414`); B7 bounds what runs beneath
  `nb-arena-grow` (`:415`). Question 5 of that design, the library on the
  allocator, is `records/author-calls.md:788`, `unreviewed`.
- **Linearity at the lower level.** `E319` adds `tt-lin`, threaded as a set and
  compared at each jump; the per-instruction discipline, a move clearing the
  tag and a copy refused, is `chirality-machine/CM10`'s
  (`docs/arcs/parts/lowering-and-emit-LE56.md:373`).
- **The crossings a stack needs exist.** `linux-syscalls` holds `mmap` (9),
  `mprotect` (10), `munmap` (11) and `exit_group` (231)
  (`git show HEAD:lib/lowering/tal/target-linux.manifest`, `:27-29`, `:43`),
  and no `clone`, `clone3`, `vfork` or `futex` (`docs/arcs/concurrency-arc.md:52`).

### Secrets across a boundary

- `E336`'s V3 after `E334`: "a member of L live across a call to `g` is
  admitted only in a register of `g`'s row `kept` ...; `saved` is excluded"
  (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:339-341`).
- The leak steps, where every dirty register must be zero:
  "`leak-key? : Str -> Bool`, true for `cal`, `tca`, `ret`, `sys`, `alo`,
  `bnw`" (`:241-242`), checked at step 5 (`:324-331`).
- V4 refuses a secret live across a syscall that duplicates the process
  (`:294-297`).

### Consumers

- **The scheduler the tree measured is stackless.** "A cooperative scheduler
  over moved linear continuations ... ran as a probe with no new crossing"
  (`docs/arcs/concurrency-arc.md:256-264`; `records/concurrency.md:20-24`,
  CN-01). The language's direction for suspension is continuation placement:
  a captured continuation "is one linear `KontMsg` closure", and in the
  asynchronous case "the caller's fiber yields, and the handler resumes the
  moved closure later" (`docs/definitions/open-edges.md:382-392`). The
  scheduler's roster row "opens once `:752` is ruled"
  (`docs/arcs/concurrency-arc.md:262-263`); `records/author-calls.md:752`
  to `:755` are `unreviewed`.
- **No concurrency row consumes a switch.** The eleven rows `CC1` to `CC11`
  (`docs/arcs/concurrency-arc.md:148-158`) name fork, signals, shared pools,
  pipes, sockets and paths; none names a stack.
- **The stack bound.** `substrate-floor/SU17` wants "the bound set by the
  floor every program stands on, independent of the launching shell's limit, a
  guard below it, and an overflow that stops with a stated code", blocked on
  an author call with no register row (`docs/arcs/substrate-floor-arc.md:201`).
  Running the program on a floor-owned stack is one way to meet it, a one-way
  switch at entry; nothing in that row chooses it.

### Prior art

Pinned for this design, 2026-11-19; `records/findings.md` FD-227 carries
them.

- **The switch as a fixed routine whose context is the stack pointer.**
  Boost.Context's `jump_fcontext` saves the callee-saved registers on the
  current stack, BCTXJUMP:67 "save RBX", BCTXJUMP:68 "save RBP", then
  BCTXJUMP:86 "store RSP (pointing to context-data) in RAX" and BCTXJUMP:89
  "restore RSP (pointing to context-data) from RDI", returning a pair,
  BCTXJUMP:133 "RAX == fctx, RDX == data". It also saves the control words,
  BCTXJUMP:54 "save MMX control- and status-word". The context is one-shot:
  BCTXCC:68 "one-shot continuation - it can be used only once", and
  BCTXCC:71 "only move-constructible and move-assignable". A fresh context
  aligns its stack, BCTXMAKE:61 `andq  $-16, %rax`, and a context function
  that returns ends the process, BCTXMAKE:184 `call  _exit@PLT`. Stacks carry a
  guard, BCTXSTK:55 "It appends a guard page at the end of each stack".
- **The switch through a context cell.** libco writes thirteen general
  registers and the return address, `rsp` among them, into a context record
  and loads the other's, LIBCOSWAP:49 `movq %rax, 104(%rdi)` and
  LIBCOSWAP:67 `movq 104(%rsi), %rsp`; it never writes `r10`, `r11`, MXCSR or
  the x87 control word, and zeroes `rax` (LIBCOSWAP:49-64; pinned at commit
  `dc6aafcc`, FD-227).
  ⚑ *2026-11-19, FD-227: this line read "libco writes every register".*
- **The switch only the runtime writes.** Go's `gogo` loads a saved stack
  pointer, GOASMAMD:414 "restore SP", and clears the buffer it read,
  GOASMAMD:418 "clear to help garbage collector"; `mcall` switches to the
  scheduler's stack, GOASMAMD:427 "Fn must never return." No Go program writes
  a switch.
- **Typed treatments.** STAL types one stack through a distinguished `sp`,
  STAL:578 "STAL has only one stack", and handles a callee-saved register "in
  the same fashion as the stack pointer" (STAL:541-542). The one mechanized
  proof of a real switch is in XCAP: "Traditional type systems such as Typed
  Assembly Languages (TAL) [9]" (XCAPMCTX:199) "typically have problems with
  (1), (2), (3), and (5)" (XCAPMCTX:200), (2) being "explicit multiple stacks"
  (XCAPMCTX:193); "Singularity trusts unsafe assembly code for doing context"
  switching (XCAPMCTX:83); "a context is consumed when being invoked"
  (XCAPMCTX:375); a switch returns with "the stack and private data of that
  client are kept intact" (XCAPMCTX:405); and "the new context may be dead
  already and de-allocated when the old context regains control"
  (XCAPMCTX:419). XCAPMCTX is a `pdftotext -layout` transcription.

## 3. The delta

1. **No form moves `rsp`**, and no type names a context or a stack region.
2. **No record states a switch.** `x64-univ` excludes `rsp` and `rbp`, so no
   record of today's form can say what a switch preserves; `conv-wf` already
   takes its universe as an argument, so a second universe is a datum, with no
   new judge.
3. **No checker rule** refuses a forged stack pointer, a context resumed
   twice, a context into a freed stack, or a fiber returning off the bottom of
   its stack.
4. **The secret rules have no switch step.** `E336`'s leak keys and V3 read a
   call, a syscall and the grow stub; a switch is none of them by key.
5. **No stack region with a guard** exists as a value; the crossings to make
   one do (§2).
6. **No consumer.** The measured scheduler needs no switch; `SU17` might, and
   is unruled.

Out of the delta, cited: the block surface (`LE56`), the records and their
table (`E334`), the certificate (`E301`), the secret walk (`E336`),
continuations (`E319`), linear usage tags (`CM10`), threads (absent by
construction, `concurrency/CC1`), the kernel-side switch (`CM15`).

**Verdict:** a real delta, items 1 to 6; item 6 holds the mint (§5 question 9).

## 4. The shapes

### Shape A: one switch form and its record
- **Form:** the lower level gains a terminator `t-swap` and an instruction
  `i-ctxnew`, two types `tt-ctx` (a suspended context) and `tt-stk` (a stack
  region the program owns), and the target gains `conv-swap`, a record judged
  under a second universe `x64-univ-sw`, `0` to `15` whole. The encoder emits
  the switch as fixed bytes in Boost.Context's shape: the callee-saved
  registers pushed on the running stack, `rsp` handed out as the context, the
  other context's `rsp` loaded, its registers popped. No block names `rsp` as
  a register.
- **Costs:** five forms through `ssa.chiral`, `erased-nf.chiral`,
  `reify.chiral`, `ir.chiral` and both Machs; about 30 bytes of trusted
  encoding and a conformer trampoline; a `ck-fn` rule over two types.
- **Forbids:** a stack pointer from anywhere but a switch or a fresh context;
  a context used twice; a block computing its own stack layout; split or
  growable stacks.

### Shape B: `rsp` named in blocks, typed as a stack
- **Form:** `rsp` and `rbp` join the universe of every record; a block reads
  and writes `rsp` as a register typed STAL's way, a pointer into a typed
  stack, and the checker proves each switch preserves the other stack.
- **Costs:** a stack-typed checker for several stacks, which STAL does not
  give (STAL:578) and XCAP reached only in a mechanized logic (XCAPMCTX:193,
  :200); O7's arithmetic argument that spill words are disjoint from the frame
  (`emitted-speed-X19.md:425-435`) rewritten for every def, and `E301`'s K15
  dropped.
- **Forbids:** nothing; it admits split stacks, `alloca` and any switch a
  program can prove.

### Shape C: no stackful switch
- **Form:** suspension stays the moved linear continuation of edge 14
  (`docs/definitions/open-edges.md:382-392`); the row closes with the claim at
  `docs/arcs/lowering-and-emit-arc.md:697` narrowed to the syscall entry.
- **Costs:** nothing built; every function that suspends is written in
  continuation-passing style, which today meets the wrapper idiom of CN-03
  (`records/author-calls.md:753`).
- **Forbids:** a task suspending inside nested direct-style calls; a
  floor-owned stack for `SU17` by switching onto it.

### Shape D: a switch only the conformer writes
- **Form:** Go's model. `nb-ctx-swap` is a conformer label like
  `nb-heap-allocated` (`x64/mach.chiral:572-588`); upper code reaches it as a
  crossing with an opaque port type; the lower level has no form and no type
  for a context.
- **Costs:** less than A: no `ck-fn` rule, no new `TalTy`.
- **Forbids:** a block switching. It leaves the context a word below the
  upper level, so a `(cat B)` block can hand the label any integer as a
  stack pointer.

### The sub-fork inside Shape A: where the saved registers live

- **A1, on the suspended stack** (Boost.Context, BCTXJUMP:63-68, :86-89): the
  context is the suspended `rsp`; nothing else addresses that stack.
- **A2, in a context cell** (libco, LIBCOSWAP:49-67): the registers and `rsp`
  sit in a heap record the program holds a pointer to, so a write to the cell
  forges the stack pointer, and every switch stores the register file into the
  heap, where `E336`'s V2 refuses a `reg` secret outright.

The tree settles neither fork: `LE56` deferred the switch (`LE56.md:362`) and
`E334` fixes the universe without a second one.

## 5. The call

- **Chosen:** Shape A with A1, held from minting by question 9. A keeps
  `rsp` and `rbp` out of every record but one, so O7, K15, J7 and every
  certificate stand unchanged, and it gives the lower level the type that
  stops a forged stack pointer, which D lacks. B buys expressiveness no
  consumer asks for at the price of the frame invariant every certificate
  leans on. C is the right answer if the author names no consumer, and
  question 9 carries it. A1 keeps the register file off the heap and the
  context unaddressable.

**The result that makes A small.** Seen from the code that executes a switch,
the switch is a call under `conv-own`. When the switching side resumes, its
`rsp` and `rbp` are as it left them, and so are `rbx` and `r12` to `r15`;
every other register is clobbered. So `conv-swap` under `x64-univ-sw` is args
`cl-reg 7 6` (the target context, the value passed), rets `cl-reg 0 2` (the
context that resumed us, the value it passed), saved `3 4 5 12 13 14 15`, kept
none, align 16. Its clobbers under `x64-univ-sw`, the universe less saved and
kept plus the argument and result registers, are `0 1 2 6 7 8 9 10 11`,
exactly `conv-own`'s under `x64-univ`. Every checker that reads records
through calls, `E334`'s C1 and J10, `E301`'s O5, `E336`'s V3, reads a switch
as a call to a `cv-own` callee with no new clause. Only the switch's own
encoding moves `rsp`, and only the encoder and the record's well-formedness
see the wider universe.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the `rsp` move lives | RESOLVED: Shape A | above |
| 2 | Where the saved registers live | RESOLVED: A1, the suspended stack | above; Boost.Context's layout, BCTXJUMP:63-68 |
| 3 | What the switch saves | RESOLVED: `rbx`, `rbp`, `r12` to `r15` and `rsp`; no control word | the encoder writes no MXCSR, x87 control word or direction flag (§2, grep), and no value lives in a vector register (`docs/arcs/parts/emitted-speed-X19.md:384-393`), so Boost's control-word saves (BCTXJUMP:54-55) guard state chirality never changes. The control words are psABI callee-saved (PSABILEVELS:477, :480, FD-227), so the omission holds only while no code on any stack writes them: a foreign callee could, and one is refused at emit (J4, `docs/banks/register-placement.md:154`, cell 28); admitting one adds MXCSR and the x87 control word to the switch, as Boost saves them. libco saves neither (FD-227). `emitted-speed/X24`, vector registers as homes (`docs/banks/register-placement.md`, cell 31), re-reads the record when it lands |
| 4 | Linearity of a context below the upper level | RESOLVED: a `ck-fn` rule now, ahead of `CM10` | a context resumed twice runs two computations on one stack (BCTXCC:68, XCAPMCTX:375), so the rule is load-bearing and cannot rest on review the way `LE56` lets a handle rest until `CM10` (`LE56.md:373`). S3 below states it over two types; `CM10`'s general discipline subsumes it when it lands |
| 5 | A fiber's end | RESOLVED: a conformer trampoline at the bottom of every fresh stack switches to the context the entry block returns, marked done, handing over the stack region | Boost ends the process (BCTXMAKE:184); here the region goes back to a live owner, which frees it, the case XCAPMCTX:419 names. The resumed side's `t-swap` takes its done arm |
| 6 | The guard's size | RESOLVED: at least the image's largest untouched span, over every function its frame plus its largest call zone plus 8 B, rounded up to pages, written by the conformer as a constant; every `rsp` step a constant, S8 | a one-page guard (BCTXSTK:55) is jumped by seven of the compiler's frames, the largest 9,584 B (§2): the stack-clash class. The guard holds only while no step is sized at run time and nothing is touched below `rsp` (FD-227 §5; QUALYSSC:504). A step's own size understates the reach: after `push rbp` the next write can be a call's return address below the frame and the zone, 9,592 B at `54c9fb01`, three pages either way. A run-time step would owe GCC's probe, one page at a time (ENTGCCINV:18139), and no form has one (S8). The red zone owes nothing: nothing is touched below `rsp` (§2), no spill word lies there (`docs/arcs/parts/emitted-speed-X19.md:974`), and the switch's pushes land where a call's return address would; using it would add 128 B (PSABILEVELS:541). A signal handler would write its frame below a fiber's `rsp`; `signal` passes only SIG_IGN today and `concurrency/CC3` closes the handler. The stack's size is a parameter of `nb-stack-new` |
| 7 | Secrets at a switch | RESOLVED: `E336` unchanged but one key: `swp` joins `leak-key?` | V3 admits a secret across a call only in the callee's `kept`, and `conv-swap.kept` is empty, so no secret of either rung survives a switch in a register, and by V3's induction none sits in a callee-saved register the switch pushes. V5 at `swp` zeroes every dirty register before the other side reads the file (`E336 SPEC:241-242`, `:324-331`, `:339-341`) |
| 8 | `E301`'s reading of a switch | RESOLVED: the `t-swap` step's clobber set is `conv-swap`'s clobbers read under `x64-univ`, the set a `cv-own` call has | above; O7 and K15 stand, since no certificate names `rsp` or `rbp` |
| 9 | Whether chirality gets stackful contexts at all, and their first consumer | **NEEDS-AUTHOR** | below |
| 10 | Order | RESOLVED: after `LE56` mints and builds (itself after `E330`, `E334`, `E262`, `E300`, `LE56.md:367`), with `E334`'s step 1 (the records) and step 3 (the table); the `E301` and `E336` seats after those elements' steps that hold `leak-key?` and the call clause; either order with `E319` | the forms ride `LE56`'s blocks and admission; one lib-touching build at a time |
| 11 | A region scope suspended across a switch | DEFERRED(`E82`) | `E82` is `design` (`docs/elements/ledger.md:173`): a scope reset by one context while another is suspended inside it is the use-after-free its SPEC owes an answer to; a revisit of `E82` against this design is owed when that SPEC is written |
| 12 | A stated stop on overflow | DEFERRED(`substrate-floor/SU17`) | the guard stops a fiber by `SIGSEGV`, the main stack's behaviour today (`docs/definitions/bug-classes.md:57`); a stated exit and line is `SU17`'s for every stack |
| 13 | Threads | RESOLVED: out of scope | a switch makes no thread and adds no registry row, so `concurrency/CC1`'s census of `clone`, `clone3`, `vfork` and `futex` reads the same |
| 14 | The kernel-side switch, a syscall entry | DEFERRED(`chirality-machine/CM15`) | as `LE56` question 4 (`LE56.md:362`) |
| 15 | Fibers made without bound | DEFERRED(`enforcement/N30`) | each fiber maps a region; space as a grade is `N30`'s (`docs/arcs/enforcement-arc.md:584`) |
| 16 | `tt-word`'s wildcard reaching `tt-ctx` | DEFERRED(`enforcement/N15`) | a block parameter declared `tt-word` passes J against an upper `Ctx`, so a block can read a context as an integer; the wildcard's repair is `N15` (`docs/arcs/enforcement-arc.md:569`), as `LE56` §5b names for every type it adds |

### Question 9, NEEDS-AUTHOR: stackful contexts and their first consumer

*In plain words.* Today a chirality program that wants to wait for many
sockets at once writes each task as a chain of linear closures: when a task
must wait, it hands the rest of its work, as a closure, to a scheduler, which
calls it when the socket is ready. That works today with no new machinery
(`records/concurrency.md` CN-01) and is the direction `open-edges` edge 14
took. A stack switch is the other classic way: each task gets its own stack,
and a task that must wait deep inside ordinary nested calls simply switches
away and is switched back later, with no rewriting into closures. Go,
Boost.Context and libco work this way. This design shows how chirality can
have it checked: a context is linear, a stack pointer only ever comes from a
switch, secrets never cross. But the tree's rule is that a primitive is built
with the thing that uses it (`docs/decisions/decision-primitive-with-consumer.md`),
and nothing in the tree uses a switch yet.

*The question.* Do chirality programs get stackful contexts beside the
closure-passing scheduler, and if so, which consumer comes first?

*Options.*
- **(a)** Yes; the first consumer is a stackful task in the cooperative
  scheduler: a task that suspends inside nested calls, with a fixture such as a
  recursive tree walk that yields each leaf, the case closure-passing style
  must rewrite. A pair row opens in [[arcs/concurrency-arc]] beside the
  scheduler row `:752` opens.
- **(b)** Yes; the first consumer is `substrate-floor/SU17`: the entry
  switches once onto a floor-owned stack of a stated size with a guard, so the
  stack bound no longer rests on the launching shell. `SU17` has its own
  unregistered author call, so this waits on that one as well.
- **(c)** Not now: the closure-passing scheduler is the one suspension
  mechanism, this row closes as Shape C, and `LE56`'s row text drops "a
  context switch".

*Recommendation:* **(a)**. The closure style already meets CN-03's wrapper
idiom (`records/author-calls.md:753`) at its first use, and a direct-style
task is the readable alternative published runtimes chose. The switch costs
one form pair, about 30 trusted bytes and one checker rule, and every existing
call-boundary check reads it unchanged (above). (b) can follow as a second
consumer once `SU17`'s call is ruled. Choosing (c) costs nothing now, and a
later (a) reopens this design unchanged.

*What waits on it.* The mint. Every other disposition above stands under (a)
and (b); under (c) the row closes.

### 5a. The switch, specified

**Forms**, in `ssa.chiral` beside `LE56`'s and carried through
`erased-nf.chiral`, `reify.chiral` and `ir.chiral`:

- `TalTy` gains `tt-ctx` and `tt-stk`, each related by `tal-ty=?` to itself
  alone, neither passing `tt-word`'s wildcard (`LE56`'s rule for `tt-addr`).
  No prim reads either; no load produces either.
- `TalTerm` gains `(t-swap (ctx I64) (val I64) (yield Branch2) (done Branch2))`:
  switch to `ctx` passing `val`; when this side is resumed, the yield arm binds
  the resumer's context (`tt-ctx`) and its value (`tt-i64`), and the done arm
  binds a finished fiber's stack region (`tt-stk`) and its last value. A
  terminator with two arms, shaped as `tt-case` is (`ssa.chiral:41`), so no
  sum value is allocated on the switch path. `TCode` gains `ti-swap`.
- `Instr` gains `(i-ctxnew dst stk entry)`: a fresh context over the region
  `stk`, consumed, whose first resumption enters the block labelled `entry`, a
  literal label (`LE56` §5b: a block calls by label alone). `entry`'s
  signature must be `(tt-ctx tt-i64) -> (tt-ctx tt-i64)`: it receives the
  resumer and a value and returns the context to finish into and a last value.
- `(i-stkmint dst base size)`, admitted only in the library block
  `nb-stack-new`: it turns the `tt-raw` base of a mapping the block made with
  `mmap`, guarded by `mprotect`, into a `tt-stk`.
- The target gains `x64-univ-sw` and `conv-swap` (above), and the trampoline,
  a conformer label written beside `x-fin`'s and read off `mach-fin` as `E334`
  reads conformer rows (`E334 SPEC:57`).

**Rules**, checked by `ck-fn` (S1 to S4), at admission (S5 to S7) and at
emit (S8), each refusal naming the block and the rule:

| rule | checks | holds |
|---|---|---|
| S1 | `t-swap`'s `ctx` is `tt-ctx`; `val` is `tt-i64`; the arms bind at the types above | the switch is typed |
| S2 | a `tt-ctx` is defined only by `t-swap`'s yield arm, `i-ctxnew`, or a parameter; a `tt-stk` only by the done arm, `i-stkmint`, or a parameter | a stack pointer comes from a switch or a fresh context, never from an integer |
| S3 | every register of type `tt-ctx` or `tt-stk` is read exactly once on every path from its definition: as `t-swap`'s `ctx`, `i-ctxnew`'s `stk`, a call argument, a result, or `nb-stack-free`'s argument | a context resumes once and a region is freed once (BCTXCC:68); a context or region is never dropped, so no stack leaks |
| S4 | `i-ctxnew`'s `entry` names a block of the entry signature | a fiber starts typed and finishes through the trampoline |
| S5 | `i-stkmint` appears only in `nb-stack-new`, a label B6 reserves; that block maps the region and guards its low end by the image's guard size (question 6) | the only region a context runs on is guarded |
| S6 | B7 widened: no block reachable by calls from `nb-arena-grow` holds `t-swap` or `i-ctxnew` | the allocator is never suspended halfway (Shard 5's class 1265) |
| S7 | B3 widened: a block holding `t-swap`, `i-ctxnew` or `i-stkmint` sits in a `(cat B)` or `(cat C)` module | the switch is a named hole until its bytes are proved, as every raw form is (`docs/definitions/axis-typeability.md:21-24`) |
| S8 | the encoder writes `rsp` only through a closed set, each step a constant fixed at emit: `push`, `call`, the prologue's `sub rsp, frame`, `x-sub-rsp`'s call zone (`lib/lowering/x64/mach.chiral:73`, `:1632-1634`), and the raises `pop`, `ret`, `add rsp`, `mov rsp, rbp`, with `ti-swap`'s load from a context; the guard is computed from the same frame and zone values the encoder writes, as question 6 states; a gate row scans the emitted image for every `rsp`-writing encoding and finds only the set | every step is static, so a guard sized to the largest span cannot be jumped (FD-227 §5); no block names `rsp` (`x64-univ`, K15), so no program reaches a run-time step |

⚑ *2026-11-19, from FD-227 §5: question 6 sized the guard by the largest
one-step subtraction, and no rule held every step static. The measure is now
the untouched span and S8 holds the steps.*

**The encodings**, trusted, each read by a gate row against `conv-swap`:
`ti-swap` pushes `rbx`, `rbp`, `r12` to `r15`, moves `rsp` to the result
register, loads `rsp` from the context, pops, and branches on the done mark;
`i-ctxnew` lays out the fresh stack with the trampoline as the return address
and the entry at residue 8 after its call, as BCTXMAKE:61-64 does, so every
call the fiber makes sits at residue 0 (`LE54.md:136-141`); the trampoline
switches with the done mark and the region.

**The upper face.** A port file declares `Ctx` and `Stack` as port types
with no constructor, and `ctx-new`, `ctx-swap`, `stack-new`, `stack-free`
crossings, `ctx-swap` answering a sum of yield and done; each binds a library
block through `LE56`'s J, and `E262` pins each name's type. A `Ctx` is used
once by the kernel's quantities, as every port handle is.

### 5b. Position sweep

The position: a switch that saves one register file and stack pointer and
loads another, and the regions those stack pointers live in. No
[[banks/attack-position]] shard holds it (§2); the classes below are drawn
from the pinned CWE view (`CVCWECSV`) and the prior art of §2, and the shard
is owed (§6). Shard 9's rows are cited where they already hold a class.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a secret left in the switched-out register file, read by the context switched in | 226 (`:196`), 212 (`:186`) | no switch exists | gate: V5 at `swp` zeroes every dirty register; V3 admits no secret across a switch, `conv-swap.kept` being empty (question 7) |
| a secret pushed onto the suspended stack with the callee-saved registers | 316 (`:275`) | no switch exists | gate: by V3's induction no callee-saved register holds a secret at any call, the switch included (`E336 SPEC:339-341`); Shard 9's row "a callee saves a caller's secret in its frame" |
| a stack pointer forged from an integer into another stack, or into the heap | 822 (`:658`), 843 (`:678`) | no form loads `rsp` | type and construction: `t-swap` loads `rsp` only from a `tt-ctx`; S2 mints one only from a switch or `i-ctxnew`; neither type is related to `tt-word`; the upper `Ctx` has no constructor and `E262` pins it. Limit: the wildcard of question 16 |
| a context resumed twice, two computations on one stack | 416 (`:360`), 825 (`:661`), 1341 (`:921`) | no context exists | type: S3 below, the kernel's quantity on `Ctx` above (BCTXCC:68) |
| a context into a stack already freed, or a region freed while a context runs on it | 672 (`:573`), 825 (`:661`) | none | type: `i-ctxnew` consumes the region (S3); it comes back only through the done arm once the fiber has left it, and `nb-stack-free` takes a `tt-stk` alone |
| a fiber returning off the bottom of its stack | 825 (`:661`) | none | construction: the trampoline is the return address of every entry (question 5) |
| a fiber's recursion running past its region into adjacent memory | 121 (`:104`), 787 (`:639`), 674 (`:575`) | the main stack has no stated guard (`substrate-floor-arc.md:201`) | construction: S5's guard; question 6 sizes it past the largest untouched span and S8 holds every step static, the stack-clash case; the stated stop is `SU17`'s |
| a suspended frame written by another context | 787 (`:639`) | no slot address escapes: `tt-addr` comes only from `i-bptr` of a cell (`LE56.md:382-397`) | construction: no form takes a stack address, and the context is the stack pointer itself, held linearly (A1) |
| the allocator or another non-reentrant routine suspended halfway and re-entered by the next context | 1265 (`:853`), 663 (`:564`) | `arena-grow` runs inside `alo` and `bnw` (`x64/mach.chiral:550-570`) | gate: S6 with a mutant; the encoder's own sequences hold no switch |
| shared state changed between suspension and resumption | 366 (`:321`) | single thread; interleaving only at a `t-swap` | limit: cooperative switches interleave only where a program writes one; shared heap state across them is the upper language's linearity, [[arcs/concurrency-arc]]'s territory |
| a stack region reused with the last fiber's data in it | 226 (`:196`), 459 (`:393`) | none | construction: `nb-stack-free` unmaps; no form recycles a region, so the kernel's zero-fill on the next mapping holds |
| a misaligned stack at a fiber's entry | none in the view | none | gate: a byte row on `i-ctxnew`'s layout and a fixture calling a 16-byte-aligned routine from a fiber |
| control state carried from one context to the next (MXCSR, x87, the direction flag) | 226 (`:196`) | the encoder writes none of them (§2) | construction; `X24` re-reads the record (question 3) |
| a shadow stack out of step after a switch | none in the view | the image carries no CET property | limit: were shadow stacks enabled, the switch would owe Boost's `rstorssp` sequence (BCTXJUMP:98); named here so enabling them reopens this row |
| fibers made without bound | 770 (`:622`), 400 (`:345`) | none | limit until `enforcement/N30` (question 15) |
| a region scope reset under a suspended context | 416 (`:360`) | `E82` unbuilt | owed to `E82`'s SPEC (question 11) |

**For [[bug-classes]]**, two classes the register lacks (a grep for
`resum`, `one-shot`, `stack clash` and `guard page` returns nothing): a
one-shot context resumed twice, and a frame larger than the guard skipping
it.

## 6. The mint packet

Held by question 9, and by the row's blocking condition, `LE56` minted.

- **Elements:** one. The record, the forms, the rules and the encodings
  constrain each other: S2 and S3 are what make the record's "saved `rsp`"
  true, and the encodings are what the record describes. The consumer named
  by question 9 is a separate row in its own arc, minting together.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A checked user-level context switch**: t-swap and i-ctxnew at the lower level over tt-ctx and tt-stk, each outside tt-word; conv-swap judged under a universe holding rsp and rbp, whose clobbers equal conv-own's, so every call-boundary check reads a switch as a cv-own call; ck-fn rules S1 to S4 (a context or region from a switch alone, each used exactly once, fibers entered at a fixed signature) and admission S5 to S7 (one guarded region mint, no switch beneath the arena, category B); a trampoline at every fresh stack's bottom handing the region back; the guard at least the image's largest untouched span, every rsp step a constant (S8) | primitive | Boost.Context jump_fcontext and make_fcontext (BCTXJUMP, BCTXMAKE, BCTXCC, BCTXSTK); libco coctx_swap (LIBCOSWAP); Go's gogo and mcall (GOASMAMD); STAL; XCAP's certified swapcontext (XCAPMCTX) | PAPER | lowering-and-emit/LE56's surface claimed a context switch expressible and checked while no form could move rsp and every record's universe excluded it. One trusted switch encoding, read by its record, with the stack pointer typed so it is never forged and a context resumed once. Designed by lowering-and-emit/LE65 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Context switch: tt-ctx, tt-stk; t-swap (TalTerm, ti-swap) and i-ctxnew, i-stkmint through ssa, erased-nf, reify, ir, emit-core and the x64 encoder; x64-univ-sw and conv-swap in the target; the trampoline beside x-fin; ck-fn S1 to S4; admission S5 to S7 widening LE56's B3, B6, B7; S8 at emit, the closed set of rsp writes and the guard's span; swp in E336's leak keys; library blocks nb-stack-new, nb-stack-free, nb-ctx-new, nb-ctx-swap, nb-fiber-entry; the ctx port and its E262 pins | lowering-and-emit/LE65, LE56 | SH |`
- **The gate**, a new phase numbered at SPEC:
  - **Accept rows:** two contexts ping-pong a counter to 42 and exit 42; a
    fiber walks a recursive tree and yields each leaf from inside the
    recursion, the sum exiting 42; a fiber finishes and its region comes back
    through the done arm and is freed.
  - **Refusal rows**, each naming its rule: an integer at `t-swap`'s `ctx`
    (S1); a `tt-ctx` from a `tt-word` parameter cast (S2); a context swapped
    twice, and one dropped (S3); `i-ctxnew` at a block of another signature
    (S4); `i-stkmint` in a program block (S5); a switch beneath
    `nb-arena-grow` (S6); a switch in a `(cat A)` module (S7); `conv-swap`
    under `x64-univ` refused by `conv-wf`, under `x64-univ-sw` accepted.
  - **Byte rows:** the switch, the fresh layout and the trampoline read
    against `conv-swap` as `E334`'s A0 reads `arena-grow`; the fresh entry at
    residue 8; the emitted image scanned for every `rsp`-writing encoding,
    only S8's set found, §2's measurement the baseline.
  - **Secret rows**, after `E336`: a secret live across a switch refused; a
    dirty register at `swp` zeroed in the certificate.
  - **Fault row:** a fiber recursing past its region stops on the guard, with
    a frame larger than one page among the probes.
  - **Mutants**, each `cmp -s`'d against its base: S2 dropped (the cast
    compiles); S3 dropped (the double swap compiles); S6 dropped; the guard
    sized one page; the guard sized by the largest frame alone, with a probe
    whose frame plus zone crosses a page the frame alone does not; an encoder
    that emits `sub rsp, rax` (the S8 scan reddens); `rbx` left out of the switch's pushes (the ping-pong
    fixture reddens under a certified caller); `swp` dropped from
    `leak-key?`.
- **Size:** about 660 lines of compiler code (forms and carriers 110, the
  encoder and trampoline 140, the record and universe 25, `ck-fn` S1 to S4
  120, admission S5 to S7 50, `E301` and `E336` seats 30, the guard constant
  and its span computation 50, the port and pins 60, the reader for the new
  forms 75), library blocks about 150, the gate about 640 (fixtures 300,
  script 200, byte rows, the S8 scan and mutants 140). Basis: `LE56`'s per-part sizes for
  comparable forms and rules (`LE56.md:546-559`), scaled by form count.
- **Owed**, for the session to open, since this run writes one file:
  **(1)** under question 9 (a), a pair row in [[arcs/concurrency-arc]]: a
  stackful task in the cooperative scheduler, consuming this element;
  under (b), `substrate-floor/SU17` names the switch as its mechanism.
  **(2)** a shard of [[banks/attack-position]] for the stack switch, from §5b.
  **(3)** closed by FD-227 (`records/findings.md:6555`), which carries the
  seven pins of §2 and six more. **(4)** two classes in [[bug-classes]]
  (§5b). **(5)** a revisit of `E82` against a suspended region scope, when
  its SPEC is written.
  **(6)** [[banks/register-placement]] cell 34 repointed to this design.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE54` (`E334`), `LE55`
  (`E336`), `LE56`, `LE52` (`E319`); [[arcs/emitted-speed-arc]] `X19`
  (`E301`), `X24`; [[arcs/concurrency-arc]] `CC1`, records `CN-01`;
  [[arcs/substrate-floor-arc]] `SU17`; [[arcs/chirality-machine-arc]] `CM10`,
  `CM15`; [[arcs/enforcement-arc]] `N15`, `N30`.

Every `E#` named here is minted. The consumer row and the bank shard are owed.

⚑ *2026-11-22: question 9 ruled by the author, (a) (`records/author-calls.md:804`): stackful contexts, first for a stackful task in the cooperative scheduler, consumer row `concurrency/CC12`. `LE56` is unblocked by `:788`; this design mints after `LE56`.*
