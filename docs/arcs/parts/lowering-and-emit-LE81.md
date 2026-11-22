---
row: lowering-and-emit/LE81
arc: lowering-and-emit
title: a def that E323 leaves shallower than its type lowers at its own lambda depth, a global applied past the depth it lowers at applies the rest through the dispatcher, and an annotation between a def's leading lambdas is dropped
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE81: manifest arity for the shallow defs E323 declines

## 1. The obligation

Every def the kernel accepts lowers when its body is fewer lambdas deep than its
type has domains and `E323` leaves it so, and every application of a global at
more arguments than the depth it lowers at lowers too. `E323` expands a shallow
def only when its residual is cheap
(`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md:211-244`) and hands
every other one here (`:399-409`). Today such a def is refused twice: closure
conversion keeps it out of the closure sum, and `compile-fn` refuses its body.
Its callers then fail as cascades, and a call of it at its type's arity is an
over-application that `lower.chiral` refuses.

Serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`), under the
direction of 2026-11-22 (`docs/arcs/lowering-and-emit-arc.md:732-736`): the
refusal clause covers only a form with no meaning below the type check. Every
form here has one. The row takes over `enforcement/N65`
(`docs/arcs/enforcement-arc.md:619`). N65's probe f5,
`tools/test/samples/e256_short_chain.prog`, exits 11 under `E323`, whose
expansion of `pick` it is (Phase 123 R15, SPEC `:281`); the defs N65's wanted
clause covers beyond `E323`'s cheap residuals are this row's.

## 2. What the tree holds

**Bank.** No bank names closure conversion, defunctionalization or arity.
[[banks/erasure]]'s annotation shard (`docs/banks/erasure.md:86`) is the tal-level
`TalTy` drop and does not reach Core's `c-ann`. A bank shard for arity and closure
dispatch is owed. This design rests on the live code and the measurements below.

**The eta pass, revisited.** `E323` (`docs/elements/catalog.md:754`,
`docs/elements/ledger.md:576`) is `lowering-and-emit/LE57`'s element
(`docs/arcs/lowering-and-emit-arc.md:698`), SPEC audited 2026-11-18 and again
2026-11-22 under `records/lowering-and-emit.md` LE-34 (`:314-321`; SPEC §7,
`:445-496`), unbuilt, waiting on `E328` and `E316` (SPEC `:165-168`). It owns:

| work | SPEC |
|---|---|
| the depth read through annotations, `etd-peel` | `:82`, `:212-213` |
| eta-expansion to the type's arity of a def whose residual is cheap; the expanded set `E` a least fixed point | `:211-244` |
| the three clauses `LE81`'s first rule lacked: a global head lands at no more than `L_g` arguments, a variable head takes one pushed argument, an extern counts by its Pi spine | `:222-224`, `:238-240` |
| push through `let` and `case`, the redex `let` (`LE61`, folded), the kernel re-check | `:202-210`, `:255-257` |

A def with `d < n` outside `E` passes with `etd-rw` alone (`:243-244`). Under the
test, `E323` expands `pick`, `sh`, `drv2`, `drv`, `ops-f`, `voc-draw`, `close2`,
`tag2`, `L5`'s `g` and `k2` (`:143-148`), and the seven one-push Mach projectors
`mach-pro`, `mach-ret`, `mach-lsc`, `mach-lsb`, `mach-dat`, `mach-tca`, `mach-clb`
(`:261`, `:483-486`). It declines `pj`'s `get-f`, `mach-galo`, `mach-gbnw`, `L3`'s
`f` (`:148-150`) and the defs of Phase 123's R19 to R23 (`:285-291`). Its handoff
(`:399-409`): the pass produces no over-application of a global, since a pushed
call lands at no more than its head's `L_g`; `etd-def` rebuilds the chain only of
a def in `E`, so `voc-draw` in `p1a-31` and `p1a-32` is untouched; and this row
needs no cheap test, since a shallow def outside `E` is this row's by definition.

**What the handoff counts in the tree.** `lib/lowering/mach/mach.chiral:71-148`
holds 39 projectors over `Mach`, 38 of them shallow (`mach-fin`, `:97`, returns a
list). Seven take one pushed argument and `E323` expands them. The other 31 take
two to four, `mach-galo` three and `mach-gbnw` two (`:141-144`). The five `alo-*`
projectors over `Alloc` take two to four (`lib/memory/alloc.chiral:26-35`). Each
of these 36 projectors is declined and lowers here at depth 1.

**The inventory.** `records/lowering-and-emit.md` LE-33 (`:304-312`), archive
`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `INVENTORY.md` table
rows C5 and C9:

