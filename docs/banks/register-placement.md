---
node: banks/register-placement
layer: bank
tier: depth
related: [glossary, status-ledger, banks/attack-position, banks/unboxed-products, banks/custody, banks/verification, arcs/lowering-and-emit-arc, arcs/emitted-speed-arc, arcs/key-custody-arc, arcs/ownership-and-trust-arc, arcs/syscall-custody-arc, bug-classes, trust-boundary, certificate-discipline]
status: draft
updated: 2026-11-18
---

# Bank: register-placement

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** Elsewhere placement is two monoliths: "the calling
> convention", an attribute the programmer keeps matched on both sides of a
> call, and "the register allocator", a pass the compiler trusts. Here
> placement is a requirement stated in a type and checked, at the four grains
> of `records/author-calls.md:769` (a value, a function, a block, a program),
> under `:776`'s full scope ("every def the lowering emits is covered or its
> refusal is named and gated"). `emitted-speed/X19` met no bank for it and
> deferred one (`docs/arcs/parts/emitted-speed-X19.md:290`), and
> `lowering-and-emit/LE54` owed it (`docs/arcs/parts/lowering-and-emit-LE54.md:521`),
> naming its shards. `docs/implementation/reg-disciplines.md:9-17` stood in.
> Build-state: `records/conformance-map.md` holds no row for `E263`, `E266`,
> `E301`, `E319`, `E334` or `E336` (grep, 2026-11-18), so each cell's state
> comes from the ledger, the roster or the code.

Measured 2026-11-18 at `HEAD` `41d8c95d`. No `lib/` file is modified in the
working tree (`git status --short lib/`).

---

## 1. The concept in chirality

**The one-sentence truth.** Every value that crosses a boundary sits at a
location some record states, and every such location is checked where it is
used: today one convention, stated positionally and agreeing by construction,
holds every lowered value in a stack slot; the certificate, the convention
records, the secret's residency and the program's requirement are specced or
designed, each in its own element or row.

**What register-placement IS.**

- **A cell per case.** Each case below names what must be stated (a register,
  a stack word, a set kept untouched, a rung), what checks it, and the element
  or row that owns it. §2 is the coverage.
- **Composed through calls.** A function may promise to keep a register only if
  every callee keeps it too (`E334`'s C3,
  `docs/arcs/parts/lowering-and-emit-LE54.md:348-353`), so the check is local to
  each def given the image table, with no fixpoint (`:338-340`).
- **Checked by a small trusted reader of an untrusted producer's output.** The
  allocator emits a certificate listing every move and spill; the checker
  re-derives the dataflow in one forward walk (`records/findings.md:5961`,
  FD-202; `docs/elements/specs/E301-rd-packed-SPEC.md:28-36`).
- **Bounded by rung.** What a placement proves holds for the program's own
  memory at trust rung 1 (`docs/definitions/trust-boundary.md:123-129`); the
  kernel's register copy is `ownership-and-trust/O14`'s at rung 2, and the
  observer of every CPU happening is `key-custody/KC95`'s at every rung
  (`docs/elements/catalog.md:767`, `E336`).

**What it IS NOT.**

- **A profile knob.** `:769` removed the `(regs …)` clause and superseded call 3
  of `reg-disciplines.md`; disciplines stay plug-ins, and a profile states a
  requirement at the entry (Shard 6).
- **Built past the one convention.** No certificate, record, residency rung or program clause exists in
  `lib/`: `lib/lowering/mach/` holds no `place.chiral`, `conv.chiral` or
  `rung.chiral` (`ls`, 2026-11-18).
- **A layout for foreign callers.** No foreign callee is reachable from the
  image (`docs/arcs/parts/lowering-and-emit-LE54.md:86`), and `E334` refuses the
  kind with a gate (`:398`).

