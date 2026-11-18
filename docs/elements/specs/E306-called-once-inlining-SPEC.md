---
element: E306
slug: called-once-inlining
title: "**Called-once inlining over the typed pool: a function with one call site is spliced into it and deleted**"
design: arcs/parts/emitted-speed-X11.md
status: superseded
superseded_by: emitted-speed/X22
updated: 2026-11-09
---

# E306 SPEC: **Called-once inlining over the typed pool: a function with one call site is spliced into it and deleted**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X11.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

⚑ **SUPERSEDE flagged 2026-11-18 and left to the author
(`records/emitted-speed-arc.md` `ES-14`).** `FD-201` (`records/findings.md:5942-5959`)
places every site this SPEC takes, and the 189 it leaves for `emitted-speed/X18`, inside
`emitted-speed/X22`'s contification. No implementation run starts on this file until the
author rules. On a ruling for `X22`: §4's rows K2, T, N, S, P and C and the mutants MS, MD,
MR, MP, MC, MW and MU carry to `X22`'s gate, L2 and M2 invert since the two-leaf site is
taken, and RT and RN follow what `records/author-calls.md:767` becomes at `X22`'s design;
§2's pool census carries, re-derived from `x11r/census.py`
(`records/probes/session-294b32ac.tar.xz`), since `pool-census.py` was archived nowhere;
this element goes `superseded` with `superseded_by:` naming `X22`'s element, and `E306` is
not reused.

Code read at HEAD `ccd99c70`, with other lanes' hunks in `records/lenses/problems.md` and
`tools/test/run-tests.sh` and their untracked peel-index files; none is a file this element
edits but `run-tests.sh`, which step 4 edits by one line staged alone. No file under `lib/`
or `prog/` differs between `074481a2`, where the design's rescope census ran, and HEAD
(`git diff 074481a2 HEAD -- lib/ prog/` is empty). `E265` (`c3c88e3b`) and `E272`
(`58fc1e25`, `da685004`) landed before `074481a2`, so the census already counts them; every
line below was re-taken at HEAD. One probe ran, under `tools/contain/contain.sh -m 1024 -t
600`, peak 35 MB: `pool-census.py`, the design's `census.py` extended to read the whole pool
(every def, since nothing prunes by reachability, `lowering-and-emit/LE30`) with the
recursive-caller test over the whole graph, over the compiler blob the re-audit saved
(byte-identical to HEAD's) and over the 18 roots §2's image table names. Kept in session
`294b32ac`'s scratchpad `e306spec/`. No compiler build and no suite ran.

**Order.** The session's promotion order (agent tier, no ruling) puts `E263` and `E264` before
this element, and `E264`'s own step 0 needs `E263`, `E265`, `E266` and `E280` built
(`docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:141-145`). This SPEC is
written against those four as their audited SPECs state them. What each one carries, and what
breaks without it:

- **`E280`, hard.** `Pass`, `pass-on?`, `shipping-passes` and `pass-set.sh --grade` are its
  (`docs/elements/specs/E280-pass-set-grade-SPEC.md:134-139`, `:226-233`). Without them
  `(p-once)` has no switch to sit behind and no grade to read it alone (design §6, requirement
  2), so steps 3 to 5 have nothing to write against. Steps 1 and 2 read none of it.
- **`E263`, a form, not a need.** It makes `i-call`'s result and `t-ret`'s source lists
  (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:222-224`). The pass needs no n-ary
  return: before it, every walk here reads the scalar `i-call dst` and `t-ret src`
  (`lib/lowering/tal/ssa.chiral:30`, `:41`) and the result rename is `d ↦ m(r)`. What breaks is
  `E263`'s own build: its audited SPEC rewrites the readers of those forms it lists, this module
  is not among them, and landing this element first is a `revisit` of `E263`'s SPEC.
- **`E266`, a form and a count.** It removes `tail-call-of` and states the tail pair as
  `tail-pair` and `tail-edges` in `lib/lowering/mach/tail-area.chiral` with no argument budget
  (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:124-127`, `:171-172`).
  Before it, the cycle test's flag would read `tail-call-of`
  (`lib/lowering/mach/emit-core.chiral:434-446`), which counts a tail pair past six arguments
  non-tail (`:441`): the refusal is wider by the demoted sites and stays sound, since a demoted
  call stacks a frame (design §9). What breaks: `E266`'s step deletes `tail-call-of` and does
  not name this module, so `E266`'s SPEC needs a `revisit`, and row C re-pins when it lands.
- **`E264`, a seat and two shared edits, not a form this pass reads.** It writes
  `unbox-pairs` on `pruned`, threads `entry` through `lower-defs`, `back-program-x`,
  `back-program` and their callers, and adds the census's pool run
  (`docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:214-226`).
  Before it, step 3 would thread `entry` itself (design §3 item 6) and add the pool run itself,
  handing `once-pool`'s pairs straight to `fp-nfns`; `E264`'s audited SPEC, which writes those
  same lines against a tree without this pass, then needs a `revisit` to read `once-pairs`'s
  output and drop its own threading. This element can build before `E264` at that price, a
  `revisit` of both SPECs; it cannot build before `E280`. Steps 1 and 2 read only `E263`'s and
  `E266`'s forms and touch no file `E264` edits.

**Step 0 stops unless `E280`, `E263`, `E266` and `E264` all read built.** A reorder that puts
this element before any of them is a `revisit` trigger on this SPEC, its seat, renaming and
tail rows. `emitted-speed/X10` is a seat order only (design §6) and unminted.
`enforcement/N23` is not a precondition: the design defers the value check to it (§5 question
12). `E301` is no dependency (design §6, re-audit note).

## 1. Deliverable

- **After this runs:** behind `(p-once)`, graded alone and then shipped, one pass over the
  typed pool after `prune-fix` and before `E264`'s unboxing, at both back entries, counts the
  `i-call`s naming each pool function across the pool. A function other than the entry with
  exactly one site, outside itself, is spliced into that site when the site is the tail pair
  or the callee's body has one return leaf, unless the caller lies in a cyclic strongly
  connected component of the pool's call graph with a non-tail edge between two of its
  members. Its `(TFn, NFn)` pair then leaves the pool. On the compiler the pass takes 148 of
  the 452 called-once functions reachable from `compile-main` and refuses 115 for the
  recursive caller and 189 for want of a join, by source census at HEAD; Phase 107 pins the
  pool's own counts. K2's five-step round keeps no call to a pool function.
- **Chosen shape:** Shape B with the tail-or-one-leaf admission and the 2026-11-09 rescope's
  recursive-caller refusal, the design's §5 call (`docs/arcs/parts/emitted-speed-X11.md`
  §5, §3 items 1 to 7, the catalog row at `docs/elements/catalog.md:737`). The rescope is the
  session's interim and no ruling; `records/author-calls.md:767` stays `unreviewed`, deferred
  until `E301` lands.
