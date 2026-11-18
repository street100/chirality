---
element: E296
slug: value-numbering-over-typed-pool
title: "**Value numbering over the typed pool: a pure computation is computed once where an earlier copy dominates it**"
design: arcs/parts/emitted-speed-X16.md
status: audited
updated: 2026-11-18
---

# E296 SPEC: **Value numbering over the typed pool: a pure computation is computed once where an earlier copy dominates it**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X16.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read on the working tree at `7c42eec5`. Three probes ran through `bin/chirality`
(contained, 1024 MB), each under 60 s, kept in this session's scratchpad `spec2/`:
`arrfd.prog` and `arrsp.prog` (§2, the linear-element row) and a source census over the
import closures of every compiling `corpus.tsv` root, Phase 61's `Q` subject and Phase 25's
fixture, run with the design's `census.py` and `nullary.py` (§2, the image row). No
compiler build, suite or census over the compiler ran.

**Order.** Every element this one builds on is unbuilt at `7c42eec5`, so their forms are
written from their audited SPECs and step 0 re-reads each built file before any edit.
`memory-discipline/M16`, minted as `E298` (`docs/elements/ledger.md:551`, its SPEC in draft
at `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md`), closes PRB-195; the design makes it a precondition of both elements
(`docs/arcs/parts/emitted-speed-X16.md:402-403`) and `M16`'s own question 9 puts itself
first (`docs/arcs/parts/memory-discipline-M16.md:240`). `E274` supplies extern honesty, on
which the purity set rests (design §5 question 5). `E280` supplies the switch
(`docs/elements/specs/E280-pass-set-grade-SPEC.md:128-160`). `E264` is last of its five
(`E263`, `E265`, `E266`, `E280` before it, `docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:26-35`)
and writes the post-prune seat this pass extends. `E294` puts `dn` on `tt-case`
(`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:190`), which the
register-type map reads. `E321` (`emitted-speed/X22`, contification, its SPEC at
`docs/elements/specs/E321-contification-over-typed-pool-function-SPEC.md`) runs its
`cfy-seat` after `E318`'s `csp-seat` and ahead of `E264`'s pass (its SPEC `:21-25`,
`:69-74`), and its one-entry placement moves a callee's body into its caller's TFn (`:237-243`),
which is where this pass meets the repeats a call boundary hid. This element lands after
`E321`, strict: the two seats share `compile-back.chiral`'s seat lines, `passes.chiral`'s
tags, `optimizer-census.prog`, `run-tests.sh` and `corpus.tsv`; this element imports the
register-type module `E321` creates at its step 2 (§2, the operand row); and its walker meets
`E321`'s `t-cont` (§2, the walk row). The chain is `E266`, `E318` and `E264`, then `E319`
(after all three, E319 SPEC `:121-127`), `E320` and `E321` (`:61-74`), then this element,
so `E318` is strict before it through `E319`. Its `csp-seat` runs earlier in the pipeline,
and its copies `#(spec:<k>:<name>)` are absent from the pre-closure Sig, so a call to one
is never a key, as with `E264`'s workers. `enforcement/N23` (designed, unminted, `docs/arcs/enforcement-arc.md:577`)
is the per-rewrite value check the ledger row names. **Step 0 stops unless `E298`,
`E274`, `E280`, `E264`, `E294`, `E321` and `N23`'s element are all built.**
`E297` goes in either order; whichever lands first builds the facts carrier (§2, the
carrier row) and the other reads it.

⚑ 2026-11-18: this paragraph, §1, the seat and switch rows and step 0 named
`emitted-speed/X11`'s element, the called-once inliner, as the pass this one follows.
`X11` (`E306`) is superseded by `X22` (`E321`), `records/author-calls.md:781`. The wait
was on the inliner's position, design question 6 (`docs/arcs/parts/emitted-speed-X16.md:327`),
and on the shared files (`:393`); no rule of this pass reads `X11`'s splice, so the wait
moves to `E321` whole (`records/emitted-speed-arc.md` ES-18).

## 1. Deliverable

- **After this runs:** behind `p-vn`, graded alone and then shipped, one pass over the
  typed pool after `prune-fix`, `E321`'s contification and `E264`'s unboxing walks each TFn's
  block tree with a scoped table and drops an instruction whose key an earlier dominating
  instruction already holds, renaming its register to the earlier one, under the four rules
  of `docs/arcs/parts/emitted-speed-X16.md:262-285`. `call2` then allocates 80 B per
  iteration where it allocated 160 B, `prim2` runs `prim1`'s instruction count, and
  `lin3`, `lin4`, two `heap-allocated` reads, a `buf-get` pair across a `buf-put` and a
  sibling pair keep both copies.
- **Chosen shape:** Shape A's pass half, the call at `docs/arcs/parts/emitted-speed-X16.md:254-260`,
  with the admission rule at `:262-285` and the linearity argument at `:287-305`.
- **Non-goals:** constant cells (`E297`); hoisting out of a loop (`emitted-speed/X21`,
  design question 2); run-time sharing (`emitted-speed/X17`, question 3); a merge across
  sibling arms or onto a path that did not run the computation; building join points
  (`emitted-speed/X18`, `E320`), whose bodies this pass walks under §2's walk row.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the instruction set, `lib/lowering/tal/ssa.chiral:27-37` | keys over `i-const`, `i-prim`, `i-call`, `i-con`, `i-blen`, `i-bget`, `i-sget`; never `i-bnew`, `i-bput`, `i-sput` | ten arms. `i-bput` and `i-sput` define no register, so nothing can take one. `i-bnew` and `i-blen` are built by no lowering: `lib/lowering/upper/lower.chiral` holds neither, and `blen` and `bget` lower as `i-prim` by name (`mk-calls`, `:263-271`; `lib/prelude/prelude.chiral:96-97` declares both `->`). `i-bget` comes only from `bbuf-get` (`lower.chiral:239`), on a `Bbuf` operand | constrains: the key function has no `i-bnew` arm, so rule 4's `i-bnew` clause holds by construction; the `i-blen` and `i-bget` arms keep the design's operand test and no source reaches them on `tt-bytes` or `tt-str` today, which §4 states; a `Bytes` read is an `i-prim "bget"` keyed under rule 2's prim clause |
