---
row: lowering-and-emit/LE76
arc: lowering-and-emit
title: the walk's facts carried across an outlined block, so a cell made in a `let`, a guard's comparison, or any fact the walk holds when a non-tail `case` is outlined reaches the block, and the facts of the register the block returns reach its caller
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE76: the walk's facts carried across an outlined block

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `a504811f`, 2026-11-19, by reading alone; nothing was compiled or
run. `git status --short lib/` is empty there. `E346`
(`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md`), `E363`
(`docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md`) and `E368`
(`docs/elements/specs/E368-carriers-element-refinements-carried-into-SPEC.md`) are SPEC
`audited` and unbuilt; `E369`'s SPEC
(`docs/elements/specs/E369-proved-slice-call-enters-check-SPEC.md`) is `audited` since
`b9454fcb`, after this measure, and its citations here are to that text. Their
forms are cited from those files, since none exists under `lib/`. Paths stand under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` keeping line counts.
This run did not use `pack.py --start`, because that write moves the arc's state cell and
the orchestrating session holds the arc file; the six sections were written by hand.

## 1. The obligation

- **The row:** a cell made in a `let` and used inside a non-tail `case` reaches the
  outlined block with no tie, so `E368`'s element facts and `E363`'s capacities are lost
  there (`docs/arcs/lowering-and-emit-arc.md:717`; `E368 SPEC:83-84`, row D6 at `:276`).
- **Widened 2026-11-19 by the orchestrating session**, from `E369`'s SPEC note (2)
  (`E369 SPEC:371-375`): a guard's facts are lost the same way. `expr-case` outlines every
  case outside tail position, the comparison is computed in the parent and the block's
  `tt-case` reads a parameter, so F5 records nothing there (`E369 SPEC:96`, row D10 at
  `:332`). ⚑ *DESIGN audit 2026-11-19: these read `:341-343` and `:306`, lines `E369`'s
  audit moved.* This design takes both, for the reason §3 gives: they are one gap with three
  faces.
- **What must become true.** At each point where the lowering hands control to an outlined
  block, every fact `ck-fn`'s walk holds about a register passed there, that a lowered seat
  can state, reaches the block as a candidate seat (crossing X1); a comparison the walk
  recorded for the outlined case's scrutinee reaches the block's `tt-case` (X2); and every
  fact the walk holds about the register the block returns, at every return, reaches the
  parent's destination (X3). Each such fact is re-proved by `ck-fn` on both sides of the
  call, and a candidate the walk cannot meet is dropped by `E363`'s settle step, never
  refusing a program the kernel accepted (`records/author-calls.md:762`). No emitted byte
  moves.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], as `LE68` and `LE71` do
  (`docs/arcs/parts/lowering-and-emit-LE71.md:40-46`): a `bx-proved` mark on an access
  inside an outlined block is a state claim, and this row makes it name `ck-fn`'s verdict
  where today it demotes. The roster cell reads `4` (`docs/arcs/lowering-and-emit-arc.md:717`);
  its phase serves requirement 1 as every gated row does.
- **Rulings:** `records/author-calls.md:775`, the checked lower level stays a tree and
  `ck-fn` one forward walk; `:762`, nothing refused outright; `:98` (D), a site sheds its
  check only where the language proves the index.

## 2. What the tree holds

### The banks

- [[banks/erasure]] Shard C: "a refinement lowers as its base"
  (`docs/banks/erasure.md:80`). At HEAD every block seat is base for that reason alone.
- [[banks/attack-position]] Shard 6, the index into a table
  (`docs/banks/attack-position.md:131-134`), swept for this lane in `LE68` §5b
  (`docs/arcs/parts/lowering-and-emit-LE68.md:505-533`) and `LE71` §5b
  (`docs/arcs/parts/lowering-and-emit-LE71.md:394-419`).
- No bank names the outlined block or the state at a label the compiler invents. The
  nearest record is [[records/findings]] FD-19 (`records/findings.md:192`): "the boundary
  declaration is a frame per block or a type per definition". Residue R7.

### Where outlining happens, live

| site | what it does | `file:line` |
|---|---|---|
| `expr-case` | a case met by `expr` (any position that is not a tail) evaluates its scrutinee in the parent and calls `outline` for every data case; the result type is `expected`, else `tt-word` | `lib/lowering/upper/lower.chiral:357-365` |
| `tail-case` | a case in tail position stays in the TFn as `tt-case` over branches | `lower.chiral:403-415` |
| `outline` | names the block `(lbl-case ncase name)`, spelled `#(case:<k>:<name>)` (`lib/lowering/label.chiral:18`); its params are `(l-snoc TalTy (map-snd env) sty)`, the whole env's types then the scrutinee's; its result `(cons exty nil)`; the call passes `(l-snoc I64 (map-fst env) src)` with `exty` as annotation; the signature goes into `St`'s `fns` | `lower.chiral:367-377` |
| `build-outline` | seeds a fresh env from the params (`seed-env`, `:212`), runs the arms through `tail-branches` over `(drop-last-env senv)` and cases on `(last-reg senv)`, so the scrutinee is the last parameter; a case in an arm's tail stays in the block, a non-tail case in an arm makes a nested block named from the block's own label | `lower.chiral:378-389` |
| env entries a block receives | kept params at their seeded types (`compile-fn`, `:468-476`); erased params' EN-14 placeholders at `tt-word` (`build-binders`, `:454-466`); a `let`'s value at the type its `er-ok` answers (`:309-313`, `:394-397`), for a call the callee's `ret` (`emit-call`, `:338-346`); an erased `let`'s placeholder at `tt-i64` defined `0` (`:310`, `:395`); an arm's fields at the constructor's field types (`append-binders`, `:208`; `tail-branches`, `:416-427`) | as cited |
| the pool | outlined blocks' signatures are never put in the `CEnv`; the 32 refusals PRB-70 measured were all a TFn calling its own outlined block | `lib/lowering/compile-back.chiral:239-249` |

