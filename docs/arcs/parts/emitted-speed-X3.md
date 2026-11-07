---
row: emitted-speed/X3
arc: emitted-speed
title: the transformation itself: which of scalar replacement, constructed-product-result and argument flattening this is, whether they are one candidate or four, and whether it sits above the erasure seam where `fold` is the only pass today
kind: law
origin: new
req: 1, 2
status: draft
updated: 2026-11-07
---

# emitted-speed/X3: the transformation that stops building a product a call hands straight on

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a pass exists that finds the products a program builds only to
  take apart again across a call, and removes the cell: the callee returns the
  fields as words through `X2`'s n-ary return, the caller binds them directly,
  and a parameter whose product the callee only takes apart receives the fields
  instead. Everywhere a product meets a one-word seam (a closure, a type
  variable, a field of another value) it stays the cell it is today, built no
  more often than today. The pass is meaning-preserving and graded alone.
- **Serves:** requirement 1 of [[arcs/emitted-speed-arc]], "**The round subject
  allocates nothing.**" (`docs/arcs/emitted-speed-arc.md:254`), as its producer:
  `X2` builds the form and moves no figure by itself
  (`docs/arcs/parts/emitted-speed-X2.md:26-28`). Requirement 2, "**Every
  transformation this arc adds is graded alone before it ships, and the
  compiler still reproduces itself.**" (`:261`), because the pass fires on the
  compiler's own source (§2).
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**"
- **Handed down by `X2`.** Who produces n-word functions and who binds a
  `case`'s fields from one (`emitted-speed-X2.md:390`, question 7); the
  one-word wrapper at `E256`'s dispatcher and at a type variable (`:272-286`,
  `:389`); and `nb-pool-read`'s one-word failure arms (`:392`, question 9).

## 2. What the tree holds

Measured 2026-11-07 against `HEAD` `770550e7`, code read from `git archive HEAD`
into this session's scratchpad. Probes ran on `bin/chirality-bin` extracted from
`HEAD`, sha256 prefix `ee5f926967276e702afe3b54` (the binary `X2` measured), one
compile at a time, `claude-sandbox`, 12 vCPU, `MemTotal` 8,153,320 kB, no swap,
`/proc/loadavg` 1.38 with a build running beside it.
The design audit re-read every cited line on 2026-11-07 at `HEAD` `c86d8da2`,
where no cited `lib/`, `prog/` or `tools/bench/` file had changed since
`770550e7`, and re-ran the probes one at a time on that `HEAD`'s binary, sha256
prefix `de80e2bae70342274f25b6ec` (1,675,640 B, after `E258`), `MemAvailable`
7,211,328 kB, `/proc/loadavg` 1.07 to 1.20. `sI` 136 B and `sD` 4,696 B per
iteration, `u0`/`u1` and the census reproduce, and the `sites` row below is the
audit's.

