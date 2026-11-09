---
row: checker-core/CK47
arc: checker-core
title: a Pi whose domain reads `unresolved` over fresh variables is refused where the type is formed
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-09
---

# checker-core/CK47: a Pi whose domain reads `unresolved` over fresh variables is refused where the type is formed

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a Pi slot whose value, evaluated over the arrow's own binders as fresh variables,
  holds `unresolved` anywhere in it is refused at the Pi's formation by its own judgment, so a seat
  that reads `unresolved` at a call can only have been made so by an earlier argument, and
  `E279`'s seat message can say so.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155-156`). `E279`'s rule
  claims to refuse a refinement it cannot represent, and its own SPEC records the case it refuses
  only at a call with a message false of that case
  (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:152`, decision 6).
- **Goal:** [[goals/self-hosting]], condition 5, through the arc.

## 2. What the tree holds

Measured 2026-11-09 at `9b4e2389` (f12 to f16 at `19cab71b`, which changed no source), every probe under `tools/contain/contain.sh -m 1024 -t 60`
against `bin/chirality check`. The probe sources sit in the session scratchpad and are quoted
whole in the table below.

- **Bank:** no bank holds a refraction of the judgment (`docs/arcs/checker-core-arc.md` §3, "No
  bank holds a refraction of the judgment itself", bundle line 88). The pieces this row touches are
  shards of `E3`/`E4` (Pi formation), `E9` (refinement formation), `E278` and `E279`, each cited below.
- **Pi formation.** `infer-pi` (`lib/typing/kernel.chiral:1042-1049`) infers the domain and refuses
  a non-type as `jg-pi-dom`. `infer-pi-lin` (`:1054-1061`) already evaluates the domain over
  `env-of c` as `dv` for the linearity and erased-kind checks. `infer-pi2` (`:1062-1072`) binds the
  domain at `q0` and infers the codomain, refusing a non-type as `jg-pi-cod`; it never evaluates the
  codomain. Every def, declare and extern signature reaches `infer-pi` through the loader's
  `infer` at `lib/module/loader.chiral:395`, `:423` and `:642`, a data parameter at `:687` and a
  data field at `:698`.
- **Refinement formation.** `check-ratoms` (`lib/typing/kernel.chiral:1691-1703`) evaluates each
  written operand over `env-of c` and refuses one that `operand-ok?` (`:1673-1677`) rejects as
  `jg-refine-opnd-form`, "refinement operand must be a constant or a bare variable"
  (`lib/typing/diag.chiral:462`). So a refinement written directly with a non-operand is already
  refused at formation, and the gap is a refinement that becomes non-atomic only after a type-level
  application reduces.
- **`unresolved` does not exist at HEAD.** `grep unresolved lib/typing/kernel.chiral` returns
  nothing. `E278` adds `n-unresolved` and reads it back as an index below 0, printed `#(unresolved)`
  in `E295`'s mark form (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:46-48`).
  `E279` makes `fold-atoms` (`lib/typing/kernel.chiral:1626`) return `none` on a non-operand, read as
  `unresolved` by `eval-term`'s `t-refine` arm, and adds `seat-check`, which refuses a seat whose
  domain is top-level `n-unresolved` as `jg-refine-opnd-bind`
  (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:221-231`). Its wording names
  both causes because "`seat-check` cannot tell them apart" (`:152`), and its SPEC rows the
  formation test as "unrostered, 0 census sites" (`:422-424`, `:533-534`).
- **The mark.** [[arcs/parts/checker-core-CK53]] §5 decision 8 settles every printer mark as
  `#(...)`, with "the word `unresolved` stays open to the author's veto"
  (`docs/arcs/parts/checker-core-CK53.md:284`, `:247`).
- **Where `unresolved` can arise in a type that infers.** `E278`'s causes are a variable past the
  environment, a case with no arm for its constructor, an unresolved scrutinee and an ill-typed
  application (`E278` SPEC `:34-37`). Probe f9 shows a missing arm is refused first, `load:
  non-exhaustive case`, and an ill-typed application is refused by `infer` before evaluation. Over a
  type that infers, the source left is `E279`'s fold.

**Reproduction at `9b4e2389`.** `L` abbreviates
`((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ y 1))`; every file imports
`prelude/prelude` and ends with `(def compile-main (=> I64 I64) (lam (n) 0))`.

| probe | source | HEAD | after `E278`+`E279` (from their SPECs) | after this row |
|---|---|---|---|---|
| f1 | `(def need-own (=> (w y I64) L I64) (lam (y b) b))`, `(def t (=> I64 I64) (lam (u) (need-own 5 99999)))` | `OK`, exit 0: the fact `< 6` dropped, `99999` accepted | refused at the call, `jg-refine-opnd-bind`, wording true only of its second clause | refused at `need-own`'s signature, `jg-pi-dom-unresolved` |
| f2 | f1's `need-own` alone, no call | `OK` | `OK`: nothing calls it | refused at the signature |
| f3 | `(def need-dir (=> (w y I64) (refine I64 (< (+ y 1))) I64) (lam (y b) b))` | `load: refinement operand must be a constant or a bare variable`, exit 1 | the same | the same: `check-ratoms` fires inside `infer` of the domain, before `dv` exists |
| f4 | `(def need-first (=> ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ 3 1)) I64) (lam (b) b))` | `OK` | `OK`; each call refused as `BIND` at a first seat with no earlier argument | refused at the signature: closed arithmetic is a non-operand (`E279` SPEC `:34`, `:48-50`, `checker-core/CK37`) |
| f5 | `(def need-cod (=> (w y I64) L) (lam (y) 0))` | `OK` | body `0` against `unresolved`: `type mismatch` | refused at the signature, `jg-pi-cod-unresolved` |
| f10 | `(extern ex (-> (w y I64) L))`, `(def t (=> I64 I64) (lam (u) (ex u)))` | `OK` | `OK`: no body; every use of the result is `type mismatch` | refused at the extern |
| f11 | `(def need-nest (=> (w y I64) ((the (-> I64 (type 0)) (lam (n) (-> (refine I64 (< n)) I64))) (+ y 1)) I64) (lam (y f) 0))`, `(def t (=> I64 I64) (lam (u) (need-nest 5 (lam (k) 0))))` | `OK` | the outer domain is a Pi value whose own domain is `unresolved`; a top-level test passes it, and calling `f` inside `need-nest` reads `BIND` with no earlier argument of `f` at fault | refused at the signature, `jg-pi-dom-unresolved`: the slot's written term is an application, so the skip does not apply; its normal form is a Pi whose domain reads `unresolved`, and the walk descends into it |
| f6 | `(data Bx ((y I64)) (bx (k L)))` | `load: data-group: unknown name +`, exit 1 | the same | the same |
| f12 | `(def Idt (-> (type 0) (type 0)) (lam (t) t))`, `(data Bx () (bx (k (Idt I64))))` | `load: data-group: unknown name Idt`, exit 1, with `Idt` defined on the line above; the same without the prelude import | the same | the same |
| f15 | `(data Bx ((f (-> I64 I64)) (y I64)) (bx (k ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (f y)))))` | `OK` | the field reads `unresolved`; each construction checks its argument against it through `check-con-args` and refuses as `type mismatch` | unchanged: a field is no Pi slot (§5 decision 6) |
| f16 | f15 with the field written `(refine I64 (< (f y)))` | `load: refinement operand must be a constant or a bare variable` | the same | the same |
| f7 | `(def t (=> I64 I64) (lam (y) (the L 0)))` | `OK` | `type mismatch` at the annotation (`E279` R12, SPEC `:341`) | unchanged: an annotation is no Pi slot |
| f9 | `(def k (-> (w y (case true (false I64))) I64) (lam (y) 0))` | `load: non-exhaustive case` | the same | the same |

**Census.** Every top-level form under `lib/` and `prog/` was read as an s-expression, comments
and strings stripped, so a signature spanning lines counts whole (2026-11-09, at `19cab71b`). Of
6,849 typed signatures (a four-element `def`, a `declare`, an `extern`), 0 hold a `case`, an
application whose head is a list, a `the`, a `lam`, or an application of any of the 6 names whose
declared type returns `(type n)`; those 6 are bodiless `declare`s at
`lib/typing/reflect-floor.chiral:21-23` and `:50-52`. `tools/test/samples/` holds 2,264 typed
signatures; 37 hits in 20 files under `e258/` and `e277/` apply a type-level name, and none of the
20 files contains `refine`. `e243/n13_betakind.prog:4`'s type function is the identity on
`(type 0)` and resolves. `E279`'s design census found 1 written refinement with a non-atomic
operand, a direct one `check-ratoms` already refuses (`docs/arcs/parts/checker-core-CK43.md:321-324`).
**0 sites in the tree would be refused at formation.**

**Fixtures of `E278` and `E279` this row moves.** `E278`'s R1 to R8 and A1 to A4
(`E278` SPEC `:545-556`) hold `n-kcase` domains over bound variables, which resolve, and R4's
direct case operand is refused by `check-ratoms` first: none moves. `E279`'s R12 is an
annotation: unmoved. `E279`'s headers `HB` and `HL` bind refined seats over a variable: they resolve
and still compile. Only the `BIND` text moves, under §5 decision 3.

## 3. The delta

1. A test at Pi formation, after the slot infers as a type, that the slot's value over fresh
   binders holds no `n-unresolved` anywhere, including under a nested Pi, a refinement and a data
   argument (f2, f4, f11, R12).
2. The same test on the codomain, which `infer-pi2` never evaluates today (f5, f10).
3. Two judgments and their messages, in `#(unresolved)` form.
4. `jg-refine-opnd-bind`'s wording made true of the one cause left once 1 and 2 hold: an earlier
   argument.
5. A phase asserting both arms, with mutants.

## 4. The shapes

| shape | what it is | cost | what it forbids, what it leaves |
|---|---|---|---|
| A | a top-level test on `dv` in `infer-pi-lin`, domain only | ~6 kernel lines, no new evaluation | refuses f2 and f4. Leaves f11 (a Pi value hides the `unresolved`), f5 and f10. `BIND` stays two-cause, so decision 6's reason survives |
| B | A's test on both slots, top level | A plus one evaluation of the codomain at `c2` | adds f5 and f10. Leaves f11 and a data argument, so `BIND` still cannot name its cause |
| C | a walk on both slots: quote the slot's value at `ctx-len` and refuse when the normal form holds the read-back of `n-unresolved`, skipping a slot whose written term is itself a `t-pi` (its own formation walks it). The skip reads the term, so a Pi reached by reduction (f11) is quoted and walked | ~25 kernel lines: a Term walker over the closed sum beside `ub-at` (`lib/typing/kernel.chiral:1433`), two call sites; one `quote-val` (`:871`) per non-Pi slot, linear in the arrow's length because of the skip | refuses f2, f4, f5, f10, f11. Every formed Pi slot resolves over fresh binders, so a seat's `unresolved` comes only from substituted arguments and `BIND` can name it. Leaves non-Pi type positions: an annotation (f7, already refused at the annotation as `type mismatch`), a def or extern whose whole type is a non-arrow (refused at its body or at every use), and data fields (f6, no route) |
| D | C's walk at every type position through one helper: Pi slots, `infer-ann`, the five loader sites (`lib/module/loader.chiral:395`, `:423`, `:642`, `:687`, `:698`) | C plus six call sites and two more arms or one shared arm | adds f7's message and the non-arrow top-level type. Each added position already refuses at the right place as `type mismatch`, or has no route, so the gain is message text across eight sites |

Prior art: FD-26 pins DML's index objects, kept in a restricted language "so a term outside it never
reaches an index" (`DMLPOPL99:223`, `:228`, quoted at `E279` SPEC `:101-103`), and sort-checks an
index where the type is written. That is shape C's position: the restricted operand language
`E279` enforces at a seat, enforced where the type is formed. Queries over `records/findings.md` at
`9b4e2389`, case-insensitive: `well-formed` 9, `wellformed` 1, `Liquid` 21, none on a refinement
that becomes ill-formed by a type-level reduction. Liquid Types' well-formedness judgment
(Rondon, Kawaguchi and Jhala, PLDI 2008) is the direct precedent and stays unpinned, the research
`E279`'s SPEC already owes (`:107-108`).

## 5. The call

**Shape C.** It is the smallest shape after which the claim "a seat reads `unresolved` only because
of an earlier argument" holds, and that claim is the reason the row exists (`E279` SPEC `:152`).
A and B each leave f11, a call-site refusal whose message blames an argument that does not exist.
D adds message text at positions that already refuse where they are formed or cannot be reached,
which is gold-plating against the build rule (`docs/definitions/working-discipline.md`).

| # | decision | disposition |
|---|---|---|
| 1 | the walk: quote then scan the Term, or a Value walker | RESOLVED: quote then scan. `quote-val` exists and `E278` makes it read `n-unresolved` back as an index below 0 (`E278` SPEC `:46-48`); a Value walker duplicates `quote-val`'s closure instantiation |
| 2 | one arm or two | RESOLVED: two, `jg-pi-dom-unresolved` and `jg-pi-cod-unresolved`, matching `jg-pi-dom` and `jg-pi-cod` (`lib/typing/diag.chiral:442-443`), whose messages are static strings with no slot argument |
| 3 | `jg-refine-opnd-bind`'s wording | RESOLVED: back to the earlier-argument form design §5 question 4 wrote, now true: "a refinement in this seat's type names an earlier argument that is neither a literal nor a variable (bind it with let first)". Decision 6 kept the two-cause wording only because `seat-check` could not tell the causes apart (`E279` SPEC `:152`); after this row the second cause is refused at formation |
| 4 | the messages | RESOLVED: "pi domain reads #(unresolved): a refinement in it has an operand that is neither a literal nor a variable once its type-level application reduces (write the operand in the type as a variable)", and the same with "pi codomain". The mark is `E295`'s form (`docs/arcs/parts/checker-core-CK53.md:284`) |
| 5 | the word `unresolved` | carried open: the author's veto from CK53 §5 (`:247`) applies to these two messages too, and the SPEC pins them by one constant each so a rename is one edit |
| 6 | non-Pi type positions | DEFERRED as a named limit: f7 refuses at its own annotation as `type mismatch`; a non-arrow whole type refuses at its body or use; a data field reaches `unresolved` through a function-typed data parameter (f15) and refuses at every construction as `type mismatch`. A constructor's arguments are checked by `check-con-args` (`lib/typing/kernel.chiral:496`, `:1311`), and `seat-check` sits only in the application arm (`E279` SPEC `:221-231`, `:164`), so no field reaches `BIND` and decision 3 holds over fields. Re-opened by `revisit` if a constructor seat gains `seat-check` |
| 7 | f11, a Pi reached by a type-level beta step | RESOLVED: quote after normalization. The skip tests the slot's written term for `t-pi`, so a slot written as an application is quoted to its normal form and the walk descends through every `t-pi` in it. A skip keyed on the slot's value would pass f11, which is mutant M4 below |
| 8 | a slot whose operand is a binder applied to a binder, `(f y)` with `f` a function-typed binder | RESOLVED: refused at formation (R11). `E279`'s fold reads the neutral spine as `unresolved` over fresh binders, and some calls would supply an `f` that reduces it to a variable. A refined operand is a literal or a binder where the type is written, the restricted index language FD-26 pins for DML |
| 9 | f6 and f12: a data field type cannot name any prim or global | outside this row. The data group is elaborated before any def, in an environment built from `base-senv` (`lib/surface/parse.chiral:505`, prims and globals empty) plus port types and data names (`lib/module/load-batch.chiral:101-109`), and checked against the signature before any def. No doc in `docs/` states that restriction, and the refusal names a defined name as unknown, so it is a loader gap owed a problem row with f12 as its repro. It moves no row here: f15 reaches a field's `unresolved` without a prim or a global |

### Order with `E278` and `E279`

`E278` and `E279` land first, as one build (`E279` SPEC `:45-47`). This row needs `n-unresolved`,
`E278`'s read-back of it, and `E279`'s fold that produces it; at HEAD nothing in a type can read
`unresolved`, so the check would be dead code. Its build follows theirs, and decision 3 edits the
`BIND` constant in `E279`'s Phase 77 front end. `E295` may land before or after: the messages are
written in its `#(unresolved)` form either way, and if it lands after, its sweep of mark spellings
counts these two strings.

### Rows and mutants

One phase, front end in the shape of `E279`'s `tools/test/refine-seat.sh`. R1 to R5, R11 and R12 each read `OK` at `19cab71b`. Each refusal row reads its
message by name.

| row | source | expect |
|---|---|---|
| R1 | f2 | `jg-pi-dom-unresolved` at `need-own`'s signature |
| R2 | f4 | `jg-pi-dom-unresolved`, a first seat |
| R3 | f11 | `jg-pi-dom-unresolved`, a Pi reached by reduction |
| R4 | f5 | `jg-pi-cod-unresolved` |
| R5 | f10 | `jg-pi-cod-unresolved` at the extern |
| R6 | f3 | `jg-refine-opnd-form`, unchanged |
| R7 | `(def k (=> (w y I64) (refine I64 (< y)) I64) (lam (y b) b))` called as `(k 5 3)` | compiles |
| R8 | `tools/test/samples/e243/n13_betakind.prog` | compiles |
| R9 | `E278`'s A3 | compiles |
| R10 | `E279`'s `BIND` row, an earlier argument `(+ u 1)` at a refined seat over `y` | `jg-refine-opnd-bind` in decision 3's wording |
| R11 | `(def g (=> (w f (-> I64 I64)) (w y I64) ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (f y)) I64) (lam (f y b) b))` | `jg-pi-dom-unresolved` |
| R12 | `(def h (=> (w y I64) (List L) I64) (lam (y xs) 0))`, a data argument | `jg-pi-dom-unresolved` |

| mutant | edit | reddens |
|---|---|---|
| M1 | the domain call site in `infer-pi-lin` dropped | R1, R2, R3, R11 |
| M2 | the codomain call site in `infer-pi2` dropped | R4, R5 |
| M3 | a top-level `n-unresolved` test on the value in place of the walk | R3 |
| M4 | the skip keyed on the slot's value being a `v-pi` in place of its term being a `t-pi` | R3 |
| M5 | `jg-refine-opnd-bind`'s constant left at `E279`'s two-cause wording | R10 |
| M6 | the two arms' message constants swapped | R1, R4 |
| M7 | the walk not descending into a type constructor's arguments | R12 |

## 6. The mint packet

- **One element.** The two slot checks share the walker and the claim, and decision 3 is true only
  when both hold, so they constrain each other.
- **Band:** `UNASSIGNED`. [[arcs/checker-core-arc]] holds no reserved block; the number is the next
  free tree-wide (`docs/decisions/decision-lane-split.md:40-48`).
- **Catalog row** (`docs/elements/catalog.md`, the `E279` row's columns):
  `| E<NN> | **A Pi slot reads resolved over its own binders**: infer-pi-lin and infer-pi2 quote a domain or codomain whose term is not itself a Pi and refuse a normal form holding E278's unresolved, as jg-pi-dom-unresolved and jg-pi-cod-unresolved; jg-refine-opnd-bind then names the earlier argument, its one remaining cause | law | DML's index objects sort-checked where the type is written (FD-26, DMLPOPL99:223, :228); Liquid Types' well-formedness owed to research | internal | a Pi whose slot reduced to a non-atomic refinement formed and was refused only at a call, with a message blaming an earlier argument that did not exist: f1, f4 at a first seat, f11 under a nested Pi (checker-core/CK47) | SH |`
- **Ledger row** (`docs/elements/ledger.md`):
  `| E<NN> | kernel | design | A Pi slot reads resolved over its own binders: a Term walk over quote-val's read-back at infer-pi-lin (lib/typing/kernel.chiral:1054) and infer-pi2 (:1062), skipping a slot whose term is a t-pi; two Judg arms (lib/typing/diag.chiral:99-116, messages beside :442-443); jg-refine-opnd-bind reworded. Lands after E278 and E279. Check: R1 to R12 of design §5, f2, f4, f11, a data argument and a binder applied to a binder refused as jg-pi-dom-unresolved, f5 and the extern f10 as jg-pi-cod-unresolved, f3 keeps jg-refine-opnd-form, a refined seat over a variable, n13_betakind and E278's A3 compile, BIND in its earlier-argument wording; mutants M1 to M7 | SH |`
- **Size:** `lib/typing/kernel.chiral` ~25 lines (walker ~18, two call sites); `lib/typing/diag.chiral`
  4 lines; `tools/test/arity.sh` two counts up by two; `E279`'s `tools/test/refine-seat.sh` one
  constant; one new phase, a front end and 12 sources (R1 to R12 of §5), with mutants M1 to M7. Basis: `E279`'s plan for one arm and one phase (`E279` SPEC `:221-245`). The
  quote per slot is unmeasured; the SPEC's step 0 measures compile time and C1 against the
  baseline.
