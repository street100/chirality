---
row: lowering-and-emit/LE90
arc: lowering-and-emit
title: a primitive used as a value, or applied to fewer arguments than its type takes, becomes one compiler-made global per primitive whose body is the saturated call, so it reaches the closure sum as a cs-g site
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE90: a primitive used as a value lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `d1de68cc`, 2026-11-22. `git status --short lib/` was empty, so
no file this design cites under `lib/` differs from HEAD. Every probe ran on
`bin/chirality` through `tools/contain/contain.sh`, one job at a time, peak 18
to 21 MB. Sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-90/probes/`,
archived in `records/probes/session-5ac3cc62-le89-90.tar.xz` (`le89-90/`).
The scaffold was written by hand: `pack.py --start` moves the roster row's state
in the arc file, which this run does not edit.

## 1. The obligation

Every primitive the kernel accepts in a value position lowers: passed as an
argument, bound by a let, stored in a constructor field, or applied to fewer
arguments than its type takes. Today a bare primitive reaches `expr`'s
`(lc-prim n) (er-skip "prim stays upper")` (`lib/lowering/upper/lower.chiral:303`),
and an under-applied one reaches `expr-args`' `"partial application"` (`:319`).

It serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the
direction at the end of the arc, *"Make everything lower properly dont leave it
for more enforcement work"* (`:736`). A primitive value means the function its
saturated call computes, so a refusal does not answer it. The row comes from
`LE86`'s residue 1 (`docs/arcs/parts/lowering-and-emit-LE86.md:354-360`), which
splits the `seal` keys off to `LE86` and the rest here.

## 2. What the tree holds

**The bank.** [[banks/erasure]] shard E: every closure is one word of one
program-wide sum, built by `closconv-driver.chiral` and dispatched by
`$applyn1..M`, keyed by arity (`docs/banks/erasure.md:82`). No shard names a
primitive as a value. The concept is no phantom: the sum, its `cs-g` sites and
the partial application of a global are built, and the gap is that a primitive
never becomes one.

**A primitive's arity.** An extern's type is a Pi chain; `ty-kept-doms` walks
every Pi of it, nested arrows included, and `ty-cod` its final codomain
(`lib/lowering/compile-front.chiral:200-205`), so a primitive takes all its
binders at once and returns no arrow. `prims->n` gives each primitive whose
kept domains and codomain lower a `TalSig` (`:461-476`). A saturated call lowers
through `expr-app`'s `lc-prim` head arm (`lower.chiral:330-332`) and `emit-call`.

**What a global gets that a primitive does not.** A global in a value position
forms a nullary `cs-g` site at an argument or a field (`scan-fvargs`,
`fv-own`, `fv-site`, `lib/lowering/upper/closconv.chiral:834`, called at a
field `:766` and an argument `:784`, `:820-832`), and a global applied to fewer arguments than its depth forms a
`k`-ary site (`cwalk-app-head`, `:791-810`). `E387` (`LE82`, minted) extends
the nullary site to every value position (its step 7,
`docs/arcs/parts/lowering-and-emit-LE82.md` §5). Nothing does either for a
`c-prim`: `ty-of` has no `c-prim` arm and `SigV` holds the globals alone, until
`E327` (`LE62`, specced) adds both for typing (`LE82.md` §2).

**The Term at the seat.** `front-load` runs `seal-erase` on
`specialize-singletons`' result (`compile-front.chiral:529`), before the closure
pass. Primitives there are `t-prim n`, applied by a `t-app` spine with their type
arguments explicit (`lib/lowering/upper/seal-erase.chiral:5-7`). The `Sig`'s
`prims` field carries each extern's type (`lib/typing/kernel.chiral:244`).

**Who sees a crossing.** The check-time port gate charges every `t-prim` a def
names, at any position (`lib/typing/port-gate.chiral:57`). The emit-time H8
check reads the crossing entries the object program's own functions call
(`lib/lowering/compile-emit.chiral:214-230`), and a compiler-made global that
lowers is one of those functions.

**Probes.** Each `p` form beside its `h` twin, the primitive replaced by a hand
wrapper global typed at the primitive's type whose body is the saturated call:

| probe | the form | today | the hand wrapper | today |
|---|---|---|---|---|
| p1, h1 | `(ap +)`, an argument (`LE86`'s p1) | `prim stays upper` | `(ap plus-w)` | exit 7 |
| p2, h2 | `(let (f +) (f 3 4))` (`LE86`'s p2) | `prim stays upper` | `(let (f plus-w) (f 3 4))` | `reference stays upper: plus-w` |
| p3, h3 | `(ap1 (+ 3))`, under-applied | `partial application` | `(ap1 (plus-w 3))` | exit 7 |
| p4, h4 | `(ap-s put)`, a crossing | `prim stays upper` | `(ap-s put-w)` | prints `hi`, exit 7 |
| p5, h5 | `(run2 (op2 +))`, a constructor field | `prim stays upper` | `(run2 (op2 plus-w))` | exit 7 |
| p6, h6 | `(ap-e (exit I64))`, applied at its erased type argument alone | `prim stays upper` | `(ap-e (exit-w I64))` | exit 9 |
| h4p | h4 under `(profile P (ports put) …)` | | | prints `hi`, exit 7 |
| h4q | h4 under `(profile P (ports) …)` | | | `def put-w names crossing put outside the port set` |
| p4q | p4 under `(profile P (ports) …)` | `def compile-main names crossing put outside the port set` | | |
| p7 | `(def plus2 (-> I64 I64 I64) +)`, a def whose body is a bare primitive | `plus2: … body is not a lambda chain` | | |
| e1 | `(f + 7)`, `f`'s first binder at quantity 0: a bare primitive at an erased argument (DESIGN audit) | exit 7 | | |
| e2, e3 | `compile-main` alone, and beside an unreferenced lowerable def `plus-w` (DESIGN audit) | both exit 7; `cmp` differs at byte 3047 | | |
| a1 | `((the (-> I64 I64 I64) +) 3 4)`, an annotated primitive head, saturated (DESIGN audit) | `higher-order application` | | |

Five of six lower through a wrapper today, through the closure sum. h2 is
`E387`'s step 7: a function-value global at a let's value forms no site until
it lands (`LE82`'s h9). p6 shows an erased-only application is a bare primitive
after erasure, so it is this row's. p4q shows the port gate charges the source
def that names a primitive as a value, before any lowering, and h4p that H8
admits a crossing reached through a dispatcher into a wrapper. p7 is `E323`'s
(`LE57`): a def whose body is not a lambda chain. e1 lowers today, since the
front's erasure drops the argument, and e2 against e3 shows a global nothing
reaches is still emitted: a wrapper appended for a primitive at an erased
position would move e1's bytes (step 2 below skips it). a1 is no primitive
value: its head is an annotation over a saturated primitive, refused at
`expr-app`'s `_` arm because `spine` does not look through `lc-ann`
(`lower.chiral:214`, `:336`). `E323`'s R4 drops such an annotation only inside
an R1 rewrite or `etd-def`'s output (E323 SPEC `:512-513`), so no row lowers
a1; it is residue below. The audit's probes are
in `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-91-audit/probes/`.

**The inventory.** `INVENTORY.md:73` (C10) finds `:303` reached only by `seal`,
2 P records, both `LE86`'s; `:319` (the inventory's `:315`), C9, 1 record, a global's partial application
(`:76`). No root in the tree writes a non-seal primitive as a value or
under-applied.

**The tree's own precedent.** `LE86`'s Shape W renames every non-redex `seal`
key to a compiler-made global `#(k)` typed at the extern's type, whose body is
one lambda per binder around the key's meaning, and lets the closure sum carry
it (`docs/arcs/parts/lowering-and-emit-LE86.md:203-222`, decisions 4-6). Its
decision 8 hands this row the non-seal case (`:274`).

