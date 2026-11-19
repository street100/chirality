---
element: E319
slug: checked-continuation-primitive-lower-level
title: **The checked continuation, a primitive of the lower level**
design: arcs/parts/lowering-and-emit-LE52.md
status: audited
updated: 2026-11-18
---

# E319 SPEC: **The checked continuation, a primitive of the lower level**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE52.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `3760be8b`. Line numbers into the design are the file's own. §2's `lib/` lines
re-taken at `b10a2ac7`, 2026-11-18, after `E261`, `E314`, `E260`, `E269` and `E271` moved four
files; each moved line carries its `⚑`.

## 1. Deliverable

- **After this runs:** typed SSA, the erased form and `TCode` each carry a recursive group
  of continuations bound at a terminator and a jump to one. `ck-fn` checks every body once,
  under exactly its declared entry, and every jump against that entry, threading a label
  environment Δ and a linear set `L`; `TalTy` carries `tt-lin`. The evaluator runs a jump
  for one unit of fuel. The emitter lowers a jump to loads into the argument registers,
  stores into the parameter slots and one `jmp`. The placement certificate of `E301`
  carries each entry and compares at each jump. Phase 119 holds the rows and runs every
  mutant. No existing program's emitted bytes move, since nothing produces the forms until
  `E320`.
- **Chosen shape:** Shape B, Shape R2, Shape L1 (design `:239-253`). The entry is a
  register-file precondition, parameters and reads with their types, and the body is
  checked under it alone; one binding holds a group whose labels are visible in every body
  of the group and in the scope; the linear mark is a `TalTy` constructor. The form, the
  checker rule, the evaluator, the emit lowering and the certificate read are the design's
  (`:255-385`), and this file sequences them.
- **The four properties of `records/author-calls.md:775`, and where each is held:**
  - *never escapes*: a label is an `I64` held only in Δ, the emitter's label map and the
    evaluator's group chain; no instruction takes one as an operand, and a register
    numbered as a label is a register (`:312-317`, the escape rows of §4).
  - *tail-only*: `t-jump`, `n-jump` and `ti-jump` are terminators, so a jump has no
    non-tail position in any form.
  - *lexically scoped*: Δ is extended at `t-cont` for the scope and the bodies only and
    starts empty in `ck-fn`, GHC's reset at an unknown context (JOINPLDI17:375-376).
  - *a declared entry with `tt-lin`*: `Cont` declares `params` and `reads` with their
    types; the entry's linear values are its marked registers, and a jump compares the `L`
    it holds against them by equality.
- **The tree and the single walk:** each body is checked once at its binding and each jump
  costs one comparison per entry element, so the checked term stays a tree and `ck-fn` one
  forward walk; the back edge exists only in machine code.
- **A continuation's reads**, for every producer: the registers the body reads and does not
  define, each at its type. The binder environment is no substitute; `X18`'s audit found 37
  of 69 outlined continuations reading a temporary it misses
  (`docs/arcs/parts/emitted-speed-X18.md:440`, design question 10 as corrected at `:392`).
  This element checks reads and computes none: a body reading a register outside its entry
  refuses.
