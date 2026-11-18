---
row: emitted-speed/X11
arc: emitted-speed
title: the called-once slice: a function whose call sites number exactly one, inlined there with no size budget consulted, which is the rule seven of the eight inliners `records/findings.md` `FD-51` §2 surveys fire unconditionally, rustc's MIR inliner being the one without it. It needs a count the tree does not compute: `uses-instr` accumulates a list of live registers and `droppable?` asks `(not (imem dst used))` (`lib/lowering/upper/optimize.chiral:144,167`), so `dead`'s fixpoint answers "used at all" and never "used once". Termination comes from `FD-51` §3's cheapest mechanism, an ancestor check on the inline stack; the budget bounds only the size of the result. ⚑ **Blocked on `X4` for requirement 2's grade, and on nothing in `representation` or `boundary`.** It reaches none of requirement 1, which this cell named until 2026-11-07: `qround` has eight call sites, and `dround`'s `St`, inlined into `rounds`, still crosses `rounds`'s self tail call (`docs/arcs/parts/emitted-speed-X3.md:447-456`)
kind: law
origin: new
req: 2, 7
status: audited
updated: 2026-11-09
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
No NEEDS-AUTHOR was raised by the design run; the DESIGN audit raised one, F1,
on the stack frame an inline adds to a recursive caller (§8).

⚑ **RESCOPED 2026-11-09 by the session, for the performance wave the author
asked for on 2026-11-08, against `E301`'s design
(`docs/arcs/parts/emitted-speed-X19.md:599-608`, §5e).** The rescope is the
session's interim and not a ruling: it keeps today's call at every contested
site, which leaves `:767` open, and it is the structural test `:767`'s option
(b) names, without that option's hand-off to `X15`. The rule took every tail or
one-leaf site and left F1 to `records/author-calls.md:767`. It now also refuses
a site whose caller sits in a call cycle holding a non-tail call, a structural
test with no number, and leaves that site a call. The refusal is a named limit
(§5): 115 of the 263 tail or one-leaf sites on the compiler at `074481a2`, by
the design's census re-run, and the gate counts it. It stands until `E301`
lands, when the slot-per-register premise of F1 no longer describes the frame
and `:767` is re-asked or dissolved. `:767` is deferred, not answered.

⚑ **SUPERSEDE flagged 2026-11-18 and left to the author
(`records/emitted-speed-arc.md` `ES-14`).** This design builds the called-once
slice as its own pass. `FD-201` (`records/findings.md:5942-5959`) finds that
slice the common case of contification: a one-site callee returns to one
continuation, so `emitted-speed/X22` moves its body there with no copy and the
callee gone, and it takes the 189 multi-leaf inner sites this design refuses,
on `lowering-and-emit/LE52`'s checked continuation (`records/author-calls.md:775`,
ruled). On a ruling for `X22`, it carries §2's probes 1 to 4 and §5's census, the
SPEC's gate rows with L2 inverted, and the probes in
`records/probes/session-5ac3cc62.tar.xz` (`x11/`, `x11a/`) and
`session-294b32ac.tar.xz` (`x11r/`); `E306` goes `superseded`; and F1 transfers to
`X22`'s design, since a continuation's registers sit in the caller's frame as a
spliced body's do. Until the ruling this design stands as audited.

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
| the front's whole-`Sig` rewrites on kernel `Term`s: `specialize-singletons`, which already counts a construction across every global body (`count-inline`), then `closconv-sig` | `lib/lowering/upper/specialize-singleton.chiral:45`, `:229`; `front-load` and `front-round` at `lib/lowering/compile-front.chiral:511-520` | IMPLEMENTED | every compile; neither is re-checked by the kernel after it runs |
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
| a control-flow graph with labels and joins | `B5`, absent (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`); rostered at `37ed7203` as `emitted-speed/X18`, open | absent | none |
| the frame: every virtual register in its own stack slot, `[rbp - 8*(r+1)]`, the prologue reserving `nregs` slots | `lib/lowering/x64/mach.chiral:7`, `:43-45`, `:73`; `mach-pro` at `nregs`, `lib/lowering/mach/emit-core.chiral:539` | IMPLEMENTED | every emitted function |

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

The table judges each site against the source as written. Inlines interact: a
tail-site inline can give its caller a second leaf, and a one-leaf splice turns
a tail site inside the callee into a non-tail one. So the count on the pool
depends on the order the pass visits sites, and 248 is the site-by-site figure.
GCC's called-once stage says the same of itself, "Ideally we should work in
priority order" (GCC `ipa-inline.cc` at `releases/gcc-14.2.0`, the comment
above its called-once loop; fetched by the DESIGN audit, unpinned).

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
names `B5` for (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:274`), rostered as
`emitted-speed/X18`. **Research owed, found by the DESIGN audit (§8):** both
compilers that pin the one-site rule still guard the caller's stack on it.
GCC's called-once stage runs `can_inline_edge_by_limits_p`, whose
`caller_growth_limits` refuses on `CIF_LARGE_STACK_FRAME_GROWTH_LIMIT` and
`CIF_LARGE_FUNCTION_GROWTH_LIMIT`; LLVM refuses "recursive and allocates too
much stack space" past `TotalAllocaSizeRecursiveCaller = 1024` whatever the
sole-call bonus. `FD-51` §2 reads the rule as unconditional, and these two
want pinning beside it. ⚑ *DESIGN re-audit, 2026-11-09:* both are in the
tree's pins, at master as of 2026-09-24 rather than the release tags above.
GCC's called-once worker `inline_to_all_callers_1` refuses on
`can_inline_edge_by_limits_p` (GCCIPAINLINE:2615-2617), which calls
`caller_growth_limits` (`:557`), which sets
`CIF_LARGE_STACK_FRAME_GROWTH_LIMIT` (`:269`). LLVM refuses
`IsCallerRecursive && AllocatedSize > RecurStackSizeThreshold`
(LLVMINLCOST:2810-2812), the threshold defaulting to
`TotalAllocaSizeRecursiveCaller` (`:162-166`), and sets `IsCallerRecursive`
only when the caller calls itself directly (`:2926-2931`). What stays owed is
the `records/findings.md` row beside `FD-51` §2.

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
   Three conditions make the renaming sound in SSA TAL, where caller and callee
   both number from register 0. The callee's map is total over its `nregs`:
   `rf` answers an unmapped register unchanged (`optimize.chiral:200`), so a map
   of the parameters alone leaves the callee's other registers on the caller's
   numbers. Kept parameters are registers `0` to `k-1` (`seed-env` under
   `compile-fn`, `lib/lowering/upper/lower.chiral:462-465`; `seed-args 0`,
   `lib/lowering/tal/eval.chiral:139`), parameter `i` maps to the call's `i`th
   source, and register `j >= k` maps to the caller's `nregs + j`, so the result
   holds `nregs` of caller plus callee. The result maps the caller's `dst` onto
   the leaf's register and never the other way, since a leaf that returns a
   parameter returns a caller register after the map. A register passed twice,
   `(f x x)`, binds two parameters to one register, which SSA permits because a
   parameter is never redefined.
