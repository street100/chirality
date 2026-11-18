---
row: emitted-speed/X12
arc: emitted-speed
title: whether the inliner reads `Qty`: the quantity a binder declares **is** the usage count `X11`'s rule recounts by hand, and `uscale` (`lib/typing/qtt.chiral:65-69`) is already the `q · Γ` scaling that makes replacing a binding by its right-hand side grade-preserving at every quantity, so the arithmetic is built and runs on every derivation. What breaks is the check rather than the arithmetic: a real inliner updates some use sites and leaves others, GHC's linear-types document heads that "Problem 3: inlining", and its published repair, a usage annotation on the `let` binder, is "only partially implemented" (`records/findings.md` `FD-51` §4). ⚑ **Blocked on `X11`**, since there is no inliner to hand a quantity to, and unprecedented: `FD-51` §7 reports no published source describing an inliner that reads a declared quantity, so the design owes a recorded refusal as readily as a shape
kind: decision
origin: new
req: 7
status: draft
updated: 2026-11-18
---

# emitted-speed/X12: globals carry a kernel usage grade, the inliner reads it, and every pass is re-checked at its grades

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict in one paragraph.** The kernel charges a reference to a global the
way it charges a reference to a local, so every checked body yields a usage
grade for each global it names, scaled by the same `uscale` and zeroed in an
erased position. The grade a global carries is the sum of those charges over
the bodies that lower, the bodies `specialize-singletons` and `closconv-sig`
write included, and it is the only usage source: `X15` drops a callee when the
grade re-derived after its rewrite is `q0` and keeps it otherwise, and its
admission reads the cost grade alone. ⚑ *This read "`q1` is `X11`'s one site,
`qw` is `X15`'s admission, `q0` is dead". `X11` is superseded by `X22` at
`records/author-calls.md:781`, and `docs/decisions/decision-global-grade-quantity.md`
§6 (settled 2026-11-18, `:780` dissolved to (d)) has `X15` read zero alone.* The grades travel from the kernel's `Sig`
through the peel to `NDef`, and from there into the typed pool, where every
binder already lowered keeps the quantity the kernel gave it. After every pass
the rewritten TFns are re-derived at their grades by the TAL checker, in the
checker's process, on every compile, and a failure refuses the compile. That
re-check is `T0` of `docs/decisions/decision-preserve-check.md` extended to
grades, which belongs to the enforcement lane and is its row `enforcement/N84`
(`docs/arcs/enforcement-arc.md:1691`). Measured
2026-11-17 on the compiler's own pool: one graded use walk over all 1,984 TFns,
its parameter half, costs about 0.06 s of a 1.92 s self-compile, and every one of the 51 `q1`
parameters on four linear-heavy roots is read exactly once in the lowered TAL,
before and after `fold`, while a mutant that doubles each block's instructions
pushes 38 of them to `qw`. One element mints, the grade and its transport; no
NEEDS-AUTHOR.

**What the first design concluded, and why it is superseded.** The design of
2026-11-07 closed the row as a recorded refusal: a global carries no quantity
(`lib/typing/kernel.chiral:1101-1105`), declared quantities 1 and ω emit
byte-identical code, and so the inliner read quantity 0 at the peel and nothing
else, with `X11` counting call sites and `X15` admitting by counted cost. Its
probes stand as measurements: `q1` and `qw` callees compiled to identical
ELFs, the beta form at the callee's quantity passed the kernel, and a partial
substitution was refused as GHC's "Problem 3". The author's ruling at
`records/author-calls.md:760`, option (b), reverses the premise: the quantity
is the single source of usage for the inliner, globals gain a checked grade,
and the grade is re-derived and must check after every inline. The author's
direction on the same call, *"Linear core is a good start because we need our
language to be optimized but everything must retain the checkability"*,
widens the re-check to every optimisation pass. The refusal is withdrawn; the
probes are carried into §2.

## 1. The obligation

- **The row, as reopened:** decide where the usage grade lives on globals and
  on binders through lowering, how the inliner reads it, where the program is
  re-checked at its grades after a pass, what that costs, and which passes it
  covers.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path" (`docs/arcs/emitted-speed-arc.md:304-305`), and
  requirement 2, every
  transformation graded alone before it ships. The inliner `X11` and `X15`
  serve 7; this row decides what they read.
- **Rulings it sits under, each scoped to its subject.**
  - `records/author-calls.md:760`, ruled (b), on the inliner (`X11`, `X15`):
    the quantity a binder declares is the single source of usage, and the
    inliner reads the quantity grade instead of recounting uses.
  - The author's direction on that call, on every optimisation pass: each
    rewrite keeps the program checkable at its grades, quantities and
    linearity, and the program is re-checked after the pass.
  - `records/author-calls.md:558`, ruled (a), on the in-compile value check:
    it runs in the checker's process outside the compiler, and a failed
    rewrite refuses the compile. PRB-70 keeps `lowering/tal/check` outside the
    compiler closure (`records/lenses/problems.md:982`).
  - `records/author-calls.md:556`, on requirement 7 of the enforcement arc:
    translations carry their own evidence, checked by something other than the
    pass that produced it.
  - `docs/decisions/decision-global-grade-quantity.md`, settled 2026-11-18,
    `records/author-calls.md:780` dissolved to (d), on the grade: it is the
    kernel's usage and the only usage source, and `X15` reads its `q0` alone.
  - `records/author-calls.md:781`, ruled (a), on `X11`: `E306` is superseded by
    `X22`'s contification, so no reader reads `q1` against `qw` on a global.

## 2. What the tree holds

