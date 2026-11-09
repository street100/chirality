---
element: E301
slug: rd-packed
title: **A placement is checked before it is emitted**
design: arcs/parts/emitted-speed-X19.md
status: audited
updated: 2026-11-09
---

# E301 SPEC: **A placement is checked before it is emitted**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X19.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every line cited below was opened at HEAD `cc854a79` on 2026-11-09, on
`bin/chirality-bin` `c455d4ad…` (2,060,664 B, `E265`'s promotion, which landed
while this SPEC was drafted and moved `lib/lowering/tal/erase.chiral`,
`compile-back.chiral`, `ir.chiral`'s comment and `bytes.chiral`). The working tree
holds no `lib/` edit. Four of the elements this one is ordered after (design §5
question 9) are unbuilt at this writing: `E263`, `E264`, `E266` and `E280` read
`design` at `docs/elements/ledger.md:516-519`, `:533`. Where this SPEC builds on a
shape one of them lands, it cites that element's audited SPEC, and step 0 re-takes
every line after they land.

## 1. Deliverable

- **After this runs:** a program compiled with `p-packed` in its pass set keeps each
  lowered virtual register in a machine register or a spill slot that an untrusted
  allocator chose; its frame holds spill words and saved callee-saved registers and
  nothing else; emission takes a def's placement only after a trusted checker of at
  most 460 lines (with its types) has accepted it; a refused placement emits that def
  under `rd-param` with the refusal returned as a value, except a def carrying
  secret-labelled values, which is a compile refusal with no bytes. On `sB` the
  slot moves per ChaCha20 block are predicted to fall from 13,680 to 1,920. Phase 98
  gates it. Whether `p-packed` joins `shipping-passes` is step 5, which waits on
  `records/author-calls.md:776`.
- **Chosen shape:** Shape A with A-i-1 and A-ii-2
  (`docs/arcs/parts/emitted-speed-X19.md:271-277`): the ratified move-script
  certificate built whole, checker first; every slot-taking Mach field takes a `Loc`;
  callee-saved homes in the first cut. The label is a bit on `TalTy` carried through
  erasure in a new `NFn` field (question 12, `:292`); O9 holds by construction (question
  11, `:291`; `docs/decisions/decision-register-schema.md` §0).
- **Non-goals:** the shipping default before `:776` is ruled; a surface secrecy label
  or any producer of the bit (`records/author-calls.md:680`, `:726`); join points and
  their entry maps (`X18`); a self tail call entering after the saves, reg-reg ALU
  forms, a `mov rax, r` after `mov r, rax` peephole, constant defs as data (design §7);
  a value in a vector register or flags carried across a step (design §5b O3); a bank
  for register placement (design question 10). Each is homed in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the Mach record, `lib/lowering/mach/mach.chiral:31-69` | about 30 slot-taking fields retype to `Loc`; one field `mv`; `pro` takes a word count | 38 fields; 30 take a slot, `stp lda con dcon bin cal ret lsc alo fld lsb bnw bgt bpt bln lea sys bpr bini ltb fcp fci jtb binr binir fcpr galo gbnw sgt spt`, in 53 operand positions with a list counted once (`fcir` and `ldr` take argument indices only); `pro` already takes a count (`:33`); `clb`'s comment (`:62`) names argument-register indices | agrees; `clb`'s comment and type comment restated with machine registers in step 1 |
| the record's second consumer, `lib/memory/alloc.chiral:18-35` | not named | `Alloc`'s `cell` and `bytes` fields are `(-> Mach I64 I64 …)` over slots, called at `emit-core.chiral:155`, `:167`; `alloc-growing.chiral:18-24` and `alloc-fixed` bind `mach-galo`/`mach-gbnw`, `mach-alo`/`mach-bnw` bare, so their types follow the field types; `renter`, `rexit`, `adrop` have no caller | constrains: `cell` and `bytes` retype to `Loc` in step 3, a nineteenth file; the three unreached fields keep `I64` |
| the Phase 56 overlays, `tools/test/samples/e255/alloc-*.chiral` | not named | four overlays call `x-load-rcx len` with a slot (`alloc-rewind.chiral:12`) and type `zm-bytes` as `(-> Mach (-> I64 I64 (List Asm)))` (`:20-21`) | constrains: step 3 retypes them in the same commit, about three lines each |
| the leaf encoders, `lib/lowering/x64/mach.chiral:87-139`, `:635-637`, `:805-807`, `:465-470` | about eight leaf encoders dispatch on `Loc` | seven `slotd` uses (`:89`, `:105`, `:109`, `:135`, `:139`, `:637`, `:807`) and `x-alo-fields` through `x-load-rcx`; every slot form is `REX.W(+R) 8B/89 modrm(10,reg,101) disp32`, and `x-mov-rax-from-arg` (`:1524-1530`) and `x-mov-arg-arg` (`:1538-1543`) are the `89 /r` register form | agrees: two generic encoders, a load and a store of register `r` over a `Loc`, reproduce every slot form byte for byte (`arg-modrm`'s table `:117-129` is `0x85 | lo3(r)<<3`), and the register form of the same opcode serves `(l-reg s)`; the existing names stay as wrappers so `op-bytes` and every op body are untouched |
| fixed displacements over a slot load, `x-gbnw` `:691-701` and `x-ltb` `:1121-1135` | the op bodies are reused unchanged | `x-gbnw`'s retry is `jmp -41` (`:698`), which counts the 7-byte `x-load-rcx len` inside the loop; `x-ltb`'s `lea rcx, [rip-(8n+14)]` (`:1097`, `:1133`) counts the 7-byte `mov rax, [slot]` before it. `x-galo`'s `jmp -30` (`:523`) spans no operand load | constrains: both displacements are computed from the encoded operand load's length in step 3, the identity's 7 bytes giving today's `-41` and `-(8n+14)` |
| the clobber table, `x64-clobbers` `:1463-1484` and its sets `:1431-1453` | the face changes from argument indices to machine registers; `rax`, `r10`, `r11`, callee-saved enter the universe | as the design measured; two further facts. `fci` is classed clean (`:1447-1453`) but `x-fci` writes `rcx` when the immediate exceeds 32 bits (`:1209-1212`), and so does `x-fcir`; the walker keys every fused compare as `"fcp"` (`emit-core.chiral:466`), so no lookup reads the `fci` entry today. Three gates read the table's text or answers: Phase 32's M3 rung 3 (`tools/test/mul-widen.sh:352-410`, wants `2,3,`, sed needles on `(or (str-eq k "bin:mulhu")` and `(or (str-eq k "bini:mulhi")`), Phase 61's CL row (`prog/gate-region-buffer.chiral:317`, want `clb sgt 3` / `clb spt 2,3`, through `prog/e259-clobbers.prog:26-27`) and its MB11 needle (`tools/test/region-buffer.sh:142`) | constrains: step 1 widens `fci` to `{rax, rcx}` with the rest, since the checker keys a fused compare with an immediate as `fci` through `step-key`, and re-pins M3's needles and wants, CL's want and MB11's needle in the same commit; `rd-param`'s kills are unchanged |
| the listing conformer, `lib/lowering/listing/mach.chiral:120` | "its listing twin" of the widened table | the listing's `clb` is `nil` with the comment "this target does not run"; it prints a slot as `r<n>` (`:18`) | constrains: the listing's table stays `nil`; step 3 prints `(l-slot s)` as today's `r<s>`, so every listing under the identity is unchanged |
| the walker, `lib/lowering/mach/emit-core.chiral:448-522` | `emit-code` takes each instruction's operand locations from the placement; the identity encodes today's bytes | `emit-code` threads `lbl`, the const env and the residency map through a tree walk, results in `EmitR` (`:204`); `emit-fn` (`:530-541`) emits label, `pro nregs`, `store-params` (`:524-528`), the body | constrains: the placement is threaded as the list of steps still to consume, `EmitR` gains that list, and `emit-fn` takes a `Cert`; the identity is a `Cert` built by `cert-id` in `emit-core` from the walker's own predicates, so `rd-cache` and `rd-param` emit through the one consumer the checker's A1 row checks |
| the clobber key, `emit-instr` `:150-178` | O3 answers the key of every field the walk emits | the key is a string built inside `emit-instr` (`"bin:" (op-name op)` `:164-165`, `"bini:"` `:160-161`, `"alo"` `:155`, …); the choice between `bin` and `bini` reads the const env (`:157-158`) | constrains: step 1 extracts `step-key : TInstr -> (List Loc) -> Str`, `bini` exactly when the second source is `(l-imm)`, and `emit-instr` reads its key from it, so emitter and checker share one key function |
| boundary placement, `x-cal` `:1628-1694`, `ret` `:1726`, `lda` `:1710-1712`, `E263`'s `x-caln`/`x-retn` (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:178-188`), `E266`'s `lda` past five (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:77`) | §5a: "the args sit in their argument registers after `pre`", "`dsts` 0 to 6 are the result registers"; §5d and A-i-1: the identity passes `(l-slot r)` "with no moves, which encodes today's bytes" | the encodings place their own operands: `x-cal-regs` loads argument register k from its slot in order (`:1628-1644`), `x-cal-stack` copies arguments past six through `rax` (`:1646-1666`), the result is stored from `rax` (`:1678`); `E263`'s `x-caln` stores `rax` and the register results, then reads each zone result through `rax`; `x-retn` writes the zone through `rax`, loads the register results, loads result 0 last | constrains, and the one place the SPEC reads between two texts of the design: a boundary op's `srcs` and `dsts` name the locations its encoding reads from and writes to, and the checker simulates the encoding's own move sequence one move at a time over its map. A certificate that names the ABI positions themselves (the design's §5a reading) is one such certificate, its encoding moves all zero bytes, so §5f's prediction is unchanged. The literal §5a reading refuses §5d's identity, which has no moves, so A1 and E would need an identity carrying boundary moves that §5d excludes; and as specified it is unsound at a call with results past the seventh: with result 0 in `rax`, `E263`'s zone copies stage through `rax` and destroy it, and design O3's ordering clause looks only at reads. Simulation catches it as a destination the step itself overwrote; K8 carries the case and MC19 proves it. O4 and O5 keep their content: after the simulated sequence, argument k is in its register and the results are where the convention puts them, or the read that fails is named |
| the fused compare's dead tail, `:378-384`, `:469` | owed: a step form that keeps O1 whole | with no default the tail is `(ti-ret src)` over the comparison's destination, which `fused-of` (`:385-399`) leaves unwritten; Bool arms are nullary and both terminate | constrains: a dead step, below |
| the table return, `:493-500` | owed | `(mach-ltb m) src src vals` then `(mach-ret m) src`: the scrutinee's slot doubles as the result | constrains: one step, below |
| hand TAL, `docs/implementation/rd-packed-cert.md:40-43` | the emit mode reads which defs are hand TAL | the emit image is `native-lib ++ link-lib ++ with-buf-lib obj` where `obj` is `reify-all nfns` (`lib/lowering/compile-emit.chiral:376-379`); only `obj` comes from lowering | constrains: one map, def name to labelled set, built from `nfns` in `emit-elf-m`; its domain is the lowered defs and a name outside it is hand TAL |
| the report seat, `lib/lowering/skip-diag.chiral:15-16`, `lib/lowering/compile-all.chiral:50-64` | a refusal "reported where `E97`'s skips are" | `E97`'s skips reach text only inside a failing compile's message (`:57-64`); `ca-ok` carries bytes and nothing else (`:51`) | constrains: a refusal is a value `PlRef` beside the bytes; a labelled def's refusal is an `elf-err` with its text; any other refusal is returned to the caller of the packed emit, which the gate reads (A2) and `bin/chirality compile` does not print on success, exactly as it prints no skip on success |
| the label's carrier, `lib/lowering/tal/ssa.chiral:22-23`; `lib/typing/erased-nf.chiral:51`; `lib/lowering/tal/erase.chiral:490-509` | a label bit on `TalTy`, set by `lower.chiral`, collected by `erase-fn` into a new `NFn` field | `TalTy` is five constructors; the cases over it, most with a `_` arm that would read a labelled type as the default, sit at `lib/lowering/tal/check.chiral:68-77` (both sides), `:139-142`, `:180`, `:184-186`, `:214-217`; `erase.chiral:222`, `:299-303`, `:331`; `lib/lowering/upper/lower.chiral:184-185`, `:219`, `:358`, `:401`; `lib/lowering/upper/optimize.chiral:58`. `E265`'s `erase-fn` renames registers before erasure on the transparent path (`erase.chiral:496-509`) and both branches reach `erase-fn-code` (`:490-494`). `n-fn` is built at `erase.chiral:494` and matched at `lib/lowering/tal/reify.chiral:58` and at `prog/e265-transparent.prog:75` (`E265`'s probe), nowhere else. No surface type carries a label (design question 12) | constrains: the bit is one constructor `(tt-sec (t TalTy))`, outermost only, never nested; every listed case reads through `tt-strip`, so a labelled type means what its unlabelled one means everywhere but the collection; `lower.chiral` gets the strip at its four seats and no producer, since a producer with no surface label to read would be a stand-in; the labelled set is collected in `erase-fn-code`, after the renaming; `reify.chiral:58` gains the field's binder, a twentieth file, and `e265-transparent.prog:75` the same binder, a pin. `check.chiral` and `optimize.chiral` are the twenty-first and twenty-second |
| the emit entries after `E280`, `lib/lowering/x64/emit.chiral:6-15`; `docs/elements/specs/E280-pass-set-grade-SPEC.md:79-80`, `:159-161` | `p-packed` a fifth arm of `emit-opt` | `E280`'s `emit-opt` takes two Bools and returns `AsmR`, four arms; `emit` is `(emit-opt true false …)` and `prog/zero-subject.chiral:99` calls `emit` | constrains: the fifth arm is `emit-opt-p` beside `emit-opt`, taking the packed flag and the label map and returning `PkR`; the four arms and `emit` keep their types, and the labelled-def guard sits in `emit-opt-p` ahead of them |
| the checker's home, design question 5 | `lib/lowering/mach/place-check.chiral` in the compiler closure | nothing named `place`, `Loc`, `Cert`, `Step`, `Mv`, `PlRef`, `emit-packed`, `p-packed`, `cert-id`, `step-key` or `tt-sec` is defined under `lib/` or `prog/` | agrees. The closure reaches `place.chiral` from step 1 (through `emit-core`) and `place-check`, `place-alloc` and `emit-packed` from step 4 (through `x64/emit`); until then the judge's probes reach them |
| the phase, design §5h, §9 | Phase 98 | `run_phase` lines in the working tree reach 100 (`tools/test/run-tests.sh:424`), with 46 newly added by another session; no SPEC, design or `.planning/` file but this element's names 98 | agrees |

**Constraints carried into §3.**

- **The step list.** One `Step` per walk point in the order `emit-code` emits, the
  walk index counting steps from 0 and the entry moves reporting index -1:
  - an instruction of a `t-seq`: `srcs` are its operands in field order, `dsts` its
    destinations, the key `step-key`;
  - a tail-call pair (`E266`'s `tail-pair`): one step, `srcs` the arguments;
  - a `ti-ret` or `E263`'s `ti-retn`: `srcs` the results;
  - a fused compare: one dispatch step, `srcs` the two operands (the second may be
    `(l-imm)`), no `dsts`; per arm a bind step with no `dsts` whose `pre` runs on the
    arm's taken path; the arm's steps; then the default's steps, or the **dead step**:
    one `srcs` location, bounded by O7 and read by no other obligation, admitted only
    when the arms' tags are exactly 0 and 1, so it is unreachable; otherwise the tail
    is an ordinary `ti-ret` step and O1 refuses its read of the unwritten destination.
    The identity names `(l-slot d)` there and emits today's bytes;
  - a table return: one step, `srcs` the scrutinee, `dsts` one location the table
    value lands in, read by the return in the same step, O5 applying to it;
  - a jump table: a dispatch step on the scrutinee, then each body in tag order as a
    bind step with no `dsts` and the body's steps;
  - any other case: a dispatch step on the scrutinee (`lsc` or `lsb`), then per arm
    a bind step whose `dsts` are the bind locations, written in order by `fld` from
    the scrutinee's location, its `pre` after the binds; the arm's steps; then the
    default's steps or the synthesized `(ti-ret src)` as an ordinary step.
- **Boundary sequences.** `place.chiral` states, as data the checker simulates, the
  move order of each boundary encoding, cited to it: a call's arguments into
  `rdi rsi rdx rcx r8 r9` in order, then past six through `rax` into the zone, then
  results from `rax rdx rdi rsi rcx r8 r9` into `dsts` in order, then zone results
  through `rax`; a return's zone stores through `rax`, register results, result 0
  last; a tail call's register arguments in order, then past six through `rax` into
  the incoming area; an arm's binds in order through `rax`. Three rules over a
  sequence: a read of a location that did not hold its vreg when the sequence began
  (after `pre`) is `pw-read`; a read of a location an earlier move of the same
  sequence overwrote is `pw-order`; a `dsts` entry not holding its value when the
  sequence ends is `pw-order`. A `pre` move from a non-holder is `pw-move`.
- **`(l-imm)`** is admitted as the second source of a `ti-prim` and of a fused
  compare, the two positions with an immediate encoding, and as an `mv` source,
  emitted through `con` with the const env's value; anywhere else, or without the
  fact, `pw-imm`.
- **`mv`'s staging.** A move with a register on either side emits one `mov` and
  answers key `mv`, set empty; a memory-to-memory move stages through `rax` as one
  chunk and answers key `mvm`, set `{rax}`, `rax` being outside a move whose source and
  destination are both memory (FD-188). Cycles are the allocator's: it sequences
  each parallel move per FD-188 with a scratch location outside that move, so the
  checker sees single moves only, as FD-186's validators do. No `mv` encoding writes
  the flags.
- **Entry moves.** A parameter's move from its ABI location emits through `stp`
  (retyped to a `Loc` destination), so the identity's entry is today's
  `store-params` bytes; a callee-saved save emits through `mv`.
- **The rd-param fallback** runs the identity certificate with the residency map on:
  a read of a slot whose vreg is resident in an argument register is sourced from the
  register, the rule `emit-args-res` (`:184-195`) applies today.

**Refusals:** none. The boundary row above settles between two texts of the design
rather than against it: A-i-1, §5d and rows A1 and E on one side, §5a's sentence on
the other. The SPEC audit of 2026-11-09 (§6) read it first and settled it as the
design's own reading, so no `revisit` is owed. Five texts of the design carry the
simulation reading and one carries the literal one. §5a itself has the Mach place
operands inside the call's own sequence at the zone positions: arguments past six
"in any location, which the Mach copies to the zone", and a result past the seventh
"read by the Mach out of the zone into its `dsts` location inside the call's own
sequence" (`docs/arcs/parts/emitted-speed-X19.md:319-327`). O3's ordering clause
treats one step as a sequence of writes and reads inside one encoding, "the zone
results a call copies out" (`:399-402`). §5d keeps "`op-bytes` and every op body"
unchanged and has the identity carry "no moves, which encodes today's bytes"
(`:553-560`), and rows A1 and E require that identity accepted and byte-identical
(`:690-691`, `:704-706`). `x-cal`'s body loads each argument from its operand's
location (`lib/lowering/x64/mach.chiral:1628-1666`), so an unchanged body reads its
operands where `srcs` names them. Only §5a's "the args sit in their argument
registers after `pre`" and O4's "`dsts` 0 to 6 are the result registers" read
literally, and a certificate meeting them is one this SPEC's checker accepts, with
every encoding move zero bytes. That reading cannot be the design's intent on its
own terms: under `E263`'s audited `x-caln`, which stores `rax` and the register
results and then reads each zone result through `x-load-rsp` and `x-store-rax`
(`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:181-184`), a `dsts` keeping
result 0 in `rax` at a call with more than seven results loses it to the first zone
copy, and O3's ordering clause tests later reads, not a staging write. The third
sequence rule above (a `dsts` entry not holding its value when the sequence ends) is
the clause made sound against that encoding. O4 and O5 keep their content after the
simulated sequence, §5f's prediction is unchanged, and the 460-line budget carries
the sequences as data.

**Prior art for what this SPEC settles.** CompCert's validator and Cranelift's checker
(FD-186) check single moves, with the allocator sequencing every parallel move first;
the simulation above keeps that grain, since each boundary encoding becomes a fixed
sequence of single moves the checker steps through, and the allocator sequences its own
`pre` moves by FD-188's algorithm. The placement moves an encoding performs inside its
own instruction have no counterpart in FD-186's validators, so the simulation is this
element's own obligation, its evidence K7, K8, K10, K14 and K17 with MC3, MC11, MC19
and MC21. The callee-saved exit check, the immediate source and the per-def fallback
have no published validator (FD-186), so their K rows and mutants are their whole
evidence. The label's form follows the tree's own precedent, `tt-word` as a constructor
that every compatibility case reads (`ssa.chiral:16-21`, `check.chiral:68-77`); no
outside source is leaned on for it.

## 3. Change plan (ordered, commit-sized)

**The build rule for this element** (`docs/definitions/working-discipline.md:19-50`).
Every step touching `lib/` or `prog/` owes generations from the same blob until two
consecutive ones agree, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`, and a promotion under the lock. The design's answer
on bytes (§5g), honoured here: **steps 1 to 4 leave shipping emission unchanged and
first agree at `C1 == C2`**. Step 1 adds modules and a table the shipping walk reads
with an empty residency map; step 2 adds a module outside the compiler's closure;
step 3 changes the emitter, and the identity certificate must reproduce today's bytes
on the compiler's own blob, so a `C1 != C2` there is the identity walker moving bytes,
row E reports the sites, and the step stops there for repair with no third
generation built. Step 4 puts the packed mode in the closure with `shipping-passes`
unchanged and every label clear. **The compiler's own defs first lower under
`rd-packed` at step 4, in the non-promoted grade of the set with `p-packed`** (first
agreement predicted at `G2 == G3`), **and in the shipping self-build at step 5**, whose
first agreement is `C2 == C3`.

Each step lands as one commit pathspecced to its files. Sizes are lines added or
changed. The total is about 3,400 lines against the design's 2,500: code about 1,800
against its 1,645, the growth §2's forced files and the computed displacements; gate,
samples and records about 1,600 against its 850, the growth the image probe, the
sentinel generator, the rows on mutant allocators and MC19 to MC21.

### Step 0: preconditions (no commit)

- **The order, per step.** Design question 9 orders this element after `E263`,
  `E264`, `E265`, `E266` and `E280` because "every one edits `emit-core`, a Mach or
  `x64/mach`" (`docs/arcs/parts/emitted-speed-X19.md:289`). By the audited SPECs'
  targets that holds for `E263` and `E266` (`E265` landed at `c3c88e3b`) and for
  neither `E264` nor `E280`, which edit none of the three
  (`docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:167`, `:271`,
  `:308`; `docs/elements/specs/E280-pass-set-grade-SPEC.md:130`, `:347`). The code each step
  reads: step 1 `E263`'s `ti-calln`, `ti-retn`, `"caln"` and `"retn"` and `E266`'s
  `tail-pair` and `area-of` in `lowering/mach/tail-area` (K8's zone case, K14, MC19,
  MC21); step 2 the same, through step 1; step 3 `E263`'s list-typed `cal` and `ret`
  and `E266`'s `lda` past five; step 4 `E280`'s `Pass`, `emit-opt`, `compile-all-p`
  and `pass-set.sh --grade`, and one line of `passes.chiral` beside `E264`'s pass. No
  step reads `E264`'s code. So step 1 needs `E263` and `E266` to read `built` in
  `docs/elements/ledger.md`, and step 4 needs `E280` and `E264` as well. A step 1
  started before `E264` and `E280` land departs from question 9's letter where its
  stated reason does not reach, and its commit says so.
- **The lock.** The promotion lock on `bin/chirality-bin` is agent-tier procedure with
  no human-tier home: `.planning/DISPATCH-QUEUE.md`, section "Promotion lock on
  `bin/chirality-bin`" (`:1230`), with the lanes' agreed order at `:1334`, which puts
  X19's steps after `E264` and X11's element. Before each promoting step, wait for any
  live `LOCK` to release, append `LOCK bin/chirality-bin: <session> for E301 step <n>
  from <HEAD>`, and after the landing commit `RELEASE bin/chirality-bin: <session>,
  E301 step <n> at <commit> (binary <sha8>, <bytes> B)`. One lock per step. Step 2
  promotes nothing unless its blob check below fails.
- **A worktree of HEAD**, outside the shared tree; every step edits there, and no
  other session's hunk is staged.
- **The base is its own fixpoint**, in the worktree:
  ```
  . bin/chirality-resolve.sh
  chirality_blob_file "lib:prog" prog/compiler.prog > $S/c0.blob
  [ -s $S/c0.blob ] && (ulimit -s unlimited; bin/chirality-bin < $S/c0.blob > $S/C0) && chmod +x $S/C0
  [ -s $S/C0 ] && cmp $S/C0 bin/chirality-bin
  ```
  Identical, or stop.
- **Every cited line re-taken.** `E263`, `E264`, `E266` and `E280` edit
  `emit-core.chiral`, both Machs, `compile-emit.chiral`, `ir.chiral`,
  `erased-nf.chiral`, `ssa.chiral`, `check.chiral` and `passes.chiral`. Re-open every
  `file:line` in §2 and in this section; re-grep `((tt-` over `lib/` and `prog/` for
  cases over `TalTy`, `(n-fn ` for `NFn`'s constructions and matches, `slotd` and
  every Mach field's call sites. Write the moved lines into the step-1 commit message.
- **The census.** The design's eighteen: new `lib/lowering/mach/place.chiral`,
  `place-check.chiral`, `place-alloc.chiral`, `emit-packed.chiral`; edited
  `lib/lowering/mach/mach.chiral`, `lib/lowering/x64/mach.chiral`,
  `lib/lowering/listing/mach.chiral`, `lib/lowering/mach/emit-core.chiral`,
  `lib/lowering/passes.chiral`, `lib/lowering/x64/emit.chiral`,
  `lib/lowering/compile-emit.chiral`, `lib/lowering/tal/ssa.chiral`,
  `lib/lowering/upper/lower.chiral`, `lib/lowering/tal/erase.chiral`,
  `lib/typing/erased-nf.chiral`; new `prog/gate-rd-packed.chiral`,
  `tools/test/rd-packed.sh`, the `run_phase` line. §2 adds `lib/memory/alloc.chiral`,
  `lib/lowering/tal/reify.chiral`, `lib/lowering/tal/check.chiral`,
  `lib/lowering/upper/optimize.chiral`, and these touched for their pins:
  `tools/test/samples/e255/alloc-{rewind,rewind-zero,past,fill}.chiral`,
  `tools/test/mul-widen.sh`, `prog/gate-region-buffer.chiral`,
  `tools/test/region-buffer.sh`, `prog/e259-region-buffer.prog` (`emit-fn`'s
  signature), `prog/e265-transparent.prog` (`n-fn`'s binder), `tools/bench/crypto-kernel.sh`; the samples directory
  `tools/test/samples/e301/`. Confirm each new path is still free.
- **Phase 98** re-grepped across `tools/test/run-tests.sh`, `docs/elements/specs/`,
  `docs/arcs/parts/` and `.planning/`; take the next free number if it went, and say so
  in the commit.
- **The trace before**, on the tree the build starts from:
  `tools/bench/crypto-kernel.sh trace` under `tools/contain/contain.sh`, `sB`'s row
  saved (the design's baseline is 27,360 instructions, 6,640 slot loads, 7,040 slot
  stores per block at `ff0f419d`; `E265` reported its delta 0, `c3c88e3b`). If a
  promotion lands between step 0 and step 4, the trace is re-taken on step 4's base.
- **The baseline:** one suite run in the worktree, its totals line saved, and Phases
  32, 56, 61 read into the gate-check baseline, since steps 1 and 3 re-pin them.

### Step 1: the certificate and the checker, before any allocator

- **Target:** new `lib/lowering/mach/place.chiral`, new
  `lib/lowering/mach/place-check.chiral`; `lib/lowering/x64/mach.chiral` at the clobber
  table (`:1389-1484`); `lib/lowering/mach/mach.chiral:62`;
  `lib/lowering/mach/emit-core.chiral` at `res-kill-args` (`:93-101`) and
  `emit-instr` (`:150-178`); `tools/test/mul-widen.sh:352-410`;
  `prog/gate-region-buffer.chiral:317`; `tools/test/region-buffer.sh:142`; new
  `prog/gate-rd-packed.chiral`, new `tools/test/rd-packed.sh`, new
  `tools/test/samples/e301/check-probe.prog` and its hand-built inputs;
  `tools/test/run-tests.sh` (one `run_phase 98` line).
- **Change:**
  - `place.chiral`, a leaf importing `prelude/prelude` and `lowering/tal/ir`:
    `Loc := (l-reg r) | (l-slot s) | (l-inarg k) | (l-imm)`; `Mv := (mv v from to)`,
    `v < 0` the callee-saved pseudo-vreg `-1 - r`; `Step := (step pre srcs dsts)`;
    `Cert := (cert nspill entry steps)`. `PlWhy`, a closed sum with one constructor per
    refusal class: `pw-read` (O1), `pw-imm` (O1), `pw-move` (O2), `pw-own` (O3),
    `pw-order` (O3 to O5, inside a boundary sequence), `pw-csv` (O5), `pw-slot`,
    `pw-inarg`, `pw-reg` (O7), `pw-shape` (O8), `pw-secret` (O10), `pw-decline` (the
    allocator returned nothing; step 2). `PlRef := (pl-ref def idx vreg loc why)`, with
    accessor functions and a one-line text in `skip-diag`'s pattern. The convention as
    data, x86 numbers: argument order `7 6 2 1 8 9`, result order `0 2 7 6 1 8 9`,
    callee-saved `3 12 13 14 15`, the universe `0 to 15` less `4` and `5`, the grow
    stub's pushed set `1 6 7 2 8 9 10 11` (`x64/mach.chiral:545-561`), and the
    boundary sequences of §2, each cited to its encoding.
  - `place-check.chiral`: `place-check : Mach -> TIFn -> (List I64) -> I64 -> Cert ->
    PcR`, the arguments the def, its labelled set L, its tail area (`E266`'s `area-of`)
    and the certificate; `PcR := (pc-ok) | (pc-bad PlRef)`. One forward walk in lockstep
    with the steps, the shape decided by the emitter's own predicates (`E266`'s `tail-pair`
    in `lowering/mach/tail-area`; `emit-core`'s `fused-of`, `table-of`, `jtb-codes`) and the const env threaded by `emit-core`'s
    `cenv-step`; a map from location to vreg, branches handed copies, no merge; the
    initial map as design §5b states it. O1 to O10 as design §5b, with §2's
    constraints: O3 drops the key's widened set after the reads and refuses a source
    inside it, the boundary keys `cal`, `tca`, `ret` and `E263`'s forms excepted at
    their convention positions and checked by simulating their sequences instead; O9
    adds no line; O10 refuses a member of L in any `(l-slot)` or `(l-inarg)`, among a
    call's arguments past six or results past seven, among a return's results past
    seven or a tail call's arguments past six, in a callee-saved register at a call,
    and in the grow stub's pushed set at an `alo` or `bnw` step. Every failure is a
    named arm returning `pc-bad`; nothing halts. `place.chiral` and
    `place-check.chiral` together at most 460 lines by `wc -l`; an overrun is reported
    in the commit message and re-sized here.
  - `x64/mach.chiral`: the table becomes a list of keys with their machine-register
    sets, `x64-clobber-keys` exported so row T enumerates it, and `x64-clobbers` a
    lookup over it with the default `{rax, rcx}`. The predicted sets: `cal` and `sys`
    the caller-saved `{0 1 2 6 7 8 9 10 11}`; the division family `{0 1 2 6 7 8}`;
    `mulhi`, `mulhu`, `bpt`, `spt` `{0 1 2}`; `con dcon fld bln lea bpr lsc lsb ret`
    `{0}`; `cjne fjc mv` empty; `mvm` `{0}`; every other key, `fci` among them, `{0 1}`. `E263`'s
    `"retn"` and `"caln"` read as `ret` and `cal`. Row T is the authority over these
    sets; a register it finds written widens its key in this commit. The comment
    block (`:1389-1430`) restated in machine registers.
  - `mach.chiral:62`: `clb`'s comment names machine registers.
  - `emit-core.chiral`: `res-kill-args` tests argument index i against the set by
    `place.chiral`'s argument order (about 10 lines; `rd-param`'s kills are today's); `step-key` extracted, `emit-instr` reading its
    key from it with the sources the residency path implies (about 25 lines).
  - The re-pins: M3's two needles rewritten against the new table text and its three
    wants against the machine-register answers (`bin:mulhu` and `bini:mulhu` `0,1,2,`
    under the base, the mutant dropping `2`); CL's want `clb sgt 0,1` / `clb spt 0,1,2`;
    MB11's needle against the new `spt` entry. Each re-pinned row keeps its mutant.
  - The gate's first rows (§4): the front end in `op-agree.sh`'s pattern, one scratch
    `lib/` per mutant, the probe resolved over each and compiled with `$CC`, no
    compiler built; the judge holds the rows and the predicted red sets. K1 to K17 and
    K19 cases a to d over hand-built `TIFn` values and certificates, each asserting
    the refusal's constructor and walk index; MC1 to MC5, MC8 to MC11, MC17, MC19, MC21.
- **Size:** about 1,130: `place.chiral` 80, `place-check.chiral` 380, the table 60,
  `emit-core` 35, `mach.chiral` 3, the re-pins 15; the judge 220, the front end 90,
  the probe and its inputs 250. L.
- **Build:** the BUILD RULE in full under the lock. The shipping walk's residency map
  is empty (`emit-with-peep` passes `false` at `emit-core.chiral:572`, read by `res-init` through `emit-fn` `:535`), so the widened table moves no
  byte: `C1 == C2` expected. Phase 98 green with every mutant on its predicted set;
  Phases 32 and 61 green on their new pins; the suite against step 0's baseline.

### Step 2: the untrusted allocator, graded only through the checker

- **Target:** new `lib/lowering/mach/place-alloc.chiral`; the probe and the judge;
  new `tools/test/samples/e301/image-probe.prog`.
- **Change:**
  - `place-alloc : Mach -> TIFn -> (List I64) -> I64 -> (Maybe Cert)`, pure and
    deterministic. Liveness in one bottom-up pass (FD-187); linear scan top-down along
    each path, a def taking a free register hinted toward its next use's ABI position,
    a value live across a call taking a free callee-saved register, else a spill slot;
    under pressure the value with the furthest next use spills (a heuristic, FD-187);
    each arm starts from its parent's assignment; spill slots reused across disjoint
    lifetimes; each `pre` parallel move sequenced by FD-188's algorithm with a scratch
    location outside that move; entry moves placing parameters and saving each
    callee-saved register the def uses into a spill slot, with a restore in the `pre`
    of every return and tail call. It declines (`none`) a def that is not
    single-assignment, and a def whose labelled values it cannot keep out of every
    stack location and every callee-saved register at a call. First the caller-saved
    pool, then the callee-saved homes, in this one commit.
  - The K rows move onto mutant allocators: each the shipping allocator with one
    decision corrupted, a function of the allocator's type, run on the hand-built
    `TIFn` that exhibits its class. A2 added, over the corpus of §4 row B and over the
    compiler's image: `image-probe.prog` reads a blob, runs the front half and `reify`
    in process, and for every lowered def runs the allocator and the checker, printing
    the declined and refused counts and each refusal's text. MC7, an allocator dropping
    its first spill store, run on A2.
- **Size:** about 750: the allocator 550, the mutant allocators 120, the image probe 60,
  the judge 20. L.
- **Build:** no module of the compiler's closure changes. Check it on the step's own
  HEAD: the `prog/compiler.prog` blob with the step's edits is byte-identical to the
  blob without them; then `C1` is `bin/chirality-bin` by the last promotion's fixpoint
  and nothing is promoted, no lock taken. If
  the blobs differ, the closure reached the allocator and the step stops. The image
  probe imports the compiler's front half, so its build costs about one `C1`; it runs
  under `tools/contain/contain.sh` with the memory the self-build needs.

### Step 3: the location vocabulary and the walker on a placement

- **Target:** `lib/lowering/mach/mach.chiral` (the record and its projectors,
  `:31-147`); `lib/lowering/x64/mach.chiral` (the leaf encoders `:87-139`, `:635-637`,
  `:805-807`, `:465-470`, every op over a slot, `x-gbnw` `:691-701`, `x-ltb`
  `:1121-1135`, `x-cal` `:1628-1694`, the conformer `:1700-1788`);
  `lib/lowering/listing/mach.chiral`; `lib/memory/alloc.chiral:18-29`;
  `lib/lowering/mach/emit-core.chiral` (`emit-instr` to `emit-with-param`,
  `:150-579`); `tools/test/samples/e255/alloc-*.chiral`;
  `prog/e259-region-buffer.prog:62`; the judge and front end.
- **Change:**
  - `mach.chiral`: every slot-taking field of §2's list takes `Loc` (lists of slots
    take `(List Loc)`); one field `mv (-> Loc Loc (List Asm))`; `pro` keeps its count.
    `place.chiral` imported.
  - `x64/mach.chiral`: a load of register `r` from a `Loc` and a store to a `Loc`,
    byte for byte: `(l-reg s)` the `REX.W(+R if s>=8)(+B if r>=8) 89 modrm(11,s,r)` move,
    nothing when `s == r`; `(l-slot s)` `REX.W(+R) 8B|89 modrm(10,lo3(r),101)
    disp32(slotd s)`, today's seven bytes; `(l-inarg k)` the same with
    `stk-arg-disp k`; `(l-imm)` never reaches a leaf. `x-load-rax`, `x-store-rax`,
    `x-load-rcx`, `x-load-rdx`, `x-load-arg`, `x-store-arg`, `x-load-sysarg` stay as
    wrappers over the two; every op takes `Loc` through them, its body otherwise
    unchanged. `mv`: register on either side one `mov`; memory to memory
    `mov rax, from; mov to, rax` as one chunk. `x-gbnw`'s retry displacement and
    `x-ltb`'s `lea` displacement computed from the encoded operand load. `x-cal`,
    `E263`'s `x-caln` and `x-retn`, `E266`'s `lda` over `Loc` in their sequences as
    `place.chiral` states them.
  - `listing/mach.chiral`: `(l-slot s)` prints `r<s>`, `(l-reg k)` `%<name>`,
    `(l-inarg k)` `in<k>`; `mv` prints `mv <from> <to>`; `clb` stays `nil`.
  - `alloc.chiral`: `cell` and `bytes` over `Loc`, their accessors with them.
  - `emit-core.chiral`: `cert-id : TIFn -> Cert`, the identity (entry moves from each
    parameter's ABI location to `(l-slot k)`; every operand `(l-slot r)` but the
    second operand of a prim or fused compare whose const-env fact holds, which is
    `(l-imm)`; the dead step on `(l-slot d)`; `nspill` the def's `nregs`; no `pre`).
    The walker threads the remaining steps and returns them in `EmitR`; each step
    emits its `pre` (a `(l-imm)` source through `con` with the const env's value, every
    other move through `mv`), then the instruction over its `srcs` and `dsts`.
    `emit-fn` takes a `Cert`: label, `pro nspill`, the entry moves (`stp` for a
    parameter from its ABI location, `mv` otherwise), the walker. `emit-program`,
    `emit-with`, `emit-with-peep` and `emit-with-param` pass `cert-id` of each def.
    Under `rd-param` the residency map sources any slot read of a resident vreg from
    its register, as §2 states.
  - The overlays and `e259-region-buffer.prog`: types and the one `emit-fn` call.
  - The gate: A1 over the compiler's image through `image-probe.prog`; row E; MC13 and
    MC14.
- **Size:** about 520: `mach.chiral` 40, x64 170, listing 40, `alloc.chiral` 4,
  `emit-core` 200, overlays and the prog 15, the gate 50. L.
- **Build:** the BUILD RULE under the lock. `C1 == C2` expected and required, as the
  rule's preamble states. Row E is the same fact measured over the compiler's blob
  against the promoted binary's output, and A1 the checker accepting what the walker
  now consumes. Phase 56 and Phase 61 green with no pin moved.

### Step 4: the mode, the label, the gate's emission rows

- **Target:** new `lib/lowering/mach/emit-packed.chiral`; `lib/lowering/passes.chiral`;
  `lib/lowering/x64/emit.chiral`; `lib/lowering/compile-emit.chiral` (`emit-elf-m`,
  `:376-414`); `lib/lowering/tal/ssa.chiral:22-23`; `lib/lowering/tal/erase.chiral`
  (`erase-fn-code` `:490-494` and the strips); `lib/typing/erased-nf.chiral:51`;
  `lib/lowering/tal/reify.chiral:58`; `prog/e265-transparent.prog:75`; `lib/lowering/tal/check.chiral`;
  `lib/lowering/upper/lower.chiral`; `lib/lowering/upper/optimize.chiral:58`;
  `tools/bench/crypto-kernel.sh:132`, `:385`; the judge, front end and samples.
- **Change:**
  - `emit-packed.chiral`: `emit-packed : Mach -> Alloc -> (-> (List Asm) (List Asm)) -> A ->
    (List (Pair Str (List I64))) -> (List TIFn) -> (List Bytes) -> PkR`, `A` the
    allocator's type `(-> Mach TIFn (List I64) I64 (Maybe Cert))`, so a mutant allocator
    is an argument (design §5c, "swappable") and `emit-opt-p` passes `place-alloc`; `PkR :=
    (pk-ok AsmR (List PlRef)) | (pk-refuse PlRef)`. Per def: outside the label map's
    domain (hand TAL), `cert-id` under `rd-cache`, the bytes shipping emits for it; in
    the domain, the allocator, then `place-check` on what it returns, each given the
    def's area from `tail-areas fns` (`E266`); an accepted
    certificate is emitted; a decline or a refusal emits the def under `rd-param` and
    records the `PlRef`, unless the def's L is non-empty, which returns `pk-refuse`.
    The checker runs inside this consumer, so no route from the allocator to bytes
    skips it; `emit-core` imports neither `place-check` nor `place-alloc`.
  - `passes.chiral`: `(p-packed)` in `Pass`, its `pass-tag` arm.
  - `x64/emit.chiral`: `emit-opt-p : (=> Bool Bool Bool (List (Pair Str (List I64)))
    (List TIFn) (List Bytes) PkR)`: packed, `emit-packed x64 alloc-growing` with
    `x64-peep` or `rd-truthful` by the peephole flag; otherwise, a non-empty L in the
    map is `pk-refuse` naming the def, its labelled vregs and the discipline, before any
    of `emit-opt`'s four arms runs, which it then calls.
  - `compile-emit.chiral`: `emit-elf-m` builds the label map from `nfns`, calls
    `emit-opt-p` with `(pass-on? ps (p-packed))`, and turns `pk-refuse` into
    `elf-err "E301 placement REFUSED emit: " …` with the `PlRef`'s text.
  - The label: `ssa.chiral` gains `(tt-sec (t TalTy))`, `tt-strip` and `tt-label`
    (which never nests); every case of §2's list reads through `tt-strip`;
    `erased-nf.chiral`'s `n-fn` gains `(secret (List I64))`; `erase-fn-code` collects
    the parameters whose type is labelled, the destinations of `i-const`, `i-prim`,
    `i-call`, `i-con`, `i-sget` whose annotation is, and the bind destinations whose
    constructor field type is, over the renamed body; `reify.chiral:58` and `e265-transparent.prog:75` bind the field.
    No producer: every bit stays clear.
  - `crypto-kernel.sh:132` and `:385` (the trace mode's own binary line): each names
    the binary `bin/chirality` resolves (`:17`), which honours `CHIRALITY_COMPILE`, so
    the after-trace records the grade's `G4` and not `bin/chirality-bin`.
  - The gate (§4): the root that reads its discipline,
    `tools/test/samples/e301/rd-root.prog`, a compile root over `E280`'s
    `compile-all-p` whose first input line names the discipline (`rd-cache`,
    `rd-param`, `rd-packed`, or `rd-packed-drop`, the packed set with MC7's allocator)
    and whose remaining input is the program's blob, writing the ELF or the refusal's
    text; built once per run with `$CC` and once per emission mutant over a scratch
    `lib/`. The sentinel generator `tools/test/samples/e301/sentinel.prog`, in
    `prog/zero-subject.chiral`'s pattern: per key, a hand `TIFn` and a hand `Cert`
    emitted through the certificate walker with the runtime linked, written as an ELF.
    Rows B, D, S, T and K19 cases e to h; MC6, MC7's B leg, MC12, MC15, MC18, MC20,
    MC22.
  - **The trace after and the grade.** `tools/test/pass-set.sh --grade 'p-fold p-peep
    p-packed'` (`E280`), its first agreement predicted at `G2 == G3`, its tally beside
    the shipping set's, and its wall clock beside the shipping self-build's, recorded
    with no bar (`docs/benchmarks/README.md:29`). Then `crypto-kernel.sh trace` with
    `CHIRALITY_COMPILE` set to that grade's `G4`; `sB` held against 1,920 slot moves
    per block and instructions within 10% of 27,360, the residual attributed by
    function as Probe 1 did, `sA` beside it. Both land as a section appended to
    `docs/benchmarks/crypto-kernel-allocation.md` and an ES row appended at the end of
    `records/emitted-speed-arc.md`, in this step's commit.
- **Size:** about 1,000: `emit-packed` 90, `passes` 5, `x64/emit` 20, `compile-emit` 25,
  the label 60 (`ssa` 10, `erase` 35, `erased-nf` and `reify` 4, the strips 11), the
  guard inside `emit-opt-p`; the judge 180, the front end 60, `rd-root.prog` 40, the
  sentinel generator 120, the corpus samples 300, the record and the section 100. L.
- **Build:** the BUILD RULE under the lock. `shipping-passes` is unchanged and every
  label is clear, so `C1 == C2` expected; the grade's `G2 == G3` is the packed fixpoint
  and promotes nothing.

### Step 5: the shipping default (does not start until `records/author-calls.md:776` reads `ruled`)

- **Precondition:** `:776`'s status cell reads `ruled`, and its ruling is yes. A no
  closes this step with nothing built, and §5 records it.
- **Target:** `lib/lowering/passes.chiral` (`shipping-passes`);
  `tools/test/samples/e39/corpus.tsv`; every image pin the generation moves.
- **Change:** `(p-packed)` into `shipping-passes`. The pins re-recorded: `corpus.tsv`'s
  `elf-sha256` column, Phase 61's `Q`, Phase 25's base revision, and any other pin the
  suite names when it reddens (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:29-31`
  lists them). `tools/bench/crypto-kernel.sh gcc` and `trace` re-run on the promoted
  binary; the ratio lands in `docs/benchmarks/chacha20-gcc-control.md` and an ES row
  appended to `records/emitted-speed-arc.md`.
- **Size:** about 5 lines of source and the pins. S.
- **Build:** the BUILD RULE under the lock; `C1` carries the new set and was emitted by
  the old code generator, so **`C2 == C3`** is the first agreement. The image is
  predicted to shrink by at most 415 KB (design §5g); the size is recorded. The
  self-build's wall clock before and after recorded with no bar.

## 4. Conformance gate

- **Baseline:** Phase 98 does not exist. Phases 32, 56, 61 green on their pins at step 0;
  the suite's totals line from step 0. `sB` traces 13,680 slot moves per block.
- **Expected:** Phase 98, "a placement is checked before it is emitted (E301)", green
  with every row below and every run mutant on exactly its predicted red set; Phases 32
  and 61 green on step 1's pins and 56 and 61 unchanged by step 3; the suite otherwise at
  its baseline. The trace recorded after step 4.
- **Named phase:** 98, `tools/test/rd-packed.sh` behind `prog/gate-rd-packed.chiral`,
  built through `judge_build` (`records/author-calls.md:546`); expected values derived
  along paths that never call what they check, or labelled with their origin (`:547`);
  every row a run mutant or a `no-mutant:` line (`:549`).
- **Rows** (design §5h numbering; step of first landing in brackets). Each K row runs
  one input exhibiting its class and asserts the `PlWhy` constructor and walk index; over
  hand-built certificates at step 1, over mutant allocators from step 2. K inputs take
  their values from `ti-const` and from parameters past six, never from a register
  parameter, so a mutant of the initial register map reaches A1 and A2 alone.
  - K1 a source register holding another vreg (`pw-read`); an `(l-imm)` source with no
    const-env fact, and one at a call argument (`pw-imm`). [1]
  - K2 a value left in a caller-saved register across a call, then read (`pw-read`). [1]
  - K3 a value in `rdx` across `mulhu`, and in `rsi` across a division (`pw-read`). [1]
  - K4 an operand read from its op's own clobber set (`pw-own`). [1]
  - K5 a read of a slot stored only on the other arm (`pw-read`), and a fill from it
    (`pw-move`). [1]
  - K6 two vregs in one register, the first read after the second's def (`pw-read`). [1]
  - K7 a call argument named where it is not held, and the next step reading a result
    from a result register the call's `dsts` did not name (`pw-read`). [1]
  - K8 a return's result 0 read from where it is not held, a result past the seventh
    likewise (`pw-read`); a call with zone results whose `dsts` keep result 0 in `rax`
    (`pw-order`, the §2 hazard). [1]
  - K9 a callee-saved register not restored at a return, and at a tail call (`pw-csv`). [1]
  - K10 a cyclic tail shuffle as two moves with no scratch (`pw-move`); a cycle at a call
    broken through `rcx`, an argument there, so the call reads the scratch where
    argument 3 was (`pw-read`). [1]
  - K11 a slot index at `nspill` (`pw-slot`). [1]
  - K12 a step list one short, and one arm mis-shaped (`pw-shape`). [1]
  - K13 a value in `r11` across a `ti-sys`, and one left in `rax` (`pw-read`). [1]
  - K14 an incoming stack word overwritten while still read, over `E266`'s area
    (`pw-order`). [1]
  - K15 a value in `rbp`, and one in `rsp` (`pw-reg`). [1]
  - K16 an `(l-inarg k)` past the def's arguments and its area (`pw-inarg`). [1]
  - K17 a bind written over the scrutinee's location while a later bind reads it
    (`pw-order`). [1]
  - K18 retired (design §5b O9).
  - K19 a labelled vreg (a) in a spill slot, (b) in a callee-saved register at a call,
    (c) in `rsi` at an `alo` under the growing allocator, (d) among a call's arguments
    past six (`pw-secret`) [1]; (e) a labelled def whose certificate the checker refuses and
    (f) a labelled def under `rd-param`, each handed to `emit-opt-p` with a hand-built
    label map, since no compiled program carries a label, and each returning
    `pk-refuse` with no bytes, in the check probe;
    (g) a hand-built `TFn` with `tt-sec` on a parameter, a const and a bind field,
    through `erase-fn`, giving exactly those three vregs in the `NFn` field [4];
    (h) hand-built `NFn`s, one with a non-empty `secret` field, through `emit-elf-m`
    at `shipping-passes`, giving `elf-err` with the `E301 placement REFUSED emit: `
    text and no bytes, which reads the seat where L leaves `NFn` for the label map
    (`E263`'s precedent for a subject a judge in `emit-elf-m` must see,
    `docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:117`) [4].
    No lowering seat sets the bit until a surface label exists (§5), so every label
    the gate sees today is hand-set in a fixture: L in K19 a to d, the label map in e
    and f, `tt-sec` in g, the `NFn` field in h. Together they cover each link of the
    path, `TalTy` to `NFn` (g), `NFn` to the label map (h), the map to the guard (e,
    f) and L to the checker (a to d); the link from a surface type to `tt-sec` is the
    producer's, and its row is owed with it.
  - A1 `cert-id` accepted on every def of the compiler's image, hand TAL included; a
    refusal is a finding, named by def, and the step stops [3]. A2 the shipping
    allocator's certificate on every def it does not decline, over the corpus and the
    image, refusals 0, declines counted and printed [2].
  - B the corpus below, each program compiled by `rd-root.prog` under `rd-cache`,
    `rd-param` and `rd-packed`, run, stdout and exit status equal to the `rd-cache`
    run's, and to the labelled constant where one exists [4]. These are the first
    native rows over `rd-param`. Programs, under `tools/test/samples/e301/`, each with
    its origin: division and modulo at `INT_MIN`, `-1`, both signs (constants from the
    Euclidean definition, by hand); a self tail-call loop rotating three arguments 1,000
    times (closed form); fused guards with both arms and with a default; a lookup-table
    case and a jump-table case (tag arithmetic); a call and a tail call past six
    arguments (`E266`) and a return past seven results (`E263`) (the sums by hand);
    `mulhi` and `mulhu` on four pairs (128-bit products by hand); the RFC 8439 §2.3.2
    block (the RFC's vector, as Phase 79's subject holds it); `sB` at N = 3 (`rd-cache`'s
    run); eight values live across two calls (`rd-cache`'s run); values live across a
    growing allocation past the 256 KiB prefix (`rd-cache`'s run). The eight-values program
    has an even register count and its last slot live across a call, so a one-word slot
    shift leaves its frame (MC14). No program stores a buffer slot, so B cannot see
    `spt`'s set (MC12).
  - D one program compiled twice under `rd-packed`, byte-identical. `no-mutant:` the
    allocator and the checker are pure functions, so no function of their type answers
    twice differently; gated and unproven (`:549`) [4].
  - E the compiler built by `$CC` from the compiler's blob over the gate's `lib/`,
    compiling that blob at `shipping-passes` through the identity walker, byte-identical
    to `$CC`'s own build of it (`E280`'s R1 shape); two compiler-sized compiles, under
    `tools/contain/contain.sh` [3].
  - S the judge counts `[rbp+disp32]` moves in `sB`'s ELF under `rd-cache` and
    `rd-packed`, holds the second below the first, prints both [4].
  - T for every key in `x64-clobber-keys` and every `Op` for the `bin:`/`bini:` keys, a
    program from a hand certificate parks a distinct sentinel in every universe register
    outside the key's set, `rbx` and `r12`-`r15` included, runs the op on inputs taking
    each of its paths (the division edges, a wide immediate for `fci`, a growing
    allocation for `alo` and `bnw`), and exits with the count of sentinels changed; zero
    wanted. The `cal` row runs against an `rd-param` callee and an `rd-cache` callee. The
    key list is the table's own export, so a key the table answers cannot go unmeasured [4].
- **Mutants**, each on exactly its predicted red set. Checker mutants edit
  `place-check.chiral` in a scratch `lib/`, rebuild only the probe, and are read on the
  probe's rows (K, A1, A2). Allocator mutants are functions of the allocator's type in the
  probe and in `rd-root.prog`. Emission mutants rebuild `rd-root.prog` and the check
  probe over a scratch `lib/`, about one `C1` each, and are read on B, D, S, T, E and
  K19 e to h. The design's
  sets are widened where its numbering met this SPEC's refusal rules, each named:
  - MC1 the clobber drop skipped: {K2, K3, K13}. [1]
  - MC2 the operand and first-read check always true: {K1, K2, K3, K5, K6, K7, K8, K10,
    K13}. The design's {K1, K5, K6} predates K10's second case and counts the read after a
    clobber under MC1 alone; it surfaces at a read, so this mutant reaches it too. [1]
  - MC3 the call and return sequences not simulated, their reads unchecked and their
    `dsts` assumed written: {K7, K8, K10}. [1]
  - MC4 the callee-saved exit check skipped: {K9}. [1]
  - MC5 the slot bound skipped: {K11}. [1]
  - MC6 the emitter's `mv` with its operands swapped: {B, T}; T's saves and restores
    move through `mv`, and the identity has no `mv`, so E holds. [4]
  - MC7 an allocator dropping its first spill store: {A2}, B green, which proves the
    fallback. [2; B from 4]
  - MC8 the move check of O2 always true: {K5, K10}, by K5's fill and K10's first case. [1]
  - MC9 the own-clobber source rule skipped: {K4}. [1]
  - MC10 the shape check skipped: {K12}. [1]
  - MC11 the register universe, the area bound and the bind sequence's rules skipped:
    {K15, K16, K17}. [1]
  - MC12 `spt`'s set narrowed by `rdx`, which its encoding writes (`x64/mach.chiral:737-741`):
    {T}. [4]
  - MC13 the initial map with register parameter k one register off: {A1, A2}. [3]
  - MC14 the `(l-slot s)` encoder one word off: {E, B}. [3; B from 4]
  - MC15 every accepted def emitted through `cert-id` instead of its certificate: {S},
    B green. [4]
  - MC16 retired with K18.
  - MC17 O10 skipped: {K19}, by cases a to d. [1]
  - MC18 the fallback taken for a labelled def: {K19}, by cases e and f. [4]
  - MC19 the call sequence modelling its zone copies without writing `rax`: {K8}, by its
    zone case. [1]
  - MC20 `erase-fn-code` collecting nothing: {K19}, by case g. [4]
  - MC21 the tail-call sequence not simulated: {K14}. K14 had no mutant in the design. [1]
  - MC22 `emit-elf-m`'s label map built empty: {K19}, by case h. The seat had no row
    in the design. [4]
- **Done when:** Phase 98 reads every row green and MC1 to MC22, MC16 retired, each red
  on exactly its set; `C1 == C2` held at steps 1, 3 and 4; step 2's blob matched step
  1's; and the after-trace of `sB` is recorded beside 1,920.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The shipping default: step 5, `records/author-calls.md:776`, the author's.
  - A producer of the label and the row showing a surface label reaching L end to end:
    the element that builds the surface secrecy label (`records/author-calls.md:680`,
    `:726`, `unreviewed`). Until then L is empty on every compiled def. The same element
    owes the rule that a labelled argument meets a labelled parameter, since a callee
    under any discipline stores what it receives where its own placement says.
  - Caller-saved registers carrying values past a return, and the kernel copying the
    register file on every entry (FD-190): the limit `docs/banks/unboxed-products.md:176`
    records, carried unchanged (design §5i).
  - Join points and their entry maps: `emitted-speed/X18` (`docs/arcs/parts/emitted-speed-X18.md:269`).
  - A self tail call entering after the saves, reg-reg ALU forms, a `mov rax, r` after
    `mov r, rax` peephole, a direct `mov r, imm` for `con` into a register, constant defs
    as data (`D9`): residue of `emitted-speed`, design §7, each an unopened row of that
    arc's condition 3 (`docs/goals/emitted-speed.md:79`).
  - A bank for register placement from `docs/implementation/reg-disciplines.md:9-17`,
    and the dated note on `docs/implementation/rd-packed-cert.md`'s three stale
    citations and seven departures: the session's (design §7, question 10).
  - `X11`'s F1 re-read against spill-word frames (`records/author-calls.md:767`): `X11`'s
    revisit once step 5 lands.
  - The `(regs …)` profile clause: `records/author-calls.md:769`.
- **Follow-on:** `emitted-speed/X18` (unminted, its design names this checker); `E280`
  carries `p-packed` in its grade from step 4.
- **Related:** [[arcs/parts/emitted-speed-X19]], [[decisions/decision-register-schema]],
  [[implementation/reg-disciplines]], [[implementation/rd-packed-cert]],
  [[arcs/parts/emitted-speed-X18]], [[arcs/parts/emitted-speed-X11]],
  [[working-discipline]].

## 6. SPEC audit, 2026-11-09

Read at `3093d049`. Nothing under `lib/` or `prog/` moved between `cc854a79` and
`3093d049`, and the working tree holds no `lib/` edit, so every code line §2 opened
stands where it was. No compiler build, probe or suite ran; the predicted red sets
are read off the plan.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every code citation in §2 and §3 opened at `3093d049` and holds: the 38 Mach fields, the seven `slotd` uses, `x-gbnw`'s `jmp -41` and `x-ltb`'s `8n+14`, the clobber table and its three foreign readers (`mul-widen.sh:371-372`, `gate-region-buffer.chiral:317`, `region-buffer.sh:142`), `x-cal`'s order (register arguments, then the zone through `rax`, then `rax` stored), `emit-with-peep`'s `false` at `:572`, every `TalTy` case (the other `((tt-` hits are `tt-case` over `TalTerm`). FIXes: `emit-instr` ends at `:178`, not `:182`, twice; the listing prints a slot through `r` at `:18`, not `:20`; `n-fn` is also matched at `prog/e265-transparent.prog:75`, landed with `E265`, so adding `NFn`'s field reaches it: added to §2, the census, step 4's target and change |
| 2 | Code-forces honesty | the boundary row, read first as the author asked. The simulation reading is the design's own and no `revisit` is owed: the reasons are written into §2's Refusals paragraph. The literal §5a reading is unsound at a call past seven results under `E263`'s `x-caln`, as §2 says, and the third sequence rule makes O3's ordering clause sound against that encoding. FIX in step 0: question 9's stated reason reaches `E263` and `E266` and neither `E264` nor `E280`, so the order is restated per step from the code each step reads. FIX in step 4: `crypto-kernel.sh`'s trace mode prints its own binary line at `:385`, which the after-trace would have recorded as `bin/chirality-bin`; both lines now name the binary `bin/chirality` resolves |
| 3 | Plan sizing | each step is one commit and each step touching `lib/` or `prog/` carries the build rule against `docs/definitions/working-discipline.md:19-50`: `C1 == C2` at steps 1, 3 and 4, since none moves shipping bytes (step 3's identity is required to reproduce them, and a difference stops the step); step 2 outside the closure, promoting nothing; step 4's grade first agreeing at `G2 == G3`, since `G1` is emitted by the shipping generator; step 5 at `C2 == C3`, waiting on `records/author-calls.md:776`. FIX: step 3's parts sum to about 520, not 480 (the total stays about 3,400). FIX: step 2's blob check compared against step 0's blob, which step 1 already moved; it now compares the blob with and without the step's edits on one HEAD. The growth over the design's 2,500 is real: code about 1,800 against 1,650 (`step-key`, the forced files `alloc.chiral`, the overlays and the three strip seats, the computed displacements, `emit-opt-p`); gate about 1,600 against 850, the parts the design's §5h names and §6 left unsized (the check probe with its hand inputs 250, the image probe 60, the mutant allocators 120, the sentinel generator 120, the discipline root 40, the records 100). The checker sits at its budget, `place.chiral` 80 and `place-check.chiral` 380 |
| 4 | Gate soundness | O1 to O10 each have a named `PlWhy` arm and a checker mutant with a K row over a bad certificate (O1 `pw-read` and `pw-imm` MC2; O2 MC8; O3 MC1, MC9, and the sequences MC3, MC19, MC21, MC11; O4 and O5 MC3, MC4; O7 MC5, MC11; O8 MC10; O10 MC17), O6 and O9 refusing nothing by the design. FIX: the label's path had no row at the seat where L leaves `NFn` for the label map in `emit-elf-m`, so a map built empty would have passed every row; K19 case h and MC22 added, and K19 now says what the gate tests today, a hand-set label in a fixture at each link. Phase 98 free: `run_phase` lines reach 100, and no SPEC, design or `.planning/` file but this element's and `E295`'s record of the claim names it. The trace before and after is a bench measurement outside the gate, recorded against 1,920; `sB` has no product and five arguments, so `E263`, `E264` and `E266` leave its 13,680 as it is; FIX: re-taken before step 4 if a promotion lands in between |
| 5 | Residue | every `E#` named is minted. Tier note, not a FLAG: step 0's lock bullet cites `.planning/DISPATCH-QUEUE.md`, which it names as agent-tier procedure with no human-tier home, as `E299`'s audited SPEC does |

**Prior art.** The simulation has no counterpart in FD-186's validators, which check
single moves after the allocator sequences each parallel move (FD-188); the moves an
encoding makes inside its own instruction are this element's obligation, as §2 says.
No further source was needed.

**Next:** step 1 builds once `E263` and `E266` read `built`; step 4 also waits on
`E280` and `E264`, step 5 on `records/author-calls.md:776`.