- **Bank:** none holds this concept. `X2` measured the absence
  (`emitted-speed-X2.md:48-56`) and the arc records it
  (`docs/arcs/emitted-speed-arc.md:110`, "**Neither bank holds a shard for an
  unboxed product**"). `X2` set the bank as owed once `X1` settles, so that
  `X1`, `X2` and `X3` land in one home. ⚑ This run was confined to its one
  artifact and builds no bank. The skill asks for one before continuing, and
  the owed bank is unchanged by this design.

### The measured sites, today

| site | what builds the cell | bytes | where |
|---|---|---|---|
| `qround`'s `Q4`, eight calls per double round, each `case`d at once | `(q4 a2 b2 c2 d2)` as the only tail | 40 B, 80 per block, 3,200 B | `lib/crypto/chacha.chiral:74-80` (the def), the eight call sites `:87-94` |
| `dround`'s `St`, its argument `case`d at once, its result passed to `rounds` as an argument | `(st e0 … h3)` as the only tail | 136 B, 10 per block, 1,360 B | `lib/crypto/chacha.chiral:83-96`; `rounds` at `:100-104` passes `(dround s)` on, and returns its own argument `s` in the false arm |
| `block-init`'s `St` in `sD`, passed straight to `rounds` | `(st C0 …)` | 136 B per block | `lib/crypto/chacha.chiral:114-122`; `sD` at `tools/bench/crypto-kernel.sh:81-86` |
| `PoolReadR` per `pool-read` in the neuron loop, `case`d at once | hand-authored `nb-pool-read`, `(ti-cona 16 0 …)` | 24 B per read | `lib/lowering/tal/sys.chiral:1177`; the crossing row `lib/lowering/tal/crossing-wraps.chiral:52`; the consumer `tools/bench/neuron-loop.sh:56-62` |

**Probe `sI`/`sD`.** `tools/bench/crypto-kernel.sh alloc`, its subject loop
trimmed to `sI sD`, run from a scratch copy whose `ROOT` is the `HEAD` archive.
`sI-init-alloc` 136 B per iteration, `sD-rounds-alloc` **4,696 B** per
iteration over 1,000. That is 136 for `block-init` plus 4,560 for ten double
rounds, 80 `Q4` at 40 and 10 `St` at 136, the figure
`docs/benchmarks/crypto-kernel-allocation.md:88` recorded on an older binary.

**Probe `sites`, the audit's.** `tools/bench/crypto-kernel.sh sites` on
`de80e2ba…` counts `lea rcx,[rax+40]` 14 times in `sA`'s ELF, **seven** 40 B
sites, and three 136 B sites. The instrument reads a cell's size and not its
type. A subject importing `prelude/prelude`, `ports/stdio` and `ports/process`
with a `compile-main` returning 0 carries six 40 B sites and no 136 B site; the
same subject importing `crypto/chacha` as well carries seven and three. So
`chacha`'s closure contributes exactly one 40 B site, `Q4`'s, and three `St`
sites (`block-init`, `dround`, `st-add`, `chacha.chiral:114-134`), and six 40 B
sites in `sA` belong to other four-field cells.

### The pass seam as built

| what exists | where | rung | reached by |
|---|---|---|---|
| the typed IR the pass would read: `i-con` names its data type and constructor, `tt-case` binds a branch's fields into `dsts`, `TFn` carries `params` and one `ret` | `lib/lowering/tal/ssa.chiral:30`, `:38-40` | IMPLEMENTED | lowering, `fold`, the checker |
| the data environment: every constructor's field types | `DCtor`, `DData`, `lib/lowering/tal/ssa.chiral:48-49` | IMPLEMENTED | `CEnv`, erasure |
| `fold`, the only pass, run **per definition**: `lower-pool` calls `(opt-tfns (cons main extra))` on one def's TFns as it lowers them | `lib/lowering/compile-back.chiral:243-247`, the call at `:268` | IMPLEMENTED | every lowered def |
| `fold`'s static `case` dispatch fires on a **nullary** constructor only: `i-con` records a constant only when `srcs` is `nil`, and `dispatch` takes a branch only when its `dsts` are `nil` | `lib/lowering/upper/optimize.chiral:100`, `:130-136` | IMPLEMENTED | `fold-block` |
| the whole typed pool exists once, at two back entries: `lower-pool`, then `prune-fix`, then `fp-nfns` takes the erased halves | `back-program-x`, `lib/lowering/compile-back.chiral:420-428`; `lower-defs`, `:271-274` | IMPLEMENTED | `back-program-x` is the shipping compile, called from `ca-round` (`lib/lowering/compile-all.chiral:39`), and it runs the dispatcher probe after it (`:429-433`). `lower-defs` is called only by `back-program` (`:334-338`), which nothing under `lib/` or `prog/` calls (audit grep, 2026-11-07) |
| `E256`'s `$apply_n` dispatchers are ordinary defs in that pool: `u-globs` adds each as a global with a term body, and `back-program-x` probes them as `NDef`s | `lib/lowering/upper/closconv-driver.chiral:246-249`; `lib/lowering/compile-back.chiral:393-399` | built | every closure call, so a closure target is a direct `i-call` inside a pool TFn |
| erasure keeps a TFn paired with its NFn: `filter-erasable` erases each TFn before `prune-fix` runs | `lib/lowering/compile-back.chiral:175-190`, `:255` | IMPLEMENTED | both entries |
| the representation decision: `is-enum` boxes any type with a fielded constructor, and `i-con` erases to `n-cona` | `lib/lowering/tal/erase.chiral:75`, `:198-202` | IMPLEMENTED | every constructor |
| a crossing is an `i-prim` at the typed level and erases to a call into its hand-authored wrapper, whose returned cell a value crossing keeps | `erase-instr-onto`, `lib/lowering/tal/erase.chiral:217-233`, the comment at `:224` | IMPLEMENTED | `pool-read`, `pool-create`, every crossing |
| a non-tail `case` is outlined into `name$N`, its scrutinee passed as the **last** parameter | `outline`, `lib/lowering/upper/lower.chiral:311-320` | IMPLEMENTED | `expr-case` |
| `E256`'s dispatcher calls its targets by name and states its return as the word | `lib/lowering/upper/closconv-driver.chiral:249` | built | every closure call |
| no function is dropped for being unreferenced: a lowered def nothing calls keeps its allocation site in the ELF | probe `u0`/`u1` below | measured 2026-11-07 | the emit image |
| a tail call past six arguments is demoted to a call and return | `tail-call-of`, `lib/lowering/mach/emit-core.chiral:421-437`, the budget at `:435` | IMPLEMENTED | every tail call |
| the TAL checker is off the compile path | `docs/definitions/status-ledger.md:239` (`X2` §2) | DESIGNED rung | `prog/optimizer-census.prog`, by hand |
| no inliner | `docs/arcs/parts/crypto-primitives-K2.md:132-135` | measured 2026-09-23 | every call |

**Probe `u0`/`u1`.** Two programs differing by one def,
`(def unused-mk (-> I64 T5) (lam (x) (t5 x x x x x x x)))`, which nothing calls.
`u1`'s ELF carries `lea rcx,[rax+64]` twice, one 64 B allocation site, and
`u0`'s carries none. So a wrapper the pass leaves behind keeps its cell's site
in the image, which is the observable requirement 1's second half counts
(`docs/arcs/emitted-speed-arc.md:254-260`).

### The census: how often the shape occurs

A scratch script parsed the import closure of `prog/compiler.prog` at `HEAD`
(61 files, 1,714 defs) and of `crypto/chacha`. It reads source, so it
approximates what the typed pool holds: it follows `lam`, `let`, `case` and
`cond` to each tail and counts a product as a single-constructor data type with
one field or more.

| closure | defs returning a product | every tail constructs it or calls another such def | calls to those | of them `case`d at once | referenced as a value | product has a quantity-1 field |
|---|---|---|---|---|---|---|
| `prog/compiler.prog` | 109 with a body | 77 (`Pair` 23, `Sig` 10, `CState` 9, `SEnv` 6, `TFn` 5) | 148 | 50 | 1 (`spine`) | 0 |
| `crypto/chacha` | 5 | 4 (`St` 3, `Q4` 1) | 11 | 8, all `qround`'s | 0 | 0 |

By field count the compiler's 77 are 29 at two fields, 8 at three, 17 at four,
6 at five, 7 at six and 10 at nine. So the pass fires on the compiler itself,
and the self-compile is one of its subjects. The audit's own script, written
apart from this one, read `HEAD` `c86d8da2` at 62 files and 1,736 defs, 110 and
78 (`Pair` 24, `Sig` 11, `SEnv` 6), no quantity-1 field among the 78, and
`chacha` at 5 and 4 as above. The extra file and the extra qualifying def are
`E258`'s `lib/lowering/upper/seal-erase.chiral` and its `seal-erase`, returning
a `Sig`. One instance read by hand: `ssa-fresh` (`lib/lowering/upper/lower.chiral:161`)
takes apart its `St` and returns a fresh `Pair`, and `lower.chiral` calls it 12
times.

**Products with a quantity-1 field are common outside the compiler.** 35 `data`
declarations under `lib/` and `prog/` carry a `(1 …)` field, for example
`BePeekR`, `HealthR` and `CallR` in `prog/prapanca/backend.chiral:58,170` and
`prog/prapanca/pipeline/runner.chiral:65`, and `RLR` in
`prog/demo/node-render.chiral:20`, each a value beside a linear handle handed
back. Inside `prog/compiler.prog`'s closure three exist, `PoolR`, `PoolReadR`
and `Poll2R`, and all three are built by crossings
(`lib/ports/pool.port:15,19`, `lib/ports/sock.port:27`).

### Prior art

`FD-153` (`records/findings.md`, heading at `:5119`) pinned what `X2` needed;
its pins and the pins `docs/benchmarks/OPT-CANDIDATES-2026-09.md` already held
answer this row's fork.

- **The candidates are four rows of one list.** `A73` scalar replacement
  (`LLVMPASSES:724` sroa, `GCCPASSES:252` pass_sra), `A74` unboxing of
  arguments and returns (flambda), `A75` constructed product result with
  worker/wrapper (`GHCPIPELINE:174`), `A77` argument flattening (MLton), at
  `docs/benchmarks/OPT-CANDIDATES-2026-09.md:204-208`, and `D1`, unboxing
  `Q4`'s result, at `:373`.
- **GHC runs them as one stage and refuses a part alone.** `GHCPIPELINE:174`
  `[CoreDoDemand True,CoreDoCpr,CoreDoWorkerWrapper]`, and `:175` "NB: No CPR!
  See Note [Don't change boxity without worker/wrapper]". The worker returns
  the fields and the wrapper reboxes (`GHCWWUTILS:184-199`). An argument the
  body does not take apart stays boxed, `GHCWWUTILS:1149` "2a But do /not/
  unbox if Boxity Analysis said "Boxed"." and `:1151` "Otherwise we risk
  decomposing and reboxing a massive".
- **MLton flattens arguments and returns in one pass over one lattice.**
  `MLTONFLATTEN:11` "If a tuple is explicitly available at all uses of a jump
  (resp. function)", `:15` "The tuple is reconstructed at the beginning of the
  body of the jump.", the returns at `:395` "| Return xs => Return (flattens
  (xs, valOf returnsReps))", and a tail call ties caller and callee to one
  return shape, `:179` "| Return.Tail => (unifyReturns (); unifyRaises ())".
  The lattice has two points, `:31` `TwoPointLattice (val bottom = "flatten"`.
- **flambda 2's reaper unboxes values whole-program, across calling
  conventions, and leaves a function alone once any call is indirect.**
  `OXREAPER:57` "Unboxing replaces a block (or closure) with its constituent
  fields everywhere"; `:52` "Each time the value is given as parameter to a
  function, or returned from a function, that function must have its calling
  convention changed"; `:40` "the closure for the function must not escape, and
  there must only be direct calls to that function"; `:54` "Functions that are
  called indirectly may not be unboxed." Its annotated form keeps a wrapper
  instead, `OXUNBOXPARAMS:54` "the annotated function actually becomes a thin
  wrapper", which still boxes for an indirect call (`:16`).
- **Scalar replacement is intraprocedural in both C compilers** (`LLVMPASSES:724`,
  `GCCPASSES:252`). It splits an aggregate that never leaves the function.

Not pinned and not leaned on: GHC's `CprAnal` treatment of a returned argument
the worker has unboxed. §4's rule for returning a flattened parameter rests on
MLton's tail-call unification (`MLTONFLATTEN:179`) and flambda 2's "returned
from a function" (`OXREAPER:52`) instead.

## 3. The delta

Six things are missing. `X2` supplies the form; nothing produces or consumes it.

1. **An interprocedural fact.** `fold` runs per definition
   (`compile-back.chiral:268`), and `qround`'s cell is built in one function and
   taken apart in another. Nothing in the tree reads the whole pool and decides
   a function's calling convention.
2. **The worker and its call sites.** Nothing returns a product's fields
   (`X2` widens `t-ret` to a list), and nothing rewrites a `tt-case` of a call
   into the call binding the branch's fields.
3. **Argument flattening.** `rounds` returns its own argument and passes
   `dround`'s result on (`chacha.chiral:100-104`), so its `St` cell is removable
   only if `rounds` takes the sixteen words as parameters. The return and the
   parameter decide each other.
4. **Scalar replacement inside one function.** `fold` dispatches a known
   constructor only when it is nullary (`optimize.chiral:100`, `:130-136`), so a
   fielded constructor built and taken apart in one TFn still allocates. Without
   an inliner the census finds the shape rare. It is the shape an inliner
   (`X11`) produces.
5. **A wrapper that leaves when nothing calls it.** Every lowered def is
   emitted (`u0`/`u1`), so a left-behind `qround` would keep the `Q4` site
   requirement 1 counts.
6. **A guard on the tail-call budget.** Flattening a sixteen-field argument
   turns `rounds`'s two-argument self tail call into a seventeen-argument one,
   which `tail-call-of` demotes (`emit-core.chiral:435`). A loop that ran in
   constant stack would then grow it every iteration, which `X2` measured
   segfaulting under 8 MB between 20,000 and 30,000 iterations
   (`emitted-speed-X2.md:86-94`).

**Verdict:** a real delta.

## 4. The shapes

The fork is the row's: one transformation or four, and where it sits.

### Shape A: one worker/wrapper pass over the typed pool, one fixpoint

- **Form.** Two signature facts and one register rule, decided together as a
  greatest fixpoint over the whole pool of typed TFns after `prune-fix`:
  - `RET(f)`: `f`'s declared `ret` is a single-constructor product `D` with one
    field or more, and every `t-ret` in `f` returns a register built by an
    `i-con` of `D` on that path, or the result of a tail call to a `g` with
    `RET(g)`, or a parameter `p` with `FLAT(f, p)` when every call site of `f`
    takes the result unboxed. An existing box returned is refused, since
    returning its fields would make a caller that needs a box allocate one the
    original reused. The same holds one tail call away, so "takes the result
    unboxed" is read transitively: a tail call to `f` from a `RET` function `h`
    counts only when every call site of `h` takes the result unboxed in the
    same sense. Without that, `h` tail-calling `rounds` on its own flattened
    parameter would have `h`'s boxing caller build a cell on the path where
    `rounds` returns its argument and the original built none. This is
    MLton's tie of caller and callee at a tail call (`MLTONFLATTEN:179`),
    applied to the one case that can add a cell.
  - `FLAT(f, k)`: parameter `k` has a product type and every use of it in `f`
    is a `tt-case` scrutinee, an argument at a position `FLAT` flattens, or a
    return under `RET(f)`. This is GHC's boxity rule (`GHCWWUTILS:1149`).
  - **Unboxed register:** a register of product type is unboxed when every use
    reads its fields (`tt-case`), passes it to a flattened position, or
    returns it from a `RET` function. It applies at three definitions: an
    `i-con` (scalar replacement, `A73`), the result of a call to a `RET`
    callee (`A75`, `D1`), and a flattened parameter (`A77`). `A74` is the
    signature half of the same thing.
  Start from every candidate true and remove what fails until nothing moves,
  which is MLton's two-point lattice (`MLTONFLATTEN:31`) and what a recursive
  `rounds` needs.
- **The rewrite.** `f` with a fact becomes the worker `f$w`: `ret` widens to
  `D`'s field types (`X2`'s `rets` list), a `RET` return becomes `t-ret` of the
  fields, a flattened parameter becomes `D`'s fields with each `tt-case` on it
  replaced by its branch under the renaming. At a direct call site the call
  becomes a call to `f$w`: an unboxed result binds the branch's fields as the
  call's `dsts`, and a result that needs a box gets the wrapper inlined, the
  call followed by the one `i-con` the callee used to run, so that site builds
  the same cell in the same order. A boxed argument to a flattened position is
  taken apart at the site by a `tt-case` before the call. `f` keeps its name and
  its one-word signature as the wrapper, and is dropped when no TFn in the pool
  calls it and it is not the entry. The dispatchers are pool TFns (§2), so
  their arms are direct calls the rewrite would otherwise reach; it skips the
  `$apply_n` defs by name, so each arm keeps calling `f`, which is the wrapper
  `X2` settled for the closure seam (`emitted-speed-X2.md:389`), so `f`
  stays while any dispatcher names it. A type variable needs no wrapper: a direct
  call whose result flows into a word position is a site that needs a box and
  rebuilds the cell after the call. Hand-authored TAL names no lowered def: all
  371 `ti-call` targets under `lib/lowering/tal/` at `HEAD` begin `nb-`, and `E204`
  refuses a `native-lib` call outside `native-lib`
  (`lib/lowering/compile-emit.chiral:291-315`). So the pool and the entry are
  every caller a lowered def has.
- **Invariants it keeps by construction.** The rewrite renames registers and
  deletes `i-con`/`tt-case` pairs. It never duplicates, deletes or reorders a
  call or a prim, so every crossing runs as often as before and in the same
  order. No path builds more cells than the original built on it. A field
  consumed once is consumed once after, which is what a quantity-1 field needs:
  quantities are checked by the kernel before lowering, and `TalTy` carries
  none, so the pass preserves a count it cannot read.
- **Guards.** A flattening is refused when it would push a tail call **to**
  `f` past the six-argument budget (`emit-core.chiral:435`) that the original
  call was within. The count at a call to `f` rises with each `FLAT(f, k)`
  that holds, so a guard tested inside the iteration would make a removal
  enable a fact already removed, and the answer would depend on the order of
  removal. It is therefore applied once, to the candidate set before the
  iteration: every `FLAT(f, k)` candidate is dropped when flattening all of
  `f`'s candidates would push some tail call to `f` past six. Later removals
  only lower the count, the operator stays monotone, and the iteration
  reaches the greatest fixpoint of what is left. A fact is kept only when at
  least one site gains, so a function every caller needs boxed is left as it
  is; a gain is a cell removed, which can only shrink as facts are removed.
  Neither guard is a heuristic budget. The first keeps constant-stack loops
  constant, the second keeps the self-compile's churn to the sites that pay.
- **Termination and the reboxed tail call.** Every condition above is positive
  in the facts once the tail-call guard is a prefilter, so each round that does
  not stop removes at least one fact, and the iteration stops within as many
  rounds as there are candidates. A tail call from a function without `RET` to
  a `RET` callee is a site that needs a box, so it becomes a call, the one
  `i-con`, and a return, and the frame stays for the call. That costs one
  frame and no growth: a `RET` function's tail calls all go to `RET` functions (the `RET`
  rule above), so a chain of tail calls crosses from a non-`RET` function into
  `RET` ones at most once and never crosses back, and a loop of tail calls is
  all `RET` or all not.
