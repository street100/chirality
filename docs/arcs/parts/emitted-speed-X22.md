---
row: emitted-speed/X22
arc: emitted-speed
title: contification: a function whose every call returns to the same continuation becomes a checked continuation of that site and its calls become jumps, with no copy of its body and no count of its uses; a function called from one site is the common case, so this takes `X11`'s slice structurally. It consumes the checked continuation primitive of `records/author-calls.md:775` once ruled, and `X12`'s re-check covers it. Fluet and Weeks's contification by dominators (MLton) is cited at FD-183 and unpinned; MO196 pins it. **Blocking condition**: `:775` ruled, MO196
kind: law
origin: new
req: 2, 7
status: draft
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
jump and the function leaves the pool. A function whose final host recurses
through a call its own frame was not under stays a call (Shape F4, Probe 6): a
moved body adds no word to any level of a recursion, exactly under `rd-param`
and up to the allocator's heuristic under `rd-packed`, and the test reads the
return graph alone.
Measured on the compiler: the analysis contifies 671 of 1,499 reached functions
and 213 of 269 reached constants, against `E306`'s 148 and 213; the frame rule
keeps 359 functions and 212 constants of them (571), refusing 312 functions and
1 constant. ChaCha's block, 8 of 16 functions and 18 of at least 765 calls per
block; the neuron loop, every pool function on its path; `K2`'s probe, all 8;
the frame rule refuses nothing on the three. The graph's two roots this tree
adds to MLton's cost 34 functions and 7 constants (an unreached def's calls
counted) and 3 functions (the arity roots) under the frame rule, against 45, 7
and 12 without it. The DESIGN audit's question 5 (§7) is settled by
`PRINCIPLES.md:88-91` in §5; the revision is §8.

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
- **Principle it sits under.** `PRINCIPLES.md:88-91`: interior compute spends
  memory, so space sits on the membrane beside I/O. A pass that adds words to
  every level of a recursion changes what the program spends by running, with
  nothing at a port saying so. §5 question 5 reads the frame rule from it.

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
| the frame under `rd-param`: a slot per register, `[rbp - 8*(r+1)]` | `slotd`, `lib/lowering/x64/mach.chiral:43-45` | IMPLEMENTED | every lowered def today |
| the frame under `rd-packed`: spill words and saved callee-saved registers, a value live across a call in a free callee-saved register else a spill slot, slots reused across disjoint lifetimes, the spill choice a heuristic | `docs/elements/specs/E301-rd-packed-SPEC.md:29-31`, `:340-346` | design (`docs/elements/ledger.md:554`) | |
| where the discipline is picked: program-wide by `(pass-on? ps (p-packed))` in `emit-elf-m`; per def inside `emit-packed`, a def the allocator declines or the checker refuses emitted under `rd-param` | `E301` SPEC `:447-448`, `:433-438` | design | the pass set reaches this row's seat through `E280`'s threading of `lower-defs` and `back-program-x` (`docs/elements/ledger.md:533`) |
| the allocator's input: an erased, reified `TIFn` in the emit image, which cannot share a module with the SSA `TFn` the pool holds | `place-alloc : Mach -> TIFn -> …`, `E301` SPEC `:338`; `lib/lowering/compile-emit.chiral:10-11`; `ti-fn`, `lib/lowering/tal/ir.chiral:54-55` | design; the collision IMPLEMENTED | |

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
| caller in a non-tail cycle, 115 of 263 | 127 of 278 (228 of all 461) | refused until `E301` | the test moves to the final host and the recursion path (Probe 6): 303 of the 461 sit in a host carrying recursion, 297 of them off its recursive path |
| entered from several sites | 210 | outside the rule | taken, a continuation with parameters, 12 more left calls by arity |
| constants read once | 213 | taken, 213 (`E306` SPEC `:134`) | taken, 213 |
| **taken, reached, before the frame rule** | | **361: 148 functions, 213 constants** | **884: 671 functions, 213 constants** |
| **taken, reached, under the frame rule (F4)** | | | **571: 359 functions (229 one-site, 130 several-entry), 212 constants** |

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

### Probe 6: the frame of a recursive host (the revision, §8)