Counts carried from `docs/elements/catalog.md:751` (`E320`'s row, measured 2026-11-08 and
2026-11-18, not re-measured here): the lowering emits 69 outlined functions on the
compiler, 32 of them past six arguments; 56 TFns call their own outline at `bacbaf98`.

### What the specced elements settle and leave

| element | what it carries across an outline | cite |
|---|---|---|
| `E363` T7 | the env holds base types throughout; T7 gives a block parameter the carried type of an env entry that is one of the TFn's own binders (env index below `total`), re-keyed from kept position to env index, and appends the parent's ghosts after the scrutinee; every other block parameter is base, and the block's declared result is `expected`, base | `E363 SPEC:69`, design `LE68.md:432` |
| `E363` S | the settle step at `lower-pool`'s `nil` arm builds its signature table from the pool's own `tfn` params and rets, outlined blocks included, and only weakens; every verdict monotone in the held facts | `E363 SPEC:79`, `:80` |
| `E363` step 5 | after `E319`, S weakens each `Cont` parameter a `t-jump` failed | `E363 SPEC:284-289` |
| `E368` T7' | T7's re-key walks into a carrier's element; every non-binder block parameter stays base, so a carrier let-bound from a producer crosses untied | `E368 SPEC:83` |
| `E368` gate | `t2_carried.prog` and `t4_guarded_write.prog` verbatim are demoted row D6; the proved rows are their patterns with the cell held by a binder or used straight-line | `E368 SPEC:84`, `:276` |
| `E369` gate | proved rows nest guards as cases in tail position with a `let` binding the length; the same guards in a non-tail case are demoted row D10 | `E369 SPEC:96`, `:332` |
| `E320` | with `E280`'s switch on, a non-tail case binds an `E319` continuation: arms stay in the TFn and jump to it, its parameter the case's result and its reads the registers the rest reads, "at their types"; the outline is the off path. SPEC unwritten, ledger `design` | `docs/elements/catalog.md:751`, `docs/elements/ledger.md:573` |

The two fixtures, read: `t2_carried.prog`'s whole `let t … b` chain is `seal-arr`'s body
and so an argument of `seal-arr exit` (`seal-erase.chiral:92-96`, `:116`, per `E368 SPEC`'s
T12 row), so the case at `tools/test/samples/e259/t2_carried.prog:17` is non-tail and
outlined; `t` and `b` cross as block parameters, `t2-gen` at `:19` is called inside the
block, and the block returns `b` to the exit. `t4_guarded_write.prog:9` outlines
`(case (t4 s 5 t 3) ((unit) t))`: `t` crosses in and is returned out. Each needs X1, and
each needs X3 for the exit's E2t premise (`E368 SPEC:84`).

### The walk's facts, and which a seat can state