**The ledger rung.** `E256` built; `E387` minted at design
(`docs/elements/ledger.md:640`); `E388` minted at design (`:641`); `E327`
specced (`:580`).

### Prior art

- **GHC CorePrep** saturates primop applications by eta-expansion,
  GHCCOREPREP:82 *"1.  Saturate constructor and primop applications."*, because
  a primop has no code of its own: GHCCOREPREP:1610-1611 *"(hasNoBinding fn &&
  fn_arity > n_args)"* / *"-- hasNoBinding functions must be saturated"*. The
  pin is FD-143's (`records/findings.md:4594`, pinned at `ghc/ghc` `341223c0`).
  CorePrep eta-expands per site. GHC's shared per-primop wrapper module
  (`GHC.PrimopWrappers`) is not pinned; owed to a `research` run.
- **Marlow and Peyton Jones**, EVALAPPLY04:542-543 *"Constructors are always
  saturated; unsaturated construct ors can al-"* *"ways be saturated by eta
  expansion."*, pinned under FD-201 (`records/findings.md:5942`, its pins at `:5957`).
- **Attribution across a creating pass**, FD-21 (`records/findings.md:236`):
  every surveyed system gives a created definition its own identity, with its
  origin as a field. A wrapper named for its primitive is that shape.
- **Queries run**: `records/findings.md` for `saturat`, `eta-expan`,
  `primop`; FD-143, FD-201.

