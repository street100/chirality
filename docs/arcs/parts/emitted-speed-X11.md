---
row: emitted-speed/X11
arc: emitted-speed
title: the called-once slice: a function whose call sites number exactly one, inlined there with no size budget consulted, which is the rule seven of the eight inliners `records/findings.md` `FD-51` §2 surveys fire unconditionally, rustc's MIR inliner being the one without it. It needs a count the tree does not compute: `uses-instr` accumulates a list of live registers and `droppable?` asks `(not (imem dst used))` (`lib/lowering/upper/optimize.chiral:144,167`), so `dead`'s fixpoint answers "used at all" and never "used once". Termination comes from `FD-51` §3's cheapest mechanism, an ancestor check on the inline stack; the budget bounds only the size of the result. ⚑ **Blocked on `X4` for requirement 2's grade, and on nothing in `representation` or `boundary`.** It reaches none of requirement 1, which this cell named until 2026-11-07: `qround` has eight call sites, and `dround`'s `St`, inlined into `rounds`, still crosses `rounds`'s self tail call (`docs/arcs/parts/emitted-speed-X3.md:447-456`)
kind: law
origin: new
req: 2, 7
status: draft
updated: 2026-11-07
---

# emitted-speed/X11: called-once inlining on the typed pool, spliced into one leaf and the callee deleted

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict in one paragraph.** A real delta, one element. The pass runs on the
typed pool after `prune-fix`, after `X10`'s specializer and before `E264`, and
counts `i-call`s per pool function. A function with one call site, outside
itself and other than the entry, is spliced into that site when the site is a tail
call or the callee's body has one return leaf, and is then deleted. Beta is a
register renaming, which is `X12`'s D2 below SSA. A non-tail site whose
callee returns from two leaves or more is refused, because the tree-shaped
`Block` gives the caller's continuation one place to go and taking them copies
it per leaf. Measured on the HEAD binary:
an inline written above the peel in `X12`'s `let` form keeps four of the five
step boundaries of K2's probe, since the lowering outlines each `let` of a
`case` into a `name$k` call; the spliced form keeps none. The compiler holds
435 called-once functions by a source census, 248 of which the rule takes.
No NEEDS-AUTHOR.

## 1. The obligation

- **The row:** a pool function with exactly one call site is inlined at that
  site with no size budget consulted, its offline copy goes, and the compiler
  still reproduces itself. The count is the one `X12` handed over: call sites of
  a top-level def, which no quantity declares
  (`lib/typing/kernel.chiral:1017-1021`).
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code" (`docs/arcs/emitted-speed-arc.md:303-305`), both halves: the
  pass is a seven-of-eight surveyed rule (`records/findings.md:1171`), and its
  second half is the five-step probe re-disassembled (`:309`). Requirement 2,
  "Every transformation this arc adds is graded alone before it ships"
  (`:261`), through `X4`.
- **Goal:** [[goals/emitted-speed]] condition 1, which requirement 7 measures
  toward and cannot grade (`docs/arcs/emitted-speed-arc.md:313-320`).
- **Rulings it sits under.** Inlining is in phase 1, ruled 2026-10-03 option
  (a), recorded in the arc at `docs/arcs/emitted-speed-arc.md:573`. Whether that
  ruling adopted the policy written beside it is open at
  `records/author-calls.md:760`, and this row reads the same under either
  option, since a global carries no quantity to decide with
  (`lib/typing/kernel.chiral:1017-1021`). Every rewrite is value-checked one at
  a time in the checker's process, outside the compiler, and a failed rewrite
  refuses the compile (`records/author-calls.md:558`).
- **Out of this row:** `X12` §7's R1, inlining a callee with several call sites
  under `enforcement/N30`'s grade, which the arc now holds as `emitted-speed/X15`
  (`docs/arcs/emitted-speed-arc.md:577`). §5 question 9 says how this structure
  carries it.

## 2. What the tree holds

