---
element: E297
slug: constant-cells-constructor-value-built
title: "**Constant cells: a constructor value built of literals, and a nullary constructor of a cell type, is one cell in the image**"
design: arcs/parts/emitted-speed-X16.md
status: audited
updated: 2026-11-18
---

# E297 SPEC: **Constant cells: a constructor value built of literals, and a nullary constructor of a cell type, is one cell in the image**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X16.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read on the working tree at `7c42eec5`. The design's `census.py` and `nullary.py` ran
over the import closures of every compiling `corpus.tsv` root, Phase 61's `Q` subject and
Phase 25's fixture (§2, every image), with scripts and blobs in this session's scratchpad
`spec2/`. No compiler build, suite or census over the compiler ran.

**Order.** Of the elements this one builds on, `E265` alone is built (`c3c88e3b`) and the rest are unbuilt at `cc876518`; step 0 re-reads each
built file before any edit. `memory-discipline/M16`, minted as `E298` (`docs/elements/ledger.md:551`, its SPEC
audited 2026-11-09), closes PRB-195, and both elements wait on it (`docs/arcs/parts/emitted-speed-X16.md:402-403`,
`docs/arcs/parts/memory-discipline-M16.md:317`). The design's order puts this element after
`E294`, whose constructor resolution gives the tag, after `E265`, whose classifier says
which types are cells, and after `E266`, which edits `emit-core.chiral` and both conformers
(`docs/arcs/parts/emitted-speed-X16.md:393-397`). `E274` and `E280` are the design's
preconditions for either element (`:402-404`). The design lists `enforcement/N23` there
too (`:404`), and this SPEC refuses it for this element (§2, the value-check row).
**Step 0 stops unless `E298`, `E274`, `E280`, `E294`, `E265` and `E266` are all built.** `E296` goes in either order; whichever lands first builds the facts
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
| the erase arm, `lib/lowering/tal/erase.chiral:311-320` | "an `i-con` ... whose operands are literals or constant cells ... becomes a reference" | `erase-instr` sees one instruction and `env` alone (`:294-326`). `erase-block` erases the terminator first and folds the run right to left onto it (`:409-413`, `:364-369`), so no forward fact reaches an arm | constrains: a forward collector `kc-collect` over the TFn's block, run in `erase-fn-code` (`:502-506`) before the walk, on the block `erase-fn` hands it after `E265`'s renaming (`:509-519`), answers a map register to `KCell` (SSA defines each register once, so one map serves the whole function, as `E265`'s `tp-collect` does, `:475-482`); the map is threaded as one argument through `erase-instr`, `erase-instr-onto`, `erase-instrs`, `erase-term`, `erase-branches`, `erase-dflt` and `erase-block`, and handed down by `erase-fn` and `erase-prog` (`:521-528`) |
| what a constant is | literals or constant cells | `i-const` at `tt-i64` erases to an immediate and at `tt-str` or `tt-bytes` to a literal reference (`:298-303`); an `i-const` at `tt-word` is an erased parameter's placeholder (`lib/lowering/upper/lower.chiral:455-456`); `E265`'s `data-class` answers `dc-carrier`, `dc-enum`, `dc-transparent` or `dc-cell` (`:93-98`), and a transparent `i-con` is renamed to its field (`rmap-block` over `tp-resolve`'s pairs, `:519`) and erases to no instruction (`:352-358`) | constrains: `kc-collect` maps `i-const` at `tt-i64` to `kc-int`, at `tt-str` or `tt-bytes` to `kc-lit`; an `i-con` of a `dc-enum` type to `kc-int` of its tag; an `i-con` of a `dc-cell` type outside `lin` whose every source is mapped, or which is nullary, to `kc-cell`. A `tt-word` constant and a branch `dst` are never mapped. It runs after `E265`'s renaming, so a transparent wrapper's register reads its field's entry; the transparent `i-con` the renamed block keeps, its `dst` made its source (`lib/lowering/upper/optimize.chiral:212`), adds no entry |
| the tag | read through the instruction's own type (`E294` lands first) | after `E294` the arm finds the data by `dn` and the tag by `dctor-index` inside it (its SPEC `:196-198`) | agrees: the cell's tag is that index; the key carries `dn` |
| the reference form | "the erased TAL gains one reference form" | `NInstr` (`lib/typing/erased-nf.chiral:28-41`) is consumed by `reify-instr` alone, 1:1 (`lib/lowering/tal/reify.chiral:24-38`) | constrains: `(n-kref (dst I64) (cell KCell))` in `NInstr`, with `(data KCell () (kc-int (v I64)) (kc-lit (i I64)) (kc-cell (dn Str) (tag I64) (ws (List KCell))))` beside it, one recursive type in the form `ir.chiral`'s comment states for `TCode` |
| the table | "deduplicated program-wide as `program-lits` is", "beside the literal table" | `program-lits` is computed from `NDef`s before lowering (`lib/lowering/compile-back.chiral:130-131`), and a constant is known only after lowering and erasure; `E264` and `E296` re-erase after the prune. `emit-elf-m` receives the final `NFn`s and `lits` together (`lib/lowering/compile-emit.chiral:438-439`) | constrains: `kc-table : (List NFn) -> (List KCell)` in `compile-emit.chiral` walks every `NCode` (`erased-nf.chiral:45-51`, `E263`'s `n-retn` at `:48` holding no instruction), collects each `kc-cell` and its nested cells, deduplicated by structural equality in first-seen order. Cell `k` is data entry `nlits + k` |
| the code-side reference | `ti-` form and its emit on both conformers | `ti-lit` is `dst := pointer to literal cell #lit` (`lib/lowering/tal/ir.chiral:28`), emitted as `(mach-lea m) dst (lit-label lit)` (`lib/lowering/mach/emit-core.chiral:175`), and `cenv-step` and `res-def-kill` already handle it (`:55`, `:129`) | constrains: `reify` maps `n-kref` to `ti-lit dst (nlits + k)`, so a constant cell is a data entry referenced as a literal is and `TInstr` gains no arm; `reify-instr`, `reify-code`, `reify-fn` and `reify-all` take `(pair nlits table)` |
| the data section | cells "laid out `[tag][fields]` at an absolute address beside the literal table" | `emit-data` lays out `(List Bytes)` through `mach-dat` (`emit-core.chiral:581-587`), x64's `x-dat` writing `[len][payload]` (`lib/lowering/x64/mach.chiral:772`), and the three `emit-with` forms place it after the code and before `mach-fin` (`emit-core.chiral:591-609`), whose words begin at `heapptr` (`x64/mach.chiral:592`) | constrains: a data entry is a sum, `(data DEnt () (de-lit (b Bytes)) (de-cell (ws (List DWord))))`, with `(data DWord () (dw-imm (v I64)) (dw-lab (l Str)))`; `emit-data` labels each entry `lit-label i` and hands a `de-cell` to a new `Mach` field `kdat` |
| an absolute word | "an absolute address at link time" (`compile-emit.chiral:139-140`) | `Asm` holds bytes, labels, `a-rel` and `a-align` (`lib/lowering/mach/asm-reloc.chiral:25-32`); `a-rel` writes `target - (site + sz)` (`mat-chunks`, `:126`, `:138`). The image base, `load-base + code-off + entry-stub-len`, is known in `compile-emit` alone (`:138-151`), and `E266` moves `entry-stub-len` | constrains: `Asm` gains `(a-abs (base I64) (l Str))`, 8 bytes, materialized as `base + offset(l)` little-endian, the one target's word as `apply-enc` already holds its encodings (`:13-18`, `:105`). The base rides a data-section record `(data DSec () (dsec (base I64) (ents (List DEnt))))` that replaces the `(List Bytes)` argument of `emit-with`, `emit-with-peep`, `emit-with-param` and of `emit`, `emit-truthful`, `emit-param` (`lib/lowering/x64/emit.chiral:8-15`); `compile-emit` passes `(dsec (+ (+ load-base code-off) entry-stub-len) ents)`. `prog/zero-subject.chiral:99` and `prog/e273-i64str-subject.chiral:52` pass `(dsec 0 nil)`; `tools/bench/crypto-kernel.sh:274`'s needle text is unchanged while `lib/lowering/x64/emit.chiral:12` keeps its parameter named `lits` |
| the conformers | "each Mach conformer its emit" | `Mach` is one positional record (`lib/lowering/mach/mach.chiral:31`), `lea` and `dat` at `:51-52`; the listing instance's `lea` emits `(a-rel 0 e-noenc label)` and a line, its `dat` a line (`lib/lowering/listing/mach.chiral:99-102`) | constrains: `kdat (-> I64 (List DWord) (List Asm))` last, every accessor pattern given the name; x64's writes `a-bytes (b8 v)` per `dw-imm` and `(a-abs base l)` per `dw-lab`; the listing's prints `kcell` and its words, with `(a-rel 0 e-noenc l)` per label so a missing label fails assembly as `lea`'s does |
| the peephole | none | `x64-peep` rewrites the `Asm` list before assembly (`x64/mach.chiral:1348`) | constrains: step 0 reads its patterns; one that matches across an `a-abs` is a stop |
| linearity | "an `i-con` of a non-linear data type" | the erase env is `(List DData)` with no linear flag (`lib/lowering/tal/ssa.chiral:52-53`); `E83` adds `(lin I64)`, its reclaimed set, narrower than the registry (its SPEC `:74-75`) | constrains: the linear set comes from `BFacts`'s `lin` (`sig-ldatas`), handed to `erase-fn` with the switch as `(kx (on Bool) (lin (List Str)))`; `erase-fn`'s one `lib/` caller is `filter-erasable` (`compile-back.chiral:191`), plus `E264`'s and `E296`'s re-erasure. `E83`'s flag stays its own. `E260`'s linear closure is a kernel mark alone, compared nowhere below closure conversion (`closconv.chiral`'s `core-eq`), and its linear capture is a field no map entry reaches, so no closure over a linear value becomes a cell |
| the facts carrier | shared with `E296` | `E296`'s SPEC §2 defines `BFacts` in `lib/lowering/lowspec.chiral` and `back-facts` in `compile-front.chiral`, handed by `ca-round` (`lib/lowering/compile-all.chiral:34-39`) | constrains: built here when `E296` has not; `lower-pool`, `lower-defs` and `back-program-x` take it and `back-program` passes `bfacts-none`, under which nothing is linear and so the switch stays off at that entry |
| the switch | graded alone (design §6) | `Pass` gains a constructor per pass (`E280` SPEC `:134-140`) | constrains: `(p-kcell)` at the next free tag; `lower-pool` builds `kx` from `(pass-on? ps (p-kcell))` |
| below `heapbase` | "a data-section cell sits below `heapbase`" (design `:298-300`) | the image is one `PT_LOAD` at `load-base` (`lib/lowering/x64/elf.chiral:28`); the arena is the stub's reservation, its base stored at `heapbase` (`compile-emit.chiral:50-51`, `x64/mach.chiral:596`); `E83`'s V2 frees a data-section literal to exit 3 (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:352`) | agrees: a constant cell is a data entry, in the image beside the literals, before `heapptr`'s word |
| outside every region | `E82`'s reset zeroes its own arena span and its copy leaves an outside pointer in place (`docs/arcs/parts/memory-discipline-M2.md:184-185`) | `E82` is unbuilt | agrees, by placement; row KR reads it once `E82` is built |
| the value check | `N23` built before either element (design `:404`) | `N23`'s row quantifies over rewrites "in `opt-tfns` or on the typed pool" (`docs/arcs/enforcement-arc.md:577`), and its check runs `tal-eval` over a TFn and its arguments (`lib/lowering/tal/eval.chiral:130`). This element's rewrite is the `i-con` arm of `erase-instr` (`lib/lowering/tal/erase.chiral:311-320`), whose output is an `NInstr` that `tal-eval` does not read | refused for this element: `N23` as rowed never sees this rewrite, so a stop on it guards nothing here. The value check is the gate's own: KO's sum against switch-off, KD's arms, KL's linear values left on the arena and MA's base. A per-rewrite check at erase would widen `N23`'s row, reported to it |
| the phase number | numbered at SPEC | `run_phase` lines at `HEAD` reach 122 (`tools/test/run-tests.sh:432`), 100 at `:426`; 97 and 98 named by the `E294` and `E295` SPECs, 99 by `E295`'s and `E299`'s (`E278` built at Phase 75), 101 by `E296`'s, 103 and 104 by `E262`'s, `E298`'s and `E299`'s; a grep for `Phase 102` over `docs/`, `records/`, `tools/`, `prog/`, `lib/` and `.planning/` finds this SPEC alone | constrains: Phase 102, re-checked at step 0 |

### Every image

A program with no constant cell emits no `de-cell`, so its bytes do not move; the element
moves exactly the images whose code builds one. The prelude closure alone references no
nullary cell constructor and builds no closed value. Source census at `7c42eec5`:

| pin | subject | closed values; nullary cell references | prediction |
|---|---|---|---|
| Phase 58's N61, `tools/test/samples/e39/corpus.tsv` (`tools/test/effect-row.sh:23-25`) | 16 compiling roots | `holds` 270 and 541; `prose-lint` 421 and 1,330; the other 14 none (at `7c42eec5`; both closures grew by `cc876518`, §7) | the rows of `holds` and `prose-lint` move, and any root whose closure pass builds a capture-free closure (a nullary constructor of the closure sum), which the source census does not see |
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
- **Refusals:** one, `N23`'s stop, by the value-check row.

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
  `E265` and `E266`; their forms in the files: `Pass` and `pass-on?`;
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
  `prog/e273-i64str-subject.chiral`; `prog/e265-transparent.prog`, `prog/e263-n-ary-return.prog` and `prog/e259-region-buffer.prog`; and, when `E296` has not built it, `lowspec.chiral` and
  `compile-front.chiral`.
- **Change:**
  - `erased-nf.chiral`: `KCell` and `n-kref`; `kc-eq` structural equality.
  - `erase.chiral`: `KX`; `kc-collect`; the map threaded through the seven walkers;
    `erase-fn (-> KX (List DData) TFn XF)`, with `erase-fn-code` and `erase-prog` taking `kx`; the `i-con` arm answers `n-kref dst c` when `kx`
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
  - The three probes, each run by a phase and each with the switch off: `prog/e265-transparent.prog:74`
    (Phase 90) and `prog/e263-n-ary-return.prog:134`, `:136` (Phase 65) pass `erase-fn` `(kx false nil)`;
    `prog/e259-region-buffer.prog:114` (Phase 61) passes `reify-fn` `(pair 0 nil)`, since no `n-kref` reaches it.
  - `passes.chiral`: `(p-kcell)` at the next tag; `shipping-passes` unchanged.
- **Size:** about 425 lines over 18 files: `erase` 110, `compile-emit` 60, `reify` 25,
  `erased-nf` 25, `emit-core` 35, `asm-reloc` 10, `mach` 6, the two instances 30,
  `compile-back` 20, `x64/emit` 6, the subjects 2, the probes 4, `passes` 4, the carrier 35 when built
  here.
- **Check:** the build rule; the switch is off, so no `de-cell` exists and the first
  agreement is `C1 == C2`; the suite at baseline. A new `str-sub` or `bslice` call takes its verdict in
  `tools/bounds-census/` (`E314`), since Phase 116 reads the committed census, which a new call leaves as it was.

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
| KD | `(data A () (x) (k (v I64)))` and `(data B () (k (v I64)) (y))`; `(k 5)` at `A`, then at `B`, each cased in one function | each case takes its own type's `k` arm; two table entries, tags 1 and 0 |
| KL | `(data Sp () (sp (1 v I64) (w I64)))` and `(data Lt () (lt-a) (lt-b (1 v I64)))`; `(+ 20 (get (sp 20 0)))`, `get` answering the linear field, and a case on `lt-a` | exit 40 and the `lt-a` arm; both `n-cona`, no `n-kref` |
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
- **Reported:** design §6 lists `N23` before either element builds; this element's rewrite
  is at erase, outside `N23`'s row, and its stop is refused (§2, the value-check row). A
  widening of `N23` to erase is reported to `enforcement/N23`. A constant cell sits in the
  same writable image as the literals. `E298`'s SPEC, audited again 2026-11-09 after the
  `M16` revisit (MD-20), keeps a program integer off every kernel pointer seat by its
  default-deny reach row, answers `fcntl`'s F_GETOWN_EX at an interned literal's address
  with -22 and the literal intact (fc2), and refuses `mmap` with MAP_FIXED over the image at
  load (mm2) (`docs/elements/ledger.md:551`). Those rows reach a constant cell by its
  placement, and this element builds after `E298`.
- **Follow-on:** `E296`; `E280`; `E82`; `E83`; `E298`.
- **Related:** [[arcs/emitted-speed-arc]], [[arcs/memory-discipline-arc]],
  [[arcs/lowering-and-emit-arc]], `records/findings.md` FD-184.

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level, on the working tree at `d334e1e0`. **Verdict: PASS.**

**What holds.** Check 1: the cited lines were re-opened and carry what §2 says
(`erase.chiral:198-221`, `:249-254`, `lower.chiral:455-456`, `erased-nf.chiral:28-40`,
`reify.chiral:24-37`, `compile-back.chiral:130-131`, `compile-emit.chiral:138-151`,
`:376-379`, `emit-core.chiral:53`, `:121`, `:166`, `:551-579`, `x64/mach.chiral:585-589`,
`:765`, `:1341`, `asm-reloc.chiral:25-40`, `:126-138`, `x64/emit.chiral:8-15`). Check 2:
each row opened its target. Check 3: step 1 is one commit with the switch off at
`C1 == C2`, step 3 the shipping commit at `C2 == C3`. Check 4: every mutant names its red
rows; KR, KF and KB's raw half are predicted present only with `E82` or `E83` built.
Check 5: §5 names `E296`, `E280`, `E82`, `E83` and `E298`, minted.

**The questions put to this audit.**

1. *`N23`'s stop.* Dropped, with the refusal in §2. `N23`'s row covers `opt-tfns` and the
   typed pool, and its check evaluates TFns; this element's rewrite is erase's `i-con`
   arm, whose `NInstr` output that check never reads, so the stop guarded nothing.
2. *`a-abs` and `DSec`.* Complete. Every consumer of `Asm` was found: `asm-size` and
   `mat-chunks` are exhaustive and take the new arm, `place` reaches it through its default
   and `asm-size`, and `x64-peep` is read at step 0. The base, `load-base + code-off +
   entry-stub-len`, is the one `assemble-elf` adds to a code offset
   (`compile-emit.chiral:142-150`). The `emit` family's callers are the six definitions,
   `compile-emit.chiral:394` and the two subjects; `crypto-kernel.sh:274`'s needle holds
   while the parameter keeps the name `lits`, now stated.
3. *Phase 102.* No other file names it.

**FIXes made here.** §2: the value-check row and the refusal; the needle's parameter name.
Order and step 0: `N23` out of the stop list. §5: the refusal and the widening reported to
`N23`; `E298`'s open raw-address question, since a constant cell sits in the same writable
image its probe overwrites.

**FLAGs.** None for this element. Its step 0 stops until `E298` is built, and `E298`'s
SPEC is blocked on its §5 question.

**Prior art.** FD-184 pins GHC's static nullary closures and OCaml's immediate, as §2
states. The absolute word as `R_X86_64_64` stays owed to an `FD` row.

**Next step.** Implement, once step 0's preconditions read built.

## 7. Revisit against the promotions since 2026-11-08, 2026-11-18

`revisit` at `HEAD` `cc876518`, binary `9a34400c`, record ES-21
(`records/emitted-speed-arc.md`). **Verdict: AMEND.** The shape holds; two gate subjects,
three callers and the citations moved.

- **Trigger.** `git log --since=2026-11-08` over every file this SPEC cites, and the
  RELEASE lines of `.planning/DISPATCH-QUEUE.md` since the audit (`6a94a155`): `E265`
  (`c3c88e3b`, `03b22f6a`), `E277` (`b95fdeef`), `E263` (`4b05b72b`), `E278` with `E279`
  (`38f1263f`), `E261` (`ac52688e`), `E260` (`2409f649`) and `E322` (`6fd43edc`, binary
  `9a34400c`); unpromoted beside them `E314` (`7ca76a97`), `E315` a5 (`f623649b`) and `E329`
  (`1a61cabc`). `E272` (`da685004`) is inside `7c42eec5`. `E265` reaches the shape; `E263`
  and `E261` move lines and add callers; `E260`, `E322`, `E277`, `E278`, `E279` and `E329`
  touch no line this SPEC reads beyond `corpus.tsv`'s record.
- ⚑ **KL and KF.** §4 built `Sp` as `(sp (1 v I64))`, one constructor of one field, which
  `E265`'s `data-class` reads `dc-transparent` (`lib/lowering/tal/erase.chiral:93-98`); its
  constructor erases to no instruction (`:352-358`), so neither KL's linear cell nor KF's
  free loop ever met a cell, and ML's KF prediction could not fire. Measured on `9a34400c`
  under `tools/contain/contain.sh -m 1024 -t 900`: `(sp 20)` allocates 0 B, and 24 B at
  `(sp (1 v I64) (w I64))`. `Sp` takes the second field (2026-11-18).
- ⚑ **KD.** §4's `(data B () (k (v I64)))` is transparent by the same rule, so `(k 5)` at
  `B` is the word 5 and the key without `dn` (MD) never met a second cell of one name and
  one word list. Measured: 0 B, and 16 B with `(y)` beside `k`. `B` gains `(y)`, `k` keeping
  tag 0 (2026-11-18). FD-156 (`records/findings.md:5184`) pins the rule: GHC's `newtype`,
  OCaml's `[@@unboxed]` and MLton's transparent constructors give such a type no block, so
  no compiler there builds a static cell for one either.
- ⚑ **Callers.** §3 step 1 re-signs `erase-fn` and `reify-fn` and listed the `lib/` callers
  and the two emit subjects. `E265` added `prog/e265-transparent.prog:74` (Phase 90) and
  `E263` `prog/e263-n-ary-return.prog:134`, `:136` (Phase 65), each calling `erase-fn`;
  `prog/e259-region-buffer.prog:114` (Phase 61) calls `reify-fn` and was already there at
  `7c42eec5`. Step 1 passes each the switch off and an empty table. `E265` split `erase-fn`:
  the walk now starts in `erase-fn-code` (`:502-506`) on the renamed block, so `kc-collect`
  runs there, and `erase-prog` (`:521-528`), `erase-fn`'s caller in the file, takes `kx`.
- ⚑ **The transparent `i-con`.** The renamed block keeps a transparent `i-con` whose `dst`
  `rmap-instr` made its source (`lib/lowering/upper/optimize.chiral:212`); §2 now says it
  adds no map entry, so the source keeps its own.
- ⚑ **`E298`.** The Order paragraph read its SPEC "in draft" and §5 left its raw-address
  question open. `E298`'s SPEC was audited again 2026-11-09 (`553595a4`) after MD-20 closed
  `fcntl`'s commands and cut `mmap` and `mprotect`; §5 now cites the rows that reach a
  constant cell. §6's FLAG on `E298`'s §5 is answered; step 0 still stops on `E298` unbuilt.
- ⚑ **Phase 116.** `E314` commits a verdict for every `str-sub` and `bslice` call and its
  gate reads that census, so step 1's check now names a verdict for any new call.
- ⚑ **Re-pinned** (`E263` moved most lines, `E265` and `E261` the rest): erase arm
  `:211-215` to `:311-320`, `erase-instr` `:198-221` to `:294-326`, `i-const` `:202-207` to
  `:298-303`, `erase-block` and `erase-instrs` `:249-254`, `:284-289` to `:409-413`,
  `:364-369`; `erased-nf.chiral:28-40` to `:28-41`, `:44-51` to `:45-51`;
  `reify.chiral:24-37` to `:24-38`; `ir.chiral:26` to `:28`; `compile-emit.chiral:376-379`
  to `:438-439`; `emit-core.chiral:53`, `:121`, `:166`, `:551-558`, `:562-579` to `:55`,
  `:129`, `:175`, `:581-587`, `:591-609`; `x64/mach.chiral:585`, `:589`, `:765`, `:1341` to
  `:592`, `:596`, `:772`, `:1348`; `listing/mach.chiral:92-95` to `:99-102`;
  `ssa.chiral:51-52` to `:52-53`; `memory-discipline-M16.md:240` to `:317`;
  `run-tests.sh:424` to `:432` and `:426`. §6's `compile-emit.chiral:394` now reads `:457`.
  Lines `:118` and `:148-149`, which `E298`'s SPEC, `E310`'s SPEC and `LE44` cite, hold.
- **Held at `HEAD`:** `lower.chiral:455-456`; `compile-back.chiral:130-131`, `:191`;
  `compile-emit.chiral:50-51`, `:138-151`; `asm-reloc.chiral` whole (unchanged since
  `da685004`); `x64/emit.chiral:8-15`; `zero-subject.chiral:99`;
  `e273-i64str-subject.chiral:52`; `crypto-kernel.sh:274`; `mach.chiral:31`, `:51-52`, the
  field count unchanged by `E263`; `compile-all.chiral:34-39`; `elf.chiral:28`;
  `eval.chiral:130`; `enforcement-arc.md:577`; X16 `:216-220`, `:249-260`, `:294-305`,
  `:393-404`; M2 `:184-185`; M3 `:262-269`; the `E83`, `E294`, `E280` and `E265` SPEC lines
  cited (none changed since the audit); `effect-row.sh:23-25`; `gate-region-buffer.chiral:309`,
  `:331`; `apply-word.sh:38-46`, `:147`, `:206-216`; FD-184 `:5737`. `E296`'s SPEC still
  defines `BFacts` and `bfacts-none` (its §2 carrier row, step 1), and `E266`'s keeps its
  change of `entry-stub-len` to 231 with no `Mach` field added.
- **Blocking conditions.** Ledger at `cc876518`: `E265` built; `E298`, `E274`, `E280`,
  `E294` and `E266` `design`, so step 0 stops. `E296`, `E82` and `E83` `design`. `E296` and
  `E298`, the catalog row's ties, are both unbuilt and both in session `5ac3cc62`'s lane
  (the memopts track): `E298` after `E262` (`.planning/DISPATCH-QUEUE.md:1408`; PRB-177
  `:1535`), `E296` last of the build chain after `E321` (`:1669`, `:1693`), and this element
  after `E298` (`:1408`).
- **Phase 102.** Free: no `run_phase 102` at `HEAD` and no other file names it.
- **Census.** The design's `census.py` and `nullary.py` are no longer on disk. Each subject
  re-resolved under `lib:prog` at `HEAD` and at `7c42eec5`: Q, R6 and 11 corpus roots are
  byte-identical; `c09_seal_pure`, `c15_written` and `c22_written` now import their body from
  `tools/test/samples/e39/mods` (`E315` a5), with ELF unchanged and none of either count;
  `holds` and `prose-lint` moved, the builds since having edited their closures (`E260`'s
  checker in both; `E263`'s, `E265`'s and `E322`'s lowering in `prose-lint`). A
  re-implementation (scratchpad `e297/kcensus.py`) reproduces `holds`'s 541 nullary
  references and R6's one value and one `nil` at `7c42eec5`, and reads `prose-lint` 1,299
  against 1,330; its closed-value count does not reproduce the design's method (199 and 280
  outermost against 270 and 421). Over `7c42eec5` to `cc876518` it reads `holds` +4 closed
  values and +23 references, `prose-lint` +12 and +107. The prediction column holds.
- **Probes** on `9a34400c`, `heap-allocated` deltas at N = 1 and 3: `konst` 80 and 240 B,
  80 B per iteration; `khoist` 80 and 80 B, 0 per iteration; a `nil` loop 8 and 24 B, 8 per
  iteration. Instruction counts were not re-taken. No compiler build, mutant or gate ran.
- **Prior art.** FD-184 stands for the static cell and FD-156 for the transparent type;
  `records/findings.md` holds no row on `R_X86_64_64`, still owed.