`frame.py`, written beside `dom.py` and reading its graph and dominators, over
the same blob rebuilt at HEAD `e72d35b8` (`lib/` and `prog/` unchanged since
`bacbaf98`; `dom.py`'s Probe 1 figures reproduce there, peak 34 MB), under
`tools/contain/contain.sh -m 1024 -t 900`, peak 46 MB. The script and its helper
`wide.py` are in the archive above under `scripts/`; `frame.py` loads `dom.py`
from its own directory, so a re-run copies `x22/dom.py` beside it, and its run
labelled `F3 refuse off-path (C2)` is Shape F4. Terms:

- **final host** `K(f)`: `A` followed from `f` until a function the analysis
  keeps; `K`'s merged body is `K` and every function whose final host is `K`.
- **`K` carries recursion** when its merged body holds a non-tail call to a kept
  function that reaches `K` in the call graph left after contification. Each
  such call is a recursive site, and `K`'s frame sits on the stack at every level.
- **stack set** at a site in `f`'s body, before contification: `f`, with the
  stack set where `f` is placed when `f` was entered by a non-tail call, or that
  set less the placing function when `f` was entered by a tail call.
- **C0**: `K` carries no recursion. **C1**: `f` is in the stack set of every
  recursive site of `K`. **C2**: otherwise.

Under `rd-param` the merged frame holds a slot for every merged register at every
point (`mach.chiral:43-45`). A C2 function adds its non-parameter registers to
every level of `K`'s recursion. A C1 function adds none: its frame was on the
stack beside `K`'s at every level, and now the two are one. A C0 function moves
the stack's peak at most once, since no level repeats it.

Two premises the test leans on, both checked by the DESIGN re-audit (§9).

- **The pool is first-order.** Closure conversion's dispatchers `$applyn<n>` and
  its lifted functions are ordinary pool functions
  (`lib/lowering/compile-emit.chiral:283-285`), the typed level has no indirect
  call (`i-call` names its callee, `lib/lowering/tal/ssa.chiral:30`), and
  native-lib calls no routine outside it (`compile-emit.chiral:296`). A host that
  recurses through a closure recurses through a dispatcher, whose arms are
  ordinary calls the call graph holds, every arm reached. The census reads
  source and has no dispatcher node; with one added, entered from the 16 reached
  defs that apply a bound name and reaching the 37 value-referenced functions and
  the 6 defs holding an inner `lam`, every figure below is unchanged.
- **A tail pair keeps no frame.** Today the emitter demotes a tail call of more
  than six arguments to a call and a return
  (`lib/lowering/mach/emit-core.chiral:437-443`, `:454-476`), and erasure keeps a
  call's sources one for one (`lib/lowering/tal/erase.chiral:306-310`), so a
  host recursing through a tail pair past six sources carries its frame at every
  level. `E266` removes the demotion (`docs/elements/ledger.md:519`) and `E319`
  builds after it (`docs/arcs/parts/lowering-and-emit-LE52.md:393`), so no build
  of this element meets it. Counted against today's emitter, such a pair a
  recursive site, F4 takes 351 functions (224 one-site, 127 several-entry) and
  212 constants, 8 functions fewer, `probe-name` in `probe-arms`'s ten-argument
  self tail recursion among them; `sA`, `rmw` and `K2`'s probe are unchanged.

| class, the analysis's 671 and 213 | one-site | several-entry | constants |
|---|---|---|---|
| C0, the host carries no recursion | 158 | 100 | 209 |
| C1, on every recursive path | 6 | 11 | 0 |
| C2, off a recursive path | 297 | 99 | 4 |

`X11`'s test read the immediate caller's call-graph component. Of the 303
one-site functions whose final host carries recursion, 76 have a caller that
does not recur and is itself placed in one that does, and 1 that test called
recursive sits in a host that carries none.

A refused function becomes a root of the graph and the analysis runs again. Only
the topmost failing function in a placement chain is refused per round, since
what is placed below it moves with it and is classed again against it.

| frame rule | functions | constants | refused | analyses |
|---|---|---|---|---|
| F2, take all | 671 | 213 | 0 | 1 |
| F1, refuse every function whose final host carries recursion | 340 | 212 | 331 functions, 1 constant | 4 |
| F3, by the host's discipline, shipping passes (every lowered def `rd-param`) | 340 | 212 | as F1 | 4 |
| F3, by the host's discipline, `p-packed` in the pass set | at most 671 | at most 213 | the per-def fallbacks, unknown at the seat | |
| **F4, refuse a function off its host's recursive path (C2)** | **359** (229 one-site, 130 several-entry) | **212** | **312 functions, 1 constant** | **4** |

The two roots this tree adds to MLton's graph (Probe 1), under each rule:

| roots | F2 | F4 | F1 |
|---|---|---|---|
| both, this design | 671, 213 | 359, 212 | 340, 212 |
| no arity root | 683, 213 | 362, 212 | 343, 212 |
| no root for an unreached def (MLton's `Reach` guard) | 716, 220 | 393, 219 | 373, 219 |
| neither | 729, 220 | 397, 219 | 377, 219 |

Under F4 the arity roots cost 3 functions: of the 12, 8 sit off a recursive path
and F4 refuses them anyway, and 4 would be taken without the roots
(`check-tparams` C1; `probe-arms`, `u-dsk-fam`, `u-globs` C0); the totals differ
by 3, since a refusal round places bodies differently with and without them.
Those 3 are a cost against an `X20` that carries a seventh parameter; while
`E319` refuses one, the roots cost nothing. The unreached defs' calls cost
34 functions and 7 constants. On `sA`, `rmw` and `K2`'s probe every contified
function is C0, so all three rules take 8, 4 and 8.

**Limits.** The census reads source and takes no register count, so a C2 body
that defines no register past its parameters adds no slot; the SPEC's census
prints that count from the pool. Under `rd-packed` a C1 body adds nothing only so
far as the allocator's frame for the merged body is no larger than the two it
replaces, and its spill choice is a heuristic (`E301` SPEC `:342`); a C2 body
grows the host there only when the site's live values with the body's spills
pass the host's own peak, or the body takes a callee-saved register the host did
not (`:340-346`). Neither is computable before allocation.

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
12 functions for the arity roots, and 34, 7 and 3 under the frame rule (Probe
6). The pass cost about 2%
of compile time and at most 4% (FLUETCONTIFY:2092-2093), and MLton's compiler
ran in 0.72 of its uncontified time (FLUETCONTIFY:1761-1770). MLton runs it three
times: after its leaf inliner (MLTONSSA:50-53, `contify1` at :54), then before
and after its non-recursive inliner (:90-95). Kennedy reaches the same set by a local rewrite iterated
to a fixpoint (KENNCPS07:1646, :1663) and GHC by an occurrence fact
(JOINPLDI17:1429-1432). FD-183 carries the join's typing, TAL's register-file
precondition (TALTOPLAS:201). FD-51 and FD-197 carry the inliners `X11` stood
on; FD-197's stack guards are the frame premise of question 5. Of its three,
GCC refuses when the merged frame passes a size, with no recursion test; LLVM
refuses a callee past 1,024 B of static allocas only when the caller calls
itself directly; rustc refuses a callee that can reach its caller, with no
stack guard. None keys the refusal on whether the moved frame was already on
the stack at each level, Shape F4's test, and F4 has no pinned precedent.
FD-200 finds no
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
   (`tools/test/run-tests.sh` runs to Phase 100); its rows carry over with L2
   inverted, RT and RN kept as refusals under Shape F4, and RP and RH added (§6).
6. **No frame test.** Nothing reads whether a moved body's frame was already on
   the stack at each level of its host's recursion (Probe 6).

The register discipline is no part of the delta: it is picked downstream of the
seat, program-wide by the pass set and per def by `E301`'s allocator and checker
(§2, the seams table).

The primitive itself is `E319`'s, the switch `E280`'s, the re-check on every
compile `enforcement/N8`'s, the grade re-check `enforcement/N84`'s.

**Verdict:** a real delta, items 1 to 6.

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
  also calls (question 4), and 12 functions past six parameters (question 6);
  under Shape F4, 34 functions and 7 constants, and 3 functions (Probe 6).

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

Probe 6's terms throughout. Every shape takes the C0 functions, 258 and 209
constants, where no level of any recursion repeats the moved frame.

#### Shape F1: refuse every function whose final host carries recursion
- **Form:** `X11`'s rescope (`docs/arcs/parts/emitted-speed-X11.md:30-44`), its
  test moved from the immediate caller's component to the final host, which
  catches the 76 one-site functions placed through a caller that does not recur.
- **Costs:** the post-contification call graph's reachability, and a refusal
  round that re-runs the analysis; 4 analyses on the compiler.
- **Forbids:** 331 functions and 1 constant on the compiler (340 and 212 taken),
  among them the 17 C1 functions, which add no word to any level.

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
  remove it. Probe 6 counts it: 396 functions and 4 constants add their
  registers to every level under `rd-param`.

#### Shape F3: read the host's register discipline
- **Form:** contify into a recursive host emitted under `rd-packed`, whose frame
  is spill words; leave the call where the host is emitted under `rd-param`.
  Proposed by the orchestrating session for this revision.
- **What the seat knows.** The program-wide half: the pass set reaches the seat
  through `E280` (`docs/elements/ledger.md:533`), so `(pass-on? ps (p-packed))`
  is readable there once `E301` adds the tag. The per-def half is not: a def the
  allocator declines or the checker refuses is emitted under `rd-param`
  (`E301` SPEC `:433-438`), and the allocator reads the def's erased, reified
  `TIFn` (`:338`), produced after this pass, `E264`'s and erasure. The fallback
  is a function of this pass's own output. Knowing it at the seat would mean
  erasing, reifying, allocating and checking each candidate host inside the
  pass, in a module that holds the pool's SSA `TFn`, and the emit image cannot
  share one with it (`lib/lowering/compile-emit.chiral:10-11`); the pass would
  run the back half of the compiler once per candidate, a machine-level seam in
  a pool pass.
- **Does it take exactly the sites with no growth?** It does not. `rd-packed`
  gives a moved body's values no slot of their own only while none of them
  spills and it takes no callee-saved register the host did not save (`E301`
  SPEC `:29-31`, `:340-346`), which no test before allocation can read. Under the
  shipping passes it refuses the 17 C1 functions, which add nothing; under
  `p-packed` it takes the 396 C2 functions and 4 constants, any of which may add
  spill or save words to every level, with nothing at a port reporting it.
- **Costs:** on the shipping passes, 340 functions and 212 constants, F1's set;
  under `p-packed`, at most 671 and 213 less the per-def fallbacks, unknown.
- **Forbids:** C1 under `rd-param`, by its key; nothing it can see under
  `rd-packed`, including the growth it exists to prevent.

#### Shape F4: refuse a function off its host's recursive path
- **Form:** take `f` when its final host carries no recursion (C0) or when `f`'s
  frame was on the stack at every recursive site of the host before the move
  (C1); otherwise make `f` a root and run the analysis again, refusing the
  topmost failing function of each placement chain per round, to a fixpoint.
- **Costs:** the call graph left after contification, its reachability to each
  kept host, a stack set per placed function, and one analysis per round: 4
  analyses on the compiler, every round but the last adding at least one root,
  so the rounds are bounded by the number of functions. About 60 lines (§6).
- **Forbids:** 312 functions and 1 constant on the compiler (359 and 212 taken),
  each of which would add its registers to every level of a recursion under
  `rd-param`. Under `rd-packed` it forbids also those C2 functions whose spills
  the host's own peak would have absorbed; it cannot tell them apart before
  allocation and does not try. Nothing on `sA`, `rmw` or `K2`'s probe.
- **Holds under both disciplines.** Under `rd-param` it is exact up to a C2
  body that defines no register past its parameters, which the SPEC's census
  counts, with every tail pair a jump once `E266` lands (Probe 6, premises): a C2 function adds every such register to every level, and a C1 or C0
  function none. Under `rd-packed` a C0 or C1 move adds no word to any
  level beyond what the allocator's heuristic does to a merged body (Probe 6,
  limits). It reads the return graph and nothing below the pool, so it needs no
  number, no discipline and no answer from `:776`, and a ruling there changes
  none of its decisions.

## 5. The call

- **Chosen:** A2, P2, F4.
- **A2**, because it is the maximal safe analysis on the graph it is given
  (FLUETCONTIFY:124-126, :1886), it takes 210
  functions on the compiler that A1 leaves, `K2`'s `go` among them, and the pool's
  flat top-level functions are the shape its graph is defined over, which A3's
  local rule is not.
- **P2**, because a one-entry function needs no parameter: its sources are live
  registers at its only entry, so renaming costs no move and refuses none of the
  20 wide one-site functions, and a several-entry function needs its parameters
  because each entry passes different sources.
- **F4**, because space is on the membrane (`PRINCIPLES.md:88-91`), so a pass
  may not add words to every level of a recursion with nothing at a port saying
  so, and F4 is the shape that refuses exactly those moves under `rd-param`, the
  discipline every def ships under today, up to a C2 body that defines no
  register past its parameters (Probe 6, limits), once `E266` has removed the
  tail-call demotion this element builds after (Probe 6, premises). F2 adds them (396 functions and 4
  constants under `rd-param`). F3 cannot read its own key at the seat, and where
  it can it refuses the 17 C1 functions that add nothing and takes, under
  `p-packed`, the C2 moves whose growth it was meant to stop. F1 refuses those
  17 as well and gains nothing for it. F4 reads only the graph the analysis
  already builds, so it is never replaced when `:776` rules: under `rd-packed`
  it stays sound, and what it leaves there, C2 moves whose spills fit the host's
  peak, could only be taken by a pass that reads a checked certificate, which
  §8 names as residue. Question 5 below.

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
3. **The frame test (F4).** Each contified function's final host, `A` followed
   to a function left Unknown; the call graph left after contification, over
   the Unknown functions; a host's recursive sites, the non-tail calls in its
   merged body to an Unknown function that reaches it; each placed function's
   stack set, the function itself with its placer's set, less the placer when
   it is entered by a tail call (Probe 6). The topmost function of each
   placement chain that lies off a recursive path of its host gains a Root
   edge, and steps 1 to 3 run again until none does. The census prints the
   rounds and the refusals.
4. **The placement.** One walk over every Unknown function, recursive into what
   it places. At a non-tail site whose callee has `A` at this site, or a tail
   site whose callee has `A` at the host: a one-entry callee is moved (P2); the
   several-entry callees with this `A` form one group, at the site or at the top
   of the host's body, each jump carrying the call's sources as parameters. The
   moved and grouped bodies are walked in turn, so a function contified into a
   contified function lands inside it.
5. **The rewrite.** Each placed body's `t-ret` becomes a jump to `K` where `K`
   is bound, or the caller's rest substituted at the one leaf; each call to a
   grouped callee a `t-jump`. Entry types are copied from the host's register
   types at the site, so a `tt-lin` mark rides with a read once
   `lowering-and-emit/LE52` question 9's producer marks lowered binders, and
   `K`'s linear set is its marked reads.
6. **The pool.** Each contified function's `(TFn, NFn)` pair is dropped; each
   rewritten host is erased again by `erase-fn`, and a host whose erasure refuses
   keeps its input pair and every pair placed in it, counted as an erase refusal,
   want 0 on the compiler, so the fallback hides no defect.
7. **Termination.** The analysis runs once per frame round, and every round but
   the last adds a Root edge to a function that had none, so there are at most
   as many rounds as functions; 4 analyses on the compiler, 1 on `sA`, `rmw` and
   `K2`'s probe. Then one walk; each contified function is placed once and
   dropped.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The analysis | RESOLVED: A2, the dominator analysis | FLUETCONTIFY:124-126, :1886, :1393-1394; Probe 1's 210 |
| 2 | The form | RESOLVED: P2 | Probe 1: 1,771 parameters, 20 wide one-site functions; `E319`'s six-parameter limit (`LE52` §5 question 5, `:387`) |
| 3 | The dominator algorithm | DEFERRED(the SPEC of this row's element) | MLton's Lengauer-Tarjan is pinned (FLUETCONTIFY:1965, MLTONCONTIFY:418); the iterative algorithm `dom.py` runs is owed research before the SPEC may choose it |
| 4 | Unreached pool functions | RESOLVED: roots, their calls counted, none dropped | the pool keeps them (`compile-back.chiral:209-224`); dropping is the reachability prune, `lowering-and-emit/LE30`. Probe 3's `chacha-block` stays a function for `chacha-xor`'s site. The cost against MLton's `Reach` guard, measured by the DESIGN audit: 45 functions and 7 constants on the compiler (Probe 1); under F4, 34 and 7 (Probe 6); recovered when `LE30` prunes the pool |
| 5 | A host in a cycle holding a non-tail call (`:767`'s premise) | RESOLVED: F4, a function off its host's recursive path stays a call; was NEEDS-AUTHOR at the DESIGN audit, before that RESOLVED as F2 | `PRINCIPLES.md:88-91`: space is on the membrane, so a pass adds no word to every level of a recursion unreported. F4 refuses exactly the moves that add one under `rd-param`, the discipline every def ships under (`mach.chiral:43-45`), and stays sound under `rd-packed`; it reads the return graph alone, so `:776`'s answer changes none of its decisions. F2 adds words at 396 functions and 4 constants; F3's per-def key is unknown at the seat (`E301` SPEC `:338`, `:433-438`; `compile-emit.chiral:10-11`) and misses both ways; F1 refuses 17 functions that add nothing (Probe 6). Rows RT, RN, RP and RH, and row C's class counts, gate it (§6). The author keeps a veto; no ruling is assumed |
| 6 | A several-entry function past six parameters | DEFERRED(`emitted-speed/X20`) | `E319` refuses a seventh parameter by name and names a two-phase move as `X20`'s "if a loop measures the need" (`LE52` `:387`); this design measures the need, 12 on the compiler (7 loops, 5 `h` functions, listed by the DESIGN audit: `branch-finish`, `case-branches`, `check-tparams`, `con-check`, `emit-call`, `expr-con`, `probe-arms`, `solve-slots`, `tot-walk-arms`, `tot-walk-list`, `u-dsk-fam`, `u-globs`), 0 on ChaCha, the neuron loop and `K2`. `LE52` `:387`'s other route, values past six carried as reads redefined in place, does not reach them as `E319` stands: each entry passes different sources, the level has no register copy to put a source in a read's register, and at a loop's outer entry the source register may stay live in the host. Until then each is a root of the graph, so the analysis places nothing that depends on it, and the 12 stay calls that compute the right value. `X20`'s roster row does not yet carry this need (§6) |
| 7 | A one-entry callee whose body defines one of its own parameter registers, or takes one source register at two parameter types | RESOLVED: it takes the several-entry form, a group of one entered by a jump | renaming would let the body overwrite a caller register `K` reads; `ck-fn` admits a redefinition (`LE52` probe `p4`, `:506-507`); the lowering assigns parameters `0` to `k-1` and fresh registers above (`seed-env`, `lower.chiral:211-212`), so the census expects 0 and prints it |
| 8 | Seat | RESOLVED: after `E318`'s `csp-seat`, before `E264`'s `unbox-pairs`, at both entries | `E318` SPEC `:64-66` places contification after its seat and a copy is an ordinary TFn; `X11`'s seat before `E264` (`docs/arcs/parts/emitted-speed-X11.md:471`), since a moved body puts construction and case in one TFn (`X11` probe 1) |
| 9 | Order against `X15` | DEFERRED(`emitted-speed/X15`) | MLton runs contification after its leaf inliner (MLTONSSA:50-54) and again before and after its non-recursive inliner (:90-95). This seat precedes `X15`'s; whether the pass runs a second time after `X15`, as MLton's `contify3`, is `X15`'s design to decide, and `:781` gives `X15` the splice |
| 10 | Order against `X18` | RESOLVED: after `X18` (minted `E320`), serial on shared files | `docs/arcs/parts/emitted-speed-X18.md:441`. With `X18`'s switch off each `name$k` outline is a one-site function this pass takes; with it on there is none |
| 11 | Build order | RESOLVED: after `E319`, so after `E301` and `E266`; after `E280`; `E318` and `E264` a pipeline order with no build order | `:775`; `LE52` `:390`, `:393`; `E318` SPEC `:58-66`. `E266` removes the six-argument tail-call demotion (`docs/elements/ledger.md:519`), which the frame test's reading of a tail pair leans on (Probe 6, premises) |
| 12 | The type re-check `:760` directs | DEFERRED(`enforcement/N8`) | the census runs `ck-fn` over every rewritten host (`prog/optimizer-census.prog`, `E318` SPEC `:111`) from outside the closure; running it inside the compile is the wiring PRB-70 cut (`E318` SPEC `:67-83`); so the steps before shipping land with the switch off and the shipping step waits on `N8` |
| 13 | The grade re-check | DEFERRED(`enforcement/N84`), cited only | another lane's row, unminted (`docs/arcs/enforcement-arc.md:1691`). The pass moves code and copies none, so every binder's use count stands; that preservation is FD-201's inference and no pin proves it |
| 14 | `E264` through a continuation parameter | RESOLVED: outside this row | a product returned through `K`'s parameter crosses a jump; `E264`'s walkers gain `E319`'s arms under `E319`, and whether its facts read through a jump is `E264`'s |
| 15 | The `X11` refusal count `:781` asked to carry | RESOLVED: carried as F4's refusal count | question 5; the test moves from `X11`'s caller component to the final host and the recursion path, so `X11`'s 127 is no longer the figure: 312 functions and 1 constant on the compiler, which row C pins with the C0, C1 and C2 counts (Probe 6) |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
`:781` and `:775` settle the subject, and the order against `X15` is that row's.
Question 5 is settled by `PRINCIPLES.md:88-91` (§8); the author keeps a veto.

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
  `| E<NN> | **Contification over the typed pool: a function whose every call returns to one location becomes a checked continuation there, and its calls become jumps.** After E318's seat and before E264's, the pass builds MLton's return graph over the pool, Root to the entry, to every unreached function and to every function of more than six parameters with several sites, a tail call an edge from caller to callee, a non-tail call, zero-argument ones included, an edge from its own continuation node, and contifies every function whose dominator nearest Root is not Root, except a function whose final host recurses through a non-tail call its frame was not under, which becomes a root and the analysis runs again, so no move adds a word to each level of a recursion. A one-entry function is moved into its site, parameters renamed to the sources and other registers past the host's, the caller's rest bound as one E319 continuation when the moved body has two leaves or more; several-entry functions become one E319 recursive group at their return location. Contified functions leave the pool and hosts are erased again. No size, quantity or budget is read and nothing is copied; the one number the pass reads is E319's six-parameter limit, a machine fact, and one entry against several picks the form | law | Fluet and Weeks, contification by dominators (ICFP 2001), MLton contify.fun (MLTONCONTIFY:298-313); Kennedy's contification by rewrites (ICFP 2007); GHC join points (PLDI 2017); FD-201, FD-183 | PAPER | requirement 7 of the emitted-speed arc, both halves, and requirement 2 through E280's switch. Measured at bacbaf98 and e72d35b8 by source census: 359 of the compiler's 1,499 reached functions and 212 of its 269 reached constants under the frame rule, 671 and 213 by the analysis alone, against E306's 148 and 213; MLton's compiler 4,749 of 9,921 with no frame rule; the roots this tree adds to MLton's graph cost 34 functions and 7 constants (unreached defs' calls) and 3 functions (arity). K2's five-step probe from four calls and a tail jmp to none. records/author-calls.md:781 (supersedes E306), :775 (consumes E319), :767 (its frame premise moved here, settled in the design by PRINCIPLES.md:88-91). Designed by emitted-speed/X22 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Contification on the typed pool: the return graph over every pool function (Root to the entry, to unreached functions, to functions named outside the pool, and to functions of more than six runtime parameters with two or more sites; tail pairs as caller-to-callee edges; every non-tail i-call, zero-argument included, a continuation node), immediate dominators, A(f) the ancestor whose idom is Root; the frame test, each contified function's final host, the call graph left after contification, a host's recursive sites and each placed function's stack set, the topmost function of a placement chain that lies off its host's recursive path given a Root edge and the analysis re-run until none is; one placement walk from the Unknown functions: a one-entry callee moved by rmap-block, parameters to the site's sources, other registers past the host's nregs, the caller's rest substituted at a single leaf or bound as one E319 Cont with the call's dsts as parameters and its free registers as reads, typed from the host at the site; several-entry callees as one t-cont group at their return location, entered by t-jump; a one-entry callee that defines a parameter register taking the group form; contified (TFn, NFn) pairs dropped, hosts re-erased, an erase refusal keeping the input pairs and counted; wired after E318's csp-seat and before E264's unbox-pairs at lower-defs and back-program-x behind E280's switch, the shipping step after enforcement/N8. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), rows as emitted-speed/X22 §6 lists; prog/optimizer-census.prog running ck-fn over every rewritten host with refused-new=0; BUILD RULE to its first agreement at C2 == C3 (docs/definitions/working-discipline.md:35-41) | SH |`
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
  | RT, RN | a one-site callee at the tail pair, and at an inner one-leaf site, of a caller recursing through a non-tail self call elsewhere in its body, 100,000 levels deep (`E306`'s refusals, kept by F4) | not contified: the callee keeps its label and its call; frame refusals 2; the host's frame words in its prologue equal pass-off's; the recursion completes under `ulimit -s 8192` with the pass on, as with it off |
  | RP | a one-site callee at an inner non-tail site whose body holds the host's only recursive call, 100,000 levels deep (C1) | contified; the host's frame words with the pass on at most the host's and the callee's with it off; the recursion completes under `ulimit -s 8192`, as with it off |
  | RH | `f` called once at an inner site of a host recursing through a non-tail self call elsewhere; `g` called once from `f`; neither recurs | `f` keeps its label and its call; `g` contified into `f`, whose host now carries no recursion; frame refusals 1, frame rounds 2; output right |
  | RC | a host that recurses only through a closure it builds and applies, its one call to itself inside the lambda, with a one-site callee at an inner site off that path, 100,000 levels deep | the callee keeps its label and its call; frame refusals 1; the recursion completes under `ulimit -s 8192`, as with it off |
  | S | an unreached function whose only site is itself, and an unreached pair `f -> g -> f` | compiles; output right; the self-only function present; `f` present |
  | P | the partial-map witness: the caller reads after the call a register number the callee also defines | output right |
  | P2 | a temporary defined before an inner two-leaf call and read after it, in no binder environment | the census's `ck-fn` accepts the host; output right |
  | LN | hand-built TFns given to the pass, since no lowered code carries a mark until `LE52` question 9's producer: a host holding a `tt-lin` register live across an inner two-leaf call, the callee taking a second `tt-lin` source; and the same callee as a several-entry loop | the moved body consumes the passed source; `K` and the group each declare the host's live linear register as a marked read; `ck-fn` accepts every rewritten host |
  | C | `prog/compiler.prog`'s blob at a pinned revision | contified functions, constants, one-entry, several-entry, arity roots, the C0, C1 and C2 counts of the first round, frame refusals and frame rounds equal a `counts.tsv`; erase refusals 0; the census's `refused-new` 0; the live blob's counts printed beside, unpinned |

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
  | MG | the frame test removed (F2) | RT, RN (the callee contified, the frame words grow), RH (`f` contified), C |
  | MQ | a C1 function refused as well (F1) | RP (the callee keeps its label), C |
  | MT | every failing function refused in one round, those below the topmost of a chain with it | RH (`g` refused with `f`), C |
  | MC | the frame test's call graph leaving out the `$applyn<n>` dispatchers' calls | RC (the callee contified), C |
  | MF | the frame test reading the immediate caller's call-graph component (`X11`'s) in place of the final host and the recursion path | RP (the caller recurs, so the callee is refused), C |
  | ML | entry types read from the callee's declaration in place of the host's registers at the site, so the host's mark is dropped | LN (`ck-fn`: "jump: linear values unused at the jump differ from the entry") |

  Outside the phase: every suite subject's output equal with the pass off and on
  (`E280`'s grade); the census's `refused-new=0`; `tools/bench/crypto-kernel.sh
  trace` before and after on the six subjects, the byte columns unchanged and
  `instr` and the slot columns falling on `sA`, `sD`, `sR1` and `sF`; the
  self-compile's wall time, best of five, base and candidate interleaved.
- **Size:** about 460 lines of `lib/` over four files and a gate of about 590.
  Basis: a new `lib/lowering/upper/contify.chiral`, about 420 (the graph 50, the
  dominators 90 over `Map Str`, `A` 15, the frame test 60: the call graph left
  after contification and its reachability 25, stack sets 15, refusal rounds 20;
  the placement walk 120, the free-register walk with types 45, renaming and the
  pool's drop 40); `compile-back.chiral` 15 for the seat at both entries;
  `passes.chiral` 5; `prog/optimizer-census.prog` 20. Gate: script 170, judge
  160 (frame words read from a prologue), 18 fixtures 260, LN's hand-built pool
  among them. `E306`'s rescope estimated
  200 and 200 for the narrower rule (`docs/arcs/parts/emitted-speed-X11.md:481`);
  `E319` carries the forms, walker arms, checker and emitter. The compiler's own
  emission moves at 571 contified functions and constants, so the shipping build's first agreement is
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

⚑ *Settled by the revision, §8: Shape F4, read from `PRINCIPLES.md:88-91`.*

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

## 8. Revision, 2026-11-18: question 5

Run by `element-design` as a revision of this design against §7's FLAG, at HEAD
`e72d35b8`. Nothing minted.

**The direction tested.** The orchestrating session proposed keying the frame
rule on the host's register discipline: contify into a recursive host emitted
under `rd-packed`, leave the call under `rd-param` (Shape F3). Two findings
decide against it. The discipline is known at the seat program-wide only: the
per-def fallback to `rd-param` is the allocator's and the checker's verdict on
the def's reified `TIFn`, which exists only after this pass, `E264`'s and
erasure, in an image that cannot share a module with the pool
(`E301` SPEC `:338`, `:433-438`; `compile-emit.chiral:10-11`). And `rd-packed`
gives a moved body's values a frame word whenever one spills or takes a
callee-saved register the host did not save (`E301` SPEC `:29-31`, `:340-346`),
so the key does not mark the sites where no growth occurs in either direction.
F1, every recursive host refused, is not the honest form either: it refuses the
17 C1 functions, whose frames were already on the stack at every level.

**What replaced it.** Shape F4 keys on the recursion the frame is carried
through, which the return graph already holds: a function off its host's
recursive path stays a call. It refuses exactly the moves that add words to
every level under `rd-param`, stays sound under `rd-packed`, reads no number and
no discipline, and does not wait on `records/author-calls.md:776`. Probe 6
measures it at 359 functions and 212 constants taken, 312 and 1 refused, 4
analyses; the analysis alone takes 671 and 213, F1 340 and 212. `ChaCha`'s
block, the neuron loop and `K2`'s probe lose nothing. Question 5 moves to
RESOLVED under `PRINCIPLES.md:88-91`; the author keeps a veto.

**The two roots.** Under F4 the roots this tree adds to MLton's graph cost 34
functions and 7 constants for an unreached def's calls and 3 functions for the
arity roots (Probe 6), against 45, 7 and 12 under F2. The arity roots' 3 are a
cost only against an `X20` that carries a seventh parameter.

**Carried into §5 and §6.** Shape F1's test moved to the final host; Shapes F3
and F4 added; the pass gains step 3 and its termination reads the rounds;
questions 4, 5 and 15 rewritten; the catalog and ledger rows name the frame test
and the counts; gate rows RT and RN kept as refusals, RP and RH added, row C
pins the classes; mutants MG, MQ, MT and MF added beside the audit's LN and ML;
the size rises by 60 lines of `lib/` and 40 of gate. §7's other FIXes were
already in place and were re-checked: the probes' archive path, `X18`'s `:441`,
MLton's pass order, the req column, the 37 value-reference roots, the catalog
row's named limit, and `:767`'s gloss.

**Residue.** C2 moves under `rd-packed` whose spills the host's own peak would
absorb are refused by F4 and could be taken only by a pass that reads a checked
certificate; that is a `revisit` of this design when `:776` is ruled, opened by
no row here. Cooper, Harvey and Kennedy's algorithm stays owed research
(question 3). A stack grade the cost analysis (`records/author-calls.md:770`)
could carry would let a frame change be reported at a port;
no element or row holds it.

## 9. DESIGN re-audit, 2026-11-18

Run by `pipeline-audit` at HEAD `8d59bdfa` against the bundle of
`tools/pack/pack.py emitted-speed/X22 --audit design`, over §8's revision.
Verdict: **PASS**. No blocking FLAG. This run wrote only this file; the flip is
the next step.

**Probe 6, re-run.** From `records/probes/session-5ac3cc62-x22.tar.xz`, `dom.py`
copied beside `scripts/frame.py`, over `chirality_blob_file lib:prog
prog/compiler.prog` at `8d59bdfa` (22,376 lines, `lib/` and `prog/` unchanged
since `e72d35b8`), `WIDE=1 POOL=1`, under `tools/contain/contain.sh -m 1024 -t
900`, peak 47 MB. Every figure reproduces: the class table (158, 6, 297; 100,
11, 99; 209, 0, 4), the 76 and the 1 against `X11`'s test, F4 at 359 (229, 130)
and 212 with 313 refusals in 4 analyses, F1 at 340 and 212, F2 at 671 and 213,
the four-way roots table, and `wide.py`'s classes for the 12. `sA`, `rmw` and
`K2`'s probe, rebuilt from `p/`, take 8, 4 and 8 under every rule, all C0.

**Is the recursive path defined at the seat, and complete?** Defined: the pool
holds every call as an `i-call` naming its callee, so the call graph left after
contification and its reachability are computable from the pool alone. Closure
recursion is complete: the pool is first-order, a closure application an
ordinary call of a `$applyn<n>` dispatcher whose arms are ordinary calls (Probe
6, premises). The census has no dispatcher node, so a variant of `frame.py`
added one, entered from the 16 reached defs that apply a bound name and
reaching the 37 value-referenced functions and the 6 defs holding an inner
`lam`; no figure moved. Row RC and mutant MC now gate it. One hole, closed by
the build order: the emitter demotes a tail call past six arguments to a call
and a return (`lib/lowering/mach/emit-core.chiral:437-443`, `:454-476`), so a
host recursing through one carries its frame per level and F4's tail pairs miss
it. Counted as recursive sites, F4 takes 351 and 212, 8 functions fewer:
`probe-name` placed in `probe-arms` (`lib/lowering/compile-back.chiral:393-397`,
ten arguments to itself), `all-covered?` and `all-in` in `finish-case`, `spine`
and `ce-prims` in `expr-app`, `check-binders` in `branch-finish`,
`solve-con-params` in `check-con`, `u-apply-body` and `u-apply-ty` in `u-globs`,
net 8 after the refusal rounds re-place. `E266` lifts the demotion
(`docs/elements/ledger.md:519`) and `E319` builds after `E266`
(`docs/arcs/parts/lowering-and-emit-LE52.md:393`), so this element never meets
it. A FIX: the premise is stated in Probe 6 and question 11, with the
counterfactual figure. The design's `probe-arms` C0 in Probe 6 stays true under
the build order.

**Does F4 refuse anything that adds no frame word?** Nothing like F1's 17: a C1
or C0 function is never refused, and every refusal is a C2 function, whose
non-parameter registers sit in every level of its host under `rd-param`. The
residue is the one Probe 6's limits name, a C2 body that defines no register
past its parameters (a one-site body; a several-entry body's parameters are
fresh registers), which the source census cannot count and the SPEC's census
reads from `nregs`. An SSA body defines a register for every call result,
constant and field, so the class is near empty, and §5's "exactly those moves
and no other" overstated it. A FIX: §5 now carries the qualifier.
Under `rd-packed` the C2 moves whose spills fit the host's peak stay §8's
residue.

**Question 5.** RESOLVED cites `PRINCIPLES.md:88-91`, a root-spine principle,
and says the author keeps a veto; the choice among F1 to F4 follows from it by
measurement, and no author call is answered in the row. Decision discipline
holds.

**Citations.** Re-read at `8d59bdfa`: `PRINCIPLES.md:88-91`; `E301` SPEC `:29-31`,
`:174-175`, `:338`, `:340-346`, `:433-438`, `:447-448`, `:488-490`;
`compile-emit.chiral:10-11`; `ir.chiral:54-55`; `mach.chiral:43-45`; ledger
`:519`, `:533`, `:554`, `:572-573`; `records/author-calls.md:545-546`, `:760`,
`:767`, `:770`, `:775`, `:776`, `:781`; `ssa.chiral:27-43`; `lower.chiral:211-212`,
`:296-302`, `:390-401`; `compile-back.chiral:162`, `:209-224`, `:218`,
`:229-249`, `:278-281`, `:433`, `:443-445`; `optimize.chiral:124`, `:150`,
`:163`, `:227`; `E318` SPEC `:58-83`, `:109-113`; `X11` `:30-44`, `:102-108`,
`:150-151`, `:443-446`, `:471`, `:481`, `:740-742`; `LE52` `:41-47`,
`:196-206`, `:306-321`, `:353-356`, `:387`, `:390-393`, `:506-507`; the arc
`:261`, `:304-320`; `enforcement-arc.md:562`, `:1691`; `E306` SPEC `:134`,
`:454-466`, `:519-520`; `X13` `:28-29`; `K2` `:132-135`; `X18` `:441`; the two
bench scripts; `working-discipline.md:35-41`; FD-197's three guards; and the
pins FLUETCONTIFY `:124-126`, `:1886`, `:1965`, `:2051`, MLTONCONTIFY
`:298-313`, `:418`, MLTONSSA `:50-54`, `:90-95`, KENNCPS07 `:1646`, `:1663`,
JOINPLDI17 `:1429-1432`, TALTOPLAS `:201`. Each says what the design says.

**FIXes made in place.** Probe 6 named `frame.py` and `wide.py` as owed to the
archive; they are in it under `scripts/`, and §6's owed clause is gone. Probe 6
gains its two premises, the first-order pool and the tail-call demotion, with
the counterfactual 351. Shape F4 and §5 carry the register qualifier and the
`E266` premise. Question 11 names `E266`. The gate gains row RC and mutant MC,
and the size 15 lines of gate.

**Prior art.** No new query. F4 has no pinned precedent (§2, FD-197's three
guards); Cooper, Harvey and Kennedy stays owed before the SPEC picks a
dominator algorithm (question 3).

Every charter check passed: citations resolve, the delta is real, the shapes
are distinct, every RESOLVED cites a settled doc and every DEFERRED something
that exists, the band reads `UNASSIGNED` against an arc with no reserved block,
the packet's rows are complete and name only minted elements, and the position
sweep is rightly not applicable.