Measured 2026-11-07 at `19cc8ba8`. Code read with `git show HEAD:`; no file
under `lib/` or `bin/` moved from `bccf21b8`, where `X12` was audited, to
`33cba19e`, where HEAD stood when this was written.
Probes ran on `bin/chirality-bin` from HEAD, sha256 prefix
`17a6769dc042e467f5fc6345`, under a `git archive` copy of `lib/`, `prog/` and
`bin/` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x11/`,
one compile at a time.

- **Bank:** none names inlining. [[banks/INDEX]] lists none, and the arc's two
  banks hold representation and space ([[banks/erasure]], [[banks/memory]]).
  [[banks/erasure]] shards A and G apply the one quantity an inline reads, `q=0`,
  at the peel, which `X12` closed on (`docs/banks/erasure.md:78`, `:84`). The
  concept is one pass over one IR with one count, so this run builds no bank:
  §2 is its whole census.

### The seams a pass can sit at

| what exists | where | rung | reached by |
|---|---|---|---|
| the front's whole-`Sig` rewrites on kernel `Term`s: `specialize-singletons`, which already counts a construction across every global body (`count-inline`), then `closconv-sig` | `lib/lowering/upper/specialize-singleton.chiral:45`, `:229`; `front-load` and `front-round` at `lib/lowering/compile-front.chiral:262-271` | IMPLEMENTED | every compile; neither is re-checked by the kernel after it runs |
| the peel, `Term` to `NCore`: de Bruijn, `q=0` arguments dropped at a global head, `t-let`'s quantity kept as a code | `lib/lowering/compile-front.chiral:146-173` | IMPLEMENTED | `bridge-sig` |
| the lowering's rule for a `case` in value position: "a non-tail `case` is OUTLINED into a synthesized fn `name$k` whose params are the enclosing live registers plus the scrutinee" | `lib/lowering/upper/lower.chiral:111`; `expr-case` `:351`, `outline` `:361-370` | IMPLEMENTED | every non-tail case, one arm or many |
| a bare global reference lowers as a zero-argument `i-call` | `lib/lowering/upper/lower.chiral:292-296` | IMPLEMENTED | every top-level constant read |
| the typed IR: a `Block` is instructions and one terminator, `t-ret` or `tt-case`, so branches never rejoin | `lib/lowering/tal/ssa.chiral:40-41`; `i-call` `:30`; `TFn` `:43` | IMPLEMENTED | lowering, `ck-fn`, `tal-eval` |
| a tail call is an `i-call` whose `dst` the next `t-ret` returns | `tail-call-of`, `lib/lowering/mach/emit-core.chiral:434-441` | IMPLEMENTED | emit |
| `opt-tfns`: `fold` per def, over that def's own TFns, inside `lower-pool` | `lib/lowering/compile-back.chiral:251-254`, called at `:275` | IMPLEMENTED | both back entries |
| the pool after `prune-fix`, at `lower-defs` and `back-program-x`; `block-calls` lists a block's call names | `:278-281`, `:427-440`; `block-calls` `:162`; `prune-fix` `:218` | IMPLEMENTED | `X10` and `E264` both place themselves here (`docs/arcs/parts/emitted-speed-X10.md` §5 questions 7 and 8, `docs/arcs/parts/emitted-speed-X3.md` §5) |
| register renaming over a whole block, built for `specialize-raw` | `rmap-block` `lib/lowering/upper/optimize.chiral:223`; `specialize-raw` `:255` | built, unadopted | nothing |
| a reachability prune | absent: `prune-fix` drops a function only when a callee it names is missing; `lowering-and-emit/LE30` is the open row for it (`docs/arcs/lowering-and-emit-arc.md:307`) | absent | none |
| the per-rewrite value check: `tal-eval` on a rewrite's input and output, and its cell already reads that an inlining step owes its residual equal to the `let` it replaces | `enforcement/N23`, `docs/arcs/enforcement-arc.md:577`; the in-compile half `N43` `:597` | designed | none yet |
| a control-flow graph with labels and joins | `B5`, absent, condition 3's enabler (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`) | absent | none |

