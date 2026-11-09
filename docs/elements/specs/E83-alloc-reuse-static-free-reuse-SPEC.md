---
element: E83
slug: alloc-reuse-static-free-reuse
title: "**`alloc-reuse`: a static free and reuse for values of a linear type**"
design: arcs/parts/memory-discipline-M3.md
status: audited
updated: 2026-11-08
---

# E83 SPEC: **`alloc-reuse`: a static free and reuse for values of a linear type**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M3.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `8a5ff774`. Every line cited below was re-taken by text on that commit; step 0 re-takes
each again on the commit the build starts from. ⚑ *2026-11-08, `records/memory-discipline.md` MD-19: this SPEC built Shape A, a free-list link in word 0 of the freed cell, unchecked, with class 4 held by bounds alone. The design's question 6 re-ran (`docs/arcs/parts/memory-discipline-M3.md` §11, §13) and its audit passed (§14): Shape F, every link in a side store outside every region, with an allocation mark per exact base, type and field count, consumed at the first free, and a refused free, reuse or pop exiting 3 before any store. Every change design §11.4 lists is carried in place; the lines it reaches were re-read at `6790af7b`.*

## 1. Deliverable

- **After this runs:** in a program whose bodies case or build a value of a linear data type,
  each branch of a boxed case over that type spends the scrutinee's cell once on every path:
  a constructor of the same field count in the branch's straight-line prefix writes over it, or
  the branch returns it at entry to a list of its field count whose links live in a side store outside every region. Every consumed word
  is zeroed first, and a cell below the current scope mark is then left to its
  region. A constructor of a linear type pops its list before it bumps. A free and a reuse admit a cell only behind the bound `heapbase <= c < heapptr` and on the allocation mark the side store holds for its base, type and field count, written at every allocation of a reclaimed linear cell and consumed at its free; a pop admits a head only when its slot holds a link or 0; a refusal exits 3 before any store. `E82`'s scope saves
  the mark and the heads in its frame, empties the heads at entry and restores both at its
  first zero, and each reset clears the store's slots over its span; its copy neither frees nor pops, and marks each linear cell it rebuilds. A program whose bodies case and build no linear
  value emits the bytes it emits today, self-compile and `prog/prose-lint.prog` among them.
  Phase 87 gives every Shard 5 class a row or a run mutant, or names why none can exist.
- **Chosen shape:** Shape F with the allocation mark M2, under licence L-a (design §11.3 and §13.3 of `docs/arcs/parts/memory-discipline-M3.md`, audited PASS in §14), which is §9.5's Shape A (`:524-539`) with its links moved out of every cell,
  with the four class answers the audit fixed (§10, `:655-660`): the heads emptied at scope
  entry, the copy freeing and popping nothing, one spend per path, and the nullary and
  mixed-class default arms excluded. The site is the destructive case (`:530`), the mark
  compare picks a list (`:532`), every freed word is zeroed before it (`:534` with its §11 ⚑,
  §9.3 item 6, `:484-489`), no cell holds allocator state since the links and the marks sit in the side store (`:535` with its ⚑, design §11.2, F's layout), and only linear
  constructor sites pop (`:536`). The audit kept the compare and the zero on their precedents
  and returned PASS (`:684-685`), and §12 and §14 kept both under F and under the mark.
- **⚑ Two points open to the author's veto** (`docs/arcs/memory-discipline-arc.md:230`,
  `records/author-calls.md:771`). Both are built here as the design resolved them. A third, the verify at pop that reads a popped cell as zero, is left out (design §11.3) and stays open to the same veto; taken, it adds a row and a mutant beside V12.
  - **The run-time mark compare** (question 3). If vetoed: a cell older than a scope's mark,
    consumed inside it, has no run-time test to keep it off the inner list, so the free
    needs a static region per value (Shape C, `memory-discipline/M12`, `:515`) or a refusal of
    such a consumption; rows S3, S7 and S8 and mutant MM are the ones that move.
  - **The zero of every freed word** (question 5). If vetoed: a freed or
    left cell keeps its field bytes until reuse or reset, class 5 rests on the write-every-word
    construction alone, and the zero waits on a secrecy label at the lowering (`M10`, `GS2`,
    queue `NG5`); rows Z1, Z2 and Z3 and mutants MZ, MZR, MZRf and MZA are the ones that move.
