---
row: lowering-and-emit/LE100
arc: lowering-and-emit
title: the closure sum typed, one binary guarded sum indexed by the arrow's domain and codomain, each arm checked under its constructor's equation
kind: law
origin: new
req: 4
status: audited
updated: 2026-11-23
---

# lowering-and-emit/LE100: the closure sum typed

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22. Reading at HEAD `42d6e4fc`. Probes ran on shredtower through
`tools/contain/remote.sh` at HEAD `aa34c0f4` and `eef3ecd0` (the only `lib/` change
since `42d6e4fc` is the new `lib/prelude/fixed.chiral`, which nothing here cites),
each under `contain.sh` at 3072 MB, peak 237 MB: a census over the compiler's blob,
a prototype checker with 25 rows under seven modes, and three programs from source
compiled by today's compiler. Sources and logs are in
`records/probes/session-5ac3cc62-le100.tar.xz`; no ELF is archived.

## 1. The obligation

- **The row:** a function value lowers to a typed closure. The closure sum `$clo`
  gains an index, its arrow's lowered domain and codomain; each constructor carries
  its own type variables, its result index and its captures at types over those
  variables, so a capture at a variable of generic code is a constructor variable
  absent from the index, typed closure conversion's existential (TALTR:561, :627);
  each `$applyn<n>` is stated polymorphic through `E185`'s channel and each of its
  arms is checked with the constructor's variables abstract under the equation its
  index yields; an arrow type lowers to its closure type, not the word. After this
  row and `E413`, `tt-word` has no producer from a type and no value leaves the word,
  which is the direction at `docs/arcs/lowering-and-emit-arc.md:752-756` and the
  settlement of `E413`'s question 19 (`docs/arcs/parts/lowering-and-emit-LE99.md:410`).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]] as rostered, "Every
  state claim over one of this arc's elements names code that says what the claim
  says": a closure's lowered type says what its upper arrow says, where `tt-word` says
  one word. Its reach is the direction above and requirement 8 (every def that loads
  lowers): nothing typed here may turn a lowering def into a refused one (`E344`'s
  rule, `docs/elements/specs/E344-tfn-census-SPEC.md:198-214`).
- **Goal:** [[goals/self-hosting]], condition 4 (the arc's statement,
  `docs/goals/self-hosting.md:92-107`).

## 2. What the tree holds

- **Bank:** [[banks/erasure]]. Row E is this row's subject: "every closure is one
  word of one program-wide sum", `$clo` built by the closure driver
  (`docs/banks/erasure.md:82`). Row D, a captured type variable becomes no closure
  field (`:81`); row F, the uniform word `tt-word` (`:83`); row G, kept versus erased
  domains at the peel (`:84`). No bank row holds a typed closure sum or a guarded
  constructor; the bank line owed is a row beside E (residue R5).

| what exists | where | rung | reached by |
|---|---|---|---|
| one closure sum for the program and a dispatcher per application arity: families keyed on the domain count alone, the dispatcher's domains and return the word, its effect bits constant | `lib/lowering/upper/closconv.chiral:339-348` (`arrow-key-eq`) | IMPLEMENTED (`E256`) | `collect` |
| a constructor per site and per stored-argument count (`gctor`, `gctor-name`), a dispatcher arm per constructor at arity 1 and an exact arm at arity n only when m = n and t = 0 (`u-in?`), the rest applied one at a time (`u-onebyone`) | `closconv.chiral:1358-1362`, `:1443-1459` (`u-arm`), `:1463-1465`, `:1471-1477` | IMPLEMENTED (`E256`) | `synth-fams` |
| the dispatcher's Core type: `lbl-clo` then n positions of `(c-type 0)`, which lower to nothing, so the stated signature is the only source of its lowering types | `closconv.chiral:1478-1487` (`u-apply-ty`, `u-akey`) | IMPLEMENTED | `u-globs` |
| an arm's binders typed at the site's domains for the rewrite alone, "The binder stays the erased word; only rw reads the type" | `closconv.chiral:1393-1400` (`u-tl`) | IMPLEMENTED (`E395`, ledger `docs/elements/ledger.md:648`) | `u-arm` |
| M from applied arities as well as families; an empty `lbl-clo` and armless `$applyn1..M` when no family is kept | `lib/lowering/upper/closconv-driver.chiral:246-250` (`u-maxho`), `:321-347` | IMPLEMENTED (`E384`, ledger `:637`) | `closconv-sig-x` |
| a type-kinded or q0 capture dropped from the fields (row D) | `closconv.chiral:704-713` (`field-erased?`, `kept-count`); driver `:161-175` (`site-fields->term`) | IMPLEMENTED (`E100`) | `u-ctors` |
| a site keeps its domains and captures, not its own arrow's codomain: `cs-lam inr d ds cap f` | `closconv.chiral:576` (`Csite`), `:715-730` (`reg-lam`) | IMPLEMENTED | `collect` |
| the stated-signature channel: `StatedSig` name, parameter types, return; the dispatcher stated `(nt-data lbl-clo nil)` then `word-ptys n`, returning `nt-word` | driver `:120`, `:140-142`, `:257-260`, `CCOut` `:154` | IMPLEMENTED (`E185`, `E256`) | `peel-def` prefers a stated entry (`lib/lowering/compile-front.chiral:212-233`, `:250`) |
| `lbl-clo` installed as a Core `data-decl` with no parameter, its fields `core->term` of capture types in the site's context | driver `:263-269` (`synth-fams`), `:241-242` (`u-ctors`) | IMPLEMENTED | `datas->n-k` (`compile-front.chiral:371`) |
| an arrow type lowers to the word | `compile-front.chiral:81` | IMPLEMENTED | `term->ntalty` |
| `DCtor`, `NDCtor`: a name and field types, no own variables, no index; `i-con` with no type arguments | `lib/lowering/tal/ssa.chiral:31`, `:52-53`; `lib/lowering/lowspec.chiral:69-70` | IMPLEMENTED | every lowered constructor |
| a case with no expected type takes the word as its result (B4) | `lib/lowering/upper/lower.chiral:358-360`; reached from a `let` value (`:311`, `:396`) and a case scrutinee (`:361`, `:404`) | IMPLEMENTED | `expr-case` |
| the checker's case: the scrutinee's data name recovered, with a word arm; `ck-con` reads no argument list | `lib/lowering/tal/check.chiral:139-145` (word arm `:142`), `:195-207`, `:316` | IMPLEMENTED, off the shipping path (PRB-70) | Phase 141 (`E344`) |
| `E413`: `tt-var`, counts, type arguments at every transfer, the abstract body, the cast into a variable refused, a data parameter's variance from its fields | `docs/arcs/parts/lowering-and-emit-LE99.md:206-237`; catalog `docs/elements/catalog.md:844` | DESIGNED (minted, ledger `design`) | nothing yet |
| `E345`: the preorder with `tt-word` on top, `i-cast` written where a word meets a more specific seat (8,354 casts over the compiler) | `docs/elements/specs/E345-written-casts-SPEC.md:81-92` (K1) | DESIGNED (SPEC `audited`) | nothing yet |
| Phase 25: six rows, R2 and R4 asserting the dispatcher's domains and return are `nt-word`, R3 its leading parameter `(nt-data lbl-clo nil)`, R1 and R5 its presence and empty erased vector, R6 byte identity across the promotion | `tools/test/apply-word.sh:19-32`; `tools/test/run-tests.sh:370` | ENFORCED | the suite |