| fact the walk holds about `r` | rule | a seat that states it | cite |
|---|---|---|---|
| interval and symbolic facts | F1, F5 branches, F7e, F11, G2 | `tt-rng c` | `LE64.md:423-427`; `LE68.md:441`, `:450` |
| capacity tie `r ~ cap(c)` | C1, C2 | `tt-ix (ix-pos k)`, `ix-const v` | `LE68.md:442-444` |
| element tie | E1t, E2t, E2c, E3t | `tt-rng` in the carrier's element position | `E368 SPEC` §1 |
| length tie `r ~ len(p)` | F2 | `tt-len k`, at a parameter only | `LE64.md:424`; `E346 SPEC:211` |
| comparison record `r := (op, a, b)` | F5 | none | `LE64.md:427` |
| ghost alias `g = r` | G2 | none (`F7k` reads it as `r`) | `LE68.md:441`, `:450` |

`tt-len` is the tree's one walk tie already lifted into a parameter seat
(`E346 SPEC:211`, met at a call against the tie table at `:223`).

### Prior art

- **The label's type as the compiler's state, re-keyed.** DTAL's compiler builds the state
  type at a label from the source annotation: `DTAL:838 "to loop is essentially translated from the type annotation in"` the source, and `DTAL:840 "clude the types of variables not mentioned and then replace"` the variables with their registers (`:841`). Pinned in the
  tree (FD-228, `records/findings.md:6574`).
- **The state at the transfer as the target's type.** The JVM's inferring verifier records
  at a successor's first visit `JVMS4:17811 "values calculated in step 2 are the state of the operand"` stack and locals; the type checker instead reads a declared frame,
  `JVMS4:12247 "The intent is that a stack map frame must appear at"` each block's start.
  FD-19 (`records/findings.md:192`): "the frame is the whole state at the boundary".
- **The label as a precondition.** TAL: `TALTOPLAS:201 "precondition that associates types with"` registers; STAL: `STAL:258 "may be transferred to the code block. Code blocks have no post-condition because control is either"` halted or transferred (FD-183,
  `records/findings.md:5718`). An outlined block returns, so X3 has no TAL precedent; under
  `E320` it becomes the continuation's parameter, a precondition again.
- **Candidates, then refutation.** `HOUDINI:189 "The first step in the algorithm is to generate a finite set of candidate annota-"` tions, `HOUDINI:190 "tions. This set is generated from the program text based on heuristics about what"` might be useful; S's
  rounds are its refutation (FD-228).
- **A Boolean indexed by what it decides.** DML: `DMLPLDI98:153 "For false and true, bool(false) and bool(true) are"` singleton types. The comparison's typing into such a
  Boolean is not pinned (residue R6).
- **Queries this run:** `records/findings.md` for "join point", "label state", "lambda
  lift", "contif", "basic block param" (FD-183, FD-201), "stack map" (FD-19); the pinned
  `DTAL` for "label" and "annotation"; `JVMS4` for "data-flow"; `HOUDINI` for "candidate";
  `DMLPLDI98` and `DMLPOPL99` for "bool(". Nothing found on a refined Boolean that names its comparison's
  operands in a typed assembly.

## 3. The delta

Not missing: the seat forms for intervals, capacities, elements and lengths (`E346`,
`E363`, `E368`); the call and return rules that meet a block's seats like any callee's
(F7, F7c, F7el, F10, F10c, E2c); S's table over the pool's own signatures, blocks
included, and its weakening. A block is already an ordinary callee to every rule.

Missing, three faces of one gap: **nothing writes a block's seats from what the walk knows
at its call.** T7 writes what the parent's signature said about its binders, so:

- **X1**: every register in the env that is not one of the TFn's own binders (a `let`'s
  value, an arm's field, a nested block's parameter) crosses at base, and so does every fact
  the walk derived about a binder after entry (a guard's interval before the case, a length
  tie, a field interval). The row's cell and `E369`'s guard-before-the-case are both here.
- **X2**: a comparison recorded in the parent for the outlined case's own scrutinee has no
  seat at all, so the block's `tt-case` learns nothing (`E369` D10).
- **X3**: the block's result is `expected`, base, so the facts of the returned register die
  at the parent's destination (`t4`, and `t2`'s `b`).

The same three faces reappear at an `E320` continuation's entry (its reads, X1; its
parameter, X3); X2 vanishes there because the arms stay in the TFn. This is why the
widening is one row: the guard's interval (X1), the guard's record (X2) and the let-bound
cell's tie (X1, X3) are each a walk fact meeting a block seat nobody writes from the walk.
A separate guard row would build the same writer twice.

