---
row: emitted-speed/X22
arc: emitted-speed
title: contification: a function whose every call returns to the same continuation becomes a checked continuation of that site and its calls become jumps, with no copy of its body and no count of its uses; a function called from one site is the common case, so this takes `X11`'s slice structurally. It consumes the checked continuation primitive of `records/author-calls.md:775` once ruled, and `X12`'s re-check covers it. Fluet and Weeks's contification by dominators (MLton) is cited at FD-183 and unpinned; MO196 pins it. **Blocking condition**: `:775` ruled, MO196
kind: law
origin: new
req: 2, 7
status: blocked
updated: 2026-11-18
---

# emitted-speed/X22: contification by dominators over return locations, on the typed pool, onto `E319`'s checked continuation

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict in one paragraph.** A real delta, one element. A pass on the typed
pool, after `E318`'s seat and before `E264`'s, builds MLton's return graph over
the pool (a root, every function, every non-tail call site as a continuation),
takes its dominator tree, and contifies every function whose dominator closest
to the root is a continuation or a function other than the root. A function
entered from one site is moved into that site: its parameters renamed to the
site's sources, its registers past the host's, and the caller's rest bound as
one `E319` continuation when the moved body returns from two leaves or more. A
function entered from several sites, a tail-recursive loop or MLton's `h` case,
becomes an `E319` continuation with its parameters, bound in one recursive group
at its return location. Every call to a contified function becomes a splice or a
jump and the function leaves the pool. Measured on the compiler at `bacbaf98`:
671 of 1,499 reached functions and 213 of 269 reached constants, against `E306`'s
148 and 213; ChaCha's block, 8 of 16 functions and 18 of at least 765 calls per
block; the neuron loop, every pool function on its path. ⚑ **One NEEDS-AUTHOR,
raised by the DESIGN audit (§7):** the frame of a recursive host, question 5,
whose resolution by build order does not hold while `rd-param` stays reachable
(`records/author-calls.md:776`, `unreviewed`).

## 1. The obligation

- **The row:** a pool function whose every call returns to one location stops
  being a function: its body moves to that location, each call becomes a jump
  or a splice, nothing is copied, and the compiler still reproduces itself.
  `records/author-calls.md:781` (ruled (a)) makes this row carry `X11`'s slice,
  its probes, censuses and gate rows, and count a zero-argument call as a call.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], both halves: "A
  transformation this tree has already written, or one every surveyed compiler
  ships, reaches the shipping path, and what it did to the emitted code is read
  out of the emitted code" (`docs/arcs/emitted-speed-arc.md:304-306`), the second
  half being the five-step probe emitting fewer `call`s to pool functions than its
  step mappings (`:310-313`). Requirement 2, "Every transformation this arc adds
  is graded alone before it ships" (`:261`), through `E280`'s switch.
  Contification moves no allocated byte (§2, every subject's heap figure
  unchanged by construction), so requirement 1's observable is out of its
  reach, and this design reads 2 and 7 as `X11` did. The roster row's req
  column read `1` when this was written and reads `2, 7` since `ab0ae9ac`.
- **Goal:** [[goals/emitted-speed]] condition 1, which requirement 7 measures
  toward and cannot grade (`docs/arcs/emitted-speed-arc.md:313-320`).
- **Rulings it sits under.** `records/author-calls.md:781`, ruled (a): `X22`
  supersedes `X11` (`E306`). `:775`, ruled: the continuation is `E319`, a
  primitive of the lower level, and its consumers include this row. `:767`,
  dissolved by `:781`: its premise, a contified body's registers in a recursive
  caller's frame, moves here by `:781`'s ruling; the dissolution cell adds that
  it dissolves once `E301` lands, a session's gloss with no author quote, which
  §7 finds does not hold. `:760`, ruled (b),
  scoped to optimisation passes: every pass is re-checked after it.

## 2. What the tree holds

Measured 2026-11-18 at HEAD `bacbaf98`, `bin/chirality-bin` sha256 prefix
`5c559476497caa011f07296f`. The working copy carries other sessions' edits to
`tools/test/run-tests.sh` and untracked peel-index files; nothing here reads
them. Probes ran under `tools/contain/contain.sh -m 1024 -t 900`, peak 34 MB;
they are archived in `records/probes/session-5ac3cc62-x22.tar.xz`, under `x22/`
(`dom.py`, `census-final.txt`, the subjects in `p/`).

- **Bank:** none names inlining, contification or a call graph; `X11` §2
  grepped [[banks/INDEX]] and built none, the concept being one pass over one IR
  with one analysis (`docs/arcs/parts/emitted-speed-X11.md:102-108`). The same
  holds here. The control shape this row produces is `E319`'s, whose home is a
  definition and needs no bank (`docs/arcs/parts/lowering-and-emit-LE52.md:41-47`).

### The seams and forms the pass reads

