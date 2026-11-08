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
each again on the commit the build starts from.

## 1. Deliverable

- **After this runs:** in a program whose bodies case or build a value of a linear data type,
  each branch of a boxed case over that type spends the scrutinee's cell once on every path:
  a constructor of the same field count in the branch's straight-line prefix writes over it, or
  the branch returns it to an intrusive list of its field count at entry. Every consumed word
  but the link is zeroed first, and a cell below the current scope mark is then left to its
  region. A constructor of a linear type pops its list before it bumps. `E82`'s scope saves
  the mark and the heads in its frame, empties the heads at entry and restores both at its
  first zero; its copy neither frees nor pops. A program whose bodies case and build no linear
  value emits the bytes it emits today, self-compile and `prog/prose-lint.prog` among them.
  Phase 87 gives every Shard 5 class a row or a run mutant, or names why none can exist.
- **Chosen shape:** Shape A under licence L-a (design §9.5, `docs/arcs/parts/memory-discipline-M3.md:524-539`),
  with the four class answers the audit fixed (§10, `:655-660`): the heads emptied at scope
  entry, the copy freeing and popping nothing, one spend per path, and the nullary and
  mixed-class default arms excluded. The site is the destructive case (`:530`), the mark
  compare picks a list (`:532`), every freed word but the link is zeroed before it (`:534`,
  §9.3 item 6, `:484-489`), the metadata sits in the freed cell (`:535`), and only linear
  constructor sites pop (`:536`). The audit kept the compare and the zero on their precedents
  and returned PASS (`:684-685`).
- **⚑ Two points open to the author's veto** (`docs/arcs/memory-discipline-arc.md:230`,
  `records/author-calls.md:771`). Both are built here as the design resolved them.
  - **The run-time mark compare** (question 3). If vetoed: a cell older than a scope's mark,
    consumed inside it, has no run-time test to keep it off the inner list, so the free
    needs a static region per value (Shape C, `memory-discipline/M12`, `:515`) or a refusal of
    such a consumption; rows S3, S7 and S8 and mutant MM are the ones that move.
  - **The zero of every freed word but the link** (question 5). If vetoed: a freed or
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

The design chose Shape A against outlines at `598eb52a` and `e7f82e4b`. `E275` and `E7` have
landed since (`70569c5b`, `docs/elements/ledger.md:88`, `:528`), and neither touches a file
below. `E276` is building, and `E277`, `E278`, `E279`, `E286`, `E84`, `E288`, `E291` and `E287`
are specced to follow.

### Targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the free's site, `ti-tcase` at `lib/lowering/tal/ir.chiral:47-49` | a boxed case binds every field at branch entry through `emit-binds` (§9.2) | `emit-branches` emits `cjne`, then `emit-binds` over the branch's binds, then the body (`lib/lowering/mach/emit-core.chiral:210-235`); `emit-binds` loads field `idx` per bind (`:197-202`). A default arm runs after every branch with no binds (`:514-516`) | agrees: an instruction placed at the head of a branch's code runs after its binds. The table, jump-table and fused paths take an unboxed scrutinee only (`table-of :294`, `jtb-codes :343`, `fused-of :385` each answer none or false on `boxed`), and every linear type is boxed (design §9.3 item 1), so none sees a free |
| where the marking runs | the free inserted at erase, below every SSA pass (§9.6 row 2) | `erase-term` builds `n-case` from `erase-branches` and `erase-dflt` (`lib/lowering/tal/erase.chiral:256-263`); the data type is the first branch's (`dname-of :64-67`, `boxed-of :79-83`); a constructor erases to `n-cona` when its type is boxed (`:211-215`). `fold` and `dead` run on the typed SSA before erase (`lib/lowering/upper/optimize.chiral:142`, `:196`) | agrees, and so the zero is emitted below both (§9.6 row 5). `erase-fn` holds the function's name (`:291-295`), so a `"scope copy K"` def is told apart at one line by an env with every flag cleared |
| the linear flag | a flag on `DData`, set at the front from the kernel's registration, at "five `ddata` sites" (§9.3 item 1, §9.7) | `DData` is `(ddata (dn Str) (ctors (List DCtor)))` (`lib/lowering/tal/ssa.chiral:52`), built once from `NData` (`lib/lowering/compile-back.chiral:79-81`), `NData` once at `datas->n-k` (`lib/lowering/compile-front.chiral:390-396`, `lib/lowering/lowspec.chiral:70`). Patterns on `ddata`: `erase.chiral:48`, `:60`, `:66`, `lib/lowering/upper/lower.chiral:168`, `:179`, `lib/lowering/tal/check.chiral:110`, `:134`. Patterns on `ndata` in `prog/`: `prog/e186-capture-fields.prog:130`, `:269`, `prog/e256-closure-dispatch.prog:55`, `:80`, `prog/e258-seal-probe.prog:37`, `:62`. The registry is `sig-ldatas` (`lib/typing/kernel.chiral:248`), read by `is-linear` (`:335-340`) | constrains: `(lin Bool)` last on both `NData` and `DData`, so 7 patterns in `lib/`, 6 in `prog/`, the two constructions, and three more `ddata` constructions in `tools/test/tal-check.sh` (`:169`, `:175`, `:178`), a script outside the suite (its header, `:1-11`) that stops loading the day `DData` gains a field. The flag is narrower than the registry, the row below |
| which linear types are reclaimed | "a program with no linear type binds no saved word" (§9.3 item 5), and the ledger's check that self-compile and `prose-lint` emit the same bytes (`docs/elements/ledger.md:174`) | both subjects' import closures declare 30 constructors of linear types and case or build none of them (design §9.2, `:422-429`). A flag keyed on `sig-ldatas` alone would give their scope sites saved words, so their bytes would move once `E82` scopes them | constrains: the reclaimed set `lu` is the linear types (by `sig-ldatas`) that some global's body names in a `t-con` or a `t-case` arm (`lib/surface/syntax.chiral:35`, `:37`, `:40`), less any type with a constructor over 63 fields. `front-load` computes it once and hands the one value to the scope sites and to the flag (row below). On both subjects `lu` is empty |
| carrying `lu` from the scope walk to the flag | none | `front-load` builds `(fl-ok (seal-erase (specialize-singletons sig)))` (`compile-front.chiral:511-518`); `bridge-sig` builds `NData` after `closconv-sig-x` in `front-round` (`:481-490`, `:519-520`). `FL` is `(fl-ok (sig Sig))` (`:510`), matched at `:525`, `lib/lowering/compile-all.chiral:69` and `prog/e258-seal-probe.prog:57`; `front-round` is called at `compile-all.chiral:36` and `compile-front.chiral:525` | constrains: `fl-ok` gains `(lin (List Str))`, `front-round` and `ca-round` take it, `bridge-sig` sets `NData`'s flag from it. A second computation after `closconv-sig-x` would read a different `Sig`; one value read twice is the structural form |
| the instructions | "two `TInstr` arms at the three exhaustive sites" (§9.7) | the exhaustive `TInstr` matches are `cenv-step` (`emit-core.chiral:46-61`), `res-def-kill` (`:113-128`) and `emit-instr` (`:150-178`); `reify-instr` maps `NInstr` 1:1 (`lib/lowering/tal/reify.chiral:24-37`) from `lib/typing/erased-nf.chiral:28-40`; `prog/e259-region-buffer.prog:72` ends in a default arm and needs nothing; `ck-ti-instr` passes every arm but `ti-sys` (`lib/lowering/tal/sys-check.chiral:42-45`) | constrains: four arms. `(ti-free (src I64) (cls I64))`, `(ti-conl (dst I64) (tag I64) (fields (List I64)))` the popping constructor, `(ti-reuse (dst I64) (src I64) (tag I64) (fields (List I64)))`, and `(ti-lswap (dst I64) (k I64) (v I64))` for the scope's saved words. The first three have `NInstr` twins; `ti-lswap` is hand TAL only, as `ti-sys` is (`erased-nf.chiral:23-24`) |
| the `Alloc` seam, `lib/memory/alloc.chiral:18-35` | `adrop` takes the size class and both instances answer it (§9.3 item 7) | `adrop (-> Mach I64 (List Asm))`, five accessor patterns (`:26-35`); `alloc-growing` answers nil (`lib/memory/alloc-growing.chiral:24`); `alloc-fixed` and four overlays under `tools/test/samples/e255/` build `alloc` values. `E82` moves `rexit` to three binders and `E84` adds `room` as a sixth field (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` step 2) | constrains: `adrop (-> Mach I64 I64 (List Asm))` over `(src cls)`, a new field `apop (-> Mach I64 I64 (List I64) (List Asm))` and `areuse (-> Mach I64 I64 I64 (List I64) (List Asm))`, last, every accessor and overlay given the names. `alloc-growing` binds `mach-fre`, `mach-gpop`, `mach-gruse`. `alloc-fixed` binds `mach-fre`, `mach-pop` and `mach-ruse`, whose empty-list and refused-reuse paths take `x-alo`'s trapping bump. The zero and the compare sit in the shared free and reuse, so both instances keep them |
| the `Mach` seam, `lib/lowering/mach/mach.chiral:26-62` | per-class heads and a current mark beside `heapptr` (§9.3 items 4, 5) | `Mach` is one positional record; `E82` adds `crd`, `zsp` and `E84` adds `frm`, `grm`; `heapptr`, `heapbase`, `heapend` and `heapreserve` are labelled words in `x-fin` (`lib/lowering/x64/mach.chiral:585-593`), after all code; the image is one `PT_LOAD` at `PF_R|PF_W|PF_X` (`lib/lowering/x64/elf.chiral:60-70`) | constrains: six fields after the last a landed element added, `fre (-> I64 I64 (List Asm))`, `gpop`, `pop` (`(-> I64 I64 (List I64) (List Asm))` each), `gruse`, `ruse` (`(-> I64 I64 I64 (List I64) (List Asm))` each), `lsw (-> I64 I64 I64 (List Asm))`, every accessor pattern given the names. The mark and the heads are one block of 64 words at a label `linheads`, word 0 the current mark and word `k` class `k`'s head, emitted after `mach-fin` by `emit-with` (`emit-core.chiral:562-565`) and its two siblings (`:570`, `:576`) only when the image holds a `ti-free`, `ti-conl`, `ti-reuse` or `ti-lswap`. The mark starts at 0, so outside every scope no cell is below it |
| the free | a zero of `n` words, a load and compare of the mark, a load and two stores (Shape A's cost, `:513`) | a class is a field count, a compile-time constant (`mach.chiral:517`) | agrees: `x-fre src k` stores 0 at `[src + 8i]` for `i` from 1 to `k`, then compares `src` with word 0 of `linheads` and skips on below; otherwise `[src] := head_k`, `head_k := src`. It holds neither a call nor a trap |
| the pop's fallback | a pop replaces a bump (§9.6 row 9) | `x-galo` bumps, compares with `heapend`, calls `arena-grow` on a miss and retries (`mach.chiral:515-528`), writing tag and every field through `x-alo-fields` (`:465-475`) | agrees: `x-gpop` tries the head, and on an empty list runs `x-galo`'s sequence. Its only call is that existing `arena-grow` |
| the reuse | a write over the dying cell; a reuse the compare refuses zeroes the dying cell before the constructor allocates (§9.3 items 3, 6) | a same-count value cell is written whole at allocation, with no padding (`mach.chiral:524`, design `:205-209`) | agrees: `x-gruse dst src tag fs` zeroes `src`'s field words, compares `src` with the mark, and at or above it writes tag and fields over `src` with `src` into `dst`; below it runs `x-gpop`'s sequence. The zero precedes the compare in both, as the free's does, so one mutant shape serves both |
| the emitted listing | the listing machine prints the class (§9.3 item 7) | `lib/lowering/listing/mach.chiral` is the listing instance; the `e259-listing` precedent reads an `emit-fn` under it (`prog/e259-region-buffer.prog:61-62`) | agrees: entries `free r<s> cls=<k>`, `r<d> = pop cls=<k> tag=<t>`, `r<d> = reuse r<s> tag=<t>`, `r<d> = lswap <k> r<v>`, one per `Mach` field |
| reading a freed word | "a mutant without the zero, read by a test-side raw read" (§9.6 row 5) | Phase 56 reads raw arena words from subjects of hand-written TAL that a generator, `prog/zero-subject.chiral`, emits as ELFs under a chosen `lib/` (`tools/test/zero-contract.sh:10-18`); a `ti-tcase` bind loads `[p + 8(i+1)]` whatever the cell holds | constrains: Phase 87's raw rows are hand-TAL subjects from `prog/e83-subject.chiral` in that form: a cell built, freed by `ti-free`, then read through a bind on its old pointer |
| the clobber table | none | `x64-clobbers` (`mach.chiral:1463`) falls to `clb-rcx` for an unlisted key; `clb-clean?` at `:1447` | constrains: `"cnl"` and `"ruse"` take the entry `"alo"` takes today; `"fre"` and `"lsw"` are listed by the registers their encodings write, read off the encoding at the step |
| the peephole | the zero is a store no pass may drop (§9.6 row 5) | `x64-peep` rewrites the Asm list before assembly (`mach.chiral:1341`) | constrains: step 0 reads its patterns against the encodings; a pattern that could drop or move a zero store, a link store, or a store into `linheads` is a stop |
| `E82`'s scope site | `renter` saves the outer mark and the heads into frame words and empties the heads; all are restored at the first zero, idempotent across a copy's two zeros (§9.3 item 5, `:469-480`) | `E82` is specced and unbuilt. Its site is a `t-let qw` chain, `m := mk; r := (scp-sub 0 b2); t := mk; …`, built by `scope-arm` in `scope-gen`, and `scp-sub` cancels one removed binder against one added one (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:294-301`, the substitution row in its §2). Its routines live in `scope-lib`, linked on use (`:333-345`), and its front-introduced prims return what the next step reads so `dead` drops none (its §2, "the mark and the zero at the SSA") | constrains: after `m` the site binds `om := (lin swap 0 m)` and `h_k := (lin swap k 0)` for each class `k` of `lu`, and wraps the first zero's result argument in `(lin put 0 om (lin put k h_k … r))`. The body's free indices shift by the count of those binders, so `scp-sub` gains that shift. `"lin swap"` and `"lin put"` are textless rows at `nb-lin-swap` and `nb-lin-put` in `scope-lib`, each one `ti-lswap`; `nb-lin-put (k v r)` returns `r` |
| `E82`'s copy | the copy's generated defs neither free nor pop (§10 FIX, `:658`) | a copy def is named `"scope copy <key>"` and cases its source's constructors (`E82` SPEC `:302-313`) | agrees: `erase-fn` erases a def whose name starts `"scope copy "` against an env with every `lin` flag false, so its cases free nothing and its constructors bump |
| the hand-TAL constructors of linear records | "build at their declared field counts, which the SPEC checks for all 22" (§9.6 row 3) | 71 `ti-cona` in `lib/lowering/tal/sys.chiral` and 2 in `lib/lowering/tal/bytes.chiral`; the port records among them, such as `(sp-ok fd0 fd1)` at `sys.chiral:930`, `(recv-r bs sock)` at `:1012`, `(pool-r cell fd)` at `:1215`, and `be-peek-r` at `bytes.chiral:37` | constrains: Phase 87's judge lists each linear constructor of the port surface with its declared field count and the hand-TAL `ti-cona` that builds it, and compares the two. Step 0 counts them on its commit |
| the block's index | none | `"lin swap"`'s `k` arrives in a register | constrains: `x-lsw` masks `k` with 63 before indexing, so no swap writes past the 64-word block whatever `k` holds; `lu` excludes a type with a constructor over 63 fields, so every class fits |
| the phase number | numbered by `tools/test/run-tests.sh` | registered at `8a5ff774` up to 81, with the working tree's uncommitted `run_phase 46`; claimed under `docs/elements/specs/`: 62 to 85, and 86 by `E287`'s SPEC, committed at `14b3885a` and audited at `a27e6ccc` (`docs/elements/specs/E287-comparison-stops-at-first-failure-SPEC.md:157`). `grep -rhoE '(Phase\|run_phase) (8[6-9]\|9[0-9])\b'` over `docs`, `records`, `tools` and `prog` finds 86 alone. `E289`'s SPEC, in drafting beside this one, takes a number of its own | constrains: Phase 87, `tools/test/alloc-reuse.sh` with the judge `prog/gate-alloc-reuse.chiral`; step 0 re-checks and takes the first number that collides with nothing |
| the order | after `E260`, `CK35`'s element, `E269`, `E277` to `E279` and `E82` (§9.5 question 8, `:537`) | ledger: `E260`, `E269`, `E277`, `E278`, `E279`, `E82` and `E84` at `design` (`docs/elements/ledger.md:513`, `:522`, `:530-532`, `:173`, `:175`); `CK35` unminted, waiting on `records/author-calls.md:756` | constrains: step 0 stops until every one is built. `E84` shares `alloc.chiral`, `mach/mach.chiral`, `x64/mach.chiral`, `listing/mach.chiral`, `ir.chiral`, `erased-nf.chiral`, `reify.chiral` and `emit-core.chiral`, and its `ti-broom` and `room` take the same three sites and the same accessors. `E84` builds first; this SPEC is written on top of it, and step 0 re-takes the field counts it leaves |

