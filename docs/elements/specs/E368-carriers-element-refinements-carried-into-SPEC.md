---
element: E368
slug: carriers-element-refinements-carried-into
title: **A carrier's element refinements carried into lowered code**
design: arcs/parts/lowering-and-emit-LE71.md
status: audited
updated: 2026-11-19
---

# E368 SPEC: **A carrier's element refinements carried into lowered code**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE71.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `e1b5dd7e`, 2026-11-19, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there. The design is audited PASS at `e46edecc` and
minted at `e1b5dd7e`; design lines below are that file's own.

**This element builds on `E363`, whose SPEC is `audited` and unbuilt**
(`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md`). Its build
waits on `E363` steps 1 to 4, which bring `E330`, `E346` steps 1 to 3 and
`enforcement/N8` beneath them. This file is written against `E363`'s planned shape, and
every `lib/` line it cites is a line one of those builds moves. The table below names each;
step 0 re-takes every one by name at its base.

| cited here | moved by | how |
|---|---|---|
| every path under `lib/lowering/tal/`; the `tal` stems in every file | `E330` | paths to `lib/lowering/lower/`; `TalTy`, `NTalTy`, `TalSig`, `talsig`, `ntalty->talty`, `term->ntalty(-list, -targs)`, `tal-ty=?` renamed `LowerTy`, `NLowerTy`, `LowerSig`, `lowersig`, `nlowerty->lowerty`, `term->nlowerty(...)`, `lower-ty=?`, and `E363`'s `tal-sub?` read as `lower-sub?`; `lower-pool` renamed `lowering-pool` (`E330 SPEC:44-48`, `:240-243`, `:409-421`). Every `E330` edit keeps line counts (`:308`), so no line number moves with it |
| `ssa.chiral:22-23` `TalTy`, `:27-37` `Instr` | `E346` step 1 and 2, `E363` step 1, `E345` step 2 if built | `tt-rng`, `tt-len`, `Bx` fields, `typing/refine`'s import line; `tt-ghost`, `tt-ix`, `i-ghost`, `i-gcopy`; `i-cast` appended last |
| `check.chiral:68-77` `tal-ty=?`, `:149-185` `ck-args`, `ck-app`, `:191` `const-fits?`, `:218-235` the slot face, `:262-274` `ck-instr`'s byte and slot arms, `:310` `t-ret`, `:343-344` `seed-params` | `E346` steps 1 to 3, `E363` steps 1 and 2, `E345` step 2 if built | the `Bx` field at `:262-274`; the walk state, `tal-sub?`, `tck-sig-wf`, the length and capacity tie tables, `ck-args` reading the state, `seed-params` placing ghosts, `tck-fn-acc`; `tal-ty<=?` and the `i-cast` arm |
| `compile-front.chiral:90-102` `term->ntalty` (the refine arm `:99`), `:111-120` `term->ntalty-targs`, `:147-174` `term->ncore`, `:176-183` `tnc-keep`, `:206-222` `ty-erased`, `build-pmap`, `:464-471` `prim->n`, `:482-491` `bridge-sig` | `E363` step 3 | the `I64` index flags in `kmap-of` (`:81-83`, above every other cited line), T1 at the refine arm, T4 in the targs walk, ghost arguments in `tnc-keep`, `buf-fixed-ty` results in `prim->n`, V and `gmap` in `bridge-sig` |
| `compile-back.chiral:26-32`, `:39-51`, `:65-72` `prim-table`, `:103-115` `clits-nc`, `:259-275` `lower-pool` | `E363` steps 1 and 3 | the `NTalTy` and ghost `NCore` arms; the seal exits spelled with `tt-ix (ix-capof 0)`; `settle` called at `lower-pool`'s `nil` arm |
| `lowspec.chiral:30-57` | `E363` step 1 | `nt-rng`, `nt-ix`, `nt-ghost`; `nc-gvar`, `nc-glit`, `nc-gnone`; `NDef`'s `ghosts` |
| `upper/lower.chiral:116-122` `LCore`, `:124` `St`, `:198` `env-get`, `:263-273` `mk-calls`, `:288-346` `expr`, `expr-args`, `emit-call`, `:357-365` `expr-case`, `:367-377` `outline` | `E363` steps 1, 3, 4 | ghost arms, `St`'s ghost fields, the base env (`tt-base`), T7, `bget` to `i-bget` |
| `erase.chiral:294-326`, `:502-506`, `:508-510` | `E346` step 2, `E363` step 1, `E345` step 2 if built | `i-const`'s `tt-rng` and `tt-len` arms; ghost drops, the kept `nparams`; `i-cast`'s arm |
| `erase.chiral:220-234` `nt-walk`, `:241-249` `seam-offender` | `E330` alone | the path; every `E346`, `E363` and `E345` edit to `erase.chiral` sits below `:249` |
| `lib/lowering/settle.chiral`, `prog/settle-census.chiral`, `tck-fn-acc` | `E363` steps 2 to 4 create them | cited by `E363 SPEC` section and name; none exists at HEAD |