Measured 2026-11-17 at `8bfae176`, `lib/` clean against HEAD, on
`bin/chirality-bin` sha256 prefix `a2fe716b5717543011fb281d`, one contained
run at a time under `tools/contain/contain.sh -m 1024 -t 900`. Probe sources
and outputs sit in the session scratchpad at
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x12r/`.

### Banks

- [[banks/erasure]] shard A, quantity erasure, "a `q=0` binder has no runtime
  presence", reads "built in the kernel; the lowering erases less" and carries
  §8's probes and `LE60` (`docs/banks/erasure.md:78`); shard G, kept against
  erased domains at the peel, built (`:84`). Neither carries a quantity other than 0
  below the peel, and the bank names no grade on a global.
- [[banks/verification]] Shard 2 reads `preserve-check` as "BUILT and ENFORCED",
  every optimizer pass "re-run through it" (`docs/banks/verification.md:126-135`).
  That is stale: PRB-70 took `ck-fn` off the shipping path on 2026-09-08 and
  `opt-tfns` adopts `(fold t)` with no verdict (`lib/lowering/compile-back.chiral:242-254`).
  Named for a `doc-audit`; nothing here rests on the bank's reading.
- No bank names inlining or a usage grade on a global. [[banks/INDEX]] lists
  none; this row's concept is one shard of the quantity system, and the
  element in §6 adds it to [[banks/erasure]]'s neighbour rows when it builds.

### Where a quantity lives, stage by stage

| stage | what carries a quantity | where | rung |
|---|---|---|---|
| kernel, a global | `infer-global` answers `(uzero (ctx-len c))`: a reference to a global is charged nothing | `lib/typing/kernel.chiral:1101-1105` | IMPLEMENTED |
| kernel, application | the argument's usage enters scaled by the callee's `Pi` quantity, `(uadd fu (uscale q au))` | `lib/typing/kernel.chiral:1212` | IMPLEMENTED |
| kernel, let | `close-binder` checks the binder's use with `qfits` and adds the value's usage scaled by `q` | `lib/typing/kernel.chiral:710-714`; `qfits` exact at `q1`, `lib/typing/qtt.chiral:40-46`; `qjoin` at `:32-37` | IMPLEMENTED |
| kernel, the usage plumbing | eleven `uadd`/`uscale`/`ujoin` sites, fourteen `uzero`, usage typed `(List Qty)` at 25 sites | `lib/typing/kernel.chiral`, by `grep -c` | IMPLEMENTED |
| loader | a def is checked once, `(check s2 (ctx-nil) seat-none bodyt ...)`, and its usage `u` is dropped | `lib/module/loader.chiral:392-405` | IMPLEMENTED |
| the peel | `t-let` keeps `q` as a code (`nc-let`); a lambda keeps none; kept `Pi` positions lose their quantity; only `q=0` positions survive, as `NDef.erased` | `lib/lowering/compile-front.chiral:167-168`, `:154`, `:199-208`; `lib/lowering/lowspec.chiral:56-57` | IMPLEMENTED |
| the peel, erased arguments | an argument at a `q=0` domain is dropped only when the spine's head is a global or a primitive; a local or lambda head reads no erased position and keeps every argument; a constructor keeps every argument, a `q=0` field's included, where the kernel scales a field's usage by its quantity (`uscale q ua`). Added by the re-audit, §8 | `lib/lowering/compile-front.chiral:155-161`, `tnc-keep` at `:175-181`, `:169`; `lib/typing/kernel.chiral:1430-1441`. `E325` (`docs/elements/ledger.md:578`, design) erases both, at closure conversion's dispatch rewrite and at the peel | IMPLEMENTED |
| `LCore` to TAL | `lc-let q` tested `= 0` and nothing else; the value becomes a register | `lib/lowering/upper/lower.chiral:309`, `:394` | IMPLEMENTED |
| TAL | `TalTy` holds no quantity, `TFn` params are `(List TalTy)`, `TalSig` args likewise, `DCtor` fields `ftys` alone | `lib/lowering/tal/ssa.chiral:22-23`, `:43`, `:48`, `:52` | IMPLEMENTED |
| outlining | a non-tail case passes the whole binder env to `<name>$<n>`, erased placeholders included | `lib/lowering/upper/lower.chiral:367`, `:441-452` | IMPLEMENTED |
| specced beside D2 | `E83`'s SPEC adds `(lin I64)` last on `NData` and `DData`, keyed on `sig-ldatas` (`lib/typing/kernel.chiral:252`), and `E296` carries the linear set to the back end beside `E83`'s `lu`. Neither is built, and both edit the constructors D2 and Shape F edit | `docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:74-76`; `docs/elements/catalog.md:727` | design |

### The re-check rows the enforcement arc already holds

Requirement 7 of [[arcs/enforcement-arc]] (`docs/arcs/enforcement-arc.md:487-493`)
and the two rungs of `docs/decisions/decision-preserve-check.md:19-22`: `T0` is
typed preservation over every definition that lowers, `T1` value agreement.

| row | holds | state |
|---|---|---|
| `enforcement/N6` | lowering with preserve-check, which is `N13` and `N14` together (`docs/arcs/enforcement-arc.md:560`) | open, `E16` |
| `enforcement/N8` | `ck-prog`'s call site on the shipping path (`:562`) | open, `E18` |
| `enforcement/N13` | `T1`: source and TAL evaluators required to agree (`:567`) | designed |
| `enforcement/N14`, `N15` | `T0`'s preconditions: a total type translation; `tal-ty=?` an equivalence (`:568-569`) | designed |
| `enforcement/N23` | the per-rewrite value check over `X10`, `X11`, `E264` under `tal-eval` (`:577`) | designed |
| `enforcement/N43` | the value checks inside every compile, in the checker's process (`:597`) | open |
| `enforcement/N50` | the per-translation value check (`:604`) | open |

None of them carries a grade. `T0` as built is `ck-fn`
(`lib/lowering/tal/check.chiral:346`), which re-checks types and has no
quantity to check. `FD-200`'s bearing names this gap.

### Measurements, 2026-11-17

A scratch root, `gp.prog`, replicates `prog/optimizer-census.prog`'s per-def
loop over the compiler blob with the same inputs (`front-load`, `front-round`,
`compile-fn` per `NDef`). Mode 3 adds a graded use walk: for each TFn it sums
register reads per path, joins case branches with `qjoin`, scales an `i-call`
argument by the callee's kept `Pi` quantity read from the kernel's `Sig` (a
callee with no kernel type, an outlined block or a name the closure pass
invents, scales by 1), and for each main TFn compares every kept `q1` parameter's derived use with `q1`
under `qfits`. It reads `Map I64 Qty` from `lib/prelude/map.chiral`.

**P1, cost.** Five runs per mode over `prog/compiler.prog`'s blob, medians:

| mode | adds | median s | runs |
|---|---|---|---|
| 0 | `front-load` and `front-round` (load, `tot-gate`, `specialize-singletons`, `seal-erase`, closure pass, peel) | 1.139 | 1.122 to 1.869 |
| 1 | `compile-fn` over every `NDef`, 1,984 TFns | 1.275 | 1.263 to 1.280 |
| 2 | `ck-fn` once per TFn, 1,928 accepted | 1.327 | 1.300 to 1.340 |
| 3 | the graded walk once per TFn, `ck-fn` off | 1.333 | 1.329 to 1.359 |
| `cc` | `bin/chirality-bin` compiling the same blob | 1.924 | 1.876 to 1.987 |

The graded walk over the whole pool costs 0.058 s and `ck-fn` 0.052 s, each
about 3% of the self-compile. Peak 644 MB for the self-compile, 375 MB for
mode 3. A walk over only the TFns a pass rewrote costs that share of 0.058 s.
The figure is one walk of the parameter half, in one process. Three costs of
Shape R stay unmeasured: the global-map half (question 6), which no mode
implements; one walk per pass on top of the pool-build walk, where `opt-tfns`
alone hands every TFn to `fold`; and the crossing into the checker's process.

**P2, does the lowered TAL keep `q1` parameters linear?** Mode 3 over five
roots:

| root | TFns | graded main TFns | `q1` params | fit | `qw` params |
|---|---|---|---|---|---|
| `prog/compiler.prog` | 1,984 | 1,911 | 0 | 0 | 3,744 |
| `prog/test-runner.prog` | 2,102 | 2,028 | 16 | 16 | 3,917 |
| `prog/samples/e130_http_get.prog` | 130 | 125 | 7 | 7 | 211 |
| `prog/scriba/scriba-runview-test.prog` | 538 | 506 | 22 | 22 | 867 |
| `prog/samples/e126_socketpair_drain.prog` | 17 | 17 | 6 | 6 | 24 |

51 of 51 kept `q1` parameters are read exactly once per path. The compiler
declares no `q1` kept parameter, so on its own pool a parameter check is
vacuous; its linear binders are `let` and field binders, which mode 3 cannot
see because `compile-fn` drops `lc-let`'s quantity. The 73 ungraded TFns on
the compiler are outlined blocks and names the closure pass invents, which
have no kernel type.

**P3, the walk has teeth, and `fold` keeps the grades.** Mode 4 doubles each
block's instruction list before the walk: 38 of the 51 go to `qw` (13 of 16,
5 of 7, 20 of 22, 3 of 6); the 13 that hold are read only by a terminator.
Mode 5 walks `(fold t)`, the shipping rewrite: 51 of 51 fit.

**P4, can the kernel re-check what the front translations write?** Mode 7
re-runs the loader's own check on every global body at four points, over the
compiler:

| `Sig` | globals | kernel accepts | refused, first reasons |
|---|---|---|---|
| raw load | 1,945 | 1,945 | none |
| after `specialize-singletons` | 1,915 | 1,912 | `alloc-growing` type mismatch; `mach-gbnw`, `mach-galo` **linear binder usage mismatch** |
| after `seal-erase` (`front-load`'s output) | 1,915 | 1,912 | the same three |
| after `closconv-sig-x` | 1,919 | 1,892 | 27: the three above, the four `$applyn` dispatchers, and 20 higher-order functions by type mismatch, 17 of them prelude and map functions (`m-fold`, `foldr`, `map-list`, ...) and three the compiler's own (`x64`, `emit-with-param`, `emit-with-peep`) |

So the kernel can be the grade's source at load, where it accepts every body,
and cannot re-derive grades after the front translations: one of them breaks
linearity in two defs the kernel itself refuses afterwards, and the closure
pass writes bodies the kernel cannot type by construction. Below the peel, the
TAL checker is the only judge that sees every body.

### Prior art

`records/findings.md` `FD-199` (`:5916`) and `FD-200` (`:5925`); this run adds
no pin.

- **Linear Core**, the strongest precedent, re-types every intermediate Core
  program of every GHC pass for linearity, from scratch, one top-level binding
  at a time (LINCOREPOPL:1057, :1086), and proves thirteen rewrites, inlining
  of a let-bound expression and beta among them (Fig. 8, LINCOREPOPL:1008; the
pinned transcription shows twelve rows where `FD-200` counts thirteen). It refuses
  reverse binder swap, and states the duplication condition at LINCOREPOPL:1051.
  Its apparatus answers laziness (LINCOREPOPL:140-141); this pool is strict
  SSA, so a syntactic use count is the checkable form (`FD-200` bearing (b)).
- **Shipping compilers** re-check types per pass behind an off-by-default flag
  (GHC `-dcore-lint`, FLINT's `check` at FLINTCTRL:89, MLton's `typeCheck`),
  and GHC excludes linearity after desugaring, GHCLINT:3077 "Because
  optimisation passes are not (yet) guaranteed to maintain linearity".
- **Occurrence counts** drive GHC's inliner as a separate unchecked count
  (`FD-199` §1); no source ties Idris 2's or Granule's quantities to inlining
  (`FD-199` §3, `FD-200` §2).
- **Translation validation** costs two to four times the compile
  (NECULATV00:82, :1140); a grade re-check is a syntactic walk, and P1 prices
  it at about 3%.
- **Not found** (`FD-200` §3): a published compile-time figure for any per-pass
  type re-check; a compiler that re-checks quantities through its whole
  pipeline; one that re-checks only the rewritten bindings. A usage grade on a
  global charged by the kernel has no precedent either; Idris 2 and the QTT
  papers treat globals as unrestricted.

**Research owed: none for this call.** The shape rests on the tree's own rules,
the rulings, `FD-199`, `FD-200` and P1 to P4. `FD-199`'s own sources stand
unpinned (its evidence line); `FD-200` names `GHCOCCANAL` and `GHCSIMPINL` as
the pins that already hold GHC's occurrence analyser.

## 3. The delta

Subtract §2 from §1.

1. **D1, the grade on a global.** Nothing produces it: `infer-global` charges
   zero (`kernel.chiral:1101-1105`), and the loader discards the usage it does
   compute (`loader.chiral:403-404`). Missing: the kernel's usage judgement
   widened to a per-body map of global charges, stored per def in `Sig`, and
   the program's sum. The rules exist: `uscale`, `uadd`, `ujoin`, `qfits`.
2. **D2, the transport to `NDef`.** Kept `Pi` quantities die at the peel
   (`compile-front.chiral:199-208`); field quantities never reach `NData`;
   `nc-let` carries `q`. Missing: the per-def global map and the kept
   parameter quantities on `NDef`, the field quantities on `NData`, and the
   maps of bodies that `specialize-singletons` and `closconv-sig` write, which
   P4 shows the kernel cannot re-derive.
3. **D3, the inliner's read and its maintenance.** `X11`'s SPEC counts
   `i-call`s per pool name by hand (`co-index`,
   `docs/elements/specs/E306-called-once-inlining-SPEC.md:244-245`). Missing:
   the read of the pool grade, and the grades each inline writes on its
   output. Nothing is built: `E306` is `superseded` by `X22`
   (`docs/elements/ledger.md:559`, `records/author-calls.md:781`), and `X15`,
   the reader left, is an open row with no design
   (`docs/arcs/emitted-speed-arc.md:578`).
4. **D4, grades in the TAL and the re-check.** `TalTy`, `TFn`, `TalSig` and
   `DCtor` carry no quantity (`ssa.chiral:22-23`, `:43`, `:48`, `:52`), and no
   checker derives usage over TAL. P2 and P3 show the derivation is a cheap
   walk that holds on today's lowered output and catches duplication. This is
   `T0` for grades, the enforcement lane's.
5. **D5, the placement.** `ck-fn` runs by hand in the census
   (`prog/optimizer-census.prog:78`), off the shipping path. Missing: the
   graded re-check in the checker's process on every compile, which waits on
   the shipping call site `enforcement/N8` holds.
6. **D6, coverage.** Each pass that rewrites the pool owes either a published
   proof of grade preservation or the re-check alone; §5 table 3 sorts them.

## 4. The shapes

Three axes, each with its candidates. The tree settles none of them by
citation.

### 4a. Where a global's grade comes from

- **Shape K, the kernel charges it.** `infer-global` charges `q1` to the
  global in a per-body map beside the local vector; `uadd`, `uscale` and
  `ujoin` act on both halves, so a reference under an erased argument costs 0
  and one inside a lambda bound or passed at ω costs ω. The loader stores the
  map with the def; the grade is the sum of maps over the program, plus 1 for
  the entry. *Costs:* the usage type changes at about fifty kernel sites
  (§2's census), and every front translation that writes a body must write
  its map. The kernel's join and scaling compute path-linear usage, which
  differs from a site count between `q1` and `qw` and agrees with it on zero
  (`decision-global-grade-quantity` §1, by `qtt.chiral:17-37`); no reader
  reads `q1` against `qw` on a global, so the gap costs nothing.
  *Forbids:* a grade the kernel did not derive. ⚑ *This said `K` admits fewer
  one-site inlines than a pool count, the gap unmeasured. §7 measured it, 704
  of 746 one-site globals graded ω in the fuller approximation, and with `X11`
  superseded (`:781`) and `X15` reading zero (`decision-global-grade-quantity`
  §6) it has no reader, 2026-11-18.*
- **Shape P, the pool counts it.** After `prune-fix` the pool builder counts
  `i-call`s per name and writes the count on each function; the checker
  re-derives it. *Costs:* `E306`'s `co-index` moved one step earlier, a
  second count beside the kernel's, which is the separate count `FD-199` §1
  names as GHC's and the ruling at `:760` sets aside. *Forbids:* nothing.
- **Shape D, the programmer declares it.** A def written at `1` is checked by
  the kernel, program-wide, to be referenced once; an undeclared def is ω.
  *Costs:* a surface change, and `X11` fires on no def until its source is
  annotated, against 435 one-site functions on the compiler
  (`docs/arcs/parts/emitted-speed-X11.md:429`). *Forbids:* a second caller of
  a def declared `1`.

### 4b. How grades ride the typed pool

- **Shape F, fields.** `TFn` gains its parameter grades, a table of graded
  registers for the `let` binders it lowered, and its per-body global map;
  `TalSig` args and `DCtor` fields gain their grades; the `CEnv` gains the
  linear data set (`sig-ldatas`), so a register outside the table takes its
  type's grade, `q1` for a linear data type and ω otherwise. *Costs:* 35
  `tfn`, 22 `talsig`, 25 `dctor` and 15 `ndef` pattern sites across the tree
  (`grep -c`), mechanical. *Forbids:* a TFn that carries no grades.
- **Shape S, a side table.** A `Map Str FnGrade` beside the pool. *Costs:* no
  pattern site moves, and any pass that rewrites a TFn and forgets the table
  drifts until the checker finds it. *Forbids:* nothing by construction.

### 4c. Where and when the re-check runs

- **Shape R, every compile.** In the checker's process, over every TFn once
  when the pool is built (which judges lowering, outlining and the front
  translations' maps) and over every TFn a pass rewrote, after each pass. A
  failure refuses the compile. *Costs:* 0.058 s per whole-pool walk of the
  parameter half beside `ck-fn`'s 0.052 s (P1), paid once at pool build and
  once per pass; the global-map half and the process crossing are unmeasured
  (P1). It waits on `N8`'s shipping call site.
- **Shape L, behind a flag.** The GHC, FLINT and MLton arrangement
  (`FD-200` §2). *Costs:* nothing per compile. *Forbids:* nothing, and every
  pinned precedent of it lost the property it guarded (GHCLINT:3077).

## 5. The call

**Chosen: K with F and R.** The kernel charges a global reference as it
charges a local one; the grades ride the pool as fields; the TAL checker
re-derives them on every compile, in its own process, after every pass.

- **K over P and D.** The ruling at `:760` makes the quantity the single source
  of usage and has the grade re-derived after every inline; `K` makes the
  kernel's derivation that source for globals as it already is for locals, and
  the TAL checker's re-derivation the second axis `:556` asks for. `P` is the
  separate count `:760` set aside, and a usage count carried beside the grade
  for an inliner is a second source (`decision-global-grade-quantity` §2). `D`
  declares nothing the kernel cannot derive. `K`'s conservatism is a grade
  that fits (`qfits` admits ω over any derived use), and since `X15` reads
  only zero it costs no inline and no soundness. ⚑ *This said `D` gives up
  `X11`'s reach and `K`'s conservatism costs inlines; `X11` is superseded at
  `:781` and `X15` reads zero alone, 2026-11-18.*
- **F over S.** A grade the pool cannot drop is the structural form; the side
  table holds the invariant only while every pass remembers it.
- **R over L.** The direction asks that every pass keep the program
  checkable and be re-checked after it; `:558` puts the in-compile check on
  every compile in the checker's process with a refusal on failure; every
  precedent behind a flag lost the property; and P1 prices the walk at about
  3% of a self-compile.
- **Below the peel the TAL checker is the judge.** P4 shows the kernel accepts
  every body at load and refuses 3 after `specialize-singletons` and 27 after
  the closure pass, so above the peel the kernel derives the grades of loaded
  bodies, a front translation writes the map of each body it rewrites by the
  kernel's rules, and the pool-build walk in R judges those maps.

**Table 1: the questions**

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where does a global's grade live? | RESOLVED: a per-body map of global charges from the kernel, stored per def in `Sig`; the global's grade is the program sum plus 1 for the entry | `records/author-calls.md:760`; `kernel.chiral:1101-1105`, `:1212`; §4a |
| 2 | Where do binder grades live through lowering? | RESOLVED: kept `Pi` quantities and the global map on `NDef`, field quantities on `NData`, `nc-let`'s `q` as today; from `NDef` into the pool as F | `records/author-calls.md:760` (the inliner reads the grade), and `X15` and `enforcement/N84` both read the typed pool (`docs/arcs/emitted-speed-arc.md:578`, `docs/arcs/enforcement-arc.md:1691`), so the grade must reach it; §2 stage table; §4b |
| 3 | How does the inliner read it? | RESOLVED: the pool grade of a function is the sum of the carried maps of the bodies the pool holds, `closconv-sig`'s and `specialize-singletons`' included, never the source maps alone, read once per pass. `X15` reads one bit of it: after its rewrite, the grade re-derived over the rewritten bodies is `q0` and the callee is dropped, or it is not and the callee is kept. Its admission reads `enforcement/N30`'s cost grade alone. No pass counts `i-call`s, and no reader reads `q1` against `qw` on a global | `:760`; `docs/decisions/decision-global-grade-quantity.md` §1, §6, §8 (the dispatch body closure conversion builds for a global referenced only at an erased domain, which only `closconv-sig`'s map counts) |
| 4 | What does an inline write? | RESOLVED: `X15` writes the rewritten caller's map by the kernel's rules over its new body. The copied body's references sit where the call sat, so they enter as the copied TFn's carried map (the def's map less what outlining moved into its blocks, table 2) scaled by the site's quantity, `uscale`, combined by the caller's own `uadd` and `ujoin` at that position, and the call's own charge to the callee leaves with the call. The callee's map is unchanged and the callee's grade is re-summed; each global the copied body names rises by `qadd`, which is LINCOREPOPL:1051's duplication case, safe here since a global body is closed (`decision-global-grade-quantity` §1) | `uscale`, `uadd`, `qadd`, `lib/typing/qtt.chiral:17-22`, `:56-69` |
| 5 | Which IR is re-checked? | RESOLVED: the typed SSA TAL of `lib/lowering/tal/ssa.chiral`, the pool every listed pass rewrites | `docs/arcs/emitted-speed-arc.md` rows `X10` (`E318`), `X22`, `X15`, `X16`, `X18`, `X3` |
| 6 | The re-check's rule | RESOLVED for what X12 hands it: per register, reads summed per path and joined with `qjoin`; an `i-call` argument scaled by the callee's parameter grade; a register outside the graded table at its type's grade; per TFn, each global's derived charge against the carried map; `qfits(derived, carried)` everywhere, the kernel's own test, so the carried grade is the kernel's usage and the re-derivation on the TAL is what it is compared with. Its build is `enforcement/N84`'s | P2, P3; `qtt.chiral:32-46`; `decision-global-grade-quantity` §7; `docs/arcs/enforcement-arc.md:1691` |
| 7 | On the shipping path or behind a flag? | RESOLVED: every compile, in the checker's process, failure refuses | the direction; `records/author-calls.md:558`; `FD-200` §2; P1 |
| 8 | Where the shipping call site comes from | DEFERRED(`enforcement/N8`) | `ck-prog`'s call site on the shipping path (`docs/arcs/enforcement-arc.md:562`); the graded walk runs beside it |
| 9 | Value agreement per rewrite | DEFERRED(`enforcement/N23`, `N43`) | grades say nothing about values; `T1` per pass is theirs (`:577`, `:597`) |
| 10 | The front translations' maps | RESOLVED: each writes the map of each body it rewrites; judged at pool build by R | P4; `:556` |
| 11 | How large is K's gap against a pool count, and which quantity is the grade? | RESOLVED: the grade is the kernel's usage and the only usage source; the gap lies between `q1` and `qw`, where no reader reads, and the two agree on zero, the one value `X15` reads. §7 measured it, 704 of 746 one-site globals graded ω in the fuller approximation | `records/author-calls.md:780`, dissolved to (d) by `docs/decisions/decision-global-grade-quantity.md` §6; §7 FLAG 1 |

⚑ *Questions 3, 4, 6 and 11 read, until 2026-11-18: `q1` admits `X11`'s
splice, `qw` is `X15`'s, `q0` is dead; `X11` drops the callee and adds its map
into the caller's; question 6's build "the enforcement lane's"; question 11
NEEDS-AUTHOR. `:781` superseded `X11` by `X22`, `:780` dissolved to (d), and
`enforcement/N84` opened.*

**Table 2: per pass, what holds its grades** (`FD-200` bearing (c)). The last
column reads once R1, `enforcement/N84`, ships. Today nothing holds any row's
grades, the shipping rows included.

| pass | state | what it does to grades | held by, once `N84` ships |
|---|---|---|---|
| `fold` (`opt-tfns`) | shipping | propagates constants; reads no binder | the re-check alone; P3 measures 51 of 51 kept |
| lowering, `compile-fn` | shipping | writes the grades into the pool | the pool-build walk; P2 measures 51 of 51 |
| outlining | shipping | passes the whole env to `<name>$<n>`; must grade each passed binder by its use inside the block, 0 for an unused one or an erased placeholder, and must split the parent body's global map between the parent TFn and each block, since question 6 checks the map per TFn | the pool-build walk |
| `specialize-singletons`, `closconv-sig` | shipping | rewrite bodies above the peel; write their maps | the pool-build walk; P4 shows the kernel cannot judge them |
| `X10`, `E318` | specced | adds a residual per (callee, binding), a closed constant substituted for each bound parameter, and rewrites each site of a kept pair; drops no original. The residual carries its callee's parameter grades less the bound positions and its callee's map, since a constant names no global and the substitution is grade-preserving under `uscale`; a rewritten caller's map moves the site's charge from the callee to the residual at the same scale | the re-check alone; no published proof (`FD-200`); `docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md` §1 |
| `X22` | designed | makes a function whose every call returns to one continuation a checked continuation of that site, its calls jumps; decides by return location and reads in-degree off the return graph it builds, structure and no grade (`decision-global-grade-quantity` §2). Must move the contified function's map into its host TFn's, since question 6 checks the map per TFn | the re-check alone, once the checker reads `E319`'s continuations |
| `X15` | open | copies a body to several sites; writes question 4's map and drops the callee at a re-derived `q0` | LINCOREPOPL:1051's case; the re-check |

⚑ *Table 2 carried `X11` (`E306`, inlining plus beta, proved at
LINCOREPOPL:1008) and `X10` at `designed` with no write stated. `E306` is
superseded by `X22` at `records/author-calls.md:781`, and `X10` is specced as
`E318` (`docs/elements/ledger.md:571`), 2026-11-18.*
| `X16`, `E296` | specced | one result, several uses | its admission excludes a linear result (`docs/elements/catalog.md:727`); F's type grade makes the re-check enforce it |
| `X3`, `E264` | specced | flattens products; worker parameters take field grades | the re-check alone |
| `X18` | designed | a join's parameters are binders, each jump a call | the re-check alone, once the checker reads joins |

**Requests to the enforcement lane.** Neither is written into
[[arcs/enforcement-arc]] by this run. ⚑ *R1 is now `enforcement/N84`
(`docs/arcs/enforcement-arc.md:1691`), another lane's open row that this
element's mint unblocks; it is cited here and its design is its own. Its
carrier list names parameter grades, the per-TFn global map, `TalSig` and
`DCtor` grades and the linear data set, and omits R1's graded register table
for the `let` binders a TFn lowered, which P2 shows are where the compiler's
own linear binders sit. R2 is carried by `lowering-and-emit/LE50` (`E316`),
which `N84` names as its blocking condition beside this mint, 2026-11-18.*

- **R1, `T0` for grades.** Requirement 7's typed rung carried to quantities:
  the typed pool carries the grades X12 delivers to `NDef` (Shape F: `TFn`
  parameter grades, the graded register table, the per-TFn global map,
  `TalSig` argument grades, `DCtor` field grades, the linear data set in
  `CEnv`), lowering and outlining write them, and a checker beside `ck-fn`
  re-derives them by table 1 question 6 over every TFn at pool build and every
  TFn a pass rewrote, in the checker's process, on every compile, refusing on
  failure. It sits beside `N8` for its call site, `N14` and `N15` for the
  type half of `T0`, and `N23` for the value half per rewrite. Its standing
  falsifier is P3's doubling mutant. Whether the quantity rides on `TalTy` or
  on the binder is that row's to settle; X12 needs only that the inliner can
  read a function's parameter grades and its global map.
- **R2, a finding for `N50`.** `specialize-singletons` writes two bodies the
  kernel refuses on linear binder usage, `mach-gbnw` and `mach-galo`, and one
  on type, `alloc-growing` (P4). Measured; not stretched into any ruling.

No NEEDS-AUTHOR. The audit raised one, question 11 (§7), dissolved at
`records/author-calls.md:780` to (d). Every disposition derives from `:760`,
the author's direction on it, `:558`, `:556`, `:780`, `:781`, `FD-199`,
`FD-200` or P1 to P4.

## 6. The mint packet

- **Elements:** one. The kernel's charge and the transport to `NDef`
  constrain each other through the map's form, and neither is useful alone:
  the kernel's grade has no reader until `NDef` carries it. The TAL carrier
  and the re-check are R1's, now `enforcement/N84`, so this element stops at
  `NDef` and `NData`, and `N84` is the reader `NDef` hands the grade to.
- **Band:** `UNASSIGNED`; the arc holds none (`docs/decisions/decision-lane-split.md`),
  so it mints the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **A global carries the usage grade the kernel derives, and the peel hands every binder's quantity to the back end.** infer-global charges q1 to the named global in a per-body map beside the local usage vector; uadd, uscale and ujoin act on both halves, so an erased position charges 0 and a lambda bound or passed at w scales by w. The loader stores each def's map in Sig; specialize-singletons and closconv-sig write the map of every body they rewrite by the same rules. The peel puts the map and the kept Pi quantities on NDef and each field's quantity on NData; nc-let keeps its q. A global's grade is the sum of the maps of the bodies that lower plus 1 for the entry, the only usage source, and X15 drops a callee when it is q0 after its rewrite | law | Linear Core's per-binding re-typing for linearity (LINCOREPOPL:1057, :1086); QTT's usage scaling (records/findings.md FD-51 §4); no published compiler grades a global (FD-200 §3) | novel | records/author-calls.md:760 ruled (b): the quantity is the single source of usage for the inliner, and globals gain a checked grade re-derived after every inline; the author's direction on it, every optimisation pass keeps the program checkable; :780 dissolved to (d), docs/decisions/decision-global-grade-quantity.md; emitted-speed requirement 7 through X15, and enforcement/N84's re-check of every pass | SH |`
