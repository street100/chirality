---
node: banks/erasure
layer: bank
tier: depth
related: [banks/INDEX, banks/capability, banks/effect-and-alarm, banks/memory, banks/port, banks/runtime, banks/verification, decisions/decision-erased-word-level, decisions/decision-global-grade-quantity, arcs/enforcement-arc, records/enforcement-arc, status-ledger]
status: current
updated: 2026-11-18
---

# Bank: erasure

> The monolith this refracts: **type erasure, the compiler dropping types before
> codegen**. One phase elsewhere; here, at least three independent mechanisms,
> at three levels, each with its own justification.

**Why this bank exists.** Erasure is load-bearing in five existing banks and the
subject of none. [[banks/capability]] rests its Shard H on it, "reflection
without authority (the erased witness)"; [[banks/effect-and-alarm]] carries
`erased-allow` as the membrane's third rule; [[banks/memory]] carries the erased
capacity bound; [[banks/port]] and [[banks/runtime]] each carry one line of it.
A concept that supports five other concepts and has no home of its own is where
the misfire in §4 comes from.

**The measurement, 2026-09-04.** `eras` appears **262 times across 42 files** in
`lib/` and `prog/` by `grep -roi`. Two modules are named for it,
`lib/typing/erased-nf.chiral` (47 L) and `lib/lowering/tal/erase.chiral`
(284 L), and a third completes the join, `lib/lowering/tal/reify.chiral` (62 L).
⚑ Two of the 42 files carry a **different word**: `lib/protocol/vt-parser.chiral`
declares `erase-display` and `erase-line`, the terminal ED/EL sequences, and
`lib/protocol/grid.chiral` carries both senses in one file: the terminal one at
`:143` and the type-level one at `:26-27`, where `rows`/`cols` are unerased
runtime witnesses and the bound `n` is the erased type-level size. Those two
files hold 21 of the 262.

**Build state.** Grounded in `records/conformance-map.md` and [[status-ledger]].
⚑ The map has a row for **one** of the shards below. It classifies 82 rows over
E-numbers reaching E67 plus E166, against a catalog of 292 reaching E321, so for
shards keyed to E100, E125, E154, E184, E185, E256 and E265 the map **has no row** and the state beside
them is measured against the tree instead. Saying otherwise would be a gate that
cannot fail.

---

## 1. The concept in chirality

**The one-sentence truth.** There is no single erasure here; there are three
independent ones, at three levels, and each one is answerable for a different
property.

**What erasure IS.** Three separate droppings, each with its own justification:

- **Quantity.** A `q=0` binder has no runtime presence, so nothing represents it.
  The justification is the QTT usage audit: a binder used zero times cannot be
  observed.
- **Representation.** Every closure is one word of one program-wide sum, and every
  dispatcher position is the erased word, so a closure crosses any family. The
  justification is that no machine instruction distinguishes them.
- **Annotation.** The typed SSA joins the executable IR by dropping `TalTy`. The
  justification is that the annotations existed for a checker that has already
  run.

**What erasure IS NOT.** A phase. No pass in this tree is named "erase types";
`lib/lowering/tal/erase.chiral` drops one specific IR's annotations and picks
each data type's word (shard I). Erasure is also no licence to identify two types:
[[decisions/decision-erased-word-level]] rules that the erased-word type lives
strictly at the lowering type level, that `Core` gains no
word spelling, and that the kernel's `conv` relation is untouched. The reason is
that conversion is an equivalence relation and therefore transitive, so a `Word`
converting with `I64` and with `(List Str)` would make `I64` convert with
`(List Str)` and collapse the source type system.

---

## 2. The refraction: the shards, their homes, their build-state

