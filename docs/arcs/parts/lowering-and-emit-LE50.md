---
row: lowering-and-emit/LE50
arc: lowering-and-emit
title: `specialize-singletons` keeps every body the kernel accepted acceptable
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE50: `specialize-singletons` keeps every body the kernel accepted acceptable

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> **Revised 2026-11-18 against §7's FLAG 1.** The first draft chose Shape A,
> the projector guard; the DESIGN audit measured `fx2`, a non-projector the
> guard leaves retyped, compiling and segfaulting (PRB-216,
> `records/lenses/problems.md:2861`). §1 to §6 now take the whole class. §7 is
> the audit of the first draft and stands as written.

## 1. The obligation

- **The row:** for every program the raw load accepts, `specialize-singletons`
  sets a dict binder to `q0` only where the rewritten body uses that binder at
  quantity 0, and the compile itself re-runs the kernel's check over the `Sig`
  the pass returns and refuses, naming each def, when a body no longer checks.
  A suite phase convicts the shipping pass on `fx2` and carries a mutant per
  rule.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why"
  (`docs/arcs/lowering-and-emit-arc.md:245`). `fx2` loads, compiles with exit 0
  and dies on SIGSEGV under the shipping binary (§7), so it gets neither half.
- **Goal:** [[goals/enforcement]], condition 2, the goal requirement 8 serves
  (`records/author-calls.md:708`).
- **Blocks:** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), whose
  blocking condition names this row. This design cites that row and edits
  nothing of it.

## 2. What the tree holds

Measured 2026-11-18. First pass at HEAD `b894f292`; the revision at HEAD
`dc830258`, with `git diff --stat b894f292 HEAD -- lib prog/compiler.prog bin`
empty, so every `lib/` line below reads the same at both. Probes under the
session scratchpad `le50/`, each compile and run one at a time through
`tools/contain/contain.sh -m 1024 -t 900`: `p1.prog` (the first pass's four
re-checks), `libA/` and `libB/` (Shapes A and B), and for the revision
`libD/` (Shape D below as a scratch library), `p2.prog` (Shape D and three
mutant retypes through D's re-check), `p3k0`, `p3k5`, `p3k10` (the re-check
run 0, 5 and 10 times over the compiler's blob), `libM1/` (Shape D with the
fixpoint disabled, a mutant compiler), and fixtures `fx`, `fx2`, `fx3`,
`fx4`, `fx5`.

- **Bank:** no bank names `specialize-singletons` as a shard.
  [[banks/erasure]] places the q0 drop at the peel and the closure pass;
  [[banks/verification]] cites the pass once, for its count-1 gate
  (`docs/banks/verification.md:447`). The concept is one front translation
  that retypes a binder's quantity, and the kernel's re-check of the result.
  No new bank is warranted for one pass; the shard census below is the
  measurement.

| what exists | where | rung | reached by |
|---|---|---|---|
| the pass, the one monomorphizer in the tree, a port of `specialize.py` with no element of its own | `lib/lowering/upper/specialize-singleton.chiral:229`; `docs/arcs/emitted-speed-arc.md:134` | IMPLEMENTED | `front-load`, `lib/lowering/compile-front.chiral:518`, every compile |
| the projector recognizer: a body `(t-lam (t-case (t-var 0) [one arm (t-var k)]))`, so a projector's body scrutinizes its own dict binder by construction | `specialize-singleton.chiral:98-115` | IMPLEMENTED | `find-projs`, `:197` |
| the prune list: the singleton global plus every projector of its dict | `process-mk`, `:202` | IMPLEMENTED | `sp-finish`, `:230-232` |
| the prune keeps a name any surviving body still references, so a projector named bare survives | `prune-live`, `:227`, and its comment at `:207-210` | IMPLEMENTED | `sp-finish`, `:232` |
| the retype: `q0-dom` sets every Pi binder whose domain is a specialized dict type to `q0`, applied by `sp-one` to **every** program global whatever its body does with the binder | `dom-q0` `:148-153`, `q0-dom` `:154-158`, `sp-one` `:206` | IMPLEMENTED | `sp-rw-only`, `:205` |
| the lifted field bodies: appended after the retype, at their field's declared type | `lift-lifted` `:195`; `app-g ... lifted` `:231` | IMPLEMENTED | `sp-finish` |
| the rewrite: `(t-app (t-global proj) m)` becomes the field's target, head first; a projector named as a value is left as it is. It removes exactly one kind of dict use | `sp-rw`, `:124-141` | IMPLEMENTED | `sp-one`, `:206` |
| the two Mach projectors the compiler names bare: `alloc-growing`'s first two fields are `mach-galo` and `mach-gbnw`, unapplied | `lib/memory/alloc-growing.chiral:18-24`; projectors at `lib/lowering/mach/mach.chiral:141-144` | IMPLEMENTED | `alloc-growing` passed whole at `lib/lowering/x64/emit.chiral:9-15` |
| the binder audit: a lambda's binder used more than its declared quantity refuses as `r-usage`, printed "linear binder usage mismatch" whatever the quantity | `lib/typing/kernel.chiral:681-685`; `lib/typing/diag.chiral:371`; `qfits` `lib/typing/qtt.chiral:40-44` | ENFORCED at load | `check` |
| Pi conversion compares quantities | `conv-struct`, `qeq q q2` at `lib/typing/kernel.chiral:789` | ENFORCED at load | `conv` |
| the loader's own per-def check, the call the re-check repeats | `load-def` at `lib/module/loader.chiral:402`, `load-finish` at `:441` | ENFORCED at load | every `def` |
| the front entry's refusal channel | `fl-err` at `compile-front.chiral:510`; `front-load` `:511-518` | IMPLEMENTED | `compile-front`, `compile-all` |
| the re-check after the pass: none in the tree. X12's mode 7 ran it once by hand | `docs/arcs/parts/emitted-speed-X12.md:189-203`; PRB-215 at `records/lenses/problems.md:2853` | absent | nothing |
| the other callers of the pass, two probes in `prog/` composing it with `closconv-sig` | `prog/e186-capture-fields.prog:286`, `prog/e256-closure-dispatch.prog:76` | IMPLEMENTED | their phases |

