---
element: E413
slug: lower-level-type-variables
title: "**Lower-level type variables**"
design: arcs/parts/lowering-and-emit-LE99.md
status: audited
updated: 2026-11-23
---

# E413 SPEC: **Lower-level type variables**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE99.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Citations into `lib/`, `tools/` and `prog/` are read at `6f995fd9` (no `lib/` or `prog/`
file differs from `9db8253f` or `d1d607c8`). Every count marked *probe* was measured
2026-11-23 on shredtower through `tools/contain/remote.sh` at HEAD `d1d607c8`, under
`contain.sh` at 3072 MB, peak 252 MB: the design audit's census
(`le99a-census.prog`, `records/probes/session-5ac3cc62-le99-audit.tar.xz`) re-run over
`prog/compiler.prog`'s blob (1,177,284 B) after `front-load` and the closure pass at round
one, with four walks added (question 13's dispatcher positions, the non-returning prims'
positions, constructions with no expected type, data parameter invariance), and the same
census over each of Phase 58's and Phase 61's roots. Sources and logs are in
`records/probes/session-5ac3cc62-e413-spec.tar.xz`; no ELF is archived. No compiler
generation was built.

## 1. Deliverable

- **After this runs:** the lowered floor names a type variable where it wrote the word.
  `TalTy` carries `(tt-var k)` and the empty type `(tt-bot)`; `TFn`, `TalSig`, `NDef` and
  `NPrim` carry the count of their type-sorted erased binders, `DData` and `NData` their
  arity; the front lowers each erased type argument in the caller's scope and carries the
  list on an `nc-inst` wrapper at the call's head, through `lc-inst`, onto `i-call` and
  `i-prim`; outlined blocks are called at the identity instantiation; `ck-fn` checks each
  argument well formed, substitutes, then meets each seat, and reads every body with its
  variables abstract; `ck-con` and case branches read the annotation's and the
  scrutinee's arguments (`E345`'s K2 inverted); slot forms are typed by the carrier's
  element; a data parameter reaching a writable carrier is invariant and an absent list is
  no top there; `exit` and `halt` answer `tt-bot` and end their block at a checked
  non-returning terminator `t-noret`; `erase`, `optimize` and `eval` drop every type
  argument, which emit nothing. Phase 205 gates it; Phase 141 (`E344`) is the
  compiler-wide acceptance.
- **Chosen shape:** Shape A with A1 (design §5, `docs/arcs/parts/lowering-and-emit-LE99.md:218-224`),
  with the audit's FIXes 1 to 5 (`:378-405`) and the 2026-11-22 settlement (`:421-423`):
  question 19's word seat is `E416`'s (its gate carries `peek-arith`), question 20's `exit`
  and `halt` take an empty result checked at a non-returning terminator, and this SPEC
  carries `halt-forge` as a refused row.
- **The series.** The steps that write a `tt-var` into a `TFn` land in one promotion
  series with `E416` (design question 13, `:240`; `docs/arcs/parts/lowering-and-emit-LE100.md`
  build order, `:151-166`). §3 places every step of both elements.
