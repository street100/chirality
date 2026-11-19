---
row: lowering-and-emit/LE54
arc: lowering-and-emit
title: a calling convention on a function's type: chirality's own, per known callee (`emitted-speed/X23`), a syscall's or a foreign ABI's, each a set of fixed-register constraints at the boundary the placement checker verifies, composed through calls (`records/author-calls.md:769`). Today one uniform convention, and syscalls are hand-written in `lib/lowering/tal/sys.chiral`. **Blocking condition**: `LE51`
kind: primitive
origin: new
req: 4, 6
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE54: a calling convention on a function's type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `00c32fdd`, 2026-11-18. The working tree carried other
sessions' edits (`git status` at session start); no file cited below is among
them. Paths are cited as they stand, under `lib/lowering/tal/`; `E330` moves
them to `lib/lowering/lower/` and this design names the level chirality lower
(`records/author-calls.md:782`). Identifiers are spelled as they stand too:
`E330` renames `TalSig` to `LowerSig` and `talsig` to `lowersig`
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:418-419`), and
the level's definition is the `docs/definitions/lower.md` that `E330` writes
(`:44-45`), which names this row among those that extend it (`:631-632`).
Re-read at `05be1a20` by the DESIGN audit (§8): no `lib/` file cited here moved.

## 1. The obligation

- **The row:** every boundary where control leaves one piece of code for
  another, at chirality lower and below it, has one stated convention: which
  register or stack word holds each argument and each result, which registers
  the callee gives back unchanged, and which it never touches. The function's
  type names the convention, the target gives it registers, the encoders and
  the placement checker read that one datum, and the check at a call composes
  with the check at the callee, so a convention per known callee
  (`emitted-speed/X23`), the Linux syscall's, and a foreign ABI's sit beside
  chirality's own without a caller and a callee ever disagreeing. Under
  `records/author-calls.md:776` `rd-packed` is the shipping default for every
  lowered def, so these records are what that default checks at each call
  boundary, and every boundary kind in the tree is covered or refused with a
  gate.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says": `LE51`'s definition seats the function grain of `:769` on `TalSig`
  and names this row as the code behind the seat
  (`docs/arcs/parts/lowering-and-emit-LE51.md:204-217`, `:349`). And
  requirement 6, "What the emitter decided is read by a second instrument that
  a phase reaches": the boundary placement the encoders decide is read by the
  placement checker and by a judge on every compile, from the same record.
- **Goal:** [[goals/self-hosting]] condition 5, through the arc. The consumers
  serve [[goals/emitted-speed]] (`emitted-speed/X19`, `X23`) and
  [[goals/enforcement]] through the value and program grains (`LE55`, `LE58`).

## 2. What the tree holds

- **Bank:** no bank holds register placement or calling conventions.
  [[banks/INDEX]] lists twenty banks; the nearest is
  [[banks/unboxed-products]], which places `E263`'s result registers and says
  the tree makes "no layout guarantee for a foreign caller" apart from the
  two-word `rax`, `rdx` case (`docs/banks/unboxed-products.md:65-67`).
  `emitted-speed/X19` met the same absence and deferred the bank to the session
  (`docs/arcs/parts/emitted-speed-X19.md` §5 row 10), with
  `docs/implementation/reg-disciplines.md:9-17`'s refraction standing in. This
  run writes one file, so the bank stays owed (§7). The position this row
  takes is [[banks/attack-position]] Shard 7, the crossing, swept 2026-11-08
  (`docs/banks/attack-position.md:224-239`); §5a carries its table.

### Every boundary kind in the tree

| boundary | what exists | where | rung | reached by |
|---|---|---|---|---|
| direct call, lowered to lowered | `ti-call` one result, `ti-calln` two or more; the callee named by label, never by value | `lib/lowering/tal/ir.chiral:26-27`, `ti-callee` `:60-78` | IMPLEMENTED | every compile |
| indirect call | none. The Mach encodes a call only as `a-rel 5 e-call fname` (`lib/lowering/x64/mach.chiral:1683-1700`); no field or encoding calls through a register | `lib/lowering/mach/mach.chiral:1-25`, `x64/mach.chiral` | absent, and the absence is load-bearing | |
| closures and dispatchers | defunctionalized: each closure is a cell of a `$clo` sum and a call through one is a direct call to the family's `$applyn<n>` dispatcher, "a case over the closure cell" | `lib/lowering/upper/closconv.chiral:908-909`, `lib/lowering/compile-back.chiral:367` | IMPLEMENTED | every compile |
| tail call | `tail-call-of` reads a call followed by a return of its result as a jump | `lib/lowering/mach/emit-core.chiral:454`; `E266` lifts the six-argument demotion, specced (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`) | IMPLEMENTED; E266 DESIGNED | every compile |
| n-ary return | results 0 to 6 in `rax rdx rdi rsi rcx r8 r9`, past them in the outgoing zone; a whole-image arity judge | `x64/mach.chiral:1712-1725`; `lib/lowering/tal/ret-arity.chiral:1-17`, called at `lib/lowering/compile-emit.chiral:454` | IMPLEMENTED (`E263`, built) | every compile |
| continuation | the checked continuation, a jump to a lexically scoped label whose entry the certificate locates and compares (`pw-entry`) | `docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:20-27`, step 6 `:201-210` | DESIGNED (`E319`, specced) | nothing yet |
| hand-written functions | 106 `ti-fn` in `sys.chiral`, 46 in `bytes.chiral`, 5 in `sys-linkage.chiral` (one of them `cw-entry-fn`, built per crossing at `:105`), counted by `grep -c '(ti-fn '` today; emitted on the truthful-slot path and never handed to the allocator | `docs/implementation/rd-packed-cert.md:40-43`; `docs/arcs/parts/emitted-speed-X19.md:287` | IMPLEMENTED | every effectful program |
| syscall | an instruction, `ti-sys dst nr args`, written only by hand: 50 in `sys.chiral`, none elsewhere under `lib/` | `ir.chiral:38`; encoded by `x-sys` with `sys-modrm`'s order `rdi rsi rdx r10 r8 r9` (`x64/mach.chiral:780-841`) | IMPLEMENTED | every effectful program |
| syscall registry | default-deny by absence, keyed by the hand function's name; rows carry a name and a number, no argument shape | `lib/lowering/tal/sys-check.chiral:1-13`, `SysRow` `:17`; called at `compile-emit.chiral:445` | ENFORCED (`E76`) | every compile |
| ti-sys outside the hand library | refused twice: `pure-lib-offender` names "holds ti-sys" (`compile-emit.chiral:370`), and `ck-tiprog` refuses a `ti-sys` in an unregistered function | `compile-emit.chiral:442-446` | ENFORCED | every compile |
| process entry | a 224-byte stub the emit entry prepends, which calls the entry def and reads `rax` alone | `compile-emit.chiral:138`, `assemble-elf` `:144-152`; `ret-arity.chiral:15` rule 5 | IMPLEMENTED | every ELF |
| conformer-written functions | `arena-grow`, reached from inside the `alo` and `bnw` encodings, pushes `rcx rsi rdi rdx r8 r9 r10 r11` around a call to `nb-arena-grow`, a hand function, placing its four arguments in `rdi rsi rdx rcx` by fixed bytes; `nb-heap-allocated`, reachable by `ti-call`, a leaf that clobbers `rsi` | `x64/mach.chiral:552-570`, `:572-588`; `nb-arena-grow` `lib/lowering/tal/sys.chiral:166-177` | IMPLEMENTED | every compile |
| kernel entry into user code | the process entry above; `fork` returns in the child at the same instruction, so it enters no new code; a signal handler is never entered: `nb-signal` writes the handler word with `sa_flags` zero, and Linux's x86-64 frame setup refuses a handler without `SA_RESTORER`, so delivery to an address ends the process. The extern takes the handler as any `I64` | `sys.chiral` `nb-signal-t`, `ti-sys 0 57` at `:462`; `lib/ports/process.port:18`; Linux v6.12 `arch/x86/kernel/signal_64.c:171-173` (fetched 2026-11-18, unpinned, §7) | IMPLEMENTED; the handler entry unreachable | every effectful program |
| foreign callee | none, by design: the image is one ELF with one `PT_LOAD` and no import table, and the FFI seam's finished shape is "nothing" | `docs/arcs/substrate-floor-arc.md:79`, `:186` (`E23`, `SU2`); `lib/lowering/x64/elf.chiral:54`, `:59` | absent, IMPLEMENTED as scoped | |