- **Where it sits.** Above the erasure seam, over typed TFns, because the
  n-word form exists only there (`X2` widens `TalSig`, `TFn`, `t-ret` and
  `i-call`) and the data environment names a product's fields there. It cannot
  be a member of `opt-tfns`, which sees one def at a time
  (`compile-back.chiral:268`). It runs on the pool after `prune-fix` at both
  back entries, `:426` in `back-program-x`, the shipping compile, and `:273` in
  `lower-defs`, which nothing reaches today (§2), and re-erases the TFns it
  rewrote, so a def that does not lower is skipped under its own name before
  the pass sees it.
- **Costs.** One new module and two call sites in `compile-back.chiral`, sized
  in §6. A use count per register, which the tree lacks (`dead`'s
  `uses-instr` is a set, `optimize.chiral:144-167`). The pass fires on the
  compiler's own source, about 77 functions by the census, so it owes a full
  BUILD RULE cycle and `X4`'s switch before the grade requirement 2 asks for.
  Its compile-time cost is not measured. Per call it trades a cell for `X2`'s
  n-word return, measured at 24 B and about 10.4 to 10.9 ns for a two-field
  cell over a one-word return (`emitted-speed-X2.md:69-80`).
- **Forbids.** A product unboxed across `$apply_n` or a type variable, which
  `X2` forbade (`emitted-speed-X2.md:389`). A product stored in another
  product's field, which flambda 2 unboxes only when the outer block is
  unboxed too (`OXREAPER:51`). This shape leaves the inner product boxed even
  where it unboxes the outer: `ssa-fresh`'s `Pair` returns two words, and the
  `St` in its second field stays a cell. A crossing's
  result, since a crossing is an `i-prim` and `X2` keeps every prim at one
  result (`emitted-speed-X2.md:391`, question 8).