- **Non-goals:**
  - A refined type argument and the cast rule's refinement half: steps 5's, after `E346`
    commit 2a and `E363`'s translation (design questions 6 and 14).
  - The 8 type arguments at a variable the def does not bind (all in `#(applyn:1)`), the
    dispatcher's statement, the arrow's lowering, `B4`'s join and every construction with no
    expected type: `E416` (`LE100` questions 13, 11, 12, 17).
  - `lowering-and-emit/LE102`, a construction whose variable no field fixes: not folded
    (§2, K12).
  - A type argument at a local head: `E325` and `E416` (design question 15).
  - `E368`'s producer table and `tt-ro` inference: `E368`'s revisit (design question 16).
  - A higher-kinded binder: none in the compiler (*probe*: 0 of 106 erased binders); it
    stays erased with no number, as K1 states.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/ssa.chiral:22-23`, `TalTy` | gains `tt-var k` | five constructors; appended forms keep every tag. `erase-instr`'s `i-const` arm is exhaustive over `TalTy` (`lib/lowering/tal/erase.chiral:298-303`) | agrees (K3) |
| `ssa.chiral:43`, `:48`, `:53`, `:29-30` | a count on `TFn`, `TalSig`, `DData`; type arguments on `i-call`, `i-prim` | every constructor and pattern site spells the arity: `(tfn ` 56 sites over 15 files, `(talsig ` 26 over 9, `(ddata ` 24 over 7, `(i-call ` 24 over 13, `(i-prim ` 25 over 14 (`grep -cF`, `lib/`, `prog/`, `tools/test/`) | constrains (K3) |
| `ssa.chiral:41`, `TalTerm` | question 20's settlement: "a block whose result is that type must end in a non-returning terminator" | `t-ret` and `tt-case` alone; no form ends a block without returning, and the walker in `lib/lowering/upper/lower.chiral:288-315` has no early exit from an expression | constrains (K9): a terminator and a propagated result are added |
| `lib/lowering/lowspec.chiral:30-33`, `:38-49`, `:56-57`, `:67`, `:69-70` | `nt-var k`; a wrapper in `NCore`; counts on `NDef`, `NPrim`, `NData` | `NCore` is matched exhaustively by `ncore->core` and `clits-nc` (`lib/lowering/compile-back.chiral:39-51`, `:103-115`) alone, `fold-napp` builds the spine (`lib/lowering/compile-front.chiral:119`) | agrees |
| `compile-front.chiral:71-82`, `term->ntalty` | the front resolves each binder against "the def's binder table threaded through `term->ncore`" (design §6 Size) | `term->ntalty` takes no scope: a `t-var i` in a kept domain is a de Bruijn index at that domain's Pi depth, and `peel-def` reads the domains through `ty-kept-doms` (`:180-183`), which flattens the chain and loses the depth; `peel-ret` (`:230-237`), `prim->n` (`:445-451`), `field-tys->n` (`:355-361`, where a field's `t-var i` names parameter `np - 1 - i`, `lib/surface/data.chiral:26-30`) and the blame mirror `why-doms` (`:283-288`) call it the same way | constrains (K1): a scope on `term->ntalty` and a depth-carrying peel |
| `compile-front.chiral:127-163`, `term->ncore`, `tnc-keep` | the type arguments are lowered "in the caller's scope" | `term->ncore` tracks no depth; `tnc-keep` drops every erased argument by position (`:156-163`) from one position list per callee (`ty-erased`, `:187-190`), which does not say which positions are type-sorted | constrains (K2) |
| `compile-front.chiral:445-451`, `prim->n`; `lib/ports/process.port:13-14`; `lib/memory/buf.chiral:41-47` | two polymorphic prims, `exit` and `halt` (census) | `exit` and `halt` are `(-> (0 A (type 0)) (=> I64 A))` and `(-> (0 A (type 0)) (=> Str A))`, so `A` is the bare codomain and in no kept domain; `buf-new`, `buf-put`, `buf-get`, `buf-grow`, `buf-snapshot`, `buf-from-arr`, `arr-get` and `seal-arr` bind `(0 A (type 0))` too, outside the compiler's closure | constrains (K8, K10) |
| `compile-back.chiral:26-31`, `:79-87`, `:145-146`, `:268` | `ntalty->talty` gains the arm; `def-sigs`, `nprim->ts`, `ndatas->ddatas` carry counts | agree; `lower-pool` calls `compile-fn` with the `NDef`'s fields (`:268`), so the count rides `NDef` | agrees |
| `lower.chiral:124`, `St`; `:367-388`, `outline`, `build-outline` | the outlined block carries its parent's count and is called at the identity (design question 11) | `outline` builds the block's `TFn` and its call from `St` and the env alone; nothing in `St` knows the parent's count | constrains (K5): `St` gains the count, 16 `(st ` sites in `lower.chiral` |
| `lower.chiral:338-345`, `emit-call`; `:263-271`, `mk-calls`; `:232-259`, `mk-slot-get`, `mk-slot-put` | the meet reads the instantiated signature (FIX 5) | `emit-call` passes the raw domains to `expr-args` (`:340`) and annotates with the raw result; `mk-calls` writes the annotation `ret` on `i-call`, `i-prim` and `i-sget` (`:237-238`) | constrains (K5) |
| `lower.chiral:296-301`, `expr`'s `lc-global` arm; `:328-336`, `expr-app` | a call is an application | a polymorphic global applied to type arguments alone is a bare `lc-global` once `tnc-keep` drops them, read at `:296-301`; under the wrapper it arrives as `lc-inst` outside any `lc-app` | constrains (K5): `expr` and `expr-app` both strip `lc-inst` |
| `lower.chiral:347-355`, `expr-con`; `:306-307`; `lib/lowering/upper/optimize.chiral:254` | K2 inverted: `ck-con` reads the annotation's list | `expr-con` annotates `(tt-data dn nil)` whatever its `exty` (`:355`), reads `ftys` raw (`:351`); `:306-307` gives `expr-con` `(tt-data dn nil)` with no expected type; `mk-entry` re-materializes a nullary constructor at `(tt-data dn nil)` (`optimize.chiral:254`) | constrains (K6); `:306` and `optimize.chiral:254` are `E416`'s (R9, `LE100` FIX 2) |
| `lib/lowering/tal/check.chiral:68-99`, `:149-178`, `:195-207`, `:236`, `:247-276`, `:309-351` | edited over `E345`'s preorder | still `tal-ty=?` with the word wildcard: `E345` is unbuilt (ledger `design`, SPEC `audited`) and its step 3 deletes `tal-ty=?`, `targs=?` and `tys=?` | constrains (K4): this element edits `E345`'s `tal-ty<=?` and `tys<=?`, read at the base |
| `check.chiral:236`, `slot-val-ty`; `:270-275` | `i-sget` met above the element, `i-sput` below | the `sw64` seat is `tt-word` for `Buf` and `Bbuf` alike; the handle's type is read only for its name (`ck-carrier-in?`, `:219-224`) | constrains (K7) |
| `check.chiral` in the compiler closure | not named | outside it (`tools/test/tal-check.sh` G18, `def ck-prog` absent from the compiler blob); so every checker change runs against Phase 141 at once, with no promotion | constrains (K11): a checker rule that refuses what today's lowering writes cannot land before the series |
| emitted bytes | "the frame slots of `E345`'s casts move" at the 104 call results in 65 defs and 150 call seats in 91 defs (FIX 4) | reproduced (*probe*: 104 in 65, 150 in 91, at `d1d607c8`). The series also lands `E416`'s sink: no `i-cast` whose source holds `tt-word` or an absent list where its target holds anything else (`LE100` question 16), so `E345`'s producer may keep none of the casts it writes out of the word or an absent list, and `E416`'s gate counts 0 over the compiler | constrains (K13): the move is every `E345` cast, not the 254 sites |

**Constraints carried into §3.**

- **K1, the type side's scope.** `term->ntalty` gains a scope `(List (Maybe I64))`, one
  entry per binder from the innermost: `(some k)` for a function's `k`-th type-sorted
  erased binder, `none` otherwise. Its `(t-var i)` arm answers `(nt-var k)` where entry `i`
  is `(some k)` and refuses (`none`) otherwise; the `t-pi` arm stays the word until `E416`
  (`compile-front.chiral:81`). A binder is type-sorted when it is erased and its domain is
  `(t-type n)`, the design's 80 (*probe*: 80 type, 26 other erased, 0 higher kind over 2,070
  globals); a binder of another erased sort takes `none` and stays `E363`'s. `peel-def`
  reads the kept domains with a new `peel-doms`, which walks the Pi chain carrying the
  scope, in place of `ty-kept-doms`; `peel-ret` reads the codomain under the whole chain;
  `prim->n` the same; `field-tys->n` under the data's scope, entry `i` the parameter
  `np - 1 - i`, `(some p)` where `kind-flags` (`:52`) marks `p` a type, so a data
  declaration's variables are numbered by position (design question 3) and an index
  position stays the word placeholder (`:96`). `why-ty` and `why-doms` take the same
  scope, so `sk-peel` names the position it names today. The callers are seven functions,
  all in `compile-front.chiral` (no file outside it calls `term->ntalty`,
  `term->ntalty-list` or `term->ntalty-targs`, grep at `6f995fd9`): `peel-ret` (`:230-235`),
  `peel-def` (`:245-258`), `why-ty` and `why-targs` (`:266-281`), `why-doms`
  (`:283-288`), `field-tys->n` (`:355-361`) and `prim->n` (`:445-451`); `peel-why`
  (`:326-337`) and `datas->n-k` (`:371-377`) pass their scope down.
  **A field variable past the declaration's parameters stays the word until `E416`.**
  The closure sum `#(clo)` is installed with no parameter and its fields are capture
  types in the site's context, naming the enclosing def's binders
  (`lib/lowering/upper/closconv-driver.chiral:269`; `LE100` §3 item 2). Under the data
  scope every such `t-var` refuses, `field-tys->n` answers `none`, `datas->n-k` drops
  `#(clo)` whole (`:376`), and every def that builds or cases a closure stops
  lowering. *Audit probe* (`e413a-front.prog`, `records/probes/session-5ac3cc62-e413-audit.tar.xz`):
  K1 as first written stops `#(clo)` in the compiler and in every root that makes a
  closure (59 of the 483 roots that resolve, the compiler among them), and nothing else:
  0 of 2,070 globals, 0 of 88 prims, 0 of 381 type arguments refuse beyond the 8 K2
  names, and the empty result reaches `exit` and `halt` alone. So `field-tys->n` answers
  `nt-word` for a `t-var` whose index is at or past the declaration's parameter count,
  inside the series and never promoted, until `E416`'s closure pass states each constructor's scheme
  (series b, `LE100` question 3). A `t-var` inside the parameters at an entry marked
  `none` (an index parameter named bare) still refuses, as K1 states.
- **K2, the body side's scope.** `term->ncore` and its four helpers gain the scope and a
  pending table, the def's binder entries outermost first: each leading `t-lam` (through
  `t-ann`) moves the pending head onto the scope, any other form empties the pending table,
  and an inner `t-lam`, a `t-let` and each of a case arm's `nv` binders push `none`. The
  maps gain a kind per position: `build-emap` and `build-pmap` (`:192`, `:199`) record each
  erased position with a flag, true at a type-sorted binder; `tnc-keep` lowers the argument
  at a flagged position through `term->ntalty` under the caller's scope into the type
  argument list and drops the others as today. A head with a non-empty list is wrapped
  `(nc-inst head targs)` before `fold-napp`. An argument naming a binder the scope marks
  `none` (*probe*: 8, all in `#(applyn:1)`) is `E416`'s (`LE100` question 13): until its
  commit lands in the series the front writes `nt-word` there, inside the series, never
  promoted. `ncore-blame` and `ncore-blame-keep` (`:294-320`) follow the same descent.
- **K3, the forms.** `ssa.chiral`: `TalTy` gains `(tt-var (k I64))` and `(tt-bot)`
  appended; `TFn` gains `(ntv I64)` after `name`; `TalSig` gains `(ntv I64)` first;
  `DData` gains `(arity I64)` after `dn`; `i-call` and `i-prim` gain `(targs (List TalTy))`
  last; `TalTerm` gains `(t-noret (dst I64) (op Str) (srcs (List I64)) (targs (List
  TalTy)))`. `lowspec.chiral`: `NTalTy` gains `(nt-var (k I64))` and `(nt-bot)`; `NDef` and
  `NPrim` gain `(ntv I64)`; `NData` `(arity I64)`; `NCore` `(nc-inst (head NCore) (targs
  (List NTalTy)))`. `lower.chiral`: `LCore` gains `(lc-inst (head LCore) (targs (List
  TalTy)))`. Every pattern site re-spelled; the matchers: `erase` (`erase-instr` `:298-311`,
  its `i-const` arm refusing `tt-var` and `tt-bot` with `const: a type variable or the empty
  type does not erase`, unreachable from checked code; `erase-instr-onto` `:343`;
  `tp-instr` `:438-439`; `erase-term` `:371` gains `t-noret`, erased by handing
  `(i-prim dst op srcs ty)` to `erase-instr-onto` over `(n-ret dst)`, so it takes the
  crossing branch `exit` and `halt` need (`lib/lowering/tal/crossing-wraps.chiral:26-27`,
  `erase-instr-onto` `:343-351`) and erases to exactly what today's `i-prim` then `t-ret`
  erases to; `tp-collect`'s terminator walk `:479-480` registers its `dst`),
  `optimize` (`:103`, `:105`, `:153`, `:155`, `:178`, `:211`, `:213`, and the four
  terminator walks `:129`, `:169`, `:196`, `:230`), `eval` (`:168`, `:171`; the terminator
  `:235`, where `t-noret` runs the prim and halts), `eff-lower` (`:63`, `:65`, and the
  terminator walk `:86`), `compile-back` (`instr-call` `:156`, `first-nonlowering-instr`
  `:301-309` and its terminator arm `:313`, `bterm-calls` `:163`), `check` (`:311`, step 1's
  refusal), and the two fixtures that walk `TalTerm`, `prog/optimizer-census.prog:108` and
  `prog/e362-env-prune.prog:67`. `lower.chiral`'s `EA` (`:127`) gains `(ea-noret (blk
  Block) (st St))` beside `ExprR`'s `er-noret` (K9). The five compiler sites keep today's
  instructions save one: at `E345`'s base a tail `exit` or `halt` result, typed `tt-word`,
  meets a declared return other than the word through a written cast before `t-ret`
  (`E345` K1, the returned register in `tail`); under `t-noret` there is no return meet and
  that cast and its register go (K13).
- **K4, `E345`'s names.** Where `E345` has landed, its `tal-ty<=?`, `tys<=?`, the `i-cast`
  arm and `l-ty-meet` are what this element edits; where `E330` re-spelled them, its
  spellings. Step 0 reads which.
- **K5, the lowering's instantiation.** `St` gains `(ntv I64)`, set by `compile-fn` from the
  `NDef`. `l-subst` (new, above the walker) substitutes a type list into a `TalTy`;
  `emit-call` takes the head's type arguments (empty for a monomorphic callee) and writes
  them as given: a count that differs from the signature's `ntv` is the front's defect,
  never reached from a checked kernel term, and adds no skip site (the arc's direction holds
  skip sites to shrink only, `docs/arcs/lowering-and-emit-arc.md:740`); `l-subst` leaves a
  variable past the list unsubstituted, and step 2's count rule refuses the `TFn` at the
  checker, where Phase 141 counts it as this element's defect. It passes the substituted
  domains to `expr-args`, annotates with the substituted result and writes the list on the
  instruction through `mk-calls`, which threads it to `i-call` and `i-prim` and gives
  `i-sget` the substituted result. `outline` writes the outlined `TFn` with `st-ntv` and
  its call with `(tt-var 0) .. (tt-var (ntv - 1))`. `l-ty-meet` meets `tt-var k` with
  `tt-var k` alone (design question 7), so the producer writes no cast into a variable.
- **K6, the known arguments.** `expr-con` annotates with `exty` where `exty` is `(tt-data dn
  as)` of the constructor's own data with `as` present, substitutes the fields under `as`
  before `expr-args`, and keeps `(tt-data dn nil)` otherwise. The producers with no
  expected type (`:306-307`, `optimize.chiral:254`) are `E416`'s, landing in the series
  (`LE100` R9).
- **K7, the slot forms.** `i-sget`'s annotation is met above the handle's element argument
  (`Buf` position 1, `Arr` position 0), read off the handle's `tt-data` list with an absent
  list reading `tt-word`; `i-sput`'s value below `Buf`'s position 1. `Hbuf`, `Harr` and
  `Bbuf` keep `slot-val-ty` (design question 9).
- **K8, the empty result.** `prim->n` writes a prim whose codomain is a bare type-sorted
  variable occurring in no kept domain with `ret (nt-bot)` and that binder unnumbered: so
  `exit` and `halt` peel to `ntv 0`, `ret (nt-bot)`, and their call sites carry no type
  argument (the flag is false at that position). `buf-*` and `arr-get` keep their variable
  (it occurs in a kept domain) and peel to `ntv 1`.
- **K9, the terminator.** The checker refuses an `i-prim` or `i-call` whose signature's
  result holds `tt-bot` (`prim: a non-returning prim outside a terminator`), and checks
  `(t-noret d op srcs targs)` as a call whose result is `(tt-bot)`, after which the block has
  no successor: it meets any declared return, which is `tt-bot` below every type. A
  `t-noret` naming a prim whose result is not `tt-bot` is refused (`noret: the prim
  returns`). In the lowering, `ExprR` gains `(er-noret (blk Block) (st St))` and `EA`
  `(ea-noret (blk Block) (st St))`: `emit-call` answers `er-noret` for a prim whose result
  is `tt-bot`, the six `ExprR` matchers (`lower.chiral:312`, `:323`, `:362`, `:397`,
  `:400`, `:405`: the `lc-let` arm of `expr`, `expr-args`, `expr-case`, the `lc-let` arm of
  `tail`, `tail`, `tail-case`) and the three `EA` matchers (`:325`, `:340`, `:353`:
  `expr-args`, `emit-call`, `expr-con`) pass it up unchanged, so the enclosing `tail` ends
  its block there.
  *Probe*: all 5 compiler sites are in tail position, 0 elsewhere, so `er-noret` reaches no
  compiler def and only Phase 205's fixtures exercise it.
- **K10, the variance table.** The checker computes the invariant positions
  of each `DData` from `CEnv`'s `datas` where `ck-fn` reads them, not in `ck-prog` alone:
  five probes call `ck-fn` directly (`prog/optimizer-census.prog:78`,
  `prog/e263-n-ary-return.prog:89`, `prog/e259-region-buffer.prog:135`,
  `prog/e383-porttype-carrier.prog:116`, and Phase 205's), and a table built only in
  `ck-prog` leaves them reading every position covariant, which is M2. `cenv`'s
  constructor sites stay as they are. A position is invariant where a field names its
  variable inside `Buf`'s
  position 1 or inside another declaration's invariant position, to a fixpoint over the
  declarations. A `tt-data` meet is invariant at an invariant position and pointwise
  covariant elsewhere; an absent list meets a present one only where every invariant
  position of the present one holds `tt-word` (design question 8, FIX 2). *Probe*: 0
  invariant parameters among the compiler's 7 parameterized declarations, so no compiler
  verdict moves by it.
- **K11, what may land before the series.** Every checker rule of step 2 fires only on
  `tt-var`, `tt-bot`, `t-noret`, a non-empty type argument list, a present annotation list,
  an invariant position or a slot handle whose element is not the word holding a value
  that is not below it, and today's lowering writes none of these over the compiler
  (*probe*: 0 invariant positions; every `i-con` writes `nil`). Slot handles do carry
  present lists: a parameter at `(Buf s I64 n)` peels to `(tt-data Buf (word i64 word))`
  through `term->ntalty-targs` (`compile-front.chiral:91-98`). The compiler holds no slot
  form at all, and over the fixtures every slot access already meets K7. *Audit probe*
  (`e413a-slot.prog`): 0 `i-sget` or `i-sput` in the compiler's `TFn`s; over the 16
  compiling Phase 58 roots and the 45 roots that call `buf-put`, `buf-get` or `arr-get`,
  every `i-sget` annotation is `tt-word` and every `i-sput` value at an `i64` element is
  `i64`, 0 refused. So step 2 lands before the series with Phase 141 unchanged. Step 2
  edits a module every probe importing `lowering/tal/check` reads at once, with no
  promotion between, so its acceptance is the suite. `E416`'s sink refuses `E345`'s casts
  and lands inside the series.
- **K12, `LE102` does not fold.** The arc row offers the fold "where `expr-con` writes the
  arguments it knows" (`docs/arcs/lowering-and-emit-arc.md:765`). K6 is that write and is
  here. The rest, a constructor variable no field and no expected type fixes, needs a rule
  (fixed by its use, or a stated default) that has a variance fork: `tt-bot` is a sound
  default at a covariant position only, and an invariant position needs the use. No design
  has taken that call, and the site count is zero: *probe*, 4 constructions with no
  expected type over the compiler, 3 monomorphic and 1 fixed by its fields (`x-caln`'s
  `cons`), 0 unfixed; no `let` binding `nil` or `none` in `lib/`, `prog/` or
  `tools/test/samples/` (grep), and the front refuses one unannotated today: two scratch
  probes this week failed to load on it, `cannot infer type parameters of nil` (the SPEC
  census's r1, `records/probes/session-5ac3cc62-e413-spec.tar.xz`, and the audit's slot
  probe), so `LE102`'s reachable case is an annotated construction. It stays `LE102`'s,
  which owes its design before a source program needs it.
- **K13, the move.** Over the series, `E345`'s producer writes no cast whose source holds the
  word or an absent list (`E416`'s count, 0), and this element's own lowering writes no cast
  into a variable, so every frame slot `E345`'s casts took (8,354 over the compiler at
  `c7347320`, `docs/elements/specs/E345-written-casts-SPEC.md:91-92`) is released where its
  cast no longer exists. A function whose casts all go keeps its pre-`E345` register
  numbering for those registers. Phase 58 and Phase 61 are re-taken after the series
  promotion (step 4b). The reading's basis: a cast erases to a register rename and no
  instruction (`E345` K3, `erase-fn`'s `tp-pair`), its fresh register only widens the frame
  (`E345` §2, `lib/lowering/x64/mach.chiral:57`), and `E345` K6 measured the insertion as
  listing lines differing in register numbers and `enter nregs=` alone (391 lines over 17
  of Phase 61's fixtures); this series removes those casts and adds none, and a type
  argument erases to nothing (`lib/typing/erased-nf.chiral:28-41`). It is an inference
  until `E345` is built, which is why step 4b checks it line by line rather than assuming
  it.

**Question 13, measured.** Of the 17 polymorphic defs that make a dispatcher call
(*probe*), 5 have a dispatcher result at a seat whose instantiated type mentions one of
their own variables (`foldl`, `foldr`, `maybe-then`, `m-fold`, `row-lub`) and are refused
by this element alone; 10 hold a dispatcher result as a `let` value or in a field of a
parameterized declaration, where the census does not follow the flow (`any-list`, `filter`,
`find`, `map-list`, `maybe-map`, `m-delete`, `m-insert`, `m-insert-new`, `m-lookup`,
`ms-merge`); 2 have none. The set this element refuses without `E416` is 5 to 15. One
promotion series with `E416` is that measurement's consequence (design question 13).

**Refusals:** none. `status: audited` (§6).

**Prior art.** The transfer is FD-233 (`records/findings.md:6669`): TALx86's `tapp`
checked well formed and substituted at the call operand, TAL's (tapp-word) then (s-jmp),
the callee checked once with its variables abstract, erased with no trace, LTAL's explicit
`call(v, [τ…])`. The variance of a mutable container and the meet rule a wrapper inherits
are FD-232 (`:6650`). The empty result: no `FD` row pins a typed assembly language's bottom
or non-returning call. FD-236 (`:6724`) pins LLVM's `unreachable` terminator and its
`NoTrapAfterNoreturn` option (NMLLTOPT:148, :288), the backend's own reading of a block
that ends after a call that does not return, which is `t-noret`'s shape at the erased
floor; it states no typing rule. Queries run this stage over `records/findings.md`:
"bottom", "noreturn", "non-returning", "empty type", "diverg" (FD-236 alone, case
folded). Owed research, returned here: how a typed IR types a call that does not return
(LLVM's `noreturn` attribute, and a typed assembly language's halting instruction, TAL's
`halt[τ]`, TALTR), so K9's rule cites its precedent.

## 3. Change plan (ordered, commit-sized)

**Where each element's steps sit.**

| order | element, step | lands as | promotion |
|---|---|---|---|
| 0 | `E345` steps 1 to 3, `E344` | built first | their own |
| 1 | `E413` step 1, the forms | one commit | P1, `C1 == C2` |
| 2 | `E416`'s forms (constructor count and index, `i-con`'s type arguments, `StatedSig`'s count) | its SPEC's first step; may share step 1's commit | its own, `C1 == C2`, or with P1 |
| 3 | `E413` step 2, the checker on hand-built `TFn`s; Phase 205 registered | one commit | none while `check.chiral` is outside the closure |
| 4 | `E416`'s checker rules that refuse nothing today's lowering writes (arm unification, dead arm, coverage), on hand-built `TFn`s | its SPEC | none |
| 5 | **series** a: `E413` step 3, the front's transport | commit, built new, tested on the candidate | none |
| 6 | **series** b: `E416`'s closure pass and front (schemes stated, the dispatcher's statement, the arrow's arm) | its commits | none |
| 7 | **series** c: `E413` step 4, the lowering writes `tt-var`; with `E416`'s lowering, its sink and index invariance in `check.chiral` | two commits, consecutive | **P2**, once, from c's last commit |
| 8 | `E413` step 4b, the re-takes; `E416`'s Phase 25 re-aim | one commit after P2 | none |
| 9 | `E413` step 5, the refined rows, after `E346` commit 2a and `E363` step 3 | one commit | none (`check.chiral`), or P3 if `E363`'s translation moved the lowering |

A series commit is built new and every gate it names runs on that candidate compiler; the
promoted binary moves once, at P2. The series is built in one worktree of master and lands
on master in one push, commits a, b and c with P2's promoted binary, so no checkout of
master ever holds a series commit beside a binary that was not built from it, and no other
lane's build, which compiles master's sources with master's binary, can promote a part of
the series. A series rebased onto a newer base is re-run on it before P2 (one lib-touching
build in flight at a time).

### Step 0: base reads (no commit)

- `E345`: steps 1, 2 and 3 landed (Phase 145 registered, `i-cast` in `ssa.chiral`,
  `tal-ty=?` deleted). Not landed: stop; nothing of this element writes a `tt-var` before
  them (design `:253-259`). Record its spellings (K4) and whether `E330` re-spelled them.
- `E344`: Phase 141 registered; its residue file's line count and its census figure. Not
  landed: the acceptance is `prog/optimizer-census.prog` as `E345` reads it.
- `E346` commit 2a, `E363` step 1 (which also edits `NDef`, `NTalTy`, `ncore->core` and the
  five `ndef` patterns, `E363` SPEC `:170-193`), `E325` (`NDCtor`'s quantities), `E368`:
  which landed; whichever lands second re-spells the shared pattern sites.
- `E416`: its SPEC audited and its steps matched to orders 2, 4, 6 and 7 above. Not yet
  audited: orders 1 and 3 may land, and the series does not open.
- G18: `def ck-prog` absent from the compiler blob. Present: step 2 owes build-new and a
  promotion, `C1 == C2` expected.
- The phase: 205 (`run_phase` lines reach 201; SPECs claim 202, `E414`; 203 and 204 left
  for `E412` and one more; `Phase 205` occurs nowhere under `docs/`, `records/`, `tools/`,
  `.planning/`, grep at `6f995fd9`). Re-spell if taken.
- Re-take the census (`records/probes/session-5ac3cc62-e413-spec.tar.xz`, `e413s-census.prog`)
  at the base: 2,070 globals, 56 polymorphic, 80 type binders, 269 calls with 381 type
  arguments (212 ground, 157 the caller's variable, 4 compound, 8 unbound), 5 calls into
  `exit` and `halt`, all tail, 104 call results in 65 defs and 150 call seats in 91 defs.
- Count every needle a gate holds into the files this element edits, so steps 3 and 4 can
  show each matches once: `tools/test/capture-fields.sh` R4 and the knob
  `e186-no-ground-spelling?` (`prog/e186-capture-fields.prog:38-44`, `:104-110`), which
  names `term->ntalty`'s `t-var` arm; `apply-word.sh` M5; `n-ary-return.sh` MN6, MN7, MN9;
  `region-buffer.sh` MB14; `samples/e314/mut/M23.new` and `.old`; `E345`'s and `E344`'s
  mutants; and any gate since added. At `6f995fd9` an untracked
  `prog/gate-peel-index.chiral` (another lane) quotes `term->ntalty-targs` in its mutant MA;
  if it has landed, its needle is counted here.
- Baselines for step 4b: Phase 58's `tools/test/samples/e39/corpus.tsv` (38 rows, 16
  compiling) and a
  listing of every compiling root's ELF; Phase 61's listings over its fixtures (`E345` K6's
  reading); `E345`'s Phase 145 `P1` cast count; the self-compile's peak heap and wall clock.
- **Size:** reads only.

### Step 1: the forms, nothing producing them (promotion P1)

- **Targets:** `lib/lowering/tal/ssa.chiral`, `lib/lowering/lowspec.chiral`,
  `lib/lowering/upper/lower.chiral` (`LCore`, `St`, `ExprR`, `EA`), and every pattern and
  constructor site K3 names in `check.chiral`, `erase.chiral`, `optimize.chiral`,
  `eval.chiral`, `eff-lower.chiral`, `compile-front.chiral`, `compile-back.chiral`; the
  fixtures `prog/e263-n-ary-return.prog`, `prog/e265-transparent.prog`,
  `prog/e362-env-prune.prog`, `prog/e383-porttype-carrier.prog`,
  `prog/e259-region-buffer.prog`, `prog/optimizer-census.prog` (where `E344` left it),
  `prog/e185-apply-word.prog`, `prog/e188-apply-spine.prog`, `tools/test/samples/e284/op-probe.prog`,
  `prog/e258-seal-probe.prog`, `prog/e256-closure-dispatch.prog`,
  `prog/e186-capture-fields.prog`, `E345`'s ported rows, `tools/test/region-buffer.sh`,
  `M23.new`, `M23.old`.
- **Change:** K3's forms. Every producer writes `0`, `nil`, the declaration's parameter
  count for `arity` (`datas->n-k` writes the length of `params`, `compile-front.chiral:371-377`)
  and no `tt-var`, `tt-bot`, `t-noret`, `nc-inst`, `lc-inst`, `er-noret` or `ea-noret`. The
  new arms:
  `check` refuses `tt-var` against everything but itself and reads `tt-bot` below
  everything (unreachable here); a non-empty type argument list refuses `call: type
  argument count does not match the callee` until step 2; `t-noret` refuses `noret: not yet
  checked` until step 2; `erase`, `optimize`, `eval` per K3; `ntalty->talty` maps `nt-var`
  and `nt-bot`; `ncore->core` maps `nc-inst`; `expr` and `expr-app` strip `lc-inst` and
  lower its head, step 3's arm landed early, so no skip site is added (the arc's direction,
  `docs/arcs/lowering-and-emit-arc.md:740`) and no producer reaches it before step 3.
  The `tt-word` comment
  (`ssa.chiral:17-21`) names `tt-var` as the type of an erased type variable from step 4
  on (design R4).
- **The build rule.** `ssa`, `lowspec`, `lower`, `erase`, `optimize`, `eval`, `eff-lower`,
  `compile-front`, `compile-back` are in the closure: build-new, test, promote, a non-empty
  check before every `cmp`, stop at `C4`. No producer writes a new form, so `C1 == C2`.
- **Acceptance:** Phase 141 (or the census) exactly as at step 0; Phases 25, 26, 57, 58,
  61, 65, 116, 140, 145 green with their fixtures re-spelled; every step-0 needle matching
  once; Phase 58's corpus unchanged (no byte moved).
- **Size:** M, mechanical. `lib/` about 90 lines (forms 14, pattern sites about 76);
  fixtures about 110 edits over 16 files.

### Step 2: the checker on hand-built `TFn`s, Phase 205

- **Targets:** `lib/lowering/tal/check.chiral`; `prog/e413-check-rows.prog` (new probe),
  `prog/gate-type-vars.chiral` (new judge), `tools/test/type-vars.sh` (new front end),
  `tools/test/run-tests.sh`, `tools/test/census/gate-reach.chiral` (only if the new script
  must be declared there).
- **Change, `check.chiral`,** every new name `tck-`-prefixed:
  - `tck-subst`: a type list into a `TalTy`, a `TalSig`, a `DCtor`'s fields.
  - `tck-wf?`: a type well formed under a count (every `tt-var k` with `k < n`, every
    `tt-data` name declared with its arity, `tt-bot` nowhere but a prim's result); at
    `ck-fn` for the function's own signature (`fn: a type variable outside the function's
    parameters`), at every call for each type argument under the caller's count (`call: a
    type argument names a variable the caller does not bind`), at every declaration for its
    fields under its arity and only at a type position (`data: a field names a variable
    past its arity or at an index position`).
  - `ck-app` on `i-call` and `i-prim`: the count (`call: type argument count does not match
    the callee`), well formedness, the signature substituted, then `E345`'s relation at each
    seat and the substituted result below the annotation by `E345`'s `tys<=?`, which
    replaces today's `tys=?` at `check.chiral:175` (`return type annotation does not match
    signature`); an `i-call` or `i-prim` whose substituted result holds `tt-bot` refused
    (K9). An equality there would leave M4 unable to redden T-ret-stronger and MB unable to
    make T-halt-forge accept; no base verdict differs between the two (the audit's model,
    mode `ANN-EQ`, 0 rows moved).
  - The abstract body: `tal-ty<=?` meets `tt-var k` with `tt-var k` alone and puts it below
    `tt-word` (design question 5); `const-fits?` answers false at `tt-var` (`const: a
    constant at a type variable`); `i-cast` refused where its target mentions a `tt-var` at
    any depth (`cast: the target mentions a type variable`, design question 6); a `tt-var`
    scrutinee, handle or prim operand refuses through the existing messages.
  - `ck-con` reads the annotation: its list substituted into the constructor's fields
    (an absent list substituting `tt-word` at each position, K10's rule at an invariant
    one), every source met at its field, and every variable the annotation names bound by
    the function (`con: an argument names a variable the function does not bind`).
    `ck-branches` binds each field at its type substituted by the scrutinee's list.
  - K7's slot rule (`slot: the annotation is not above the carrier's element`); K10's
    variance table, computed from `CEnv`'s `datas` where `ck-fn` reads it, so the five
    direct `ck-fn` callers see it; `cenv`'s constructor sites untouched.
  - `t-noret` per K9; `seed-params` and `ck-fn` read the count.
  - The B1 and B3 comments rewritten to state the variable and the empty type.
- **Change, the gate,** `N10`'s protocol (`docs/arcs/parts/enforcement-N10.md:238-247`),
  `E345` step 1's precedent: the probe builds every row's `TFn`, `CEnv` and data world by
  hand over `lib/lowering/tal/check.chiral` and prints one verdict line per row, asserting
  nothing; the judge, on `E208`'s floor (`lib/evidence/gate-judge.chiral`), importing no
  `lowering/` module (`records/author-calls.md:545`), holds the wanted verdicts as
  constants and judges each mutant over a probe the front end built from a scratch `lib/`
  with one needle edited, refused unless the needle matches once;
  `run_phase 205 "lower-level type variables (E413)" type-vars.sh`.
- **The build rule.** `check.chiral` is outside the closure (step 0's G18 read): no compiler
  generation; the probe and judge are built by the promoted binary. G18 moved: build-new,
  promote, `C1 == C2`.
- **Acceptance:** Phase 205 at §4's step-2 set with every step-2 mutant red where pinned;
  Phase 141 (or the census) exactly as at step 0 (K11); the whole suite as at step 0, since
  every probe importing `lowering/tal/check` reads the new rules with no promotion between
  (`prog/e259-region-buffer.prog`, `prog/e263-n-ary-return.prog`,
  `prog/e383-porttype-carrier.prog`, `prog/optimizer-census.prog`,
  `prog/e186-capture-fields.prog`, `prog/tail-area-census.prog`, `prog/e384-skips.prog`),
  Phase 61's `tc` lines included; every needle into `check.chiral` matching once.
- **Size:** L. `check.chiral` about 150 lines (substitution and well formedness 35, the
  abstract body and cast 20, `ck-con` and branches 25, slots 10, variance 35, `t-noret` 15,
  comments 10); probe about 380, judge about 260, front end about 90.

### Step 3: the front's transport (series commit a)

- **Targets:** `lib/lowering/compile-front.chiral`, `lib/lowering/compile-back.chiral`,
  `lib/lowering/upper/lower.chiral`; Phase 205's front rows (`F`) with
  `prog/e413-front-rows.prog` (new) and `tools/test/samples/e413/f1.prog`.
- **Change:** K1 and K2 whole; K8 in `prim->n`; `NDef`'s, `NPrim`'s and `NData`'s counts
  written. In this commit only, `ntalty->talty` maps `nt-var` and `nt-bot` to `tt-word`,
  `def-sigs`, `nprim->ts` and `compile-fn` still write `ntv 0` onto `TalSig` and `TFn`, and
  `expr` and `expr-app` still drop `lc-inst`'s list (step 1's arm), so no `TFn` holds a
  `tt-var` or a count and no instruction a type argument (design `:267-273`); a count on a callee with no argument at
  its call would be refused by step 2's count rule. Capture-fields' knob
  (`e186-no-ground-spelling?`) keeps its `t-var` arm here: the fields it reads are
  `#(clo)`'s, whose variables K1 leaves at the word until `E416`'s closure pass (series b),
  which removes the `t-var` arm with the `t-pi` arm.
- **The build rule.** In the closure. Built new and tested on the candidate; not promoted
  (series). The emitted code does not move: the candidate's `C1 == C2`, and its Phase 58
  ELFs equal the base's.
- **Acceptance (candidate):** Phase 205's `F` rows; Phases 25, 26, 57, 61, 141 as at step 0;
  the audit's front census (`e413a-front.prog`) over the candidate's sources at 0 defs, 0
  prims and 0 data declarations that lower at step 0 and stop here, over the compiler and
  every root; every needle into `compile-front.chiral` matching once.
- **Size:** M. `compile-front` about 130 lines (`term->ntalty`'s scope and its 7 callers 45,
  `peel-doms` 15, `term->ncore` and helpers 40, the maps' flags 10, `prim->n`'s empty
  result 10, blame mirror 10), `compile-back` 10, `lower` 6; front probe about 120.

### Step 4: the lowering writes `tt-var` (series commit c, with `E416`)

- **Targets:** `lib/lowering/compile-back.chiral`, `lib/lowering/upper/lower.chiral`;
  Phase 205's lowering rows (`P`) with `prog/e413-lower-rows.prog` (new) and
  `tools/test/samples/e413/p1.prog` to `p4.prog`.
- **Change:** `ntalty->talty` writes `tt-var k` and `tt-bot`; `def-sigs`, `nprim->ts`,
  `ndatas->ddatas` and `compile-fn` carry the counts; K5 (`St`'s count, `l-subst`,
  `emit-call`, `mk-calls`, `outline`, `build-outline`, `l-ty-meet`), K6 (`expr-con`), K7's
  annotation (`mk-slot-get` gets the substituted result), K9 (`er-noret`, `ea-noret` and
  `t-noret`).
  `build-binders`' placeholder stays `tt-word` (design question 10). `ttype`'s `u-erased`
  arm (`lower.chiral:49`) stays: it types no register (`LE100` question 18).
- **With it, in the next commit:** `E416`'s lowering (arm binder types, the dispatcher's
  instantiation, `B4`'s join, present lists at constructions with no expected type,
  `optimize.chiral:254`), its sink at every depth and its index invariance in
  `check.chiral`. This element's commit alone leaves the 5 to 15 defs of §2 refused under
  Phase 141, so the two commits are tested together and P2 is built from the second.
- **The build rule.** In the closure, emission moved (K13): from the second commit,
  build-new, test, promote, first agreement `C2 == C3` (`C1`, emitted by the casting
  lowering, differs from `C2`), stop at `C4`, a non-empty check before every `cmp`.
- **Acceptance (P2):** Phase 141 green with its residue file unchanged, any refused `TFn`
  this series' defect and never residue (`docs/elements/specs/E344-tfn-census-SPEC.md:198-214`);
  Phase 205 at §4's step-4 set; `E416`'s phase green and its count of casts whose source
  holds the word or an absent list 0; the compiler's `TFn`s with `ntv > 0` counted and above
  56 (each polymorphic def and its outlined blocks); the type arguments written counted,
  381 at step 0's census (`E416` writing the 8); Phases 25 (re-aimed by `E416`), 26, 57, 65,
  116, 140, 145 green, 58 and 61 read in step 4b; the self-compile's peak heap and wall
  clock printed beside step 0's.
- **Size:** L. `lower` about 85 lines (`St` 16 sites, `l-subst` 10, `emit-call` and
  `mk-calls` 20, `outline` 10, `expr-con` 10, `er-noret` 20), `compile-back` 15; lowering
  probe about 160, fixtures about 90.

### Step 4b: the re-takes (one commit after P2)

- **Phase 58.** Run `tools/test/effect-row.sh` against P2. For each compiling root whose ELF
  sha256 moved, list the base ELF and P2's with `lib/lowering/listing/mach.chiral` (the
  listing Phase 61's `A` rows read) and require every differing line to differ only in a
  register number or an `enter nregs=` value, the observation column unchanged; then
  `effect-row.sh --record`, the moved roots named in the commit and in a
  `records/lowering-and-emit.md` row. *Probe*, the roots carrying the instantiation's own
  moves: `prose-lint` (56 polymorphic defs, 276 calls into them, 110 results and 157 seats
  moving, 5 calls into `exit` and `halt`) and `holds` (30, 83, 11, 37); the other 11
  measured roots make no call into a polymorphic def (`c19_mem_region` one polymorphic prim
  call); `c09_seal_pure`, `c15_written` and `c22_written` did not resolve under `lib:prog`
  alone and are read by Phase 58 itself. K13 reaches every root holding an `E345` cast, so
  the re-take reads all 16 compiling roots.
- **Phase 61.** Its listings and `Q` re-pinned where they moved, under the same reading.
  *Probe*: every compiling fixture but `q_no_buffer`, `r_bytes`, `r_harr`, `w3_bbuf_rmw`
  and `w3_hbuf_rmw` calls a polymorphic prim (2 to 13 calls), so `i-sget`'s annotation
  becomes the instantiated element and `E345`'s casts at those reads go.
- **Phase 145.** `P1`'s pinned cast count re-pinned (`E345`'s `p1.prog`), with the per-def
  cast counts at step 0 and at P2 printed beside it.
- **Phase 25's `R6`** re-based per `E345` step 2b's rule, once `E416` has re-aimed R2 to R4.
- **Size:** S, records and pins.

### Step 5: the refined rows (after `E346` commit 2a and `E363` step 3)

- **Targets:** `check.chiral`; Phase 205's refined rows and mutants.
- **Change:** the cast rule's refinement half: an `i-cast` refused where its target holds a
  `tt-rng` at a position whose source does not hold that same type, at any depth of the
  argument lists (`cast: the target holds a refinement its source does not`, design
  question 6, `lst-cast`); `E346`'s `tal-sub?` reads `tt-var` as above; a type argument
  holding `tt-rng` well formed in the caller's keys (design question 14), lowered by
  `E363`'s translation (`E363` SPEC step 3); a `tt-var` register carries no fact (design
  question 17).
- **The build rule.** `check.chiral` alone: none. If `E363`'s translation landed in the
  lowering with this step, it owes its own promotion.
- **Acceptance:** Phase 205 at §4's step-5 set; Phase 141 unchanged; Phases 143 and 164
  (`E346`, `E363`) green.
- **Size:** M. `check.chiral` about 25 lines; rows about 140.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until
> two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts.

## 4. Conformance gate

- **Baseline:** at `6f995fd9`: no `tt-var`; the census of step 0; Phase 205 unregistered.
- **Named phase:** Phase 205, `tools/test/type-vars.sh` driving `prog/gate-type-vars.chiral`
  over three probes (`e413-check-rows.prog`, `e413-front-rows.prog`,
  `e413-lower-rows.prog`). Phase 141 is the compiler-wide acceptance.
- **Rows.** `T` rows are hand-built `TFn`s, the design's prototype rows (§2) and its audit's
  (§7) carried into `check.chiral`'s forms. A refined row's "`[0,255]` buffer, 300 written"
  has a ground twin, suffix `-g`: the element `tt-i64` and the wrong value a `tt-str`, the
  same forgery of a value's type through a variable or a carrier, so it is gated at step 2;
  its refined form is gated at step 5. Every step-2 row is ground, since no `tt-rng` exists
  before `E346` commit 2a: where the prototype's row is refined (`box-ok`, `ret-stronger`,
  `sget-unbound`, `arr-write`, `data-ill`), its step-2 form puts `tt-i64` at the
  refinement, and a writer that stores the `tt-str` (`boxput-nil`, `bput-nil` in the
  `-g` rows) takes its value at `tt-word`. A ground type has no proper supertype but the
  word, so `T-box-widen-g` is a plain refusal and its widening is gated only by
  `R-box-widen` at step 5; of the design audit's five smuggling rows, three (`box-forge`,
  `box-absent`, `buf-absent`) smuggle in ground form at step 2 and two (`box-widen`,
  `lst-cast`) need a refinement and wait for step 5. **Measured before the build**: the
  audit's model (`e413m/tal.chiral` and `e413m-probe.prog`,
  `records/probes/session-5ac3cc62-e413-audit.tar.xz`, the LE99 audit's prototype with
  `tt-bot`, `t-noret` and one mode per mutant, run on shredtower) gives every step-2 `T`
  row below the wanted verdict and every step-2 mutant the red set pinned below, save
  `T-X1`, `T-E1`, `T-F1` and MX, which need the real `erase`, `eval` and `fold`. 81 rows
  (56 `T` at step 2, 5 `F`, 5 `P`, 15 `R`) and 23 mutants.