3. **The deletion.** A spliced callee has no site left and is emitted anyway
   (probe 2). The pass drops its `(TFn, NFn)` pair.
4. **The refusal, stated.** A non-tail site whose callee has two leaves or more
   stays a call (187 in the compiler).
   ⚑ *2026-11-09, the rescope:* a second refusal. A site whose caller lies in
   a cyclic strongly connected component of the pool's call graph (two
   members or more, or one member that calls itself) with a non-tail edge
   between two of its members stays a call. A non-tail call from a member to a
   function outside the component does not count: it returns before the
   component recurses. An edge is tail when `tail-call-of` matches it
   (`lib/lowering/mach/emit-core.chiral:423-446`), read on the pool pair's
   `NFn` half, the `TCode` emit reads, so a tail call past six arguments,
   which emit demotes to `call` and `ret` today (`:427-433`, `:441`), is a
   non-tail edge. The test is read on the current pool before each inline, as
   the count is.
   Why it is exactly F1's case. The lowering emits a call in tail position as
   `i-call d f xs; t-ret d` (`tail`, `lib/lowering/upper/lower.chiral:384-395`),
   and emit turns that pair into `mov rsp, rbp; pop rbp; jmp`
   (`x-tca`, `lib/lowering/x64/mach.chiral:1075-1081`), so the caller's frame,
   whatever its `nregs`, is gone before the callee's is built. A caller in no
   cycle has at most one activation on the stack, and pays the added slots
   once. A caller in a cycle whose internal edges are all tail replaces its
   frame at every step of the cycle. Only a non-tail edge inside the cycle
   stacks one frame per level, which is the growth F1 measures.
   The refused set is fixed by the input pool. Splicing `f` into its one
   caller `c` keeps reachability among the other functions, so no component
   gains or loses a member but `f`. A tail splice changes no edge's flag. A
   one-leaf splice turns `f`'s tail edges non-tail, each now from `c`; such an
   edge `c -> x` lies inside a cycle only if `x` reaches `c`, and then `f` was
   in `c`'s component with the non-tail edge `c -> f`, so `c` was refused.
   `f`'s own sites move to `c`, and `c` was admitted, so their verdict holds.
   Reading the test once before the pass and before each inline gives the same
   set, and visit order cannot change it; the SPEC chooses the cheaper.
5. **Re-erasure** of each rewritten TFn through `filter-erasable`, as `X10`
   does (`docs/arcs/parts/emitted-speed-X10.md` §5 question 7). A rewritten
   caller that fails to erase refuses that inline and keeps the input pair, as
   `N23`'s cell keeps the input on a refused rewrite.
6. **The wiring** at both back entries, after `X10`, before `E264`, behind
   `X4`'s switch. The entry is excluded by name, and neither back entry takes
   it today: `back-program-x` (`compile-back.chiral:427`) and `back-program`
   (`:341`) carry no entry, `bridge-sig` reads it only to check the entry peeled
   (`compile-front.chiral:481-490`), and `ca-round` holds it at the call
   (`lib/lowering/compile-all.chiral:35-39`). The wiring threads it through
   both entries and `back-program`'s one other caller,
   `prog/e259-region-buffer.prog:150`.
7. **The census and the gate.** `prog/optimizer-census.prog` runs `ck-fn` over
   the TFns the pass rewrote, and the gate reads the five-step probe.

Termination needs no ancestor check under this rule. Each inline deletes its
callee, so the pool shrinks by one per inline and a deleted callee is never met
again. A self-call is a call site. A recursive function called from outside has
two sites and is never a candidate; one called only by itself has its one site
inside itself, which the rule excludes. A cycle of single sites `f -> g -> f`
is unreachable from the entry but stays in the pool, since nothing prunes by
reachability (`LE30`): splicing `f` into `g` moves `f`'s call of `g` into `g`,
so `g`'s one site becomes a self-call and the cycle stops there. That holds
only when the count and the self-site test are read on the pool as it stands
before each inline. A candidate list computed once would still hold `g`,
splice `g` into itself, and delete a function its own body calls. Moving code
copies no site, so every other function's count is unchanged by an inline,
and the count can be kept incrementally: the callee's sites become the
caller's. The pass visits sites in pool order, a fixed order, so the fixpoint
stays reproducible. The cell's ancestor check returns with R1 (§5 question 9).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: above the peel, a `Sig` to `Sig` pass on kernel `Term`s
- **Form:** beside `specialize-singletons` in `front-load`, or after
  `closconv-sig` in `front-round` (`compile-front.chiral:511-520`). Count
  `t-global` heads over every global body, `count-inline`'s walk
  (`specialize-singleton.chiral:45`). Beta to a `t-let` per kept argument at the
  callee's declared quantity, `X12`'s D2 literally; `q=0` type arguments
  substituted. The kernel can re-check each rewritten def.