### Probe 1: K2's five-step shape, three ways

K2's probe rebuilt (`docs/arcs/parts/crypto-primitives-K2.md:119-135`): a
five-field `I64` record `L`, five step defs at `(-> (1 s L) L)`, each casing the
state once and rebuilding it once as E205 writes its steps
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:174`), a round
`(iota (chi (pi (rho (theta s)))))`, and a tail-recursive loop of 10,000,000
rounds. Sources `p/sep.chiral`, `p/inl.chiral`, `p/flt.chiral` under the
scratchpad above; disassembled flat as K2 did.

| subject | form | round body | static instrs | heap | min of 11, median |
|---|---|---|---|---|---|
| `sep` | as written | 4 `call`s to steps, tail `jmp` to the fifth | 10,520 | 2,400,000,048 B | 791 ms, 822 ms |
| `inl` | each step beta-reduced by hand to a `let` at the callee's quantity 1, innermost first: `X12`'s D2 above the peel | 4 `call`s to outlined `s-round$k`, one per `let` of a `case`, plus 1 allocator call | 10,527 | 2,400,000,048 B | 793 ms, 828 ms |
| `flt` | the same, each `let` placed inside the preceding one-arm `case`, which is what a splice into the one leaf yields | one function of 320 instructions, 5 `call`s, all to the runtime routine at `0x40da43` that every cell site calls (135 sites in the image) | 10,468 | 2,400,000,048 B | 760 ms, 809 ms |

All three print `sink=1591270390`. A second series of seven runs read
947, 997 and 959 ms minimum for `sep`, `inl` and `flt`, so the wall-clock
difference is inside the spread. What the probe settles:

- The `let` form above the peel re-outlines. `inl` removes the one tail boundary
  and replaces four step calls with four `$k` calls that carry the whole live
  environment, seven instructions more than `sep`.
- The one-leaf splice removes all five boundaries: 52 static instructions, about
  ten per boundary (`sep` against `flt`).
- No inline moves an allocated byte. Each step still builds its 48 B cell, five
  a round. Taking the cell is `E264`'s scalar replacement, which needs the
  construction and the case in one TFn (`docs/arcs/parts/emitted-speed-X3.md:208-212`);
  `flt` is that shape and `inl` is not.

### Probe 2: what a dead def costs

`p/inldead.chiral` is `inl` with the five step defs left in the source and
uncalled: 361 instructions more and 61,816 B against 57,720 B. A called-once
callee left behind is emitted, which `X3` found as well
(`docs/arcs/parts/emitted-speed-X3.md:213-215`). The pass deletes it.

### Probe 3: the compiler's call graph, by two instruments

**Source census** (`count.py`, `shape.py` in the scratchpad) over the flat blob
`chirality_blob_file` builds for `prog/compiler.prog` (20,575 lines): every
top-level `def`, references resolved under `lam`, `let` and `case` binders,
reachability from `compile-main`.

| count | value |
|---|---|
| defs; reachable from `compile-main` | 1,809; 1,617 |
| reachable functions with exactly one call site, outside themselves, and no reference as a value | **435** |
| distinct callers receiving one | 268 |
| reachable functions passed as a value | 36 |
| top-level constants read at exactly one site (each read is a zero-argument `i-call`, `lower.chiral:292-296`) | 190 |

The 435 by the site and the callee's return leaves (leaves counted through
`let` bodies and every `case` arm):

| site | callee leaves | count | under the splice |
|---|---|---|---|
| tail | any | 108 | taken: the callee's body replaces `i-call; t-ret` and returns from its own leaves |
| non-tail | one | 140 | taken: the caller's continuation goes into the one leaf |
| non-tail | two or more | 187 | refused: the continuation would be copied per leaf, or outlined, which is a call again |

**Binary census** (`bincount.py`) over `bin/chirality-bin` itself, the
compiled compiler, entries found by `push rbp; mov rbp,rsp`: 1,961 entries,
18,033 `call`s and 1,582 `jmp`s to an entry, no entry address taken. 734
entries have exactly one site, 596 by `call` and 138 by tail `jmp`; 111 have
none. The binary count includes the lowering's `$k` outlines and the runtime
routines, so it bounds the source count from above. The compiler's source holds
70 non-tail `case`s against 2,996 in tail position, which is why its `$k`
outlines are few.

**What it saves.** At about ten instructions a boundary (probe 1), the 248
taken sites are about 2,500 instructions of the binary's 309,455 disassembled
lines. The dynamic gain on the compiler needs a build with the pass and `X4`'s
switch, which this light run takes no part in; it is the SPEC's measurement.

### Probe 4: the Keccak step mappings

`lib/crypto/keccak-p.chiral` holds the constants alone at HEAD (61 lines; E205
steps 2 to 4 unbuilt). In the probe closure, seven of nine reachable defs have
one call site: the five steps, `s-round` and `sum5`. Four steps sit at non-tail
one-leaf sites and `iota` at a tail site, so the rule takes all five. E205's
`round` has the same shape, each step taking the state at quantity 1 and casing
it once (`E205-keccak-p-1600-nr-five-SPEC.md:174`, `:200`). A gate fixture that
calls each step directly gives each a second site, so the count is per compiled
program.

### Prior art

`records/findings.md` `FD-51`, no pin added. Seven of eight surveyed inliners
fire on a single use with no budget (`:1171`). GCC's stage reads "Functions
called once and not exported from the unit are inlined" (`:1179`) and LLVM's
discount applies to a sole call with internal linkage (`:1176`). This tree
compiles one closed blob with one entry, so every def but the entry meets the
linkage condition. Termination in the survey comes from an ancestor check or a
structural refusal (`:1185`). Specialization and inlining "compose in one
direction, specialise then inline" (`:1227`), which orders `X10` before this
pass. `FD-55` states the inline's obligation as the residual equal to the
`let` it replaces (`:1493`). The 187 refused sites are what the tree's own list
names `B5` for (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`). **Research
owed: none for this call.**