| row | step | the attempt | wanted |
|---|---|---|---|
| T-gput, T-gcopy, T-gput-k, T-gput-w, T-takes-word, T-head-or, T-mk-cons, T-g-ret-var, T-g-word | 2 | generic bodies checked abstractly: write, copy, the outlined block at the identity, a word writer, a variable at a word seat, a case over `Lst (tt-var 0)`, a construction under substitution, a return | ok |
| T-use-ok-g, T-use-k-g, T-use-copy-g, T-use-list-g | 2 | a `Buf i64` through the generic writer, the outlined path, the copier, a list through `head-or`, read back at `tt-i64` | ok |
| T-use-300-g | 2 | the writer handed a `tt-str` | `argument arity or type mismatch` |
| T-use-e185-g | 2 | the buffer held at the word, the read returned at `tt-i64` uncast | `ret: type does not match declared return` |
| T-use-forge-g | 2 | the writer instantiated at the word over a `Buf i64` | `argument arity or type mismatch` |
| T-g-const | 2 | a constant at `tt-var 0` | `const: a constant at a type variable` |
| T-g-cast | 2 | a word cast to `tt-var 0` | `cast: the target mentions a type variable` |
| T-g-wordin | 2 | a word written into a slot of `tt-var 0` | `argument arity or type mismatch` |
| T-g-arith, T-g-case, T-g-handle | 2 | the variable's register as a prim operand, a scrutinee, a handle | today's three messages |
| T-g-ill, T-g-count, T-fn-ill, T-mk-cons-bad | 2 | an unbound type argument, a wrong count, a free variable in a signature, a constructor against its fields | the four messages of step 2 |
| T-box-ok, T-box-inst-var, T-boxput, T-boxput-nil, T-bput-nil | 2 | the `Box` wrapper used soundly, at a `tt-i64` element | ok |
| T-box-forge-g, T-box-widen-g | 2 | a `Buf i64` in a `Box`, the writer through the wrapper at the word, at `tt-str` | `argument arity or type mismatch` |
| T-box-absent-g, T-buf-absent-g | 2 | the `Box`, the `Buf`, met at an absent list, a `tt-str` stored | `argument arity or type mismatch` |
| T-data-ill | 2 | a field naming variable 1 of a one-parameter data | `data: a field names a variable past its arity or at an index position` |
| T-inst-own-g, T-kont-bad-inst, T-tail-forge-g | 2 | a buffer at the caller's variable met at a ground seat; an outlined block called at the word; `use-forge` in tail position | `argument arity or type mismatch` |
| T-peek-writeback, T-g-ret-word, T-case-absent-var, T-disp-into-var | 2 | a word, a cast word, an absent list's field, a word-typed dispatcher result, at a variable | the prototype's messages |
| T-ret-stronger, T-sget-unbound, T-con-unbound | 2 | an annotation above the instantiation; a slot annotation below the element; a constructor naming an unbound variable | the three messages of step 2 |
| T-arr-write | 2 | a covariant `Arr` written | `slot: the handle is not a buffer carrier at this width` |
| T-idw, T-apply1 | 2 | helpers | ok |
| T-halt-forge | 2 | `i-prim "halt"` whose result is returned at a declared `tt-str` | `prim: a non-returning prim outside a terminator` |
| T-halt-ok | 2 | `t-noret` over `halt`, in a function declaring `tt-var 0` and in one declaring `tt-i64` | ok |
| T-noret-ret | 2 | `t-noret` over `+` | `noret: the prim returns` |
| T-v1 | 2 | the variance table over `Buf`, `Hbuf`, `Arr`, `Lst`, `Box`, and a declaration reaching `Box`, listed before it | `inv` at `Buf` 1, `Box` 0 and the third declaration's position; `cov` elsewhere |
| T-X1 | 2 | `erase-fn` of a `TFn` with type arguments beside its twin with none; of a `t-noret` over `halt` beside its `i-prim` then `t-ret` twin | equal `NFn`, both pairs |
| T-E1 | 2 | `tal-eval` through an instantiated call | the twin's value |
| T-F1 | 2 | `fold` over an instantiated `i-prim` | the twin's result |
| F1 | 3 | `f1.prog` peeled: a polymorphic def and its callers, printed as `NDef`s | the def's `ntv 1`, its kept domain `nt-var 0`; the calls' `nc-inst` lists: the caller's own variable `nt-var 0`, a ground `nt-i64`, a compound `nt-data Maybe (nt-var 0)` |
| F2 | 3 | a def binding `(0 A (type 0)) (0 n I64) (0 B (type 0))` | `ntv 2`, `B` read as `nt-var 1` |
| F3 | 3 | `Buf`'s and a two-parameter data's `NData` | `arity 3` with `nt-var 1` at `A`'s field position; the index positions the word placeholder |
| F4 | 3 | `exit`'s, `halt`'s and `buf-put`'s `NPrim` | `ntv 0`, `ret nt-bot`; `ntv 0`, `ret nt-bot`; `ntv 1` |
| F5 | 3 | `sk-peel` for a kept domain naming an erased non-type binder | today's message and position |
| P1 | 4 | `p1.prog` lowered: a generic writer called at a ground and at the caller's variable; every `TFn` through `ck-prog` | `ntv` and every `targs` printed and pinned; every `tc` ok |
| P2 | 4 | `p2.prog`: a non-tail case in a generic def | the outlined block's `ntv` its parent's, called at `(tt-var 0)` |
| P3 | 4 | `p3.prog`: `halt` in tail position, as a `let`'s value, and as a call's argument (the `expr-args` path) | every such block ends at `t-noret`; nothing after a non-tail one lowered |
| P4 | 4 | `p4.prog`: `buf-get` at an `I64` buffer | `i-sget` annotated `tt-i64`; no cast at the read |
| P5 | 4 | `p1.prog` to `p4.prog` compiled by P2 and run | pinned outputs |
| R-use-ok, R-use-k, R-use-copy, R-use-list, R-use-300, R-use-e185, R-use-forge, R-box-forge, R-box-widen, R-box-absent, R-buf-absent, R-inst-own, R-tail-forge | 5 | the refined forms of the `-g` rows, `[0,255]` and 300 | the design's verdicts (§2, §7) |
| R-lst-cast | 5 | a list of words cast to `(Lst [0,255])`, its head returned through `head-or` | `cast: the target holds a refinement its source does not` |
| R-halt-forge | 5 | `halt` (no type argument: `ntv 0`, K8) whose result is returned at a refined declared return | refused, T-halt-forge's message |