**The first pass's three refusals.** `p1.prog` over `prog/compiler.prog`
reads `mach-galo` raw `w w w w` and `0 w w w` after the pass, `mach-gbnw` `w w
w` and `0 w w`, both refused on linear binder usage, and `alloc-growing`
refused on a type mismatch. None is a double use. Each linear refusal is one
use against a binder `q0-dom` retyped; `alloc-growing` stores the two retyped
projectors in fields typed `(-> Mach ...)` at many
(`lib/memory/alloc.chiral:20-21`), and `conv-struct` compares quantities.

**The class, measured by the audit.** `fx2`, seven lines, a global `ops-apply`
that runs `case` on the singleton `Ops` it takes: the raw load accepts 16 of
16, the shipping pass leaves 15 and refuses `ops-apply` on linear binder usage,
and the compiled program exits 139 under today's binary and under Shape A's
(§7). Control `fx3`, the same program over a record with no function field,
exits 42. The rewrite removes a projector applied to the dict and no other
use, and `q0-dom` retypes every dict binder, so any global that uses the dict
another way keeps the use and loses the quantity.

**The revision's measurements.**

- *A dict threaded at many lowers today, for this shape.* `fx4` is `fx2` with
  `Ops` built twice, so `find-singleton`'s count gate (`:92`) leaves it
  unspecialized and `ops-apply` takes the dict at its declared many. It
  compiles and exits 42 under today's binary. So a binder the retype leaves
  at its declared quantity costs `fx2` nothing it needs, and the header's
  claim that a threaded dict "blocks the lowerer" (`:6-9`) does not hold for
  a direct `case` on a function-bearing record.
- *Shape D over three roots and the fixtures* (`p2`):

| input | dict binders the rule could retype | kept at `q0` | held at declared | D's re-check | M1 (HEAD rule) | M2 (scrutinee read as erased) | M3 (unused only) |
|---|---|---|---|---|---|---|---|
| `prog/compiler.prog` | 76 | 27 | 49, every one on a projector: 39 `mach-*` and 5 `alo-*` (two binders each) | accepts all 1,915 | refuses `alloc-growing` type mismatch; `mach-gbnw`, `mach-galo` linear binder usage | the same three | accepts; keeps 0 of 76 at `q0` |
| `prog/test-runner.prog` | 76 | 27 | the same 49 | accepts all 2,032 | the same three | the same three | accepts |
| `fx` (bare projector stored in a second singleton) | 5 | 2 | `ops-f`, `pol-h` | accepts 18; `ops-f` reads `w w` | refuses `the-pol` type mismatch, `ops-f` linear binder usage | the same two | accepts; keeps 0 |
| `fx2` (direct `case` on the dict) | 1 | 0 | `ops-apply` | accepts 16; `ops-apply` reads `w w` | refuses `ops-apply` linear binder usage | the same | accepts |
| `fx5` (dict threaded through two mutually recursive drivers to a projector) | 3 | 2 | `ops-f` | accepts 17; `drv-a` and `drv-b` read `0 w` | accepts | accepts | accepts; `drv-a`, `drv-b` held at `w w` |
| `prog/scriba/scriba-runview-test.prog` | no singleton | | | | | | |

  Over the compiler the fixpoint settles on its second pass. The 27 binders
  D keeps at `q0` are the drivers' binders HEAD's rule retypes as well, and
  the 1,915 survivors match Shape A's count from the first pass.