**The census** (`le100-census.prog`), over `prog/compiler.prog`'s blob (1,172,854 B),
the loaded `Sig` before and after the closure pass at round one:

| measured | count |
|---|---|
| arrows nested in global types; of them mentioning a type binder of the def | 56; 54 |
| arrows in data fields (none mentions a type parameter); in prim types | 108; 0 |
| arrows binding an erased domain (a type or an index); arrows with a kept domain referenced later (dependent) | 0; 0 |
| closure sum constructors; their fields | 104; 101 |
| fields whose type mentions a bound variable (6 of them a bare variable), in constructors | 9, in 5 |
| dispatchers (`#(applyn:1)` to `#(applyn:4)`); calls to one (application nodes 34, 27, 8 by arity 1 to 3, so 17, 9 and 2 calls) | 4; 28 |
| closure constructions in def bodies | 131 |
| B4 sites: a `let` whose value is a case; a case whose scrutinee is a case | 10; 3 |

The two capture sites `E413`'s census found (8 type arguments at a variable the def
does not bind, all in `#(applyn:1)`, callees `mk-node` and `rebalance`) are
`m-insert-new`'s two closures (`lib/prelude/map.chiral:122`, `:126`): each captures
`nk : K`, `nv : V` and a `Map K V`, and its arrow is `Map K V -> Map K V`, so `K` and
`V` sit in the index. Nothing in the compiler was read as an existential; the census
bounds the candidates at 5 constructors.

