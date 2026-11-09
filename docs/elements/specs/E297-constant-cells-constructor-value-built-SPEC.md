---
element: E297
slug: constant-cells-constructor-value-built
title: "**Constant cells: a constructor value built of literals, and a nullary constructor of a cell type, is one cell in the image**"
design: arcs/parts/emitted-speed-X16.md
status: draft
updated: 2026-11-08
---

# E297 SPEC: **Constant cells: a constructor value built of literals, and a nullary constructor of a cell type, is one cell in the image**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X16.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read on the working tree at `7c42eec5`. The design's `census.py` and `nullary.py` ran
over the import closures of every compiling `corpus.tsv` root, Phase 61's `Q` subject and
Phase 25's fixture (§2, every image), with scripts and blobs in this session's scratchpad
`spec2/`. No compiler build, suite or census over the compiler ran.

**Order.** Every element this one builds on is unbuilt at `7c42eec5`; step 0 re-reads each
built file before any edit. `memory-discipline/M16`, minted as `E298` (`docs/elements/ledger.md:551`, its SPEC in
draft), closes PRB-195, and both elements wait on it (`docs/arcs/parts/emitted-speed-X16.md:402-403`,
`docs/arcs/parts/memory-discipline-M16.md:240`). The design's order puts this element after
`E294`, whose constructor resolution gives the tag, after `E265`, whose classifier says
which types are cells, and after `E266`, which edits `emit-core.chiral` and both conformers
(`docs/arcs/parts/emitted-speed-X16.md:393-397`). `E274` and `E280` are the design's
preconditions for either element (`:402-404`), and so is `enforcement/N23` (`:404`).
**Step 0 stops unless `E298`, `E274`, `E280`, `E294`, `E265`, `E266` and `N23`'s
element are all built.** `E296` goes in either order; whichever lands first builds the facts
carrier `BFacts` (the carrier row) and the other reads it.

## 1. Deliverable

- **After this runs:** behind `p-kcell`, graded alone and then shipped, erase turns each
  `i-con` of a non-linear cell type whose operands are integer constants, literals,
  enum constructors or constant cells, and each nullary constructor of a cell type, into a
  reference to one data-section cell per distinct data name, tag and field words,
  deduplicated program-wide, laid out `[tag][fields]` beside the literal cells. `konst`
  then allocates 0 B per iteration where it allocated 80 B, a loop building `nil` 0 B where
  it built 8 B, and a linear value stays on the arena.
- **Chosen shape:** Shape A's constant-cell half, introduced at erase where `i-con` becomes
  `n-cona` (`docs/arcs/parts/emitted-speed-X16.md:216-220`, the call at `:254-260`),
  GHC's static nullary form over OCaml's immediate (`:249-252`), non-linear by rule 3 and the
  free-and-region argument at `:294-305`.
