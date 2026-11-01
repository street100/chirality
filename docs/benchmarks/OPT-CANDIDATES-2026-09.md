---
node: benchmarks-opt-candidates-2026-09
layer: benchmark
status: drafted
related: [implementation/optimizer-inventory, benchmarks/crypto-kernel-allocation, benchmarks/OPT-LEDGER, benchmarks/OPTIMIZATIONS-TODO, benchmarks/TRAIT-OPTS, benchmarks/README, index]
updated: 2026-09-08
---

# The candidate list: every optimization available to this compiler

A discovery list taken 2026-09-07 against `docs/implementation/optimizer-inventory.md`
(the survey at `ea31370`, committed at `43c7fab`), which establishes what the
compiler already does. This file establishes what it could do.

**This file ranks nothing, estimates nothing and recommends no order.** A later
stage triages and a stage after that evaluates. Over-generation is the point: a
candidate a later stage rejects costs one row, and a candidate never listed
costs the whole opportunity in silence. Rows marked doubtful are kept on
purpose.

**An absence on this list is a requirement this walk discovered, and `status
here` names the row that carries it.** The first reading of the list reported
about forty-five rows as blocked behind nine blockers, which counted the reach
of this substrate as a deficit. `docs/definitions/working-discipline.md`, under
"A capability the substrate lacks is a finding", rules on that reading. Every
figure, count and category below is the one that was measured.

## How to read a row

| field | content |
|---|---|
| # | a handle for a later stage. The letter is the bucket |
| cat | the typeability category. `A+C` marks a row under split |
| candidate | what the literature calls it |
| what it does | one or two sentences |
| source | the bucket, and the catalogue or file the row came from |
| status here | `absent`, `present`, `partial`, `wants` with the row it requires named, or `moot` |
| touches | surface, IR, optimizer, backend, type system. Two rows outside the compiler take `tooling` and `runtime` |
| doubtful | a mark and one clause where the row may not apply |

`wants` names the row a candidate requires and this compiler does not have, so
the verdict states what the substrate reaches today. `blocked` is left on the
three readings where an outside constraint holds: `perf_event_open` is
unavailable in this microVM, at `B13`, `D18`, and in `A40`'s `perf` sentence.

`moot` is the fifth value the field list did not name. It marks a pass that
answers a question this tree does not pose: float canonicalization on a target
with no float type, write barriers on an arena that reclaims nothing. A moot row
stays on the list because the question can come back.

Every `present` and `partial` verdict cites the inventory or the code the
inventory cites. Nothing here re-measures.

`cat` was added by the typeability triage of 2026-09-08. The section
`The typeability column` records how the axis was read for a compiler pass.

## The catalogues walked

Each was fetched and read in this run. All seven are pinned under
`.planning/sources/`, so a citation of the form `ID:LINE` resolves to bytes.

| pin | what it is | lines |
|---|---|---|
| `LLVMPASSES` | LLVM's textual pass registry, `llvm/lib/Passes/PassRegistry.def` | 863 |
| `GCCPASSES` | GCC's pass pipeline, `gcc/passes.def` | 576 |
| `GHCPIPELINE` | GHC's Core-to-Core pipeline, `GHC/Core/Opt/Pipeline.hs` | 589 |
| `MLTONSSA` | MLton's SSA simplification schedule, `mlton/ssa/simplify.fun` | 306 |
| `GOSSA` | Go's SSA pass table, `cmd/compile/internal/ssa/compile.go` at `go1.23.0` | 610 |
| `FLAMBDA` | the OCaml manual's flambda chapter, `manual/src/cmds/flambda.etex` | 1344 |
| `CRANELIFT` | Cranelift's compilation context, `cranelift/codegen/src/context.rs` | 398 |

The textbook axis is covered by these seven together: LLVM and GCC carry the
scalar, loop, interprocedural and machine chapters; GHC and flambda carry the
functional-language chapters that a C-shaped catalogue omits; MLton carries the
whole-program SSA chapter; Go and Cranelift carry the compact backend.

The four IR facts the inventory records are the spine of bucket B, and each is
quoted back in the `wants` verdicts of buckets A and F as `B1` to `B4`:

1. no interprocedural constant fact. A call kills the constant environment, so
   the literal `10` at `lib/crypto/chacha.chiral:128` never reaches `rounds`.
2. no loop form and no back-edge above the byte emitter.
3. no location vocabulary. `Instr` at `lib/lowering/tal/ssa.chiral:26-34` has a
   `dst` slot index per constructor and offers no move, spill or phi.
4. `ti-cona` always allocates. There is no field-update or reuse form, and
   `x-galo` at `lib/lowering/x64/mach.chiral:515-517` sizes a cell as
   `8 * (1 + fields)`.

## Bucket A. The classical pass catalogue

Seven pass lists, walked row by row. A pass that this IR could carry today is
listed with its seat. A pass that this IR cannot carry is listed anyway, with
the row it requires named, because such a pass is the argument for the IR
change it wants.

### A-i. Scalar and local

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A1 | A | common subexpression elimination | replaces a repeated pure computation with the first result | `GOSSA:467` generic cse, `MLTONSSA` commonSubexp | absent. Inventory §3 row 4: no CSE pass in the tree | optimizer | |
| A2 | A | global value numbering | numbers values so equal computations across a whole function share one number | `LLVMPASSES:497` newgvn, `:609` gvn | absent | optimizer | |
| A3 | A | partial redundancy elimination | inserts a computation on the paths that lack it so the merge sees one value | `GCCPASSES` pass_pre, pass_rtl_pre | absent | optimizer, IR | ? partial redundancy needs a merge point and both IRs are trees |
| A4 | A | sparse conditional constant propagation | a lattice over constants that also kills unreachable edges | `GOSSA:478` sccp, `GCCPASSES` pass_ccp | partial. `fold` propagates constants per block with no lattice | optimizer | |
| A5 | A | constant folding | evaluates an operation on known operands at compile time | `GCCPASSES` pass_ccp, `CRANELIFT` cprop rules | present. `fold`, `lib/lowering/upper/optimize.chiral:140` | optimizer | |
| A6 | A | reassociation | reorders associative chains so constants meet and subexpressions repeat | `LLVMPASSES:537` reassociate, `GCCPASSES` pass_reassoc | absent | optimizer | |
| A7 | A | instruction combining | local algebraic rewrites over an IR window | `LLVMPASSES:621` instcombine, `CRANELIFT:361` egraph_pass | absent above the byte level. `x64-peep` works on emitted bytes | optimizer | |
| A8 | A | dead code elimination | removes an instruction whose result nothing reads | `GOSSA:460` deadcode, `LLVMPASSES` dce | present, excluded. `dead` exists at `lib/lowering/upper/optimize.chiral:192` and `opt-tfns` ships `fold` alone, by the measurement at `lib/lowering/compile-back.chiral:228-238` | optimizer | |
| A9 | A | aggressive and bit-tracking DCE | removes computations whose bits nothing observes | `LLVMPASSES` adce, bdce | absent | optimizer | |
| A10 | A | dead store elimination | removes a store that a later store overwrites with nothing between | `GOSSA:483` dse | absent | optimizer | ? every `ti-bput` writes a freshly allocated cell |
| A11 | A | store merging | fuses adjacent narrow stores into one wide store | `GCCPASSES:374` pass_store_merging, `GOSSA:484` memcombine | absent. The `pack-u32` write runs are the shape | optimizer, backend | |
| A12 | A | copy propagation and copy elimination | forwards a copy's source to its uses and drops the copy | `GOSSA:459` copyelim, `GCCPASSES` pass_copy_prop | absent, and it wants `B3`. Neither instruction set has a move form, so a copy has no representation to eliminate | IR | |
| A13 | A | value range propagation | derives an interval per value and discharges tests against it | `GCCPASSES:237` pass_vrp, `GOSSA:471` prove | absent. For source-derived facts it wants `B9`, the refinement drop at `lib/lowering/compile-front.chiral:69` | optimizer, type system | |
| A14 | A | bounds-check elimination | removes an index guard a range fact discharges | `GOSSA:480` check bce | partial. Constant-divisor guard elision only, `x-div-imm` at `lib/lowering/x64/mach.chiral:911` | optimizer, backend | |
| A15 | A | redundant test elimination | drops a comparison an earlier comparison already settled | `MLTONSSA` redundantTests | absent | optimizer | |
| A16 | A | useless-value elimination | drops a value and the tuple slot holding it when no consumer inspects either | `MLTONSSA:63` useless | absent | optimizer | |
| A17 | A | sinking to uses | moves a computation down to the block that consumes it | `LLVMPASSES:548` sink, `GOSSA:498` tighten | absent | optimizer | |
| A18 | A | hoisting of common code | lifts a computation both arms perform to the block above them | `LLVMPASSES` gvn-hoist, `GCCPASSES` pass_rtl_hoist | absent | optimizer | |
| A19 | A | constant hoisting | materializes an expensive constant once and shares the register | `LLVMPASSES:425` consthoist | absent | optimizer, backend | ? `x-mov-rax-imm` is already one instruction |
| A20 | A | redundant load elimination | drops a load whose value a live slot already holds | `CRANELIFT:344` replace_redundant_loads | partial. Pattern A of `x64-peep`, the recognizer `peep-hit` at `lib/lowering/x64/mach.chiral:1245` | backend | |
| A21 | A | strength reduction | replaces an expensive operator with a cheaper one on the same value | `LLVMPASSES` slsr, `GCCPASSES` pass_strength_reduction | partial. Power-of-two division and modulo only, `pow2-k` at `lib/lowering/x64/mach.chiral:891` | backend | |
| A22 | A | magic-number constant division | turns division by a constant into a multiply-high and a shift | `GCCPASSES:373` pass_optimize_widening_mul, Cranelift `opts/div_const.rs` | encodings present, pass absent. Inventory §3 row 14 | optimizer, backend | |
| A23 | A | byte-swap idiom recognition | recognizes a shift-and-or chain as a byte reversal | `GCCPASSES:275` pass_optimize_bswap | absent, and it wants a unary prim form, since `ti-prim` is binary | optimizer, backend | |
| A24 | A | widening multiply recognition | recognizes a full-width product and emits the two-register form | `GCCPASSES:373` | absent. `op-mulhi` is the unused half of the shape | optimizer, backend | |
| A25 | A | zero-argument CSE | shares the nullary values a backend keeps re-materializing | `GOSSA:465` zero arg cse | absent | optimizer | ? this target has no global base pointer to share |
| A26 | A | freeze and undef canonicalization | gives an undefined value one canonical form | `LLVMPASSES` canon-freeze | moot. The floor has no undefined value; a trap is chosen instead | | |