- **Ledger row:** category CK, checker core:
  `| E<NN> | kernel | design | The usage grade on globals: a per-body global charge map in the kernel's usage judgement (lib/typing/kernel.chiral, lib/typing/qtt.chiral), stored per def by the loader (lib/module/loader.chiral), written by specialize-singletons and closconv-sig for the bodies they rewrite, carried with the kept Pi and field quantities onto NDef and NData by the peel (lib/lowering/compile-front.chiral, lib/lowering/lowspec.chiral). Check: the grade of every global on the compiler, summed over the maps of the bodies the pool holds after prune-fix plus 1 for the entry, printed beside the pool's i-call count per name, the two agreeing on zero and compared on nothing else; a reference in an erased argument charged 0; a global passed only at an erased domain, of a global head and of a local head, graded above q0 through the dispatch body closconv-sig writes; fixtures f2, f4 and f6, g graded q0 and uncalled, each exiting 7; a mutant that charges a global nothing and a closconv-sig that writes no map for a body it builds, each convicted by the zero comparison, and the lowering without E325 convicted by f2, f4 and f6. Blocking condition: E325 built. | emitted-speed/X12, E325 | SH |`
- **Size:** about 14 files under `lib/` and `prog/`. New lines about 300:
  the map half of the usage type and its three combinators in `qtt.chiral`
  (40), the kernel's charge and its eleven combining sites (80), the loader's
  store (20), the two front translations' maps (70), the peel's carriers (60),
  a gate root (30). Mechanical edits at the 15 `ndef` sites and the `NData`
  constructor sites. Basis: the `grep -c` census in §2 and §4b; the SPEC
  re-measures.