**From source** (compiled by today's `bin/chirality-bin`):

| program | what | result |
|---|---|---|
| `le100-ex1.prog` | `k-of : forall T. T -> (T -> I64) -> (I64 -> I64)` builds `\u. u + f x`, whose arrow forgets `T`, instantiated at `Str` | exit 7 |
| `le100-ex2.prog` | the same at `Str` and at `I64`, and a partial application of a two-argument def, applied through a higher-order def | exit 38 |
| `le100-ex3.prog` | a closure whose own arrow binds an erased type domain, `(-> (0 T (type 0)) T T)`, applied at two types | loads; `app-id does not lower: body: I64` |

So the existential capture is reachable from source and lowers today at the word; the
rank-2 arrow loads and does not lower today.

**The prototype** (`le100/tal.chiral`, `le100-proto.prog`): `E413`'s model floor
(`records/probes/session-5ac3cc62-le99.tar.xz`) with a constructor carrying its own
variable count, a result index and fields over its own variables (ordinary data the
case whose index is its own variables), `li-con` carrying the constructor's type
arguments, an arm binding the constructor's variables fresh at the scope's next
numbers and checking its body under the one first-order unifier of the index with the
scrutinee's arguments, a dead arm refused, a parameter some index fixes invariant, and
no cast whose source is the word. `lt-rng` stands in for `E346`'s `tt-rng`. Each mode
switches one rule off; M6 is the dispatcher as `E185` states it today (both equations
dropped, the word's downward cast admitted).

| row | what it is | base | flips under |
|---|---|---|---|
| `ap1` | `$applyn1 : forall a b. Clo a b -> a -> b`, eight arms: a capture used with the argument, a `Str` domain, a two-argument closure building its partial, the partial, the capture at an existential variable applied through `ap1` at it, a universal in the index building `lcons` at it (`mk-node`'s case), a byte domain, a `Str` capture | accept | M6 refuse |
| `ap2` | `$applyn2 : forall a1 a2 b. Clo a1 (Clo a2 b) -> a1 -> a2 -> b`, the exact arm and the one-at-a-time default | accept | M1, M6 refuse |
| `mk-ex`, `twice`, `mk-cons`, `use`, `use-cons`, `use-byte` | generic code building closures (the existential at `t`) and applying them at its own variable; callers at ground types | accept | none |
| `wrong-ret` | `kS`'s arm returns its `Str` capture where the index's codomain is `I64` | refuse, return | **M1** (the codomain's equation dropped), M6 |
| `wrong-dom` | `kLen`'s arm casts its `Str` argument to an integer | refuse, cast | M6 |
| `tag-swap` | `kInc`'s arm is `kLen`'s body | refuse, argument | none |
| `ex-escape`, `ex-arith` | the existential capture returned as the result; used as a prim operand | refuse | M3 (arm variables flexible); `ex-escape` also M1, M6 |
| `ex-cast`, `ex-inst` | the existential capture cast to an integer; its closure applied at the dispatcher's `a` instead of its own variable | refuse | none |
| `dead-arm` | an exact arm in `ap2` for a one-argument closure | refuse, dead | M5 |
| `non-exh` | `ap1` missing a live constructor's arm, no default | refuse | none |
| `con-bad-index`, `con-bad-carg`, `con-unbound` | a construction whose index does not give its annotation; type arguments against the fields; a type argument the function does not bind | refuse | none |
| `call-bad-inst` | `ap1` instantiated at `Str` with an integer | refuse | none |
| `clo-widen` | a byte-domain closure passed where any integer is accepted, then 300 | refuse, argument | **M4** (an index-fixed parameter covariant, `E413`'s field rule alone) |
| `clo-word` | an integer closure passed at `Clo word I64`, then a string | refuse, argument | **M4** |
| `idw`, `peek-arith` | `E413`'s question 19: a variable's register through a word seat, cast back to an integer | accept, refuse (no value leaves the word) | **M2** (the word's downward cast), M6 |

Every mode flips the rows naming its rule. M1 also refuses `ap2`, whose exact arm reads
`a2` from the dropped position, and M6 refuses `ap1`, whose arms read their argument
with no cast. Under M6, today's typing, four forgeries are admitted (`wrong-ret`, `wrong-dom`, `ex-escape`, `peek-arith`).

**Prior art.** FD-256 (`records/findings.md:7045`) pins the route: the existential
route has no dispatcher (TYPEDCLOS:10, TALTR:561, :627); the defunctionalized route
types one sum `Arrow t1 t2` (POLYDEFUNC:185-187) whose constructor is a closed scheme
over the free type variables of its abstraction (POLYDEFUNC:491, :493), each arm
checked with them abstract (POLYDEFUNC:410) under the index equation (POLYDEFUNC:225,
:412), a dead arm one whose equation is inconsistent (POLYDEFUNC:1177-1178); GRDT03
gives the guarded constructor, a variable absent from its index as an existential
(GRDT03:309), and a complete constraint procedure (GRDT03:1657); no typed assembly
language pinned has type-guarded sums (FD-256 §6). FD-18 (`:182`) holds the two
routes and the failure of the per-arrow split at a non-ground arrow (POLYDEFUNC:174-176).
FD-233 (`:6669`) holds explicit type arguments at a transfer, which construction
reuses. FD-232 (`:6650`) holds the variance meet rule (RUSTREFSUBTY:70) question 9
applies. Queries run this stage over `records/findings.md` and `.planning/sources/`:
"GADT", "guarded" (FD-18, FD-256), "Scherer", "GADTs meet subtyping", "upward closed"
(none). **Owed research:** the published treatment of variance at a GADT's indexed
parameter (Scherer and Rémy, "GADTs meet subtyping", ESOP 2013; OCaml's variance check
for GADT parameters) is unpinned; question 9 rests on FD-232's pinned rule and the
measurement, and the pin would cite the precedent (residue R6).

## 3. The delta

1. **The form.** `DCtor` and `NDCtor` gain the constructor's own variable count and
   its result index; `i-con` gains the constructor's type arguments. `E413` gives
   `DData` its arity and inverts `E345`'s K2; nothing gives a constructor variables of
   its own or an index other than the declaration's parameters.
2. **The scheme, stated.** The closure pass knows each site's context only inside
   `collect` (`reg-lam`, `closconv.chiral:715-730`), keeps no codomain for a literal
   site, and installs field types as Terms in the site's context, which name the
   enclosing def's binders and so mean nothing in a declaration. It must state each
   constructor's scheme closed over its own variables, and the dispatcher's
   polymorphic signature, through `E185`'s channel.
3. **The lowering.** An arrow type lowers to `Clo` of its lowered domain and codomain
   (`compile-front.chiral:81`); a construction writes its type arguments; an arm's
   binders take the scheme's field types and the dispatcher's own variables refined by
   the arm's matching; B4's word becomes the join of the arms' types (13 sites in the
   compiler), since after this row no cast leaves the word; a construction with no
   expected type writes a present argument list (question 17), since no cast leaves an
   absent one either.
4. **The check.** Per arm: fresh rigid variables, one first-order unification, the
   body under the unifier; a dead arm refused; coverage over the live constructors; a
   parameter some index fixes invariant; a cast whose source holds `tt-word` or an absent
   argument list, at any depth, where its target holds anything else, refused.
5. **What the census and prototype add that §10 did not state.** One binary sum
   indexed by domain and codomain, curried, is the only index the one-sum
   representation admits (§4). `E413`'s variance rule makes `Clo`'s parameters
   covariant, since they reach no field, and that is a forgery (`clo-widen`,
   `clo-word`). Refusing the word's downward cast refuses B4's 13 sites unless B4 is
   typed. The rank-2 arrow loads and does not lower today and has no row.

**Verdict:** a real delta. Every part of the typed sum is unbuilt; the sum, its
dispatchers and the stated channel it rides are built (`E256`, `E384`, `E395`, `E185`).

## 4. The shapes

### Shape A: one binary guarded sum, curried (POLYDEFUNC's `Arrow`)
- **Form:** `Clo a b`, arity 2. An arrow `A1 -> A2 -> B` lowers to
  `Clo A1 (Clo A2 B)`. A constructor `(dctor cn nex idx ftys)`: `nex` own variables,
  `idx` the remaining arrow's index over them, `ftys` its captures and stored
  arguments over them. `$applyn<n>` is stated with `n + 1` variables,
  `Clo v0 (Clo v1 … (Clo v(n-1) vn)) -> v0 … -> vn`. A partial constructor's index is
  the arrow after its stored arguments, so `$applyn1`'s arm building `(s, t + 1)` and
  `u-onebyone`'s default type as they stand.
- **Costs:** a count and an index per constructor (104 in the compiler), a type
  argument list per construction (131) and `n + 1` per dispatcher call (28); one
  unification per arm (FD-256: a fresh instantiation and one unification of two index
  vectors); about 110 lines of rule in the prototype over `E413`'s. No byte: `erase`
  drops every index and type argument.
- **Forbids:** an arm checked under the wrong constructor's equation (`tag-swap`,
  `wrong-ret`, `wrong-dom`), an existential capture leaving its arm (`ex-*`), a dead
  arm, a construction against its scheme, a closure met at a wider index.

### Shape B: one sum per dispatcher arity, n-ary index
- **Form:** FD-256's reading (1) as worded: `Clo_n a1 … an b` per arity.
- **Costs:** a closure applied at two arities must sit in two sums. The tree holds one
  sum for the program with partial constructors and a one-at-a-time default
  (`closconv.chiral:339-344`, `:1463-1477`), so an arrow `A1 -> A2 -> B` would have no
  one lowered type and every partial application would convert between sums.
- **Forbids:** `E256`'s representation. **The tree settles against it.**

### Shape C: existential packing (TAL, Minamide, Morrisett and Harper)
- **Form:** a closure is `exists env. (code, env)`; application unpacks and calls the
  code pointer (TALTR:561, :627).
- **Costs:** no dispatcher, so every closure application becomes an indirect call and
  every program's code moves; a code-pointer type in `TalTy`; the defunctionalized
  route the tree is on is abandoned (FD-18).
- **Forbids:** the whole-program dispatcher `E256`, `E384` and `E395` built.

### Shape D: one sum per ground arrow (route one's published criterion)
- **Form:** a sum and a dispatcher per distinct arrow type.
- **Costs:** fails at a non-ground arrow (POLYDEFUNC:174-176): 54 of the 56 arrows
  nested in global types mention a type variable.
- **Forbids:** closures in generic code.

### Inside Shape A
- **Where the scheme is computed.** A1, the closure pass computes it at registration,
  where the site's context is in hand, and states it; A2, the front recomputes it from
  the installed `data-decl`. The tree settles A1: the installed fields are Terms in
  the site's context with no record of which indices are type binders, and
  `compile-front` imports the driver, not the reverse (`compile-front.chiral:21`).
- **The arm's unifier.** The checker runs general first-order unification, since it
  accepts any program; the lowering needs only a matching, since a dispatcher's
  scrutinee is `n + 1` distinct variables (the stated signature), so each `vi` takes
  the index's component and an arm with too few `Clo` levels is the dead one `u-in?`
  never emits.

## 5. The call

- **Chosen:** Shape A, with A1 and the split unifier. A is FD-256's route and the only
  index the tree's one sum admits; B is settled against by `E256`; C moves every
  program's code and leaves the route; D fails on 54 of 56 measured arrows.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One sum or one per arity | RESOLVED | One, Shape A: `closconv.chiral:339-344`, "One closure sum serves the program and a dispatcher serves each application arity". |
| 2 | The index of an arrow | RESOLVED | `Clo dom cod`, binary and curried over every domain, POLYDEFUNC:185-187. An erased domain of index sort keeps its level at the placeholder `compile-front.chiral:96` writes, so `$applyn<n>`'s count is unchanged and `E363`'s ghost replaces it there; the census finds none in the compiler. The effect bit stays out of the index: the dispatcher's are constant (`closconv.chiral:339-344`) and `TalTy` carries none. |
| 3 | A constructor's scheme | RESOLVED | Its variables are the type binders of the site's context free in its captures, stored arguments or index, numbered outermost first as `E413` numbers a def's (LE99 question 2); a variable absent from the index is existential (POLYDEFUNC:491, :493; GRDT03:309). Type-kinded captures stay out of the fields (row D, `E100`). |
| 4 | Construction | RESOLVED | `i-con` carries the constructor's type arguments; the checker requires the index under them to equal the annotation's arguments and meets the fields under them (FD-256 reading (3); `E413`'s K2 inversion). For ordinary data the lowering writes the annotation's arguments. |
| 5 | The arm | RESOLVED | The constructor's variables fresh at the scope's next numbers, rigid; one unification of its renamed index with the scrutinee's arguments, first order with the occurs check (an equation `a = Lst a` is no unifier, so the arm is dead: audit row `occurs`); registers, fields, the arm's code and its expected results under the unifier (POLYDEFUNC:410, :412; GRDT03:1657). The unifier may bind the function's own variables (`a = Str` in `kLen`'s arm) and holds inside the arm alone: it is applied to the arm's registers and code and to nothing after the case, and the fresh variables leave scope with the arm. |
| 6 | A dead arm | RESOLVED | Refused (FD-256 reading (4), POLYDEFUNC:1177-1178). The enumeration emits none: at n > 1 `u-in?` admits only m = n, t = 0 (`closconv.chiral:1463-1465`). M5 admits `dead-arm`. |
| 7 | Coverage | RESOLVED | Every constructor whose equation unifies has an arm, or the case has a default (`u-onebyone`'s). |
| 8 | An existential leaving its arm | RESOLVED | A rigid variable meets itself alone (`E413` question 5), and the arm's expected results range over the dispatcher's variables under the unifier, so a value at an existential cannot be returned, used as a prim operand or cast (`ex-escape`, `ex-arith`, `ex-cast`; M3), returned at the function's own variable (`ex-as-univ`), or applied across two packages opened together, whose variables are numbered apart (`ex-cross`). Rigid is a statement about the relation: a nested arm's equation may bind the variable inside that nested arm, as GADT refinement does (`ex-refine-ok`: a capture at `e` is an integer in the arm where its own function is `kEx`, whose index fixes `e`). Through a word position at depth, or an absent list, the capture left its arm under the top-level sink alone (`ex-deep`); question 16 closes it. |
| 9 | Variance at a parameter some index fixes | RESOLVED | Invariant. An arm reads its equation `a = T` both ways, a value at `a` used at `T` and the reverse, so the parameter occurs at both polarities and is invariant by FD-232's meet rule (RUSTREFSUBTY:70). `E413`'s rule (variance from the fields, LE99 question 8) stands for every other parameter; alone it makes `Clo` covariant, and M4 admits `clo-widen` and `clo-word`. The precedent's pin is owed (§2, R6). |
| 10 | A closure at a refined codomain met at a plain one | DEFERRED(`E363`) | No refinement is lowered before `E363`; its translation decides whether a refined arrow meets a seat by writing the seat's index, under question 9's invariance. It inherits one constraint from questions 6 and 7: a dead arm is unreachable and coverage holds only because a closure's index is its construction's, so no rewriting may move a closure to an index at which its constructor's equation fails (audit row `dead-cover-forge`: a closure that reaches a case at such an index finds no arm). |
| 11 | The dispatcher's statement | RESOLVED | `StatedSig` gains a type-parameter count; `$applyn<n>` is stated as in Shape A; `word-ptys` (driver `:140-142`) goes. §10: "`LE100` states the dispatcher's typed signature through it" (`docs/decisions/decision-tal-word-top.md:427-439`). |
| 12 | The arrow's lowering | RESOLVED | `term->ntalty`'s arrow arm writes `nt-data lbl-clo` over the lowered domain and codomain (§10 `:460-463`, "an arrow type lowered to its closure type instead of the word"). |
| 13 | `E413`'s question 12: 8 type arguments naming a variable the def does not bind | RESOLVED | Written as the arm's fresh variables; the prototype's `kCons` arm is the case, and `kEx`'s the existential one. |
| 14 | `E413`'s question 13: polymorphic defs calling a dispatcher (17 at most) | RESOLVED | They instantiate `$applyn<n>` at their own variables (`twice`); one promotion series with `E413` (§5 build order). |
| 15 | `E413`'s question 15: a type argument at a local head | RESOLVED | A local head's application is a dispatcher call, instantiated at the head's lowered arrow components. |
| 16 | `E413`'s question 19, `peek-arith` | RESOLVED | No `i-cast` whose source holds `tt-word` at a position where its target holds anything else, at the top or at any depth inside a data argument list, and none whose source holds an absent argument list where its target holds a present one with a position other than the word: the word is a sink, and the absent list is the word at each of its positions (`E413` reads it so at an invariant parameter, `docs/arcs/parts/lowering-and-emit-LE99.md:223`). `E345`'s relation compares argument lists pointwise with the word on top and the absent list above any present one (`docs/elements/specs/E345-written-casts-SPEC.md:218-224`), so a top-level sink alone lets a `Str`, an existential capture or a byte-domain closure ride a word position or an absent list down to an integer list or an integer-domain closure (audit rows `deep-word-str`, `ex-deep`, `clo-deep-word`, `ap-word-cons`, `dead-cover-forge`, `absent-forge`, `absent-clo`; §7). The settlement (`docs/arcs/parts/lowering-and-emit-LE99.md:410`) gives `LE100` the row; M2 admits it. |
| 17 | B4, a case with no expected type at the word, and every construction with none | RESOLVED | The case's result is the join of its arms' types, and it never rests at an absent list, since question 16 lets no value leave one. The arms whose tail is not a construction of a declaration with parameters lower first; the kernel gave every arm one upper type, which the lowering maps to one lowered type, so before `E363` these agree, and a case whose arms have no join is refused and reported by `E344`'s census. The arms that are such a construction then lower with that join as their expected type, so `expr-con` writes its arguments and `ck-con` checks the fields under them (`E413`'s K2 inversion). The audit's census over the compiler: of the 13 sites, 7 have no such arm, 6 have one beside other arms (`ncore-blame`, `parse-let`, `term->ncore`, `term->ntalty-targs`, `why-targs`), none has every arm one. A construction with no expected type elsewhere (a `let` value, `lower.chiral:306`; one in the compiler, `x-caln`'s `List.cons`) solves its constructor's variables from its field arguments' types by question 5's unifier, and a folded nullary constructor the optimizer re-materializes (`optimize.chiral:254`) takes the type of the register it stands for. A constructor variable no field fixes in a construction with no expected type has no list: none in the compiler, residue R8. Forced by question 16 with `E344`'s rule: 13 sites in the compiler would otherwise be refused (audit row `b4-join-use`). |
| 18 | `tt-word`'s producers left | RESOLVED | Counted over `lib/lowering` by the audit. Gone with this row: the arrow (`compile-front.chiral:81`), the dispatcher's statement (driver `:142`, `:260`) and B4 (`lower.chiral:360`); with `E413`: the type variable (`compile-front.chiral:80`). Left: the erased binder's placeholder (`lower.chiral:454-466`), the index placeholder (`compile-front.chiral:96`, `:279`), `ttype`'s erased variable (`lower.chiral:49`), read only by the eligibility test `types-lower?` (`:77`, `:79`) and typing no register, and the 64-bit slot write's seat (`check.chiral:236`, read at `:275`), a `Buf` slot's until `E413` types it by the carrier's element and a `Bbuf` length word's after. None is a value's type, and none is cast; `compile-back.chiral:29` translates `nt-word` and produces nothing of its own. "`tt-word` has no producer from a type" holds. |
| 19 | A closure whose arrow binds an erased type domain (rank 2) | DEFERRED(`lowering-and-emit/LE101`) | Zero in the compiler; from source it loads and does not lower today (`le100-ex3`), so this row moves no def. Its index needs a quantified type, a fork of its own. |
| 20 | `E384`'s empty sum and armless `$applyn1` | RESOLVED | A case over a sum with no live constructor covers vacuously; nothing changes. |
| 21 | Phase 25 | RESOLVED | Re-aimed: R2 each domain the dispatcher's own variable, R3 the leading parameter the `Clo` chain over them, R4 the return its last variable, R5 unchanged, R6 re-based by `E345` K6's rule. |

No NEEDS-AUTHOR. `status: audited` (§7).

### What of `E384` and `E395` changes

- **Stays:** `arrow-key-eq` and the families (`closconv.chiral:339-348`); `u-arm`,
  `u-in?`, `u-onebyone` and `u-apply-body` at the Core level; `u-tl`'s rewrite context
  (`E395`); `u-maxho` and the empty sum (`E384`); `field-erased?`; the Core
  `data-decl lbl-clo` the upper level keeps.
- **Changes:** `Csite`'s literal site keeps its own arrow, and `reg-lam` records the
  site's type binders from its context; the driver states each constructor's scheme
  (its count, index and fields, remapped onto its own binders by `remap`,
  `closconv.chiral:188`) and the dispatcher's count and `Clo` chain, and drops
  `word-ptys`; `u-tl`'s comment "The binder stays the erased word" is superseded,
  since the lowering types an arm's binders from the scheme.

### Build order with `E413`, `E345` and `E346`

1. **`E345` steps 2 and 3**: `i-cast` and the preorder, without which `E413` and this
   row hold nothing (`docs/arcs/parts/lowering-and-emit-LE99.md:239-261`).
2. **One promotion series, `E413` and `LE100`**: `E413`'s front transport first (no
   byte, no `tt-var` in a `TFn`); then, landing together, `E413`'s variables in
   `TFn`, this row's constructor form and stated schemes, the dispatcher's
   statement, the arrow's lowering, the arm check, question 9's invariance, the word
   sink at every depth and question 17's present lists; promoted once, Phase 141 green
   with its residue unchanged and no cast written whose source holds the word or an
   absent list.
3. **After `E346` commit 2a**: this row's `clo-widen` gate row (it needs `tt-rng`);
   `clo-word` holds question 9 before it. `E413`'s refined rows wait on commit 2a and on
   `E363` (`docs/arcs/parts/lowering-and-emit-LE99.md:255-261`), and `E363` on `E346`'s
   steps 1 to 3 (`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md:142-148`),
   so `E363` follows commit 2a and does not land with it.

### The position sweep

Not applicable. The row adds no operation that builds, formats, parses, frees,
indexes or crosses ([[banks/attack-position]]); it changes the types an existing
construction, case and call are checked at.

## 6. The mint packet

- **Elements:** one. The scheme form, its statement by the closure pass, the arrow's
  lowering and the arm check constrain each other: a stated scheme no arm is checked
  under is the stand-in the direction refuses, and an arm check with no scheme refuses
  every dispatcher. B4's join, the present lists and the word sink belong here because
  question 16 refuses B4's sites and the absent lists without them.
- **Band:** `UNASSIGNED`; the arc holds no reserved block
  (`docs/decisions/decision-lane-split.md`).
- **Catalog row:**
  `| E<NN> | **The closure sum typed**: Clo a b, one binary guarded sum indexed by its arrow's lowered domain and codomain, curried, an arrow type lowering to it; DCtor and NDCtor carry a constructor's own variable count and result index, its captures and stored arguments over its own variables, a variable absent from the index existential; the closure pass states each constructor's scheme from its site's context and each $applyn<n> as forall v0..vn. Clo v0 (… (Clo v(n-1) vn)) -> v0 … -> vn through E185's channel; i-con carries the constructor's type arguments, its index under them the annotation's; each case arm binds its constructor's variables fresh and rigid, unifies its index with the scrutinee's arguments once, first order with the occurs check, and is checked under the unifier, which holds inside the arm alone; a dead arm refused, coverage over the live constructors; a parameter some index fixes invariant; no i-cast out of tt-word or an absent argument list, at the top or at any depth; a case with no expected type takes its arms' join, its construction arms lowered at the others' join, and a construction with no expected type solves its variables from its fields; erase drops every index and type argument | law | POLYDEFUNC's Arrow and its case rule, GRDT03's guarded constructors, TAL's closure existential (POLYDEFUNC, GRDT03, TALTR); FD-256, FD-18, FD-233, FD-232 | PAPER | decision-tal-word-top §10 and records/author-calls.md:812: a function value lowers to a typed closure and tt-word has no producer from a type; E413's question 19 settled here. Designed by lowering-and-emit/LE100 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | The closure sum typed: the constructor form in ssa.chiral and lowspec.chiral; the site's arrow and type binders in closconv.chiral; the stated schemes and the dispatcher's statement in closconv-driver.chiral; the arrow's lowering and constructions in compile-front.chiral and compile-back.chiral; arm binders, construction type arguments, B4's join and present lists for constructions with no expected type in lower.chiral; the arm check, dead arm, invariance and word sink at every depth in check.chiral; the arms in erase.chiral, optimize.chiral and eval.chiral, and optimize.chiral's re-materialized constructor at its register's type. Check: a phase porting lowering-and-emit/LE100 §2's 25 rows and §7's 17 audit rows with M1 to M5 as real mutants, Phase 25 re-aimed, Phase 141 green with nothing added to its residue, no cast written whose source holds the word or an absent list, C1 == C2. Blocking condition: E345 steps 2 and 3 built; one promotion series with E413; clo-widen after E346 commit 2a | lowering-and-emit/LE100, LE99, E413, E345, E346, E363, E384, E395, E185 | SH |`
- **The gate**, a phase of its own numbered at SPEC: the 25 rows and §7's 17 audit rows
  rebuilt over `lib/lowering/tal/check.chiral` as a native judge under `N10`'s protocol
  (`records/author-calls.md:546`; `prog/gate-registration.chiral:850-852` refuses a new
  shell entry), M1 to M5 as real mutants each flipping the rows §2 and §7 name, M2 the
  word sink at every depth and the absent list; a front row
  that peels `le100-ex1` and `le100-ex2` and prints `lbl-clo`'s constructors with their
  counts and indices and each `$applyn<n>`'s statement; Phase 25 re-aimed; Phase 141
  green with its residue unchanged; a count of the casts the producer writes whose source
  holds the word or an absent list, 0 over the compiler; the image `C1 == C2`. Bytes move where `E345`'s
  cast slots move (B4's 13 sites stop casting), re-taken as `E345` K6 does.
- **Size:** `lib/` about 425 lines over 11 files, from the prototype (about 110 lines
  of rule over `E413`'s model: the unifier, the arm, the dead arm, coverage, the
  indexed variance, the construction) and the census's sites: `ssa` 6, `lowspec` 4,
  `closconv` 45 (`Csite`, `reg-lam`, a `cs-g` site's binders), `closconv-driver` 70
  (the scheme channel, `remap` onto own binders, the statement), `compile-front` 50
  (the arrow arm, the scheme read for `lbl-clo`, construction arguments),
  `compile-back` 10, `lower` 105 (`expr-con`, arm binder types, the matching, B4's
  join with its construction arms lowered second, a construction's variables solved
  from its fields), `check` 120 (the sink at every depth 10 over the prototype's),
  `erase`, `optimize`, `eval` 10, `optimize`'s re-materialized constructor 5. Fixtures writing `i-con` about 20
  edits over 6 files (`grep -c '(i-con '`: `prog/e265-transparent.prog` 6,
  `prog/e383-porttype-carrier.prog` 1, `tools/test/tal-check.sh` 9,
  `tools/test/region-buffer.sh` 1, `M23.new` 1, `M23.old` 1), and
  `prog/e185-apply-word.prog`, `prog/e256-closure-dispatch.prog` and
  `prog/e186-capture-fields.prog`, which print `nt-word`. The gate about 520 lines.
- **Related:** [[decisions/decision-tal-word-top]], [[banks/erasure]],
  [[arcs/parts/lowering-and-emit-LE99]], `E413`, `E345`, `E346`, `E363`, `E384`,
  `E395`, `E185`, `E256`, `E344`.

### Residue for the session holding the queue

- **R1, `LE100`'s blocking condition** reads "`LE99` minted", which `E413` meets.
  Measured here: `E345` steps 2 and 3 built, and one promotion series with `E413`;
  `clo-widen` after `E346` commit 2a.
- **R2, a roster row in this arc**: a closure whose arrow binds an erased type
  domain lowers (question 19). `le100-ex3.prog` loads and fails
  `app-id does not lower: body: I64`; its index needs a quantified closure type.
  Requirement 8; this row's question 19 defers to it. ⚑ *2026-11-23, DESIGN audit:
  opened as `lowering-and-emit/LE101`.*
- **R3, `E413`** gains question 9's rule at an index-fixed parameter beside its field
  rule (LE99 question 8); its SPEC carries it or cites this row.
- **R4, B4** (`lower.chiral:358-360`) is taken by this row (question 17); no other row
  names it.
- **R5, bank line owed**: `docs/banks/erasure.md` row E (`:82`) gains the typed index
  and the constructor scheme; row F (`:83`) loses the arrow as a producer.
- **R6, owed research**: Scherer and Rémy, "GADTs meet subtyping" (ESOP 2013), and
  OCaml's variance check for GADT parameters, for question 9's precedent.
- **R8, a roster row owed in this arc** (DESIGN audit, 2026-11-23): a construction
  with no expected type whose constructor holds a variable no field fixes (a `let`
  whose value is `nil` or `none`) has no present list once question 16 refuses a cast
  out of an absent one. None in the compiler (question 17's census); from source it
  would be refused, so requirement 8 owes it a lowering. `E413`'s SPEC may take it
  instead, where `expr-con` writes the arguments it knows.
- **R9, `E413`'s SPEC** reads question 16's sink at depth beside its own cast rule at
  depth (LE99 question 6), and question 17's present lists beside its K2 inversion:
  the producers of `i-con` at `lower.chiral:306`, `:355` and `optimize.chiral:254`.
- **R7, a kernel observation, not minimized**: in the prototype a `let` whose value was
  `(case (<i fl ntv) (true fl) (false ntv))` failed `load: cannot prove refinement`,
  and the same value through a helper loaded. For checker-core, if it reproduces.

## 7. Design audit, 2026-11-23

**Verdict: PASS**, fourteen FIXes, no FLAG. The flip, `pack.py lowering-and-emit/LE100 --mint`,
writes the arc's roster row, which this audit's dispatch left to the session holding the
queue; it is the next step. Probes ran on shredtower through `tools/contain/remote.sh` at
HEAD `a936b8d1` and `52e59a1f`, under `contain.sh` at 3072 MB, peak 239 MB. Sources and logs
are in `records/probes/session-5ac3cc62-le100-audit.tar.xz`; no ELF is archived.

**Adversarial rows.** Seventeen rows over the prototype's checker beside its own 25, each an
attempt to apply a closure at a type it was not built at or to carry a captured value's
type out of its arm. "Design" is §5 as it stood, with `E345`'s absent list added to the
prototype for the B rows (it had none: an absent list met no present one); "audit" adds
FIX 1. The design's 25 rows keep every verdict in every mode under both.

| row | the attempt | design | audit | flips under |
|---|---|---|---|---|
| `deep-word-str` | a `Str` consed into a list at the word, the list cast to `Lst I64`, its head added | **accept** | refuse, cast | M2 |
| `ex-deep` | `kEx`'s capture at its existential consed at the word, cast to `Lst I64`, added to the argument | **accept** | refuse, cast | M2 |
| `clo-deep-word` | a byte-domain closure consed at the word, cast to a list of integer-domain closures, applied at 300 | **accept** | refuse, cast | M2 |
| `ap-word-cons` | `kCons` built at the word, applied to a `Str`, its result cast to `Lst I64` | **accept** | refuse, cast | M2 |
| `dead-cover-forge` | an integer closure cast through the word to `Clo [0,255] I64`, cased with `kByte`'s arm alone: every other equation dead, coverage vacuous, so `kInc` would find no arm | **accept** | refuse, cast | M2 |
| `absent-forge` | an integer list through an absent-list seat, cast to `Lst Str`, its head returned | **accept** | refuse, cast | M2 |
| `absent-clo` | byte-domain closures through an absent-list seat, cast to integer-domain closures, applied at 300 | **accept** | refuse, cast | M2 |
| `b4-join-use` | an integer list at an absent list (question 17's join as it stood) cast back to `Lst I64`: no forgery, the site question 17 now keeps off the absent list | accept | refuse, cast | M2 |
| `ex-cross` | two `kEx` packages opened together, one's function applied to the other's capture | refuse | refuse | M3 |
| `ex-as-univ` | the capture returned at the function's own variable | refuse | refuse | M3 |
| `ex-word-cast` | the capture through a word seat, cast to an integer at the top | refuse | refuse | M2 |
| `con-word-pack` | `kEx` built at the word over a `Str` and a `Str`-domain closure | refuse | refuse | M4 |
| `absent-clo-direct` | a byte-domain closure at `Clo`'s absent list | refuse | refuse | M4 |
| `ap-wrong-cod` | a `Str` closure applied at a `Str` codomain | refuse | refuse | none |
| `occurs` | `kCons`'s index `(k, Lst k)` against `Clo a a`: no unifier, a dead arm | refuse | refuse | M1, M5, M6 |
| `occurs-ok`, `ex-refine-ok` | controls: a reachable arm binding the function's variable through `Lst`; an existential refined by a nested case on its own function | accept | accept | none |

Under the design's rules seven attempts forged a fact. Every one rides a word position
inside an argument list or an absent list, where `E345`'s relation compares pointwise with
the word on top. Under the audit's rules every attempt is refused.

**The census, extended** (`le100a-census.prog`, over `prog/compiler.prog` after the closure
pass at round one): the 13 sites reproduce (10 and 3); 7 have no arm that is a construction
of a declaration with parameters, 6 have one beside other arms, none has every arm one;
one `let` value is such a construction (`x-caln`'s `List.cons`).

**Soundness, as asked.** The arm's unifier has the occurs check (`occurs`), binds the
function's own variables inside the arm alone, never sees an existential (absent from the
index by definition) except through a nested arm's equation, which is sound refinement
(`ex-refine-ok`). Dead-arm refusal refuses no reachable arm: a construction's index is its
annotation's exactly (question 4), question 9 keeps it under every meet, and FIX 1 under
every cast, so a reachable scrutinee's arguments are an instance of its constructor's
index, and first-order unification finds a unifier whenever one exists. Without FIX 1 that
chain broke (`dead-cover-forge`). The closure-widening forgery is refused by question 9 at
a seat and by FIX 1 through a word position or an absent list (`clo-deep-word`,
`absent-clo`). B4's join: see FIX 2.

**FIXes.**

1. **The word sink at every depth, questions 16 and 8, §3, packet.** No cast whose source
   holds the word, or an absent list, at a position where its target holds anything else.
   The top-level rule alone admitted seven forgeries (above). FD-17 holds why a cast here
   must be refused rather than trusted: the published downcasts that retype statically are
   checked at run time (`records/findings.md:170`), and `E345`'s cast erases to a move.
2. **B4's join, question 17.** It no longer rests at an absent list: FIX 1 refuses the cast
   out of one, so the old text refused the 6 sites with a construction arm. Construction
   arms lower at the other arms' join; a `let` value construction solves its variables from
   its fields; the optimizer's re-materialized constructor takes its register's type. When
   arms disagree there is no join and the def is refused into `E344`'s census, which before
   `E363` cannot happen, since every arm lowers from one upper type.
3. **R8 and R9 added**: the construction whose variable no field fixes (none in the
   compiler), and what `E413`'s SPEC reads from FIXes 1 and 2.
4. **Question 5**: the occurs check named; the unifier's scope stated.
5. **Question 8**: what rigid means beside a nested refinement; `ex-cross`, `ex-as-univ`,
   `ex-deep`.
6. **Question 10**: the constraint `E363` inherits from the dead-arm argument.
7. **Question 18**: counted over `lib/lowering`. `ttype`'s erased variable
   (`lower.chiral:49`) was missing; `check.chiral:236` is the 64-bit slot write's seat, a
   `Buf` slot's as well as a `Bbuf` length word's.
8. **Question 19**: `DEFERRED(lowering-and-emit/LE101)`, the row since opened; R2 notes it.
9. **The build order, step 3**: `E363` waits on `E346`'s steps 1 to 3
   (`E363` SPEC `:142-148`), so it follows commit 2a and does not land with it; `clo-widen`
   needs commit 2a alone. Steps 1 and 2 agree with `E345`'s SPEC (steps 2 and 3, `:212`,
   `:273`) and `LE99`'s order (`:255-261`).
10. **§2, M6**: four forgeries under today's typing, not five (`wrong-ret`, `wrong-dom`,
    `ex-escape`, `peek-arith`).
11. **§2, `StatedSig`**: driver `:120`, not `:119`.
12. **§4, the import boundary**: `compile-front.chiral:21` imports the driver; `:11-13`
    names the parse import.
13. **Question 12**: §10's arrow lowering is at `:460-463`, not `:441-452`.
14. **§2, Phase 25**: six rows of which two assert `nt-word`, at `apply-word.sh:19-32`.

**Charter.** 1: every other §2 `file:line` opened at HEAD reads as cited. 2: no phantom; no
bank row holds a typed closure sum, a guarded constructor or a cast sink at depth. 3: the
four shapes are distinct, B, C and D each settled against by a citation. 4: every RESOLVED
cites a settled doc, a pinned finding or a measurement; the DEFERRED rows point at `E363`,
minted, and `LE101`, a roster row. 5: band UNASSIGNED as the arc holds none; one element,
the split reason holding with FIX 2 inside it. 6: no position, as §5 states.

**Prior art.** FD-256 for the route, FD-232 for the variance, FD-17 for the cast. Queries
run this audit over `records/findings.md`: "GADTs meet subtyping", "occurs check",
"absent list" (none), "existential" (FD-256, FD-18 and others, none on a cast), "downcast"
(FD-17). R6 stays owed: the published variance of a GADT's indexed parameter is unpinned.

**Roster, for the session.** `LE100` `designed` to `minted` by the flip. R8 owes a row in
this arc (or a line in `E413`'s SPEC).

⚑ *2026-11-23: minted `E416`; residue R8 is `lowering-and-emit/LE102`.*