| | shard | home | state |
|---|---|---|---|
| **A** | **quantity erasure**: a `q=0` binder has no runtime presence | `lib/typing/qtt.chiral`, with `Qty` at `:14`, `qmul` at `:24` whose zero arm annihilates, and `qfits` at `:40`; `lib/typing/kernel.chiral:1112-1113`, Pi formation binds the domain at `q0` and the comment reads *"Usage is empty at formation (types erase)"* | **built in the kernel; the lowering erases less.** The conformance map's two E5 rows are both `CONFORMS`, and the second states the tie directly: *"linear-kind wired at on_binder (q=1), erasure forces q=0 pure"*. E39 adds that a `Region` or `Row` binder must be `q0` (`erased-kind-bad`, `kernel.chiral:381`). ⚑ **2026-11-18, measured by `emitted-speed/X12`'s re-audit** ([[arcs/parts/emitted-speed-X12]] §8, probes `f2`, `f4`, `f6`): a call at a `q=0` domain of a local head (`f2`, and `f6` where the local holds a lambda's closure) and in a `q=0` constructor field (`f4`) passes the kernel and runs at run time, so those positions keep a runtime presence. The kernel scales every argument and field (`kernel.chiral:1212`, `:1430-1441`) and the peel drops only some (shard G). `lowering-and-emit/LE60`, designed and in audit, unminted, erases both. [[decisions/decision-global-grade-quantity]] makes the kernel's usage the one usage source, so a `q0` grade has to hold of the lowered code. The other direction is PRB-216: `specialize-singletons` writes `q0` on a dict binder a body still scrutinizes and the program segfaults; E316 (SPEC audited, unbuilt, after E310) retypes only unread binders and re-checks the result in the kernel |
| **B** | **erased-position purity**: a `q=0` position must be pure | `seat-at`, `lib/typing/kernel.chiral:628`, the seat; `erased-allow`, `lib/typing/effects.chiral:38-39`, the effect membrane's third seam, writes the same rule over the row | **built over the row, E171 then E39.** `seat-at` sends every `q=0` position to `seat-none`, which since E39 is the empty row (`kernel.chiral:623`), and the apply judgment refuses at `:1210-1211` a callee whose row exceeds that ambient, through `seat-sub` (`:624`) and `seat-refusal` (`:626-627`, `jg-pure-crossing` or `jg-row-exceeds`), gated by Phase 36 ([[status-ledger]], the membrane row) and Phase 58 (the Effects row). `erased-allow` is written and unreached: no module in `lib/` or `prog/` calls it or its two siblings (the ledger's Effects row). The map still classes the membrane `EXTEND` under E12 |
| **C** | **proof irrelevance**: a refinement lowers as its base | the refine arm of the type peel, at `lib/lowering/compile-front.chiral:98`, whose own comment reads *"E125: a refinement is proof-irrelevant / erased at runtime"* | **built.** E125 is `built` in [[status-ledger]]. Map has no row |
| **D** | **type-kinded capture drop**: a captured type variable becomes no closure field | `field-erased?` and `kept-count`, `lib/lowering/upper/closconv.chiral:691-697`; the predicate is `q=0` **or** the field's type is a `c-type` | **built**, E100, 2026-08-16. It exists because the earlier code word-ified type-kinded captures into `$clo` fields, a `t-type` field failed `term->ntalty`, and the whole `$apply` vanished. Map has no row |
| **E** | **representation-shape erasure**: every closure is one word of one program-wide sum | `$clo`, built by `lib/lowering/upper/closconv-driver.chiral` and dispatched by `$applyn1..M` (`u-apply-body`, `lib/lowering/upper/closconv.chiral:1461`); the key reads the arity alone, and each dispatcher states its parameters and return as the erased word (`closconv-driver.chiral:249`) | **built**, E256, 2026-11-06. It replaces the per-family merge by `shape-eq`, under which a tag meant something only inside its family and a closure reaching another family ran the wrong function (PRB-124). Map has no row |
| **F** | **the uniform erased word** at the lowering type level | `tt-word`, `lib/lowering/tal/ssa.chiral:18-22`, defined as representation-compatible with any one-word type and checked by `tal-ty=?` (`lib/lowering/tal/check.chiral:68`, whose first arm makes it match everything). Its neutral twin is `nt-word` (`lib/lowering/lowspec.chiral:32`), carried to `tt-word` at `lib/lowering/compile-back.chiral:29` | **built**, and the relation is the one the checker repairs of 2026-09-03 (`ddfbc27`) restored. [[records/enforcement-arc]] EN-14 holds the measurement |
| **G** | **kept-versus-erased domains at the peel** | `ty-kept-doms`, `lib/lowering/compile-front.chiral:198-202`, dropping every domain whose quantity is 0; `term->ntalty` then maps `(t-var i)` to `(nt-word)` at `:99`, commented *"B1: an erased type variable in a KEPT position"*; at a call, `term->ncore` drops an erased argument by `tnc-keep` (`:175-182`) | **built for types and for global and primitive heads.** This is the tree already reaching the erased word from a type variable, which [[decisions/decision-erased-word-level]] names as an observation about existing machinery that decides nothing. ⚑ The argument drop reads erased positions only off a `t-global` or `t-prim` head (`:160-161`), so a local head keeps them, and `t-con` keeps every constructor argument (`:169`). `lowering-and-emit/LE60` closes both, taking `LE35`'s type argument at a local head; a lambda head is refused by name (`lib/lowering/upper/lower.chiral:336`) and made to lower by `LE61` |
| **H** | **type-level def removal** | at the peel, `peel-globals` (`lib/lowering/compile-front.chiral:361-368`) files `sk-peel` for a def whose codomain has no lowering type; at the back, `filter-erasable`, `lib/lowering/compile-back.chiral:183-197`, drops what `erase-fn` refuses | **built, at two exits that record differently.** ⚑ See the note below: the row as usually stated does not survive contact with the code. E184's `erased-by-design` arm is the fix and is `design`, unbuilt. E303 (`lowering-and-emit/LE43`, `design`) gives every erase refusal a reason and deletes `first-nonlowering-op` |
| **I** | **annotation erasure, the two-IR join** | `lib/lowering/tal/erase.chiral` (525 L) drops the `TalTy` annotations, flattens `Block`/`TalTerm` into seq-structured code, resolves each constructor name to its declaration-order tag and classes each data type by `data-class` (`:94`, E265: a carrier erases to nothing, an enum is an immediate tag, a one-constructor one-field type is its field's word, any other is a boxed cell); `lib/lowering/tal/reify.chiral` (66 L) rebuilds the executable IR 1:1; `lib/typing/erased-nf.chiral` (53 L) is the neutral form between them. The whole erasure is `reify-fn . erase-fn` | **built**, pure, total, errors-as-values |

⚑ **Shard H, corrected against the source.** `filter-erasable` is commonly read
as the pass that removes type-level defs. A type-level def never reaches it: its
codomain has no lowering type, so `peel-def` answers none and `peel-globals`
files an `sk-peel` record, as E184's pre-run read (2026-09-09). `filter-erasable`
runs `erase-fn` as a dry run, keeps the TFns that succeed, and files a skip
record only when `first-nonlowering-op` names an offending extern; every other
refusal is dropped silently. So the deliberate exit carries a generic peel
record and the silent one hides a defect, which is why E184's R1 requires an
`erased-by-design` fate arm: *"a type-level def is not a failed lowering, and
without that arm every ratio built on the fates is noise"* ([[arcs/enforcement-arc]], R1).

⚑ **A fourth erasure, one line and no shard.** `lib/typing/kernel.chiral:749`
drops a `t-ann` at evaluation. It falls outside A (the quantity goes unconsulted),
outside E (no representation is involved) and outside I (no IR is crossed), and
no element row names it. It is recorded here and given no shard of its own,
because one arm of an evaluator is too small to refract.

---

## 3. Cross-cuts: where an erasure shard IS another concept's shard

This is the section the bank was built for. Erasure is already load-bearing in
five banks, and the structural finding below is the one that changed how the
tree is laid out.

- **The erased witness ([[banks/capability]] Shard H) is A plus B.** A capability
  present in the type and erased at runtime is structurally unable to be
  exercised, which is what lets scriba render a datum indexed by a cap without
  holding it. Shard H names its own prerequisite: the pattern is sound only if a
  `q=0` position is effect-free. ⚑ **The kernel now backs it over the whole row.**
  `seat-at` (`lib/typing/kernel.chiral:628`) sends every `q=0` position to
  `seat-none`, the empty row since E39, under Phases 36 and 58. That bank still
  reads the prerequisite as enforced over the whole row (`docs/banks/capability.md:295-305`, brought current 2026-11-18).
  `erased-allow` at `lib/typing/effects.chiral:38-39` still has no caller; the
  kernel enforces the rule without it.
- **`erased-allow` ([[banks/effect-and-alarm]]) is B's rule over the full row.**
  There it is one of three membrane rules beside `on-apply` and `on-binder`;
  here it is B written and uncalled, while `seat-at` carries B over the row.
  The other two are its neighbours because all three gate the same annotation.
- **The erased capacity bound ([[banks/memory]]) is A applied to a size index,
  with C on top.** The bound arrives as an erased `(0 n I64)` on both operations
  (`lib/ports/pool.port:27`, `:31`), the `< n` in a refined offset references
  that erased capacity and
  collapses at a concrete pool, and the runtime check runs against the witness
  `cap` rather than against `n`. Space-as-a-port is built on a number that is
  not there.
- **The pure outer arrow over an erased bound ([[banks/port]]) is A plus B.** A
  crossing spelled with a pure `->` wrapping an inner `=>` is only honest
  because the outer binder is erased and an erased position is required pure.
  B is what makes that signature readable rather than a loophole.
- **Dropping `q=0` lets in the evaluator ([[banks/runtime]]) is A at the
  interpreter, and the live kernel does not do it.** That bank's line points at
  the cut oracle. `lib/typing/kernel.chiral:748` evaluates a `t-let` by pushing
  the value into the environment whatever the quantity says, so A stops at the
  type level and the evaluator carries the value anyway. What the live evaluator
  does erase is the annotation, one line below at `:749`, *"annotations erase at
  eval"*, which is the fourth erasure noted under §2.
- **The tal-type equality that erasure needs is a [[banks/verification]]
  instrument.** `tal-ty=?` (`lib/lowering/tal/check.chiral:68`) is what makes
  shard F checkable, and [[decisions/decision-erased-word-level]] reason 5 turns
  on the verification bank's own rule: one instrument may not work at two levels,
  so the kernel does not re-check post-closconv output and `ck-prog` is the right
  instrument for lowered code.

### The three-file join: a split kept from a collision since renamed away

The headers of `lib/typing/erased-nf.chiral` (`:4-16`), `lib/lowering/tal/erase.chiral`
(`:14-21`) and `lib/lowering/tal/reify.chiral` (`:5-8`) still say that
`lib/lowering/tal/ssa.chiral` (the typed SSA lowering produces) and `lib/lowering/tal/ir.chiral`
(the executable IR the emitter consumes) reuse constructor names, so one module
importing both is a hard load error (`t-ret redeclared`). ⚑ **That is no longer
true.** `lowering-and-emit/LE51`'s DESIGN audit measured on 2026-11-18 that the
live forms share no constructor (`ssa.chiral` spells `tfn`, `t-ret`, `tt-case`;
`ir.chiral` spells `ti-fn`, `ti-ret`, `ti-tcase`), and a module importing both and
building a value of each passed `bin/chirality check` ([[arcs/parts/lowering-and-emit-LE51]] §2, §7).

So the erasure is still three files: `erase.chiral` imports the typed SSA and
produces `NFn`; `reify.chiral` imports the executable IR and rebuilds from
`NFn`; `erased-nf.chiral` is the wire, using only prelude types and
`n-`-prefixed constructors. The split has no current reason. LE51 corrects the
stale headers (its question 7), and whether the neutral form stays is outside
that row.

**The flat namespace stays filed under E154**, per-module label mangling at
lowering, `design` and unbuilt. [[records/enforcement-arc]] EN-16 names the
instance that once bore on erasure: `lib/lowering/tal/check.chiral` declared
eleven top-level names already in the compiler's blob. `5b4fb71` prefixed them
`tck-`, so the module is importable beside the compiler ([[status-ledger]]),
and EN-16 found five of the eleven byte-identical duplicates, so the prefix
left two copies of one function. `ck-prog` still has no call site on the
shipping path, now by PRB-70's ruling that the checker stays outside the
compiler closure, with a separate checker process the route left
([[decisions/decision-floor-check-per-compile]], `enforcement/N8`). E154 holds
neither shard I's shape nor that blocker today.

---

## 4. Native → chirality translation (the misfire → the correction)

- **"The compiler erases types before codegen, like Java or GHC."** → There is no
  such phase. There are three erasures at three levels: quantity (shard A, in the
  kernel, justified by the usage audit), representation (shard E, in closure
  conversion, justified by the machine word), and annotation (shard I, at the tal
  join, justified by the checker having already run). They drop different things,
  at different times, and answer to different properties.
- **"Then a `Word` type in the source language would tidy all three up."** →
  Refused, 2026-09-04. Conversion is an equivalence relation and therefore
  transitive, so one `Word` converting with two distinct ground types identifies
  those two ground types. `.planning/RESEARCH-EN15-prior-art.md` §6 surveys seven
  systems and none admits such a type into a source conversion or equality
  relation. [[decisions/decision-erased-word-level]] carries the ruling.
- **"An erased value is untyped, so anything goes there."** → An erased position
  is *more* constrained. Shard B requires it pure, and the binder rule refuses a
  linear type at quantity 0 outright, because a value bound at 0 is erased
  without ever being discharged (`lib/typing/kernel.chiral:355-375`).
- **"Erasure is a back-end concern."** → Shards A and B are in `lib/typing/` and the
  rest in `lib/lowering/`, which owes A's reach: what A erases must erase below (A's ⚑).