## 3. The delta

1. **A primitive at a value position, or applied below its arity, never becomes
   a closure value.** Six forms, p1 to p6, none in the census.
2. **Nothing else.** Given a global in its place, every form but p2 lowers today
   (h1, h3 to h6), and p2 lowers once `E387` lands. The crossing is charged at
   check time to the source def (p4q) and at emit time through the wrapper
   (h4p). p7 is `E323`'s.

## 4. The shapes

### Shape W: one wrapper global per primitive, at `front-load`

A pass after `seal-erase` walks every global's body. A `t-prim p` that is not the
head of a spine of at least `n_p` arguments, `n_p` the Pi count of `p`'s type,
becomes `(t-global "#(prim:p)")`, its arguments kept. For each `p` renamed, one
global `#(prim:p)` is appended, typed at `p`'s type from `sig-prims`, body one
lambda per binder around `(p x1 … xn)`. The closure pass then sees a nullary
global or a `k`-ary partial application of one, `cs-g` sites `E256` builds.

- **Costs.** One walk of about 50 lines and a wrapper builder of about 20, in
  one new module. A primitive value costs a dispatch and a call into the wrapper,
  as any closure does. A saturated call is left as it is, and a primitive at a
  type or an erased argument is not renamed (step 2), so no program that lowers
  today gains a wrapper or changes bytes.
- **Forbids.** Nothing written. A primitive whose routine is missing still fails
  inside its wrapper, `extern does not lower: p`, which `u-dsk-fam` names
  against `#(prim:p)` as a cascade of `LE84`'s cause.
- **Precedent.** `LE86`'s Shape W; GHC's per-primop wrappers (unpinned).

### Shape E: eta-expand each occurrence into a literal, lifted by `E387`

Each occurrence becomes `(the T (lam (x…) (p a… x…)))`, and `E387`'s `lam-lift`
lifts it to `#(lam:<n>:<owner>)`.

- **Costs.** One lifted global per occurrence, each holding the same call. An
  under-applied primitive's arguments are not variables in general, so they
  must be let-bound first to keep each evaluated once, at the site, before the
  closure is built. Waits on `E387` for every form.
- **Forbids.** Nothing; it is GHC's CorePrep route.

### Shape S: a third site kind in the closure pass

`cs-prim p k`, whose arm calls the primitive directly.

- **Costs.** A site kind with its own key, arm builder and quantity rule, in the
  pass `E387` is reducing to one kind; needs `E327`'s primitive types in
  `SigV`.
- **Forbids.** Nothing.

The tree does not settle it: `LE86` chose W for four keys, `E387` lifts per
occurrence, and both route through `cs-g`.

## 5. The call

**Shape W.** It gives every primitive value one mechanism the tree already uses
for `seal` (`LE86`), one copy per primitive, and lowers five of the six forms
with no wait. E duplicates code per occurrence and must sequence argument
evaluation by hand; S adds the site kind `E387` removes.

### The pass, `prim-wrap`

1. **Seat.** `front-load`, on `seal-erase`'s result:
   `(fl-ok (prim-wrap (seal-erase …)))` at `compile-front.chiral:529`. After
   `E323` lands its `etd-recheck` precedes both (E323 SPEC `:299-303`), so
   nothing re-judges the wrappers, as nothing re-judges `seal-erase`'s output.
2. **Which occurrences.** The walk reads each spine head first. A `t-prim p`
   heading `k >= n_p` arguments stays. A `t-prim p` heading `k < n_p`, or bare,
   is renamed, at a position erasure keeps. The walk does not descend into a
   type (a Pi, an annotation's type, a type constructor's arguments, a
   refinement, a row), and it skips an argument at an erased binder of a
   global or primitive head, read by `ty-erased`
   (`compile-front.chiral:206-207`) over the head's type in `sig-globals` or
   `sig-prims`: the front drops that argument (e1), so it needs no value, and
   a wrapper appended for it would be emitted though nothing reaches it (e2,
   e3). The spine read looks through an annotation at the head, so a1's `+`
   counts as saturated and stays, and a1 keeps today's refusal. The four keys
   `seal`, `seal-arr`, `seal-bytes` and `seal-harr`
   are `seal-erase`'s and are left to it, so the order against `LE86` does not
   matter; after `LE86` none of them reaches this pass.