- **Non-goals:** a callee with several sites (`emitted-speed/X15`); a non-tail site whose
  callee returns from two leaves or more (`emitted-speed/X18`); a reachability prune
  (`LE30`); a second `fold` after the splice (design question 10); the value check
  (`enforcement/N23`, `N43`); the dispatcher probe pool of `back-program-x`, which reads the
  pre-pass pool and never reaches emission.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the use count, `lib/lowering/upper/optimize.chiral` | the tree computes no "used once"; `dead`'s fixpoint answers "used at all" (design §1, catalog) | `uses-instr` (`:145-157`) accumulates source registers and `droppable?` (`:170-177`) asks `(not (imem dst used))`, so `dead` (`:196`) reads registers inside one TFn and never function sites. `dead` is off the shipping path by measurement (`lib/lowering/compile-back.chiral:229-236`). `block-calls` (`compile-back.chiral:155-166`) lists one block's call names with multiplicity and nothing totals them | constrains: the module walks calls itself, as `E264`'s does, since `compile-back` will import it and it cannot import back (`E264` SPEC `:110`). The walk keeps multiplicity, totals into a `Map Str I64` from `prelude/map`, and records each count-1 callee's caller. Only names of pool TFns count; hand-TAL routines and crossing wrappers sit outside the pool. `dead` is not used |