- **Conflating the three is what produced the EN-15 confusion.** The question
  *"where does the erased word type live?"* only looks hard while quantity
  erasure, representation erasure and annotation erasure are treated as one
  thing. Separated, the answer falls out: the erasure that produced the problem
  is representation erasure, which happens after the typecheck, so the type it
  needs belongs at the level where that phase is checked.

---

## 5. What is genuinely unbuilt: the honest residue

1. **The spelling of the erased position. E185, `built` 2026-09-04, closed.** The
   level is settled by [[decisions/decision-erased-word-level]]. The spelling is
   (b), the coarse word type of the lower language, stated beside the `Sig` and
   never spelled in `Core`: `apply-ptys`
   (`lib/lowering/upper/closconv-driver.chiral:135-136`, now `word-ptys`) gives every dispatcher domain
   `nt-word`, and `peel-def` (`lib/lowering/compile-front.chiral:264`) prefers a
   stated entry over the peel. Gate `tools/test/apply-word.sh`. The four `$apply`
   rejects at `ck-prog` became two, `$apply5` and `$apply6`, on the declared
   return ([[records/enforcement-arc]] EN-18). ⚑ **Those two were a miscompile.**
   EN-19 is retired into EN-20: `arm-body`'s `(none)` arm, commented
   `unreachable`, emitted a literal `0` as a whole function body when `def-ctx`
   refused, and the blob reached it twice. E188, `built`, replaces it with a call
   spine (`arm-body`, `lib/lowering/upper/closconv.chiral:1063`). `ck-prog` on the shipping
   path stays open as the enforcement arc's requirement 2.