| cause | sites | P / M records | defs |
|---|---|---|---|
| C5 | `closconv-driver.chiral:183-193`, recorded at `:208`; `lower.chiral:473`, `strip-lams` `:218` | 95 / 241 direct, leaf of 30 / 31 cascade | P: `mach-galo`, `mach-gbnw`, `voc-draw`, `sh`, `pick` in 28 roots. M: 46, all 37 `mach-*` and 5 `alo-*` projectors among them, in 25 roots |
| C9 | `lower.chiral:319` (the inventory read it at `:315`); `:321` over-application measured 0 | 1 / 0 | `compile-main` of `e256_short_chain.prog` |

Read against `E323`'s split: in P, `sh`, `pick` and the shallow `voc-draw` go
with `E323`, and `mach-galo` and `mach-gbnw` come here. In M, the seven one-push
Mach projectors go with `E323`, every other `mach-*` and the five `alo-*` come
here, and the four non-projector defs fall by `E323`'s test. `INVENTORY.md`
names none of the four and gives no record count per def. C9's one record is
`pick`'s site kept out of the sum (`closconv.chiral:1276-1278` finds no
constructor), and it clears with `E323`'s expansion of `pick`.

`LE79`'s design, minted `E384` (`docs/arcs/parts/lowering-and-emit-LE79.md:166`,
`:177-179`, `:405-408`, `:422`, `:425`), hands two more M records here: `voc-draw`
in the two `_wip` roots `p1a-31` and `p1a-32`, plus the two cascades under it.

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
application. Measured below as s31 and s32. Its depth through the annotation is
its type's two, so `E323` counts it as no shallow def.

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
`(lbl-applyn 1)` (`closconv.chiral:1459-1461`). A reference to a parameterless
def lowers as a call with no arguments (`lower.chiral:296-301`).

**Effects per arrow.** `pi-effs` reads one bit per arrow from its seat row
(`closconv.chiral:328-332`); the driver carries the row into Core at
`closconv-driver.chiral:48`.

**Order of passes.** `specialize-singletons` runs before closure conversion
(`lib/lowering/compile-front.chiral:20`, `:529`), `seal-erase` runs on its result
before closure conversion (`:529`), and `E323`'s `eta-defs` will run on
`seal-erase`'s result in `front-load` (SPEC `:255-257`). `closconv-sig-x`
(`closconv-driver.chiral:316-331`, called at `compile-front.chiral:558`) returns
the Sig untouched when no family is kept, and its closure-free arm returns no
stated signature, `(ccout s nil dsk)` (`:324`). `stated-sig` is the driver's
channel for a lowering signature the type cannot express (`:114`, `:249`), read
back per def at `compile-front.chiral:245-270`.

**Gates that assert the refusal.** After `E323`'s step 3, Phase 27 and Phase 57
read let-headed refusals (SPEC `:321-337`). Phase 123's R4 (`pj`), R7 (`L3`) and
R19 to R23 read a declined def's refusal, and this row's build flips each to what
the source computes (SPEC `:277-291`). `E256`'s ledger cell states the refusal
(`docs/elements/ledger.md:509`).

**Probes, 2026-11-22**, `bin/chirality run` on the committed binary, all through
`tools/contain/contain.sh -m 1536`, peak 21 MB. Sources and outputs archived in
`records/probes/session-5ac3cc62-le81.tar.xz` under `probes/`. Row a1 is the
DESIGN audit's, archived in `records/probes/session-5ac3cc62-le81-audit.tar.xz`
under `le81-audit/pr/` (`E323` SPEC `:150-153`). Rows v1 and v2 are the second
DESIGN audit's, peak 20 MB, archived in
`records/probes/session-5ac3cc62-le81-audit2.tar.xz` under `le81-audit2/pr/`.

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
| v1 | `add1` held in a `let` and applied, `(let (h add1) (+ (h 1) (ap (add2 3) 4)))`, passed as an argument nowhere; `(add2 3)` gives the program a family | refused: `reference stays upper: add1` |
| v2 | v1 with `(ap add1 5)` added, so `add1` is also an argument | **exit 15** |