- **Costs:** probe 1's `inl` is this form, and the lowering re-outlines each
  `let` of a `case`: four of five boundaries survive. Reaching `flt` needs a
  second rewrite, a `let` floated into a one-arm `case`, which models the
  lowering's outline rule from the far side of the peel. A callee that peels
  can produce a caller that does not (`term->ncore` refuses a type term in
  value position, `compile-front.chiral:173`), so each inline needs a peel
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
  the result's code is never larger than its input's. That is the premise of a
  rule with no budget (`records/findings.md:1183`, "a binding used once
  duplicates nothing"). ⚑ The frame is not covered by it. Every register holds
  its own slot and the prologue reserves `nregs` of them (`mach.chiral:43-45`,
  `:73`), so an inline adds the callee's slots to the caller's frame, and a
  caller that recurses through a non-tail call carries them on every level.
  The DESIGN audit FLAGs it (§8, F1). ⚑ *2026-11-09, the rescope:* the
  admission now refuses that caller, §3 item 4. A site it takes sits in a
  caller that does not recurse, whose added slots are paid once per
  activation, or recurses only through tail calls, which tear the frame down
  before the jump (`lib/lowering/x64/mach.chiral:1075-1081`; §3 item 4).

## 5. The call

- **Chosen:** Shape B with the tail-or-one-leaf admission. It decides on the IR
  it rewrites, so a removed call is a removed call (probe 1: `flt` against
  `inl`). It sits where `N23`'s evaluator can run, once built: `tal-eval` takes
  a whole `Prog` and resolves each `i-call` against it
  (`lib/lowering/tal/eval.chiral:130`, `:167`), and the pool is the one seat
  that holds the callee for the before side of an inline, where `opt-tfns`
  holds one def's TFns. It composes at one seat with
  `X10` before it and `E264` after it, as both designs place themselves. It
  carries R1 as a widening. The kernel re-check A offers is a second static
  axis where `ck-fn` already stands, beside the value check, and the author's
  rule against one axis (`records/author-calls.md:556`) holds with two.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What is counted? | RESOLVED: `i-call`s naming a pool function across every pool TFn, the entry excluded | `kernel.chiral:1017-1021` (a global has no quantity); no address taken in the image (probe 3); `block-calls`, `compile-back.chiral:162` |
| 2 | Above or below the peel? | RESOLVED: below, on the typed pool after `prune-fix` | probe 1; `N23`'s `tal-eval` (`docs/arcs/enforcement-arc.md:577`); `X12` §5 question 9 left the seat to this row |
| 3 | Which sites? | RESOLVED: a tail site, or a non-tail site whose callee has one return leaf. ⚑ The DESIGN audit FLAGs the admission's silence on the frame (§8, F1): 105 of the 248 land in a caller that recurses non-tail. ⚑ *2026-11-09, the rescope:* and whose caller sits in no call cycle holding a non-tail call (§3 item 4); question 15 holds the rest | probe 3: 248 of 435; the premise at `records/findings.md:1171`, `:1183` |
| 4 | The 187 multi-leaf non-tail sites | DEFERRED(`emitted-speed/X18`): refused here, taken once join points exist | the form that takes them is `B5` (`OPT-CANDIDATES-2026-09.md:274`), rostered at `37ed7203` as `X18` in this arc under requirement 7 |
| 5 | How arguments bind | RESOLVED: register renaming, parameters to argument registers | `X12` D2 and Shape C's costs, "renaming a callee's parameter registers to the argument registers ... is the beta form" (`docs/arcs/parts/emitted-speed-X12.md` §4); no use-site substitution, `X12` question 2 |
| 6 | The offline copy | RESOLVED: deleted with its `NFn` | probe 2; it has no site left |
| 7 | Termination | RESOLVED: the pool shrinks by one per inline, with the count and the self-site test read on the current pool before each inline | §3; the ancestor check cannot fire under deletion |
| 8 | Order on the pool | RESOLVED: after `X10`, before `E264` | `records/findings.md:1227`; `docs/arcs/parts/emitted-speed-X10.md` §5 question 8; `docs/arcs/parts/emitted-speed-X3.md:208-212` |
| 9 | R1's fit | RESOLVED: structurally a widening of this pass; the roster holds it as its own row, `X15` | the count, the splice, the admission and the re-erasure carry over. R1 adds one admission clause reading `N30`'s grade, keeps the callee while other sites call it, and so brings the ancestor check back. `qround` is a flat one-leaf callee at eight scrutinee sites (`lib/crypto/chacha.chiral:74-81`, `:87-94`), which the same splice takes. `X15`'s design inherits this seat and widens this element, so the tree holds one inliner. Not taken here (`docs/arcs/emitted-speed-arc.md:577`) |
| 10 | Does `fold` re-run inside the rewrite? | RESOLVED: no; one inline is one before-and-after pair | per-rewrite granularity, `records/author-calls.md:558` |
| 11 | Graded alone | DEFERRED(`emitted-speed/X4`) | requirement 2 (`docs/arcs/emitted-speed-arc.md:261`) |
| 12 | The value check | DEFERRED(`enforcement/N23`, `enforcement/N43`) | the pair is the caller TFn before and after; a failure refuses the compile (`records/author-calls.md:558`) |
| 13 | Does it read `Qty` or the effect row? | RESOLVED: neither | `X12` closed, questions 1 and 3 |
| 14 | Requirement 7's second half, read literally | RESOLVED: it counts calls to pool functions, a cell allocation's runtime call not counted, as amended at `37ed7203` | `docs/arcs/emitted-speed-arc.md:309-310`; §7 R-a |
| 15 | A one-site callee whose caller recurses through a non-tail call (§8 F1) | ⚑ *Added 2026-11-09, the rescope.* DEFERRED(`E301`, then `records/author-calls.md:767`): refused here, a named limit; `:767` re-asked or dissolved once `E301` lands | the session's interim, which keeps today's call at every contested site and so leaves `:767` open; the structural test is `:767`'s option (b) without its hand-off to `X15`. Under `rd-packed` a value live across a call costs a callee-saved register, saved once per activation, or one spill word, and an inline into a recursive caller grows the frame only by the spill words its merged body adds beyond those registers (`docs/arcs/parts/emitted-speed-X19.md:599-608`). F1's premise is the slot-per-register frame (`lib/lowering/x64/mach.chiral:7`, `:43-45`), which `E301` retires |

**Named limit, the recursive caller.** ⚑ *2026-11-09, the rescope.* The
rule leaves a call at every site of question 15. Re-measured with the design's
census at `074481a2`, its instrument first re-run at `37ed7203`, where it
reads 435, 108, 140, 187, 248 and 105 as §2 and §8 do. The compiler's blob is
21,859 lines and 1,060,315 B at HEAD, against 20,575 and 992,961.

| count, source census | `37ed7203` | `074481a2` |
|---|---|---|
| defs; reachable from `compile-main` | 1,809; 1,617 | 1,911; 1,728 |
| one-site functions | 435 | 452 |
| tail; non-tail one leaf; non-tail two or more | 108; 140; 187 | 116; 147; 189 |
| tail or one leaf | 248 | 263 |
| of those, the caller in a cycle holding a non-tail call: refused (tail sites, non-tail sites) | 105 (60, 45) | **115 (66, 49)** |
| taken | 143 | **148** |

The chain F1 names, `check-let3` into `check-let2` into `check-let` into
`check-body`, and `strip-binder` into `check-body`, are among the 115. The
instrument reads a `cond` as one opaque leaf with its arms non-tail, as the
design's did, and reads tail position from the source, where the pool's test
reads `tail-call-of` and counts a demoted tail call past six arguments as
non-tail; the pool's count, pinned at build, is the measure. Re-run by the
DESIGN re-audit at `70dcdc03`, where no file under `lib/` or `prog/` differs
from `074481a2`: the blob byte-identical, every figure in the right column
reproduced (§9). K2's probe
and requirement 7 are untouched, since `s-round`'s caller `go` recurses
through a tail call alone (§8 F1). The limit is counted, not inferred: the
gate pins the refusals beside the inlines (§6).

## 6. The mint packet

- **Elements: one.** The count, the admission, the splice and the deletion
  decide each other: a splice without the deletion grows the image (probe 2),
  and the admission is what keeps the rule budget-free.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-20`), so the mint takes the next number
  free tree-wide.
- **Catalog row:**
  `| E<NN> | **Called-once inlining over the typed pool: a function with one call site is spliced into it and deleted.** After prune-fix, after X10's specializer and before E264, the pass counts i-calls per pool function across the pool. A function with exactly one site, outside itself and other than the entry, is inlined when the site is a tail call, its body replacing the call and the return, or when its body has one return leaf, the caller's remaining instructions and terminator placed in that leaf. Beta is a register renaming: parameters to the argument registers, the callee's other registers past the caller's, the caller's result to the leaf's register. The callee and its erased form are then dropped, so each inline shrinks the pool by one and the pass terminates with no ancestor check. A non-tail site whose callee returns from two leaves or more stays a call, and so does a site whose caller lies in a call cycle with a non-tail call between two of its members, until E301 lands and records/author-calls.md:767 is re-asked. No quantity, row or size is read, and no execution is duplicated, dropped or reordered | law | GCC's called-once stage (GCCIPAINLINE:88), LLVM's sole call to a local function (LLVMINLCOST:2197-2200), Chez's single-reference inline at zero effort (CHEZCP0:3040-3041), Go's once-called closure (GOINLGO:60); the recursive-caller refusal after LLVM's stack guard on a recursive caller (LLVMINLCOST:2810-2812, :2926-2931), widened to mutual recursion and narrowed to non-tail with no byte threshold; FD-51, FD-55 | published-pattern | requirement 7 of the emitted-speed arc, both halves: a rule seven of eight surveyed inliners ship reaches the shipping path, and the five-step probe's round loses all five step boundaries (4 calls and a tail jmp on 17a6769d, measured 2026-11-07); requirement 2 through X4's switch. Reach by source census at 074481a2: 148 of the compiler's 452 called-once functions taken, 115 refused in a caller that recurses through a non-tail call until E301 (records/author-calls.md:767), 189 refused for want of a join (B5, emitted-speed/X18); all five Keccak steps. Candidate A55 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:179); designed by emitted-speed/X11 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Called-once inlining on the typed pool: a pool-wide i-call count, the tail-or-one-leaf admission with the recursive-caller refusal (a caller in a cyclic call-graph SCC with a non-tail edge between two members, the tail flag from tail-call-of on the NFn, keeps its call, until E301 and records/author-calls.md:767), the splice by rmap-block renaming, the callee's (TFn, NFn) pair dropped, re-erasure of each rewritten TFn, wired after X10 and before E264 at lower-defs and back-program-x behind X4's switch. Check: a native gate, Phase 107, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: K2's five-step probe re-disassembled with no call to a pool function in the round and its allocation unchanged (2,400,000,048 B over 10M rounds); a tail site and a one-leaf non-tail site each spliced, read in the listing; a two-leaf non-tail site left a call; a one-site callee whose caller recurses through a non-tail call left a call, at a tail site and at a one-leaf non-tail site; the pass's inline count and its recursive-caller refusal count on the compiler, both pinned at build from the pool and printed side by side (115 of 263 by source census at 074481a2); every suite subject's output equal with the pass off and on through X4's switch; mutants for a callee kept as a candidate while called from itself (emit refuses the missing label), a two-leaf non-tail site admitted (the static instruction count rises above the input's), a callee dropped while still called (emit refuses the missing label), the result renamed to the wrong register (an output differs) and the callee's map left partial over its non-parameter registers (an output differs, on a fixture whose caller reads after the call a register number the callee also defines), the recursive-caller test dropped (the two refused fixtures' sites spliced, read in the listing, and the refusal count reads zero), and the test counting every non-tail call a member holds rather than only those between members (the refusal count rises past its pinned figure, and the five-step probe's go, which tail-calls itself and calls s-round non-tail, keeps its call to s-round), each convicted; prog/optimizer-census.prog extended to run ck-fn over every TFn the pass rewrote, and re-pinned; BUILD RULE to its first agreement at C2 == C3 (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** five `lib/` and `prog/` files and a gate. A new module under
  `lib/lowering/upper/` of about 240 lines: the pool count about 25, the
  admission (tail site and leaf count) about 30, the recursive-caller test
  about 40 (the pool's call graph with each edge's tail flag from
  `tail-call-of`, its components by one Tarjan walk, the refusal count kept
  beside the inline count), the splice with its renaming about 70, the driver
  and the deletion about 50, re-erasure about 20. ⚑ *2026-11-09, the
  rescope:* the module read about 200 lines and the gate about 200; the
  refusal adds the test's 40 and the gate's two fixtures, one count and two
  mutants, about 40.
  `lib/lowering/compile-back.chiral` about 20 lines at the two entries, with
  the entry name as a new parameter of each; `lib/lowering/compile-all.chiral`
  and `prog/e259-region-buffer.prog` one line each, passing it (§3 item 6).
  `prog/optimizer-census.prog` about 20, re-pinned. A gate of about 240 lines
  and its registration as Phase 107, the next free: `run_phase` ends at 100
  in `tools/test/run-tests.sh`, 101 to 105 are named by SPECs and designs,
  and `E302`'s SPEC takes 106 (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md:117`). The basis is `specialize-raw` with its renamer at
  65 lines over the same IR (`optimize.chiral:199-263`), which already does the
  parameter-to-register binding, against this pass's pool walk and splice. Both
  `lib/` files sit in the compiler's blob, so the full BUILD RULE applies, to
  `C2 == C3`. It builds after `X4`, whose switch it sits behind. `X10` is a
  seat order and not a build dependency: nothing here reads `X10`'s output, so
  if this lands first, `X10`'s wiring goes in ahead of it and this gate's
  pinned inline count re-pins. `E264` sits after it and wants its output.
  ⚑ *DESIGN re-audit, 2026-11-09:* `E301` is neither a build nor a seat
  dependency: nothing here reads a placement, and the refusal stands until
  `:767` is ruled, whether or not `E301` has landed. What `X11` gains from it
  is the re-ask: under `rd-packed` the 115 refused sites cost spill words
  beyond the callee-saved registers rather than `nregs` slots
  (`docs/arcs/parts/emitted-speed-X19.md:599-608`), and a labelled def live
  across a call is refused by `E301`'s O10 unless its calls are inlined
  (`:627-629`), which this pass does for one-site callees. `E266` moves the
  pinned refusal count: it takes the six-argument demotion out of
  `tail-call-of`, so a cycle that is non-tail only through a demoted call
  turns tail and its sites are admitted, and the count re-pins.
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
  observable wants to count calls to pool functions. **Discharged at
  `37ed7203`:** requirement 7 now counts calls to pool functions
  (`docs/arcs/emitted-speed-arc.md:309-310`).
- **R-b, the seat's name.** Requirement 7's first half now reads "the shipping
  path" (`docs/arcs/emitted-speed-arc.md:306`). `N23`'s cell quantified over
  "every rewrite `opt-tfns` adopts" (`docs/arcs/enforcement-arc.md:577`), and
  this pass, `X10` and `E264` sit on the pool after `prune-fix`, outside
  `opt-tfns`. **Discharged in part at `37ed7203`:** the cell's lead sentence
  now names the pool passes. Two phrases in the same cell still read the old
  way: "It quantifies over every pass `opt-tfns` adopts", and `tal-eval` cited
  at `eval.chiral:98`, which is `eval-prim2`; `tal-eval` is declared at `:130`
  and defined at `:143`.
- **R-c, the row cell.** It names the ancestor check as the termination
  mechanism and reads "inlined there" for every single site (`docs/arcs/emitted-speed-arc.md:336`). Under this design
  the measure is the pool's size, and 187 of the compiler's 435 single sites
  stay calls until `B5`. **Discharged at `37ed7203`:** the cell carries the
  design's rule in a dated note and names `X18` for the refused sites; its
  earlier text stands beside the note. Its citation
  `lib/lowering/upper/optimize.chiral:144,167` for `uses-instr` and
  `droppable?` reads `:145-146` and `:170-173` at HEAD.
- **R-d, dead defs.** 111 entries in the compiler's image have no site and 192
  defs in its closure are unreachable by the source census. `LE30` holds it.

## 8. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `37ed7203`. **Verdict: BLOCKED.** Nothing
was minted. The status is `blocked` until F1 is answered, by the author or by
`reconcile` on principle and precedent. No file under `lib/` or `bin/` moved
from `19cc8ba8`, where §2 was measured, to `37ed7203`.

**Probes re-run** on `bin/chirality-bin` from `git show HEAD`, sha256 prefix
`17a6769dc042e467f5fc6345`, under a fresh `git archive` copy in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x11a/`,
one compile at a time. Every figure in §2 reproduced:

| figure | design | re-run |
|---|---|---|
| compiler blob | 20,575 lines | 20,575 lines, 992,961 B, byte-identical to the design run's |
| defs; reachable; one site, not self, no value reference | 1,809; 1,617; 435 | 1,809; 1,617; 435 |
| distinct callers; functions passed as values; constants read once | 268; 36; 190 | 268; 36; 190 |
| tail; non-tail one leaf; non-tail two or more | 108; 140; 187 | 22 + 86; 140; 187 |
| non-tail and tail `case`s in the compiler's source | 70; 2,996 | 70; 2,996 |
| binary: entries, `call`s, tail `jmp`s, address refs, one-site entries (call, jmp), no site | 1,961, 18,033, 1,582, 0, 734 (596, 138), 111 | the same; disassembly byte-identical, 309,455 lines |
| static instructions `sep`, `inl`, `flt`, `inldead` | 10,520, 10,527, 10,468, +361 | 10,520, 10,527, 10,468, 10,888; the four ELFs byte-identical to the design run's |
| image `inl`, `inldead` | 57,720 B, 61,816 B | the same |
| one run each | `sink=1591270390`, 2,400,000,048 B | the same, 833, 829 and 776 ms |
| round bodies | `sep` 4 `call`s and a tail `jmp`; `inl` 4 `$k` calls and 1 allocator call; `flt` one function of 320 instructions, 5 calls to `0x40da43`, 135 sites | the same |
| the Keccak probe's closure | 7 one-site defs, iota at a tail site, 4 steps non-tail one-leaf | the same; `s-round` is the sixth, non-tail and flat, the seventh `sum5` |

**What holds.**
- **Citations.** The §2 code citations open at `37ed7203` as §2 says:
  `kernel.chiral:1017-1021`, `lower.chiral:111`, `:292-296`, `:351`,
  `:361-370`, `ssa.chiral:30`, `:40-43`, `emit-core.chiral:434-441`,
  `compile-back.chiral:162`, `:218`, `:251-254`, `:275`, `:278-281`,
  `:427-440`, `optimize.chiral:223`, `:255`, `:199-263`,
  `specialize-singleton.chiral:45`, `:229`, `lowspec.chiral:52-57`,
  `compile-front.chiral:146-173`, `chacha.chiral:74-81`, `:87-94`, a 61-line
  `keccak-p.chiral`. The docs: the arc at `:16-20`, `:261`, `:303-311`,
  `:313-320`, `:573`, `:577`; `records/author-calls.md:545-546`, `:556`,
  `:558`, `:760`; `records/findings.md:1171`, `:1176`, `:1179`, `:1185`,
  `:1193`, `:1227`, `:1493`; `enforcement-arc.md:577`, `:597`;
  `lowering-and-emit-arc.md:307`; `emitted-speed-X3.md:208-215`, `:447-456`;
  `OPT-CANDIDATES-2026-09.md:111`, `:179`, `:274`, `:540`;
  `working-discipline.md:36-41`. Four were wrong and are fixed below.
- **Termination, with recursion.** A self-call counts as a site, so a
  recursive callee with an outside caller has two sites and one with none has
  its only site inside itself, excluded. Mutual recursion stops at the first
  self-call an inline makes, since a splice moves the callee's sites into the
  caller. The measure is the pool's size and holds only if each inline re-reads
  the count and the self-site test on the current pool; §3 now says so and
  gives the case a stale list gets wrong. The ledger row's first mutant
  convicts exactly that case.
- **Renaming in SSA TAL.** Caller and callee both number from register 0, so
  every inline collides. `rf` is the identity off its map (`optimize.chiral:200`)
  and `specialize-raw` only permutes the parameters, so the renamer is safe
  there and unsafe here unless the map is total over the callee's `nregs`. The
  design's "its other registers past the caller's `nregs`" is that map; §3 now
  states it, with the parameter layout it rests on and the direction of the
  result's rename. A mutant for a partial map is added to the ledger row. The
  result register's type annotation can be weaker than the call's `ty`
  (`tt-word` from an outlined `case`); `tal-ty=?`'s word compatibility accepts
  it, and the census reads it. Residue for the SPEC.
- **The value check's seat.** `tal-eval` takes a whole `Prog` and resolves
  `i-call` against it (`eval.chiral:130`, `:143`, `:167`), so an inline's
  before side needs the callee present, which the pool has and `opt-tfns` does
  not. `N23` is designed and unbuilt, so "runs" read as present tense; §5 now
  says "can run, once built".
- **Only `i-call` names a function in TAL.** The `Instr` sum's one function
  field is `i-call`'s (`ssa.chiral:27-37`). A function passed as a value is
  called from its `$apply` dispatcher arm after `closconv-sig`, and the `$clo`
  constructor names no function, so counting `i-call`s misses no reference.
- **The pool's count is not the source census's.** Besides the 248 and the
  order effect §2 now notes, the pool holds the 190 one-read constants (each a
  zero-argument TFn read by `i-call`), the lowering's `$k` outlines, `X10`'s
  copies, and the unreachable defs. `inl`'s four `s-round$k` outlines each
  have one site and one leaf, so the pass takes them too: on the pool,
  Shape A's re-outlined form reaches `flt`'s shape as well. The ledger row
  pins the count from the pool, which is the right instrument.
- **The amendments at `37ed7203` match the design.** Requirement 7's second
  half counts calls to pool functions (`emitted-speed-arc.md:309-310`), as R-a
  asked. `X11`'s cell carries the rule, the deletion, the measure and `X18`
  in a dated note. `X15`'s cell reads a widening of this pass at its seat,
  with the admission clause, the kept callee and the ancestor check returned,
  as question 9 says. `N23`'s lead sentence names `X10`, `X11` and `E264`.
  What the session still carries is in R-b and R-c.
- **The order after `X10` does not depend on `:765` or `:766`.** The seat
  comes from specialise-then-inline (`records/findings.md:1227`), whichever
  copies `X10` keeps. What the answers move is this pass's input: each kept
  copy has one site, so it is a candidate here. With the redirect built
  (`:766`), a recursive copy calls itself and stays out; with it cut, a copy
  calls the original and is taken at a tail site or with one leaf. Under
  `:765` (b) fewer copies exist. The rule, the seat and the gate stand; the
  pinned count moves. §6 had made `X10` a build prerequisite, which would have
  parked this row behind those two calls for nothing it reads; now a seat
  order.
- **No phantom.** No pool-wide count, splice, deletion or inliner exists in
  `lib/`; `rmap-block` has one caller, `specialize-raw`, which nothing on the
  shipping path calls. Band `UNASSIGNED` is right, and the next free number is
  past `E273`. Both packet rows carry the catalog's seven cells and the
  ledger's five.
- **Check 6 does not apply.** X11 is a compiler pass over the compiler's own
  IR. It adds no primitive that builds, formats, parses, frees, indexes or
  crosses at run time, so no [[banks/attack-position]] shard reaches it. A
  crossing call moves with the callee's body and is neither added nor
  removed, so the port gate at emit still sees it
  (`lib/lowering/compile-all.chiral:51`), and the `->`/`=>` membrane was
  judged by the kernel before the pool exists. Its hazards are a miscompile,
  held by the value check (`enforcement/N23`, `N43`), `ck-fn` and the
  mutants, and the frame growth of F1.

**FIXes made here.**
- §2 and Shape A: `front-load` and `front-round` cited at
  `compile-front.chiral:262-271`, which is `peel-def`; they are `:511-520`.
  `term->ncore`'s refusal cited at `:172`; the fall-through is `:173`.
- §4: "a binding used once duplicates nothing" cited at
  `records/findings.md:1171`; it is `:1183`.
- §2: a frame row in the seam table; the `B5` row and the prior art name
  `X18`; a note that 248 is a site-by-site count and the pool's depends on
  order; the research the audit found owed.
- §3 item 2: the renaming's three soundness conditions. Item 5: a caller that
  fails to erase refuses the inline. Item 6: the entry name is threaded, since
  no back entry takes it. The termination paragraph: the self-call as a site,
  the unpruned cycle, the re-read on the current pool, a fixed visit order.
- §4: "the result is never larger than its input" narrowed to code, with the
  frame marked for F1.
- §5: "sits where `N23`'s evaluator runs" made exact; question 4 from "held
  by no row" to `DEFERRED(emitted-speed/X18)`; question 14 from "residue",
  outside the closed set, to RESOLVED on the amended requirement; question 3
  carries the F1 mark; question 7 states the re-read.
- §6: `X10` from build prerequisite to seat order; the size counts the two
  files the entry threading touches; the ledger row gains the partial-map
  mutant; the catalog row names `X18`.
- §7: R-a and R-c discharged, R-b in part, with what remains.

**FLAG.**
- **F1, the frame an inline adds to a recursive caller.** The rule is
  budget-free because a one-site inline copies no code. It does copy frame:
  this backend gives every register its own slot and reserves `nregs` of them
  in the prologue (`mach.chiral:43-45`, `:73`), so splicing a callee adds its
  slots to the caller's frame. Where the caller recurses through a non-tail
  call, every level carries them. On the compiler, 105 of the 248 taken sites
  land in such a caller (an SCC with a non-tail edge, by the source census), in
  chains such as `check-let3` into `check-let2` into `check-let` into
  `check-body`, which recurses with `check`. A tail-recursive loop reuses its
  frame, so K2's probe (`s-round` into `go`) and requirement 7 are unaffected
  under every option below. Both compilers that pin the one-site rule guard
  this case on it: GCC's called-once stage refuses on its stack-frame growth
  limit, and LLVM refuses a callee allocating more than 1,024 B of stack into a
  recursive caller, whatever the sole-call bonus (§2 prior art, fetched
  unpinned). The compiler runs under `ulimit -s unlimited` and user programs
  under the default 8 MB, where `X13` already measured an exit 139. Question:
  what does X11 do at a site whose caller recurses non-tail?
  (a) Take it, as designed, and measure the stack: the gate adds the
  compiler's peak stack with the pass off and on.
  (b) Refuse it, a structural test with no number, which keeps the rule
  budget-free and leaves those sites, 105 on the compiler, to `X15`, the row
  that already carries a cost grade.
  (c) Bound the growth by a frame limit, as GCC and LLVM do, which puts a size
  budget into the row whose cell says none is consulted.

**Research owed.** Pin GCC's `caller_growth_limits` and the called-once path
through `can_inline_edge_by_limits_p` (`gcc/ipa-inline.cc` at
`releases/gcc-14.2.0`, sha256 `1a9b66330c654068…`) and LLVM's
`TotalAllocaSizeRecursiveCaller` check (`llvm/lib/Analysis/InlineCost.cpp` at
`llvmorg-18.1.8`, sha256 `27f3defa37626e62…`; `InlineCost.h`), as a `research`
row beside `FD-51` §2, whose "unconditional" these qualify.

**Next step.** F1 to the author, or to `reconcile`; then a DESIGN re-audit,
which mints on PASS.

⚑ *2026-11-09, the rescope.* F1 is not answered. The session, for the
performance wave the author asked for on 2026-11-08, takes option (b)'s
structural refusal for now, without its hand-off to `X15`: the 115 sites at `074481a2`
stay calls under §3 item 4 and §5 question 15, counted by the gate, and
`records/author-calls.md:767` is deferred to after `E301`. `E301`'s design
states the condition (`docs/arcs/parts/emitted-speed-X19.md` §5e): once it
ships, an inline into a recursive caller grows the frame only by spill words
beyond the callee-saved registers, so `:767` is re-asked on that frame, with
peak stack measurable then, or dissolved. Nothing in the pass keys on `E301`:
the refusal stays until `:767` is ruled. The block on F1 is lifted by the
rescope. The research above is still owed (`records/findings.md` holds no
row for `caller_growth_limits` or `TotalAllocaSizeRecursiveCaller`, grepped
2026-11-09); the refusal has the shape of LLVM's recursive-caller guard,
widened from a direct self-call to a cycle, narrowed to non-tail recursion,
and with no byte threshold (§2 prior art, where the pins are now cited). Next: a DESIGN re-audit of the rescope's delta, which mints on
PASS.

## 9. Design re-audit, 2026-11-09

`pipeline-audit` at DESIGN level, at `70dcdc03`, scoped to the rescope's ⚑
notes. **Verdict: PASS.** Minted as `E306`. No file under `lib/` or `prog/`
differs between `074481a2`, where the rescope measured, and `70dcdc03`.

**Census re-run**, once, under `tools/contain/contain.sh -m 1024 -t 600`: the
rescope's instrument (`census.py` with `OC=1`, in session `294b32ac`'s
scratchpad `x11r/`) over `chirality_blob_file lib:prog prog/compiler.prog`
built at `70dcdc03`, 21,859 lines and 1,060,315 B, byte-identical to the
rescope's blob. It printed 1,911 defs, 1,728 reachable, 452 one-site
functions, 116 tail, 147 non-tail one leaf, 189 non-tail multi-leaf, 263
tail or one-leaf, **115 refused (66 tail, 49 non-tail)**, 148 taken, every
figure of §5's right column. The instrument's cycle test is the one §3 item 4
now states: a component of two members or more, or one with a self-edge, and
a non-tail edge with both ends inside it.

**What holds.**
- **The test is F1's case and no wider.** A caller outside every cycle has one
  activation on the stack at a time; a tail-only cycle replaces its frame at
  each step, since a tail pair lowers to `i-call; t-ret`
  (`lib/lowering/upper/lower.chiral:384-395`) and emits as `mov rsp, rbp;
  pop rbp; jmp` (`lib/lowering/x64/mach.chiral:1075-1081`). Today's demotion
  past six arguments (`lib/lowering/mach/emit-core.chiral:427-433`, `:441`) is
  a call that stacks, and reading the flag through `tail-call-of` on the `NFn`
  counts it non-tail, so the test refuses it. Under `E266`'s area it stays a
  jump and the count re-pins (§6).
- **A named limit the gate measures.** The catalog row states the refusal and
  its 115; the ledger row carries the refusal count pinned at build beside the
  inline count, two refused fixtures (a tail site and a one-leaf non-tail site
  in a caller that recurses non-tail), and two mutants with predicted red
  sets. The limit cannot grow unseen: a wider test raises the pinned count.
- **`E301` both ways.** What `X11` gains is the re-ask of `:767` on a frame of
  spill words and the O10 interaction; nothing in its build reads a
  placement (§6, size).
- **§8's PASS conditions did not regress.** Termination by the pool's size
  under deletion, with the count and the self-site test re-read on the current
  pool, stands in §3 and question 7, beside `FD-51` §3's ancestor check
  (`records/findings.md:1185`), which returns only with `X15`. The use count
  the tree lacks (`optimize.chiral`'s `dead` answers "used at all") is computed
  as §3 item 1 says, `block-calls` totalled over the pool. The renaming's
  three conditions, the re-erasure refusal, the entry threading and the seat
  order are unchanged.
- **Decision discipline.** `:767` stays `unreviewed`; the refusal keeps
  today's call at every contested site and decides none of its options.
  Question 15 defers to `E301`, minted at `design` (`docs/elements/ledger.md:554`).

**FIXes made here.**
- Tier: the rescope cited a line of the session's dispatch queue as the author's
  direction in three places. The cited line is session text under the author's
  instruction to pick six performance items, and quotes no ruling on `X11`.
  The verdict paragraph, question 15 and §8's note now read the rescope as the
  session's interim, with no `.planning/` citation.
- §3 item 4: "a component that holds a non-tail `i-call`" read on every
  singleton refuses any caller with a non-tail call. Made exact: a cyclic
  component, an edge between two members. The tail flag is read on the `NFn`,
  with the demotion stated; the citation widened from `:434-441` to
  `:423-446`; the frame argument cited.
- §3 item 4: "under inlining it only gains sites" is stronger: the refused set
  is invariant under every admitted inline, proved in place. The ledger row's
  mutant "the test computed once before the pass" was therefore equivalent:
  no fixture can show it. Replaced by a mutant that counts every non-tail call
  a member holds, convicted by the pinned count and by `go`'s call to
  `s-round`.
- §2 prior art: the owed research is in the pins (GCCIPAINLINE:269, :557,
  :2615-2617; LLVMINLCOST:162-166, :2810-2812, :2926-2931), and LLVM's guard
  reads a direct self-call only. The catalog row cites it as the refusal's
  precedent.
- §6: Phase 107 named; `E301` stated as no dependency; `E266`'s effect on the
  pinned count stated. §5's limit: the source census reads tail syntactically,
  the pool through `tail-call-of`.

**Residue for the session.**
- The roster cell at `docs/arcs/emitted-speed-arc.md:337` carries the
  2026-11-07 rule and not the rescope's refusal.
- If the rescope is to cite an author direction, the session records it in
  `records/author-calls.md`, appended, as it did for `:621` and `:629` on
  2026-11-08.
- The `FD` row beside `FD-51` §2 on the two stack guards, from the pins above.

**Next step.** `design-to-spec` on `E306`.

⚑ *2026-11-09, pin landed:* FD-197 corrects the precedent this design leaned on. GCC's called-once stage keeps its stack guard (a merged frame past 256 B, eleven times the largest frame on the chain, or the caller's own estimate) and caps the callee at 4000 insns and loop depth 6, so FD-51 §2's "no size budget" overstates GCC; it never asks whether the caller recurses, so it would admit most of the 115 refused sites. LLVM's sole-call bonus only lowers the cost and its stack refusal fires past 1024 B of callee allocas only when the caller calls itself directly, admitting 52 of the 115. rustc has no called-once rule and refuses a callee that can reach its caller, 49 of the 115. The rescope's cycle test is therefore stricter than every published guard; the SPEC audit weighs whether a byte measure replaces it once E301 lands, and the mint packet's precedent sentence reads FD-197, not FD-51 alone.
