---
row: lowering-and-emit/LE82
arc: lowering-and-emit
title: every lambda literal outside a def's leading chain and outside an application head is lifted to a named global before collect, so it reaches the closure sum as a cs-g site and cs-lam retires
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE82: a lambda literal lowers wherever it type-checks

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `0d57f393`, 2026-11-22. `git status --short lib/` is empty, so
no file this design cites under `lib/` differs from HEAD. The compiler is
`bin/chirality-bin`, the binary the 2026-11-22 inventory ran. Every probe ran
through `tools/contain/contain.sh`, one job at a time, peak 808 MB (the census
variant) and 26 MB (the program probes). Sources and outputs are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le82/`
(`probe/` for the census variant, `probes/` for the programs). The scaffold was
written by hand: `pack.py --start` moves the roster row's state in the arc
file, which this run does not edit, so the orchestrating session moved the
row to `designed`.

## 1. The obligation

Every lambda literal the kernel accepts lowers to a closure value of `E256`'s
one closure sum, wherever it sits: bare in a constructor field, stored in a
top-level value, nested inside another literal, at an argument slot whose type
is polymorphic or belongs to an extern, and at a site closure conversion
collected and then left unconverted. Today each such literal stays a `lc-lam`
term and `expr` refuses it, `(lc-lam b) (er-skip "lambda stays upper")`
(`lib/lowering/upper/lower.chiral:304`). The comment at
`lib/lowering/upper/closconv-driver.chiral:200-202` states the fourth case: a
`cs-lam` site has no owner name, so its owner refuses by that text.

It serves requirement 8, *"Every def that loads lowers, or the refusal names
why"* (`docs/arcs/lowering-and-emit-arc.md:245`), under the direction at the end
of the arc: *"Make everything lower properly dont leave it for more enforcement
work"* (`docs/arcs/lowering-and-emit-arc.md:731-735`). The form has a meaning
below the type check, so a refusal does not answer it (inventory kind `L`). The
row takes over `enforcement/N78` (`docs/arcs/enforcement-arc.md:1678`, open,
unminted, no design), which owns PRB-49, PRB-137 and PRB-138
(`records/lenses/problems.md:683`, `:1919`, `:1933`).

## 2. What the tree holds

**The bank.** [[banks/erasure]] shard E is the representation: *"every closure
is one word of one program-wide sum"*, `$clo` built by `closconv-driver.chiral`
and dispatched by `$applyn1..M`, the key the arity alone, built as `E256`
(`docs/banks/erasure.md:82`). Shard D is the capture drop: `field-erased?`, a
field at quantity 0 or of a type-kinded type stores nothing (`:81`,
`lib/lowering/upper/closconv.chiral:691-697`). No shard names how a lambda
literal becomes a site. The concept is no phantom: the sum, the dispatchers, the
two site kinds and the rewrite are built, and the gap is which literals reach a
site.

**The two site kinds.** `Csite` is `cs-g g k fields`, a `k`-ary partial
application of a global, and `cs-lam inner d doms captys fields`, a literal
(`closconv.chiral:568-570`). A `cs-g` site's key is `ckey-g g k`; a `cs-lam`
site's key is `ckey-lam inner captys`, the literal's body after its binders and
its capture types, compared structurally by `core-eq`
(`:1123-1135`). A `cs-g` site's stored-argument fields carry each telescope
domain's own quantity, `(gps-drop k (g-param-specs sig g (+ k m)))`; a `cs-lam`
site's are `(mk-fields ds)` (`:1359-1362`), and `mk-fields` puts every domain at
quantity 2 (`:675-678`).

**How collect finds a literal.** `cwalk` asks `lam-lit` first
(`closconv.chiral:745-752`). `lam-lit` answers for `(the A (lam …))` with `A` an
arrow, and for a bare `(lam …)` only when the walk hands it an arrow as
`expected` (`:718-727`). `reg-lam` then registers the site only if the literal
peels to its arrow's domain count, its body passes `fob`, and every capture has
a known non-arrow type (`:701-714`); otherwise it returns the state unchanged,
silently. `fob` is false for any nested `c-lam` (`:387-390`). Where the walk
hands `expected`:

| position | expected handed | where |
|---|---|---|
| an application argument | the head's domain by `callee-doms`, the head's type through `ty-of` with no instantiation of earlier arguments (`take-doms`) | `:512-516`, `:504-510`, `:780-789`, `:846-855` |
| a constructor field | `none` | `cwalk-struct` `:766` calls `cwalk-list`, which passes `none` (`:857-859`) |
| a let's value, a let body, a case arm or default | `none` | `:765`, `:772-778`, `:861-866` |
| a literal's body after registration | `none` | `cwalk-descend` `:754-758` |
| a def's body after its leading chain | `none` | `collect-defs` `:893-901` |

`ty-of` has no arm for `c-prim` (`:490-500`), and `SigV` holds the globals'
types alone (`build-sigv`, `closconv-driver.chiral:94`), so a head that is an
extern answers `none`. `rw` mirrors all of this: `lam-con` re-runs `lam-lit`
and looks the key up in the constructor map (`closconv.chiral:1199-1217`), and
`rw`'s constructor arm also hands `none` (`:1237`, `rw-list` `:1325-1327`).

**How an arm reaches a nested literal.** `arm-body` builds a `cs-lam` site's arm
as `(rw … (remap (lam-subst inner dd fields d m) inner))`
(`closconv.chiral:1079-1080`): the body is re-addressed, the literal's captures
moved to field binders and its parameters to apply-argument binders, and `rw`
runs on the result. A literal nested in that body that names one of the outer
literal's captures or parameters then has a different `inner` at rewrite time
than the one collect keyed, so `lam-con`'s `ctor-of-find` on `ckey-lam`
(`:1212-1213`) cannot find it. A `cs-g` site's key holds a name and a count,
which no re-addressing changes (`:1130-1133`).

**When a collected site is left unconverted.** A site whose arm fails to lower
in one round is excluded in the next through `ex` (`ex-site`,
`closconv-driver.chiral:186-188`), so its literal is never converted. For a
`cs-g` site, `u-dsk-fam` records the cause against the global; for a `cs-lam`
site it records nothing (`:203-211`, the `_` arm at `:210`).

**The inventory.** `records/lowering-and-emit.md` LE-33 (`:304-312`), archive
`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `INVENTORY.md`
row C7: 39 records over 11 defs in 35 program roots (P), 10 over 3 defs in 10
module roots (M), and the leaf of 3 cascade records in P. Read from the
archive's per-root outputs:

| def | roots | P | M | where |
|---|---|---|---|---|
| `x64` | the compiler and the 20 roots that import `lowering/compile-all` or the emitter | 21 | 7 | `lib/lowering/x64/mach.chiral:1861` |
| `listing` | `prog/e259-region-buffer.prog` | 1 | | `lib/lowering/listing/mach.chiral:65` |
| `mk-a`, `mk-b`, `mk-c`, `mk` | eight `_wip` Voc roots | 11 | | `tools/test/samples/_wip/flag2.prog:6-10`, `p1a-01-nocap-inline.prog:4`, `v-nocap.prog:4` |
| `compile-main` | `_wip/p1a-02-cap-same-fn.prog` | 1 | | `:4` |
| `g` | `e310/p2_lift.prog` | 1 | | `:5`, `(def g Box (mk (lam (x) (+ x 1))))` |
| `reader` | `_wip/cn-nested-lam-bare.prog` | 1 | | `:9-13` |
| `c15` | `e39/c15_written.prog`, `e39/mods/e39-c15.chiral` | 1 | 1 | `e39/mods/e39-c15.chiral:5` |
| `ok` | `e277/a3_t8.chiral`, `e277/mods/e277-a3.chiral` | | 2 | `e277/mods/e277-a3.chiral:26-27` |
| `unused` | `e256_lam_names_refused.prog` | 1 | | `:10` |
| `compile-main` | `e258/v_variable_block.prog` | 1 | | `:4` |

**The census variant.** The archive's `skip-census.prog` reports no sites, so
this run built a variant (`probe/site-census.prog`) that prints, after
`skc-pois`, every family with its arity, `ho` and poison marks, each site
(`GSITE g k=` or `LAMSITE d= caps=`), and the round's `ex` list; built by
`bin/chirality compile` (rc 0, peak 607 MB) and run over 11 P and 2 M roots in
one contained job (peak 808 MB). With the source read beside it, each record
falls in one of four shapes:

| shape | what collect saw | defs | P | M |
|---|---|---|---|---|
| S1 a bare literal in a constructor field | no site: the field hands `none` | `x64`, `listing`, `mk-a`, `mk-b`, `mk-c`, `mk`, `compile-main` (p1a-02), `g` | 35 | 7 |
| S2 a literal nested in a literal | the inner registered (`LAMSITE d=1 caps=1`), the outer refused by `fob` | `reader` | 1 | |
| S3 a literal at a slot collect cannot type | no site: `id`'s slot is the type variable `A`, uninstantiated; `seal-bld2` is an extern, `ty-of` `none` | `c15`, `ok` | 1 | 3 |
| S4 a collected site left unconverted | `LAMSITE d=2`, then `ex` | `unused`, `compile-main` (e258) | 2 | |

The two S4 records have two causes. `unused`'s literal arm calls `via use41`,
and `use41`'s own arm does not lower (`REC defunc use41 | its arm does not
lower: higher-order application`; `EX #(k:0:0) 2 its arm does not lower:
reference stays upper: use41`): an arm reading a dispatcher argument with no
type, which is C6b, `LE83`'s. `e258`'s is the site's own: `EX #(k:0:0) 2`,
`#(k:0:0) 1` and `#(p:0:0:1) 1`, each *"its arm does not lower: case on unknown
data"*, because the literal's arrow has a `(0 s Region)` domain, `mk-fields`
stores it at quantity 2 as a `Region` field of the partial constructor, and
`Region` does not lower, so the closure sum is dropped.

**The program probes.** Each shape, written once with the literal and once by
hand with the literal made a named global (`probes/`):

| probe | shape | the literal form | exit | the lifted form | exit |
|---|---|---|---|---|---|
| o1, h1 | S1, capture `k` in a `Voc` field | `(voc (lam (x) (+ x k)) 1)` | refused: `compile-main: higher-order application` (no family) | `(voc (addk k) 1)` | 42 |
| o2, h2 | S2, an inner literal capturing the outer's capture `k` | `(bx (the … (lam (x) … (app1 (the … (lam (y) (+ y k))) x))))` | refused: `mk: lambda stays upper` | `mk-o`, `mk-i` defs, `(bx (mk-o k))` | 42 |
| o3, h3 | S3, `(id (-> I64 I64) (lam (x) (+ x n)))` | | refused: `c: lambda stays upper` | `(id (-> I64 I64) (c-l n))` | 42 |
| o4r, h4r | S4, a literal at `(=> (row (st s)) (0 s Region) Unit I64)` with no `seal` | `(run (lam (s u) 7))` | refused: `compile-main: lambda stays upper`; the census shows e258's three `ex` entries | `(run blk)`, `blk` a def | 5 |
| o4n | the same at `(-> (0 m I64) I64 I64)` | | 5 | | |
| o5, h5 | a literal capturing an arrow `f` | `(use1 (the (-> I64 I64) (lam (x) (f (f x)))))` | refused: `wrap: lambda stays upper` | `(use1 (wrap-l f))` | 7 |