What the probes settle: the hand-expanded form lowers for every measured cheap
shape (p2, p6, q4, q8, q10), and each of those is `E323`'s. An application of a
global past its arity has no lowering (p7, q7). A def whose residual performs an
effect cannot be expanded: under a pure residual arrow the kernel refuses the
expanded form (r2), and under an effectful one it accepts it and the effect runs
once per full application (a1). r1, r3 and q9's `ap2` are declined by `E323`'s
test (`ap2` applies `pick` at four arguments over `L_pick = 3`) and have no
lowering today. An arrow-typed global gets a closure only where `collect`
registered its nullary site, and `collect` registers one for an argument or a
constructor field alone (v1, v2): a residual that returns a bare global, `add1`
in r1 and `eff` in R19, R22 and R23, has no closure to return.

**Prior art.** FD-149 (`records/findings.md:4984`) pins OCaml and GHC: a def
shallower than its type is a closure of its manifest arity, and over-application
calls it and applies the result (MPJCURRYJFP:283, :758-759; OCAMLCMMH:1725-1727).
Its bearing (b) names this row's capability as the published behaviour. GHC's
cheap eta-expansion, the other half, is `E323`'s, pinned as `NMGHCPREP` under
FD-236 (SPEC `:385-393`). Searched `records/findings.md` for `eta`, `arity`,
`manifest`, `over-application`, `evaluation order`: FD-149 is the only row that
treats manifest arity or over-application. The order in which OCaml and GHC
evaluate an over-application's surplus arguments against the call is unpinned,
owed to a `research` run.

## 3. The delta

Over `E323` as audited:

1. **Manifest arity for every def `E323` leaves with `d < n`.** Closure conversion
   keys a site only by its type's domain count, and the lowering signature reads
   the type. A def at depth 0 (q9's `ap2`, R21's `look`) has no site at all: a
   reference to it is a call. A residual that returns a bare global has no
   closure to return, since `collect` registers a global's nullary site only as
   an argument or a field (v1).
2. **Over-application of a global.** No lowering (p7). The full-arity call of
   every manifest def is one.
3. **One depth for a def `E323` leaves.** The three readers disagree on an
   annotation between leading lambdas (s31, s32), and `etd-def` rebuilds only the
   chains of `E`.
4. **The refusal and its gates retire.** `u-site-ok`'s cause, `arm-body`'s
   shallow path, `compile-fn`'s `body is not a lambda chain` arm; Phase 123's
   rows on declined defs flipped, and the Phase 123 mutants whose falsifiers this
   build removes re-aimed.

Not in the delta: eta-expansion, the cheap test and its fixed point, push, the
redex `let` and the re-check, all `E323`'s. C9, which clears with `E323`. After
both builds, `lower.chiral:319` is reached only by a site `ex` took out for an arm
that failed under another cause, which `u-dsk` already records against that arm
(`closconv-driver.chiral:204-210`).

⚑ *DESIGN audit, 2026-11-22, BLOCKED: this delta held the cheap test, the
eta-expansion and the depth read, which `E323` already owned unconditionally.
LE-34 moved the cheap test into `E323` with three corrections; LE-35 narrows this
row to manifest arity, the split and the strip of a def `E323` leaves.*

## 4. The shapes

For a def `E323` declines:

**A. Expand it anyway.** Ruled out by a1 (`E323` SPEC `:29-35`): the residual's
effect runs at each application of a stored partial application, a program the
source did not write, and r1's expansion does not load (r2).

