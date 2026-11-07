---
row: enforcement/N63
arc: enforcement
title: how a closure is represented and dispatched
kind: law
origin: new
req: 7
status: draft
updated: 2026-11-06
---

# enforcement/N63: how a closure is represented and dispatched

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> ⚑ **Scaffolded by hand.** The run was dispatched to write this file and no other
> tracked file, so this run skipped `tools/pack/pack.py enforcement/N63 --start`. The
> session that holds the arc moved the roster row at `docs/arcs/enforcement-arc.md:617`
> to `designed` at `3b45b137`.

## 1. The obligation

- **The row:** a compiled program calls the function its source applies, or the
  compiler refuses it, on every route a closure value can take: through a
  parameter, a variable, a data field, a `List`, a curried application, and an
  application at fewer or more arguments than the closure was made with. The
  claim is `PRB-124`'s (`records/lenses/problems.md:1741-1747`).
- **Serves:** requirement 7 of [[arcs/enforcement-arc]], "Every rewrite the
  optimizer adopts, and every translation that changes emitted code, carries
  evidence that its output means what its input meant"
  (`docs/arcs/enforcement-arc.md:487-488`). Closure conversion is the first
  translation the author's ruling at `records/author-calls.md:556` names, and
  `enforcement/N50` holds the general check (`docs/arcs/enforcement-arc.md:604`).
- **Goal:** [[goals/enforcement]], condition 2, the compiler's claims about its own
  work.
- **Held on it:** `records/author-calls.md:746`, which waited on this design and
  reads `dissolved` on it since `717c0119`, the author keeping a veto, and through
  it `E39`'s mint and `N61`'s byte baseline
  (`docs/arcs/parts/enforcement-N25.md` §8, question 5).

## 2. What the tree holds

Measured 2026-11-06 on scratch copies of `bin/`, `lib/`, `prog/` and
`tools/test/` at `d4544886`. The committed `bin/chirality-bin`
(sha256 `6bdc4d38…`, 1,548,664 B) rebuilds itself byte-identical from the
unmodified blob.

- **Bank:** [[banks/erasure]], shard E, representation-shape erasure: "every
  non-arrow is one word, so a defunctionalization family merges"
  (`docs/banks/erasure.md:82`). Shard D drops type-kinded captures
  (`docs/banks/erasure.md:81`) and shard F is the lowering-level word
  (`docs/banks/erasure.md:83`). The closure-conversion honesty row covers
  `E185` to `E188`, all built (`docs/definitions/status-ledger.md:203`). No bank
  holds the dispatch itself, and erasure's shard E is its home.

### The representation today