Count: 26.

### A-ii. Control flow

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A27 | A | jump threading | redirects a branch whose outcome an earlier branch already determined | `LLVMPASSES` jump-threading, dfa-jump-threading; `GCCPASSES` pass_thread_jumps | wants `B2` and `B5`. `TCode` at `lib/lowering/tal/ir.chiral:41-46` has no label or jump form | IR, optimizer | |
| A28 | A | tail duplication and trace formation | copies a joined tail into each predecessor to expose straight-line work | `GCCPASSES` pass_tracer, pass_duplicate_computed_gotos | wants the same two | IR, optimizer | |
| A29 | A | basic block layout | orders blocks so the hot edge falls through | `GOSSA:503` layout, `GCCPASSES` pass_reorder_blocks | wants the same two. Emission walks the `TCode` tree in source order | IR, backend | |
| A30 | A | empty block trimming and block merging | deletes a block that only jumps onward | `GOSSA:509` trim, `GCCPASSES` pass_cleanup_cfg | moot under the tree shape | | |
| A31 | A | critical edge splitting | breaks an edge from a multi-successor block into a multi-predecessor block | `GOSSA:500` critical | moot. Branches never rejoin, per the inventory's loops section | | |
| A32 | A | if-conversion and conditional-move selection | turns a short branch into a predicated computation | `GOSSA:481` branchelim, `GCCPASSES` pass_if_conversion, `LLVMPASSES` select-optimize | wants `B7` and `C7`. There is no select form in either IR and no conditional-move op in the `Op` sum | IR, backend | |
| A33 | A | branch folding on a known scrutinee | selects the arm a known constructor picks | `MLTONSSA:118` knownCase2 | present. `dispatch`, `lib/lowering/upper/optimize.chiral:130` | optimizer | |
| A34 | A | switch lowering to a lookup table | replaces a compare chain over an enum with an indexed load | `GCCPASSES` pass_convert_switch | present. `table-of`, `lib/lowering/mach/emit-core.chiral:288` | backend | |
| A35 | A | switch lowering to a jump table | replaces a compare chain with an indexed jump | `GCCPASSES` pass_lower_switch | present. `jtb-codes`, `lib/lowering/mach/emit-core.chiral:337` | backend | |
| A36 | A | compare and branch fusion | lets one compare feed the branch with no materialized bool | `GOSSA:506` flagalloc neighbourhood | present. `fused-of`, `lib/lowering/mach/emit-core.chiral:379` | backend | |
| A37 | A | short circuit | shortens a boolean chain that a phi immediately consumes | `GOSSA:461` short circuit | absent | optimizer | ? the surface `cond` already lowers to nested `case` |
| A38 | A | unreachable code elimination | deletes code no entry reaches | `CRANELIFT` unreachable_code, `LLVMPASSES` unreachableblockelim | partial. `prune-fix` at `lib/lowering/compile-back.chiral:211` works at function granularity | optimizer | |
| A39 | C | branch probability annotation | marks the likely edge so layout and scheduling can use it | `GOSSA:502` likelyadjust | absent, and there is no profile to read | optimizer | |
| A40 | A | profile-guided optimization | feeds measured counts back into inlining, layout and unrolling | `LLVMPASSES` pgo-instr-gen, pgo-instr-use; `GCCPASSES:172` neighbourhood pass_ipa_profile | absent, and it wants `B13`. No counter instrument exists in the tree, and `perf` is blocked in this sandbox per `docs/benchmarks/OPTIMIZATIONS-TODO.md:57-58` | optimizer, backend | |

Count: 14.

### A-iii. Loops

Every row here wants the same enabler. Iteration is tail recursion,
`tail-call-of` at `lib/lowering/mach/emit-core.chiral:428` is the one place a
back-edge is identified, and it records nothing.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A41 | A | loop-invariant code motion | hoists a computation whose operands do not change across iterations | `GCCPASSES:137` pass_lim, `MLTONSSA:49` loopInvariant1 | wants `B2`. Named on the parked menu at `docs/benchmarks/OPTIMIZATIONS-TODO.md:44-46` | IR, optimizer | |
| A42 | A | loop unrolling | replicates the body so per-iteration overhead is paid less often | `LLVMPASSES:634` loop-unroll, `MLTONSSA:67` loopUnroll1 | wants `B2`. The ten-iteration `rounds` recursion at `lib/crypto/chacha.chiral:76-80` is the case | IR, optimizer | |
| A43 | A | loop unswitching | lifts a loop-invariant test out and duplicates the loop per outcome | `MLTONSSA` loopUnswitch, `GCCPASSES` pass_tree_unswitch | wants `B2` | IR, optimizer | |
| A44 | A | loop rotation and header copying | turns a top-tested loop into a bottom-tested one | `GOSSA:508` loop rotate, `GCCPASSES` pass_ch | wants `B2` | IR, optimizer | |
| A45 | A | induction variable canonicalization and elimination | rewrites derived counters in terms of one canonical variable | `LLVMPASSES` indvars, `GCCPASSES` pass_iv_canon, pass_iv_optimize | wants `B2` | IR, optimizer | |
| A46 | A | loop deletion, peeling and bound splitting | removes or reshapes a loop whose trip count is known or whose body is dead | `LLVMPASSES` loop-deletion, loop-bound-split | wants `B2` | IR, optimizer | |
| A47 | A | loop fusion, distribution, interchange and jam | reorders whole loop nests for locality | `LLVMPASSES` loop-fusion, loop-distribute, loop-interchange, loop-unroll-and-jam; `GCCPASSES` pass_graphite | wants two things: `B2`, and an array subscript vocabulary | IR, optimizer | ? this tree has no affine array indexing to reorder |
| A48 | A | loop idiom recognition | recognizes a copy or fill loop and emits one block operation | `LLVMPASSES` loop-idiom | wants `B2` and a block-copy op. The byte-library copy recursions are the shape | IR, backend | |
| A49 | A | software pipelining | overlaps iterations to hide latency | `GCCPASSES` pass_sms | wants `B2` and a scheduler | IR, backend | |
| A50 | A | loop introduction from self tail recursion | recognizes a self tail call as a local loop and gives it a header | `MLTONSSA` introduceLoops | absent. This is `B2` wearing a pass name | IR, optimizer | |
| A51 | A | exitification | floats a loop's exit path into a join so the loop body stays small | `GHCPIPELINE:263` CoreDoExitify | absent | optimizer | |
| A52 | A | liberate case | unrolls one iteration so a scrutinee that is constant per call becomes known | `GHCPIPELINE:478` liberateCase | absent | optimizer | |
| A53 | A | loop and SLP vectorization | packs independent scalar work into vector operations | `LLVMPASSES:550` slp-vectorizer, `GCCPASSES` pass_vectorize | wants three things: `B2`, a vector type in `TalTy`, a vector op in the `Op` sum | IR, backend, type system | |
| A54 | A | loop-carried check hoisting | proves an index guard once for a whole traversal | `GOSSA:480` check bce | wants `B2` and the refinement fact the peel drops | IR, type system | |

Count: 14.

