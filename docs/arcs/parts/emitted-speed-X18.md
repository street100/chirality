---
row: emitted-speed/X18
arc: emitted-speed
title: join points in TAL: a control-flow graph with labels and joins, so a branch rejoins where the tree-shaped `Block` and `TCode` forbid it today (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`, enabler `B5`). `X11` refuses a non-tail one-site callee with two or more return leaves for want of it (187 of 435 such sites on the compiler), and jump threading and its kin wait on it (`:540`)
kind: law
origin: new
req: 7, 2
status: draft
updated: 2026-11-18
---

# emitted-speed/X18: the lowering's non-tail case bound as a checked continuation, the outline removed

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

⚑ **2026-11-18, the row's boundary moved.** This design built the join itself,
as Shape A, and lowered the non-tail case onto it, one element. The author ruled
at `records/author-calls.md:775` that the lower level keeps its tree and gains a
checked continuation as a primitive, and `lowering-and-emit/LE52` designed it,
minted as `E319` (`docs/elements/catalog.md:750`, `docs/elements/ledger.md:572`).
The form, the checker rule, recursion, the emitter's jump and entry state, `Mach`'s
jump and the certificate's entry are `E319`'s. `LE52`'s probe measured Shape A's
check unsound: `ck-fn` admits a register redefined at another type, so a body
checked under the register file at its binding reads a stale type
(`docs/arcs/parts/lowering-and-emit-LE52.md:73-91`, PRB-221). This row keeps the
consumer: the lowering binds each non-tail `case`'s continuation as an `E319`
group, its arms jump with their result, the outline goes behind `E280`'s switch,
and what that does to the emitted code is measured here. §2's probes and census
stand as measured.

Measured 2026-11-08 at HEAD `14d653d2`, on `bin/chirality-bin` sha256 prefix
`05e5a73390ca9ce6bc4c8149`. Probes and scripts are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x18/`:
`base.chiral`, `out.chiral`, `dup.chiral`, `fn.chiral`, `ents.py`, `ntcase.py`,
`cblob.chiral`. No compiler build, suite or census ran. ⚑ That directory is
not retained: the path names a session scratchpad and holds no `x18/` at the
2026-11-18 re-audit, so the probes stand as recorded here and the gate rebuilds
Probe 1's fixture from its description. Probe 3 below, the re-audit's, is at
HEAD `bacbaf98`.

## 1. The obligation

- **The row:** a branch inside one function rejoins at a labelled point that
  takes typed parameters, every jump to it is checked against those types by
  `ck-fn`, and the emitter lowers a jump to slot moves and one `jmp`, so a
  continuation shared by several arms is emitted once with no call boundary.
  The lowering's non-tail `case`, outlined into a separate function today, is
  the first thing that uses it. ⚑ The primitive half is `E319`'s
  (`records/author-calls.md:775`). The row is now: the lowering's non-tail
  `case` lowers to an `E319` continuation group of one, entered by one
  parameter, the case's result, and the outline `name$k` is no longer produced
  with the switch on.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "**A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code.**" Join points are shipped by GHC, MLton, Cranelift and
  SML.NET (`records/findings.md` FD-183). It serves requirement 2, "**Every
  transformation this arc adds is graded alone before it ships, and the compiler
  still reproduces itself.**", through `E280`'s switch, since the join lowering
  changes every compile's output.
- **Goal:** [[goals/emitted-speed]], condition 1's machinery and the enabler
  table of condition 3 (`B5`), which holds no arc.

## 2. What the tree holds

- **Bank:** none. `grep -il` over `docs/banks/*.md` for `join point`,
  `control-flow graph`, `TCode`, `tt-case` and `non-tail` returns no file. The
  IR's control shape has no bank; one is owed and this run writes none, by the
  dispatch's write scope.

### The tree shape, file by file

| what exists | where | rung | reached by |
|---|---|---|---|
| the typed IR: a `Block` is instructions and one terminator, `t-ret` or `tt-case`; a `Branch` owns its own `Block`, so a branch never rejoins | `lib/lowering/tal/ssa.chiral:40-42`; `TFn` at `:43` | IMPLEMENTED | the lowering, `ck-fn`, `tal-eval`, `fold`, erasure |
| the erased IR: `TCode` is `t-seq`, `ti-ret`, `ti-retn` (`E263`), `ti-tcase`, its header reading "a block is a chain of instructions ending in ret or case" | `lib/lowering/tal/ir.chiral:41-52` | IMPLEMENTED | `emit-code`, `sys-check`, hand TAL |
| the neutral form between them, the same tree | `n-seq`, `n-ret`, `n-retn`, `n-case` at `lib/typing/erased-nf.chiral:45-51`; `erase-term` `lib/lowering/tal/erase.chiral:368-385`; `reify-code` `lib/lowering/tal/reify.chiral:40` | IMPLEMENTED | `erase-fn`, `reify-fn` |
| the checker: a register file `REnv` threaded down the tree (`lib/lowering/tal/check.chiral:46`); `ck-block` (`:287-291`), `ck-term` (`:308-327`) and `ck-branches` (`:328-340`) check each branch under the parent's register file plus its bound fields; no label environment exists | `lib/lowering/tal/check.chiral` | IMPLEMENTED | `prog/optimizer-census.prog:53` and `tools/test/tal-check.sh` |
| the checker off the shipping path: the `chk-ok` guard left `opt-tfns` by the author's PRB-70 ruling of 2026-09-08, and the census over the emitted TFns runs from outside the closure | `lib/lowering/compile-back.chiral:239-249` | ruled | `tools/test/opt-census.sh`, which takes no phase number |
| the 31 TFns `ck-fn` refuses on the compiler are one class, `call: unknown tal function`, every unknown callee the refused TFn's own outlined `<name>$0` | `tools/test/opt-census.sh:59-62`, explained at `:73-87`. ⚑ At HEAD `bacbaf98`, 56 TFns call their own outline (Probe 3), so by the mechanism `:73-87` explains the class is 56 wide; the census was not re-run here and the pins are a re-pin's to move | measured, pinned as R2 and R3 | census |
| the lowering's rejoin today: "a non-tail `case` is OUTLINED into a synthesized fn `name$k` whose params are the enclosing live registers plus the scrutinee" | `lib/lowering/upper/lower.chiral:111-112`; `expr-case` `:357-365`, `outline` `:367-376`, `build-outline` `:378-388` | IMPLEMENTED | every compile |
| the outline's arguments are the whole binder environment, erased placeholders included | `lib/lowering/upper/lower.chiral:445-447`, the call built at `:375` from `(map-fst env)` | IMPLEMENTED | every compile |
| the lowering's state: `St` carries the register counter, the outlines, their signatures, the case counter and the name; `ExprR` returns a register and a straight-line `(List Instr)` | `lib/lowering/upper/lower.chiral:124-125` | IMPLEMENTED | `expr`, `tail`, `compile-fn` (`:468`) |
| the emitter walks `TCode` as a tree: each arm is `jne skip; binds; body; skip:` and every body terminates | `emit-branches` `lib/lowering/mach/emit-core.chiral:218-239`; `emit-code` `:477` | IMPLEMENTED | every compile |
| two emitter comments that state the tree as their soundness ground: the fused branch's "synthesized dead tail (all Bool arms terminate)" and the jump table's "Every body terminates, so nothing falls between them" | `lib/lowering/mach/emit-core.chiral:392-393`, `:534-535` | IMPLEMENTED | every compile |
| the emitter's facts flow down the tree and never merge: `cenv-step` (`:48`) for constants, `res-init` (`:146`) and the clobber kills for residency, each branch handed its parent's facts | `lib/lowering/mach/emit-core.chiral:230`, `:546-547` | IMPLEMENTED | every compile |
| a tail call is the pair `(t-seq (ti-call dst f args) (ti-ret dst))` | `tail-call-of`, `lib/lowering/mach/emit-core.chiral:443-476` | IMPLEMENTED | every compile |
| the `Mach` interface: no slot-to-slot move and no unconditional jump to a local label; `tca` tears the frame down before its `jmp` | `lib/lowering/mach/mach.chiral:31-69`, `tca` at `:56` | IMPLEMENTED | `x64/mach`, `listing/mach` |
| the frame between instructions: `x-cal` reserves the outgoing stack zone and releases it inside one call's sequence, so at every terminator `rsp` sits at the frame `frame nregs` sizes | `lib/lowering/x64/mach.chiral:1683-1708`, `frame` at `:53` | IMPLEMENTED | every call past six arguments |
| walkers over the tree that a new terminator reaches: `fold`, `dead`, `uses-block`, `rmap-block`; `eval-block`, `eval-term`; `block-calls`, `bterm-calls`, `first-nonlowering-term`; `eff-lower`'s finder; the census's walker; `ck-ti-code`; `e259-acc-code` | `lib/lowering/upper/optimize.chiral:120-145`, `:164-172`, `:189-200`, `:222`; `lib/lowering/tal/eval.chiral:150`, `:231`; `lib/lowering/compile-back.chiral:160-163`, `:286`; `lib/lowering/upper/eff-lower.chiral:86-87`; `prog/optimizer-census.prog:108-109`; `lib/lowering/tal/sys-check.chiral:51`; `prog/e259-region-buffer.prog:76` | IMPLEMENTED | each its own caller |
| the inliner's refusal: a non-tail site whose callee returns from two or more leaves stays a call, 187 of the compiler's 435 one-site functions, deferred to this row | `docs/arcs/parts/emitted-speed-X11.md:179-186`, `:421` | superseded: `X11` minted as `E306`, superseded by `emitted-speed/X22` (`records/author-calls.md:781`) | nothing |
| the enabler and its family: `B5` "lets a branch rejoin, which the tree-shaped `Block` and `TCode` forbid", wanted by A3, A27, A28, A29, A32, carrying the doubtful mark "terminator-only blocks are a named structural asset, so this row trades one invariant for a family" | `docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`; A27 to A29 at `:133-135`; A3 at `:102`; the trusted-base cost at `:659-663` | listed | nothing |
| the ratified placement certificate leans on the tree: structural fact 1 is "Terminator-only tree code" with "No join points, no phi, no dominance: a forward walk visits every path exactly once", and option C is rejected with "Revisit only if tal ever grows join points (it deliberately doesn't)" | `docs/implementation/rd-packed-cert.md:33-36`, `:112-116`; ratified 2026-08-02 at `:3-5` | designed, zero code | nothing |

### Probe 1: what a rejoin costs today, on one function

One function `g a b` whose `case (i64-cmp a b)` has three arms and is followed
by a six-operation continuation over the case's result, `a` and `b`, run in a
10,000,000-iteration loop from `compile-main`. Four forms, each compiled by
`bin/chirality compile` (contained, 18 MB peak) and disassembled with
`objdump -D -b binary`. Instruction counts are per function, found by
`push rbp; mov rbp,rsp` entries and diffed against `base` (`g` = `(+ a b)`, 12
instructions), with objdump's continuation lines dropped (`ents.py`).

| form | source | `g` and its helper, static instructions | boundary at run time | exit, min of 11 then of 15 interleaved |
|---|---|---|---|---|
| `out` | the case as a `let` value, as written | `g` 40 + `g$0` 40 = **80** | one `call` to `g$0` passing `a`, `b` and the tag, its prologue, three parameter stores, an epilogue per arm | 250; 100 ms, 109 ms |
| `dup` | the continuation copied into each arm by hand | `g` **111** | none | 250; 87 ms, 100 ms |
| `fn` | the continuation a top-level `kk x a b`, tail-called from each arm | `g` 51 + `kk` 33 = **84** | a tail `jmp` per arm after three argument loads and a frame teardown, `kk`'s prologue and three parameter stores | 250; 100 ms, 102 ms |
| join | estimated from `fn`'s listing: each arm's six-instruction jump sequence becomes a slot move and a `jmp` (3), and `kk`'s body loses its prologue and parameter stores (27) | about **69** | a slot move and a `jmp` per arm | not built |

What it settles:

- The lowering duplicates no continuation today. `outline` buys that with a
  call: on the `lt` path `out` executes 57 instructions in `g` and `g$0`
  together, and the join shape about 45, the 12 being the call, the return, the
  callee's prologue and epilogue, and the copy of the environment into and out
  of argument registers.
- The copy that avoids the call costs code: `dup` is 31 instructions over `out`
  for a six-operation continuation and three arms, which is the per-leaf growth
  `X11` refuses (`docs/arcs/parts/emitted-speed-X11.md:186`).
- The wall-clock spreads overlap (`out` 100 to 139 ms in the first series, `dup`
  87 to 177 ms), so the probe sets no speed figure. The static and the
  executed-path counts are the measurement.

### Probe 2: the rejoins on the compiler's own source

`ntcase.py` over `cblob.chiral`, the compiler's flat blob resolved from
`prog/compiler.prog` by `bin/chirality-resolve.sh` (1,047,696 B), walking each
`def`'s lambda body with its binders: `lam` parameters, `let` binders and case
pattern variables, a case in a `let` value, a scrutinee or an argument counted
as non-tail. It counts all defs and cases under inner lambdas, so it reads
higher than `X11`'s reachable figure of 70 non-tail against 2,996 tail
(`docs/arcs/parts/emitted-speed-X11.md:201-203`).

| count | value |
|---|---|
| non-tail `case` sites, each an outline today; tail `case` sites | **89**; 3,071 |
| defs holding at least one | 62 |
| arms per non-tail site: 1, 2, 3, 7 | 6, 79, 3, 1 |
| binders in scope at the site, which `outline` passes with the scrutinee: median, maximum | 5, 25 |
| sites whose outline call takes more than six arguments, so the call reserves a stack zone (`lib/lowering/x64/mach.chiral:1697-1707`) | **41 of 89** |
| static instructions the outline boundary adds over a join, summed over the 89 by `2n + 7` per site plus two for a stack zone (prologue 3, parameter stores n+1, argument loads n+1, `call` and result store 2), an estimate from Probe 1's shape | about 1,873 |

The image itself carries no symbols, so nothing separates the outlines in
`bin/chirality-bin`; `X11`'s binary census bounds them from above inside its
734 one-site entries (`docs/arcs/parts/emitted-speed-X11.md:196-203`).

⚑ **The 89 does not reproduce (re-audit, 2026-11-18).** A walker of the same
rules over the same blob (1,047,696 B at `14d653d2`, re-resolved to the same size)
finds 60 non-tail `case` forms, and 61 at HEAD, against `X11`'s 70; `ntcase.py`
is not retained to say where the other 29 came from. What the lowering itself
emits is Probe 3's count, **69 outlines** in 56 TFns at HEAD, the eight beyond
the source walk in the defunctionalized `$applyn1`, `$applyn2` and `$applyn4`,
which no source holds. Over
those 69, the call passes median 6 and at most 23 arguments, **32 of 69** pass
more than six, and `2n + 7` per site plus two per stack zone sums to about
**1,411**. §6 carries these figures. `records/author-calls.md:775` and
`records/findings.md` FD-201 quote the 89 and are not this artifact's to edit.

### Probe 3: what each continuation reads (re-audit, 2026-11-18)

§3 item 7 left a count unmeasured: the registers a continuation reads that the
outline does not pass. A scratch root modelled on `prog/optimizer-census.prog`
lowers every def of the compiler blob at HEAD `bacbaf98` (1,082,479 B) through
`compile-fn` as the census does, and at each call to the TFn's own
`<name>$<k>` takes the registers the rest of the block and its terminator read
(`uses-block`, `lib/lowering/upper/optimize.chiral:164-172`) that are numbered
below the call's result. Since the lowering draws every register in order from
one counter (`ssa-fresh`, `lib/lowering/upper/lower.chiral:161`), those are
exactly the registers the continuation reads and does not define, the result
excluded; the ones the call does not pass are the temporaries. Built and run
under `tools/contain/contain.sh -m 1024 -t 900`, 260 MB peak; a source walker
of the same rules agrees on all 52 defs both see, sites and temporaries, one
nested site counted inside its outline.

| count | value |
|---|---|
| outlined non-tail cases | 69, in 56 TFns |
| continuations reading a temporary no binder environment holds | **37 of 69** |
| temporaries, total; per site 0, 1, 2, 3 | 54; 32, 22, 13, 2 sites |
| declared reads per continuation, the result excluded: median, maximum, total | 2, 19, 235 |
| continuations declaring more than six reads | 10 |
| continuations reading fewer registers than the outline passes | 65 of 69 |

What it settles:

- Declaring the binder environment as the reads, which `LE52` question 10
  words, is refused by `ck-fn` at 37 of 69 sites, each a temporary such as an
  earlier argument of the call that consumes the case
  (`(+ 72 (+ (case ...) (case ...)))` in `x-mov-arg-arg`). The reads have to be
  computed from the body, which is question 13's disposition.
- The declaration is smaller than what the outline passes at 65 sites, and it
  costs no move at a jump (`LE52` §5 emit lowering); more than six reads is no
  refusal, since only parameters are capped (`LE52` question 5).

### Prior art

`records/findings.md` FD-183, pinned this run (`JOINPLDI17`, `KENNCPS07`) beside
pins the tree already held (`TALTOPLAS`, `STAL`, `JVMS4`, `WASMVALALG`,
`CRANEIR`, `MLTONSSATREE`, `GHCCORE`, `GHCCORELINT`). Five findings bear on the
shape:

- GHC's join point is a direct-style binding whose every use is a saturated
  tail call, compiled to "a jump to a label" with no allocation, and its
  checker keeps a label environment Δ that it resets at every subterm evaluated
  in an unknown context (FD-183 §1, §2). In first-order TAL no instruction
  holds a subterm, so a jump that is a terminator only already meets that rule.
- Kennedy's `letcont` is the same object in CPS: named, second-class, "a
  labelled block", shared by the arms of a case, and introduced precisely to
  stop the case translation duplicating its context (FD-183 §3).
- TAL types a label by a register-file precondition checked at each jump, and
  its register-file subtyping lets a jump arrive "when too many registers are
  defined" (FD-183 §4). STAL adds the stack type to that precondition.
- Typed CFG checkers stay one-pass by declaring the type at the join: the JVM's
  stack map frame "at the beginning of each basic block", Wasm's label types per
  control frame, Cranelift's and MLton's typed block parameters (FD-183 §5).
- Not settled by any pin: a TAL whose local labels are lexically scoped. The
  TAL papers type a flat heap of global labels.

## 3. The delta

Subtracting §2:

1. **No form names a rejoin.** `TalTerm`, `NCode` and `TCode` hold `ret` and
   `case` only, so a continuation shared by two arms has to be a separate
   function (69 outlines on the compiler, Probe 3) or a copy per arm.
2. **The checker has no label environment.** `ck-term` and `ck-branches` take a
   register file and a return type; nothing carries a label's parameter types
   to a jump, and nothing checks a join body once for all its predecessors.
3. **The emitter has no local jump and no slot move.** `Mach` lacks both
   (`lib/lowering/mach/mach.chiral:31-69`), and `emit-code` carries no map from a
   label to its parameter slots.
4. **The emitter's facts have no entry rule at a join.** Constants and
   residency flow down the tree and a join needs facts every predecessor holds.
5. **The lowering cannot produce one.** `ExprR` returns a straight-line
   instruction list, so a non-tail case leaves `expr` only as a call.
6. **The checker refuses every function that rejoins today**, for a reason
   outside the join: the outline's signature never reaches the `CEnv`
   (`tools/test/opt-census.sh:73-87`). A rejoin inside the TFn removes the
   outline and with it that refusal class, so the census re-pins.

**Verdict:** a real delta, items 1 to 5, with 6 a consequence.

⚑ 2026-11-18: items 1 to 4 are `E319`'s delta (`LE52` §3 items 1, 2, 5, and
its emit lowering, `docs/arcs/parts/lowering-and-emit-LE52.md:129-144`,
`:336-358`). This row's delta is item 5 and its consequence, item 6, and one
item the primitive adds:

