---
element: E363
slug: upper-refinements-carried-into-lowered
title: **Upper refinements carried into lowered code**
design: arcs/parts/lowering-and-emit-LE68.md
status: audited
updated: 2026-11-19
---

# E363 SPEC: **Upper refinements carried into lowered code**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE68.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `bda6cae9`, 2026-11-19, by reading alone: another agent holds the build lock
(`E310`), so nothing here was compiled or run. `git status --short lib/` is empty at that
HEAD. Paths stand under `lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and
renames `TalTy`, `TalSig` and `tal-ty=?` to `LowerTy`, `LowerSig` and `lower-ty=?`
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`), so this file's
`tal-sub?` is `lower-sub?` once `E330` lands. `E346`'s forms, facts F1 to F12, access rules
A1 to A3, `tck-sig-wf` and judge E1 are cited from its SPEC
(`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md`, `status: audited`), since
none of them exists under `lib/` yet. Design lines are the design file's own, re-taken at HEAD
`39eea732` after the revisit `records/lowering-and-emit.md` LE-24 (`aa8bc3c1`) amended T6, G2
and C3; `lib/` is unchanged since `bda6cae9`.

## 1. Deliverable

- **After this runs:** each `(refine I64 atoms)` at a def's parameter or result, at a
  loader-fixed prim's result and at a constructor field reaches the lowered signature as
  `E346`'s `tt-rng`, re-keyed to lowered positions; each carrier's `I64` index reaches it as
  `tt-ix`; each erased `I64` binder a carried fact or capacity names keeps a `tt-ghost`
  register numbered below zero, outside `nregs` and the SSA numbering, which `erase` drops
  before `nparams`; a kept `I64` variable passed at a callee's ghost seat reaches it as a
  ghost copy `(i-gcopy g r)`, which the walk aliases to `r` and `erase` drops; `ck-fn`'s walk ties a handle to its capacity (C1 to C3), meets every
  carried seat (F7c, F7k, F10e, F10c, F7e, F3e) and proves an access against a capacity by
  the carrier's extent law (A4); a settle step between `opt-tfns` and `filter-erasable`
  proposes every access `bx-proved`, weakens each carried seat a call, return or
  construction fails until a round weakens nothing, bases every seat of the entry, of a
  def used as a value, of a dispatcher arm and of a function `enforcement/N8` leaves
  unchecked, and keeps `bx-proved` only where the last walk accepted it; `bget` lowers to
  `i-bget`; E1 admits every function `ck-fn` checked on the shipping path. Phase 164 holds
  every row and runs every mutant. No emitted byte moves.
- **Chosen shape:** Shape B with Shape G1 and Shape S1 (design §5, `:331-340`, questions 1
  to 3 at `:344-346`). The forms, the translation T1 to T9, the walk's rules and the settle
  step S are the design's §5a (`:363-503`); this file sequences them and states what the
  live files force on them.