o4n against o4r isolates e258's cause: a quantity-2 `I64` field lowers, a
quantity-2 `Region` field does not. o5 is a fifth gap the census cannot show,
since nothing in the tree writes it: `captys-ok` refuses an arrow-typed capture
(`closconv.chiral:663-668`). PRB-49's fixture (a bare literal in a `Box` field,
`records/lenses/problems.md:690`) and PRB-138's hoisted twin
(`_wip/cn-nested-lam-hoisted.prog`, runs to 42, `:1939`) are the same
observation as h1 and h2, made 2026-09-06 and 2026-11-06.

**The audit's probes**, 2026-11-22, the DESIGN audit (`le82-audit/probes/` in
the same scratch directory, contained, peak 21 MB):

| probe | the form | exit |
|---|---|---|
| o9 | a capture-free annotated literal as a let's value, then passed: `(let (f (the (-> I64 I64) (lam (x) (+ x 1)))) (use1 f))` | 6, through a `cs-lam` site |
| h9, h9a | o9 with the literal a named global, `(let (f inc) (use1 f))`, and with `(the (-> I64 I64) inc)` | refused: `reference stays upper: inc` |
| a6 | a literal capturing a let-bound integer: `(let (k 37) (use1 (lam (x) (+ x k))))` | refused: `lambda stays upper` |
| a7 | a literal capturing a let-bound constructor at quantity 1: `(let (1 l (lin 42)) (call1 (lam (x) (case l ((lin v) v)))))` | refused: `lambda stays upper` |
| a8, h8, h8w | `E260`'s row A1, a literal over a linear parameter at a `=>1` slot (`tools/test/samples/e260/a1_marked_param.prog:10`), and its lifted forms typed `(=> (1 l Lin) (=>1 I64 I64))` and `(=> (1 l Lin) I64 I64)` | 42, 42, 42 |
| a11 | a literal capturing `y`, bound to `(idt I64 37)` with `idt` polymorphic | 42 |
| a12 | a literal capturing `v`, bound by the arm of a `(Box I64)` with `Box` parametric | 42 |

h9 shows that a function-value global forms a site only through `scan-fvargs`,
whose two callers are an application's arguments and a constructor's fields
(`closconv.chiral:766`, `:784`; `fv-site`, `:828-832`). At a let's value, a let
body, a case arm, a default or a residual no site forms, `rw-global` leaves the
global as it is (`:1309-1311`), and the lowering refuses it
(`lower.chiral:302`). o9 lowers today through `cs-lam`, so a lifting that
registers no site there turns it into h9. a6 and a7 show that `ty-of` has no arm
for a literal or a constructor (`closconv.chiral:490-499`), and `E327` adds
`c-prim`, `c-let` and `c-case` alone (`E327` SPEC `:128-130`): a let binder
bound to either has no type, so the capture is unknown and `captys-ok` refuses
the literal (`:668`). a8 and h8 show a quantity-1 field of a `cs-g` site
lowering. a11 and a12 lower today with the capture's field type the
uninstantiated `A`, since `ty-of`'s `c-app` arm peels the head's type without
substituting the arguments (`:496-498`) and `arm-ctx` reads the declared field
types raw (`:884-888`). A word carries that `A`; a lifting that closes captures
under the free indices of their types would read it as a binder.

**The audit's scratch build.** A copy of `lib/` at `0bdeff1c` (no `lib/` change
since `0d57f393`) with `x64`'s nine literal fields
(`lib/lowering/x64/mach.chiral:1865-1901`) replaced by named globals typed at
`Mach`'s field types, the form Shape B gives `x64` after
`specialize-singletons`; contained, peak 824 MB (`le82-audit/sb/`). `C0`, built
by `bin/chirality-bin` from HEAD's blob, equals `bin/chirality-bin` at 2,183,551
B. The compiler built from the copy reaches C1 == C2 at 2,187,647 B, 4,096 B
more. The census variant run over the copy's blob loses `LOWER x64 | lambda
stays upper` and nothing else, lowers 2,105 functions against 2,104, and
counts 49 nullary `cs-g` sites against 40. `C0` and `C1` each compiled HEAD's
blob five times: 1.903 s and 1.909 s on average, within the spread of either.

**The kernel's side.** A lambda is checkable only: `infer` of `t-lam` is
`jg-infer-lam` (`lib/typing/kernel.chiral:1065`). Every literal the kernel
accepts therefore sits in a checking position whose type the kernel had: a def's
type, an annotation, an application argument at the head's domain, a
constructor field at its field type instantiated by the expected data type's
arguments (`check-con`, `con-with-targs`, `con-check`, `:1433-1465`), a let
body, a case arm or default at the expected type. Constructor arguments are the
fields alone; the data's parameters come from the expected type or are solved
from bare field occurrences (`:1442-1455`).

**An in-tree lifting.** `specialize-singletons` already lifts each non-global
field of a singleton record to a global named `#(lift:<i>:<g>)` typed by the
field's declared type (`lift-lifted`,
`lib/lowering/upper/specialize-singleton.chiral:195`; `lbl-lift`,
`lib/lowering/label.chiral:17`), and rewrites projections to it; it leaves the
singleton's own definition, which is why `x64` and `listing` are still skipped
(`INVENTORY.md` row C7, last column). `lbl-*` labels open with `#(`, which no
source name can spell (`LE44`, built as `E310`).