- **Its gate, for the SPEC to fix:**
  - **Zero agreement.** The grade of every global on the compiler, the sum of
    the maps of the bodies the pool holds after `prune-fix`, `closconv-sig`'s
    and `specialize-singletons`' included, plus 1 for the entry, printed from
    `Sig` beside the pool's `i-call` count per name, read off `compile-fn`'s
    output for the defs `prune-fix` keeps and before `opt-tfns`, since `fold`
    dispatches a case on a known constructor and drops the other branches with
    their calls (`lib/lowering/upper/optimize.chiral:125-142`), which the grade
    still charges. The two agree on zero: a
    grade is `q0` exactly when no pool body calls the name, the entry excepted.
    Nothing else is
    compared, since the kernel's join and scaling make them differ between
    `q1` and `qw` by design and no reader reads that (`decision-global-grade-quantity`
    §1, §6). Unreached defs (`q0`, no call) and a dead recursive group (non-zero
    from its own calls, called) agree.
  - **Erasure.** A reference in an erased argument charged 0. A global passed
    only at an erased domain, of a global head and of a local head (the
    note's §8 probes), graded above `q0` through the dispatch body
    `closconv-sig` writes, while the pool calls it. Should the local-head case
    leave a name the pool calls at `q0`, the lowering keeps a reference the
    kernel erased; whether closure conversion and the peel then erase what the
    kernel erases is the DESIGN re-audit's to settle (note §7). ⚑ *Settled by
    the re-audit, §8: they do not. A saturated call at a `q=0` domain of a local
    head, and one in a `q=0` constructor field, is graded `q0` and called at
    run time; FLAG 1 of §8. `E325`, minted from `lowering-and-emit/LE60`, erases
    both; on its prototype the local-head value reference keeps its dispatch
    copy as on the shipped binary (§9), so this row stands as written,
    2026-11-18.*
  - **The lowering's erasure.** `f2`, `f4` and `f6` (§8) as fixtures: `g` graded
    `q0` and no pool body calling it, each exiting 7 under a 5 s timeout. They
    hold once `E325` is built, and the lowering without it, the shipped
    binary's behavior at those sites, convicts all three under the zero row.
  - **Mutants.** `infer-global` charging nothing, and a `closconv-sig` that
    writes no map for a body it builds, each convicted by the zero row.
  - **Not this gate's.** The kernel's grade against question 6's re-derivation
    on the TAL, `qfits(derived, carried)`, is `enforcement/N84`'s gate, since
    the TAL carries no grade until `N84` builds Shape F.

  ⚑ *The gate read "every kernel grade fitting its pool count under
  `qfits`". Read as `qfits(kernel, pool)` it refuses every one-site global
  the kernel grades ω, `op-cmp?` the plain case and 704 of 746 in §7's fuller
  approximation; read as `qfits(pool, kernel)` it refuses `x-epilogue`'s `q1`
  against three sites, which only §7's arm-only mode gives, the fuller mode
  lifting it to ω. Either way it refuses a correct grade. Corrected to the
  comparison on zero that (d) fits, `docs/decisions/decision-global-grade-quantity.md`
  §7 and §8, 2026-11-18.*
- **Order.** **Blocking condition: `E325` built**, which itself waits on
  `E322` built (`docs/elements/ledger.md:578`); without it the zero row fails
  on `f2`, `f4` and `f6`. It lands before `X15` reads a grade, and before `enforcement/N84`
  builds, which waits on this mint and on `lowering-and-emit/LE50`
  (`docs/arcs/enforcement-arc.md:1691`). `X15` ships reading the grade only
  once `N84`'s re-check is on the shipping path, since `:760` has the grade
  re-derived and checked after every inline.
- **Carried to existing rows, each by a `revisit`:** `X15`'s cell, which
  drops a callee at a re-derived `q0` and writes question 4's map;
  `E318`'s SPEC (`docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md`
  §1, §5), whose `:94` and `:377` read the re-checked quantity as `:780`,
  open, under a header ⚑ at `:12` that reads it settled, and whose
  residuals and rewritten callers carry table 2's grades; `X22`'s design,
  minted `E321` (`docs/elements/catalog.md:752`),
  which moves a contified function's map into its host TFn; `X16`/`E296`,
  whose linear exclusion `N84` enforces; `X3`/`E264` and `X18`, each resting
  on the re-check alone (table 2). ⚑ *This carried `X11`'s SPEC
  (`docs/elements/specs/E306-called-once-inlining-SPEC.md`), its `co-index`
  replaced by question 3's read, and `X15` reading `qw`. `E306` is superseded
  at `:781` and `X15` reads zero, 2026-11-18.*