### Where the one convention is stated today

Chirality's own convention is stated six times, each positional, and two of
the statements carry the Linux syscall's convention as well:

| statement | what it fixes | where |
|---|---|---|
| `arg-modrm`, `x-load-arg`, `x-store-arg` | argument k below six in `rdi rsi rdx rcx r8 r9` | `x64/mach.chiral:124-147` |
| `stk-arg-disp`, `x-cal-stack` | argument k past five at `[rbp + 16 + 8(k-6)]`, written at `[rsp + 8(k-6)]` | `x64/mach.chiral:101`, `:1661-1681` |
| `res-argreg` | `E263`'s result order | `x64/mach.chiral:1712-1725` |
| the Mach's `stp`, `lda`, `clb` | "argpos slot", positional; the clobber table in argument-register indices | `lib/lowering/mach/mach.chiral:34-35`, `:62`; `emit-core.chiral:554-558` |
| `sys-rex`, `sys-modrm`, `clb-all` | the syscall's `r10` for `rcx`; calls and syscalls kill all six | `x64/mach.chiral:780-806`, `:1452-1454`, `:1474-1478` |
| `E301`'s data, specced | "argument order `7 6 2 1 8 9`, result order `0 2 7 6 1 8 9`, callee-saved `3 12 13 14 15`" | `docs/elements/specs/E301-rd-packed-SPEC.md:281-285` |

Caller and callee agree today by construction, because every call and every
entry goes through the same positional encoder. Nothing states the agreement,
and nothing would catch a second convention breaking it.

### What the placement design already decides

- `E301` (`emitted-speed/X19`, another lane's, `audited`, no code) checks the
  convention at a call (O4), at a return and a tail call (O5), and the clobber
  set at every call and syscall (O3), all against the one fixed convention
  (`docs/arcs/parts/emitted-speed-X19.md:373-411`). O3 drops every
  caller-saved register at a call, and `rcx`, `r11`, `rax` and the six
  syscall argument registers at a syscall (`:378-382`); `E301`'s SPEC predicts
  both as the one caller-saved set `{0 1 2 6 7 8 9 10 11}`
  (`docs/elements/specs/E301-rd-packed-SPEC.md:305-306`). The SPEC states the
  convention as data in `place.chiral` (`:281-285`), checks the boundary keys
  `cal`, `tca` and `ret` by simulating their sequences as `place.chiral` states
  them (`:293-295`), and gives `place-check` no image table among its
  arguments (`:286-287`). The checker never walks a `ti-sys`: the emit mode
  hands no hand def to the allocator (`docs/implementation/rd-packed-cert.md:40-43`),
  and `ti-sys` exists only in hand code. O6 makes the convention the whole boundary contract between a
  packed def and a slot def in either direction (`:412-424`), and a refused
  certificate sends its def to `rd-param` (`:286`).
- `E301`'s O10 refuses a secret live across any call, because a callee saves
  the callee-saved registers it uses into its own frame and no callee sees its
  caller's labels (`:470-473`).
- `E319` locates each continuation's entry in the certificate and compares at
  each jump (`E319 SPEC:201-210`).
- The typed form carries a signature with argument and result types only:
  `(talsig (args (List TalTy)) (rets (List TalTy)))`
  (`lib/lowering/tal/ssa.chiral:48`), built 22 times under `lib/` and `prog/`
  (`grep -c '(talsig '`), by the signature pre-scan among them
  (`lib/lowering/compile-back.chiral:84-87`). The erased form carries a
  parameter count alone (`ir.chiral:54-55`), and the emit entry receives
  `(List NFn)` with no signature (`compile-emit.chiral:438`).
- The frame keeps `rsp`'s residue mod 16 at every call the call encoder
  emits: `x-prologue` pushes `rbp` and subtracts `frame`, which rounds to 16
  (`x64/mach.chiral:53-59`, `:65-73`), and each outgoing area is `frame` of its
  word count (`:1697`, `:1778`). **Read 2026-11-18 by the DESIGN audit:** the
  kernel hands the process a 16-aligned `rsp` (PSABILEVELS:1200-1202), and the
  entry stub holds no push, pop or `rsp` arithmetic before its `call`
  (`lib/lowering/compile-emit.chiral:61-107`), so every call from a lowered or
  hand def sits at residue 0. One call does not: `arena-grow`, entered by a
  call from inside a def, pushes eight registers and calls `nb-arena-grow` at
  residue 8 (`x64/mach.chiral:552-566`), and every call under it inherits the
  8. No code chirality emits depends on alignment, so nothing breaks today.

**Ledger rung:** [[status-ledger]] names no calling convention; the nearest
rows are the lower level's checker and its emit judges, quoted in §8 of this
run's bundle. On the four rungs the function grain is DESIGNED in `E301`'s
SPEC alone, for one fixed convention.

### Prior art

- **A convention named on the function and on the call.** LLVM puts an optional
  convention on functions, calls and invokes, and "The calling convention of
  any pair of dynamic caller/callee must match, or the behavior of the program
  is undefined" (LLVMLANGREF:316-317, again at :13852-13853); Rust lists
  "Calling a function with the wrong [call ABI]" as undefined behaviour
  (RUSTREFUB:56); Zig: "The callconv specifier changes the calling convention
  of the function" (ZIGLANGREF:6768). In each the pair is the programmer's to
  keep. These pins sit under FD-19, FD-185 and FD-48 for other questions; no
  `FD` row states them for this one (§7).
- **A convention that preserves more.** LLVM's `preserve_mostcc` passes
  arguments as C does "but it uses a different set of caller/callee-saved
  registers" (LLVMLANGREF:400-412).
- **A convention per known callee.** GHC calls every saturated known function
  through a register fast entry (FD-201 §3, EVALAPPLY04:1595); Chow, GCC's
  `-fipa-ra` and LLVM's IPRA give each call site a clobber mask read off the
  callee's real register use, computed by the allocator (FD-201 §3,
  LLVMIPRAPROP:13-14), at an 8% build cost for a few percent in Firefox.