7. **The lowering has no entry to declare.** An `E319` body is checked under
   exactly its parameters and reads (`LE52` §5, `:306-311`), so the
   continuation of a non-tail case declares every register it reads and does not
   define. The outline passes the binder environment and the scrutinee
   (`lib/lowering/upper/lower.chiral:375`), and needed no more, because the
   parent kept its own registers across the call. A temporary defined before
   the case and read after it, an earlier argument of a call whose later
   argument is the case, is in no binder environment and has to be a read.
   Measured by Probe 3: 37 of the 69 continuations read one, 54 in all.

## 4. The shapes

⚑ 2026-11-18: Shape A below was this design's primitive. Its form, its check,
its emission and its non-recursion moved to `E319`, which takes declared reads
(`LE52` Shape B), recursive groups (Shape R2), `tt-lin` (Shape L1), parallel
moves by `emit-args-res` and `stp` with no slot-to-slot `mov`, and parameters
resident at a body's entry (`docs/arcs/parts/lowering-and-emit-LE52.md:239-358`).
Its check, the body under the binding's register file, is the one `LE52`'s probe
measured unsound (`:85-91`, `:160-167`). What remains a shape of this row is
how the lowering reaches the continuation: Shape A′ binds it directly, Shapes C
and D stand as refused, and Shape E leaves it to contification.