**B. Lower it at its manifest depth (OCaml's form, FD-149).** The def lowers at
its lambda depth `d` and returns a closure word; a full-arity call becomes a call
and a dispatch. Cost: every reader of a global's arity in closure conversion and
the lowering signature reads `d` where the type says `n`, for the declined set
alone. Forbids nothing that loads. Closure traffic appears only where `E323`
found the source's sharing or effect timing at stake.

**W. Worker and wrapper.** A worker at depth `d` and a wrapper at type arity that
calls it and applies the rest. A stored partial application of the wrapper
holding `j` arguments, `d < j < n`, re-runs the worker's residual at each use,
which is a1's defect moved into a generated def. Ruled out.

Refusing the def is ruled out by the direction (`docs/arcs/lowering-and-emit-arc.md:736`).
The strip of an annotation between leading lambdas has one position and no fork.

## 5. The call

**Shape B, for exactly the defs `E323` leaves with `d < n`.** Plus the strip, and
the split for every global applied past the depth it lowers at.

**The pass, `arity-adapt`.** It runs on the Sig at the entry of `closconv-sig-x`,
before `build-sigv`, every round, so it sees `E323`'s output and both of the
driver's arms ship its result. `E387`'s `lam-lift` calls its per-def step on each
global it lifts (`docs/arcs/parts/lowering-and-emit-LE82.md:423-424`). For each
def with type telescope `x1..xn` and body:

1. **Depth.** Strip the leading lambdas, dropping every `t-ann` whose term is a
   leading lambda; an annotation over the residual stays. The telescope already
   carries each dropped type: the kernel checked the lambda under the annotation
   at a type it found convertible with the telescope's codomain, so the bare
   lambda checks against the codomain itself. This clears s31 and s32: `voc-draw`
   becomes a plain two-lambda chain, `def-ctx` answers `some`, and `(d y)` is
   rewritten through `(lbl-applyn 1)`. Call the depth `d`. It is the depth
   `E323`'s `etd-peel` reads, one annotation whose term is a lambda looked
   through at each step (SPEC `:212-213`), and `E323`'s `R1` to `R4` replace an
   application with a `let` or push into one and add no leading lambda, so the
   defs with `d < n` here are exactly the shallow defs `E323` left outside `E`.
2. **`d = n`.** Unchanged, annotations aside. Every def in `E` is here, as
   `etd-def` left it.
3. **`d < n`.** The def joins the manifest set. It lowers at depth `d` and returns
   a closure word. No test chooses (SPEC `:408-409`).

**Manifest arity in closure conversion (step 3).** For each def in the manifest
set, the closconv readers of a global's lowering arity read the telescope cut at
`d` with an opaque word codomain: `arity`, `def-ctx`, `g-param-specs`, and the
site key, the remainder after `k < d` arguments that `collect` gives a `cs-g`
site (`cwalk-app-head`, `closconv.chiral:803-806`; `fv-own`, `:822-824`, at
`k = 0`) and that `rw-app-disp` (`:1272-1276`) and `gcon-try` look its
constructor up by, so the site's family and its `m` are `d - k`. `ty-of` is not
cut: it reads the full type peeled by `k` for every `k`, since it types what
holds the value, a `let` binder (`:1235-1236`), a callee domain (`callee-doms`,
`:512-516`) and a variable head (`:1253-1256`), and a holder applies the value
at up to `n - k` arguments through `(lbl-applyn j)`. Cut there, an application
of a held partial past `d - k` would fail `rw-app-disp`'s count test (`:1256`)
and stay unconverted, and `collect` would poison the family (`cwalk-app-head`,
`:794-798`). At `d = 0` no `k` is below `d`: `fv-own` registers and `gcon-try`
finds no site for the def, and a reference to it stays a global, which lowers as
a call (`lower.chiral:296-301`) returning the closure word.

The residual's closure has to exist. `collect` registers a nullary `cs-g` site
for a global in an argument or a constructor field alone (`scan-fvargs`,
`fv-site`, `:828-832`); `cwalk-struct`'s default registers nothing (`:769`), and
`rw-global` converts a global only by that site's key. A residual returning a
bare global, `add1` in r1 and `eff` in R19, R22 and R23, would stay a reference
and refuse (v1, against v2). So `collect` registers the nullary site of an
arrow-typed global at every position `cwalk` reaches but an application's head
(`cwalk-app` walks the head through `cwalk`, so the head is excluded by name): a
body's, arm's or default's result, a `let`'s bound value, an annotation's
term. It keys by the global's site key, as `fv-own` does, registers only where
that key is an arrow, so a depth-0 manifest def, whose key is the opaque word,
stays a call, and `rw-global` converts it by the same key. The rule is per position and serves any
def; v1 lowers under it too.

The driver states the def's lowering signature through `stated-sig`: a word for
each kept binder among the first `d` and `(some (nt-word))` returned, as the
dispatchers' statement is (`closconv-driver.chiral:249`), and it installs the
def's type cut at `d`, its codomain spelled `(t-type 0)` as a dispatcher's word
position is (`closconv.chiral:1464-1467`, `compile-front.chiral:258-262`).
`peel-def` takes the erased positions from the installed
type (`compile-front.chiral:270-272`) and `compile-fn` strips the kept and erased
binders together (`lower.chiral:470-472`), so the body strips at exactly `d`; `d`
words over the full type would count every erased binder twice and refuse the
body. Statement and cut type ride `ccout` in both arms: the closure-free arm
(`:324`) gains the manifest set's statements in its nil slot and returns the Sig
with their types cut. A manifest projector's body is a `case` returning a field
variable and applies nothing, so it lowers in a root with no closure family.
`E256` then carries the rest unchanged: an application at `j > d - k` arguments
misses the exact arm of `(lbl-applyn j)` (`u-in?` holds only `m = j`) and goes
one at a time through `(lbl-applyn 1)`; the saturating step runs the body,
effects included, and returns the residual closure, which the next step applies.

**Over-application of a global.** In `rw-app-disp`'s global arm, `g` applied to
`L(g) + j` arguments, `j >= 1`, where `L(g)` is the depth `g` lowers at, becomes
`(lbl-applyn j)` applied to `(g a1..aL)` and the remaining `j` arguments when
`j <= M`, and `u-onebyone`'s route through `(lbl-applyn 1)` when `j > M`. Every
argument that is no atom in `E323`'s sense (SPEC `:227-228`: a variable, a
literal, a type term, a global lowering at depth 1 or more, an extern with a Pi
spine), the first `L` among them, is bound by a `let` ahead of the call, in
source order, at its domain's quantity read off `g`'s full type, so an erased one
stays erased. Every argument is then evaluated left to right before any
application runs, the order `(lbl-applyn j)` gives a variable head
(`closconv.chiral:1253-1263`) and `expr-args` gives a direct call
(`lower.chiral:317-326`). Binding the surplus alone would evaluate it ahead of
`a1..aL`. The dispatcher is keyed by count alone, so no type of the intermediate
is needed (q7's `let` route goes unused). `collect` records `j` as an applied
arity, so `E384`'s `M` (`lowering-and-emit-LE79.md:451`) covers it, and in a
root with no kept family `E384` synthesizes the dispatchers over an empty sum
(Order, below). This covers a manifest def's
full-arity call, p7, and user over-application; `E323`'s pushes produce none
(SPEC `:402-404`). If `LE83` settles a different route for `j > M`, this split
calls what `LE83` builds.

**What retires in the same build.** `u-site-ok`, `u-site-why`'s first arm and the
`sk-defunc` cause text `lambda chain shorter than its type`
(`closconv-driver.chiral:181-193`, `:208`): unreachable once every def's depth is
its lowering arity. `arm-body`'s `none` path (`closconv.chiral:1069-1078`):
`def-ctx` answers `some` for every def. `compile-fn`'s `none` arm
(`lower.chiral:473`) can then be reached only by a compiler fault and becomes an
internal error under `LE87`'s split. `E315` step c's item 6 loses its
last subject (`E323` SPEC `:90`, `:398`). `peel-lams` and `peel-lam-exact` agree
on every adapted def; their own reconciliation is left alone since no other
caller depends on the difference after this pass.

**What the build checks.** The strip is the pass's one change to a body and it
preserves typing (step 1), so no def is re-checked here; `E323`'s re-check covers
every body it rewrote. The cut type is installed for the lowering alone, as a
dispatcher's word-spelled type is, and the closure pass's output is installed
structurally, never re-checked (`closconv-driver.chiral:13-17`). A manifest def runs its body at the `d`-th application, as
written, so its effects, sharing and divergence are the source's by construction,
and the gate's fixtures carry them: R19 runs `eff 3` once per stored partial
application, R20 diverges. A depth-0 manifest def runs its body at every
reference, as every parameterless def does today (`lower.chiral:296-301`, `k5` in
R21): the work repeats per reference and no effect can, since a global's body is
checked at `seat-none` (`lib/module/loader.chiral:402`, `:441`), where an
effectful application is refused (r2). A reference evaluates the body once, held
or applied, which is what unfolding the global gives, divergence included.

**Decisions disposed.**

- D1, the stage: RESOLVED, at `closconv-sig-x`'s entry, every round, after
  `E323`'s pass in `front-load`. The type is known there and both of the
  driver's arms carry the result (`closconv-driver.chiral:316-331`, called at
  `compile-front.chiral:558` with each round's exclusions, `:172-174`; `E323`
  SPEC `:255-257`).