### What this SPEC adds to the design's class answers

- **Class 5, by construction beside the zero.** A pop and a reuse write the tag and every field
  (`mach.chiral:465-475`), and a value cell has no padding (design `:205-209`,
  `docs/arcs/parts/memory-discipline-M10.md:245`), so a reused cell has no byte the new value
  leaves unwritten whatever the zero did. The zero covers the bytes a freed or left cell holds
  until then. Rows W1 and W2 with mutants MW1 and MW2 gate the write, and their fixed-policy twins W1f and
  W2f with MW1f and MW2f gate `x-ruse` and `x-pop`; Z1 and Z2 with MZ, Z3 and Z3f with MZR and
  MZRf, and MZA gate the zero, the refused reuse's included.
- **The class bound.** The 63-field ceiling on `lu` and `x-lsw`'s mask keep every index inside
  `linheads` by construction, rows K1 and K2 with mutants MK and MK2.
- **The census.** `lu` keyed to bodies, so a program that declares linear types and cases
  none emits today's bytes, row S1 with mutant MS.

- **Constraints carried into §3:** `lu` computed once in `front-load` and threaded through `FL`
  and `front-round`; `(lin Bool)` on `NData` and `DData` at 18 sites, `tal-check.sh`'s three among them; four `TInstr` arms and three
  `NInstr` twins; `adrop` at `(src cls)` with `apop` and `areuse` last on `Alloc`; six `Mach`
  fields; the block emitted on use, word 0 the mark; the zero before the compare in free and
  reuse; the class from `DCtor`'s declared count, 1 to 63; `x-lsw` masking `k`; the copy defs
  erased unflagged; the listing entries and clobber keys; `x64-peep` read; hand-TAL raw
  subjects; the site's `om` and `h_k` binders with `scp-sub`'s shift; `E84` first; Phase 87,
  re-checked.