### Shape A′: the lowering binds an `E319` group at each non-tail case

- **Form:** `expr-case`'s non-tail arm opens a continuation on `St`: a label, one
  parameter (the case's result register at the case's type), and the scope, the
  instructions before the case ending in `tt-case`, each arm's block ending in
  `t-jump` with its result. `tail`, `tail-branches` and `tail-default` close the
  continuations opened since their entry: the instructions after the case and
  the terminator become the body, the reads are the registers the body reads and
  does not define, each at its type, and the block becomes `t-cont` over a group
  of one. Nested non-tail cases nest groups, the inner opened inside the outer's
  body or arm, which `E319`'s innermost-first lookup resolves.
- **Costs:** `St` carries the open continuations; the jump mode through `tail`
  and its two helpers; the reads computed at the close. No checker, IR, emitter
  or `Mach` line: those are `E319`'s.
- **Forbids:** a continuation entered with more than one parameter, which
  `E319`'s six-parameter refusal never meets here (`LE52` §5,
  `:353-356`); a read missing from the entry, refused by `ck-fn`.

### Shape E: keep the outline and let `X22` contify it

- **Form:** the lowering stays as it is, and `emitted-speed/X22` turns each
  `name$k`, called once with a fixed return continuation, into an `E319` group in
  its parent on the typed pool.