- **The security ruling, scoped.** `records/author-calls.md:751` rules `E84` *"secure as shit
  this would be like, a super primitive"*. Applied here to `E83`'s free and reuse alone: every
  Shard 5 class gets its holder named, its row, and a mutant that is run, or the reason none
  can exist (§4's class table).
- **Non-goals:** a uniqueness judgment over unrestricted values, `checker-core/CK45` (design
  §9.7). The static nullary cell and the three copy edits, owed rows at design §6
  (`:258-272`). A secrecy-label narrowing of the zero (`M10`, `GS2`, `NG5`). A per-value static
  region, `M12`. Threads and a continuation resumed twice, `E26` and `concurrency/CC1`.
  Closing the licence's routes, which are `E260`, `checker-core/CK35`, `E269` and `E278`
  (design §9.3 item 8, `:491-495`); PRB-161 (`records/lenses/problems.md:2240`, a closed
  linear constant used twice) is `CK35`'s lane and is read here only as a row.

## 2. What the code forces

The design chose Shape A against outlines at `598eb52a` and `e7f82e4b`, and Shape F with the allocation mark in its question 6 re-runs, §11 read at `84a030ba` and §13 at `c0eb64c9`, audited at `feb69bb1`. `E275` and `E7` have
landed since (`70569c5b`, `docs/elements/ledger.md:88`, `:528`), and neither touches a file
below. `E276` is built (`:529`), and `E277`, `E278`, `E279`, `E286`, `E84`, `E288`, `E291` and `E287`
are specced to follow.

### Targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the free's site, `ti-tcase` at `lib/lowering/tal/ir.chiral:47-49` | a boxed case binds every field at branch entry through `emit-binds` (§9.2) | `emit-branches` emits `cjne`, then `emit-binds` over the branch's binds, then the body (`lib/lowering/mach/emit-core.chiral:210-235`); `emit-binds` loads field `idx` per bind (`:197-202`). A default arm runs after every branch with no binds (`:514-516`) | agrees: an instruction placed at the head of a branch's code runs after its binds. The table, jump-table and fused paths take an unboxed scrutinee only (`table-of :294`, `jtb-codes :343`, `fused-of :385` each answer none or false on `boxed`), and every linear type is boxed (design §9.3 item 1), so none sees a free |
| where the marking runs | the free inserted at erase, below every SSA pass (§9.6 row 2) | `erase-term` builds `n-case` from `erase-branches` and `erase-dflt` (`lib/lowering/tal/erase.chiral:256-263`); the data type is read from the first branch's constructor name (`dname-of :64-67`, `boxed-of :79-83`), the first type declaring it in a list `sig-add-data` keeps most recent first (`lib/module/loader.chiral:95-96`), and `SockPairR` and `SpawnRes` both declare `sp-ok` (PRB-187); `tail-case` holds the scrutinee's `tt-data` type (`lib/lowering/upper/lower.chiral:398-401`) and drops it at `tt-case` (`:407`, `lib/lowering/tal/ssa.chiral:41`); a constructor erases to `n-cona` when its type is boxed (`:211-215`), and `i-con` carries its type (`ssa.chiral:31`). `fold` and `dead` run on the typed SSA before erase (`lib/lowering/upper/optimize.chiral:142`, `:196`) | constrains: the free's and the reuse's type index `t` and class `k` come from the scrutinee's type carried on `tt-case` (the case's type row below), and a case whose scrutinee has no `tt-data` type frees nothing; at a constructor both come from `i-con`'s type. The zero is emitted below `fold` and `dead` (§9.6 row 5). `erase-fn` holds the function's name (`:291-295`), so a `"scope copy K"` def is told apart at one line by an env in which a case frees nothing |
| the linear flag | a flag on `DData`, set at the front from the kernel's registration, at "five `ddata` sites" (§9.3 item 1, §9.7) | `DData` is `(ddata (dn Str) (ctors (List DCtor)))` (`lib/lowering/tal/ssa.chiral:52`), built once from `NData` (`lib/lowering/compile-back.chiral:79-81`), `NData` once at `datas->n-k` (`lib/lowering/compile-front.chiral:390-396`, `lib/lowering/lowspec.chiral:70`). Patterns on `ddata`: `erase.chiral:48`, `:60`, `:66`, `lib/lowering/upper/lower.chiral:168`, `:179`, `lib/lowering/tal/check.chiral:110`, `:134`. Patterns on `ndata` in `prog/`: `prog/e186-capture-fields.prog:130`, `:269`, `prog/e256-closure-dispatch.prog:55`, `:80`, `prog/e258-seal-probe.prog:37`, `:62`. The registry is `sig-ldatas` (`lib/typing/kernel.chiral:248`), read by `is-linear` (`:335-340`) | constrains: `(lin I64)` last on both `NData` and `DData`, the type's index `t` in `lu` or -1 outside it, so 7 patterns in `lib/`, 6 in `prog/`, the two constructions, and three more `ddata` constructions in `tools/test/tal-check.sh` (`:169`, `:175`, `:178`), a script outside the suite (its header, `:1-11`) that stops loading the day `DData` gains a field. The flag is narrower than the registry, the row below |
| which linear types are reclaimed | "a program with no linear type binds no saved word" (§9.3 item 5), and the ledger's check that self-compile and `prose-lint` emit the same bytes (`docs/elements/ledger.md:174`) | both subjects' import closures declare 30 constructors of linear types and case or build none of them (design §9.2, `:422-429`). A flag keyed on `sig-ldatas` alone would give their scope sites saved words, so their bytes would move once `E82` scopes them | constrains: the reclaimed set `lu` is the linear types (by `sig-ldatas`) that some global's body names in a `t-con` or a `t-case` arm (`lib/surface/syntax.chiral:35`, `:37`, `:40`), less any type with a constructor over 63 fields and any type past the 512th in `lu`'s order, which is left to its region; that order gives each type its index `t`, 0 to 511. An arm names a constructor and no type (`syntax.chiral:40`), so a name two loaded types declare puts every linear type declaring it in `lu`. `front-load` computes it once and hands the one value to the scope sites, to the flag (row below) and to the image join, where the hand-TAL marks read it. On both subjects `lu` is empty |
| carrying `lu` from the scope walk to the flag | none | `front-load` builds `(fl-ok (seal-erase (specialize-singletons sig)))` (`compile-front.chiral:511-518`); `bridge-sig` builds `NData` after `closconv-sig-x` in `front-round` (`:481-490`, `:519-520`). `FL` is `(fl-ok (sig Sig))` (`:510`), matched at `:525`, `lib/lowering/compile-all.chiral:69` and `prog/e258-seal-probe.prog:57`; `front-round` is called at `compile-all.chiral:36` and `compile-front.chiral:525` | constrains: `fl-ok` gains `(lin (List Str))`, `front-round` and `ca-round` take it, `bridge-sig` sets `NData`'s index from it, and `compile-all` hands it to the image join (the hand-TAL constructors row). A second computation after `closconv-sig-x` would read a different `Sig`; one value read twice is the structural form |
| the instructions | "two `TInstr` arms at the three exhaustive sites" (§9.7) | the exhaustive `TInstr` matches are `cenv-step` (`emit-core.chiral:46-61`), `res-def-kill` (`:113-128`) and `emit-instr` (`:150-178`); `reify-instr` maps `NInstr` 1:1 (`lib/lowering/tal/reify.chiral:24-37`) from `lib/typing/erased-nf.chiral:28-40`; `prog/e259-region-buffer.prog:72` ends in a default arm and needs nothing; `ck-ti-instr` passes every arm but `ti-sys` (`lib/lowering/tal/sys-check.chiral:42-45`) | constrains: six arms. `(ti-free (src I64) (mk I64))`, `(ti-conl (dst I64) (tag I64) (fields (List I64)) (mk I64))` the popping constructor, `(ti-reuse (dst I64) (src I64) (tag I64) (fields (List I64)) (mk I64) (mkd I64))`, `(ti-conm (dst I64) (tag I64) (fields (List I64)) (mk I64))` the bump-and-mark constructor for the copy and the hand TAL, `(ti-lswap (dst I64) (k I64) (v I64))` for the scope's saved words, and `(ti-lclr (lo I64) (hi I64))` for the store clear at a reset. `mk` is the mark's low 16 bits, `(t << 7) \| (k << 1) \| 1` (design §13.3, the encoding), so `k = (mk >> 1) & 63`; `ti-reuse`'s `mk` is the built constructor's, 0 outside `lu`, and its `mkd` the dying cell's, so a same-type reuse writes no slot. The first four have `NInstr` twins; `ti-lswap` and `ti-lclr` are hand TAL only, as `ti-sys` is (`erased-nf.chiral:23-24`) |
| the `Alloc` seam, `lib/memory/alloc.chiral:18-35` | `adrop` takes the size class and both instances answer it (§9.3 item 7) | `adrop (-> Mach I64 (List Asm))`, five accessor patterns (`:26-35`); `alloc-growing` answers nil (`lib/memory/alloc-growing.chiral:24`); `alloc-fixed` and four overlays under `tools/test/samples/e255/` build `alloc` values. `E82` moves `rexit` to three binders and `E84` adds `room` as a sixth field (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` step 2) | constrains: `adrop (-> Mach I64 I64 (List Asm))` over `(src mk)`, new fields `apop (-> Mach I64 I64 (List I64) I64 (List Asm))`, `areuse (-> Mach I64 I64 I64 (List I64) I64 I64 (List Asm))` and `amark (-> Mach I64 I64 (List I64) I64 (List Asm))`, last, every accessor and overlay given the names. `alloc-growing` binds `mach-fre`, `mach-gpop`, `mach-gruse`, `mach-gmk`. `alloc-fixed` binds `mach-fre`, `mach-pop`, `mach-ruse` and `mach-mk`, whose empty-list, refused-reuse and marking bumps take `x-alo`'s trapping bump. `x-pop` and `x-ruse` take the bound and the slot as `x-gpop` and `x-gruse` do, through one shared sequence. The bound, the mark, the zero and the region compare sit in the shared free and reuse, so both instances keep them |
| the `Mach` seam, `lib/lowering/mach/mach.chiral:26-62` | per-class heads and a current mark beside `heapptr` (§9.3 items 4, 5) | `Mach` is one positional record; `E82` adds `crd`, `zsp` and `E84` adds `frm`, `grm`; `heapptr`, `heapbase`, `heapend` and `heapreserve` are labelled words in `x-fin` (`lib/lowering/x64/mach.chiral:585-593`), after all code; the image is one `PT_LOAD` at `PF_R|PF_W|PF_X` (`lib/lowering/x64/elf.chiral:60-70`) | constrains: nine fields after the last a landed element added, `fre (-> I64 I64 (List Asm))`, `gpop`, `pop`, `gmk`, `mk` (`(-> I64 I64 (List I64) I64 (List Asm))` each), `gruse`, `ruse` (`(-> I64 I64 I64 (List I64) I64 I64 (List Asm))` each), `lsw (-> I64 I64 I64 (List Asm))`, `lcl (-> I64 I64 (List Asm))`, every accessor pattern given the names. The mark and the heads are one block of 64 words at a label `linheads`, word 0 the current mark and word `k` class `k`'s head; after it the word `D` at `linstore`, written once at start, and `lin-refuse`, `mov edi, 3`, `mov eax, 231`, `syscall`, 12 bytes, `exit_group` at 3 in `nb-arena-fail`'s form (`lib/lowering/tal/sys.chiral:118-123`); all emitted after `mach-fin` by `emit-with` (`emit-core.chiral:562-565`) and its two siblings (`:570`, `:576`) only when the image holds a `ti-free`, `ti-conl`, `ti-reuse`, `ti-conm`, `ti-lswap` or `ti-lclr`. The mark starts at 0, so outside every scope no cell is below it |
| the free | F's price (design §11.2) with the mark's (§13.4): 6 loads, `k + 3` stores, 4 compares, 2 shifts, an or and 3 jumps to the stub | a class is a field count, a compile-time constant (`mach.chiral:517`) | agrees: `x-fre src mk`, with `slot(c)` the word at `D + 8 * (c >> 4)`, runs the bound `heapbase <= src < heapptr` and the mark `slot(src) == (src << 16) \| mk`, each jumping to `lin-refuse`; then stores 0 at `[src + 8i]` for `i` from 0 to `k`; then compares `src` with word 0 of `linheads`, and below it writes `slot(src) := 0` and ends; otherwise `slot(src) := head_k`, `head_k := src`. It holds no call, and its only trap is the jump to `lin-refuse` ahead of every store |
| the pop's fallback | a pop replaces a bump (§9.6 row 9) | `x-galo` bumps, compares with `heapend`, calls `arena-grow` on a miss and retries (`mach.chiral:515-528`), writing tag and every field through `x-alo-fields` (`:465-475`) | agrees: `x-gpop dst tag fs mk` reads `c := head_k`; on 0 it runs `x-galo`'s sequence and writes the new cell's slot to its mark; otherwise `s := slot(c)`, bit 0 set jumps to `lin-refuse`, then `head_k := s`, `slot(c) := (c << 16) \| mk`, and the tag and fields are written (design §13.3, the pop). Its only call is that existing `arena-grow`. `x-gmk` and `x-mk` are the bump-and-mark: `x-galo`'s or `x-alo`'s sequence, then the slot store |
| the reuse | a write over the dying cell; a reuse the compare refuses zeroes the dying cell before the constructor allocates (§9.3 items 3, 6) | a same-count value cell is written whole at allocation, with no padding (`mach.chiral:524`, design `:205-209`) | agrees: `x-gruse dst src tag fs mk mkd` runs the bound and the mark on `mkd`, zeroes words 0 to `k` of `src`, compares `src` with the region mark, and at or above it writes tag and fields over `src` with `src` into `dst`, the slot taking `(src << 16) \| mk` when `mk` differs from `mkd` and 0 when `mk` is 0 (design §13.3, the writers); below it writes `slot(src) := 0` and runs `x-gpop`'s sequence when `mk` is nonzero and `x-galo`'s bump when it is 0, so pops stay at linear constructor sites (§9.3 item 4). The zero precedes the region compare in both, as the free's does, so one mutant shape serves both |
| the emitted listing | the listing machine prints the class (§9.3 item 7) | `lib/lowering/listing/mach.chiral` is the listing instance; the `e259-listing` precedent reads an `emit-fn` under it (`prog/e259-region-buffer.prog:61-62`); `E268` renders each growing field in its own word (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md:68`, `:315-318`) | agrees: entries `free r<s> cls=<k> t=<i>`, `r<d> = gpop cls=<k> t=<i> tag=<g>` and `r<d> = pop cls=<k> t=<i> tag=<g>`, `r<d> = gruse r<s> t=<i> tag=<g>` and `r<d> = reuse r<s> t=<i> tag=<g>`, `r<d> = gbump-mark t=<i> tag=<g>` and `r<d> = bump-mark t=<i> tag=<g>`, `r<d> = lswap <k> r<v>`, `lclear r<lo> r<hi>`, one per `Mach` field, so the growing and fixed cells read apart and join `E268`'s goldens in MD-18's form (`records/memory-discipline.md:171-178`) |
| reading a freed word | "a mutant without the zero, read by a test-side raw read" (§9.6 row 5) | Phase 56 reads raw arena words from subjects of hand-written TAL that a generator, `prog/zero-subject.chiral`, emits as ELFs under a chosen `lib/` (`tools/test/zero-contract.sh:10-18`); a `ti-tcase` bind loads `[p + 8(i+1)]` whatever the cell holds | constrains: Phase 87's raw rows are hand-TAL subjects from `prog/e83-subject.chiral` in that form: a cell built, freed by `ti-free`, then read through a bind on its old pointer |
| the clobber table | none | `x64-clobbers` (`mach.chiral:1463`) falls to `clb-rcx` for an unlisted key; `clb-clean?` at `:1447` | constrains: `"cnl"`, `"ruse"` and `"cnm"` take the entry `"alo"` takes today, plus the registers the slot index and the mark compute in; `"fre"`, `"lsw"` and `"lcl"` are listed by the registers their encodings write, the slot and mark registers among them, read off the encoding at the step |
| the peephole | the zero is a store no pass may drop (§9.6 row 5) | `x64-peep` rewrites the Asm list before assembly (`mach.chiral:1341`) | constrains: step 0 reads its patterns against the encodings; a pattern that could drop or move a zero store, a slot store, a store into `linheads`, or a jump to `lin-refuse` past a store is a stop |
| `E82`'s scope site | `renter` saves the outer mark and the heads into frame words and empties the heads; all are restored at the first zero, idempotent across a copy's two zeros (§9.3 item 5, `:469-480`) | `E82` is specced and unbuilt. Its site is a `t-let qw` chain, `m := mk; r := (scp-sub 0 b2); t := mk; …`, built by `scope-arm` in `scope-gen`, and `scp-sub` cancels one removed binder against one added one (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:294-301`, the substitution row in its §2). Its routines live in `scope-lib`, linked on use (`:333-345`), and its front-introduced prims return what the next step reads so `dead` drops none (its §2, "the mark and the zero at the SSA") | constrains: after `m` the site binds `om := (lin swap 0 m)` and `h_k := (lin swap k 0)` for each class `k` of `lu`, and wraps the first zero's result argument in `(lin put 0 om (lin put k h_k … r))`. The body's free indices shift by the count of those binders, so `scp-sub` gains that shift. `"lin swap"` and `"lin put"` are textless rows at `nb-lin-swap` and `nb-lin-put` in `scope-lib`, each one `ti-lswap`; `nb-lin-put (k v r)` returns `r`. When `lu` is nonempty each `scope zero`'s result argument is also wrapped in `(lin clear lo hi …)` over that zero's own `lo` and `hi`, `"lin clear"` a textless row at `nb-lin-clear`, one `ti-lclr`, which zeroes the store's slots `[lo >> 4, (hi + 15) >> 4)` (design §13.3, the writers and the stale-base case) |
| `E82`'s copy | the copy's generated defs neither free nor pop (§10 FIX, `:658`) | a copy def is named `"scope copy <key>"` and cases its source's constructors (`E82` SPEC `:302-313`) | agrees: `erase-fn` erases a def whose name starts `"scope copy "` against a copy env, in which a case frees nothing and a constructor of a type in `lu` erases to `n-conm`, so it bumps and marks; the copy still frees and pops nothing, and its rebuilt cell carries the mark its later free needs |
| the hand-TAL constructors of linear records | "build at their declared field counts, which the SPEC checks for all 22" (§9.6 row 3) | 67 `ti-cona` instructions in `lib/lowering/tal/sys.chiral` (71 lines name it, four of them comments) and 1 in `lib/lowering/tal/bytes.chiral`, at `8a5ff774` and at `88ce5ad6`; the port records among them, such as `(sp-ok fd0 fd1)` at `sys.chiral:930`, `(recv-r bs sock)` at `:1012`, `(pool-r cell fd)` at `:1215`, and `nb-be-peek`'s `be-peek-r` at `bytes.chiral:37`, whose `BePeekR` is linear and cased at `prog/prapanca/backend.chiral:121`. Not every built type is a port's: `nb-run-cmd` builds `Child` and `SpawnRes`'s `sp-ok` (`sys.chiral:2859-2860`), both linear and declared in `lib/runtime/proc.chiral:62-69`, whose own `run-filter` cases them (`:235-237`), and `BePeekR` is declared by the program that imports `be-peek` (`prog/prapanca/backend.chiral:58`, `tools/test/samples/e145_be_peek_roundtrip.prog`). The image is `(app-tfn native-lib (app-tfn link-lib …))` at `lib/lowering/compile-emit.chiral:379`; `link-lib` is the four wrappers and `sys-lib` (`lib/lowering/tal/sys-linkage.chiral:98-99`), and `nb-be-peek-t` sits in `native-lib` (`bytes.chiral:823`) | constrains: each builder of a type in `lu` marks. A table `lin-hand-builds` beside `sys-lib`, one row per hand-TAL `ti-cona` that builds a linear record (wrapper, tag, type), whatever file declares the type; at the image join `lin-mark-lib` walks every hand-TAL library the join links, `buf-lib` and `E82`'s `scope-lib` included, and rewrites each such `ti-cona` of a type in `lu` to `ti-conm` at that type's mark. Phase 87's judge lists every hand-TAL `ti-cona` in those libraries, all of them in `native-lib` and `link-lib` at `88ce5ad6`, with its field count and the type its wrapper's result or enclosing field gives it, beside each linear type's declared count and its table row, and compares them both ways; P1 reddens on a builder left unmarked (exit 3). Step 0 counts them on its commit |
| the block's index | none | `"lin swap"`'s `k` arrives in a register | constrains: `x-lsw` masks `k` with 63 before indexing, so no swap writes past the 64-word block whatever `k` holds; `lu` excludes a type with a constructor over 63 fields, so every class fits, and a type past the 512th, so `t` fits its 9 bits |
| the phase number | numbered by `tools/test/run-tests.sh` | registered at `8a5ff774` up to 81, with the working tree's uncommitted `run_phase 46`; claimed under `docs/elements/specs/`: 62 to 85, and 86 by `E287`'s SPEC, committed at `14b3885a` and audited at `a27e6ccc` (`docs/elements/specs/E287-comparison-stops-at-first-failure-SPEC.md:157`). At `88ce5ad6`, `grep -lE '(Phase\|run_phase) 87\b'` over `docs/elements/specs/` names this SPEC, `E268`'s (its `E83` row) and `E289`'s (a note of this SPEC's commit); 88 to 96 are claimed by `E241`, `E264`, `E265`, `E267`, `E268`, `E289`, `E290`, `E292` and `E293` | constrains: Phase 87, `tools/test/alloc-reuse.sh` with the judge `prog/gate-alloc-reuse.chiral`; step 0 re-checks and takes the first number that collides with nothing |
| the order | after `E260`, `CK35`'s element, `E269`, `E277` to `E279` and `E82` (§9.5 question 8, `:537`) | ledger: `E260`, `E269`, `E277`, `E278`, `E279`, `E82`, `E84` and `E268` at `design` (`docs/elements/ledger.md:513`, `:522`, `:530-532`, `:173`, `:175`, `:521`); `CK35` designed and unminted, waiting on `records/author-calls.md:756` (`docs/arcs/checker-core-arc.md:235`). `E268`'s step 0 stops when this element's hook arms land first (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md:86`, `:362`) | constrains: step 0 stops until every one is built, `E268` among them, so the grid's join rides this SPEC's step 1 (the grid row below). `E84` shares `alloc.chiral`, `mach/mach.chiral`, `x64/mach.chiral`, `listing/mach.chiral`, `ir.chiral`, `erased-nf.chiral`, `reify.chiral` and `emit-core.chiral`, and its `ti-broom` and `room` take the same three sites and the same accessors. `E84` builds first; this SPEC is written on top of it, and step 0 re-takes the field counts it leaves. `lowering-and-emit/LE40` (PRB-188, a case's tags and boxedness read by constructor name) stays out of the order. The free's and the reuse's `t` and `k` come from `tt-case`'s `dn` and from `DCtor` inside that one type (the case's type row), and neither reads `ctor-tag`, `dname-of` or `boxed-of` (`erase.chiral:59-67`, `:79-83`). Where a name read routes the scrutinee into another arm, that arm's free or reuse checks the scrutinee's own base against `dn`'s mark at the arm's class: an equal class admits exactly the scrutinee's cell, and any other exits 3 before a store. A boxed scrutinee dispatched as an immediate matches no tag and reaches only a default arm, whose spend runs the same check. So built ahead of `LE40` this SPEC writes no word outside one cell of the scrutinee's type and class, and PRB-188's tag repro moves from exit 1 to exit 3 (row V16). If `LE40` lands first and carries the scrutinee's type on `tt-case`, step 0's re-take of that line stops the build, and this SPEC is revisited to read `LE40`'s field for `dn` |
| the side store and its start | the store a reservation of half the arena's behind a never-committed guard page at each end, committed at half the arena's commit; a start routine linked only into an image with a linear op; the entry stub byte-identical (design §11.2, F's layout and F's commit and start) | the stub reserves and commits the arena, stores the four cells and calls the entry, `rel32 = entry-off - 158` (`lib/lowering/compile-emit.chiral:35-49`); the arena's failure exits through `nb-arena-fail` (`lib/lowering/tal/sys.chiral:118-123`) | constrains: `nb-lin-start`, in `sys.chiral`, is the entry the stub calls in an image with a linear op: it maps the store, 32 GiB and two guard pages at `PROT_NONE`, commits half the arena's commit rounded up to a page, writes `D` as the store's base less `8 * (heapbase >> 4)`, calls the program's entry and returns its result; a failed map or commit exits as the arena's does. The stub's template is unchanged and only its rel32 moves. An image with no linear op maps no store and emits today's bytes |
| the grow | a grow commits the store's span for the arena's new span before `arena-grow` returns (design §11.2, ⚑ of §12) | `arena-grow` (`lib/lowering/x64/mach.chiral:545-563`) calls `nb-arena-grow` (`sys.chiral:176-200`), which computes the new end, and `nb-arena-commit` publishes it (`:125-164`) | constrains: a linear body of `nb-arena-grow`, in `sys.chiral`, runs today's body and then commits the store's span up to half the published commit before it returns; the image join links it in place of today's body only into an image with a linear op, so S1 holds and the free keeps no call (§9.6 rows 2 and 11) |
| the case's type | at a case, `t` and `k` from the scrutinee's data type as `tail-case` resolves it, carried to erase (design §13.3, ⚑ of §14; PRB-187) | `tt-case` is `(tt-case (src I64) (branches (List Branch)) (dflt (Maybe Block)))` (`ssa.chiral:41`); `case-sty` recovers a word-typed scrutinee's type from its first arm's constructor name (`lower.chiral:183-191`); 10 patterns and 6 constructions under `lib/`, one pattern at `prog/optimizer-census.prog:109`, five constructions in `tools/test/tal-check.sh` (`:211`, `:214`, `:260`, `:272`, `:278`) | constrains: `tt-case` gains `(dn (Maybe Str))` last: `some dn` where the scrutinee's own type is `tt-data dn`, `none` where `case-sty` recovered it by name; erase frees and reuses only at `some dn`. `lower.chiral`'s `tail-case` (`:397-407`) sets it from `sty` before `case-sty` answers. `build-outline` (`:372-382`) receives `case-sty`'s answer through `outline` (`expr-case`, `:351-359`, at `:358`), which no longer tells an own type from a recovered one, so `expr-case` reads `sty` the same way and hands the flag through `outline` to `build-outline`. The other sites carry it, `tal-check.sh` takes `none`. A linear value out of a polymorphic field is word-typed (`:171-176`), so its case frees nothing and its cell is left to its region |
| the allocation grid | none | `E268`'s Phase 91 counts the `((alo-` sites in `emit-core.chiral` against its two roots' hook instructions, row K, mutant M-SEAM (`E268` SPEC `:67`, `:125-128`); its join table hands this SPEC the join (`:362`) | constrains: step 1 adds `ti-free`, `ti-conl`, `ti-reuse` and `ti-conm` to both roots, the lines each instance prints to both goldens, and K's want 4 higher, in the commit that adds `alo-drop`, `alo-pop`, `alo-reuse` and `alo-mark`, so Phase 91 stays green there (MD-18's form) |

### What this SPEC adds to the design's class answers

- **Class 5, by construction beside the zero.** A pop and a reuse write the tag and every field (`mach.chiral:465-475`), and a value cell has no padding (design `:205-209`, `docs/arcs/parts/memory-discipline-M10.md:245`), so a reused cell has no byte the new value
  leaves unwritten whatever the zero did. The zero covers the bytes a freed or left cell holds until then. Rows W1 and W2 with mutants MW1 and MW2 gate the write, and their fixed-policy twins W1f and
  W2f with MW1f and MW2f gate `x-ruse` and `x-pop`; Z1 and Z2 with MZ, Z3 and Z3f with MZR and MZRf, and MZA gate the zero, the refused reuse's included.
- **The class bound.** The 63-field ceiling on `lu` and `x-lsw`'s mask keep every index inside `linheads` by construction, rows K1 and K2 with mutants MK and MK2.
- **The census.** `lu` keyed to bodies, so a program that declares linear types and cases none emits today's bytes, row S1 with mutant MS.
- **Classes 3 and 4, by construction.** No cell holds allocator state, the bound keeps every slot read inside the committed store,
  and the allocation mark admits a free or a reuse only at a base handed out at that type and class, and a pop only a head whose slot holds a link or 0: rows V1 to V16 with mutants MV1 to MV20.

- **Constraints carried into §3:** `lu` computed once in `front-load` and threaded through `FL`
  and `front-round`; `(lin I64)` on `NData` and `DData` at 18 sites, `tal-check.sh`'s three among them; six `TInstr` arms and four
  `NInstr` twins; `adrop` at `(src mk)` with `apop`, `areuse` and `amark` last on `Alloc`; nine `Mach`
  fields; the block emitted on use, word 0 the mark, then `D` and `lin-refuse`; the bound and the allocation mark before the zero, and the zero before the region compare, in free and
  reuse; the pop's link test; the class from `DCtor`'s declared count, 1 to 63, and the type's index in `lu`, 0 to 511, both from the scrutinee's type carried on `tt-case`, `expr-case` handing its flag to `build-outline`; `x-lsw` masking `k`; the copy defs
  erased with cases unflagged and constructors marking; the hand-TAL builders of every linear record marked at the image join over every hand-TAL library it links; the side store, its start and the grow's linear body, linked only with a linear op; the listing entries and clobber keys; `x64-peep` read; hand-TAL raw
  subjects; the site's `om` and `h_k` binders with `scp-sub`'s shift and the `lin clear` wrap; `E84` and `E268` first, the grid joined; Phase 87,
  re-checked; no exit under `lib/` at status 3.
- **Refusals: none.**

### Prior art

FD-90 §1 (`records/findings.md:3524`): Hofmann and Jost's machine returns a destructively
matched cell to a free list that each constructor draws from (`RRHJ03:80`, `:84`), sound on no
other access to the matched cell (`RRHJ03:75`); §6(b) (`:3534`) names LFPL's diamond as the
static form CI21 asks for. FD-167 (`:5397`): a release interrupted partway drew a double free
in Rust's `Vec::from_iter` (`CVERSVECFREE:1`), so the free here is straight-line with no call,
and its one exit, the refusal, precedes every store. FD-145 §3 (`:4708`): Koka's peak comes from its free. FD-161 (`:5283`): GHC
`LinearTypes` refuses a wildcard over linear binders; neither it nor `E269` lowers a default arm
per constructor, so a mixed-class default arm is left to its region. The compare's precedent is
`E82`'s audited window test, `lo <= p < hi` at run time over one reservation grown in place
(design §10, `:639-645`); the zero's is `E82`'s label-blind reset (`:645-647`). `grep -i` of
`records/findings.md` for `per-region`, `free list kept per region` and `region free list` finds
no row beyond MLKit's pages (`:4746`), whose reset returns pages and keeps no object list; a
published per-region object free list stays owed to `research`, leaned on by nothing here
(design §10, `:675-678`). FD-172 (`records/findings.md:5503`) answers FD-167's NOT SETTLED for class 4: glibc and PartitionAlloc keep the link
in the freed cell and check it on pop (glibc's `PROTECT_PTR` with an alignment test, PartitionAlloc's byte-reversed link with an inverted shadow), while jemalloc and musl
mallocng keep no link in any cell. FD-178 (`:5643`): hardened_malloc keeps its free state wholly out of line, reached from the address by arithmetic behind guards,
with a bit per slot (`FMHMREADME:373-374`) and *"Deterministic detection of any invalid free"* (`:420`); its slots are fixed per size-class region, so its type check is a size check (`:421-424`).
The call (design §11.3, §13.3): no link in any cell, and a free admitted only on a mark naming its exact base, type and class. No pin holds a free-list link or a per-base type mark
in an address-indexed store (design §11.1, §14), and none holds how a compiler resolves a constructor name two types share:
`grep -i` of `records/findings.md` for `disambiguat`, `constructor name` and `type-directed` finds no row on it.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts.

Each step builds in a worktree of the commit the previous step landed, as `E84`'s SPEC does.

### Step 0: the preconditions, the census, the baseline
- **Stop with nothing written on any miss:**
  - `docs/elements/ledger.md` reads `built` for `E260`, `E269`, `E277`, `E278`, `E279`,
    `E82`, `E84` and `E268`, and `checker-core/CK35`'s element is minted and built. Each rule's probe
    on the promoted binary, single `bin/chirality check` or `run` on scratch files of design §9.2
    and §10 (`Sp` is `(data Sp () (sp (1 st I64)))`): q1 `(twice Sp eat (sp 21))` refused
    (`CK35`); q2e and q2f refused (`E260`); q3 and q7's wildcard over a linear field refused
    where a covered constructor holds a linear field (`E269`); q10's cast refused in the kernel
    (`E278`); the PRB-147, PRB-148 and PRB-149 repros (`records/lenses/problems.md:2054`,
    `:2067`, `:2080`) refused (`E277`, `E278`, `E279`), the overrun routes class 4 rests on. q5 `(+ (eat k) (eat k))` over
    `(def k Sp (sp 21))`: record whether it is refused (`CK35`, PRB-161) or runs; a run must
    rebuild the cell per reference.
  - **The grid.** `run_phase 91` is registered and Phase 91 green; record `E268`'s two roots, both goldens, K's want
    and M-SEAM's census as built (`docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md:125-128`, `:362`), for step 1's join.
  - **Exit 3.** No exit under `lib/` takes status 3, as a constant handed to `exit_group` or as a crossing's negative return
    passed through (`nb-arena-fail`, `lib/lowering/tal/sys.chiral:118-123`; design §14 item 1): every `exit_group` site and its argument, recorded. A 3 found stops the build. A program's own result and `nb-sys-exit-group` (`sys.chiral:239-245`), which passes its caller's status, may take any status, so the base compiler's exit of every subject P1, V11, V14, V15 and V16 run is recorded, and one that reads 3 stops the build. **The cursor.** Every store to `heapptr` under `lib/`, `E82` and `E84` as built among them, is a bump or `E82`'s `x-zsp` (design §14, the mark's writers); any other stops the build, since a base handed out again with no free and no `lin clear` would meet its old mark.
  - **The entry seam.** `entry-off` and the stub's call (`lib/lowering/compile-emit.chiral:35-49`) read: the stub's template stays
    byte-identical when its call target is `nb-lin-start`, with only its rel32 moving; anything else stops the build.
  - **The case's type.** Every `tt-case` construction and pattern counted against §2's row (10 patterns and 6 constructions under `lib/`, one
    pattern in `prog/`, five constructions in `tools/test/tal-check.sh`), and every constructor name two loaded types declare in P1's and V15's closures (`sp-ok`). `docs/elements/ledger.md` read for `LE40`'s element: unbuilt, V16 reads exit 3; built, V16 reads 42, and a changed `tt-case` line stops the re-take below.
  - Phase 87 is free: no `run_phase 87` at `HEAD`, none claimed under `docs/elements/specs/`
    or proposed in `.planning/DISPATCH-QUEUE.md`. Else the next number that collides with
    nothing, said in the step's commit.
  - None of `ti-free`, `ti-conl`, `ti-reuse`, `ti-conm`, `ti-lswap`, `ti-lclr`, `n-free`, `n-conl`, `n-reuse`, `n-conm`,
    `apop`, `areuse`, `amark`, `mach-fre`, `mach-gpop`, `mach-pop`, `mach-gruse`, `mach-ruse`, `mach-gmk`, `mach-mk`,
    `mach-lsw`, `mach-lcl`, `linheads`, `linstore`, `lin-refuse`, `lin-used`, `lin-block`, `lin-hand-builds`, `lin-mark-lib`, `nb-lin-start`, `nb-lin-swap`, `nb-lin-put`, `nb-lin-clear` is defined under `lib/`,
    `prog/` or `tools/test/samples/`.
  - **Re-take by text.** Each line below matches once (`grep -nF`) in the worktree; its number
    is recorded beside §2's, and a line matching other than once stops the build:
    `(data DData () (ddata (dn Str) (ctors (List DCtor))))`, `(data NData  () (ndata (dn Str) (ctors (List NDCtor))))`,
    `(def datas->n-k (lam (km ds)`, `(def ndatas->ddatas (lam (ds)`, `(def erase-term (lam (env t)`,
    `(def erase-fn (lam (env f)`, `(ti-cona (dst I64) (tag I64) (fields (List I64)))`,
    `(n-cona  (dst I64) (tag I64) (fields (List I64)))`, `((n-cona  dst tag fields) (ti-cona dst tag fields))`,
    `((ti-cona dst tag fields) (cenv-del c dst))`, `((ti-cona dst t fs) (res-kill-vreg res dst))`,
    `((ti-cona dst tag fields) (emit-i ((alo-cell disc) m dst tag fields) "alo"))`,
    `(def x-galo (-> I64 I64 (List I64) (List Asm))`, `(def x64-clobbers (=> Str (List I64))`,
    `(def emit-with (=> Mach Alloc (List TIFn) (List Bytes)`, `(data TalTerm   () (t-ret (src I64)) (tt-case (src I64) (branches (List Branch)) (dflt (Maybe Block))))`,
    `(def tail-case (lam (ce env scrut arms dflt expected instrs st)`, `(def nb-arena-grow-t TIFn`, `(def link-lib (List TIFn)`, and the `adrop`, `fl-ok`,
    `scope-arm` and `scp-sub` lines as `E82` and `E84` left them. Count `Alloc`'s and `Mach`'s
    fields and every accessor pattern.
  - **Census.** Every hand-TAL `ti-cona` in every library the image join links, with its wrapper, its tag, its field count and the type its wrapper's result or its enclosing field gives it, wherever that type is declared (`lib/ports/*.port`, `lib/runtime/proc.chiral`, a program's own `BePeekR`); each whose type has a quantity-1 field is a row of `lin-hand-builds`, its declared count compared; the design read 22 port records per blob, `nb-be-peek`'s `BePeekR` among them, and `nb-run-cmd`'s `Child` and `SpawnRes` join them.
    `x64-peep`'s patterns read against step 1's
    encodings. `git grep -n '(signal '` over `lib/` and `prog/`: every call sets `SIG_IGN` or
    `SIG_DFL`, `prog/scriba/scriba-main.prog:20` the known one; a handler address is reported
    as class 11's limit.
- **Baseline:** the `gate-check` baseline at that commit; the sha256 of every root under `prog/`
  under the promoted compiler, recorded for row S1.
- **Size:** 0 lines.

### Step 1: the free, the pop and the reuse outside scopes, with Phase 87, one promotion
- **Targets and change:**
  - `lib/lowering/upper/lin-census.chiral`, new leaf, about 45 lines:
    `lin-used (-> Sig (List Str))`, the names in `sig-ldatas` that some global's body names in a
    `t-con` or a `t-case` arm, less any type with a constructor over 63 fields and any type past the 512th in that order, whose position is the type's index `t`;
    `lin-classes (-> Sig (List Str) (List I64))`, the distinct nonzero field counts of their
    constructors.
  - `lib/lowering/compile-front.chiral`: `front-load` binds `s1 := (specialize-singletons sig)`
    and `lu := (lin-used s1)`, and answers `(fl-ok s2 (scope-free s1 lu))`, where `scope-free`
    answers nil when some global's body holds a `scope` site and `lu` otherwise (the step 1
    interim, removed at step 2, since without the saved words a scope would leave the mark at 0
    and the outer heads live). `FL` gains `(lin (List Str))`; `front-round` takes `lu` and
    passes it to `bridge-sig`; `datas->n-k` sets `NData`'s index to `dn`'s position in `lu`, -1 when absent; `compile-all` hands `lu` to the image join. About
    22 lines.
  - `lib/lowering/lowspec.chiral:70` and `lib/lowering/tal/ssa.chiral:52`: `(lin I64)` last.
    `compile-back.chiral:79-81` carries it. The patterns at `erase.chiral:48`, `:60`, `:66`,
    `lower.chiral:168`, `:179`, `check.chiral:110`, `:134` and the six `prog/` patterns take
    one more binder. `compile-all.chiral:36`, `:69` and `prog/e258-seal-probe.prog:57` pass
    and match the new `FL` field. `tools/test/tal-check.sh`'s three `ddata` constructions
    (`:169`, `:175`, `:178`) take `-1`. About 23 lines.
  - `lib/lowering/tal/erase.chiral`, about 90 lines:
    - `dctor-arity (-> (List DData) Str Str I64)`, the declared field count of a constructor of a named type from
      `DCtor`'s `ftys`; `data-lin (-> (List DData) Str I64)`, the type's index; `lin-mk`, the mark's low 16 bits from a type and a constructor, 0 outside `lu`.
    - `i-con`'s arm (`:211-215`): a boxed constructor of a type with an index, at least one field, erases to `n-conl` with `i-con`'s own type's
      mark; every other boxed constructor to `n-cona` as today.
    - `erase-term`'s case arm (`:259-263`): when `tt-case` carries `some dn` and `dn` is boxed with an index,
      each branch with class `k = dctor-arity dn cn` at least 1 is spent once, `mkd` the scrutinee's mark:
      `spend src k code` scans the branch's leading `n-seq` chain, up to its first terminator,
      for the first `n-cona` or `n-conl` with `k` fields that does not hold `src` among them,
      with `src` read by no instruction and no terminator of `code` (`n-uses`, about 25 lines),
      and turns it into `n-reuse dst src tag fields mk mkd`; failing that, it prepends `n-free src mkd`.
      A branch with `k = 0` is left as it is. The default arm is spent the same way at `k`
      when every constructor of the type that no branch names has the one field count `k`
      above zero; otherwise it is left as it is.
    - `erase-fn` (`:291-295`): a def whose name starts `"scope copy "` erases against
      `copy-env env`, in which a case frees and reuses nothing and a constructor of a type with an index erases to `n-conm`.
  - `lib/typing/erased-nf.chiral`: `(n-free (src I64) (mk I64))`, `(n-conl (dst I64) (tag I64)
    (fields (List I64)) (mk I64))`, `(n-reuse (dst I64) (src I64) (tag I64) (fields (List I64)) (mk I64) (mkd I64))`, `(n-conm (dst I64) (tag I64) (fields (List I64)) (mk I64))`.
    `lib/lowering/tal/reify.chiral`: four rows. `lib/lowering/tal/ir.chiral`: the six
    `TInstr` arms of §2. About 14 lines.
  - `lib/lowering/mach/emit-core.chiral`, about 30 lines: `cenv-step` keeps `c` at `ti-free` and `ti-lclr`
    and deletes `dst` at the other four; `res-def-kill` the same with `res-kill-vreg`;
    `emit-instr`: `((alo-drop disc) m src mk)` at `"fre"`, `((alo-pop disc) m dst tag fields mk)`
    at `"cnl"`, `((alo-reuse disc) m dst src tag fields mk mkd)` at `"ruse"`, `((alo-mark disc) m dst tag fields mk)` at `"cnm"`, `((mach-lsw m) dst k v)`
    at `"lsw"`, `((mach-lcl m) lo hi)` at `"lcl"`. `emit-with`, `emit-with-peep` and `emit-with-param` append `(lin-block m fns)`
    after `mach-fin`: the label `linheads` and 64 zero words through `mach-dat`, the label `linstore` and one zero word, and `lin-refuse`'s 12 bytes, when any
    function holds one of the six arms, else nil.
  - `lib/memory/alloc.chiral`: `adrop (-> Mach I64 I64 (List Asm))`, `apop`, `areuse` and `amark` last,
    `alo-drop`'s type, `alo-pop`, `alo-reuse`, `alo-mark`, every accessor pattern. `alloc-growing.chiral`
    and `alloc-fixed.chiral` bind §2's primitives. The four overlays under
    `tools/test/samples/e255/` take the names. About 22 lines.
  - `lib/lowering/mach/mach.chiral`: the nine fields and accessors of §2. About 85 changed lines.
  - `lib/lowering/x64/mach.chiral`, about 200 lines: `x-fre`, `x-gpop`, `x-pop`, `x-gruse`,
    `x-ruse`, `x-gmk`, `x-mk`, `x-lsw` and `x-lcl` as §2's rows state them, the bound, the slot address and the mark compare one shared sequence, `x-pop`, `x-ruse` and `x-mk` falling to `x-alo`'s
    trapping bump where the growing forms take `x-galo`'s; the zero emitted as `k + 1` stores of 0
    after the bound and the mark and ahead of the region compare in the free and in both reuses. The relocations name `linheads`, `linstore` and `lin-refuse` as
    `x-galo` names `heapptr` (`:518`, `:526`). Clobber entries per §2; nine `x64` instance
    entries (`:1700`). The zero statement at `:649-655` gains *"a pop and a reuse write every
    word of a value cell, a free zeroes every word, and a freed cell sits below
    the cursor, so none moves this contract"*.
  - `lib/lowering/listing/mach.chiral`: the entries of §2.
  - `prog/e83-subject.chiral`, the raw-read generator in `prog/zero-subject.chiral`'s form;
    `prog/gate-alloc-reuse.chiral`, `tools/test/alloc-reuse.sh`, `tools/test/samples/e83/`,
    and `run_phase 87 "a static free and reuse for values of a linear type (E83)"
    alloc-reuse.sh`, staged alone. The judge on `tools/test/judge.sh`'s `judge_build`, the
    mutants as `tools/test/linear-record.sh` builds them (`:48-58`, `:114`), each edit refused
    unless its needle matches once. Registered with the registration witness as `E82`'s
    Phase 63 is. About 450 lines with fixtures, V1 to V16 and MV1 to MV20 among them.
  - `lib/lowering/tal/sys.chiral`, about 60 lines: `nb-lin-start` and the linear body of `nb-arena-grow` as §2's rows state them, each crossing
    registered in the permitted set; `lin-hand-builds`, one row per hand-TAL builder of a linear record, `nb-be-peek`'s in `bytes.chiral` and `nb-run-cmd`'s two among them.
  - `lib/lowering/compile-emit.chiral`, about 25 lines: at the image join (`:379`), an image whose program holds a linear op links the linear `nb-arena-grow`,
    runs `lin-mark-lib lu` over every hand-TAL library it links, and gives the stub `nb-lin-start` as its entry, which calls the program's; every other image is joined as today.
  - The case's type, about 15 lines: `ssa.chiral:41`'s `tt-case` gains `(dn (Maybe Str))`, set by `tail-case`, and by `build-outline` from `expr-case`'s flag through `outline`, per §2's row, and carried
    by the 10 patterns and 6 constructions under `lib/`, `prog/optimizer-census.prog:109` and `tal-check.sh`'s five (`none`).
  - `E268`'s grid, in this commit: both roots gain `ti-free`, `ti-conl`, `ti-reuse` and `ti-conm` after the `ti-bnew` (and `E84`'s `ti-broom`), so M-ENC's `[A4]` and M-SEAM's `[B6 K]` keep their lines, both goldens the lines each instance prints and `lin-block`'s,
    K's want 4 higher, M-SEAM's census 4 higher, A0's and B0's line count, the A and B rows and M-MACH's predicted set as the roots then read; Phase 91 green, its row count recorded beside step 0's.
