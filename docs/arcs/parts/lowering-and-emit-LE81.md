---
row: lowering-and-emit/LE81
arc: lowering-and-emit
title: a def whose lambda chain is shorter than its type lowers, at its type's arity when the rest of its body is cheap and at its own depth otherwise, and a global applied past its arity applies the rest through the dispatcher
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE81: arity adaptation for defs shallower than their type

## 1. The obligation

Every def the kernel accepts lowers when its body is fewer lambdas deep than its
type has domains, and so does every application of a global at a count other
than the depth it lowers at. Today such a def is refused twice: closure
conversion keeps it out of the closure sum, and `compile-fn` refuses its body.
Its callers then fail as cascades, and a partial application of it stays a bare
partial application that `lower.chiral` refuses.

Serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`), under the
direction of 2026-11-22 (`docs/arcs/lowering-and-emit-arc.md:731-735`): the
refusal clause covers only a form with no meaning below the type check. Every
form here has one. The kernel's conversion admits eta
(`lib/typing/kernel.chiral:836-840`), so a def and its eta-expansion are the same
term to the checker. The row takes over `enforcement/N65`, whose probe f5,
`(pick (-> I64 I64) add2)`, is `tools/test/samples/e256_short_chain.prog` and
must exit 11 (`docs/arcs/enforcement-arc.md:619`).

## 2. What the tree holds

**Bank.** No bank names closure conversion, defunctionalization or arity.
[[banks/erasure]]'s annotation shard (`docs/banks/erasure.md:86`) is the tal-level
`TalTy` drop and does not reach Core's `c-ann`. A bank shard for arity and closure
dispatch is owed. This design rests on the live code and the measurements below.

**The eta pass already minted.** `E323` (`docs/elements/catalog.md:754`,
`docs/elements/ledger.md:576`, rung design) is `lowering-and-emit/LE57`'s element
(`docs/arcs/lowering-and-emit-arc.md:698`, roster `specced`), its SPEC audited
(`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md`, status `audited`)
and unbuilt, waiting on `E316`. It is a Term pass, `lowering/upper/eta-def`, after
`specialize-singletons` and `seal-erase`: every def short of its type's Pi spine,
depth read through annotations, gains the missing lambdas; an application moves
through a `let` or into `case` arms when every argument is a variable; an
annotated lambda at a call's head becomes a `let` (`LE61`, folded,
`docs/arcs/lowering-and-emit-arc.md:702`); every expanded global is re-checked by
the loader's `check`. Its gate pins `e256_short_chain` at 11 and `e256_chain_blame`
at 9, with `mach-galo` and `mach-gbnw` expanded (SPEC §1). Its expansion is
unconditional. LE-33 (`records/lowering-and-emit.md:310`) and this row's roster
entry name `enforcement/N65` as C5's owner and do not name `E323`.

**The inventory.** `records/lowering-and-emit.md` LE-33 (`:304-312`), archive
`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `INVENTORY.md` table
rows C5 and C9:

| cause | sites | P / M records | defs |
|---|---|---|---|
| C5 | `closconv-driver.chiral:183-193`, recorded at `:208`; `lower.chiral:473`, `strip-lams` `:218` | 95 / 241 direct, leaf of 30 / 31 cascade | P: `mach-galo`, `mach-gbnw`, `voc-draw`, `sh`, `pick` in 28 roots. M: 46, all 37 `mach-*` and 5 `alo-*` projectors among them, in 25 roots |
| C9 | `lower.chiral:319` (the inventory read it at `:315`); `:321` over-application measured 0 | 1 / 0 | `compile-main` of `e256_short_chain.prog` |

`LE79`'s design, minted `E384` (`docs/arcs/parts/lowering-and-emit-LE79.md:166`,
`:177-179`, `:405-408`, `:422`, `:425`), hands two more M records here: `voc-draw` in the two `_wip`
roots `p1a-31` and `p1a-32`, plus the two cascades under it.