## 4. The shapes

### Shape C: the lowering writes a candidate type per env entry

The DTAL route (`DTAL:838-841`). `lower.chiral`'s env gains a second type per entry, the
candidate: a binder's carried type (T7's), a `let`'s value from the callee's or producer's
carried result with its positions substituted by the call's argument terms (`lc-var ix` to
its env index, `lc-lit-i v` to a constant, anything else dropped), `E368`'s T11 element
re-keyed from register to env index; `outline` writes the candidates as the block's params,
and the result as the candidate every arm's tail term agrees on.

- **Costs:** every env push changes (`seed-env`, `build-binders`, both `lc-let` arms in
  `expr` and `tail`, `append-binders`), a substitution in `emit-call`, a meet over arm
  tails; about 150 lines in the translation.
- **Forbids:** nothing, and reaches little. It carries only what a type already said. Every
  fact the walk derives (F5's guards, F2's length ties, F11's intervals, a field interval
  installed at a branch) stays lost, so X2 and `E369`'s guard rows are untouched. It
  duplicates the walk's knowledge in the untrusted translation.

### Shape S: the settle step writes each block's seats from the walk's state at its call and its returns, plus a comparison seat

Before round 1, S walks each TFn and, at each call to an outlined block, projects the
walk's state onto the call's arguments as the block's candidate params; walks the block
under them; projects the state at each of its returns onto its params as candidate
results, keeping what every return holds; and continues the parent with that result. X2
gets one new seat form, a Boolean parameter tied to a comparison of two other parameters or
constants, seeded at the block's entry as F5's record, met at the call against the
caller's record. The rounds then weaken as `E363` builds them.

- **Costs:** a pre-round pass in `settle.chiral` with a hook on the walk at outlined calls
  and returns, the projection from held facts to seats, the intersection over returns;
  one `TalTy` arm with its well-formedness, entry seed, call meet and kill; about 330 lines.
- **Forbids:** a fact keyed to a register the call does not pass (a temporary) crosses as
  nothing; a block with other than one call site takes no candidate. Every written seat is
  met by `ck-fn` on both sides, so a wrong projection weakens and never forges. The lowering
  is untouched, and T7's type half becomes redundant.

### Shape G: the lowering computes a comparison scrutinee inside the block (X2 only)

When the outlined case's scrutinee is a comparison over variables and literals, `outline`
passes no scrutinee and the block computes the comparison first, so F5 sees it there.

- **Costs:** small in the lowering. **Forbids:** byte identity. Every program with an
  outlined case on a comparison emits differently (one fewer argument, the comparison moved),
  the compiler binary among them, so the BUILD RULE iterates and every corpus row re-pins
  (`E363 SPEC:82`). It answers X2 alone.

### Shape I: check a block in its parent's context

`ck-fn` walks a block under the parent's state at the call, with no seat written.

- **Costs:** no projection. **Forbids:** the per-function check. A block's verdict depends on
  another function's walk, `N8`'s check of the image cannot re-check a block alone, and the
  state stays out of the artifact, against FD-19's route one, where a branch "is checked
  against a declared frame and the checker never computes a target's state"
  (`records/findings.md:196`).

### Shape J: wait for `E320`

With the switch on, X1 and X2 vanish inside the arms by construction. X3 and the reads stay
at base at the continuation entry, and the outline stays the off path. It is a site this
row must cover, never a shape that closes it.

## 5. The call

**Shape S, with the comparison seat.** Reason: it is the only shape that answers all three
faces and both of the orchestrator's examples, and it writes the whole state at the
boundary, FD-19's route one, from the instrument that already computes it. Shape C covers
X1 for typed facts alone, Shape G X2 alone at the cost of byte identity, Shape I gives up
the per-function check `:775` keeps. The comparison seat follows the tree's precedent:
`tt-len` is F2's tie lifted to a parameter seat (`E346 SPEC:211`, `:223`), and this is F5's
record lifted the same way (`LE64.md:427`).

### 5a. The design, specified

Every name `tck-`-prefixed in `check.chiral`; K in `lib/lowering/settle.chiral`, which
`E363` step 3 creates.

**The comparison seat** (trusted, in the walk):

