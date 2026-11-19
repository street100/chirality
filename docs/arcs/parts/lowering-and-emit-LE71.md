---
row: lowering-and-emit/LE71
arc: lowering-and-emit
title: a carrier's element refinements carried into lowered code, so a value read from a `Buf` or an `Arr` whose element type the kernel refined reaches chirality lower with the facts that type states, and every write and every alias that could break them is met by `ck-fn`
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE71: a carrier's element refinements carried into lowered code

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `87b96315`, 2026-11-19, by reading alone. `git status --short
lib/` is empty there; every `lib/` line below was read with `git show HEAD:<path>`.
Paths stand under `lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/`
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`). `E346`
(`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md`), `E363`
(`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md`) and
`E345` (`docs/elements/specs/E345-written-casts-SPEC.md`) are each SPEC `audited`
and unbuilt; their forms are cited from those files, since none exists under `lib/`.

## 1. The obligation

- **The row:** where the kernel refined a carrier's element type, the lowering
  carries that refinement to chirality lower; an element read there takes the
  facts the element type states, so an access it feeds can be proved by `ck-fn`
  under `E363`'s settle step; and every way the lowered program could hold the
  same cell at a weaker element type, and write through it, is met by `ck-fn`
  or weakens the claim first. A carried claim the lower walk cannot meet never
  refuses a program the kernel accepted (`records/author-calls.md:762`).
- **The row's two examples, scoped.** "A `Bytes` whose every byte is bounded":
  the representation bound is already carried (§2, `E346` F12), and a narrower
  bound has no upper spelling (§3). "A list of in-range indices": a data type's
  element, which needs a lowered data declaration with parameters, held out of
  this element by `E185`'s settled spelling (§5 question 11).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], as `LE68` does
  (`docs/arcs/parts/lowering-and-emit-LE68.md:40-46`): a `bx-proved` mark on an
  access fed by an element read is a state claim, and this row makes it name
  `ck-fn`'s verdict. The roster cell's requirement column reads `4`
  (`docs/arcs/lowering-and-emit-arc.md:712`); its phase serves requirement 1 as
  every gated row does. ⚑ *DESIGN audit 2026-11-19: this read "reads `1`" until
  `fdb401b0` amended the cell (residue R8).*
- **Rulings:** `records/author-calls.md:98` (D), a site sheds its check only
  where the language proves the index; `:762`, nothing refused outright; `:775`,
  the checker one forward walk; `:776`, cited for scope alone; `:782`, the
  level's name. `:796` is unreviewed and reaches this row as it reaches `LE68`
  (question 12).
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

### The banks

- [[banks/erasure]] Shard C: "a refinement lowers as its base"
  (`docs/banks/erasure.md:80`). An element refinement is dropped by the same rule
  at the same line as a seat's (below).
- [[banks/memory]] Shard 10, the region-indexed buffer
  (`docs/banks/memory.md:433`, `:455-459`): every index a refinement the kernel
  proves; the element type `A` is the carrier's own parameter.
- [[banks/attack-position]] Shard 6, the index into a table, is swept
  (`docs/banks/attack-position.md:131-134`); `LE68` §5b answers it for carried
  seats (`docs/arcs/parts/lowering-and-emit-LE68.md:505-533`). §5b below copies
  the classes an element read adds.
- [[bug-classes]] already holds this row's route: "an element fact broken through
  an alias typed at the wildcard", owner `enforcement/N15` then this row
  (`docs/definitions/bug-classes.md:468`).

### Which carriers have an element type

| carrier | element | where |
|---|---|---|
| `(Buf s A n)` | `A`, one word per slot | `lib/memory/buf.chiral:34` |
| `(Arr A n)` | `A`, frozen | `buf.chiral:37` |
| `(Hbuf s n)`, `(Harr n)` | none: 16-bit slots of `I64` | `buf.chiral:36`, `:38` |
| `(Bbuf s n)`, `Bytes` | none: bytes of `I64`; `Bytes` is `t-primty` | `buf.chiral:35`; `lib/surface/syntax.chiral:33` |

The handle is unrestricted (`buf.chiral:10`), so two registers, a field and a
slot may each hold one cell. Every producer of a `Buf` or an `Arr` is generic in
`A`: `buf-new`, `buf-grow`, `buf-snapshot`, `buf-from-arr` (`buf.chiral:41`,
`:44-46`) and `seal-arr` (`:67`); `buf-get`, `buf-put` and `arr-get` (`:42-43`,
`:47`) lower to slot accesses, the rest to calls. Each type is a trust root
fixed by `load-extern-buf` (`buf.chiral:26-30`, `lib/module/loader.chiral:566`).

### The kernel's element rule is invariance

`conv` compares a data type's arguments by `conv-spine`
(`lib/typing/kernel.chiral:866-867`) and two refinements by `c-eq`
(`:869-870`); `subtype` forgets a refinement only at the top
(`:1020-1035`). So a `Buf` refined under 5 is refused at a parameter under 10,
at a plain `I64` table, and a plain table at a parameter under 5: Phase 61 rows
T5a, T5b, T5c, the first reading *"the element is invariant"*
(`prog/gate-region-buffer.chiral:271-273`). A generic callee holds `A` abstract,
and its alias cannot break the element type because it can write only values of
`A`: parametricity, the mechanism FD-62 pins for `runST`,
`RUNSTLPJ94:14 "The securit y of the encapsulation is assured b y the t yp e"`
(`records/findings.md:1964`, `:1970`).

### Upper element refinements, counted

`git grep` at HEAD over `lib`, `prog` and `tools/test/samples` for a carrier or a
data type applied to a `refine` argument (`Buf`, `Hbuf`, `Bbuf`, `Arr`, `Harr`,
`List`, `Vec`, `Maybe`, `Pair`), comment lines excluded: **zero in `lib/` and
`prog/`**; eleven lines, all under `tools/test/samples/e259/`:

| fixture | pattern | Phase 61 row |
|---|---|---|
| `t2_carried.prog:6-8`, `:10-19` | `t2-gen` reads an element `(< m)` and indexes `(Buf s I64 m)`; `t2-get` a generic reader; `t2-read` an `Arr` refined under 4; `buf-new` and `seal-arr` instantiated at the refinement | T2, exit 5 (`gate-region-buffer.chiral:300`) |
| `t1_table_index.prog:8-11` | an element under 4 fed to an index under 4 | T1 |
| `t3a_unguarded.prog:6`, `t3b_literal4.prog:6` | an unguarded value, the literal 4, written into elements under 4: refused | T3a, T3b |
| `t4_guarded_write.prog:6-10` | a value guarded under `k` written into elements under `k`, `k` at `w` | T4 |
| `t5a`, `t5b`, `t5c` | invariance, above | T5a to T5c |
| `t6b_wide_elem.prog:6` | an element under 5 fed to an index under 4: refused | T6b |
| `t8_sum_bound.prog:6` | `(< (+ k 1))`: refused | T8 |

No `List`, `Maybe` or user data type is applied to a refinement anywhere.

### Where the element refinement is dropped

| piece | where | what it does |
|---|---|---|
| the element at a type | `lib/lowering/compile-front.chiral:98`, `:111-120`, `:99` | `term->ntalty-targs` lowers `A` by `term->ntalty`, whose refine arm drops the atoms, so `(Buf s (refine I64 ..) n)` lowers to `Buf` over `tt-i64` |
| an abstract element | `compile-front.chiral:100` | `(t-var i)` to `nt-word`, "B1: an erased type variable in a KEPT position" |
| the slot read | `lib/lowering/upper/lower.chiral:232-244`; `check.chiral:269-271` | `mk-slot-get` writes `i-sget` with the callee's result, `A` lowered, as its annotation; the walk installs the annotation unchecked |
| the slot write | `lower.chiral:245-258`; `check.chiral:272-274`, `:235` | `i-sput` takes `tt-word` at `sw64`, any value |
| the handle | `check.chiral:225-228`, `:219-224` | `ck-handle?` accepts a `tt-word` handle at every slot arm and a carrier by name with no element |
| a producer's instantiation | `compile-front.chiral:176` (`tnc-keep`), called at `:165` | `A` is an erased argument, dropped with the rest |
| the seal exit | `lib/lowering/upper/seal-erase.chiral:92-96`, `:114-116`; `lib/lowering/compile-back.chiral:68-70` | `sle-exit` wraps the inlined block as `(t-app (t-prim ex) body)` and drops `seal-arr`'s `A`; the exit's hand-written signature is `Buf` to `Arr` with no arguments |

### What the specced elements settle and leave

- **`E346`** keeps a refined type out of a `tt-data` argument: S4 in `tck-sig-wf`
  (`E346 SPEC:75`). Its F12 gives a loaded byte `[0, 255]` and an `sw16` slot
  `[0, 65535]`, an `sw64` slot nothing (`E346 SPEC:88`): the representation bound
  of `Bbuf`, `Bytes`, `Hbuf` and `Harr` elements is carried there.
- **`E363`** carries seats, capacities (`tt-ix`) and ghosts, and states this row
  as its non-goal (`E363 SPEC:51-52`). Its lowering env, `expected` and every
  annotation are base (`tt-base`, `E363 SPEC:69`); its walk keeps a carrier's
  capacity in a tie table beside the register (`LE68.md:413-416`); its settle step
  S weakens per atom and is monotone, Houdini's fixpoint
  (`E363 SPEC:80`, FD-228). `LE68` question 5 left the element uncarried: a generic
  callee holds it at `tt-word`, which meets anything, and a write through that
  alias would break a fact another alias holds (`LE68.md:348`).
- **`E345`** makes the relation a preorder with `tt-word` on top, covariant in
  argument lists, and writes an unchecked downward `i-cast` wherever a produced
  type sits above the expected (`E345 SPEC:26-35`). Its own variance note: the
  slot face carries no element type, so "Covariance opens nothing there", and a
  slot read is already "a producer-written, unchecked downward claim"
  (`docs/arcs/parts/enforcement-N15.md:351-358`). `decision-tal-word-top`'s
  variance paragraph rests covariance on no write after construction
  (`docs/decisions/decision-tal-word-top.md:320-325`), which `i-sput` already
  contradicts, as N15 records.
- **A type variable in `TalTy`** is out "by a standing constraint": `E185`
  resolved the erased position's spelling as the coarse word, and "Reopening E185
  is a `revisit` with its own trigger" (`decision-tal-word-top.md:313`). The
  author's 2026-09-04 answer routed that spelling to `E185`
  (`records/author-calls.md:143-146`); the candidates are at
  `docs/decisions/decision-erased-word-level.md:87-90`. `E345`'s K2 refuses a
  present argument list on an `i-con` annotation because a lowered data
  declaration carries no parameter list (`E345 SPEC` §2, K2;
  `lib/lowering/tal/ssa.chiral:53`).

### Prior art

- **The element type sits in the array type at the assembly level.** DTAL:
  `DTAL:185 "we may form a type (int)array(x) to mean that every heap"` pointer
  of the type points to an integer array of size x, and its type grammar carries
  `DTAL:195 "int(x) j  array(x)"` (FD-214, `records/findings.md:6262`).
  Shape E's `Buf` over a `tt-rng` element is that type with a refined element.
- **A refined element through generic code is a refined instantiation.** Liquid
  Types refine a type variable at its instance,
  `CKJLIQ:400 "[LT-I NST ] For polymorphic instantiation, also the mechanism for"`,
  worked as `CKJLIQ:206 "Example 4: Polymorphism and Array Bounds Checking"`
  (FD-195, `records/findings.md:5862`). Shape V is that rule at the lower level.
- **Variance is where such checkers break.** FD-152 row 1, Rust's cve-rs:
  `RUSTI25860:11 "Implied bounds on nested references + variance = soundness hole"`
  (`records/findings.md:5053`).
- **The weakening** is FD-228's Houdini (`HOUDINI:211`, `:216`), as `E363`'s S.
  The producer is untrusted, FD-175 §1 (`records/findings.md:5586`).
- **Not found.** Queries over `records/findings.md` for "variance", "covarian",
  "invariant" beside "mutable", "nomicon", "ArrayStore", "read-only" and
  "parametricity" found FD-62, FD-152 and FD-195 alone.
- **A writable container is invariant in its element, a read-only one
  covariant.** FD-232 (`records/findings.md:6650`): Rust's `&mut T` invariant in
  `T` against `&T` covariant (`RUSTREFSUBTY:58-59`); Kotlin's mutable `Array<T>` invariant
  (`KOTLINGENERICS:221`) and covariant only through a read-only projection,
  `KOTLINGENERICS:228 "fun copy(from: Array<out Any>, to: Array<Any>) { ... }"`;
  Java's covariant arrays kept sound only by a run-time store check that needs a
  reified element (`JLS10:203`), which an erased refinement lacks. Interior
  mutability forfeits covariance, `NOMICONSUBTY:162` (`Cell<T>`), so a read-only
  seat is sound only while every write path is excluded: question 7's gate. No
  published system makes a writable, freely aliased container covariant with no
  run-time check (FD-232, *Not found*). ⚑ *DESIGN audit 2026-11-19: this read
  "unpinned: owed research (residue R6)" until FD-232 landed.*

## 3. The delta

1. **No element refinement reaches a lowered signature.** `compile-front.chiral:99`
   drops it inside `term->ntalty-targs`, and `E346`'s S4 would refuse it there.
2. **No producer states the element it made.** `buf-new`'s `A` is dropped at the
   call (`tnc-keep`), and `sle-exit` drops `seal-arr`'s.
3. **No element read takes a fact.** `i-sget`'s destination takes its annotation
   (`check.chiral:269-271`).
4. **No element write is met.** `i-sput` takes any word (`check.chiral:235`).
5. **No rule keeps a cell's element type one type across its aliases.** Under
   `E345`'s covariance a cell refined under 4 meets a `Buf` over `tt-word`, and a
   generic callee may write any word through that alias, since the lower level
   has no parametricity (`compile-front.chiral:100`).
6. **No weakening reaches an element.** `E363`'s S weakens seats, results and
   fields; an element claim the walk cannot keep has no fate.

**Closed by §2, the row's other two parts.** The representation bound of a
`Bytes`, `Bbuf`, `Hbuf` or `Harr` element is `E346`'s F12. A narrower bound on
every byte of a `Bytes` has no upper type to carry: `Bytes` takes no index, and
the indexed byte carrier is `enforcement/N18`'s (`docs/arcs/enforcement-arc.md:572`).

Out of the delta, cited: the walk and access rules (`E346`); seats, capacities,
ghosts and S (`E363`); `ck-fn` on the shipping path (`enforcement/N8`); the trap
(`N19`); the relation and `i-cast` (`E345`); a data type's element (question 11).

**Verdict:** a real delta, items 1 to 6, over `Buf` and `Arr` elements.

## 4. The shapes

Two forks the tree does not settle: what keeps a cell's element type one type
across its aliases at a level with no parametricity, and how far the element
fact reaches through generic code.

### Shape E: the element by tie, invariant where an alias writes, covariant where none can

- **Form:** a `Buf` or `Arr` element `(refine I64 atoms)` at a signature seat
  lowers to `tt-rng` inside the carrier's arguments, re-keyed as `E363`'s T1. In
  the walk a carrier register holds an **element tie** `p ~ elem(X)` beside
  `E363`'s capacity tie: set at entry from the carried parameter, at a table
  producer's result from its instantiation, at a call's result from the
  callee's carried result seat, copied by an `i-cast`, dropped when `p` is
  redefined. An element read through `p` takes `X`'s facts; an element
  write and a producer's `A`-seated argument meet `X`. A `Buf` seat is
  **invariant** in its element, as the kernel's is; a `Buf` seat whose function
  neither writes through the parameter nor lets it leave is typed **read-only**
  (`tt-ro`) and is **covariant**, as an `Arr` seat always is. A tied register used
  anywhere else (stored in a field or a slot, passed to a prim outside the table)
  is refused while its tie holds atoms. `E363`'s S gains the element atoms as
  candidates, the invariant seats as edges, and infers `tt-ro` before its rounds.
- **Costs:** the form and the tie in the walk; a producer table of five names; a
  read-only inference; `sle-exit` keeping `A`.
- **Forbids:** an element fact through a generic callee that writes the carrier
  or lets it leave: there the cell's atoms drop, since the lower level cannot see
  that the callee writes only values of `A`. A generic callee's `A` result takes
  no fact.

### Shape V: a lower type variable

- **Form:** an erased type variable in a kept position lowers to `tt-var k`
  bound at the signature; a call instantiates it with the erased type argument,
  refinement included; the walk is parametric, a `tt-var` value made only from a
  seat of that variable. Liquid Types' `[LT-INST]` (`CKJLIQ:400`); TALx86's
  `∀α` (`decision-tal-word-top.md:313`). The same variable in a data declaration's
  fields carries a list's element.
- **Costs:** every polymorphic signature and data declaration the compiler
  lowers; an instantiation at every generic call; `E345`'s order gains an arm and
  its K2 inverts; and the spelling `E185` resolved against it, reopened by a
  `revisit` (`decision-tal-word-top.md:313`).
- **Forbids:** nothing E permits. It carries what E drops: a generic writer, a
  generic result, a list's element.

### Shape C: covariant everywhere, as `E345` relates argument lists

- **Form:** the element `tt-rng` carried, every carrier seat covariant.
- **Forbids:** soundness. A caller holding a cell refined under 4 passes it to
  `(Buf s A n)` over `tt-word`, the callee writes 9 through it (`i-sput` takes
  any word), and the caller's next read is given `[0, 3]`: CWE-843, the route
  `docs/definitions/bug-classes.md:468` names. Rejected.

### Shape K: specialize a generic callee per element instantiation

- **Form:** clone each generic callee a refined carrier reaches, at that element.
- **Forbids:** nothing; moves emitted bytes and grows the image per
  instantiation, which `LE68` rejected for the same reason (`LE68.md:325-327`).

### Shape N: carry nothing

- **Form:** `LE68`'s question 5 as built: every element read takes no fact, the
  access it feeds stays `bx-open` and traps after `N19`.
- **Forbids:** the row's subject.

## 5. The call

- **Chosen:** Shape E. It holds the kernel's invariance where an alias can write
  and relaxes it only where the walk itself verifies that no alias writes, so
  every fact it keeps is one `ck-fn` re-proves, and it moves no byte. V carries
  more and needs the spelling `E185` resolved against; that route is a `revisit`
  with this row as its trigger (residue R1) and an author question (question 15),
  and E's tie, invariance, producer rule and weakening stand under V, which would
  replace E's read-only inference and five-name producer table with a general
  instantiation. C is unsound. K moves bytes. N forbids the subject.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which carriers | RESOLVED: `Buf` and `Arr`, at their `A` argument, depth one; an element that is itself a carrier or data type lowers at its base | `buf.chiral:34-38`, the two carriers with an element type; the others' elements carry F12's range (`E346 SPEC:88`); depth one keeps S4 (`E346 SPEC:75`) for every other argument |
| 2 | Variance | RESOLVED: a `Buf` seat invariant in its element, compared per atom under substitution; a `tt-ro` `Buf` seat and every `Arr` seat covariant (`entails` from the argument's atoms to the seat's) | the kernel is invariant (`kernel.chiral:866-870`, Phase 61 T5a to T5c); covariance is sound where no alias writes, and an `Arr` has no write form (`check.chiral:229-234`, `slot-put-carriers`: `Buf`, `Bbuf`, `Hbuf`); Shape C's counterexample is the cost of covariance at a writer; FD-232 finds the same rule in Rust, Kotlin and the JLS (`records/findings.md:6650`), and Java's repair for a covariant writer, a run-time store check, needs a reified element an erased refinement lacks |
| 3 | Where the fact lives in the walk | RESOLVED: an element tie `p ~ elem(X)` in `E363`'s tie table: set at entry (E1t), at a table producer's result (E2t), at an `i-call` result whose callee's result seat carries an element (E2c, as `E363`'s C2 gives a call's result its capacity, `LE68.md:443`), copied by `i-cast` (E3t), dropped by F8 on a redefinition of `p` (E4t); a register holds the carrier at its base element, as `E363` holds the capacity (`LE68.md:413-416`) | a fact about a cell is reached through the register that holds it; one table for capacity and element keeps one drop rule. E2c is forced by question 6: a tied register may leave as a returned value at a result seat, and the caller already holds another register on the same cell, so an untied call result would be a second handle whose writes nothing meets (question 4) ⚑ *DESIGN audit 2026-11-19: E2c added; the tie sources read entry, producer and cast alone* |
| 4 | An element read and write | RESOLVED: `i-sget` through a tied `p` gives its destination `X`'s interval and symbolic facts beside the annotation's file type (R-el); `i-sput` through a tied `p` is accepted only where the value `entails` `X` (W-el); an untied handle reads with no fact and writes unconstrained | `i-sget`'s annotation stays the producer's unchecked file type (`N15.md:356-358`); the fact comes from the tie, which `ck-fn` set; an untied handle cannot alias a cell whose tie holds atoms (question 6) |
| 5 | Producers | RESOLVED: a table of five, `buf-new`, `buf-grow`, `buf-snapshot`, `buf-from-arr`, `seal-arr exit`. At a call the lowering writes the erased `A`, folded as `E363`'s T1 in the caller's scope, as the element of the `i-prim` annotation; the walk accepts it where each argument at an `A` seat (`buf-new`'s and `buf-grow`'s fill) `entails` it and each carrier argument's tie `entails` it (a copy, or the seal's retyping into a frozen cell), and ties the result to it (E2t). No other prim's result carries an element | each type is a loader-fixed trust root, parametric in `A` (`buf.chiral:26-30`, `:41`, `:44-46`, `:67`); the copy and fill routines are trusted with `E363`'s extent law until `LE56` types the library (`LE68.md:351`); `seal-arr exit` keeps `A` from `sle-exit` (`seal-erase.chiral:114-116`). A tie per cell needs each producer's result to alias none of its arguments: the four copying producers allocate a fresh cell (`ti-bnew`, `lib/lowering/tal/bytes.chiral:900-933`, `:955-965`), a property trusted with the routines; `seal-arr exit` retypes its source with no copy (`buf.chiral:12-13`), and its premise covers that alias, since every write through the source meets the source's element, which `entails` the `Arr`'s |
| 6 | An alias the walk cannot see | RESOLVED: a register whose element tie holds atoms may be a slot handle, an argument at a seat, a returned value at a result seat, or an `i-cast` source; any other use (an `i-con` field, an `i-sput` value, an argument of a prim outside the table, a source in a function outside the image) is refused (E5t). S drops the atoms of every cell class such a use reaches, so the settled image holds none | no fact rests on an alias held in memory: a cell refined in a register never enters a field or a slot while refined, so every register that holds it got its tie from a seat, a producer or a call result `ck-fn` met (E1t, E2t, E2c); T8 and T9 (`E363 SPEC:67`, `:41-43`) base what lies outside the image |
| 7 | Read-only seats | RESOLVED: S infers, before its rounds, the greatest set of `Buf` parameters whose register (and its `i-cast` copies) is used only as an `i-sget` handle or as an argument at a `tt-ro` seat of a function in the image, and wraps each as `(tt-ro t)`; the walk re-checks each use (RO) and `tal-sub?` meets a `Buf` at a `tt-ro` seat covariantly; `tt-ro` erases to its inner type | the inference is untrusted and syntactic, so it is computed once and does not enter S's monotone rounds; `ck-fn` re-checks it, and a wrong inference fails the compile closed (FD-175 §1); `t2-get` (`t2_carried.prog:6-7`) is the case: a generic reader that leaves the caller's atoms intact. Both the inference and RO are lists of allowed uses, so every write path falls outside them whether or not it was foreseen: an `i-sput` handle, a writing seat, a producer argument, an `i-con` field, an `i-sput` value, a prim outside the table, a returned value, a function outside the image; a cast keeps the mark on its copy (E3t). FD-232 (a) is that requirement: a read-only view is covariant only while every write path is excluded, the `Cell` case (`NOMICONSUBTY:162`); the gate's read-only rows (§6) name one per path |
| 8 | Symbolic element atoms | RESOLVED: carried, re-keyed as T1; an erased `I64` binder an element atom names takes a ghost (`E363`'s T5 widened); at an invariant edge an atom is matched under the caller's substitution, a key pinned `[v, v]` collapsing as F7k | `t2-gen`'s `(< m)` against `(Buf s I64 m)` (`t2_carried.prog:8-9`) is the row's own case (`LE68.md:127`); dropping symbolic atoms, as `E363`'s T3 does for a field, would leave it open |
| 9 | S | RESOLVED: element atoms at seats and at producer instantiations join S's candidates; a failed W-el, a failed producer premise, an unmatched atom at an invariant edge and an E5t use each drop the failing atoms, at an invariant edge from the side holding them; rounds repeat until nothing drops | every verdict is monotone in the atoms held: fewer atoms meet every write and producer premise sooner, an invariant edge's atom survives only where its partner's does, and E5t passes once a class holds none; so `E363`'s statement (`E363 SPEC:80`) extends and the result is the unique greatest subset |
| 10 | An `i-cast` | RESOLVED: a cast copies its source's element tie to its destination (E3t); a cast whose target holds a `tt-rng` element, or a `tt-ro`, is refused (C-el) | a cast is unchecked (`E345 SPEC:26-35`), so it may move no fact; the producer never writes such a target, since `E363`'s env and `expected` are base (`E363 SPEC:69`) |
| 11 | A data type's element (a list of in-range indices) | RESOLVED: not carried by this element; a field typed by a type parameter lowers at `tt-word` and a constructor's annotation at an absent list, as today | carrying it needs parameters in a lowered data declaration and their instantiation at `i-con` and at a branch bind, a type variable in `TalTy`, which `E185` resolved against (`decision-tal-word-top.md:313`) and `E345`'s K2 assumes away; zero data types are applied to a refinement in the tree (§2). Owed: the `revisit` R1 and the row R2 |
| 12 | `records/author-calls.md:796` | DEFERRED(`records/author-calls.md:796`, unreviewed) | as `LE68` question 11 (`LE68.md:354`): the forms, the walk and S read the same under each option |
| 13 | Order, and the row's blocking condition | RESOLVED: the build comes after `E363` steps 1 to 4, which bring `E330`, `E346` steps 1 to 3 and `enforcement/N8`; the mint waits on nothing. `enforcement/N15` (`E345`) is neither a blocker nor an order. No rule here reads `E345`'s relation: `tal-sub?` decides a carrier's element argument and a `tt-ro` seat before it delegates, as it decides `tt-ix` (`LE68.md:409-413`), so whether the delegate is today's `tal-ty=?` or `E345`'s order, its `tt-word` wildcard never meets a refined element, and a generic writer's seat refuses a refined cell by invariance (question 2), which closes the element half of the wildcard route `docs/definitions/bug-classes.md:468` assigns to `N15` then this row. `E345`'s one new flow, `i-cast`, is a seam: whichever of the two lands second writes E3t and C-el, as the cast seam R4 records for `tt-rng`, `tt-ix` and `tt-ghost` (`docs/arcs/enforcement-arc.md:569`, `E346 SPEC:624`) | E's rules read every register flow the walk has; residue R3 carries this verdict to the roster cell (`docs/arcs/lowering-and-emit-arc.md:712`), whose blocking condition reads "`LE68` designed, `enforcement/N15`": `LE68` is minted as `E363`, and `N15` is the cast seam alone |
| 14 | Speculation past a branch a fact rests on | DEFERRED(`records/author-calls.md:656`, unreviewed) | as `E346` question 14 (`LE64.md:387`) |
| 15 | Shape V: carry the element through a generic writer, a generic result and a data type's field by a lower type variable | author question, non-blocking: the call stands under either answer | the spelling is `E185`'s, routed there by the author (`records/author-calls.md:143-146`), and reopened by a `revisit` (residue R1); the cost reaches every polymorphic signature the compiler lowers, the coverage reaches zero programs in `lib/` and `prog/` today (§2); under V, E's tie, invariance, producer rule, weakening and gate rows stand, and the read-only inference and the producer table give way to instantiation |

**The author question, in plain words.** A buffer whose elements the kernel
proved small keeps that proof below only while every function that touches the
buffer is checked to write small values. A generic function, one written for any
element type, is compiled once for all of them, and below the kernel nothing
records that it only moves values of that type around. This design keeps the
proof through generic functions that only read the buffer and drops it at one
that writes. Keeping it at writers too, and inside lists, needs the lower level
to name a type variable where today it writes one coarse word: a change across
every generic function the compiler emits, which an earlier element (`E185`)
decided against, and which no program in the tree needs today. Should the lower
level gain type variables for this?

### 5a. The design, specified

**Forms**, beside `E346`'s and `E363`'s:

- A `Buf` or `Arr` argument at the element position may be `tt-rng c`;
  `tck-sig-wf` exempts it there, depth one, as it exempts `tt-ix`, and S4 stands
  for every other argument.
- `TalTy` gains `(tt-ro (t TalTy))`, only around a `Buf` parameter type.
  `tal-ty=?` gains an arm answering false against everything; `erase` reads
  through it (no byte). `tal-sub?` decides every pair with a `tt-ro` on either
  side before it delegates, so `tal-ty=?`'s `tt-word` left arm, which answers
  true for any right side (`check.chiral:68-77`), never meets one, as `LE68`
  keeps `tt-ix` from it (`LE68.md:409-413`).
- `tal-sub?`, before it delegates: a `Buf` argument against a `Buf` seat whose
  elements hold atoms on either side meets per atom in both directions, after the
  callee's positions are substituted by the caller's operands (invariant); against
  a `tt-ro` seat, or an `Arr` against an `Arr` seat, the argument's atoms `entails`
  the seat's (covariant); a carrier whose element holds no atoms meets a refined
  seat nowhere.

**The translation** (untrusted; `compile-front.chiral`, `seal-erase.chiral`,
`compile-back.chiral`):

| rule | upper | lowered |
|---|---|---|
| T10 | `(refine I64 atoms)` at the element position of a `Buf` or `Arr` at a def's parameter or result | `tt-rng c` there, `c` by `fold-atoms` re-keyed as T1; any other element at its base |
| T11 | a call to a table producer (question 5) | the erased `A` folded as T10 in the caller's scope, written as the element of the `i-prim` annotation; the destination's env type stays base |
| T12 | `seal-arr` | `sle-exit` keeps `A` where `prim->n` reads it for T11, and the exit's arity is unchanged after the front drops it |
| T5' | an erased `I64` binder an element atom names | a ghost, as `E363`'s T5 |
| T7' | `outline`'s block | its carrier parameters take the binders' carried elements, as T7 |

**The walk**, extending `E363`'s in `check.chiral`, each name `tck-`-prefixed:

| rule | fact |
|---|---|
| E1t | at entry a parameter at `Buf` or `Arr` with element `tt-rng c` gives `p ~ elem(c)`; a `tt-ro` parameter the same, marked read-only |
| E2t | a table producer's `i-prim` whose annotation's element is `tt-rng c` is accepted where each `A`-seated argument `entails` `c` and each carrier argument's tie `entails` `c`, and gives the destination `~ elem(c)` |
| E2c | an `i-call` result at a callee's result seat at `Buf` or `Arr` with element `tt-rng c` gives the destination `~ elem(c)`, positions substituted by the caller's argument registers, as C2 |
| E3t | an `i-cast` of a tied register copies the tie, read-only mark included |
| E4t | F8 drops every element tie naming a redefined register, on either side, and every symbolic atom of a tie keyed to a redefined register |
| R-el | `i-sget` through `p ~ elem(c)` gives the destination `c`'s interval and symbolic facts |
| W-el | `i-sput` through `p ~ elem(c)` is accepted only where the value `entails` `c`; through a read-only `p` it is refused |
| E5t | a register whose tie holds atoms, used other than as a slot handle, a seat argument, a returned value at a result seat or an `i-cast` source, is refused naming the use |
| RO | a read-only register used other than as an `i-sget` handle, an `i-cast` source to a read-only destination, or an argument at a `tt-ro` seat is refused |
| C-el | an `i-cast` whose target holds a `tt-rng` element or a `tt-ro` is refused |
| F7el, F10el | a call argument and a returned value meet a carrier seat by `tal-sub?` above, through the tie table |

**The settle step**, `E363`'s S extended in `settle.chiral`:

1. Before round 1, infer the read-only seats (question 7) and wrap them; base
   every element seat T8 and T9 base.
2. In each round, beside `E363`'s seat verdicts, read W-el, E2t, the invariant
   edges and E5t from `tck-fn-acc`; drop each failed atom at its seat or
   instantiation, at an invariant edge from the side holding it, every atom of a
   tie E5t refused; a failed `tt-rng` element falls to its base.
3. Record per function: elements carried, atoms dropped with the cause (a write,
   a producer premise, an edge, an escape, outside the image), read-only seats.

`ck-fn` on the shipping path then checks the settled image; a refusal there is a
defect of S and fails the compile closed. **No emitted byte moves:** element
types, `tt-ro` and the annotation's element erase, `sle-exit`'s `A` is dropped
with the erased arguments, and every access emits as `E363` leaves it.

### 5b. Position sweep

An element read feeds an index into a table: [[banks/attack-position]] Shard 6
(`docs/banks/attack-position.md:131-134`), with `LE68` §5b's rows
(`LE68.md:512-533`). Each class is answered for what this element adds; a class
`LE68` answers unchanged is cited to its row.

| class | CWE (`CVCWECSV`) | today at `file:line` | held by |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | an element read takes its annotation unchecked (`check.chiral:269-271`) and the refinement is dropped (`compile-front.chiral:99`) | type: R-el gives only the facts of a tie `ck-fn` set; an access it feeds is proved by A2 to A4 or stays open |
| a read past either end, off by one | 125 (`:108`), 787 (`:639`), 193 (`:168`) | `LE68` §5b | type: `LE68`'s rows; R-el adds facts and no rule |
| an element fact broken through an alias | 843 (`:678`) | handles unrestricted (`buf.chiral:10`); `i-sput` takes any word (`check.chiral:235`); `docs/definitions/bug-classes.md:468` | type: invariant `Buf` seats, W-el at every write, E2c tying a call's result so a returned cell is never an untied second handle, E5t for every alias outside a register; construction: a covariant seat only where RO verifies no write |
| a mutable carrier read covariantly | 843 (`:678`) | `E345`'s covariant argument lists (`N15.md:351`) | type: `tal-sub?` decides a refined element before it delegates; Shape C refused |
| a generic callee writing a value outside the element | 843 (`:678`), 20 (`:12`) | the lower level has no parametricity (`compile-front.chiral:100`) | type: a generic writer's seat is invariant against a `tt-word` element, so the argument's atoms drop in S; limit: the fact is lost there (question 15) |
| a fact forged by an unchecked cast | 704 (`:598`), 843 (`:678`) | `E345`'s `i-cast` is unchecked (`E345 SPEC:26-35`) | type: C-el; E3t copies a tie and makes none |
| a producer claiming an element its fill or source never met | 345 (`:303`) | none | type: E2t's premises at the five producers; the copy routines a trust root until `LE56` |
| a tie outliving its register | 367 (`:322`) | none | type: E4t, with F8 and C3 |
| a read-only claim a callee breaks | 345 (`:303`) | none | type: RO in the callee, re-checked by `ck-fn`, a list of allowed uses so every write path falls outside it (FD-232 (a)); the inference untrusted |
| an element fact a caller never proved | 345 (`:303`), 20 (`:12`) | none | type: F7el at every call; T8 and T9 base every seat outside the image |
| an offset that wraps | 190 (`:165`), 680 (`:578`) | `LE68` §5b | construction: as `LE68`; R-el computes nothing |
| an index read under speculation | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` (question 14) |
| a secret index used as an address | 208 (`:182`) | none | limit: `LE64` §5b's row; a carried fact changes no timing |