### Shape B: a value-flow analysis that changes conventions with no wrapper

- **Form.** flambda 2's reaper: sources and usages for every allocation site
  across the program, a value unboxed everywhere its usages are all tracked,
  and a function's convention changed when every value it takes or returns is
  unboxed (`OXREAPER:52`, `:57`). No wrapper: a function called indirectly
  keeps its convention whole (`:40`, `:54`).
- **Costs.** A sources-and-usages analysis over every register of the pool,
  where the tree computes no interprocedural fact today (the arc's `X10` row,
  `docs/arcs/emitted-speed-arc.md:335`). It reaches nested products, which
  Shape A leaves boxed. The census finds no nested product on a measured site.
- **Forbids.** Any gain for a function that escapes once: `spine`, the one
  escaping candidate in the compiler, would keep its cell at every direct call
  too, where Shape A's wrapper serves the dispatcher and the worker serves the
  rest.

### Shape C: scalar replacement alone, inside `fold`

- **Form.** `fold`'s known-constructor dispatch extended to fielded
  constructors: an `i-con` whose register meets a `tt-case` in the same TFn
  binds the branch's fields to the `i-con`'s sources. About twenty lines in
  `optimize.chiral`, run per def where `fold` runs now.
- **Costs.** Small, and it needs no `X2`.
- **Forbids.** Every measured site. `qround` builds its `Q4` in one function and
  `dround` takes it apart in another, `St` crosses three calls, and `PoolReadR`
  is built by hand-authored TAL. It removes a cell only after an inliner has
  joined the two functions, and `qround` has eight call sites, so `X11`'s
  called-once rule leaves it a call.