- *The emitted compiler.* `libD/` built by today's binary (C1) and by itself
  (C2), `ccT.sh`: C1 == C2, 2,097,528 bytes. So over the compiler's blob the
  revised pass emits what the shipping pass emits. A first build that let the
  rule retype the lifted field bodies as well gave C1 != C2: three lifted
  `alloc-growing$k` bodies earn `q0` on their `Mach` binder and their callers
  change. The revision keeps the rule on `sp-one`'s domain, the program's own
  globals, as HEAD does.
- *The fixtures under the revised compiler.* `D.c1` compiles `fx`, `fx2`,
  `fx3` and `fx5`; each exits 42. `fx5` exits 42 under today's binary too.
- *The refusal through the compile.* `libM1/` is `libD/` with the fixpoint
  replaced by the identity, so every dict binder goes to `q0` as at HEAD. Its
  compiler refuses `fx2` with exit 1 and `specialize-singletons broke a
  checked def: ops-apply: linear binder usage mismatch`, and refuses `fx`
  naming `the-pol` and `ops-f`.
- *The re-check's cost over the compiler's blob* (1,915 globals, `p3k*`):
  peak 117 MB with no re-check, 304 MB with five, 491 MB with ten, so one
  re-check adds 37 MB, linear in the count, since the arena never frees
  (`records/author-calls.md:749`). The full compile of the compiler: `D.c1`
  peaks at 686 to 687 MB, today's binary over the same blob at 643 to 648 MB.
  Time is noisy on this VM: ten re-checks added 0.3 to 5.2 s of user time
  over four paired runs, and the least of each set gives about 0.26 s per
  re-check; four paired full compiles of the same blob read 4.9 to 6.1 s of
  user time for today's binary and 4.9 to 8.2 s for `D.c1`, ranges that
  overlap. The load with its own check and the pass, `p3k0`, took 2.3 to
  5.4 s.

**Outside this row.** P4's fourth line, 27 refusals after `closconv-sig-x`
(`emitted-speed-X12.md:198`), is the closure pass, recorded by X12 at
`:200-204` with the TAL checker as the judge below the peel. The dead
projectors still reach `front-round`'s `NDef` list (`p1`); emitting what the
entry cannot reach is `lowering-and-emit/LE30`'s. `lowering-and-emit/LE42`
works the projector match at `:99-110` for constructor resolution and leaves
the retype alone. A rewrite that is type-correct and value-wrong, a field
index swapped between two fields of one type, passes any type re-check; the
value-agreement evidence for a translation is `enforcement/N50`
(`docs/arcs/enforcement-arc.md:604`), widened to translations by the author at
`records/author-calls.md:556`.

**Prior art.** `records/findings.md` `FD-200` (`:5925`): Linear Core re-types
every intermediate program of every GHC pass for linearity, from scratch;
GHC's lint, FLINT, MLton and TIL re-check types after each pass behind a flag;
translation validation re-checks each run at a factor of two to four; no
pinned compiler re-checks only the rewritten region. The re-check here is that
precedent on one pass, on by default, over every global. The retype's rule,
a parameter is dropped where every use of it reaches a callee's dropped
parameter, settled as a greatest fixpoint over recursive groups, is the shape
of dead-argument elimination over a call graph. The queries `deadarg`,
`absence analysis` and `absent arg` match nothing in `records/findings.md` or
`.planning/sources/`; LLVM's DeadArgumentElimination and the absence half of
GHC's demand analyser are the published sites, unpinned, and that `FD` row is
owed research, returned with this run. `FD-199` names GHC's occurrence
analyser with its sources unpinned.

## 3. The delta

1. **The retype has no reading of the body.** `sp-one` retypes every dict
   binder (`:206`); the rewrite removes one kind of use (`:124-141`). Any
   other use survives at `q0`: a projector named bare (PRB-215), a direct
   `case` (PRB-216), a dict stored, returned or handed to a callee's binder at
   many.
2. **Nothing in the compile re-checks the pass's output.** The three
   refusals of PRB-215 surfaced only through X12's mode 7 by hand, and `fx2`
   compiles with exit 0 and segfaults.
3. **The gate lacks a non-projector row**, and its M2 never fired (§7).

The position sweep does not apply: the row repairs a translation pass and
designs no primitive that builds, formats, parses, frees, indexes or crosses.

