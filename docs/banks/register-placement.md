---
node: banks/register-placement
layer: bank
tier: depth
related: [glossary, status-ledger, banks/attack-position, banks/unboxed-products, banks/custody, banks/verification, arcs/lowering-and-emit-arc, arcs/emitted-speed-arc, arcs/key-custody-arc, arcs/ownership-and-trust-arc, arcs/syscall-custody-arc, arcs/unknown-program-arc, banks/profile, decision-seal-user-namespace, decision-seal-entry-window, decision-seal-pid-namespace, bug-classes, trust-boundary, certificate-discipline]
status: draft
updated: 2026-11-19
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
> `E301`, `E319`, `E334`, `E336` or `E360` (grep, 2026-11-19), so each cell's state
> comes from the ledger, the roster or the code.

Measured 2026-11-18 at `HEAD` `41d8c95d`. Shard 6, C6, C7 and §5 re-measured
2026-11-19 at `HEAD` `e72b5912`, after `LE58`'s re-audit minted `E360`. Shards 1 to 5
re-measured 2026-11-19 at `HEAD` `6f99adeb`, read through `git show HEAD:` since other lanes hold uncommitted `lib/` edits.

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
  `rung.chiral` (`ls`, 2026-11-18), and no seal, launcher or placement clause
  exists in `lib/` or `prog/` (`grep -rn 'nb-seal\|nb-launch\|(placement'`,
  2026-11-19).
- **A layout for foreign callers.** No foreign callee is reachable from the
  image (`docs/arcs/parts/lowering-and-emit-LE54.md:86`), and `E334` refuses the
  kind with a gate (`:398`).