2. **The `$kI_J` capture constructor's field types. EN-17, ruled `concrete`;
   E186, `built` 2026-09-04, closed.** Research §7 finds both published shapes
   keeping constructor fields concrete, and the structural reason is that a
   capture constructor is applied at one site, so nothing forces its fields to
   merge, while the shared dispatcher's argument position is constrained by every
   family member at once. The ruling is written in
   [[decisions/decision-erased-word-level]] and measured as EN-21. No compiler
   source moved, and `tools/test/capture-fields.sh` gates it.
3. **The `erased-by-design` fate arm. E184, `design`, unbuilt.** It exists
   because a type-level def is a deliberate outcome while a failed lowering is a
   defect, and shard H cannot tell the two apart today. Without it every ratio
   built on the fates is noise.
4. **Per-module label mangling. E154, `design`, unbuilt.** The fix for the flat
   namespace. It no longer bears on erasure: the ssa/ir collision is gone (§3) and
   `check.chiral` was hand-patched (`5b4fb71`, EN-16). E310 (`design`, SPEC
   audited) gives every invented lowering label one constructor module.
5. **The caller for `erased-allow`. None, and E171 and E39 took another road.**
   `seat-at`, `lib/typing/kernel.chiral:628`, sends every `q=0` position to the
   empty row, so [[banks/capability]]'s Shard H prerequisite is enforced over the
   row (Phases 36 and 58, [[status-ledger]]). Shard B's rule in `effects.chiral`
   is a second statement of it that constrains nothing that runs; no element
   owns calling it or removing it.