Unmoved by `E363` and its prerequisites: `lib/lowering/upper/seal-erase.chiral`,
`lib/memory/buf.chiral`, `lib/module/loader.chiral`, `lib/typing/kernel.chiral`,
`tools/test/region-buffer.sh`, `tools/test/samples/e259/`. `E330` edits
`kernel.chiral:116` and `region-buffer.sh:49`, `:54` in place, keeping line counts
(`E330 SPEC:282`, `:308`).

## 1. Deliverable

- **After this runs:** a `(refine I64 atoms)` at the element position of a `Buf` or an `Arr`
  at a def's parameter or result reaches the lowered signature as `E346`'s `tt-rng` inside
  the carrier, re-keyed as `E363`'s T1, and the erased element at the five table producers
  (`buf-new`, `buf-grow`, `buf-snapshot`, `buf-from-arr`, `seal-arr exit`) reaches the call's
  `i-prim` annotation; `ck-fn`'s walk ties a carrier register to its element (E1t, E2t,
  E2c, E3t, E4t), gives an element read the element's facts (R-el), meets every element
  write (W-el) and producer fill (E2t), holds a `Buf` seat invariant and a `tt-ro` `Buf` seat
  and every `Arr` seat covariant (F7el, F10el), refuses a tied register used outside a
  register flow (E5t), a read-only register used to write (RO) and a cast that would make an
  element fact (C-el); `E363`'s settle step infers the read-only seats before its rounds and
  drops each element atom a write, a producer premise, an invariant edge or an escape fails,
  until nothing drops; Phase 167 holds every row and runs every mutant. No emitted byte
  moves.
- **Chosen shape:** Shape E (design §5, `:292-299`), specified at §5a (`:331-392`) and
  dispositioned at questions 1 to 13 (`:303-315`). This file sequences it and states what the
  live files force on it.
- **Non-goals:** a data type's element (question 11, `:313`; roster row R2 of the design);
  a lower type variable (Shape V, question 15, `:317`; the `revisit` R1 on `E185`); an
  element through a generic writer or a generic result (Shape E forbids it, `:250-253`);
  the trap (`enforcement/N19`); `ck-fn`'s shipping call site (`enforcement/N8`, landed
  beneath `E363` step 3); the cast relation (`enforcement/N15`, `E345`); the typed copy and
  fill routines (`lowering-and-emit/LE56`); speculation (`records/author-calls.md:656`,
  question 14). `records/author-calls.md:796` is DEFERRED by the design (question 12,
  `:314`): the forms, the walk and S read the same under each option.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `compile-front.chiral:111-120`, `:99`; `E363`'s T1 and T4 there | T10 writes `tt-rng` at the element position of a `Buf` or `Arr`, depth one (`:356`) | `term->ntalty-targs` lowers a type-flagged argument by `term->ntalty`, whose refine arm drops the atoms (`:99`); `E363` step 3 rewrites that arm for T1 at a def's parameter or result alone and adds T4's `I64` index flag beside the kind flags | constrains: T10 is a third case in the targs walk, beside T4's, taken only where the carrier is `Buf` (argument 1) or `Arr` (argument 0) and the argument is `(t-refine (t-primty "I64") atoms)`, through the same fold T1 uses; every other type argument keeps `term->ntalty`, so `E346`'s S4 holds at depth two and beyond. A helper of its own keeps Phase 26's M4 and `E243`'s Phase 46 needles over the targs walk matching once (`E363 SPEC` §2, the `compile-front.chiral:81-85` row) |