- **Non-goals:** the trap (`enforcement/N19`); `ck-fn`'s call site on the shipping path and
  the set it leaves unchecked (`enforcement/N8`); the upper carriers for `bget`, `bslice`
  and `str-sub` (`enforcement/N18`, `N22`); a carrier's element refinement
  (`lowering-and-emit/LE71`, after `enforcement/N15`); a proved library call lowered to a
  check-free entry (`lowering-and-emit/LE72`); the typed library and connector J
  (`lowering-and-emit/LE56`); a linear sum of atoms (`E41`); speculation
  (`records/author-calls.md:656`). `records/author-calls.md:796` is unreviewed and
  DEFERRED by the design (question 11, `:354`): the forms, the walk and S read the same
  under each of its options, and only the owner column of a census row moves with it.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/lowspec.chiral:30-33`, `:38-49`, `:56-57` | T1 to T5 write `tt-rng`, `tt-ix` and `tt-ghost` into `talsig` and `DCtor` (`:426-430`) | the front and the back meet only through `lowspec`'s neutral forms ("distinct colliding types", `:58-63`): `NTalTy` has five arms and no refinement, `NCore` no ghost argument, `NDef` no ghost list. `compile-back.chiral:26-32` maps `NTalTy` to `TalTy` exhaustively | constrains: `NTalTy` gains `(nt-rng (c Constraint))`, `(nt-ix (i NIx))` with `NIx := (nx-pos (k I64)) \| (nx-capof (k I64)) \| (nx-const (v I64))`, and `(nt-ghost)`; `lowspec` imports `typing/refine`, already in the front's closure through `lib/surface/syntax.chiral:9` and in the back's through `E346`'s `ssa.chiral` import; `ntalty->talty` gains the three arms. The exhaustive `NTalTy` printers in `prog/e185-apply-word.prog`, `prog/e186-capture-fields.prog:71-75` and `prog/e256-closure-dispatch.prog:39-43` (Phases 25, 26, 57) gain them |
| `compile-front.chiral:99` | T1 takes "the kernel's `Constraint` for the atoms" (`:426`) | the atoms are `(List RfAtom)`, `(r-atom op operand)` over a `Term` (`lib/surface/syntax.chiral:17`, `:38`); the kernel's own fold is `fold-atoms` (`lib/typing/kernel.chiral:1783-1793`): a literal operand to `c-atom`, a bare neutral `n-var lvl` to `c-sym-atom` keyed by level, any other operand `none`. `compile-front` already calls `eval-term` (`:78`) | constrains: T1 calls `fold-atoms` over an env of `fresh` neutrals (`kernel.chiral:600`), one per enclosing Pi binder innermost first, so each level is that binder's position over all binders, the numbering `ty-erased` uses (`:207-210`); the level is then re-keyed to the kept position or ghost index, and a fact naming any other binder is dropped (T1). A `none` fold lowers the seat at its base. The `Constraint` is the kernel's own reading, and the translation stays untrusted (FD-175 §1) |
| `compile-front.chiral:81-85`, `:111-120` | T4 finds "a carrier's `I64` index argument" by `kval-index?` (`:429`) | the kind map keeps one `Bool` per parameter; `kval-index?` is true for every value kind, so `Buf`'s `s : Region` and `n : I64` are both index flags (`:72-75`), and `term->ntalty-targs` writes `(nt-word)` at each | constrains: T4 applies only at the five carriers `Buf`, `Hbuf`, `Bbuf`, `Arr`, `Harr`, and only at the argument whose kind evaluates to `(v-primty "I64")`; `kmap-of` gains a second flag list naming the `I64` index parameters. Every other index argument, a `Region` among them, stays `(nt-word)`. Needles quote these lines: Phase 26's M4 the `t-tcon` arm's `(term->ntalty-targs km (kmap-get km dn) args)` (`tools/test/capture-fields.sh:240-241`), and `E243`'s Phase 46 (SPEC `audited`, ledger `design`) MA, MD, ME and M1 that call, `term->ntalty-targs`'s `h` line and `kind-univ?` (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:328-344`). T4 reads the second list through a helper of its own, as `E243` reads its flags (`E243 SPEC:192-195`), so each needle still matches once, or step 3 re-spells it in the same commit |
| `compile-front.chiral:147-183`, `:132-133` | T6 passes a ghost argument at each callee ghost seat (`:431`) | erased arguments are dropped in the front by `tnc-keep` at the callee's `emap` positions, so the lowering never sees them; an erased argument may be a type `Term` that does not convert to `NCore` | constrains: a second map `gmap`, a global to its ghost positions (a subset of its `emap` positions), is built before any body converts; `tnc-keep` converts an argument at a ghost position to `(nc-gvar ix)` for a bare `t-var`, `(nc-glit v)` for a literal and `(nc-gnone)` for anything else, and appends the ghost arguments after the kept ones in binder order, matching T5's seat order. `LCore` (`lower.chiral:116-122`) gains `lc-gvar`, `lc-glit`, `lc-gnone`, mapped by `ncore->core` (`compile-back.chiral:39-51`); `clits-nc` (`:103-115`) and `expr` (`lower.chiral:288-316`) gain arms, `expr`'s refusing a ghost argument outside a ghost seat |
| `lib/lowering/upper/closconv.chiral:1418-1422`, `:1063-1069`; `compile-front.chiral:482-497` | T8 bases "the entry, a def used as a value, a dispatcher arm" before S (`:433`) | closure conversion runs before the peel; a dispatcher arm calls a value-used def with its erased arguments already skipped (`u-avars`), or inlines its body (`arm-body`), so no `Term` exists at a dispatcher call site for a ghost argument. FD-228's obligation: Why3 and F\* keep a unit seat for partial application (`GHOSTCAV14:487-492`, `FSTARGHOST:106`), and E363 drops the seat before `nparams` | constrains, **the order T8 before T5**: `bridge-sig` computes the set V before `gmap`: the entry name, every `$applyn` def, every global a `$applyn` body calls as a head, every global that occurs in a `Term` outside head position. A def in V takes no ghost position at all, so T5 appends nothing to it and a result fact naming one of its erased binders is dropped by T1; its parameters lower at their base. Row V1 and its mutant (T5 before T8) convict the other order |
| `lib/lowering/upper/lower.chiral:124`, `:161`, 16 `(st ...)` patterns | ghosts from "a counter of their own in `St`" (`:386-388`) | `St` is `(st nreg extra fns ncase name)`; `ssa-fresh` numbers from 0 and `build-outline` reseeds `(st 0 ...)` per TFn | constrains: `St` gains the ghost counter, the ghost map (all-binder position to ghost register) and the TFn's carried parameter types by all-binder position; ghost `j` of a TFn is register `-(j + 1)`. The 16 patterns gain the fields. Negative ids are confirmed free: no register below 0 exists in `lower`, `optimize`, `erase`, `reify`, `check` or `emit-core` today (grep, 2026-11-19), `check.chiral`'s register file is an association list keyed by `I64` (`:46`), and `bbuf-used`'s `-1` is a constant value (`lower.chiral:240`) |
| `lower.chiral:288-316`, `:338-346`, `:367-377` | T7: an outlined block's parameters "take the binders' carried types" (`:432`) | the env's types flow into `outline`'s block parameters (`map-snd env`) and into every `er-ok` a variable answers; `emit-call` writes the callee's `ret` as the `i-call` annotation and as the destination's env type; `expr-args` hands the callee's domain to `expr` as `expected`, which `expr-case` hands to `outline` as the block's result | constrains: the env holds base types throughout (a helper `tt-base`: `tt-rng` to `tt-i64`, `tt-ix` to `tt-word` inside a carrier's arguments); `expected`, the `i-call` annotation and every `er-ok` type are base, so no callee-keyed symbolic fact lands in a caller's register or in an outlined block's declared result; F7 and F7e read the callee's carried result from its signature. T7 takes the carried type of each env entry that is one of the TFn's own binders (env index below `total`, `build-binders` at `:454-466`), its symbolic keys re-keyed from kept position to env index, which is the block's position, and ghost `j` to the block's ghost `j`; every other block parameter is base, and the block's ghosts are the parent's in order, appended after the scrutinee |
| `lower.chiral:317-327` `expr-args`; `compile-back.chiral:84-89` `def-sigs`; `lower.chiral:468-476` `compile-fn` | ghost seats follow the kept parameters (`:386-399`) | `expr-args` walks the domains and the arguments in step; `def-sigs` and `compile-fn` read `params` as the kept list | constrains: `NDef` gains `ghosts (List I64)`, all-binder positions in order; `def-sigs` and `compile-fn` append one `(tt-ghost)` per ghost to `params`; `expr-args` at a `tt-ghost` domain takes a ghost argument (T6, design `:431`): `lc-gvar ix` whose binder holds a ghost in `St`'s ghost map gives that ghost; `lc-gvar ix` whose env entry is a register `r` at `tt-i64` gives `(i-gcopy g r)`, an erased `let`'s placeholder among them (`lower.chiral:309-310`, `:394-395`, defined `(i-const r (tt-i64) 0)`), whose copy G2 pins `[0, 0]` (the next row says why that forges nothing); `lc-gvar ix` at any other env type, the EN-14 placeholder's `tt-word` (`lower.chiral:460-461`) among them, and `lc-gnone` give `(i-ghost g)`; `lc-glit v` gives `(i-const g (tt-ghost) v)`; `g` is a fresh ghost from `St`'s counter. The 14 `ndef` patterns (`compile-back` 5, `compile-front` 3, `lowspec` 1, `prog/e185-apply-word.prog` 2, `prog/e188-apply-spine.prog` 2, `prog/e259-region-buffer.prog` 1, `prog/optimizer-census.prog` 1) gain the field, and so does Phase 25's mutant needle M5, which quotes `compile-front.chiral:272`'s `(some (ndef name sptys ret (ty-erased ty 0) nb))` and must match once (`tools/test/apply-word.sh:257-260`, `:320`) |
| T6's kept-variable arm (`:431`) and G2's copy (`:441`), as LE-24 amended them, against `tal-sub?` (`:367-370`) and the refuse row "a value at a ghost seat" (`:580-581`) | a kept variable passed at a ghost seat reaches it as `(i-gcopy g r)`, a fresh ghost `g` the walk aliases to `r` | `erase-instr`'s `i-call` arm has no callee signature (`erase.chiral:306-310`), so a ghost source is known by its number alone; a value register at a ghost seat would survive erasure and move the call's arity and bytes. The copy's `g` is below 0, so every source at a ghost seat stays below 0 and the filter by number stays complete | agrees: T6 writes `i-gcopy` only for an env entry at `tt-i64` (the `expr-args` row above); the EN-14 placeholder (`tt-word`) and every other term take `(i-ghost g)`, which pins nothing. G2 accepts the copy only from a non-ghost source at `tt-i64` or `tt-rng`, gives `g` the source's interval and the alias `g = r` in the tie table; C3 drops the alias when `r` is redefined; F7, F7c, F7e, F7k and `tal-sub?`'s `tt-ix` substitution read an aliased ghost as `r` (design `:444-447`). No value register stands at a ghost seat, so the refuse row stands. LE-24 counts zero call sites at HEAD that pass a kept variable at a ghost seat (`t2_carried.prog:18-19` pass literals); the copy keeps the capacity-generic idiom (`lib/memory/mem-linear.chiral:21-23`) provable for a run-time capacity. A copy's interval is a fact about `r` at the call, never about the upper binder, and none is needed: `seed-params` gives a callee's ghost no fact, every fact the callee holds about it comes from its own seats and capacity ties, and the call meets each of them under the substitution F7e then applies (F7, F7c, F7k, the alias read at each), so F7e instantiates a fact the callee proved for every value meeting its seats, as DML instantiates a `Π` index at a call (`XITHESIS98:6721`) and Liquid Types substitutes `[e2/x]T` (`LIQUID08:368`, FD-235). An erased `let`'s placeholder holds 0 at run time, the value its copy is pinned to, so the copy forges nothing; it meets every seat `i-ghost` meets and also the atoms 0 satisfies. The kernel's `let` binds its variable opaque (`ctx-bind q vty c`, `lib/typing/kernel.chiral:1270-1275`), so the upper program meets a seat fact naming an erased `let`'s binder only with a value typed against that binder: a literal and a value of a converted index are refused, a prim's result is admitted, and T2 drops that prim's fact, so the copy's `[0, 0]` is met alone and S weakens the callee's atom (row D9; `records/lowering-and-emit.md` LE-28) |
| `erase.chiral:298-303`, `:306-310`, `:338-361`, `:502-506`, `:434-452` | `erase` drops ghost parameters, arguments, constants and copies; `nparams` counts kept only (`:391-399`) | `erase-instr`'s `i-const` arm is exhaustive over `TalTy` and its outer case over `Instr` (`:294-326`); `erase-fn-code` writes `(nlen TalTy params)` as `nparams`; `tp-instr` is exhaustive over `Instr`. Phase 65's mutant MN9 quotes the `i-call` arm's `(_ (xi-ok (n-calln dsts f srcs)))))))` (`tools/test/n-ary-return.sh:130`) | constrains: `erase-instr-onto` drops `i-ghost`, `i-gcopy` and a `tt-ghost` `i-const` onto the tail, beside `E265`'s transparent drop; `erase-instr`'s `i-call` arm filters every source below 0, and MN9's needle is re-spelled with it; `erase-instr` gains `i-ghost` and `i-gcopy` arms and its `i-const` `tt-ghost` and `tt-ix` arms, each answering `xi-err` (unreachable past `erase-instr-onto`); `erase-fn-code` counts parameters other than `tt-ghost`; `tp-instr` gains `i-ghost` and `i-gcopy` arms defining nothing it renames |
| `lib/lowering/upper/optimize.chiral:100-111`, `:150-161`, `:174-188`, `:208-219`, `:259-267`; `eval.chiral:165-221`; `check.chiral:272` | `i-ghost` and `i-gcopy` get "the arm in every walk over `Instr`" (`:284-288` of the design's G1 costs); `uses-instr` counts no use of a copy's source and `dead` rewrites a copy of an unused source to `i-ghost` (`:378-385`) | `fold-instr`, `uses-instr`, the renamer `rmap-instr`, `eval-instr` and the walk are exhaustive; `fold-instr` folds an `i-const` only at `tt-i64` (`:102`), so a ghost constant is never propagated; `droppable?` keeps any form under `_` (`:176-182`); `first-nonlowering-instr` passes it under `_` (`compile-back.chiral:301-308`). `dead` and `specialize` are off the shipping path (`compile-back.chiral:229-237`); `specialize-raw` numbers parameters by position over the whole `params` list (`optimize.chiral:261`), so a ghost seat there would remap body register `k`. `tal-eval` seeds argument `i` at register `i` and `i-call` gathers every source (`eval.chiral:147-148`, `:171-176`), and its callers evaluate hand-built TFns (`prog/e263-n-ary-return.prog:97`). Phase 116's mutant M23 quotes the whole of `eval-instr` (`tools/test/samples/e314/mut/M23.new`, used at `tools/test/guard-audit.sh:101`, `:144`) | constrains: arms at the six exhaustive sites (`fold-instr`, `uses-instr`, `rmap-instr`, `eval-instr`, the walk, `erase-instr` of the `erase` row above), `tp-instr` beside them: `fold-instr` passes both through; `uses-instr` adds nothing for either; `rmap-instr` renames a copy's source and leaves its ghost; `eval-instr` sets nothing for either and its `i-call` gathers only sources at or above 0, as `erase` filters them; `drop-dead` rewrites `(i-gcopy g r)` to `(i-ghost g)` where `r` is outside the used set; `specialize-raw` ranges over the parameters other than `tt-ghost` and keeps the ghost seats appended. `fold` never rewrites a ghost, and the renamer leaves negative registers alone because no renaming pair names one. M23's `.new` and `.old` texts gain the two arms with `eval-instr` |
| `compile-back.chiral:65-72`, the three seal exits at `:68-70` | the two exits answering an indexed carrier take `ix-capof 0` (question 8, `:351`) | the exits are hand-written `talsig` rows with `(tt-data "Buf" nil)` and `(tt-data "Arr" nil)`, no type arguments | constrains: `seal-arr exit` and `seal-harr exit` spell their carriers' arguments as the kind map lowers them, with `(tt-ix (ix-capof 0))` at the `I64` index (`Arr`'s second, `Harr`'s first, per `lib/module/loader.chiral:601-607`); `seal-bytes exit` answers `Bytes` and carries none |
| `lib/module/loader.chiral:566`, `:619-630`; `compile-front.chiral:465-471` | T2 carries a prim's result for "a name `load-extern-buf` fixes" (`:427`) | the fixed set is `buf-fixed-ty`'s domain; `prim->n` lowers every prim's result through `term->ntalty`, whose refine arm drops the atoms | constrains: `prim->n` carries the result's refinement and indices only where `(buf-fixed-ty nm)` is `some`, so the trust set keeps one home; a prim takes no ghost position, and a prim result fact naming an erased binder is dropped |
| T3 (`:428`) in `compile-back` | a field interval installs at a branch bind "only for a data type no prim's result type reaches" | `back-program` holds the `NPrim` list and the `NData` list together (`:341-350`) | agrees: `back-program` computes the reached set over `nprims->table` and `prim-table` results, closed through field types, before `ndatas->ddatas`; a field of a reached type lowers at its base |
| `E346` `tck-sig-wf` (`E346 SPEC:210-214`) and S4 (`:75`) | step 1 of the design carries the types and the weakening, step 2 the seat rules F7c, F7k, F10e, F10c, F7e, F3e (`:635-639`) | `tck-sig-wf` refuses a refined type inside a `tt-data` argument and a `tt-rng` result holding a symbolic fact; the walk meets a seat only by the rules that read it | constrains the order: the forms' exemptions in `tck-sig-wf` (a `tt-ix` at a carrier's index argument; a symbolic result fact under F10e) and the seat rules land with the ties C1 to C3, before the translation writes the types; otherwise every carried `tt-ix` and symbolic result would reach `ck-fn` with no rule to meet it. Question 16's two constraints hold (`:359`): the weakening lands with the types (step 3), and the marks land with E1's widened set (step 4) |
| `E346 SPEC:82`, `:288-301` | S.2 walks with `tck-fn-acc`, built here where `E346` step 5 has not landed (`:476-480`) | `E346` places `tck-fn-acc` in its step 5, after `LE56` | constrains: step 2 builds `tck-fn-acc` with the per-seat verdicts beside the per-access ones; whichever of this element and `E346` step 5 lands second reuses it |
| `compile-back.chiral:236-275` `opt-tfns`, `lower-pool`; `tools/test/tal-check.sh:85`, `:402` (G18) | S sits after `opt-tfns` over the whole pool, before `filter-erasable` (question 12, `:355`) | `lower-pool`'s `nil` arm is `(filter-erasable datas (rev-tfn-onto acc nil))`, the one point where every folded TFn is in hand; outlined blocks' signatures are never put in the `CEnv` (`:239-249`); G18 asserts `ck-prog` is absent from the compiler blob, PRB-70's ruling | constrains: S wraps the pool at that point and builds its signature table from the pool's own `tfn` params and rets, outlined blocks included; S imports the walk, so `check.chiral` enters the compiler closure with S, the closure `N8`'s call site inverts G18 for; S cannot land before `N8`. The probe path (`back-program-x`, `:432-450`) runs `lower-pool` too, and S there changes nothing it emits |
| S's fixpoint (`:481-488`) | "Only weakening, over a finite set of facts, so it ends" | the design proves termination; FD-228 §6: Houdini's fixpoint is the unique maximal valid subset (`HOUDINI:210-216`) when refutation is monotone | **the monotonicity statement:** every seat verdict (F7, F7c, F7e, F7k, F10, F10c, F10e, F3e) and every access verdict (A1 to A4) is monotone in the facts the walk holds: a verdict that fails under held facts H fails under every H' that `entails` no more. It holds because the held facts of a function derive from its own carried seats by F1 to F12, G2 and C1 to C3, each of which yields a weaker fact or none from weaker premises (F11's overflow test fails sooner on a wider interval, F5 meets a weaker operand, `entails` is antitone in its source, `refine.chiral:93-105`), and no rule reads the absence of a fact as a premise (F8, C3 with G2's alias and F10e read redefinition, a structural event). S drops exactly the failed atoms of a seat (per atom, as `entails` decomposes into its floor, ceiling, holes and symbolic facts), a failed `tt-ix` as one reference. So the settled seats are the greatest subset of the carried facts the walk accepts, unique and independent of the order S visits functions. Rows M1 and M2 and their mutants test it |
| `compile-emit.chiral:438-457` (`E346`'s E1 site) | E1's admitted set grows to every function `ck-fn` admitted (question 13, `:356`) | `E346` step 3 calls `bx-offender` with an admitted list, nil before `LE56` (`E346 SPEC:267`) | agrees: step 4 hands it `N8`'s admitted labels |
| `tools/test/samples/e39/corpus.tsv` (Phase 58) | every corpus ELF byte-identical to step 0 (`:591-595`) | a root's blob hash moves when its blob holds a moved module (`E346 SPEC`, the Phase 58 row) | constrains: step 0 measures which rows' blobs hold a file each step touches; each step re-pins exactly those rows, and no ELF of a program that links no lowering module moves |

- **Constraints carried into §3:** `lowspec`'s three type arms, `NIx`, ghost arguments and
  `NDef`'s ghost list; T1 by `fold-atoms` over `fresh` neutrals; the `I64` index flag in
  the kind map, T4 only at the five carriers; `gmap` and `tnc-keep`'s ghost arguments
  appended after the kept ones; V before `gmap` (T8 before T5); `St`'s ghost fields and
  ids below 0; the base env, annotation and `expected`, and T7's re-key by env index; a kept
  variable at a ghost seat as `i-gcopy`, the placeholder and any other term as `i-ghost`;
  `erase`'s drops of ghost parameters, arguments, constants and copies and the kept
  `nparams`; the six walker arms, `uses-instr` counting no use of a copy, `dead`'s rewrite,
  `specialize-raw`'s kept range and `tal-eval`'s source filter; the mutant needles Phases
  25, 26, 65, 116 and `E243`'s 46 quote, re-spelled by the step that edits their line; the
  seal exits spelled; `buf-fixed-ty` as T2's set; T3's reached set in `back-program`; the seat rules and `tck-sig-wf`'s exemptions before the translation;
  `tck-fn-acc` with seat verdicts; S at `lower-pool`'s `nil` arm over the pool's own
  signatures, after `N8`; per-atom weakening; E1 handed `N8`'s set; Phase 58 re-pins.
- **Refusals:** none. Every target admits Shape B, G1 and S1. One design-internal split
  (T6's kept variable) went to a `revisit` and LE-24 settled it
  (`records/lowering-and-emit.md:223`): a ghost copy `i-gcopy`, folded into the `expr-args`,
  T6, `erase` and walker rows above.
- **Prior art for the build's forks.** [[records/findings]] FD-228 (`records/findings.md:6574`)
  pins it. *Boundaries carried, bodies re-derived* is Touchstone's: the compiler preserved
  `NECULARETRO:35 "whole proof but just the typing loop invariants discovered"` and
  reconstructed the rest, with function specifications `NECULA98:127 "thus the vehicle for
  propagating source level informa-"` tion; DTAL's label state is
  `DTAL:838 "to loop is essentially translated from the type annotation in"` the source.
  *Ghosts in a namespace apart from the registers* are certificate translation's,
  `CERTSAS06:598 "sume that sets of ghost variables names and R are disjoint). We introduce as"`,
  sliced before execution (`CERTINTRO:1649`); the negative ids are that disjointness in
  register numbers. *The seat a ghost leaves*: Why3 keeps
  `GHOSTCAV14:488 "remains a function, but with an argument of type unit. Similarly, a let expression"`
  because of partial application, which is why V is computed before `gmap` here. *A kept
  value read by a ghost*, `i-gcopy`, is Why3's rule that a ghost
  `GHOSTCAV14:66 "expression can use regular values and its result can be used in program annota-"`
  (LE-24). *The
  weakening* is Houdini's, `HOUDINI:211 "invalid, this check-and-refute cycle iterates until a fixpoint is reached. This process"`,
  its result `HOUDINI:216 "fact a maximal valid subset of the candidate set. Furthermore, this maximal subset"`,
  the entry given only what the runtime ensures (`HOUDINI:305`, T8) and unannotated code met
  pessimistically (`HOUDINI:332`, T2 and T9); the monotonicity row above is the condition its
  maximality rests on. Queries this stage: `records/findings.md` for "Houdini",
  "monoton", "partial application" and "unit seat", which found FD-228 alone; at the audit,
  for "regular value", "ghost copy" and "ghost reference", which found nothing beyond
  FD-228's `GHOSTCAV14` pin. Owed: the
  uniqueness proof in Houdini's companion paper, unpinned (FD-228 evidence); the statement
  above rests on the monotone-operator argument, and row M2 measures order independence.

## 3. Change plan (ordered, commit-sized)

Every step touches `lib/` or `prog/` and owes the build rule
(`docs/definitions/working-discipline.md`): build-new, test, promote, generations from one
blob until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. No
step moves emission, so each converges at `C1 == C2`; a step that does not is stopped and
reported. One lib-touching build in flight at a time; a step built on an older base is
re-run on HEAD before it lands. Every compile runs under `tools/contain/contain.sh`.

### Step 0: preconditions (no commit)

- **Prerequisites, each with its state and the steps it stops:**
  - **`E330`** (lowering-and-emit; ledger `design`, unbuilt; SPEC `audited`): **every step
    stops until it lands** (design question 16, `:359`). Every path and stem in §2 and §3
    is re-read under `lib/lowering/lower/` and `Lower` once it has.
  - **`E346` steps 1 to 3** (lowering-and-emit; ledger `design`, unbuilt; SPEC `audited`):
    **every step stops until they land.** Its step 1 adds the `Bx` mark (`E346 SPEC:183-197`),
    beside which this step 1 adds `tt-ghost`, `tt-ix`, `i-ghost` and `i-gcopy`; its step 2
    the `tt-rng` and `tt-len` types, the walk state, `tal-sub?` and `tck-sig-wf` this step 2
    extends; its step 3 the access rules A1 to A3 and judge E1 (`E346 SPEC:262-275`), beside
    which A4 and the widened E1 land. Its steps 4 to 6 (`E319`, `LE56`) are not
    prerequisites.
  - **`enforcement/N8`** (enforcement, the other lane; roster row `open`, undesigned; its
    element `E18` built as the checker, the call site unbuilt): **steps 3 and 4 stop until
    it lands.** Step 3 puts carried types into the shipping pool, which only `N8`'s check
    meets, imports the walk into the compiler closure whose G18 inversion is `N8`'s, and
    reads T9's set, which `N8` defines; step 4 hands E1 `N8`'s admitted set. Steps 1 and 2
    put nothing into the shipping pool and land without it. Not dispatched from this lane.
  - **`E319`** (lowering-and-emit; ledger `design`; SPEC `audited`): either order. Step 5
    adds S.3's continuation seats once it lands; if it has landed before step 3, step 5
    folds into step 3.
  - **`LE56`**: not a prerequisite (question 16, `:359`); this element builds
    `tck-fn-acc` (step 2).
- **Order against other specced elements.** `E334` (SPEC `audited`) adds a third field to
  `TalSig`, and `E301` (SPEC `audited`) adds `tt-sec` to `TalTy`; whichever lands second
  edits the other's patterns. `enforcement/N17` adds a result type to `i-bget`; whichever of
  it and step 4's `bget` rewrite lands second edits the same pattern. `E243` (SPEC `audited`,
  ledger `design`) edits `compile-front.chiral`'s
  kind map and registers Phase 46's needles over it; step 3's T4 lands after it or keeps its
  needles matching (§2, the `compile-front.chiral:81-85` row).
- **Phase 58.** Measure which `corpus.tsv` rows' blobs hold a file of each step.
- **Every cited line re-taken** at each step's base, by name.

### Step 1: the forms, nothing producing them

- **Target:** `ssa.chiral`: `TalTy` gains `(tt-ghost)` and `(tt-ix (i TalIx))`, `TalIx :=
  (ix-pos (k I64)) | (ix-capof (k I64)) | (ix-const (v I64))`; `Instr` gains `(i-ghost (dst
  I64))` and `(i-gcopy (dst I64) (src I64))`. `lowspec.chiral`: `nt-rng`, `nt-ix` over
  `NIx`, `nt-ghost`; `NCore` gains `nc-gvar`, `nc-glit`, `nc-gnone`; `NDef` gains `ghosts
  (List I64)`. `lower.chiral`: `LCore` gains the three ghost arms, `expr` refusing each.
  `compile-back.chiral`: `ntalty->talty`, `ncore->core`, `clits-nc` and the five `ndef`
  patterns. `erase.chiral`: the drops of `i-ghost`, `i-gcopy` and a ghost `i-const`, the
  `i-call` source filter, the four unreachable arms, kept `nparams`, `tp-instr`'s two arms.
  `check.chiral`: `tal-ty=?` gains a `tt-ghost` and a `tt-ix` arm answering false against
  everything; its `Instr` walk gains `i-ghost` and `i-gcopy`, each defining `dst` at
  `tt-ghost` with no fact (G2's interval and alias land in step 2). `optimize.chiral`: the
  arms at `fold-instr`, `uses-instr` (no use of a copy's source) and `rmap-instr`, the
  copy's rewrite in `drop-dead`, `specialize-raw`'s kept range. `eval.chiral`: the two
  arms and the `i-call` source filter. The fixture patterns of §2 (Phases 25, 26, 57
  printers; the `ndef` fixtures) and the needles Phases 25, 65 and 116 quote
  (`apply-word.sh:320` M5, `n-ary-return.sh:130` MN9, `samples/e314/mut/M23.new` and
  `.old`).
- **Gate:** registers Phase 164, `tools/test/carried-refine.sh` behind
  `prog/gate-carried-refine.chiral`, fixtures under `tools/test/samples/e363/`, with §4's
  step-1 rows; Phases 25, 26, 57, 65 and 116 green on their edited fixtures and needles.
- **Size:** about 170 lines across the forms and walkers, mechanical. No producer writes a
  new form, so no program's bytes move.

### Step 2: the walk's rules, on hand-built TFns

- **Target:** `check.chiral`, every new name `tck-`-prefixed, extending `E346`'s state:
  - `tal-sub?`: `tt-ghost` meets `tt-ghost` alone, in either direction, `tt-word` included;
    a carrier's index arguments decided before delegating: `tt-ix` meets `tt-word` (the
    capacity forgotten), `tt-word` meets no `tt-ix`, two `tt-ix` meet after the callee's
    positions are substituted by the caller's operands where they name one register or two
    references each pinned `[v, v]`, a ghost under an alias `g = r` substituted as `r`
    (design `:400-419`, `:447`).
  - `tck-sig-wf`'s exemptions: a `tt-ix` at a carrier's `I64` index argument; a symbolic
    `tt-rng` result fact, met under F10e. S4 stands for every other argument.
  - `seed-params`: kept position `k` at register `k`, ghost parameter `j` at register
    `-(j + 1)`.
  - G1, G2, C1, C2, C3, F7c, F7k, F10e, F10c, F7e, F3e as the design's table (`:440-451`),
    the capacity tie table beside `E346`'s length tie; F3e's branch bind after F8. G1
    refuses a ghost as `i-gcopy`'s source; G2 accepts `(i-gcopy g r)` only where `r` holds
    `tt-i64` or `tt-rng`, gives `g` `r`'s interval and enters the alias `g = r` in the tie
    table; C3 drops the alias when `r` is redefined, `g` keeping its interval; F7, F7c,
    F7e, F7k and the `tt-ix` substitution read an aliased ghost as `r` (`:441-447`).
  - A4 (`:445`) with the extent law (question 8, `:351`): `Buf`, `Arr` slots of 8,
    `Hbuf`, `Harr` slots of 2, `Bbuf` bytes, read from the carrier name of `p`'s type;
    `lo >= 0` and either `(s-lt, r)` with `r` the capacity register or a constant ceiling
    below the capacity's constant floor; no product computed.
  - `tck-fn-acc`: per access (form, mark, verdict under A1 to A4, the half that failed) and
    per seat (call, return, construction; the callee and position; each atom's verdict, a
    `tt-ix` reference's verdict).
- **Gate:** §4's step-2 rows, every judgment on a hand-built `TFn` through `ck-fn` and
  `tck-fn-acc`. `check.chiral` is outside the compiler closure here (PRB-70), so every
  mutant runs on a scratch `lib/` copy compiled under the gate program, `E346`'s idiom
  (`E346 SPEC:90`).
- **Size:** about 295 lines into the trusted checker (G1 and G2 60, `i-gcopy`'s alias
  included; C1 to C3 and A4 with
  the extent law 120; F7c and F7k 35; F10e, F10c and F7e 50; F3e 30) and `tck-fn-acc` 40;
  fixtures and judge rows about 300. The compiler's emission does not move.

### Step 3: the translation and the weakening (after `N8`)

One commit: carried types with no weakening would reach `N8`'s check unmet.

- **Target:**
  - `compile-front.chiral`: the `I64` index flags in `kmap-of`; T1 by `fold-atoms` in
    `term->ntalty`'s refine arm at a def's parameter or result; T4 in
    `term->ntalty-targs` at the five carriers; `prim->n` carrying a result only under
    `buf-fixed-ty`; `field-tys->n` writing T3's interval with symbolic facts dropped; in
    `bridge-sig`, V, then `gmap` (T5 over defs outside V, ghost positions the erased `I64`
    binders T1, T3 or T4 names), then the peel with `tnc-keep`'s ghost arguments (T6) and
    each `NDef`'s `ghosts`.
  - `compile-back.chiral`: T3's reached set in `back-program`; the seal exits spelled;
    `def-sigs` appending ghost seats; `lower-pool`'s `nil` arm calling `settle` from a new
    module `lib/lowering/settle.chiral`.
  - `lower.chiral`: `St`'s ghost counter, ghost map and carried binder types; the base env,
    annotation and `expected`; `compile-fn` appending ghost params; `expr-args` at a ghost
    seat (§2); T7 in `outline` and `build-outline`.
  - `settle.chiral`: S steps 2, 3 and 5 (`:476-492`): walk the pool with `tck-fn-acc`,
    weaken each failed atom of a callee parameter, a result and a constructor field (a failed
    `tt-ix` to `tt-word`), repeat until a round weakens nothing; before the first round,
    every parameter of a function in V or named by a `$applyn` or `$armprobe` label at its
    base (T8), and each seat a function `N8` leaves unchecked passes, returns or constructs at
    its base (T9); the census record per function: seats weakened with the failed atoms, and
    rounds. Every access stays `bx-open` (`E346` step 1's producers).
  - The G-judge: `ghost-offender (List TIFn) (Maybe Str)` in a new
    `lib/lowering/tal/ghost-judge.chiral`, no register below 0 in any erased function,
    called after `bx-offender` in `emit-elf-m`. The design places it in its step 2 (`:638`);
    ghosts first exist in this commit, so the judge lands with their producer.
- **Gate:** §4's step-3 rows. S's mutants run through `tools/test/mutant.sh`'s compiler
  rebuild, since S is in the closure; the walk's run there once `N8` has put
  `check.chiral` inside it. Phase 26, and Phase 46 once `E243` has registered it, green on
  the needles T4's lines carry (§2).
- **Size:** about 500 lines (translation 250: the peel 120, ghost parameters and arguments
  80, prim results, fields and `outline` 50; ghost counter and env 40; S's weakening, T8
  and T9 140; the G-judge 30; census record 40 outside the compiler's count); fixtures
  about 250. No access is proved, so emission does not move.

### Step 4: the proposal, `bget`, E1's set (after `N8` and step 3)

- **Target:** `settle.chiral`: S step 1 writes every access `bx-proved` before the first
  round, and S step 4 rewrites each access the last walk did not accept, and every access of
  a function `N8` does not check, to `bx-open`; the census adds proved and demoted counts
  with the failed half. `lower.chiral:263-273` `mk-calls`: a `bget` prim call with two
  sources lowers to `(i-bget d p i bx)` (question 10, `:353`; the two erase to one node,
  `erase.chiral:272-274`, `:322`). `compile-emit.chiral`: `bx-offender`'s admitted list is
  `N8`'s admitted labels. `prog/settle-census.chiral` prints the census for the corpus and
  the self-compile and times the self-compile's settle step beside requirement 7's figures,
  no bar set.
- **Gate:** §4's step-4 rows.
- **Size:** about 50 lines (proposal and demotion 30, `bget` 10, E1's set 10) and the census
  printer about 50; fixtures about 190. Both marks emit today's access until `N19`, so
  emission does not move.

### Step 5: continuation seats (after `E319`)

- **Target:** `settle.chiral`'s S.3 weakens each `Cont` parameter a `t-jump` failed, read
  from `tck-fn-acc`'s seat verdicts at `E319`'s jump; folded into step 3 where `E319`
  landed first.
- **Size:** about 20 lines; rows in §4.

## 4. Conformance gate

- **Baseline:** Phase 164 does not exist. This run measured nothing (the build lock is
  held); step 0 takes `tools/test/run-tests.sh`'s summary line and Phase 58's pins at its
  base, and every phase green there stays green, Phase 143 (`E346`) among them.
- **Expected:** Phase 164 green at each step with that step's rows; Phases 25, 26, 57, 58,
  61, 65, 116 and 143 green on their edited fixtures, needles and re-pins, and Phase 46 once
  `E243` has registered it.
- **Named phase:** Phase 164, "upper refinements carried into lowered code (E363)",
  `tools/test/carried-refine.sh`, judge `prog/gate-carried-refine.chiral`, fixtures
  `tools/test/samples/e363/`. Every judgment native.

**Step 1 rows.**

| row | input | expected | mutant |
|---|---|---|---|
| E1g | a hand-built `TFn` with a ghost parameter, an `i-ghost`, a `tt-ghost` `i-const`, an `(i-gcopy g r)` of a kept register and a call passing the three ghosts, erased | equal to its ghost-free twin node for node, `nparams` the kept count | `erase` keeping ghost sources: the call's arity differs; `erase-instr-onto` keeping the copy: it reaches `erase-instr`'s unreachable arm and the erase fails |
| E3g | `tal-eval` of the E1g `TFn`'s caller and callee, beside the ghost-free twin | equal results | `eval-instr`'s `i-call` gathering ghost sources: "unbound argument register" |
| U1 | `dead` over a `TFn` whose register `r`, an `i-prim` result, is read only by `(i-gcopy g r)`; `uses-instr` of the copy | `r`'s definition dropped and the copy now `(i-ghost g)` | `uses-instr` counting the copy's source: `r` kept; the rewrite skipped: the copy names a register no instruction defines |
| U2 | `specialize` of a `TFn` with one ghost seat, binding kept parameter 0 | the ghost seat kept last, no body register renamed past the kept parameters | `specialize-raw` ranging over every parameter: a body register renamed |
| E2g | the same `TFn`'s `nparams` | the kept count | `erase-fn-code` counting `tt-ghost`: one higher |
| T1g | `tal-ty=?` of `tt-ghost` and of `tt-ix` against each `TalTy` | false at every pair, `tt-word` included | the `tt-word` left arm reached: true |
| I1 | every corpus ELF of `corpus.tsv` | byte-identical to step 0 | (each later step's mutants below move it) |

**Step 2 rows** (hand-built `TFn`s; each refuse row names its rule; each accept row is the
refuse row's twin).

| row | input | expected | mutant |
|---|---|---|---|
| R1 | a ghost read by an `i-prim` | refused, G1 | G1 admitting a ghost operand |
| R2 | a ghost at a `tt-i64` seat | refused, `tal-sub?` | `tal-sub?` meeting `tt-ghost` with every seat: accepted |
| R3 | a value register held at `tt-word` at a `tt-ghost` seat | refused, `tal-sub?` | `tal-sub?` meeting `tt-word` with `tt-ghost`: accepted |
| R4 | `tt-word` at a `tt-ix` seat | refused | `tal-sub?` meeting `tt-word` to `tt-ix` |
| R5 | `Buf` at `ix-const 4` where the seat substitutes to a register pinned `[8, 8]` | refused | the pinned equality skipped |
| R6 | a capacity tie read after its register is redefined | refused, C3 | C3 dropped |
| R7, P7 | a symbolic result naming parameter 0, redefined before `t-ret`; the same unredefined | refused, F10e; accepted | F10e dropped |
| R8, P8 | an `i-con` argument outside a field's `[0, 255]`; inside it | refused, F3e; accepted | F3e unchecked |
| R9, P9 | a carrier argument with no tie at a `tt-ix` seat; a recursive call passing its own carrier on | refused, F7c; accepted | F7c accepting an untied register |
| R10, P10 | a ghost from `i-ghost` met as a constant; a ghost from `i-const` at 4 | refused, F7k; accepted | F7k pinning an `i-ghost` |
| R11, P11 | A4 at index `c` and at `c - 1`, once per carrier (5 pairs) | refused; accepted | A4 reading `<=` for `<` |
| R12 | A4 at width 8 over a `Bbuf` capacity `c` at index `c - 1` | refused, the extent law | A4 reading every access at width 1: accepted |
| R13 | A4 into a `Bbuf` whose length word is below the index and whose capacity is above it | accepted (A4 against the capacity) | A4 reading the length word for a `Bbuf`: refused |
| S1g | `tck-fn-acc` over a function with one call failing one atom of two at a seat | the failing atom alone reported | the seat reported failed whole |
| P14 | `i` guarded by `(<i i r)`, so `i` holds `(s-lt, r)`; `(i-gcopy g r)`; a call passing `g` at ghost seat `n` and `i` at a seat `(< n)` | accepted, F7 through the alias | the alias unread, `g` substituted as itself: refused |
| R14 | `r : [0, 1000]`, `(i-gcopy g r)`, then `r` redefined as the constant 100; a call passing `g` at ghost seat `n` and `i : [0, 50]` at a seat `(< n)` | refused, C3 (`g` keeps `[0, 1000]`, pinned nowhere) | C3 keeping the alias past `r`'s redefinition: `n` substitutes to `r` pinned `[100, 100]` under F7k and the call is accepted |
| R15 | `(i-gcopy g2 g1)`, `g1` a ghost | refused, G1 | G1 admitting a ghost as a copy's source: accepted |
| R16 | `(i-gcopy g r)`, `r` the EN-14 placeholder's `(i-const r (tt-word) 0)` | refused, G2 | G2 accepting a `tt-word` source: accepted |

**Step 3 rows** (compiled fixtures; each reads the census of weakened seats and the settled
signatures).

| row | input | expected | mutant |
|---|---|---|---|
| I2 | a def with an erased capacity, a refined index and an `outline`d case | ELF byte-identical to step 0's, the EN-14 placeholder kept, no ghost in `nregs` or `nparams` | ghosts drawn from the SSA counter; the placeholder replaced by the ghost: the ELF moves |
| G1j | a hand-built `NFn` naming register `-1` | refused by the G-judge | the judge removed: accepted |
| V1 | a def with `(0 n I64)` and a refined index, used as a value and also called directly | no ghost seat on it, its parameters at base, the compile succeeds | T5 before T8: the dispatcher's call has fewer sources than the ghost-bearing signature and `N8`'s check refuses it |
| W1 | a callee whose one caller passes an unproved index | the parameter weakened, one round more | S skipping the weakening: `N8` refuses the caller |
| W2 | the entry's refined parameter; an index passed through a dispatcher arm | both at base before round 1 | T8 skipped for the entry: `N8` refuses |
| W3 | a callee whose one caller is a function `N8` leaves unchecked | its parameter at base | T9 skipped: `N8` refuses the callee's caller, or E1 refuses in step 4 |
| W4 | a field indexed after a construction S could not meet | the field weakened | F3e's failure ignored by S: `N8` refuses |
| W5 | a field of a data type a prim returns | at base, no interval installed | T3's reached set empty |
| W6 | T1's re-key: a callee `(n I64) (0 m I64) (refine I64 (< n))` | the fact keyed to kept position 0 | the re-key off by one: the fact names the ghost and the gate row's caller fails it |
| W7 | T4 on `(Buf s I64 n)` with `s` erased before `n` | `tt-ix (ix-pos k)` of `n`'s position | `ix-pos` of the wrong binder, or of `s`: the caller's F7c fails |
| W8 | T6 at three ghost seats: a caller passing a kept `tt-i64` variable `r`, its own erased binder with no ghost, and a computed term | the call's ghost arguments `(i-gcopy g r)`, `(i-ghost g')`, `(i-ghost g'')`; the ELF byte-identical to step 0's | T6 copying the EN-14 placeholder for the erased binder: G2 refuses and `N8`'s check fails the compile closed |
| M1 | a seat with two atoms, one failed by a caller | the other atom kept, the access it proves kept in step 4 | S dropping the whole seat: the atom and the access lost |
| M2 | the corpus pool settled in its order and in reverse | identical settled signatures and census | a seat whose argument holds no fact passing (absence read as success): the two orders differ or `N8` refuses |
| C1c | the census for the corpus and the self-compile | pinned in `tools/test/samples/e363/census.tsv`: weakened seats with atoms, rounds | (rows above move it) |

**Step 4 rows.**

| row | input | expected | mutant |
|---|---|---|---|
| P1, P2 | `bbuf-fill-from`'s `bbuf-put` (a `w` capacity, guarded) and its `bget` (guarded by `blen`, as `i-bget`) | settled `bx-proved`, `ck-fn` admits, run exits 42 | `bget` left as an `i-prim`: the `bget` row demotes; T4 writing `tt-word` at the `Bbuf`'s index: the `bbuf-put` row demotes |
| P3 | `go`'s pattern from `tools/test/samples/e259/w3_bbuf_rmw.prog` | proved | C1 tying no capacity at entry: demoted |
| P4 | `t2-get`'s pattern, a `q=0` capacity through a ghost | proved | `erase` keeping ghost arguments: I1 moves and the G-judge refuses |
| P5, P6 | `t9_refined.prog`'s constant capacity from `buf-new`; `t1_table_index.prog`'s `arr-get` at 3 through `seal-arr exit`'s `ix-capof` | proved | C2 giving `buf-new`'s result no capacity: the `t9` row demotes; the exit row unspelled: the `arr-get` row demotes |
| P7s | a `Bbuf` write past `bbuf-used` and below the capacity | proved by A4 | A4 reading the length word: demoted |
| P8s | a callee taking `n` at 0 and returning an index `(s-lt, 0)`, its caller passing `blen` of a cell and indexing it with the result | proved (F10e, F7e) | F7e skipped, the callee's symbolic result unsubstituted: demoted |
| P9s | a field at `[0, 255]` indexing a cell made at 256 | proved (F3e) | F3e's branch bind installing no interval: demoted |
| P10s | a literal index and a literal capacity passed to `t2-get`'s pattern | proved (F7k) | F7k pinning nothing |
| P11s | a caller `(w n I64) (Bbuf s n)` guarded by `(<i i n)`, passing `n`, the cell and `i` to `t2-get`'s pattern over `Bbuf` | the callee's access proved, its parameters unweakened (G2's copy; F7 and F7c through the alias) | T6 writing `i-ghost` for a kept variable: S weakens the callee's parameter and its access demotes |
| D1 to D8 | an unguarded `bget`; W1 to W5's accesses; `t2-gen`'s element read used as an index; the lowering's `bbuf-used` write at `-1` | `bx-open`, the census naming the half that failed | S skipping step 4's rewrite, or keeping a mark the walk refused: `N8` refuses, the compile fails closed |
| D9 | `pick (0 n I64) (refine I64 (>= 0) (< n))` answering `(refine I64 (>= 0) (< n))`, its argument returned; a caller `(the I64 (let (0 m 1000) (pick m (ltp0 m 5))))`, `ltp0` a prim typed against `m` (`tools/test/samples/e276/r5.chiral:13`'s shape), the result the index of a `bget` into a 2-byte `Bytes` whose `blen` the caller reads | the call's ghost argument `(i-gcopy g d)`, `d` the placeholder `(i-const d (tt-i64) 0)`; `pick`'s `(< n)` atom weakened at the parameter and the result, `(>= 0)` kept, the census naming the call; the `bget` `bx-open` | F7k meeting a key pinned `[v, v]` without comparing the argument's interval: the atom kept, F7e gives the result `(< 0)`, false of the run's 5, and the census line moves; T6 writing `i-ghost` for the placeholder: the census line identical, the row's pin of the copy moves |
| E1r | a proved access in a function `N8` did not admit | refused by E1 | E1's set holding every label |
| C2c | the census with proved and demoted counts | pinned beside C1c; the self-compile's settle time printed | (rows above move it) |

**Step 5 rows** (after `E319`): a continuation entry a jump fails, weakened; its mutant skipping the continuation seat makes `ck-fn` refuse the jump.

- **Mutant:** every row above names one, and each is run: step 2's on the scratch tree
  under the gate program; step 3's and step 4's through the compiler rebuild. A row whose
  mutant does not move it fails the phase.
- **Done when:** Phase 164 reads green with every row of the landed steps and every mutant
  killed, Phases 25, 26, 57, 58, 61, 65, 116 and 143 stay green (46 once `E243` registers
  it), every corpus ELF and I2's and W8's are byte-identical to step 0, and the compiler converges at `C1 == C2` at each step.

## 5. Residue and links

- **Deliberately unbuilt:** the trap (`enforcement/N19`); `ck-fn`'s shipping call site and
  its unchecked set (`enforcement/N8`); the upper carriers for `bget`, `bslice`, `str-sub`
  (`enforcement/N18`, `N22`), whose landing turns D1 into `N18`'s refusal row under
  `records/author-calls.md:796`'s (a) or (c); element refinements
  (`lowering-and-emit/LE71`); a proved library call's check-free entry
  (`lowering-and-emit/LE72`); `LE56`'s connector J meeting a typed block's result against
  this element's carried result (question 8, `:351`); speculation
  (`records/author-calls.md:656`); a linear sum (`E41`).
- **Owed, from this run:** (1) closed: the `revisit` on `lowering-and-emit/LE68` T6 and G2
  ran as `records/lowering-and-emit.md` LE-24 (AMEND, `aa8bc3c1`), and its five SPEC changes
  are folded into §1, §2, §3 steps 1 and 2, and §4 (E1g, E3g, U1, U2, P14, R14 to R16, W8,
  P11s). (2) For whichever of this
  element and `E346` step 5 lands second: `tck-fn-acc` exists, reuse it. (3) Research:
  Houdini's companion paper with the uniqueness proof, pinned under FD-228's row.
- **Follow-on:** `enforcement/N19` sheds the trap at a `bx-proved` access; `E319` for step
  5.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE52` (`E319`), `LE56`,
  `LE64` (`E346`), `LE68` (this element), `LE71`, `LE72`; `E334`, `E301`;
  [[arcs/enforcement-arc]] `N8` (`E18`), `N15` (`E345`), `N17`, `N18`, `N19`, `N22`; `E259`,
  `E265`, `E275`, `E279`; [[records/findings]] FD-175, FD-214, FD-228; [[banks/erasure]],
  [[banks/memory]], [[banks/attack-position]].

⚑ *2026-11-19, from `lowering-and-emit/LE72`'s design (R7, R8): S step 3 weakens every failed callee seat; once `LE56` puts library blocks under `ck-fn`, every declared library seat needs `LE72`'s S.3p pin (never weakened, the failing call recorded in the census), `nb-bslice-in`'s included. And T1 drops a carried fact naming `(str-len s)`, since it keys to no lowered position; `LE72`'s S.6 then proves such a call only where the caller re-derives the length.*

⚑ *2026-11-19, from `lowering-and-emit/LE76`'s design: (R2) once `LE76` builds, T7's type half retires; its settle step writes each outlined block's parameters and result from the walk at the block's one call. (R3) This line said: a possible hole, unverified: an erased `let` lowers to a `tt-i64` placeholder defined 0 (`lib/lowering/upper/lower.chiral:310`, `:395`), and T6 copies any `tt-i64` entry with `i-gcopy`, so a ghost argument could be pinned to [0,0] and F7e carry that into a callee's result; the build verifies it with a fixture before step 4 lands and refuses the copy if it reproduces. Measured 2026-11-19 (`records/lowering-and-emit.md` LE-28): the path exists and forges nothing, since the placeholder holds 0 at run time and every fact F7e instantiates was met at the call under the same substitution. The copy stays; §2's `expr-args` and T6 rows name the placeholder, and row D9 pins the copy and the weakening, each with a mutant. No refusal, so the placeholder's env type stays `tt-i64`.*