- D2, expand or manifest: RESOLVED by `E323`'s test (SPEC `:211-244`). Every def
  it declines is manifest here, and this row holds no test of its own.
- D3, `j > M` in the split: RESOLVED to `E256`'s own one-at-a-time route
  (`closconv.chiral:1459-1461`), built (`docs/elements/ledger.md:509`). A route
  `LE83` changes later is a trigger for a revisit of this element.
- D4, the retired refusal fixtures: RESOLVED. `e256_short_chain` (R15) and
  `e256_chain_blame` (R17) and Phase 27's breaker are `E323`'s (SPEC `:281-282`,
  `:323-330`). This row re-pins Phase 123's R4, R7 and R19 to R23 at the values
  `E323` lists (`:289-291`) and re-aims the mutants this build disarms (the gate,
  below).
- D5, the order of a split's arguments: RESOLVED, a `let` ahead of the call for
  each one that is no atom, the first `L` included, so a global head, a variable
  head (`closconv.chiral:1253-1263`) and a direct call (`lower.chiral:317-326`)
  evaluate arguments in the same order, left to right before any application.

No NEEDS-AUTHOR.

**`compiler.prog`.** ⚑ *2026-11-22: this said `mach-galo` and `mach-gbnw` expand
and that zero defs in the tree need manifest arity. `E323`'s cheap test declines
both (three and two arguments pushed into a field variable, SPEC `:135-141`,
`:261`), and 34 more `mach-*` and `alo-*` projectors with them (§2), so all 36
lower here at depth 1.* `alloc-growing` holds the two as values
(`lib/memory/alloc-growing.chiral:18-24`), so each is a `cs-g` site at `k = 0`,
family 1 under the cut key. The `Alloc` fields' consumers apply them at the
fields' flattened arities, four and three, past the family's one, which `E256`
takes one at a time. Whether a runtime `Mach` value reaches them depends on the
`x64` record's lowering, whose lambdas in fields are C7 (`E387`), and on
`specialize-singletons`; the census re-run states which of the 30 P cascades
clear. `E323`'s build leaves both refused and its first agreement at
`C1 == C2` (SPEC `:259-264`). Once they lower, the compiler's emission moves:
generations until two consecutive agree, a stop at `C4`, and the SPEC measures
the expected agreement in its step 0.

