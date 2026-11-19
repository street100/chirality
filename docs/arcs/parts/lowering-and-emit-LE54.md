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
(`records/author-calls.md:782`).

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
| conformer-written functions | `arena-grow`, reached from inside the `alo` and `bnw` encodings, pushes `rcx rsi rdi rdx r8 r9 r10 r11` around a call to `nb-arena-grow`; `nb-heap-allocated`, reachable by `ti-call`, a leaf that clobbers `rsi` | `x64/mach.chiral:552-561`, `:576-590` | IMPLEMENTED | every compile |
| foreign callee | none, by design: the image is one ELF with one `PT_LOAD` and no import table, and the FFI seam's finished shape is "nothing" | `docs/arcs/substrate-floor-arc.md:79`, `:186` (`E23`, `SU2`); `lib/lowering/x64/elf.chiral:79` | absent, IMPLEMENTED as scoped | |

### Where the one convention is stated today

Chirality's own convention is stated six times, each positional, and two of
the statements carry the Linux syscall's convention as well:

| statement | what it fixes | where |
|---|---|---|
| `arg-modrm`, `x-load-arg`, `x-store-arg` | argument k below six in `rdi rsi rdx rcx r8 r9` | `x64/mach.chiral:124-147` |
| `stk-arg-disp`, `x-cal-stack` | argument k past five at `[rbp + 16 + 8(k-6)]`, written at `[rsp + 8(k-6)]` | `x64/mach.chiral:101`, `:1661-1681` |
| `res-argreg` | `E263`'s result order | `x64/mach.chiral:1712-1725` |
| the Mach's `stp`, `lda`, `clb` | "argpos slot", positional; the clobber table in argument-register indices | `lib/lowering/mach/mach.chiral:34-35`, `:62`; `emit-core.chiral:554-558` |
| `sys-rex`, `sys-modrm`, `clb-all` | the syscall's `r10` for `rcx`; calls and syscalls kill all six | `x64/mach.chiral:784-806`, `:1452-1453`, `:1474-1476` |
| `E301`'s data, specced | "argument order `7 6 2 1 8 9`, result order `0 2 7 6 1 8 9`, callee-saved `3 12 13 14 15`" | `docs/elements/specs/E301-rd-packed-SPEC.md:281-285` |

Caller and callee agree today by construction, because every call and every
entry goes through the same positional encoder. Nothing states the agreement,
and nothing would catch a second convention breaking it.

### What the placement design already decides