### A-iv. Interprocedural

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A55 | A | inlining | copies a callee body into its caller | `GCCPASSES:175` pass_ipa_inline, `CRANELIFT:204` inline, `FLAMBDA:188` the inlining chapter | absent. Inventory §2: no pass inlines a function body. Named on the parked menu at `docs/benchmarks/OPTIMIZATIONS-TODO.md:42-43` | optimizer | |
| A56 | A | partial inlining and hot-cold splitting | inlines the hot prefix and leaves the cold remainder outlined | `LLVMPASSES` partial-inliner, hotcoldsplit | absent, and it wants the profile A40 lacks | optimizer | |
| A57 | A | interprocedural constant propagation | propagates a constant argument into the callee body | `GCCPASSES:172` pass_ipa_cp | wants `B1` | optimizer | |
| A58 | A | specialization on a constant argument | clones a callee against known arguments and rewrites the site | `GHCPIPELINE:304` CoreDoSpecConstr, `FLAMBDA:939` | machinery present, uncalled. `specialize-raw` at `lib/lowering/upper/optimize.chiral:249` has no call site. Named as autospec on the parked menu | optimizer | |
| A59 | A | static argument transformation | drops a recursive parameter that every call passes unchanged | `GHCPIPELINE:199` CoreDoStaticArgs | absent. `rounds`'s state-independent arguments are the case | optimizer | |
| A60 | A | call arity analysis | eta-expands a function to the arity its call sites actually use | `GHCPIPELINE:256` CoreDoCallArity | absent | optimizer | ? closure conversion has already flattened application |
| A61 | A | contification | turns a function called from one return context into a continuation in its caller | `MLTONSSA:54` contify1 | absent. The outlined `<name>$<n>` functions from `outline` at `lib/lowering/upper/lower.chiral:311` are exactly this shape | optimizer | |
| A62 | A | dead argument elimination | removes a parameter no callee body reads | `LLVMPASSES` deadargelim, `FLAMBDA:1120` | partial. Arguments at a callee's `q=0` positions are dropped by `tnc-keep` at `lib/lowering/compile-front.chiral:136`; a live-typed unused parameter survives | optimizer | |
| A63 | A | named return value and return slot optimization | writes a result into the caller's storage with no intermediate | `GCCPASSES` pass_nrv, pass_return_slot | absent, and it wants `B15`, the multi-value return | IR, optimizer | |
| A64 | A | function merging and identical code folding | collapses two functions with the same body into one symbol | `LLVMPASSES:124` mergefunc, `GCCPASSES` pass_ipa_icf | absent. The synthesized `$apply<i>` dispatchers and the `<name>$<n>` outlines are the corpus to test it on | optimizer | |
| A65 | A | devirtualization | replaces an indirect call whose target is known with a direct one | `GCCPASSES` pass_ipa_devirt, `LLVMPASSES` wholeprogramdevirt | partial. `sp-rw` at `lib/lowering/upper/specialize-singleton.chiral:124-132` devirtualizes a singleton dictionary at the `Term` level | optimizer | |
| A66 | A | interprocedural pure and const discovery | proves a callee has no side effect so its call can move or vanish | `GCCPASSES` pass_ipa_pure_const, pass_local_pure_const | present in the type. The module category and the arrow carry it, so no analysis runs | type system | |
| A67 | A | interprocedural alias and points-to analysis | bounds what a call can read and write | `GCCPASSES` pass_ipa_modref, pass_ipa_pta | absent | optimizer | ? the lowered fragment is pure and every cell is freshly constructed, so the question may not arise |
| A68 | A | dead global and unreachable symbol pruning | drops a definition nothing reaches | `MLTONSSA` removeUnused | present. `prune-fix` at `lib/lowering/compile-back.chiral:211`, `filter-erasable` at `:182`, `drop-pruned` at `lib/lowering/upper/specialize-singleton.chiral:228` | optimizer | |
| A69 | A | global constant merging | shares one copy of a repeated constant | `LLVMPASSES` constmerge, `MLTONSSA` duplicateGlobals | partial. `program-lits` at `lib/lowering/compile-back.chiral:124` dedupes string literals and nothing else | optimizer, backend | |
| A70 | A | dispatcher collapse for defunctionalized families | turns an `$apply<i>` dispatch on a known closure tag into a direct call | bucket 1 applied to `closconv-sig` | absent. `dispatch` folds a known constructor inside a `TFn`, and the closure tag reaching the dispatcher is an interprocedural fact | optimizer | |
| A71 | A | tail call elimination | replaces a tail call with argument placement and a jump | `LLVMPASSES:555` tailcallelim, `GCCPASSES:381` pass_tail_calls | present. `tail-call-of` plus `x-tca` at `lib/lowering/x64/mach.chiral:1055`. Demoted past six arguments | backend | |
| A72 | A | whole-program visibility as a starting point | every interprocedural pass sees the entire program with no link-time machinery | `LLVMPASSES` function-import, the LTO family | present by construction. `load-source-batched` builds one `Sig` for the whole batch | optimizer | |

Count: 18.

### A-v. Data representation and memory

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A73 | A | scalar replacement of aggregates | splits a record into its fields and keeps them in registers or slots | `LLVMPASSES:724` sroa, `GCCPASSES:252` pass_sra | absent. The measured `Q4` and `St` cells are the case | optimizer, IR | |
| A74 | A | unboxing of arguments and returns | passes a product's fields instead of a pointer to it | `FLAMBDA:939` unboxing of specialised arguments, `:1016` unboxing of closures | absent, and it wants `B4` and `B15` | IR, optimizer | |
| A75 | A | constructed product result with worker-wrapper | splits a function that returns a box into a worker returning the fields and a wrapper that boxes | `GHCPIPELINE:174` CoreDoCpr with CoreDoWorkerWrapper | absent. `qround` returning a `Q4` is exactly the shape the transform targets | IR, optimizer | |
| A76 | A | demand and strictness analysis | discovers which arguments a function forces | `GHCPIPELINE:495` CoreDoDemand | moot for the strictness half; the language is strict. The boxity half that CPR consumes is the live part | optimizer | |
| A77 | A | argument flattening | passes each field of a tuple argument as its own parameter | `MLTONSSA` flatten, localFlatten, deepFlatten | absent. `sB` in the crypto benchmark is this transform applied by hand, and it allocated zero bytes | IR, optimizer | |
| A78 | A | reference and cell flattening | turns a heap cell used in one scope into locals | `MLTONSSA` localRef, `FLAMBDA:1147` non-escaping references | absent | optimizer | |
| A79 | A | escape analysis | proves a cell does not outlive its frame and allocates it cheaply | LLVM and GCC both, as an enabling analysis | absent. It is the analysis A73 and A78 would otherwise need | optimizer | |
| A80 | A | type simplification and splitting | narrows a data type to the shape its uses require | `MLTONSSA` simplifyTypes, splitTypes | absent | optimizer, type system | |
| A81 | A | known-case optimization across a construction | forwards a constructor into the `case` that scrutinizes it, deleting the cell | `MLTONSSA:118` knownCase2 | partial. `dispatch` selects the arm; the cell is still built | optimizer | |
| A82 | A | common argument elimination | shares an argument every call site passes identically | `MLTONSSA` commonArg | absent | optimizer | |
| A83 | A | common block sharing | merges two blocks with identical bodies | `MLTONSSA` commonBlock | absent | optimizer | |
| A84 | A | constant lifting and top-level let lifting | evaluates a top-level constant once and emits it as static data | `FLAMBDA:815` lifting of constants, `:857` lifting of toplevel let bindings | absent. `docs/benchmarks/crypto-kernel-allocation.md` measures a top-level `(def name Bytes ...)` re-evaluated at every reference, 336 B per reference for a 32-byte key | optimizer, backend | |
| A85 | A | float-out and float-in | moves a binding to the outermost or innermost point that keeps its work shared | `GHCPIPELINE:209` CoreDoFloatOutwards, CoreDoFloatInwards | absent | optimizer | |
| A86 | A | combine conversions | fuses a widening and a narrowing that cancel | `MLTONSSA` combineConversions | moot today. There is one integer width, so no conversion pair exists to fuse | IR, type system | |
| A87 | A | allocation sinking | moves a construction into the arm that consumes it | GHC and flambda both, as part of the simplifier | absent | optimizer | |

Count: 15.