| what exists | where | rung | reached by |
|---|---|---|---|
| typed SSA: a `Block` is instructions and one terminator; `i-call` carries `dsts`, `f`, `srcs`, `tys` since `E263` | `lib/lowering/tal/ssa.chiral:27-37`, `:40-43` | IMPLEMENTED | the lowering, `ck-fn`, `eval`, `fold`, erasure |
| a tail call is `i-call (r) f xs` followed by `t-ret (r)` | `tail`, `lib/lowering/upper/lower.chiral:390-401` | IMPLEMENTED | every lowered tail position |
| a bare global reference lowers as a zero-argument `i-call` | `lc-global`, `lib/lowering/upper/lower.chiral:296-302` | IMPLEMENTED | every top-level constant read |
| the pool after `prune-fix`, at both back entries; `block-calls` lists a block's callees with multiplicity | `lower-defs` `lib/lowering/compile-back.chiral:278-281`; `back-program-x` `:433`, `:443-445`; `block-calls` `:162`; `prune-fix` `:218` | IMPLEMENTED | `E318` and `E264` both place themselves here (`docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md:109`, `:58-63`) |
| nothing prunes the pool by reachability: an unreached def stays, with its calls | `prune-fix` drops only a function naming a missing callee (`compile-back.chiral:209-224`); `lowering-and-emit/LE30` is the open row | absent | none |
| register renaming over a block | `rmap-block`, `lib/lowering/upper/optimize.chiral:227`; `prepend` `:124` | built; called by `specialize-raw` and `erase-fn` | `E318`, `E265` |
| a liveness walk, a register set per block | `uses-instr` `optimize.chiral:150`, `uses-instrs` `:163` | IMPLEMENTED | `dead`, off the shipping path |
| the checked continuation: a recursive group bound at a terminator, each entry declaring parameters and reads, each body checked under exactly its entry, a jump checked against it, at most six parameters refused by name at erasure, a jump lowered to loads, stores and a `jmp` | `E319`, `docs/elements/ledger.md:572`; design `docs/arcs/parts/lowering-and-emit-LE52.md:306-321`, `:353-356`, `:387` | design, zero code | `X18`, `X20`, this row |
| `E319`'s build order: after `E301`, whose files its certificate half extends | `docs/arcs/parts/lowering-and-emit-LE52.md:390`, `:393` | design | |
| the per-pass switch: `Pass`, `pass-on?`, `pass-set.sh --grade`; `E264` takes tag 4, `E318` tag 5 | `docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md:112` | specced (`E280`) | |
| the census: `ck-fn` over every TFn a pass rewrote, from outside the compiler's closure | `prog/optimizer-census.prog`; `E318` SPEC `:111`, `:113` | built, run by hand | `tools/test/opt-census.sh` |
| `ck-fn` on the shipping path | absent: PRB-70 keeps `lowering/tal/check` out of the closure (`lib/lowering/compile-back.chiral:229-249`); the call site is `enforcement/N8`'s (`docs/arcs/enforcement-arc.md:562`) | absent | |

### Probe 1: the return graph and its dominators, on the compiler

`dom.py` (`x22/` in the archive above) over `chirality_blob_file lib:prog
prog/compiler.prog` (22,376 lines). It reads the blob as `X11`'s `count.py` and
`shape.py` did (`records/probes/session-5ac3cc62.tar.xz`, `x11/`), extended to
`cond` and `do` arms, a call to a constant as a non-tail zero-argument call, and
a `declare`d type for arity. It builds the graph of MLton's `contify.fun`
(MLTONCONTIFY:298-305): Root to the entry, Root to every continuation, Root to
every unreached def, a tail call an edge from caller to callee, a non-tail call
an edge from its continuation to the callee. Two additions for this tree: every
def's calls count, reached or not, since the pool keeps unreached defs and their
calls; and Root to a function with more than six runtime parameters and two or
more sites (§5 question 6). The source census also roots the 37 reached
functions referenced as values, standing in for `$apply`'s dispatch, which the
pool reaches by ordinary calls; the pass's graph has no such edge, so on this
count the census is conservative. `A(f)` is the ancestor of `f` whose immediate
dominator is Root (MLTONCONTIFY:310-313). The dominators by Cooper, Harvey and
Kennedy's iteration.

| count | value |
|---|---|
| defs; reached from `compile-main` | 1,951; 1,768 |
| reached functions, the entry included; reached constants | 1,499; 269 |
| **functions contified** | **671** (44.8%) |
| of them entered from one site: tail; non-tail one leaf; non-tail two leaves or more | 461: 136; 142; 183 |
| of them entered from several sites: a tail-recursive loop; MLton's `h` case | 210: 182; 28 |
| placed at a continuation; placed at the top of a function | 508; 163 |
| one-site functions the analysis leaves | 0 |
| **constants contified**, each read at one site | **213** (200 at a continuation, 13 at a tail read) |
| functions made roots for more than six parameters at two sites or more | 23, of which 12 the analysis would otherwise contify |
| one-site functions of more than six parameters (moved, no parameter carried) | 20 |
| static call sites in reached code; of them to a contified callee | 5,601 (4,369 non-tail, 1,232 tail); 1,163 (651 non-tail, 512 tail) |
| under MLton's `Reach` guard, an unreached def's calls not counted (`POOL` unset), the arity roots kept | 716 functions, 220 constants: 45 and 7 more, the cost of question 4 |

Re-run by the DESIGN audit at `ac57381c` from the archive (`WIDE=1 POOL=1`,
contained, peak 41 MB): every figure above reproduces, and a set-based
dominator computation written independently of `dom.py` agrees with its
Cooper, Harvey and Kennedy immediate dominators at all 6,623 nodes.

MLton's compiler, first round, under the same analysis: 4,749 of 9,921
functions (FLUETCONTIFY:2051), 47.9%.

### Probe 2: `X11`'s census, carried and re-derived

`X11` measured 452 one-site functions at `074481a2`, split 116 tail, 147
non-tail one leaf, 189 non-tail two leaves or more, and 115 of the 263 tail or
one-leaf sites refused for a caller in a cycle holding a non-tail call
(`docs/arcs/parts/emitted-speed-X11.md:443-446`, `:740-742`). The rescope's
instrument, `census.py` in `x11r/`, is in no archive: `tar -t` over every file
in `records/probes/` lists no `x11r/` path, though `records/author-calls.md:781`
and `E306`'s SPEC header place it in `session-294b32ac.tar.xz`. The figures
re-derive with `dom.py` at HEAD; the tree grew from 1,911 defs to 1,951 and the
walk reads `cond` and `do` arms as tail.