`peek-arith` is `E416`'s row (the 2026-11-22 settlement, design `:422`) and is not repeated
here.

- **Mutants, each actually run.** `lib/` mutants are a scratch copy with one needle edited,
  matched once or refused, and the probe built over it; a `P` row's mutant builds the
  lowering probe over the scratch `lib/`, so none needs a mutant compiler.

| mutant | step | edit | reddens |
|---|---|---|---|
| M1 | 2 | the cast rule off: a cast into a variable falls to `E345`'s downward rule | T-g-cast |
| M2 | 2 | a carrier's and a data parameter's arguments covariant (K10 off) | T-use-forge-g, T-box-forge-g, T-box-absent-g, T-buf-absent-g, T-kont-bad-inst, T-tail-forge-g |
| M3 | 2 | `const-fits?` answers true at `tt-var` | T-g-const |
| M4 | 2 | the live word arm back in one direction: `tal-ty<=?` puts `tt-word` below every type with no cast (the prototype's `wild`; narrowed to a `tt-var` target it leaves T-use-e185-g and T-ret-stronger refused, model mode `M4-narrow`) | T-use-e185-g, T-g-wordin, T-g-ret-word, T-case-absent-var, T-disp-into-var, T-ret-stronger |
| MS | 2 | `ck-app` meets the raw signature, no substitution | T-use-ok-g, T-use-k-g, T-use-copy-g, T-use-list-g, T-box-ok refuse; T-kont-bad-inst accepts; T-ret-stronger refuses at the argument instead |
| MW | 2 | `tck-wf?` answers true | T-g-ill, T-fn-ill, T-con-unbound, T-data-ill (the declaration check reads `tck-wf?`) |
| MC | 2 | the count check removed | T-g-count |
| MD | 2 | the declaration check removed | T-data-ill |
| MK | 2 | `ck-con` reads the fields raw, no substitution | T-mk-cons-bad accepts; T-use-list-g and T-box-ok refuse; T-box-forge-g, T-box-widen-g, T-box-absent-g refuse at the constructor instead (T-mk-cons is unmoved: inside its generic def the raw fields are the substituted ones) |
| ML | 2 | the slot annotation not tied to the element | T-sget-unbound |
| MB | 2 | the checker's refusal of an `i-prim` or `i-call` at a `tt-bot` result off (the probe's `halt` signature is hand-built at the empty result) | T-halt-forge accepts |
| MB2 | 3 | `prim->n`'s empty result off: `exit` and `halt` keep their variable (`ntv 1`, `ret (nt-var 0)`) | F4 |
| MN | 2 | `t-noret` admits a returning prim | T-noret-ret |
| MV | 2 | the variance fixpoint stops after one pass | T-v1 (the third declaration, listed before `Box` so one pass in declaration order misses it whichever table the pass reads) |
| MX | 2 | `erase-term`'s `t-noret` arm erases to the call alone, no `n-ret` | T-X1 over the `t-noret` twin |
| MF1 | 3 | `tnc-keep` drops every erased argument (today's) | F1 |
| MF2 | 3 | every erased binder numbered, ghosts included | F2 |
| MF3 | 3 | a field's `t-var i` read as parameter `i` | F3 |
| MP1 | 4 | `emit-call` meets the raw signature (FIX 5) | P1 (`tc` refused), P4 |
| MP2 | 4 | `outline` writes `ntv 0` | P2 |
| MP3 | 4 | `er-noret` dropped at `expr-args` | P3 |
| MR1 | 5 | the refinement half of the cast rule off | R-lst-cast |
| MR2 | 5 | M2 at step 5 | R-use-forge, R-box-forge, R-box-widen, R-box-absent, R-buf-absent |

- **Done when:** Phase 205 is green with every row of the step reached and every mutant red
  exactly where pinned; Phase 141 accepts what it accepted at step 0 with nothing added to
  its residue; Phases 25, 26, 57, 58, 61, 65, 116, 140 and 145 are green, 58 and 61 on their
  re-takes; P1 converged at `C1 == C2` and P2 at `C2 == C3` or earlier.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `lowering-and-emit/LE102`: a construction whose variable nothing fixes (K12); the
    candidate rule, `tt-bot` at a covariant position and the use at an invariant one, is
    returned to its design.
  - The 8 unbound type arguments, the dispatcher, the arrow, `B4`, the constructions with no
    expected type, `peek-arith`: `E416`.
  - A type argument at a local head: `E325`, `E416`.
  - `E368`'s producer table and `tt-ro`: `E368`'s revisit (design R3).
  - A higher-kinded binder (0 in the compiler): erased unnumbered (K1); a kept occurrence
    does not peel today (`term->ntalty` has no `t-app` arm) and does not after.
  - The owed research of §2 (a typed IR's non-returning call).
- **Doc tier, owed on the way out:** [[banks/erasure]] rows F and G (`docs/banks/erasure.md:83-84`)
  gain `tt-var`, the instantiation and `tt-bot` (design R4); the `tt-word` comment at
  `ssa.chiral:17-21`, rewritten by step 1; `docs/decisions/decision-tal-word-top.md` §10
  gains the empty result (the settlement names it); `LE102`'s row gains K12's measurement.
- **Seams, and what each re-expects:**
  - `E345` (ahead): steps 1 to 3 first; this element edits its relation, its cast arm and
    its `l-ty-meet` (K4); its Phase 145 `P1` count is re-pinned at step 4b; with `E416`'s
    sink, its casts out of the word and an absent list go (K13), so its frame-slot residue
    for `emitted-speed/X19` shrinks to what refinement casts write after `E363`.
  - `E416` (one series): its forms beside step 1, its checker before the series, its front
    between steps 3 and 4, its lowering, sink and index invariance with step 4 (§3 table).
    Its constructor variables are numbered as K1 numbers a def's (`LE100` question 3); its
    arms bind beyond the function's count, which step 2's `tck-wf?` reads through the
    scope the arm extends.
  - `E344` (ahead): Phase 141 holds through steps 1 to 3 unchanged and at P2 with the series.
  - `E346`, `E363` (ahead): both edit `TalTy`, `NTalTy`, `NDef` and the `ndef` patterns
    (`E363` SPEC `:170-193`), and `E346` the slot forms (its step 1); whichever lands second
    re-spells; step 5 waits on `E346` commit 2a and `E363` step 3.
  - `E325` (ahead): `NDCtor` and `DCtor` gain quantities beside this element's `arity`; one
    re-spells the other's patterns.
  - Phase 26 (`E186`): its knob keeps the `t-var` arm through step 3 (K1: `#(clo)`'s
    field variables stay the word until `E416`'s closure pass) and loses it with the `t-pi`
    arm in `E416`'s commits; R4 reddening on correct output is the signal its header names.
  - `lowering-and-emit/LE103` (open): K8 reads the empty result off a prim's declared type,
    so a library prim redeclared with a bare-variable codomain in no kept domain would be
    written `t-noret` while its routine returns. Every extern's type is trusted today and
    `LE103` fixes a library prim's type at the loader; the empty result rests on it.
  - `prog/gate-peel-index.chiral` (untracked at `6f995fd9`, another lane): its `MA` needle
    quotes `term->ntalty-targs`; step 3 re-counts it.
- **Follow-on:** none minted here.
- **Related:** [[arcs/parts/lowering-and-emit-LE99]], [[arcs/parts/lowering-and-emit-LE100]],
  [[decisions/decision-tal-word-top]], [[banks/erasure]], `records/author-calls.md:546`,
  `:812`, FD-232, FD-233, `E185`, `E325`, `E344`, `E345`, `E346`, `E363`, `E368`, `E416`,
  `lowering-and-emit/LE102`, `emitted-speed/X19`.

## 6. SPEC audit, 2026-11-23

**Verdict: PASS after 33 fixes**, no author-tier FLAG; `status: audited`. HEAD read at
`3c99e2b7`; no `lib/` or `prog/` file differs from `6f995fd9`, where the SPEC's citations
were read. Nothing of this element can build before `E345` steps 1 to 3, so the rows and
mutants were run as far as a model reaches; the build re-pins any verdict the real
checker gives differently and says so.

**Probes.** Three scratch programs, each built by the promoted binary and run on
shredtower through `tools/contain/remote.sh` at HEAD, under `contain.sh` at 3072 MB, peak
310 MB. Sources and logs in `records/probes/session-5ac3cc62-e413-audit.tar.xz`; no ELF.

| probe | what it runs | result |
|---|---|---|
| `e413a-front.prog` | K1's and K2's scoped `term->ntalty` beside today's peel, over the compiler and 483 resolving roots (Phase 58's, `prog/`, every `tools/test/samples` program) | `#(clo)` stops in 59 roots, the compiler among them; 0 of 2,070 globals, 0 of 88 prims and 0 of 381 type arguments refuse beyond K2's 8; the empty result reaches `exit` and `halt` alone |
| `e413a-slot.prog` | today's lowering of each root, every slot access's handle element beside its annotation or value | 0 slot forms in the compiler; 0 K7 refusals over the 16 compiling Phase 58 roots and 45 buffer roots |
| `e413m-probe.prog` over `e413m/tal.chiral` | the LE99 audit's prototype with `tt-bot`, `t-noret`, the ground twins and one mode per mutant | every modelled step-2 row at its wanted verdict; the pinned red sets as fixed below; an annotation by equality moves no base row |

**The series.** Every state is promoted or held off master: P1 at `C1 == C2`; the checker
outside the closure (G18's fallback stated); series a, b, c built in one worktree and
landed with P2 in one push (fix 13), so no other lane's build promotes a part of it; step
4b and step 5 after. No `tt-var` lands before `E345` steps 2 and 3: step 0 stops the whole
element on them, and step 2's variables live in hand-built probe `TFn`s alone.

**`exit` and `halt`.** The empty result is read off the declared type by `prim->n` (K8)
and checked at `t-noret` (K9); the hand prim table (`compile-back.chiral:65`) holds
neither. The claim that no byte moves at the five sites held for the instructions and not
for the frame: at `E345`'s base the tail result meets the declared return through a cast,
which goes with `t-noret` (fix 6). Their erasure must take the crossing path (fix 4).

**Phase 58 and 61.** The register-and-`nregs` reading rests on `E345` K6's measurement of
the inverse change and on a cast erasing to a rename; stated as an inference that step 4b
checks line by line (fix 12).

**Fixes.**

1. **K1, `#(clo)`.** Its fields name the enclosing def's binders; under the data scope it
   was dropped whole and every closure-using def stopped at step 3. A field variable past
   the parameters stays `nt-word` until `E416`'s closure pass, in the series.
2. **K1, the seven callers** named with their lines; none outside `compile-front`.
3. **K3, the matchers**: `tp-collect`, `eff-lower`'s terminator walk, `optimize`'s four,
   `eval`'s, `compile-back`'s, `check`'s, and the two fixture walks were missing.
4. **K3, erasure** of `t-noret` through `erase-instr-onto`, since `exit` and `halt` are
   crossings.
5. **K3, K9, `EA`** gains `ea-noret`; the six `ExprR` and three `EA` matchers cited.
6. **K3, the bytes** at the five sites: `E345`'s return cast goes.
7. **K5**: a count mismatch adds no skip site (the arc's direction holds skip sites to
   shrink only); the checker refuses it.
8. **Step 1**: `lc-inst` stripped, not skipped.
9. **K10**: the variance table computed where `ck-fn` reads it; five probes call `ck-fn`
   directly and would read M2's world.
10. **K11**: handles carry present lists; the basis is the slot probe, and step 2's
    acceptance is the suite.
11. **K12**: an unannotated `nil` in a `let` does not load today.
12. **K13**: the listing reading's basis.
13. **The series** lands with P2 in one push.
14. **Step 0**: `E416`'s SPEC audited before the series opens.
15. **Step 0**: Phase 58's corpus is 38 rows, 16 compiling.
16. **Step 2**: the annotation by `tys<=?`, not equality.
17. **Step 3**: counts stay 0 on `TFn` and `TalSig` until step 4.
18. **Step 3, §5**: capture-fields' knob keeps its `t-var` arm until `E416`.
19. **Step 3**: the front census as acceptance.
20. **§4**: every step-2 row ground; the five smuggling rows split three at step 2, two at
    step 5; the counts, 81 rows and 23 mutants.
21. **T-X1** carries the `t-noret` twin MX reddens.
22. **P3** puts `halt` at a call's argument, the path MP3 cuts.
23. **R-halt-forge**: `halt` takes no type argument after K8.
24. **M2**: T-box-widen-g does not redden in ground types.
25. **M4**: the edit is the prototype's one-way word arm; narrowed, two pinned rows stay
    refused.
26. **MS**: T-box-ok refuses and T-kont-bad-inst accepts besides the four.
27. **MW**: T-data-ill, through the declaration check.
28. **MK**: the measured set; T-mk-cons does not move.
29. **MB** split: the checker half at step 2, the front half (MB2) at step 3, where K8
    first exists.
30. **MV**: the third declaration listed before `Box`.
31. **MX**: `erase-term`'s arm; `erase-instr-onto` has no terminator arm.
32. **§5**: `LE103`, on which K8's reading of the declared type rests.
33. **§2, prior art**: FD-236 does pin the terminator after a non-returning call.

**`LE102`.** Holds as its own row: K6 is the fold the arc row offers, the rest needs a
variance call no design has made, the compiler's count is 0, and the source form does not
load unannotated. The direction (`docs/arcs/lowering-and-emit-arc.md:740`) is met: an arc
row owns it.

**Prior art.** FD-233 and FD-232 as §2 states. §2 said no row touched a non-returning
call; FD-236 (`records/findings.md:6724`) pins LLVM's `unreachable` after one and its
`NoTrapAfterNoreturn` option, now cited there (fix 33). The typing rule's precedent (TAL's
`halt[τ]`, LLVM's `noreturn` attribute) stays owed research, unpinned; queries run this
audit over `records/findings.md`: "noreturn" and "unreachable" case folded (FD-236),
"halt[" (none).

**Next:** `E413` builds after `E345` steps 1 to 3; the series waits on `E416`'s SPEC audit.