### A-vi. Machine level

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A88 | A | register allocation | assigns values to physical registers with spills where they do not fit | `GOSSA:507` regalloc, `GCCPASSES:518` pass_ira | wants `B3`. The header at `lib/lowering/x64/mach.chiral:7-9` still describes the shipping emitter | IR, backend | ⚑ 2026-10-31: no roster row; `arith` reads 2.0x gcc with nothing else in the loop, [[benchmarks/neuron-loop-allocation]] G4 |
| A89 | A | register coalescing | removes a move by giving both ends the same register | `GOSSA:459` copyelim | wants `B3` | IR, backend | |
| A90 | A | rematerialization | recomputes a cheap value instead of spilling it | `GOSSA:501` phi tighten | wants `B3` | IR, backend | |
| A91 | A | live-range splitting and spill placement | breaks a long range so the pressure peak is local | LLVM and GCC allocators both | wants `B3` | IR, backend | |
| A92 | A | stack slot coloring and frame compaction | reuses one stack slot for values whose ranges do not overlap | `GOSSA` stackalloc.go, `GCCPASSES` pass_live_range_shrinkage | absent. `frame` at `lib/lowering/x64/mach.chiral:53` rounds `8 * nregs` and reuses nothing. This is the slot-retiring allocator ratified in `docs/implementation/rd-packed-cert.md` with zero code written | backend | |
| A93 | A | flag allocation | schedules the condition-code register as a resource | `GOSSA:506` flagalloc | partial. The fused compare-branch owns the flags across a taken jump, locally | backend | |
| A94 | A | instruction scheduling | reorders independent instructions to hide latency | `GOSSA:504` schedule, `GCCPASSES:514` pass_sched | absent. The parked menu at `docs/benchmarks/OPTIMIZATIONS-TODO.md:53-54` makes it wait on counters | backend | |
| A95 | A | machine peephole | rewrites a short emitted instruction window | `GCCPASSES` pass_peephole2 | present. `x64-peep`, `lib/lowering/x64/mach.chiral:1321` | backend | |
| A96 | A | addressing-mode folding | folds an offset or an index into the memory operand | `GOSSA:489` addressing modes, `GCCPASSES` pass_fold_mem_offsets | partial. `x-load-field` at `lib/lowering/x64/mach.chiral:445` folds the field displacement and nothing wider | backend | |
| A97 | A | immediate operand folding | folds a known constant into the instruction encoding | `GCCPASSES` pass_combine | present. `bini-body`, `lib/lowering/x64/mach.chiral:967` | backend | |
| A98 | A | shrink wrapping | builds the frame only on the paths that need it | `GCCPASSES` pass_thread_prologue_and_epilogue | absent. `x-prologue` at `lib/lowering/x64/mach.chiral:65` always builds a frame | backend | |
| A99 | A | leaf-frame omission | skips the frame for a function that calls nothing | `GCCPASSES` pass_leaf_regs | absent | backend | |
| A100 | A | branch shortening and relaxation | picks the smallest encoding that reaches the target | `GCCPASSES` pass_shorten_branches | partial. `x-jne8` and `x-jmp8` at `lib/lowering/x64/mach.chiral:271-273` are rel8 with distances computed at emit time | backend | |
| A101 | A | machine outlining for size | factors a repeated instruction sequence into a called stub | LLVM's machine-outliner, in the codegen registry outside this pin | absent. `outline` at `lib/lowering/upper/lower.chiral:311` outlines for lowering reasons and not for size | backend | |
| A102 | A | post-reload CSE and register renaming | cleans up after allocation | `GCCPASSES` pass_postreload_cse, pass_regrename | moot until A88 exists | backend | |
| A103 | A | delay slot filling, mode switching, subreg lowering | target-shaped chores | `GCCPASSES` pass_delay_slots, pass_mode_switching, pass_lower_subreg | moot on this target | backend | |

Count: 16.

### A-vii. Whole program and search

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| A104 | A | equality saturation | grows an e-graph of equivalent forms and extracts the cheapest | `CRANELIFT:361` egraph_pass, and its rule discipline in `cranelift/codegen/src/opts/README.md` | absent | optimizer | |
| A105 | A | superoptimizer harvesting | mines real code for windows a search can improve | `CRANELIFT:352` souper_harvest | absent. Named on the parked menu at `docs/benchmarks/OPTIMIZATIONS-TODO.md:65-84` | optimizer | |
| A106 | A | alias analysis as an enabling pass | bounds what two memory references can share | `CRANELIFT` alias_analysis.rs, `LLVMPASSES` tbaa, scoped-noalias-aa | absent | optimizer | ? purity plus fresh construction may make it unnecessary here |
| A107 | A | constant phi removal | deletes a phi whose inputs agree | `CRANELIFT:282` remove_constant_phis | moot. There is no phi | | |
| A108 | A | float canonicalization and soft float | normalizes NaN and lowers float on targets without it | `CRANELIFT:292` canonicalize_nans, `GOSSA:475` softfloat | moot. There is no float type | | |
| A109 | A | write barriers, safepoints and GC lowering | inserts the collector's contract | `GOSSA:485` writebarrier, `LLVMPASSES` place-safepoints | moot. The arena only advances and reclaims nothing | | |
| A110 | A | atomic expansion, sanitizer and coroutine lowering | expands language features this floor does not have | `LLVMPASSES` atomic-expand, tsan, coro-early | moot | | |

Count: 7.

**Bucket A total: 110.**

## Bucket B. The IR limitations, as candidates in themselves

Each row here is an enabler. It buys nothing on its own, and a family bucket A
lists separately wants it. The first four are the limitations the
inventory recorded; the rest surfaced while walking the catalogues against this
IR.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| B1 | A | an interprocedural fact environment | gives each function a summary a caller's constant environment can survive into | inventory §2, fact 1 | absent. `fold`'s `cenv` pops the destination at `i-call` (`lib/lowering/upper/optimize.chiral:90`) and `cenv-step` kills it at `lib/lowering/mach/emit-core.chiral:46`. Wanted by A57, A58, A59, A70, and the totality rows F1 to F4 | IR, optimizer | |
| B2 | A | a loop form with a recorded back-edge | names a self or mutual tail call as a loop header above the byte emitter | inventory §2, fact 2 | absent. `tail-call-of` identifies the shape and returns a `Maybe` consumed inside `emit-code`. Wanted by A41 to A54 | IR, optimizer | |
| B3 | A | a location vocabulary | adds move, spill, reload and phi to the instruction set so a value can live somewhere other than its slot | inventory §2, fact 3 | absent. `Instr` at `lib/lowering/tal/ssa.chiral:26-34` gives every constructor a `dst` slot index. Wanted by A12, A88 to A92, and B19 | IR, backend | |
| B4 | A | a non-allocating product form | adds field update, cell reuse, or an unboxed multi-field value | inventory §2, fact 4 | absent. `ti-cona` is the only way to write a cell's fields. Wanted by A73 to A79, D1 to D5, F7 to F10, F24 | IR, backend | |
| B5 | A | a control-flow graph with labels and joins | lets a branch rejoin, which the tree-shaped `Block` and `TCode` forbid | bucket 1, from `GOSSA` and `GCCPASSES` needing a CFG for most of their pipeline | absent. Wanted by A3, A27, A28, A29, A32 | IR | ? terminator-only blocks are a named structural asset, so this row trades one invariant for a family |
| B6 | A | a unary prim form | lets an instruction carry one operand | bucket 3, from the ISA gaps | absent by shape today. `erase-prim` at `lib/lowering/tal/erase.chiral:158-162` refuses any `Op` without exactly two operands, and `ti-prim` at `lib/lowering/tal/ir.chiral:21` has fields `a` and `b`. Typed SSA already allows it: `i-prim` carries a `(List I64)`. Wanted by C3 to C6, C20 to C23 | IR, backend | |
| B7 | A | a select form | a three-operand choose, from which a conditional move falls out | bucket 1, `GOSSA:481` branchelim | absent. Wanted by A32 and C7 | IR, backend | |
| B8 | A | a sub-word integer type | adds a 32-bit or narrower type to `TalTy` | bucket 3, and the measured `band M32` masking | absent. `TalTy` at `lib/lowering/tal/ssa.chiral:21-22` has five members and every integer is `tt-i64`. Wanted by C33, and removes two of `add32`'s three operations at `lib/crypto/chacha.chiral:20` | IR, type system, backend | |
| B9 | A | fact-carrying lowering | carries refinement and quantity facts through the peel into tal | bucket 5, and `docs/benchmarks/TRAIT-OPTS.md`'s open half | absent, with two exact seats. The type peel lowers a refinement to its base at `lib/lowering/compile-front.chiral:69`, and the Pi-chain peel keeps `dom` and drops the quantity `q` at `:85`. Wanted by A13, A14, F7 to F10, F15 to F21 | type system, IR | |
| B10 | A | per-definition totality classification | records which definitions are proven total instead of one verdict for the signature | bucket 5 | absent. `TotalR` at `lib/typing/totality-check.chiral:131` is `tot-proven` or one `tot-holdout`, so there is no per-function fact to key a fold on. Wanted by F1 to F5 | type system, optimizer | |
| B11 | A+C | a cost model | orders two verified candidates | `docs/benchmarks/OPTIMIZATIONS-TODO.md:73-76` | absent | optimizer | |
| B12 | A | a semantic equivalence oracle | decides whether a rewritten straight-line window computes the same function | `docs/benchmarks/OPTIMIZATIONS-TODO.md:67-72` | absent. `re-check` proves types and says nothing about meaning. Wanted by A104, A105, F28 | optimizer | |
| B13 | C | a counter or profile instrument | measures where the time actually goes | inventory §4, and `docs/benchmarks/OPTIMIZATIONS-TODO.md:57-58` | blocked in this sandbox. `perf_event_open` is unavailable in the microVM. Wanted by A39, A40, A56, A94 | tooling | |
| B14 | C | a timing gate inside the test suite | makes a regression fail rather than print | inventory §4: no wall-clock or instruction-count instrument runs inside `tools/test/run-tests.sh` | absent | tooling | |
| B15 | A | a multi-value return form | lets a function return more than one slot | bucket 1, from A63 and A75 | absent. `ti-ret` at `lib/lowering/tal/ir.chiral:43` carries one `src` and `TalSig` at `lib/lowering/tal/ssa.chiral:44` carries one `ret`. Wanted by A63, A74, A75, C38 | IR | |
| B16 | A | an allocation group form | lets several constructions in one straight-line run share one bump check | bucket 4, from the sixteen-instruction `Q4` site | absent. Each `ti-cona` emits its own compare against `heapend` | IR, backend | |
| B17 | A | a vector type and vector operations | adds a wide register class and its ops | bucket 1, A53 | absent | IR, type system, backend | ? a permutation-shaped workload may reach further with narrower changes. ⚑ 2026-10-31: an array-shaped neuron loop gains 1.76x under AVX2, [[benchmarks/neuron-loop-allocation]] |
| B18 | A | a flat indexed array form | adds a value that holds n words with an index operation | bucket 5, and the erased-index rows | absent. A `Bytes` payload is the only indexable storage, reached one byte at a time | IR, surface, type system | |
| B19 | A | a placement certificate format | lets an untrusted allocator propose and a small checker verify | `docs/implementation/rd-packed-cert.md`, ratified 2026-08-02 | designed, zero code. `docs/benchmarks/OPTIMIZATIONS-TODO.md:8-10` states it. Depends on B3 | optimizer, backend | |
| B20 | A | a pass driver with an ordering and a fixpoint | runs passes to convergence instead of once | every catalogue: `GCCPASSES` and `GOSSA` both schedule repeats | absent. `opt-tfns` at `lib/lowering/compile-back.chiral:244` applies `fold` once per `TFn` | optimizer | |
| B21 | A | a pass-level enable switch | lets a pass be measured alone against the self-hosting fixpoint | inventory §1: `dead` alone grades `33 passed, 9 failed` and `fold` alone `42 passed, 0 failed`, recorded at `lib/lowering/compile-back.chiral:228-238` | absent as a mechanism. The measurement was taken by editing the pipeline | optimizer, tooling | |