**What is built today.** One uniform convention and hand code at the erased
level. `lib/lowering/x64/mach.chiral:7` reads "every virtual register in a stack
slot, rax/rcx scratch"; the shipping `emit` is `rd-cache` (`x64-peep` over
truthful slots), beside `emit-truthful` and `emit-param`
(`lib/lowering/x64/emit.chiral:6-15`). The convention is stated positionally six times in
`LE54`'s count (`docs/arcs/parts/lowering-and-emit-LE54.md:88-100`), a seventh in `arg-lo3` (`E334`'s SPEC, `docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:54`) and again in `E266`'s area arithmetic, built 2026-11-19 (`lib/lowering/mach/tail-area.chiral:88`, `emit-core.chiral:161`), and
"Caller and callee agree today by construction ... Nothing states the
agreement" (`:102-104`). The hand library is 163 `ti-fn` at the erased level
(112 in `lib/lowering/tal/sys.chiral`, 46 in `bytes.chiral`, 5 in
`sys-linkage.chiral`, `git show HEAD:<path> | grep -c '(ti-fn '` at `6f99adeb`; `E338` added six), emitted on truthful slots and never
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
| 2 | argument k from six at `[rbp + 16 + 8(k-6)]` | `stk-arg-disp` (`lib/lowering/x64/mach.chiral:101`) | construction | built | none; `E266`, built 2026-11-19 (`docs/elements/ledger.md:519`), keeps a tail call past six a jump, its stack arguments stored into the incoming area at this displacement; each function's area is `tail-areas` (`lib/lowering/mach/tail-area.chiral:142`) |
| 3 | result 0 in `rax`, 1 to 6 in `rdx rdi rsi rcx r8 r9`, 7 and past in the outgoing zone | `res-argreg` (`lib/lowering/x64/mach.chiral:1717`) | the whole-image arity judge, `arity-offender` (`lib/lowering/compile-emit.chiral:467`) | built | `E263` (`docs/elements/ledger.md:516`) |
| 4 | every lowered vreg in a stack slot, `rax` and `rcx` scratch | `lib/lowering/x64/mach.chiral:7` | nothing: the slot is the only location | built | `emitted-speed/X19` retires it (Shard 2) |
| 5 | a syscall: number in `rax`, arguments in `rdi rsi rdx r10 r8 r9`, result in `rax`; `rcx`, `r11` lost | `sys-rex`, `sys-modrm`, `x-sys` (`lib/lowering/x64/mach.chiral:791-841`); `clb-all` (`:1459`) | construction: nothing lives in a register between chunks (`:791-797`) | built | none; `E334`'s `conv-linux-sys` makes it a record |
| 6 | a syscall reachable only through a registered hand function, keyed by name | `SysRow` (`lib/lowering/tal/sys-check.chiral:17`) | `ck-tiprog`, default-deny (`lib/lowering/compile-emit.chiral:458`) | built | `E76`, ENFORCED (`docs/elements/ledger.md:199`) |
| 7 | `ti-sys` outside the hand library | the instruction (`lib/lowering/tal/ir.chiral:38`) | refused twice, `pure-lib-offender` (`lib/lowering/compile-emit.chiral:382`) and `ck-tiprog` (`:458`) | built | `E76` |
| 8 | hand code at the erased level: 163 `ti-fn`, every value in a truthful slot | `docs/implementation/rd-packed-cert.md:40-43` | construction: emitted through `store-params` and `x-ret`, and no encoding writes `rbx` or `r12` to `r15` (`docs/arcs/parts/lowering-and-emit-LE54.md:393`) | built | `lowering-and-emit/LE56` types it (Shard 5) |
| 9 | the process entry: a stub calls the entry def and reads `rax` alone | `lib/lowering/compile-emit.chiral:148-164`; since `E266` the stub first reserves the entry's tail area (`docs/elements/ledger.md:519`) | `ret-arity`'s rule 5 (`lib/lowering/tal/ret-arity.chiral:15`) | built | `E263`; `E334`'s C5 states it |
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
| 29 | a slot-path continuation jump, which states `conv-own`'s argument order again | `E319`'s jump encoder, one more positional statement past `arg-lo3` and `E266`'s area counts (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:54-55`) | reads `conv-own.args`; P7 for a kept register inside a body (`docs/arcs/parts/lowering-and-emit-LE54.md:391`) | specced | whichever of `E334` and `E319` builds second |
| 30 | a convention per known callee: arguments, results and preserved registers following the callee's real use | `cv-known` records | C1 to C7 check whatever is assigned; the assignment and demotion are untrusted (`docs/arcs/parts/lowering-and-emit-LE54.md:408`) | open | `emitted-speed/X23` (`docs/arcs/emitted-speed-arc.md:594`), blocked on `X19` built |
| 31 | vector registers as homes, in every clobber set and in the dirty universe | `Loc` names the sixteen general registers alone | none yet | open | `emitted-speed/X24` (`docs/arcs/emitted-speed-arc.md:595`) |
| 32 | an argument's width at the syscall crossing (CWE 197, 681) | each registry row's width per argument | none: every record location is a 64-bit register (`docs/arcs/parts/lowering-and-emit-LE54.md:430`) | open | `syscall-custody/SC8` (`docs/arcs/syscall-custody-arc.md:183`) |
| 33 | a signal handler entry | none reachable: `sa_flags` zero and the kernel refuses a frame without `SA_RESTORER` (`docs/arcs/parts/lowering-and-emit-LE54.md:397`; FD-210, `records/findings.md:6166`) | the kernel; the handler argument is any `I64` | open | `concurrency/CC3` closes the type to `SIG_DFL` and `SIG_IGN` (`docs/arcs/concurrency-arc.md:150`) |
| 34 | a block that moves `rsp` and `rbp`, a context switch | `conv-swap` under a second universe `x64-univ-sw`, `0` to `15` whole: args `7 6`, rets `0 2`, saved `3 4 5 12 13 14 15`, kept none, whose clobbers equal `conv-own`'s under `x64-univ`, so every call-boundary check reads a switch as a `cv-own` call and cell 17 stands for every other record; `t-swap` and `i-ctxnew` over `tt-ctx` and `tt-stk`, the registers pushed on the suspended stack, whose `rsp` is the context (A1) (`docs/arcs/parts/lowering-and-emit-LE65.md:209-217`, `:280-292`) | `conv-wf` under `x64-univ-sw`; `ck-fn` S1 to S4 (a context or region only from a switch, each read exactly once) and admission S5 to S7 (`:386-394`); S8 at emit: the encoder writes `rsp` only through a closed set of constant steps, and a gate row scans the emitted image for every `rsp`-writing encoding (`:395`); the guard on every fiber stack at least the image's largest unwritten span, over every function its frame plus its largest call zone plus 8 B, 9,592 B at `54c9fb01`, three pages, written by the conformer from the values the encoder writes (question 6, `:301`); attack positions in [[banks/attack-position]] Shard 12 | designed, blocked on `records/author-calls.md:804` (`unreviewed`) and `LE56` | `lowering-and-emit/LE65` (`docs/arcs/lowering-and-emit-arc.md:706`), revisited at LE-23 (`records/lowering-and-emit.md:214`) |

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