6. **The lowering's erasure equal to the kernel's. `lowering-and-emit/LE60`,
   designed, in audit, unminted.** The peel keeps arguments at `q=0` domains of a
   local head and every `q=0` constructor field (shard A's ⚑, shard G). It blocks
   `emitted-speed/X12`, `X15` and `enforcement/N84`, since under
   [[decisions/decision-global-grade-quantity]] a `q0` grade is read as a fact
   about the lowered code (that note's §8; X12 §8). `LE61` lowers a lambda head.
7. **The singleton pass's erasure. E316, SPEC audited, unbuilt, after E310.**
   `specialize-singletons` writes `q0` on every dict binder, read or not
   (PRB-215, PRB-216); E316 keeps `q0` only on unread binders and runs the
   kernel's check over the `Sig` it returns.

**Gradient, stated once.** Shards B, C, D, E, F and I are built and running on
every compile. Shard A is built in the kernel and the lowering erases less than
it at local heads and constructor fields; shard G drops erased arguments only at
global and primitive heads. Shard H files a peel record for a type-level def and drops other erase refusals silently. Items 1 and 2
above are closed, and items 3 to 7 are the whole of what erasure owes.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[banks/capability]]: Shard H is A plus B, and its prerequisite is §5 item 5.
- [[banks/effect-and-alarm]]: `erased-allow` is shard B, one of its three seams.
- [[banks/memory]]: the erased capacity bound is A with C on top.
- [[banks/port]]: an erased bound under a pure arrow is A plus B.
- [[banks/runtime]]: dropping `q=0` lets is A at the evaluator.
- [[banks/verification]]: `tal-ty=?` is what makes shard F checkable, and its
  one-instrument-per-level rule carries reason 5 of the erased-word ruling.
- [[decisions/decision-erased-word-level]]: the level, settled 2026-09-04.
- [[arcs/enforcement-arc]]: requirement 2, and E184 and E185 in full.
- [[records/enforcement-arc]]: EN-13 through EN-21 are the measurements under
  §5.
- [[decisions/decision-global-grade-quantity]]: the kernel's usage is the one
  usage source, which is why shard A must reach the lowered code.
- [[arcs/parts/lowering-and-emit-LE60]], [[arcs/parts/emitted-speed-X12]] §8,
  [[arcs/parts/lowering-and-emit-LE51]] §7: the measurements under shard A's ⚑
  and §3.
- [[status-ledger]]: build state for E39, E100, E125, E154, E171, E184, E185, E186, E188, E256, E265.