- **Build rule:** a program with an empty `lu` emits today's bytes, and the compiler's `lu` is
  empty, so the expected agreement is `C1 == C2` (ledger, `docs/elements/ledger.md:174`).
  `C1 != C2` means the new emission reached a program it must not reach: stop and report.
- **Size:** about 1,120 lines, 670 of them in `lib/` and `prog/` sources; design §11.4 priced the change at about 335 lines over the 720 this step held under Shape A.

### Step 2: the scope's saved words and the store clear, a second promotion
- **Targets and change:**
  - `lib/lowering/tal/bytes.chiral`, in `scope-lib`: `nb-lin-swap (k v)` is `(ti-lswap 2 0 1)` and its return; `nb-lin-put (k v r)` is `(ti-lswap 3 0 1)` and `(ti-ret 2)`;
    `nb-lin-clear (lo hi r)` is `(ti-lclr 0 1)` and `(ti-ret 2)`. About 12 lines.
  - `N70`'s table: three textless rows, `"lin swap"` at `nb-lin-swap`, `"lin put"` at `nb-lin-put` and `"lin clear"` at `nb-lin-clear`, each name holding a space, in the form `E82`'s `"scope mark"` row takes.
  - `scope-gen`'s `scope-arm`: with `C := lin-classes sig lu` handed in from `seal-erase`, the site of §2's row, the word form and the copy form alike, the restore wrapping `z`'s
    zero alone in the copy form, and with `lu` nonempty each `scope zero`'s result argument wrapped in `(lin clear lo hi …)` over that zero's own span. Restoring the same saved words at the second zero would also
    hold, and one restore keeps the site short. `scp-sub` shifts the body's free indices by `|C| + 1`. With `lu` empty the site is `E82`'s, byte for byte. About 40 lines.
  - `compile-front.chiral`: `scope-free` removed; `seal-erase` takes `lu`. About 4 lines.
  - Phase 87 gains the scope rows and mutants of §4, V6's scope half, V10 and V11 with MV10 and MV11 among them.