### Shard 6: the program grain, a profile's requirement at the entry · **BUILD (E360), designed**
- **Home.** `lowering-and-emit/LE58`, re-audited PASS 2026-11-19
  (`docs/arcs/parts/lowering-and-emit-LE58.md:1152-1272`) and minted `E360`
  (`docs/elements/ledger.md:613`, `docs/elements/catalog.md:791`), roster
  `minted` (`docs/arcs/lowering-and-emit-arc.md:699`). `lowering-and-emit/LE66`,
  the image's provenance, is closed into it (`:707`). No SPEC is committed:
  `docs/elements/specs/E360-program-states-where-secrets-may-SPEC.md` is an
  untracked scaffold, `status: draft`, so the state is designed. The three seal
  calls are settled: `records/author-calls.md:789` dissolved to (e)
  (`docs/decisions/decision-seal-user-namespace.md` §6), `:790` ruled (f) with
  (g) (`docs/decisions/decision-seal-entry-window.md` §8), and `:792` settled
  with it (`docs/decisions/decision-seal-pid-namespace.md` §5). Rung 1, root
  and root's install trusted (FD-207, `records/findings.md:6078`;
  `docs/definitions/trust-boundary.md:123-129`). Gate rows P, C, X and V are
  the design's §6 (`docs/arcs/parts/lowering-and-emit-LE58.md:860-925`).