3. **The wrapper.** Name `lbl-prim p`, `#(prim:p)`, in `label.chiral` beside
   `lbl-lift`, unspellable by source (`E310`). Type: `p`'s type in `sig-prims`
   verbatim. Body: `n_p` lambdas around `p` applied to the indices
   `n_p - 1 … 0`, so the type arguments are passed at their erased positions and
   the defs' own erasure drops them (h6). Only renamed primitives get one, so
   none is unreferenced and no drop runs.
4. **What the rest of the pipeline sees.** A nullary global at an argument or a
   field (h1, h4, h5), a partial application of a global (h3, h6), a global at
   a let's value (h2, `E387` step 7). The crossing stays charged where it was:
   the port gate read the source before the rename (p4q), and H8 reads the
   wrapper's entry call (h4p).

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the shape | RESOLVED: W | §4; `LE86`'s decision 2 for the same mechanism |
| 2 | the seat | RESOLVED: `front-load`, after `seal-erase` | the Term carries primitives with their type arguments, and `sig-prims` their types; `LE86` seats its wrappers in the same place |
| 3 | saturation | RESOLVED: the full Pi count of the extern's type | `ty-kept-doms` and `ty-cod` read the whole chain (`compile-front.chiral:200-205`) |
| 4 | the name | RESOLVED: `#(prim:p)` through `lbl-prim` | `E310`'s `#(<kind>:<field>)` space (`label.chiral:7-17`) |
| 5 | the seal keys | RESOLVED: skipped, `seal-erase`'s | `LE86` decision 8 |
| 6 | crossing attribution | RESOLVED: unchanged at both gates | p4q, h4p; `port-gate.chiral:57`; `compile-emit.chiral:214-230` |
| 7 | a def whose body is a bare primitive (p7) | DEFERRED to `E323` (`LE57`) | its `eta-defs` expands a def shallower than its type; with this row first, p7's body becomes `#(prim:+)` and the refusal stays `E323`'s |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E387` (`LE82`)**: no dependency for p1, p3 to p6. p2 lowers once `E387`'s
  step 7 lands; its gate row is pinned at `reference stays upper: #(prim:+)`
  if this builds first. No shared file: `E387` edits `closconv.chiral`, its
  driver and `label.chiral`, and this row adds one line to `label.chiral`, so
  the two land one at a time.
- **`E384` (`LE79`)**: none. A wrapper site makes a family, so a program whose
  only closure is a primitive value has a dispatcher.
- **`E388` (`LE87`)**: `E388` gives `:303` a debt code naming `LE86`; the line
  `LE87`'s design names is wrong (`lowering-and-emit-LE87.md:605`), and `:303`'s
  code is this row's and `LE86`'s. Once both have landed no source reaches
  `:303`: the arm becomes `E388`'s fault code, in whichever of the three lands
  last. `:319`'s `partial application` stays for C9 (`LE81`).
- **`E367`**: no ledger 1 entry clears (none in the census). The ledger 2 entry
  for `:303` passes to `LE87` as a fault once this row and `LE86` are built.
- **`LE86`**: either order; step 2 partitions the keys. The two wrapper schemes
  share a seat and a spelling family; `LE86`'s `#(seal)` spelling and this row's
  `#(prim:p)` can be one family at `LE86`'s SPEC, which is the residue below.
- **`E327` (`LE62`)**: independent. After this row a `c-prim` reaches the
  closure pass only as a saturated head, which is what `E327`'s `c-prim` arm
  types.
- **`LE89`**: no shared file; independent. Not one element: this is a
  front-end rename, `LE89` two arms in the case walkers.

## Position sweep

The wrapper crosses exactly where its primitive does, and the sweep's question
is whether moving the call into a compiler-made global moves the crossing out of
a gate's sight. It does not: the port gate charges the naming def at check time
(p4q), since it runs on the loaded `Sig` before `seal-erase` and this pass
(`compile-front.chiral:529`), and H8 reads the wrapper's entry call (h4p), over
the object program's own functions, of which the wrapper is one
(`compile-emit.chiral:214-230`). At run time the wrapper's body is one
saturated call, so each call of the primitive value crosses once, as a direct
call does (h4 prints `hi` once); an under-applied primitive's arguments are
evaluated once at the site, where the closure pass builds its `cs-g` value
(h3, h6). An effectful primitive keeps its arrow, since the wrapper is typed at
the extern's type verbatim. No new primitive is designed.