## 3. The delta

Subtract §2 from §1.

1. **A pool-wide call count.** `block-calls` lists one block's call names
   (`compile-back.chiral:162`) and nothing totals them over the pool.
   `opt-tfns` sees one def at a time (`:251-254`), so the count runs on the pool.
2. **The splice.** Nothing places a callee's body at a call site. Two cases: a
   tail site, where the body replaces `i-call d f xs; t-ret d`; a non-tail site
   with a one-leaf callee, where the caller's instructions after the call and
   its terminator go into that leaf. Registers rename with `rmap-block`
   (`optimize.chiral:223`): the callee's parameters to the argument registers,
   its other registers past the caller's `nregs`, and the caller's `dst` to the
   leaf's returned register. The IR has no move form
   (`OPT-CANDIDATES-2026-09.md:111`), so the renaming carries the value.
3. **The deletion.** A spliced callee has no site left and is emitted anyway
   (probe 2). The pass drops its `(TFn, NFn)` pair.
4. **The refusal, stated.** A non-tail site whose callee has two leaves or more
   stays a call (187 in the compiler).
5. **Re-erasure** of each rewritten TFn through `filter-erasable`, as `X10`
   does (`docs/arcs/parts/emitted-speed-X10.md` §5 question 7).
6. **The wiring** at both back entries, after `X10`, before `E264`, behind
   `X4`'s switch.
7. **The census and the gate.** `prog/optimizer-census.prog` runs `ck-fn` over
   the TFns the pass rewrote, and the gate reads the five-step probe.

Termination needs no ancestor check under this rule. Each inline deletes its
callee, so the pool shrinks by one per inline and a deleted callee is never met
again. A recursive function has a site inside itself and is never a candidate,
and a cycle of single sites is unreachable from the entry and stops at the
first self-call it makes. The cell's ancestor check returns with R1 (§5
question 9).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: above the peel, a `Sig` to `Sig` pass on kernel `Term`s
- **Form:** beside `specialize-singletons` in `front-load`, or after
  `closconv-sig` in `front-round` (`compile-front.chiral:262-271`). Count
  `t-global` heads over every global body, `count-inline`'s walk
  (`specialize-singleton.chiral:45`). Beta to a `t-let` per kept argument at the
  callee's declared quantity, `X12`'s D2 literally; `q=0` type arguments
  substituted. The kernel can re-check each rewritten def.