| # | case | stated by | checked by | state | owner |
|---|---|---|---|---|---|
| 49 | a profile's requirement, `(placement (secrets registers) (observer sealed (admit …)))`, met over every profile at the strongest with the admissions every `sealed` value states, strongest by default when the image holds a secret | the clause and its admission list (`docs/arcs/parts/lowering-and-emit-LE58.md:425-478`) | PG1 to PG4 at parse and emit (`:485-503`): the four `mf-placement-` refusals, `pg-mem`; rows P1 to P6, C1, C4, C5 | designed | `E360` |
| 50 | a core dump: every page and every register | the entry at dumpable 0 under (g), then PG6 step 1 (`docs/arcs/parts/lowering-and-emit-LE58.md:584-585`) | refused under `sealed` (`:700`; FD-210 item 2), row X3; on a host at `suid_dumpable` 1, the race before step 0's refusal is a named limit (H5) | designed | `E360` |
| 51 | a debugger or tracer attaching after the entry, the ptrace-gated proc files, CPU-wide sampling | the launcher's group until step 0c, dumpable 0 after it; PG6 step 3 for `perf_event_paranoid` | refused (`docs/arcs/parts/lowering-and-emit-LE58.md:701`, `:703-704`), rows X1, X2, X6, X13; root a rung-1 limit (`:710`) | designed | `E360` |
| 52 | an observer owning the user namespace the image runs in | PG6 step 1b, `seal-userns`, failing closed as `seal-userns-unread` before 6.11 (`docs/arcs/parts/lowering-and-emit-LE58.md:586-595`) | refused under canonical (`:706`), rows X11, X12; admitted as a position under `(admit namespace-owner)` | designed; `records/author-calls.md:789` dissolved to (e) | `E360` |
| 53 | what a party set up between `execve` and the seal | entry only through the launcher under (g); step 0, `seal-window`, as witness (`docs/arcs/parts/lowering-and-emit-LE58.md:550-558`) | refused (`:705`), row X8; admitted from a readable install under `(admit starting-party)` | designed; `records/author-calls.md:790` ruled (f) with (g), 2026-11-19 | `E360` |
| 54 | a tracer present before the entry, one that seized the launcher from an ancestor pid namespace included | the kernel's set-id rule: it withholds the launcher's group under an unprivileged tracer from any pid namespace, and the image's `execve` fails, `launch-exec`; step 2 witnesses one pid namespace (`docs/arcs/parts/lowering-and-emit-LE58.md:596-608`) | refused (`:702`), rows X10, X4; under `(admit starting-party)` a tracer that stays is unseen from an ancestor namespace (FD-207 item 3), admitted | designed; `records/author-calls.md:792` settled with `:790` | `E360` |
| 55 | swap and hibernation | `reg` words in no page; `mem` content by PG4; PG6 step 4's `memfd_secret` page (`docs/arcs/parts/lowering-and-emit-LE58.md:612-619`) | hibernation inhibited for the life of the process (`:711-712`), row X5 | designed | `E360`; `key-custody/KC89` for `mem` content |
| 56 | the kernel's register save area at a syscall, interrupt, NMI or SMI | none at rung 1 | a limit (`docs/arcs/parts/lowering-and-emit-LE58.md:713`) | open, a rung-1 limit | `ownership-and-trust/O14`, NMI and SMI excepted |
| 57 | the seal before the program's first instruction | PG5 (a): a generated `seal-entry` calls `nb-seal` on the meet's admissions and tail-calls the entry (`docs/arcs/parts/lowering-and-emit-LE58.md:505-509`) | PG5 (b), `pg-unsealed` (`:510-513`), row C2; each PG6 failure exits with its own code and none falls through (`:620-625`) | designed | `E360` |
| 58 | a sealed program undoing its own seal: dumpable set back, credentials changed, `PTRACE_TRACEME` | the seal-preserving set beside the rows in `target-linux.manifest` | PG5 (c), `pg-relax`, by absence from the set (`docs/arcs/parts/lowering-and-emit-LE58.md:514-545`, `:715`), row C3 | designed | `E360` |
| 59 | the entry path: one root-installed set-group-id launcher per sealed image, its path fixed at emit, a fixed argv and an empty environment | PG8 (a) and (b) (`docs/arcs/parts/lowering-and-emit-LE58.md:635-664`) | `pg-launch-path` and `pg-launch` at emit (`:669-674`); `launch-open`, `launch-provenance`, `launch-exec` at run; rows C6, C7, X14, X15 | designed | `E360`, `LE66`'s Shape C folded |
| 60 | the image's provenance: bytes root installed in a root-only chain, the inode checked the inode entered | the launcher's walk on `O_PATH` descriptors and its `execveat` of the descriptor it checked; step 0b, `seal-provenance`, as witness (`docs/arcs/parts/lowering-and-emit-LE58.md:559-569`) | refused (`:707`), rows V1 to V5, X9; a change at rest or a rollback is a rung-1 limit (`:708`) | designed | `E360`; `ownership-and-trust/O15` the install, `O16` the measured stage at rung 2 |
| 61 | the launcher's group held past its need | PG6 step 0c, `nb-sys-drop-group`, after step 0b and before step 1 (`docs/arcs/parts/lowering-and-emit-LE58.md:570-583`) | `seal-group` on failure; row X13; `:790`'s condition (ii) by construction (`:758`) | designed | `E360` |
| 62 | process state a hostile caller sets at the launcher: environment, arguments, descriptors, limits, signals, timers, personality, namespaces, cgroups | the launcher reads nothing its caller wrote (PG8 (c), `docs/arcs/parts/lowering-and-emit-LE58.md:665-668`); the kernel's secure `execve` | §5f's third table, class by class (`:811-832`), row X14; a denial the same uid holds anyway is a rung-1 limit | designed | `E360` |
| 63 | a party that already holds the launcher's group: a subordinate gid range, a user namespace map, the group database, a group password | the install, PG8 (e) (`docs/arcs/parts/lowering-and-emit-LE58.md:675-689`) | step 0b refuses a direct `execve` while it runs honestly; a tracer steers past it; a named limit of the seal at rung 1 (`:761`) | open | `ownership-and-trust/O15` (`docs/arcs/ownership-and-trust-arc.md:68`) |
| 64 | a program nobody trusted, run under its admission | the canonical requirement as for any program (`docs/arcs/parts/lowering-and-emit-LE58.md:751`); `E359`'s floor names no secret-bearing capability on canonical (`docs/arcs/parts/unknown-program-UP25.md:307`) | holds trivially for use runs; the battery's register-reading instruments declare `open`; a sealed build runs on a privileged-filter cell without `no_new_privs` (`:304`, `:306`) | designed; `E359` specced (`docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md`, `status: audited`) | `E360`, `E359`; `unknown-program/UP24` the sealed-build gate (`docs/arcs/unknown-program-arc.md:175`), open, owing the launcher's rows |
| 65 | a host with no `/proc` | PG6 steps 0b and 2 | fail closed (`docs/arcs/parts/lowering-and-emit-LE58.md:717`, `:745`), row X7 | designed | `E360` |
| 66 | a program handing out its own memory through `/proc/self/mem` and `nb-sys-send-fd` | `reg` words in no page; `mem` content by PG4 | a limit: the program's own effect, inside its port set (`docs/arcs/parts/lowering-and-emit-LE58.md:716`) | designed | `E360` |