**For [[bug-classes]]**, one class the register may lack: a range fact forged by
an unchecked downward cast (residue R7). The alias route is `:468`'s. ⚑ *DESIGN audit 2026-11-19: R7 is done, the class is `docs/definitions/bug-classes.md:725`.*

## 6. The mint packet

- **Elements:** one. The tie, the invariance, the producer rule, the read-only
  form and the weakening constrain each other: a tie with no invariance is Shape
  C, invariance with no read-only form loses every fact at a generic reader, a
  producer with no premise forges an element, and an element claim with no
  weakening reaches `N8`'s check unmet.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A carrier's element refinements carried into lowered code**: the lowering translates a refined element of a Buf or Arr at a def's parameter or result into E346's tt-rng inside the carrier, re-keyed to lowered positions, and the erased element at five loader-fixed producers into the call's annotation; ck-fn's walk ties a carrier register to its element, gives an element read the element's facts, meets every element write and producer fill, holds a Buf seat invariant and a read-only (tt-ro) Buf seat and every Arr seat covariant, refuses a tied register stored in a field or slot and a cast that would make an element fact; E363's settle step infers the read-only seats and drops each element atom a write, a producer, an invariant seat or an escape fails, until nothing drops; no emitted byte moves | law | DTAL's element type in the array type (DTAL); Liquid Types' refined instantiation (CKJLIQ); Houdini's weakening (HOUDINI); FD-62, FD-152, FD-175, FD-195, FD-214, FD-228, FD-232 | PAPER | records/author-calls.md:98's shed half for an index read from a table: an element the kernel refined reaches chirality lower with its facts, re-proved by ck-fn; nothing the kernel accepted is refused (:762). Designed by lowering-and-emit/LE71 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Element refinements carried: T10, T11, T12, T5', T7' in compile-front.chiral, seal-erase.chiral and compile-back.chiral (a Buf or Arr element at signature seats, five producers' instantiations, seal-arr's A kept); tt-ro and the element exemption in ssa.chiral and tck-sig-wf; E1t to E5t, E2c, R-el, W-el, RO, C-el, F7el, F10el and tal-sub?'s element arm in check.chiral beside E363's walk; read-only inference and element atoms in settle.chiral; a per-function element census | lowering-and-emit/LE71, records/author-calls.md:98, :762 | SH |`
- **The gate**, rows added to `E363`'s Phase 164 (`tools/test/carried-refine.sh`,
  `prog/gate-carried-refine.chiral`, fixtures `tools/test/samples/e363/`), or a
  phase of its own numbered at SPEC; every judgment native, every row a run
  mutant:
  - **Proved rows** (settled `bx-proved`, `ck-fn` admits, run exits as pinned):
    `t2_carried.prog`'s `t2-gen` access, the element `(< m)` against the capacity
    `m` (Phase 61 T2's exit 5 unchanged); `t1_table_index.prog`'s pattern with
    the element under 4 indexing a cell of capacity 4; `t4_guarded_write.prog`'s
    guarded write (W-el) and the `Arr` read after its seal (E2t through
    `seal-arr exit`); `t2-read`'s `Arr` result returned at its refinement; a
    refined cell passed to a monomorphic callee at the same element, both sides'
    reads proving; `buf-grow` of a refined cell with a fill inside the element,
    the new cell's read proving.
  - **Demoted rows** (settled `bx-open`, the census naming the cause): a generic
    `fill` writing the cell (the edge); the cell stored in a constructor field
    (escape); the cell returned through a def used as a value (T8); a write
    the walk cannot meet though the kernel did (the write); a list of in-range
    indices read and used as an index (question 11, not carried).
  - **Refuse rows**, hand-built TFns through `ck-fn`, each naming its rule: a
    value outside the element written (W-el); a write through a `tt-ro`
    register (W-el); a refined cell at a `Buf` seat over `tt-word` that is not
    read-only (`tal-sub?`); a cell under 4 at a writing seat under 10, and
    accepted at the same seat as `tt-ro`; an `Arr` under 10 at an `Arr` seat
    under 4, and accepted the other way; `buf-new` with a fill outside its
    instantiation (E2t); `seal-arr exit` claiming an element its source's tie
    does not entail (E2t); an element read after the handle's register is
    redefined, its access refused (E4t); a cast to a refined element (C-el); a
    tied register as an `i-con` field (E5t); a read-only register returned (RO);
    an invariant edge whose symbolic atom does not match after substitution; a
    value outside the element written through a call's result whose callee
    returned its refined `Buf` parameter, the caller's original register then
    read (W-el through E2c). One read-only row per write path RO must see
    (FD-232 (a)): a `tt-ro` register as an `i-sput` handle, at a writing `Buf`
    seat, as a producer's carrier argument, as an `i-con` field, as an `i-sput`
    value, as an argument of a prim outside the table, at a seat of a function
    outside the image, and its `i-cast` copy at a writing seat; each refused
    naming RO; and the inference leaving unmarked a parameter whose only write
    is two calls deep, through a callee that is not `tt-ro`.
  - **Image rows:** every corpus ELF of `tools/test/samples/e39/corpus.tsv`
    byte-identical to the base, the fixtures above byte-identical with and
    without the element carried, and the build rule converging at `C1 == C2`.
  - **Census:** per function elements carried, atoms dropped with the cause,
    read-only seats; for the corpus and the self-compile, pinned.
  - **Mutants:** `tal-sub?` covariant at a writing `Buf` seat (the generic-writer
    row proves an access it must not, and `ck-fn` admits it: the Shape C row
    reddens); W-el skipped; E2t's premises skipped; E3t not copying (the cast
    row demotes); E4t dropped; E5t dropped (the field row keeps its atoms); RO
    dropped; C-el dropped; the read-only inference admitting a writer (`ck-fn`
    refuses, the compile fails closed); S not dropping at an edge (`N8` refuses);
    E2c dropped (the call-result row's write is admitted through an untied
    handle); E3t keeping the tie and losing the read-only mark (the cast-copy
    row is admitted); T11 writing no instantiation (the `t1` row demotes); T12 skipped (the seal
    row demotes); T10's re-key off by one (the `t2-gen` row demotes); `tt-ro`
    kept through `erase` (the corpus moves).
- **Size:** about 530 lines of compiler code: the translation about 120 (T10 40,
  T11 50, T12 10, T5' and T7' 20); the forms and `tck-sig-wf` 20; the walk's
  additions about 260 (the tie, E1t to E4t and E2c, 60; R-el and W-el 40; `tal-sub?`'s
  element arm 50; E2t 50; E5t, RO and C-el 45; F7el and F10el 15); the settle
  step about 130 (read-only inference 60, element candidates, edges and drops 70);
  and the census 30, outside the 530. The gate about 540 (fixtures 280, judge
  175, mutants 85). The basis: `E363`'s counts for the walk and S it extends
  (`E363 SPEC:225-228`, `:263-266`) and `compile-front.chiral:111-120`.
- **The trusted checker's growth:** the walk's additions, about 260 lines, join
  `check.chiral`; the five producers' parametric types join the trust roots
  `load-extern-buf` fixes, as `E363`'s extent law does. The translation, the
  read-only inference, S and the census stay outside: a wrong one weakens a
  claim, which S absorbs, or makes one `ck-fn` refuses.
- **Steps** in order, each under the BUILD RULE: (1) the forms, the walk's rules
  on hand-built TFns, no producer, no byte moved; (2) the translation, the
  producer instantiations, the read-only inference and S's element atoms, one
  commit, since an element claim with no weakening reaches `N8`'s check unmet;
  no byte moved. Both after `E363` steps 1 to 4. `E345`: whichever lands second
  writes E3t and C-el.
- **Owed, for the orchestrating session (this run writes no other file):**
  **(R1)** a `revisit` of `E185` against this row as trigger, beside
  `docs/decisions/decision-tal-word-top.md:313`: a lower type variable would carry
  an element through a generic writer, a generic result and a data type's field
  (Shape V); paired with question 15. **(R2)** a roster row in this arc for a data
  type's element refinement (a list of in-range indices), its blocking condition
  R1's verdict. **(R3)** the roster cell at `docs/arcs/lowering-and-emit-arc.md:712`
  names `enforcement/N15` as a blocking condition; question 13 finds it an
  ordering, and the cell may be amended. ⚑ *DESIGN audit 2026-11-19, verdict:
  `N15` is neither a blocker nor an order, only the `i-cast` seam (question
  13); the cell's condition reads `LE68` minted (`E363`) for the mint, and
  `E363` steps 1 to 4 for the build. `E363 SPEC:51-52` names this row "after `enforcement/N15`" in the same sense, and `docs/definitions/bug-classes.md:468`'s owner column "`N15` ... then `LE71`" likewise.* **(R4)** the seam between `E345` and
  `E346`/`E363`: `E345`'s order has no arm for `tt-rng`, `tt-ix` or `tt-ghost`,
  and an `i-cast` whose target holds one, at the top level, would make a range,
  capacity or ghost fact unchecked; whichever of those lands second refuses it,
  as C-el does for an element. ⚑ *Done 2026-11-19: `docs/arcs/enforcement-arc.md:569`
  and `E346 SPEC:624`.* **(R5)** `docs/arcs/parts/enforcement-N15.md:351-358`
  and `decision-tal-word-top.md:320-325` state that covariance opens nothing at
  the slot face; once this element builds, the slot face carries an element, and
  the variance is this element's (question 2); a `doc-audit` after the build.
  **(R6)** research: the variance of a mutable against a shared reference (Rust's
  reference, *Subtyping and Variance*; the JLS on array covariance and
  `ArrayStoreException`), pinned with an `FD` row, against question 2. ⚑ *2026-11-19: done, [[records/findings]] FD-232; it backs question 2, and Rust's `Cell` row puts every write path under question 7's gate.* **(R7)**
  in [[bug-classes]], a range fact forged by an unchecked downward cast. ⚑ *Done
  2026-11-19: `docs/definitions/bug-classes.md:725`.* **(R8)** the roster cell's
  requirement column reads `1`; this design serves 4. ⚑ *Done 2026-11-19,
  `fdb401b0`.*
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE56`, `LE64`
  (`E346`), `LE68` (`E363`), `LE72`; [[arcs/enforcement-arc]] `N8` (`E18`), `N15`
  (`E345`), `N18`, `N19`; `E185`, `E259`; `records/findings.md` FD-62, FD-152,
  FD-175, FD-195, FD-214, FD-228, FD-232; [[banks/erasure]], [[banks/memory]],
  [[banks/attack-position]].

Every `E#` named here is minted. `LE56` and `LE72` are rows; `N18` and `N19` are
rows.