- **New roster rows:** none in [[arcs/emitted-speed-arc]]. The owed work
  outside this element is `enforcement/N84` (R1) and `lowering-and-emit/LE50`
  (R2), each another lane's row, cited only.
- **Related:** `E325` ([[arcs/parts/lowering-and-emit-LE60]]), [[arcs/emitted-speed-arc]], [[arcs/enforcement-arc]] `N6`, `N8`,
  `N13`, `N14`, `N15`, `N23`, `N43`, `N50`, [[decisions/decision-preserve-check]],
  [[banks/erasure]], [[records/findings]] `FD-51`, `FD-199`, `FD-200`.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `3ab4bbcb`. **Verdict: BLOCKED.** Nothing
is minted and the roster row stays `designed`. No file under `lib/`, `bin/` or
`prog/optimizer-census.prog` moved between `8bfae176`, where §2 was measured,
and `3ab4bbcb`; `records/author-calls.md` changed only at `:763` and `:772`,
and `docs/arcs/enforcement-arc.md` only by rows appended at its end, so §2's
line citations stand apart from the FIXes below.

**What holds.** Every §2 and §5 citation into `lib/`, the arcs, the ledger, the
catalog, the banks, `records/` and the pins was opened at HEAD. The kernel's
global arm, application rule and `close-binder` say what the stage table says
(`lib/typing/kernel.chiral:1027-1031`, `:1127`, `:693-697`), the census counts
are exact (11 lines carrying `uadd`, `uscale` or `ujoin`, 14 `uzero`, 25
`(List Qty)`; 35 `tfn`, 22 `talsig`, 25 `dctor`, 15 `ndef` pattern sites), and
the enforcement rows carry the states table §2 gives them
(`docs/arcs/enforcement-arc.md:560-604`). The linear-core, GHC, FLINT and
Necula lines resolve in their pins. No bank shows a usage grade on a global or a
pool use count built, so check 2 finds no phantom. The row designs no
primitive in a position the attack-position bank lists, so check 6 does not
apply.