**What is built today.** One uniform convention and hand code at the erased
level. `lib/lowering/x64/mach.chiral:7` reads "every virtual register in a stack
slot, rax/rcx scratch"; the shipping `emit` is `rd-cache` (`x64-peep` over
truthful slots), beside `emit-truthful` and `emit-param`
(`lib/lowering/x64/emit.chiral:6-15`). The convention is stated six times,
each positional (`docs/arcs/parts/lowering-and-emit-LE54.md:88-100`), and
"Caller and callee agree today by construction ... Nothing states the
agreement" (`:102-104`). The hand library is 157 `ti-fn` at the erased level
(106 in `lib/lowering/tal/sys.chiral`, 46 in `bytes.chiral`, 5 in
`sys-linkage.chiral`, `grep -c '(ti-fn '`), emitted on truthful slots and never
handed to an allocator (`docs/implementation/rd-packed-cert.md:40-43`).

---

## 2. The refraction: the shards, their homes, their build-state

State is one of four: **built** (code in `lib/` on every compile), **specced**
(an audited SPEC, no code), **designed** (a design under `docs/arcs/parts/`, no
SPEC), **open** (a roster row, no design). A rung limit is a cell whose state
is that of the row owning the higher rung.

### Shard 1: the one convention, as built · **CONFORMS (no element row but E263, E76)**
- **Home.** `lib/lowering/x64/mach.chiral` (the encoders), `lib/lowering/tal/sys-check.chiral`
  (the registry), `lib/lowering/compile-emit.chiral` (the judges).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 1 | argument k below six in `rdi rsi rdx rcx r8 r9` | `arg-modrm`, `x-load-arg`, `x-store-arg` (`lib/lowering/x64/mach.chiral:124-147`) | construction: every call and entry goes through the same encoder | built | none; `E334` makes it a record |