**Bucket B total: 21.**

## Bucket C. The `Op` sum and the surface bindings

`lib/prelude/prelude.chiral:36-39` declares fifteen constructors and `:59-72`
binds fourteen of them at the surface. Every operation a current ISA offers and
this set lacks is a row here. Two structural facts shape the whole bucket.

The sum is closed and every consumer matches it exhaustively, so one new
constructor edits `op-name` (`lib/prelude/prelude.chiral:44`), `op-parse`
(`lib/lowering/tal/erase.chiral:91`), `op-bytes`
(`lib/lowering/x64/mach.chiral:355-393`) and the clobber table (`:1443`). That
is the cost of every C row that adds a constructor, and what it buys is a name
for something the machine can do. C35 to C37 recognize three of these idioms in
the emitter and name nothing. An operation the backend emits and the language
does not name is the hole `docs/definitions/working-discipline.md` rules on, so
those three rows sit beneath a constructor and substitute for none. `op-mulhi`
is the case already in this tree, and C33 is the row that names it.

`ti-prim` is binary. A unary operation has no representation in the erased IR
regardless of whether the sum names it, which is why B6 sits under so many rows
here.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| C1 | A | rotate left | rotates a word left by a count | bucket 3, x86 `rol` | absent. `rotl32` at `lib/crypto/chacha.chiral:24` spends four operations on what one instruction does | surface, IR, backend | |
| C2 | A | rotate right | the same, rightward | bucket 3, x86 `ror` | absent | surface, IR, backend | |
| C3 | A | byte swap | reverses byte order in a word | bucket 3, x86 `bswap` | absent, and it wants `B6`. Every little-endian pack and unpack in the byte library is the consumer | surface, IR, backend | |
| C4 | A | count leading zeros | counts high zero bits | bucket 3, x86 `lzcnt` and `bsr` | absent, and it wants `B6` | surface, IR, backend | |
| C5 | A | count trailing zeros | counts low zero bits | bucket 3, x86 `tzcnt` and `bsf` | absent, and it wants `B6` | surface, IR, backend | |
| C6 | A | population count | counts set bits | bucket 3, x86 `popcnt` | absent, and it wants `B6` | surface, IR, backend | |
| C7 | A | conditional move | selects one of two words on a condition with no branch | bucket 3, x86 `cmov` | absent, and it wants `B7`. Also the constant-time primitive a cipher wants | surface, IR, backend | |
| C8 | A | add with carry | adds two words plus a carry bit | bucket 3, x86 `adc` | absent, and it wants `C38`: the carry out has nowhere to go | surface, IR, backend | |
| C9 | A | subtract with borrow | the same, subtracting | bucket 3, x86 `sbb` | absent, and it wants the same | surface, IR, backend | |
| C10 | A | bit deposit | scatters low bits of a source into a mask's set positions | bucket 3, x86 `pdep` | absent | surface, IR, backend | ? BMI2 availability is a target question this tree has not asked |
| C11 | A | bit extract | gathers a mask's selected bits into the low end | bucket 3, x86 `pext` | absent | surface, IR, backend | ? same |
| C12 | A | bit field extract | extracts a run of bits given a start and a length | bucket 3, x86 `bextr` | absent | surface, IR, backend | ? expressible as a shift and a mask, so this is a code-size row |
| C13 | A | unsigned less-than | compares two words as unsigned | bucket 3. `op-lti` is signed | absent. Every comparison in the sum is signed, so an unsigned length or index comparison is open-coded | surface, IR, backend | |
| C14 | A | unsigned less-or-equal | the same | bucket 3 | absent | surface, IR, backend | |
| C15 | A | unsigned division | divides two words as unsigned | bucket 3, x86 `div` against `idiv` | absent. `x-idiv-rcx` at `lib/lowering/x64/mach.chiral:195` is the signed form, and the Euclidean correction at `x-div-fix` exists to fix its sign | surface, IR, backend | |
| C16 | A | unsigned modulo | the same | bucket 3 | absent | surface, IR, backend | |
| C17 | A | unsigned multiply-high | the high word of an unsigned product | bucket 3, x86 `mul` against `imul` | absent. `op-mulhi` encodes the signed one-operand `imul` at `lib/lowering/x64/mach.chiral:321` | surface, IR, backend | |
| C18 | A | signed minimum and maximum | picks the smaller or larger of two words | bucket 3 | absent, and it wants C7 to avoid a branch | surface, IR, backend | |
| C19 | A | unsigned minimum and maximum | the same, unsigned | bucket 3 | absent | surface, IR, backend | |
| C20 | A | absolute value | the magnitude of a word | bucket 3 | absent, and it wants `B6` | surface, IR, backend | |
| C21 | A | bitwise complement | inverts every bit | bucket 3, x86 `not` | absent, and it wants `B6`. Expressible as `bxor` against negative one, which is C37's case | surface, IR, backend | |
| C22 | A | negation | the additive inverse | bucket 3, x86 `neg` | absent as an op, and it wants `B6`. `x-neg-rax` at `lib/lowering/x64/mach.chiral:267` exists for the division correction | surface, IR, backend | |
| C23 | A | sign extension from a narrower width | widens with the sign bit | bucket 3, x86 `movsx` | absent, and it wants B8 to have a narrower width to widen from | surface, IR, type system | |
| C24 | A | zero extension from a narrower width | widens with zeros | bucket 3, x86 `movzx` | partial. `x-movzx-byte` at `lib/lowering/x64/mach.chiral:631` does it for one byte inside `ti-bget` and nothing exposes it as an operation | IR, backend | |
| C25 | A | bit test | reads one bit into the flags | bucket 3, x86 `bt` | absent | surface, IR, backend | ? a shift and a mask already fuse to two instructions |
| C26 | A | double-precision shift | shifts a 128-bit pair by a count | bucket 3, x86 `shld` and `shrd` | absent, and it wants `C38` | surface, IR, backend | |
| C27 | A | word-width load from a byte cell | reads eight bytes of a `Bytes` payload as one word | bucket 3 and bucket 4 | absent. `ti-bget` reads one byte, and `unpack-u32` is a library call through `prim2lib` | IR, backend | |
| C28 | A | word-width store into a byte cell | writes eight bytes in one store | bucket 3 and bucket 4 | absent. `ti-bput` writes one byte. The measured 944 B tail of `chacha-block` is sixteen `pack-u32` results and fifteen `bcat` results | IR, backend | |
| C29 | A | block copy | copies a run of bytes with one operation | bucket 3, x86 `rep movsb` | absent. `bcat` is a library call into `nb-bcat` | IR, backend | |
| C30 | A | block compare | compares two runs of bytes | bucket 3, x86 `rep cmpsb` | absent. `str-eq` routes to `nb-beq` | IR, backend | |
| C31 | A | block fill | writes one byte value across a run | bucket 3, x86 `rep stosb` | absent. `brepeat` routes to `nb-brepeat` | IR, backend | |
| C32 | A | a native 32-bit integer type | gives the surface and the IR a width that matches the algorithms | bucket 3, and the measured ChaCha lanes | absent. `add32` and `rotl32` at `lib/crypto/chacha.chiral:20-25` exist only to emulate it, at three and four operations each | surface, IR, type system, backend | |
| C33 | A | a surface binding for `mulhi` | gives the fifteenth constructor a name a program can write | bucket 3. The inventory records `op-mulhi` with no `(extern mulhi ...)` anywhere | absent. Everything below the surface already accepts it: `op-parse` takes the string, `op-bytes` encodes it, the clobber table has its entry | surface | |
| C34 | A | shift semantics for an out-of-range count | states what `shl` by 64 or more means, so the cheap encoding stays correct | bucket 5's semantics-first rule applied to bucket 3 | open. x86 masks the count to six bits and `x-shl-cl` at `lib/lowering/x64/mach.chiral:335` inherits that. No document in `docs/` states the language's answer | surface, type system | |
| C35 | A | backend recognition of the rotate idiom | matches `(bor (shl x n) (shr x (- w n)))` and emits one rotate | bucket 3, the emitter half of C1 | absent, and it names no operation. It costs no change to the closed sum | backend | |
| C36 | A | backend recognition of the narrow-width idiom | matches a mask against a width constant and emits the narrow-register form | bucket 3, the emitter half of C32 | absent, and it names no operation. `band` against 4294967295 is one x86 `mov` between 32-bit registers | backend | |
| C37 | A | backend recognition of the complement idiom | matches `bxor` against negative one and emits `not` | bucket 3, the emitter half of C21 | absent, and it names no operation | backend | |
| C38 | A | a two-result prim form | lets one operation define two slots, which the full product, the carry chain and the divide-modulo pair all want | bucket 3, aggregated | absent. Depends on B15. It is what would let C8, C9, C17 and C26 exist at all | IR | |

