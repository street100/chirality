---
element: E346
slug: checked-proof-each-index-at
title: **A checked proof of each index at chirality lower**
design: arcs/parts/lowering-and-emit-LE64.md
status: draft
updated: 2026-11-18
---

# E346 SPEC: **A checked proof of each index at chirality lower**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE64.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `1058da75`, 2026-11-18. The working tree holds other sessions' edits under
`lib/lowering/tal/` (`sys.chiral`, `crossing-wraps.chiral`, `target-linux.manifest`) and in
`tools/test/run-tests.sh`; every `lib/` line below was read from the working tree and is
re-taken at each step's base. Paths stand under `lib/lowering/tal/`; `E330` moves them to
`lib/lowering/lower/` and renames `TalTy` to `LowerTy`, `TalSig` to `LowerSig` and
`tal-ty=?` to `lower-ty=?` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`,
`:421`), so this file's `tal-sub?` is `lower-sub?` once `E330` lands. Design lines are the
design file's own.

## 1. Deliverable

- **After this runs:** `i-bget`, `i-bput`, `i-sget` and `i-sput`, and their erased forms,
  carry `Bx := (bx-open) | (bx-proved)`; `TalTy` carries `tt-rng` over `refine.chiral`'s
  `Constraint` and `tt-len`, related by `tal-sub?`; `ck-fn`'s one forward walk derives
  facts F1 to F10 and accepts a `bx-proved` access only under A1 to A3; judge E1 refuses
  any proved mark in an image function `ck-fn` did not admit; `LE56`'s rule B3 admits a
  block holding byte accesses at `(cat A)` under question 4's conditions; the hand
  library's provable accesses are marked and a census pins the counts. Phase 143 holds
  every row and runs every mutant. No emitted byte moves until `enforcement/N19` makes the
  two marks emit differently.
- **Chosen shape:** Shape A with Shape L2 (design `:341-349`, questions 1 and 5 at `:353`,
  `:357`): refined register types derived in the walk and declared at boundaries, and a
  separate tie table from a register to a cell's length word. The forms, facts, access
  rule, admission and E1 are the design's §5a (`:371-438`); this file sequences them.
- **Non-goals:** the trap and its evaluator half (`enforcement/N19`); the fail routine
  (`E176`); an addition rule or any linear sum (design question 6, `E41`; §5); carrying an
  upper refinement onto a lowered access (`lowering-and-emit/LE68`); `ck-fn` on lowered
  output (`enforcement/N8`); the `tt-word` wildcard's repair (`enforcement/N15`); the
  forms `i-sys`, `i-bptr`, `i-rget`, `i-rput`, `tt-raw` and the block surface (`LE56`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the hand library: `bytes.chiral`, `sys.chiral`, `sys-linkage.chiral` | each library access `ck-fn` proves is marked (`:433-438`) | all 156 functions are erased `TIFn` with no register type (`ir.chiral:54-55`); `ck-fn` reads typed `TFn` only (`check.chiral:346-349`), so no library access can be proved until `LE56` rewrites the library onto typed blocks (`docs/arcs/parts/lowering-and-emit-LE56.md` §5a, "The library rewritten") | constrains: the marks and the census wait on `LE56` (step 6); before it the 120 hand accesses take `(bx-open)` in step 1 and E1 refuses any proved mark among them |
| `ssa.chiral:33-34`, `:36-37`; `lib/typing/erased-nf.chiral:37-38`, `:40-41`; `ir.chiral:30-31`, `:33-34` | `Bx` a field on the eight forms, on `SlotW`'s precedent | `ssa.chiral` and `ir.chiral` cannot import each other (flat namespace, `erased-nf.chiral:10-17`); `SlotW` lives in a leaf both import (`lib/lowering/mach/slot-width.chiral:7`, imported at `ssa.chiral:15`, `ir.chiral:14`, `erased-nf.chiral:26`); no `Bx`, `bx-open` or `bx-proved` exists under `lib/` or `prog/` | constrains: `Bx` goes in a new leaf `lib/lowering/mach/index-mark.chiral`, imported by the three; the field is appended last on each form |
| every site building or matching the eight forms | the ledger row's list (`ssa`, `ir`, `erased-nf`, `reify`, `erase`, the x64 arms) | the kernel refuses a non-exhaustive case and an arity mismatch, so each site fails to compile until edited. Typed: `check.chiral:262-274`; `eval.chiral:189`, `:196`, `:212`, `:221`; `erase.chiral:322-326`, `:448-452`; `upper/lower.chiral:237-240`, `:251-253`; `upper/optimize.chiral:107-111`, `:157-161`, `:180`, `:215-219`. Erased: `erase.chiral:274`; `reify.chiral:34-35`, `:37-38`; `ir.chiral:71-72`, `:74-75`; `mach/emit-core.chiral:57-63`, `:124-136`, `:177-183`; 70 lines of `bytes.chiral`, 48 of `sys.chiral`, `sys-linkage.chiral:47`, `:61`. Fixtures: `prog/zero-subject.chiral:17`, `:26`, `:51`, `:58`, `:86`, `:88`, `:90`, `:92` (Phase 56); `prog/e259-region-buffer.prog:71-74` (Phase 61); `tools/test/samples/e273/nb-i64s-today.chiral:30`, `:53`, `:65` (Phase 71); `tools/test/samples/e314/e314_eval.prog:16` (Phase 116) | constrains: `optimize.chiral`, `emit-core.chiral`, the fixtures and `ir.chiral`'s `ti-callee` are outside the ledger row's list; each gains the field in step 1 |
| `erase.chiral:272-274` | question 3 disposes every form touching a cell (`:355`) | a typed `i-prim` whose op is `"bget"` erases to an inline `n-bget` ahead of the `prim2lib-table` row `("bget" "nb-bget")` (`:181`); it is a width-1 read the access rule never sees | constrains: the `n-bget` written there is `bx-open`, and step 5's B3 counts an `i-prim "bget"` as an open `i-bget`; gate row and mutant. No other prim reaches a cell inline: `"blen"` and `"str-len"` erase to `n-blen` (`:276-279`), a length read, and every other row is a call |
| `mach/emit-core.chiral:177-183`; `x64/mach.chiral:710-724` | "the encoder reads it" (`:379-380`) | the `Mach` fields `bgt`, `bpt`, `sgt`, `spt` take no mark; until `N19` both marks emit today's access | constrains: `emit-core`'s arms bind the field and drop it; the `Mach` record and `x-bgt`/`x-bpt` stay unchanged; threading `Bx` into the `Mach` is `N19`'s, so `E319`'s appended `jmp` field meets no collision here |
| `ssa.chiral:22-23`; `typing/refine.chiral:8`, `:13-18` | `ssa.chiral` imports `typing/refine` (`:383-384`) | `refine.chiral` imports the prelude alone and is already in the compiler closure through `lib/surface/syntax.chiral:9`; none of its 45 names is defined in any of the 31 modules and programs that import the typed SSA, the checker, the evaluator, erasure, the lowering or the compile drivers (grep, 2026-11-18) | agrees |
| `check.chiral:68-77` `tal-ty=?` | `tal-ty=?` unchanged; `tal-sub?` beside it (`:384-391`) | `tal-ty=?` cases on its left side over all five constructors with no `_` arm, so `tt-rng` and `tt-len` refuse the module until it gains two arms; its `tt-word` left arm answers true for any right side | constrains: the two new arms answer false against everything; `tal-sub?` decides every pair holding a refined type before it delegates, so the `tt-word` arm never meets one (design `:386-387`); a refined type nested inside a `tt-data` argument would reach `targs=?` (`:90-95`) and that arm, so the signature check refuses it (row S4) |
| `check.chiral:149-156` `ck-args`; `:169-185` `ck-app`, `ck-src`, `ck-void`; `:310-314` `t-ret` | `ck-args` reads `tal-sub?` against the register's facts at a call, a return and a jump (`:389-391`) | `ck-args` takes the register file alone and is read by every prim, call, constructor, byte arm and return; `ck-app` compares the signature's results to the annotation by `tys=?` (`:175`), which under `tal-ty=?` refuses a `tt-rng` result at every annotation | constrains: `ck-args` takes the walk state and reads `tal-sub?` on each register's effective type (its `tt-rng` fact where one is held, else its file type), so a refined register passes every `tt-i64` seat; `ck-app` meets each signature result to its annotation by `tal-sub?` and records the signature's `Constraint` as the destination's fact (F7) |
| `check.chiral:191` `const-fits?`; `erase.chiral:298-303` | no arm named | `const-fits?` carries `_ false`; `erase-instr`'s `i-const` case is exhaustive over `TalTy` | constrains: `const-fits?` keeps refusing a constant at `tt-rng` or `tt-len`; `erase-instr` gains two arms erasing such a constant to `n-const`, unreachable from checked code |
| the other `TalTy` cases: `check.chiral:139-145`, `:197`, `:228`; `upper/lower.chiral:185`, `:219`; `upper/optimize.chiral:58`; `erase.chiral:220-231`, `:336` | not listed | each carries a `_` arm, and no lowered function holds a refined type (design question 10) | agrees |
| `check.chiral:268` `i-blen`; `:237-242` `ck-bytes-handle?`; `:225-234` the slot carriers | F2 ties `i-blen d p` for any cell A1 admits; a slot access is proved against a tied length's constant floor (question 8, `:360`); a `Buf`'s length word counts bytes (FIX 4) | `i-blen` checks its source by `ck-src` at `tt-bytes` alone, so `i-blen` of a `Buf`, `Hbuf`, `Bbuf`, `Arr` or `Harr` register is refused today; a slot handle must be a carrier by name (`:225-228`), so with today's rule no slot access and no `Bbuf` access can ever be tied, and the design's accept row "a slot read at a constant index under a constant length floor" (`:487-488`) cannot be written | constrains: `i-blen`'s source check widens to `tt-bytes` or one of the five constructor-less carriers by `ck-carrier-in?`; every one keeps its length in bytes at offset 0 (`x64/mach.chiral:750` `x-bln`; `bytes.chiral:900-906` for `Buf`), which A3's `L` reads. A widening of the trusted checker the design implies and does not state: FLAG 2, gate rows and mutant |
| `check.chiral:328-340` `ck-branches`, `:336` | F8 fires at "any instruction defining `r`" (`:409`) | a branch binds its fields into `dsts` by `bind-dsts` (`:293-296`), redefining those registers with no instruction | constrains: F8 runs at each branch bind, the design's question 7 ("a register redefined") read at its word; gate row and mutant |
| `check.chiral:315-327`; `ssa.chiral:41-42` | F5 reads the branch named `true` or `false` (`:406`) | a comparison is an `i-prim` typed by the program's `nprims` (`lib/lowering/compile-back.chiral:146-147`) at `(tt-data "Bool" nil)`; `ck-scrut-dn` resolves the data name | constrains: F5 fires only on a scrutinee resolved to `Bool` whose record `(op, a, b)` the walk holds; a branch whose constructor is `true` takes the comparison's facts, `false` the negation, a default block none |
| `check.chiral:281-291`, `:346-349`; `prog/optimizer-census.prog:78` | the walk carries facts, ties and comparison records | the walk answers `TckR`, a register file alone; the census reads `(tck-ok env)` | constrains: the walk threads a new internal state, `tck-`-prefixed (PRB-44, `check.chiral:20-35`); `ck-fn` and `ck-prog` keep `TckR`; a second entry `tck-fn-acc` answers the per-access summary step 5's B3 and step 6's census read. If `E319` lands first it has already made this state for the register file and `L` (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md` §2, the `check.chiral:47` row); step 2 extends that record |
| F4's operand order | not stated | `i-prim d op a b` may name `d` among its sources | constrains: each rule computes from the operands' current facts, then runs F8 on `d`, then installs; a kill first loses a precise fact, and row P10 convicts that order |
| A3's product, `(hi + 1) * w <= L` | `hi` at most 2^59 or refused (question 8) | `I64` arithmetic wraps; at `w = 8` a ceiling of 2^61 wraps the product to 8 | agrees: the cap is the guard, computed before the product; row X6 runs the wrapping case |
| `lib/lowering/compile-emit.chiral:438-457`, `:479-480` | E1 at emit, over functions not admitted through B5 (`:430-431`) | `emit-elf-m` is the one shipping emit; `emit-elf` forwards to it; the judges sit in sequence ending at `arity-offender` (`:454`, from `lib/lowering/tal/ret-arity.chiral:120`) | constrains: E1 is `bx-offender`, a new module `lib/lowering/tal/bx-judge.chiral` called after `arity-offender`; before `LE56` no block is admitted, so E1 refuses every proved mark in the image; step 5 hands it B5's admitted labels |
| `check.chiral` in the compiler closure | mutants run | PRB-70: `ck-fn` is off the shipping path (`compile-back.chiral:239-249`), so `tools/test/mutant.sh`'s rebuild of `prog/compiler.prog` scores a checker mutant INERT (`tools/test/tal-check.sh:98-104`) | constrains: every mutant of `check.chiral`, `refine.chiral` reads, the evaluator and `bx-judge.chiral` runs on a scratch `lib/` copy compiled under the gate program (`tal-check.sh`'s idiom); E1's row reaches `bx-offender` through `emit-elf-m` in the gate program, so its mutant also runs on the scratch tree |
| `tools/test/samples/e39/corpus.tsv` (Phase 58) | "every corpus ELF compares equal to step 0's" (`:511-513`) | a root's blob hash moves when its blob holds a moved module, and its ELF moves where it links lowering modules as data (`prog/prose-lint.prog` imports `lowering/compile-all`, `E319 SPEC` §2) | constrains: step 0 measures which rows' blobs hold a file each step touches; each step re-pins exactly those rows in its own commit, and no other row moves |