| 2 | argument k from six at `[rbp + 16 + 8(k-6)]` | `stk-arg-disp` (`lib/lowering/x64/mach.chiral:101`) | construction | built | none; `E266` lifts the tail-call demotion past six, specced (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`) |
| 3 | result 0 in `rax`, 1 to 6 in `rdx rdi rsi rcx r8 r9`, 7 and past in the outgoing zone | `res-argreg` (`lib/lowering/x64/mach.chiral:1720`) | the whole-image arity judge, `arity-offender` (`lib/lowering/compile-emit.chiral:454`) | built | `E263` (`docs/elements/ledger.md:516`) |
| 4 | every lowered vreg in a stack slot, `rax` and `rcx` scratch | `lib/lowering/x64/mach.chiral:7` | nothing: the slot is the only location | built | `emitted-speed/X19` retires it (Shard 2) |
| 5 | a syscall: number in `rax`, arguments in `rdi rsi rdx r10 r8 r9`, result in `rax`; `rcx`, `r11` lost | `sys-rex`, `sys-modrm`, `x-sys` (`lib/lowering/x64/mach.chiral:784-834`); `clb-all` (`:1452`) | construction: nothing lives in a register between chunks (`:784-788`) | built | none; `E334`'s `conv-linux-sys` makes it a record |
| 6 | a syscall reachable only through a registered hand function, keyed by name | `SysRow` (`lib/lowering/tal/sys-check.chiral:17`) | `ck-tiprog`, default-deny (`lib/lowering/compile-emit.chiral:445`) | built | `E76`, ENFORCED (`docs/elements/ledger.md:199`) |
| 7 | `ti-sys` outside the hand library | the instruction (`lib/lowering/tal/ir.chiral:38`) | refused twice, `pure-lib-offender` (`lib/lowering/compile-emit.chiral:370`) and `ck-tiprog` (`:445`) | built | `E76` |
| 8 | hand code at the erased level: 157 `ti-fn`, every value in a truthful slot | `docs/implementation/rd-packed-cert.md:40-43` | construction: emitted through `store-params` and `x-ret`, and no encoding writes `rbx` or `r12` to `r15` (`docs/arcs/parts/lowering-and-emit-LE54.md:393`) | built | `lowering-and-emit/LE56` types it (Shard 5) |
| 9 | the process entry: a stub calls the entry def and reads `rax` alone | `lib/lowering/compile-emit.chiral:138-152` | `ret-arity`'s rule 5 (`lib/lowering/tal/ret-arity.chiral:15`) | built | `E263`; `E334`'s C5 states it |
| 10 | a conformer-written call: `arena-grow` pushes eight registers and places `nb-arena-grow`'s four arguments by fixed bytes, at stack residue 8 | `lib/lowering/x64/mach.chiral:552-570` | construction (`docs/arcs/parts/lowering-and-emit-LE54.md:84`) | built | `E334`'s C5, C6 and J2 hold the callee at `cv-own` (`:396`) |
| 11 | an indirect call | none exists: a call is encoded only as a relative call to a label (`docs/arcs/parts/lowering-and-emit-LE54.md:74`) | `ti-callee` is exhaustive with no wildcard (`:390`) | built | absent by construction |
| 12 | closures and dispatchers | defunctionalized: a call through a closure is a direct call to `$applyn<n>` (`docs/arcs/parts/lowering-and-emit-LE54.md:75`) | the direct-call cells | built | `emitted-speed/X23` owns which dispatchers get a record |

### Shard 2: the placement certificate · **BUILD (E301), specced**
- **Home.** `lib/lowering/mach/place.chiral`, `place-check.chiral`,
  `place-alloc.chiral`, `emit-packed.chiral`, all new
  (`docs/elements/ledger.md:554`). SPEC `status: audited`, roster `specced`
  (`docs/arcs/emitted-speed-arc.md:582`). Shipping default for lowered defs once
  green, `records/author-calls.md:776` option (a).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 13 | each lowered vreg's location at each step, a register or a spill slot, every move and spill listed | the certificate, `Loc`, `Mv`, `Step`, `Cert` | `place-check`, O1 and O2 (`docs/arcs/parts/emitted-speed-X19.md:364-372`), at most 460 lines (`docs/elements/specs/E301-rd-packed-SPEC.md:28-36`) | specced | `E301` |
| 14 | the registers each op, call and syscall destroys | the clobber table over the whole register file | O3 (`docs/arcs/parts/emitted-speed-X19.md:373-402`); predicted call and syscall set `{0 1 2 6 7 8 9 10 11}` (`docs/elements/specs/E301-rd-packed-SPEC.md:305-306`) | specced | `E301` |
| 15 | arguments and results at their convention positions at a call, a return and a tail call | the convention as data in `place.chiral` (`docs/elements/specs/E301-rd-packed-SPEC.md:281-285`) | O4, O5, by simulating each boundary sequence (`:293-295`; `docs/arcs/parts/emitted-speed-X19.md:403-411`) | specced | `E301`; `E334` replaces the data with its record |
| 16 | a packed def meeting a slot def in either direction | the convention alone | O6 (`docs/arcs/parts/emitted-speed-X19.md:412-424`) | specced | `E301` |
| 17 | `rsp` and `rbp` outside the universe; every slot inside the frame | the register universe | O7 (`docs/arcs/parts/emitted-speed-X19.md:425-435`) | specced | `E301` |
| 18 | a refused certificate | the refusal as a value | the def emits under `rd-param`, named and gated (`records/author-calls.md:776`) | specced | `E301` |
| 19 | a secret-labelled value in a slot, or live across any call | the label on `TalTy` carried in `NFn` | O10 refuses, with no fallback (`docs/arcs/parts/emitted-speed-X19.md:455-473`; `docs/elements/specs/E301-rd-packed-SPEC.md:296`) | specced | `E301`; `E336` widens the call clause (Shard 4) |
| 20 | a continuation's entry: registers and the linear values still unused | `E319`'s entry type, the certificate entry per continuation | `pw-entry` at each jump, each body walked once from its entry (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:228-237`) | specced | `E319` (`docs/elements/ledger.md:572`), under `records/author-calls.md:775` |