- **Non-goals:** closed top-level defs whose bodies need evaluation (`lowering-and-emit/LE29`,
  design question 7); the merge of equal dominated computations (`E296`); a nullary
  constructor as an immediate word (`X1`'s question, `E265` keeps the cell); dropping the
  now-dead operand instructions (`E17`'s `dead`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the erase arm, `lib/lowering/tal/erase.chiral:211-215` | "an `i-con` ... whose operands are literals or constant cells ... becomes a reference" | `erase-instr` sees one instruction and `env` alone (`:198-221`). `erase-block` erases the terminator first and folds the run right to left onto it (`:249-254`, `:284-289`), so no forward fact reaches an arm | constrains: a forward collector `kc-collect` over the TFn's block, run in `erase-fn` before the walk, answers a map register to `KCell` (SSA defines each register once, so one map serves the whole function, as `E265`'s `tp-collect` does, its SPEC `:174`); the map is threaded as one argument through `erase-instr`, `erase-instr-onto`, `erase-instrs`, `erase-term`, `erase-branches`, `erase-dflt` and `erase-block` |
| what a constant is | literals or constant cells | `i-const` at `tt-i64` erases to an immediate and at `tt-str` or `tt-bytes` to a literal reference (`:202-207`); an `i-const` at `tt-word` is an erased parameter's placeholder (`lib/lowering/upper/lower.chiral:455-456`); after `E265`, `data-class` answers `dc-carrier`, `dc-enum`, `dc-transparent` or `dc-cell` and a transparent `i-con` is renamed to its field (its SPEC `:163-176`) | constrains: `kc-collect` maps `i-const` at `tt-i64` to `kc-int`, at `tt-str` or `tt-bytes` to `kc-lit`; an `i-con` of a `dc-enum` type to `kc-int` of its tag; an `i-con` of a `dc-cell` type outside `lin` whose every source is mapped, or which is nullary, to `kc-cell`. A `tt-word` constant and a branch `dst` are never mapped. It runs after `E265`'s renaming, so a transparent wrapper's register reads its field's entry |
| the tag | read through the instruction's own type (`E294` lands first) | after `E294` the arm finds the data by `dn` and the tag by `dctor-index` inside it (its SPEC `:196-198`) | agrees: the cell's tag is that index; the key carries `dn` |
| the reference form | "the erased TAL gains one reference form" | `NInstr` (`lib/typing/erased-nf.chiral:28-40`) is consumed by `reify-instr` alone, 1:1 (`lib/lowering/tal/reify.chiral:24-37`) | constrains: `(n-kref (dst I64) (cell KCell))` in `NInstr`, with `(data KCell () (kc-int (v I64)) (kc-lit (i I64)) (kc-cell (dn Str) (tag I64) (ws (List KCell))))` beside it, one recursive type in the form `ir.chiral`'s comment states for `TCode` |
| the table | "deduplicated program-wide as `program-lits` is", "beside the literal table" | `program-lits` is computed from `NDef`s before lowering (`lib/lowering/compile-back.chiral:130-131`), and a constant is known only after lowering and erasure; `E264` and `E296` re-erase after the prune. `emit-elf-m` receives the final `NFn`s and `lits` together (`lib/lowering/compile-emit.chiral:376-379`) | constrains: `kc-table : (List NFn) -> (List KCell)` in `compile-emit.chiral` walks every `NCode` (`erased-nf.chiral:44-51`), collects each `kc-cell` and its nested cells, deduplicated by structural equality in first-seen order. Cell `k` is data entry `nlits + k` |
| the code-side reference | `ti-` form and its emit on both conformers | `ti-lit` is `dst := pointer to literal cell #lit` (`lib/lowering/tal/ir.chiral:26`), emitted as `(mach-lea m) dst (lit-label lit)` (`lib/lowering/mach/emit-core.chiral:166`), and `cenv-step` and `res-def-kill` already handle it (`:53`, `:121`) | constrains: `reify` maps `n-kref` to `ti-lit dst (nlits + k)`, so a constant cell is a data entry referenced as a literal is and `TInstr` gains no arm; `reify-instr`, `reify-code`, `reify-fn` and `reify-all` take `(pair nlits table)` |
| the data section | cells "laid out `[tag][fields]` at an absolute address beside the literal table" | `emit-data` lays out `(List Bytes)` through `mach-dat` (`emit-core.chiral:551-558`), x64's `x-dat` writing `[len][payload]` (`lib/lowering/x64/mach.chiral:765`), and the three `emit-with` forms place it after the code and before `mach-fin` (`emit-core.chiral:562-579`), whose words begin at `heapptr` (`x64/mach.chiral:585`) | constrains: a data entry is a sum, `(data DEnt () (de-lit (b Bytes)) (de-cell (ws (List DWord))))`, with `(data DWord () (dw-imm (v I64)) (dw-lab (l Str)))`; `emit-data` labels each entry `lit-label i` and hands a `de-cell` to a new `Mach` field `kdat` |
| an absolute word | "an absolute address at link time" (`compile-emit.chiral:139-140`) | `Asm` holds bytes, labels, `a-rel` and `a-align` (`lib/lowering/mach/asm-reloc.chiral:25-32`); `a-rel` writes `target - (site + sz)` (`mat-chunks`, `:126`, `:138`). The image base, `load-base + code-off + entry-stub-len`, is known in `compile-emit` alone (`:138-151`), and `E266` moves `entry-stub-len` | constrains: `Asm` gains `(a-abs (base I64) (l Str))`, 8 bytes, materialized as `base + offset(l)` little-endian, the one target's word as `apply-enc` already holds its encodings (`:13-18`, `:105`). The base rides a data-section record `(data DSec () (dsec (base I64) (ents (List DEnt))))` that replaces the `(List Bytes)` argument of `emit-with`, `emit-with-peep`, `emit-with-param` and of `emit`, `emit-truthful`, `emit-param` (`lib/lowering/x64/emit.chiral:8-15`); `compile-emit` passes `(dsec (+ (+ load-base code-off) entry-stub-len) ents)`. `prog/zero-subject.chiral:99` and `prog/e273-i64str-subject.chiral:52` pass `(dsec 0 nil)`; `tools/bench/crypto-kernel.sh:274`'s needle text is unchanged |
| the conformers | "each Mach conformer its emit" | `Mach` is one positional record (`lib/lowering/mach/mach.chiral:31`), `lea` and `dat` at `:51-52`; the listing instance's `lea` emits `(a-rel 0 e-noenc label)` and a line, its `dat` a line (`lib/lowering/listing/mach.chiral:92-95`) | constrains: `kdat (-> I64 (List DWord) (List Asm))` last, every accessor pattern given the name; x64's writes `a-bytes (b8 v)` per `dw-imm` and `(a-abs base l)` per `dw-lab`; the listing's prints `kcell` and its words, with `(a-rel 0 e-noenc l)` per label so a missing label fails assembly as `lea`'s does |
| the peephole | none | `x64-peep` rewrites the `Asm` list before assembly (`x64/mach.chiral:1341`) | constrains: step 0 reads its patterns; one that matches across an `a-abs` is a stop |
| linearity | "an `i-con` of a non-linear data type" | the erase env is `(List DData)` with no linear flag (`lib/lowering/tal/ssa.chiral:51-52`); `E83` adds `(lin I64)`, its reclaimed set, narrower than the registry (its SPEC `:74-75`) | constrains: the linear set comes from `BFacts`'s `lin` (`sig-ldatas`), handed to `erase-fn` with the switch as `(kx (on Bool) (lin (List Str)))`; `erase-fn`'s one `lib/` caller is `filter-erasable` (`compile-back.chiral:191`), plus `E264`'s and `E296`'s re-erasure. `E83`'s flag stays its own |
| the facts carrier | shared with `E296` | `E296`'s SPEC §2 defines `BFacts` in `lib/lowering/lowspec.chiral` and `back-facts` in `compile-front.chiral`, handed by `ca-round` (`lib/lowering/compile-all.chiral:34-39`) | constrains: built here when `E296` has not; `lower-pool`, `lower-defs` and `back-program-x` take it and `back-program` passes `bfacts-none`, under which nothing is linear and so the switch stays off at that entry |
| the switch | graded alone (design §6) | `Pass` gains a constructor per pass (`E280` SPEC `:134-140`) | constrains: `(p-kcell)` at the next free tag; `lower-pool` builds `kx` from `(pass-on? ps (p-kcell))` |
| below `heapbase` | "a data-section cell sits below `heapbase`" (design `:298-300`) | the image is one `PT_LOAD` at `load-base` (`lib/lowering/x64/elf.chiral:28`); the arena is the stub's reservation, its base stored at `heapbase` (`compile-emit.chiral:50-51`, `x64/mach.chiral:589`); `E83`'s V2 frees a data-section literal to exit 3 (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:352`) | agrees: a constant cell is a data entry, in the image beside the literals, before `heapptr`'s word |
| outside every region | `E82`'s reset zeroes its own arena span and its copy leaves an outside pointer in place (`docs/arcs/parts/memory-discipline-M2.md:184-185`) | `E82` is unbuilt | agrees, by placement; row KR reads it once `E82` is built |
| the phase number | numbered at SPEC | `run_phase` lines end at 100 (`tools/test/run-tests.sh:424`); 97 to 100 named by `E294`, `E295`, `E278`, `E241`; 101 by `E296`'s SPEC; a grep for 102 over `docs/`, `records/`, `tools/`, `prog/` and `.planning/` returns nothing | constrains: Phase 102, re-checked at step 0 |

### Every image

A program with no constant cell emits no `de-cell`, so its bytes do not move; the element
moves exactly the images whose code builds one. The prelude closure alone references no
nullary cell constructor and builds no closed value. Source census at `7c42eec5`:

| pin | subject | closed values; nullary cell references | prediction |
|---|---|---|---|
| Phase 58's N61, `tools/test/samples/e39/corpus.tsv` (`tools/test/effect-row.sh:23-25`) | 16 compiling roots | `holds` 270 and 541; `prose-lint` 421 and 1,330; the other 14 none | the rows of `holds` and `prose-lint` move, and any root whose closure pass builds a capture-free closure (a nullary constructor of the closure sum), which the source census does not see |
| Phase 61's `Q`, `prog/gate-region-buffer.chiral:309`, want at `:331` | `tools/test/samples/e259/q_no_buffer.prog`, 12 defs | none | unmoved |
| Phase 25's R6, `tools/test/apply-word.sh:147`, `:206-216` | `tools/test/samples/e185_apply_word.prog`, 16 defs | 1 closed value; `nil` once in `fn` | moves |

Step 3 handles each as `E265` does (its SPEC `:119`): `effect-row.sh --record` re-records
`corpus.tsv` in the commit that moves it, only `elf-sha256` moved and the moved rows named;
`Q` read green and re-pinned from the candidate only if it moved; Phase 25 expected red at R6
alone, R1 to R5 ok, and step 4 moves `E185_BASE_REV`'s default (`apply-word.sh:147`, header
`:38-46`) to step 3's commit with a note in the header's form.

- **Constraints carried into §3:** `kc-collect` and the threaded map; `KCell` and `n-kref`;
  the table at `emit-elf-m`; `ti-lit` at `nlits + k`; `DEnt`, `DWord`, `DSec`, `a-abs`,
  `kdat`; the `kx` record; the carrier; `(p-kcell)`; Phase 102.
- **Refusals:** none.

### Prior art

`records/findings.md` FD-184 (`:5737`): GHC replaces every nullary constructor by one
precomputed static closure (`GHCDATACON:217-220`, `:310`); MLton's globals are in scope
everywhere (`MLTONCSE:169`); OCaml represents a constant constructor as an immediate
(`OCAMLREPR:27-29`), the form the design leaves to `X1`. The absolute word in a static
initializer is what an ELF static link resolves as `R_X86_64_64`; no `FD` row pins that, and
it is owed to one. This tree's own precedent is the interned literal
(`compile-back.chiral:130-131`).

## 3. Change plan (ordered, commit-sized)

### Step 0: re-checks, no commit

- `docs/elements/ledger.md` reads `built` for `E298`, `E274`, `E280`, `E294`,
  `E265`, `E266` and `N23`'s element; their forms in the files: `Pass` and `pass-on?`;
  `erase-instr`'s `i-con` arm reading `dn`; `data-class` and `tp-collect`; `E266`'s
  `emit-core` signatures and `entry-stub-len`. Any absent stops the run.
- `E296`'s state: built, `BFacts` is read; unbuilt, step 1 builds it.
- `E82` and `E83` read: row KR is in scope when `E82` is built, rows KF and KB's raw half
  when `E83` is built; `E83`'s and `E84`'s `Mach` fields re-counted, `kdat` placed last.
- `x64-peep`'s patterns read against `a-abs`; one matching across it stops the run.
- Phase 102 free, as `E296`'s step 0 checks 101.
- Every line cited in §2 re-read; a moved line re-pinned in the commit.
- The gate-check baseline saved; R6, N61 and `Q` green into it.
- With the promoted binary, through `bin/chirality` or `tools/contain/contain.sh -m 1024
  -t 900`, one at a time: `konst`, `khoist`, `kglob` and a `nil` loop at N = 1 and 3, their
  `heap-allocated` deltas recorded; `prog/compiler.prog`'s blob saved and checked
  non-empty; the self-compile's wall time, best of five; `prog/e265-self-heap.prog`'s figure
  over the blob.

### Step 1: the cell, its table and its emit, switched off

- **Target:** `lib/typing/erased-nf.chiral`; `lib/lowering/tal/erase.chiral`;
  `lib/lowering/tal/reify.chiral`; `lib/lowering/compile-emit.chiral`;
  `lib/lowering/compile-back.chiral`; `lib/lowering/compile-all.chiral`;
  `lib/lowering/passes.chiral`; `lib/lowering/mach/asm-reloc.chiral`;
  `lib/lowering/mach/mach.chiral`; `lib/lowering/mach/emit-core.chiral`;
  `lib/lowering/x64/mach.chiral`; `lib/lowering/listing/mach.chiral`;
  `lib/lowering/x64/emit.chiral`; `prog/zero-subject.chiral`;
  `prog/e273-i64str-subject.chiral`; and, when `E296` has not built it, `lowspec.chiral` and
  `compile-front.chiral`.
- **Change:**
  - `erased-nf.chiral`: `KCell` and `n-kref`; `kc-eq` structural equality.
  - `erase.chiral`: `KX`; `kc-collect`; the map threaded through the seven walkers;
    `erase-fn (-> KX (List DData) TFn XF)`; the `i-con` arm answers `n-kref dst c` when `kx`
    is on and the map holds `kc-cell` for `dst`, and today's form otherwise.
  - `compile-back.chiral`: `lower-pool` builds `kx` and passes it to `filter-erasable` and
    `erase-fn`; the re-erasure sites pass the same `kx`.
  - `reify.chiral`: the table argument; `n-kref` to `ti-lit dst (nlits + k)`, `k` found by
    `kc-eq` in the table `kc-table` built from the same `NFn`s.
  - `compile-emit.chiral`: `kc-table`; `ents` as the literals as `de-lit` then each cell as
    `de-cell`, whose words are `dw-imm v` for `kc-int`, `dw-lab (lit-label i)` for `kc-lit`
    and `dw-lab (lit-label (nlits + k))` for `kc-cell`; `emit` takes `(dsec base ents)`.
  - `asm-reloc.chiral`: `a-abs`, `asm-size` 8, `mat-chunks`'s arm.
  - `mach.chiral`: `kdat` and its accessor; `emit-core.chiral`: `emit-data` over `DEnt`,
    the three `emit-with` forms over `DSec`; the two instances' `kdat`.
  - `x64/emit.chiral` and the two subjects: `DSec` in place of the literal list.
  - `passes.chiral`: `(p-kcell)` at the next tag; `shipping-passes` unchanged.
- **Size:** about 420 lines over 15 files: `erase` 110, `compile-emit` 60, `reify` 25,
  `erased-nf` 25, `emit-core` 35, `asm-reloc` 10, `mach` 6, the two instances 30,
  `compile-back` 20, `x64/emit` 6, the subjects 2, `passes` 4, the carrier 35 when built
  here.
- **Check:** the build rule; the switch is off, so no `de-cell` exists and the first
  agreement is `C1 == C2`; the suite at baseline.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 2: Phase 102, the probe and the grade

- **Target:** new `tools/test/const-cell.sh`; new `prog/gate-const-cell.chiral`; new
  `prog/e297-kc-probe.prog`; new `tools/test/samples/e297/`; `tools/test/run-tests.sh`.
- **Change:**
  - `prog/e297-kc-probe.prog`: reads a source blob, an entry and a pass set; answers per
    named function its `n-kref` and `n-cona` counts, the table's size and each cell's
    words, and each cell label's offset beside `heapptr`'s from the in-process emit; on a
    second mode writes the ELF, in `prog/zero-subject.chiral`'s form.
  - The judge in `prog/gate-region-buffer.chiral`'s form: the promoted compiler for the
    switch-off figures, the probe with `(p-kcell)` for the switch-on figures, one probe per
    mutant over a scratch `lib/`, each red set predicted and compared.
  - `run_phase 102 "constant cells in the data section (E297)" const-cell.sh`, and the
    registration witness's entry.
  - `E280`'s grade of `(p-kcell)` alone, recorded in the commit.
- **Size:** judge about 220 lines, probe 70, front end 80, samples about 12 files.
- **Check:** Phase 102 green with every mutant's red set at its prediction; the suite at
  baseline plus Phase 102.

### Step 3: ship

- **Target:** `lib/lowering/passes.chiral`; `tools/test/samples/e39/corpus.tsv`;
  `prog/gate-region-buffer.chiral` only if `Q` moved.
- **Change:** `(p-kcell)` joins `shipping-passes`; `corpus.tsv` re-recorded; `Q` read.
- **Check:** the build rule at `C2 == C3`, since the compiler's own functions hold 394 closed
  values and 1,303 nullary cell references (design Probe 1). Phase 102 green through the
  promoted binary; Phase 58 green against the re-recorded record, only `elf-sha256` moved;
  Phase 61 green; Phase 25 red at R6 alone; `prog/e265-self-heap.prog`'s figure beside step
  0's; the self-compile's wall time beside step 0's.

### Step 4: records

- **Target:** `tools/test/apply-word.sh` (`E185_BASE_REV`'s default to step 3's commit and
  the header note); `docs/elements/ledger.md` (`E297` to `built`, Phase 102 named);
  `docs/definitions/status-ledger.md`.
- **Check:** Phase 25 green at the new default; ledger-lint at baseline.

## 4. Conformance gate

- **Named phase:** Phase 102, `tools/test/const-cell.sh`, judged by
  `prog/gate-const-cell.chiral`.
- **Baseline:** Phase 102 absent; `konst` 80 B and 168 instructions per iteration, `khoist`
  0 B and 120 (design Probe 2), re-read at step 0.

| row | subject (`tools/test/samples/e297/`) | want |
|---|---|---|
| KO | `konst` at N = 1 and 3 | 0 B per iteration; the sum printed as switch-off prints it; one table entry per distinct cell |
| KN | a loop adding `(len nil)` each iteration | 0 B per iteration |
| KS | one closed value in two functions | one table entry, two `n-kref` |
| KD | `(data A () (x) (k (v I64)))` and `(data B () (k (v I64)))`; `(k 5)` at `A`, then at `B`, each cased in one function | each case takes its own type's `k` arm; two table entries, tags 1 and 0 |
| KL | `(data Sp () (sp (1 v I64)))` and `(data Lt () (lt-a) (lt-b (1 v I64)))`; `(get (sp 20))` and a case on `lt-a` | exit 40 and the `lt-a` arm; both `n-cona`, no `n-kref` |
| KB | KO's image | every cell label after the last code label and before `heapptr`; with `E83` built, a hand-TAL `ti-free` of a cell's address exits 3 with no head or slot changed (`E83`'s V2 form, its Phase 87 subject generator) |
| KR | with `E82` built: a scope at `(List I64)` returning `(cons 1 (cons 2 nil))`, then that list summed after the scope, then a second scope referencing it and the sum again | 3 each time; the first block's own allocation 0 B |
| KF | with `E83` built: KL's `Sp` built and consumed 1,000 times | exit 40, cursor flat |

| mutant | edit | red rows |
|---|---|---|
| MO | `(p-kcell)` left out of the probe's set | KO, KN, KS, KR |
| ML | `kc-collect`'s linear test answers false | KL (listing); with `E83` built, KF exits 3, `E83`'s bound refusing the free below `heapbase` |
| MD | the key without `dn` and the tag read from the first entry with the same constructor name | KD |
| MA | `a-abs` materialized without its base | KO and KR (each reads a nested field through a code-relative word and ends by signal) |
| MF | the cells emitted after `mach-fin` | KB |

- **Expected:** Phase 102 green, every row at its want, each mutant red exactly on its
  rows; `C2 == C3` in step 3.
- **Done when:** Phase 102 prints one green line on the promoted binary with `(p-kcell)` in
  `shipping-passes`, every mutant red on its predicted rows, and the compiler at
  `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:** `LE29`'s closed defs, which consume this cell for constructor-only
  bodies (`lowering-and-emit/LE29`, whose cell owes a revisit naming this element, design
  question 7); the dead operand instructions a reference leaves (`E17`'s `dead`); a
  nullary constructor as an immediate (`emitted-speed/X1`).
- **Discharges:** `memory-discipline/M3`'s owed static nullary cell
  (`docs/arcs/parts/memory-discipline-M3.md:262-269`).
- **Open:** design §6 lists `N23` before either element builds; this element makes no typed
  rewrite for `N23`'s pair, so the stop in step 0 is held as written and reported.
- **Follow-on:** `E296`; `E280`; `E82`; `E83`; `E298`.
- **Related:** [[arcs/emitted-speed-arc]], [[arcs/memory-discipline-arc]],
  [[arcs/lowering-and-emit-arc]], `records/findings.md` FD-184.