- **Refusals: none.**

### Prior art

FD-90 §1 (`records/findings.md:3524`): Hofmann and Jost's machine returns a destructively
matched cell to a free list that each constructor draws from (`RRHJ03:80`, `:84`), sound on no
other access to the matched cell (`RRHJ03:75`); §6(b) (`:3534`) names LFPL's diamond as the
static form CI21 asks for. FD-167 (`:5397`): a release interrupted partway drew a double free
in Rust's `Vec::from_iter` (`CVERSVECFREE:1`), so the free here is straight-line with no call
and no trap. FD-145 §3 (`:4708`): Koka's peak comes from its free. FD-161 (`:5283`): GHC
`LinearTypes` refuses a wildcard over linear binders; neither it nor `E269` lowers a default arm
per constructor, so a mixed-class default arm is left to its region. The compare's precedent is
`E82`'s audited window test, `lo <= p < hi` at run time over one reservation grown in place
(design §10, `:639-645`); the zero's is `E82`'s label-blind reset (`:645-647`). `grep -i` of
`records/findings.md` for `per-region`, `free list kept per region` and `region free list` finds
no row beyond MLKit's pages (`:4746`), whose reset returns pages and keeps no object list; a
published per-region object free list stays owed to `research`, leaned on by nothing here
(design §10, `:675-678`). FD-172 (`records/findings.md:5503`), checked 2026-11-08 after the
design's audit, answers FD-167's NOT SETTLED for class 4: glibc and PartitionAlloc keep the link
in the freed cell, as Shape A does, and check it on pop (glibc's `PROTECT_PTR` with an alignment
test, PartitionAlloc's byte-reversed link with an inverted shadow), while jemalloc and musl
mallocng keep no link in any cell; its §8 rules nothing on `E83`. The design's class 4 answer
rests on bounds alone and never weighed a checked pop, so step 0 waits on a `revisit` of
`memory-discipline/M3`'s class 4 against FD-172.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts.

Each step builds in a worktree of the commit the previous step landed, as `E84`'s SPEC does.

### Step 0: the preconditions, the census, the baseline
- **Stop with nothing written on any miss:**
  - `docs/elements/ledger.md` reads `built` for `E260`, `E269`, `E277`, `E278`, `E279`,
    `E82` and `E84`, and `checker-core/CK35`'s element is minted and built. Each rule's probe
    on the promoted binary, single `bin/chirality check` or `run` on scratch files of design §9.2
    and §10 (`Sp` is `(data Sp () (sp (1 st I64)))`): q1 `(twice Sp eat (sp 21))` refused
    (`CK35`); q2e and q2f refused (`E260`); q3 and q7's wildcard over a linear field refused
    where a covered constructor holds a linear field (`E269`); q10's cast refused in the kernel
    (`E278`); the PRB-147, PRB-148 and PRB-149 repros (`records/lenses/problems.md:2054`,
    `:2067`, `:2080`) refused (`E277`, `E278`, `E279`), the overrun routes class 4 rests on. q5 `(+ (eat k) (eat k))` over
    `(def k Sp (sp 21))`: record whether it is refused (`CK35`, PRB-161) or runs; a run must
    rebuild the cell per reference.
  - The `revisit` of `memory-discipline/M3`'s class 4 against FD-172 (§2, Prior art) has
    returned. HOLDS lets the build start; AMEND or REOPEN sends this SPEC back to
    `design-to-spec` with the amended answer, and a checked pop would add its row and mutant
    beside K1 and MK.
    ⚑ *Returned 2026-11-08 as REOPEN (`records/memory-discipline.md` MD-17): class 4 held by
    bounds alone does not meet §1's ruling, design question 6 re-runs between a link kept out
    of every cell and a link checked on pop, and this SPEC returns to `design-to-spec` after
    that re-run and its audit; until then step 0 stops here.*
  - Phase 87 is free: no `run_phase 87` at `HEAD`, none claimed under `docs/elements/specs/`
    or proposed in `.planning/DISPATCH-QUEUE.md`. Else the next number that collides with
    nothing, said in the step's commit.
  - None of `ti-free`, `ti-conl`, `ti-reuse`, `ti-lswap`, `n-free`, `n-conl`, `n-reuse`,
    `apop`, `areuse`, `mach-fre`, `mach-gpop`, `mach-pop`, `mach-gruse`, `mach-ruse`,
    `mach-lsw`, `linheads`, `lin-used`, `nb-lin-swap`, `nb-lin-put` is defined under `lib/`,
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
    `(def emit-with (=> Mach Alloc (List TIFn) (List Bytes)`, and the `adrop`, `fl-ok`,
    `scope-arm` and `scp-sub` lines as `E82` and `E84` left them. Count `Alloc`'s and `Mach`'s
    fields and every accessor pattern.
  - **Census.** Every linear constructor of the port surface (`lib/ports/*.port`, the data
    forms with a quantity-1 field) and the hand-TAL `ti-cona` building it, with both field
    counts; the design read 22 per blob. `x64-peep`'s patterns read against step 1's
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
    `t-con` or a `t-case` arm, less any type with a constructor over 63 fields;
    `lin-classes (-> Sig (List Str) (List I64))`, the distinct nonzero field counts of their
    constructors.
  - `lib/lowering/compile-front.chiral`: `front-load` binds `s1 := (specialize-singletons sig)`
    and `lu := (lin-used s1)`, and answers `(fl-ok s2 (scope-free s1 lu))`, where `scope-free`
    answers nil when some global's body holds a `scope` site and `lu` otherwise (the step 1
    interim, removed at step 2, since without the saved words a scope would leave the mark at 0
    and the outer heads live). `FL` gains `(lin (List Str))`; `front-round` takes `lu` and
    passes it to `bridge-sig`; `datas->n-k` sets `NData`'s flag to `(name-in dn lu)`. About
    18 lines.
  - `lib/lowering/lowspec.chiral:70` and `lib/lowering/tal/ssa.chiral:52`: `(lin Bool)` last.
    `compile-back.chiral:79-81` carries it. The patterns at `erase.chiral:48`, `:60`, `:66`,
    `lower.chiral:168`, `:179`, `check.chiral:110`, `:134` and the six `prog/` patterns take
    one more binder. `compile-all.chiral:36`, `:69` and `prog/e258-seal-probe.prog:57` pass
    and match the new `FL` field. `tools/test/tal-check.sh`'s three `ddata` constructions
    (`:169`, `:175`, `:178`) take `false`. About 23 lines.
  - `lib/lowering/tal/erase.chiral`, about 90 lines:
    - `dctor-arity (-> (List DData) Str I64)`, the declared field count of a constructor from
      `DCtor`'s `ftys`; `data-lin (-> (List DData) Str Bool)`.
    - `i-con`'s arm (`:211-215`): a boxed constructor of a flagged type with at least one field
      erases to `n-conl`; every other boxed constructor to `n-cona` as today.
    - `erase-term`'s case arm (`:259-263`): when `boxed-of` is true and the first branch's
      type is flagged, each branch with class `k = dctor-arity cn` at least 1 is spent once:
      `spend src k code` scans the branch's leading `n-seq` chain, up to its first terminator,
      for the first `n-cona` or `n-conl` with `k` fields that does not hold `src` among them,
      with `src` read by no instruction and no terminator of `code` (`n-uses`, about 25 lines),
      and turns it into `n-reuse dst src tag fields`; failing that, it prepends `n-free src k`.
      A branch with `k = 0` is left as it is. The default arm is spent the same way at `k`
      when every constructor of the type that no branch names has the one field count `k`
      above zero; otherwise it is left as it is.
    - `erase-fn` (`:291-295`): a def whose name starts `"scope copy "` erases against
      `unflag env`, every `lin` false.
  - `lib/typing/erased-nf.chiral`: `(n-free (src I64) (cls I64))`, `(n-conl (dst I64) (tag I64)
    (fields (List I64)))`, `(n-reuse (dst I64) (src I64) (tag I64) (fields (List I64)))`.
    `lib/lowering/tal/reify.chiral`: three rows. `lib/lowering/tal/ir.chiral`: the four
    `TInstr` arms of §2. About 10 lines.
  - `lib/lowering/mach/emit-core.chiral`, about 15 lines: `cenv-step` keeps `c` at `ti-free`
    and deletes `dst` at the other three; `res-def-kill` the same with `res-kill-vreg`;
    `emit-instr`: `((alo-drop disc) m src cls)` at `"fre"`, `((alo-pop disc) m dst tag fields)`
    at `"cnl"`, `((alo-reuse disc) m dst src tag fields)` at `"ruse"`, `((mach-lsw m) dst k v)`
    at `"lsw"`. `emit-with`, `emit-with-peep` and `emit-with-param` append `(lin-block m fns)`
    after `mach-fin`: the label `linheads` and 64 zero words through `mach-dat` when any
    function holds one of the four arms, else nil.
  - `lib/memory/alloc.chiral`: `adrop (-> Mach I64 I64 (List Asm))`, `apop` and `areuse` last,
    `alo-drop`'s type, `alo-pop`, `alo-reuse`, every accessor pattern. `alloc-growing.chiral`
    and `alloc-fixed.chiral` bind §2's primitives. The four overlays under
    `tools/test/samples/e255/` take the names. About 18 lines.
  - `lib/lowering/mach/mach.chiral`: the six fields and accessors of §2. About 60 changed lines.
  - `lib/lowering/x64/mach.chiral`, about 120 lines: `x-fre`, `x-gpop`, `x-pop`, `x-gruse`,
    `x-ruse` and `x-lsw` as §2's rows state them, `x-pop` and `x-ruse` falling to `x-alo`'s
    trapping bump where the growing forms take `x-galo`'s; the zero emitted as `k` stores of 0
    ahead of the compare in the free and in both reuses. The relocations name `linheads` as
    `x-galo` names `heapptr` (`:518`, `:526`). Clobber entries per §2; six `x64` instance
    entries (`:1700`). The zero statement at `:649-655` gains *"a pop and a reuse write every
    word of a value cell, a free zeroes every word but its link, and a freed cell sits below
    the cursor, so none moves this contract"*.
  - `lib/lowering/listing/mach.chiral`: the entries of §2.
  - `prog/e83-subject.chiral`, the raw-read generator in `prog/zero-subject.chiral`'s form;
    `prog/gate-alloc-reuse.chiral`, `tools/test/alloc-reuse.sh`, `tools/test/samples/e83/`,
    and `run_phase 87 "a static free and reuse for values of a linear type (E83)"
    alloc-reuse.sh`, staged alone. The judge on `tools/test/judge.sh`'s `judge_build`, the
    mutants as `tools/test/linear-record.sh` builds them (`:48-58`, `:114`), each edit refused
    unless its needle matches once. Registered with the registration witness as `E82`'s
    Phase 63 is. About 320 lines with fixtures.