| the IR, `lib/lowering/tal/ssa.chiral` | a `Block` is instructions and one terminator; only `i-call` names a function (design §8) | `Instr` `:27-37`, `i-call` `:30`, `Block` `:40`, `TalTerm` `:41`, `TFn` `:43`. After `E263`, `(i-call (dsts ..) (f ..) (srcs ..) (tys ..))` and `(t-ret (srcs ..))` | constrains: the result rename maps the call's `dsts` pointwise onto the leaf's renamed `srcs`, lengths equal by `ck-fn`'s call rule; the tail pair is `i-call ds f xs tys` then `t-ret ds` with `ds` equal pointwise |
| the tail site the splice reads | `i-call d f xs; t-ret d` (design §3 item 2) | the lowering emits a tail call as that pair (`tail`, `lib/lowering/upper/lower.chiral:384-395`). Since `E265` a transparent `i-con` between call and return is erased to nothing (`lib/lowering/tal/erase.chiral:344-347`, the renaming `:403-410`), so a TFn site `i-call d f; i-con d2 T [d]; t-ret d2` is non-tail on the TFn and tail on the erased form | constrains: two readings for two purposes. The splice's case comes from the TFn; such a site is admitted only with a one-leaf callee, and the transparent `i-con` goes into the leaf. The cycle test's flag comes from the erased form, the frame emit builds |
| the tail flag of the cycle test | `tail-call-of` on the pool pair's `NFn` half, a demoted call past six arguments non-tail (design §3 item 4) | at HEAD `tail-call-of` (`lib/lowering/mach/emit-core.chiral:434-446`, demotion `:441`) reads `TInstr`/`TCode` (`lib/lowering/tal/ir.chiral:21-50`); the pool's `NFn` is `lib/typing/erased-nf.chiral:51` over `NInstr`/`NCode` (`:28-46`), reified by `reify-fn` (`lib/lowering/tal/reify.chiral:57-59`). After `E266`, `tail-call-of` is gone, `tail-pair` has no budget and `tail-edges : TCode -> List Str` lists every tail callee of a body (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:124-127`, `:171-172`) | constrains: the flag is read through `reify-fn` and the emitter's own predicate, `tail-edges`, so the tail rule has one statement and a later change to it moves this pass's count with it. A non-tail edge `c -> x` exists exactly when `c`'s body calls `x` more times than `tail-edges` lists `x`. With `E266` built no demotion remains, so the pool's tail reading agrees with the source census's syntactic one on that axis |
| the frame argument | a tail pair tears the frame down before the jump; every register has its own slot | `x-tca` (`lib/lowering/x64/mach.chiral:1075-1081`) emits `mov rsp, rbp; pop rbp; jmp`; slot `[rbp - 8*(r+1)]` (`:43-45`), the prologue's `sub rsp` over `nregs` (`:73`), `mach-pro` at `nregs` (`emit-core.chiral:539`) | agrees |
| the strongly connected components | one Tarjan walk (design §6 size) | no graph over the pool exists. `E7`'s Tarjan scan (`lib/surface/data.chiral:405-460`) threads its state in association lists (`scc-get`, `:410-414`), linear per lookup, sized for a signature's data declarations; the pool holds 1,911 defs on the compiler | constrains: the same scan, its state keyed on `Map Str` from `prelude/map`, in the new module. One walk over the input pool: the refused set is invariant under every admitted inline (design §3 item 4), so the cheaper reading is taken |
| the renamer | `rmap-block` with a map total over the callee's `nregs` (design §3 item 2) | `rf` is the identity off its map (`optimize.chiral:199-200`); `rmap-instr` renames `dst` and sources (`:203-215`); `rmap-block` the terminator and each branch's `dsts` (`:218-229`). Its callers are `specialize-raw` (`:254-266`) and, since `E265`, the transparent renaming in `erase-fn` (`erase.chiral:497-507`), which applies `rmap-block` at `:507` and imports it at `:27`. `prepend` places a run before a block (`optimize.chiral:120`) | agrees, with the order fixed: the callee's map `m` sends parameter `i` to the call's `i`th source and register `j >= k` to the caller's `nregs + j`; the caller's continuation is renamed by `ds ↦ m(rs)` alone; the result's `nregs` is the caller's plus the callee's |
| the parameter layout | kept parameters are registers `0` to `k-1` | `seed-env` (`lower.chiral:211-212`) under `compile-fn` (`:462-463`); `seed-args 0` (`lib/lowering/tal/eval.chiral:137-139`) | agrees |
| re-erasure | each rewritten TFn through erasure; a caller that fails keeps the input pair (design §3 item 5) | `filter-erasable` (`compile-back.chiral:187-197`) drops a failing TFn, recording a skip only when it holds a non-lowering op (`:192-195`); `erase-fn` (`erase.chiral:291`, `:497-507`) answers `xf-ok` or `xf-err` | constrains: the module calls `erase-fn` on each new caller itself, as `E264`'s imports `erase` (`E264` SPEC `:171-172`); an `xf-err` keeps both input pairs and is counted as an erase refusal, printed beside the other counts, want 0 on the compiler, so the fallback cannot hide a defect |
| the seat | after `prune-fix`, after `X10`, before `E264`, at both entries | `lower-defs` (`compile-back.chiral:278`) binds `pruned` at `:280` and builds `br-ok` at `:281`; `back-program-x` (`:433`) binds it at `:443` and builds `br` at `:445`. `E264` puts `unbox-pairs` between them at both entries and threads `entry` after `ps` (`E264` SPEC `:214-225`) | constrains: `once-pairs` runs on `pruned` and hands its pairs to `E264`'s `unbox-pairs`, at both entries; the entry comes from `E264`'s threading, so design §3 item 6's threading is already in the tree and this element adds none. The dispatcher probe keeps reading `filtered` |
| the switch | requirement 2, graded alone | `Pass` gains a constructor per pass with an exhaustive `pass-tag` (`E280` SPEC `:134-140`); `E264` takes `(p-unbox)` at tag 4 (`E264` SPEC `:212-213`) | constrains: `(p-once)` at the next free tag, re-taken at step 0; the seat reads `(pass-on? ps (p-once))` |
| the census | `prog/optimizer-census.prog` runs `ck-fn` over every TFn the pass rewrote | `cen-one` (`prog/optimizer-census.prog:133-141`); `E280` binds it to the per-TFn seat at `oc-passes`, and `E264` adds the pool run after the per-def loop with `refused-new=0` (`E264` SPEC `:226`, step 2's `opt-census.sh` row `:281-285`) | constrains: the pool run calls `once-pool` before `E264`'s pass and checks every TFn it changed. A result register typed `tt-word` where the call said a data type is accepted by `tal-ty=?`'s word compatibility (design §8) |
| the listing | "read in the listing" (ledger row) | the second Mach renders `rN = call f` (`lib/lowering/listing/mach.chiral:67-69`) and `tailcall f` (`:104-105`); `prog/e259-region-buffer.prog:51-62`, `:103-109` renders one object function's listing in-process | constrains: the gate counts listing lines naming a pool label, in the e259 probe's form |
| the names | free | no `co-` name, `once-pool`, `once-pairs`, `p-once` or `called-once` under `lib/` or `prog/` | agrees; step 0 re-greps |
| the phase | Phase 107 | no `run_phase 107` in `tools/test/run-tests.sh` at HEAD or in the working tree, whose highest is 100; under `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/` only the design names it, and the ledger row | agrees; re-checked at step 0 |

### Every image the pass moves

The pass fires wherever the pool holds an admitted one-site function, reached or not, since
nothing prunes by reachability. By `pool-census.py` at HEAD (source syntax: a `cond` opaque,
`$k` outlines and closure-pass names unseen):

| subject | pool one-site (functions, constants) | admitted | refused, recursive caller | taken (functions, constants) | taken and reached from the entry |
|---|---|---|---|---|---|
| the compiler, `prog/compiler.prog` | 687 (471, 216) | 490 | 117 | 373 (158, 215) | 361: **148 functions**, 213 constants |
| Phase 58's corpus (`tools/test/samples/e39/corpus.tsv`), 16 compiling roots | `holds` 145 admitted, 83 taken; `prose-lint` 517 admitted, 395 taken; `c01_effect` 2; `c15_written` 2; `c02_top`, `c03_rd`, `c06_mk`, `c07_mk_the`, `c19_mem_region`, `c23_ticks` 1 each; `c04_app`, `c09_seal_pure`, `c12_field`, `c21_two`, `c22_written`, `c25_neutral` none | | | | |
| Phase 61's `Q`, `tools/test/samples/e259/q_no_buffer.prog` | none | 0 | 0 | 0 | 0 |
| Phase 25's R6, `tools/test/samples/e185_apply_word.prog` | 2 | 2 | 0 | 2 | 2 |

- **The compiler's closure.** All 148 taken functions are reachable from `compile-main`, as
  the census counts only those; the pool adds 213 reached constants read once (a constant
  read is a zero-argument `i-call`, `lower.chiral:292-296`). So the compiler's own emission
  changes at several hundred sites the moment `(p-once)` ships, and the shipping step's
  first agreement is `C2 == C3` (`docs/definitions/working-discipline.md:35-41`): `C1`
  carries the pass and was emitted without it.
- **The byte pins.** Ten corpus roots move their `elf-sha256` (`holds`, `prose-lint`,
  `c01_effect`, `c02_top`, `c03_rd`, `c06_mk`, `c07_mk_the`, `c15_written`,
  `c19_mem_region`, `c23_ticks`); six stay by source. A further move among the six, or in
  `Q`, comes only through a one-arm `$k` outline or a closure-pass name the source cannot
  show, and is named in the commit. `blob-sha256` and `observation` never move. R6 moves
  (two taken), so it reads red alone at the shipping step, the stale-pin case its header
  names (`tools/test/apply-word.sh:49-53`).

### Prior art

`records/findings.md` FD-51 pins the rule: GCC's called-once stage (`GCCIPAINLINE:88`), LLVM's
sole call to a local function (`LLVMINLCOST:2197-2200`), Chez's single reference
(`CHEZCP0:3040-3041`), Go's once-called closure (`GOINLGO:60`), seven of eight surveyed
inliners (`:1171`); termination by (a) an ancestor check, (b) a structural refusal computed
once, GHC's loop breakers over SCCs, or (c) a growth cap that terminates nothing
(`:1185-1191`). This pass terminates by a measure, the pool's size, and its refusal is (b)'s
kind: a graph property of the input.

FD-197 (`records/findings.md:5894-5903`) corrects FD-51 §2 on the guard, and the refusal's
precedent reads FD-197, not FD-51 alone. Neither GCC nor LLVM exempts a called-once callee
from its stack guard, and rustc has none. GCC's called-once stage runs `can_inline_edge_by_limits_p` and with it
`caller_growth_limits` (`GCCIPAINLINE:1224`, `:557`, `:2616-2617`), which refuses a merged
frame past 256 B, eleven times the largest frame on the inline chain and the caller's own
estimate together (`:266-269`), and caps the callee at 4,000 insns and loop depth 6
(`:1229`, `:1234`), so FD-51's "no size budget" overstates GCC; its recursion test is a
self-edge only and its stack guard reads no recursion fact. LLVM's sole-call rule is a cost
discount (`LLVMINLCOST:2200-2201`); its stack refusal is separate and fires only when the
caller calls itself directly and the callee's static allocas pass 1,024 B
(`LLVMINLCOST:2810-2812`, `:2930`, `LLVMINLCOSTH:58`). rustc's MIR inliner has no
called-once rule and refuses a callee from which its caller is reachable (`RUSTMIRINL:385`,
`:780-788`). On the 115 refused sites, by FD-197's census: GCC would admit most, LLVM would
admit the 52 whose caller recurses only through other functions and test the 63 direct
self-callers against 1,024 B, and rustc would refuse the 49 whose callee lies in the caller's
component. This pass's refusal follows LLVM's in kind, widened from a direct self-call to any
cycle, narrowed to non-tail recursion, with no byte threshold, so it is stricter on recursion
than every published guard. FD-197 leaves the byte mapping unsettled: GCC and LLVM count stack
variables and allocas, this backend's frame is a slot per register, and no per-site register
count was taken. Whether a byte measure replaces the cycle test is the `E301` revisit's
question (§5), not this build's.

- **Constraints carried into §3:** the module's own call walk with multiplicity; the tail
  flag through `reify-fn` and `tail-edges`; the Map-keyed Tarjan scan over the input pool;
  the renaming order; the per-inline `erase-fn` with its counted refusal; the seat before
  `unbox-pairs` with `E264`'s `entry`; `(p-once)`'s tag; the census before `E264`'s run;
  the listing read; the module enters the compiler's closure only at step 3.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 add a module no compiler file imports, so the compiler's blob stays
byte-identical; step 3 wires it switched off and promotes; the grade reads it on; step 4
gates it; step 5 ships it and promotes; step 6 writes the records.

### Step 0: re-checks, no commit

- **Preconditions.** `docs/elements/ledger.md` reads `built` for `E280`, `E263`, `E266` and
  `E264`, and their forms are in the files: `Pass`, `pass-on?`, `shipping-passes` in
  `lib/lowering/passes.chiral`; `i-call`'s `dsts` and `t-ret`'s `srcs` in `ssa.chiral`;
  `tail-pair` and `tail-edges` in `lib/lowering/mach/tail-area.chiral`; `unbox-pairs`
  between `prune-fix` and `fp-nfns` at both entries with `entry` threaded;
  `tools/test/pass-set.sh --grade` runnable. Any absent stops the run.
- **The lock.** The promotion lock on `bin/chirality-bin` is agent-tier procedure with no
  human-tier home: `.planning/DISPATCH-QUEUE.md`, "Promotion lock on `bin/chirality-bin`"
  (`:1230`). Before each promoting step (3 and 5), wait for any live `LOCK` to release,
  append `LOCK bin/chirality-bin: <session> for E306 step <n> from <HEAD>`, and after the
  landing commit `RELEASE bin/chirality-bin: <session>, E306 step <n> at <commit> (binary
  <sha8>, <bytes> B)`. One lock per step.
- **A worktree of HEAD**, outside the shared tree; every step edits there, and no other
  session's hunk is staged.
- **The base is its own fixpoint**, in the worktree: `prog/compiler.prog`'s blob resolved with
  `chirality_blob_file`, checked non-empty, saved; `bin/chirality-bin` compiles it under
  `ulimit -s unlimited` to `C1`, checked non-empty and `cmp`ed equal to `bin/chirality-bin`.
  A difference stops the run: the promoted binary is not HEAD's fixpoint, and step 3's
  expectation would rest on nothing.
- **Phase 107** re-grepped across `tools/test/run-tests.sh`, `docs/elements/specs/`,
  `docs/arcs/parts/` and `.planning/`; if taken, the next free number, stated in step 4's
  commit. `(p-once)`'s tag read off `pass-tag`. The names of §2 re-grepped.
- **Every line cited in §2** re-read; a moved line re-pinned in the commit, not re-decided.
- **The baseline:** the gate-check baseline saved (the suite, ledger-lint, the lens check),
  with Phase 58's N61, Phase 61's `Q` and Phase 25's R6 read green into it.
- **Readings on the promoted binary**, each through `tools/contain/contain.sh -m 1024 -t
  600`, one at a time: K2's five-step probe written to `tools/test/samples/e306/k2_sep.prog`
  from `docs/arcs/parts/crypto-primitives-K2.md:119-135` and design §2 probe 1, its output,
  its `heap-allocated` delta and its round's listing recorded (the design read
  `sink=1591270390`, 2,400,000,048 B over 10,000,000 rounds, four calls and a tail `jmp` at
  `17a6769d`; `E264` may have moved the bytes since); **`E282`'s tracer before**,
  `tools/bench/crypto-kernel.sh trace`, all six rows saved (`sB` read 27,360 instructions,
  6,640 slot loads, 7,040 slot stores per block at `ff0f419d`,
  `docs/benchmarks/crypto-kernel-allocation.md:342-437`); the self-compile's wall time, best
  of five.

### Step 1: the count and the admission, unwired

- **Target:** new `lib/lowering/upper/called-once.chiral`; new `prog/e306-once-probe.prog`.
- **Change:**
  - `called-once.chiral`, importing `prelude/prelude`, `prelude/map`, `lowering/tal/ssa`,
    every top-level name prefixed `co-` but its entries:
    - `co-calls : Block -> (List Str)`, every `i-call` name in a block tree with
      multiplicity, exhaustive over `Instr` and `TalTerm`.
    - `co-index : (List TFn) -> CoIx`, a `Map Str I64` of counts over pool names and a
      `Map Str Str` from each count-1 callee to its caller.
    - `co-leaves : Block -> I64`, the `t-ret` leaves of a block tree.
    - `co-site : Block -> Str -> CoSite`, the one site of a name in a caller's tree, as
      `co-tail` (the call is the run's last instruction and the terminator is `t-ret` of its
      `dsts`) or `co-inner`.
    - `co-admit : Str -> CoIx -> (List TFn) -> Str -> CoAdm`, the entry name, the index, the
      pool and a callee: `co-yes`, or `co-no` with a reason, one of `count`, `self`,
      `entry`, `leaves`.
  - `e306-once-probe.prog`, a `prog/` leaf outside `prog/compiler.prog`'s closure, on
    `prog/e259-region-buffer.prog`'s pattern (it runs the front and the back in-process):
    reads a source blob and an entry, builds the pool to `prune-fix`, and prints `count`
    lines: pool size, one-site functions, admitted at a tail site, admitted with one leaf,
    refused for leaves, for self, for the entry. It asserts nothing and exits 0.
- **Size:** module about 70 lines, probe about 60. S.
- **Build:** no compiler source in the closure changes, so the build rule's generations are
  not owed (`docs/definitions/working-discipline.md:23-24` conditions them on the
  compiler's own sources changing), as `E266`'s step 1 reads it (its SPEC `:150-156`). The
  step resolves `prog/compiler.prog`'s blob before writing either file and after, checks
  both non-empty and `cmp`s them equal, then compiles the probe once with the promoted
  binary.
- **Measurement:** the probe over step 0's compiler blob, beside the source census's 687
  one-site, 490 admitted; the pool differs by the lowering's `$k` outlines and the closure
  pass's names, and the difference is the record. Written to
  `records/emitted-speed-arc.md` as a measurement row.
- **Commit:** one, by pathspec: the module, the probe and the record row, naming the two equal
  blob hashes.

### Step 2: the cycle test and the refusal counter, unwired

- **Target:** `lib/lowering/upper/called-once.chiral`; `prog/e306-once-probe.prog`.
- **Change:**
  - imports `lowering/tal/reify` and `lowering/mach/tail-area`.
  - `co-graph : (List (Pair TFn NFn)) -> CoG`, per pool function its callees in the pool
    with a non-tail flag: `reify-fn` on the `NFn`, every `ti-call` and `ti-calln` name
    counted against the names `tail-edges` lists (§2, the tail-flag row).
  - `co-sccs : CoG -> (Map Str I64)`, each function's component, `E7`'s Tarjan scan
    (`lib/surface/data.chiral:405-460`) with its index, lowlink and stack keyed on `Map Str`.
  - `co-rec-callers : CoG -> (Map Str I64) -> (Map Str Bool)`, the members of every
    component of two members or more, or of one with a self-edge, that holds a non-tail edge
    with both ends inside it.
  - `co-admit` gains the reason `recursive`, read after `leaves`; the count of `co-no
    recursive` is the refusal counter.
  - the probe's `count` mode prints `refused-recursive` and, under `-v`, each refused
    callee and its caller.
- **Size:** module about 45 lines, probe 5. S.
- **Build:** as step 1, the blob `cmp`ed equal before and after.
- **Measurement:** the probe over step 0's blob, beside the source census's 117 pool-wide
  (115 of 263 among reached functions). **Stop:** if `check-let3`, `check-let2`,
  `check-let` or `strip-binder` reads admitted, or K2's `s-round` reads refused, the test is
  not the design's (§3 item 4, §5's limit) and the run stops and reports.
- **Commit:** one, by pathspec: the module, the probe and the record row, naming the two equal
  blob hashes.

### Step 3: the splice, the deletion, re-erasure and the seat, switched off

- **Target:** `lib/lowering/upper/called-once.chiral`; `lib/lowering/passes.chiral`;
  `lib/lowering/compile-back.chiral`; `prog/optimizer-census.prog`;
  `prog/e306-once-probe.prog`.
- **Change:**
  - `called-once.chiral` imports `lowering/upper/optimize` and `lowering/tal/erase`:
    - `co-map : I64 -> I64 -> (List I64) -> (List (Pair I64 I64))`, the callee's total map:
      parameter `i` to the call's `i`th source, register `j` from `k` to the callee's
      `nregs - 1` to the caller's `nregs + j`.
    - `co-splice : TFn -> TFn -> TFn`, caller and callee: at a tail site the run before the
      call `prepend`ed to the callee's renamed body; at an inner site the callee's renamed
      body with its one `t-ret rs` replaced by the run after the call and the caller's
      terminator, both renamed by `ds ↦ rs`. The site may sit in any branch of the caller's
      tree. `nregs` is the sum.
    - `once-pool : (List DData) -> Str -> (List (Pair TFn NFn)) -> OnceR`, the datas, the
      entry and the pool, answering `(once-out (pairs (List (Pair TFn NFn))) (inlined I64)
      (refused-leaves I64) (refused-recursive I64) (refused-erase I64) (changed (List
      Str)))`. It reads the graph and the refused callers once, then walks the callees in
      pool order: an admitted callee `f` with caller `c` is spliced; the new `c` goes
      through `erase-fn`; on `xf-ok` `c`'s pair is replaced in place, `f`'s pair leaves, and
      every count-1 callee whose caller was `f` now has caller `c`; on `xf-err` both input
      pairs stay and `refused-erase` counts it. Unchanged pairs keep their positions, so a
      pool with no candidate comes out equal to its input.
    - **Termination,** stated in the module's header beside FD-51 §3
      (`records/findings.md:1185-1191`): the measure is the pool's size, and each splice
      deletes its callee. One walk in pool order reaches the fixpoint, because admission
      only falls: an inline copies no site, so counts hold; a tail splice adds leaves to its
      caller and a one-leaf splice turns the callee's tail sites inner, and neither makes a
      site tail or removes a leaf; the refused set is fixed by the input (design §3 item 4).
      The self test reads the current caller map, so the unreached cycle `f -> g -> f` stops
      at `g`'s self-site, the case a stale list gets wrong (design §3, termination).
  - `passes.chiral`: `(p-once)` at the next tag, its header line naming the seat.
    `shipping-passes` unchanged.
  - `compile-back.chiral`: `(import "lowering/upper/called-once")`; `once-pairs`, at both
    entries, `(pass-on? ps (p-once))` running `once-pool datas entry pruned` and handing its
    pairs to `E264`'s `unbox-pairs`; the header above `opt-tfns` gains one paragraph naming
    the pool seat, its order before `E264` and its switch.
  - `optimizer-census.prog`: the pool run calls `once-pool` at `oc-passes` before `E264`'s
    pass and checks every TFn in `changed`; it prints a `once` line with the four counts and
    `refused-new`.
  - `e306-once-probe.prog`: the `count` mode runs `once-pool` and prints its counts; a
    `list` mode prints, per pool TFn after the pool passes of a given set, its listing in
    the e259 probe's form; an `elf` mode writes the ELF `compile-all-p` answers for the set.
- **Size:** module about 125 lines more (map 10, splice 55, driver and deletion 50, erase
  10), `passes` 3, `compile-back` 15, census 15, probe 40. M.
- **Build:** the BUILD RULE in full ([[working-discipline]]). The pass is off, so emission
  is unchanged and step 0 made the base its own fixpoint: the first agreement is `C1 ==
  C2`. Under the lock.
- **Before promote:** the suite at step 0's baseline; the census over step 0's saved blob
  equal to its step 0 output but the new `once` line, `refused-new=0`; the probe's `count`
  over the same blob with `refused-erase 0`, a nonzero value stopping the run; the probe's
  `elf` mode with `(p-once)` added over `k2_sep.prog`, its output equal to step 0's.
- **Commit:** one, by pathspec, naming `C1 == C2` and the binary's sha256 and size.

### The grade, between step 3 and step 4, no source change

- `tools/test/pass-set.sh --grade` with step 0's `shipping-passes` plus `p-once`, over the
  whole suite under `tools/contain/contain.sh` as the tool runs it (`E280` SPEC `:226-235`).
  It must read: agreement by `G4`; every phase tally equal to the shipping series'; no
  `differs` line, which is the design's row "every suite subject's output equal with the pass
  off and on"; the census line `refused-new=0`. Recorded in `records/emitted-speed-arc.md`
  with the commit graded, host and wall time, the row landing in step 4's commit. Any other reading stops the run before step 4, and
  the fix is a new step 3 commit graded again.

### Step 4: Phase 107, the pass still off in shipping

- **Target:** new `prog/gate-called-once.chiral` (the judge); new `tools/test/called-once.sh`
  (the front end); new `tools/test/samples/e306/` (the subjects of §4 and
  `counts.tsv`); one line of `tools/test/run-tests.sh`.
- **Change:**
  - the subjects, each headed by its row. Every entry calls its subject twice, so the only
    candidates in a subject are the sites its row names.
  - the front end in `tools/test/transparent.sh`'s form (`:1-40`): resolves each subject
    once; resolves the probe through `judge_blob` over `lib/` and over each mutant's scratch
    `lib/`; materializes `E306_COUNT_REV`'s `lib/` and `prog/` with `git archive`, defaulting
    to step 3's commit, and resolves its `prog/compiler.prog` blob for row C; hands
    everything to the judge on stdin; builds nothing and judges nothing. Each mutant edit is
    refused unless its needle occurs once and the file changed. `--record` has the judge
    write `counts.tsv` from the compiler under test. No `timeout` and no stderr file: every
    deadline is the judge's, through `gj-run` (`records/author-calls.md:546`, `:547`).
  - the judge, built by the promoted binary through `tools/test/judge.sh`'s `judge_build`
    (`records/author-calls.md:545`, `:546`): the probe compiled by the compiler under test
    (`CHIRALITY_COMPILE` or the promoted binary), run per subject at `shipping-passes` and
    at `shipping-passes` plus `(p-once)`; each mutant's probe the same over its scratch
    `lib/`, no compiler built; every row's red set under each mutant predicted in the judge
    and compared (the witness native, `:548`; a run mutant owed by every row, `:549`).
  - `run-tests.sh`: `run_phase 107 "called-once inlining over the typed pool (E306)"
    called-once.sh`, and the registration witness's entry.
- **Size:** judge about 260 lines, front end 90, subjects about 10 files. M.
- **Build:** no compiler source changes; the blob `cmp`ed equal before and after.
- **Check:** Phase 107 green with every mutant red exactly on its predicted rows; a row red
  wider than predicted is recorded in the commit with the reason (`E265`'s practice); the
  suite at step 3's reading plus Phase 107.
- **Commit:** one, by pathspec: the judge, the front end, the subjects, `counts.tsv`, the
  `run-tests.sh` line and the grade's record row, naming the two equal blob hashes.

### Step 5: ship

- **Target:** `lib/lowering/passes.chiral`; `tools/test/samples/e39/corpus.tsv`;
  `prog/gate-region-buffer.chiral` only if `Q` moved; `tools/test/opt-census.sh`.
- **Change:**
  - `passes.chiral`: `(p-once)` joins `shipping-passes`.
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate as
    `CHIRALITY_COMPILE`. The diff moves only `elf-sha256`, on §2's ten roots and any root
    the commit names with its outline or closure name; a moved `blob-sha256` or
    `observation` stops the run.
  - `Q` read; re-pinned from the candidate only if it moved, with the reason in its ⚑ note's
    form (`prog/gate-region-buffer.chiral:557-565`).
  - `opt-census.sh`: one row reading the `once` line, `refused-new=0` and `inlined` above 0,
    no figure pinned, since the live blob moves with every compiler change (`E264` SPEC
    `:281-285`); mutant MU, `once-pool` answering its input unchanged, red at that row alone.
- **Build:** the BUILD RULE in full. The pass now runs on the compiler's own 148 reached
  functions and 213 reached constants, so `C1` (emitted without it) and `C2` differ for that
  reason alone, and the first agreement is `C2 == C3`; `C1 != C2` on its own reports a
  correct build. Stop at `C4`. Under the lock.
- **Before promote:** the suite beside step 4's reading, every subject's output unchanged;
  N61 green against the re-recorded corpus; Phase 61 green; Phase 25 read, R6 red alone (R1
  to R5 ok) as §2 predicts, or green; Phase 107 green through the candidate as well as the
  probe; **`E282`'s tracer after**, `tools/bench/crypto-kernel.sh trace` in the worktree
  with the candidate as its `bin/chirality-bin`, beside step 0's six rows; the self-compile's
  wall time, best of five, the base and the candidate interleaved. Tracer prediction: `galo`,
  `gbnw` and the other byte columns unchanged on all six subjects, since an inline moves no
  allocated byte (design probe 1); `sB` unchanged in every column, since `arx` holds no
  one-site callee on its path; `instr` and the slot columns fall on `sD`, `sR1`, `sF` and `sA`
  by the boundaries removed, `dround` spliced into `rounds` among them (`rounds` recurses
  only by its self tail call, `lib/crypto/chacha.chiral:100-104`). A byte column that moves
  stops the run unpromoted.
- **Commit:** one, by pathspec, naming `C2 == C3`, the moved corpus rows, `Q`'s reading,
  R6's, and the tracer and wall-time pairs.

### Step 6: records

- **Target:** `docs/elements/ledger.md` (`E306` to `built`, Phase 107 named);
  `docs/arcs/emitted-speed-arc.md`'s roster row `X11` (`:337`) to `built`;
  `docs/definitions/status-ledger.md` (a row for the pass); `records/emitted-speed-arc.md`
  (a row: the grade, row C's pinned counts and the live blob's beside them, the tracer before
  and after, the wall times, the census `once` line); `tools/test/apply-word.sh` only if step
  5 read R6 red alone, its default moved to step 5's commit with the header note in its form
  (`:38-53`).
- **Check:** ledger-lint at baseline; Phase 25 green at the new default.
- **Commit:** one, by pathspec, no source.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1, 2 and 4 add files outside the
> compiler's closure and prove it by an equal blob.

## 4. Conformance gate

- **Named phase:** Phase 107, `tools/test/called-once.sh`, judged by
  `prog/gate-called-once.chiral`.
- **Baseline:** Phase 107 absent. Step 0's K2 readings and tracer rows; the source census of
  §2.

| row | subject (`tools/test/samples/e306/`) | want, pass on |
|---|---|---|
| K2 | `k2_sep.prog`, five steps at `(-> (1 s L) L)`, `s-round` as `(iota (chi (pi (rho (theta s)))))`, `go` as `(go (s-round s) (- n 1))`, 10,000,000 rounds | `go`'s listing holds `tailcall go` and no `call` or `tailcall` naming a pool label; the five steps and `s-round` absent from the pool; output equal to pass-off's (`sink=1591270390` at step 0 unless `E264` moved it); `heap-allocated` delta at or below pass-off's, both printed; count line inlined 6, refused 0 |
| T | a one-site callee at the caller's tail pair | the caller's listing holds no `tailcall` of it; callee absent; output right; inlined 1 |
| N | a one-site one-leaf callee at an inner site, the caller reading only the result after the call | no `call` of it; callee absent; output right; inlined 1 |
| L2 | a one-site callee with two leaves at an inner site | `call` kept; callee present; output right; refused-leaves 1 |
| RT | a one-site callee at the tail pair of a caller that recurses through a non-tail self call | `tailcall` kept; refused-recursive 1 |
| RN | the same at an inner site, one leaf | `call` kept; refused-recursive 1 |
| S | an unreached function whose only site is itself, and an unreached pair `f -> g -> f` of single tail sites | compiles; output right; the self-only function present; one of `f`, `g` left, calling itself |
| P | the partial-map witness: the caller reads after the call a register whose number the callee also defines | output right |
| C | `prog/compiler.prog`'s blob at `E306_COUNT_REV` | inlined, refused-leaves, refused-recursive, admitted equal `counts.tsv`; refused-erase 0; the live blob's counts printed beside, unpinned |

- **Row C's pin.** Measured at step 4 from the pool. The source census reads
  117 refused-recursive of 490 admitted pool-wide at HEAD (115 of 263 among reached
  functions), and step 3's blob adds the module's own helpers. The pin is a fixed blob, so
  an unrelated `lib/` edit that adds a helper moves only the live reading. **A change
  re-pins it** with `called-once.sh --record` in its own commit, which names why, when it
  moves the reading at the pinned blob: a change to this pass's rules, to `tail-pair`, to
  the lowering's outlines or to the closure pass; `X10`'s wiring and `X15`'s widening are
  known ones, and `X18`'s join takes the leaves refusals. When the pinned revision no longer
  loads under the current front end, the commit that finds it moves `E306_COUNT_REV`'s
  default and re-records in one commit, as `E185_BASE_REV` ages
  (`tools/test/apply-word.sh:49-53`). `E301`'s landing moves nothing here.

| mutant | edit, in `called-once.chiral` unless named | red rows |
|---|---|---|
| MO | `(p-once)` left out of the probe's set | K2, T, N, S |
| MS | the self test answers admitted | S (emit refuses the missing label), C (18 functions in the compiler's pool have their only site in themselves, by source) |
| M2 | the leaves test answers admitted | L2 (the call gone, the static instruction count above pass-off's), C; if re-erasure refuses the copies instead, L2 reads green and C's refused-erase moves, still C |
| MD | a callee refused for `leaves` or `recursive` has its pair dropped as though spliced | L2, RT, RN (emit refuses the missing label) |
| MR | the caller's `dsts` left unrenamed | N, P, K2 (an output differs) |
| MP | `co-map` mapping the parameters alone | P; K2, since `go`'s `n` (register 1) is read after `s-round`'s splice and `s-round` defines a register 1 |
| MC | the recursive-caller test answers admitted | RT, RN (spliced, read in the listing), C (refused-recursive 0) |
| MW | the test counting every non-tail call a member holds, inside its component or not | K2 (`go` refused: it tail-calls itself and calls `s-round` inner, so `s-round` keeps its call), C (refused-recursive above its pin) |
| MU | `once-pool` answering its input unchanged, in `opt-census.sh` (step 5) | the `once` row alone |

- **Outside Phase 107:** the grade's equality of every suite subject with the pass off and
  on (between steps 3 and 4); the census's `refused-new=0` (`opt-census.sh`).
- **Expected:** Phase 107 green, every row at its want, each mutant red exactly on its
  predicted rows; the build rule at `C1 == C2` in step 3 and `C2 == C3` in step 5.
- **Done when:** Phase 107 prints one green line on the promoted binary with `(p-once)` in
  `shipping-passes`, every mutant red on its predicted rows, and the compiler at `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:** the multi-leaf inner sites, 189 on the compiler
  (`emitted-speed/X18`); a callee with several sites (`emitted-speed/X15`); the per-rewrite
  value check (`enforcement/N23`, `N43`), which quantifies over this pass once built; the
  reachability prune (`LE30`); a second `fold` after a splice.
- **The named limit and its trigger.** The recursive-caller refusal stands until
  `records/author-calls.md:767` is ruled; nothing in the pass keys on `E301`. **Revisit
  trigger:** `E301` step 5 landing, after which F1's premise, a slot per register
  (`lib/lowering/x64/mach.chiral:43-45`), no longer describes the frame. `E301`'s SPEC names
  this revisit (`docs/elements/specs/E301-rd-packed-SPEC.md:668`). The revisit re-asks `:767`
  on spill-word frames with peak stack measurable, or dissolves it, and weighs FD-197's byte
  guards (LLVM's 1,024 B on a direct self-caller, GCC's 256 B and elevenfold chain growth)
  against the cycle test; a ruling that drops or bounds the refusal changes `co-rec-callers`
  and re-pins row C. No step here.
- **Research landed:** FD-197 (`records/findings.md:5894-5903`), the stack guards of GCC,
  LLVM and rustc beside FD-51 §2, carried into §2's prior art. Still open in it: the byte
  figures each guard compares were not computed for any site, and the release tags were not
  pinned.
- **Reported:** this module's Map-keyed Tarjan scan beside `E7`'s association-list scan
  (`lib/surface/data.chiral:405-460`) is one algorithm stated twice; folding them into one
  needs a home the session names.
- **Follow-on:** `E280`, `E263`, `E266`, `E264` (preconditions); `E301` (the trigger above);
  `emitted-speed/X15`, `emitted-speed/X18`, `emitted-speed/X10`; `E296`, whose step 0 waits
  on this element.
- **Related:** [[arcs/emitted-speed-arc]], [[arcs/parts/emitted-speed-X11]],
  [[arcs/parts/emitted-speed-X19]], [[arcs/enforcement-arc]], [[records/findings]] FD-51,
  FD-55, [[benchmarks/OPT-CANDIDATES-2026-09]] (`A55`, `B5`).