**Bucket C total: 38.**

## Bucket D. The measured profile

Every figure below is quoted from `docs/benchmarks/crypto-kernel-allocation.md`
at `ea31370` unless another file is named. That document is **self-hosted**: its
subject is `bin/chirality-bin`, sha256 prefix `7d971a30c0bfda52fc2d952b`. The
older cross-language figures in `docs/benchmarks/language-performance.md` and
`RESULTS-2026-08-01.md` are **Python-hosted**, and no row here leans on them.

The measured shape: 12.9 to 14.0 MB/s at quiet load, 178 to 194 cycles per byte
by conversion from wall clock and no cycle counter read, 5,776 B allocated per 64-byte block, a static
count of 35 operations per byte, and an in-tree non-allocating control running
3.1 to 3.4x faster at quiet load.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| D1 | A | unbox a product returned from a function | returns `Q4`'s four lanes in slots so the cell is never built | bucket 4, §1a: eighty `Q4` at 40 B and ten `St` at 136 B per block, 4,560 B in `rounds` alone | absent, and it wants `B4` and `B15`. `sB` is the hand-written proof that the same arithmetic allocates zero | IR, optimizer | |
| D2 | A | sink an allocation into the arm that consumes it | builds a cell only on the path that keeps it | bucket 4, §1c: the `Q4` site is 16 instructions on the taken path | absent | optimizer | |
| D3 | A | reuse the bump-top cell when the producer is the only consumer | writes the new value over the cell just allocated | bucket 4, and the arena's own shape | absent, and it wants `B4` | IR, backend | |
| D4 | A | hoist the bump check across an allocation group | pays one compare against `heapend` for a run of constructions with a known total size | bucket 4, §1c: `x-galo` emits its own compare and `lea` per site | absent, wants B16 | backend | |
| D5 | A | construct a cell from live values without the slot round trip | writes fields from where the values already are | bucket 4, §1c: the lanes arrive from `[rbp-…]` slots and the cell is a second copy | absent, wants B3 | backend | |
| D6 | A | give the arena a reclaim or rewind point | returns bytes the program can prove are dead | bucket 4: `heapptr` only advances, and 0.120 to 0.135 s of a 0.484 s median is kernel time faulting 578 MB of fresh arena | absent | runtime, backend | |
| D7 | A | replace the quadratic accumulator with a sized output buffer | writes each block into one preallocated buffer | bucket 4, the stream section: `chacha-xor` allocates 295 to 1,191 B per message byte across four sizes, and both allocation and time climb toward 4x per doubling | absent | surface, optimizer | |
| D8 | A | extend a byte cell in place when it is the bump top | appends with no copy and no new cell | bucket 4, and the linearity row F7 | absent, and it wants `B4` | IR, backend | |
| D9 | A | lift a top-level constant definition into static data | emits the bytes once at a fixed address | bucket 4: a top-level `(def name Bytes ...)` is re-evaluated at every reference, 336 B per reference for a 32-byte key and 88 B for a 12-byte nonce | absent. This is A84 with a measurement attached | optimizer, backend | |
| D10 | A | memoize a top-level definition at first reference | evaluates once at run time and caches | bucket 4, the same measurement | absent | runtime | ? D9 subsumes it wherever the definition is total and closed |
| D11 | A | build a serialized block with word stores | replaces sixteen `pack-u32` and fifteen `bcat` with wide writes into one cell | bucket 4, §1a: the 944 B tail of `chacha-block` | absent, wants C27 and C28 | optimizer, backend | |
| D12 | C | an instruction-count instrument | gives the 35-against-110 gap a mechanical reading instead of a conversion | bucket 4, §3, and the inventory's §4 note that no such instrument runs in the suite | absent. Same need as B13 and B14 | tooling | |
| D13 | A | separate the two allocators in the counter | tells `x-alo` traffic from `x-galo` traffic | bucket 4, "What this does not establish" | absent | tooling | |
| D14 | A | measure spills and register pressure | counts what the memory-machine design costs across a kernel | bucket 4, the same section: counting spills was never attempted, and sixteen lanes plus four working values already reach the stack | absent | tooling | |
| D15 | C | a `gcc -O2` comparison for a real cipher | places the self-hosted compiler against a mature one on the same kernel | bucket 4: the comparison never ran, and every cross-language band in the tree is Python-hosted | absent | tooling | |
| D16 | A | attack the text matcher's allocation | the same cell-per-step shape at a different scale | `docs/benchmarks/text-matcher-allocation.md`, self-hosted: 1.11 GB total, matcher 86.8%, OOM-killed at the default scope | absent | optimizer | |
| D17 | A | attack `str-split` and `blank-spans` | two named per-stage shares of that gigabyte | the same file: 6.3% and 6.8% | absent | surface, optimizer | |
| D18 | C | hardware performance counters on bare metal | replaces the cycles-per-byte conversion with a reading | `docs/benchmarks/OPTIMIZATIONS-TODO.md:57-58` | blocked in this sandbox | tooling | |

**Bucket D total: 18.**

## Bucket F. What this language's own structure licenses

These rows come from totality, linearity, erased indices, refinement types, the
closed `Op` sum, module categories and the certificate discipline. A generic
pass catalogue carries none of them, because each rests on a fact the type
system has already proven and a C compiler would have to recover by analysis.
Two of the seven pinned catalogues reach part of this territory: GHC and flambda
both exploit purity, and neither has a totality proof, a quantity or a
refinement to work with.

`docs/benchmarks/TRAIT-OPTS.md` is the previous survey of this axis and its
rows are marked as already-named.

### F-i. Totality

`tot-gate` at `lib/typing/totality-check.chiral:153` runs on the compile path
and its verdict is consumed at `lib/lowering/compile-front.chiral:371`. No
optimizer reads it. `TotalR` is one verdict for the signature, which is B10.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F1 | A | compile-time evaluation licensed by a termination proof | runs a proven-total function on constant arguments at compile time with no fuel and no step limit | bucket 5. Already named in `docs/benchmarks/TRAIT-OPTS.md`'s totality row and as ledger item 13 | absent, and it wants `B10` and `B1`. Zig's comptime and C++ `constexpr` both bound the same risk with fiat or fuel, and a total language reaches it by forbidding partiality. This tree can have it in a partial language | optimizer, type system | |
| F2 | A | full unrolling licensed by the termination proof | unrolls a recursion on a constant argument to completion, with the proof standing in for a trip-count analysis | bucket 5, applied to A42 | absent, and it wants `B10` and `B1`. `(rounds s0 10)` at `lib/crypto/chacha.chiral:128` is the case, and A42's usual requirement (`B2`) does not apply, because unrolling a proven-total recursion needs no loop form | optimizer | |
| F3 | A | hoisting a call out of an arm, licensed by totality | moves a total pure call above a branch with no divergence risk | bucket 5, applied to A18 and A41 | absent, and it wants `B10`. In C the same move needs a proof the call terminates and has no effect, which is why LICM is conservative about calls | optimizer | |
| F4 | A | memoizing a pure call across the build | caches one evaluation of a total call and reuses it for every identical site | bucket 5. Named in the parked menu as the memoized comptime evaluator | absent, and it wants `B10` | optimizer | |
| F5 | A | speculating both arms of a branch | evaluates both sides when both are total and cheap, then selects | bucket 5, and C7 | absent | optimizer, backend | ? it wants a select form and a cost model before it is worth anything |
| F6 | A | partial evaluation of an interpreter against a program | the first Futamura projection, with the totality proof replacing the fuel limit | bucket 5. Named in `docs/benchmarks/TRAIT-OPTS.md`'s specialization row | absent. `specialize-raw` is the mechanism and the policy is the open half | optimizer | |

Count: 6.

### F-ii. Linearity