### Which records clear

- **C5 direct, P:** `mach-galo` and `mach-gbnw` here; `sh`, `pick` and the
  shallow `voc-draw` with `E323`. The archive gives no record count per def; the
  census re-run on `E323`'s promoted binary is this row's baseline.
- **C5 direct, M:** every `mach-*` projector taking two or more arguments and the
  five `alo-*` here, each projector's own record in any root, family or not; the
  seven one-push Mach projectors with `E323`; the four non-projector defs by
  `E323`'s test, named by the re-run. A full-arity caller of a manifest projector
  in a root with no family lowers through the dispatchers `E384` synthesizes over
  an empty sum, its surplus an applied arity.
- **`voc-draw`'s two M records from `LE79`**, and the two cascades under them:
  clear by step 1's strip (s31, s32).
- **C5 cascades:** P 30 and M 31, each with the element that clears its leaf;
  `alloc-growing`'s with `mach-galo` and `mach-gbnw` here, as far as the `x64`
  lowering lets the chain reach.
- **C9:** with `E323`.
- **Not measured in the tree, lowered here:** r1, r3 (Phase 123's R19), q9
  (manifest at depth 0, then the split), p7 (the split), `pj` and `L3` (R4, R7),
  R20 to R23.

### Order

- **After `E256`**, built (`docs/elements/ledger.md:509`): N65's own order holds.
- **After `E323`**, which waits on `E328` and `E316` (SPEC `:165-168`, `:414-415`).
  The manifest set is what `E323` leaves. Built first, this row would lower every
  shallow def at its depth, the cheap ones included, with closure traffic where
  `E323` gives direct code.
- **After `LE79`** (`E384`), which waits on nothing (`docs/elements/ledger.md:637`).
  ⚑ *Second DESIGN audit, 2026-11-22: this read "no logical dependency", as
  `lowering-and-emit-LE79.md:405-408` still does.* The cut key shrinks a manifest
  def's family below the arity its holders apply: in R4, `get-f`'s closure keys
  family 1, `pj`'s two-argument fields family 2, so `M` from families is 2, and
  `use` applies its parameter at three (`(p r 20 2)`), which finds no
  `(lbl-applyn 3)` and stays unconverted (`closconv.chiral:1256-1260`); the
  variable-head arm has no one-at-a-time fallback. `E384`'s `M` reads applied
  arities (`lowering-and-emit-LE79.md:451`), and its synthesis with no kept family
  gives the dispatchers a full-arity call's split needs in a root whose closures
  all arrive from outside, the census's M roots. The split's surplus is then one
  more applied arity in `collect`'s record. The two annotation
  strips are separate code at separate positions: `E384` strips an annotation over
  an applied head, `((the T g) 0)`, in `spine`, `app-head`, `cwalk-app-head` and
  `rw-app-disp` (`lowering-and-emit-LE79.md:280-284`, `:298-300`); step 1 strips one
  between a def's leading lambdas, before closure conversion reads the def.
- **`LE82`** (`E387`): build this row first (`lowering-and-emit-LE82.md:486-492`),
  so `lam-lift` calls step 1 to 3 on each lifted global. A global is lifted after
  `E323` ran, so a lifted literal shallower than its arrow is manifest here and
  never expanded; no census literal is shallow (`:487-488`). A manifest residual
  that returns a lambda literal (`L3`, R23) rides `E256`'s `cs-lam` site
  (`closconv.chiral:570`) until `E387` lifts it at the residual's codomain. R7 and
  R23 flip at the build whose base admits that literal, which the SPEC measures.
- `E384`, `E387` and this row share `closconv.chiral`, and `E387` and this row
  `closconv-driver.chiral`. The builds land one at a time, each re-run on the
  promoted tree before landing.
- **`LE83`**: independent. This row's split for `j > M` uses `E256`'s route; `LE83`
  owns C6b and the dispatcher argument typing, and the split adopts its route if it
  changes one.
- **`E367`**: independent. Once its ledger exists, this row's commit removes the C5
  entries it clears and the two skip sites it retires; no record moves to another
  cause, so the ratchet never grows.

### The gate

- **Phase 123 flipped** (SPEC `:277-291`): R4 `pj` and R7 `L3` exit 42, as their
  expansions did on the prototype (SPEC `:305`); R19 prints `eee` and exits 5; R20
  times out; R21 exits 9; R22 and R23 print `eee` and exit 5. R7 and R23 each
  return a lambda literal from a manifest residual, so each flips at the build
  whose base admits its literal (Order, `LE82`): `L3`'s is unannotated and
  `cwalk` reaches it with no expected type, which `lam-lit` declines
  (`closconv.chiral:724-726`), so R7 waits on `E387`; R23's is annotated
  (`:721-722`). The SPEC pins each from the run on its base.
- **Fixtures of this row:** r1 (manifest at a pure residual arrow, exit 42); p7
  (user over-application, the split); q9 (manifest at depth 0, then the split);
  `p1a-31` and `p1a-32` (the strip); a module checked as its own root holding a
  two-argument projector and no record value, the census's M shape (the stated
  signature in the closure-free arm); a manifest projector with an erased type
  binder below its depth, applied at full arity (the cut type's erased count); a
  split whose first argument and surplus argument each print a distinct byte
  (the order, read from stdout); a manifest def of depth 2 under three domains
  held in a `let` after one argument and applied to the other two (the uncut
  `ty-of`). Exit values pinned from the run.
- **Mutants of this row:** no manifest keying reddens R4, R7, R19 to R23, r1 and
  q9; no split reddens p7, R4 (`pj` calls `get-f` at three arguments) and r1; no
  strip reddens `p1a-31`; no statement in the closure-free arm reddens the module
  root; no value-position site reddens R19, R22, R23 and r1; the surplus alone
  let-bound reddens the order fixture; a cut `ty-of` reddens the held-partial
  fixture.
- **`E323`'s mutants this build disarms.** Each row M1 reddens (R1 to R3, R15,
  R17) reads a cheap def refused when unexpanded; lowered here at its depth it is
  expected to compute the same value. M5's R21 exits 9 either way. M4's R4 and R7,
  and M7's R4, lose their difference the same way. The SPEC re-aims M1 and M5 at
  an observable a manifest def does not share, such as the marked build's
  `LE57-ETA` lines (SPEC `:173`) or, for M5, a parameterless def that diverges
  under a `look` held and never applied, where the source diverges and the
  expansion exits. M6's and M8's R22 pin moves from `f: its arm calls g` to
  `eeee`, exit 5, since `g` now lowers. Each pin is taken from the built mutant.