- **Build rule:** the compiler's `lu` is empty, so `C1 == C2` again.
- **Size:** about 175 lines with the rows.

### Step 3: the tree reads the change
- `docs/elements/ledger.md:174` to `built`, its check text unchanged; the status-ledger rung; the roster row's state; `docs/banks/attack-position.md:114-129`'s Shard 5 heading from
  swept to built with Phase 87 named. Each edit cites this SPEC.
- **Question 9's reach** (design §9.5, `:538`): the instrument of design §2 (`:46-58`) extended with an unpaired-drop count, on a scratch compiler built from the promoted tree,
  over self-compile and `prog/prose-lint.prog`'s largest path, one run at a time through `tools/test/contain.sh`. The figure between the oracle and the value-cell ceiling goes in an
  `MD` row appended to `records/memory-discipline.md`, with the command and the sha256 of the probed binary. Nothing promotes from this scratch build.
- **Size:** docs and one record row.

## 4. Conformance gate

- **Baseline:** no Phase 87; the punch sample
  `tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog` and Phases 56, 57, 60, 61,
  63, 64 and 67 at their step 0 counts, and Phase 91 at the row count step 0 recorded.
- **Expected:** Phase 87 green on one line after each step, every row below and every mutant red;
  Phases 56 and 63 unchanged in count and verdict; Phase 91 green with `E83`'s lines joined after step 1; `gate-check` otherwise equal to the baseline.