- **Fixed-register constraints and clobbers in a validator.** regalloc2 checks
  each operand's fixed register and drops each clobber inside its one walk;
  CompCert checks the call boundary; no pinned validator names a syscall, and
  in each a syscall is one more instruction with fixed operands and a clobber
  set (FD-202 §2). The SysV clobber set at a call is FD-189; the Linux syscall's
  is `rax`, `rcx`, `r11` and nothing else (FD-190, PSABIKERNEL:36-37).
- **The foreign state a C callee assumes.** The stack "needs to be 16 (32 or 64)
  byte aligned immediately before the call instruction is executed"
  (PSABILEVELS:523-524); `DF` "must be clear ... on function entry and return"
  (:472-474); MXCSR's control bits and the x87 control word are callee-saved
  (:477-480); `rax` passes the vector-register count for variable arguments
  (:740); the 128 bytes below `rsp` are the red zone (:511, :541).
- **Queries that matched nothing.** A validator that checks a register set the
  callee never touches, separate from the set it saves and restores: none in
  FD-186, FD-189, FD-201 or FD-202. A CWE entry for a callee clobbering a
  preserved register, or for a misaligned stack at a call: `grep -i 'callee\|clobber\|calling convention\|stack align\|misalign'`
  over CVCWECSV returns none.

## 3. The delta

Once §2 is subtracted:

1. **No datum.** A convention exists only as six positional encoders and one
   specced table that agree by test (§2). There is no value a type can name,
   no record a checker and an encoder both read, and no second convention to
   compare against.
2. **No seat on the type.** `TalSig` carries types alone and the emit entry
   receives no signature, so `LE51`'s seat for the function grain is empty and
   a convention cannot travel from where a def is lowered to where it is
   placed.
3. **No composition.** `E301`'s O3 to O5 check one fixed convention. A callee
   whose convention differs (`X23`), one that preserves more, or one that
   never touches a register has no way to say so, so the caller's check cannot
   use it and `E301`'s O10 refuses every secret across every call.
4. **No rule for mixed emission.** `:776` keeps `rd-param` for a def whose
   certificate is refused, and `rd-param`, `rd-cache` and `rd-truthful` meet
   chirality's own convention only. Nothing says what a def with another
   convention does when its certificate is refused, or how a slot-emitted
   caller calls it.
5. **No judge over boundaries.** The five emit judges read structure
   (the judges table, `docs/arcs/parts/lowering-and-emit-LE51.md:99-109`); none
   asks whether a call target has a convention, whether a tail call leaves
   through one its caller's caller expects, or whether the entry and the
   conformer-written labels hold the convention their fixed callers assume.
6. **The syscall and foreign kinds have no record.** The syscall's convention
   is two encoders' worth of positions; the foreign kind has no statement of
   its registers or of the non-register state a C callee assumes, and no gate
   saying it is refused.

**Verdict:** a real delta. Every boundary kind exists or is absent by a stated
design; what is missing is the convention as one value, its seat, its
composition rule, and the judge that reads it.

## 4. The shapes

Three choices are open: what the datum is, where it lives, and who reads it.

### Shape A: a register-level record on `TalSig`

- **Form:** `TalSig` gains a record of physical locations and register sets in
  x86 numbers; the erased form and the emit entry carry it; the checker and
  the encoders read it from the def.
- **Costs:** chirality lower names physical registers in its typed form, so a
  second target retypes every signature. The trusted syscall chokepoint holds
  "ZERO Linux numbers" so that a backend "replaces THIS FILE alone"
  (`sys-check.chiral:11-13`); this shape writes ISA facts into the level above
  it.
- **Forbids:** a target-free lower level.

### Shape B: the kind on the type, the registers in the target

- **Form:** `TalSig` gains a convention kind,
  `ConvK := (cv-own) | (cv-known) | (cv-foreign (abi Str))`, which says
  *which* convention a function keeps. The target holds the records:
  `Conv := (conv args rets saved kept align)`, with
  `CLoc := (cl-reg r) | (cl-stk k)` for each argument and result, `saved` the
  registers restored at exit, `kept` the registers never written and never
  moved at any point of the call, `align` the stack residue owed at the call.
  `cv-own` resolves to the target's own record, `cv-foreign` to a named ABI's
  record, `cv-known` to the record the image table states for that def. The
  syscall's record belongs to the target's OS data, beside its registry rows.
  At emit a table maps every label in the image to its kind and record,
  built the way `E263`'s `image-arities` is (`ret-arity.chiral:43-47`).
- **Costs:** two places to read, the kind on the type and the record in the
  target or table, joined by a well-formedness and consistency judge. About
  600 lines over a dozen files (§6).
- **Forbids:** a caller and a callee reading different conventions, since both
  read one record; a convention the target does not define; a lower level that
  names registers.

### Shape C: no datum, the checker infers each callee's clobbers

- **Form:** the placement checker computes each callee's clobber set from its
  accepted certificate, bottom-up over the call graph, the way IPRA computes
  its masks (FD-201 §3), and uses it at the callers; arguments stay positional.
- **Costs:** a pass over strongly connected components with a fixpoint for
  recursion inside the trusted checker. FD-202 §3 places the fixpoint every
  pinned checker pays at the points where the producer states nothing; this
  shape chooses to state nothing. Arguments and results stay fixed, so `X23`
  gains only the clobber half.