**Verdict:** a real delta, three parts: the retype's rule, the in-compile
re-check, and the gate.

## 4. The shapes

### Shape A: the retype skips the prune list

- **Form:** `sp-one` leaves every name on the prune list at its own type.
  Measured as `libA/`, 5 changed lines; C1 == C2.
- **Costs:** one `mem-str` per global over the prune list.
- **Forbids:** a `q0` on a projector.
- **Leaves:** every non-projector use. ⚑ *The design audit of 2026-11-18
  measured one: `fx2` compiles with exit 0 and segfaults under Shape A, and no
  gate row reads it. §7, FLAG 1.* Superseded by the revision.

### Shape B: a projector named as a value is rewritten too

- **Form:** `sp-rw` rewrites a bare `(t-global proj)` to `(t-lam (t-global
  target))`, and the projectors lose their last reference. Measured as
  `libB/`.
- **Costs:** 1,054 normalized instruction lines moved between C1 and C2; the
  fixpoint lands at generation three. An eta lambda enters bodies the closure
  pass then converts.
- **Forbids:** a surviving projector. It leaves `fx2`'s direct `case` retyped,
  so it closes PRB-215 and leaves PRB-216.

### Shape C: the retype counts the rewritten body's usage

- **Form:** `q0-dom` sets a binder to `q0` only where the rewritten body uses
  it at quantity 0, counted with callee quantities, iterated to a fixpoint.
- **Costs:** a second copy of the kernel's usage accounting, multiplicities
  and context splitting included, inside a translation.
- **Forbids:** every unearned `q0`.

### Shape D: the retype reads each binder's occurrences, and the pass re-checks its own output with the kernel

- **Form, the retype.** After `sp-rw`, a dict binder of a program global is a
  candidate for `q0`. A candidate stays one while every occurrence of its
  variable in the rewritten body is an argument at a slot whose callee binder
  is `q0`, a callee's declared `q0` or a candidate still standing, or sits in
  a position the kernel erases, the type of a `t-ann` or the value of a `q0`
  `t-let`. Any other occurrence, a scrutinee, a constructor field, an operand
  of a local application, a body whose leading lambdas stop short of the
  binder, drops the candidate. Candidates only ever drop, so the iteration is
  the greatest fixpoint and ends in at most one pass more than there are candidates; mutually recursive drivers keep `q0` through each other (`fx5`).
  The pass then writes `q0` at the surviving candidates and leaves every other
  binder at its declared quantity. Lifted field bodies keep their field's
  declared type, as at HEAD (§2, the C1 != C2 build).
- **Form, the re-check.** The pass ends in the kernel: every global of the
  `Sig` it returns goes through the same `check` the loader runs
  (`loader.chiral:402`), and the pass returns either the `Sig` or a refusal
  carrying every def that fails with its diagnostic. The composition is one
  function taking the retype as its argument, `sp-run`, and
  `specialize-singletons` is `sp-run` at the occurrence rule, so a suite row
  can hand it a wrong retype and read the refusal. `front-load` turns the
  refusal into `fl-err`, so the compile exits non-zero and prints each def.
- **Costs:** about 95 lines in `specialize-singleton.chiral` measured as
  `libD/`'s diff (107 changed lines, the scratch probe's own names
  included), 4 in `front-load`, two callers adapted. One kernel check per
  global per compile: 37 MB and about 0.26 s by the least run over the
  compiler's 1,915 globals, within the compile's run-to-run spread, and 43 MB
  on the compile's peak. Moves no emitted byte of the compiler (C1 == C2).
- **Forbids:** a `q0` on any binder with a relevant occurrence, by
  construction; and a `Sig` the kernel refuses leaving the pass, whatever the
  retype computes. The rule decides and the kernel judges, so the pass checks
  nothing of its own: the shape the author gave for translations at
  `records/author-calls.md:556`, "Nothing should ever check itself". The rule
  carries no multiplicity and no context split, which is what separates it
  from Shape C; where it is coarser than the kernel it holds a binder at its
  declared quantity, and `fx4` measures that a dict at many lowers.

### Shape E: the rewrite also removes a direct `case` on the dict, with D for the rest