| rule | |
|---|---|
| Q1 | `TalTy` gains `(tt-cmp (op Str) (a CRef) (b CRef))`, `CRef := (cr-pos (k I64)) \| (cr-const (v I64))`, `op` one of F5's comparisons |
| Q2 | `tck-sig-wf`: `tt-cmp` only at a parameter, never a result or field; each `cr-pos k` in range, other than its own position, at a parameter of base `tt-i64` (or `tt-rng`); `tal-ty=?` answers false for it; `tal-sub?` meets `tt-cmp` to the Boolean base (forgetting) and the base to `tt-cmp` never |
| Q3 | at entry, a parameter `p` at `tt-cmp op a b` gives F5's record `p := (op, a', b')`, `a'` the entry register of position `k` or a constant register pinned `[v, v]`; the register file holds `p` at the Boolean base, as `seed-params` holds a refined carrier at its base (`E368 SPEC:85`), so the block's `tt-case p` type-checks as today and F5 fires there unchanged |
| Q4 | F7q: an `i-call` argument at a `tt-cmp` seat is met only where the argument register holds F5's record with the same `op` and operands that are the call's arguments at the seat's positions (or constants pinned to the seat's values); no record fails the seat |
| Q5 | F8 already kills a record naming a redefined register (`LE64.md:430`); no new kill |
| Q6 | `erase`: `i-const`'s exhaustive arm answers `xi-err` for `tt-cmp` (no constant has it); the kept count over params other than `tt-ghost` counts `tt-cmp`, so `nparams` is unchanged |

**K, the candidate step** (untrusted, in S, before `E368`'s read-only inference and before
round 1):

| rule | |
|---|---|
| K1 | an outlined block is a pool TFn whose name is `lbl-kind? "case"` with exactly one `i-call` naming it across the pool; any other count leaves its seats as the lowering wrote them. Zero is reachable: `fold`, on the shipping path before S (`compile-back.chiral:250-254`, `:275`), dispatches a `tt-case` whose scrutinee is a known constructor and drops the other branches (`optimize.chiral:130-142`), an outlined call among them, and the uncalled block stays in the pool; the census names it uncalled. Two or more is unreachable on the shipping path, a census defect: `outline` writes the one `i-call` to its label (`lower.chiral:375`), `ncase` threads through `St` so a label is fresh in its TFn (`:376`), `lbl-case` is injective with the name last (`lib/lowering/label.chiral:1-4`, `:18`), and no other site names a `case` label (grep, 2026-11-19); `specialize`'s clone (`optimize.chiral:259-275`), off the shipping path (`compile-back.chiral:229-237`), is the one route to a second site. No `TalTerm` jumps (`ssa.chiral:41`) until `E319`, whose continuations K7 takes. ⚑ *DESIGN audit 2026-11-19: this read "unreachable by construction" for every other count* |
| K2 | K walks each top-level TFn under its carried seats with `tck-fn-acc`'s rules and a hook at every `i-call` to an outlined block; at the hook it writes the block's params from the held facts by the table in §2 (`tt-rng`, `tt-ix`, element, `tt-len`, `tt-cmp`), each key re-keyed from a parent register to the position of the argument that passes it, a constant or a register pinned `[v, v]` to a constant, a parent ghost to the block's ghost of the same order, a ghost under an alias `g = r` to `r`'s position where `r` is passed; an atom whose key reaches none of these is dropped. A register's own facts are written at **every** position that passes it: the env holds one register at several positions where a `let` binds a variable (`lower.chiral:290`, `:313`, `:398`) and where the case is on a variable, passed again as the scrutinee (`:361`, `:375`), and an element seat written at one of them with base at another fails `E368`'s invariant `Buf` edge (F7el) and drops the parent's tie. A key naming such a register re-keys to any one of its positions, which hold the same value ⚑ *DESIGN audit 2026-11-19: the every-position clause added* |
| K3 | K then walks the block under those params, recursively for its own blocks, and at each `t-ret` projects the returned register's facts onto the block's params (a position read as its entry register, F10e and F10c's reading); the block's candidate result keeps an interval's hull, a symbolic or element atom only if every return holds it, a `tt-ix` only if every return names the same reference; never `tt-cmp` or `tt-len` |
| K4 | the parent's walk continues past the call with C2, F7e and E2c reading the block's candidate result, so a cell returned by a block is tied in the parent as a cell returned by any callee is (`E368`'s E2c) |
| K5 | K is one pass over a finite tree of blocks (each has one call site and no block calls its ancestor), so it ends; the rounds start from its output and only weaken, so `E363`'s maximality argument (`E363 SPEC:80`) holds with each verdict Q2 to Q4 monotone: F7q fails sooner with fewer records and none reads an absence |
| K6 | T7's type half and `E368`'s T7' are subsumed: a binder's carried facts are held at every outlined call (SSA, never redefined), so K's projection contains what T7 wrote. This element's build retires that half and keeps T7's ghost half, the block's ghost seats and the ghost arguments its call passes, which K's re-key needs |
| K7 | after `E320` builds, K applies at each `t-cont` entry: its reads take the projection at the binding point, its parameter the intersection over every `t-jump` to it as K3 takes it over returns; `E363` step 5 weakens them |
| K8 | T9 still bases every seat of a block `N8` leaves unchecked, after K |

**Decisions:**

| # | question | disposition |
|---|---|---|
| 1 | Lowering or settle step writes the seats | RESOLVED, the settle step: FD-19's route one puts the whole state in the declaration, and only the walk holds the whole state (§4 Shape C's reach) |
| 2 | One row or a separate guard row | RESOLVED, one: X1 and X2 are the guard's two faces and X1, X3 the cell's; one writer serves all (§3) |
| 3 | X2 by a seat or by moving the comparison | RESOLVED, the seat: it moves no byte, as `E363` and `E368` move none (`E363 SPEC:82`, `E368 SPEC` §1), and lifts F5's record as `tt-len` lifts F2's tie |
| 4 | A fact keyed to an unpassed temporary | RESOLVED, dropped and named in the census: passing it would move bytes, or under a ghost copy would add a lowering seat for a fact the walk alone holds; the fixture pattern binds the value with a `let`, as `E369`'s rows do (`E369 SPEC:96`) |
| 5 | The continuation entry | DEFERRED to `E320`'s SPEC, K7 the rule it takes (residue R5) |
| 6 | Retire T7's type half | RESOLVED, at this element's build (K6); `E363` and `E368` build T7 and T7' first because their own outlined rows need them until K lands (`E363 SPEC:344` row I2); residue R2 |
| 7 | A refined Boolean result (a callee returning a comparison) | RESOLVED, refused: Q2 holds `tt-cmp` at a parameter alone, as `tck-sig-wf` holds `tt-len`, "no `tt-len` result" (`E346 SPEC:211-212`); a result form would need F10's analogue and no fixture asks it ⚑ *DESIGN audit 2026-11-19: this read DEFERRED with no home* |

No question needs the author.

### 5b. Position sweep

The facts carried feed an index into a table: [[banks/attack-position]] Shard 6
(`docs/banks/attack-position.md:131-134`), with `LE68` §5b
(`docs/arcs/parts/lowering-and-emit-LE68.md:512-533`) and `LE71` §5b
(`docs/arcs/parts/lowering-and-emit-LE71.md:403-416`). Only the classes this element moves
are answered; every other is cited to those rows unchanged.

| class | CWE (`CVCWECSV`) | today at `file:line` | held by |
|---|---|---|---|
| a fact a callee assumes that some caller never proved | 345 (`:303`), 20 (`:12`) | every block seat base (`lower.chiral:367-377`) | type: every K-written seat is met at the block's one call by F7, F7c, F7el, F7q; S drops what fails; `ck-fn` re-checks the settled image |
| an unsound range transfer, a fact re-keyed to the wrong parameter | 190 (`:165`) | none | type: a wrong key fails the call's meet and weakens; gate: the re-key mutant moves the census and demotes a proved row |
| a result fact one path never established | 345 (`:303`) | block result base (`:357-360`) | type: F10 and F10c at every `t-ret` of the block; K3 keeps only what every return holds |
| a comparison fact applied to the wrong branch or operands | 129 (`:112`), 193 (`:168`) | F5 records nothing in a block (`E369 SPEC:96`) | type: Q4 matches `op` and operand order; Q3 gives the record, and F5's branch rule is unchanged |
| a fact outliving its register | 367 (`:322`) | none | type: F8 kills a record or tie naming a redefined register before the call's meet (Q5). A seat states the argument at the call alone, and the block's walk then applies to the block's own writes the rules the parent's would apply inline: a length tie stays inside the allocation across a later shrinking write (`LE64.md:382`), a `Buf` element seat is invariant and W-el meets every write through it (`E368 SPEC:53-56`), a capacity no write moves (`LE68.md:525`). A write through the cell's second position meets the same seat (K2's every-position clause) ⚑ *DESIGN audit 2026-11-19: the memory half added* |
| an element fact broken through an alias | 843 (`:678`) | `LE71` §5b | type: a block returning its parameter is E2c's case (`E368` §1); K4 |
| a ghost read by emitted code | 457 (`:392`), 665 (`:566`) | `LE68` §5b | construction: K writes types only; `erase` drops ghost seats as `E363` builds it |

**For [[bug-classes]]:** no class the register lacks; the re-key error is `:165`'s range
transfer.

## 6. The mint packet

- **Elements:** one. The candidate writer and the comparison seat constrain each other: the
  seat has no writer but K, and K without the seat leaves X2, the face `E369` named.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **The walk's facts carried across an outlined block**: E363's settle step, before its first round, walks each TFn and at each call to an outlined #(case:k:name) block writes the block's parameters from the facts the walk holds about each argument (interval, capacity, element, length, and a scrutinee's comparison as the new tt-cmp seat), re-keyed to the block's positions, walks the block under them and writes its result as what every return holds; ck-fn meets every written seat at the call and the returns, seeds a tt-cmp parameter as F5's comparison record so a guard outlined in a non-tail case gives its branches their facts, and the rounds weaken what fails; T7's type half retired; the same writer at E320's continuation entry once built; no emitted byte moves | law | DTAL's label state built from the source annotation and re-keyed to registers (DTAL); the JVM's frame at a block, inferred and declared (JVMS4); Houdini's candidates (HOUDINI); FD-19, FD-183, FD-228 | PAPER | records/author-calls.md:98's shed half inside an outlined block: a cell made in a let, a guard's facts and a returned cell keep what ck-fn proved on both sides of the outline; E368's D6 and E369's D10 become proved rows | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Facts across an outline: K in settle.chiral (outlined blocks by label and single site, the projection of held facts to seats at the call, the block walked under them, the result as the intersection over returns, the parent continued from it); tt-cmp and CRef in ssa.chiral; tck-sig-wf, the entry seed and F7q in check.chiral; erase's tt-cmp arm; T7's type half removed from lower.chiral; a census of written, weakened and unprojectable seats per block | lowering-and-emit/LE76, records/author-calls.md:98, :762, :775 | SH |`