- **Build rule:** a program with an empty `lu` emits today's bytes, and the compiler's `lu` is
  empty, so the expected agreement is `C1 == C2` (ledger, `docs/elements/ledger.md:174`).
  `C1 != C2` means the new emission reached a program it must not reach: stop and report.
- **Size:** about 720 lines, 400 of them in `lib/` and `prog/` sources.

### Step 2: the scope's saved words, a second promotion
- **Targets and change:**
  - `lib/lowering/tal/bytes.chiral`, in `scope-lib`: `nb-lin-swap (k v)` is
    `(ti-lswap 2 0 1)` and its return; `nb-lin-put (k v r)` is `(ti-lswap 3 0 1)` and
    `(ti-ret 2)`. About 8 lines.
  - `N70`'s table: two textless rows, `"lin swap"` at `nb-lin-swap` and `"lin put"` at
    `nb-lin-put`, each name holding a space, in the form `E82`'s `"scope mark"` row takes.
  - `scope-gen`'s `scope-arm`: with `C := lin-classes sig lu` handed in from `seal-erase`,
    the site of §2's row, the word form and the copy form alike, the restore wrapping `z`'s
    zero alone in the copy form. Restoring the same saved words at the second zero would also
    hold, and one restore keeps the site short. `scp-sub` shifts the body's free indices by
    `|C| + 1`. With `C` empty the site is `E82`'s, byte for byte. About 30 lines.
  - `compile-front.chiral`: `scope-free` removed; `seal-erase` takes `lu`. About 4 lines.
  - Phase 87 gains the scope rows and mutants of §4.