- **Forbids:** a convention on any type, which the row and `LE51`'s seat
  require; a stated contract for the syscall and the foreign kinds.

### Shape D: the table alone, nothing on the type

- **Form:** Shape B's records and image table, with `TalSig` unchanged; every
  label's kind is decided at emit.
- **Costs:** the least code.
- **Forbids:** a source-stated convention: a foreign extern and `LE56`'s typed
  hand blocks would have nowhere to declare one, and the seat `LE51` resolved
  (`docs/arcs/parts/lowering-and-emit-LE51.md:349`) stays empty.

## 5. The call

- **Chosen:** Shape B. The type names the convention and the target supplies
  its registers, which keeps chirality lower target-free as `E76` keeps the
  chokepoint free of Linux numbers; one record read by the encoders, the
  judge and the checker makes disagreement unexpressible; and the records are
  stated, so the check stays one forward walk per def with a lookup at each
  call (FD-202 §3). Shape A breaks target independence, C puts a fixpoint in
  the trusted base and leaves the type empty, D leaves `LE51`'s seat empty.

### 5.0 The datum

- **`Conv`**, in a leaf `lib/lowering/mach/conv.chiral` imported by
  `ssa.chiral` (as `lowering/mach/slot-width` is, `ssa.chiral:15`), the Mach,
  the judge and `E301`'s checker:
  `CLoc := (cl-reg r) | (cl-stk k)`; `Conv := (conv args rets saved kept align)`
  with `args`, `rets : List CLoc`, `saved`, `kept : List I64`, `align : I64`.
  `CLoc` has no slot and no immediate, so no convention can place a value in a
  frame slot; `E301`'s `Loc` reads `(cl-stk j)` as `(l-inarg (j + 6))`, the
  same word, because `l-inarg` is indexed by argument number from six through
  `stk-arg-disp` (`docs/arcs/parts/emitted-speed-X19.md:301`,
  `docs/elements/specs/E301-rd-packed-SPEC.md:385-386`, `x64/mach.chiral:101`),
  and `E263`'s result `k` past seven sits at the same word `k - 7`.
- **One statement.** `conv-own` replaces the convention data `E301` writes into
  `place.chiral` (`E301 SPEC:281-285`): `place.chiral` imports `conv.chiral`
  and its argument, result and callee-saved lists become reads of `conv-own`,
  and each of §2's six positional statements becomes a read of the record, so
  no second copy of chirality's convention survives the element.