- **Named phase:** Phase 87, `tools/test/alloc-reuse.sh`.
- **Done when:** after step 2, Phase 87 reads green with all of its rows and every mutant red,
  `C1 == C2` held at both promotions, and every root with an empty `lu` hashes as it did at step 0.

**Rows.** `heap-allocated` (`lib/ports/process.port:36`) reads the cursor; `Ln` is a linear list
`(data Ln () (ln) (lc (k I64) (1 t Ln)))`, `Sp` as step 0, `T` is q7's
`(data T () (ta (1 x I64)) (tb) (tc (y I64)))`. "Raw" is a hand-TAL subject of
`prog/e83-subject.chiral`. Rows W1, W2 and Z3 run twice, the second time under a compiler
from a scratch `lib/` with `lib/memory/alloc-fixed.chiral` copied over
`lib/memory/alloc-growing.chiral`, as Phase 56 runs its fixed policy
(`tools/test/zero-contract.sh:13-15`); that twin carries the suffix `f`. `Z1` needs no twin,
since both policies bind the one `mach-fre`, and no V row needs one, since the bound, the slot and the mark are one sequence both policies share and L1 reads it. "Exit 3" is `lin-refuse`'s status, and it is unique inside Phase 87: no exit under `lib/` takes it (step 0), every subject a row reads for exit 3 returns and exits otherwise on its own paths, and every "base compiler's exit" step 0 recorded reads other than 3. "Test-side" is a raw subject's own store.