## 6. The mint packet

- **Elements:** one. The rename and the wrapper constrain each other: every
  renamed primitive needs its wrapper, and the wrapper exists only for a renamed
  primitive.
- **Mode:** SPEC. The tree did not settle the shape (§4).
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A primitive used as a value lowers**: prim-wrap, in front-load after seal-erase, renames every t-prim at a kept position that is bare or heads fewer arguments than its type's Pi count to a compiler-made global #(prim:p), and appends one such global per renamed primitive, typed at the extern's type, body one lambda per binder around the saturated call; a primitive passed, let-bound, stored in a field, under-applied or applied at its erased arguments alone reaches E256's closure sum as a cs-g site; saturated calls unchanged, and a primitive inside a type or at an erased argument of its head left alone; the seal keys left to seal-erase | law | GHC CorePrep saturates primop applications, since a primop has no binding (GHCCOREPREP:82, :1610-1611, FD-143); unsaturated constructors are saturated by eta expansion (EVALAPPLY04:542-543, FD-201) | IMPL | requirement 8 under the 2026-11-22 direction: lower.chiral:303 prim stays upper for any primitive value (LE86's probes p1, p2). Designed by lowering-and-emit/LE90 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | A primitive used as a value lowers: lib/lowering/upper/prim-wrap.chiral (the spine-aware rename and the wrapper builder over sig-prims), lbl-prim in label.chiral, the call at compile-front.chiral:529. Check: fixtures p1 ((ap +), exit 7), p3 ((ap1 (+ 3)), exit 7), p4 ((ap-s put), prints hi, exit 7), p5 ((op2 +) in a field, exit 7), p6 ((ap-e (exit I64)), exit 9), p2 ((let (f +) (f 3 4)), exit 7 once E387 is built, else pinned at reference stays upper: #(prim:+)); p4q refused by the port gate naming compile-main, and p4 under (ports put) exit 7; e1 ((f + 7) at an erased binder, exit 7) byte-identical to the base compiler's output; every Phase root with no primitive value byte-identical to the base compiler's output; mutants: a saturated head renamed (a base root's bytes move), an erased argument renamed (e1's bytes move), an under-applied head left (p3 refuses), the wrapper's type arguments dropped (p6 refuses); the BUILD RULE at C1 == C2. Waits on nothing; E387 first is preferred | lowering-and-emit/LE90, LE86, E256, E387 | SH |`
- **Size:** about 90 lines in a new `lib/lowering/upper/prim-wrap.chiral` (the
  walk over `Term`'s seventeen arms in `seal-erase`'s exhaustive form about 45,
  the spine read with its erased-position skip through `ty-erased` about 20, the
  wrapper builder about 20, the header), 1 line in `label.chiral`, 2 in
  `compile-front.chiral` (import and call). Gate about 100: nine fixtures of 4
  to 6 lines and their rows, four mutants. Basis:
  `seal-erase.chiral`'s walk (`:132-151`), which has the same shape, and the
  probes, which fix every fixture's text.
- **Blocking condition:** none.
- **Related:** [[arcs/parts/lowering-and-emit-LE86]],
  [[arcs/parts/lowering-and-emit-LE82]], [[arcs/parts/lowering-and-emit-LE87]],
  [[banks/erasure]].
- **Residue for the orchestrating session.**
  - `LE86`'s wrappers are spelled `#(seal)` and so on (its decision 4) and this
    row's `#(prim:p)`. One family, `lbl-prim`, for both is a choice for
    `LE86`'s SPEC; this design does not edit `LE86`.
  - GHC's per-primop wrapper module is unpinned, owed to a `research` run.
  - `LE87`'s debt line at `:303` names `LE86` alone; this row is the other
    owner (already flagged at `lowering-and-emit-LE87.md:605`).
  - An annotated head over a saturated primitive, a1
    (`((the (-> I64 I64 I64) +) 3 4)`), is refused as `higher-order
    application` and no row owns it: `E323`'s R4 fires only inside an R1
    rewrite. It is a head form, not a primitive value; under the 2026-11-22
    direction it needs a row in this arc (found by this row's DESIGN audit).