- **The gate**, rows added to `E363`'s Phase 164 (`tools/test/carried-refine.sh`,
  `prog/gate-carried-refine.chiral`), or a phase of its own numbered at SPEC; every
  judgment native, every row a run mutant:
  - **Proved rows** (settled `bx-proved`, `ck-fn` admits, run exits as pinned):
    `t2_carried.prog` verbatim, `t2-gen`'s access (Phase 61 T2's exit unchanged; `E368`'s D6
    promoted); `t4_guarded_write.prog` verbatim, the guarded write and the `Arr` read after
    its seal; `E369`'s P1 guards in a non-tail case, rewritten to the check-free entry (D10
    promoted; needs `E369` built); a guard in tail position whose true branch holds a
    non-tail case indexing by the guarded index; a let-bound `I64` from a callee with a
    refined result used as an index in a block; a length bound by `let` from `blen` crossing
    as `tt-len`; a cell made in the parent and read two blocks deep; a cell whose capacity is
    a kept parameter (`ix-pos`) crossing; a producer's cell bound again by `(let (u t) …)`
    and written through `u` inside the block, so its register crosses at two positions (K2's
    every-position clause).
  - **Demoted rows** (settled `bx-open`, the census naming the cause): a capacity that is a
    temporary (`(+ k 1)` unbound) crossing, "unprojectable key"; a block whose two arms
    return cells of different capacities, then an access through the result; a comparison
    with a temporary operand in a non-tail case; an outlined case under a `tt-case` on a
    known constructor whose branch `fold` drops, the block uncalled (K1, census "uncalled").
  - **Refuse rows**, hand-built TFns through `ck-fn`, each naming its rule: a block
    parameter claiming a capacity the argument's tie does not name (F7c); a `tt-cmp` seat
    met by an argument with no record (F7q); by a record with its operands swapped, and with
    another `op` (F7q); a record whose operand is redefined before the call (F8, then F7q);
    `tt-cmp` at a result and naming its own position (Q2); a block result claiming a fact one
    return lacks (F10).
  - **Mutants:** K's re-key off by one (the census moves, `t2`'s row demotes); K taking the
    first return in place of the intersection (the census moves on the two-arm row); K
    skipped (every proved row demotes); Q3's seed dropped (the guard rows demote); F7q
    accepting with no record, and ignoring operand order (the refuse rows pass); Q2 allowing a
    result `tt-cmp` (its refuse row passes); the kept count skipping `tt-cmp` (the image row
    below moves); K writing a register's facts at its first position alone (the two-position
    row demotes).
  - **Image rows:** every corpus ELF of `tools/test/samples/e39/corpus.tsv` byte-identical,
    re-pinning only rows whose blob holds a touched module; the self-compile at its first
    agreement with no emitted byte moved.