A `1`-quantity binder is a static single-owner proof. Perceus and Lean both
reach the same reuse through a runtime refcount test; here the fact is in the
kernel judgment. Every row wants two changes: quantities are dropped by
`peel-pi` at `lib/lowering/compile-front.chiral:82`, whose `t-pi` arm at
`:85` keeps `dom` and discards `q`, and there is no field-update form.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F7 | A | in-place field update with no alias analysis | writes through a linear binder's cell instead of allocating a new one | bucket 5. Named in `docs/benchmarks/TRAIT-OPTS.md`'s linearity row | absent, and it wants `B9` and `B4` | IR, type system, backend | |
| F8 | A | in-place byte-cell extension at the bump top | appends to a linear `Bytes` value that is the last cell allocated | bucket 5, and the measured quadratic in D7 | absent, and it wants the same two. The bump-top test is a pointer comparison, which the arena makes trivially decidable | IR, backend | |
| F9 | A | arena rewind at a linear value's last use | pops the bump pointer back when a linear cell is consumed and nothing can alias it | bucket 5, and D6 | absent, and it wants `B9`. Neither a collector nor a refcount is needed for it, which is the part no catalogue carries | IR, runtime | ? it needs the last use to be the bump top, so it applies to a stack-shaped subset |
| F10 | A | destination-passing for a linear result | lets a caller supply the cell the callee writes into | bucket 5, and D5 | absent, and it wants `B9` and `B4` | IR, surface | |
| F11 | A | eliding a defensive copy at a crossing | skips a copy that only exists because ownership was unclear | bucket 5 | absent | IR, backend | ? no measurement here shows such a copy today |

Count: 5.

### F-iii. Erased indices and quantities

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F12 | A | monomorphization with no code-size heuristic | specializes on an index that is already gone at run time, so the specialized copy costs nothing extra to run | bucket 5 | partial. `specialize-singletons` at `lib/lowering/upper/specialize-singleton.chiral:229` monomorphizes a function-bearing record built exactly once, and nothing generalizes it | optimizer | |
| F13 | A | flat layout for a size-indexed type | lays out `n` fields contiguously when `n` is an erased index the checker knows | bucket 5, and B18 | absent | IR, type system | |
| F14 | A | dropping the work that produces an erased value | never computes what a `0`-quantity binder receives | bucket 5 | partial. `tnc-keep` at `lib/lowering/compile-front.chiral:136` drops the argument at every call site. Nothing walks back to delete the computation that would have produced it, because the argument is a type `Term` that never became code | optimizer | ? in the present peel the producer may not exist at all |

Count: 3.

### F-iv. Refinements

A refinement lowers to its base at `lib/lowering/compile-front.chiral:69`,
inside the type peel `term->ntalty`. That single arm is what every row here
wants changed, and it is B9's first seat.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F15 | A | bounds-check elision from a refinement | drops an index guard the type already discharged | bucket 5. Named in `docs/benchmarks/TRAIT-OPTS.md`'s refinement row | partial above lowering, absent below it. `mem-put-checked` at `lib/memory/mem-linear.chiral:26` carries the bound in the type, and the fact stops at the peel | type system, optimizer | |
| F16 | A | Euclidean correction elision | drops the sign-fix sequence when the dividend is proven non-negative | bucket 5, the same row | absent, and it wants `B9`. `x-mod-fix` at `lib/lowering/x64/mach.chiral:241` is the seven-instruction sequence in question | backend, type system | |
| F17 | A | guarded-read elision | drops a three-way range guard on a byte read the type already bounds | bucket 5, applied to `cc-at` at `lib/crypto/chacha.chiral:30-35`, which runs on every byte of key, nonce and message | absent, and it wants `B9` | type system, backend | |
| F18 | A | unsigned reasoning from a non-negativity proof | uses the unsigned compare and the logical shift where the type proves the value non-negative | bucket 5, and C13 | absent, and it wants `B9` | type system, backend | |
| F19 | A | width narrowing from a range proof | drops the mask when a value is proven to fit a narrower width | bucket 5, and the measured `band M32` in `add32` and `rotl32` | absent, and it wants `B9` and `B8` | type system, IR, backend | |
| F20 | A | shift-count elision | drops a count mask when the type proves the count is in range | bucket 5, and C34 | absent, and it wants `B9` | type system, backend | |
| F21 | A | a proof-carrying `Op` | attaches to each operation the refinement its cheap encoding requires, so the encoding choice is a type check | bucket 5, generalizing F16 to F20 | absent | type system, IR | ? it changes the closed sum's shape, which every consumer matches |

Count: 7.

### F-v. Closed sums, categories and the module system

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F22 | A | dense tags with no density analysis | indexes a table by a tag that declaration order already made dense | bucket 5. Named in `docs/benchmarks/TRAIT-OPTS.md`'s tables row | present. `table-of` and `jtb-codes`, and the inventory records that neither emits a bounds check | backend | |
| F23 | A | total coverage with no default arm | omits the unreachable fallback because the checker proved the arms exhaust the sum | bucket 5 | partial. `tt-case` at `lib/lowering/tal/ssa.chiral:38` still carries a `(Maybe Block)` default | IR, backend | |
| F24 | A | transparent single-constructor products | represents a one-constructor type as its fields with no tag and no cell | bucket 5, and D1 | absent. `is-enum` at `lib/lowering/tal/erase.chiral:75` boxes any fielded constructor. `Q4` and `St` are both single-constructor | IR, backend | |
| F25 | A | reordering licensed by the module category | moves or deletes a call because the module declares category A, with no effect analysis | bucket 5 | absent as a pass. The fact is present and unread: the effect-row half (`row-check`, `eff-gate`) is compiled out of the compile path per the inventory | optimizer, type system | |
| F26 | A | dead-call elimination from the frozen port set | treats a call into a port the manifest forbids as unreachable | bucket 5. `ports-manifest` at `lib/lowering/compile-front.chiral:296` intersects the declared profiles into one permitted set | absent as a pass; the manifest is a gate that answers a verdict | optimizer | |
| F27 | A | whole-signature interprocedural passes with no link step | uses the single `Sig` the batch loader builds | bucket 5, and A72 | present as a precondition, unused by any interprocedural pass | optimizer | |

Count: 6.

### F-vi. The certificate discipline

`chk-ok` carries a `TFn` that cannot be formed without `ck-fn` judging it. That
is the structural fact separating this tree from CompCert's position: a verified
transformer must be conservative once, and a checked artifact lets the producer
be reckless every time.

⚑ **Amended 2026-09-08. The guard is no longer on the shipping path.** This
section read that `re-check` at `lib/lowering/upper/optimize.chiral:250` adopts
every residual through `chk-ok`. PRB-70's ruling moved `Checked` and `re-check`
to `prog/optimizer-census.prog:75-76` so `lowering/tal/check` stays outside the
compiler closure, and `opt-tfns` at `lib/lowering/compile-back.chiral:247-250`
now applies `(fold t)` unjudged. Only two comments at
`lib/lowering/upper/optimize.chiral:18` and `:21` remain there.

**The classification below is unaffected, and the reason matters.** `F28` to
`F30` are category A because their properties are provable, which is the test
`docs/definitions/category-bridge.md` states. Where the check currently runs is
a question about the trusted base rather than about typeability, and the two
were collapsed once already in this file's first reading. The discipline stays
available: the census over every emitted `TFn` still runs, gated by
`tools/test/opt-census.sh`. Measured for the ruling, forcing the guard to answer
`chk-ok` emits a byte-identical blob, so it bought no shipped byte.

| # | cat | candidate | what it does | source | status here | touches | doubtful |
|---|---|---|---|---|---|---|---|
| F28 | A | an untrusted search-based optimizer | lets an enumerative, stochastic or model-proposed rewriter run outside the trusted base | bucket 5. Named in `docs/benchmarks/OPTIMIZATIONS-TODO.md:61-84` | absent, and it wants `B12`. `re-check` proves types and says nothing about meaning | optimizer | |
| F29 | A | a checked register allocator | lets an untrusted allocator propose placements and a small checker verify them | bucket 5, and B19. Ratified at `docs/implementation/rd-packed-cert.md` | designed, zero code, and it wants `B3` | optimizer, backend | |
| F30 | A | translation validation for the byte emitter | checks each emitted artifact against its tal source, closing the last trusted gap | bucket 5. Named in `docs/benchmarks/OPTIMIZATIONS-TODO.md:81-84` | absent. `lib/lowering/tal/eval.chiral` is the differential oracle and no module imports it | optimizer, backend | |
| F31 | C | the self-hosting fixpoint as a pass acceptance gate | grades a pass by whether the compiler still compiles itself correctly | bucket 5 | present as a practice, absent as a mechanism. It is how `dead` was excluded, and B21 is the switch that would make it repeatable | tooling | |
| F32 | A | determinism as an admission criterion for a new pass | refuses a pass whose iteration order is unstable, because byte-identity is the self-host's own gate | bucket 5, and ledger element 11 | present as a convention. No check rejects a nondeterministic pass at admission | tooling, optimizer | |
| F33 | A | placing fact-consuming passes above the erasure seam | runs the passes that need types before `erase-fn` discards them | bucket 5 | absent as a policy. `fold` runs on `TFn` above erasure and reads no type fact; every other transformation runs below it | optimizer | |
| F34 | A | choosing semantics so the cheap encoding is correct | settles an open semantic question in favour of the encoding that needs no fixup | bucket 5, and ledger element 6, which records Euclidean division as the case already settled | present for division, open for shifts and string indexing. C34 is the live instance | surface, type system | |

Count: 7.

**Bucket F total: 34.**

## Totals