- **Costs:** the outline is built and then undone on every compile; `X22` has
  to split the parent's block at the call to make the return continuation,
  computing the same reads Shape A′ computes (Probe 3); it has to renumber the
  outline's registers, which start at 0 in their own TFn
  (`lib/lowering/upper/lower.chiral:379`), past the parent's; and since 32 of
  the 69 outlines take more than six parameters, it has to turn parameters
  into reads at those sites or meet `E319`'s refusal past six (`LE52` §5,
  `:353-356`).
- **Forbids:** nothing the checker needs. Published compilers keep both
  instruments: Kennedy's translation "introduces a join point continuation to
  avoid context duplication for" case (FD-183 §3, KENNCPS07:481) and contifies
  functions besides (FD-201, KENNCPS07:1598); GHC adds a contification analysis
  beside the join points its transformations make (FD-201,
  JOINPLDI17:1429-1432); MLton contifies after translation (FD-201). This row
  takes Kennedy's first instrument, `X22` the second.

### Shape A: a lexically scoped, non-recursive join point (moved to `E319`)

- **Form:** `TalTerm` gains `(t-join (j I64) (ps (List I64)) (tys (List TalTy))
  (body Block) (scope Block))` and `(t-jump (j I64) (srcs (List I64)))`.
  `scope` is where jumps to `j` may occur, in tail position only, since a jump
  is a terminator and no `Instr` holds a block. `body` sees the register file at
  the binding plus `ps`, and the labels bound outside this join. `NCode` and
  `TCode` gain the same two forms (`n-join`/`n-jump`, `ti-join`/`ti-jump`), so
  erasure and reification stay one arm each.