| operand types | "`i-bget` on an operand typed `tt-bytes` or `tt-str`; `i-sget` on `Arr` or `Harr` alone" | an instruction carries its result type and no operand type (`ssa.chiral:27-37`). `buf-get` and `arr-get` both lower to `i-sget (sw64)`, `hbuf-get` and `harr-get` to `i-sget (sw16)` (`lower.chiral:237-238`). A TFn's kept parameters are registers `0` to `k-1` (`seed-env`, `:211-212`); a branch binds `dsts` at the constructor's field types (`tail-branches`, `:416-426`, `append-binders` at `:208`) | constrains: the pass builds a register-type map per TFn from the parameters, each instruction's `ty` (`I64` for `i-bget`, `i-blen`) and each branch's `dsts` typed from the field list of the data `tt-case`'s `dn` names (`E294`). An operand absent from the map is never a key. One module carries the map, `lib/lowering/tal/reg-types.chiral`, beside `ssa.chiral` and `ret-arity.chiral`, importing `prelude/prelude` and `lowering/tal/ssa` and never `lowering/tal/check` (PRB-70), every name `rty-`, mirroring `ck-fn`. **`E321`'s SPEC creates it**, at its step 2 (E321 SPEC `:108`, `:219`, `:226-229`); `contify.chiral` and `vnum.chiral` both import it, and this element writes none of it. Its arms against this pass's needs: the four on which `vn-tymap` and `cfy-rtys` differed are `tys` on `i-call`, `tt-bytes` for `i-bnew`, the `t-cont` scope and each `Cont` entry at its declared types, and this pass needs all four, since an `i-sget`'s pointer may be a call's result, an `i-blen`'s operand an `i-bnew`'s, and a body's operand an entry parameter or read; no arm this pass reads is absent from the module (parameters; `ty` on `i-const`, `i-prim`, `i-con`, `i-sget`; `tt-i64` for `i-bget`, `i-blen`; branch `dsts` through `dn`). The pass reads the per-TFn answer, one entry per register (E321 SPEC `:228-229`): a key reads only registers defined once (the renamer row), so the scoped answer and the per-TFn one agree on every register it keys, and a read it adds to a `Cont` takes its type there. ⚑ 2026-11-18: this row built the map inside this pass as `vn-tymap`; two mirrors of `ck-fn` already differed on four arms, so the map is one module (ES-18) |
| purity at the back end | "the kernel's arrow per global and per extern, carried front to back as one name set" (question 5) | `NDef` carries no arrow (`lib/lowering/lowspec.chiral:56-57`); `NPrim` carries name, params and return (`:67`), and `prims->n` drops a prim whose type does not lower (`lib/lowering/compile-front.chiral:461-475`). `ty-crosses` answers whether any arrow of a type's Pi spine is effectful (`lib/typing/kernel.chiral:327-332`), and `row-crosses` reads any entry or row variable as crossing (`lib/typing/effect-row.chiral:76-82`), so `(st s)` crosses and `buf-get` is impure | constrains: the purity set is every name in `sig-globals` and `sig-prims` whose type has `ty-crosses` false, computed from the Sig `front-load` answers |
| which Sig | "beside `E83`'s `lu`" | `ca-round` holds the Sig `front-load` answered and hands it to `front-round`, which runs the closure pass before the bridge (`lib/lowering/compile-all.chiral:34-39`, `compile-front.chiral:519-520`) | constrains: the set is read off `ca-round`'s `sig`, before `closconv-sig-x`, so a `$applyn` dispatcher (`disp?`, `lib/lowering/compile-back.chiral:367`), a lifted lambda and `E264`'s workers are absent from it and their calls are never keys. That holds the design's dispatcher exclusion by construction |
| the scope prims | `"scope mark"`, `"scope zero"`, `"scope win"`, `"scope dup"` never keys | `E82`'s SPEC lists six textless rows, `"scope fwd"` and `"scope setfwd"` beside those four (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:228-236`); a textless row carries a TAL signature and no Sig declaration. The seal exits sit in `prim-table` with no Sig either (`compile-back.chiral:62-71`) | constrains: none of them is in the purity set, so all six and the three exits are never keys under rule 2's purity test. A second test by name would carry no run mutant, so the purity test is the one mechanism, and gate row K reddens under its mutant |
| linearity at the back end | rule 3, "`d`'s type is neither linear (the kernel's registry, `sig-ldatas` with the linear atoms) nor `tt-word`" | a linear data type keeps its name, `tt-data dn` (`lowspec.chiral:30-34`). A linear atom does not: `Sock`, `LSock`, `Fd`, `Clock`, `Timer`, `Env` lower to `nt-i64` and `Backend` to `nt-str` (`compile-front.chiral:42-59`, `:95-96`) | constrains: rule 3 reads `tt-data dn` against `sig-ldatas`, `tt-word`, and `E319`'s linear mark `tt-lin`, which no producer puts on an instruction's result today (E319 SPEC `:73`, `E321`'s row LN marks reads alone, its SPEC `:387`); row LL holds the arm. An atom result is invisible at `TalTy`. No `->` extern yields an atom: the three pool externs that name `Pool` are `->` over an inner `=>` (`lib/ports/pool.port:27-31`), so `ty-crosses` holds them impure, and `adopt-fd` is `=>` (`lib/ports/fd.port:32`). The one source route is the hole in the next row |
| a linear element in a region buffer | "a non-linear value never holds a linear one, since the loader refuses a linear value in a field at omega" (design `:290-291`) | `Arr`, `Buf` and their kin are field-less data (`lib/memory/buf.chiral:34-38`), so the field rule never sees `A`. Probe `arrsp.prog`: a linear `Sp` sealed into `(Arr Sp 1)` and read twice by `arr-get` (`->`, `buf.chiral:47`), each read consumed by `get`, checks and exits 40. `arrfd.prog`: the same with `(adopt-fd 7)` checks and closes fd 7 twice | constrains, and a hole the pass does not widen: two `arr-get` reads of one index already return one word. Over `Arr Sp` the read's `ty` is `tt-data "Sp"` and rule 3 refuses the merge (row LA); over `Arr Fd` the word is `tt-i64`, and a merge hands the same fd word to both uses the source already hands it to. The design's sentence is false today and the hole is PRB-200 (`records/lenses/problems.md:2725`), owned by `checker-core/CK57`, whose design refuses a linear element at every copying container through `checker-core/CK35` (`docs/arcs/parts/checker-core-CK57.md:259`); once that builds, `arrsp` no longer checks and row LA retires. This element does not wait on `CK57`: every merge is value-equal, since the dropped instruction's key equals the dominating one's over the same registers, so the merged program reads each linear value as often as the source does. Either form `CK57` names (`docs/arcs/parts/checker-core-CK57.md:4`, an unrestricted element type or a read that moves the element out) changes which programs check, and the pass merges only instructions whose keys agree, so a program `CK57` admits keeps that equality. The route PRB-200 opens past a merge is `E83`'s free at a boxed case of `Sp` reached twice, with or without this pass |
| the walk | "a scoped table walked down the `Block` tree the way `fold` walks constant facts" | `fold-block` folds the run, then hands its facts to every branch and the default, each from the parent's map (`lib/lowering/upper/optimize.chiral:125-135`, `:143-145`) | agrees: a branch starts from its parent's table and remap, and two siblings share no entry. `E319` adds `t-cont` and `t-jump` to `TalTerm` (E319 SPEC `:65`), every walker over it exhaustive (`:67`), and `E321` binds each continuation and each several-entry group as a `t-cont` whose bodies are entered from several jumps, group members jumping to one another (E321 SPEC `:237-250`). `E319` checks a body under its entry alone and each jump's reads against the file at the jump (E319 SPEC `:29-31`, `:167`, mutants at `:260-261`). Constrains: a `t-cont` walks its scope from the current table and remap, and each body from the table and remap at the binding point, the run the `t-cont` ends, which every jump into the body follows (the dominator walk of LLVMEARLYCSE:9; `E319`'s `fold` hands a body an empty environment, E319 SPEC `:69`, a coarser form of the same rule). Each `Cont`'s `reads` are renamed by that remap and deduplicated. A merge inside a body onto a register `r` defined outside it adds `r`, at its type in the map, to the reads of every body whose file must then hold it: the merge's body, each body enclosing a member out to the block that defines `r`, and the innermost body around each `t-jump` to a member, repeated until no reads change. A register a `Cont` reads that is first defined after the binding point, in the scope or a body, is never dropped, since the binding point's remap cannot rename that read. A `t-jump` is renamed as a terminator. Rows J, J2, J3 and J4, mutants MJ, MR, MN and MV. ⚑ 2026-11-18: §5 left this arm to `X18`'s SPEC to write into `vn-block`; `E320` (`X18`) lands before `E321` and so before this element, when `vn-block` does not exist, and its SPEC carries no such write, so the arm is this element's (ES-18) |
| the renamer | "renaming through the `rmap` renamer" | `rmap-instr` renames `dst` and every source (`optimize.chiral:204-219`); `rmap-block` renames the terminator and recurses into branches with their `dsts` (`:227-232`) | constrains: each instruction is renamed by the accumulated remap before it is keyed, so a chain merges (the second `(mk3 i)` merged makes the second `(sum3 ..)`'s operand equal); a dropped instruction's `(d, d')` joins the remap the rest of the run, the terminator and every branch read. `nregs` stays. Single assignment is not a property of the pool once `E319` lands: `ck-instr` conses a definition with no lookup, `E319` accepts a read redefined at its type before a jump and a body reading a register the scope reused (E319 SPEC `:77`, `:243-244`, `:269-270`), and `E321` places a one-entry callee that redefines its parameter register (its rows LD, question 7, E321 SPEC `:388`, `:116`). A key over a redefined operand, or onto a redefined register, names two values, and a remap of a redefined `d` renames uses that read the later definition. Constrains: per TFn the pass counts definitions (parameters, instruction `dsts`, branch `dsts`, `Cont` parameters), and a key is formed only when its operands and its result are each defined once, so every register it names holds one value wherever it is visible and the linear row's value-equality holds; the lowering draws every register fresh (`ssa-fresh`, `lower.chiral:161`), so no merge on today's pool is lost. Rows R1 and R2, mutant MU |
| the seat | after `prune-fix`, after `X11` and `E264`, before erase (question 6); `X11` is now `E321`, `records/author-calls.md:781` | `back-program-x` binds `pruned` at `compile-back.chiral:443` and builds `br-ok` from `fp-nfns pruned` at `:445`; `lower-defs` does the same at `:280-281`. The pool is `(TFn, NFn)` pairs, erased before the prune (`filter-erasable`, `:189-197`). `E264` puts its pass between the two lines at both entries and re-erases what it changed (its SPEC `:96`, `:107`) | constrains: `vn-pool` runs after `E264`'s pass at both entries, which runs after `E321`'s `cfy-seat` and `E318`'s `csp-seat` (E321 SPEC `:24`, `:69-74`); `E321` threads `entry` into `back-program-x` and `lower-defs` after `ps` and into `back-program` first, and moves these lines (its SPEC `:103`), so step 0 re-takes the seat by text. `vn-pool` answers the rewritten TFns and their names, and `compile-back` re-erases those through `erase-fn` in `E264`'s form. An `xf-err` on an output is a defect and answers `br-err` naming the function. The dispatcher probe keeps reading the pre-pass pool |
| the switch | requirement 2, graded alone | `Pass` gains a constructor per pass with an exhaustive `pass-tag` (`E280` SPEC `:134-140`); `E264` takes `(p-unbox)` at tag 4 (its SPEC `:100`) | constrains: `(p-vn)` at the next free tag at landing, after `E264`'s 4, `E318`'s 5 and the tags `E320`'s `p-cont` and `E321`'s `p-contify` take (E321 SPEC `:120`), re-taken at step 0; the seat reads `(pass-on? ps (p-vn))` |
| the facts carrier | "Purity per global and prim and the linear set reach the back end as name sets beside `E83`'s `lu`" (catalog row) | `FR` (`compile-front.chiral:456-458`) and `back-program-x`'s four arguments (`compile-back.chiral:432`) carry neither. `E83` adds `(lin (List Str))` to `fl-ok`, its reclaimed set `lu`, narrower than the registry (its SPEC `:74-75`) | constrains: a record `BFacts`, `(bfacts (pure (List Str)) (lin (List Str)))`, in `lowspec.chiral`, the neutral transport (`:59-67`); `back-facts : Sig -> BFacts` in `compile-front.chiral`, the purity set and `sig-ldatas`; `ca-round` hands `(back-facts sig)` to `back-program-x`; `back-program` (`:341-351`) and its one outside caller `prog/e259-region-buffer.prog:151` pass `bfacts-none`, both lists empty, so the pass merges nothing there. `E83`'s `lu` stays its own value |
| the value check | "each merge a value-checked rewrite under `N23`" (ledger row) | `N23` is unminted; its row quantifies over every pass on the typed pool (`docs/arcs/enforcement-arc.md:577`) | constrains: step 0 reads `N23`'s built entry and step 1 routes `vn-pool`'s per-TFn pair through it as `N23`'s SPEC prescribes for a pool pass. The stop is kept: `N23`'s check runs `tal-eval` over a TFn and its arguments (`lib/lowering/tal/eval.chiral:130`), the pool this pass rewrites, and the ledger row makes each merge a checked rewrite (`docs/elements/ledger.md:549`) |
| the census | `E264` extends `prog/optimizer-census.prog` to check every TFn its pass rewrote (its SPEC `:115`) | the census imports `lowering/compile-back` | constrains: the census runs `vn-pool` after `E264`'s pass at `oc-passes` and checks each output TFn; every before-and-after reading runs over step 0's saved blob |
| the phase number | numbered at SPEC | `run_phase` lines at `7c42eec5` end at 100 (`tools/test/run-tests.sh:424`, `E241`); a grep for `Phase 101`, `phase 101` and `run_phase 101` over `docs/`, `records/`, `tools/`, `prog/` and `.planning/` returns nothing; 97 to 100 are named by `E294`, `E295`, `E278` and `E241` | constrains: Phase 101, re-checked at step 0; `E297` takes 102. At `d334e1e0`, `docs/arcs/parts/memory-discipline-M17.md:297` also names Phase 101, `docs/arcs/parts/lowering-and-emit-LE45.md:438` takes 104 and `E298`'s SPEC 103, so step 0's rule moves this element to the next free number unless `M17`'s claim has gone |

### Every image

The pass fires only where an admitted dominated repeat exists, so it moves exactly the
images whose code holds one. The prelude closure alone holds none: 12 defs, no dominated
repeat (census over `prelude/prelude`'s closure). Over the import closures at `7c42eec5`, by
source census before contification:

| pin | subject | source repeats | prediction |
|---|---|---|---|
| Phase 58's N61, `tools/test/samples/e39/corpus.tsv` (`tools/test/effect-row.sh:23-25`) | 16 compiling roots | `holds` 60 rewrite sites, `prose-lint` 610, `c19_mem_region` 1, the other 13 none | the rows of `holds`, `prose-lint` and `c19_mem_region` move; the other 13 move only where `E321`'s contification exposes a repeat |
| Phase 61's `Q`, `prog/gate-region-buffer.chiral:309`, want at `:331` | `tools/test/samples/e259/q_no_buffer.prog`, 12 defs | none | unmoved |
| Phase 25's R6, `tools/test/apply-word.sh:147`, `:206-216` | `tools/test/samples/e185_apply_word.prog`, 16 defs | none | unmoved |

The census counts source applications before contification, so a prediction is a floor read at
the step. Step 3 handles each pin as `E265` does (its SPEC `:119`): `effect-row.sh --record`
re-records `corpus.tsv` in the commit that moves it, the `elf-sha256` column the only one
moved and the moved rows named in the commit; `Q` is read green at step 3 and re-pinned from
the candidate in the same commit if it moved; R6 is read at step 3, and if it reads red alone
(R1 to R5 ok) step 4 moves `E185_BASE_REV`'s default (`apply-word.sh:147`, the header at
`:38-46`) to step 3's commit with a note in the header's form.

- **Constraints carried into §3:** the register-type map from `E321`'s `reg-types.chiral`; keys over registers defined once; rule 3 over `tt-lin`; the
  `t-cont` arm with its reads closure; the purity set from the pre-closure Sig; the facts carrier; the remap
  applied before keying; the seat after `E264`'s pass at both entries with re-erasure; `(p-vn)`'s tag; `N23`'s route; Phase 101.
- **Refusals:** none. The arr-get hole is pre-existing and the pass does not widen it.

### Prior art

`records/findings.md` FD-184 (`:5737`) pins the fork. LLVM's EarlyCSE merges a later
instruction into a dominating one and admits a call only when it reads no memory
(`LLVMEARLYCSE:9`, `:92`, `:122`); MLton's commonSubexp admits a primitive declared
functional (`MLTONCSE:161`) and every constructor application (`:165`); GHC's
ok-for-speculation is the licence this pass does not take (`GHCCOREUTILS:2136-2150`).
The pass takes EarlyCSE's scoped-table form over a dominator walk, here the block tree.
No pinned source keys admission to a static linear free; that rule is the tree's own.
Unpinned and owed to an `FD` row: Click (PLDI 1995), Alpern, Wegman and Zadeck
(POPL 1988), LLVM GVN and NewGVN, GCC FRE (FD-184 NOT SETTLED).

## 3. Change plan (ordered, commit-sized)

### Step 0: re-checks, no commit

- `docs/elements/ledger.md` reads `built` for `E298`, `E274`, `E280`, `E263`,
  `E265`, `E266`, `E318`, `E264`, `E294`, `E319`, `E320`, `E321` and `N23`'s element; their forms
  are in the files: `Pass` and `pass-on?` in `lib/lowering/passes.chiral`; `E321`'s
  `cfy-seat` and then `E264`'s pass call between `prune-fix` and `fp-nfns` at both entries,
  with `entry` after `ps`; `tt-case`'s `dn`, `Cont`, `t-cont` and `t-jump` in `ssa.chiral`;
  `N23`'s check entry. Any absent stops the run.
- The register-type map: `lib/lowering/tal/reg-types.chiral` present, created by `E321`'s
  step 2 (E321 SPEC `:219`, `:226-229`), every name `rty-`, importing `prelude/prelude`
  and `lowering/tal/ssa` alone, with a per-TFn answer and the arms of §2's operand row;
  step 1 imports it as built. Absent or short of an arm, the run stops.
- `E297`'s state: built, `BFacts` and `back-facts` exist and step 1 reads them; unbuilt,
  step 1 builds them.
- `E82` and `E83` read: rows E, E2 and K are in scope exactly when `E82` is built; with
  `E83` built, M3's red on L3 is also an exit 3.
- `checker-core/CK35`'s state: built, row LA and M3's LA are left out of the judge; unbuilt,
  both stay, and `CK35`'s build removes them (`docs/arcs/parts/checker-core-CK57.md:259`).
- Phase 101 free: no `run_phase 101` and no SPEC, arc or record naming it. If taken, the
  next free number, stated in step 2's commit.
- Every line cited in §2 re-read; a moved line re-pinned in the commit.
- The gate-check baseline saved: the suite, ledger-lint, the lens check. Phase 25's R6,
  Phase 58's N61 and Phase 61's `Q` read green into it.
- With the promoted binary, each run through `bin/chirality` or `tools/contain/contain.sh
  -m 1024 -t 900`, one at a time: `call1`, `call2`, `prim1`, `prim2` at N = 1 and 3
  (`gen.sh`'s subjects, copied into `tools/test/samples/e296/` at step 2) stepped by
  `tools/bench/step-count.py` and their `heap-allocated` deltas recorded; `alias2.prog`
  compiled, its `M16` refusal text recorded as row A's want; `lin3` and `lin4` run, each
  40; `prog/compiler.prog`'s blob saved and checked non-empty, `prog/optimizer-census.prog`'s
  output over it saved; the self-compile's wall time, best of five.

### Step 1: the facts carrier, the pass and its seat, switched off

- **Target:** `lib/lowering/lowspec.chiral`; `lib/lowering/compile-front.chiral`;
  `lib/lowering/compile-all.chiral`; `lib/lowering/compile-back.chiral`;
  `lib/lowering/passes.chiral`; new `lib/lowering/upper/vnum.chiral`;
  `prog/e259-region-buffer.prog`; `prog/optimizer-census.prog`. `reg-types.chiral` and
  `contify.chiral` are `E321`'s and this step writes neither.
- **Change:**
  - When `E297` has not built it: `lowspec.chiral` gains `(data BFacts () (bfacts (pure
    (List Str)) (lin (List Str))))` and `bfacts-none`; `compile-front.chiral` gains
    `back-facts : Sig -> BFacts`, the purity set (every `sig-globals` and `sig-prims` name
    whose type answers `ty-crosses` false) and `sig-ldatas`, with a comment naming both
    readers.
  - `compile-all.chiral`: `ca-round` passes `(back-facts sig)` to `back-program-x`.
  - `compile-back.chiral`: `back-program-x` and `lower-defs` take `BFacts` after
    `E321`'s `entry`; after `E264`'s pass, at both entries, `(pass-on? ps (p-vn))` runs `vn-pool facts
    datas pool` and re-erases the TFns it names in `E264`'s form; `back-program` passes
    `bfacts-none`.
  - `passes.chiral`: `(p-vn)` at the next tag; its seat named in the header.
    `shipping-passes` unchanged.
  - `vnum.chiral`, importing `prelude/prelude`, `lowering/tal/ssa`, `lowering/tal/reg-types`,
    `lowering/lowspec` and `lowering/upper/optimize`, every top-level name prefixed `vn-`
    but `vn-pool`; the map of §2 is `reg-types.chiral`'s per-TFn answer. `vn-once`: per
    TFn, the registers defined exactly once, counting parameters, instruction `dsts`,
    branch `dsts` and `Cont` parameters (§2, the renamer row).
    - `vn-key : BFacts -> tymap -> Instr -> (Maybe VKey)`, one arm per instruction, rule 2
      over registers already renamed: `i-const` by type and value; `i-prim` by op and
      sources with the op in `pure`; `i-call` by callee and sources with the callee in
      `pure`; `i-con` by `dn`, `cn` and sources; `i-blen` and `i-bget` with the operand
      mapped to `tt-bytes` or `tt-str`; `i-sget` by width and sources with the pointer
      mapped to `tt-data "Arr"` or `tt-data "Harr"`; every other arm `none`. A source or
      result outside `vn-once` answers `none`. Rule 3 inside it: a result `tt-word`,
      `tt-lin`, or `tt-data dn` with `dn` in `lin`, answers `none`.
    - `vn-block : BFacts -> tymap -> table -> remap -> Block -> (Pair Block Bool)`: renames
      each instruction by the remap, empties the table after an `i-prim` named `"scope
      mark"` or `"scope zero"` (rule 4), keys it, drops it on a hit and adds `(d, d')`,
      records it on a miss; then renames the terminator and walks each branch and the
      default from the table and remap the run ended with. At a `t-cont` it walks the scope
      from the run's table and remap and each body from the same pair, renames each
      `Cont`'s `reads` by that remap and deduplicates them, and holds undropped every
      register a `Cont` reads that the binding point does not define. A merge in a body
      onto a register defined outside it extends reads by §2's walk-row closure, each at
      its type in the map; a `t-jump` is renamed. The flag says whether anything dropped.
    - `vn-pool : BFacts -> (List DData) -> (List (Pair TFn NFn)) -> (Pair (List TFn) (List
      Str))`, the rewritten TFns and their names.
  - `N23`: each changed TFn's pair goes through `N23`'s entry as its SPEC prescribes.
  - `prog/e259-region-buffer.prog:151`: `back-program`'s call carries no `BFacts`; its header notes
    the pass merges nothing under `bfacts-none`.
  - `prog/optimizer-census.prog`: runs `vn-pool` after `E264`'s pass and checks each output.
- **Size:** about 360 lines: `vnum.chiral` 220 with the `t-cont` arm, `vn-once` and the reads closure, `compile-back` 30, `compile-front` 25,
  `lowspec` 5, `compile-all` 3, `passes` 4, census 25, the carrier halved when `E297` built
  it.
- **Check:** the build rule; the pass is off, so the first agreement is `C1 == C2`. The
  full suite matches step 0's baseline; the census over step 0's blob matches.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 2: Phase 101, the probe and the grade, the pass still off in shipping

- **Target:** new `tools/test/value-number.sh`; new `prog/gate-value-number.chiral`; new
  `prog/e296-vn-probe.prog`; new `tools/test/samples/e296/`; `tools/test/run-tests.sh`.
- **Change:**
  - `prog/e296-vn-probe.prog`: reads a source blob, an entry and a pass set; answers, per
    named TFn, its `i-call`s by callee, `i-prim`s by op, `i-con`s by constructor and
    `i-sget`/`i-bget` counts after the pool passes; on a second mode writes the ELF
    `compile-all-p` answers, in `prog/zero-subject.chiral`'s form.
  - The samples of §4, each with a header naming its row.
  - The judge, in `prog/gate-region-buffer.chiral`'s form: the promoted compiler at
    `shipping-passes` for the pass-off figures; the probe at `shipping-passes` plus
    `(p-vn)` for the pass-on figures; one probe per mutant resolved over a scratch `lib/`
    with one needle edit, the needle refused unless it occurs once. Every row's red set
    under each mutant predicted in the judge and compared.
  - `run-tests.sh`: `run_phase 101 "value numbering over the typed pool (E296)"
    value-number.sh`, and the registration witness's census entry.
  - `E280`'s grade of `(p-vn)` alone, `pass-set.sh --grade`, recorded in the commit.
- **Size:** judge about 300 lines, probe 70, front end 90, samples about 27 files.
- **Check:** Phase 101 green with every mutant's red set equal to its prediction; the
  suite at baseline plus Phase 101; the grade's tally recorded.

### Step 3: ship

- **Target:** `lib/lowering/passes.chiral`; `tools/test/samples/e39/corpus.tsv`;
  `prog/gate-region-buffer.chiral` only if `Q` moved.
- **Change:** `(p-vn)` joins `shipping-passes` after `(p-unbox)`. `corpus.tsv` re-recorded
  by `effect-row.sh --record` with the candidate. `Q` read; re-pinned from the candidate
  only if it moved.
- **Check:** the build rule, first agreement `C2 == C3`, since the pass changes the
  compiler's own emission (Probe 1: 191 sites in 90 functions). Phase 101 green through the
  promoted binary as well as the probe; Phase 58 green against the re-recorded record with
  only `elf-sha256` moved; Phase 61 green; Phase 25 read, R6 red alone or green; the suite at
  step 2's reading; the self-compile's wall time beside step 0's.

### Step 4: records

- **Target:** `docs/elements/ledger.md` (`E296` to `built`, Phase 101 named);
  `docs/definitions/status-ledger.md`; `tools/test/apply-word.sh` only if step 3 read R6 red
  alone (the default to step 3's commit, the header note in its form).
- **Check:** ledger-lint at baseline; Phase 25 green at the new default.

## 4. Conformance gate

- **Named phase:** Phase 101, `tools/test/value-number.sh`, judged by
  `prog/gate-value-number.chiral`.
- **Baseline:** Phase 101 absent. Step 0's figures on the promoted binary: `call2` 160 B
  and `call1` 80 B per iteration, `call2` 346 and `call1` 187 instructions per iteration,
  `prim2` 38 and `prim1` 33 (design Probe 2, re-read at step 0).

| row | subject (`tools/test/samples/e296/`) | want |
|---|---|---|
| V1 | `call2` and `call1` at N = 1 and 3 | pass on: `call2`'s bytes and instructions per iteration equal `call1`'s; listing: one `mk3` and one `sum3` in `lp`'s run |
| V2 | `prim2` and `prim1` | equal instructions per iteration; one `+` in `lp` |
| D | `(f x)` before a case and again inside one branch | one call; the branch reads the earlier register |
| C | `(+ (sum3 (cons x nil)) (sum3 (cons x nil)))` | one `cons` built: 16 B per evaluation where pass-off builds 32 B |
| L3 | `lin3` | exit 40; two calls to `mk` |
| L4 | `lin4` | exit 40; two calls to `app` (result `tt-word`) |
| LC | `(+ (get (sp x)) (get (sp x)))`, `Sp` linear | exit 40; two `i-con sp` |
| LA | `arrsp`: two `arr-get` over `(Arr Sp 1)` at index 0 | exit 40; two `i-sget`; present while `checker-core/CK35` is unbuilt, since its refusal of a linear element at a copying container makes `arrsp` fail to check (`docs/arcs/parts/checker-core-CK57.md:259`) |
| H | two `(heap-allocated unit)` around a `cons` | the delta prints 16; two calls |
| P | `(put "a\n")` twice | `a` printed twice |
| B | inside a seal block, `buf-get b 0`, `buf-put b 0 2`, `buf-get b 0` | reads 1 then 2; two `i-sget` |
| BB | the same over `Bbuf` with `bbuf-get` and `bbuf-put` | reads 1 then 2; two `i-bget` |
| S | `(case c (true (f x)) (false (f x)))` | one call in each arm; both values right for `c` true and false |
| J | a hand-built TFn, every register defined once, run through `vn-pool` from the gate program as `E321`'s hand-built rows run its driver: a host computes `(f x)`, then a `t-cont` whose scope branches to two `t-jump K` and whose body `K`, reading `x`, computes `(f x)` again | one call in the host; `K`'s `reads` hold the earlier register; `ck-fn` accepts the output from the gate program; `tal-eval` equals the input on both jumps |
| J2 | the same with `(g y)` computed in the scope's last arm, the last leaf the walk visits, and again in `K` | two calls; the value right through either arm |
| J3 | J's host with `K` and `K2` bound as one group, `K2` jumping to `K` and `K` computing `(f x)`; and the same with `K2` bound inside `K`'s body, the inner body computing `(f x)` | one call in each host; the earlier register in the reads of `K`, of `K2`, and of the enclosing body; `ck-fn` accepts both; `tal-eval` equals the input |
| J4 | a scope computing `(f x)` into `z'` and again into `z` before `t-jump K`, `K` reading `z` | both scope calls kept; `ck-fn` accepts; `tal-eval` equals the input |
| R1 | `(f x)`, then `x` redefined at its type by `(g y)`, then `(f x)` again, straight-line | two calls; `tal-eval` equals the input |
| R2 | J with `x` redefined at its type in the scope before the jump, as `E319`'s accept row has it (E319 SPEC `:243-244`) | two calls; `tal-eval` equals the input on both jumps |
| LL | two `i-call`s of one pure callee whose result type is `tt-lin` over a non-linear data type | two calls |
| A | `alias2` | refused at check with step 0's recorded text (`M16`'s seat type) |
| E | `E82`'s row E, a `str-cat` pair across the scope's zero (`E82` SPEC `:466`) | 11, then `OTHER-thing` whole; present when `E82` is built |
| E2 | `(str-cat a b)` before the mark and inside the block | one `str-cat` inside the block's run; present when `E82` is built |
| K | two scopes in sequence | two `"scope mark"` prims; both blocks' results right; present when `E82` is built |

| mutant | edit | red rows |
|---|---|---|
| MO | `(p-vn)` left out of the probe's set | V1, V2, D, C |
| M3 | rule 3's linear test answers false, `tt-lin` included | L3, LC, LL, and LA while it is present (listings); with `E83` built, L3 and LC exit 3 |
| MW | rule 3's `tt-word` test answers false | L4 |
| MP | the purity test answers true | H, P, K |
| MS | `i-sget`'s pointer test answers true | B |
| MB | `i-bget`'s operand test answers true | BB |
| MD | each branch starts from the previous sibling's table | S |
| MJ | a `t-cont` body starts from the table the scope's last-walked leaf ended with | J2 |
| MR | a merge in a body leaves its `Cont`'s `reads` as they were | J, J3 (`ck-fn` refuses) |
| MN | the reads closure stops at the merge's own body | J3 (`ck-fn` refuses) |
| MV | a register a `Cont` reads past the binding point may be dropped | J4 (`ck-fn` refuses) |
| MU | the defined-once test answers true | R1, R2 (listing and `tal-eval`) |
| MZ | the table kept across `"scope zero"` | E |
| MM | the table kept across `"scope mark"` | E2 |
| MA | `lib/ports/sock.port`'s `nb-poll` back at `Bytes` in a scratch `lib/`, the sample blob resolved over it, no compiler built | A compiles; its output under the pass is recorded beside pass-off's (`first=48 second=32 fresh=48`) |

- **Expected:** Phase 101 green, every row at its want, each mutant's red set equal to its
  prediction; the build rule at `C2 == C3` in step 3.
- **Done when:** Phase 101 prints one green line on the promoted binary with `(p-vn)` in
  `shipping-passes`, every mutant red exactly on its predicted rows, and the compiler at
  `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:** hoisting (`emitted-speed/X21`); run-time sharing
  (`emitted-speed/X17`); building join points (`emitted-speed/X18`, `E320`, built before
  this element; `vn-block`'s `t-cont` arm is this element's, §2's walk row); calls to
  closure-pass names, `E264`'s workers and `E318`'s copies, absent from the purity set; a widening that reads their stated types is owed a
  roster row in [[arcs/emitted-speed-arc]], reported; an atom result at `TalTy`, the
  arr-get hole below; a key over a register defined more than once, a named limit of
  §2's renamer row that no producer meets today and `emitted-speed/X20`'s loops, whose
  reads are redefined each iteration, will meet; a table that kills entries at a
  redefinition is owed a roster row if `X20` measures the loss, reported.
- **Holes reported:** a linear element in a region buffer read twice by `arr-get`
  (`spec2/arrsp.prog` exit 40; `spec2/arrfd.prog` closes fd 7 twice), PRB-200, owned by
  `checker-core/CK57`; `LE29`'s cell owes a revisit naming `E297` (design question 7). The
  raw-address seats open at `E298`'s SPEC §5 write any address the program computes,
  a merged register's cell among them; this element builds after `E298` and that
  question's answer reaches it there.
- **Owed outside this file:** none. `E321`'s SPEC creates `lib/lowering/tal/reg-types.chiral`
  at its step 2 (its SPEC `:88-96`, `:108`, `:219-229`); ES-18 re-pointed the ledger row
  (`docs/elements/ledger.md:549`) and the catalog row (`docs/elements/catalog.md:727`), and
  this file's 2026-11-18 audit re-pointed the design's `X11` references to `E321`.
- **Follow-on:** `E297`; `E280`; `enforcement/N23`, `N43`; `E298`; `E321`.
- **Related:** [[arcs/emitted-speed-arc]], [[arcs/memory-discipline-arc]],
  [[arcs/enforcement-arc]], `records/findings.md` FD-184, PRB-195; `records/author-calls.md:781`.

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level, on the working tree at `d334e1e0`. **Verdict: PASS.**

**What holds.** Check 1: the cited lines were re-opened and carry what §2 says
(`ssa.chiral:27-37`, `lower.chiral:237-239`, `:259-267`, `:208-212`,
`prelude.chiral:96-97`, `lowspec.chiral:56-57`, `:67`, `kernel.chiral:323-328`,
`effect-row.chiral:76-82`, `compile-all.chiral:34-39`, `compile-back.chiral:189-197`,
`:280-281`, `:341-345`, `:361`, `:427-436`, `optimize.chiral:121-131`, `:204-206`,
`:223-227`, `buf.chiral:47`, `prog/e259-region-buffer.prog:150`, FD-184 at
`records/findings.md:5737`). Check 2: each row opened its target; the linear-element row
reports its hole and re-decides nothing. Check 3: step 1 is one commit with the pass off at
`C1 == C2`, step 3 the shipping commit at `C2 == C3`. Check 4: every mutant names its red
rows and the judge runs each; rows E, E2 and K are predicted present only with `E82` built.
Check 5: §5 names `E297`, `E280` and `E298`, minted, and roster rows by their ids.

**The questions put to this audit.**

1. *`N23`'s stop.* Kept. `N23`'s check evaluates a TFn before and after a rewrite
   (`lib/lowering/tal/eval.chiral:130`), this pass rewrites TFns on the pool, and the
   ledger row makes each merge a checked rewrite (`docs/elements/ledger.md:549`).
2. *PRB-200 and `CK57`.* This element does not wait on `CK57`. A merge is value-equal,
   so the merged program reads a linear value exactly as often as the source; rule 3 keeps
   `Arr Sp`'s reads apart (row LA), and an `Arr Fd` read is the same word either way. The
   design's "a non-linear value never holds a linear one" is false today and the §2 row
   now says so, with the owner. `CK57`'s design (`f9762c1f`) refuses a linear element at
   every copying container through `CK35`, which makes `arrsp` fail to check: row LA and
   M3's LA are now conditional on `CK35` being unbuilt, read at step 0, and whichever of
   this element and `CK35` builds second removes them.
3. *Phase 101.* `M17`'s design also names it; step 0's rule already moves this element
   off a taken number, and §2 names the claim.

**FIXes made here.** §2's linear-element row and §5: PRB-200 and `CK57` named, the reason
the pass does not wait. §4 and step 0: LA and M3's LA conditional on `CK35`. §2's value-check row: the reason `N23`'s stop is kept. §2's phase
row: `M17` at 101, `LE45` at 104, `E298` at 103. §5: `E298`'s open raw-address question,
which reaches this element through its step 0 stop on `E298`.

**FLAGs.** None for this element. Its step 0 stops until `E298` is built, and `E298`'s
SPEC is blocked on its §5 question.

**Prior art.** FD-184 pins EarlyCSE's scoped table, MLton's admission and GHC's licence, as
§2 states; Click, AWZ, GVN, NewGVN and GCC FRE stay owed. No published pass found keys
admission to a static linear free, which is the tree's own rule.

**Next step.** Implement, once step 0's preconditions read built.

## 7. SPEC re-audit of the ES-18 delta, 2026-11-18

`pipeline-audit` at SPEC level on the delta of `e10874e4`, at `HEAD` with `E321`'s SPEC
audited in the working tree. **Verdict: PASS** after the FIXes below. No blocking FLAG.

**The delta.** The wait on `E321` holds: the shared seat lines, tags, census, phase file
and `corpus.tsv` are real (E321 SPEC `:61-74`, `:120`), and no rule of the pass read
`X11`'s splice. The drafted "`E318` has no build order" did not: `E319` builds after
`E318` and `E264` (E319 SPEC `:121-127`), so the chain is `E266`, `E318`, `E264`, then
`E319`, `E320`, `E321`, then this element. The `t-cont` arm is this element's: `E320`
carries no write into `vn-block`.

**The `t-cont` arm across an entry.** Starting a body from the binding point's table is
the dominator rule, and J and J2 test it. Three cases were unsound as drafted, each
forced by `E319`'s checker, which checks a body under its entry alone and a jump's reads
against the file at the jump:
1. *Redefinition.* `E319` accepts a read redefined at its type before a jump and `E321`
   places a callee that redefines its parameter register (§2, the renamer row). A key over
   a redefined register names two values, and the remap renames uses of the later one. FIX:
   keys only over registers defined once (`vn-once`), rows R1, R2, mutant MU; the lowering
   draws every register fresh, so nothing on today's pool is lost; the limit is named in §5.
2. *Reads beyond the merge's body.* Adding the earlier register to one body's reads leaves a
   group member that jumps to it, and an enclosing body, refused by `ck-fn`. FIX: the reads
   closure of §2's walk row, row J3, mutant MN.
3. *A read defined past the binding point.* The binding point's remap cannot rename a read
   the scope defines, so dropping it leaves the read undefined. FIX: such a register is never
   dropped, row J4, mutant MV.
Also: renamed reads deduplicated; J2's arm pinned last, since MJ reddens J2 only when the
repeat sits in the last-walked leaf; J no longer cites `E321`'s row LD, whose fixture
redefines a register; rule 3 reads `tt-lin`, row LL under M3.

**The shared module.** `E321`'s SPEC creates `lib/lowering/tal/reg-types.chiral` at its
step 2 (its SPEC `:108`, `:219`, `:226-229`), and this element imports it as built; step 0
now stops where it found the map inside `contify.chiral`, and step 1 no longer writes
`contify.chiral`. The four arms on which `vn-tymap` and `cfy-rtys` differed are all ones
this pass needs (§2, the operand row), and no arm it reads is absent. It reads the
per-TFn answer, which agrees with the scoped one on every register defined once.

**Citations re-pinned at `HEAD`.** `compile-back.chiral` `:443`, `:445`, `:432`, `:367`,
`:341-351`; `prog/e259-region-buffer.prog:151`; `optimize.chiral` `:125-135`, `:143-145`,
`:204-219`, `:227-232`; `lower.chiral` `:263-271`, `:416-426`; `kernel.chiral:327-332`;
E321 SPEC `:237-243`, `:237-250`; the seat row's `back-program` now takes `entry` first.
Lines `:81` and `:138-147`, which `E321`'s SPEC cites, are unmoved.

**Prior art.** MLton runs `commonSubexp` after `contify` (ES-18, unpinned and owed to a
`research` run). EarlyCSE runs over SSA (FD-184, LLVMEARLYCSE:9), which is why the pass
keys only registers defined once. No pinned source extends a join point's free set at a
merge; the closure follows from `E319`'s entry rule.

**Written outside this file.** `docs/arcs/parts/emitted-speed-X16.md`: its `X11`
references re-pointed to `E321`, a dated note at its end.

**Next step.** Implement, once step 0's preconditions read built.