- **Constraints carried into §3:** the library's marks after `LE56`; the leaf
  `index-mark.chiral`; the walker and fixture census of step 1; `erase.chiral:274`'s
  `bx-open` and B3's count of `i-prim "bget"`; `emit-core`'s arms dropping the field;
  `tal-ty=?`'s two arms; `ck-args` and `ck-app` on `tal-sub?`; `erase-instr`'s two arms;
  `i-blen`'s widened source; F8 at branch binds; F5 on `Bool`; the walk state shared with
  `E319`; compute before kill; E1 in `bx-judge.chiral`; scratch-tree mutants; Phase 58
  re-pins per step.
- **Refusals:** none. Every target admits Shape A and L2.
- **Prior art for the build's forks.** [[records/findings]] FD-214 (committed at
  `06290682`) pins the precedents and the design leans on them; three bear on choices this
  file makes. *The kill at redefinition* is eBPF's: a written register's link id is
  cleared so its bounds do not flow into its former partners, `LXBPFVERC:14284 "incorrectly
  propagated into other registers by sync_linked_regs()"`. *The cap before arithmetic* is
  eBPF's `LXBPFVERH:16 "#define BPF_MAX_VAR_OFF"` at `1 << 29`, which
  `LXBPFVERH:14 "ensures that umax_value + (int)off + (int)size cannot overflow a u64."`;
  A3's 2^59 is the same device at the width a byte length needs. *The floor* is eBPF's
  refusal of a negative minimum, `LXBPFVERC:5268 "min value is negative, either use unsigned index or do a if (index >=0) check."` (FD-214 §4), which A2 and
  A3 demand as `lo >= 0`. *A declared state at every boundary* is DTAL's,
  `DTAL:108 "Every label in the code is associated with a dependent"` type (FD-214 §2),
  which F6, F7, F9 and F10 read. Queries run this stage: `records/findings.md` for "bound
  check elim", "array bound", "range analysis", "value range" and "abstract
  interpretation", which found FD-214 and the Spectre row at `:3224`; the pins
  `LXBPFVERC` and `LXBPFVERH` for the kill and the cap. The design's two unpinned sources,
  DML and `kernel/bpf/verifier.c`, are now pinned under FD-214 (`DMLPLDI98`, `LXBPFVERC`).
  Owed research is §5's.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md`): build-new, test, promote, generations from one