| # | row | reads |
|---|---|---|
| F1 | a 2-field linear record consumed in a callee and rebuilt in the caller, 100,000 times | cursor equal at iterations 1,000 and 100,000 (free then pop) |
| U1 | `Ln` rebuilt in-branch, `(lc k t)` to `(lc (+ k 1) t)`, 100,000 times | cursor flat; the listing holds `reuse` and no `free` in that branch |
| W1 | a 6-field record reused by another of 6 fields with distinct values | every field reads the new value |
| W2 | a 6-field record freed, then a 6-field linear constructor popping it | every field reads the new value |
| Z1 | raw: a 4-field cell freed outside any scope, its old pointer read through a bind | words 0 to 4 read 0; no word holds a link |
| B1 | an `Sp` branch whose prefix builds two 1-field linear records, `a` then `b`, and answers the sum of their fields | the sum reads both values, so `b`'s pop never landed on `a`'s cell; listing: one `reuse` (at `a`), no `free` |
| N1 | a nullary arm of a boxed linear type consumed 1,000 times | cursor grows 8 B a time; listing holds no `free` and no `reuse` in the arm |
| D1 | q7 on `(tb)` and `(tc 5)`, then a 1-field linear pop and a neighbour cell read | exit 18 as today; neighbour whole; listing holds no `free` in the default arm |
| D2 | a default arm covering two constructors of one field each | listing: `free cls=1` in the default arm |
| H1 | the judge's census: every hand-TAL `ti-cona` in every library the image join links, with the type it builds, beside each linear type's declared count and its `lin-hand-builds` row | every field count equal; every builder of a linear type in the table with its type, and every table row a builder |
| P1 | `prog/samples/e126_socketpair_drain.prog`, `e127_sock_connect_err.prog`, `e129_sock_connect_in_refused.prog`, and `tools/test/samples/e145_be_peek_roundtrip.prog`, whose `BePeekR` cell `native-lib` builds | stdout and exit equal to the base compiler's, 42 each, so each hand-TAL record's free finds its mark; listings hold a `free` at each such case |
| L1 | the judge evaluates `x-fre`, `x-lsw`, `x-gpop`, `x-gruse` and `x-ruse` over fixed registers and reads each `Asm` list (`lib/lowering/mach/asm-reloc.chiral:25-32`); the listing machine prints one line per operation and cannot show this | `x-fre` and `x-lsw` hold no `e-call` relocation and no `x-trap` or `x-trap-if-zero` chunk, the store's commit riding `arena-grow`; `x-fre`'s one exit is a jump naming `lin-refuse`, ahead of every store; `x-gpop`'s one `e-call` names `arena-grow`; in `x-fre`, `x-gruse` and `x-ruse` every zero store precedes the first relocation naming `linheads`, and every jump naming `lin-refuse` precedes the first store |
| C1 | a copy def generated by a scope returning a linear record | its listing holds no `free`, `pop` or `reuse` |
| S1 | every root under `prog/` with an empty `lu` | sha256 equal to step 0's; self-compile among them by the build rule |
| X1 | step 1 only: a root holding a `scope` and an `Sp` case | listing holds no `free` and no `pop` |
| O1 | q1, q2e, q2f, q3, q10 and the PRB-147, PRB-148 and PRB-149 repros | each refused with its owner's text |
| O2 | q5 | refused, or exit 42 with `k` lowered to a function whose body pops `sp`'s cell, called once per reference (`docs/arcs/lowering-and-emit-arc.md:306`), and no data-section cell holding it, as step 0 recorded |
| S2 | step 2: inside a scope, three `Sp` built and consumed; after it, an `Sp` popped and a byte cell bumped | both read whole; no allocation after the reset lands in the zeroed span |
| S3 | step 2: an `Sp` built before a scope, consumed inside it while an inner `Sp` is built after | the inner `Sp`'s address is at or above the mark (the older cell stayed off the inner list); cursor read |
| Z2 | step 2, raw: a cell older than the mark freed inside a scope | its fields read 0 after the free, before the reset |
| Z3 | step 2, raw: a cell older than the mark consumed inside a scope by a same-count constructor, the reuse the compare refuses | its fields read 0 after the constructor, before the reset; the new value reads whole |
| S4 | step 2: an `Sp` freed before a scope; inside it a `Str` and a linear record holding it, returned as the result | the `Str` reads whole after the scope |
| S5 | step 2: a scope returning a 3-field linear record by the copy | the record reads whole |
| S6 | step 2: after S5, a 3-field pop and a byte cell bump | both read whole |
| S7 | step 2: three nested scopes, each freeing and rebuilding `Sp` 1,000 times, and an older `Sp` consumed at each depth | every value whole; cursor flat at each depth across 10 entries |
| S8 | step 2: `(data Rs () (rs (1 s Str)))`, an `Rs` built before a scope and cased inside it by a branch that builds an `Rs` over a `Str` made inside the scope, returned by the copy | the `Str` reads whole after the scope, since the refused reuse left the older cell out of the window |
| K1 | raw: `ti-lswap` at a run-time `k` of 64 with value 7, then at `k` 0 with value 0 | the second answers 7: the mask folds 64 onto word 0 and no word past `linheads` is written |
| K2 | a linear record of 64 fields cased and rebuilt | listing holds no `free` and no `pop` for it; `lu` leaves the type out |
| V1 | raw: a freed cell's every word overwritten test-side with a live cell's address, then two pops of its class | the first pop returns the freed cell's base, the second does not return the live cell's, and the live cell reads back whole |
| V2 | raw: a free of a data-section literal below `heapbase`, of `heapbase - 16` and of `heapbase + 2^36`, whose slots are the store's two guard pages, and of the address at `heapptr` | each exits 3 with no head, slot or word changed |
| V3 | raw: a cell in the last granule of a fresh grow freed and popped | no fault |
| V4 | raw: a read one word below the store, and one at its reservation's end | each ends the subject by signal |
| V5 | raw: a live `lc`'s `t` field rewritten test-side to the base of a byte cell whose length word is 1, `lc`'s tag, then cased | exit 3; the byte cell whole; no head or slot changed |
| V6 | raw, over `Sp`, whose one constructor is tag 0, since the zero leaves word 0 at 0: a listed cell freed again; step 2, raw: a cell left below a scope's mark freed again | exit 3 each |
| V7 | raw: a pointer rewritten to a live cell of another linear type whose constructor has the field count and the tag of the case's freeing arm, then cased | exit 3 |
| V8 | raw: a pointer rewritten to `c + 8` of a live 2-field cell whose base `c` is 16-aligned, so both addresses share a slot, and whose field 0 holds that constructor's tag, then cased | exit 3 |
| V9 | raw: a live cell's tag rewritten to a wider constructor of its type, then cased | exit 3 |
| V10 | step 2, raw: a linear cell made first inside a scope, the scope exited, a byte cell of length 1 allocated over its base, the old pointer cased | exit 3; the byte cell whole |
| V11 | step 2: a linear value surviving a copy scope, then cased | the base compiler's exit; a `free` in the listing |
| V12 | raw: a listed cell's slot overwritten test-side with its mark, then two pops of its class | exit 3 at the first |
| V13 | raw: a reuse by a constructor outside `lu` of the same count and tag, then the old pointer cased | exit 3 |
| V14 | a cell built by bump, freed, popped by a constructor of its class, and the popped cell freed | the base compiler's exit |
| V15 | a program importing `ports/ports` before `runtime/proc` that cases `socketpair`'s result and closes both sockets, which exits 42 at `feb69bb1` (PRB-187's repro) | exit 42; a `free` at class 2 in the listing |
| V16 | PRB-188's tag repro (`records/lenses/problems.md`, PRB-188's evidence): `ports/ports` beside the program's own `(data Sh () (sp-err (m I64)) (sp-ok (a I64)))`, casing `socketpair`'s result with `(sp-err m) 1` | with `LE40` unbuilt, as step 0 recorded: exit 3, the `sp-err` arm the tag routes `sp-ok`'s cell into freeing at class 1 against a mark at class 2; with `LE40` built: exit 42 and a `free` at class 2. Never 1 and never 139 |