- **Well-formed**, judged once per record: argument locations pairwise
  distinct, result locations pairwise distinct; stack words numbered from 0
  without a gap; every register in the target's universe, which holds neither
  `rsp` nor `rbp` (`E301`'s O7); `saved`, `kept` and the result registers
  pairwise disjoint.
- **The target's records**, x86 numbers as `E301` uses them:

| record | args | rets | saved | kept | align | source |
|---|---|---|---|---|---|---|
| `conv-own` | `7 6 2 1 8 9`, then stack 0.. | `0 2 7 6 1 8 9`, then stack 0.. | `3 12 13 14 15` | none | none | the six statements of §2, `E301 SPEC:281-285`; `align` none because `arena-grow` calls `nb-arena-grow` at residue 8 and no own-convention code depends on alignment (§2, the frame) |
| `conv-linux-sys` | `0` (the number), `7 6 2 10 8 9` | `0` | none | every register but `0 1 11` | none | `x64/mach.chiral:784-806`; FD-190 |
| `conv-sysv-c` | `7 6 2 1 8 9`, then stack 0.. | `0 2` | `3 12 13 14 15` | none | 16 | PSABILEVELS:462-480, :523-524; FD-189 |

  `kept` of `conv-own` is empty because under `rd-packed` a def may home
  values in `rbx` and `r12` to `r15`, saving and restoring them
  (`docs/arcs/parts/emitted-speed-X19.md` §5 row 3), so they are saved and
  never kept. `conv-sysv-c` carries obligations no register list states (`DF`
  clear, x87 mode, MXCSR and x87 control words preserved, the vector count in
  `rax` for variable arguments, the red zone); they are listed with the record
  and checked by nothing, because the kind is refused (row 9). Its `align` of
  16 holds at every call the call encoder emits and fails under `arena-grow`
  (§2, the frame), so a row that admits a foreign callee owes a realignment
  there or a refusal of foreign calls beneath it.

### 5.1 What composes, and the obligations

For a def `f` with record `Rf` and a callee `g` with `Rg`, every obligation is
local to `f` given the table, so mutual recursion needs no fixpoint: each def
is checked against its stated record and assumes its callees' stated records.

- **C1, at a call** (generalizes `E301`'s O4 and O3): argument k sits at
  `Rg.args[k]` after the step's `pre`; result k lands at `Rg.rets[k]`; the
  call drops every register outside `Rg.saved ∪ Rg.kept` from the map, so a
  value survives the call only in a register `g` saves or keeps.
- **C2, at a return** (generalizes O5): result k at `Rf.rets[k]`; every
  `r ∈ Rf.saved` holds its entry pseudo-vreg `-1 - r`.
- **C3, kept** (new): for every `r ∈ Rf.kept`, no step of `f` writes `r` (no
  `dsts`, no `pre` target, no op whose clobber set holds it) and no move names
  the pseudo-vreg `-1 - r`; at every call and tail call to `g`,
  `Rf.kept ⊆ Rg.kept`; at every `ti-sys`, `Rf.kept ⊆ conv-linux-sys.kept`.
  This is the composition `:769` asks for: what `f` promises to leave
  untouched it can promise only if everything it calls promises the same.
- **C4, at a tail call** (new): `Rg.rets = Rf.rets` as location lists,
  `Rf.saved ⊆ Rg.saved ∪ Rg.kept`, `Rf.kept ⊆ Rg.kept`, and `E266`'s area
  covers `g`'s stack arguments. `g` returns to `f`'s caller, so it must hand
  back what that caller expects of `f`.
- **C5, the entry and the fixed callers**: the entry def is `cv-own`, because
  the stub calls it under that record and reads `rax` alone
  (`ret-arity.chiral:15`); every conformer-written label reachable by
  `ti-call` is `cv-own`, and its bytes clobber a subset of what `conv-own`
  lets a callee clobber (`nb-heap-allocated` clobbers `rax` and `rsi`).
- **C6, mixed emission**: a def that reaches bytes without an accepted
  certificate (hand code, a refused lowered def, a def under `rd-cache`,
  `rd-param` or `rd-truthful`) carries `cv-own`, since its prologue and return
  meet that record and no other. A slot-emitted caller of a `cv-known` callee
  is sound, because the call encoder places its arguments and reads its
  results at the callee's record, and a slot caller keeps nothing in a
  register across a call.
- **C7, the table**: every label a call names has a row; the row's record is
  well-formed (§5.0); a `cv-own` row's record equals `conv-own`; result count
  equals `E263`'s image arity for the label.

C1 to C3 run inside `E301`'s walk, on certified defs. As specced, that walk
checks one fixed convention by simulating each boundary sequence
(`E301 SPEC:293-295`) and takes no table (`:286-287`); this element adds the
image table to `place-check`'s arguments and makes each boundary sequence read
the callee's or the def's record from it. With `conv-own`, C1's drop is the
universe less `{3 12 13 14 15}`, which is the caller-saved set `E301`'s SPEC
predicts for `cal` (`:305-306`), so its rows hold unchanged. C4 to C7 read
records and the image's structure alone, so a judge checks them on every def,
hand code included, beside the five emit judges.

### 5.2 Every boundary kind, disposed

| kind | disposition | held by |
|---|---|---|
| compiled def, direct call | `cv-own` from lowering; `cv-known` when `X23` assigns a record | encoders read the callee's record; C1, C2, C3 in the checker; C7 in the judge |
| tail call | the callee's record for its arguments, the caller's for what returns | C4 in the judge; C1's argument half in the checker |
| closures and dispatchers | direct calls to `$applyn<n>`; a dispatcher is a labelled def like any other and C4 binds each arm's tail call to its record. Which dispatchers `X23` may give a record is `X23`'s | the same rows; no indirect call form exists, and `ti-callee` is exhaustive with no `_` so a new call form is read there first (`ir.chiral:57-59`); the judge's walk is exhaustive the same way |
| continuation | no record on any type: a continuation never escapes (`:775`), and its entry is the certificate's to locate and compare. Under slot emission `E319` lowers a jump to loads into the argument registers and stores into the parameter slots (`E319 SPEC:24-25`), a seventh positional statement of chirality's convention, so that jump encoder and its six-parameter halt read `conv-own.args` | `E319` step 6 (`pw-entry`); C3 walks continuation bodies, so a kept register holds inside them, gated by P7; whichever of this element and `E319` builds second makes `E319`'s jump encoder read `conv-own` and carries P7 |
| n-ary return | `rets` of the record, `E263`'s order in `conv-own` | C1, C2; C7 joins the record's count to `arity-offender`'s |
| hand-written functions | `cv-own` by origin, met by construction: emitted through `store-params` and `x-ret`, which read the record, and no encoding writes `rbx` or `r12` to `r15` (`E301`'s row T, `docs/arcs/parts/emitted-speed-X19.md:418-420`) | C6 in the judge; a non-own declaration waits on `LE56`'s typed blocks |
| syscall | `conv-linux-sys`, data beside the registry rows in the target's OS file | `x-sys` reads the record, gated by E2; J7 judges the record; `ck-tiprog` and `pure-lib-offender` keep `ti-sys` in registered hand code (`compile-emit.chiral:442-446`). C3 at a `ti-sys` and the checker's syscall drop read the record too, and reach nothing today: `ti-sys` lives only in hand code, which never reaches the allocator (`docs/implementation/rd-packed-cert.md:40-43`). Their first reader is a certified def holding a `ti-sys`, which `LE56`'s typed blocks would make |
| process entry | the stub calls the entry under `cv-own` | C5 in the judge |
| conformer stubs | `arena-grow` is no lower-level function: it lives inside the `alo` and `bnw` encodings, whose clobber keys and pushed set `E301` already states (O3, O10). Its call to `nb-arena-grow` places arguments by fixed bytes at `conv-own`'s positions (`x64/mach.chiral:552-566`), so its callee must keep `conv-own`: `nb-arena-grow` is hand code. `nb-heap-allocated` is `cv-own` | `E301`; C5; C6 and J2 hold `nb-arena-grow` at `cv-own` |
| signal handler entry | none is reachable: the one signal crossing writes `sa_flags` zero, and the kernel refuses a handler frame without `SA_RESTORER` (§2), so no handler address is ever entered and no record is needed | the kernel alone. The extern admits any `I64` as the handler (`lib/ports/process.port:18`); refining it to `SIG_DFL` and `SIG_IGN` is a type fact outside the convention, owed to the session (§7) |
| foreign callee | the kind `cv-foreign "sysv"` and the record `conv-sysv-c` exist; any label or extern carrying `cv-foreign` is refused at emit. No source spelling writes the kind (row 4), so J4's mutant runs over a hand-built image | gate row J4 and its mutant; no row admits one (row 9) |

### 5.3 Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Datum and seat | RESOLVED: Shape B | `LE51`'s seat on `TalSig` (`docs/arcs/parts/lowering-and-emit-LE51.md:349`); the chokepoint's target independence (`sys-check.chiral:11-13`); `E263`'s whole-image table as the carriage precedent (`ret-arity.chiral:16-17`, `:43-47`) |
| 2 | The record's fields | RESOLVED: args, rets, saved, kept, align | fixed-register constraints and clobbers are what a validator checks (FD-202 §2); `kept` is the composition `:769` names, read by `LE55` and `LE58`; `align` is the one stack fact a foreign record needs (PSABILEVELS:523-524) |
| 3 | How the kind reaches emit | RESOLVED: a field on `NFn` beside `E301`'s labelled set, filled by `erase-fn` from the def's `TalSig`; hand, link and conformer labels take `cv-own` by origin when `emit-elf-m` builds the table | `E301` already threads a per-def fact through `NFn` to the emit entry (`docs/arcs/parts/emitted-speed-X19.md:462-466`); 26 lines naming `(n-fn `, 22 of them in the fixture `prog/e263-n-ary-return.prog`, one the data declaration (`grep -rc '(n-fn ' lib prog`) |
| 4 | Upper-level spelling | RESOLVED: none | no consumer: a function value reaches the machine as a closure cell called through a dispatcher label, so a convention on the upper arrow constrains nothing (`PRINCIPLES.md` §6); a foreign extern's spelling waits on row 9 and a hand block's on `LE56` |
| 5 | Which records `X23` assigns, and how a refused `cv-known` def is demoted | DEFERRED(`emitted-speed/X23`) | C6 fixes the invariant: a def without an accepted certificate is `cv-own`. The assignment and the demotion, which resets the def to `cv-own` and re-places its callers, are `X23`'s untrusted driver; the judge and the checker check whatever it leaves |
| 6 | Secrets across a call | DEFERRED(`lowering-and-emit/LE55`, `key-custody/KC95`) | `kept` gives a secret its one location across a call; whether `E301`'s O10 admits it there, and what a syscall's copy of the register file into kernel memory (FD-190) means for it, is the value grain's |
| 7 | Hand functions declaring another convention | DEFERRED(`lowering-and-emit/LE56`) | today every hand function is `cv-own` by construction (§5.2) |
| 8 | The program's requirement at the entry | DEFERRED(`lowering-and-emit/LE58`) | the entry's record and the composed `kept` sets are what a profile's requirement would read |
| 9 | The foreign kind | RESOLVED: refused with a gate | no foreign symbol can be linked: one `PT_LOAD`, no import table, an unknown label refused at assembly (`ret-arity.chiral:12-13`), and the FFI seam's finished shape is "nothing" (`docs/arcs/substrate-floor-arc.md:79`). `:776` asks every kind covered or refused with a gate; J4 is the gate. The record and its non-register obligations are written so the row that admits a foreign callee inherits its checks. The stack residue is measured (§2, the frame): 0 at every encoder-emitted call, 8 under `arena-grow`, which that row must realign or refuse beneath. Refusing is no narrowing under `:776`, whose scope is "every def the lowering emits": a foreign callee is no such def, and no foreign code is reachable from the image (no import table, no vDSO use, no signal handler entered, §2). Admitting one reopens `SU2`'s finished shape, which is not this row's to do |
| 10 | Order against the specced elements | RESOLVED: after `E330` and `E301`; in either order with `E319` | `E330` moves every path; `E301` retypes the same Mach fields and owns the checker this row extends; one lib-touching build at a time. `E319` reads the certificate's entries; its slot-path jump encoder is a positional statement of `conv-own` (§5.2), so whichever builds second makes it read the record and carries P7 |
| 11 | Byte movement | RESOLVED: none | Read by the DESIGN audit: `conv-own`'s argument list equals `arg-modrm` and `arg-rex` (`x64/mach.chiral:124-147`: `rdi rsi rdx rcx`, then `r8 r9` under `REX.R`), its result list equals `res-argreg`'s order (`:1710-1720`), its stack words equal `stk-arg-disp` (`:101`) and the zone (`:1712-1715`), and `conv-linux-sys`'s argument list equals `sys-modrm` (`:796-806`). `saved`, `kept` and `align` are read by no slot encoder. The bytes are measured at build by gate row A1 |

No question here needs the author: `:769`, `:776`, `:782` and `LE51`'s
audited seat settle each fork, and the open ones belong to rows that exist.

### 5a. Position sweep: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-239`),
every class, then the classes a convention boundary adds.

| class | CWE | today | how this shape holds it |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | `M16`'s sized out-buffer | outside the convention: a record names registers, never a length. `memory-discipline/M16` |
| the kernel writes into an immutable or shared cell | 471 | `M16` | outside the convention. `M16` |
| an extern declared at a type that differs from the routine | 686, 843 | `E262` for compiler-known names; `enforcement/N70`, `N28` for every extern (`docs/definitions/bug-classes.md:87`) | the placement half held by construction: caller and callee read one record, so argument and result positions cannot disagree. The type half stays `E262`, `N70`, `N28` |
| a value forged from an integer at a handle type | 822, 843 | `E262`'s atom pin; linear handles | outside the convention |
| an argument truncated at the crossing | 197, 681 | `SysRow` carries a name and a number (`sys-check.chiral:17`); `syscall-custody/SC8`, opened from this design (`docs/arcs/syscall-custody-arc.md:183`) | not a convention fact: every record location is a 64-bit register, and the width the kernel reads is per syscall number. `SC8` |
| a string without its terminator, or with an interior NUL | 170, 158 | counted strings | outside the convention |
| a kernel error code read as a value | 393, 252 | errors-as-values arc | outside the convention: `rets` says where `-errno` lands, its meaning is that arc's |
| a value read twice from shared memory | 367 | `memory-discipline/M15` | outside the convention |
| a call the effect row did not grant | 862 | `E39`, `ck-tiprog` | no new crossing route: a record grants nothing, `ti-sys` stays in registered hand code, and `cv-foreign` is refused (J4) |
| a routine on the far side builds its result at the wrong tag | 843 | `lowering-and-emit/LE41` | outside the convention |
| **added:** caller and callee disagree on where an argument or result sits | 628, 683, 685 | by uniformity alone (§2) | construction: one record read by the call encoder, the entry and return encoders, and the checker; J1, J8 and P1, P2 with mutants |
| **added:** a callee changes a register its caller relies on | no CWE entry (§2 queries) | `E301`'s O3, O5, one convention | C1's drop and C2 in the checker; C3 for `kept`; by construction for slot-emitted code (no encoding writes `rbx`, `r12` to `r15`); C5 for conformer labels |
| **added:** a tail call returns through a convention the caller's caller does not expect | no CWE entry | not reachable while one convention exists | C4; J5, J6 |
| **added:** a foreign callee entered with the stack misaligned, `DF` set, or the x87, MXCSR or vector-count state it assumes unmet | no CWE entry | no foreign callee exists | refused, J4; the obligations listed on `conv-sysv-c` for the row that admits one |
| **added:** a sensitive value left in a register after a return or across a syscall | 226, 1239 | `E301`'s O10 refuses a secret across any call | seated: `kept` is the location `LE55` and `KC95` read; zeroization at exit is `LE55`'s |
| **added:** a spilled value read under speculation | 1342 | Jasmin avoids it by not spilling (FD-202 §7) | seated: `E301`'s O10 and `LE55` |

Four added classes are absent from [[bug-classes]], which holds signature
disagreement at the type level only (`docs/definitions/bug-classes.md:87`):
a placement disagreement between caller and callee, a callee changing a
preserved register, a tail call through a mismatched convention, and a foreign
callee's unmet entry state. Named in the report for the register.

## 6. The mint packet

- **Elements:** one. The datum, the encoders that read it, the judge and the
  checker obligations constrain each other: an encoder reading one record and a
  checker reading another is the defect the element closes, so they ship
  together.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` frontmatter).
- **Catalog row:**
  `| E<NN> | **A calling convention on a function's type**: TalSig (LowerSig after E330) carries a convention kind (cv-own, cv-known, cv-foreign abi) and the target holds the records, each argument and result at a register or stack word, the registers saved, the registers kept untouched, the stack alignment owed (none for conv-own); conv-own, conv-linux-sys and conv-sysv-c stated once in lib/lowering/mach/conv.chiral and the target files, replacing E301's copy in place.chiral. The call, entry, return, syscall and slot-path continuation-jump encoders read the record, so chirality's own convention moves no byte. A whole-image judge checks every call target has a well-formed record, every tail call returns through its caller's convention, the entry, hand code, refused defs and conformer labels keep conv-own, and refuses every cv-foreign. E301's checker gains the image table and reads the callee's record at each call, the def's at each return, and keeps each kept register untouched with every callee's kept set covering it, so the check composes through calls with no fixpoint. Continuations stay E319's; secrets across a call are LE55's | primitive | LLVM calling conventions and preserve_mostcc (LLVMLANGREF:316-317, :400-412); GHC's known-call fast entry and IPRA (FD-201); regalloc2's fixed-register operands and CompCert's call-boundary check (FD-202); the SysV psABI (PSABILEVELS) and the Linux syscall ABI (PSABIKERNEL, FD-190); FD-189 | PAPER | Records/author-calls.md:769's function grain, under :776's shipping default: one convention stated six times and agreeing by test becomes one record that the encoders and the checker share, so a second convention cannot break the agreement. Designed by lowering-and-emit/LE54 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | A calling convention on a function's type: ConvK on TalSig (LowerSig after E330) and NFn; CLoc, Conv and the well-formedness judge in lib/lowering/mach/conv.chiral, read by E301's place.chiral in place of its own convention data; conv-own and conv-sysv-c in the x64 target, conv-linux-sys beside the Linux registry; x-cal, x-caln, x-tca, store-params, x-ret, x-retn, x-sys and E319's slot-path jump reading the record (E1, E2); conv-offender at emit beside arity-offender (C4 to C7, J1 to J9); E301's place-check taking the image table and reading it at each call and return and checking kept (C1 to C3, P1 to P7); cv-foreign refused | SH |`
- **The gate**, a new phase numbered at SPEC, a native judge over hand-built
  images in `E263`'s pattern (`prog/e263-n-ary-return.prog`):
  - **A1:** no emitted byte moves. The compiler rebuilt converges at
    `C1 == C2`, where a change that leaves emission alone converges
    (`docs/definitions/working-discipline.md:34-41`); `C1` is not compared with
    the committed binary, since its sources grow by this element. Phase 58's
    corpus keeps every `elf-sha256` it pins (`tools/test/samples/e39/corpus.tsv`).
    The mutant: `conv-own` with two argument registers swapped reddens both.
  - **J1 to J9**, each a refusal with its mutant reddening it: a call to a label
    with no row; a certificate-less def with a kind other than `cv-own`; a
    non-own entry; any `cv-foreign`; a tail call whose results differ; a tail
    call whose callee saves less than the caller owes; a malformed record
    (duplicate location, a result register also saved, `rsp`, a gap in stack
    words); a result count off `E263`'s arity; a conformer label with a non-own
    record.
  - **P1 to P6**, after `E301` builds, each against its checker: an argument
    away from the callee's record; a result read from the wrong location; a
    value kept across a call in a register the callee neither saves nor keeps;
    a `cv-known` def writing a kept register; a move of a kept pseudo-vreg; and
    one accepting row where a callee whose record saves `r10` lets the caller
    keep a value there across the call, the composition shown positive.
    `E301`'s own rows stay green unchanged, since `conv-own` is its fixed
    convention.
  - **P7**, once `E319` and `E301` have both built, carried by whichever of
    this element and `E319` builds second: a `cv-known` def whose continuation
    body writes a kept register is refused.
  - **E1:** a slot-emitted caller of a hand-built `cv-known` callee with
    permuted argument registers runs and exits 42.
  - **E2:** `x-sys` under a test record with `rdx` and `r10` swapped emits
    the swapped loads, read off its bytes; the mutant is an `x-sys` that keeps
    `sys-modrm`'s fixed order. It is the syscall kind's proof that the encoder
    reads the record, which A1 cannot give, since a fixed encoder and a reading
    one emit the same bytes under `conv-linux-sys`.
- **Size:** about 600 lines and 250 of gate, over about twelve files:
  `conv.chiral` new, about 90 (`ret-arity.chiral` is 121 lines for a
  comparable judge over records, `sys-check.chiral` 78); the judge, about 130;
  `ssa.chiral`, `erase.chiral`, `erased-nf.chiral` and the 22 lines naming
  `talsig` and 26 naming `n-fn`, about 70 mostly mechanical; the encoders in
  `x64/mach.chiral`, `listing/mach.chiral`, `mach.chiral` and `emit-core.chiral`,
  about 150, on fields `E301` has already retyped to `Loc`; the target records,
  about 40; `place-check.chiral`, about 80 for C1 to C3 and the table,
  reported against `E301`'s 460-line budget (`docs/arcs/parts/emitted-speed-X19.md` §5b).
  Basis: the analog files' measured sizes and `E301`'s own estimates for the
  fields it retypes.
- **Order:** after `E330` and `E301` build, in either order with `E319`
  (§5.3 row 10); the definition `E330` writes, `docs/definitions/lower.md`
  (`E330 SPEC:44-45`, `:631-632`), gains the function grain's paragraph from
  this design.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE52`
  (`E319`), `LE55`, `LE56`, `LE58`; [[arcs/emitted-speed-arc]] `X19` (`E301`),
  `X23`; `E263`, `E264`, `E266`; [[arcs/key-custody-arc]] `KC95`;
  [[banks/attack-position]]; [[banks/unboxed-products]];
  `records/author-calls.md:769`, `:775`, `:776`, `:782`; FD-189, FD-190,
  FD-201, FD-202.

Every `E#` named here is minted. `X23`, `LE55`, `LE56`, `LE58` and `KC95` are
roster rows.

## 7. Residue for the session

- **A register-placement bank is owed.** `X19` deferred it and this run writes
  one file; `docs/implementation/reg-disciplines.md:9-17` stands in. Its shards
  would be the convention records (this row), the certificate (`E301`), the
  value grain (`LE55`), the block grain (`LE56`) and the program grain (`LE58`).
- **Argument width at the syscall crossing** (CWE 197, 681) is homed:
  `syscall-custody/SC8`, opened 2026-11-18 from this design
  (`docs/arcs/syscall-custody-arc.md:183`).
- **The signal crossing's handler argument is any `I64`**
  (`lib/ports/process.port:18`). No handler is entered, because the kernel
  refuses a frame without `SA_RESTORER` and ends the process (§2), so nothing
  here needs a record; refusing a value other than `SIG_DFL` and `SIG_IGN` at
  the crossing is a refined extern type, `enforcement/N70`'s extern table the
  nearest home. Owed a row by the session.
- **Owed research:** one `FD` row stating LLVM's, Rust's and Zig's convention
  on the function and the call (pins LLVMLANGREF, RUSTREFUB, ZIGLANGREF, cited
  today under other rows); the vDSO's calling convention, unpinned, for any row
  that admits a foreign callee; a pin of Linux `arch/x86/kernel/signal_64.c`
  at v6.12, whose `:171-173` §2 cites as fetched and unpinned.
- **[[bug-classes]]** lacks the four added classes of §5a.

## 8. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `05be1a20`. **Verdict: PASS**, with
seventeen FIXes and no FLAG. Between `00c32fdd`, where §2 was measured, and
`05be1a20`, no `lib/` file moved; `E319`'s SPEC moved one line, outside the
spans cited here, and `records/author-calls.md` gained one row at its end. The
flip (`pack.py lowering-and-emit/LE54 --mint`) is not run by this audit: the
dispatch limited its writes to this file, so the mint is the session's next
step, and the roster row stays `designed`.

**The rulings.** `:769`: the function grain is seated on `TalSig`, composes
through calls by C1 to C4 with no fixpoint, and is checked by the
certificate's checker (C1 to C3) and a whole-image judge (C4 to C7). The
value, block and program grains are `LE55`, `LE56` and `LE58`, roster rows.
`:776`: every boundary kind the tree holds now has a row in §5.2 and a gate:
compiled defs and direct calls (J1, J8, P1 to P6, E1), closures and
dispatchers (J1, C4), continuations (`E319`'s `pw-entry`, P7), n-ary returns
(J8, C1, C2), hand functions (J2), syscalls (E2, J7), the process entry (J3),
conformer labels and the conformer call to `nb-arena-grow` (J9, J2), and
foreign callees (J4). The audit added the two kinds the design had left out,
the conformer-written call site and kernel entry into user code; neither was
dropped for convenience, and the signal handler entry is unreachable by the
kernel's own refusal, with the type gap returned to the session (§7). `:782`:
the level is named chirality lower, and the design now cites `E330`'s
definition and its identifier renames.

**J4 is honest.** No foreign code is reachable: one `PT_LOAD`, no import
table, no vDSO use, no signal handler entered. `:776` scopes "every def the
lowering emits", and a foreign callee is none. `SU2`'s finished shape is
"nothing". The kind and its record are stated so a later row inherits the
checks, and that row now has the measured stack residue it needs (§5.3 row 9).

**"conv-own moves no byte"** was a claim with no reading behind it, and its
gate compared `C1` with the committed binary, which a change adding sources to
the compiler cannot meet. The audit read the record against every positional
encoder (§5.3 row 11) and rewrote A1 as `C1 == C2` plus Phase 58's ELF hashes.
The same reading found `conv-own`'s `align` of 16 false under `arena-grow`
(§2, the frame), so `conv-own` owes no alignment and `conv-sysv-c` carries the
residue as an obligation.

**"E301's checker reads the record at each call"** described this element's
change as if it were `E301`'s. As specced, `E301` checks one fixed convention
from data in `place.chiral` and takes no table; the design now says the
element replaces that data with `conv-own` and adds the table, and that C1's
drop under `conv-own` equals `E301`'s predicted `cal` set.

**FIXes.**
1. §2, `E301`'s O3: the cited `:388-399` held none of it, and the syscall drop
   omitted the six argument registers; repointed to `:378-382`, with the
   SPEC's predicted sets (`E301 SPEC:305-306`).
2. §2, `E301` as specced: its convention data, its simulated boundary keys,
   `place-check`'s arguments, and the checker never walking a `ti-sys`.
3. §2, the frame: the entry residue measured by reading, the `arena-grow`
   residue of 8 found, citation lines corrected.
4. §5.0, `conv-own`'s `align` set to none, with the reason.
5. §5.0, `conv-sysv-c`'s `align` obligation under `arena-grow`.
6. §5.0, `(cl-stk k)` as `(l-inarg k)` was off by six: `l-inarg` is indexed
   by argument number; now `(l-inarg (j + 6))`.
7. §5.0, one statement: `place.chiral`'s copy of the convention replaced.
8. §5.1, the checker's change stated as this element's, against `E301`'s
   specced signature.
9. §5.2, continuations: `E319`'s slot-path jump is a positional statement of
   `conv-own`; P7; whichever builds second carries it. §5.3 row 10 amended.
10. §5.2, syscalls: C3 and the syscall drop reach nothing today; E2 added.
11. §5.2 and §2, the conformer call to `nb-arena-grow` placed by fixed bytes.
12. §5.2 and §2, kernel entry into user code: fork, and the signal handler
    never entered (Linux v6.12 `signal_64.c:171-173`, fetched, pin owed).
13. §5.3 row 3 and §6, the `n-fn` count: 22 in the fixture, 26 lines in all.
14. §5.3 row 11, byte movement backed by reading each encoder.
15. §6, A1 rewritten; its mutant named.
16. §6, catalog, ledger and Order: `LowerSig` after `E330`,
    `docs/definitions/lower.md`, P7, E2, `place.chiral`'s data replaced.
17. §5a and §7, argument width repointed to `syscall-custody/SC8`; the
    signal handler type gap and the `signal_64.c` pin returned as residue.

**Prior art.** §2's pins were opened at their cited lines (LLVMLANGREF
`:316-317`, `:400-412`, `:13852-13853`; RUSTREFUB `:56`; ZIGLANGREF `:6768`;
EVALAPPLY04 `:1595`; LLVMIPRAPROP `:13-14`; PSABIKERNEL `:36-37`; PSABILEVELS
`:462-480`, `:511`, `:523-524`, `:541`, `:740`), and each says what §2 says.
FD-19, FD-185 and FD-48 hold the three convention pins under other questions,
as §2 states; the `FD` row for this question stays owed (§7). PSABILEVELS
`:1200-1202` was added for the process-entry alignment.

**Next step:** `python3 tools/pack/pack.py lowering-and-emit/LE54 --mint`, by
the session.

⚑ *2026-11-18, from `E334`'s SPEC: C6 misses a case. A def with no
certificate promises its caller `rbx` and `r12` to `r15`, and a `cv-known`
callee that saves fewer breaks that promise with nothing checking it. The SPEC
adds gate rows J10 and PJ10, and the code forces carrying the kind on `TFn`
and naming the record constructor `conv-rec`, since `kernel.chiral` already
uses `conv`. The design's shape stands.*