### Shape D: four passes, one per candidate row

- **Form.** `A73`, `A74`, `A75` and `A77` each their own pass, graded alone.
- **Forbids.** The round subject. `RET(rounds)` holds only through
  `FLAT(rounds, s)`, and `FLAT(rounds, s)` gains only through `RET(dround)`, so
  each pass alone either does nothing at `rounds` or reboxes what the other
  removed, the hazard `GHCWWUTILS:1151` names. GHC refuses CPR without
  worker/wrapper on the same ground (`GHCPIPELINE:175`).

### Shape E: worker/wrapper in the lowering, before typed TAL

- **Form.** Rewrite `NDef`s before `compile-fn`, as GHC rewrites Core.
- **Forbids.** The form itself: no type above typed TAL carries n results, and
  `X2` widens only the typed and erased IRs. `compile-fn` also lowers one def at
  a time and sees no caller.

### Shape F: below the seam, over erased TAL

- **Form.** Rewrite `NFn`s, where hand-authored TAL lives too, so
  `nb-pool-read` would be reachable.
- **Forbids.** Telling a product from a sum: erased constructors carry a tag,
  and tag 0 of a sum and of a product look alike without the data environment.
  It also puts a rewriting pass over the trusted hand-authored floor, and the
  typed checker can no longer judge its output.