- **Phase 27 and Phase 57** hold no short-chain row after `E323`'s step 3 (SPEC
  `:83`, `:321-337`); the SPEC confirms none is left before the cause text goes.
- **Done when:** the census re-run shows the records above cleared, `E367`'s
  entries removed, and the compiler blob generated to agreement.

## 6. The mint packet

**One element.** The manifest keying, the split and the strip constrain each
other: the split's threshold is the lowering arity the manifest set fixes, the
full-arity call of every manifest def is a split, and the strip fixes the depth
the set is read at. They share one pass and one gate.

**Band:** `UNASSIGNED`. The arc holds no reserved block
(`docs/arcs/lowering-and-emit-arc.md`, header); the next free number at mint.

**`docs/elements/catalog.md` row:**

`| E<NN> | **Manifest arity: a def that E323 leaves shallower than its type lowers at its own lambda depth, and a global applied past the depth it lowers at applies the rest.** arity-adapt, run on the Sig at closconv-sig-x's entry every round after E323's eta-defs: annotations between a def's leading lambdas dropped; a def still shorter than its type's Pi spine lowers at its lambda depth d, its closconv arity, def-ctx, parameter specs and site key read from the telescope cut at d while ty-of keeps the full type for what holds the value, its lowering signature (a word per kept binder below d in, a word out) stated and its type installed cut at d in both arms of the driver, a reference at d = 0 a call; collect registers the nullary site of an arrow-typed global at every position but an application's head, so a residual returning a global has its closure; in rw-app-disp a global applied past its lowering arity is called at that arity and the rest applied through (lbl-applyn j), one at a time past M, every non-atom argument bound by a let first in source order, the surplus recorded as an applied arity; built after E323 and E384. u-site-ok's refusal, arm-body's shallow path and compile-fn's lambda-chain skip retire | law | OCaml and GHC manifest arity with eval/apply over-application (MPJCURRYJFP:283, :758-759; OCAMLCMMH:1725-1727); FD-149 | published-pattern | requirement 8 under the 2026-11-22 direction: cause C5 of LE-33 for every def E323's cheap test declines (mach-galo, mach-gbnw and the other mach-* projectors taking two or more arguments, the five alo-* projectors, pj's get-f, L3) and voc-draw's annotated chain in p1a-31 and p1a-32; takes over enforcement/N65 | SH |`