| what exists | where | rung | reached by |
|---|---|---|---|
| family key: erased domain shapes, a concrete ground codomain, the effect bits | `arrow-key-eq`, `lib/lowering/upper/closconv.chiral:382-386`, over `shape-eq` `:343-356` and `cod-key-eq` `:366-380` | IMPLEMENTED | `key-in?`, `fam-has?`, `ka-find` (`:648`, `:656`, `:1246`) |
| one `$clo<i>` sum per family | `synth-ent`, `lib/lowering/upper/closconv-driver.chiral:183-191`, the `data-decl` at `:189` | IMPLEMENTED | `closconv-sig` (`:280`) |
| a constructor's tag is its index in its own sum | `dctor-index` and `ctor-tag`, `lib/lowering/tal/erase.chiral:51-60` | IMPLEMENTED | every `i-con` and `tt-case` |
| one `$apply<i>` per family, one arm per member | `apply-body`, `lib/lowering/upper/closconv.chiral:1211-1213` | IMPLEMENTED | `synth-apply`, driver `:204` |
| a global value keyed by the callee's slot when the slot is an arrow | `fv-site`, `closconv.chiral:899-908` | IMPLEMENTED | `scan-fvargs` |
| a slot shallower than the global poisons the family | `st-add-gsite`, `closconv.chiral:720-726`, E188 | ENFORCED, Phase 28 | `fv-site`, `cwalk-app-head` |
| a variable applied at fewer arguments than its arrow poisons the family | `cwalk-app-head`, `closconv.chiral:869-871` | IMPLEMENTED | `cwalk-app` |
| a global applied at fewer arguments where it is written becomes a capture constructor, `cs-g g k fields` | the site comment `closconv.chiral:606-607`, `cwalk-app-head` `:862-863` | IMPLEMENTED | `cwalk-app` |
| a poisoned or memberless family is dropped | `keep-fams`, `closconv-driver.chiral:97-106` | IMPLEMENTED | `closconv-sig` |
| the dispatcher's domains stated as the word | `apply-ptys`, `closconv-driver.chiral:132-133`, E185 | ENFORCED, Phase 25 | `peel-def` |
| the dispatcher's codomain read off one member | `apply-ty`, `closconv.chiral:1183-1185`, the note at `:1166-1182` | IMPLEMENTED | `synth-apply` |
| a word scrutinee takes its data from its first arm | `case-sty`, `lib/lowering/upper/lower.chiral:183-191` | IMPLEMENTED | `expr-case` |
| a type variable in a kept position lowers as the word | `term->ntalty`, `lib/lowering/compile-front.chiral:98` | IMPLEMENTED | every peel |
| an arrow capture refuses the lambda | `captys-ok`, `closconv.chiral:737-742` | IMPLEMENTED | `reg-lam`, `lam-con` |

The tree is on route one of FD-18 in its monomorphic form (`records/findings.md:186`),
and that route's stated limit is this row:
POLYDEFUNCX:174 "As a result, there is no natural way of translating non-ground arrow"
POLYDEFUNCX:175 "types. These remarks explain why this approach fails in the presence"
of polymorphism. Route two needs guarded algebraic data types, which `TalTy`
cannot spell (`records/findings.md:186`).

### What the earlier runs measured

`docs/decisions/decision-closure-family-key.md` §5 built (a), (g) and (r) on
`bfdac7d0`. (g) keys on the domain count and states the return as the word; it
answers `PRB-124` and both hidden routes, and gives 62 where 66 is right on the
curried route and 15 where 56 is right where base refuses. (r) refuses a visible
variable that crosses families and misses both hidden routes at 126. No option
there reached the curried route.

### The routes, re-measured on the committed compiler

Every fixture imports `prelude/prelude`. `inc` adds 1, `other` triples, `add2` and
`mul2` add and multiply, and
`(def app (-> (0 B (type 0)) (-> I64 B) I64 B) (lam (B f x) (f x)))`.
`use1` is `(lam (g) (g 20))` at `(-> (-> I64 I64) I64)` and `ground` is
`(lam (f) (f 2 3))` at `(-> (-> I64 I64 I64) I64)`.

| fixture | the flow | right | base |
|---|---|---|---|
| f1, `PRB-124` | `(via-var inc)` with `via-var` at `(lam (f) (app I64 f 41))`, plus `(app I64 other 1)` | 45 | 126 |
| f2, a `List` | `(lcons inc lnil)` taken apart and handed to `app` | 45 | 126 |
| f7, a field | `(data Box ((B (type 0))) (box (f (-> I64 B))))`, `(unbox I64 (box inc) 41)` | 45 | 126 |
| f3, curried | `add2` through `app` at `B := (-> I64 I64)`, the result to `use1` | 131 | 72 |
| f4, curried in a `List` | f3 with `add2` taken out of an `L (-> I64 I64 I64)` | 131 | 72 |
| f6, curried partial application | f3 with `(mk 1)`, `mk` 3-ary | 133 | 72 |
| f8, curried lambda with a capture | f3 with `(the (-> I64 I64 I64) (lam (x y) (+ k (+ x y))))` | 133 | 72 |
| f9, over-application | `(ground (app (-> I64 I64) add2))`: made at one argument, applied at two | 16 | refused, `family arity disagrees` |
| f10, a variable under-applied | `(lam (f) (use1 (f 7)))` at `add2` | 33 | refused, `reference stays upper: add2` |
| f5, a def shallower than its type | `(pick (-> I64 I64) add2)`, `pick` typed 3-ary with a 2-deep lambda | 11 | refused, `family arity disagrees` |
| d4, an arrow in the domain | `(def via (-> (-> (-> I64 I64) I64) I64) (lam (h) (appa (-> I64 I64) h inc)))` over `(def appa (-> (0 A (type 0)) (-> A I64) A I64) (lam (A f a) (f a)))`, `(+ (via use41) (app I64 other 1))`, `use41` applying its argument to 41 | 45 | 4 |