**Probes re-run**, on `bin/chirality-bin` sha256 prefix
`a2fe716b5717543011fb281d`, each under `tools/contain/contain.sh -m 1024 -t 900`,
one at a time, from §2's scratch directory.

| probe | result |
|---|---|
| mode 3 over `prog/compiler.prog` | 1,984 TFns, 1,911 graded, 0 `q1` parameters, 3,744 `qw`, peak 376 MB, as P2 |
| mode 7 | raw load 1,945 of 1,945; after `specialize-singletons` and after `front-load` 1,912 with the same three refusals; after the closure pass 1,892 with 27, as P4, whose composition is now corrected |
| P1, wall clock, modes 1, 3 and `cc` five times each | medians 1.918, 2.079 and 2.611 s: the host ran about 40% slower than on 2026-11-17 and its spread (0.25 s) exceeds the walk |
| P1, user plus system CPU, the same | medians 1.878, 1.952 and 2.605 s: the walk costs 0.074 s, 2.8% of the self-compile, which agrees with P1's 0.058 s and 3% |

So P1's figure reproduces for what it measures, which is one walk of the
parameter half in one process. Shape R's price is larger by a walk per pass and
by two halves nobody measured; the FIXes below say so where §2, §4c and the
verdict paragraph read 0.06 s as R's cost.

**K against a site count, measured here.** `x12audit/kgap.py` in the session
scratchpad (`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x12audit/kgap.py`)
approximates Shape K over the source of `prog/compiler.prog`'s blob (1,945
defs): a reference charges the scale it sits at, an unannotated `let` value
sits at ω (the parser writes quantity 2 for a binder with none,
`lib/surface/parse.chiral:279`), case arms join by `qjoin`, and, in the fuller
mode, each argument sits at its callee's domain quantity, ω when undeclared. It
is an approximation of the kernel and is not the kernel.

| mode | globals referenced at one site | of them, graded `q1` by K | graded ω |
|---|---|---|---|
| arms joined and unannotated `let` values at ω only | 746 | 294 | 452 |
| the same plus arguments scaled by the callee's domain | 746 | 42 | 704 |

`op-cmp?` is the plain case: called once, as a scrutinee inside one arm of
`fused-of`'s case (`lib/lowering/mach/emit-core.chiral:397-399`), it joins `q1`
with the other arms' `q0` to ω (`qjoin`, `lib/typing/qtt.chiral:32-37`). The
other direction exists as well: a global the kernel's rules reach once in each
of several arms joins to `q1` with several sites, and the arm-only mode finds
two such (`x-epilogue`, three sites in `x-ret`, `lib/lowering/x64/mach.chiral:1845-1857`;
`arm-ctx-tl`), which argument scaling then lifts to ω. §4a and §5 attribute K's
gap to a lambda passed at ω and call it a cost in inlines and none in
soundness. The measurement says the kernel's join and scaling compute
path-linear usage, which is a different quantity from the one site `X11`
splices and then drops the callee for (`docs/elements/specs/E306-called-once-inlining-SPEC.md:231-232`),
while question 3 says no pass counts `i-call`s. FLAG 1 carries it.

**FIXes made here.**
- `TalSig` and `DCtor` sit at `lib/lowering/tal/ssa.chiral:48` and `:52`; the
  stage table and D4 read `:47` and `:51`.
- P1's medians for mode 0 and `cc` are 1.139 and 1.924 s from the recorded
  runs; the table read 1.138 and 1.923.
- P1's method now says a callee with no kernel type scales by 1 (`gp-nthq`'s
  default), and P1 now names the three costs of R it does not measure. The
  verdict paragraph and §4c's R now price one walk of the parameter half and
  say R pays it per pass.
- P4's closure-pass row named the `$applyn` dispatchers and the prelude's
  higher-order functions; three of the 27 are the compiler's own (`x64`,
  `emit-with-param`, `emit-with-peep`), and the dispatchers number four.
- Linear Core's Fig. 8 shows twelve rows in the pinned transcription where
  `FD-200` counts thirteen; the line now cites the figure and says so.
- Prior art said no research is owed; `FD-199`'s sources stand unpinned by its
  own evidence line, which the paragraph now states, with the two pins `FD-200`
  names in their place.
- Question 2's RESOLVED cited only this artifact's own sections. It now cites
  `:760` and `X11`'s pool-level count, from which the pool carrier follows.
- Question 11 was DEFERRED to the SPEC of an element that does not exist; it is
  now the audit's NEEDS-AUTHOR.
- Table 2's last column read as present state for the shipping rows. It now
  reads "once R1 ships", and the caption says that nothing holds any row's
  grades today. The outlining row now owes the split of the parent's global
  map across the TFns it emits, without which question 6's per-TFn check
  refuses today's lowering wherever a global's one charged site moves into an
  outlined block.
- §2's stage table now carries `E83`'s specced `lin` field on `NData` and
  `DData` and `E296`'s linear set, both unbuilt and both on the constructors D2
  and Shape F edit.
- The ledger row lacked the owner cell and the check clause that the ledger's
  recent rows carry; both are added from "Its gate".
- Frontmatter `status: draft` to `blocked`.

**FLAGs.**