- **Checking, one pass:** `ck-block`, `ck-term` and `ck-branches` gain a label
  environment Δ, a list of `(j, tys)`. `t-join` checks `ps` against `tys` for
  length, checks `body` under (register file at the binding + `ps` at `tys`, Δ)
  against the function's return, and checks `scope` under (the same register
  file, `(j, tys)` consed onto Δ). `t-jump` looks `j` up in Δ and runs `ck-args`
  (`lib/lowering/tal/check.chiral:148-156`) over `srcs` against `tys`. The
  register file `body` sees is the binding's, so every register a predecessor
  defined inside `scope` is forgotten at the join: TAL's register-file subtyping
  (FD-183 §4) carried by scoping, with no dominance computed. `TFn`'s body starts
  with Δ empty, so no jump leaves its function.
- **The stack at the join:** the frame. Every predecessor is in the same
  function, a jump is a terminator, and `x-cal` releases its stack zone before
  the next instruction (`lib/lowering/x64/mach.chiral:1701-1708`), so `rsp` is
  `rbp - frame nregs` at every jump. The register-file part is the only part
  predecessors can disagree on, and the declaration fixes it.
- **Emission:** `emit-code` gains a label map from `j` to an asm label and the
  parameter slots. `ti-join` emits `scope` with the map extended, then the label,
  then `body` with the outer map and with constants and residency empty, which is
  `emit-fn`'s entry state with no parameter resident
  (`lib/lowering/mach/emit-core.chiral:560-571`). `ti-jump` emits one slot move
  per argument and one `jmp`. The moves are sequential with no parallel-move
  hazard because `ps` are defined only by the join and a jump to `j` sits in
  `scope`, which lies outside the scope of `ps`. `Mach` gains `mov` (slot to slot) and
  `jmp` (to a local label) on both instances.
- **Costs:** two constructors in each of three IRs; Δ threaded through three
  checker functions; an arm in every walker of §2's last row but one; two
  `Mach` fields on `x64` and `listing`; the lowering's state carries open joins.
  About 430 lines over 18 files, §6.