| `X11`'s row, at `074481a2` | at `bacbaf98`, `dom.py` | under `X11` | under this design |
|---|---|---|---|
| one-site tail, 116 | 136 | taken, spliced | taken, moved; no continuation |
| one-site non-tail one leaf, 147 | 142 | taken, spliced | taken, moved; the caller's rest placed in the one leaf |
| one-site non-tail two leaves or more, 189 | 183 | refused, for want of a join | taken, moved; the caller's rest one continuation, each leaf a jump |
| caller in a non-tail cycle, 115 of 263 | 127 of 278 (228 of all 461) | refused until `E301` | taken: this element builds after `E301` (§5 question 5) |
| entered from several sites | 210 | outside the rule | taken, a continuation with parameters, 12 more left calls by arity |
| constants read once | 213 | taken, 213 (`E306` SPEC `:134`) | taken, 213 |
| **taken, reached** | | **361: 148 functions, 213 constants** | **884: 671 functions, 213 constants** |

### Probe 3: ChaCha20's block

`sA` of `tools/bench/crypto-kernel.sh:75-80` rebuilt as `p/sA.prog`, compiled and
run: `sA-block-alloc 5776000 sink=9`, the 5,776 B per block of
[[benchmarks/crypto-kernel-allocation]]. 16 reached functions, 8 contified:
`cc-args-ok`, `block-init`, `rounds` (a loop, at its site in `chacha-block`),
`dround` (into `rounds`), `st-add`, `st-bytes` (tail), `lp` (a loop) and `bk-say`;
6 constants (`C0` to `C3`, `bk-key`, `bk-nonce`). Kept: `qround` (8 sites),
`add32` (20), `rotl32` (4), `cc-u32` (11), `cc-at` (6), `M32`, `cc-empty`, `and`,
and `chacha-block`, whose second site is `chacha-xor`'s, unreached in `sA` and
present in the pool. Per block the pass removes 18 non-tail calls (`cc-args-ok`,
`block-init`, `C0` to `C3`, `rounds`, `st-add`, ten `dround`) and turns 11 tail
calls into local jumps (ten of `rounds` to itself, `st-bytes`), against at least
765 calls kept (`qround` 80, `add32` 336, `rotl32` 320, `cc-u32` 11, and `M32`'s
reads inside them). At about ten instructions a boundary
(`docs/arcs/parts/emitted-speed-X11.md:150-151`) that is about 290 of the
57,177 instructions a block retires ([[benchmarks/crypto-kernel-allocation]]
§4). ChaCha's calls sit in `qround`, `add32` and `rotl32`, each returning to many
locations, which no analysis contifies (FD-201's bearing) and which are `X15`'s.

### Probe 4: the neuron loop

`rmw` of `tools/bench/neuron-loop.sh:54-62` rebuilt as `p/rmw.chiral`, compiled
and run: `bytes=560000000 sink=982000000`, 56 B per update over 10,000,000, exit 0
under an 8 MB stack. All four reached functions besides the entry are contified:
`go` (a loop of six runtime parameters, into `compile-main`), `say`, `step` and
`wrap` (both two-leaf, at their sites in `go`). Per update the pass removes both
pool calls on the path and turns `go`'s self tail call into a local jump; the
`Pool` reads and writes are port routines outside the pool. No allocated byte
moves. ⚑ `go` runs under 8 MB, so its tail call is a tail call today and it
carries six words; `emitted-speed/X13`'s "seven arguments" counts the `q=0` `n`
(`docs/arcs/parts/emitted-speed-X13.md:28-29`).

### Probe 5: K2's five-step probe

`X11`'s `p/sep.chiral` (`records/probes/session-5ac3cc62.tar.xz`, `x11/p/`):
every one of its 8 functions is contified. `go` is a loop at its site in
`compile-main`, `s-round` moves into `go`, the five steps into `s-round`, `sum5`
into `compile-main`. The probe's four `call`s and tail `jmp` of 2026-09-23
(`docs/arcs/parts/crypto-primitives-K2.md:132-135`) become no call to a pool
function, the loop's back edge a local `jmp`.

### Prior art

`records/findings.md` FD-201 pins the mechanism and its share. Contification
"turns a function that always returns to the same place into a continuation"
(FLUETCONTIFY:9) and "does not duplicate code - it only moves code"
(FLUETCONTIFY:334-335). The graph and the analysis are MLton's
(MLTONCONTIFY:298-313); the dominator analysis is maximal among the safe
analyses of the paper's framework, contifying "any function that is contifiable
by any other approach expressible in our framework" (FLUETCONTIFY:124-126,
Theorem 9 at :1886), where the call analysis fails on a function called from
more than one place (FLUETCONTIFY:1393-1394). The theorem is over MLton's graph,
whose edges leave reached functions only (MLTONCONTIFY:303-304); the two roots
this tree adds (Probe 1) take a graph the theorem does not cover, and their cost
against it is measured: 45 functions and 7 constants for unreached defs' calls,
12 functions for the arity roots. The pass cost about 2%
of compile time and at most 4% (FLUETCONTIFY:2092-2093), and MLton's compiler
ran in 0.72 of its uncontified time (FLUETCONTIFY:1761-1770). MLton runs it three
times: after its leaf inliner (MLTONSSA:50-53, `contify1` at :54), then before
and after its non-recursive inliner (:90-95). Kennedy reaches the same set by a local rewrite iterated
to a fixpoint (KENNCPS07:1646, :1663) and GHC by an occurrence fact
(JOINPLDI17:1429-1432). FD-183 carries the join's typing, TAL's register-file
precondition (TALTOPLAS:201). FD-51 and FD-197 carry the inliners `X11` stood
on; FD-197's stack guards are the frame premise of question 5. FD-200 finds no
pinned compiler re-checking quantities through its pipeline, and FD-201's NOT
FOUND finds no source proving contification preserves a linearity check. No new
query was run. **Owed, unpinned:** Cooper, Harvey and Kennedy's "A Simple, Fast
Dominance Algorithm", which `dom.py` runs; MLton's own choice, Lengauer and
Tarjan, is pinned (FLUETCONTIFY:1965, MLTONCONTIFY:418), and the SPEC picks one.