**`docs/elements/ledger.md` row:**

`| E<NN> | closconv | design | Manifest arity: arity-adapt in lib/lowering/upper/closconv-driver.chiral (annotation strip, the manifest set of defs E323 leaves shallow, their stated-sig and cut type in both arms of closconv-sig-x) at closconv-sig-x's entry; closconv's arity, def-ctx, g-param-specs and the cs-g site key reading the cut telescope for a manifest def, ty-of uncut; collect's nullary site for an arrow-typed global at every position but an application's head; rw-app-disp's over-application split, every non-atom argument let-bound in source order, and collect's surplus arity in lib/lowering/upper/closconv.chiral; u-site-ok, u-site-why's first arm, arm-body's none path removed, compile-fn's none arm an internal error; after E323 and E384. Check: Phase 123's R4 (pj) exits 42, R7 (L3) exits 42 on a base admitting its unannotated residual literal (after E387), R19 prints eee and exits 5, R20 times out, R21 exits 9, R22 prints eee and exits 5, R23 prints eee and exits 5 on a base admitting its annotated literal; fixtures r1 (manifest at a pure residual arrow, 42), p7 (user over-application), q9 (manifest at depth 0 with the split), p1a-31 and p1a-32 (the strip), a module root holding a two-argument projector and no record value, a manifest projector with an erased binder below its depth, a split printing its argument order, a depth-2 manifest def held after one argument and applied to two; mutants: no manifest keying reddens R4, R7, R19 to R23, r1, q9; no split reddens p7, R4, r1; no strip reddens p1a-31; no statement in the closure-free arm reddens the module root; no value-position site reddens R19, R22, R23, r1; the surplus alone let-bound reddens the order fixture; a cut ty-of reddens the held-partial fixture; E323's M1 and M5 re-aimed at observables a manifest def does not share, M4, M6, M7, M8 re-pinned; Phase 27 and Phase 57 hold no short-chain row; the skip census re-run; the compiler blob generated to agreement | lowering-and-emit/LE81, enforcement/N65, E323, E256, E384, FD-149, records/lowering-and-emit.md LE-33, LE-34, LE-35 | SH |`

The `E256` ledger cell's last sentence (`docs/elements/ledger.md:509`) and its
catalog cell are rewritten in the same build: a shallow def now lowers.

**Size.** Files: `lib/lowering/upper/closconv-driver.chiral` (the pass, about 50
lines: depth with annotation strip, the manifest set, its `stated-sig` and cut
type in both arms; minus about 15 for `u-site-ok` and `u-site-why`'s arm),
`lib/lowering/upper/closconv.chiral` (cut telescope in three readers and the
site key at its four users, about 40; the value-position site, about 10; the
split with its `let`s, about 30; `collect`'s surplus arity, about 5; `arm-body`'s
path, minus 10), `lib/lowering/upper/lower.chiral` (one arm to an internal error,
about 3). Gate: eight fixtures under `tools/test/samples/` at about 8 lines
each, Phase 123's seven rows re-pinned and two mutants re-aimed, seven mutants
of this row, about 140 lines. Total about 245 lines. Basis: the line
counts of `E256`'s comparable pieces (`u-arm` 15 lines, `u-subst` and helpers 25,
`rewrite-one` 12) and the probes, which fix every fixture's text.