- **Costs:** probe 1's `inl` is this form, and the lowering re-outlines each
  `let` of a `case`: four of five boundaries survive. Reaching `flt` needs a
  second rewrite, a `let` floated into a one-arm `case`, which models the
  lowering's outline rule from the far side of the peel. A callee that peels
  can produce a caller that does not (`term->ncore` refuses a type term in
  value position, `compile-front.chiral:172`), so each inline needs a peel
  guard. The value check has no evaluator here: `N23` runs `tal-eval` on TFns,
  and a `Term` pair needs `lib/evidence/interp.chiral`, owed total at
  `lowering-and-emit/LE19` (`docs/arcs/enforcement-arc.md:597`). R1 would sit on
  the pool after `X10` (`records/findings.md:1227`), a second inliner.
- **Forbids:** nothing wanted; it buys the kernel re-check.

### Shape B: on the typed pool after `prune-fix`, a one-leaf splice
- **Form:** §3 items 1 to 6. Between `X10` and `E264` at both back entries.
- **Costs:** a new module of about 200 lines, reusing `rmap-block` and
  `block-calls`. `ck-fn` stays the static axis, run outside the compiler by the
  census; the kernel sees no inlined def.
- **Forbids:** the 187 multi-leaf non-tail sites until a join exists.

### Shape C: between the peel and the lowering, on `NDef` bodies
- **Form:** over `FR`'s `NDef` list, beta to `nc-let` with de Bruijn shifts.
- **Costs:** Shape A's re-outlining and its missing evaluator, without the
  kernel re-check. `NDef` carries no parameter quantity
  (`lib/lowering/lowspec.chiral:52-57`), which below the peel decides nothing
  (`X12`'s `q1`/`qw` probe).
- **Forbids:** as A. Dominated by A and by B.

### The admission rule, separate from the seat
- **All single sites:** the row cell's literal reading. A multi-leaf non-tail
  site then copies the continuation once per leaf, which is code growth with no
  bound, the case `FD-51`'s nesting penalty exists for (`records/findings.md:1193`),
  or outlines it, which trades one call for one. `inl` measures the second at
  seven instructions worse.
- **Tail or one leaf:** every admitted inline moves code and copies none, so
  the result is never larger than its input. That is the premise of a rule with
  no budget (`records/findings.md:1171`, "a binding used once duplicates
  nothing").

## 5. The call

- **Chosen:** Shape B with the tail-or-one-leaf admission. It decides on the IR
  it rewrites, so a removed call is a removed call (probe 1: `flt` against
  `inl`). It sits where `N23`'s evaluator runs. It composes at one seat with
  `X10` before it and `E264` after it, as both designs place themselves. It
  carries R1 as a widening. The kernel re-check A offers is a second static
  axis where `ck-fn` already stands, beside the value check, and the author's
  rule against one axis (`records/author-calls.md:556`) holds with two.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What is counted? | RESOLVED: `i-call`s naming a pool function across every pool TFn, the entry excluded | `kernel.chiral:1017-1021` (a global has no quantity); no address taken in the image (probe 3); `block-calls`, `compile-back.chiral:162` |
| 2 | Above or below the peel? | RESOLVED: below, on the typed pool after `prune-fix` | probe 1; `N23`'s `tal-eval` (`docs/arcs/enforcement-arc.md:577`); `X12` §5 question 9 left the seat to this row |
| 3 | Which sites? | RESOLVED: a tail site, or a non-tail site whose callee has one return leaf | probe 3: 248 of 435; the premise at `records/findings.md:1171` |
| 4 | The 187 multi-leaf non-tail sites | refused; held by no row | the form that takes them is `B5`, condition 3's enabler (`OPT-CANDIDATES-2026-09.md:274`), and condition 3 holds no arc |
| 5 | How arguments bind | RESOLVED: register renaming, parameters to argument registers | `X12` D2 and Shape C's costs, "renaming a callee's parameter registers to the argument registers ... is the beta form" (`docs/arcs/parts/emitted-speed-X12.md` §4); no use-site substitution, `X12` question 2 |
| 6 | The offline copy | RESOLVED: deleted with its `NFn` | probe 2; it has no site left |
| 7 | Termination | RESOLVED: the pool shrinks by one per inline | §3; the ancestor check cannot fire under deletion |
| 8 | Order on the pool | RESOLVED: after `X10`, before `E264` | `records/findings.md:1227`; `docs/arcs/parts/emitted-speed-X10.md` §5 question 8; `docs/arcs/parts/emitted-speed-X3.md:208-212` |
| 9 | R1's fit | RESOLVED: structurally a widening of this pass; the roster holds it as its own row, `X15` | the count, the splice, the admission and the re-erasure carry over. R1 adds one admission clause reading `N30`'s grade, keeps the callee while other sites call it, and so brings the ancestor check back. `qround` is a flat one-leaf callee at eight scrutinee sites (`lib/crypto/chacha.chiral:74-81`, `:87-94`), which the same splice takes. `X15`'s design inherits this seat and widens this element, so the tree holds one inliner. Not taken here (`docs/arcs/emitted-speed-arc.md:577`) |
| 10 | Does `fold` re-run inside the rewrite? | RESOLVED: no; one inline is one before-and-after pair | per-rewrite granularity, `records/author-calls.md:558` |
| 11 | Graded alone | DEFERRED(`emitted-speed/X4`) | requirement 2 (`docs/arcs/emitted-speed-arc.md:261`) |
| 12 | The value check | DEFERRED(`enforcement/N23`, `enforcement/N43`) | the pair is the caller TFn before and after; a failure refuses the compile (`records/author-calls.md:558`) |
| 13 | Does it read `Qty` or the effect row? | RESOLVED: neither | `X12` closed, questions 1 and 3 |
| 14 | Requirement 7's second half, read literally | residue | §7 R-a |

## 6. The mint packet

- **Elements: one.** The count, the admission, the splice and the deletion
  decide each other: a splice without the deletion grows the image (probe 2),
  and the admission is what keeps the rule budget-free.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-20`), so the mint takes the next number
  free tree-wide.
- **Catalog row:**
  `| E<NN> | **Called-once inlining over the typed pool: a function with one call site is spliced into it and deleted.** After prune-fix, after X10's specializer and before E264, the pass counts i-calls per pool function across the pool. A function with exactly one site, outside itself and other than the entry, is inlined when the site is a tail call, its body replacing the call and the return, or when its body has one return leaf, the caller's remaining instructions and terminator placed in that leaf. Beta is a register renaming: parameters to the argument registers, the callee's other registers past the caller's, the caller's result to the leaf's register. The callee and its erased form are then dropped, so each inline shrinks the pool by one and the pass terminates with no ancestor check. A non-tail site whose callee returns from two leaves or more stays a call. No quantity, row or size is read, and no execution is duplicated, dropped or reordered | law | GCC's called-once stage (GCCIPAINLINE:88), LLVM's sole call to a local function (LLVMINLCOST:2197-2200), Chez's single-reference inline at zero effort (CHEZCP0:3040-3041), Go's once-called closure (GOINLGO:60); FD-51, FD-55 | published-pattern | requirement 7 of the emitted-speed arc, both halves: a rule seven of eight surveyed inliners ship reaches the shipping path, and the five-step probe's round loses all five step boundaries (4 calls and a tail jmp on 17a6769d, measured 2026-11-07); requirement 2 through X4's switch. Reach by source census: 248 of the compiler's 435 called-once functions, 187 refused for want of a join (B5); all five Keccak steps. Candidate A55 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:179); designed by emitted-speed/X11 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Called-once inlining on the typed pool: a pool-wide i-call count, the tail-or-one-leaf admission, the splice by rmap-block renaming, the callee's (TFn, NFn) pair dropped, re-erasure of each rewritten TFn, wired after X10 and before E264 at lower-defs and back-program-x behind X4's switch. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: K2's five-step probe re-disassembled with no call to a pool function in the round and its allocation unchanged (2,400,000,048 B over 10M rounds); a tail site and a one-leaf non-tail site each spliced, read in the listing; a two-leaf non-tail site left a call; the pass's inline count on the compiler pinned at build from the pool; every suite subject's output equal with the pass off and on through X4's switch; mutants for a callee kept as a candidate while called from itself (emit refuses the missing label), a two-leaf non-tail site admitted (the static instruction count rises above the input's), a callee dropped while still called (emit refuses the missing label) and the result renamed to the wrong register (an output differs), each convicted; prog/optimizer-census.prog extended to run ck-fn over every TFn the pass rewrote, and re-pinned; BUILD RULE to its first agreement at C2 == C3 (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** three `lib/` and `prog/` files and a gate. A new module under
  `lib/lowering/upper/` of about 200 lines: the pool count about 25, the
  admission (tail site and leaf count) about 30, the splice with its renaming
  about 70, the driver and the deletion about 50, re-erasure about 20.
  `lib/lowering/compile-back.chiral` about 20 lines at the two entries.
  `prog/optimizer-census.prog` about 20, re-pinned. A gate of about 200 lines
  and its phase registration. The basis is `specialize-raw` with its renamer at
  65 lines over the same IR (`optimize.chiral:199-263`), which already does the
  parameter-to-register binding, against this pass's pool walk and splice. Both
  `lib/` files sit in the compiler's blob, so the full BUILD RULE applies, to
  `C2 == C3`. It builds after `X4` and `X10`, and before `E264`, which wants
  its output.
- **Related:** [[arcs/emitted-speed-arc]], [[arcs/enforcement-arc]] `N23`,
  `N30`, `N43`, [[arcs/lowering-and-emit-arc]] `LE19`, `LE30`,
  [[benchmarks/OPT-CANDIDATES-2026-09]] (`A55`, `B5`), [[records/findings]]
  FD-49, FD-51, FD-55, `E205`, `E264`, `emitted-speed/X4`, `emitted-speed/X10`,
  `emitted-speed/X12`, `emitted-speed/X15`.

## 7. Residue for the session

- **R-a, requirement 7's count.** Its second half asks the probe to emit "fewer
  `call`s than the source has step mappings" (`docs/arcs/emitted-speed-arc.md:309-311`).
  Every cell site in this backend calls a runtime routine (`0x40da43` in `flt`,
  135 sites), so the spliced round holds five `call`s against five step
  mappings and fails the literal reading with every step boundary gone, while
  the hollow `inl` form holds four `$k` calls plus one and passes it. The
  observable wants to count calls to pool functions. Owed: a `revisit` of the
  arc's requirement 7.
- **R-b, the seat's name.** Requirement 7's first half now reads "the shipping
  path" (`docs/arcs/emitted-speed-arc.md:306`). `N23`'s cell still quantifies
  over "every rewrite `opt-tfns` adopts" (`docs/arcs/enforcement-arc.md:577`),
  and this pass, `X10` and `E264` sit on the pool after `prune-fix`, outside
  `opt-tfns`.
- **R-c, the row cell.** It names the ancestor check as the termination
  mechanism and reads "inlined there" for every single site (`docs/arcs/emitted-speed-arc.md:336`). Under this design
  the measure is the pool's size, and 187 of the compiler's 435 single sites
  stay calls until `B5`.
- **R-d, dead defs.** 111 entries in the compiler's image have no site and 192
  defs in its closure are unreachable by the source census. `LE30` holds it.

**Next:** `pipeline-audit` at DESIGN level on this artifact. The scaffolder
moved the roster cell `emitted-speed/X11` from `open` to `designed`.