- **Form:** the audit's candidate (b). `sp-rw` replaces `(t-case (t-var i)
  [one arm of the singleton's constructor])` on a dict binder with the arm's
  body, its field variables substituted by the field targets; D handles what
  remains.
- **Costs:** de Bruijn substitution with shifts inside the pass, a second
  rewrite rule, and emitted code moved for every program with such a `case`.
  None exists in the compiler: the 49 binders D holds there are all on
  projectors.
- **Forbids:** nothing D leaves open. It makes `fx2`'s dict erasable, where D
  threads it at many and `fx2` exits 42 either way. That is a capability of the
  monomorphizer and no requirement asks for it.

### Shape F: Shape A plus the re-check

- **Form:** the audit's candidate (a): keep `q0-dom` as it is outside the
  prune list and refuse in the compile when the kernel rejects the result.
- **Costs:** the projector guard and the re-check.
- **Forbids:** every silent miscompile of the class. It refuses `fx2`, a
  program the kernel accepted and that lowers and exits 42 once its binder
  keeps its quantity (D, `fx4`). The refusal names the pass's wrong retype as
  the program's defect.

## 5. The call

- **Chosen: Shape D.** Under `.planning/protocol/reconcile.md` §Proper or
  not at all (`:102-127`), the proper answer is the one that holds for every
  program the raw load accepts. D's retype is right by construction, since a
  binder reaches `q0` only when every occurrence sits where the kernel erases
  it, and D's re-check makes a fault in that rule a named refusal instead of a
  segfault. Requirement 8 then holds for the class: a def that loads lowers
  (`fx`, `fx2`, `fx5` exit 42 under `D.c1`), and were the rule wrong, the
  compile refuses naming the def (`libM1/`). F refuses programs that lower,
  so it ships a refusal in place of the repair. A and B close one instance
  each. C buys exactness D does not need, at the price of a second usage
  accounting. E adds erasure no requirement asks for.
- **The direction of `records/author-calls.md:760`** is scoped to
  optimisation passes; the author's words are "everything must retain the
  checkability" for "our language to be optimized". `specialize-singletons`
  is the monomorphization that lets a function-bearing dict lower
  (`specialize-singleton.chiral:6-9`), so this row takes its re-check from
  requirement 8 and §1 and cites `:760` as the same practice on the
  optimisation side. The re-check above the peel, over the `Sig` after this
  pass, is this row's. `enforcement/N84` re-derives grades over TFns below the
  peel (`docs/arcs/enforcement-arc.md:1691`); this design cites it and edits nothing of it.

**The gate.** A suite phase with a native judge, on the shape every judge in
`prog/gate-*.chiral` takes through `tools/test/judge.sh`'s `judge_build`. The
judge links the pass in-process, as `p2` does, so a mutant rebuilds the judge
over its scratch `lib/` and no compiler.

| row | input | holds when |
|---|---|---|
| R1 | the compiler's blob, raw load | the loader accepts every global, and the count is above zero (the control: the check is live and the input loads) |
| R2 | the compiler's blob through `specialize-singletons` | it returns the `Sig`; `mach-galo` and `mach-gbnw` survive at `w` on their first binder; at least one driver binder reads `0` (the retype still fires) |
| R3 | `fx`, the bare projector stored in a second singleton | it returns the `Sig`; `ops-f`'s first binder reads `w` |
| R4 | `fx2`, the direct `case` on the dict | it returns the `Sig`; `ops-apply`'s first binder reads `w` |
| R5 | `fx5`, the dict threaded through two mutually recursive drivers | it returns the `Sig`; `drv-a` and `drv-b` read `0` on their first binder |
| R6 | `sp-run` handed HEAD's rule, every candidate at `q0` | it refuses `fx2` naming exactly `ops-apply`, `fx` naming exactly `ops-f` and `the-pol`, and the compiler's blob naming exactly `mach-galo`, `mach-gbnw` and `alloc-growing` |
| R7 | `fx2` compiled by the promoted binary and run | it exits 42. Red on today's binary, which exits 139 (§7): the row that convicts the shipping pass |
| R8 | `fx3` compiled and run | it exits 42 (a control, untouched by the pass) |

| mutant | edit, in a scratch `lib/` | reddens | basis |
|---|---|---|---|
| M1 | the fixpoint returns its input, so every dict binder goes to `q0`: HEAD's rule | R2, R3, R4 | measured, `p2` column M1 and `libM1/` |
| M2 | the occurrence walk reads a `case` scrutinee as erased | R2, R3, R4 | measured, `p2` column M2 |
| M3 | a candidate stays only when its variable does not occur at all, with no callee credit | R5 (`drv-a`, `drv-b` at `w w`) and R2's driver read (0 of 76 at `q0`) | measured, `p2` column M3 |
| M4 | `sp-run` returns the retyped `Sig` without the re-check | R6, every refusal read as an accept | by construction of R6; R6's refusals measured under M1 |
| M5 | the re-check visits only the globals whose type the pass changed | R6: `the-pol` and `alloc-growing` go unnamed, since a type with no Pi binder is one the retype never changes | by reading the retype, which rewrites Pi binders alone; the holders' refusals measured under M1 |

M1 to M3 test the retype's rule and M4, M5 the re-check, a mutant per rule.
`front-load`'s refusal arm is one line that no runtime row reaches while the
retype is right by construction; `libM1/`'s compiler measured it once, and the
SPEC audit reads it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Real double use, or a binder retyped without its usage, for PRB-215's three | RESOLVED | measured in §2: retyped binders with one use left, and the holder's field mismatch that follows |
| 2 | Close the class, or narrow §1 to the projector instance | RESOLVED | close it: requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) covers every def that loads, and `reconcile.md:102-127` refuses a narrowed scope that leaves a stated requirement unmet. FLAG 1's question placed only the narrowing with the author |
| 3 | Re-check on every compile, inside the compiler, after this pass | RESOLVED | this row's, on requirement 8: `sp-run` ends in the kernel and `front-load` refuses. `enforcement/N84` covers TFns below the peel and its text names no check of the `Sig` after this pass (§7) |
| 4 | Re-check every global, or only the changed defs and their referrers | RESOLVED | every global: a holder whose own type did not change fails on conversion (`the-pol`, `alloc-growing`), so a changed-only set needs a referrer walk to be sound, and the whole check costs 37 MB and about 0.26 s over the compiler. `FD-200` finds no pinned compiler re-checking a region alone |
| 5 | Retype the lifted field bodies as well | RESOLVED | no: HEAD leaves them at the field's declared type (`:195`, `:231`), and including them moves the compiler's emitted code (§2). Erasing more is an optimisation with no requirement behind it here |
| 6 | Remove a direct `case` on the dict in the rewrite (Shape E) | RESOLVED | no: D meets requirement 8 for `fx2`, measured; no roster row is owed for a capability nobody asked for |
| 7 | The dead survivors `mach-galo`, `mach-gbnw` still lowered and emitted | DEFERRED(`lowering-and-emit/LE30`) | the reachability prune before lowering |
| 8 | The closure pass's further refusals after `closconv-sig-x` | DEFERRED(`emitted-speed/X12`) | recorded by X12 at `emitted-speed-X12.md:198-204` as by construction, with the TAL checker the judge below the peel |
| 9 | A type-correct, value-wrong rewrite | DEFERRED(`enforcement/N50`) | the per-translation value check (`docs/arcs/enforcement-arc.md:604`) |
| 10 | The header comment at `:6-9`, "the threaded param blocks the lowerer" | RESOLVED | measured false for `fx4`'s shape; the implement step rewrites the comment beside the code it describes |
| 11 | The phase number and the fixtures' tracked names | RESOLVED | assigned at implement as every phase is: the next free number in `tools/test/run-tests.sh` and `tools/test/samples/le50_*` |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The retype and the re-check constrain each other: the
  re-check is what makes a fault in the rule a refusal, R6 hands `sp-run` a
  wrong rule, and M1 is the rule disabled.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block: none).