### Shard 3: the function grain, a convention as one record · **REFACTOR (E334), specced**
- **Home.** `lib/lowering/mach/conv.chiral` (new) and the target files; the kind
  on `TalSig` and `TFn` (`docs/elements/ledger.md:587`). SPEC `status: audited`;
  the record's constructor is `conv-rec`, since `kernel.chiral` holds `conv`
  (`docs/arcs/parts/lowering-and-emit-LE54.md:627-632`). Built after `E330` and
  `E301` (`:413`).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 21 | chirality's own convention as one record the encoders and the checker read | `conv-own` (`docs/arcs/parts/lowering-and-emit-LE54.md:321`) | gate A1: no byte moves; J7 well-formedness | specced | `E334` |
| 22 | the Linux syscall as a record | `conv-linux-sys` (`docs/arcs/parts/lowering-and-emit-LE54.md:322`) | E2: `x-sys` reads the record off a swapped test record (`:394`) | specced | `E334` |
| 23 | a value surviving a call only in a register the callee saves or keeps | the callee's record | C1 in the checker (`docs/arcs/parts/lowering-and-emit-LE54.md:342-345`) | specced | `E334` |
| 24 | a register a function promises never to touch, composed through its callees and syscalls | `kept` | C3 (`docs/arcs/parts/lowering-and-emit-LE54.md:348-353`) | specced | `E334` |
| 25 | a tail call returning through the convention its caller's caller expects | both records | C4, gate J5, J6 (`docs/arcs/parts/lowering-and-emit-LE54.md:354-357`) | specced | `E334` |
| 26 | the entry, hand code, refused defs and conformer labels at `cv-own`; a certificate-less def's promise of `rbx`, `r12` to `r15` to its caller | origin | C5, C6, J2, J3, J9, and J10, PJ10 added by the SPEC (`docs/arcs/parts/lowering-and-emit-LE54.md:358-369`, `:627-632`) | specced | `E334` |
| 27 | every label a call names has a well-formed record whose result count is `E263`'s arity | the image table | C7, J1, J8 (`docs/arcs/parts/lowering-and-emit-LE54.md:370-372`) | specced | `E334` |
| 28 | a foreign callee, with the state a C callee assumes (16-byte alignment, `DF` clear, x87 and MXCSR control, the vector count in `rax`, the red zone) | `cv-foreign "sysv"`, `conv-sysv-c` (`docs/arcs/parts/lowering-and-emit-LE54.md:323`, `:328-335`) | refused at emit, J4 (`:398`, `:412`) | specced | `E334`; admitting one reopens `substrate-floor/SU2` |
| 29 | a slot-path continuation jump, a seventh positional statement of `conv-own` | `E319`'s jump encoder | reads `conv-own.args`; P7 for a kept register inside a body (`docs/arcs/parts/lowering-and-emit-LE54.md:391`) | specced | whichever of `E334` and `E319` builds second |
| 30 | a convention per known callee: arguments, results and preserved registers following the callee's real use | `cv-known` records | C1 to C7 check whatever is assigned; the assignment and demotion are untrusted (`docs/arcs/parts/lowering-and-emit-LE54.md:408`) | open | `emitted-speed/X23` (`docs/arcs/emitted-speed-arc.md:594`), blocked on `X19` built |
| 31 | vector registers as homes, in every clobber set and in the dirty universe | `Loc` names the sixteen general registers alone | none yet | open | `emitted-speed/X24` (`docs/arcs/emitted-speed-arc.md:595`) |
| 32 | an argument's width at the syscall crossing (CWE 197, 681) | each registry row's width per argument | none: every record location is a 64-bit register (`docs/arcs/parts/lowering-and-emit-LE54.md:430`) | open | `syscall-custody/SC8` (`docs/arcs/syscall-custody-arc.md:183`) |
| 33 | a signal handler entry | none reachable: `sa_flags` zero and the kernel refuses a frame without `SA_RESTORER` (`docs/arcs/parts/lowering-and-emit-LE54.md:397`; FD-210, `records/findings.md:6166`) | the kernel; the handler argument is any `I64` | open | `concurrency/CC3` closes the type to `SIG_DFL` and `SIG_IGN` (`docs/arcs/concurrency-arc.md:150`) |
| 34 | a block that moves `rsp` and `rbp`, a context switch | a record whose universe holds them | a checker rule for the switch | open | `lowering-and-emit/LE65` (`docs/arcs/lowering-and-emit-arc.md:706`) |