**Mutants, each a compiler from a scratch `lib/` with one edit, each run.** The ledger's twelve
(`docs/elements/ledger.md:174`) are MF, MR, MZ, MZA, MM, MRS, ME, MCP, MCF, MB, MN, MD.

| # | edit | red row |
|---|---|---|
| MF | `spend` never prepends `n-free` | F1 |
| MP | `n-conl` reified as `ti-cona` | F1, W2 |
| MR | `spend` never finds a reuse | U1 |
| MZ | `x-fre` emits no zero | Z1, Z2 |
| MZR | `x-gruse` emits no zero | Z3 |
| MZRf | `x-ruse` emits no zero | Z3f |
| MZA | the zero moved after the compare in `x-fre` and `x-gruse`, so a skipped cell keeps its bytes | Z2, Z3, L1 |
| MM | the mark compare removed, every free pushing and every reuse writing over | S3, S8 |
| MB | `spend` prepends `n-free` beside a reuse | B1 |
| MW1 | `x-gruse` writes one field fewer | W1 |
| MW1f | `x-ruse` writes one field fewer | W1f |
| MW2 | `x-gpop` writes one field fewer | W2 |
| MW2f | `x-pop` writes one field fewer | W2f |
| ML | `x-fre` gains `x-galo`'s `arena-grow` call ahead of its stores | L1 |
| MN | the `k = 0` exclusion dropped | N1 |
| MD | the default arm spent at the first uncovered constructor's count | D1 |
| MH | one hand-TAL linear-record `ti-cona` one field short, in a scratch `sys.chiral` | H1 |
| MS | `lin-block` emitted unconditionally | S1 |
| MCP | `unflag` skipped for constructors, copy constructors pop | C1, S5 |
| MX | step 1's `scope-free` answers `lu` | X1 |
| MRS | step 2: the `lin put` chain dropped | S2, S7 |
| ME | step 2: `(lin swap k 0)` replaced by a read that leaves the head | S4 |
| MCF | step 2: `unflag` skipped for cases, copy cases free | S6 |
| MK | `x-lsw`'s mask dropped | K1 |
| MK2 | `lin-used` keeps a type with a constructor over 63 fields | K2 |
| MV1 | the link kept in word 0 of the freed cell | V1 |
| MV2 | the bound removed, so the slot read faults (139) | V2 |
| MV3 | the grow leaving the store at its old commit | V3 |
| MV4 | a guard page committed | V4 |
| MV5 | the mark check removed | V5 |
| MV6 | the region compare's left path keeping the mark | V6 |
| MV7 | the type index dropped from the mark | V7 |
| MV8 | the mark keyed by `c >> 4` | V8 |
| MV9 | the class dropped from the mark | V9; V16 while `LE40` is unbuilt |
| MV10 | the reset leaving the store, `lin clear` dropped from the site | V10 |
| MV11 | the copy bumping unmarked, exit 3 | V11 |
| MV12 | the pop's link test removed, so the second pop faults | V12 |
| MV13 | the reuse leaving the mark | V13 |
| MV14 | `nb-sys-socketpair`'s row dropped from `lin-hand-builds`, so `SockPairR`'s `sp-ok` builds unmarked | P1, H1 |
| MV15 | the pop leaving the slot as the link, exit 3 at the second free | V14 |
| MV16 | the empty-list bump unmarked, exit 3 at the first free | V14 |
| MV17 | the case's type read by constructor name (`erase.chiral:64-67`), which takes `SpawnRes`, exit 3 | V15, V16 |
| MV18 | `lin-mark-lib` walking `link-lib` alone, so `nb-be-peek`'s `BePeekR` builds unmarked, exit 3 | P1 |
| MV19 | `nb-run-cmd`'s `Child` and `SpawnRes` rows dropped from `lin-hand-builds` | H1 |
| MV20 | the bound and the mark moved after the zero in `x-fre`, so a refused free has zeroed its words | V5, L1 |

**Shard 5, class by class** (`docs/banks/attack-position.md:114-129`, FD-167):

| # | class | holder here | row or mutant | why no mutant, where none |
|---|---|---|---|---|
| 1 | use after release | type (the licence); for the region half, the compare, the restored heads and the copy by bump | O1, O2, S3/MM, S8/MM, S4/ME | the licence's holes are their owners' rules, gated by their phases (64, 67, 74, 75, 77); O1 rereads each so a revert reddens Phase 87 too |
| 2 | second release, interrupted | one spend per path; a straight-line free; the allocation mark consumed at the first free | B1/MB, L1/ML, V6/MV6, V5/MV20, L1/MV20 | an interruption has no subject: L1 reads no call in the free and its one exit, to `lin-refuse`, ahead of every store, and a refusal or a trap ends the process (`mach.chiral:461`) |
| 3 | release not handed out | construction: free only at a boxed case of a type with an index, the type carried from the scrutinee; the class from `DCtor`; nullary and mixed default excluded; hand-TAL counts checked; the bound and the allocation mark | N1/MN, D1/MD, H1/MH, O2, V2/MV2, V5/MV5, V6/MV6, V7/MV7, V8/MV8, V9/MV9, V15/MV17, V16/MV9, V16/MV17, H1/MV19 | a literal cell of a linear type is q5's, O2. A tag read by name (PRB-188, `LE40`) routes a cell only into an arm of its own type, whose check holds at that arm's class (§2, the order row). The class read off the bind list instead of `DCtor` moves no row: the kernel refuses an arm whose binder count differs from its constructor's field count (`lib/typing/kernel.chiral:1521-1522`, ⚑ *`:1479-1480` at `8a5ff774`; `E276` moved it*), so on a checked program the two counts agree |
| 4 | metadata overwritten past a cell | construction: no link in any cell, the store behind its guards, the bound, the allocation mark and the pop's link test; `x-lsw`'s mask; the 63-field ceiling; bounds, `E277` to `E279` built, for the overrun itself | V1 to V15 with MV1 to MV13 and MV15 to MV17, as the mutant table pairs them; P1/MV14, P1/MV18, H1/MV19; O1 (PRB-147, PRB-148, PRB-149), K1/MK, K2/MK2 | design §13.3's residual: an overrun that rewrites a live linear pointer to the base of another live cell of the same type and field count passes both checks, every write staying inside that cell, and the owner's own free then exits 3 unless a same-type pop re-marks the base; the overruns themselves are `E277`'s to `E279`'s. `x-lcl` holds no bound of its own: it clears the slots of the span `E82`'s `x-zsp` zeroes at the same site, from the same frame words `lo` and `hi`, so a forged span is a write `x-zsp` already makes, and no heap overrun reaches the stack that holds them. ⚑ *This row read "bounds" alone, with a checked pop waiting on step 0's `revisit` (MD-17)* |
| 5 | bytes left in a reused cell | the zero before the compare, in the free and in the refused reuse; every word written at reuse | Z1/MZ, Z2/MZ, Z3/MZR, Z3f/MZRf, Z2/MZA, Z3/MZA, W1/MW1, W1f/MW1f, W2/MW2, W2f/MW2f | |
| 6 | reused cell read before written | construction; Phase 56 unchanged | W1/MW1, W1f/MW1f, W2/MW2, W2f/MW2f | |
| 7 | reused cell read at another type | the licence; reuse within a field count at any type (design §10) | O1 (q10) | a reuse at another type is sound under L-a, so no row reads it as a fault |
| 8 | held past last use | type; a nullary cell, a mixed default arm, a cell older than the mark and a word-typed scrutinee's cell left to their region | N1/MN, D1/MD, S3/MM | the four limits are by design (§9.6 row 8, question 4; a case whose scrutinee has no `tt-data` type frees nothing, design §13.3) |
| 9 | growth without bound | construction: classes fixed; the lists and the marks in the side store, at most half the arena's commit, resident where a reclaimed cell was allocated | F1/MF, F1/MP, U1/MR, S7/MRS, V3/MV3 | |
| 10 | size wraps | construction: sizes constant | none | no size is computed at run time, and the slot index `c >> 4` only after the bound admits `c` (V2/MV2); class 10 for byte cells is `E84`'s |
| 11 | allocator re-entered | construction: no call in free, swap, clear or reuse but the bump's existing one, which the store's commit rides | L1/ML | a signal handler is step 0's census limit |
| 12 | free list shared by threads | limit | none | one thread; `E26` and `concurrency/CC1` |
| 13 | count kept wrong | construction, CI21 | none | no count exists to keep |
| 14 | freed cell crossing a mark | the compare; heads emptied and restored; copy frees and pops nothing; a reset clears its span's slots | S2/MRS, S3/MM, S8/MM, S4/ME, S5/MCP, C1/MCP, S6/MCF, S7/MRS, V10/MV10, V11/MV11 | |

## 5. Residue and links

- **Open to the author's veto:** the mark compare and the zero, §1, each with what moves; the verify at pop, left out (design §11.3).
- **Deliberately unbuilt:** the secrecy-label narrowing of the zero (`M10`, `GS2`, `NG5`);
  Shape C (`memory-discipline/M12`); a cell older than a scope reclaimed inside it (design
  §9.5 question 4); the static nullary cell and the three copy edits (design §6 owed rows);
  reuse across a call boundary and a larger cell under a smaller constructor (design §2,
  `:57-58`); the verify at pop. **Limits:** design §13.3's residual, a pointer rewritten to another live cell of the same type and field count; the case's
  tag and boxedness, still read by constructor name at every case and every constructor (PRB-188), outside the free and the reuse, whose `t` and `k` the carried type fixes, so `E83` does not wait on `LE40` (§2, the order row) and `LE40`'s build moves V16 from exit 3 to 42; a linear value out of a polymorphic field, cased word-typed and left to its region. Question
  9's reach is measured at step 3, outside the deliverable.