- **Forbids:** a loop through a join (recursive joins are `B2`'s); a jump from
  a non-tail position; a join body reading a register its scope defined, which
  is the refusal that makes the check one pass. It ends `rd-packed-cert.md`'s
  structural fact 1 for the rejoin half and keeps its terminator-only half.

### Shape B: a flat CFG of labelled blocks with parameters

- **Form:** `TFn`'s body becomes a list of blocks, each with a label, typed
  parameters, instructions and a terminator, and `case` arms become jumps to
  labels, as MLton's SSA (`MLTONSSATREE:122`, `:149`) and Cranelift
  (`CRANEIR:108-110`) do. Checked per block, each block takes every value it
  reads as a parameter, so no dominance enters the checker.
- **Costs:** every walker rewritten from structural recursion to a block list,
  the lowering included; the case arm's field binding needs a new form; each of
  `E263`, `E264`, `E265`, `E266`, `E267`, `E294`, audited against the tree,
  is re-audited; every block passes its whole live set, which on the compiler is
  the outline's argument cost moved to every arm.
- **Forbids:** nothing a tree forbade that Shape A does not also free, for this
  row; it frees loops too, which are `B2`'s and unscheduled.

### Shape C: keep the outline and contify it at emit

- **Form:** the emitter recognizes a `$k` function called once from its parent,
  renames its slots past the parent's, and emits its arms as stores into the
  call's result slot and a `jmp` back after the call site. No IR changes.
- **Costs:** about 60 lines in `emit-core`.
- **Forbids:** the checked TFn and the emitted code part company. `ck-fn` judges
  two functions and a call, and the emitter writes one function with jumps, a
  control-flow rewrite after the trust point that no typed form records.
  Erasure is a rename today (`lib/typing/erased-nf.chiral:43-44`); this breaks
  that. `X11` on the typed pool still cannot express a multi-leaf splice, and
  the 31 census refusals stay.

### Shape D: copy the continuation into each arm

- **Form:** the commuting conversion with no join, as GHC's older case-of-case
  did and `dup` does by hand.
- **Costs:** code growth per arm per nesting level, 31 instructions on Probe 1;
  Maurer et al. name the duplication as the reason the join exists
  (FD-183 §1, `JOINPLDI17:843`).
- **Forbids:** nothing in the checker; it trades the call for code size
  without bound under nesting.

## 5. The call

- **Chosen:** Shape A, because it is the published direct-style form (FD-183
  §1 to §3), it keeps the checker one pass with the join's types declared at
  the join as every pinned CFG checker does (FD-183 §5), it keeps every block
  terminator-only, and it leaves the six audited SPECs on a tree they already
  describe with two new arms. Shape B buys loops this row does not owe at the
  cost of every walker. Shape C weakens what `ck-fn` vouches for and is refused
  on that ground. Shape D is what the join exists to stop. ⚑ 2026-11-18: the
  primitive chosen here is `E319`'s, with Shape A's check measured unsound
  (`LE52` §2). This row chooses Shape A′: the lowering is where the case's
  continuation is known, as in Kennedy's translation (KENNCPS07:481), and
  Shape E builds every outline to undo it. Shape E stays open to `X22` for the
  outline path with the switch off.
- **Tested against FD-201 at the re-audit.** `X22` alone can reach the same
  emitted code at the 69 sites: each outline has one call site and so one
  return location, which puts it in contification's set (FD-201 §1,
  FLUETCONTIFY:125), and FD-201's own bearing counts these outlines as "for
  them contification is `X18`'s own payoff". So the row is redundant in
  emitted bytes once `X22` runs, and it is kept on three grounds that do not
  rest on bytes. `records/author-calls.md:775` names `X18` among the
  primitive's consumers. The pinned translations bind a case's continuation
  as a join where the case is translated: Kennedy's translation introduces a
  join point continuation for case (KENNCPS07:481), and GHC binds a shared
  continuation as a join point that compiles to a jump (FD-183 §1,
  JOINPLDI17:22); MLton's SSA has the form, a block taking arguments reached
  by a `Goto` (`MLTONSSATREE:122`, `:149`). Neither Kennedy nor GHC
  outlines a case to contify it after. And Shape E pays, per site, the block split,
  the reads, a renumbering and, at 32 sites, parameters turned into reads
  (Shape E's costs), to remove a function the lowering need never have made.
  `:781`'s "one mechanism for one job" does not reach this: `X22` turns a
  called-once function into a continuation, and this row stops the lowering
  making one, two jobs. Requirement 2 grades each alone.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | May TAL trade the tree invariant for join points? `docs/implementation/rd-packed-cert.md`, ratified by the author 2026-08-02 (`:3-5`), rests its checker on terminator-only tree code with no rejoining (`:33-36`) and says tal "deliberately doesn't" grow join points (`:116`) | ⚑ **Ruled 2026-11-18** (`records/author-calls.md:775`): neither option as worded; the level keeps its tree and gains a checked continuation, `E319`, and `E319` owes `X19`'s certificate the entry map (`LE52` question 8). This row owes `X19` nothing. Was NEEDS-AUTHOR | Recommended then: yes, as Shape A, landing after `emitted-speed/X19`. The certificate is unbuilt (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:288`, "designed, zero code") and is now `X19`, rostered 2026-11-08 at the author's direction (`docs/arcs/emitted-speed-arc.md:582`), so the trade lands on a row in flight. The doc names its own revisit path, option C, an entry map per block checked locally (`:112-116`), and Shape A's lexical scope gives that map a home at each `t-join` with no dominance in the checker; landing after `X19`, this element then owes `X19`'s checker that entry map, about 40 lines more than §6 counts. A row in `records/author-calls.md` is owed and this run writes none, by its write scope |
| 2 | Scoping: lexical or a flat label set? | RESOLVED: lexical. ⚑ Now `E319`'s rule (`records/author-calls.md:775`) | FD-183 §1 (GHC's Δ) and §3 (Kennedy's `letcont` locality); the checker already threads its register file down the tree (`lib/lowering/tal/check.chiral:287-340`), so Δ rides the same recursion |
| 3 | Recursive joins? | ⚑ Moved to `E319`, which binds recursive groups (`LE52` question 2); `X20`'s loops consume `E319` directly. This row binds groups of one that never call themselves. Was RESOLVED: excluded | non-recursion is what makes the jump's moves sequential and the body checked once. A loop is `B2` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:271`), which no roster row carries; reported to the orchestrator as a row to open |
| 4 | Where the binding sits | RESOLVED: a `TalTerm`. ⚑ Now `E319`'s (`LE52` question 4) | a terminator owns its blocks in the tree today (`tt-case`, `lib/lowering/tal/ssa.chiral:41`), so every walker already recurses at the terminator |
| 5 | A label's identity | ⚑ Moved to `E319`, the same rule (`LE52` §5 `t-jump`), its spelling `$k<n>` from `E310`'s constructor (`LE52` question 11). Was RESOLVED: an `I64` local to the function, the innermost binding wins | checker and emitter both resolve through the same lexical map; `X11`'s splice then needs no label renaming |
| 6 | The emitter's facts at a join | ⚑ Moved to `E319`: constants empty, parameters resident as at a function entry (`LE52` question 6). Was RESOLVED: constants and residency empty | sound under the hand TAL's register reuse (`lib/lowering/mach/emit-core.chiral:21-23`); a meet over predecessors is residue the SPEC may measure |
| 7 | The `Mach` pieces | ⚑ Moved to `E319`: `jmp` only, the moves being `emit-args-res` and `stp` (`LE52` §5 emit lowering). Was RESOLVED: `mov` and `jmp`, added on both instances | neither exists (`lib/lowering/mach/mach.chiral:31-69`); `E266` adds a field on the same record by its SPEC, so the record is open to it |
| 8 | The stack typing at the join | ⚑ Moved to `E319` (`LE52` §5, the frame). Was RESOLVED: the frame, structurally | `lib/lowering/x64/mach.chiral:1683-1708` releases the call's zone inside the call; STAL's stack type (FD-183 §4) is constant across one function's terminators |
| 9 | The consumer | RESOLVED: the lowering's non-tail `case` lowers to a join behind `E280`'s switch, `outline` kept as the switch's off path | `docs/decisions/decision-primitive-with-consumer.md:89-91`; requirement 2's grade (`docs/arcs/emitted-speed-arc.md:171-175`); `E280` threads the pass set into `lower-defs` (`docs/elements/ledger.md:533`) |
| 10 | `X11`'s 187 multi-leaf sites | ⚑ DEFERRED(`emitted-speed/X22`): `X11` is superseded by `X22` (`records/author-calls.md:781`), and contification makes each callee leaf a jump to an `E319` continuation. Was DEFERRED(`emitted-speed/X11`) | a revisit of `X11` after this mints widens its admission: the caller's continuation becomes a join and each callee leaf a jump, which is Maurer's commute with a join (FD-183 §1) |
| 11 | Where `ck-fn` runs | RESOLVED: unchanged | outside the compiler closure by the PRB-70 ruling (`lib/lowering/compile-back.chiral:239-249`); this row extends `ck-fn`, the census and `tools/test/tal-check.sh`'s fixtures, and the join is checked wherever `ck-fn` runs. ⚑ The `ck-fn` and `tal-check.sh` extension is `E319`'s (`LE52` question 7, DEFERRED(`enforcement/N8`)); this row re-pins the census |
| 12 | Build order against the lowering's specced elements | ⚑ RESOLVED: after `E319`, which orders itself after `LE51`, `E301` and every unbuilt element sharing its files (`LE52` question 11), so after `X19` by that chain; `E263` and `E265` are built. Was: after `E294`, `E263`, `E266`, `E265`, `E267`, `E280`, `E264` and `E83`; after `X19` under question 1's recommendation | §5a below, from the files each SPEC names |
| 13 | The continuation's reads | RESOLVED: the registers the body reads and does not define, each at its type, computed when `tail` closes the continuation | `E319` checks a body under exactly its entry (`LE52` §5, `:306-311`); the binder environment the outline passes (`lower.chiral:375`) misses a temporary defined before the case and read after it (§3 item 7). Measured by Probe 3: 37 of 69 continuations read one, so `LE52` question 10's "declaring the binder environment as reads" would be refused at those 37 and the reads are computed from the body; reads cost no move at a jump (`LE52` §5 emit lowering), so the count moves the declaration and no emitted byte |
| 14 | Order against `X20` and `X22` | RESOLVED: this row first of `E319`'s consumers, then `X20` and `X22`, serial wherever they share `lower.chiral` or `optimize.chiral` | `LE52` §6 names `X18` first (`docs/arcs/parts/lowering-and-emit-LE52.md:409-414`), and this row is the first producer of the forms, so the first to move an emitted byte (`:479-481`). `X20` no longer waits on this row: its loops are `E319`'s recursive groups. `X22` takes the pool's called-once functions and finds no `name$k` with the switch on |
| 15 | Whether this row waits on `lowering-and-emit/LE59` (PRB-221) | RESOLVED: no | the lowering draws every register fresh from `St`'s counter (`ssa-fresh`, `lower.chiral:161`), so no continuation it binds meets a redefinition; PRB-221 broke Shape A's check only, and `E319` does not wait on `LE59` either (`LE52` question 12) |

### 5a. The order

Every element below shares files with this one, so each is serial with it, one
writer per file. `E264`'s SPEC already puts itself last of its five, after
`E263`, `E265`, `E266` and `E280`
(`docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:26-35`),
and `E294`'s puts itself before `E83`
(`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:30`).
This row builds after all of them. ⚑ 2026-11-18: and after `E319`, which
already orders itself after every row below (`LE52` question 11), and after
the five minted since this table was drawn, `E303`, `E309`, `E310`, `E316` and
`E318`, which that question adds. Of the files
listed, this row now writes `lower.chiral`, `passes.chiral` through `E280`'s
switch, and the census's pins; the IR, checker, emitter and `Mach` columns are
`E319`'s reasons, carried here by that chain.

| element | shared with this row | why after |
|---|---|---|
| `E319` (`lowering-and-emit/LE52`) | the forms this row produces | ⚑ the primitive this row consumes (`records/author-calls.md:775`) |
| `E294` | `tt-case` in `ssa.chiral`, `tail-case` and `build-outline` in `lower.chiral`, `check.chiral`, `eval.chiral`, `erase.chiral`, `emit-core.chiral` | it adds `(dn Str)` to `tt-case` and sets it in `build-outline`; the join lowering carries that field into the case it builds |
| `E263` | `ssa.chiral`, `ir.chiral`, `erased-nf.chiral`, `erase`, `reify`, `eval`, `check` (`ck-term`), `emit-core`, `sys-check`, `optimize`, `lower`, `compile-back`, `prog/e259-region-buffer.prog` | both add terminators and arms to the same walkers; the join body checks against `E263`'s list of returns |
| `E266` | `emit-core` (`emit-code`, `tail-call-of`), `mach.chiral`, both `Mach` instances | both add `Mach` fields |
| `E265` | `erase.chiral`, `ir.chiral`, `emit-core`, `x64/mach` | the same erasure and emit walkers |
| `E267` | `lower.chiral` (`emit-call`), `erase`, `eff-lower`, `compile-back` | this row rewrites `expr-case`, `tail` and `St` in the same file |
| `E280` (another session's, unbuilt) | `compile-back`, `optimize`, `emit-core`, `lib/lowering/passes.chiral` | the join lowering sits behind its switch |
| `E264` | `check.chiral`, `lower.chiral`, `compile-back`, `optimize`, `prog/optimizer-census.prog`; its new pass walks `Block` and builds `tt-case` | audited against the tree; landing after it gives its walker the two arms in this row's change instead of reopening its SPEC |
| `E83` | `outline`, which it threads a flag through (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:112`, `:271`) | the join lowering replaces the path its flag rides |
| `E301` (`emitted-speed/X19`, specced, another lane's; `docs/arcs/emitted-speed-arc.md:582`) | `emit-core`'s residency map, which it generalizes (`docs/arcs/emitted-speed-arc.md:582`), and the certificate checker's tree walk (`docs/implementation/rd-packed-cert.md:33-36`) | ⚑ `E319` lands after `E301` and carries the entry map (`LE52` question 8), so this row follows `X19` through `E319`. Was: question 1, the author's wave orders `X19` first, and a join then reaches its checker as option C's entry map |

### 5b. Position sweep

Not applicable. A join transfers control inside one function; it builds,
formats, parses, frees, indexes and crosses nothing ([[banks/attack-position]]).

## 6. The mint packet

⚑ 2026-11-18: this packet minted the join and its consumer as one element, on
the ground that the scoping rule and the lowering's open-join stack constrain
each other. `:775` and `LE52` §6 make the consumers rows of their own that mint
against the primitive (`docs/arcs/parts/lowering-and-emit-LE52.md:409-414`), and
the old catalog and ledger rows' primitive half is `E319`'s rows
(`docs/elements/catalog.md:750`, `docs/elements/ledger.md:572`). The packet
below is the consumer's.

- **Elements:** one, the consumer. It mints against `E319` by
  `docs/decisions/decision-primitive-with-consumer.md:89-91`.
- **Band:** `UNASSIGNED`; the arc holds none, so it mints the next free number
  tree-wide.
- **Catalog row:**
  `| E<NN> | **The lowering's non-tail case bound as a checked continuation, the outline removed**: expr-case's non-tail arm binds an E319 continuation group of one, its one parameter the case's result and its reads the registers the rest of the expression reads and does not define, at their types; each arm's block ends in a jump with its result; tail, tail-branches and tail-default close the continuations opened since their entry. The outline name$k is not produced with E280's switch on and stays its off path | law | Kennedy's join point continuation for case (ICFP 2007); GHC join points (Maurer, Downen, Ariola and Peyton Jones, PLDI 2017); FD-183, FD-201 | PAPER | requirement 7 of the emitted-speed arc: a form every surveyed functional compiler ships reaches the shipping path, read out of the emitted code. Measured 2026-11-08 and 2026-11-18: the lowering emits 69 outlined functions on the compiler, each called with its whole binder environment and the scrutinee, 32 of them past six arguments, and 37 of their continuations read a temporary no binder environment holds; a three-arm probe spends 80 static instructions and a call where a join is about 69 and none; the census's refusals on the compiler are each a TFn calling its own outline, 56 such TFns at HEAD bacbaf98. Consumes E319 (records/author-calls.md:775). Enabler B5 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:274); designed by emitted-speed/X18 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Non-tail case as a checked continuation: lower.chiral's St carrying open continuations; expr-case's non-tail arm opening one, the case's result its parameter, each arm's block ending in t-jump; tail, tail-branches and tail-default closing those opened since their entry into t-cont over a group of one, the reads the registers the body reads and does not define, at their types; behind E280's switch, outline the off path, E294's dn and E83's flag carried into the case it builds. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: Probe 1's out.chiral recompiled with the switch on showing no $k entry and one continuation label with three jumps in the listing, and its exit 250; a non-tail case as a later call argument after a temporary, the temporary among its reads; nested non-tail cases; every suite subject's output equal with the switch off and on; prog/optimizer-census.prog re-pinned with the outline refusal class gone under the switch and no class added; the compiler image's static instruction count with the switch off and on, beside §2's estimate of about 1,411 over the 69 outlines; mutants for the reads cut to the binder environment (ck-fn refuses the temporary fixture), an arm returning where it jumps (an output differs) and a continuation closed at an outer tail (a nested fixture refused or its output differs), each convicted; BUILD RULE to its first agreement at C2 == C3 (docs/definitions/working-discipline.md:36-41) | FD-183, E319, emitted-speed/X18 | SH |`
- **Size:** about 115 lines of `lib/` in `lower.chiral` and the switch's entry,
  and a gate of about 150, an estimate the re-audit re-counts. Basis: the old
  basis's lowering line, the open-continuation stack, the jump mode through
  `tail` and its helpers and `expr-case`'s arm, 90; the reads at the close 20;
  the switch 5. The checker, IR, walker, emitter, `Mach` and `tal-check.sh`
  lines of the old basis are `E319`'s.
- **Related:** [[arcs/emitted-speed-arc]] requirements 7 and 2, `X20`, `X22`;
  [[arcs/lowering-and-emit-arc]] `LE52` (`E319`), `LE59`;
  `docs/arcs/parts/emitted-speed-X11.md` §5 question 4;
  `docs/benchmarks/OPT-CANDIDATES-2026-09.md` `B5`;
  `records/author-calls.md:775`, `:781`; `records/findings.md` FD-183, FD-201.

Every `E#` named here is already minted. The loop follow-on `B2` has its row,
`X20`, which consumes `E319` directly.

## 7. Design audit, 2026-11-18 (after the rescope)

`pipeline-audit` at DESIGN level, at HEAD `bacbaf98`. **Verdict: PASS.** No
FLAG.

- **Citation truth.** `E263`, `E265` and the rest landed between `14d653d2`
  and HEAD, so §2's lines in `ir`, `erased-nf`, `erase`, `reify`, `check`,
  `lower`, `emit-core`, `x64/mach`, `optimize`, `eval` and `X11`'s design had
  moved. Each was re-found at HEAD by its old text and re-cited; `ssa`,
  `mach`, `compile-back`, `eff-lower`, `sys-check`, the census, the
  `OPT-CANDIDATES` rows, `rd-packed-cert.md`, `LE52`'s lines, the catalog and
  ledger rows, `:545-546`, `:775`, `:781` and the pinned quotes (KENNCPS07:481,
  :1598, JOINPLDI17:22, :843, :1429-1432, MLTONSSATREE:122, :149,
  CRANEIR:108-110) hold as cited. `X11`'s rung is now superseded (`:781`) and
  `X19`'s row is `E301`, specced. The 2026-11-08 probe directory is gone, and
  Probe 2's 89 does not reproduce; the figures the mint packet carries now
  come from Probe 3, from the lowering itself.
- **Phantom feature.** Nothing in the delta is built: `lower.chiral` still
  outlines (`:367-376`), and `E319` is `design` (`docs/elements/ledger.md:572`).
- **Shape honesty.** A′ and E are two shapes; E's refusal was "on cost" with
  the cost unstated, and is now tested against FD-201 in §5: `X22` alone
  reaches the same bytes, and the row stands on `:775`, the pinned
  translations and Shape E's per-site work.
- **Decision discipline.** Question 13's count was owed to this audit and is
  measured (Probe 3, 37 of 69). §5's "a separate revisit" pointed at no row
  and is replaced by the test. Question 14's order agrees with `LE52` §6
  (`:409-414`) and with the roster's `X20` cell
  (`docs/arcs/emitted-speed-arc.md:583`).
- **Mint packet.** `UNASSIGNED`, the arc holds no band; one element against
  `E319`; every `E#` named is minted.
- **Position sweep.** Not applicable, as §5b says.

Outside this artifact's write scope, for the session: `LE52` question 10 words
the reads as the binder environment, which Probe 3 refutes at 37 sites;
`LE52`'s `:91` cites this file's Shape A at `:186-195`, which has moved;
`:775`'s plain words and FD-201's bearing quote the 89.