blob until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. No
step moves emission (both marks emit today's access until `N19`), so each converges at
`C1 == C2`; a step that does not is stopped and reported. One lib-touching build in flight
at a time; a step built on an older base is re-run on HEAD before it lands. Every compile
runs under `tools/contain/contain.sh`.

### Step 0: preconditions (no commit)

- **Dependencies, each with its lane:**
  - **`E330`** (lowering-and-emit, SPEC `audited`, unbuilt): lands first (design question
    12, `:364`). Every path and stem in §2 and §3 is re-read under `lib/lowering/lower/`
    and `Lower` once it has.
  - **`LE56`** (lowering-and-emit, designed, its DESIGN audit blocked on
    `records/author-calls.md:788`, unminted): **steps 5 and 6 wait on its element.** Step
    5's B3 arm narrows a rule `LE56` builds, its Q15 refusal sits in `LE56`'s connector J,
    and E1's admitted set is B5's; step 6 marks a library `LE56` makes typed. **Steps 1 to
    4 land on today's hand code without it:** step 1 adds `(bx-open)` to the 120 erased
    hand accesses and proves nothing; steps 2 to 4 check hand-built `TFn` fixtures in the
    gate program, which `ck-fn` reads today; E1 refuses every proved mark in an image no
    block has entered. Design question 12 orders the whole element after `LE56`, for a
    reason that reaches only proofs over hand code ("a fact about such a 'cell''s length
    is a fact about whatever precedes the address", `:364`), which steps 5 and 6 hold and
    steps 1 to 4 do not. This SPEC keeps the design's order as written; landing steps 1 to
    4 before `LE56` needs question 12 amended by a `revisit` with this run as its trigger
    (FLAG 1).
  - **`enforcement/N19`** (enforcement, the other lane, open, unminted): either order
    (`:364`). It threads `Bx` into the `Mach`'s four byte fields and makes `bx-open` trap
    through `nb-bounds-fail`; its build commit adds `i-bget` and `i-bput` to step 5's
    trapped-form list, flipping row B1's verdict in the same commit. Owed note (4) of the
    design (`:546-551`) widens it to the slot forms.
  - **`E319`** (lowering-and-emit, SPEC `audited`, unbuilt): either order. If it has
    landed when step 2 runs, step 2 extends its walk state and step 4 folds into step 2;
    otherwise step 4 runs after it lands.
  - **`lowering-and-emit/LE68`** (lowering-and-emit, open, blocked on `LE64` minted and
    `enforcement/N8` built): follows this element; until it the lowering writes every
    access `bx-open` (step 1).
- **Order against the other specced elements.** `E334` (SPEC `audited`) adds a third field
  to `TalSig`; whichever of it and step 2 lands second edits the other's `talsig`
  patterns. `E301` (SPEC `audited`) adds `tt-sec` to `TalTy`; `tal-sub?` sends a pair
  under `tt-sec` to `tal-ty=?`, so a refined type under a secret label meets nothing and a
  secret index stays open (design §5b's limit). `enforcement/N17` (open) adds a result
  type to `i-bget`; whichever of it and step 1 lands second edits the same patterns.
- **Phase 58.** Measure which `corpus.tsv` rows' blobs hold a file of each step.
- **Every cited line re-taken** at each step's base, by name.

### Step 1: the mark on the forms, every access open

- **Target:** new leaf `lib/lowering/mach/index-mark.chiral`, `(data Bx () (bx-open)
  (bx-proved))`, imported by `ssa.chiral`, `ir.chiral` and `lib/typing/erased-nf.chiral`;
  the eight forms gain a last field `(bx Bx)`; every site of §2's census row carries the
  field through. Producers write `(bx-open)`: `upper/lower.chiral:237-240`, `:251-253`;
  `erase.chiral:274`; the 120 hand accesses; the fixtures. Carriers pass it unchanged:
  `erase.chiral:322-326`, `reify.chiral:34-38`, `optimize.chiral:215-219`. Readers bind
  and drop it: `check.chiral:262-274` (the rule lands in step 3), `eval.chiral`'s four
  arms, `optimize.chiral:107-111`, `:157-161`, `:180`, `erase.chiral:448-452`,
  `ir.chiral:71-75`, `emit-core.chiral:57-63`, `:124-136`, `:177-183`.
- **Size:** about 190 edited lines, 120 of them the library's, mechanical. No byte of any
  program moves; Phase 58 re-pins the measured rows; Phases 56, 61, 71 and 116 green on
  their edited fixtures.

### Step 2: the types, the relation and the fact walk

- **Target:** `ssa.chiral`: `(import "typing/refine")`; `TalTy` gains `(tt-rng (c
  Constraint))` and `(tt-len (cell I64))`. `check.chiral`, every new name `tck-`-prefixed:
  - `tal-ty=?` gains two arms answering false; `tal-sub?` per design `:384-391`: `tt-rng
    c1` meets `tt-rng c2` iff `(entails c1 c2)`; `tt-rng` and `tt-len` each meet `tt-i64`;
    `tt-i64` meets neither; `tt-word` meets neither in either direction; `(tt-lin a)`
    meets `(tt-lin b)` iff `a` meets `b` where `E319` has landed; every other pair
    `tal-ty=?`'s.
  - The signature check `tck-sig-wf`, at `ck-fn` for the function's own signature and at
    `ck-app` for a callee's: `tt-len k` only at a parameter, `k` a position in range other
    than its own whose type is `tt-bytes` or a carrier; no `tt-len` result; a `tt-rng`
    result holds no symbolic fact (F7, `:408`); no refined type inside a `tt-data`
    argument (§2).
  - The walk state: register file, facts `(List (Pair I64 Constraint))`, ties `r ~ len(p)`
    and comparison records, threaded by `ck-instrs`, `ck-block`, `ck-term` and
    `ck-branches`. F1 (`:402`) at a `tt-i64` constant; F2 (`:403`) with `i-blen`'s source
    widened to `tt-bytes` or a carrier; F3 (`:404`); F4 (`:405`) calling `bt-nn`,
    `bt-band`, `bt-bor` (for `bor` and `bxor`), `bt-shr` and `bt-ceil-c` as built, the
    shift amount only from a `[s, s]` fact; F5 (`:406`) on `Bool` scrutinees; F6
    (`:407`) in `seed-params`; F7 (`:408`) in `ck-app` with positions substituted by the
    caller's registers and each `tt-len k` argument checked against the tie table; F8
    (`:409`) at every definition and every branch bind, killing facts, symbolic facts
    naming the register, ties naming it and comparison records naming it, after the
    defining rule has read its operands; F10 (`:411`) at `t-ret`.
  - `ck-args` and `ck-app` on the state and `tal-sub?` (§2). `erase.chiral`'s `i-const`
    gains the two arms.
  - `tck-fn-acc`, the per-access summary (form, mark, verdict, write target, slot floor),
    read by steps 5 and 6.
- **Gate:** Phase 143 registers, with `tools/test/index-proof.sh` behind
  `prog/gate-index-proof.chiral` and §4's step-2 rows and mutants.
- **Size:** about 370 lines into the trusted checker (types, relation and signature 110,
  walk 260); fixtures and judge about 300. `check.chiral` sits outside the compiler closure
  (PRB-70), so the compiler's emission does not move and the step converges at
  `C1 == C2` on the `ssa.chiral` and `erase.chiral` edits.

### Step 3: the access rule and judge E1

- **Target:** `check.chiral`'s four byte arms: a `bx-proved` access passes A1 (`:418`), A2
  (`:419`) or A3 (`:420`, the cap before the product), each refusal naming the function,
  the instruction, the half that failed and the facts held. New module
  `lib/lowering/tal/bx-judge.chiral`, `bx-offender (List TIFn) (List Str) (Maybe Str)`
  over the image's four erased forms, the second argument the admitted labels (nil here);
  `emit-elf-m` calls it after `arity-offender` (`compile-emit.chiral:454`), refusing with
  `"E346 index proof REFUSED emit: "` and the function.
- **Gate:** §4's step-3 rows: access rows, agreement rows, E1.
- **Size:** about 130 lines (access rule 90, E1 40); fixtures about 150. E1 joins the
  compiler and refuses nothing any shipping compile produces, so emission does not move.

### Step 4: F9 at a continuation's entry (after `E319`)

- **Target:** `check.chiral`'s `t-jump` arm, as `E319` builds it: each source meets its
  `Cont` parameter's type by `tal-sub?` with every parameter register a fact names
  substituted by its source, each read meets its declared type unsubstituted, and the
  body starts from those facts alone (`:410`). Folded into step 2 where `E319` landed
  first.
- **Size:** about 30 lines; rows and mutants in §4.

### Step 5: B3's proved arm, Q15 at J, E1's admitted set (after `LE56`)

- **Target:** `LE56`'s admission module, wherever its SPEC places B3:
  - B3 narrowed (design `:422-428`): a block in a `(cat A)` module may hold a byte access
    where `tck-fn-acc` reports each `bx-proved` access accepted, or an open access whose
    form is in `tck-trapped`, a list empty here that `N19`'s commit fills; every
    `i-bput` and `i-sput` target is a register defined by `i-bnew` in the block and not
    redefined since (killed by F8), or a `Buf`, `Hbuf` or `Bbuf` register its face admits;
    every `i-sput` index entails `lo >= 0`; an `i-prim "bget"` counts as an open `i-bget`
    (§2). `i-sys`, `i-bptr`, `i-rget`, `i-rput` keep the refusal.
  - Q15 (`:367`) in J: a block J binds to an upper name declares no `tt-rng` or `tt-len`
    at a parameter or result, refused naming the upper name, the block and the position.
  - E1's second argument: the labels B5 admitted.
- **Size:** about 70 lines; rows in `(cat A)` modules through `LE56`'s surface.

### Step 6: the library's marks and the census (after `LE56`)

- **Target:** each access in `LE56`'s typed library blocks that `tck-fn-acc` reports
  provable is written `(bx-proved)`; `prog/index-census.chiral` prints per block the
  proved and open counts by form; the gate pins them in
  `tools/test/samples/e346/census.tsv`. The library stays `(cat B)`
  (`LE56.md:439-441`), so the marks shed `N19`'s trap there once it builds.
- **Size:** about 40 edited library lines and a 90-line census. Re-count at the step's base
  the 28 constant accesses the design counts (`:433-438`), since `LE56`'s rewrite may
  renumber twelve functions under `:788`'s answer.

## 4. Conformance gate

- **Baseline:** Phase 143 absent; the suite green on its pins; `tools/test/tal-check.sh`
  and `tools/test/opt-census.sh`, run directly, as they read at step 0.
- **Expected:** Phase 143, "a byte access's index proved in range at chirality lower
  (E346)", green with every row of the steps landed and every mutant convicted on its named
  row; Phases 56, 61, 71, 72 and 116 green; Phase 58 moved only on re-pinned rows; the two
  direct scripts unchanged.
- **Named phase:** Phase 143, free at `1058da75`: `run-tests.sh` registers through 122, and
  the highest number any tracked SPEC, design or queue claims is 141 (`E344`), with 123 to
  141 all claimed somewhere; `E218`'s scaffold claims none. `tools/test/index-proof.sh`
  behind `prog/gate-index-proof.chiral`, every judgment native
  (`records/author-calls.md:545-546`), every row a run mutant (`:549`).
- **Fixtures.** Hand-built `TFn` and `CEnv` values; `ck-fn` prints a verdict per
  function, compared in the judge. Mutants run on a scratch `lib/` (§2), each refused when
  the substitution left the file byte-identical (`cmp -s`).
- **Step 2 rows** (facts observed at boundaries):
  - Accept. P1 a constant returned at `tt-rng [0, 255]` (F1, F10); P2 `(band x 255)` of an
    unrefined parameter at `[0, 255]` (F4); P3 `(shr x 4)`, `x` at `[0, 4095]`, at
    `[0, 255]` (F4); P4 `x` returned inside `0 <=i x` then `x <i 256` (F5); P5 `x`
    returned in the false branch of `x <i 0` at `lo 0` (F5 negation); P6 a parameter at
    `[0, 9]` returned at `[0, 9]` (F6); P7 a callee's `tt-rng [0, 255]` result returned by
    the caller at `[0, 255]` (F7 result); P8 a cell and its `i-blen` register passed to
    `(p tt-bytes, n tt-len 0)`, and P8b the same with the `i-bnew` length (F2, F3, F7);
    P9 an index narrowed `i <i n` passed to a parameter at `lo 0, (s-lt, 1)` with `n` at
    position 1 (F7 substitution); P10 `(shr r5 3)` written into `r5`, `r5` at
    `[0, 1023]`, returned at `[0, 127]` (compute before kill); P11 `i-blen` of a `Buf`
    passed to `(b Buf, n tt-len 0)` (widened source).
  - Refuse. R1 a declared `[0, 255]` result returning an unrefined parameter (F10); R2 a
    bound from `i <=i n` passed at `(s-lt, 1)` (F5); R3 `x` from the false branch of
    `x <i 256` returned at `[0, 255]` (F5); R4 the fact read in a default block (F5); R5 a
    constant redefined by `+` and returned at `[0, 9]` (F8 fact); R6 the length register
    redefined before the call (F8 tie, length side); R7 the cell register redefined by a
    smaller `i-bnew` before the call (F8 tie, cell side); R8 the comparison's operand
    redefined between the `i-prim` and its `tt-case` (F8 record); R9 a constant register
    rebound as a branch field, then returned at `[0, 9]` (F8 at a bind); R10 `n` re-tied to
    a larger cell after `i <i n`, the larger cell passed with `i` (F8 symbolic); R11 a
    `tt-len 0` argument tied to another cell (F7); R12 an unrefined register at a
    `tt-rng` parameter (`tal-sub?`); R13 `[0, 300]` at `[0, 255]` (`entails`); R14 a
    `tt-word` register at a `tt-rng` parameter (`tal-sub?`); R15 a `tt-len` result; R16 a
    `tt-rng` result with a symbolic fact; R17 `tt-len 5` in a three-parameter signature,
    and `tt-len 1` naming a `tt-i64` parameter; R18 `(tt-data "List" (tt-rng ...))` at a
    parameter (S4); R19 `i-blen` of a `tt-i64` register; R20 `(shr x b)` with `b` at
    `[1, 63]`, returned at `[0, 511]` (F4 shift amount).
  - Mutants, each convicted on its bracket: F1 dropped [P1]; F2's tie dropped [P8]; F3's
    tie dropped [P8b]; F4's `band` rule dropped [P2]; F4's shift amount read from `b`'s
    ceiling [R20]; F5's `<i` and `<=i` facts swapped [R2, P9]; the false branch given the
    true facts [R3]; the default given the true facts [R4]; F6 unseeded [P6, P8]; F7's tie
    check dropped [R11]; F7's substitution dropped [P9]; F7's result facts dropped [P7];
    F8's fact kill dropped [R5]; its length-side tie kill dropped [R6]; its cell-side tie
    kill dropped [R7]; its record kill dropped [R8]; F8 skipped at branch binds [R9]; its
    symbolic kill dropped [R10]; kill before compute [P10]; F10 dropped, a `tt-rng` result
    read as `tt-i64` [R1]; F10 reading `tal-ty=?` [P1, P2]; `entails` skipped [R13];
    `tt-word` meeting `tt-rng` [R14]; `tt-i64` meeting `tt-rng` [R12]; each signature
    clause dropped [R15, R16, R17, R18]; `i-blen` admitting any source [R19].
- **Step 3 rows** (the access rule; each accept row returns 42):
  - Accept. X1 a constant index into a cell made at a constant length; X2 an index narrowed
    by `<i` against `i-blen` of its cell; X3 `(band i 255)` into a cell whose length is
    guarded `256 <i n` once; X4 a parameter at `tt-len 0` passed `i-blen` of its cell by
    the caller, and an index below it; X5 a width-8 slot read at a constant index of a
    `Buf` whose `i-blen` has a constant floor; X7 a `bx-proved` `i-bput` into a `Bbuf`
    parameter at `tt-len`.
  - Refuse. Y1 a proved access with no fact (A2); Y2 the floor missing (A2); Y3 the bound
    from `<=i` (A2); Y4 an index below `len(q)` used on cell `p` (A2's tie); Y5 a `tt-word`
    handle (A1); X6a a width-2 slot read with `(hi + 1) * 2` one past the floor (A3); X6
    a width-8 slot read, index at `[0, 2^61]`, tied floor 16 (A3's cap, the product
    wrapping to 8); Y6 a hand-built `NFn` holding an `n-bget` at `bx-proved` handed to
    `emit-elf-m` (E1).
  - Agreement. Each accept row run by `tal-eval` and, after `erase-fn` and `reify`, as an
    ELF by `prog/zero-subject.chiral`'s pattern; both exit 42.
  - Mutants: A2's floor dropped [Y2]; A2 accepting a tie to any cell [Y4]; A1 admitting
    `tt-word` [Y5]; A3 reading `hi * w <= L` [X6a]; A3's cap dropped [X6]; E1 dropped
    [Y6]; the evaluator's `i-bget` reading index plus one [agreement on X1].
- **Step 4 rows** (after `E319`): accept a jump passing a proved register to a `tt-rng`
  parameter; accept a parameter fact naming another parameter, substituted; refuse an
  unrefined source at a `tt-rng` parameter; refuse a read whose fact was killed before the
  jump; accept and refuse `(tt-lin (tt-rng ...))` pairs by `entails`. Mutants: sources
  compared by `tal-ty=?`; substitution dropped; reads substituted; `tt-lin` pairs related
  without `entails`.
- **Step 5 rows** (after `LE56`; each block in a `(cat A)` module, run, exits 42): the
  step-3 accept rows as blocks. Refuse: B1 an open `i-bget`, and an open `i-sget`, while
  `tck-trapped` is empty; B2 a write into a `tt-bytes` parameter; B3 a width-2 slot write
  at index `-2` with a hole at `-1` and no floor; B4 an `i-prim "bget"`; B5 a block bound
  by a `prim2lib-table` row with a `tt-rng` parameter (Q15); B6 a proved access in a block
  B5 did not admit (E1); accept B7 the same block admitted. Mutants: the write-target
  clause dropped [B2]; the slot floor narrowed to a test for `-1` [B3]; `tck-trapped`
  holding `i-bget` [B1]; `i-prim "bget"` uncounted [B4]; Q15 dropped [B5]; E1's admitted
  set holding every label [B6].
- **Step 6 rows:** the census printed and compared with `census.tsv`, the constant accesses
  among the proved. Mutants: the census counting a proved access as open [census]; one
  library access the walk cannot prove written `bx-proved` on the scratch tree, refused by
  B5 at admission [census].
- **Images:** no emitted byte of any program moves at any step; every build converges at
  `C1 == C2`; Phase 58 moves only on re-pinned rows.
- **Done when:** Phase 143 is green with each landed step's rows, every mutant above
  convicted on its row, and the steps' pins unchanged elsewhere.

## 5. Residue and links

- **No addition rule, so a counted loop stays open.** Every system FD-214 reads that
  proves bounds carries one: DTAL and DML rewrite the counter's type after `add`, checked
  against a declared loop invariant (FD-214 §2), and eBPF adds with an overflow test
  (FD-214 §3, §4). This element has none (design question 6, `:358`), so a loop written as
  recursion passing `i + 1` meets a declared floor or `(s-lt, n)` no fact supports, and
  its accesses stay open, trapping once `N19` builds or holding the block at `(cat B)`
  before. The session runs a `revisit` of `LE64` on this after this SPEC lands; this file
  designs no rule.
- **A design citation to fix.** `LE64.md:304` gives Shape C's cost as "a fixpoint over
  recursion"; eBPF walks every path with no join, prunes by inclusion and stops at 1M
  processed instructions (FD-214 §5, §10 (a)). The cost reads truer as path count under a
  cap. A fix for that `revisit`; the call stands.
- **Not a fact source:** `i-bget`'s result lies in `[0, 255]` (`x64/mach.chiral:710-714`,
  `x-movzx-byte` at `:638`); the design's closed F-list holds no rule for it, so a byte used as a
  table index stays open. A question for the same `revisit`.
- **Deliberately unbuilt, with homes:** the trap, its evaluator half and `Bx` in the
  `Mach` (`enforcement/N19`, owed note (4) for the slot forms and the length word);
  `nb-bounds-fail` (`E176`); a linear sum (`E41`); the upper carrier and the length atom
  (`enforcement/N18`, `N22`); the guard form (`N76`, `LE49`); `ck-fn` on lowered output
  (`enforcement/N8`); upper refinements onto lowered accesses (`LE68`); the wildcard
  (`enforcement/N15`); speculation past a branch a fact rests on
  (`records/author-calls.md:656`, design question 14), where FD-214 §6 records eBPF still
  masking under Spectre v1.
- **Owed research:** PREVAIL, the join-based eBPF verifier, unread (FD-214, NOT FOUND).
- **Follow-on:** `LE56` (its element owes B3, B5, J and the typed library before steps 5
  and 6); `E319` (step 4); `LE68`.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE56`, `LE59`, `LE64`, `LE68`; `E330`,
  `E319`, `E334`, `E301`, `E336`, `E259`, `E275`, `E279`, `E9`, `E41`, `E176`;
  [[arcs/enforcement-arc]] `N8`, `N15`, `N17`, `N18`, `N19`, `N22`, `N76`;
  [[records/findings]] FD-63, FD-137, FD-175, FD-202, FD-214.

**FLAGs.** (1) Design question 12 orders the whole element after `LE56`; the code admits
steps 1 to 4 before it, and its stated reason reaches only steps 5 and 6. A `revisit` of
question 12 with this run as trigger decides whether steps 1 to 4 may land while `LE56`
waits on `:788`. (2) F2 needs `i-blen` to accept a carrier handle, which the checker
refuses today; the design's slot row and its `Bbuf` write target imply the widening and
do not state it. The SPEC audit confirms or sends it to the same `revisit`.

Next step: `pipeline-audit` at SPEC level.

⚑ *2026-11-18, the session: `E218`'s SPEC claimed Phase 142 at `3238c470`, before this SPEC landed, so this gate takes Phase 143, free across `docs/`, `records/`, `tools/`, `prog/` and `.planning/` at `605c9b47` (the first-free rule, `records/author-calls.md:73`).*