## 3. The delta

Subtracting §2:

1. **No pass computes a return location.** Nothing in the tree builds a call
   graph over the pool or a dominator tree; `block-calls` lists callees per
   block and nothing totals them.
2. **Nothing moves a body into a site.** `rmap-block` renames, and no walk
   places a callee's block at a call or rewrites its leaves.
3. **No producer of `E319`'s forms on the pool.** `X18`, minted `E320`
   (`docs/elements/ledger.md:573`), produces them in the lowering
   (`docs/arcs/parts/emitted-speed-X18.md:441`); a pool pass needs the
   reads of a continuation computed from a block, which the liveness walk gives
   as a set and the entry needs with types.
4. **No seat.** The pool between `E318`'s seat and `E264`'s holds no pass that
   deletes a function.
5. **No gate.** `E306`'s Phase 107 was named and never registered
   (`tools/test/run-tests.sh` runs to Phase 100); its rows carry over with L2,
   RT and RN inverted (§6).

The primitive itself is `E319`'s, the switch `E280`'s, the re-check on every
compile `enforcement/N8`'s, the grade re-check `enforcement/N84`'s.

**Verdict:** a real delta, items 1 to 5.

## 4. The shapes

Three forks: the analysis, the form a contified function takes, and the frame
premise `:767` hands this row.

### Which functions

#### Shape A1: the call analysis, a function with one call site
- **Form:** `X11`'s count, every one-site function taken.
- **Costs:** the cheapest test, a count per callee.
- **Forbids:** the 182 tail-recursive loops entered from one site and the 28
  `h` functions, each with two sites or more and one return location (Probe 1);
  `K2`'s `go` stays a function. FLUETCONTIFY:1393-1394 names the failure.

#### Shape A2: the dominator analysis over return locations
- **Form:** MLton's graph and `A_Dom` (MLTONCONTIFY:298-313).
- **Costs:** a graph over every pool function and every non-tail site (1,951
  defs and 4,369 reached non-tail sites on the compiler) and one dominator
  computation, about 2% of compile time in MLton (FLUETCONTIFY:2092-2093).
- **Forbids:** on MLton's graph, nothing any other safe analysis takes
  (FLUETCONTIFY:124-126, Theorem 9 at :1886). On this tree's graph, what its two
  added roots cost against that: 45 functions and 7 constants an unreached def
  also calls (question 4), and 12 functions past six parameters (question 6).

#### Shape A3: Kennedy's local rewrite, iterated
- **Form:** a function all of whose occurrences are applications with one
  continuation becomes a continuation, repeated to a fixpoint (KENNCPS07:1646,
  :1663).
- **Costs:** a rewrite over local function bindings, repeated until nothing
  moves. The pool holds top-level functions, MLton's shape, and has no local
  function binding for the rule to read.
- **Forbids:** nothing at the fixpoint; each round re-walks the pool.

### What a contified function becomes

#### Shape P1: every contified function a continuation with its parameters
- **Form:** each becomes a `Cont` with its parameters, entered by a jump with
  moves, bound at its return location.
- **Costs:** a load and a store per parameter at every entry, 1,771 parameters
  over the 671 on the compiler; every one-site function with more than six
  parameters refused by `E319`'s limit, 20 on the compiler.
- **Forbids:** those 20; and it pays moves `X11`'s splice did not.