- **Build rule:** the compiler's `lu` is empty, so `C1 == C2` again.
- **Size:** about 150 lines with the rows.

### Step 3: the tree reads the change
- `docs/elements/ledger.md:174` to `built`, its check text unchanged; the status-ledger rung;
  the roster row's state; `docs/banks/attack-position.md:114-129`'s Shard 5 heading from
  swept to built with Phase 87 named. Each edit cites this SPEC.
- **Question 9's reach** (design §9.5, `:538`): the instrument of design §2 (`:46-58`)
  extended with an unpaired-drop count, on a scratch compiler built from the promoted tree,
  over self-compile and `prog/prose-lint.prog`'s largest path, one run at a time through
  `tools/test/contain.sh`. The figure between the oracle and the value-cell ceiling goes in an
  `MD` row appended to `records/memory-discipline.md`, with the command and the sha256 of the
  probed binary. Nothing promotes from this scratch build.
- **Size:** docs and one record row.

## 4. Conformance gate

- **Baseline:** no Phase 87; the punch sample
  `tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog` and Phases 56, 57, 60, 61,
  63, 64 and 67 at their step 0 counts.
- **Expected:** Phase 87 green on one line after each step, every row below and every mutant red;
  Phases 56 and 63 unchanged in count and verdict; `gate-check` otherwise equal to the baseline.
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
since both policies bind the one `mach-fre`.