**Three readers of lambda depth, and they disagree.**

| reader | Ann | used by | file:line |
|---|---|---|---|
| `peel-lams` | skips `c-ann` | `u-site-ok`, the site admission | `lib/lowering/upper/closconv.chiral:359-366`, `closconv-driver.chiral:181-184` |
| `peel-lam-exact` | stops at `c-ann` | `def-ctx`, so `rewrite-one` and `arm-body` | `closconv.chiral:518-527`, `:537-551`; `closconv-driver.chiral:288-289` returns the def unrewritten on `none` |
| `strip-lams` | skips `lc-ann` | `compile-fn` | `lib/lowering/upper/lower.chiral:218`, `:468-473` |

`voc-draw` in `p1a-31` is `(lam (v) (the (-> I64 I64) (lam (y) (case v ((voc d n) (d y))))))`
(`tools/test/samples/_wip/p1a-31-projector-eta.chiral:6`). `peel-lams` admits it,
`peel-lam-exact` finds one lambda and `def-ctx` answers `none`, so `rewrite-one`
leaves `(d y)` unconverted and `lower.chiral:336` refuses it as a higher-order
application. Measured below as s31 and s32.

**Arity is the type's domain count everywhere downstream.** `arity` counts
`peel-pi-doms` (`closconv.chiral:311-315`, `:445-450`), which flattens
`(-> Mach (-> I64 I64 (List Asm)))` to three domains. `compile-fn` seeds its
binders from the type's parameters and strips that many lambdas
(`lower.chiral:468-473`). `E256` keys a family by domain count
(`closconv.chiral:339-348`), gives each site `m` from its family key
(`closconv-driver.chiral:199`), and builds an arm by inlining the def body under
`m` lambdas (`closconv.chiral:1063-1068`). For a shallow body `arm-body` already
builds a call spine at the full type arity (`:1069-1078`), so the back half
expects a shallow def to be callable at its type's arity. `u-site-ok` refuses the
site before that path is reached (`closconv-driver.chiral:181-193`, the design's
row 6, `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:237-238`).

**Application at the wrong count.** `rw-app-disp` rewrites a variable head through
`(lbl-applyn n)` keyed by the argument count (`closconv.chiral:1253-1263`). A global
head is kept as a direct call; under its arity it becomes the site's constructor
when a site exists (`:1264-1283`), and above its arity it passes through unchanged.
`expr-args` then refuses `partial application` (`lower.chiral:319`) or
`over-application` (`:321`). `u-onebyone` is the one-at-a-time route through
`(lbl-applyn 1)` (`closconv.chiral:1459-1461`).

**Effects per arrow.** `pi-effs` reads one bit per arrow from its seat row
(`closconv.chiral:328-332`); the driver carries the row into Core at
`closconv-driver.chiral:48`.

**Order of passes.** `specialize-singletons` runs before closure conversion
(`lib/lowering/compile-front.chiral:20`, `:529`), `seal-erase` runs on its result
before closure conversion (`:529`), and `specialize-singletons` recognises a projector only in
its shallow form `(t-lam (t-case (t-var 0) [(c n (t-var k))]))`
(`lib/lowering/upper/specialize-singleton.chiral:96-112`). `closconv-sig-x`
(`closconv-driver.chiral:316-331`, called at `compile-front.chiral:558`) returns the
Sig untouched when no family is kept (`:324`). `stated-sig` is the driver's
existing channel for a lowering signature the type cannot express
(`closconv-driver.chiral:114`, `:249`).

**Gates that assert the refusal.** Phase 27, `tools/test/defunc-blame.sh`
(`tools/test/run-tests.sh:372`): `e256_short_chain` is its breaker (`:132`), rows R3
and R4 read `lambda chain shorter than its type` (`:24-33`, `:147`), and two mutants
edit `u-site-why`'s text (`:332`, `:359`). Phase 57, `tools/test/closure-dispatch.sh`
(`run-tests.sh:413`), runs `e256_short_chain` (E256 SPEC row R17,
`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:592`) and
`e256_chain_blame`, whose refusal source is `(def sh (-> I64 I64 I64) add2)`
(`tools/test/samples/e256_chain_blame.prog:8`). `E256`'s ledger cell states the
refusal (`docs/elements/ledger.md:509`).