### Shard 4: the value grain, a secret's residency · **BUILD (E336), specced**
- **Home.** `lib/lowering/mach/rung.chiral` (new), `place.chiral`'s zero step,
  `place-check.chiral` V2 to V6 and V8, the `zr` key (`docs/elements/ledger.md:589`).
  SPEC `status: audited`; designed by `lowering-and-emit/LE55`. Holds at T0 for
  the program's memory at trust rung 1 (`docs/elements/catalog.md:767`).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 35 | a secret's residency rung, `reg` by default and `mem` stated | `(tt-sec (rung Rung) (t TalTy))` (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:55`) | the rung carried to `NFn` | specced | `E336` |
| 36 | the surface label setting the rung (V1) | the label's seat in `lower.chiral` | refused on a boxed representation, `rf-boxed` | specced, its step waits on `crypto-primitives/K68` | `E336` (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:42`) |
| 37 | a `reg` secret written into memory | the rung | V2 (`docs/arcs/parts/lowering-and-emit-LE55.md:294`) | specced | `E336` |
| 38 | a secret across a call: only in a register the callee keeps, at a labelled parameter of equal or stronger rung | `E334`'s `kept` and the callee's labelled positions | V3 (`docs/arcs/parts/lowering-and-emit-LE55.md:300`) | specced | `E336` over `E334` |
| 39 | a secret live across a syscall that duplicates the process | `conv-linux-sys` | V4 (`docs/arcs/parts/lowering-and-emit-LE55.md:312`) | specced | `E336` |
| 40 | a dirty register or dirty flags at a call, tail call, return, syscall or grow-stub step | a content state per register and for the flags | V5, V6: an inserted `sub r32, r32`, which defines all six status flags (`docs/arcs/parts/lowering-and-emit-LE55.md:326`, `:364`; FD-210 item 6) | specced | `E336` |
| 41 | a secret that does not fit the registers | the allocator's reason | the compile fails naming it, `rf-pressure` (`docs/elements/catalog.md:767`) | specced | `E336`; `X24` widens the file |
| 42 | the kernel's register copy at a syscall or interrupt (`pt_regs`, kept past return) | none at rung 1 | V5 zeroes dead secrets before a syscall; an interrupt is unpredictable (`docs/arcs/parts/lowering-and-emit-LE55.md:458`; FD-210 item 4) | open, a rung-1 limit | `ownership-and-trust/O14` at rung 2, preemption-disabled critical sections (`docs/arcs/ownership-and-trust-arc.md:67`) |
| 43 | the physical register an architectural zero leaves behind | none | not claimed; vendors free the old physical register at rename (FD-210 item 5; `docs/arcs/parts/lowering-and-emit-LE55.md:464`) | open, a limit at every rung | `key-custody/KC95` |
| 44 | an observer of every CPU happening, registers included | none | does not hold at either rung (`docs/arcs/parts/lowering-and-emit-LE55.md:463`) | open | `key-custody/KC95` (`docs/arcs/key-custody-arc.md:692`) |

### Shard 5: the block grain, checked lower-level blocks · **BUILD (unminted), designed**
- **Home.** `lowering-and-emit/LE56`, roster `designed`, `unminted`
  (`docs/arcs/lowering-and-emit-arc.md:697`). Its first blocks are the hand
  library of Shard 1 cell 8.

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 45 | a block written at the lower level with its registers named, joined to the code above | `LowerBlock`, `BConv` | B1 to B9 at admission (`docs/arcs/parts/lowering-and-emit-LE56.md:509-511`) | designed | `LE56` |
| 46 | the hand library, once typed and single-assignment: on the allocator or kept on slots | the 2026-08-02 exemption (`docs/implementation/rd-packed-cert.md:40-43`) | refusals named per function under (a) | designed, blocked on `records/author-calls.md:788` (`unreviewed`) | `LE56` question 5 (`docs/arcs/parts/lowering-and-emit-LE56.md:363`) |
| 47 | a hand function declaring a convention other than `cv-own` | a block's `BConv` | `E334`'s judge | designed | `LE56`; `E334` defers it (`docs/arcs/parts/lowering-and-emit-LE54.md:410`) |
| 48 | a secret inside a block | the block register's `tt-sec` and rung | `E336` under question 5 (a); refused under (b) (`docs/arcs/parts/lowering-and-emit-LE56.md:369`) | designed | `LE56` over `E336` |

