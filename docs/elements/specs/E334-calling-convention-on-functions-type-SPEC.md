---
element: E334
slug: calling-convention-on-functions-type
title: **A calling convention on a function's type**
design: arcs/parts/lowering-and-emit-LE54.md
status: audited
updated: 2026-11-18
---

# E334 SPEC: **A calling convention on a function's type**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE54.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured at `HEAD` `ca703e48`, 2026-11-18. Paths are written as they stand, under
`lib/lowering/tal/`; §3 step 0 says how the plan reads once `E330` has moved them.
`records/author-calls.md:776` is ruled (a) for full scope, so every boundary kind the
design disposes (design §5.2) has a step below and a gate row in §4.

## 1. Deliverable

- **After this runs:** a lowered def's type, its erased form and the emit entry carry a
  convention kind (`cv-own`, `cv-known`, `cv-foreign abi`); the target states
  `conv-own`, `conv-linux-sys` and `conv-sysv-c` once each as records of argument and
  result locations, saved registers, kept registers and owed alignment; the call, return,
  parameter, tail-call, syscall and continuation-jump encoders read the callee's or the
  def's record from one image table, and chirality's own convention moves no byte; a
  whole-image judge refuses every boundary a record does not cover; `E301`'s checker
  reads the same table at each call, return and syscall and keeps each kept register
  untouched, so the check composes through calls with no fixpoint.
- **Chosen shape:** Shape B, the kind on the type and the registers in the target
  (design §5, `:284-292`), with the datum of §5.0, the obligations C1 to C7 of §5.1, the
  dispositions of §5.2 and the decisions of §5.3. Not re-argued here.