- **Size:** about 330 lines in the closure: K 230 (the hook 40, the projection 110, the
  intersection over returns 40, the site count and recursion 40); the comparison seat 70
  (`tck-sig-wf` 15, entry seed 15, F7q 25, `tal-sub?` and `tal-ty=?` 10, `erase` 5);
  `ssa.chiral` 2; T7's type half removed, about minus 30 in `lower.chiral`; the census 30
  outside the closure; fixtures about 250; K7 at `E320`'s entry about 40 more. Basis:
  `E363`'s step-3 sizes for S's weakening (140) and `outline`'s T7 (50) (`E363 SPEC:263-266`)
  and `E368`'s T7' (20).
- **Files:** `lib/lowering/settle.chiral`, `lib/lowering/tal/check.chiral`,
  `lib/lowering/tal/ssa.chiral`, `lib/lowering/tal/erase.chiral`,
  `lib/lowering/upper/lower.chiral`, `prog/settle-census.chiral`, the phase's fixtures.
- **Blocking condition:** for the mint, none beyond the row's (`E363` and `E368` specced,
  met). For the build: `E363` steps 1 to 3 (S and the walk, so `enforcement/N8`), `E368`
  for the element seats, `E369` for the D10 row, `E320` for K7.

## Residue for the orchestrating session