---

## 3. Cross-cuts: where a shard of "register-placement" IS a shard of another concept

**C1 · The convention boundary IS the crossing (Shard 3 ↔ [[banks/attack-position]]
Shard 7).** `LE54`'s sweep adds six classes to the crossing's table
(`docs/arcs/parts/lowering-and-emit-LE54.md:436-441`); four of them, a placement
disagreement, a callee changing a preserved register, a tail call through a
mismatched convention and a foreign callee's unmet entry state, had no row in
[[bug-classes]] (`:443-447`). It holds them now: the first as a dated note on
`docs/definitions/bug-classes.md:87`, the other three at `:571-573`.

**C2 · The secret's placement IS attack-position Shard 9 (Shard 4 ↔
[[banks/attack-position]], `docs/banks/attack-position.md:260`).** That shard's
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
declared or named a limit at its rung. The refusals hold because the image is
entered only through the launcher root installs (cells 59 to 61, `:790` (g)).

**C7 · The program grain IS attack-position Shard 10 (Shard 6 ↔
[[banks/attack-position]], `docs/banks/attack-position.md:286-302`).** That
shard is `LE58`'s first sweep and predates the fold; the design's §5f now
holds three tables, the image read from outside, the image written from
outside (`LE66`'s nine rows) and what a hostile caller controls at the
launcher (`docs/arcs/parts/lowering-and-emit-LE58.md:777-832`), whose cells
here are 50 to 54, 60, 62 and 63.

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

1. **Every checked cell is unbuilt.** Cells 13 to 66 are specced, designed or
   open. Cells 1 to 12 are built and hold by construction alone.
2. **Order.** `E330`, then `E301`, then `E334`; `E319` either side of `E334`
   (`docs/arcs/parts/lowering-and-emit-LE54.md:413`); `E336` after `E301` and
   `E334`; `E360` after `E330`, `E301`, `E334` and `E336`, its SPEC owed
   (`docs/arcs/parts/lowering-and-emit-LE58.md:938-944`); `LE56` unminted. A
   user's sealed program also needs `ownership-and-trust/O15`'s install step.
3. **Open author calls.** `records/author-calls.md:788` blocks cell 46, and
   through `LE56` cell 34, which `:804` also blocks. The
   seal's three, `:789`, `:790` and `:792`, are settled (Shard 6).
4. **Owed research.** One `FD` row for LLVM's, Rust's and Zig's convention on
   the function and the call; the vDSO's convention for any row admitting a
   foreign callee (`docs/arcs/parts/lowering-and-emit-LE54.md:534-538`).
5. **[[bug-classes]]** holds the four classes of C1 and the classes of
   `LE58` §5f (`docs/definitions/bug-classes.md:578-580`, `:684-690`).
   Nothing is owed there from this bank.
6. **`docs/implementation/reg-disciplines.md`** still carries call 3, which
   `:769` superseded; this bank does not edit it.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[arcs/lowering-and-emit-arc]]: `LE54`, `LE55`, `LE56`, `LE58` (`E360`), `LE65`, `LE66` (closed into `E360`).
- [[arcs/emitted-speed-arc]]: `X19`, `X23`, `X24`.
- [[arcs/syscall-custody-arc]]: `SC8`.
- [[arcs/key-custody-arc]]: `KC95`, `KC89`.
- [[arcs/unknown-program-arc]]: `UP24`, `UP25` (`E359`), cell 64.
- [[arcs/ownership-and-trust-arc]]: `O14`, `O15`, `O16`.
- [[banks/attack-position]]: Shards 7, 9 and 10 (C1, C2, C7).
- [[banks/profile]]: the clause of cell 49.
- [[decision-seal-user-namespace]], [[decision-seal-entry-window]],
  [[decision-seal-pid-namespace]]: the settled seal calls of Shard 6.
- [[banks/unboxed-products]]: the result convention (C3).
- [[banks/verification]], [[certificate-discipline]]: the checker (C4).
- [[banks/custody]]: the register root (C5).
- [[trust-boundary]]: the rungs every limit cell names.
- [[status-ledger]]: holds no row for these elements yet.