- **Catalog row:**
  `| E<NN> | **The singleton pass retypes only the dict binders a body never reads, and the compile re-checks what it returns**: specialize-singletons keeps a dict binder at q0 only while every occurrence in the rewritten body reaches a callee's q0 binder or an erased position, settled as a greatest fixpoint over the program's globals; sp-run then runs the loader's kernel check over every global of the returned Sig and front-load refuses, naming each def, when one fails | law | per-pass type re-check (Linear Core re-typing every pass for linearity, GHC -dcore-lint, FD-200); dead-argument elimination over a call graph (LLVM DeadArgElim, GHC absence analysis; unpinned, research owed) | PAPER | PRB-215 and PRB-216: the shipping pass retypes every dict binder whatever the body does; mach-galo, mach-gbnw and alloc-growing fail the re-check over the compiler, and fx2, seven lines the loader accepts, compiles and segfaults; blocks enforcement/N84 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The singleton pass retypes only unread dict binders and re-checks its output: occurrence fixpoint in specialize-singletons, sp-run ends in the kernel's check, front-load refuses naming each def. Check: a native gate, R1 the raw compiler blob accepted, R2 the blob through the pass returns its Sig with the two survivors at w, R3 to R5 fixtures fx, fx2, fx5 read w, w and 0, R6 sp-run handed HEAD's rule refuses naming exactly the failing defs, R7 fx2 compiled exits 42, R8 control; M1 (fixpoint off), M2 (scrutinee erased), M3 (no callee credit), M4 (re-check skipped), M5 (changed defs only) each redden a named row | lowering-and-emit/LE50 | SH |`