#### Shape P2: one entry moved, several entries a continuation
- **Form:** a function entered from one site is moved into it: parameter `i`
  renamed to the site's `i`th source, every other register past the host's
  `nregs`, as `X11`'s splice (`docs/arcs/parts/emitted-speed-X11.md:471`). At a
  tail site its leaves stay returns. At a non-tail site the caller's rest is
  placed in the one leaf, or, with two leaves or more, bound as one continuation
  `K` whose parameters are the call's `dsts` and whose reads are the registers
  the rest reads and does not define, and each leaf jumps to `K`. A function
  entered from several sites becomes a `Cont` with its parameters and with
  `K`'s reads as its own, bound in one recursive group at its return location
  (`LE52`'s Shape R2, `docs/arcs/parts/lowering-and-emit-LE52.md:196-206`).
- **Costs:** two placements in one walk; a free-register walk for `K`'s reads.
- **Forbids:** a several-entry function past six parameters, 12 on the compiler,
  which stay calls (question 6).

#### Shape P3: one entry moved, several entries left calls
- **Form:** P2's first half alone.
- **Forbids:** the 210 several-entry functions, A1's loss under A2's analysis.

### The frame of a recursive caller

#### Shape F1: refuse a host in a cycle holding a non-tail call
- **Form:** `X11`'s rescope (`docs/arcs/parts/emitted-speed-X11.md:30-44`).
- **Forbids:** 228 of the 461 one-site functions on the compiler, and the
  premise it guards does not hold where this element builds (F2).

#### Shape F2: take them, ordered after `E301`
- **Form:** no test. `E319` builds after `E301`
  (`docs/arcs/parts/lowering-and-emit-LE52.md:390`, `:393`) and this row consumes
  `E319`, so no build of this element meets the slot-per-register frame
  (`lib/lowering/x64/mach.chiral:43-45`) `:767` was asked about.
- **Costs:** a fixture whose recursive host must still run under a fixed stack
  with the pass on, so a frame that grows past it fails the gate.
- **Forbids:** nothing.
- ⚑ **DESIGN audit: the premise does not hold.** `E301` landing leaves shipping
  emission unchanged (`docs/elements/specs/E301-rd-packed-SPEC.md:174-175`); its
  step 5, `rd-packed` as the shipping default, waits on
  `records/author-calls.md:776`, `unreviewed` (`E301` SPEC `:488-490`); and every
  option `:776` lists keeps `rd-param`, at least for the audit and DDC profiles
  and for a def whose certificate is refused (`E301` SPEC `:437`). So a build of
  this element after `E301` still meets the slot-per-register frame. Under
  `rd-packed` the frame is sized by spill slots and a moved body's spills still
  sit in a recursive host's frame, so order bounds the growth and does not
  remove it. Question 5 is NEEDS-AUTHOR (§7).

## 5. The call

- **Chosen:** A2, P2, F2.
- **A2**, because it is the maximal safe analysis on the graph it is given
  (FLUETCONTIFY:124-126, :1886), it takes 210
  functions on the compiler that A1 leaves, `K2`'s `go` among them, and the pool's
  flat top-level functions are the shape its graph is defined over, which A3's
  local rule is not.
- **P2**, because a one-entry function needs no parameter: its sources are live
  registers at its only entry, so renaming costs no move and refuses none of the
  20 wide one-site functions, and a several-entry function needs its parameters
  because each entry passes different sources.
- **F2**, because the premise is the frame `E301` retires and the build order
  already puts `E301` first; `:767`'s dissolution is met by order. ⚑ Withdrawn
  as RESOLVED by the DESIGN audit: `E301` does not retire the frame on landing
  (Shape F2's note); the fork goes to the author (question 5, §7).

### The pass

1. **The graph.** Over the input pool: Root to the entry; Root to every function
   not reached from the entry; Root to every function named outside the pool's
   TFns (none on the compiler; the census prints the count); Root to a function
   of more than six runtime parameters with two sites or more; for every
   function, a tail pair an edge from it to the callee, and a non-tail `i-call`
   (a zero-argument one included) a fresh continuation node, an edge from Root
   to it and from it to the callee. Calls inside an existing `t-cont`'s bodies
   (after `X18`) count at their own positions; a tail pair inside a body returns
   where the host returns.
2. **The analysis.** Immediate dominators from Root; `A(f)` the ancestor of `f`
   whose immediate dominator is Root, or Unknown when that is `f`'s own.
3. **The placement.** One walk over every Unknown function, recursive into what
   it places. At a non-tail site whose callee has `A` at this site, or a tail
   site whose callee has `A` at the host: a one-entry callee is moved (P2); the
   several-entry callees with this `A` form one group, at the site or at the top
   of the host's body, each jump carrying the call's sources as parameters. The
   moved and grouped bodies are walked in turn, so a function contified into a
   contified function lands inside it.
4. **The rewrite.** Each placed body's `t-ret` becomes a jump to `K` where `K`
   is bound, or the caller's rest substituted at the one leaf; each call to a
   grouped callee a `t-jump`. Entry types are copied from the host's register
   types at the site, so a `tt-lin` mark rides with a read once
   `lowering-and-emit/LE52` question 9's producer marks lowered binders, and
   `K`'s linear set is its marked reads.
5. **The pool.** Each contified function's `(TFn, NFn)` pair is dropped; each
   rewritten host is erased again by `erase-fn`, and a host whose erasure refuses
   keeps its input pair and every pair placed in it, counted as an erase refusal,
   want 0 on the compiler, so the fallback hides no defect.
6. **Termination.** One analysis over the input and one walk; each contified
   function is placed once and dropped. No fixpoint.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The analysis | RESOLVED: A2, the dominator analysis | FLUETCONTIFY:124-126, :1886, :1393-1394; Probe 1's 210 |
| 2 | The form | RESOLVED: P2 | Probe 1: 1,771 parameters, 20 wide one-site functions; `E319`'s six-parameter limit (`LE52` §5 question 5, `:387`) |
| 3 | The dominator algorithm | DEFERRED(the SPEC of this row's element) | MLton's Lengauer-Tarjan is pinned (FLUETCONTIFY:1965, MLTONCONTIFY:418); the iterative algorithm `dom.py` runs is owed research before the SPEC may choose it |
| 4 | Unreached pool functions | RESOLVED: roots, their calls counted, none dropped | the pool keeps them (`compile-back.chiral:209-224`); dropping is the reachability prune, `lowering-and-emit/LE30`. Probe 3's `chacha-block` stays a function for `chacha-xor`'s site. The cost against MLton's `Reach` guard, measured by the DESIGN audit: 45 functions and 7 constants on the compiler (Probe 1), recovered when `LE30` prunes the pool |
| 5 | A host in a cycle holding a non-tail call (`:767`'s premise) | ⚑ NEEDS-AUTHOR, raised by the DESIGN audit; was RESOLVED: taken (F2) | the dissolution at `E301`'s landing is the `:767` cell's gloss, and `E301`'s landing leaves `rd-param` shipping until `:776` rules and as a fallback under every option (Shape F2's note). Gate rows RT and RN run one fixture at a depth and size the SPEC would choose, so they show one host's frame and bound none on the compiler. The question is in §7 |
| 6 | A several-entry function past six parameters | DEFERRED(`emitted-speed/X20`) | `E319` refuses a seventh parameter by name and names a two-phase move as `X20`'s "if a loop measures the need" (`LE52` `:387`); this design measures the need, 12 on the compiler (7 loops, 5 `h` functions, listed by the DESIGN audit: `branch-finish`, `case-branches`, `check-tparams`, `con-check`, `emit-call`, `expr-con`, `probe-arms`, `solve-slots`, `tot-walk-arms`, `tot-walk-list`, `u-dsk-fam`, `u-globs`), 0 on ChaCha, the neuron loop and `K2`. `LE52` `:387`'s other route, values past six carried as reads redefined in place, does not reach them as `E319` stands: each entry passes different sources, the level has no register copy to put a source in a read's register, and at a loop's outer entry the source register may stay live in the host. Until then each is a root of the graph, so the analysis places nothing that depends on it, and the 12 stay calls that compute the right value. `X20`'s roster row does not yet carry this need (§6) |
| 7 | A one-entry callee whose body defines one of its own parameter registers, or takes one source register at two parameter types | RESOLVED: it takes the several-entry form, a group of one entered by a jump | renaming would let the body overwrite a caller register `K` reads; `ck-fn` admits a redefinition (`LE52` probe `p4`, `:506-507`); the lowering assigns parameters `0` to `k-1` and fresh registers above (`seed-env`, `lower.chiral:211-212`), so the census expects 0 and prints it |
| 8 | Seat | RESOLVED: after `E318`'s `csp-seat`, before `E264`'s `unbox-pairs`, at both entries | `E318` SPEC `:64-66` places contification after its seat and a copy is an ordinary TFn; `X11`'s seat before `E264` (`docs/arcs/parts/emitted-speed-X11.md:471`), since a moved body puts construction and case in one TFn (`X11` probe 1) |
| 9 | Order against `X15` | DEFERRED(`emitted-speed/X15`) | MLton runs contification after its leaf inliner (MLTONSSA:50-54) and again before and after its non-recursive inliner (:90-95). This seat precedes `X15`'s; whether the pass runs a second time after `X15`, as MLton's `contify3`, is `X15`'s design to decide, and `:781` gives `X15` the splice |
| 10 | Order against `X18` | RESOLVED: after `X18` (minted `E320`), serial on shared files | `docs/arcs/parts/emitted-speed-X18.md:441`. With `X18`'s switch off each `name$k` outline is a one-site function this pass takes; with it on there is none |
| 11 | Build order | RESOLVED: after `E319`, so after `E301`; after `E280`; `E318` and `E264` a pipeline order with no build order | `:775`; `LE52` `:390`, `:393`; `E318` SPEC `:58-66` |
| 12 | The type re-check `:760` directs | DEFERRED(`enforcement/N8`) | the census runs `ck-fn` over every rewritten host (`prog/optimizer-census.prog`, `E318` SPEC `:111`) from outside the closure; running it inside the compile is the wiring PRB-70 cut (`E318` SPEC `:67-83`); so the steps before shipping land with the switch off and the shipping step waits on `N8` |
| 13 | The grade re-check | DEFERRED(`enforcement/N84`), cited only | another lane's row, unminted (`docs/arcs/enforcement-arc.md:1691`). The pass moves code and copies none, so every binder's use count stands; that preservation is FD-201's inference and no pin proves it |
| 14 | `E264` through a continuation parameter | RESOLVED: outside this row | a product returned through `K`'s parameter crosses a jump; `E264`'s walkers gain `E319`'s arms under `E319`, and whether its facts read through a jump is `E264`'s |
| 15 | The `X11` refusal count `:781` asked to carry | RESOLVED: no refusal is built | question 5; the 127 sites are taken, and row C prints how many contified functions sit in such a host |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
`:781` and `:775` settle the subject, and the order against `X15` is that row's.
Question 5 needs the author (§7).

### Position sweep

Not applicable. The pass moves code inside the pool and builds, formats,
parses, frees, indexes and crosses nothing ([[banks/attack-position]]).

## 6. The mint packet

- **Elements:** one. The analysis, the placement and the rewrite constrain each
  other: the analysis decides which functions move, the placement where each
  lands, and the rewrite's forms are what the placement writes. `E306` is
  `superseded`, its number retired for good (`records/author-calls.md:781`).
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Contification over the typed pool: a function whose every call returns to one location becomes a checked continuation there, and its calls become jumps.** After E318's seat and before E264's, the pass builds MLton's return graph over the pool, Root to the entry, to every unreached function and to every function of more than six parameters with several sites, a tail call an edge from caller to callee, a non-tail call, zero-argument ones included, an edge from its own continuation node, and contifies every function whose dominator nearest Root is not Root. A one-entry function is moved into its site, parameters renamed to the sources and other registers past the host's, the caller's rest bound as one E319 continuation when the moved body has two leaves or more; several-entry functions become one E319 recursive group at their return location. Contified functions leave the pool and hosts are erased again. No size, quantity or budget is read and nothing is copied; the one number the pass reads is E319's six-parameter limit, a machine fact, and one entry against several picks the form | law | Fluet and Weeks, contification by dominators (ICFP 2001), MLton contify.fun (MLTONCONTIFY:298-313); Kennedy's contification by rewrites (ICFP 2007); GHC join points (PLDI 2017); FD-201, FD-183 | PAPER | requirement 7 of the emitted-speed arc, both halves, and requirement 2 through E280's switch. Measured at bacbaf98 by source census: 671 of the compiler's 1,499 reached functions and 213 of its 269 reached constants, against E306's 148 and 213; MLton's compiler 4,749 of 9,921. K2's five-step probe from four calls and a tail jmp to none. records/author-calls.md:781 (supersedes E306), :775 (consumes E319), :767 (its frame premise moved here, open at the DESIGN audit). Designed by emitted-speed/X22 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Contification on the typed pool: the return graph over every pool function (Root to the entry, to unreached functions, to functions named outside the pool, and to functions of more than six runtime parameters with two or more sites; tail pairs as caller-to-callee edges; every non-tail i-call, zero-argument included, a continuation node), immediate dominators, A(f) the ancestor whose idom is Root; one placement walk from the Unknown functions: a one-entry callee moved by rmap-block, parameters to the site's sources, other registers past the host's nregs, the caller's rest substituted at a single leaf or bound as one E319 Cont with the call's dsts as parameters and its free registers as reads, typed from the host at the site; several-entry callees as one t-cont group at their return location, entered by t-jump; a one-entry callee that defines a parameter register taking the group form; contified (TFn, NFn) pairs dropped, hosts re-erased, an erase refusal keeping the input pairs and counted; wired after E318's csp-seat and before E264's unbox-pairs at lower-defs and back-program-x behind E280's switch, the shipping step after enforcement/N8. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), rows as emitted-speed/X22 §6 lists; prog/optimizer-census.prog running ck-fn over every rewritten host with refused-new=0; BUILD RULE to its first agreement at C2 == C3 (docs/definitions/working-discipline.md:35-41) | SH |`
- **The gate.** Rows in `E306`'s form (`docs/elements/specs/E306-called-once-inlining-SPEC.md:454-466`), carried and extended; each fixture compiled with the pass off and on through `E280`'s switch, the listing read in the `e259` probe's form.

  | row | subject | want, pass on |
  |---|---|---|
  | K2 | `X11`'s five-step probe (`x11/p/sep.chiral`) | `compile-main`'s listing names no pool label in a `call` or `tailcall` and holds one local back-edge `jmp`; the 8 functions absent from the pool; output equal to pass-off's, `heap-allocated` equal; contified 8 |
  | T | a one-site callee at the caller's tail pair | no `tailcall` of it; callee absent; output right |
  | N | a one-site one-leaf callee at an inner site | no `call` of it; no continuation bound; callee absent; output right |
  | L2 | a one-site callee with two leaves at an inner site (inverted from `E306`) | no `call`; one continuation bound, each leaf a `jmp` to it; callee absent; output right |
  | H | `f` called once at an inner site, tail-calling `h` from two arms; `h` called nowhere else | `h` a continuation with two jumps; no `call` or `tailcall` of `f` or `h`; output right |
  | LP | a tail-recursive loop called from one inner site | a continuation with a back-edge `jmp`; callee absent; output right |
  | W | the same loop at seven runtime parameters, called from two sites | the loop keeps its label and its calls; the arity-root count 1 |
  | Z | a constant read at one site, a second read at two | the first absent from the pool, the second present with two calls |
  | RT, RN | a one-site callee at the tail pair, and at an inner one-leaf site, of a caller recursing through a non-tail self call, 100,000 levels deep (inverted from `E306`) | contified; the recursion completes under `ulimit -s 8192` with the pass on, as with it off |
  | S | an unreached function whose only site is itself, and an unreached pair `f -> g -> f` | compiles; output right; the self-only function present; `f` present |
  | P | the partial-map witness: the caller reads after the call a register number the callee also defines | output right |
  | P2 | a temporary defined before an inner two-leaf call and read after it, in no binder environment | the census's `ck-fn` accepts the host; output right |
  | LN | hand-built TFns given to the pass, since no lowered code carries a mark until `LE52` question 9's producer: a host holding a `tt-lin` register live across an inner two-leaf call, the callee taking a second `tt-lin` source; and the same callee as a several-entry loop | the moved body consumes the passed source; `K` and the group each declare the host's live linear register as a marked read; `ck-fn` accepts every rewritten host |
  | C | `prog/compiler.prog`'s blob at a pinned revision | contified functions, constants, one-entry, several-entry, arity roots and hosts in a non-tail cycle equal a `counts.tsv`; erase refusals 0; the census's `refused-new` 0; the live blob's counts printed beside, unpinned |

  | mutant | edit | red rows |
  |---|---|---|
  | MO | the pass left out of the probe's set | K2, T, N, L2, H, LP, Z |
  | MN | the call analysis in place of the dominators (A1) | H, LP, K2 (`go` stays), C |
  | MX | a several-entry callee moved at its first site | H, LP (emit refuses the missing label) |
  | MJ | a leaf left as a return where `K` is bound | L2, P2 (the caller's rest skipped, an output differs) |
  | MK | `K`'s reads from the binder environment alone | P2 (`ck-fn` refuses a read outside the entry), C |
  | MR | the call's `dsts` left unrenamed | N, P, K2 |
  | MP | the renaming over the parameters alone | P, K2 |
  | MD | a kept callee's pair dropped | W, Z (emit refuses the missing label) |
  | MA | the arity root removed | W (erasure refuses the seventh parameter by name), C |
  | MS | no Root edge for an unreached function | S (the self-only function or the pair dropped while named), C |
  | MU | the pass answering its input unchanged, in `opt-census.sh` | the census row alone |
  | ML | entry types read from the callee's declaration in place of the host's registers at the site, so the host's mark is dropped | LN (`ck-fn`: "jump: linear values unused at the jump differ from the entry") |

  Outside the phase: every suite subject's output equal with the pass off and on
  (`E280`'s grade); the census's `refused-new=0`; `tools/bench/crypto-kernel.sh
  trace` before and after on the six subjects, the byte columns unchanged and
  `instr` and the slot columns falling on `sA`, `sD`, `sR1` and `sF`; the
  self-compile's wall time, best of five, base and candidate interleaved.
- **Size:** about 400 lines of `lib/` over four files and a gate of about 535.
  Basis: a new `lib/lowering/upper/contify.chiral`, about 360 (the graph 50, the
  dominators 90 over `Map Str`, `A` 15, the placement walk 120, the free-register
  walk with types 45, renaming and the pool's drop 40); `compile-back.chiral` 15
  for the seat at both entries; `passes.chiral` 5; `prog/optimizer-census.prog`
  20. Gate: script 170, judge 150, 15 fixtures 215, LN's hand-built pool among them. `E306`'s rescope estimated
  200 and 200 for the narrower rule (`docs/arcs/parts/emitted-speed-X11.md:481`);
  `E319` carries the forms, walker arms, checker and emitter. The compiler's own
  emission moves at 884 sites, so the shipping build's first agreement is
  `C2 == C3`.
- **Related:** [[arcs/emitted-speed-arc]] `X10` (`E318`), `X11` (`E306`,
  superseded), `X15`, `X18` (`E320`), `X20`, `X23`; [[arcs/lowering-and-emit-arc]] `LE30`,
  `LE52` (`E319`); [[arcs/enforcement-arc]] `N8`, `N84`; `records/findings.md`
  FD-51, FD-183, FD-197, FD-200, FD-201; `records/author-calls.md:760`, `:767`,
  `:775`, `:781`.

Every `E#` named here is already minted. For the arc, outside this run's write:
`X20`'s roster row should carry question 6's measured need, 12 functions past six
parameters with several entries, 5 of them no loop; `E306`'s SPEC
residue names `E296` as waiting on `E306` (`docs/elements/specs/E306-called-once-inlining-SPEC.md:519-520`),
a wait that transfers to this row's element; and the `x11r/` probes
`records/author-calls.md:781` cites are archived nowhere.

## 7. DESIGN audit, 2026-11-18

Run by `pipeline-audit` at HEAD `ac57381c` against the bundle of
`tools/pack/pack.py emitted-speed/X22 --audit design`. Verdict: **BLOCKED** on
one NEEDS-AUTHOR. Nothing minted.

**What held.**

- **The census.** Rebuilt from `records/probes/session-5ac3cc62-x22.tar.xz`
  under `tools/contain/contain.sh -m 1024 -t 900`, peak 41 MB: 671 of 1,499
  functions, 213 of 269 constants, 461 one-site (136, 142, 183), 210
  several-entry (182, 28), 23 arity roots and 12 without them, 1,771
  parameters, and the per-subject counts for `sA`, `rmw` and `K2` all
  reproduce. A set-based dominator computation written apart from `dom.py`
  agrees with its immediate dominators at every one of 6,623 nodes.
- **The optimality claim, against FD-201's pin.** It holds as the paper states
  it: maximal among safe analyses (FLUETCONTIFY:124-126, Theorem 9 at :1886),
  over MLton's graph, whose edges leave reached functions only
  (MLTONCONTIFY:303-304). This tree's graph adds two roots, so "forbids nothing"
  was true of MLton's graph and false of this one; the cost is now measured in
  Probe 1, Shape A2 and question 4 (45 functions and 7 constants under MLton's
  `Reach` guard, 12 for the arity roots). A FIX, since the analysis chosen is
  unchanged.
- **Linearity through contification.** Sound by construction. A moved body's
  registers sit past the host's `nregs`, so it cannot name a host linear value
  except one passed to it, which the call consumed in the source. A linear value
  live across the call is a read of `K` or of the group, marked, and each jump
  carries it through with `L` equal to the marked reads, as `E319`'s jump rule
  requires (`LE52` `:312-317`). A tail site leaves no host linear value unused,
  since the source is a tail call. The level carries no mark until `LE52`
  question 9's producer, which has no roster row yet, so the gate gained row LN
  over hand-built TFns and mutant ML. FD-201's NOT FOUND stands: no pin proves
  the property, and LN is its whole evidence.
- **The six-parameter deferral.** Honest. The 12 stay calls that compute the
  right value, each is a root so nothing placed depends on it, and the need is
  measured. `LE52` `:387`'s reads route does not reach them as `E319` stands
  (question 6). `X20`'s roster row does not yet carry the need (§6, outside this
  run's write).

**FIXes made in place.** The probes' home moved from a session scratchpad path to
the archive. `emitted-speed-X18.md:364` became `:441`, where row 14 now sits
after the X18 audit, and `X18` is named as `E320`. MLton's pass order:
`contify1` follows the leaf inliner (MLTONSSA:50-54), which "before its inliner"
misstated. The roster req column `⚑` is spent (`2, 7` since `ab0ae9ac`). The
census's value-reference roots (37) are stated. The catalog row's "no count is
read" now names the six-parameter limit and the one-entry test. `:767`'s
"dissolves once `E301` lands" is marked as the cell's gloss, which quotes no
author.

**FLAG, NEEDS-AUTHOR: question 5, the frame of a recursive host.**

*In plain words.* Moving a function's body into its caller moves the body's
stack slots into the caller's frame. When the caller recurses through an
ordinary call, every level of the recursion carries those extra slots. On the
compiler 228 of the 461 one-site functions, and some of the 210 several-entry
ones, land in such a caller. The design said this goes away because the
element builds after `E301`, the register allocator. It does not: `E301`
landing changes no shipped byte (`E301` SPEC `:174-175`); making it the default
waits on `records/author-calls.md:776`, still `unreviewed`; and every option
there keeps the slot-per-register discipline for some defs (`E301` SPEC `:437`).
Under the allocator the frame shrinks to spill slots, and a moved body's spills
still sit in the recursive caller's frame. The gate's RT and RN rows run one
fixture, whose size and depth decide whether it passes, so they bound nothing on
the compiler. `:781` moved this question here from `:767`, which the author never
ruled.

*Options.* (a) Take them, and add the self-compile's peak stack and the RT and
RN rows under both disciplines to the gate as a measurement, `:767`'s option
(a). (b) Refuse a host in a cycle holding a non-tail call, F1, a structural test
with no number, which leaves 228 one-site functions to `X15`; `:767`'s
recommendation. (c) Hold this element's shipping step until `:776` rules `rd-packed`
the default, taking (a) for defs it emits and (b) for any def it emits under
`rd-param`; the pass runs before emission picks the discipline per def, so this
needs the fallback known at the seat.

Every other check passed: citations resolve (FIX list above), the delta is real
(no bank names contification, a call graph or a dominator tree), the shapes are
distinct, every DEFERRED names a roster row, SPEC or element that exists, the
band reads `UNASSIGNED` against an arc with no reserved block, and the position
sweep is rightly not applicable.