- **Non-goals:** which records `emitted-speed/X23` assigns and how it demotes a refused
  `cv-known` def (design §5.3 row 5); a secret across a call (row 6, `LE55`); a hand
  function declaring a convention of its own (row 7, `LE56`); the program's requirement
  at the entry (row 8, `LE58`); a source spelling for the kind (row 4); admitting any
  foreign callee (row 9). Continuations stay `E319`'s; this element makes their slot-path
  jump read the record.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/ssa.chiral:48` (`TalSig`) | a third field, the kind | 22 lines build or match `(talsig `: 13 under `lib/` (`compile-back.chiral:61`, `:68-70`, `:87`, `:146`; `upper/lower.chiral:298`, `:339`, `:371`; `erase.chiral:246`; `check.chiral:170`, `:356`; the declaration) and 9 under `prog/` (`e265-transparent.prog:127-133`, `e263-n-ary-return.prog:67`, `:86`) | agrees |
| `ssa.chiral:43` (`TFn`) and `erase.chiral:509-510` | `erase-fn` fills NFn's field "from the def's `TalSig`" (design §5.3 row 3) | `TFn` carries no `TalSig`; `erase-fn` receives a `TFn` alone (`erase.chiral:291`); the typed checker rebuilds a def's `TalSig` from its `TFn` (`check.chiral:351-356`); an outline's signature lives only in the lowering's state (`upper/lower.chiral:371`) and never reaches `lower-pool`'s `fnsigs` (`compile-back.chiral:259-275`), so a lookup by name misses every outline | constrains: `TFn` gains the kind beside its `params` and `rets`, set where a `TFn` is built (`upper/lower.chiral:387`, `:476`; `upper/optimize.chiral:266`) and copied where one is rebuilt (`optimize.chiral:146`, `:200`), and bound by every match (`compile-back.chiral:168`, `:210`, `:213`, `:331` among them). 35 lines name `(tfn `, 16 of them in the two fixtures (9 in `e265-transparent.prog`, 7 in `e263-n-ary-return.prog`); outside `lib/` and `prog/`, `tools/test/region-buffer.sh:134-135` quotes `fold`'s line as MB10's needle and `tools/test/tal-check.sh` builds `talsig` and `tfn` on 18 lines |
| `lib/typing/erased-nf.chiral:53` (`NFn`) | a field beside `E301`'s labelled set, 26 lines | the declaration, one constructor (`erase.chiral:506`), two matches (`reify.chiral:60`, `prog/e265-transparent.prog:76`) and 22 lines in `prog/e263-n-ary-return.prog`; `E301` step 4 appends `secret` to the same constructor (`docs/elements/specs/E301-rd-packed-SPEC.md:452`) | agrees; whichever of the two lands second appends after the other's field |
| the name `conv` | `Conv := (conv args rets saved kept align)` (design §5.0) | `lib/typing/kernel.chiral:452` declares `conv`, and one blob holds one def per name (`lib/module/resolve.chiral:57`, `:66`) | constrains: the record's constructor is `conv-rec`, and the field on `TalSig`, `TFn` and `NFn` is `callconv`. `ConvK`, `CLoc`, `cv-own`, `cv-known`, `cv-foreign`, `cl-reg`, `cl-stk`, `conv-own`, `conv-linux-sys`, `conv-sysv-c` are free under `lib/` (grep at `ca703e48`) |
| the records' lists | `args`, `rets : List CLoc`, with `conv-own` reading "`7 6 2 1 8 9`, then stack 0.." (design §5.0 table) and well-formedness requiring "stack words numbered from 0 without a gap" | a `List` is finite, and today's encoders take any count (`x64/mach.chiral:1661-1681`, `:1728-1740`, `:1811-1827`) | constrains: a target states each record as a template; `conv-at R np nr` in `conv.chiral` instantiates it at a label's counts, extending each list past its end with the next stack word; the table holds instantiated records, and well-formedness and the count check (J8) read those |
| `lib/lowering/mach/mach.chiral:34-35`, `:39-40` (`stp`, `lda`, `cal`, `ret`) | the encoders read the record | `cal` names its callee by label alone, `ret` knows nothing of its def, `stp` and `lda` take an argument position; the listing Mach prints that position (`lib/lowering/listing/mach.chiral:63`, `:65`), and Phase 61 pins its text through `prog/e259-region-buffer.prog:62` | constrains: `cal` and `ret` gain a `Conv` first argument; `stp` and `lda` take the position and its location both, so x64 encodes the location and the listing keeps printing the position |
| `lib/lowering/mach/emit-core.chiral:560-579`, `:592-609` | the table reaches the encoders | `emit-fn`, `emit-program` and `emit-with*` take no table; `emit` has three faces (`lib/lowering/x64/emit.chiral:8-15`) and three callers outside the compiler's emit entry (`compile-emit.chiral:457`; `prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`), and `emit-fn` one (`prog/e259-region-buffer.prog:62`) | constrains: the table threads through `emit-with*`, `emit-program`, `emit-fn`, `emit-code`, `emit-instr`; each caller passes one |
| the tail call (`emit-core.chiral:483-488`) | `x-tca` reads the record (catalog row) | `x-tca` (`x64/mach.chiral:1082`) tears the frame down and jumps; the arguments are placed before it by `emit-args-res` (`emit-core.chiral:194-205`), whose pass-through test compares argument indices (`:200`) | constrains: the record is read in `emit-args-res`, which places at the callee's locations and compares registers for the pass-through; `x-tca` keeps its bytes |
| `x64/mach.chiral:1515` (`arg-lo3`) | six positional statements (design §2 table) | a seventh: `arg-lo3` states the argument order again for `x-mov-rax-from-arg` (`:1535`), `x-mov-arg-arg` (`:1549`), `x-ldr` (`:1595`) and so for `binr`, `binir`, `fcpr`, `fcir` under `rd-param` | constrains: it becomes a read of `conv-own`'s argument registers. Residency is indexed by the def's own parameter position, and C6 keeps every def without a certificate at `cv-own` |
| `emit-core.chiral:454-475` (`tail-call-of`) | not named | demotes a tail call past six arguments, a positional statement of `conv-own`'s register count. `E266` removes `tail-call-of` and `regs-eq?` and puts the budget-free `tail-pair` in a new `lib/lowering/mach/tail-area.chiral`, with `tail-need` reading `nparams - 6` and `nres - 7` and `emit-instr`'s call arms passing `z`, the larger of `n - 6`, `k - 7` and `area-of` (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:120-133`, `:171-178`): three more positional statements of `conv-own`'s register counts | constrains: the judge reads the tail predicate that stands when step 3 lands (`tail-call-of` before `E266`, `tail-pair` after); steps 4 to 6 always follow `E266` (`E301` step 1 needs it), so step 4 makes `tail-need` and `z` read the stack-word counts of the record, and `tail-areas` takes the table |
| `x64/mach.chiral:794-841` (`x-sys`) and `lib/lowering/tal/target-linux.manifest` | `conv-linux-sys` "beside the registry rows", read by `x-sys` | the registry is `linux-syscalls` in `target-linux.manifest:20` (cat B, importing `sys-check` alone, `:9`); `x-sys` places the number by an immediate into `rax` (`:834-838`); `x64/mach.chiral` imports nothing under `lowering/tal` (`:13-21`) | constrains: `x64/mach.chiral` imports `lowering/tal/target-linux`, which reaches `sys-check`, `tal/ir` and `prelude` and closes no cycle; the syscall encoder takes the record as an argument, `x-sys-c`, so E2 can hand it a test record, and `x64`'s `sys` field is `(x-sys-c conv-linux-sys)` |
| `lib/lowering/compile-emit.chiral:438-457` (`emit-elf-m`) | the table built here, hand, link and conformer labels at `cv-own` by origin | `nfns` is in hand before `reify-all`; the image is `native-lib`, `link-lib`, `buf-lib`, the object and its `cross-entries` (`:441`); the conformer's labels exist only as `a-label` items inside `x-fin` (`x64/mach.chiral:550`) | constrains: the conformer's rows are read off `mach-fin`'s labels, so no second list of them exists; data labels there get rows no call can use, as `ret-arity.chiral:11-13` (rule 3) already treats every label outside the image |
| `lib/lowering/tal/ret-arity.chiral:43-48` (`image-arities`) | C7 joins a row's result count to `E263`'s arity | exported for `E266` already (`:16-17`) | agrees: the table's instantiation and J8 read it |
| C6's lowered half, under `rd-packed` | "a judge checks C4 to C7 on every def" before emission (design §5.1) | acceptance of a certificate is decided per def inside `E301`'s `emit-packed`, during emission (`E301 SPEC:429-450`) | constrains: the judge holds C6 for hand, link and conformer labels always and for lowered defs under a discipline other than `rd-packed`; under `rd-packed`, `emit-packed`'s fallback arm holds it for each def whose certificate is refused or declined |
| C6's soundness argument (design `:363-369`) | a slot-emitted caller of a `cv-known` callee is sound because the encoder places at the callee's record and the caller keeps nothing in a register across the call | a def without a certificate is `cv-own` and so owes its caller `rbx`, `r12` to `r15` unchanged (`conv-own.saved`); slot code never saves them, and a `cv-known` record that saves fewer lets the callee overwrite one. C1 and C2 catch this for a certified caller; nothing does for a slot caller | constrains: the judge gains J10, the saved half of C4 applied to every call from a def without a certificate. A revisit owed on the design, §5; the design's shape stands and no author call is open |
| `place.chiral` (`E301`, absent at HEAD) | its convention data replaced by reads of `conv-own` (design §5.0) | `E301` step 1 writes it, with the argument, result and callee-saved lists and the universe `0` to `15` less `4` and `5` (`E301 SPEC:281-285`) | constrains: the replacement waits for `E301` step 1; the universe moves with the records, since `conv-wf` reads it and a second copy would be the defect this element closes |
| `E319`'s slot-path jump (absent; `docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:200-210`) | it reads `conv-own.args`; whichever builds second carries it (design §5.3 row 10) | `ti-jump` is `emit-args-res` over its sources, `stp k p_k` per parameter and `jmp`, halting past six parameters (`:205-210`) | agrees: step 6, conditional on order |
| `x64/mach.chiral:550-570` (`arena-grow`), `:572-588` (`nb-heap-allocated`) | fixed bytes at `conv-own`'s positions; a leaf clobbering `rax` and `rsi` | `push rcx rsi rdi rdx r8 r9 r10 r11`, `rdi` heapbase, `rsi` heapreserve, `rdx` used, `rcx` the heapend address, `call nb-arena-grow`; `nb-heap-allocated` loads `rsi` and `rax` and subtracts | agrees: row A0 reads both against the record |
| `lib/lowering/tal/sys.chiral` `nb-signal-t` (`nb-signal`), `target-linux.manifest` | no handler entered: `sa_flags` stays zero (design §5.2) | one `nb-cell-put-i64` at offset 0 of a zeroed 152-byte cell, then `ti-sys 8 13`; the registry holds no `clone` (56), `clone3` (435) or `rt_sigreturn` (15) row | agrees: row K1 makes it checked |

- **Constraints carried into §3:** `TFn` carries the kind (step 2); the constructor is
  `conv-rec` and the type field `callconv` (steps 1, 2); templates instantiated by `conv-at`
  (step 1); `cal`, `ret`, `stp`, `lda` retyped and the table threaded (step 4);
  `emit-args-res` reads the callee's record and `arg-lo3` reads `conv-own` (step 4);
  `x64/mach.chiral` imports `target-linux` and the syscall encoder is `x-sys-c` (step 4);
  conformer rows read off `mach-fin` (step 3); C6's packed leg and J10's in
  `emit-packed` (step 5); J10 in the judge (step 3); the universe in the target (step 1);
  the judge on whichever tail predicate stands (step 3); `tail-need` and `z` on the
  record (step 4); MB10's and MN1 to MN3, MN11's needles re-taken (steps 2, 4).
- **Refusals:** none. Every target admits Shape B.

### Prior art

- **One record per convention, stated once.** LLVM states each convention as one
  TableGen record: `CC_X86_64_C` (LLVMX86CCTD:533) with its integer argument registers
  (LLVMX86CCTD:573), `RetCC_X86_64_C` (LLVMX86CCTD:372), and its preserved set as one
  callee-saved list, `CSR_64` (LLVMX86CCTD:1142), beside `CSR_64_RT_MostRegs` for
  `preserve_most` (LLVMX86CCTD:1171-1172; LLVMX86REGINFO:312-314; ⚑ *FD-213: this read
  `CSR_64_MostRegs` at :1183, which is `coldcc`'s list and differs in R11 and XMM0-15*). FD-189 pins it and reads the clobber set as that
  list's complement, which is how `conv-clobbers` computes the `cal` and `sys` rows here.
  The reading of one record by both call lowering and formal-argument lowering lives in
  LLVM's `X86ISelLoweringCall.cpp` (LLVMX86CALL at `llvmorg-19.1.0`, :1698 and :2034, both
  reading `CC_X86`; ⚑ *FD-213: this read "which no pin holds; owed"*).
- **The call boundary in a checker.** CompCert asserts `no_caller_saves` across a call
  (COMPCERTALLOC:1083) and regalloc2 drops each clobber in its walk (RA2CHECKER:619), both
  under FD-202 §2; C1's drop of every register outside `Rg.saved ∪ Rg.kept` is that
  assertion with the set read from the callee's record.
- **Queries that matched nothing:** `grep -n 'loc_arguments' records/findings.md`
  returns 0, and `grep -n 'LowerCall\|LowerFormal\|CCState\|AnalyzeCallOperands' records/findings.md`
  returns 0 (re-run at `bdee2ead`). A
  validator checking a set the callee never touches came back empty in the design
  (§2, prior art) and is not re-run.

## 3. Change plan (ordered, commit-sized)

**The build rule** ([[working-discipline]], `docs/definitions/working-discipline.md:19-50`).
Every step touching `lib/` or `prog/` builds `C1` from the step's blob with
`bin/chirality-bin`, `C2` from `C1`, a non-empty check before each `cmp`,
`(ulimit -s unlimited; …)` on every build, a stop at `C4`, and a promotion under the
lock. **Every step expects `C1 == C2`**, steps 4 and 6 included: under `conv-own` the
record-reading encoders emit today's bytes (design §5.3 row 11), so `C1` emitted by the
old generator and `C2` by the new one agree. A `C1 != C2` at step 4 or 6 is a moved byte:
row A1p names the encoder, and the step stops for repair with no third generation.
Compiles run under `tools/contain/contain.sh`, one at a time; the full suite runs there
with the time cap the promotion lock's latest note states. Each step lands as one commit
pathspecced to its files.

Sizes are lines added or changed. The total is about 1,365 against the design's 850
(600 code, 250 gate): the growth is `TFn`'s carriage (about 40), row J10 and its packed
leg (about 40), rows A0, A1p and K1 (about 160), the allocator's reading of the table
(about 30), the table threaded through `emit-core` and its four outside callers
(about 60), and the SPEC audit's additions (about 55: `E266`'s counts on the record, the
re-taken needles, row P8, A1p's continuation leg), each forced in §2.

### Step 0: preconditions (no commit)

- **Order against `E330`.** Design §5.3 row 10 and §6 order this element after `E330`,
  which `git mv`s `lib/lowering/tal/` to `lib/lowering/lower/` (its step 3) and renames
  the level's stems (its step 5: `TalSig` to `LowerSig`, `talsig` to `lowersig`, `TalTy`
  to `LowerTy`, `tal-eval` to `lower-eval`) and `lower-pool`, `lower-defs` to
  `lowering-pool`, `lowering-defs` (its step 4)
  (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:376-432`). `E330`'s
  promotions (P1 to P5, or P1, P2 and one shared, `E330 SPEC:534-535`) serialize with every
  other lane's under the promotion lock. Read after `E330`, every
  path below under `lib/lowering/tal/` sits under `lib/lowering/lower/` with its basename
  unchanged (`ssa`, `ir`, `erase`, `check`, `eval`, `reify`, `ret-arity`, `sys-check`,
  `sys`, `target-linux.manifest`), and every `talsig`, `TalSig`, `TalTy` reads
  `lowersig`, `LowerSig`, `LowerTy`. `E330`'s step 3 sweeps path citations in pre-build
  SPECs; if it reached this file, the paths already read so. The new files this element
  writes sit under `lib/lowering/mach/` and `lib/lowering/x64/`, which `E330` does not
  move. No step starts before `E330`'s last promotion lands.
- **Order against `E301`** (`emitted-speed/X19`, 294b32ac's lane, specced and audited,
  unbuilt; itself after `E263`, built, and `E266`, specced). What this element needs from
  it, by step:
  - step 4: `place.chiral`'s convention data and the machine-register clobber table
    (`E301` step 1, `E301 SPEC:281-285`, `:303-310`), the `Loc`-typed Mach fields and the
    register-generic load and store leaf (`E301` step 3, `:379-392`);
  - step 5: `place-check` (`E301` step 1, `:286-302`), `place-alloc` (step 2) and
    `emit-packed` with its fallback arm (step 4, `:429-450`).
  Steps 1 to 3 read none of these. Design row 10's stated reason, "`E301` retypes the
  same Mach fields and owns the checker this row extends", reaches steps 4 and 5 alone, so
  steps 1 to 3 may land before `E301`; a step that does departs from row 10's letter where
  its reason does not reach, and its commit says so, the precedent `E301`'s own step 0
  set (`E301 SPEC:207-209`). Steps 1 to 3 touch no Mach field and no encoder, which is
  all `E301` step 3 retypes; they share files with `E301` step 4 (`E301 SPEC:421-427`):
  `ssa.chiral`, `check.chiral`, `upper/lower.chiral` and `upper/optimize.chiral` at other
  hunks, `compile-emit.chiral`'s `emit-elf-m` at adjacent ones, and four lines in common,
  where both append a field to `NFn`: its declaration (`erased-nf.chiral:53`), its one
  constructor in `erase-fn-code` (`erase.chiral:506`), and the matches at
  `reify.chiral:60` and `prog/e265-transparent.prog:76`, with `prog/e263-n-ary-return.prog`'s
  22. Whichever lands second appends its field after the other's and re-takes those lines.
  Step 4 waits for `E301` step 3, and steps 5 and 6 for `E301` step 4. Step 4 may land
  before `E301` step 4; both edit `x64/emit.chiral`'s faces and `emit-elf-m`, and
  `emit-packed` calls the `emit-core` faces step 4 retypes, so whichever lands second
  threads the table through `emit-packed` and `emit-opt-p`. If step 1 lands before `E301` step 1, `E301`'s
  `place.chiral` can read `conv-own` and `x64-univ` from its first commit, and step 4's
  replacement of its data is void; that is 294b32ac's call, offered in the step-1 commit
  message, and this run edits no `E301` file.
- **Order against `E319`** (`LE52`, specced, unbuilt). Either order (design row 10).
  Step 6 runs here only if `E319`'s steps 4 and 6 have landed when this element reaches
  it; otherwise `E319`'s run carries step 6's content and step 6 is void here. Step 3's
  judge walks `TCode` with no `_` arm, and `E319` step 1 adds `TCode` forms
  (`E319 SPEC:163-177`): if `E319` step 1 lands first, step 3's walk recurses into each
  continuation's scope and body for calls and tail calls and reads `ti-jump` as naming no
  callee; otherwise `E319` step 1's census (`((ti-tcase`, `E319 SPEC:151-156`) finds the
  judge's walk and adds that arm.
- **Order against `E266`.** `E301` needs `E266` built, so steps 4 to 6 inherit it.
  Step 3 may land before `E266`: J6's area clause then reads an area of zero, which
  `tail-call-of`'s six-argument bound already gives every tail call under `cv-own`, and the
  judge imports `emit-core` for `tail-call-of`. `E266` step 2 removes `tail-call-of`
  (`E266 SPEC:171-172`), and its search for callers of what it re-signs (`:197-202`) finds
  `conv-judge.chiral`, which it repoints to `tail-pair` in `lowering/mach/tail-area` and to
  `area-of`. If `E266` lands first, step 3 imports `lowering/mach/tail-area` for both and
  never imports `emit-core`.
- **The lock** is agent-tier procedure with no human-tier home, as `E301`'s SPEC records
  (`E301 SPEC:210-212`). Before each promoting step, wait for any live `LOCK bin/chirality-bin`
  in `.planning/DISPATCH-QUEUE.md` to release, append the `LOCK` line naming this element
  and step, and after the landing commit the `RELEASE` line with commit, binary sha8 and
  size. One lock per step; one lib-touching build in flight across all lanes.
- **A worktree of HEAD**, outside the shared tree; no other session's hunk staged.
- **The base is its own fixpoint** in the worktree, `C0` from the base blob equal to
  `bin/chirality-bin` after a non-empty check, or stop.
- **Every cited line re-taken.** `E330`, `E301`, `E266`, `E319` and other lanes' landings
  move `emit-core.chiral`, both Machs, `compile-emit.chiral`, `ssa.chiral`, `erase.chiral`
  and `erased-nf.chiral`. Re-grep `(talsig ` (or `(lowersig `), `(tfn `, `(n-fn `,
  `(mach ` and every Mach field's call sites, `arg-modrm`, `arg-rex`, `arg-lo3`,
  `res-argreg`, `sys-modrm`, `sys-rex`, `clb-all`, `stk-arg-disp`; re-grep `lib/` and
  `prog/` for the names §2 found free. Write the moved lines into the step-1 commit.
- **Phase 129** re-grepped across `tools/test/run-tests.sh`, `docs/elements/specs/`,
  `docs/arcs/parts/` and `.planning/` (the highest claimed at `ca703e48` is 128); take
  the next free number if it went, and say so in the commit.
- **The baseline, re-taken at each step's base.** Steps 1 to 3 may land long before step
  4, and between them `E266` step 2 re-records `corpus.tsv` and moves every image's stub
  (`E266 SPEC:188-204`) and `E301` step 5 moves every image, so no step compares against
  another step's base. Before each step: one suite run in the worktree, its totals line
  saved, and Phases 58, 61, 65 and 90 read into the gate-check baseline;
  `tools/test/samples/e39/corpus.tsv` as committed at that base is the record Phase 58
  compares. At audit time the shared tree's uncommitted `run-tests.sh` drops the Phase 65
  and 90 lines; if either has left the suite at a step's base, that step runs
  `tools/test/n-ary-return.sh` or `tools/test/transparent.sh` directly and saves its line.

### Step 1: the datum, the records, the well-formedness judge

- **Target:** new `lib/lowering/mach/conv.chiral`; new `lib/lowering/x64/conv.chiral`;
  `lib/lowering/tal/target-linux.manifest`; new `prog/gate-conv.chiral`, new
  `tools/test/conv.sh`, new `tools/test/samples/e334/conv-probe.prog`;
  `tools/test/run-tests.sh` (one `run_phase 129` line, its hunk staged alone).
- **Change:**
  - `conv.chiral`, a leaf importing `prelude/prelude`, `prelude/list` (`length`,
    `list.chiral:15`), `prelude/map` and `prelude/string` (`str-cmp`, `string.chiral:91`,
    the comparator `image-arities` uses):
    `CLoc := (cl-reg (r I64)) | (cl-stk (k I64))`;
    `Conv := (conv-rec (args (List CLoc)) (rets (List CLoc)) (saved (List I64)) (kept (List I64)) (align I64))`,
    `align` 0 where nothing is owed; `ConvK := (cv-own) | (cv-known) | (cv-foreign (abi Str))`;
    `CvRow := (cv-row (kind ConvK) (rec Conv))` and `CvTab := (cv-tab (rows (Map Str CvRow)))`,
    a one-constructor data as `SysReg` is (`sys-check.chiral:18`), since the language
    declares no type synonym, with `cvtab-row : CvTab -> Str -> (Maybe CvRow)`. `conv-at : Conv -> I64 -> I64 -> Conv`
    instantiates a template at `np` arguments and `nr` results: the first `np` (`nr`)
    locations of the list, a location past its end the stack word after the last one the
    list holds. `conv-wf : (List I64) -> Conv -> (Maybe Str)`, the universe first: argument
    locations pairwise distinct, result locations pairwise distinct, each list's stack words
    `0..n-1` with no gap, every register in the universe, `saved`, `kept` and the result
    registers pairwise disjoint, `align` 0 or a power of two; a refusal names the clause
    and the register or word. `conv-clobbers : (List I64) -> Conv -> (List I64)`, the
    universe less `saved` and `kept`, with every argument and result register added.
    Accessors `conv-args`, `conv-rets`, `conv-saved`, `conv-kept`, `conv-align` (free under
    `lib/`, `prog/` and `tools/test/` at `bdee2ead`, beside `kernel.chiral`'s `conv`,
    `conv-struct` and `conv-neut`) and a one-line text per `ConvK` for refusals.
  - `x64/conv.chiral`, importing `conv.chiral`: `x64-univ`, `0` to `15` less `4` and `5`
    (`E301`'s O7); `conv-own`, args `cl-reg 7 6 2 1 8 9`, rets `cl-reg 0 2 7 6 1 8 9`,
    saved `3 12 13 14 15`, kept none, align 0; `conv-sysv-c`, args `cl-reg 7 6 2 1 8 9`,
    rets `cl-reg 0 2`, saved `3 12 13 14 15`, kept none, align 16, with a comment block
    listing the obligations no list states (`DF` clear at entry and return, MXCSR and x87
    control words preserved, the vector count in `rax` for variable arguments, the red
    zone, results past two returned through memory, the residue of 8 under `arena-grow`),
    each cited to PSABILEVELS as design §2 and §5.0 cite them; `x64-abi : Str -> (Maybe Conv)`,
    `"sysv"` to `conv-sysv-c` and nothing else.
  - `target-linux.manifest`: imports `lowering/mach/conv` beside `sys-check` (`:9`) and
    states `conv-linux-sys` after `linux-syscalls`: args `cl-reg 0` (the number) then
    `cl-reg 7 6 2 10 8 9`, rets `cl-reg 0`, saved none, kept every register of the x64
    universe but `0 1 11`, align 0, cited to FD-190 and to `x64/mach.chiral:780-806` as
    it stands. The header's "ZERO Linux numbers" sentence (`:1-8`) is about `sys-check`
    and stays true.
  - The gate's first rows (§4): A0 and J7. The front end in `E263`'s pattern
    (`prog/e263-n-ary-return.prog:1-21`): `conv-probe.prog` imports what it measures,
    judges nothing, prints `<id> <result>` lines; `gate-conv.chiral` holds the expected
    lines; `conv.sh` resolves the probe through `tools/test/judge.sh`'s `judge_blob` over
    `lib/` and over one scratch `lib/` per mutant, built with `judge_build`.
- **Size:** about 260: `conv.chiral` 95, `x64/conv.chiral` 45, the manifest 15; the
  probe 50, the judge 35, the front end 20. M.
- **Build:** `target-linux.manifest` is in the compiler's closure
  (`sys-linkage.chiral:23`), so the blob changes; nothing reads the new defs at emit, so
  `C1 == C2`. Phase 129 green with A0 and J7 on their mutants; the suite against step 0's
  baseline.

### Step 2: the kind on the type, carried to the emit entry

- **Target:** `lib/lowering/tal/ssa.chiral` (`:15`, `:43`, `:48`);
  `lib/typing/erased-nf.chiral:53`; `lib/lowering/compile-back.chiral:61`, `:68-70`,
  `:87`, `:146`; `lib/lowering/upper/lower.chiral:298`, `:339`, `:371`, `:387`, `:476`;
  `lib/lowering/upper/optimize.chiral:146`, `:200`, `:260-266`;
  `lib/lowering/tal/erase.chiral:246`, `:503-510`; `lib/lowering/tal/check.chiral:170`,
  `:347`, `:355-356`; `lib/lowering/tal/eval.chiral:77`, `:148`;
  `lib/lowering/tal/reify.chiral:60`; `lib/lowering/compile-back.chiral:168`, `:210`,
  `:213`, `:331` (the `tfn` matches); `prog/e263-n-ary-return.prog`,
  `prog/e265-transparent.prog`, `prog/optimizer-census.prog:80`, `:125`,
  `prog/e259-region-buffer.prog:134`; `tools/test/region-buffer.sh:134-135`;
  `tools/test/tal-check.sh` (18 lines; outside the suite, `run-tests.sh:366`, and named
  `lower-check.sh` once `E330` step 5 lands).
- **Change:**
  - `ssa.chiral` imports `lowering/mach/conv` beside `slot-width` (`:15`). `TalSig`
    becomes `(talsig args rets (callconv ConvK))`; `TFn` gains `(callconv ConvK)` after
    `rets`. `NFn` gains `(callconv ConvK)` as its last field; `erased-nf.chiral` imports
    `conv.chiral`.
  - Every signature the compiler builds is `cv-own`: `def-sigs` (`compile-back.chiral:87`),
    `prim-table` (`:61`, `:68-70`), `nprim->ts` (`:146`), the outline's signature
    (`upper/lower.chiral:371`), each because the def is lowered by chirality or is a hand
    routine (design §5.2 rows 1 and 6). `compile-fn` (`upper/lower.chiral:476`) builds its
    `TFn` with the kind of its own signature, read from `ce-fns` by `sig-assoc`, where
    `def-sigs` placed every `NDef`; `build-outline` (`:387`) with its outline's kind;
    `fold` and `dead` copy it; `#spec` (`optimize.chiral:266`) takes `cv-own`, a def the
    lowering creates (design §5.2 row 1).
  - `erase-fn-code` (`erase.chiral:503-506`) takes the kind and writes it into the
    `n-fn`; `erase-fn` (`:509-510`) reads it off the `TFn`. `prog-fns`
    (`check.chiral:355-356`) rebuilds the `TalSig` with the `TFn`'s kind. The matches at
    `upper/lower.chiral:298`, `:339`, `erase.chiral:246`, `check.chiral:170`, `:347`,
    `eval.chiral:77`, `:148`, `reify.chiral:60`, `compile-back.chiral:168`, `:210`, `:213`,
    `:331` bind the new field and ignore it.
  - The fixtures and `tal-check.sh`'s program construct with `(cv-own)` and bind the field
    in matches.
  - `region-buffer.sh`: MB10's `FOLD` and `FOLD_MB10` needles (`:134-135`) quote `fold`'s
    whole line, which this step changes; both are re-taken against the new line, so the
    edit still matches once and MB10's red set is unchanged.
- **Size:** about 130, mechanical but for `compile-fn`'s lookup (5) and `#spec` (1). M.
- **Build:** no emitter reads the field, so `C1 == C2`. Phase 61 (`E259`, MB10 on its
  re-taken needle), Phase 65 (`E263`), Phase 90 (`E265`) and every phase naming the four
  fixtures green; `tal-check.sh` run directly against its base output; the suite.

### Step 3: the image table and the whole-image judge

- **Target:** new `lib/lowering/mach/conv-judge.chiral`;
  `lib/lowering/compile-emit.chiral` (imports, `emit-elf-m` `:438-457`);
  `docs/definitions/lower.md` (written by `E330` step 1); the probe, the judge, the front
  end, the hand-built images under `tools/test/samples/e334/`.
- **Change:**
  - `conv-judge.chiral`, importing `conv.chiral`, `lowering/tal/ir`,
    `lowering/tal/ret-arity` (for `image-arities`) and the emitter's own tail predicate, so
    the judge decides a tail call as the emitter does: `lowering/mach/emit-core` for
    `tail-call-of` before `E266`, `lowering/mach/tail-area` for `tail-pair` and `area-of`
    after it (step 0):
    - `conv-table : (List (Pair Str ConvK)) -> (List (Pair Str Conv)) -> Conv -> (-> Str (Maybe Conv)) -> (List TIFn) -> (List Str) -> CvTab`,
      the arguments the lowered labels and their kinds (from the `NFn`s), the records
      stated for `cv-known` labels (`X23`'s, nil today), the target's own template, the
      target's ABI lookup (`x64-abi`, passed in so the judge under `lowering/mach/` imports
      no target file), the image, and the conformer's labels. A lowered label takes its
      kind; every other image label and every conformer label takes `cv-own`. A row's
      record is the template its kind resolves to (`cv-own` the own template, `cv-known`
      the stated record, `cv-foreign` the ABI lookup's record, a missing one leaving no row)
      instantiated by `conv-at` at the label's `nparams` and its `image-arities` count, a
      conformer label at one result (`ret-arity.chiral:11-13`) and at the largest argument
      count any call in the image passes it.
    - `conv-offender : CvTab -> (List I64) -> Bool -> (List TIFn) -> (List Str) -> (List Str) -> Str -> (Maybe Str)`,
      the arguments the table, the universe, whether the discipline is `rd-packed`, the
      image, the lowered labels, the conformer labels and the entry. One walk over every
      `TIFn`, reading callees through `ti-callee` alone (`ir.chiral:57-60`), so a new call
      form is read there first and the judge holds no `_` arm of its own. Clauses J1 to J6
      and J8 to J10 of §4, each a named refusal with its text in `ret-arity`'s pattern
      (`:50-59`); J7 by `conv-wf` over every row.
    - `fin-labels : (List Asm) -> (List Str)`, the `a-label` items of an `Asm` list.
  - `compile-emit.chiral`: `emit-elf-m` builds the table from `nfns` (each `n-fn`'s name
    and kind), `conv-own`, `x64-abi`, `image` and `(fin-labels (mach-fin x64))`, and calls
    `conv-offender` right after `arity-offender` (`:454`), turning a refusal into
    `elf-err "E334 convention REFUSED emit: " …`. The packed flag is `false` until `E301`
    step 4 gives `emit-elf-m` a discipline, and step 5 here passes it.
  - `docs/definitions/lower.md` gains the function grain's paragraph: the kind on
    `LowerSig`, the records in the target, the table, the judge, the checker's reading,
    cited to this design (design §6, Order).
  - Rows J1 to J6, J8 to J10 and K1 (§4).
- **Size:** about 300: the judge 150, `compile-emit` 20, the definition 15; the probe 50,
  the hand-built images 40, the judge's rows 25. M.
- **Build:** the compiler's own image holds `cv-own` rows only and passes the judge, so
  `C1 == C2`; Phase 129 green with every row's mutant on its predicted set; the suite.

### Step 4: the encoders read the record (after `E301` step 3)

- **Target:** `lib/lowering/mach/mach.chiral` (`stp`, `lda`, `cal`, `ret` at `:34-35`,
  `:39-40`, `clb`'s comment `:62`); `lib/lowering/x64/mach.chiral` (imports `:13-21`;
  `arg-modrm`, `arg-rex` `:124-147`; `stk-arg-disp` `:101`; `sys-rex`, `sys-modrm`,
  `x-load-sysarg`, `x-sysargs`, `x-sys` `:794-841`; the clobber table `:1442-1500`;
  `arg-lo3` and its readers `:1515-1610`; `x-cal-regs` to `x-ret` `:1643-1869`; the `x64`
  record `:1871-1959`); `lib/lowering/listing/mach.chiral`;
  `lib/lowering/mach/emit-core.chiral` (`res-kill-args` `:96`, `emit-instr` `:159-192`,
  `emit-args-res` `:194-205`, `emit-code`'s return and tail
  sites `:480-488`, `:529`, `store-params` `:554-558`, `emit-fn` to `emit-with-param`
  `:560-609`); `E266`'s `lib/lowering/mach/tail-area.chiral` (`tail-need`, `tail-areas`)
  and `emit-instr`'s `z`; `lib/lowering/x64/emit.chiral:8-15`; `E301`'s
  `lib/lowering/mach/place.chiral`; `compile-emit.chiral:457`;
  `prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`,
  `prog/e259-region-buffer.prog:62`; `tools/test/n-ary-return.sh:121-133` (MN1, MN2, MN3,
  MN11's needles); `tools/bench/crypto-kernel.sh:274` (`PEEPN`, a needle on `emit`'s
  body); the gate. Every line here is re-taken at step 0 over the fields `E301` step 3
  retyped to `Loc` and the code `E266` landed.
- **Change:**
  - `mach.chiral` imports `conv.chiral`. `cal` takes the callee's `Conv` first, `ret` the
    def's; `stp` and `lda` take the position, its `CLoc` and the operand. `clb`'s comment
    says the `cal` and `sys` rows are computed from records.
  - `x64/mach.chiral` imports `lowering/x64/conv` and `lowering/tal/target-linux`. A
    register `r` is encoded by its low three bits and `REX.R`/`REX.B` for `r >= 8`, through
    `E301`'s register-generic leaf. `x-cal-regs`, `x-cal-stack`, `x-cal1`, `x-caln`,
    `x-caln-regs`, `x-caln-zone`, `x-cal` read argument k at `R.args[k]` and result k at
    `R.rets[k]`, the outgoing area the larger of the stack argument words and the stack
    result words; `x-retn-zone`, `x-retn-regs`, `x-ret` read the def's `rets`; `stp` places
    from a `cl-reg` by a register store and from a `cl-stk j` through `stk-arg-disp (j + 6)`,
    `lda` the reverse into the outgoing area. `res-argreg`, `arg-modrm`, `arg-rex` go, their
    content now in `conv-own`. `arg-lo3` becomes the low bits of `conv-own.args[i]`'s
    register. `x-sys-c : Conv -> I64 -> I64 -> (List I64) -> (List Asm)` loads argument k
    into `R.args[k + 1]`'s register, the number by an immediate into `R.args[0]`'s, issues
    `syscall` and stores from `R.rets[0]`, halting by name on a `cl-stk` location; `sys-rex`,
    `sys-modrm`, `x-load-sysarg`, `x-sysargs` go; the `x64` record's `sys` field is
    `(x-sys-c conv-linux-sys)`. `x64-clobbers`' `cal` row is `(conv-clobbers x64-univ conv-own)`
    and its `sys` row `(conv-clobbers x64-univ conv-linux-sys)`, which compute `E301`'s
    predicted `{0 1 2 6 7 8 9 10 11}` for both (`E301 SPEC:305-306`), so its row T and M3
    rows hold unchanged.
  - `listing/mach.chiral`: the new arguments taken and ignored; every printed line as
    today, so Phase 61's pins hold.
  - `emit-core.chiral` imports `conv.chiral`. `emit-with`, `emit-with-peep`,
    `emit-with-param`, `emit-program`, `emit-fn`, `emit-code` and `emit-instr` take the
    `CvTab`. `emit-fn` reads its own row: `store-params` places parameter k from
    `R.args[k]`, and every `mach-ret` site (`:480`, `:481`, `:529`) passes `R`. `emit-instr`'s
    `ti-call` and `ti-calln` arms pass the callee's row to `cal`. `emit-args-res` places
    tail-call argument k at the callee's `R.args[k]` and takes the pass-through when the
    resident register equals that location's register. `E266`'s positional counts read the
    record: `emit-instr`'s `z` becomes the larger of the callee row's stack argument words,
    its stack result words and `area-of`, and `tail-need` the larger of the def's own row's
    two stack-word counts; `tail-areas` takes the `CvTab` (`emit-with*`, `emit-elf-m` and
    `emit-packed` hold it). Under `conv-own` these are today's `n - 6`, `k - 7`,
    `nparams - 6` and `nres - 7`, so no byte moves. A label with no row
    halts by name (`"E334: no convention row for <label>"`); the judge refuses it first on
    every compile. `res-kill-args` keeps reading `place.chiral`'s argument list, as `E301`
    step 1 has it, which this step makes a read of `conv-own`, so `emit-core` imports no
    target file; under `rd-param` the residency holds only `conv-own`
    argument registers, every one of which the `cal` row kills, so a `cv-known` callee
    leaves no residency stale.
  - `x64/emit.chiral`'s three faces take the table. `compile-emit.chiral:457` passes the
    step-3 table; `zero-subject.chiral:99` and `e273-i64str-subject.chiral:52` build theirs
    with `conv-table nil nil conv-own x64-abi image (fin-labels (mach-fin x64))`;
    `e259-region-buffer.prog:62` passes a one-row table for its def.
  - `place.chiral`: its argument, result and callee-saved lists and its universe become
    reads of `conv-own` and `x64-univ` (design §5.0, one statement); `place.chiral` imports
    `lowering/x64/conv`. `E301` writes `place.chiral` importing `prelude/prelude` and
    `lowering/tal/ir` alone with x86 numbers stated inline (`E301 SPEC:273`, `:281-285`),
    so the import moves an existing target dependence into one file and adds none.
  - The needles. Phase 65's MN1 and MN11 quote `(x-load-arg (res-argreg k) r)`, MN2
    `x-caln`'s zone pop and MN3 `x-retn-zone`'s `(+ 16 (* 8 (- k 7)))`
    (`tools/test/n-ary-return.sh:121-133`, as `E301` step 3 leaves them); each is re-taken
    against the record-reading encoder so it matches once, with its replacement and its
    red set (`prog/gate-n-ary-return.chiral:53-63`) unchanged. Every other needle under
    `tools/test/` over `x64/mach.chiral`, `emit-core.chiral`, `mach.chiral`,
    `listing/mach.chiral` and `tail-area.chiral` is re-grepped at the step's base (`E301`'s
    and `E266`'s rows among them) and re-taken the same way. `crypto-kernel.sh:274`'s
    `PEEPN` takes `emit`'s new body.
  - If `E319` step 4 has landed: step 6's encoder half lands here instead.
  - The gate: A1p, E1, E2 (§4). A0's encoder legs retire with the encoders they read; its
    `arena-grow` and `nb-heap-allocated` legs stay.
- **Size:** about 400: `x64/mach.chiral` 150 net (about 90 removed), `emit-core` 60,
  `tail-area` 10, `mach.chiral` 10, listing 15, `x64/emit` 10, `place.chiral` 10, the four
  callers 15, the needles 10; the gate 110. L.
- **Build:** `C1 == C2` expected and required, as the preamble states; A1: Phase 58 green
  with `corpus.tsv` untouched by the step; Phase 61 and every `E263`, `E266` and `E301`
  row green with no expected value moved, needles re-taken as above; the suite against
  this step's base.

### Step 5: the checker and the packed walker read the table (after `E301` step 4)

- **Target:** `E301`'s `lib/lowering/mach/place-check.chiral`,
  `lib/lowering/mach/place-alloc.chiral`, `lib/lowering/mach/emit-packed.chiral`;
  `compile-emit.chiral` (the packed flag to `conv-offender`); `E301`'s probe and judge for
  the P rows; the gate.
- **Change:**
  - `place-check : Mach -> CvTab -> TIFn -> (List I64) -> I64 -> Cert -> PcR`, the table
    added after the Mach. In the boundary sequences `E301` simulates (`E301 SPEC:293-295`):
    at `cal` and `caln`, C1: argument k at the callee's `R.args[k]` after the step's `pre`,
    result k landing at `R.rets[k]`, and the map dropping every register outside
    `R.saved ∪ R.kept`; at `ret`, `retn` and the lookup-table return, C2: result k at the
    def's `R.rets[k]` and every `r` in `R.saved` holding `-1 - r`; at a tail call, C1's
    argument half against the callee's row; at `sys`, the drop by
    `conv-clobbers x64-univ conv-linux-sys`. C3 for every `r` in the def's `kept`: no step
    writes `r` (a `dsts` entry, a `pre` target, a key whose clobber set holds it), no move
    names `-1 - r`, the callee's `kept` covers it at every call and tail call, and
    `conv-linux-sys.kept` at every `ti-sys`. Each failure a named arm: `pw-conv-arg`,
    `pw-conv-ret`, `pw-kept-write`, `pw-kept-move`, `pw-kept-cover`, added to `PlWhy`;
    C1's drop reuses `pw-own` and C2's saved half `pw-csv`. With every row `cv-own`, C1's
    drop is `E301`'s `cal` set and every `E301` row holds unchanged.
  - `place-alloc` places each call's arguments and results at the callee's row and each
    return at the def's, so a `cv-known` callee's certificate can be accepted; graded only
    through the checker, its `A2` counts unchanged under `cv-own`.
  - `emit-packed` passes the table to the allocator and the checker. Its fallback arm, for
    a def whose certificate is declined or refused, refuses (`pk-refuse`) a def whose kind
    is other than `cv-own` (C6's packed leg) and a def that calls a label whose record saves
    and keeps less than `conv-own.saved` (J10's packed leg), before emitting it under
    `rd-param`. `emit-elf-m` passes `(pass-on? ps (p-packed))` as `conv-offender`'s flag.
  - Rows P1 to P6, P8, PJ2 and PJ10 (§4).
- **Size:** about 215: `place-check` 80, `place-alloc` 30, `emit-packed` 20,
  `compile-emit` 3; the rows and their hand-built certificates 85. M.
- **Build:** shipping under `rd-packed` (once `E301` step 5 has landed) or under
  `rd-cache`, every row is `cv-own` and every verdict is today's, so `C1 == C2`; if
  `E301` step 5 has not landed, the grade `pass-set.sh --grade 'p-fold p-peep p-packed'`
  re-run reads `G2 == G3` as `E301` step 4 recorded it. Phase 98 (`E301`) and Phase 129
  green; the suite.

### Step 6: the continuation jump and P7 (conditional on order)

- **Precondition:** `E319` steps 4 and 6 have landed, and steps 4 and 5 here. If `E319`
  lands second, its run carries this step's content, and this step is void here.
- **Target:** `emit-core.chiral`'s `ti-cont` and `ti-jump` arms (`E319` step 4); `E319`'s
  certificate entries in `place-check` (`E319` step 6); Phase 119's rows; the gate.
- **Change:** `ti-jump` places its sources by `emit-args-res` against
  `(conv-at conv-own n 0)`, `n` the continuation's parameter count, and stores each by
  `stp` at that record's location; `ti-cont`'s halt past six parameters reads the
  register count of `conv-own.args`. C3 walks every continuation body from its entry, so
  a kept register holds inside it. Row P7, and A1p's continuation leg: a probe def jumping
  to a continuation of six parameters, its bytes recorded at this step's base before the
  edit, so the jump encoder's reading of `conv-own` is held by A1p's swap mutant as the
  call encoders' is.
- **Size:** about 60: the arms 15, C3 over bodies 10, P7 25, the A1p leg 10. S.
- **Build:** `C1 == C2`; Phase 119 and Phase 129 green; the suite.

## 4. Conformance gate

- **Baseline:** Phase 129 absent at `ca703e48` and at `bdee2ead` (no SPEC, design,
  `.planning/` file or `run-tests.sh` line names it; `E331` holds 128). Per step, at that
  step's base: the suite's totals line, Phases 58, 61, 65 and 90, and `corpus.tsv` as
  committed (step 0).
- **Named phase:** Phase 129, `run_phase 129 "a calling convention on a function's type
  (E334)" conv.sh`, judge `prog/gate-conv.chiral`, probe
  `tools/test/samples/e334/conv-probe.prog`. Each mutant is a scratch `lib/` with one
  named edit, the probe resolved over it; every mutant is run on every suite run, each
  reddening exactly its predicted rows.

| row | step | boundary kind (design §5.2) | what it reads | expected | mutant, and what it breaks |
|---|---|---|---|---|---|
| A0 | 1 (encoder legs to 4) | direct call, n-ary return, syscall, conformer call site, conformer leaf | `conv-own`'s lists against `arg-modrm` and `arg-rex`, `arg-lo3`, `stk-arg-disp`, `res-argreg`; `conv-linux-sys` against `sys-modrm` and `sys-rex`; the four destination registers of `arena-grow`'s fixed bytes (`x64/mach.chiral:552-566`) against `conv-own.args[0..3]`; the registers `nb-heap-allocated`'s items write, read off the relocation kinds (`e-ldrsi` `rsi`, `e-ldheap` `rax`) and its one `sub` triple, outside `conv-own.saved`. An item the row cannot read fails it | `ok` per leg | `conv-own` with `rdi` and `rsi` swapped reddens every own leg and the `arena-grow` leg; `conv-linux-sys` with `rdx` and `r10` swapped reddens the syscall leg; an `x-fin` writing `rbx` reddens the leaf leg |
| J7 | 1 | every record, the syscall's among them | `conv-wf x64-univ` over the three shipped records, and over hand-built records: a duplicate argument location, a result register also saved, `rsp` (4) in `args`, stack words `0 2` | the three accepted, each malformed one refused by its clause | `conv-wf` with each clause deleted, one mutant per clause, each turning its refusal into `ok` |
| J1 | 3 | direct call, closures and dispatchers | a hand-built image calling a label with no row, and one holding a def with no row | refused, naming the label | the judge without J1 |
| J2 | 3 | hand-written functions, conformer callee `nb-arena-grow` | a hand label (and `nb-arena-grow`) given `cv-known`; a lowered label given `cv-known` under a non-packed discipline; and an image under the packed flag whose first lowered label is `cv-known` and which holds hand labels | the first two refused, the third accepted | the judge without J2 (the first two accepted); a `conv-table` giving hand labels the first `NFn`'s kind (the third refused) |
| J3 | 3 | process entry | an image whose entry row is `cv-known` | refused, naming the entry | the judge without J3 |
| J4 | 3 | foreign callee | a row of kind `cv-foreign "sysv"`, on a label and on an extern target | refused | the judge without J4 |
| J5 | 3 | tail call, dispatcher arm | a tail call whose callee's `rets` differ from the caller's; the same through a `$applyn1` dispatcher arm | refused | the judge without J5 |
| J6 | 3 | tail call | a tail call to a callee whose record saves less than the caller's `saved`; one whose `kept` is smaller; one placing an argument at a stack word the area does not cover | refused | the judge without J6 |
| J8 | 3 | n-ary return, direct call | a `cv-known` row whose result count differs from `image-arities`' count, and one whose argument count differs from `nparams`; and a `cv-known` row whose counts match both | the first two refused, the third accepted | the judge without J8 (the first two accepted); a `conv-table` instantiating at arity plus one (the third refused) |
| J9 | 3 | conformer labels | a table giving `nb-heap-allocated` a `cv-known` record | refused | the judge without J9 |
| J10 | 3 | direct call from code without a certificate | a slot def calling a `cv-known` callee whose record does not save `rbx` | refused | the judge without J10 |
| K1 | 3 | kernel entry into user code | `linux-syscalls` holds no row numbered 56, 435 or 15, and exactly one numbered 13; that row's def writes its act cell only at offset 0 before its `ti-sys` | `ok` | a registry with a `clone` row added; an `nb-signal` that also writes offset 8, where `sa_flags` sits |
| A1 | 4, 6 | every kind the encoders emit | the step's build: `C1 == C2`, and Phase 58 green with `corpus.tsv` untouched by the step, so every `elf-sha256` equals the step's base | equal | not a suite row: its mutant is A1p's |
| A1p | 4 (continuation leg 6) | direct call, n-ary return, tail call, process entry, syscall, continuation | the bytes of a probe image (a call with nine arguments and one with nine results, a return of nine, a tail call of six, a def of eight parameters, an entry, a `ti-sys` of six arguments, a `rd-param` pass-through; at step 6 a jump to a six-parameter continuation), emitted through `emit` with its table, against their sha256 recorded at the step's base before its edit | equal | `conv-own` with `rdi` and `rsi` swapped |
| E1 | 4 | direct call to a `cv-known` callee | a slot-emitted caller and a callee whose row permutes its argument registers, emitted through `emit` with a hand-built table under the judge, run | exits 42 | an `x-cal` placing at `conv-own`'s locations whatever the callee's row; a `store-params` placing at `conv-own`'s locations whatever the def's row. Under `conv-own` either mutant emits today's bytes, so only a permuted row reddens it |
| E2 | 4 | syscall | `x-sys-c` under `conv-linux-sys` with `rdx` and `r10` swapped, its bytes read | the third argument loaded into `r10`, the fourth into `rdx` | an `x-sys-c` keeping the old fixed order |
| P1 | 5 | direct call, tail call | a certificate placing argument 0 in `rdi`, `conv-own`'s place, where the callee's row puts it in `rsi`; the same at a tail call | `pw-conv-arg` on both | `place-check` reading `conv-own` at every call and tail call |
| P2 | 5 | n-ary return | a certificate reading a result from the wrong location | `pw-conv-ret` | the C1 result clause deleted |
| P3 | 5 | direct call | a value kept across a call in `rbx`, which `conv-own` saves and the callee's row neither saves nor keeps | `pw-own` | the drop by `conv-own` at every call, which keeps `rbx` |
| P4 | 5 | `cv-known` def | a def writing one of its kept registers | `pw-kept-write` | C3's write clause deleted |
| P5 | 5 | `cv-known` def | a move naming a kept register's pseudo-vreg | `pw-kept-move` | C3's move clause deleted |
| P6 | 5 | composition | a caller keeping a value in `r10` across a call to a callee whose record saves `r10` | accepted | the drop by `conv-own` at every call, which refuses it |
| P8 | 5 | composition of `kept` | a `cv-known` def keeping `r12` that calls a `cv-known` callee whose row saves `r12` and keeps nothing | `pw-kept-cover` | C3's cover clause deleted. The `ti-sys` leg of that clause has no row: `conv-linux-sys` keeps all but `0 1 11`, and the `sys` key's clobber set holds those three, so the write clause refuses first |
| PJ2 | 5 | refused `cv-known` def | under `rd-packed`, a `cv-known` def with a mutant allocator that declines it | `pk-refuse` naming the def | the fallback arm without the kind check, emitting it under `rd-param` |
| PJ10 | 5 | refused def calling a short-saving callee | under `rd-packed`, a declined `cv-own` def calling a `cv-known` callee that does not save `rbx` | `pk-refuse` | the fallback arm without J10 |
| P7 | 6 | continuation | a `cv-known` def whose continuation body writes a kept register | `pw-kept-write` | C3 skipping continuation bodies |

- **Expected:** Phase 129 green at every step with each row of the steps landed so far
  and every mutant on its predicted set; Phases 58, 61, 65, 90, 98 and 119 green with no
  expected value moved (needles re-taken in steps 2 and 4); the suite's totals equal to
  the step's base plus the Phase 129 rows the step adds.
- **Mutant:** every row above names one, run on every suite run; A1's is A1p's, since a
  compiler built from a mutant is a heavy step outside the suite. A row whose mutant does
  not redden it is a gate defect, reported before the step lands.
- **Done when:** Phase 129 reads every row above green with every mutant reddening only
  its own rows, every build in §3 converged at `C1 == C2`, and no step's commit touches
  `corpus.tsv` while Phase 58 reads green at each.

## 5. Residue and links

- **A revisit owed on the design** (no author call: J10 is decidable from C4 and the
  design's shape stands). Design §5.1 C6 (`docs/arcs/parts/lowering-and-emit-LE54.md:363-369`)
  argues a slot-emitted caller of a `cv-known` callee sound from argument placement and
  from holding nothing in a register across the call. It omits the caller's own
  obligation: a def without a certificate is `cv-own` and owes its caller
  `conv-own.saved`, which slot code never saves, so a callee whose record saves fewer
  breaks the caller's promise. This SPEC carries the check as J10 and PJ10 (§2, §3 steps
  3 and 5). `revisit` on `lowering-and-emit/LE54` with this run as the trigger, to state
  J10 in §5.1 and §6's gate list; the SPEC does not wait on it.
- **Deliberately unbuilt:** which records `X23` assigns and the demotion of a refused
  `cv-known` def (`emitted-speed/X23`); secrets across a call (`lowering-and-emit/LE55`,
  `key-custody/KC95`); a hand function declaring another convention
  (`lowering-and-emit/LE56`); the program's requirement at the entry
  (`lowering-and-emit/LE58`); admitting a foreign callee, with the realignment under
  `arena-grow` and `conv-sysv-c`'s listed obligations, no row today (design §5.3 row 9,
  `substrate-floor/SU2`'s finished shape); argument width at the syscall crossing
  (`syscall-custody/SC8`); the signal handler argument refined to `SIG_DFL` and `SIG_IGN`,
  owed a row by the session, `enforcement/N70`'s extern table the nearest home (design §7).
- **Owed research (discharged 2026-11-18 by FD-213):** one `FD` row pinning LLVM's `X86ISelLoweringCall.cpp` where call
  lowering and formal-argument lowering read one convention record, for the claim in §2's
  prior art; the design's owed rows stand (LLVM, Rust and Zig on the function and the
  call; the vDSO's convention; Linux `arch/x86/kernel/signal_64.c` at v6.12).
- **Follow-on:** `E301` (`emitted-speed/X19`) supplies steps 4 and 5's ground; `E319`
  (`lowering-and-emit/LE52`) and this element share step 6, carried by whichever builds
  second; `E330` (`lowering-and-emit/LE51`) moves every `tal` path first; `E266` lifts the
  six-argument tail call that J6 reads; `X23` is the first producer of a `cv-known` row.
  A register-placement bank stays owed to the session (design §7).
- **Related:** [[arcs/parts/lowering-and-emit-LE54]], [[arcs/lowering-and-emit-arc]],
  [[arcs/emitted-speed-arc]], [[working-discipline]], [[banks/attack-position]],
  [[banks/unboxed-products]], [[status-ledger]]; `E263`, `E266`, `E301`, `E319`, `E330`;
  `records/author-calls.md:769`, `:775`, `:776`, `:782`; FD-189, FD-190, FD-201, FD-202.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `bdee2ead`, other sessions' working-copy edits left
as found. **Verdict: PASS**, with twenty FIXes and no FLAG.

**What holds.**

- *Order.* Read against `E301`'s audited plan (`E301 SPEC:192-505`), `E330`'s
  (`E330 SPEC:334-487`), `E319`'s (`E319 SPEC:122-250`) and `E266`'s
  (`E266 SPEC:118-215`). Steps 1 to 3 touch no Mach field and no encoder, which is what
  `E301` step 3 retypes; their overlap with `E301` step 4 is four lines on `NFn` and
  adjacent hunks, now named in step 0. Step 4 needs `E301` step 3's `Loc` fields and
  register-generic leaf; step 5 needs `place-check`, `place-alloc` and `emit-packed`;
  step 6 needs `E319` steps 4 and 6. With the order cases step 0 now carries (`E266`
  before or after step 3, `E319` step 1 before or after step 3, `E301` step 4 before or
  after step 4), every intermediate tree builds. `E330` lands whole first, so every new
  module is written at `(alt lower)` paths.
- *Phase 129.* No `run-tests.sh` line, SPEC, design or `.planning/` file names it;
  `E331` holds 128. The `E336` SPEC in flight names no phase yet; step 0's re-grep stands.
- *Coverage under `:776`.* Every kind of design §5.2 has a row: direct call (A0, J1, J8,
  J10, A1p, E1, P1, P3), tail call (J5, J6, A1p, P1), closures and dispatchers (J1, J5),
  continuation (P7, A1p's step-6 leg, `E319`'s `pw-entry`), n-ary return (A0, J8, A1p,
  P2), hand functions (J2, J10), syscall (A0, J7, A1p, E2), process entry (J3, A1p),
  conformer stubs (A0, J2, J9), kernel and signal entry (K1), foreign callee (J4),
  `cv-known` defs and composition (P4 to P6, P8, PJ2, PJ10). Indirect calls have no form
  to gate (`ti-callee`, `ir.chiral:57-78`, exhaustive with no `_`).
- *Names.* `conv-rec`, `callconv`, `cv-tab`, the accessors and every other new name are
  free under `lib/`, `prog/` and `tools/test/` at `bdee2ead`; the new paths are free.
- *No moved byte.* Gated as `C1 == C2` at every step (steps 4 and 6 required), Phase 58
  green with `corpus.tsv` untouched, and A1p over the kinds the corpus lacks, each read
  against the step's own base.
- *Prior art.* LLVMX86CCTD `:533`, `:573`, `:372`, `:1142`, `:1183`, COMPCERTALLOC
  `:1083` and RA2CHECKER `:619` were opened at the pins and say what §2 says.

**FIXes, in place.**
1. §2, `TFn`: 16 of the 35 lines sit in the two fixtures (it said 21); the matches at
   `compile-back.chiral:168`, `:210`, `:213`, `:331`, MB10's needles and `tal-check.sh`
   named.
2. §2, `tail-call-of`: `E266` removes it and adds `tail-pair`, `tail-need` and `z`, three
   more positional statements of `conv-own`'s counts; the constraint restated.
3. §2 prior art: the second query returns 0 (it named `FD-171`'s rows).
4. §2 and §5: J10's revisit relabelled as owed to the session; it was marked FLAG, which
   reads as an author call, and none is open.
5. Step 0, `E330`: the queue claim cited `.planning/` (a tier crossing) and was stale
   (`E269` landed at `00c32fdd`); restated from `E330 SPEC:534-535`.
6. Step 0, the lock: marked agent-tier procedure, as `E301`'s SPEC marks it.
7. Step 0, `E301`: the overlap with `E301` step 4 was "other hunks" in four files; it is
   eight files, four of the lines shared on `NFn`.
8. Step 0, `E301` step 4 after step 4: the table threaded by whichever lands second.
9. Step 0, `E266`: step 3's import by order, and `E266` step 2 repointing the judge.
10. Step 0, `E319`: the judge's `TCode` walk against `E319` step 1's forms, by order.
11. Step 0, the baseline: re-taken at each step's base, since `E266` step 2 and `E301`
    step 5 move every image between step 1 and step 4; the uncommitted Phase 65 and 90
    removal noted.
12. Step 1: `conv.chiral` imports `prelude/list` and `prelude/string` as well (`length`,
    `str-cmp`).
13. Step 1: `CvTab` a one-constructor data, the language having no type synonym; the
    accessors named and checked free.
14. Step 2: the four `compile-back` matches, MB10's needles and `tal-check.sh` added;
    without them the step does not build or Phase 61 reads red.
15. Step 3: `conv-table` takes the ABI lookup, so the judge imports no target file; the
    tail predicate by order.
16. Step 4: the `tail-call-of` clause was dead (steps 4 to 6 follow `E266`); `z`,
    `tail-need` and `tail-areas` read the record instead.
17. Step 4: `res-kill-args` keeps reading `place.chiral`, so `emit-core` imports no
    target file; `place.chiral`'s import sentence corrected (`E301` makes no target
    import there).
18. Step 4: Phase 65's MN1, MN2, MN3, MN11 needles and `crypto-kernel.sh:274` re-taken;
    "no pin moved" read as no expected value moved.
19. §4: A1p's second mutant emits today's bytes under `conv-own` and could not redden it;
    moved to E1. J2 and J8 gain the accepting legs their table mutants need; P1 names its
    location and gains a tail-call leg; P3 names `rbx`, the one register its mutant keeps.
20. §4 and steps 5 and 6: P8 added for `pw-kept-cover`, a named arm no row reached;
    A1p's continuation leg added for step 6's jump encoder.

**Residue for the session.** `E266`'s SPEC (`:197-202`) and `E319`'s (`:151-156`) find
this element's sites by their own census; neither names `conv-judge.chiral`, which does
not exist yet. The design's revisit (§5) stands.

**Next step:** `design-to-spec` is done and the audit passed; the build follows `E330`.
Step 1 is the first runnable step.