**Probes, 2026-11-22**, `bin/chirality run` on the committed binary, all through
`tools/contain/contain.sh -m 1536`, peak 21 MB. Sources and outputs archived in
`records/probes/session-5ac3cc62-le81.tar.xz` under `probes/`. Row a1 is the
DESIGN audit's, source given in the row, file under the audit's scratchpad
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le81-audit/pr/`, owed archiving.

| probe | the def | result |
|---|---|---|
| p1 | f5 as committed: `pick` `(lam (B f) f)` | refused: `partial application`, `pick: lambda chain shorter than its type` |
| p2 | f5 with `pick` written `(lam (B f x) (f x))` | **exit 11** |
| p5 | `(def sh (-> I64 I64 I64) add2)`, called and passed | refused: `reference stays upper: sh` |
| p6 | the same with `sh` written `(lam (x y) (add2 x y))` | **exit 14** |
| q3 | projector `(lam (v) (case v ((voc d n) d)))`, two record values built | refused: `body is not a lambda chain` |
| q4 | the same written `(lam (v y) (case v ((voc d n) (d y))))` | **exit 31** |
| p8 | a shallow projector stored as a value in a record | refused: `voc-draw: lambda chain shorter than its type` |
| q8 | the same with the projector written two lambdas deep | **exit 42** |
| q11 | projector of an `=>` field, shallow | refused: `body is not a lambda chain` |
| q10 | the same written `(lam (v x) (case v ((e f) (f x))))` | **exit 41** |
| q9 | `(def ap2 (-> I64 I64 I64) (pick (-> I64 I64) add2))` over the 3-deep `pick` | refused: `body is not a lambda chain` |
| p7 | `ap2` written `(lam (x y) (pick (-> I64 I64) add2 x y))` | refused: `over-application` |
| q7 | `ap2` written `(let (h (pick (-> I64 I64) add2 x)) (h y))` | refused: `higher-order application` |
| r1 | `(def mk (=> I64 (-> I64 I64)) (lam (x) (let (z (inc x)) add1)))`, `inc` effectful | loads; refused: `body is not a lambda chain` |
| r2 | r1 written `(lam (x y) (let (z (inc x)) (add1 y)))` | **refused at load**: `effectful application at a pure seat` |
| r3 | `(def mk (=> I64 (=> I64 I64)) (lam (x) (let (z (inc x)) inc)))` | loads; refused: `body is not a lambda chain` |
| s31, s32 | `p1a-31`, `p1a-32` as committed, `voc-draw` with an annotation between its lambdas | refused: `higher-order application` |
| a1 | r3 written `(lam (x y) (let (z (inc x)) (inc y)))`, held once as `(let (h (mk 3)) (+ (h 1) (h 2)))` | **loads, exit 5**: the kernel admits the expansion at a `=>` residual, and `(inc 3)` runs at each of the two applications where the source runs it once |

What the probes settle: the hand-expanded form lowers today for every measured
shape (p2, p6, q4, q8, q10). An application of a global past its arity has no
lowering (p7). A def whose rest of body performs an effect exists, loads, and
cannot be expanded: under a pure residual arrow the kernel refuses the expanded
form (r2), and under an effectful one it accepts it and the effect runs once per
full application (a1).

**Prior art.** FD-149 (`records/findings.md:4984`) pins OCaml and GHC: a def
shallower than its type is a closure of its manifest arity, and over-application
calls it and applies the result (MPJCURRYJFP:283, :758-759; OCAMLCMMH:1725-1727).
Its bearing (b) names this row's capability as the published behaviour. GHC also
eta-expands a binding to its type's arity when the expansion duplicates no work
(the simplifier's cheapness test); that half is unpinned here and owed to a
`research` run. Searched: `records/findings.md` for `eta`, `arity`, `manifest`;
FD-149 is the only row that treats the fork.

## 3. The delta

1. **One depth.** The three readers disagree on an annotation between lambdas;
   the pass that adapts arity reads one depth and leaves a plain lambda chain.
2. **A lowering arity per def, chosen from the body.** Nothing chooses today. The
   back half assumes lowering arity equals type arity, and a shallow body breaks
   it at two sites.
3. **Eta-expansion where it is sound and free.** Nothing expands. The measured
   defs lower when expanded by hand.
4. **Manifest arity where expansion would move an effect or duplicate work.**
   r1 and r3 have no lowering and cannot get one by expansion. Nothing in
   closure conversion keys a site by anything other than its type's domain count.
5. **Over-application of a global.** No lowering; expansion produces it (q9 to
   p7), and so does manifest arity at every full-arity call.
6. **The refusal and its gates retire.** `u-site-ok`'s cause, `arm-body`'s
   shallow path, `compile-fn`'s `body is not a lambda chain` arm, and the Phase 27
   and Phase 57 rows built on them.

⚑ *DESIGN audit, 2026-11-22: items 1 and 3, and the retirements in item 6, are
`E323`'s minted and audited work (§2, the eta pass). This row's own delta over
`E323` is the cheap test that gates its expansion, manifest arity for the defs the
test declines (item 4), and the over-application split (item 5). How the gate
reaches `E323` is open, and the mint waits on it.*

Not in the delta: C9 as a cause of its own. Its one record is `pick`'s site kept
out of the sum (`closconv.chiral:1276-1278` finds no constructor), so it clears
with (3). After this row, `lower.chiral:319` is reached only by a site `ex` took
out for an arm that failed under another cause, which `u-dsk` already records
against that arm (`closconv-driver.chiral:204-210`).

## 4. The shapes

**A. Eta-expand every shallow def to its type's arity.** One Term pass on the
checked Sig before `collect`; `E323` as specced is this shape. Downstream nothing
changes: every invariant keyed on type arity becomes true. Cost: small, one pass.
Forbids: r1 stays refused, since its expansion is ill-typed (r2). r3's expansion
loads and runs its effect once per full application (a1), a program the source
did not write, with no refusal. A def that computes before returning a
function, `(lam (c) (let (t (build c)) (lam (x) (look t x))))`, recomputes `build`
on every application of a stored partial application, a cost change the source
did not write.

**B. Lower every shallow def at its manifest depth (OCaml's form, FD-149).** The
def lowers at its lambda depth `d` and returns a closure word; a full-arity call
becomes a call and a dispatch. Cost: every reader of a global's arity in closure
conversion and the lowering signature must read `d` where the type says `n`, for
all 51 measured defs. Forbids nothing semantically. It turns aliases and
projectors that now become direct code into closure traffic: `(sh 4 5)` becomes a
call returning `add2`'s constructor and a `(lbl-applyn 2)` dispatch, and `add2`
enters the closure sum in a program that had no closure.

**C. Expand where the rest of the body is cheap, manifest depth otherwise, and
split over-application.** A's pass for a cheap residual, B's keying for the rest.
Cost: A's pass plus B's plumbing restricted to the defs that need it, zero of them
in the tree today. Forbids nothing that loads.

The tree does not settle the shape: A is what the back half assumes
(`closconv.chiral:1069-1078`), B is what FD-149's sources do, and neither alone
lowers every form the kernel accepts.

## 5. The call

**Shape C.** A alone leaves r1 refused, which the direction rules out, runs r3's
effect at every application (a1), and
B alone puts closures where the source wrote direct calls. C keeps the source's
sharing and effect timing exactly and keeps the back half's invariant for every
def where it can hold.

**The pass, `arity-adapt`.** It runs on the Sig at the entry of `closconv-sig-x`,
before `build-sigv`, so the closure arm and the closure-free arm (`:324`) both ship
its output, and after `specialize-singletons`, so singleton projectors are still
seen in the shallow form `proj-idx` matches. For each def with type telescope
`x1..xn` and body:

1. **Depth.** Strip the leading lambdas, dropping every `t-ann` between them and
   above the first (the pass runs on the Term Sig, before `build-sigv`). The telescope already carries each dropped type, and the
   kernel checked the def against it. This clears s31 and s32: `voc-draw`
   becomes a plain two-lambda chain, `def-ctx` answers `some`, and `(d y)` is
   rewritten through `(lbl-applyn 1)`. Call the depth `d` and the rest of the body
   `R`.
2. **`d = n`.** Unchanged, annotations aside.
3. **`d < n` and `R` cheap.** Replace the body by `d + (n - d)` lambdas over
   `push(R, x(d+1) .. xn)`, where push is: into a lambda, substitute the next
   argument (a variable, so nothing is evaluated); into a `case` or `let`, push into
   each arm, default and body, the scrutinee and bound value untouched; into an
   annotation of a Pi, push into its term and annotate the result at the Pi's
   codomain over the pushed variables; anything else, apply it to the remaining
   arguments. New binders take the telescope's quantity and row.
4. **`d < n` and `R` not cheap.** The def's lowering arity is `d`. It lowers at
   its own depth and returns a closure word.

**Cheap** is syntactic and conservative: a variable, a literal, a type term, a
lambda, an annotation over a cheap term, a `case` whose scrutinee is a variable
and whose arms and default are cheap, a `let` whose bound value is a variable or
literal and whose body is cheap, or a global `g` applied to `k >= 0` cheap atoms
(variables, literals, type terms, cheap global references), where `d_g` is `g`'s
own lambda depth after step 1:

- `k < d_g`: a partial application of `g`'s source lambdas, which runs nothing.
- `k = d_g`, when `g` is itself expanded under this test: the source runs `g`'s
  cheap residual and nothing after it.
- anything else is not cheap. At `k > d_g` the source applies `g`'s residual to
  the surplus arguments, which runs whatever that residual is (`f` applied, in a
  `pick`-shaped `g`). At `k = d_g` with `g` not expanded the call runs `g`'s body.
  A reference to a global with `d_g = 0` that is not expanded is a call
  (`lower.chiral:296-301` lowers a reference to a parameterless def as
  `i-call`), so it is not an atom of a cheap term.

The set of expanded defs is the least fixed point: start with none, and expand a
def once its residual is cheap against the defs already expanded. A def that is
cheap only by assuming itself, `(def f (-> I64 I64 I64) (lam (x) (f x)))`, is
never expanded, so a stored `(f 1)` still diverges where the source diverges.
Every other application is not cheap, so an effectful `R` is never cheap and the
purity condition needs no test of its own. A `case` on a variable cannot trap:
the kernel refuses a non-exhaustive case (`kernel.chiral:1756`), and in this
strict language a variable is a value, so its scrutiny cannot diverge. A cheap `R`
performs no call, so delaying it from the `d`-th application to the `n`-th moves
no effect, no divergence and no work. The arguments pushed are variables, so no
argument's evaluation moves, and the scrutinee and bound value, which push leaves
in place, are evaluated before the application in both forms. Every measured def
is cheap: projectors (a case on a variable whose arm is a variable), `sh`
(`add2`, `d = 2`), `pick` (a variable), q9's `ap2` (`pick` at 2 of its 3
lambdas).

**Manifest arity in closure conversion (step 4).** `arity-adapt` returns the set of
defs it left at depth `d < n`. For each, every closconv reader of a global's arity
or telescope reads the telescope cut at `d` with an opaque word codomain: `arity`,
`def-ctx`, `g-param-specs`, and `ty-of` for the global applied at `k < d`
arguments, `k = 0` included, which is the key `collect` (`cwalk-app-head`,
`closconv.chiral:803-806`) and `fv-own` (`:822-824`) give a `cs-g` site and the
remainder `rw-app-disp` looks a constructor up by (`:1272-1276`), so the site's
family and its `m` are `d - k`. `ty-of` of the global applied at `k >= d`
arguments reads the full type peeled by `k`: the result of a call at `d` is the
residual arrow, so a caller holding it in a `let` applies it through
`(lbl-applyn j)` (`rw` types a `let` binder by `ty-of`, `:1235-1236`, and
`rw-app-disp`'s variable arm routes only an arrow, `:1255`). An opaque type
there would leave `(h 41)` unrouted. The driver
states the def's lowering signature, `d` parameters and a word return, through
`stated-sig`, as it does for the dispatchers (`closconv-driver.chiral:249`).
`rewrite-ty` maps the cut codomain to `lbl-clo`. `E256` then carries the rest
unchanged: an application at `j > d - k` arguments misses the exact arm of
`(lbl-applyn j)` (`u-in?` holds only `m = j`) and goes one at a time through
`(lbl-applyn 1)`; the saturating step runs the body, effects included, and returns
the residual closure, which the next step applies.

**Over-application of a global.** In `rw-app-disp`'s global arm, `g` applied to
`L(g) + j` arguments, `j >= 1`, becomes `(lbl-applyn j)` applied to `(g a1..aL)` and
the remaining `j` arguments when `j <= M`, and `u-onebyone`'s route through
`(lbl-applyn 1)` when `j > M`. The dispatcher is keyed by count alone, so no type of
the intermediate is needed (q7's `let` route is not taken). This covers q9's
expansion, manifest full-arity calls, and user over-application. If `LE83` settles a
different route for `j > M`, this split calls what `LE83` builds.

**What retires in the same build.** `u-site-ok`, `u-site-why`'s first arm and the
`sk-defunc` cause text `lambda chain shorter than its type`
(`closconv-driver.chiral:181-193`, `:208`): unreachable once every def's depth is
its lowering arity. `arm-body`'s `none` path (`closconv.chiral:1069-1078`):
`def-ctx` answers `some` for every def. `compile-fn`'s `none` arm
(`lower.chiral:473`) can then be reached only by a compiler fault and becomes an
internal error under `LE87`'s split, not a skip. `peel-lams` and
`peel-lam-exact` agree on every adapted def; their own reconciliation is left
alone since no other caller depends on the difference after this pass.

**A conformance check the build carries.** Every def `arity-adapt` expands is
re-checked by the kernel against its own type. The expansion is typing-preserving
by construction (eta at `kernel.chiral:836-840`, variable arguments only), so the
check catches a faulty push and an effect moved under a pure residual arrow (r2).
It does not see an effect moved under an effectful residual (a1 loads), work
repeated, or divergence moved. Those rest on the cheap test's syntax alone, and
the gate's fixtures carry them.

**Decisions disposed.**

- D1, the stage: RESOLVED, at `closconv-sig-x`'s entry. The type is known there,
  `specialize-singletons` has run, and both of the driver's arms carry the result.
- D2, expand or manifest: RESOLVED by the cheap test above. A cheap residual
  expands, anything else stays at its depth, so the source's sharing and effect
  timing are kept (requirement 8 asks that the def lower, and neither choice
  changes a value).
- D3, `j > M` in the split: RESOLVED to `E256`'s own one-at-a-time route
  (`closconv.chiral:1459-1461`), built (`docs/elements/ledger.md:509`). A route
  `LE83` changes later is a trigger for a revisit of this element.
- D4, the retired refusal fixtures: RESOLVED by the direction. `e256_short_chain`
  flips from refusal to exit 11 (N65's f5). `e256_chain_blame` keeps its blame
  chain only with a leaf that still refuses; the SPEC picks one from the causes
  left open at build time or flips the row to a positive, and re-homes Phase 27's
  two `u-site-why` mutants (`defunc-blame.sh:332`, `:359`).

No NEEDS-AUTHOR.

**`compiler.prog`.** `mach-galo` and `mach-gbnw` expand. `alloc-growing` holds them
as values (`lib/memory/alloc-growing.chiral:18-24`), so they become sites whose arm
inlines the expanded body. Whether the expanded body's `case m` then meets a
runtime `Mach` value depends on the `x64` record lowering, whose lambdas in fields
are `LE82`'s C7; the build's census re-run states which of the 30 cascades clear.

### Which records clear

- **C5 direct, P:** 95 of 95, five defs, all cheap.
- **C5 direct, M:** the four non-projector defs, and every projector in a root
  that builds a value of its record type. A projector in a root that builds none
  expands to a field application with no closure family; `LE79` builds the sum
  and `(lbl-applyn 1..M)` for every applied arity (`E384`, catalog row at
  `lowering-and-emit-LE79.md:451`),
  so with `LE79` built all 241 clear. With `LE81` built first, those records move
  from C5 to C6a and clear with `LE79`; the count of skipped defs does not grow.
- **`voc-draw`'s two M records from `LE79`**, and the two cascades under them:
  clear by step 1's annotation strip (s31, s32).
- **C5 cascades:** P 30 of 30 and M 31 of 31, each where C5 was its only leaf.
- **C9:** P 1 of 1, `pick`'s site entering the sum.
- **Not measured in the tree, lowered here:** r1 and r3 (manifest), q9 and p7
  (the split).

### Order

- **After `E256`**, built (`docs/elements/ledger.md:509`): N65's own order holds.
- **`LE79`** (`E384`): no logical dependency in either direction
  (`lowering-and-emit-LE79.md:405-408`). `LE79` first lets the M projectors clear
  in the same build. The builds share `closconv.chiral` and land one at a time.
  The two annotation strips are separate code at separate positions: `E384`
  strips an annotation over an applied head, `((the T g) 0)`, in `spine`,
  `app-head`, `cwalk-app-head` and `rw-app-disp` (`lowering-and-emit-LE79.md:280-284`,
  `:298-300`); step 1 strips one between a def's leading lambdas, before closure
  conversion reads the def. Neither position reaches the other. `E323`'s depth
  read through annotations is step 1's position.
- **`E323`**: the eta pass (§2). This row's expansion, step 1 and the retirements
  are its work; the order, and which element carries the cheap test, wait on the
  audit's open routing (§3).
- **`LE83`**: independent. This row's split for `j > M` uses `E256`'s route; `LE83`
  owns C6b and the dispatcher argument typing, and the split adopts its route if it
  changes one.
- **`E367`**: independent. Once its ledger exists, this row's commit removes the C5
  and C9 entries it clears and the two skip sites it retires; the M records that
  move to C6a before `LE79` keep the count level, so the ratchet never grows.
- **`LE82`**: no dependency. A cheap residual that is a lambda is beta-reduced by
  push, so no literal is left; a manifest residual that returns a lambda literal
  rides `E256`'s `cs-lam` sites, and any literal left unconverted is `LE82`'s.

## 6. The mint packet

⚑ *DESIGN audit, 2026-11-22: held. The rows below name the whole pass, and §3's
note gives `E323` items 1, 3 and 6. They are rewritten once the routing in §3 is
settled.*

**One element.** The cheap test, the expansion, the manifest keying and the
over-application split constrain each other: the split's threshold is the
lowering arity the test chooses, and the manifest keying exists for the defs the
test declines. They share one pass and one gate.

**Band:** `UNASSIGNED`. The arc holds no reserved block
(`docs/arcs/lowering-and-emit-arc.md`, header); the next free number at mint.

**`docs/elements/catalog.md` row:**

`| E<NN> | **Arity adaptation: a def shallower than its type lowers, and a global applied past its arity applies the rest.** arity-adapt, run on the checked Sig at closconv-sig-x's entry after specialize-singletons: annotations between a def's leading lambdas dropped; a def whose rest of body is cheap (variable, literal, type, lambda, case on a variable, let of an atom, a global applied to cheap atoms short of its own lambda depth or at it when that global is expanded, the expanded set a least fixed point) eta-expanded to its type's arity with the arguments pushed through lambda, case, let and annotation; any other shallow def lowered at its own depth, its closconv arity, def-ctx, parameter specs and site key read from the telescope cut there and its lowering signature stated; in rw-app-disp a global applied to more arguments than its lowering arity applies the rest through (lbl-applyn j), or one at a time past M. u-site-ok's refusal, arm-body's shallow path and compile-fn's lambda-chain skip retire | law | OCaml and GHC manifest arity with eval/apply over-application (MPJCURRYJFP:283, :758-759; OCAMLCMMH:1725-1727); the kernel's own eta conversion (lib/typing/kernel.chiral:836-840); FD-149 | published-pattern | requirement 8 under the 2026-11-22 direction: causes C5 and C9 of LE-33, 95 of 241 direct records plus 30 of 31 cascade, and enforcement/N65's f5 refused today; takes over enforcement/N65 | SH |`

**`docs/elements/ledger.md` row:**

`| E<NN> | closconv | design | Arity adaptation: arity-adapt in lib/lowering/upper/closconv-driver.chiral (annotation strip, cheap test, eta-expansion with push, manifest set) at closconv-sig-x's entry; closconv's arity, def-ctx, g-param-specs and collect's cs-g key reading the cut telescope for a manifest def, its stated-sig; rw-app-disp's over-application split in lib/lowering/upper/closconv.chiral; u-site-ok, u-site-why's first arm, arm-body's none path removed, compile-fn's none arm an internal error. Check: e256_short_chain exits 11; fixtures for an alias, a projector called and stored, an effectful-field projector, an annotated projector (p1a-31), an alias of a partial application (over-application), r1 and r3 (manifest, the effect run once per partial application, r3's effect observable since its expansion loads and returns the same value), an expensive residual applied twice through a stored partial application (its work run once), a self-recursive shallow def held as a stored partial application (never expanded, its divergence kept), a parameterless global as an atom (not cheap); every expanded def re-checked by the kernel; Phase 27 and Phase 57 rows on the retired refusal re-pinned; mutants: no cheap test (every shallow def expanded) reddens r1 at load and r3's effect count, no fixed point (the test assumes every def expanded) reddens the recursive fixture, no manifest keying reddens r1 and r3, no split reddens the over-application fixture, no annotation strip reddens p1a-31; the skip census re-run | lowering-and-emit/LE81, enforcement/N65, E256, FD-149, records/lowering-and-emit.md LE-33 | SH |`

The `E256` ledger cell's last sentence (`docs/elements/ledger.md:509`) and its
catalog cell are rewritten in the same build: a shallow def now lowers.

**Size.** Files: `lib/lowering/upper/closconv-driver.chiral` (the pass, about 90
lines: depth with annotation strip, cheap test, push with index shifting over the
existing `remap` helpers, the manifest set and its `stated-sig`; minus about 15 for
`u-site-ok` and `u-site-why`'s arm), `lib/lowering/upper/closconv.chiral` (cut
telescope in four readers and the site key, about 40; the split, about 20;
`arm-body`'s path, minus 10), `lib/lowering/upper/lower.chiral` (one arm to an
internal error, about 3). Gate: eight fixtures under `tools/test/samples/` at
about 8 lines each, a judge or rows added to Phase 57's, and edits to
`tools/test/defunc-blame.sh` and `tools/test/closure-dispatch.sh`, about 120 lines.
Total about 300 lines. Basis: the line counts of `E256`'s comparable pieces
(`u-arm` 15 lines, `u-subst` and helpers 25, `rewrite-one` 12) and the probes,
which fix every fixture's text.