### Shard 6: the program grain, a profile's requirement at the entry · **BUILD (unminted), designed**
- **Home.** `lowering-and-emit/LE58`, roster `designed`, `unminted`
  (`docs/arcs/lowering-and-emit-arc.md:699`). The seal's two entry questions
  are dissolved by reconcile, each to a draft decision: `:789` (a user
  namespace) and `:790` (the entry window). `:792` (a tracer from an ancestor
  pid namespace) is under reconcile. Rung 1 per path, FD-207
  (`records/findings.md:6078`).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 49 | a profile's requirement, `(placement (secrets registers) (observer sealed))`, met over every profile, strongest by default when the image holds a secret | the clause (`docs/arcs/parts/lowering-and-emit-LE58.md:327-358`) | PG1 to PG7 at emit | designed | `LE58` |
| 50 | a core dump: every page and every register | the seal's dumpable step | refused under `sealed` (`docs/arcs/parts/lowering-and-emit-LE58.md:461`; FD-210 item 2) | designed | `LE58` |
| 51 | a debugger or tracer attaching after the entry, the ptrace-gated proc files, CPU-wide sampling | the seal | refused, root a rung-1 limit (`docs/arcs/parts/lowering-and-emit-LE58.md:462-465`) | designed | `LE58` |
| 52 | an observer owning the user namespace the image runs in | an admission naming the owner | refused under canonical (`docs/arcs/parts/lowering-and-emit-LE58.md:467`) | designed; `records/author-calls.md:789` dissolved | `LE58` |
| 53 | what a party set up between `execve` and the seal | step 0, `seal-window` | refused for an image its executor can read (`docs/arcs/parts/lowering-and-emit-LE58.md:466`) | designed; `records/author-calls.md:790` ruled (f) with (g), 2026-11-19 | `LE58`; `LE66` the image's provenance |
| 54 | a tracer that seized the launcher from an ancestor pid namespace | none: `TracerPid` reads 0 from inside (FD-207) | none yet | designed, blocked on `records/author-calls.md:792` | `LE58` |
| 55 | swap and hibernation | `reg` words in no page; `mem` content by PG4 | hibernation inhibited (`docs/arcs/parts/lowering-and-emit-LE58.md:469-470`) | designed | `LE58`; `key-custody/KC89` for `mem` content |
| 56 | the kernel's register save area at a syscall, interrupt, NMI or SMI | none at rung 1 | a limit (`docs/arcs/parts/lowering-and-emit-LE58.md:471`) | open, a rung-1 limit | `ownership-and-trust/O14`, NMI and SMI excepted |

---

## 3. Cross-cuts: where a shard of "register-placement" IS a shard of another concept

**C1 · The convention boundary IS the crossing (Shard 3 ↔ [[banks/attack-position]]
Shard 7).** `LE54`'s sweep adds six classes to the crossing's table
(`docs/arcs/parts/lowering-and-emit-LE54.md:436-441`); four of them, a placement
disagreement, a callee changing a preserved register, a tail call through a
mismatched convention and a foreign callee's unmet entry state, have no row in
[[bug-classes]] (`:443-447`).

**C2 · The secret's placement IS attack-position Shard 9 (Shard 4 ↔
[[banks/attack-position]], `docs/banks/attack-position.md:253`).** That shard's
rows for the physical register file, the zero instruction's flags and the
signal frame are the cells 40, 43 and 33 here, pinned by FD-210.

**C3 · The result registers ARE unboxed products' return (Shard 1 cell 3 ↔
[[banks/unboxed-products]] Shard 2).** `E263`'s order and zone are chirality's
own convention's `rets`; `E334` states them in `conv-own` and checks the count
against `E263`'s arity (cell 27).