- **Size:** two library files edited, two probes adapted, four files written,
  one line added. `lib/lowering/upper/specialize-singleton.chiral`, about 95
  lines added and 3 changed, measured as `libD/`'s diff with `sp-run`'s
  argument still to add; `lib/lowering/compile-front.chiral`, 4 lines in
  `front-load`, measured. `prog/e186-capture-fields.prog:286` and
  `prog/e256-closure-dispatch.prog:76`, a `case` on the pass's result each. A
  judge `prog/gate-<name>.chiral`, about 250 lines on the basis of
  `gate-zero-contract` 206 and `gate-linear-record` 253, with `p2.prog`'s
  core holding R2 to R6. A front end under `tools/test/`, about 100 lines on
  the basis of `duplicate-label.sh` 109 and `dep-seat.sh` 107. Four fixtures,
  `fx`, `fx2`, `fx3` and `fx5`, 7 to 12 lines each. One `run_phase` line in
  `tools/test/run-tests.sh`. The pass moves no byte of the compiler's own
  lowering (C1 == C2 on `libD/`), so a promotion rebuilds
  `bin/chirality-bin` for the pass's own new code and the fixpoint holds at
  generation one.
- **Related:** PRB-215 (`records/lenses/problems.md:2853`), PRB-216 (`:2861`),
  [[arcs/parts/emitted-speed-X12]] P4, `enforcement/N84`, `enforcement/N50`,
  `lowering-and-emit/LE30`, `lowering-and-emit/LE42`, `FD-200`, `FD-199`.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `c83d2b01`. **Verdict: BLOCKED.** Nothing
is minted and the roster row stays `designed`. `git diff b894f292 HEAD -- lib
prog/compiler.prog bin` is empty, so every `lib/` line §2 read holds on the
binary §2 probed, and `bin/chirality-bin` is byte-identical to §2's `base.c1`.

**What holds.** Every `specialize-singleton.chiral` span says what §2 says:
the pass at `:229`, `proj-idx` `:98-115`, `find-projs` `:197`, `process-mk`
`:202`, `sp-rw-only` `:205`, `sp-one` `:206`, the comment `:207-210`,
`prune-live` `:227`, `sp-finish` `:230-232`, `dom-q0` `:148-153`, `q0-dom`
`:154-158`, `sp-rw` `:124-141`, the header `:6-9`. So do `front-load`'s call at
`compile-front.chiral:518`, `alloc-growing.chiral:18-24`, `mach.chiral:141-144`,
`emit.chiral:9-15`, `alloc.chiral:18-24` and `:20-21`, `strip-binder` at
`kernel.chiral:681-685`, `diag.chiral:371`, `qfits` at `qtt.chiral:40-44`,
`emitted-speed-arc.md:134`, `emitted-speed-X12.md:189-204` and `:221-222`,
PRB-215 at `problems.md:2853`, `verification.md:447`, requirement 8's grant at
`author-calls.md:708`, `N84`'s blocking condition at `enforcement-arc.md:1691`,
the author's line at `:496`, and `FD-200` at `findings.md:5925`. Not phantom:
no phase, probe or gate in `prog/` or `tools/` runs the kernel's `check` over
the `Sig` the pass returns; of the six roots in `prog/` that name the pass,
`e186` and `e256` compose it with `closconv-sig`, `e258` reaches it through
`front-load`, and none re-checks. The deferrals name roster rows, which the
deferral rule admits (`docs/definitions/working-discipline.md:81-84`). The row
designs no primitive in a position the attack-position bank lists, so check 6
does not apply.