- `E301` (`emitted-speed/X19`, another lane's, `audited`, no code) checks the
  convention at a call (O4), at a return and a tail call (O5), and the clobber
  set at every call and syscall (O3), all against the one fixed convention
  (`docs/arcs/parts/emitted-speed-X19.md:373-411`). O3 already drops `rcx`,
  `r11` and `rax` at a syscall and every caller-saved register at a call
  (`:388-399`). O6 makes the convention the whole boundary contract between a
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
- The frame keeps `rsp`'s residue mod 16 at every call: `frame` rounds each
  frame and each outgoing area to 16 (`x64/mach.chiral:53-56`, used at
  `:1683-1700`). Whether a call is 16-aligned therefore rests on the entry
  stub's residue, which was not measured (§5 row 9).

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
  frame slot; `E301`'s `Loc` reads `(cl-stk k)` as `(l-inarg k)`.
- **Well-formed**, judged once per record: argument locations pairwise
  distinct, result locations pairwise distinct; stack words numbered from 0
  without a gap; every register in the target's universe, which holds neither
  `rsp` nor `rbp` (`E301`'s O7); `saved`, `kept` and the result registers
  pairwise disjoint.
- **The target's records**, x86 numbers as `E301` uses them:

| record | args | rets | saved | kept | align | source |
|---|---|---|---|---|---|---|
| `conv-own` | `7 6 2 1 8 9`, then stack 0.. | `0 2 7 6 1 8 9`, then stack 0.. | `3 12 13 14 15` | none | 16 | the six statements of §2, `E301 SPEC:281-285`; `align` from `frame` (§5 row 9) |
| `conv-linux-sys` | `0` (the number), `7 6 2 10 8 9` | `0` | none | every register but `0 1 11` | none | `x64/mach.chiral:784-806`; FD-190 |
| `conv-sysv-c` | `7 6 2 1 8 9`, then stack 0.. | `0 2` | `3 12 13 14 15` | none | 16 | PSABILEVELS:462-480, :523-524; FD-189 |

  `kept` of `conv-own` is empty because under `rd-packed` a def may home
  values in `rbx` and `r12` to `r15`, saving and restoring them
  (`docs/arcs/parts/emitted-speed-X19.md` §5 row 3), so they are saved and
  never kept. `conv-sysv-c` carries obligations no register list states (`DF`
  clear, x87 mode, MXCSR and x87 control words preserved, the vector count in
  `rax` for variable arguments, the red zone); they are listed with the record
  and checked by nothing, because the kind is refused (row 9).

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

C1 to C3 run inside `E301`'s walk, on certified defs. C4 to C7 read records and
the image's structure alone, so a judge checks them on every def, hand code
included, beside the five emit judges.

### 5.2 Every boundary kind, disposed

| kind | disposition | held by |
|---|---|---|
| compiled def, direct call | `cv-own` from lowering; `cv-known` when `X23` assigns a record | encoders read the callee's record; C1, C2, C3 in the checker; C7 in the judge |
| tail call | the callee's record for its arguments, the caller's for what returns | C4 in the judge; C1's argument half in the checker |
| closures and dispatchers | direct calls to `$applyn<n>`; a dispatcher is a labelled def like any other and C4 binds each arm's tail call to its record. Which dispatchers `X23` may give a record is `X23`'s | the same rows; no indirect call form exists, and `ti-callee` is exhaustive with no `_` so a new call form is read there first (`ir.chiral:57-59`); the judge's walk is exhaustive the same way |
| continuation | no record on any type: a continuation never escapes (`:775`), and its entry is the certificate's to locate and compare | `E319` step 6 (`pw-entry`); C3 walks continuation bodies, so a kept register holds inside them |
| n-ary return | `rets` of the record, `E263`'s order in `conv-own` | C1, C2; C7 joins the record's count to `arity-offender`'s |
| hand-written functions | `cv-own` by origin, met by construction: emitted through `store-params` and `x-ret`, which read the record, and no encoding writes `rbx` or `r12` to `r15` (`E301`'s row T, `docs/arcs/parts/emitted-speed-X19.md:418-420`) | C6 in the judge; a non-own declaration waits on `LE56`'s typed blocks |
| syscall | `conv-linux-sys`, data beside the registry rows in the target's OS file | `x-sys` reads the record; `ck-tiprog` and `pure-lib-offender` keep `ti-sys` in registered hand code (`compile-emit.chiral:442-446`); C3 at each `ti-sys`; the checker's O3 drop reads the record |
| process entry | the stub calls the entry under `cv-own` | C5 in the judge |
| conformer stubs | `arena-grow` is no lower-level function: it lives inside the `alo` and `bnw` encodings, whose clobber keys and pushed set `E301` already states (O3, O10); `nb-heap-allocated` is `cv-own` | `E301`; C5 |
| foreign callee | the kind `cv-foreign "sysv"` and the record `conv-sysv-c` exist; any label or extern carrying `cv-foreign` is refused at emit | gate row J4 and its mutant; no row admits one (row 9) |

### 5.3 Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Datum and seat | RESOLVED: Shape B | `LE51`'s seat on `TalSig` (`docs/arcs/parts/lowering-and-emit-LE51.md:349`); the chokepoint's target independence (`sys-check.chiral:11-13`); `E263`'s whole-image table as the carriage precedent (`ret-arity.chiral:16-17`, `:43-47`) |
| 2 | The record's fields | RESOLVED: args, rets, saved, kept, align | fixed-register constraints and clobbers are what a validator checks (FD-202 §2); `kept` is the composition `:769` names, read by `LE55` and `LE58`; `align` is the one stack fact a foreign record needs (PSABILEVELS:523-524) |
| 3 | How the kind reaches emit | RESOLVED: a field on `NFn` beside `E301`'s labelled set, filled by `erase-fn` from the def's `TalSig`; hand, link and conformer labels take `cv-own` by origin when `emit-elf-m` builds the table | `E301` already threads a per-def fact through `NFn` to the emit entry (`docs/arcs/parts/emitted-speed-X19.md:462-466`); 26 `n-fn` constructions, 24 of them in the fixture `prog/e263-n-ary-return.prog` |
| 4 | Upper-level spelling | RESOLVED: none | no consumer: a function value reaches the machine as a closure cell called through a dispatcher label, so a convention on the upper arrow constrains nothing (`PRINCIPLES.md` §6); a foreign extern's spelling waits on row 9 and a hand block's on `LE56` |
| 5 | Which records `X23` assigns, and how a refused `cv-known` def is demoted | DEFERRED(`emitted-speed/X23`) | C6 fixes the invariant: a def without an accepted certificate is `cv-own`. The assignment and the demotion, which resets the def to `cv-own` and re-places its callers, are `X23`'s untrusted driver; the judge and the checker check whatever it leaves |
| 6 | Secrets across a call | DEFERRED(`lowering-and-emit/LE55`, `key-custody/KC95`) | `kept` gives a secret its one location across a call; whether `E301`'s O10 admits it there, and what a syscall's copy of the register file into kernel memory (FD-190) means for it, is the value grain's |
| 7 | Hand functions declaring another convention | DEFERRED(`lowering-and-emit/LE56`) | today every hand function is `cv-own` by construction (§5.2) |
| 8 | The program's requirement at the entry | DEFERRED(`lowering-and-emit/LE58`) | the entry's record and the composed `kept` sets are what a profile's requirement would read |
| 9 | The foreign kind | RESOLVED: refused with a gate | no foreign symbol can be linked: one `PT_LOAD`, no import table, an unknown label refused at assembly (`ret-arity.chiral:12-13`), and the FFI seam's finished shape is "nothing" (`docs/arcs/substrate-floor-arc.md:79`). `:776` asks every kind covered or refused with a gate; J4 is the gate. The record and its non-register obligations are written so the row that admits a foreign callee inherits its checks; that row must also measure the entry stub's stack residue, unmeasured here |
| 10 | Order against the specced elements | RESOLVED: after `E330` and `E301`; independent of `E319` | `E330` moves every path; `E301` retypes the same Mach fields and owns the checker this row extends; one lib-touching build at a time. `E319` reads the certificate's entries and nothing here |
| 11 | Byte movement | RESOLVED: none | `conv-own` encodes today's positions, so every encoder reading it emits today's bytes; gate row A1 holds `C1 == C2` equal to the committed binary |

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
| an argument truncated at the crossing | 197, 681 | no row: `SysRow` carries a name and a number (`sys-check.chiral:17`) | not a convention fact: every record location is a 64-bit register, and the width the kernel reads is per syscall number. Owed: a width per registry row and a refined extern type that refuses a value above it, homed by the session (§7) |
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
  `| E<NN> | **A calling convention on a function's type**: TalSig carries a convention kind (cv-own, cv-known, cv-foreign abi) and the target holds the records, each argument and result at a register or stack word, the registers saved, the registers kept untouched, the stack alignment owed; conv-own, conv-linux-sys and conv-sysv-c stated once in lib/lowering/mach/conv.chiral and the target files. The call, entry, return and syscall encoders read the record, so chirality's own convention moves no byte. A whole-image judge checks every call target has a well-formed record, every tail call returns through its caller's convention, the entry, hand code, refused defs and conformer labels keep conv-own, and refuses every cv-foreign. E301's checker reads the callee's record at each call, the def's at each return, and keeps each kept register untouched with every callee's kept set covering it, so the check composes through calls with no fixpoint. Continuations stay E319's; secrets across a call are LE55's | primitive | LLVM calling conventions and preserve_mostcc (LLVMLANGREF:316-317, :400-412); GHC's known-call fast entry and IPRA (FD-201); regalloc2's fixed-register operands and CompCert's call-boundary check (FD-202); the SysV psABI (PSABILEVELS) and the Linux syscall ABI (PSABIKERNEL, FD-190); FD-189 | PAPER | Records/author-calls.md:769's function grain, under :776's shipping default: one convention stated six times and agreeing by test becomes one record that the encoders and the checker share, so a second convention cannot break the agreement. Designed by lowering-and-emit/LE54 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | A calling convention on a function's type: ConvK on TalSig and NFn; CLoc, Conv and the well-formedness judge in lib/lowering/mach/conv.chiral; conv-own and conv-sysv-c in the x64 target, conv-linux-sys beside the Linux registry; x-cal, x-caln, x-tca, store-params, x-ret, x-retn and x-sys reading the record; conv-offender at emit beside arity-offender (C4 to C7, J1 to J9); E301's place-check reading the table at each call and return and checking kept (C1 to C3, P1 to P6); cv-foreign refused | SH |`
- **The gate**, a new phase numbered at SPEC, a native judge over hand-built
  images in `E263`'s pattern (`prog/e263-n-ary-return.prog`):
  - **A1:** the compiler rebuilt converges `C1 == C2`, equal to the committed
    binary.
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
  - **E1:** a slot-emitted caller of a hand-built `cv-known` callee with
    permuted argument registers runs and exits 42.
- **Size:** about 600 lines and 250 of gate, over about twelve files:
  `conv.chiral` new, about 90 (`ret-arity.chiral` is 121 lines for a
  comparable judge over records, `sys-check.chiral` 78); the judge, about 130;
  `ssa.chiral`, `erase.chiral`, `erased-nf.chiral` and the 22 `talsig` and 26
  `n-fn` constructions, about 70 mostly mechanical; the encoders in
  `x64/mach.chiral`, `listing/mach.chiral`, `mach.chiral` and `emit-core.chiral`,
  about 150, on fields `E301` has already retyped to `Loc`; the target records,
  about 40; `place-check.chiral`, about 80 for C1 to C3 and the table,
  reported against `E301`'s 460-line budget (`docs/arcs/parts/emitted-speed-X19.md` §5b).
  Basis: the analog files' measured sizes and `E301`'s own estimates for the
  fields it retypes.
- **Order:** after `E330` and `E301` build; the definition `E330` writes
  gains the function grain's paragraph from this design.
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
- **A roster row is owed for argument width at the syscall crossing** (CWE 197,
  681): a width per registry row and a refined extern type refusing a value
  above it. Shard 7 names the class with no owner; `enforcement/N70`'s extern
  table is the nearest home.
- **Owed research:** one `FD` row stating LLVM's, Rust's and Zig's convention
  on the function and the call (pins LLVMLANGREF, RUSTREFUB, ZIGLANGREF, cited
  today under other rows); the vDSO's calling convention, unpinned, for any row
  that admits a foreign callee.
- **[[bug-classes]]** lacks the four added classes of §5a.