- **Non-goals:** a producer of the forms (`E320` for the non-tail case, `emitted-speed/X20`
  for loops, `emitted-speed/X22` for contification); marking the lowering's linear binders
  `tt-lin` (design question 9, a row owed); `ck-fn` on the shipping path
  (`enforcement/N8`); a two-phase move for parameters past six (`X20`'s, if a loop measures
  the need, design question 5); one-directional `tt-word` (`enforcement/N15`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/ssa.chiral:22-23`, `:40-42` | `TalTy` gains `tt-lin`; `Cont` joins the mutual `Block`/`TalTerm`/`Branch` group; `TalTerm` gains `t-cont`, `t-jump` | the three are separate `data` forms referring forward (`:40-42`), so a fourth fits; no `t-cont`, `t-jump`, `n-cont`, `n-jump`, `ti-cont`, `ti-jump`, `tt-lin` or `Cont` exists under `lib/` or `prog/`, and the kernel's `Term` constructors (`t-ann` to `t-var`) take none of them | agrees |
| `lib/lowering/tal/ir.chiral:46-52`; `lib/typing/erased-nf.chiral:45-51` | the erased forms nest pairs, "no mutual data" | `ir.chiral` states it (`:40-44`) and both carry a branch as `((tag, binds), code)`, `erased-nf.chiral:43-44` "exactly as tal-ir carries it" | agrees |
| every exhaustive walker over the three terminator sums | the `X18` walker census (`docs/arcs/parts/emitted-speed-X18.md:91`) and the ledger row's list | the kernel refuses a non-exhaustive case (`lib/typing/kernel.chiral:1756`, ⚑ `:1692` before `E261`, `E260`, `E269`, `E271`), so each site below fails to compile until it gains its arms. Over `TalTerm`: `compile-back.chiral:163` `bterm-calls`, `:311` `first-nonlowering-term`; `upper/eff-lower.chiral:83` `rc-term`; `upper/optimize.chiral:125` `fold-block`, `:167` `uses-block`, `:192` `dead-block`, `:227` `rmap-block`; `tal/check.chiral:308` `ck-term`; `tal/erase.chiral:371` `erase-term`, `:475` `tp-collect` (⚑ `:368`, `:472` before `E261`); `tal/eval.chiral:233` `eval-term` (⚑ `:231` before `E314`); `prog/optimizer-census.prog:106` `oc-unk-term`. Over `NCode`: `tal/reify.chiral:40`; `prog/e265-transparent.prog:58`. Over `TCode`: `compile-emit.chiral:245` `xe-code`, `:298` `xw-code`, `:377` `plib-code`, `:414` `blib-code` (⚑ `:242`, `:320`, `:357`, and no `xe-code`, before `E261` built `cross-entries` at `ac52688e`); `tal/sys-check.chiral:51`; `tal/ret-arity.chiral:27`, `:87`; `mach/emit-core.chiral:477` `emit-code`; `prog/e259-region-buffer.prog:76` | constrains: `tp-collect`, `xe-code` and the two gate programs are outside the ledger row's list; each gains its arms in the step that adds the forms |
| the call, syscall and arity walkers (`bterm-calls`, `xe-code`, `xw-code`, `plib-code`, `blib-code`, `ck-ti-code`, `ra-code`) | two arms each | each judges what a program calls or returns: `prune-fix` keeps a callee only if a block names it (`compile-back.chiral:208-218`), `xe-code` emits an entry for each crossing a program calls (`cross-entries`, `compile-emit.chiral:258-260`), `ck-ti-code` is the syscall chokepoint (Phase 5), `ra-code` the return count. `E334` step 3's judge walks `TCode` with no `_` arm (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:165-168`) and joins this class if it lands before step 1 | constrains: each recurses into the scope and into every body; a jump is a leaf with no call. A walker that skipped bodies would prune a callee only a body calls, leave a crossing only a body calls without its entry, or pass a syscall only a body makes. Gate rows W1, W2 and W6 and their mutants |
| `upper/optimize.chiral:125-146` `fold-block` | two arms | `fold` ships (`compile-back.chiral:251-254`) and carries a constant environment down the tree | constrains: the scope folds under the current environment and each body under an empty one, the emitter's rule for constants (design `:341`); a body is reached from every jump and no constant fact is proved at all of them. Gate row W3 |
| `upper/optimize.chiral:150-200` `uses-block`, `dead-block` | two arms | `uses` collects per block, with no label environment | constrains: `uses` threads Δ so that a jump counts its target's reads as uses, and `t-cont` adds each body's reads; a definition read only through an entry is otherwise dead. `dead` is reached only from `optimize` and `specialize` (`optimize.chiral:266`, `:273`), neither of which has a caller, so its row runs it from the gate program |
| `tal/erase.chiral:509-523` `erase-fn` (⚑ `:506-520` before `E261`) | `erase` two arms | the E265 transparent renaming collects pairs by `tp-collect` and renames the whole function by `rmap-block` (`:522`); `tp-twice` refuses a renamed register defined twice | constrains: `rmap-block` renames parameters, reads and sources and leaves labels alone; `tp-collect` counts each continuation parameter as a definition, so a rename that would merge one with another definition refuses. Gate row W4 |
| `tal/erase.chiral:220-231` `nt-walk` (⚑ `:218-228` as drafted; the def stood at `:221` at `3760be8b` too), `:299-303` `erase-instr` | `erase` arms over `TalTy` (`E301-rd-packed-SPEC.md:69`) | `nt-walk` decides whether the function holds a transparent type; `erase-instr`'s const case is exhaustive over `TalTy` | constrains: `nt-walk` looks under `tt-lin`, else a marked transparent value erases at the wrong representation; `erase-instr` refuses a marked constant, as `const-fits?` does (`check.chiral:191`) |
| the other `TalTy` cases: `check.chiral:197` `ck-con`'s annotation; `lower.chiral:219` `data-dn`; `erase.chiral:336` `is-unit-ty`; `upper/optimize.chiral:58` `tt-i64?` | not listed | each carries a `_` arm, so each compiles with `tt-lin` added and reads a marked type as its default | constrains: no arm owed, each default sound. `ck-con` refuses a marked constructor result, and no row needs one; question 9's producer row reopens it if it constructs a linear value. `data-dn` never meets a mark (question 9). `is-unit-ty` answers false on a crossing result no producer marks. `tt-i64?` leaves a marked value unfolded |
| `tal/check.chiral:47`, `:277-292` | `ck-block`, `ck-term`, `ck-branches` thread Δ and `L` | `ck-instrs` answers `TckR`, a register file alone; `ck-fn` answers `TckR` to the census (`prog/optimizer-census.prog:78`, `(tck-ok env)`) | constrains: the walk answers a new internal result carrying the file and `L`; `ck-fn` and `ck-prog` keep `TckR`, so the census does not move |
| `tal/check.chiral` names | new helpers | `check.chiral` is co-blobbed with `lower.chiral` in the census and its colliding names carry `tck-` until `E154` lands (PRB-44, `records/lenses/problems.md:614`, `:616`, `:620`) | constrains: every new def and data in `check.chiral` is `tck-` prefixed |
| `tal/check.chiral:68-77` `tal-ty=?`; `:139-146` `ck-scrut-dn`; `:225-243` the handles | `tt-lin` related only to itself; a marked scrutinee is used | `tal-ty=?`'s `tt-word` arm answers true for any right side; `ck-scrut-dn` reads `tt-data` and `tt-word` only; the handle checks call `tal-ty=?` against unmarked carriers | constrains: `tal-ty=?` cases on its left side over all five constructors with no `_` arm (`:69-77`), so adding `tt-lin` refuses the module until it gains the arm, which therefore lands with the form in step 1; the `tt-word` arm answers false on `tt-lin`; `ck-scrut-dn` reads the data name under `tt-lin`; the handles refuse a marked register through `tal-ty=?` with no edit, which the design's handle rule needs (`:281-288`) |
| `tal/check.chiral:57-60` `renv-get`; `:248-251` | a read redefined at its declared type before a jump is legal (design question 5) | `renv-get` answers the newest binding, `ck-instr` conses with no lookup, and `LE59`, which would have added a lookup, closed on its audit with PRB-221 retired (`docs/arcs/lowering-and-emit-arc.md:700`, `docs/arcs/parts/lowering-and-emit-LE59.md:273`) | agrees: the jump's read check by `renv-get` and `tal-ty=?` is the whole rule, and question 5 stands on the checker as built |
| `tal/eval.chiral:130-247` (⚑ `:130-245` before `E314`) | `eval-term` threads label to parameters and body | a body runs under the labels in scope at its binding; an entry holding its own environment would be recursive data | constrains: the label environment is a chain of groups, `(List (List Cont))`; a lookup answers the continuation and the chain from its group outward, and the body runs under that chain. Fuel falls at a jump by the `i-call` rule (`:171-177`) |
| `mach/emit-core.chiral:194-205` `emit-args-res` | loads every source before any store | it writes only argument registers, reads slots or the register already at its position, and with `stp k p_k` after it the move has no cycle (FD-188) | agrees |
| `mach/emit-core.chiral:146-150` `res-init`; `:477`, `:560-571` | a body's parameters resident with `rd-param` on | `res-init` maps slot k to register k at a function entry; `emit-code` carries no `rp` flag, only `emit-fn` sees it | constrains: a body's residency is `(p_k, k)` from a new helper, and `rp` reaches `emit-code` with the label map, so `rd-truthful` keeps every form on the slot path |
| `mach/emit-core.chiral:216-245`, `:369-447`, `:477-552` | the label map threads `emit-code`, `emit-branches`, `emit-fused-branches`, `emit-jtb-bodies`, `emit-fn` | all five recurse through `emit-code` and share the `lbl` counter returned in `EmitR` | agrees; the map holds label to asm label and parameter slots, innermost first |
| `mach/mach.chiral:31-69`; `x64/mach.chiral:1873`, `:1080-1088`; `listing/mach.chiral:61` | `Mach` gains `jmp`, each accessor one binder | 39 fields, three constructions (the record, `x64`, `listing`); `a-rel 5 e-jmp` already encodes a `jmp rel32` | agrees: `jmp` is appended last, `x64` emits `a-rel 5 e-jmp l` with no frame teardown, `listing` prints the line |
| `x64/mach.chiral:1877-1882` `stp` and `lda` past the sixth | `stp` and `lda` halt past six (design `:353-356`, from `mach.chiral:35-36`'s "may halt") | at HEAD `lda` halts and `stp` past five loads the caller's stack argument at `[rbp + stk-arg-disp ap]` (`:101`) and stores it, correct at a function's entry. At a jump `emit-args-res` (`emit-core.chiral:194-205`) runs every `lda` before any `stp`, so a seventh source halts at `lda 6` today, unless residency marks it at position 6, when `x-ldr` with `i = j` emits nothing (`x64/mach.chiral:1595-1603`). `E266`, which step 0 orders first, makes `lda`'s past-5 arm a store into the incoming area at the same address (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:77`, `:182`). After it, a seventh parameter reaches no halt: `lda 6` writes `[rbp+16]` and `stp 6` reads it back, so the body gets the right value and the write lands in the caller's frame wherever the function's own area does not cover it | constrains: the erasure refusal would be the only guard, upstream of the hazard and absent for `TCode` built without `erase-fn`. `emit-code` halts at a `ti-cont` holding a continuation of more than six parameters, naming the label and the count, as `tail-call-of` budgets six at the emitter (`emit-core.chiral:454-470`). Rows R7 and R7e, each with a mutant |
| the emitter at a jump | | no rule checks a jump's label or arity on the shipping path before `N8` | constrains: `emit-code` halts naming the label when it is absent from the map and when the source count differs from the parameter count, the only answers a lookup and a zip have other than a silent wrong move; with the six-parameter halt at `ti-cont`, every jump the emitter accepts places at most six values |
| `mach/asm-reloc.chiral:167-175`; `E310`'s label module | `$k<n>` from the shared counter, its spelling from `E310` | `E310` spells the closure family `#(k:i:j)` (`docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md:20-23`) | constrains: the kind `k` is taken; the continuation's label is `#(cont:n)` through a `lbl-cont` def in `lib/lowering/label.chiral`, from the same counter as `lbl-b` |
| `tal/erase.chiral` refusals | the seventh parameter refused by name at erasure, on `E303`'s carrier | `E303` puts `XR` on every erase result, `(xr-internal (why Str))` at the internal sites (`docs/elements/ledger.md:556`), and deletes `first-nonlowering-term` | constrains: the refusal is an `xr-internal` naming the function, the label and the count; with `E303` landed `first-nonlowering-term` is gone and owes no arm |
| `tools/test/samples/e39/corpus.tsv` (Phase 58) | "no emitted byte of an existing program moves" (design `:479-481`) | a root whose blob holds a moved module changes its blob hash, and its ELF where the module is linked; `E310` found `prog/prose-lint.prog:42` the one root importing `lowering/` (`E310-every-label-lowering-invents-one-SPEC.md:330-331`, re-recorded at `:213-214`, ⚑ `:199-200` before that SPEC's re-audit at `0572b1e8`), and it imports `lowering/compile-all` | constrains: re-measure at step 0 which rows' blobs hold a file this element touches; each of steps 1 to 4 re-pins exactly the rows its own files move, in its own commit, so Phase 58 stays green at every commit |

- **Constraints carried into §3:** `tp-collect`, `xe-code` and the two gate programs gain arms; the
  call, syscall and arity walkers recurse into every body; `fold` hands a body an empty
  environment; `uses` threads Δ; `rmap-block` renames entries; `nt-walk` sees under
  `tt-lin`; the checker's walk result is new and `tck-` prefixed; the evaluator's group
  chain; `rp` and the label map through `emit-code`; the emitter's three halts, the
  third a continuation past six parameters at `ti-cont`; `tal-ty=?`'s arm in step 1;
  `lbl-cont`; the refusal on `xr-internal`; the Phase 58 re-pin in each step that moves a
  pinned blob.
- **Refusals:** none. Every target admits Shape B, R2 and L1.
- **Prior art for the build's forks.** The body checked once under a label environment
  that resets at a function boundary is GHC's join point (FD-183 §1, §2,
  JOINPLDI17:375-376); the entry as a register-file precondition with forgetting is TAL's
  (FD-183 §4, TALTOPLAS:201-202, :4851). The jump's move follows FD-188: Rideau, Serpette
  and Leroy sequence a parallel move with one temporary used only on a cycle
  (PARMOVJAR:72-73, :176-178); here the argument registers stage every value, so each phase
  writes a set disjoint from what it reads, no cycle forms and no temporary is drawn, at one
  load and one store per parameter. The certificate's comparison at each jump is FD-202's
  inference, which no pinned source proves for an allocation validator. Query run this
  stage: `records/findings.md` for parallel move, parallel copy, sequentialization and the
  paper's authors, which found FD-188. Owed research is §5's.

## 3. Change plan (ordered, commit-sized)

Every step that touches `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new, test, promote, generations
from one blob until two consecutive agree, a non-empty check before every `cmp`, a stop at
`C4`. No step moves the emission of an existing program, so each converges at
`C1 == C2`; a step that does not is stopped and reported. A step whose files a Phase 58
row's blob holds re-pins that row in its own commit (§2). One lib-touching build in flight
at a time; a step built on an older base is re-run on HEAD before it lands.

### Step 0: preconditions (no commit)
- **Order.** This element builds after every element the design's question 11 names
  (`:393`): `LE51`'s definition; `E301` (`emitted-speed/X19`, another lane's, specced with
  no code), whose files the certificate half extends and whose `tt-sec` sits outermost
  with `tt-lin` under it, read after `tt-strip`; `E310`, whose module spells the label;
  `E303`, whose carrier the seventh-parameter refusal rides; `E294`, whose `tt-case` field
  every new `tt-case` arm matches; `E309`, `E316`, `E318`, `E264`, `E266`, `E267`, `E280`
  and `E83`, which share these files. Each arm this file adds to a walker one of them
  introduces is this element's (`docs/arcs/parts/emitted-speed-X22.md:625` for `E264`, ⚑ `:412` at this SPEC's audit).
  The whole element follows `E301`, steps 1 to 5 included, by question 11; step 6 is the
  one that reads `E301`'s files. `E320` and `emitted-speed/X22` follow this element
  (`X22` question 11, `docs/arcs/parts/emitted-speed-X22.md:622`, ⚑ `:409` at this SPEC's audit).
  `LE59` is closed and gates nothing; were a single-assignment rule ever reopened, it
  keeps a redefinition at the register's own type legal or reopens design question 5.
- **Order against `E334`** (`lowering-and-emit/LE54`, SPEC `audited`, unbuilt). Either
  order (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:162-168`).
  If `E334` steps 4 and 5 have landed when this element reaches step 4 or step 6, those
  steps carry `E334` step 6's content (`E334 SPEC:474-489`) as they state, and `E334`
  step 6 is void; otherwise `E334` step 6 carries it after this element. If `E334` step 3
  has landed before step 1, its judge's `TCode` walk is one of step 1's walkers (§2).
- **Order against `E336`** (`lowering-and-emit/LE55`, SPEC `audited`, unbuilt). Its step 8
  follows step 6 here. If step 6 lands after `E336` step 5 and before `E336` step 8, step 6
  carries `E336` step 8's entry clause, unless a commit of `E336` ahead of it does
  (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:172-177`).
  ⚑ The order named neither, and steps 4 and 6 carried neither's content; both SPECs,
  audited 2026-11-18, give this element a seat by order (§7), 2026-11-18.
- **Every cited line re-taken** at each step's base, by name: `E301`, `E266`, `E334` and
  other lanes' landings move `emit-core.chiral`, both Machs, `erase.chiral` and
  `compile-emit.chiral`.
- **Census.** Re-run the walker census of §2 at HEAD
  (`grep -rn '((tt-case\|((n-case\|((ti-tcase' lib prog`, 24 lines at `3760be8b`: the 22
  sites of §2 plus `emit-code`'s two inner matches at `emit-core.chiral:495`, `:523`; 25 at
  `b10a2ac7`, `E261`'s `xe-code` the new site;
  `fused-of :403` and the shape matchers with a `_` arm owe nothing) and the `TalTy` cases
  (`grep -rn '((tt-i64)\|((tt-data\|((tt-word)\|((tt-str)\|((tt-bytes)' lib prog`, 24
  lines in four files), and add every new site to the step that owns its sum.
- **Baseline.** The suite's totals line; Phases 5, 56, 58, 61, 70 green on their pins, and
  Phases 98 (`E301`) and 112 (`E310`), which step 0's order lands first, and 129 (`E334`)
  and 131 (`E336`) where they have landed; `tools/test/transparent.sh` and `tools/test/opt-census.sh` run directly, their
  outputs saved; the Phase 58 rows whose blobs hold a file of steps 1 to 6.

### Step 1: the forms, the walkers' arms, the label
- **Target:** `ssa.chiral` (`TalTy`, `Cont`, `TalTerm`), `erased-nf.chiral` (`NCode`),
  `ir.chiral` (`TCode`); every walker of §2's census with arms that recurse into the scope
  and each body (the call, syscall and arity walkers so); `rmap-block` over entries and
  sources; `uses`/`dead` threading Δ; `fold` with the empty body environment; `nt-walk`,
  `erase-instr`, `tal-ty=?` (`tt-lin` related only to `tt-lin`, the `tt-word` arm false on
  it), `ck-scrut-dn`, the lowering's `TalTy` cases at `lower.chiral:184-185`,
  `:364`, `:407` reading `tt-lin` (they never meet it, question 9); `erase-term` to
  `n-cont`/`n-jump` with the seventh-parameter `xr-internal`; `tp-collect` counting
  parameters as definitions; `reify-code`; `lbl-cont` in `lib/lowering/label.chiral`; the
  two gate programs' arms; `xe-code`; `E334`'s judge walk, if `E334` step 3 has landed.
- **Change:** the design's form (`:255-275`) with every walker total over it. The checker,
  evaluator and emitter arms answer a named refusal in this step and gain their rules in
  steps 2 to 4, so the tree compiles at every commit.
- **Size:** M, about 135 lines over 18 files.

### Step 2: the checker
- **Target:** `tal/check.chiral`: `targs=?` (`tal-ty=?` landed in step 1), a `tck-` walk result with the file
  and `L`, `ck-instrs`/`ck-block`/`ck-term`/`ck-branches` threading Δ and `L`, the use
  rule, the containment rule over every annotation, signature, entry and `DData` field
  type, `t-ret`'s empty `L`, `t-cont` and `t-jump` (design `:276-326`), `ck-fn` seeding Δ
  empty and `L` with the marked parameters.
- **Change:** as the design states it. Distinct labels in a group, distinct parameters
  disjoint from the reads, Δ innermost first, the read check by `renv-get` and `tal-ty=?`,
  `L` equal to the marked reads at a jump. `ck-fn` checks the `CEnv`'s data declarations
  once per call, since the census calls `ck-fn` and never `ck-prog`.
- **Size:** L, about 125 lines.

### Step 3: the evaluator
- **Target:** `tal/eval.chiral`: `eval-block`, `eval-term`, `eval-branches` and `tal-eval`
  carrying the group chain.
- **Change:** `t-cont` evaluates the scope with its group pushed; `t-jump` refuses at zero
  fuel with `r-oot`, gathers every source before it binds any parameter, binds them in the
  register file and evaluates the body under the chain from the target's group, with fuel
  less one.
- **Size:** M, about 35 lines.

### Step 4: the emitter and `Mach.jmp`
- **Target:** `mach/mach.chiral` (`jmp`, 40 accessors), `x64/mach.chiral`,
  `listing/mach.chiral`; `mach/emit-core.chiral`: `emit-code`, `emit-branches`,
  `emit-fused-branches`, `emit-jtb-bodies`, `emit-fn` threading the map and `rp`; a body
  residency helper; `ti-cont` and `ti-jump` arms.
- **Change:** `ti-cont` draws a label per continuation from `lbl`, emits the scope with the
  group in the map, then each label and body with the group in the map, an empty constant
  environment and, under `rp`, residency `(p_k, k)`. `ti-jump` is `emit-args-res` over the
  sources, `stp k p_k` per parameter, `jmp`; an absent label or a count mismatch halts by
  name, and `ti-cont` halts on a continuation of more than six parameters, naming the label
  and the count, before it draws a label (§2, the `stp` and `lda` row).
- **With `E334` steps 4 and 5 landed** (step 0), this step carries `E334` step 6's encoder
  half: `ti-jump` places its sources by `emit-args-res` against `(conv-at conv-own n 0)`,
  `n` the continuation's parameter count, and stores each by `stp` at that record's
  location; `ti-cont`'s halt past six reads the register count of `conv-own.args`. A1p's
  continuation leg joins `E334`'s Phase 129 (`E334 SPEC:518`): a probe def jumping to a
  six-parameter continuation. No jump exists at this step's base, so its sha256 is
  recorded from this step's emission and written into the commit with its origin; A1p's
  swap mutant (`conv-own` with `rdi` and `rsi` swapped) convicts it.
- **Size:** L, about 120 lines; with `E334` step 6's half, about 15 more and 10 of gate.

### Step 5: the gate, Phase 119
- **Target:** `tools/test/continuation.sh`, `prog/gate-continuation.chiral` (judge built by
  `judge_build`, `tools/test/judge.sh:51`), the typed and erased fixtures, the
  `run_phase 119` line, and the Phase 58 re-pin of any row this step's own files move.
- **Change:** §4's rows and mutants. The suite file is shared: its hunk is staged alone.
- **Size:** L, about 560 lines.

### Step 6: the certificate reads each entry (after `E301`)
- **Target:** `E301`'s `lib/lowering/mach/place.chiral`, `place-check.chiral` and the
  allocator (`docs/elements/specs/E301-rd-packed-SPEC.md:273-298`), and its packed walker.
- **Change:** design `:360-385`: `Cert` consumes one entry per continuation at `ti-cont`,
  each parameter, read and displaced callee-saved pseudo-register `-1 - r` located;
  `place-check` applies a jump step's `pre` moves, compares each at its entry location,
  refuses `pw-entry` on a mismatch and ends the path; each body walked once from its entry
  alone; `O10` holds a secret entry in a register; `cert-id` gives each entry its slots;
  the allocator reads a body's live-in off the entry. The packed walker lowers `ti-jump`
  by the step's moves and `jmp`. Phase 119 gains the certificate rows.
- **With `E334` step 5 landed** (step 0), `place-check` takes its table
  (`E334 SPEC:443`) and C3 walks each continuation body from its entry, so a kept
  register holds inside it; row P7 joins Phase 129 (`E334 SPEC:530`).
- **With `E336` step 5 landed** and no commit of `E336` ahead of this one carrying it
  (step 0), this step carries the entry
  clause: at each entry `Cert` names, in a def with L non-empty, each register the entry
  does not name enters `cs-dirty` and the flags dirty, and in a def with L empty every
  register enters clean (`E336 SPEC:385-387`). Row ZR15 joins Phase 131 with it
  (`E336 SPEC:487`), so the clause lands gated; `E336` step 8 then adds the jump clause
  and the allocator half alone.
- **Size:** M, about 85 lines and 60 of gate; with `E334` step 6's content about 10 more
  and 25 of gate; with `E336`'s entry clause about 8 more and 15 of gate.

## 4. Conformance gate

- **Baseline:** Phase 119 absent; the suite's totals line and the phases of step 0 green on
  their pins.
- **Expected:** Phase 119, "a continuation is checked once and jumped to as a tail
  (E319)", green with every row below and every mutant convicted on its named row; Phases
  5, 56, 61, 70, 98, 112 unchanged, and 129 and 131 where landed, green with the rows
  steps 4 and 6 add to them; Phase 58 moved only on the re-pinned rows;
  `transparent.sh` and `opt-census.sh` outputs identical to step 0's.
- **Named phase:** Phase 119, `tools/test/continuation.sh` behind
  `prog/gate-continuation.chiral`, every judgment native (`records/author-calls.md:545-546`),
  every row a run mutant or a `no-mutant:` line (`:549`).
- **What the gate checks before `N8`.** PRB-70 keeps `ck-fn` outside the compiler closure
  (`lib/lowering/compile-back.chiral:239-249`), so until `enforcement/N8` no shipping
  compile checks an entry's types, a read's type or the linear set. On the shipping path
  two properties hold by construction and two by refusal: *tail-only* by the terminator;
  *never escapes* and *lexically scoped* by the emitter's map, which holds only the groups
  enclosing a jump and halts on any other label; arity by the emitter's count halt, its
  six-parameter halt at `ti-cont` and the erasure refusal past six. The entry's types, the
  reads' types, a body's reads against its entry and the linear set are proved by `ck-fn`
  over this gate's hand-built fixtures and nowhere else. `tools/test/opt-census.sh`, run
  directly and registered as no phase, meets no continuation until `E320` produces one and
  no `tt-lin` until question 9's row marks one, so at this element it witnesses only that
  the new arms leave every existing verdict as it was. A producer's continuations meet
  `ck-fn` only where the producer's own gate runs it, which `E320` owes; until `N8` a
  shipped continuation whose entry is wrong is emitted as written.
- **Checker rows** (typed fixtures; `ck-fn` prints a verdict per `TFn`, compared in the
  judge, the `tools/test/tal-check.sh` idiom):
  - Accept: a two-arm case sharing one continuation, its result the parameter; a
    continuation nested in a body jumping to the outer; an unused one; a self-recursive
    countdown; a mutual pair; a linear register passed as a parameter; a linear register
    declared as a read and consumed in the body; a read redefined in the scope at its
    declared type before the jump; one label rebound in an inner group, the inner taken.
  - Refuse, by message: *escape*, a jump from a sibling arm to a continuation bound in the
    other arm, and a register operand numbered as a label (undefined register);
    *non-tail*, a function jumping to a label bound in another function (Δ empty);
    *mismatched entry*, a source of the wrong type, the wrong count, a read redefined at
    another type before the jump, a body reading a register outside its entry; *linear on
    one path only*, one arm consumes a linear register and jumps while the other jumps
    holding it, against an entry naming it and against one omitting it; a declared linear
    read the body never consumes; a linear register where `tt-word` is expected; two labels
    alike in one group; *containment*, a marked register packed by `i-con` into an
    unmarked type and dropped, an unmarked register of that type cased twice in nesting,
    `(tt-data "Lst" nil)` met by a list type holding `tt-lin`, a `DData` whose field holds
    such a type unmarked; a destination overwriting a register in `L`, unmarked and as a
    branch's field binder; a marked register at a slot handle.
  - Mutants, on a scratch `lib/` (`tools/test/tal-check.sh:98-104`), each convicted on the
    row in brackets: the label found in every group of the function [sibling escape];
    the body checked under the binding's file [outside read]; reads skipped at a jump
    [retyped read]; linear equality weakened to inclusion [omitting entry]; `tt-word`
    matching `tt-lin` [laundering]; outermost-first lookup [rebound label]; a use not
    removed from `L` [one-path]; the containment check dropped [double case].
- **Evaluator and emitter rows** (erased fixtures run as ELFs by the
  `prog/zero-subject.chiral` pattern, each exit compared with the evaluator's answer on the
  same typed fixture after `erase-fn` and `reify`, each typed fixture accepted by `ck-fn`
  first so the comparison runs on a checked program): a two-arm join; a loop swapping two
  parameters each iteration; a loop carrying seven values, six as parameters and one as a
  read redefined at its type each iteration; a mutual pair; a body reading a register the
  scope reused; each under `rd-truthful` and under `rd-param`. Mutants: the evaluator
  binding each parameter as it reads its source, on the scratch `lib/` [swap differs];
  through `tools/test/mutant.sh`, stores interleaved with loads [swap], the body given the
  scope's constants [reuse], a jump with no moves [join], the body residency `(k, k)` in
  place of `(p_k, k)` [swap under `rd-param`].
- **Refusal rows on the shipping path:** R7, a seventh parameter refused at erasure with
  the function, label and count named (mutant: the refusal removed, the emitter's
  six-parameter halt reached in its place); R7e, a hand-built `ti-cont` of seven
  parameters, its jump passing the seventh, handed to `emit-code` under `rd-truthful` and
  under `rd-param`, halting with the label and count named (mutant through
  `tools/test/mutant.sh`: the halt removed, the emission completing); an `n-jump` to an
  absent label and one with a count mismatch, each halting with its name (mutants: the
  lookup answering the first group; the count check removed, the zip stopping at the
  shorter list).
- **Walker rows**, each with a `tools/test/mutant.sh` mutant that skips bodies; a mutant
  scoring INERT moves to the scratch `lib/`:
  - W1: a callee called only from a continuation body survives `prune-fix` and the program
    runs.
  - W2: a syscall outside the manifest made only inside a body is refused by
    `ck-ti-code`.
  - W3: a body reached by two jumps whose read holds different constants answers as the
    evaluator does after `fold` (mutant: the scope's environment handed to the body).
  - W4: a read that is a transparent case's field register erases renamed and runs
    (mutant: `rmap-block` leaving reads unrenamed); a parameter colliding with a renamed
    register refuses through `tp-twice`.
  - W5: `dead` keeps a definition read only through a jump's target entry, run from the
    gate program (mutant: `uses` ignoring the target's reads).
  - W6: a crossing called only from a continuation body gets its entry from
    `cross-entries` and the program runs.
- **Certificate rows, at step 6:** `cert-id` on each emitter fixture passes `place-check`;
  a parameter entry differing from the jump's source location refuses `pw-entry`; a body
  walked from the scope's map admits a refusal fixture and is convicted; a secret
  parameter's entry in a slot refuses under `O10`. Where steps 4 and 6 carry `E334`
  step 6's content, A1p's continuation leg and P7 in Phase 129 (`E334 SPEC:518`, `:530`);
  where step 6 carries `E336`'s entry clause, ZR15 in Phase 131 (`E336 SPEC:487`), each
  with the mutant its row names.
- **Done when:** Phase 119 prints every row ok and every mutant convicted on its named row,
  the step 0 phases read as §4 expects, and the build converged at `C1 == C2` with the
  promoted compiler compiling the gate.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `ck-fn` on the shipping path: `enforcement/N8` (design question 7).
  - the producer marking the lowering's linear binders and porttype values `tt-lin`: a
    roster row owed for `lowering-and-emit` (design question 9).
  - a two-phase move for parameters past six: `emitted-speed/X20`, measured need 12 on the
    compiler (`docs/arcs/parts/emitted-speed-X22.md:444`, ⚑ `:404` at this SPEC's audit).
  - the parameter and read checks inherit `tal-ty=?`'s two-way `tt-word` wildcard
    (PRB-74): `enforcement/N15` (`records/author-calls.md:541`).
  - owed research, for `research` runs: how GHC's `-dlinear-core-lint` types a join
    point's linear free variables; whether any typed IR declares a linear set at a block
    entry; a pinned statement of the containment rule for a linear mark on types (Walker,
    ATTAPL chapter 1).
- **Follow-on:** `E320` (`emitted-speed/X18`), the first producer and the first to land
  after this element; `emitted-speed/X22`, designed, contification as continuation
  groups; `emitted-speed/X20`, open, loops; `enforcement/N76` and
  `errors-as-values/EV21`, the guard's failure path and cancel.
- **Related:** [[arcs/parts/lowering-and-emit-LE52]], [[arcs/lowering-and-emit-arc]]
  `LE51`, `LE54` (`E334`), `LE55` (`E336`), `LE56`, `LE59`; [[arcs/emitted-speed-arc]] `X18`, `X19` (`E301`), `X20`,
  `X22`; [[arcs/enforcement-arc]] `N8`, `N15`, `N76`; [[arcs/errors-as-values-arc]]
  `EV21`; `records/findings.md` FD-183, FD-188, FD-200, FD-201, FD-202;
  `records/author-calls.md:769`, `:775`, `:782`.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `HEAD` `8d59bdfa`. **Verdict: PASS.** No blocking FLAG.
`git diff --stat 3760be8b 8d59bdfa -- lib prog bin` is empty, so §2's reading stands.
Nothing is built: `lib/lowering/label.chiral`, `tools/test/continuation.sh` and
`prog/gate-continuation.chiral` are absent.

- **The `stp` guard, judged.** The draft read the erasure refusal as the only guard
  against a seventh parameter. At `HEAD` it is one of two on `rd-truthful`: `emit-args-res`
  runs `lda 6` before any `stp`, and `lda` halts past five. The draft's claim is wrong
  today and right after `E266`, which step 0 orders first and which turns `lda`'s past-5
  arm into a store at `[rbp + stk-arg-disp ap]`; `stp 6` then reads that word back, so the
  body is handed the right value while the write lands in the caller's frame wherever the
  function's own incoming area does not reach. `TCode` built without `erase-fn` would meet
  no guard. This is a gap in the element's own emitter, closed inside it by the halt the
  design assumed `stp` and `lda` already made, in the class of the draft's two other
  emitter halts and at the grain `tail-call-of` budgets six. It needs no PRB and no row of
  its own: §2's row is rewritten, step 4 carries the halt at `ti-cont`, and §4 adds R7e
  with a mutant, R7's mutant now landing on that halt. `mach.chiral:35`'s "may halt" on
  `stp` overstates what x64 does there, and `E266` rewrites `lda`'s half of it.
- **Step sizing and the build rule.** Each step is one commit and states the rule through
  §3's preamble. Two FIXes: `tal-ty=?` cases on its left side over all five constructors with
  no `_` arm, so step 1 could not compile `check.chiral` without its `tt-lin` arm, which
  moves there from step 2; and Phase 58's re-pin moves from step 5 into each step whose
  files a pinned blob holds, since `prog/prose-lint.prog:42` imports `lowering/compile-all`
  and step 1 already moves it.
- **Gate rows and mutants against the design.** Every row of design `:420-469` is in §4:
  escape (sibling arm, a register numbered as a label), non-tail (Δ empty at `ck-fn`),
  mismatched entry (type, count, retyped read, outside read), linear on one path (both
  mirrors), containment (four shapes and the two overwrites), the parallel move (the swap
  loop, stores interleaved, the evaluator binding as it reads). Each checker mutant runs on
  the scratch `lib/` (`check.chiral` is outside the closure, `tools/test/tal-check.sh:98-104`),
  each emitter mutant through `mutant.sh`. The rows the SPEC adds trace to §2 constraints
  (W1 to W5, R7, the halts). FIXes: the count halt had no mutant and gains one; each
  emitter fixture's typed source is accepted by `ck-fn` before the comparison.
- **Order.** `E301` is another lane's, `audited` with no code; question 11 puts the whole
  element after it, and step 0 now says steps 1 to 5 wait too. `E310` (`audited`, Phase
  112) spells the label and takes `#(k:i:j)`, so `#(cont:n)` is a new kind. `E320` and
  `X22` follow (`X22` question 11, `:409`; `E264`'s arms under this element, `:412`).
  `E266` is ordered first, which is what moves the `stp` judgment above.
- **Phase 119.** Free: `run_phase` lines at `HEAD` and in the working copy end at 100, no
  other SPEC, design or record claims 119, and 98 and 112 are `E301`'s and `E310`'s, now
  named so in step 0's baseline.
- **Before `N8`.** §4's paragraph now says what the census cannot see: no continuation
  before `E320` and no `tt-lin` before question 9's row, so the entry, read and linear
  checks stand on the gate's fixtures alone, and a shipped continuation with a wrong entry
  is emitted as written until `N8`.
- **Citation truth.** Opened at `HEAD`: `ssa.chiral:20-45`; `ir.chiral:38-54`;
  `erased-nf.chiral:43-52`; `kernel.chiral:1692`; the 22 walker sites of §2 and the census
  greps; `compile-back.chiral:209`, `:218`, `:239-249`, `:251-254`; `optimize.chiral:58`,
  `:125`, `:167`, `:192`, `:227`, `:266`, `:273`; `erase.chiral:220-231`, `:297-303`,
  `:336`, `:506-519`; `check.chiral:46-96`, `:139-149`, `:191`, `:197`, `:222-242`,
  `:248-251`, `:277-291`, `:308`, `:346-349`; `eval.chiral:129-177`;
  `emit-core.chiral:146-150`, `:194-205`, `:220`, `:369-447`, `:454-470`, `:477-571`;
  `mach.chiral:31-69`; `x64/mach.chiral:101`, `:1080-1088`, `:1595-1603`, `:1873-1882`;
  `listing/mach.chiral:61`; `asm-reloc.chiral:167-175`; `lower.chiral:184-185`, `:219`,
  `:364`, `:407`; `optimizer-census.prog:76-79`, `:106`; `judge.sh:51`;
  `tal-check.sh:98-104`; `working-discipline.md:15-72`; `author-calls.md:541`, `:545-546`,
  `:549`, `:769`, `:775`, `:782`; E301 SPEC `:69`, `:273-298`; E310 SPEC `:20-23`,
  `:199-200`, `:311-312`; E266 SPEC `:77`, `:182`; X18 `:91`, `:440`; X22 `:404`, `:409`,
  `:412`; arc `:700`; LE59 `:273`; `PARMOVJAR:72-73`, `:176-178`; `JOINPLDI17:375-376`;
  `TALTOPLAS:201-202`, `:4851`. FIXed: X18 `:68` to `:91`; X22 `:365` to `:404` and `:373`
  to `:412`; E310 `:53` to `:311-312`; `problems.md:616` to PRB-44 at `:614-620`;
  `x64/mach.chiral:1873-1877` to `:1877-1882`; `erased-nf.chiral` carries the nesting and
  `ir.chiral` alone states "no mutual data". §2 gains a row for the four `TalTy` cases with
  a `_` arm, each default sound, and step 0 a census of `TalTy` cases.
- **Residue.** `E320` is minted (`docs/elements/ledger.md:573`); every other name in §5 is
  a roster row. The owed research stands as §5 states it.

**Next step:** implement step 0, once `E301`, `E310`, `E303` and the rest of step 0's order
have landed.

## 7. Revisit against `E334`'s and `E336`'s SPECs and the landings, 2026-11-18

Triggers: `docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md`, audited,
whose step 6 makes this element's slot-path jump read `conv-own` and whose row P7 covers a
continuation (`:474-489`, `:530`), carried by whichever element builds second (`:162-168`);
`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md`, audited, whose step 0
names the interval in which this element's step 6 must carry an entry clause and says this
SPEC does not yet (`:172-177`, `:538-540`); and the landings since the audit, `E261`
(`ac52688e`), `E314` (`7ca76a97`), `E260` (`2409f649`), `E322` (`6fd43edc`), `E269`
(`00c32fdd`) and `E271` (`b3f9e7ea`), every cited line re-taken at `b10a2ac7`. Records rows
LE-17 (`E334` and the landings) and LE-18 (`E336`).

**Verdict: AMEND.** Shapes B, R2 and L1 stand and Phase 119 is free. Details moved, each
marked ⚑ above.

- **`E334`.** Step 0 gains the order; step 4 carries the encoder half when `E334` steps 4
  and 5 are in, step 6 the C3 walk over bodies and P7. One detail is forced here: A1p's
  continuation leg records its bytes at the step's base, before the edit, which holds when
  `E334` builds second; built here, no jump exists at that base, so the sha256 comes from
  this step's emission with its origin in the commit, and the swap mutant convicts it. If
  `E334` step 3 lands first, its judge's walk is a call walker of §2.
- **`E336`.** Step 6 carries the entry clause in the interval, with ZR15, which convicts
  the defect the clause closes. `E336`'s step 0 says ZR15 does not run until its step 8;
  carried here, it runs from step 6, a sentence for `E336`'s next touch.
- **Lines.** `E261` moved `compile-emit.chiral` (`xw-code`, `plib-code`, `blib-code`) and
  `erase.chiral` (`erase-term`, `tp-collect`, `erase-fn`, `rmap-block`'s call); `E314` moved
  `eval.chiral`; `E260`, `E261`, `E269` and `E271` moved the kernel's exhaustiveness refusal
  to `kernel.chiral:1756`. `nt-walk` was cited two lines early from the draft. `E310`'s
  re-audit moved its corpus paragraph to `:213-214`, and `X22`'s revisions moved `:404`,
  `:409`, `:412` to `:444`, `:622`, `:625`. `E322`'s landing touches no cited file. Every
  other cited line holds: `compile-back`, `optimize`, `eff-lower`, `check`, `ssa`, `ir`,
  `erased-nf`, `reify`, `sys-check`, `ret-arity`, `lower`, `emit-core`, the three Machs,
  `asm-reloc`, the three census programs, `judge.sh`, `tal-check.sh`, `E266 SPEC:77`,
  `:182`, `X18:91`, `:440`, the arc's `:700`, `author-calls.md` and `problems.md:614-620`.
- **The census.** 25 lines where the audit found 24: `E261`'s `xe-code`, the walker
  `cross-entries` folds over `TCode`, a call walker. It gains its arms in step 1 and row
  W6; skipping a body would leave a crossing only a body calls without its entry. The
  `TalTy` census holds at 24 lines in four files.
- **Outside this revisit.** `E330` moves `lib/lowering/tal/` to `lower/` and renames
  `TalTy` to `LowerTy` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:376-432`);
  `E334` and `E336` both read their paths through it and this SPEC names it nowhere.

**Next step:** unchanged, implement step 0 once its order has landed.