FLAG 1, author-tier, blocking. **Which quantity a global's grade is.** Under the
kernel's own rules a global's charge is scaled by every `let` and argument
quantity it sits under and joined across case arms, so it measures path-linear
usage. By the approximation above that grades 704 of the compiler's 746
one-site globals ω, and it can grade a global called once in each of two arms
`q1`, which is two sites for an inliner that splices one and drops the callee.
*Question, verbatim:* "Is the grade a global carries the kernel's usage in its
full QTT sense, scaled by `let` and argument quantities and joined across case
arms, so that `X11` reads a path-linear grade and still has to find its one
site, or is it a site count over the same `Qty` set, added across arms and
scaled only to 0 in an erased position, derived by the kernel and re-derived on
the TAL, which is what `X11` and `X15` act on?" Whichever is ruled, §4a's
costs, §5's K-over-P reasoning, questions 3, 4 and 6, the catalog row and the
gate change with it, and `:760`'s "single source" reads on the answer.

⚑ *Answered 2026-11-18: `records/author-calls.md:780` dissolved to (d),
`docs/decisions/decision-global-grade-quantity.md` (settled). The grade is the
kernel's usage and the only usage source; `X11`, the one reader of `q1`
against `qw`, is superseded by `X22` at `:781`; `X15` reads `q0` of the grade
re-derived after its rewrite, summed over the bodies that lower. §4a, §5, table
1 questions 3, 4, 6 and 11, table 2, the catalog and ledger rows and the gate
are corrected in place.*

FLAG 2, for the session, blocking. **R1 has no roster row, and §6's split reason
does not hold without it.** The ruling at `:760` has the grade re-derived and
checked after every inline, and its direction has every pass re-checked. §5
chooses where (R) and how (question 6), and hands the build to R1, a request
`docs/arcs/enforcement-arc.md` carries nowhere, and no other arc holds it. R1 also holds Shape F's carrier into `TFn`,
which is the inliner's own input, since `X11` reads the typed pool. §6 keeps
the kernel charge and the transport in one element because "the kernel's grade
has no reader until `NDef` carries it", and `NDef` has no reader either until
F carries the grade into the pool. *Question, verbatim:* "Does the §6 element
extend through lowering into Shape F's fields on `TFn`, `TalSig` and `DCtor`,
so that `X11` has its input in this lane and R1 keeps only the checker, or does
the enforcement lane open R1, carrier and checker, as a roster row before
`X12` mints?"

⚑ *Answered 2026-11-18 by the second branch: the enforcement lane opened
`enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), carrier into `TFn`,
`TalSig` and `DCtor` and checker both, blocked on this mint and on
`lowering-and-emit/LE50`. §6's split stands, with `N84` the reader of what
`NDef` carries. `N84` is cited here and its design is its own.*

**On the re-check and `enforcement/N8`, under
`.planning/protocol/reconcile.md` §Proper or not at all.** The minted element
would be no stand-in by itself: nothing in it is replaced later, and §6's order
keeps `X11` and `X15` from reading a grade until R1's re-check ships. Waiting
on `N8`, a minted row (`E18`) that owns the shipping call site
(`docs/arcs/enforcement-arc.md:562`), is a precondition and an honest one. What
the protocol does not admit is the other half: an open precondition is queued
work, and the re-check that `:760` makes part of the grade is queued as a row
nowhere, so the design's "every compile, refusing on failure" is a decision
with no owner. Until R1 lands, the maps `specialize-singletons` and the closure
pass write are vouched for only by the passes that wrote them, against `:556`;
no reader sees them before R1, so this costs nothing at run time, and it is
one more reason R1 must exist before the grade does. R1's refusal also cannot
ship while PRB-215 stands (`records/lenses/problems.md:2853`), since the
pool-build walk would refuse `mach-gbnw` and `mach-galo` in the self-compile;
PRB-215 names `X12` its owner and §6 schedules no repair, so R1's row, or this
element, owes it. ⚑ *`lowering-and-emit/LE50` (`E316`) now holds PRB-215's
repair (`docs/arcs/lowering-and-emit-arc.md:691`), and `N84` names it as a
blocking condition, 2026-11-18.*

**Next step.** ⚑ *Both FLAGs are answered (2026-11-18, `records/emitted-speed-arc.md`
ES-17); the frontmatter moves `blocked` to `draft`.* This design is re-audited
at DESIGN level on the delta ES-17 names.

## 8. Design re-audit, 2026-11-18

`pipeline-audit` at DESIGN level on ES-17's delta, at `7dda471a`, on
`bin/chirality-bin` sha256 prefix `5c559476497caa011f07296f`. **Verdict:
BLOCKED.** Nothing is minted and the roster row stays `designed`. Since
`8bfae176`, where §2 was measured, `lib/` moved only by `E278` and `E279`
(`38f1263f`) in `lib/typing/kernel.chiral`, `lib/surface/pretty.chiral` and
`lib/typing/diag.chiral`, and the compiler was promoted from `a2fe716b`; P1 to
P4 stand as measurements dated to their binary and were not re-run.

**The question ES-17 left open: the lowering erases less than the kernel.**
Probes in the session scratchpad
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x12rr/`),
each under `tools/contain/contain.sh -m 1024 -t 900`, peak 16 MB. `h` loops
forever and `g` calls `h`, so a program that calls `g` at run time times out
(124) and one that does not exits 7. No body but the probe's names `g` at a
non-zero scale, so the kernel's grade of `g`, summed over every body, is `q0`
in each row below except `f7`.

| probe | `g (h n)` sits | kernel | run | controls, `g n` replaced by `5` |
|---|---|---|---|---|
| `f1` | at a `q=0` domain of a global head | accepts | 7 | |
| `f2` | at a `q=0` domain of a local head, `(k (g n) n)` | accepts | 124 | `f2c`: 7 |
| `f3` | in a `q=0` `let` value | accepts | 7 | |
| `f4` | in a `q=0` constructor field, `(box (g n) 7)` | accepts | 124 | `f4c`: 7 |
| `f6` | at a `q=0` domain of a local head holding a lambda's closure | accepts | 124 | `f6c`: 7 |
| `f7` | called directly | accepts | 124 | |

The kernel scales an argument by its domain's quantity at any head
(`lib/typing/kernel.chiral:1212`) and a constructor argument by its field's
quantity (`:1430-1441`). The peel reads erased positions only off a global or
primitive head (`lib/lowering/compile-front.chiral:155-161`) and keeps every
constructor argument (`:169`); `lc-let` at `q0` drops its value
(`lib/lowering/upper/lower.chiral:309`, `:394`). So in `f2`, `f4` and `f6` a
global the grade calls `q0` is called by the lowered code. `f4` involves no
closure conversion, so the dispatch body `closconv-sig` writes, which carries
the note's value-reference probes (`decision-global-grade-quantity` §8), does
not reach it. The local-head half is the mechanism `lowering-and-emit/LE35`
names for a type argument (`docs/arcs/lowering-and-emit-arc.md:312`, open,
unminted), whose scope as written stops at type arguments. The field half was
measured by `X1` as a representation gap, a `q=0` field taking a word, and left
to no row (`docs/arcs/parts/emitted-speed-X1.md:116-119`, `:305`).
[[banks/erasure]] shard A reads "a `q=0` binder has no runtime presence" as
built (`docs/banks/erasure.md:78`); these probes give a `q=0` argument and
field runtime presence, which is named for a `doc-audit`.

**The §6 gate.** The comparison on zero fits (d): `qadd`, `qmul` and `qjoin`
are `q0` only as `decision-global-grade-quantity` §1 states
(`lib/typing/qtt.chiral:17-37`). Two defects. The pool count was unplaced,
and the shipping pool is read after `opt-tfns`, whose `fold` drops the
branches of a case on a known constructor, so a correct non-zero grade could
meet a zero count; FIXed to read the count before `fold`. And the zero row
runs on the compiler, which holds no global in an erased value position
(`decision-global-grade-quantity` §8), so it passes over `f2`, `f4` and `f6`;
each convicts today under the zero comparison, which is the falsifier FLAG 1's
repair needs. The two mutants are aimed: `infer-global` charging nothing
zeroes every global the pool calls, and a `closconv-sig` writing no map loses
the charges of the bodies it lifts and the dispatch bodies the erasure row
reads.

**Question 4 holds, sharpened.** Scaling the copied body's map by the site's
quantity is `uscale` (`qtt.chiral:65-69`); the caller's map is re-derived over
its new body, so the saturating `qadd` is never inverted to remove the call's
own charge. Question 6 checks the map per TFn and outlining splits a def's map
across its blocks (table 2), so the map copied is the copied TFn's; FIXed.