**The key measurement, re-run.** `p1.prog` rebuilt from §2's scratch directory
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le50/`)
to an ELF byte-identical to §2's, then run, each step one at a time under
`tools/contain/contain.sh -m 1024 -t 900`:

| run | result | peak |
|---|---|---|
| `p1` over `prog/compiler.prog` | raw 1,945 ok; shipping 1,912 ok, 3 bad (`alloc-growing` type mismatch, `mach-gbnw` and `mach-galo` linear binder usage mismatch); shape A 1,915, 0 bad; shape B 1,913, 0 bad; Pi quantities `wwww` to `0www` and `www` to `0ww`; survivors `alloc-growing x64 mach-gbnw mach-galo` | 462 MB |
| `p1` over `prog/test-runner.prog` | 2,062; 2,029 and the same three; 2,032 and 0; 2,030 and 0 | 482 MB |
| `p1` over `fx.prog` | 19; 16 with `ops-f` and `the-pol`; 18 and 0; 17 and 0 | 8 MB |
| `cc.sh` over `libA/` | C1 == C2, and C1 identical to §2's `A.c1` | 647 MB |
| `fx.prog` by today's binary and by `A.c1` | exit 42 both | 17 MB |

So §2's three refusals reproduce, and their root is fully explained for those
three: `q0-dom` retypes a projector that survives the prune through
`alloc-growing`'s bare reference, and the holder's field no longer converts.

**The class is wider than the instance, measured.** `q0-dom` retypes every
Pi binder whose domain is a specialized dict, and the rewrite removes exactly
one kind of use, a projector applied to the dict. A global that uses the dict
any other way keeps the use and loses the quantity. Shape A guards the prune
list, which holds the projectors and the singletons, so every other such global
is still retyped. Probe `fx2.prog`, seven lines in the same directory:
`(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))`, one value `the-ops`,
and `(def ops-apply (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (f x)))))`,
called once from `compile-main`.

| run | result |
|---|---|
| `p1` over `fx2` | raw 16 ok, 0 bad; shipping, shape A and shape B each 15 ok, 1 bad: `ops-apply` linear binder usage mismatch |
| `fx2` compiled by today's binary | compile exit 0; the program dies on SIGSEGV, exit 139 |
| `fx2` compiled by `A.c1` | compile exit 0; SIGSEGV, exit 139 |
| control `fx3.prog`: the same program over `(ops (f I64) (g I64))`, no function field, so the pass does not touch it | compile exit 0; exit 42 |

The raw load accepts `fx2`, so §1's obligation covers it, and Shape A does not
meet §1 for it. §4 A's "Leaves" said the gate refuses the first such global;
the gate reads the compiler's blob and one fixture, so a program outside them
compiles and miscompiles in silence. Requirement 8 asks that a def that loads
lowers or the refusal names why, and `fx2` gets neither. The class is the one
§2's prior-art paragraph names, a translation that changes a binder's quantity
without the body's usage behind it, and Shape A closes the projector instance
of it.

**Shape A as the projector repair.** Sound for what it covers: `proj-idx`
admits only a body that scrutinizes binder 0, a projector applied to the dict
is always rewritten, so a surviving projector is reached only bare and no
driver passes it the dict; the singletons' types carry no Pi, so the guard
acts on projectors alone (question 2). C1 == C2 re-measured. It is a stand-in
for the row's obligation unless the class above is closed beside it.

**The gate.** M1 reddens R2 and R4, measured above as the shipping column.
M2 never fires, since no global is named `Alloc`, `Mach`, `Ops` or `Pol`, so
it is M1 by another edit and adds no falsifier. R5 exits 42 under today's
binary, so it is a control no mutant reaches. No row reads a non-projector
use of the dict, and under Shape A such a row would be red.

**FIXes, in place.**
- Pi conversion's quantity compare sits at `kernel.chiral:789`; §2 read `:787-788`.
- `p1.prog` is 122 lines; §6 read 130.
- §4 A's "Leaves" carries a dated correction pointing here.
- The gate's R5 row now says it is a control; the M2 row now says it never fires.
- Question 3's rationale carries a dated note: `N84`'s checker runs over TFns
  at pool build and after each TFn pass, below the peel, and its text carries no
  check of the `Sig` after `specialize-singletons` on every compile.
- Frontmatter `status: draft` to `blocked`.

**FLAGs.**

FLAG 1, for the session with an author-tier half, blocking. **Shape A leaves
the retype-without-usage class open for every program outside the gate.**
`fx2` above loads, compiles with exit 0 and segfaults under the shipping pass
and under Shape A alike, and the per-compile check that would name it has no
owner (question 3's note). §4 lists no shape that closes the class without a
second usage rule. Candidates the redesign weighs: (a) Shape A plus a refusal
inside the pass, the kernel's own `check` run over each global whose type the
pass changed and the compile refused naming that def, which is requirement 8's
"the refusal names why" with no second copy of the usage rule; (b) the rewrite
extended to remove a direct case on a dict binder, the singleton's fields
known, with (a) for whatever use remains; (c) Shape C. *Question, verbatim:*
"Does `LE50` close the class for every program the raw load accepts, by (a), by
(b) with (a), or by Shape C, or does it stay on the projector instance with
§1 narrowed and the class opened as its own roster row?" The first three are
the session's to measure in a re-run of `element-design`; narrowing §1 below
requirement 8, which the author added (`records/author-calls.md:708`), is the
author's, and it would leave requirement 8 unmet for `fx2` with the repair
named and unbuilt.

**Owed outside this run.** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`)
stays blocked on this row. PRB-215's evidence lacks the `fx2` measurement, and
the problems lens carries no row for the class; registering one is the
session's.

**Next step.** The session re-runs `element-design` on this row against FLAG 1,
with `fx2.prog` and `fx3.prog` as inputs, and this design is re-audited.