| # | row | reads |
|---|---|---|
| F1 | a 2-field linear record consumed in a callee and rebuilt in the caller, 100,000 times | cursor equal at iterations 1,000 and 100,000 (free then pop) |
| U1 | `Ln` rebuilt in-branch, `(lc k t)` to `(lc (+ k 1) t)`, 100,000 times | cursor flat; the listing holds `reuse` and no `free` in that branch |
| W1 | a 6-field record reused by another of 6 fields with distinct values | every field reads the new value |
| W2 | a 6-field record freed, then a 6-field linear constructor popping it | every field reads the new value |
| Z1 | raw: a 4-field cell freed outside any scope, its old pointer read through a bind | fields 1 to 4 read 0; word 0 reads the old head (the link) |
| B1 | an `Sp` branch whose prefix builds two 1-field linear records, `a` then `b`, and answers the sum of their fields | the sum reads both values, so `b`'s pop never landed on `a`'s cell; listing: one `reuse` (at `a`), no `free` |
| N1 | a nullary arm of a boxed linear type consumed 1,000 times | cursor grows 8 B a time; listing holds no `free` and no `reuse` in the arm |
| D1 | q7 on `(tb)` and `(tc 5)`, then a 1-field linear pop and a neighbour cell read | exit 18 as today; neighbour whole; listing holds no `free` in the default arm |
| D2 | a default arm covering two constructors of one field each | listing: `free cls=1` in the default arm |
| H1 | the judge's census: each port-surface linear constructor beside its hand-TAL `ti-cona` | every field count equal |
| P1 | `prog/samples/e126_socketpair_drain.prog`, `e127_sock_connect_err.prog`, `e129_sock_connect_in_refused.prog` | stdout and exit equal to the base compiler's; listings hold a `free` at each port-record case |
| L1 | the judge evaluates `x-fre`, `x-lsw`, `x-gpop`, `x-gruse` and `x-ruse` over fixed registers and reads each `Asm` list (`lib/lowering/mach/asm-reloc.chiral:25-32`); the listing machine prints one line per operation and cannot show this | `x-fre` and `x-lsw` hold no `e-call` relocation and no `x-trap` or `x-trap-if-zero` chunk; `x-gpop`'s one `e-call` names `arena-grow`; in `x-fre`, `x-gruse` and `x-ruse` every zero store precedes the first relocation naming `linheads` |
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