**The ledger rung.** `E256` built (`docs/elements/ledger.md:509`); `E327`
(`LE62`, `SigV` gains the primitives and `ty-of` arms for `c-prim`, `c-let`,
`c-case`) design, specced (`:580`); its SPEC leaves *"a lambda in a constructor
field"* out of its scope and counts `e277-a3`'s lambda under `seal-bld2` as the
one compiled program where a lambda under a primitive newly takes an arrow
(`docs/elements/specs/E327-closure-conversions-ty-answers-type-SPEC.md:61`,
`:249`, `:287`).

### Prior art

- **Reynolds and Danvy-Nielsen**, FD-18 (`records/findings.md:182`): one
  record set per lambda expression, REYNOLDS:649-651, and defunctionalization
  is a whole-program enumeration of the function abstractions,
  DEFUNCWORK:226-228. The enumeration is by abstraction, so the tag is the
  abstraction's identity. Today's `ckey-lam` tags by structural equality of a
  re-addressable term, which is what breaks under `arm-body`'s remap.
- **MLton**, MLTONCC pinned under FD-144 (`records/findings.md:4669`). Closure
  conversion keys every lambda by its identity through a property list,
  MLTONCC:240-244 *"val {get = lambdaInfo: Slambda.t -> LambdaInfo.t,"* over
  `Slambda.plist`, gives each one a fresh function name, MLTONCC:379 *"name =
  Func.newString (Var.originalName x),"*, and names the lambda's constructor
  after it, MLTONCC:515-516 *"val name = LambdaInfo.name (lambdaInfo lambda)"*
  and *"val con = Con.newString (Func.originalName name ^ "Env")"*; each lambda
  becomes a top-level function through `convertLambda` (MLTONCC:827-829). Read
  off the pin in this run; no FD row states it, owed to the next `research`
  run.
- **Lambda lifting**, FD-21 (`records/findings.md:236`), pinned as SELLAM
  (Graf and Peyton Jones, ICFP 2019): the transformation *"creates a new
  top-level definition"* (SELLAM:353) and is attributed to Johnsson 1985
  (SELLAM:307).
- **Queries run**: `records/findings.md` for `lift`, `lambda lift`,
  `Johnsson`, `abstraction` inside FD-18, FD-21, FD-144, FD-149. No row treats
  the nested-literal case or the identity of a tag under re-addressing.

## 3. The delta

Subtracting §2:

1. **Collect's typing of a literal's position is narrower than the kernel's.**
   A constructor field, a let body, a case arm and a def's residual hand
   `none`; an argument slot is not instantiated by earlier arguments; an extern
   head has no type until `E327`. S1 and S3: 36 P and 10 M records (S1 35 P
   and 7 M, S3 1 P and 3 M).
2. **A nested literal's key does not survive its outer arm's re-addressing,**
   and `fob` refuses the outer first. S2, 1 record; PRB-138.
3. **A literal's stored-argument quantities are forced to 2,** so an erased
   domain becomes a stored field. S4 at e258, 1 record.
4. **A literal capturing an arrow is refused.** o5, no record in the tree.
5. **An unconverted literal site names no owner.** S4 at `unused`, whose leaf
   is C6b; the record clears with `LE83` and today carries no chain.
6. **A let binder bound to a literal or a constructor has no type in closure
   conversion,** so a literal capturing it is refused, and `E327` does not add
   either arm. a6 and a7, no record in the tree. Every shape needs it.

Not in the delta: `c9` (`tools/test/samples/e39/mods/e39-c09.chiral:8`), a
literal at an application head after `seal-erase` (below, under order); the
singleton projections, which `specialize-singletons` already rewrites.

**Does widening `collect` cover the four shapes?** It covers S1 and S3: hand
each checking position its type, instantiate the slot, and read the extern
types `E327` adds. It does not cover S2, because the miss there is in `rw`'s
lookup inside a re-addressed arm, not in collect, and relaxing `fob` exposes it
rather than fixing it. It does not cover S4: e258's site was collected and its
quantities are wrong after collection, and `unused`'s site was collected and its
arm fails under another cause.

## 4. The shapes

### Shape A: widen collect and patch `cs-lam`

Thread `expected` through every checking position in both `cwalk` and `rw`
(constructor fields from the data's field types, let bodies, case arms, a def's
residual), instantiate `callee-doms`, drop `fob`'s nested-lambda clause, carry
quantities on `cs-lam`'s domains, admit arrow captures, add an owner name to
`cs-lam` for `u-dsk-fam`, and give a nested literal a key that survives the
remap.

- **Costs.** About 170 lines in two walks that must stay identical. The last
  item has no clean form: Core has no slot for an identity, so a stable key
  means a side table keyed by walk order, which `arm-body`'s separate traversal
  does not share, or a tag smuggled through `c-ann`, which changes what `ty-of`
  reads (`closconv.chiral:495`).