Seven fixtures compile with no diagnostic and run a wrong function, and the wrong
value is the program's exit status. The curried ones read 72 on every one of four
closure shapes, so the wrong tag does not depend on how the closure was made. d4
is the domain row of `docs/decisions/decision-closure-family-key.md` §5, rebuilt by
this design's audit, which measured base at 4 there too.

## 3. The delta

A closure value carries a tag that names a function only inside the sum it was
made in (`closconv-driver.chiral:189`, `erase.chiral:51-60`), and the dispatcher
reads that tag under the family of the application site. Under erased
polymorphism an application site knows one thing about the closure in front of
it, the number of arguments it supplies, and the family of the value's origin is
out of its reach (POLYDEFUNCX:174-175). Three things are missing:

1. **A tag space the whole program shares**, so a tag means one function at
   every dispatcher.
2. **A dispatcher per application arity that covers every tag.** A family split
   by codomain or effect gives a value two homes.
3. **Arity adaptation.** `(-> I64 B)` at `B := (-> I64 I64)` is
   `(-> I64 I64 I64)`, so one value is applied at one argument in one place and
   two in another. A closure applied at fewer arguments than it was made with
   has to become a partial application, and at more it has to be called and its
   result applied to the rest. `closconv` builds a partial application only where
   a global is written applied short (`cs-g`, §2's table), and does neither for a
   value reaching a dispatcher: f9 and f10 refuse, and f3, f4, f6 and f8 run the
   wrong function.

`(a)` covers none of the three. `(g)` covers the second at the codomain and
leaves the first and third, which is its measured curried row.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: `(g)` alone, the key reads the arity and the return is the word
- **Form:** `decision-closure-family-key.md` §5. Sums stay per arity.
- **Costs:** 53 of 107 roots move, +249,856 image bytes over 96 roots, 0.82%
  (`docs/decisions/decision-closure-family-key.md` §5, on `bfdac7d0`).
- **Forbids:** nothing it should. It turns the refusal of the memberless ground
  family into 15 where 56 is right, and that trade is ruled out for this row.

### Shape B: refuse the flow that changes arity
- **Form:** A's key, plus a refusal at every type application that puts an arrow
  where a type variable ends an arrow's codomain chain, carried through data
  declarations and through type arguments passed on to other polymorphic defs.
  `(r)` is the visible-variable half and misses both hidden routes.
- **Costs:** a whole-program analysis of type applications that the tree holds no
  part of, and its completeness is the soundness of the scheme. Unmeasured.
- **Forbids:** every polymorphic higher-order def used at a function result:
  `foldl` with a function accumulator, `map` producing functions, f3, f4 and f6 to
  f10. F's prototype runs `map` producing functions and every one of those
  fixtures right, so the refusal lands on code whose safety is available, which
  `PRINCIPLES.md` §4 names as the tax on safe code (`PRINCIPLES.md:124-142`).
  `foldl` with a function accumulator refuses under F's prototype too; see F's
  forbids.

### Shape C: monomorphise, then key per ground type
- **Form:** MLton's route. A family is a flow-derived lambda set after
  monomorphisation, and a flow between two sets retags (`records/findings.md:4691`).
- **Costs:** a monomorphiser over erased binders and a flow analysis, neither of
  which the tree has (`records/findings.md:4701`), and code duplicated per
  instantiation.
- **Forbids:** nothing a program needs. It is the largest build of the six.

### Shape D: arity in the type
- **Form:** the kernel distinguishes an n-ary arrow from its curried form, so
  `(-> I64 B)` at `B := (-> I64 I64)` is a type distinct from `(-> I64 I64 I64)`
  and the mismatch becomes a type error.
- **Costs:** a change to `conv` and to the source language, made to fix a lowering
  defect.
- **Forbids:** currying through a type variable, which the language admits today.

### Shape E: one sum, a dispatcher per arity, every constructor in every dispatcher
- **Form:** one `$clo` sum for the program. Every site is a constructor at its own
  arity `m`, plus partial-application constructors `(s, t)` holding `t` stored
  arguments for `1 <= t < m`. `$apply_n` for `n` in `1..M` has an arm for every
  constructor: with `r = m - t` remaining, `r = n` runs the body, `r > n` builds
  `(s, t + n)`, and `r < n` runs the body on `r` arguments and hands the result
  and the rest to `$apply_(n-r)`. The return is the word. These are GHC's three
  cases: GHCGENAPPLY:554 "-- The SMALLER ARITY cases:" GHCGENAPPLY:686 "-- The EXACT ARITY case"
  GHCGENAPPLY:710 "-- The LARGER ARITY cases:" with
  GHCGENAPPLY:713 "--          BUILD_PAP(1,0,(W_)&stg_ap_v_info);".
- **Costs:** arms grow as constructors times arities. Measured below: +5.91%.
- **Forbids, as prototyped:** what F's prototype forbids, below, measured on d4
  and the `foldl` case.

### Shape F: one sum, exact arms per arity, one-at-a-time through `$apply_1`
- **Form:** E's sum and constructors. `$apply_1` holds every constructor. `$apply_n`
  for `n > 1` holds the members of exact arity `n` and a default that applies the
  arguments one at a time through `$apply_1`. An exact-arity call costs what it
  costs today. Any other call allocates one partial application per argument
  until the arity meets. This is OCaml's form for a constructor with no stored arguments (⚑ FD-149: OCaml and GHC also call a partial application directly at its remaining arity, which `E256` sends to the default; `enforcement/N69`): OCAMLCMMH:1725 "(if (= clos.arity N)"
  OCAMLCMMH:1726 "(app clos.direct a1 ... aN clos)", and otherwise
  OCAMLCMMH:1727 "(let (clos1 (app clos.code a1 clos)" one argument at a time,
  with partial applications built by
  OCAMLCMMH:1868 "(alloc HDR caml_curryN_1 <arity (N-1)> caml_curry_N_1_app arg clos))".
  Reynolds's original is one sum and one dispatcher, REYNOLDS:667 "and the overall structure ofapplywill be:"
  (`records/findings.md:186`).
- **Costs:** measured below: +2.03%. The slow path allocates.
- **Forbids, as prototyped:** a closure value whose own body applies an arrow it
  received through a dispatcher. The argument arrives at the word, and the arm
  leaves the application unrewritten: d4 and `foldl` with a function accumulator
  refuse with `higher-order application` under `$applyn1`. d4 reads 4 on base and
  `foldl`'s case refuses on base, so F turns one wrong answer into a refusal and
  adds none. Under F every arrow is the one `$clo`, so an arm can read such an
  argument as `$clo`. Row 4's stored fields at the site's own types reach the
  `foldl` case, where the arrows are stored; d4's arrow is a dispatcher argument,
  which row 4 does not reach. Both are unbuilt and unmeasured.

### E and F, built and measured

Scratch prototype, +117 and -15 lines in `closconv.chiral` and
`closconv-driver.chiral`: `arrow-key-eq` compares domain counts; `fv-site` keys a
global by its own type; one `$clo` holds every site and its partial applications,
with stored fields at the word; dispatchers `1..M` for `M` the largest family
arity; the return is `(c-var 0)`, the spelling `(g)` used; a `cs-g` site whose
lambda chain is shorter than its type stays out of the sum. F adds the
`(<=i n doms)` route of a variable to `$apply_n`.

| fixture | right | base | E | F |
|---|---|---|---|---|
| f1, f2, f7 | 45 | 126 | 45 | 45 |
| f3, f4 | 131 | 72 | 131 | 131 |
| f6, f8 | 133 | 72 | 133 | 133 |
| f9 | 16 | refused | 16 | 16 |
| f10 | 33 | refused | unbuilt | 33 |
| f5 | 11 | refused | refused | refused, `partial application` |
| d4 | 45 | 4 | refused, `higher-order application` | refused, `higher-order application` |
| `foldl` composing `(cons inc (cons dbl (cons inc nil)))` from `idf`, applied at 5 | 13 | refused | refused | refused, `higher-order application` |
| `map-list` of `add2` over `(cons 1 (cons 2 nil))`, each applied at 10 through `use1`, plus `(ground mul2)` | 29 | refused | 29 | 29 |
| f3 with its ground family holding no member, `(via-cur add2)` alone | 60 | refused | 60 | 60 |

The last four rows are the audit's, on the same compilers, and so are two more
probes base refuses: a 3-ary lambda capturing two variables, applied 1, 1 and 1,
then 1 and 2, then 2 and 1, then 3 at once, exits 153 (1433 mod 256, right) under
E and F; the same lambda applied short through a variable is right under F and
refused under E, `lambda stays upper`.

| cost, against the committed compiler | E | F |
|---|---|---|
| fixpoint | `C2 == C3`, 1,696,120 B | `C2 == C3`, 1,593,720 B |
| `prog/compiler.prog`'s unmodified blob | 1,679,736 B | 1,573,240 B, +24,576 |
| roots moved of 107, `grep -rl '^(def compile-main' lib prog` less symlinks | 53 | 53 |
| new refusals among the 107 | 0 | 0 |
| image bytes over the 96 that compile | +1,810,432, 5.91% | +622,592, 2.03% |
| 98 sample roots under `tools/test/samples/`, 71 compiling on base | `e188_apply_spine` newly refuses, a prototype artifact of the def-ctx filter | 72 compile, `e188_slot_break` newly, 0 new refusals |
| the samples that run on both, exit and stdout | 70, identical | 71, identical |

`e188_slot_break` is E188's refusal fixture. Under F it compiles and prints
`v: 105`, which is `(e188-plus 100 5)`, the value its source computes. F's
variable route moved 0 of the 107 roots against F without it, so no tracked root
holds an under-applied variable.

## 5. The call

- **Chosen:** Shape F. It is the only measured shape that leaves no wrong answer
  on any route of §2: it runs nine of the eleven fixtures right and refuses f5 and
  d4. It moves 53 roots, as many as A, for 2.03% of image bytes against E's
  5.91%. A is ruled out for its wrong answers, B for refusing what F runs right,
  C for size, D for changing the source language to fix a lowering defect.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which representation | RESOLVED: Shape F | `PRB-124`'s claim (`records/lenses/problems.md:1747`); POLYDEFUNCX:174-175 rules out a key per type under polymorphism, and route two is unspellable in `TalTy` (`records/findings.md:186`); §4's table |
| 2 | E's arms or F's slow path | RESOLVED: F | Both are published, GHC and OCaml above. F costs a third of E's bytes. Its per-argument allocation lands on flows that today run the wrong function or refuse: F's runs match base on all 71 samples, and the variable route moved no tracked root |
| 3 | The dispatcher's return | RESOLVED: the word, stated at the lowering level | `docs/decisions/decision-erased-word-level.md` puts the word at the lowering type level and keeps it out of `Core`. The prototype's `(c-var 0)` is a `Core` spelling, so the SPEC states the return through E185's channel beside the domains (`closconv-driver.chiral:132-133`). `tools/test/apply-word.sh` R4 asserts the ground codomain (`:230`) and retires with it |
| 4 | A partial application's stored fields | RESOLVED: the site's own domain types | E186's ruling, `concrete` (`docs/banks/erasure.md:230-232`): the stored argument has the type the site's own telescope gives it, and a type variable there lowers as the word (`lib/lowering/compile-front.chiral:98`). A `cs-lam` site keeps its arrow's domains for this; `Csite` gains a field |
| 5 | The dispatcher's effect bits | RESOLVED: constant crossing | Four annotations emit identical bytes on 107 of 107 roots, and a planted reader shows the test can fail (`docs/decisions/decision-closure-family-key.md` §1, §5). The constraint that a dispatcher never states pure over a crossing member is that note's §3. The key reads no effect, so (a) is contained |
| 6 | A global whose lambda chain is shorter than its type | RESOLVED: out of the sum, refused at the def that makes the value | The claim allows a refusal. `lower` cannot compile such a def at its declared arity (`lib/lowering/upper/lower.chiral:417`), and `mach-gbnw` (`lib/lowering/mach/mach.chiral:136`) inside the sum made every dispatcher refuse in the first prototype. The refusal names the global, through E187's `sk-defunc` channel (`st-pois-defunc`, `closconv.chiral:692`). Lowering such a def at its lambda depth is a separate capability |
| 7 | An arrow capture | RESOLVED: stays refused | `captys-ok` (`closconv.chiral:737-742`) refuses, which meets the claim. Under F an arrow capture is one `$clo` word, so lifting it is a small later change |
| 8 | The poison channels F retires | RESOLVED: retired | `st-add-gsite`'s mismatch (`:720-726`) cannot arise once a global keys by its own type, and the under-applied variable of `:869-871` routes to `$apply_n`. Phase 28's R6 and Phase 27's reading of `e188_slot_break` assert the refusal F replaces with the right value (`tools/test/apply-spine.sh:107`, `tools/test/defunc-blame.sh:132`). The SPEC rewrites those rows |
| 9 | Where `records/author-calls.md:746` stands | RESOLVED: dissolved by containment | F contains (a), since the key reads no effect, and (g)'s key and return. Neither option is taken on its own. The row reads `dissolved` since `717c0119`, a token a measurement may set with the author keeping a veto (`records/author-calls.md:28`) |
| 10 | Order | RESOLVED: its own lowering promotion, ahead of `E39`'s mint | `PRB-124` is its consumer today. `E39` then moves no bytes for the key, and `docs/arcs/parts/enforcement-N25.md:206-207` stands. `N61`'s baseline is recorded after it (`docs/arcs/parts/enforcement-N25.md` §8, question 5) |
| 11 | The value evidence requirement 7 asks for | DEFERRED: `enforcement/N50` for the channel; this element ships its own fixtures | Every row of §2's table is a program whose right answer is a constant held outside the compiler, which is a check by something other than the pass (`docs/arcs/enforcement-arc.md:487-488`) |

No question is left for the author. **What the author may want to know,
plainly:** fixing this makes 53 of the 107 programs compile to different bytes.
Those 53 grow by 0 to 28,672 B each, 2.63% over the 53 and 2.03% over all 96 that
compile, and 24,576 B on the compiler; the other 43 keep their bytes. The
alternative that keeps images smaller is refusing the programs that pass
functions through polymorphic code, and that refusal falls on programs this shape
runs right.

**Limits.** Nothing timed the slow path. A closure value that applies an arrow
it received through a dispatcher refuses under F as prototyped (§4, F's forbids).
The prototype states
the return as `(c-var 0)` and the stored fields as the word, which §5 rows 3 and 4
replace. No fixture applies a closure to an erased argument, a type passed at run time to a
closure value. `ck-prog` judges less of a word return
(`lib/lowering/tal/check.chiral:65-70`), as under (g). This run left the suite and Phases 25 to
28 alone. It left the effect route of FLAG 2 unbuilt: the key reads no effect by
its definition, and the decision note's `seat=` stand-in stays unreproduced.

**Prior art.** FD-18 pins the defunctionalization sources, and the route-one limit
is POLYDEFUNCX:174-175. Two pins added this run, both origin `raw`: `OCAMLCMMH`,
`asmcomp/cmm_helpers.ml` at ocaml/ocaml `9eda70ef`, and `GHCGENAPPLY`,
`utils/genapply/Main.hs` at ghc/ghc `37ad4710`. **Owed:** an `FD` row in
`records/findings.md` for the two pins, which this run did not write; and Marlow
and Peyton Jones, "Making a fast curry" (ICFP 2004), unread and unpinned, which
states the push/enter and eval/apply choice the two sources implement. Neither
moves the call.

## 6. The mint packet

- **Elements:** one. The sum, the dispatchers and the adaptation constrain each
  other: a global tag is useless without a dispatcher that covers it, and a
  dispatcher per arity is wrong without adaptation.
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md:44-49`).
  With the band full, the allocator takes the next number above every one taken
  in the catalog and the ledger (`tools/pack/pack.py`, `mint_mode`).
- **Catalog row:**
  `| E<NN> | **Closure dispatch: one closure sum for the program, a dispatcher per application arity, and arity adaptation** | law | Reynolds 1972 (one sum, one dispatcher); OCaml caml_applyN and caml_curryN; GHC genapply's three arity cases | published-pattern | A closure's tag names one function program-wide. \`$apply_1\` covers every constructor, and \`$apply_n\` covers exact arity n with a one-at-a-time default through \`$apply_1\`. Closes PRB-124 and the curried, field and List routes measured at docs/arcs/parts/enforcement-N63.md §2. The key reads the arity alone and no effect, so records/author-calls.md:746 dissolves and E39 moves no bytes for it | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | **Closure dispatch: one closure sum for the program, a dispatcher per application arity, and arity adaptation.** A tag names one function program-wide; a value applied at fewer arguments than it was made with becomes a partial application, and at more is called and its result applied to the rest. A def whose lambda chain is shorter than its type stays out of the sum and is refused by name | enforcement/N63, PRB-124, E185, E186, E187, E188, records/author-calls.md:746 | SH |`
- **Size:** `lib/lowering/upper/closconv.chiral` and
  `lib/lowering/upper/closconv-driver.chiral`, about 250 lines added and 120
  removed. The prototype is +117 and -15. The rest is the stated return (row 3),
  concrete stored fields and the `Csite` field (row 4), the `sk-defunc` cause for
  a site left out of the sum (row 6), and removing `shape-eq`, `cod-key-eq` and
  the per-family synth path once nothing reads them. Gates: one new script over
  §2's eleven fixtures with their constants and one mutant per arm kind, about 200
  lines, and rows rewritten in `apply-word.sh`, `defunc-blame.sh` and
  `apply-spine.sh`. Promotion moves 53 of 107 roots, fixpoint at `C2 == C3`.
- **For `enforcement/N25`'s re-audit:** the key reads no effect, so `E39`'s
  `subtype` arm needs no byte move and the gate at
  `docs/arcs/parts/enforcement-N25.md:206-207` holds as written. The three reads
  `decision-closure-family-key.md` §3 names leave the key with `shape-eq` and
  `cod-key-eq`. `:746` comes back dissolved. `N61` records its baseline after this
  element promotes. The constraint on the dispatcher's bits is met by constant
  crossing.
- **Related:** [[arcs/enforcement-arc]], [[banks/erasure]],
  [[decisions/decision-closure-family-key]],
  [[decisions/decision-erased-word-level]], [[records/findings]] FD-18 and FD-144,
  `records/lenses/problems.md` PRB-124.