| bucket | what it drew from | count |
|---|---|---|
| A | the classical pass catalogue, seven pinned pass lists | 110 |
| B | the four IR facts and the enablers found beside them | 21 |
| C | the `Op` sum and the surface bindings | 38 |
| D | the measured profile | 18 |
| F | this language's own structure | 34 |
| | **total** | **221** |

Rows that want an enabler, by the enabler:

| enabler | rows |
|---|---|
| B1, no interprocedural fact | A57, and F1 to F4 in part |
| B2, no loop form | A41 to A49, A53, A54 |
| B3, no location vocabulary | A12, A88 to A91, and F29 |
| B4, no non-allocating product | A74, D1, D3, D8, F7, F8, F10 |
| B5, the CFG, beyond the four | A27, A28, A29, A32 |
| B6, the binary-only prim form | A23, C3 to C6, C20 to C23 |
| B15, the single-slot return | A63, C8, C9, C26, C38 |
| B9, the refinement drop at the peel | A13, A54, F15 to F21 |
| B10, the collapsed totality verdict | F1 to F4 |
| B13, no counter instrument in this sandbox | A39, A40, A56, A94, D18 |

Rows carrying a doubtful mark: 21.

## The typeability column

Every row carries `cat`. The categories are defined at
`docs/definitions/axis-typeability.md` and its three category nodes, the cut rule
at `docs/definitions/splitting-law.md`, and the connectors at
`docs/definitions/joining-law.md`.

Two questions decide a compiler row, and they are independent.

| question | node | what it settles |
|---|---|---|
| is the property provable | `docs/definitions/category-bridge.md`, the provability boundary | the category |
| who does the work and who is trusted | `docs/definitions/certificate-discipline.md`, `docs/decisions/decision-split-checker.md` | the size of the trusted base |

A pass is a total function from IR to IR. It computes a mapping over a data
structure and touches no hardware. A register allocator's output names a
register, and the property it must satisfy is interference, decidable from that
output alone. So the allocator is A, and the certificate at
`docs/implementation/rd-packed-cert.md` is an economy over an A property. The
same reading covers instruction selection, the byte peephole, frame placement
and branch relaxation: each is a rewrite whose equivalence a model of the target
decides.

What stays outside proof is the silicon as it actually executes. Errata,
undocumented behavior, speculation, timing, the physical register file, the
emitted bytes as run, and the bootstrap floor the compiler itself runs on, which
`docs/definitions/category-bridge.md` holds the C way. No row on this list is one
of those referents. Every row is machinery over them, which is why B is empty
here.

A tier is a third thing again. `docs/definitions/floor-agreement.md` records the
native floor as held today by differential execution and fuzz, with a simulation
proof as the target. That is the agreement tier standing in for a proof that
exists in principle, and it is the tier climb
`docs/decisions/decision-split-checker.md` names. It leaves the category at A.

### 1. Counts

| category | rows |
|---|---|
| A | 213 |
| B | 0 |
| C | 7 |
| A+C, under split | 1 |
| cut | 0 |
| total | 221 |

Counting the split row in both halves gives A 214 and C 8.

| bucket | A | B | C | A+C | cut | total |
|---|---|---|---|---|---|---|
| A | 109 | 0 | 1 | 0 | 0 | 110 |
| B | 18 | 0 | 2 | 1 | 0 | 21 |
| C | 38 | 0 | 0 | 0 | 0 | 38 |
| D | 15 | 0 | 3 | 0 | 0 | 18 |
| F | 33 | 0 | 1 | 0 | 0 | 34 |
| total | 213 | 0 | 7 | 1 | 0 | 221 |

The seven C rows are A39, B13, B14, D12, D15, D18 and F31. Six are measurement
instruments and the seventh is the self-hosting fixpoint. The eighth C is the
measured half of B11.

### 2. Twin pairs

Four concepts on this list appear twice on the axis.

| concept | A half | C half | B referent | connector |
|---|---|---|---|---|
| cost | B11 read as a typed graded-cost model, the `cost-typed` side named in `docs/definitions/splitting-law.md` | B11 read as a predictor of real time, with B13, B14, D12, D15, D18 and A39 as its instruments | the executing core's timing and the performance-monitoring unit | bridge |
| the floor the compiler runs on | F32, determinism as a property of a pass, and F33's placement policy | F31, the self-hosting fixpoint, which is agreement over the bootstrap floor | the bootstrap floor and the hardware the checker runs on | bridge |
| constant time | C7's conditional move, with the constant-time property `docs/definitions/category-typed.md` places in A | absent from this tree. A claim that one encoding is data-independent on a real part rests on evidence about that part | speculation and timing on the executing core | bridge |
| ports | F25 and F26, which read the frozen port set as a proof | `kernel-gate`, the runtime check, paired in `docs/definitions/splitting-law.md` | the crossing itself | port-composition |

B11 is the only row the split law cuts here. Its halves carry different effect,
cost and tier weight, so the cut is real. The other three concepts already hold
their halves on separate rows or in another document, and the constant-time C
half is owed.

Three pairings look like twins and are single-category families.

- Register placement. A88 to A93, B19 and F29 are one A family. The certificate
  shape shrinks the trusted base and leaves the category alone.
- A new `Op` and its encoding. C1 to C38 are A. The per-instruction agreement
  obligation `docs/definitions/floor-agreement.md` places on every new tal
  instruction is a tier, discharged by collapse where a floor can reuse the
  reference's own definition and by validation where it cannot.
- Division and its correction. F16 elides a sequence the hardware forces, and the
  sequence and the elision are both provable. `idiv`'s data-dependent latency is
  the C question, and no row here asks it.

### 3. The enablers

About 45 rows want one of nine enablers. An enabler's category is a floor for
the family behind it.

| enabler | row | cat | floor for | binds |
|---|---|---|---|---|
| no interprocedural fact | B1 | A | A57, A58, A59, A70, F1 to F4 | no |
| no loop form | B2 | A | A41 to A54 | no |
| no location vocabulary | B3 | A | A12, A88 to A92, B19 | no |
| no non-allocating product | B4 | A | A73 to A79, D1 to D5, F7 to F10, F24 | no |
| no CFG | B5 | A | A3, A27 to A29, A32 | no |
| binary-only `ti-prim` | B6 | A | A23, C3 to C6, C20 to C23 | no |
| single-slot return | B15 | A | A63, A74, A75, C8, C9, C26, C38 | no |
| the refinement drop at `lib/lowering/compile-front.chiral:69` | B9 | A | A13, A14, F15, F17 to F21 | no |
| the quantity drop at `lib/lowering/compile-front.chiral:85` | B9 | A | F7 to F10, D3, D8 | no |

All nine are A, so every family behind them is free to be A and the floor
constrains nothing. Two of the nine move something other than a category.

- B5 changes a cost. The placement checker at
  `docs/implementation/rd-packed-cert.md` leans on terminator-only tree code so a
  forward walk visits every path once. Joins put dominance and liveness inside
  the checker, which is why that document rejects its option B. A CFG is a
  trusted-base cost paid against an A property that stays A.
- B9 climbs a tier. F15 to F21 are backend fixups today, licensed by the
  differential corpus. Carrying the refinement and the quantity through the peel
  turns each license into a type check, which is the strongest tier the ladder in
  `docs/definitions/certificate-discipline.md` offers.

Two enablers outside the seven carry their own floors.

| enabler | row | cat | floor for | binds |
|---|---|---|---|---|
| the collapsed totality verdict | B10 | A | F1 to F5 | no |
| no counter instrument in this sandbox | B13 | C | A39 | yes, on A39 alone |

B13 is the only floor on this list that binds. A39 carries a measured edge
frequency and nothing derives that number, so the row sits where its content
sits. A40, A56 and A94 consume the number, their correctness stands without it,
and each stays A.

### 4. Cuts

None. Every row was classifiable, including the seven marked `moot`, whose
questions the axis answers where this floor declines to pose them.

A110 was the one row considered for a cut, because it bundles atomic expansion,
sanitizer lowering and coroutine lowering. All three land in A under the
provability test, so the bundle carries one category and the row stands.

### 5. What the column does not settle

Five rows carry a category and turn on a question the tree has not answered. Each
is recorded as A because the property is provable. Each is listed so a later
stage sees the residue.

| row | the open question |
|---|---|
| A93 | whether the placement certificate's location vocabulary reaches the condition-code register. `docs/implementation/rd-packed-cert.md` gives `loc` as a register or a spill slot and names no flags |
| C7 | whether a constant-time claim about `cmov` is part of the row. The op is A and a timing claim about a real part is C, and the row states only the op |
| C34 | which value the language gives a shift by 64 or more. F34 records the question as open, and the classification holds whichever value is chosen |
| B11 | whether the cost model predicts time or counts an abstract cost. The row is split for that reason, and the split resolves the moment the model is stated |
| F30 | whether translation validation means the simulation proof `docs/definitions/floor-agreement.md` targets or the differential oracle it has today. The property is provable either way and the tier differs |

## What this list does not do

It does not rank, score, or order. It does not estimate what any row is worth.
It does not claim that a row's enabler is worth building, only that the enabler
is what the row requires before it can be tried. Several rows overlap on purpose:
A73, A75, D1 and F24 all attack the same measured cells from four different
catalogue traditions, and the next stage decides whether that is one candidate
or four.