**What X12 hands `E318`'s re-check.** Nothing `E318` reads directly: `E318`
rewrites TFns, which carry no grade until `enforcement/N84` builds Shape F.
X12 hands `N84` the per-def map and kept `Pi` quantities on `NDef`, and table
2 states what a residual and a rewritten caller carry for `N84` to re-derive;
`E318`'s constants are `I64` literals (`docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md:354`),
so a residual names no new global and the table's row holds. `E318`'s SPEC
reads `:780` settled in a header ⚑ (`:12`) and open at `:94` and `:377`; the
carried-row line now says so.

**One element, and no stand-in by its boundary.** The kernel charge and the
transport still constrain each other through the map's form, and `N84` is the
open row that reads what `NDef` carries (`docs/arcs/enforcement-arc.md:1691`).
Before `N84` lands the grade has no reader but its own gate, and `X15` waits on
`N84` (§6 Order), so nothing is replaced later. What fails the
`.planning/protocol/reconcile.md` §Proper or not at all test is FLAG 1: minted
as written, the element ships a grade that is wrong on zero for `f2`, `f4` and
`f6`, and either `X15` would drop a called function after inlining its live
sites or `N84`'s pool-build walk would refuse those programs, which compile and
run today.

**Citations.** Every §2, §3, §5 and §6 citation was opened at `7dda471a`. The
kernel lines moved with `E278` and `E279`; the rest hold. FIXes:

- `infer-global` `:1027-1031` to `:1101-1105`, the application rule `:1127` to
  `:1212`, `close-binder` `:693-697` to `:710-714`, `sig-ldatas` `:248` to
  `:252`, in the first-design paragraph, the stage table, D1 and question 1.
  §7 keeps its lines, dated to `3ab4bbcb`.
- The stage table gains the peel's erased-argument row.
- D3: `E306`'s `co-index` sits at `:244-245`, and `E306` is `superseded`
  (`docs/elements/ledger.md:559`); `X15`, the reader left, is open with no
  design.
- §6: the gate's pool count is read before `fold`; the erasure row records
  this audit's settlement; the `E318` line notes the SPEC's header ⚑; `X22`
  is minted as `E321` (`docs/elements/catalog.md:752`).
- Question 4: the copied TFn's map.
- Frontmatter `status: draft` to `blocked`.

**Prior art.** No new query run. `FD-51` §4 and `FD-199` §3 report Idris 2
inlining after erasure; whether its erasure covers an argument at an erased
domain of a local head, or an erased constructor field, is unpinned and owed to
a `research` run if the repair leans on it. Lean 4 counts only run-time relevant
fields, as `X1` §5 row 5 records.

**FLAG 1, for the session, blocking. The lowering keeps three positions the
kernel erases, and X12 owns no repair.** Under (d) the grade is the kernel's
usage alone, so `X15`'s drop at `q0` and `N84`'s re-check are sound only where
the lowered code references no global the kernel charged 0. `f2`, `f4` and
`f6` break that. *Question, verbatim:* "Does X12's element take the repair,
the peel erasing every argument at a `q=0` domain, local and lambda heads
included, and every `q=0` constructor field, with `f2`, `f4` and `f6` as gate
rows, or is the repair a lowering-lane row, `LE35` widened to value arguments
and a new row for the field, named in §6's order as a blocking condition on
`X15` and `N84` beside `LE50`?" Either way §3 gains the delta item, §4 its
shapes (how the peel learns a local head's quantities, which `NCore` does not
carry; how a dropped field leaves `NData`, beside `E83`'s specced `lin` field)
and §6 its gate rows.

**Next step.** The session answers FLAG 1 by a `revisit` of this design, then
this design is re-audited at DESIGN level on that delta.

## 9. Design re-audit, 2026-11-18, the third

`pipeline-audit` at DESIGN level on §8's FLAG 1, at `bf673427`, on
`bin/chirality-bin` sha256 prefix `5c559476497caa011f07296f`. **Verdict:
PASS.** The row mints with its blocking condition `E325` built. `lib/` and the
binary are unchanged since `7dda471a`, where §8 ran, so §8's line citations
stand.

**FLAG 1 is answered by `E325`.** `lowering-and-emit/LE60` took the repair
(its second branch), audited PASS on `E322`'s shape
(`docs/arcs/parts/lowering-and-emit-LE60.md` §8) and minted `E325`
(`docs/elements/ledger.md:578`, `docs/elements/catalog.md:756`): closure
conversion writes 0 at each `q0` argument of a local head's dispatch, and `q0`
constructor fields leave the cell. Its blocking condition is `E322` built.

**The probes on the combined prototype.** `G1`, LE60's `E322` plus `LE60`
compiler (session scratchpad `le60b/G1`), against the shipped binary, each
compile and run under `tools/contain/contain.sh -m 1024 -t 900`, one at a
time, peak 17 MB, outputs in `x12r3/` beside §8's `x12rr/`:

| probe | shipped | `G1` | `G1` ELF against its control |
|---|---|---|---|
| `f1`, `f3` | 7 | 7 | |
| `f2` | 124 | 7 | byte-identical to `f2c` |
| `f4` | 124 | 7 | byte-identical to `f4c` |
| `f6` | 124 | 7 | byte-identical to `f6c` |
| `f7`, called directly | 124 | 124 | |
| `f2c`, `f4c`, `f6c` | 7 | 7 | |

On `G1` no lowered code in `f2`, `f4` or `f6` names `g`: each ELF equals the
one where `(g n)` is a literal. So under `E325` a `q0` grade is a fact about
the lowered code at all three positions, and no probe shows a `q0`-graded
global called at run time. `f7` keeps its call, as it must. The shipped
binary's three ELFs differ from their controls by 556, 498 and 603 bytes.

**The gate rows on `G1`.**

- *Zero agreement on the compiler.* `G1` compiling HEAD's blob gives a binary
  byte-identical to the shipped one, since the compiler holds no local head
  called at a `q0` domain and no `q0` field
  (`docs/arcs/parts/lowering-and-emit-LE60.md:164-175`), so the compiler's
  pool and the row's inputs do not move.
- *Erasure.* `decision-global-grade-quantity` §8's `p2c` (an erased value
  reference at a local head) and `p4c` (at a global head) carry `g`'s constant
  twice on `G1` as on the shipped binary, `p5c` (unreferenced) once and `p7c`
  (called) once. `E325` blanks the argument and leaves the dispatch copy
  closure conversion builds for a value reference, so the row's premise holds
  as §6 states it; the pool's `i-call` count beside the grade is the SPEC's to
  measure.
- *The lowering's erasure.* `f2`, `f4` and `f6` are added as gate rows: they
  pass on `G1` and convict the shipped lowering under the zero row.

**Citations.** The rulings the row sits under, `records/author-calls.md:760`
with its direction, `docs/decisions/decision-global-grade-quantity.md` and
`:781`, say what §1 and §5 say. `docs/arcs/enforcement-arc.md:1691` is
`enforcement/N84`, another lane's row, blocked on this mint and `LE50`, cited
only. `docs/banks/erasure.md:78` changed under its doc-audit (`f68e4aae`).
`lib/typing/kernel.chiral:1101-1105`, `:1212`, `:1430-1441`, `:710-714`, `:252`,
`lib/lowering/compile-front.chiral:155-161`, `:169`, `:175-181`, `:199-208` and
`lib/lowering/upper/lower.chiral:309`, `:394` were opened at HEAD and hold, as
do the ledger, catalog, arc and `records/` lines §2 to §6 cite.

**FIXes.**

- §1 gains the two rulings it lacked: the decision note and `:781`.
- §2's bank line reads shard A as the bank now states it.
- §2's stage table names `E325` on the peel's erased-argument row.
- §6: the erasure row's ⚑ names `E325` and drops "lambda head"; a gate row for
  `f2`, `f4` and `f6`; Order reads "Blocking condition: `E325` built"; the
  ledger row gains the fixtures, the mutant and the blocking condition, and
  `E325` in its owner cell; Related names `E325`.
- §8's `f6` row read "a lambda head". Its head is the local `k` holding a
  lambda's closure, the same rewrite as `f2`
  (`docs/arcs/parts/lowering-and-emit-LE60.md` §2); a lambda in head position
  is refused by name (`f8`).
- Frontmatter `status: blocked` to `draft`.

**Prior art.** No new query. LE60's catalog row carries the erasure precedent
(`FD-64`); §8's owed Idris 2 question is unneeded, since the repair leans on
the tree's own kernel rules.

**Next step.** Mint the row (`pack.py emitted-speed/X12 --mint`), then
`design-to-spec`, whose build waits on `E325` built.