**Shard 5, class by class** (`docs/banks/attack-position.md:114-129`, FD-167):

| # | class | holder here | row or mutant | why no mutant, where none |
|---|---|---|---|---|
| 1 | use after release | type (the licence); for the region half, the compare, the restored heads and the copy by bump | O1, O2, S3/MM, S8/MM, S4/ME | the licence's holes are their owners' rules, gated by their phases (64, 67, 74, 75, 77); O1 rereads each so a revert reddens Phase 87 too |
| 2 | second release, interrupted | one spend per path; a straight-line free | B1/MB, L1/ML | an interruption has no subject: L1 reads no call and no trap in the free, and a trap ends the process (`mach.chiral:461`) |
| 3 | release not handed out | construction: free only at a boxed case of a flagged type; the class from `DCtor`; nullary and mixed default excluded; hand-TAL counts checked | N1/MN, D1/MD, H1/MH, O2 | a literal cell of a linear type is q5's, O2. The class read off the bind list instead of `DCtor` moves no row: the kernel refuses an arm whose binder count differs from its constructor's field count (`lib/typing/kernel.chiral:1479-1480`), so on a checked program the two counts agree |
| 4 | metadata overwritten past a cell | bounds, `E277` to `E279` built; `x-lsw`'s mask; the 63-field ceiling | O1 (PRB-147, PRB-148, PRB-149), K1/MK, K2/MK2 | the overruns themselves are `E277`'s to `E279`'s. A link checked on pop (FD-172) waits on step 0's `revisit` |
| 5 | bytes left in a reused cell | the zero before the compare, in the free and in the refused reuse; every word written at reuse | Z1/MZ, Z2/MZ, Z3/MZR, Z3f/MZRf, Z2/MZA, Z3/MZA, W1/MW1, W1f/MW1f, W2/MW2, W2f/MW2f | |
| 6 | reused cell read before written | construction; Phase 56 unchanged | W1/MW1, W1f/MW1f, W2/MW2, W2f/MW2f | |
| 7 | reused cell read at another type | the licence; reuse within a field count at any type (design §10) | O1 (q10) | a reuse at another type is sound under L-a, so no row reads it as a fault |
| 8 | held past last use | type; a nullary cell, a mixed default arm and a cell older than the mark left to their region | N1/MN, D1/MD, S3/MM | the three limits are by design (§9.6 row 8, question 4) |
| 9 | growth without bound | construction: classes fixed, lists in freed cells | F1/MF, F1/MP, U1/MR, S7/MRS | |
| 10 | size wraps | construction: sizes constant | none | no size is computed at run time; class 10 for byte cells is `E84`'s |
| 11 | allocator re-entered | construction: no call in free, swap or reuse but the bump's existing one | L1/ML | a signal handler is step 0's census limit |
| 12 | free list shared by threads | limit | none | one thread; `E26` and `concurrency/CC1` |
| 13 | count kept wrong | construction, CI21 | none | no count exists to keep |
| 14 | freed cell crossing a mark | the compare; heads emptied and restored; copy frees and pops nothing | S2/MRS, S3/MM, S8/MM, S4/ME, S5/MCP, C1/MCP, S6/MCF, S7/MRS | |

## 5. Residue and links

- **Open to the author's veto:** the mark compare and the zero, §1, each with what moves.
- **Deliberately unbuilt:** the secrecy-label narrowing of the zero (`M10`, `GS2`, `NG5`);
  Shape C (`memory-discipline/M12`); a cell older than a scope reclaimed inside it (design
  §9.5 question 4); the static nullary cell and the three copy edits (design §6 owed rows);
  reuse across a call boundary and a larger cell under a smaller constructor (design §2,
  `:57-58`); a checked pop, pending the class 4 `revisit` against FD-172 that step 0 waits on. Question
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