- **Follow-on:** `checker-core/CK45` (L-b); `lowering-and-emit/LE29` excluding a constant of a
  linear type; `emitted-speed/X16` already excludes linear types from CI22's sharing.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/attack-position]], [[banks/memory]],
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md`,
  `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`,
  `docs/elements/specs/E260-closure-linear-SPEC.md`, `docs/elements/specs/E269-default-arm-SPEC.md`.

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level on `HEAD` `459094e4`, bundle `python3 tools/pack/pack.py E83 --audit spec`.
`lib/` and the cited `prog/` files are unchanged from `8a5ff774` to `HEAD` (`git diff --stat`),
so §2's line numbers hold; every code citation in §2 was re-read at `HEAD`. No compiler was built
and nothing ran.

**Citation truth.** Two FIXes: the listing precedent is `prog/e259-region-buffer.prog:61-62`;
`E287`'s SPEC is committed and audited, its Phase 86 claim at `:157`. The design citations
(`:258-272`, `:422-429`, `:469-495`, `:513-539`, `:639-685`) and the ledger, author-call and
findings lines carry what §1 and §2 say.

**Code-forces honesty.** One site missed: `tools/test/tal-check.sh:169`, `:175`, `:178` build
`DData` at two fields, outside every phase; FIX in §2's row, step 1 and the site count (18).

**Gate soundness against Shard 5** (`docs/banks/attack-position.md:114-129`). Each class now has a
row that a run mutant reddens or a stated reason. Six FIXes:

| class | as drafted | FIX |
|---|---|---|
| 2, 11 | L1 read the free's internals off the listing machine, which prints one line per operation (`lib/lowering/listing/mach.chiral:1-9`), so it looked at nothing; no mutant reddened it | L1 reads the `Asm` lists of `x-fre`, `x-lsw`, `x-gpop`, `x-gruse`, `x-ruse`; mutant ML; MZA reddens it too |
| 5 | the refused reuse's zero (design §9.3 item 6) had no row: Z2 consumes by a free, and MZ removed both zeros at once | Z3 and MZR; MZ narrowed to `x-fre` |
| 5, 6 | `alloc-fixed`'s `x-pop` and `x-ruse` ran under no row | W1f, W2f, Z3f under the fixed policy, Phase 56's form; MW1f, MW2f, MZRf |
| 1, 14 | MM claimed S4, whose free runs outside any scope; the compare's reuse half had no row | MM reddens S3 and S8, a refused reuse of an older `Rs` over an inner `Str` |
| 4 | MK forced `k` to 64 and read S2, where a write past `linheads` may land in mapped padding and change nothing; the 63-field ceiling had no mutant | K1, a raw swap at `k` 64 reading the mark back; K2 and MK2 for the ceiling |
| 4 | O1 reread PRB-149 alone of the three overrun routes the bank names | O1 and step 0 add the PRB-147 and PRB-148 repros |

B1 now builds two linear records so `b`'s pop landing on `a` shows in a value; O2 reads `k`'s one
pop reached by two calls, as `LE29`'s cell describes the lowering
(`docs/arcs/lowering-and-emit-arc.md:306`). Class 3 states why the class read off the bind list
moves no row (`lib/typing/kernel.chiral:1479-1480`).

**Build order.** `E82`, `E84`, `E260`, `E269`, `E277`, `E278` and `E279` each have an `audited`
SPEC and read `design` in the ledger (`docs/elements/ledger.md:173`, `:175`, `:513`, `:522`,
`:530-532`); none names `E83` or waits on it. `CK35` is unminted, waiting on
`records/author-calls.md:756` (`unreviewed`). Step 0 reads the ledger and the probes before
writing anything, so an unbuilt one stops it cleanly. Step 0 also now waits on the class 4
`revisit` against FD-172.

**Residue.** Every `E#` named is minted. The mark compare and the zero stay marked open to the
author's veto (§1), with the rows each moves updated; this audit rules on neither. Question 9's
reach is a step 3 measurement, with an `MD` row as its home.

**Prior art.** FD-90 §1 and §6(b), FD-145 §3, FD-161 and FD-167 as §2 cites them. FD-172
(`records/findings.md:5503`) postdates the design: published allocators that keep an in-cell link
check it on pop, and those that skip the check keep no link in the cell. Shape A keeps the link
and has no check. `E83` is held until the `revisit` returns. The audit does not pick an answer.
A published per-region object free list stays owed to `research`.

**Verdict: PASS.** No author-tier FLAG; the FIXes above are carried.

## 7. SPEC re-audit after MD-19, 2026-11-08

`pipeline-audit` at SPEC level on `HEAD` `88ce5ad6`, bundle `python3 tools/pack/pack.py E83 --audit spec`, after MD-19 carried design §11, §13 and §14. `lib/` differs from `8a5ff774` in `bytes.chiral`, `kernel.chiral`, `render.chiral` and `diag.chiral` (`git diff --stat`); every citation into the first two and every line MD-19 added was re-read at `HEAD`. No compiler build, probe, suite or census ran.

**Citation truth.** Two FIXes. The hand-TAL count is 67 `ti-cona` instructions in `sys.chiral` and 1 in `bytes.chiral` at both commits; 71 and 2 counted comment lines. `build-outline` ends at `lower.chiral:382`. §2's phase row claimed a grep finds 86 alone; at `HEAD` 88 to 96 are claimed by nine other SPECs and 87 by this one.

**Code-forces honesty.** Three FIXes, each a site §2 asserted without opening.

| at | as drafted | the code | FIX |
|---|---|---|---|
| the case's type row | `build-outline` sets `dn` | `outline` receives `case-sty`'s answer (`lower.chiral:358`), so `build-outline` cannot tell an own type from one recovered by name | `expr-case` reads `sty` before `case-sty` and hands the flag through `outline`; step 1 and §3's constraints follow |
| the hand-TAL row, step 1 | `lin-mark-lib` over `link-lib` | `link-lib` is the four wrappers and `sys-lib` (`sys-linkage.chiral:98-99`); `nb-be-peek-t` is in `native-lib` (`bytes.chiral:823`), joined outside it (`compile-emit.chiral:379`) | the walk covers every hand-TAL library the join links; P1 gains `tools/test/samples/e145_be_peek_roundtrip.prog`, mutant MV18. As drafted, e145 exits 3 under the build |
| the census, H1 | driven from the port surface, `lib/ports/*.port` | `nb-run-cmd` builds `Child` and `SpawnRes` (`sys.chiral:2859-2860`), both linear and declared in `lib/runtime/proc.chiral:62-69`, whose own `run-filter` cases them (`:235-237`); `BePeekR` is declared by its program | the census and H1 run from every hand-TAL `ti-cona` to the type it builds, wherever declared; mutant MV19. As drafted, a program spawning through `runtime/proc` exits 3 at its `sp-ok` case |

**Gate soundness against Shard 5** (`docs/banks/attack-position.md:110-129`). Each class has a row a run mutant reddens or a stated reason. FIXes:

- V1 read one pop, and MV1, the link in word 0, still returns the freed base at the first pop; the forged link lands at the second. V1 reads two.
- V2's heapptr half is held by the mark as much as by the bound, so MV2 reddened V2 only through a literal's slot far below the store. V2 adds `heapbase - 16` and `heapbase + 2^36`, whose slots are the store's guard pages, so MV2 faults deterministically on each side.
- V6, V7, V8 and V13 named no tag. The case dispatches on word 0 before the free, so a zeroed or rewritten cell whose tag picks a non-freeing arm leaves each row red under a sound build: V6 runs over `Sp`, and V7, V8 and V13 name the freeing arm's tag, as §14 did for V5 and V10.
- L1's "every jump to `lin-refuse` precedes the first store" had no mutant. MV20 moves the bound and the mark after the zero in `x-fre` and reddens V5 and L1.
- Class 4 named no answer for `x-lcl`, which indexes the store from frame words with no bound; the reason is stated (the span `x-zsp` zeroes at the same site). Class 8 gains the word-typed scrutinee, which the case's type row leaves to its region.

**The marks' writers against the lowering.** A cell of a type in `lu` is built by `i-con` through erase (`erase.chiral:211-215`), a refused reuse's fallback, a hand-TAL `ti-cona`, or `E82`'s copy; `optimize.chiral` builds nullary cells alone. All four mark once the walk and the census reach every hand-TAL library (the FIXes above). A mark outlives its cell only if a base is handed out again with no free and no reset; step 0 now counts every store to `heapptr`, `E84` as built among them, against the bumps and `x-zsp`.

**Exit 3.** No exit under `lib/` takes 3 as a constant (`sys.chiral:118-123`, `:239-245`, `compile-emit.chiral:110`, `:122` read), and a passed-through `-errno` lands in 123 to 255. A program's result and `nb-sys-exit-group` take any status, and `prog/samples/a5_proc_spawn.prog` answers 3 on its own `sp-err` arm. FIX: §4's preamble makes 3 unique inside Phase 87, and step 0 records every base exit a row compares against as other than 3. a5 is left out of P1 for that and for its cgroup.

**Build order.** `E82`, `E84`, `E260`, `E268`, `E269`, `E277`, `E278` and `E279` read `design` (`docs/elements/ledger.md:173`, `:175`, `:513`, `:521`, `:522`, `:530-532`), each with a SPEC that never waits on `E83`; `E268`'s waits the other way (its `:86`, `:362`). `CK35` is unminted on `records/author-calls.md:756`. No cycle.

**`LE40` and PRB-187.** Step 0 does not wait on `LE40`. The fix reads `t` and `k` from `tt-case`'s `dn` and `DCtor` within that type, and no lookup by name. A misrouted arm frees the scrutinee's cell only on its exact mark, so its class equals the cell's or the free exits 3 before a store; a boxed scrutinee dispatched as an immediate reaches only a default arm under the same check. §2's order row carries the argument and row V16 gates it, red under MV9 and MV17. `LE40` landing first changes the `tt-case` line, and step 0's re-take stops the build for a revisit.

**Residue.** Every `E#` named is minted; `LE40`, `CK35` and `CK45` are roster rows. The mark compare, the zero and the verify at pop stay open to the author's veto (§1, `docs/arcs/memory-discipline-arc.md:230`); this audit rules on none. Outside this run's write surface: `docs/banks/attack-position.md`'s Shard 5 rows for classes 3 and 4 still give the refusal as exit 233, and `E268`'s `:68` and `:86` still describe `E83`'s listing and state before MD-19.

**Prior art.** FD-172 and FD-178 as §2 cites them; hardened_malloc's invalid-free detection (`FMHMREADME:420`) is the precedent for the mark. `grep -i` of `records/findings.md` for `disambiguat`, `constructor name` and `type-directed` finds no row on resolving a constructor name two types share, so `LE40`'s prior art stays owed to `research`; nothing here leans on it.

**Verdict: PASS.** No author-tier FLAG; the FIXes above are carried. 44 rows and 45 mutants.