## 5. The call

- **Chosen: Shape A.** One transformation, above the erasure seam, over the
  whole typed pool after `prune-fix`. Four reasons.
  1. The four candidate rows are one rule at three definition sites, and the
     measured subject needs two of them decided jointly (Shape D's `rounds`).
     GHC and MLton run them as one stage (`GHCPIPELINE:174`,
     `MLTONFLATTEN:11`, `:395`).
  2. The n-word form exists only in typed TAL and below it, and only typed TAL
     keeps the data environment and a checker (Shapes E, F).
  3. Shape C removes no measured cell, and its case is Shape A's register rule
     at an `i-con`, so it comes with A.
  4. Shape B gains only reach into nested products, which no measured site
     needs, at the price of an analysis of every register and of everything
     behind an escaping function.

**What it removes per measured site.**

| site | today | with `X2`, before `X13` | with `X2` and `X13` |
|---|---|---|---|
| `qround`'s `Q4`, 80 per block | 3,200 B | **0**; `qround`'s wrapper has no caller left and goes | 0 |
| `dround`'s `St`, 10 per block | 1,360 B | 1,360 B. `FLAT(rounds, s)` is refused by the tail-call guard, so `rounds` needs a box at its one call to `dround`; neither `RET(dround)` nor `FLAT(dround, s)` then has a site that gains, and `dround` stays as it is | **0**, through `X2`'s results past the registers, `emitted-speed-X2.md:388`, question 5 |
| `block-init`'s `St` in `sD` | 136 B | 136 B, for the same reason | **0** |
| `sD` per block | 4,696 B | 1,496 B | **0** |
| `sA`'s ELF, `sites` | seven 40 B sites, three 136 B (§2) | `Q4`'s site gone with `qround`'s wrapper: the 40 B count equals that of the same closure without `crypto/chacha`, six at `de80e2ba…`; three 136 B | the same 40 B count; no 136 B site, if `FLAT(st-bytes, s)` passes the guard once `X13` lands |
| `PoolReadR` per read | 24 B | 24 B | 24 B |
| any two-field result from a direct call, `case`d, passed to a flattened position, or returned | 24 B, about 10.4 to 10.9 ns | 0 | 0 |
| a product behind a closure, at a type variable, or in another value's field | a cell | the same cell, built once | the same |

**What stays a cell, and why.** The `PoolReadR` cell is built by hand-authored
TAL behind a crossing, and a crossing is an `i-prim`, which `X2` keeps at one
result. Code that moves to `E259`'s buffer loses it, since `buf-get` returns the
value in one load (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:145`).
Code that stays on `Pool` keeps it until a crossing may return n words. `PoolR`
and `Poll2R` are the same case. Every product at a one-word seam stays a cell,
as `X2` settled.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Scalar replacement, CPR, argument flattening and argument/return unboxing: one candidate or four | RESOLVED: one | §4 Shape D; `GHCPIPELINE:174-175`, `MLTONFLATTEN:11`, `:179`, `:395` |
| 2 | Above or below the erasure seam | RESOLVED: above, on typed TFns | `X2` puts n results on `TalSig`, `TFn`, `t-ret`, `i-call` (`emitted-speed-X2.md:224-231`); erased constructors carry tags only (`erase.chiral:198-202`) |
| 3 | A member of `opt-tfns` beside `fold` | RESOLVED: no, a whole-pool pass after `prune-fix` | `opt-tfns` sees one def (`compile-back.chiral:268`); the pool exists at `:272-273` and `:425-426` |
| 4 | Worker/wrapper or a flow analysis with no wrapper | RESOLVED: worker/wrapper | `X2`'s question 6 forces a one-word wrapper at the dispatcher and a type variable (`emitted-speed-X2.md:389`); `OXREAPER:40,54` keeps an escaping function whole |
| 5 | What happens to a wrapper nothing calls | RESOLVED: dropped, unless it is the entry | probe `u0`/`u1`; requirement 1's site count (`emitted-speed-arc.md:254-260`) |
| 6 | Flattening that pushes a tail call past six arguments | RESOLVED: refused until `X13` lifts the demotion | `emit-core.chiral:421-437`; `X2`'s `b8` (`emitted-speed-X2.md:86-94`). The `St` half of requirement 1 is DEFERRED to `emitted-speed/X13` |
| 7 | A quantity-1 field | RESOLVED: no rule; the rewrite neither duplicates nor drops a use | kernel quantity check before lowering; `TalTy` carries no quantity (`ssa.chiral:21-22`) |
| 8 | A crossing's product result, `PoolReadR` | RESOLVED: out of this row | `X2` question 8 keeps a prim at one result (`emitted-speed-X2.md:391`); `E259`'s `buf-get` serves the neuron loop's buffer path |
| 9 | `nb-pool-read`'s one-word failure arms | RESOLVED: not reached | follows from 8; `X2`'s question 9 stays with whichever element rewrites it |
| 10 | Whether `X1` must change `is-enum` first | RESOLVED: no | the pass leaves every type a cell type and removes cells per site; `X1` keeps the representation question, narrowed by `X2`'s sentence at `emitted-speed-X2.md:395-401` |
| 11 | The grade alone | DEFERRED to `emitted-speed/X4` | requirement 2; the arc's own edge (`emitted-speed-arc.md:171-176`) |
| 12 | The form it produces | DEFERRED to `emitted-speed/X2` | designed and audited; builds first |
| 13 | Exact seat against `filter-erasable` and re-erasure, worker names, a second `fold` over rewritten TFns | DEFERRED to the SPEC | the SPEC re-measures `compile-back.chiral` after `E259` and `E82` move it |

No NEEDS-AUTHOR. Every row derives from a settled design, a measurement, or a
row that exists.

⚑ **The arc's `X11` edge does not reach `Q4`.** The arc says `X11` reaches
requirement 1's observable without `X2` because an inlined callee returns
nothing (`emitted-speed-arc.md:188-198`). `X11` inlines a function called once,
and `qround` has eight call sites (census). So the 80 `Q4` cells per block are
reached by this row and by no other row on the roster. `St` is out of `X11`'s
reach too: `dround` has one call site, but inlined into `rounds` its cell still
crosses `rounds`'s self tail call every iteration. The `sB` shape the edge
cites (`emitted-speed-arc.md:192-194`) carries the four lanes as parameters
across a self tail call, which is this row's `FLAT` and not an inline. That is a
trigger for a revisit of the arc's edge, which this run does not write.

⚑ **Requirement 1's second half no longer reads as written.** It counts "no
40-byte `Q4` allocation site" in the block subject's ELF "where it counted one"
(`emitted-speed-arc.md:258-259`). The instrument reads a cell's size, and on
`de80e2ba…` it counts seven 40 B sites, six of them outside `chacha` (§2). The
observable this design gates on is the count against the same closure without
`crypto/chacha`. The arc's wording is for the same revisit.

## 6. The mint packet

- **Elements: one.** The two signature facts and the register rule decide each
  other through `rounds`, the worker and its call-site rewrite are one change to
  one convention, and the wrapper drop is what makes the site count move. A part
  shipped alone either does nothing or reboxes.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-20`), so the mint takes the next number
  free tree-wide.
- **Catalog row:**
  `| E<NN> | **Product unboxing across direct calls: one worker/wrapper pass over the typed pool.** A greatest fixpoint over every lowered TFn after prune-fix decides RET(f), a function returning a single-constructor product built on every path, and FLAT(f, k), a parameter the body only takes apart; a register of product type is unboxed when every use reads its fields, passes it to a flattened position or returns it, at an i-con, at a call to a RET callee, and at a flattened parameter. The worker f$w returns the fields through the n-ary return and takes the fields; call sites bind them, a site needing a box builds the same cell after the call, and f stays as a one-word wrapper for the $apply_n arms and the entry and is dropped when nothing calls it; a returned parameter counts as unboxed only through call sites that are all unboxed, one tail call away included. No call or prim is duplicated, dropped or reordered, and no path builds more cells. A flattening that would push a tail call past six arguments is refused. A crossing's result and a product at a one-word seam stay cells | law | GHC demand, CPR and worker/wrapper as one stage (GHCPIPELINE:174-175, GHCWWUTILS:184-199, :1149-1152); MLton flatten over arguments and returns (MLTONFLATTEN:11, :15, :31, :179, :395); flambda 2's reaper and [@unboxable] (OXREAPER:40, :51-57; OXUNBOXPARAMS:16, :54); LLVM sroa and GCC sra (LLVMPASSES:724, GCCPASSES:252); FD-153 | published-pattern | requirement 1 of the emitted-speed arc as X2's producer: sD's 4,696 B per block measured 2026-11-07 is 80 Q4 at 40 B and 10 St at 136 B plus init's 136 B, and the pass removes the 3,200 B of Q4 with X2 and the rest with X13; requirement 2, since it fires on about 77 of the compiler's own functions by a source census; candidates A73, A74, A75, A77 and D1 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:204-208, :373); designed by emitted-speed/X3 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Product unboxing across direct calls: RET and FLAT facts by greatest fixpoint over the typed pool after prune-fix at both back entries, workers over X2's n-ary return, call sites rewritten, the wrapper kept for the $apply_n arms and the entry and dropped when uncalled, the tail-call guard applied to the candidate set before the fixpoint, the tail-call guard, a per-register use count. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: sD at 1,496 B per block before X13 and 0 after, sA's ELF carrying as many 40 B sites as the same closure without crypto/chacha (seven against six on de80e2ba, measured 2026-11-07) and no 136 B site after X13; qround$w returning four words read in the listing; a box-needing call site allocating exactly the bytes it allocated before, read by heap-allocated; a $apply_n target and a type-variable consumer keeping their cell; a product with a quantity-1 field round-tripped with its handle used once; every suite subject's output equal with the pass off and on through X4's switch, and heap-allocated never higher on any; mutants for a flattening past the tail-call budget (a 1M-iteration loop under 8 MB exits nonzero), a wrapper dropped while called (emit refuses the missing label), a returned existing box (an allocation rises), a returned parameter reboxed one tail call away (an allocation rises), and a duplicated call (a crossing count rises), each convicted; prog/optimizer-census.prog extended past its per-def fold loop (prog/optimizer-census.prog:4-6, :30) to run ck-fn over every TFn the pass rewrote or made, its CEnv carrying the workers' signatures, and re-pinned; BUILD RULE to its first agreement at C2 == C3, since the pass changes the compiler's own emission (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** two `lib/` files and the census. A new module under
  `lib/lowering/upper/` of about 330 lines: the per-register use count about 40,
  the fixpoint about 80, worker construction about 80, call-site rewriting about
  80, wrapper synthesis and the drop about 35, the tail-call guard about 15.
  `lib/lowering/compile-back.chiral` about 25 lines at the two entries plus
  re-erasure. `prog/optimizer-census.prog` extended to the pass's output, since it
  replicates the per-def loop and reaches `fold` alone (`:4-6`, `:30`), and re-pinned. A gate of about 250 lines
  and its phase registration. The basis is `fold` at 84 lines and `dead` at
  51 over the same IR (`optimize.chiral:57-140`, `:142-192`), each one walk of
  one TFn, against this pass's whole-pool fixpoint and two rewrites, and the
  census above. Both `lib/` files are inside the compiler's blob, so the full BUILD
  RULE applies, to `C2 == C3`. It builds after `X2` and `X4`, whose switch the
  arc makes a precondition for shipping a pass (`emitted-speed-arc.md:171-176`),
  and after `E259` and `E82`, which also
  edit `compile-back.chiral` and `optimize.chiral`'s neighbours
  (`emitted-speed-X2.md:403-416`).
- **Related:** [[arcs/emitted-speed-arc]], [[benchmarks/crypto-kernel-allocation]],
  [[benchmarks/neuron-loop-allocation]], [[benchmarks/OPT-CANDIDATES-2026-09]]
  (`A73`, `A74`, `A75`, `A77`, `B4`, `B15`, `D1`), [[banks/erasure]], `FD-153`,
  `E204`, `E256`, `E259`, `emitted-speed/X1`, `emitted-speed/X2`,
  `emitted-speed/X4`, `emitted-speed/X11`, `emitted-speed/X13`.