- **R1.** The roster cell at `docs/arcs/lowering-and-emit-arc.md:717` moves `open` to
  `designed`; its title can name the widening (guard facts, the returned cell).
- **R2.** A note on `E363`'s and `E368`'s SPECs (or a `revisit` at this element's mint):
  T7's type half and T7' are retired by this element's build, their outlined-block rows
  re-homed to its gate; T7's ghost half stays.
- **R3.** A possible hole in `E363`'s T6, for a `revisit` of `E363`: an erased `let`'s
  placeholder is a `tt-i64` register defined `0` (`lower.chiral:310`, `:395`), while T6
  writes `(i-gcopy g r)` for any env entry at `tt-i64` (`E363 SPEC:70`) and G2 refuses only
  a `tt-word` source. A ghost argument naming an erased `let` would take a copy pinned
  `[0, 0]` standing for the binder's real value, and F7e would substitute it into a callee's
  symbolic result. Unverified by a run; LE-24 counted no kept variable at a ghost seat, and
  did not name erased `let`s. This element widens the reach and not the kind: K re-keys
  the alias `g = r` to the placeholder's position, which every outlined call passes, and
  writes `[0, 0]` there, the value the register holds, met at the call by F7 and F7k; inside
  the block T6's copy of that parameter is pinned `[0, 0]` as the parent's is, where today
  it pins nothing. Every fact K writes is one the parent's walk holds about a register, so
  K forges nothing past what T6 and G2 already admit in the parent; whether a pinned copy
  of a placeholder misnames the binder, against G2's "true of the upper index it names"
  (`LE68.md:441`), is the `revisit`'s, and its answer applies to blocks unchanged.
  ⚑ *DESIGN audit 2026-11-19: the interaction with K added.*
- **R4.** `E368`'s D6 and `E369`'s D10 become proved rows at this element's build; both
  gates' text owes the pointer then.
- **R5.** `E320`'s SPEC, when written, takes K7 at the continuation entry, beside `E363`
  step 5's weakening there.
- **R6.** Research: DML's typing of a comparison into an indexed Boolean (`bool(m < n)`),
  and any typed assembly with a Boolean register tied to its comparison, pinned with an `FD`
  row; the precedent for Q1. ⚑ *2026-11-19: done, [[records/findings]] FD-235: DML types `<` as `bool(m<n)` and Liquid Types refines a comparison's Boolean, each adding the fact to the branch; no typed assembly has the Boolean, and DTAL carries a fact across a jump only through the target's declared state.*
- **R7.** No bank names the state at an invented boundary; [[banks/erasure]] Shard C
  could carry a line pointing at this row and FD-19.