- **Forbids.** Nothing written, once the key exists. It keeps two site kinds,
  two arm builders (`arm-body`'s two arms, `:1063-1080`) and two quantity rules.

### Shape B: lift every literal to a named global before collect

A pass, `lam-lift`, at `closconv-sig-x`'s entry, replaces each lambda literal
that is neither part of a def's leading chain nor the head of an application by
`(#(lam:<n>:<owner>) c1 … ck)`, the captures in order, and adds that global:
type `Pi` over the captures then the literal's arrow, body the captures'
binders then the literal's chain. Collect then sees a `k`-ary partial
application of a global, a `cs-g` site, which `E256` already registers
(`cwalk-app-head`, `closconv.chiral:801-810`), keys by name and count, builds
an arm for through `def-ctx` (`:1063-1068`), and rewrites to its constructor
(`rw-app-disp`, `:1264-1283`); `k = 0` is a function-value global, registered
by `fv-own` (`:820-826`) and rewritten by `rw-global` (`:1303-1312`).
`cs-lam` retires.

- **Costs.** One new pass of about 200 lines carrying the typing of §3 item 1
  once; `cs-lam` and its readers removed, about 150 lines. Every program that
  converts a literal today moves bytes, since its site's constructor and arm
  come from the `cs-g` path. A capture-free literal lifts to a bare global
  wherever it sat, so collect must form a nullary site at every value
  position, not only at an argument or a field (o9 against h9, step 7).
- **Forbids.** Nothing written. Each of §3's six items falls to the `cs-g`
  path: a field or polymorphic slot is typed once in `lam-lift`; a nested
  literal is lifted first and its outer's body holds a name, which the remap
  does not touch (h2); the quantities come from the telescope (h4r); an arrow
  capture is a parameter `dom->clo` retypes (h5); an excluded site is a global
  `u-dsk-fam` names; a let-bound capture is typed by `ty-of`'s two new arms
  (step 1).
- **Precedent.** MLton's identity-keyed lambdas lifted to functions; Reynolds's
  record set per abstraction; Johnsson's lifting; `specialize-singletons`'
  `#(lift:…)` in this tree.

### Shape C: keep `cs-lam`, key it by owner and ordinal

Number each literal in its owner during collect and key the site by
`(owner, n)`.

- **Costs.** The number must be found again by `rw`, including inside an arm
  built from a re-addressed copy of a body walked in another order. Carrying it
  in the term is Shape B's name without the global; carrying it outside is the
  side table of Shape A.
- **Forbids.** Nothing, and fixes S2 alone; S1, S3, S4 and o5 still need A's
  patches.

### Shape D: closures as code pointers

OCaml's and GHC's form (FD-149). Replaces `E256`'s sum, which `enforcement/N63`
chose over it (`docs/arcs/parts/enforcement-N63.md:270`). Out of reach.

The tree does not settle the shape: `cs-lam` exists beside `cs-g`, and
`specialize-singletons` lifts in one case.

## 5. The call

**Shape B.** It answers all six items with one mechanism the tree already
builds and trusts, removes the site kind whose key is the defect, and is the
published route (MLton, Reynolds). Shape A answers the same items with five
patches and still owes S2's key; C answers S2 alone.

### The pass, `lam-lift`

It runs in `closconv-sig-x` after `LE81`'s `arity-adapt` and before
`build-sigv`, every round, on the Sig the round receives (`closconv-sig-x`,
`closconv-driver.chiral:316-331`, called at
`lib/lowering/compile-front.chiral:558`); it does not read `ex`, so its names
are the same each round, as the constructor names are (`:173-175`).

1. **The walk.** Each def is walked from its leading chain, binders typed and
   quantified from its telescope, with a context of (quantity, type) per
   binder: a literal's parameters from its arrow, a `let` binder at the let's
   quantity and the type of its value, a case arm's binders from the field
   declarations of the arm's data type in `sig-datas`, field quantity included,
   each field type instantiated by the scrutinee type's arguments (a12). The
   type of a value is `ty-of`'s, with three changes in `closconv.chiral` that
   collect and `rw` read as well: an application's type is the head's
   codomain with its arguments substituted (`c-inst`, step 3) where today it
   is the bare peel (`:496-498`, a11); a literal is `I64` or `Str`; and a
   constructor application `(c-con h nm as)` is `(c-tcon h targs)`, `targs`
   solved from the field arguments as the kernel's `solve-con-params` solves
   them (`kernel.chiral:1454`, `:1482`), nil for a data type with no
   parameters (a6, a7). A type former's type is `Type`. With `E327`'s
   `c-prim`, `c-let` and `c-case` arms, every value the kernel infers for a
   let then has a type here.
2. **The expected type at each checking position**, as the kernel checks it
   (§2): the def's codomain after its chain at a residual, an annotation's type
   under it, an argument's slot from `callee-doms`, a constructor field's
   declared type, instantiated by the expected data type's arguments when the
   data has parameters, and the enclosing expected type at a let body, a case
   arm and a default. A scrutinee and a let's value get none; a literal there is
   annotated or the kernel refused it.
3. **`callee-doms` instantiates.** Each later domain is instantiated by the
   arguments before it (a Core substitution, `c-inst`, beside `remap`). Collect
   and `rw` read the same function. After this row its only reader of a slot
   there is `rw-global`'s slot-first try (`closconv.chiral:1303-1312`), whose
   constructor map is shared by every arity (`closconv-driver.chiral:241-243`),
   so its answer does not move.
4. **Lifting, innermost first.** A literal whose expected type is an arrow is
   peeled through annotations to the arrow's domain count. Its captures are its
   free indices, closed under the free indices of its arrow and of each
   capture's type, sorted outermost first. Each capture's parameter takes its
   context quantity, and 0 when it is type-kinded or occurs only in a type. The
   global `#(lam:<n>:<owner>)`, `n` the literal's preorder index in its
   top-level owner, gets type `Pi` over the captures at those quantities, then
   the literal's arrow re-addressed onto them, and a plain lambda chain over
   captures and parameters. Each lifted global passes through `arity-adapt`'s
   per-def step, so a literal shallower than its arrow is adapted as any def is.
   The literal is replaced together with the annotations it was peeled
   through, so at `k = 0` the site is a bare `c-global`, the form `fv-site`
   matches (`:831`). The captures are variables, so passing them evaluates
   nothing and no effect moves. A quantity-1 capture is passed once, at a
   quantity-1 domain whose field the site keeps (`gps`, `g-param-specs`, `:453-463`),
   as the literal held it once under `E260`'s marked arrow; a8 and h8 lower.
5. **What stays.** A literal at an application head is a redex, left for
   `LE57`'s `etd-app` (`docs/arcs/parts/lowering-and-emit-LE57.md:185-190`). A
   literal whose expected type or a capture's type `lam-lift` cannot read is
   left in place and reaches `lower.chiral:304` as today, with no new skip site.
   Step 1 types every value a let binds once `E327` lands, so until then the
   gap is a value under a primitive, a nested let or a case, `E327`'s
   (`LE62`), and a head literal is `LE57`'s.
6. **After the rewrite.** A lifted global that no rewritten body references,
   because its one occurrence became a constructor, is dropped before the
   lowering, by the reference walk the singleton prune uses (`sp-refd`,
   `specialize-singleton.chiral:211-226`, `E364`), so each literal's code is
   emitted once, in its arm, as with `cs-lam` today. One whose site `ex`
   excluded stays referenced and lowers as a function; its owner's refusal is
   the partial application, and `u-dsk-fam`'s `cs-g` arm names
   `#(lam:<n>:<owner>)` with its arm's cause.
7. **Collect at every value position.** A lifted global at `k = 0` sits where
   its literal sat. `cwalk-struct` gains a `c-global` arm calling `fv-own`, so
   a function-value global at a let's value or body, a case arm, a default, an
   annotation's term or a residual forms its nullary site as it does at an
   argument or a field, keyed by its own type as there (`:813-826`); and
   `cwalk-app` stops walking a global head as a value, since a head is a direct
   call and forms no site (`rw-app-disp`, `:1264-1269`). `rw-global` already
   rewrites a global at each of those positions (`:1233`, `:1303-1312`). A
   named global there lowers by the same arm, so h9 joins the fixtures at exit 6.

### What retires in the same build

`cs-lam`, `ckey-lam`, `reg-lam`, `lam-lit`, `lam-con`, `cwalk-descend`,
`lam-subst` and `cap-subst`, `fob` and `captys-ok` where only they read them,
`arm-body`'s and `site-dspecs`' `cs-lam` arms, `u-site-ok`'s `_` arm, and the
comment at `closconv-driver.chiral:200-202`; the exact set is read off callers
at SPEC time. `rw`'s and `cwalk`'s `expected` stays for `rw-global`.

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the shape | RESOLVED: B | §4; MLTONCC:240-244, :379, :515-516; FD-18; `docs/definitions/working-discipline.md`'s build rule (the tree did not settle it, so the pipeline ran) |
| 2 | the stage | RESOLVED: `closconv-sig-x`'s entry, after `arity-adapt`, every round | the types and both of the driver's arms are there (`closconv-driver.chiral:316-331`); `arity-adapt`'s push beta-reduces a cheap residual literal first (`lowering-and-emit-LE81.md` §5) |
| 3 | the name | RESOLVED: `lbl-lam n owner`, `#(lam:<n>:<owner>)`, beside `lbl-lift`; Phase 112 gains no row | `label.chiral`; `E310`'s unspellable prefix. A family the module spells through `lbl-shut` (`label.chiral:11`) has no old spelling a mutant could restore, and `E310` gives such a family no Phase 112 row (`docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md:61`) |
| 4 | the literal's expected type | RESOLVED: the kernel's checking positions, §5 step 2 | `kernel.chiral:1065`, `:1433-1465` |
| 5 | capture quantity | RESOLVED: the binder's own, 0 for a type-kinded or type-only capture | shard D, `field-erased?` (`closconv.chiral:691-697`) |
| 6 | dead lifted globals | RESOLVED: dropped by `sp-refd` after the rewrite | parity with `cs-lam`'s one copy; `E364` |
| 7 | the singleton's own body | RESOLVED: lifted like any def; `specialize-singletons` untouched | one mechanism; its `#(lift:…)` globals still serve the projections |
| 8 | a head-position literal | DEFERRED to `LE57` (`E323`, specced) | its `etd-app` R1 and R1' |
| 9 | a lifted global at `k = 0` outside an argument or a field | RESOLVED: collect forms a nullary site at every value position (step 7) | o9 lowers through `cs-lam` today and h9 is refused (§2, the audit's probes); `fv-own` keys a global by its own type at every caller (`closconv.chiral:813-826`) |
| 10 | a let binder's type | RESOLVED: `ty-of` instantiates an application and answers a literal and a constructor (step 1) | the kernel infers a let's value and solves a constructor's parameters from its fields (`kernel.chiral:1454`, `:1482`); a6, a7, a11, a12 |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E256`** is built. This row extends its admission to every literal and
  retires its `cs-lam` half; `E256`'s ledger and catalog cells are amended in
  the same build.
- **`LE81`** (C5, C9): build `LE81` first, so step 4 calls `arity-adapt` on
  each lifted global. With `LE82` first, a literal shallower than its arrow
  moves from C7 to C5 and the count does not grow; no census literal is
  shallow. The builds share `closconv.chiral` and land one at a time.
  `LE81`'s order note, that a manifest residual returning a literal rides
  `cs-lam` (`lowering-and-emit-LE81.md:403-405`), holds until this row
  builds; after it that literal is lifted at the residual's codomain (step 2).
- **`LE79`** (C6a, C6c): no logical dependency. Six `_wip` Voc roots
  (`p1a-01`, `p1a-03`, `p1a-05`, `p1a-06`, `flag2-ctl`, `v-nocap`) carry a C6a
  record on `compile-main` or `use` only because no family exists; the lifted
  literal's site makes one, so these clear under whichever row builds first.
  `LE79`'s audit records that with `LE79` first they skip as cascades on the C7
  literal (`lowering-and-emit-LE79.md:425-430`), which this row clears.
- **`E327`** (`LE62`, specced): `ok`'s literal sits under `seal-bld2`, whose
  type `ty-of` reads only once `E327` adds primitives. Build `E327` first; if
  this row lands first, `ok`'s two records stay at `lower.chiral:304`, owned
  by `E327`.
- **`LE83`** (C6b): `unused` clears when `use41`'s arm lowers.
- **`LE86`** (C10): e258's literal converts, and `compile-main` then
  cascades on `run`, whose `seal` with a variable block is C10.
- **`LE84`** (C8, C8x): `ok` then meets `bld-put` and `seal-bld2`, which have no
  native routine (`ERASEOP fill | bld-put`), the fixture-extern case.
- **`LE57`** (`E323`) and `c9`. `c9` is `((seal (=> I64 I64) (row) (lam (s u)
  (lam (x) (+ x 1)))) n)` (`e39/mods/e39-c09.chiral:8`); `seal-erase` puts the
  block's body in place of the call (`lib/lowering/upper/seal-erase.chiral:4-10`),
  leaving `((lam (x) (+ x 1)) n)`, a redex. Its home is `LE57`, whose `etd-app`
  sits at exactly that seat, after `seal-erase` and before the closure pass
  (`lowering-and-emit-LE57.md:142`, `:378`), and turns a lambda head into a let
  (R1, R1', `:185-190`). The head here is bare, and R1' needs the argument's
  quantity, which the block's type `A` gave and `seal-erase` drops; keeping
  `A` as an annotation on the placed body makes R1 apply. That is a revisit of
  `E323` with `c9` as its trigger, residue below. `lam-lift` does not lift a
  head literal, so the two never rewrite one redex.
- **`E367`**: this row's commit removes the C7 ledger-1 entries its gate
  clears and adds no skip site. `lower.chiral:304` stays in ledger 2, owned by
  this row until `E327` and `E323` (`LE57`) are built and neither the census
  nor this row's fixtures reach it, when it passes to `LE87` as an internal
  error.

### Which records clear

- **C7, P:** 37 of 39 clear: S1's 35, `reader`, `c15`. e258's `compile-main`
  leaves C7 and cascades on `run`'s C10 (`LE86`). `unused` stays until
  `LE83`, then clears; until then its record is a chain naming
  `#(lam:0:unused)` and `use41`.
- **C7, M:** 8 of 10 clear: `x64`'s 7, `c15`. `ok`'s two leave C7 with `E327`
  and meet `seal-bld2`'s missing routine (C8x, `LE84`).
- **C7 cascades, P 3:** `compile-main` over `reader` (`cn-nested-lam-bare`)
  and over `mk-a` (`p1a-06`) clear; `flag2`'s `compile-main` also applies
  `voc-draw`, a shallow projector past its arity, and clears with `LE81`.
- **The six `_wip` Voc entry records** above clear, with `LE79` or without it.
- **Not in the census, lowered here:** PRB-49's fixture, PRB-137's
  `_wip/cn-field-lam-bare.prog`, o1 to o5, a6, a7, and h9's named global at a
  let's value. o9, a8, a11 and a12 lower today and keep lowering.
- A cleared record is not a lowered def: the census records one skip per def,
  so §6's gate re-runs it.

## Position sweep

Not an exposed position. The pass builds no value from input, indexes nothing,
and crosses nothing: it renames a literal the kernel checked into a global no
program can spell. [[banks/attack-position]] holds no shard for it.

## 6. The mint packet

- **Elements:** one. The lifting, the slot typing it needs and the retirement of
  `cs-lam` constrain each other: the retirement is sound only once every
  literal `cs-lam` caught is lifted, and the lifting needs every literal typed.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  `| E<NN> | **Every lambda literal lowers through a lifted global**: lam-lift, at closconv-sig-x's entry after arity-adapt, replaces each lambda literal outside a def's leading chain and outside an application head by a partial application of a global #(lam:<n>:<owner>) over its captures, typed at the kernel's checking position (a field's declared type, an argument's slot with callee-doms instantiating the telescope, an annotation, a residual's codomain, a let body or case arm inheriting), captures closed under their types and quantified from their binders, a let-bound capture typed by ty-of instantiating an application and answering a literal and a constructor; collect sees cs-g sites only and forms a nullary site for a function-value global at every value position, so a field, a polymorphic or extern slot, a nested literal, an erased domain and an arrow capture all reach E256's sum; unreferenced lifted globals dropped after the rewrite; cs-lam, ckey-lam, reg-lam, lam-lit and lam-con retired | law | MLton's closure conversion, each lambda keyed by identity, named and lifted to a function (MLTONCC:240-244, :379, :515-516, FD-144); defunctionalization's one record set per abstraction (REYNOLDS:649-651, FD-18); lambda lifting (SELLAM:353, :307, FD-21) | IMPL | requirement 8 under the 2026-11-22 direction: cause C7 of LE-33, 39 P and 10 M records; takes over enforcement/N78 (PRB-49, PRB-137, PRB-138). Designed by lowering-and-emit/LE82 | SH |`
- **Ledger row:**
  `| E<NN> | closconv | design | Every lambda literal lowers through a lifted global: lam-lift (a new module beside closconv-driver, or in it) with c-inst, callee-doms' and ty-of's instantiation, ty-of's literal and constructor arms and cwalk-struct's c-global arm in closconv.chiral, lbl-lam in label.chiral, the sp-refd drop after the rewrite; cs-lam and its readers removed. Check: fixtures for o1 (a capturing literal in a field, exit 42), o2 (an inner literal capturing the outer's capture, 42), o3 (a literal at id's polymorphic slot, 42), o4r (a literal at a (0 s Region) domain, 5), o5 (a literal capturing an arrow, 7), PRB-49's Box fixture (7), _wip/cn-field-lam-bare and _wip/cn-nested-lam-bare (42), a6 (a literal capturing a let-bound integer, 42), a7 (a literal capturing a let-bound linear constructor, 42), o9 (a capture-free literal as a let's value, 6), h9 (a named global as a let's value, 6), a8 (E260's A1, a linear capture, 42), a12 (a capture bound by a parametric data's arm, 42); e310/p2_lift still prints v 2 101 with g lowered; x64 and listing lowered as their own roots; Phase 60 row V (prog/gate-seal.chiral:173, tools/test/run-tests.sh:416) re-pinned from lambda stays upper to the run/seal refusal; Phase 57's rows and mutant pins re-measured, R22's text amended to the named chain; mutants: no field typing reddens o1, no instantiation reddens o3, lifting outermost first, the inner literal left in the lifted body, reddens o2, quantities forced to 2 reddens o4r, no arrow capture reddens o5, no literal arm in ty-of reddens a6, no constructor arm reddens a7, no value-position site reddens o9 and h9, no unreferenced drop moves a literal-converting root's ELF size; the skip census re-run, C7 at unused alone in P until LE83 (e258 moved to a C10 cascade), and in M at ok's 2 until E327, then 0; compiler.prog's ELF size read before and after (the audit's hand-lift of x64: 2,183,551 to 2,187,647 B); the BUILD RULE at C2 == C3. Waits on nothing; E327 and LE81 first are preferred. | lowering-and-emit/LE82, enforcement/N78, E256, records/lowering-and-emit.md LE-33 | SH |`
- **Size:** about 280 lines added and 150 removed under `lib/`, four files:
  the pass about 200 (the walk with its expected types about 80, capture closure
  and re-addressing over `remap` about 50, the global's type and installation
  about 40, the drop through `sp-refd` about 15, the per-global `arity-adapt`
  call about 5); `c-inst`, `callee-doms`, `ty-of`'s instantiation and its
  literal and constructor arms about 65 and `cwalk-struct`'s `c-global` arm
  about 5 in `closconv.chiral`;
  `lbl-lam` 1 in `label.chiral`; the `cs-lam` retirement about minus 150 over
  `closconv.chiral` (`:655-678`, `:699-727`, `:754-758`, `:969-986`, `:1152-1175`,
  `:1199-1217`, arms at `:589`, `:1079`, `:1107`, `:1362`) and
  `closconv-driver.chiral` (`:150-153`, `:181-184`, `:200-211`); `:679-697`
  stays, since `cs-g` reads `field-erased?` and `kept-count`. Gate about
  200: fourteen fixtures under `tools/test/samples/` at about 8 lines each, a judge
  or rows added to Phase 57's, and the re-pins in `prog/gate-seal.chiral` and
  `prog/gate-closure-dispatch.chiral`. Basis: the functions named in §2, read
  in full, and the probes, which fix every fixture's text.
- **Blocking condition:** none.
- **Related:** [[arcs/parts/lowering-and-emit-LE79]],
  [[arcs/parts/lowering-and-emit-LE81]], [[arcs/parts/lowering-and-emit-LE57]],
  [[arcs/parts/enforcement-N63]], [[banks/erasure]].
- **Residue for the orchestrating session.**
  - `c9` is homed in `LE57` (`E323`): a revisit of `E323` with `c9` as its
    trigger, asking that R1 or R1' reach a bare head `seal-erase` leaves,
    either by `seal-erase` keeping the block's type as an annotation or by
    R1' reading the quantity from the seal's block type.
  - `compiler.prog` grows: `x64` lowers as a record of 39 fields, nine of them
    literals that become new nullary sites whose arms inline their bodies, 29
    globals that are sites today and `x-fin`, though nothing reaches `x64`.
    The DESIGN audit hand-lifted the nine in a scratch `lib/` (§2): C1 == C2,
    2,183,551 to 2,187,647 B (+4,096 B), sites 40 to 49, the self-compile 1.909
    s against 1.903 s over five runs each. `LE30`'s reachability prune is what
    removes `x64`; the gate measures the size.
  - The FD row recording MLton's identity-keyed, lifted lambdas is owed to a
    `research` run.
  - A bank shard for how a literal becomes a site is owed to [[banks/erasure]]
    after the build.

⚑ *2026-11-22: this design's cite of `LE81.md:403-405` (a residual returning a literal rides `cs-lam`) predates `LE81`'s rescope (LE-35); `LE81` no longer eta-expands, so that note no longer exists there.*

⚑ *2026-11-22: `c9`'s home here (`E323` through an R1 after `seal-erase`) is gone, since `E323` now runs before `seal-erase` (LE-36); `c9` is `LE91`'s.*

⚑ *2026-11-22: `records/probes/session-5ac3cc62-le82.tar.xz` was archived empty by the session's file filter; the probes o1-o5 and h1-h5 were recovered, re-run at HEAD and archived in `records/probes/session-5ac3cc62-e387-spec.tar.xz`.*