**C4 · The certificate IS the verification bank's producer and checker (Shard 2
↔ [[banks/verification]], [[certificate-discipline]]).** An untrusted allocator
and a trusted checker of at most 460 lines; CompCert's validated allocation is
the pinned precedent (FD-202).

**C5 · The register root IS custody's top rung (Shard 4 ↔ [[banks/custody]]).**
A secret held in registers alone is the value grain; one master secret held
only in registers with critical sections preemption-disabled is
`ownership-and-trust/O14` (`docs/arcs/ownership-and-trust-arc.md:67`); the
observer that reads registers is `key-custody/KC95`.

**C6 · The program grain IS the seal (Shard 6 ↔ [[arcs/key-custody-arc]],
[[trust-boundary]]).** Every path a register leaves the process by, the core
notes, `ptrace`, `pt_regs`, the signal frame (FD-210), is a cell refused,
declared or named a limit at its rung.

---

## 4. Native → chirality translation (the misfire → the correction)

- **"Give the function a calling-convention attribute."** LLVM's convention on
  functions and calls must match or behaviour is undefined (LLVMLANGREF:316-317,
  cited at `docs/arcs/parts/lowering-and-emit-LE54.md:155-161`). → Correction:
  caller and callee read one record, so a mismatch is unexpressible (cells 21,
  23).
- **"Trust the register allocator."** → Correction: the allocator is untrusted
  and its certificate is checked on every compile (Shard 2).
- **"Pick a register discipline per profile."** → Correction: `:769` removed
  the knob; a profile states a requirement (cell 49).
- **"`mlock` and `explicit_bzero` keep the key safe."** → Correction: a `reg`
  secret is in no page (cell 37), zeroed at each leak step (cell 40), and the
  kernel's copy and the full observer are named limits (cells 42 to 44).
- **"Let IPRA compute each callee's clobbers."** GHC's fast entry and LLVM's
  IPRA (FD-201). → Correction: records are stated, so the check stays one walk
  with a lookup per call (`docs/arcs/parts/lowering-and-emit-LE54.md:286-292`);
  per-callee records are `X23`'s (cell 30).

---

## 5. What's genuinely new / unbuilt: the honest residue

1. **Every checked cell is unbuilt.** Cells 13 to 56 are specced, designed or
   open. Cells 1 to 12 are built and hold by construction alone.
2. **Order.** `E330`, then `E301`, then `E334`; `E319` either side of `E334`
   (`docs/arcs/parts/lowering-and-emit-LE54.md:413`); `E336` after `E301` and
   `E334`; `LE56` and `LE58` unminted.
3. **Open author calls.** `records/author-calls.md:788` blocks cell 46;
   `:792` blocks cell 54.
4. **Owed research.** One `FD` row for LLVM's, Rust's and Zig's convention on
   the function and the call; the vDSO's convention for any row admitting a
   foreign callee (`docs/arcs/parts/lowering-and-emit-LE54.md:534-538`).
5. **[[bug-classes]]** lacks the four classes of C1.
6. **`docs/implementation/reg-disciplines.md`** still carries call 3, which
   `:769` superseded; this bank does not edit it.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[arcs/lowering-and-emit-arc]]: `LE54`, `LE55`, `LE56`, `LE58`, `LE65`.
- [[arcs/emitted-speed-arc]]: `X19`, `X23`, `X24`.
- [[arcs/syscall-custody-arc]]: `SC8`.
- [[arcs/key-custody-arc]]: `KC95`, `KC89`.
- [[arcs/ownership-and-trust-arc]]: `O14`.
- [[banks/attack-position]]: Shards 7 and 9 (C1, C2).
- [[banks/unboxed-products]]: the result convention (C3).
- [[banks/verification]], [[certificate-discipline]]: the checker (C4).
- [[banks/custody]]: the register root (C5).
- [[trust-boundary]]: the rungs every limit cell names.
- [[status-ledger]]: holds no row for these elements yet.