| `compile-front.chiral:147-183` `term->ncore`, `tnc-keep` | T11 writes the erased `A`, folded in the caller's scope, as the element of the producer's `i-prim` annotation (`:357`) | `tnc-keep` drops every argument at an `emap` position before the lowering sees it; `NCore` (`lowspec.chiral:38-49`) and `LCore` (`lower.chiral:116-122`) hold no type argument; `emit-call` writes the prim signature's `ret` as the annotation (`lower.chiral:338-346`) | constrains: `NCore` gains `(nc-elem (t NTalTy))` and `LCore` `(lc-elem (t TalTy))`, mapped by `ncore->core` and walked by `clits-nc`; `tnc-keep` at a table producer's `A` position, where `A` is `(t-refine (t-primty "I64") atoms)`, appends one `nc-elem` after the kept arguments, as `E363`'s T6 appends ghost arguments; any other `A` appends nothing. `emit-call` at `"prim"` strips a trailing `lc-elem` before `expr-args` and writes its type into the annotation's element; `expr` refuses `lc-elem` anywhere else, as it refuses `E363`'s ghost arms |
| `kernel.chiral:1783-1793` `fold-atoms`; `lower.chiral:198` `env-get` | T11 folds `A` "as T10 in the caller's scope" | `fold-atoms` keys a symbolic operand by the level of a bare neutral; inside a body the operand is a de Bruijn index over every enclosing binder, lets and case binds included, and the front tracks no depth; the lowering resolves an index through `env-get` (`:198`) | constrains: T11 folds over an env of `fresh` neutrals at levels `-(i + 1)`, one per index up to the largest the atoms name, so each symbolic key names its index; `emit-call` re-keys index `i` to `env-get`'s register, or to the ghost `St`'s ghost map gives that binder (`E363`), and drops an atom naming neither. The annotation's symbolic keys are registers, the keys E4t drops on a redefinition |
| `compile-front.chiral:206-222` `ty-erased`, `build-pmap`; `loader.chiral:566` | the producer's `A` is found at its erased position | `build-pmap` reads each `sig-prims` type; the four Sig-declared producers' `A` is their one erased binder of kind `(type 0)` (`buf.chiral:41`, `:44-46`) | constrains: T11 takes `A`'s position as the erased binder whose domain is `(t-type 0)` in the producer's own type, for a name `buf-fixed-ty` fixes, so the trust set keeps one home (`E363 SPEC` §2, the `loader.chiral:566` row) |
| `seal-erase.chiral:92-96`, `:116`; `compile-back.chiral:65-72` | T12: `sle-exit` keeps `A` "where `prim->n` reads it for T11, and the exit's arity is unchanged after the front drops it" (`:358`) | `sle-redex` holds `A` as `ty0` at the `seal-arr` arm (`:116`) and calls `(sle-exit t "seal-arr exit" a)`, which builds `(t-app (t-prim ex) body)`; `"seal-arr exit"` is a `prim-table` row in the back with no Sig type, so the front's `emap` holds no entry for it and `tnc-keep` would convert a kept `A` by `term->ncore`, which answers `none` for a type and skips the def | constrains: the `seal-arr` arm calls a new `sle-exit-a` building `(t-app (t-app (t-prim "seal-arr exit") ty0) body)`; `bridge-sig`'s `emap` gains `("seal-arr exit", [0])`, so `tnc-keep` drops `A` and T11 reads it at position 0; the exit's `talsig` keeps one argument. Phase 61's MB13 quotes `(true (sle-exit t "seal-arr exit" a))` (`tools/test/region-buffer.sh:144`) and is re-spelled in the same commit; MB9's `(str-eq n "seal-arr")` (`:128`) still matches once, so no second occurrence is written |
| `E363`'s gmap in `bridge-sig` (`E363 SPEC:66`) | T5': "an erased `I64` binder an element atom names" takes a ghost (`:359`) | `gmap` is built from the signatures T1, T3 and T4 read; a T11 atom sits in a body | constrains: `gmap` adds the erased `I64` binders a T10 atom names in a signature, and those a T11 atom names in the def's own body, found by a walk over the body that counts the enclosing binders, so an index at depth `d` naming binder `d - 1 - i` below the def's binder count names that binder. A def in V takes no ghost, as `E363` orders it (T8 before T5) |
| `lower.chiral:288-327`, `:367-377`; `E363`'s `tt-base` and T7 | the env, `expected` and every annotation stay base; T7' gives an outlined block's carrier parameters the binders' carried elements (`:360`) | `E363`'s `tt-base` maps `tt-rng` to `tt-i64` and `tt-ix` to `tt-word` inside a carrier's arguments; T7 re-keys a binder's carried type into the block | constrains: `tt-base` maps an element `tt-rng` to `tt-i64`, so `def-sigs`' refined domains reach `expected` base; T7's re-key walks into a carrier's element argument. Every block parameter that is not one of the TFn's own binders stays base, as `E363` leaves it: a carrier let-bound from a producer and used inside a non-tail `case` crosses an outlined block untied (the gate row below) |
| `prog/` fixtures `tools/test/samples/e259/t2_carried.prog:11-21`, `t4_guarded_write.prog:8-10` | the proved rows name `t2_carried.prog`'s `t2-gen` access and `t4`'s `Arr` read after its seal (`:436-444`) | each `compile-main` makes its cell from `buf-new` in a `let` and uses it inside a non-tail `case` the lowering outlines (`expr-case` to `outline`, `lower.chiral:364`, `:367-377`); the outlined block's parameter for the cell is base, so `t2-gen`'s seat atoms meet an argument with none and S drops them, and `t4`'s cell returns from a block whose result is base, so `seal-arr exit`'s E2t premise fails | constrains the gate: each proved row is its fixture's pattern with the cell held by a caller's own binder or used straight-line, as `E363`'s P4 and P5 are patterns (`E363 SPEC:365-366`); each verbatim fixture is a demoted row whose census names the outlined block's edge. Carrying a let-bound carrier's tie into an outlined block is `lowering-and-emit/LE76`'s (§5) |
| `check.chiral:343-344` `seed-params`; `:225-228` `ck-handle?`; `:68-77` `tal-ty=?` | E1t ties a parameter at entry, a `tt-ro` parameter "marked read-only" (`:366`) | `ck-handle?` passes a `tt-word` handle and otherwise calls `ck-carrier-in?`, whose `tal-ty=?` against `(tt-data dn nil)` would answer false for a `tt-ro` | constrains: `seed-params` seeds the register file with the carrier at base (element and `tt-ro` stripped, as `E363` holds the capacity beside the register, `LE68.md:413-416`) and E1t enters the tie with its read-only mark; `tt-ro` stands only in signatures, so `ck-handle?`, `ck-carrier-in?` and the register-file arms never meet one |
| `check.chiral:169-185` `ck-app`; `E346`'s `tal-sub?` meeting a signature result to its annotation (`E346 SPEC`, the `ck-args` row) | E2t accepts a producer's annotation element where its premises hold (`:367`) | `ck-app` meets each signature result to the annotation; the producer's signature element is `tt-word` (the loader's `A` lowered, `compile-front.chiral:100`), and `tal-sub?` decides a refined element before it delegates (design `:344-349`) | constrains: for the five producers `ck-app` meets the annotation with its element position read by E2t, and the rest by `tal-sub?`; E2t's premises read a five-row table of source positions in `check.chiral`, each producer's fill and carrier sources: the four `load-extern-buf` fixes (`buf.chiral:41`, `:44-46`) and the exit's one source, which `prim-table` fixes (`compile-back.chiral:68`) |
| E2t, F7el, F10el against `tal-sub?` | `tal-sub?` decides the element "before it delegates" (`:344-349`) | an argument's element atoms live in the tie table and its register holds the base type, so a pure type relation cannot see them | constrains: the element meet is `tck-elem-meet`, taking the tie table, the argument register and the seat, called at F7, F10 and E2t ahead of `tal-sub?`; `tal-sub?` then compares the carrier with its element position skipped where the seat's element is `tt-rng` or the seat is `tt-ro` |
| `erase.chiral:502-506`; `:220-234` `nt-walk`; `:298-303` the `i-const` arm | `tt-ro` erases to its inner type (`:339`); the mutant "`tt-ro` kept through `erase` (the corpus moves)" (`:485`) | `erase-fn` drops parameter and result types and keeps the arity (`:508-510`); `nt-walk` reads prim signatures alone (`seam-offender`, `:241-249`), never a `TFn` parameter; the `i-const` case is exhaustive over `TalTy` | constrains: `erase` reads `tt-ro` at one site, `E363`'s kept count over parameters other than `tt-ghost`, where a `tt-ro` counts; the `i-const` arm gains `tt-ro` answering `xi-err` (unreachable: no constant is typed `tt-ro`). The design's mutant has no site to keep a type at, and is spelled as the count skipping `tt-ro` (mutant ME13), which moves `nparams` and the ELF of every program with a read-only `Buf` parameter. No corpus root imports `memory/buf` (grep of `corpus.tsv`'s paths, 2026-11-19; its `Buf` is a local data type with a constructor), so ME13 is killed on a fixture, row I3e |
| `E363`'s S at `lower-pool`'s `nil` arm (`E363 SPEC:79`); T9's set from `N8` | S infers the read-only seats before round 1 over "a function in the image" (`:380-381`) | a function `N8` leaves unchecked passes the pool unchecked, so its own RO is re-checked by nobody | constrains: the inference treats a T9 function as outside the image: none of its parameters is marked, and a use at one of its seats disqualifies, as question 7's list reads for a function outside the image |
| `E363`'s monotonicity statement (`E363 SPEC:80`) | S extends with element atoms and stays monotone (question 9, `:311`) | W-el, E2t, an invariant edge and E5t each read the held atoms; none reads the absence of an atom as a premise (E4t reads a redefinition) | agrees: each verdict fails sooner under fewer atoms except E5t, which passes once a class holds none, and S drops on E5t; the read-only set is fixed before round 1, so it stays out of the rounds. Row M3 tests order independence |
| `E345`'s `i-cast` (`E345 SPEC:212-221`) | whichever of `E345` and this element lands second writes E3t and C-el (question 13, `:315`) | `i-cast` exists in no tree; `E345` is SPEC `audited`, unbuilt | constrains the order: step 1 writes E3t, C-el and the cast-copy RO row where `E345` step 2 has landed; otherwise those three rows and their mutants are owed to `E345`'s build (§5) |
| `tools/test/samples/e39/corpus.tsv` (Phase 58) | every corpus ELF byte-identical (`:470-472`) | a root's blob hash moves when its blob holds a moved module (`E363 SPEC:82`) | constrains: step 0 measures which rows' blobs hold a file each step touches, each step re-pins exactly those rows, and no ELF moves |
| `prog/settle-census.chiral`, `tools/test/samples/e363/census.tsv` (`E363`'s C1c, C2c) | a per-function element census, pinned (`:473-474`) | `E363`'s census lines are pinned whole by Phase 164 | constrains: the element census prints in a section of its own, pinned at `tools/test/samples/e368/census.tsv`; `E363`'s lines stay byte-identical, so Phase 164 does not re-pin |

- **Constraints carried into §3:** T10 a third case in the targs walk at `Buf`'s argument 1
  and `Arr`'s argument 0, its own helper; `nc-elem` and `lc-elem` carrying T11's element from
  `tnc-keep` to `emit-call`; T11's fold over negative-level neutrals and the re-key to
  registers or ghosts in `emit-call`; `A`'s position from the producer's own type; T12 as
  `sle-exit-a`, the exit's `emap` entry, MB13 re-spelled; `gmap` widened by T10's atoms and a
  body walk for T11's; `tt-base`'s element arm and T7's re-key into the element; the patterns
  for the proved rows, the verbatim fixtures as demoted rows; `seed-params` stripping the
  element and `tt-ro` into the tie; `ck-app`'s producer arm and E2t's five-row table;
  `tck-elem-meet` ahead of `tal-sub?`; the `tt-ro` count in `erase` and mutant ME13; T9
  functions outside the read-only inference; E3t and C-el by `E345`'s state; Phase 58
  re-pins; the element census in its own file.
- **Refusals:** none. Every target admits Shape E.
- **Prior art for the build's forks.** The design's sources stand for the shape: DTAL's
  element type in the array type (FD-214, `records/findings.md:6262`), Liquid Types'
  refined instantiation (FD-195, `:5862`), Houdini's weakening (FD-228, `:6574`), the
  variance rule (FD-232, `:6650`), parametricity (FD-62, `:1964`), the untrusted producer
  (FD-175, `:5586`). Two forks are new at the build. *A type argument the front erases
  reaching the lowering as an annotation* (T11's `nc-elem`): `E363`'s ghost argument is this
  tree's precedent, Why3's ghost code read as `GHOSTCAV14:66` (FD-228); the queries "type
  application", "type instantiation", "explicit instantiation" and "type argument" over
  `records/findings.md` found nothing on an assembly-level instantiation carried as an
  erased annotation; TALx86's explicit instantiation at a call is cited by the tree
  (`docs/decisions/decision-tal-word-top.md:313`) and unpinned: owed research. *A read-only
  inference as an allowed-use list, re-checked*: FD-232's `Cell` row (`NOMICONSUBTY:162`)
  and FD-175 §1, as the design cites them; no further query.

## 3. Change plan (ordered, commit-sized)

Both steps touch `lib/` and owe the build rule (`docs/definitions/working-discipline.md`):
build-new, test, promote, generations from one blob until two consecutive agree, a non-empty
check before every `cmp`, a stop at `C4`. Neither moves emission, so each converges at
`C1 == C2`; a step that does not is stopped and reported. One lib-touching build in flight
at a time; a step built on an older base is re-run on HEAD before it lands. Every compile
runs under `tools/contain/contain.sh`.

### Step 0: preconditions (no commit)

- **`E363` steps 1 to 4** (lowering-and-emit; ledger `design`, unbuilt; SPEC `audited`):
  **both steps stop until they land.** They bring `E330`, `E346` steps 1 to 3 and
  `enforcement/N8`, and with `N8` the walk inside the compiler closure. `E363` step 5
  (`E319`) is not a prerequisite.
- **`E345` step 2** (enforcement; SPEC `audited`, unbuilt): either order. Its state at step
  1's base decides whether E3t, C-el and row RC2 land here (§2).
- **Every cited line re-taken** at each step's base, by name, beside the table at the head
  of this file; `E363`'s helpers (`tt-base`, `gmap`, the tie table, `tck-fn-acc`, `settle`)
  read by their landed names.
- **Phase 58.** Measure which `corpus.tsv` rows' blobs hold a file of each step.
- **Baselines taken:** `tools/test/run-tests.sh`'s summary line; Phases 26, 58, 61, 143
  and 164 at their pins.

### Step 1: the forms and the walk, on hand-built TFns

- **Target:**
  - `ssa.chiral`: `TalTy` gains `(tt-ro (t TalTy))`, appended last.
  - `check.chiral`, every new name `tck-`-prefixed, extending `E346`'s and `E363`'s state:
    `tal-ty=?` gains a `tt-ro` arm answering false against everything; `tck-sig-wf` exempts
    a `tt-rng` at `Buf`'s argument 1 and `Arr`'s argument 0, and admits `tt-ro` only around
    a `Buf` parameter; the element tie `p ~ elem(c, ro)` in `E363`'s tie table; `seed-params`
    stripping the element and `tt-ro` (§2); E1t, E2c, E4t (in F8), R-el, W-el, E5t, RO;
    E2t with its five-row source table and `ck-app`'s producer arm; `tck-elem-meet`
    (invariant per atom under substitution, an aliased ghost read as its source as `E363`'s
    `tt-ix` substitution reads it; covariant by `entails` at a `tt-ro` or `Arr` seat; no
    atoms against a refined seat refused) called at F7el, F10el and E2t; `tck-fn-acc`
    gaining element verdicts (W-el, E2t, each invariant edge, E5t, RO), per atom. Where
    `E345` step 2 has landed: E3t in its `i-cast` arm and C-el.
  - `erase.chiral`: the `i-const` arm's `tt-ro` case answering `xi-err`.
  - Every other exhaustive `TalTy` case the kernel names at the base gains an arm reading
    through `tt-ro`. At HEAD only `tal-ty=?` and `erase`'s `i-const` are exhaustive; every
    other `TalTy` case carries a `_` arm (`E346 SPEC:77-78`); the cases `E346` and `E363`
    add (`tal-sub?`, `tck-sig-wf`, `tt-base`) are re-taken at the base.
- **Gate:** registers Phase 167, `tools/test/carried-element.sh` behind
  `prog/gate-carried-element.chiral`, fixtures under `tools/test/samples/e368/`, with §4's
  step-1 rows. Every row is a hand-built `TFn` through `ck-fn` and `tck-fn-acc`; each
  mutant runs on a scratch `lib/` copy compiled under the gate program (`E346`'s idiom,
  `E346 SPEC:90`).
- **Size:** about 300 lines into the trusted checker (the tie and E1t, E2c, E4t 60; R-el
  and W-el 40; `tck-elem-meet` 50; E2t and `ck-app`'s arm 55; E5t, RO and C-el 45; F7el,
  F10el and `seed-params` 25; `tck-sig-wf` and `tal-ty=?` 15; E3t 10) and the form 5;
  fixtures and judge rows about 280. No producer writes an element or a `tt-ro`, so no
  verdict over the shipping pool moves and no byte moves.

### Step 2: the translation, the producers, the read-only inference and S (one commit)

One commit: an element claim with no weakening reaches `N8`'s check unmet (design `:499-503`).

- **Target:**
  - `lowspec.chiral`: `NCore` gains `(nc-elem (t NTalTy))`.
  - `compile-front.chiral`: T10 in the targs walk (§2); `tnc-keep` appending `nc-elem` at a
    table producer's `A` (T11's fold over negative-level neutrals); `A`'s position from the
    producer's type; `bridge-sig`'s `emap` entry for `"seal-arr exit"`; `gmap` widened by
    T10's atoms and the body walk for T11's (T5').
  - `seal-erase.chiral`: `sle-exit-a` and the `seal-arr` arm calling it (T12).
  - `compile-back.chiral`: `ncore->core` and `clits-nc` arms for `nc-elem`.
  - `upper/lower.chiral`: `LCore` gains `(lc-elem (t TalTy))`; `expr` refusing it;
    `emit-call` stripping a trailing `lc-elem` and writing its element into the `i-prim`
    annotation, re-keyed to registers or ghosts; `tt-base`'s element arm; T7's re-key into a
    carrier's element (T7').
  - `settle.chiral`: before round 1, the read-only inference (the greatest set of `Buf`
    parameters, outlined blocks included, whose register and its `i-cast` copies are used
    only as an `i-sget` handle, an `i-cast` source to a read-only destination, or an
    argument at a `tt-ro` seat of a function in the image; T9 functions outside it), each
    wrapped `tt-ro`; element seats of T8 and T9 functions based; in each round, element atoms
    at seats and at producer annotations as candidates, dropped on a failed W-el, a failed
    E2t premise, an unmatched atom at an invariant edge (from the side holding it) and an
    E5t use (every atom of the tie's class), a failed element falling to `tt-i64`; the
    element census per function: elements carried, atoms dropped with the cause (a write, a
    producer premise, an edge, an escape, outside the image), read-only seats.
  - `prog/settle-census.chiral`: the element section, beside `E363`'s lines unchanged.
  - `tools/test/region-buffer.sh:144`: MB13's needle re-spelled to the `sle-exit-a` call.
- **Gate:** §4's step-2 rows. Mutants of the translation and S run through
  `tools/test/mutant.sh`'s compiler rebuild; the walk's mutants of step 1 stay on the scratch
  tree. Phases 58 (re-pinned rows only), 61 (MB13 re-spelled, every pin unmoved) and 164
  (every pin unmoved) green; Phase 26, and Phase 46 once `E243` has registered it, green
  on the needles over the targs walk T10's helper leaves matching once (§2).
- **Size:** about 310 lines (T10 40; T11's channel, fold and re-key 75: `nc-elem` and
  `lc-elem` arms 15, `tnc-keep` 20, `emit-call` 30, `A`'s position 10; T12 and the `emap`
  entry 12; T5' with the body walk 30; `tt-base` and T7' 20; read-only inference 60; element
  candidates, edges and drops 70; census 30 outside the count); fixtures about 260. Every
  element type, `tt-ro` and annotation element erases, `sle-exit-a`'s `A` drops with the
  erased arguments, and every access emits as `E363` leaves it, so emission does not move.

## 4. Conformance gate

- **Baseline:** Phase 167 does not exist. Nothing was measured by this run; step 0 takes
  the suite's summary line and Phases 26, 58, 61, 143 and 164 at their pins, and every
  phase green there stays green.
- **Expected:** Phase 167 green with each landed step's rows and every mutant killed;
  Phases 26, 58, 61, 143 and 164 green as step 2 states (143, `E346`'s, over the walk
  step 1 extends), and Phase 46 once `E243` has registered it.
- **Named phase:** Phase 167, "a carrier's element refinements carried into lowered code
  (E368)", `tools/test/carried-element.sh`, judge `prog/gate-carried-element.chiral`,
  fixtures `tools/test/samples/e368/`. Every judgment native. 161 to 166 are claimed
  (`E367` shares 161, `docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:97`;
  `E211` 162, `E362` 163, `E363` 164, `E364` 165, `E366` 166); `run-tests.sh` at HEAD
  registers none above 147.

**Step 1 rows** (hand-built `TFn`s; each refuse row names its rule, each accept row is its
twin).

| row | input | expected | mutant |
|---|---|---|---|
| RW1, PW1 | `i-sput` of a value outside the element through a tied register; inside it | refused, W-el; accepted | W-el skipped |
| RW2 | `i-sput` through a read-only register | refused, W-el | W-el reading no mark |
| RV1 | a refined cell at a writing `Buf` seat over `tt-word` | refused, `tck-elem-meet` | covariant at a writing seat (Shape C): accepted |
| RV2, PV2 | a cell under 4 at a writing seat under 10; the same at a `tt-ro` seat under 10 | refused; accepted | invariant at a `tt-ro` seat: PV2 refused |
| RV3, PV3 | an `Arr` under 10 at an `Arr` seat under 4; under 4 at a seat under 10 | refused; accepted | `entails` read backwards |
| RV4 | an invariant edge whose symbolic atom does not match after substitution | refused | substitution skipped, the atom compared by key |
| RP1, PP1 | `buf-new` with a fill outside its annotation's element; inside it | refused, E2t; accepted | E2t's fill premise skipped |
| RP2 | `seal-arr exit` claiming an element its source's tie does not entail | refused, E2t | E2t's carrier premise skipped |
| RT1 | an element read after the handle's register is redefined, its access proved | refused, E4t | E4t dropped: accepted |
| RE1 | a tied register as an `i-con` field | refused, E5t | E5t dropped |
| RE2 | a tied register as an `i-sput` value | refused, E5t | E5t dropped |
| RC1 | a call's result whose callee returned its refined `Buf` parameter, a value outside the element written through it, the caller's original register then read | refused, W-el through E2c | E2c dropped: the write is admitted through an untied handle |
| RO1 to RO7 | a `tt-ro` register as an `i-sput` handle, at a writing `Buf` seat, as a producer's carrier argument, as an `i-con` field, as an `i-sput` value, as an argument of a prim outside the table, at a seat of a function outside the image | each refused, naming RO | RO dropped: each accepted |
| RO8 | a read-only register returned | refused, RO | RO allowing a return |
| RS1 | `tck-sig-wf` over a `tt-rng` at a `Buf`'s argument 2, at a nested carrier's element, and a `tt-ro` around an `Arr` and at a result | each refused | the exemption at every argument: accepted |
| PR1 | `i-sget` through a tied `p` feeding an index into a cell of capacity 4, the element under 4 | the access proved | R-el installing no fact: refused |
| T1r | `tal-ty=?` with `tt-ro` on the left against each `TalTy` (the right-hand `tt-ro` meets `tt-word`'s left arm, which answers true, and `tal-sub?` keeps every such pair from it, design `:339-343`) | false at every pair, `tt-word` included | the `tt-ro` arm answering as `tt-word`'s: true |
| RC2 | where `E345` step 2 has landed: a cast to a refined element; a cast to `tt-ro`; a `tt-ro` register's cast copy at a writing seat | refused, C-el; C-el; RO through E3t | C-el dropped; E3t keeping the tie and losing the mark |
| RC3 | where `E345` step 2 has landed: a tied register cast, the copy read | the read takes the element's facts | E3t not copying: the read takes none |
| S2g | `tck-fn-acc` over a function failing one element atom of two at a seat | the failing atom alone reported | the seat reported failed whole |

**Step 2 rows** (compiled fixtures; each reads the element census and the settled
signatures).

| row | input | expected | mutant |
|---|---|---|---|
| P1 | `t2-gen`'s pattern: a caller holding the cell in its own binder passes it at the element `(< m)` against the capacity `m` | settled `bx-proved`, `ck-fn` admits, run exits as pinned | T10's re-key off by one: the atom names the wrong binder and the row demotes |
| P2 | `t1_table_index.prog`'s pattern: an element under 4 indexing a cell of capacity 4, straight-line | proved | T11 writing no annotation element: demoted |
| P3 | `t4`'s guarded write (W-el), the caller passing its tied cell at `k = 5` in a call scrutinee | `t4`'s seat atoms kept | S dropping at a matched edge: dropped |
| P4 | the seal's pattern: a cell from `buf-new` sealed straight-line, then `arr-get` feeding an index | proved through `seal-arr exit` (E2t) | T12 skipped: the exit has no element and the row demotes |
| P5 | `t2-read`'s `Arr` parameter read and returned at its refinement | the result seat met (F10) | E1t tying no `Arr`: S bases the result |
| P6 | a refined cell passed to a monomorphic callee at the same element, both sides reading | both accesses proved | invariant compared by key without substitution: an edge drops |
| P7 | `buf-grow` of a refined cell with a fill inside the element, the new cell read | proved | E2t's carrier premise read from no tie: demoted |
| P8 | `t2-get`'s pattern: a generic reader of a refined cell | its seat inferred `tt-ro`, the caller's atoms kept | the inference skipped: the edge to the `tt-word` element drops them |
| P9 | a symbolic producer element `(< k)`, `k` a kept parameter, and `(< m)`, `m` an erased binder given a ghost (T5') | both proved | T11 dropping symbolic atoms: demoted |
| D1 | a generic `fill` writing the cell | `bx-open`, cause: the edge | S not dropping at an edge: `N8` refuses, the compile fails closed |
| D2 | the cell stored in a constructor field | `bx-open`, cause: escape | E5t's drop skipped in S: `N8` refuses |
| D3 | the cell returned through a def used as a value | `bx-open`, cause: outside the image (T8) | T8 not basing element seats: `N8` refuses |
| D4 | a write the walk cannot meet though the kernel did | `bx-open`, cause: the write | W-el's drop skipped: `N8` refuses |
| D5 | a list of in-range indices read and used as an index | `bx-open`, nothing carried (question 11) | (none: it pins the limit) |
| D6 | `t2_carried.prog` and `t4_guarded_write.prog` verbatim | Phase 61's exits unchanged; `t2-gen`'s access and the sealed `Arr`'s element `bx-open`, cause: the edge at an outlined block's base parameter | (none: it pins §2's limit) |
| RI1 | the read-only inference admitting a parameter whose only write is two calls deep, through a callee that is not `tt-ro` | left unmarked | the inference reading one call deep: `ck-fn` refuses RO and the compile fails closed |
| RI2 | a parameter of a function `N8` leaves unchecked, used only as an `i-sget` handle | left unmarked | T9 functions inside the inference: marked, re-checked by nobody (the row reads the settled signature) |
| M3 | the corpus pool and the fixtures settled in order and in reverse | identical settled signatures, read-only sets and element census | an E5t drop read as absence success: the orders differ |
| I1e | every corpus ELF of `tools/test/samples/e39/corpus.tsv` | byte-identical to step 0 | (none of its own: no corpus root links `memory/buf`, §2; I2e's and I3e's mutants move bytes) |
| I2e | every step-2 fixture | ELF byte-identical between the step-0 compiler and the step-2 compiler | `sle-exit-a`'s `A` kept through the front (no `emap` entry): the exit's arity moves, or the def skips |
| I3e | P8's fixture, its reader's seat inferred `tt-ro` | the reader's `nparams` its kept count; ELF byte-identical to step 0 | ME13: `erase`'s kept count skipping `tt-ro`: `nparams` one lower and the ELF moves |
| C1e | the element census for the corpus and the self-compile | pinned in `tools/test/samples/e368/census.tsv` | (rows above move it) |

- **Mutant:** every row names one except D5 and D6, which pin a limit, and I1e and C1e,
  which the other rows' mutants move; each named mutant is run: step 1's on the scratch
  tree under the gate program, step 2's through the compiler rebuild. A row whose mutant
  does not move it fails the phase.
- **Done when:** Phase 167 reads green with every row of the landed steps and every mutant
  killed, Phases 26, 58, 61, 143 and 164 stay green (46 once `E243` registers it) with only
  the re-pins step 2 names, every corpus
  ELF and every step-2 fixture's ELF is byte-identical to step 0, and the compiler converges
  at `C1 == C2` at each step.

## 5. Residue and links

- **Deliberately unbuilt:** a data type's element (question 11; the design's roster row R2,
  blocked on R1); the lower type variable (Shape V; the `revisit` R1 of `E185` beside
  `docs/decisions/decision-tal-word-top.md:313`, and the author question 15); the trap
  (`enforcement/N19`); the typed copy and fill routines that E2t trusts (`LE56`);
  speculation (`records/author-calls.md:656`).
- **Owed, from this run, for the orchestrating session:**
  - (1) Closed: the roster row is open as `lowering-and-emit/LE76`
    (`docs/arcs/lowering-and-emit-arc.md:717`): a carrier let-bound from a producer keeps its
    tie, capacity and element, across an outlined block's parameter. `E363`'s T7 and this
    element's T7' carry a TFn's own binders alone (§2), so every refined cell made in a body
    and used inside a non-tail `case` loses its facts; row D6 pins it.
  - (2) If `E345` lands after this element: E3t, C-el and rows RC2, RC3 with their mutants
    are `E345`'s to write. Its SPEC (`audited`) does not yet state them; a `revisit` on it
    with this SPEC as trigger, as R4 was recorded (`docs/arcs/enforcement-arc.md:569`,
    `E346 SPEC:624`).
  - (3) Research: TALx86's explicit type instantiation at a call, the precedent for T11's
    erased annotation, pinned with an `FD` row.
  - (4) The design's R5: a `doc-audit` of `docs/arcs/parts/enforcement-N15.md:351-358` and
    `docs/decisions/decision-tal-word-top.md:320-325` after the build, since the slot face
    then carries an element.
- **Follow-on:** `enforcement/N19` sheds the trap at an access an element read proves;
  `LE56` types the copy and fill routines E2t trusts.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE56`, `LE64` (`E346`),
  `LE68` (`E363`), `LE71` (this element), `LE72`, `LE76`; [[arcs/enforcement-arc]] `N8` (`E18`),
  `N15` (`E345`), `N18`, `N19`; `E185`, `E259`; [[records/findings]] FD-62, FD-152,
  FD-175, FD-195, FD-214, FD-228, FD-232; [[banks/erasure]], [[banks/memory]],
  [[banks/attack-position]].

⚑ *2026-11-19: residue 3 closed by [[records/findings]] FD-233. T11's annotation is TALx86's `tapp` restricted to the five producers, and E2t is TAL's jump re-check cut to the `A` seats. Two differences to state at build: T11 drops an atom naming no register or ghost where TAL refuses an ill-formed type (sound, a dropped atom only weakens the claim), and the producers' parametricity in `A` is trusted where TAL checks the callee abstractly.*

⚑ *2026-11-19, from `lowering-and-emit/LE76`'s design (R2, R4): once `LE76` builds, T7' retires and D6's let-bound fixtures become proved rows; the gate's D6 pointer then reads `LE76`.*
