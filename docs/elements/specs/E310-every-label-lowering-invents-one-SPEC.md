---
element: E310
slug: every-label-lowering-invents-one
title: **Every label the lowering invents is one no source name can spell**
design: arcs/parts/lowering-and-emit-LE44.md
status: audited
updated: 2026-11-18
---

# E310 SPEC: **Every label the lowering invents is one no source name can spell**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE44.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a new module `lib/lowering/label.chiral`, importing `prelude/prelude`
  and `prelude/string` alone, builds every label the lowering invents as
  `#(<kind>:<fields>)`: `#(clo)`, `#(k:i:j)`, `#(p:i:j:t)`, `#(applyn:n)`, `#(probe:n:cn)`,
  `#(lift:i:g)`, `#(case:n:name)`, `#(spec:name)`, `#(entry:c)`, `#(lit:n)`, `#(b:n)`. The twelve invention
  sites call it (⚑ eleven before `E261` built the crossing entry `<c> entry` at `ac52688e`, §2, 2026-11-18), `disp?` tests the head `#(applyn:` through it, `cw-entry-of` the head `#(entry:`, and the five probe programs
  read the closure sum and its constructors through it. PRB-196's repros compile and run:
  `(def $applyn1 …)` beside `(use1 inc)` prints `v 42 101`, `(data $clo () (zz))` beside it
  prints `v 42 7`, a source `f$0` beside an `f` holding a non-tail case prints `v 6 101`, a
  source `g$0` beside a singleton `g` prints `v 2 101`. Phase 70's R7 (`$lit0`) and R8 (`$b0`)
  flip to accepted rows. A new Phase 112 holds the four repros as rows with one mutant per
  row, each restoring one old spelling. No image built from a blob outside `lib/lowering`
  changes a byte (§2, the image row).
- **Chosen shape:** Shape A, every invented label takes `#(...)` through one constructor
  module (design `:133-146`, the call at `:167-172`). The form is
  `docs/arcs/parts/checker-core-CK53.md:232`'s, on the reader's delimiter set.
- **Non-goals:** the fixed runtime labels (`heapptr` and its kin) and the hand TAL routine
  names (`nb-blen`, `wrap-put`), which `E272` refuses with the label named (design `:179`,
  row 3); capture field names `cap<n>`, scoped to their constructor (design `:63`
  in the census); removing `specialize`, dead since it has no caller (design row 4); the
  printer's marks, which are `E295`'s; a `Name` sum (Shape C).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| closure sum, `lib/lowering/upper/closconv.chiral:1440`, `:1475`; `lib/lowering/upper/closconv-driver.chiral:243`, `:249`, `:258` | five literal `"$clo"` | five literal `"$clo"`; the declaration is built as a `data-decl` term at `closconv-driver.chiral:258` and re-checked as a term | agrees |
| closure constructors, `closconv.chiral:1112` (`ctor-name`), `:1348-1350` (`gctor-name`) | two builders | `ctor-name i j` and `gctor-name i j t`, which answers `ctor-name i j` at `t = 0` (`:1349`); called from `closconv-driver.chiral:189`, `:218`, `:236` and `closconv.chiral:1437`, `:1440` | constrains: the two names stay as thin calls into the module, so every caller stays as written |
| apply stubs, `closconv.chiral:1351` (`u-apply-name`) | one builder | one builder; `tools/test/closure-dispatch.sh:138` (Phase 57's M3) holds a needle naming `(u-apply-name 1)` at a call site | constrains: `u-apply-name` keeps its name and its callers, and only its body moves |
| `disp?`, `lib/lowering/compile-back.chiral:367` | a prefix test on `$applyn` | `(str-starts-with "$applyn" nm)`; `str-starts-with` compares `(str-sub s 0 (str-len prefix))` (`lib/prelude/string.chiral:15-17`), and `str-sub` does not clamp (`E176`, `docs/elements/catalog.md:495`), so a name shorter than the head is read past its end today | constrains: the module's kind test checks the length first, so the longer head `#(applyn:` reads nothing past a short name |
| arm probes, `compile-back.chiral:388` (`probe-name`) | one builder | one builder, its caller at `:394`; the comment at `:387` states the spelling | agrees |
| lifted fields, `lib/lowering/upper/specialize-singleton.chiral:195` | one site | one `let` in `lift-lifted` | agrees |
| outlined cases, `lib/lowering/upper/lower.chiral:369`, `:371`, `:375` (⚑ `:363`, `:365`, `:369` before `E263` at `4b05b72b`, re-taken 2026-11-18) | one scheme | the same expression written three times | agrees; each becomes one call |
| specialized copies, `lib/lowering/upper/optimize.chiral:266` (⚑ `:262` before `E263`) | one site | one site inside `specialize-raw`, no caller | agrees |
| literals and joins, `lib/lowering/mach/emit-core.chiral:156-157` (`lit-label`), `:229` (`emit-branches`), `:367` (`mk-labels`), `:422` (`emit-fused-branches`) (⚑ `:147-148`, `:219`, `:357`, `:412` before `E263`) | four sites | four sites; `lit-label` keeps its name and callers (`:175`, `:587`, ⚑ `:166`, `:557` before `E263`), which `E297`'s cells also call (`docs/elements/specs/E297-constant-cells-constructor-value-built-SPEC.md:148-149`) | agrees |
| the module's place | x64-free, one module | callers sit in `upper/`, `mach/`, `tal/` (`crossing-wraps.chiral`, a leaf importing `prelude/prelude` alone, imported by `erase`, `sys-linkage` and `module/loader`) and the root; `lib/lowering/skip-diag.chiral` is a root module `compile-back` imports, and `emit-core` already imports outside `mach/` (`lowering/tal/ir`, `emit-core.chiral:13`). The module imports only `prelude/`, so no edge it adds closes a cycle. `prelude/string` enters `erase`'s closure through it; the one def elsewhere sharing a `prelude/string` name is `str-join` in `prog/scriba/render-str.chiral`, which no importer of `erase`, `sys-linkage`, `crossing-wraps` or `module/loader` reaches (grep, 2026-11-18). `prelude/string` imports `prelude/ord`, which enters with it. Of the 41 roots under `prog/` and `tools/test/samples/` whose blob holds `crossing-wraps`, `prog/e265-transparent.prog` alone held neither, and none of its 229 top-level names is one of theirs (each root resolved under `lib:prog:tools/test/census`, SPEC audit 2026-11-18). Three readers call the leaf prelude-only (`docs/arcs/parts/enforcement-N27.md:212`, `E262` SPEC `:59`, `E267` SPEC `:142`): after the join it imports `lowering/label`, which imports `prelude/` alone, so the erase image still sees it with no `tal-ir` edge, and `E267`'s reason, that the leaf names no `TalTy`, holds. No def in `lib` or `prog` is named `lbl-` plus any of the module's suffixes; `lbl-list` (`lib/lowering/listing/mach.chiral:39`, ⚑ `:32` before `E263`) is the one `lbl-` def | constrains: the key is `lowering/label`, every def prefixed `lbl-` |
| the image | "the ELF carries none" (design `:143`, `:112-113`) | measured: a probe with a closure use, an outlined case and two string literals, compiled by `bin/chirality-bin` under `tools/contain/contain.sh -m 1024 -t 60` on 2026-11-09, holds none of `$applyn`, `$clo`, `$k`, `$p`, `f$0`, `$lit`, `$b`, `use1`, `compile-main` in its 70,008 bytes. Re-measured 2026-11-18 at `6229a31f` by binary `9a34400c` under `contain.sh -m 1024 -t 900`: the six controls of the probe table each 70,008 bytes, no section headers, and none of those spellings, `#spec`, `$armprobe`, `heapptr`, `nb-sys` or ` entry` (the crossing entries' suffix) in any of them. Order is name-free by reading: the label table is a `Map Str I64` read by lookup alone (`lib/lowering/mach/asm-reloc.chiral:79`, `:86`); `dedup-str` keys literal text (`compile-back.chiral:124-129`); `Sig` is lists (`lib/typing/kernel.chiral:241-251`, ⚑ `:233-240` before `E260` and `E261`); `cross-entries` orders the entries by first call (`lib/lowering/compile-emit.chiral:258-260`); the one in-order map walk, `m-fold` (`lib/prelude/map.chiral:163`), is reached only through `prelude/alist`, which no module under `lowering`, `typing`, `module` or `surface` imports; the constructors' order is built before their names (`closconv-driver.chiral:236`) | constrains: the bytes of an image move only where its blob holds a moved file. Phase 61's `Q` (`prog/gate-region-buffer.chiral:309`, want at `:331`) compiles `tools/test/samples/e259/q_no_buffer.prog` and Phase 25's R6 compiles `tools/test/samples/e185_apply_word.prog` (`tools/test/apply-word.sh:131`, base `:147`); neither blob holds a moved site (each resolved under `lib:prog` and grepped, 2026-11-09), so neither moves and `E185_BASE_REV` stays. Of `tools/test/samples/e39/corpus.tsv`'s 38 roots one blob holds the moved sites: `prose-lint` (`prog/prose-lint.prog`, through `lowering/compile-all`), so its `blob-sha256` and `elf-sha256` move and no other row does. Re-taken 2026-11-18 under `effect-row.sh`'s roots `tools/test/samples/e39/mods:lib` (`effect-row.sh:94`, `E315`), with `crossing-wraps.chiral` among the moved files: `prose-lint` holds every moved file, `holds` holds `crossing-wraps` through `module/loader` and records `-` in both hash cells, and neither `q_no_buffer` nor `e185_apply_word` holds one. The compiler's own build reaches its first agreement at `C1 == C2` |
| the build rule's agreement | not stated | the compiler's source changes and its emission does not, so `C0` and `C1` emit the same bytes for any blob and `C2 = C1(blob) = C0(blob) = C1` | constrains: step 1 expects `C1 == C2`; `C1 != C2` falsifies the image row and stops the step |
| Phase 70's mutants, `prog/gate-duplicate-label.chiral:211`, `:213` | M1 and M3 drop R7 and R8 (design `:177`) | M1 (`tools/test/duplicate-label.sh:102`) makes the table replace on a second insert, so R1 to R8 compile today; after the flip R7 and R8 compile and print as they should, so M1's set loses them. M3 (`:104`) refuses every program on its second insert, so C1, a run row, is red under it today (`:213`), and R7 and R8 as run rows are red with it | constrains: M1's pin becomes `R1 R2 R3 R4 R5 R6 `; M3's pin stays `R1 R2 R3 R4 R5 R6 R7 R8 C1 `. This corrects design row 2 in its M3 half; the shape is untouched |
| R7 and R8 after the flip | flipped rows | a flipped row with no mutant that reddens it passes by looking at nothing (`docs/decisions/decision-scope.md`); none of M0 to M3 reddens R7 or R8 alone | constrains: Phase 70 gains M4 (`lbl-lit` back to `$lit<n>`, red set `R7 `) and M5 (`lbl-b` back to `$b<n>`, red set `R8 `) |
| the probes' printed tags, `prog/e256-closure-dispatch.prog:80`, `prog/e258-seal-probe.prog:61-62` | the readers move | each probe prints a tag (`==E256== $p`, `==E258== $k <n>`) that Phase 57 (`prog/gate-closure-dispatch.chiral:241`) and Phase 60 (`prog/gate-seal.chiral:184`) compare as text | constrains: the prefix tests at `e256:64` and `e258:46` move to the module and the printed tags stay, so neither judge moves |
| other needles on moved text | three gate scripts (design `:102`) | `tools/test/apply-word.sh:310` (Phase 25's M3) needles `(cons (nt-data "$clo" nil) (word-ptys` in `closconv-driver.chiral`; `tools/test/opt-census.sh:295-297` (M5) seds the outline expression in `lower.chiral`, and its R3 (`:217`) requires every callee to equal `<tfn>$0`. `opt-census.sh` is no `run_phase` in `tools/test/run-tests.sh`. No other needle under `tools/test/` matches a moved line (grep for each moved fragment, 2026-11-09; re-taken 2026-11-18 over `tools/test/*.sh`, `tools/test/samples/e314/mut/` and `prog/gate-*.chiral` with the entry fragments added: Phase 5's M6 and M7 (`tools/test/syscall-manifest.sh:285`, `:296`) needle the calls `(cw-entry c)` and `(cw-entry op)`, which keep their text, and the gates built since, Phases 64, 65, 116 and 122, needle no moved line) | constrains: both scripts move in step 1 |
| `lib/prelude/prelude.chiral:90`, `:138` | not named | two comments naming `$applyn1` as the arm a fix let lower; every corpus root and `q_no_buffer` import `prelude/prelude`, so any edit moves 38 `blob-sha256` cells | constrains: the two comments stay as written |
| a source constructor in the closure family's spelling | "unprobed" (design `:53`) | measured 2026-11-09: `(data T () ($k0_0 (x I64)))` beside `(use1 inc)` compiles and prints `v 42 7`, as does its renamed control; the same on 2026-11-18 by binary `9a34400c` | agrees: constructors are scoped to their type, and Phase 112 carries no row for `k` or `p` |
| the crossing entries, `lib/lowering/tal/crossing-wraps.chiral:83` (`cw-entry`), `:85-95` (`cw-entry-of`) | absent: the census (design `:50-67`) predates them | ⚑ built by `E261` at `ac52688e` after the census, 2026-11-18: a twelfth invented family, `(str-cat c " entry")`, one `TIFn` label per crossing the object calls (`compile-emit.chiral:208-213`), built at `sys-linkage.chiral:106` and `erase.chiral:344`, keyed by `h8-key` (`compile-emit.chiral:264`). `cw-entry-of` inverts it on every `ti-call` label of every compile, testing for the space with `str-find` before it allocates (`crossing-wraps.chiral:76-82`). No source name holds a space (`lib/surface/sexp.chiral:72-78`), so the family collides with none today; it spells its distinctness by a delimiter of its own, outside the module, the one rule `checker-core-CK53.md:232` gives every mark no source wrote. No gate want names an entry label | constrains: the family joins the module as `#(entry:c)`. `cw-entry` and `cw-entry-of` keep their names and their callers. The reader keeps an allocation-free first test through a literal head the module holds, `lbl-entry-open`, and confirms by rebuilding, as today. Phase 5 is the witness: if `cw-entry` and `cw-entry-of` disagree, no entry links and its profiled rows go red. Phase 112 carries no row for the family, since even its old spelling is one no source name holds |
| line citations into the lib files step 1 edits | "each file gaining `(import "lowering/label")`" | 314 files under `docs`, `records`, `lib`, `prog`, `tools` and `MAP.md` cite lines in the eight lib files (grep, 2026-11-18), among them `lib/memory/alloc.chiral:12` and `docs/banks/verification.md:447` on `specialize-singleton.chiral:78-84`, which `E316`'s SPEC names as owed here (`E316` SPEC `:254-257`); `alloc.chiral` sits in most corpus blobs, so mending its comment moves their `blob-sha256` cells. `E322` set the form at `closconv.chiral:25`: three imports share one line. `chirality_imports` reads every `(import …)` on a line (`bin/chirality-resolve.sh:115-117`) | constrains: in each lib file the import joins an existing import line, so no line of a lib file moves and both citations stay true. The five probes under `prog/` take theirs on a line of their own, which `E316`'s §2 counts (`E316` SPEC `:91`) |

- **Constraints carried into §3:** the module is `lowering/label` with an `lbl-` prefix;
  `ctor-name`, `gctor-name`, `u-apply-name`, `lit-label` and `probe-name` keep their names;
  the kind test checks length first; the probes' printed tags stay; Phase 70's M1 pin moves,
  M3's stays, and M4 and M5 join; `prelude.chiral` is untouched; step 1 expects `C1 == C2`; `cw-entry` and `cw-entry-of` keep their names, the reader's first test allocates nothing, and Phase 5 witnesses the pair; a lib file's import joins an existing import line.
- **Refusals:** none.

**Probes, 2026-11-09**, each compiled by `bin/chirality-bin` under
`tools/contain/contain.sh -m 1024 -t 60`, importing `prelude/prelude` and `ports/stdio`, with
`compile-main` printing `v` and the values and exiting 20. Each want is measured on a control
that renames the colliding source name (`f_0`, `g_0`, `applyn_1`, `clo_t`), which reads the
same program with nothing to collide. Re-run 2026-11-18 at `6229a31f` by binary `9a34400c` under `contain.sh -m 1024 -t 900`, one at a time: every row and control reads as tabled, each control ELF 70,008 bytes; P2's message now ends `| skip chain for compile-main: compile-main`, and P5's reads `… reference stays upper: inc | defunctionalization refused: inc: its arm does not lower: branch not a ctor`:

| row | the program | today | the control |
|---|---|---|---|
| P1 | `f` holding a non-tail case, a source `f$0`, `(f 0)` and `(f$0 1)` | exit 1, `duplicate label (an object def collides with the linked runtime): f$0` | exit 20, `v 6 101` |
| P2 | `(data Box () (mk (op (-> I64 I64))))`, an accessor `box-op`, `(def g Box (mk (lam (x) (+ x 1))))`, `run` applying `(box-op b)`, a source `g$0`, `(run g 1)` and `(g$0 1)` | exit 1, the same message naming `g$0` | exit 20, `v 2 101` |
| P4 | `inc`, `use1`, a source `$applyn1`, `(use1 inc)` and `($applyn1 1)` | exit 1, `… extern does not lower: partial application` | exit 20, `v 42 101` |
| P5 | `inc`, `use1`, `(data $clo () (zz))`, `zv` casing it to 7, `(use1 inc)` and `(zv zz)` | exit 1, `… defunctionalization refused …` | exit 20, `v 42 7` |
| R7, R8 | `tools/test/samples/e272/r7_lit0.prog`, `r8_b0.prog` | refused by Phase 70 | exit 20, `alloc 42` |

P2 in the design's form (a `case` on `g` inside `compile-main`) refuses at base for a cause of
its own (`lambda stays upper`), so the row projects through an accessor as the compiler's own
`Mach` does (`lib/lowering/mach/mach.chiral:107-108`). The design's P3 (`nb-blen`) stays
`E272`'s refusal and Phase 70's C2 already holds its class (`prog/gate-duplicate-label.chiral:179`),
so Phase 112 carries P1, P2, P4 and P5, the four the design's §6 names (`:217-221`).

**Prior art.** Unpinned. `records/findings.md` holds no row on generated names (grep for
`gensym`, `hygien`, `inaccessible`, `uninterned`, `.L local` and `macro scope`, 2026-11-09, no
match). The owed `FD` row stands as the design states it (`:198-202`): Lean 4's inaccessible
names, GHC's `$w` and `$s`, Scheme's `gensym`, the assembler's `.L` prefix. The build does not
wait on it; the form is the tree's own ruling. One precedent now stands pinned: GHC's worker is a fresh identifier made from a fresh unique, `mkWorkerId work_uniq` (`FD-203`, `records/findings.md:5986`, `GHCWORKWRAP:838`), so an invented name there is told apart by a unique the source never writes. This element tells its labels apart by a delimiter the source never writes (grep of `records/findings.md` for `worker`, `unique`, `gensym`, 2026-11-18). Lean 4, `gensym` and `.L` stay owed.

**Serial edits with siblings.** No build order with `E294`, `E295`, `E297` or `E300`, nor with `E262` and `E298` (both audited), which edit `crossing-wraps.chiral`: `E262` its import line and the table literal (`:22-67` at HEAD, its SPEC `:163-165`), which it folds to one line, and `E298` the `poll`, `mmap` and `mprotect` rows (`:32`, `:35-36`, its SPEC `:207`, `:210`), so `cw-entry` and `cw-entry-of` (`:83-95`) move up by what either cuts. Each
shares files with this one, and whichever lands second re-reads the lines it edits at its own
step 0 and re-records `corpus.tsv` from its own candidate:

| sibling | shared files | its lines | this SPEC's lines |
|---|---|---|---|
| `E294` (audited) | `compile-back.chiral`, `lower.chiral`, `optimize.chiral`, `prog/e185-apply-word.prog`, `prog/e188-apply-spine.prog`, `corpus.tsv`, `run-tests.sh` | its steps 1 and 2 (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md`, §3) | `:367`, `:388`; `:369-375`; `:266`; `e185:75`, `:121-123`; `e188:64`; the `prose-lint` row; one `run_phase` line |
| `E295` (audited) | `compile-back.chiral`, `closconv.chiral`, `closconv-driver.chiral`, `corpus.tsv`, `run-tests.sh` | `compile-back.chiral:393`, `:425`; `closconv.chiral:653`; `closconv-driver.chiral:192` (its §2) | `:367`, `:388`; `:1112`, `:1350-1351`, `:1440`, `:1475`; `:243`, `:249`, `:258` |
| `E297` (audited) | `emit-core.chiral`, `compile-back.chiral`, `apply-word.sh`, `corpus.tsv`, `run-tests.sh` | the cell emit beside `lit-label`; `apply-word.sh`'s `E185_BASE_REV` default (`:147`) | `lit-label`'s body (`:157`), `:229`, `:367`, `:422`; `apply-word.sh:310` |
| `E300` (audited) | `emit-core.chiral`, `run-tests.sh` | `emit-core.chiral:46-62`, `:113-129`, `:150-180`, `:448-523` | `:156-157`, beside `emit-instr` at `:159`; Phase 112's line at the block's end |
| `E316` (audited, blocks on this one) | `specialize-singleton.chiral`, `lowering/label.chiral`, `prog/e256-closure-dispatch.prog`, `prog/e186-capture-fields.prog`, `corpus.tsv`, `run-tests.sh` | `lbl-w` appended after `lbl-b`; `specialize-singleton.chiral:1-15`, `:148-158`, `:187-188`, `:206`, `:229-232`; `e256:76`, `e186:286`, one line lower after this element's import; Phase 117 (`E316` SPEC `:91`, `:115-116`) | the module, which ends at `lbl-b`; `:16`, joined, and `:195`; one import line in each probe, `e256:64`, `:78`, `e186:288`, `:291`. Strict: this element first |

`E295`'s `str-shown` passes `#`, `(`, `:` and digits as themselves (design `:180`), so a refusal
naming an invented label prints it as built whichever lands first.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, no commit

- **Target:** none in the tree.
- **Change:** a worktree of `HEAD` (the shared tree holds other lanes' edits; no stash). Read
  which of `E294`, `E295`, `E297`, `E300` have landed and re-read every line §2 cites that
  one of them edits. Save the gate-check baseline for the suite, Phases 5, 25, 26, 28, 57, 58, 60, 61, 65, 70, 90, 116 and 122 named (⚑ without 5, 65 and 122 before `E261`, `E263` and `E322` built, 2026-11-18; 90 and 116, whose subjects `prog/e265-transparent.prog` and `prog/shape-census.prog` reach `crossing-wraps`, added by the SPEC audit of 2026-11-18).
  Re-run the six probes of §2 and their controls under `contain.sh -m 1024 -t 60` and confirm
  each still reads as tabled.
- **Size:** S.

### Step 1: the module, the twelve sites, the readers, Phase 70

- **New `lib/lowering/label.chiral`**, x64-free, this text (each mutant needle below matches
  it once):
  ```
  ; lowering/label: every label the lowering invents (E310, lowering-and-emit/LE44).
  ; A label is #(<kind>:<fields>): numeric fields first, fixed in count per kind,
  ; the one source name last. A source atom never holds "(" (lib/surface/sexp.chiral:72-78),
  ; so no source name equals a label, and the kind keeps two inventions apart.
  (import "prelude/prelude")
  (import "prelude/string")
  (def lbl-open (-> Str Str) (lam (k) (str-cat "#(" (str-cat k ":"))))
  (def lbl-kind? (-> Str Str Bool)
    (lam (k nm) (let (h (lbl-open k)) (case (<=i (str-len h) (str-len nm)) (false false) (true (str-starts-with h nm))))))
  (def lbl-i (-> I64 Str) (lam (i) (str-cat (i64->str i) ":")))
  (def lbl-shut (-> Str Str Str) (lam (k body) (str-cat (lbl-open k) (str-cat body ")"))))
  (def lbl-clo Str "#(clo)")
  (def lbl-k (-> I64 I64 Str) (lam (i j) (lbl-shut "k" (str-cat (lbl-i i) (i64->str j)))))
  (def lbl-p (-> I64 I64 I64 Str) (lam (i j t) (lbl-shut "p" (str-cat (lbl-i i) (str-cat (lbl-i j) (i64->str t))))))
  (def lbl-applyn (-> I64 Str) (lam (n) (lbl-shut "applyn" (i64->str n))))
  (def lbl-probe (-> I64 Str Str) (lam (n cn) (lbl-shut "probe" (str-cat (lbl-i n) cn))))
  (def lbl-lift (-> I64 Str Str) (lam (i g) (lbl-shut "lift" (str-cat (lbl-i i) g))))
  (def lbl-case (-> I64 Str Str) (lam (n name) (lbl-shut "case" (str-cat (lbl-i n) name))))
  (def lbl-spec (-> Str Str) (lam (name) (lbl-shut "spec" name)))
  (def lbl-entry-open Str "#(entry:")
  (def lbl-entry (-> Str Str) (lam (c) (str-cat lbl-entry-open (str-cat c ")"))))
  (def lbl-lit (-> I64 Str) (lam (n) (lbl-shut "lit" (i64->str n))))
  (def lbl-b (-> I64 Str) (lam (n) (lbl-shut "b" (i64->str n))))
  ```
  The colon ends each head, so `#(p:` and `#(probe:` never prefix one another. `lbl-kind?`
  guards with `case` because `and` is a function of two evaluated arguments
  (`lib/prelude/prelude.chiral:169-170`), so `(and (<=i …) (str-starts-with h nm))` would run
  the unclamped `str-sub` on a short name before `and` saw the length test. `lbl-entry-open` is
  `(lbl-open "entry")` held as a literal, and `lbl-entry` builds from it, so the entry head has
  one spelling and `cw-entry-of`, asked of every `ti-call` label, tests it with `str-find` and
  allocates nothing first (`crossing-wraps.chiral:76-78`). `#(entry:` and `E316`'s `#(w:` prefix
  no other head. The module still ends at `lbl-b`, where `E316` appends `lbl-w`.
- **The sites**, each file's `(import "lowering/label")` joining an existing import line before
  any comment on it, so no line of a lib file moves (§2): `closconv.chiral:25`,
  `closconv-driver.chiral:25`, `compile-back.chiral:20`, `specialize-singleton.chiral:16`,
  `lower.chiral:21`, `optimize.chiral:29`, `emit-core.chiral:13`, `crossing-wraps.chiral:20`:
  - `closconv.chiral`: `ctor-name`'s body (`:1112`) `(lbl-k i j)`; `gctor-name`'s false arm
    (`:1350`) `(lbl-p i j t)`; `u-apply-name`'s body (`:1351`) `(lbl-applyn n)`; `"$clo"` at
    `:1440` and `:1475` `lbl-clo`.
  - `closconv-driver.chiral`: `"$clo"` at `:243`, `:249`, `:258` `lbl-clo`.
  - `compile-back.chiral`: `disp?` (`:367`) `(lbl-kind? "applyn" nm)`; `probe-name`'s body
    (`:388`) `(lbl-probe n cn)`.
  - `specialize-singleton.chiral:195`: the `let`'s value `(lbl-lift i gname)`.
  - `lower.chiral:369`, `:371`, `:375`: each `(str-cat (str-cat name "$") (i64->str ncase))`
    becomes `(lbl-case ncase name)`.
  - `optimize.chiral:266`: `(str-cat name "#spec")` becomes `(lbl-spec name)`.
  - `emit-core.chiral`: `lit-label`'s body (`:157`) `(lbl-lit i)`; `:229` and `:422`
    `(lbl-b lbl)`; `:367` `(lbl-b s)`.
  - `crossing-wraps.chiral`: `cw-entry`'s body (`:83`) `(lbl-entry c)`; in `cw-entry-of`, `:86` `(case (=i (str-find l lbl-entry-open) 0)`, `:87` `(false (none))`, `:88` `(true (case (<i (str-len l) 9)`, `:90` `(false (let (c (str-sub l 8 (- (str-len l) 1)))` in place of the suffix cut, each line in place, and the comment `:76-82` restated at its seven lines: the head tested before any allocation, the head and the closing `)` cut, the rebuild confirming. The `str-sub` keeps a path guard, the class `E314`'s census gives the line it replaces (`tools/bounds-census/census.tsv`, `cw-entry-of`, C2).
- **Comments:** a comment in a moved file or in `compile-emit.chiral:340-341`, `:209`,
  `compile-front.chiral:259` or `seal-erase.chiral:17` that spells a label as the lowering
  spells it today takes the module's function name. A dated note describing a state before
  `E256` (`$clo0`, `$apply<i>`) is history and stays. `prelude.chiral` stays (§2). `crossing-wraps.chiral`'s header is restated in place at its line count where the join falsifies it: `:1` ("as prelude-only data") says the table is prelude-only data and the module imports the label module for its entry, and `:17-19` (the space rule) say the entry label is `lbl-entry`'s.
- **The probes**, each gaining `(import "lowering/label")` on a line of its own after its last import (§2):
  `prog/e256-closure-dispatch.prog:64` `(lbl-kind? "p" cn)`, `:78` `lbl-clo`;
  `prog/e258-seal-probe.prog:46` `(lbl-kind? "k" cn)`, `:60` `lbl-clo`;
  `prog/e186-capture-fields.prog:288`, `:291` `lbl-clo`;
  `prog/e185-apply-word.prog:75` `(str-eq dn lbl-clo)`, `:121` `(lbl-applyn 1)`;
  `prog/e188-apply-spine.prog:64` `(lbl-applyn 3)`. Messages and header comments naming the
  old spellings take the new ones. The printed tags `==E256== $p` and `==E258== $k` stay.
- **Gate scripts:** `apply-word.sh:310`, M3's needle becomes
  `(cons (nt-data lbl-clo nil) (word-ptys`. `opt-census.sh:217`, R3's test becomes
  `$2 != "#(case:0:" n ")"`; `:295-297`, M5 edits `lowering/label.chiral` with
  `s|(lbl-shut "case" |(lbl-shut "kase" |`, which moves R3 alone as before. Row descriptions
  and header comments in `apply-word.sh`, `capture-fields.sh`, `apply-spine.sh`,
  `prog/gate-closure-dispatch.chiral`, `prog/gate-seal.chiral` and `prog/gate-arm-own-type.chiral`
  (`:145`, s7's note naming `$applyn2`, built by `E322`) naming a label take the new
  spelling; no want string in those files names one (§2, the tags row).
- **Phase 70:** `prog/gate-duplicate-label.chiral:176-177`, R7 and R8 become `gdl-runs` rows,
  `"a def named $lit0, a literal cell's label, compiles, prints alloc 42 and exits 20" 20
  "alloc 42\n"` and the same for `$b0`, a branch label; `:211`, M1's pin
  `"R1 R2 R3 R4 R5 R6 "`; M3's pin at `:213` unchanged; `gdl-pinned` gains `M4` `"R7 "` and
  `M5` `"R8 "`, `gdl-what` their texts; `gdl-mut-names` (`:253`) becomes
  `"M0 M1 M2 M3 M4 M5 "`, since the judge's `M` row compares it whole against the labels handed
  in (`:269-271`), and that row's text names six mutants with M4 and M5's meaning pointing at
  this SPEC's §3; the header table (`:34-36`, `:42-51`) restated.
  `tools/test/duplicate-label.sh` after `:104`:
  `mutant M4 "lowering/label.chiral" '(lbl-shut "lit" (i64->str n))' '(str-cat "$lit" (i64->str n))'`
  and
  `mutant M5 "lowering/label.chiral" '(lbl-shut "b" (i64->str n))' '(str-cat "$b" (i64->str n))'`,
  its header (`:12`) restated. The phase title at `tools/test/run-tests.sh:418` stays.
- **Samples:** comments in `tools/test/samples/e256_stored_fields.prog:1` and
  `e188_slot_break.prog:20-21` naming `$applyn1` as the live dispatcher take `#(applyn:1)`;
  `e100_poly_ho.prog:5-6` and `e186_capture_fields.prog:14`, `:30`, `:38` describe earlier
  states and stay.
- **`corpus.tsv`:** re-recorded by `tools/test/effect-row.sh --record` with the candidate; the
  diff moves the `prose-lint` row's two hash cells and nothing else (`holds` records `-`).
- **Check:** the build rule (`docs/definitions/working-discipline.md`), every build under
  `(ulimit -s unlimited; …)` through `tools/test/contain.sh`, one at a time. The first
  agreement is expected at `C1 == C2` (§2); `C1 != C2` stops the step, since it means a label
  reaches the bytes, and the step then takes `E265`'s route for every image (`corpus.tsv`
  whole, `Q` re-pinned at `prog/gate-region-buffer.chiral:331`, `E185_BASE_REV` moved in the
  next commit) after the stop is reported. With the candidate as `CHIRALITY_COMPILE`:
  Phases 5, 25, 26, 28, 57, 60, 65, 90, 116, 122 green at their baseline counts, and every other phase of the suite at its saved baseline, since 41 roots reach `crossing-wraps` (§2); Phase 58 green against the
  re-recorded `corpus.tsv`; Phase 61 green with `Q` unchanged; Phase 25's R6 green at its
  current default; Phase 70 green with R7 and R8 accepted and M0 to M5 at their pins. The six
  probes of §2 re-run: P1, P2, P4, P5, R7, R8 each print their control's output, and the
  `nb-blen` program still refuses with `E272`'s message.
- **Size:** module 23 lines; sites 24 lines in 8 files (19 in seven, 5 in `crossing-wraps`) plus 8 joined import lines; probes about 15 lines in
  5 files; gate scripts 4 lines; Phase 70 about 15 lines; comments about 50 lines; one
  re-recorded row. M.

### Step 2: Phase 112

- **Target:** new `tools/test/samples/e310/` holding `p1_outline.prog`, `p2_lift.prog`,
  `p4_applyn.prog`, `p5_clo.prog`, §2's programs as probed; new `tools/test/label-space.sh` on
  `duplicate-label.sh`'s frame (its `edit`, `blob`, `row`, `mutant`, `judge_build`); new
  `prog/gate-label-space.chiral`, entry `gate-label-space-main`, on
  `gate-duplicate-label.chiral`'s frame, every def prefixed `gls-`; one line at the end of the
  `run_phase` block in `tools/test/run-tests.sh`, after `run_phase 67` at `:433` at `f076c9e4`
  (⚑ "after `run_phase 74` at `:426`" before Phases 75, 77, 116, 64, 122 and 67 were appended, 2026-11-18; 112 is
  free there, and `E319`'s SPEC names it this element's):
  `run_phase 112 "a label the lowering invents is one no source name spells (E310)" label-space.sh`.
- **Rows:** P1, P2, P4, P5, each a run row: the compile exits 0 and the ELF exits 20 printing
  its control's line (§2).
- **Mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/` with one
  edit to `lowering/label.chiral`, the mutated source asserted to differ:

  | mutant | needle → replacement | red set |
  |---|---|---|
  | M0 | none, the path alone | empty |
  | M1 | `(lbl-shut "applyn" (i64->str n))` → `(str-cat "$applyn" (i64->str n))` | `P4 ` |
  | M2 | `(def lbl-clo Str "#(clo)")` → `(def lbl-clo Str "$clo")` | `P5 ` |
  | M3 | `(lbl-shut "case" (str-cat (lbl-i n) name))` → `(str-cat (str-cat name "$") (i64->str n))` | `P1 ` |
  | M4 | `(lbl-shut "lift" (str-cat (lbl-i i) g))` → `(str-cat (str-cat g "$") (i64->str i))` | `P2 ` |

  Each red set is pinned whole and compared, as Phase 70's are. M1 also leaves `disp?` blind to
  the restored stubs, which reaches only a program whose dispatcher skips; none of the four
  does.
- **Check:** the step touches no file in `prog/compiler.prog`'s closure, so nothing rebuilds.
  Phase 112 run on the promoted binary: four rows green, M0 to M4 at their pins. Each row run on
  step 0's binary is red with §2's message.
- **Size:** samples 20 lines; script about 100; judge about 200; one `run_phase` line. M.

### Step 3: records

- **Target:** `docs/elements/ledger.md:563` (`E310` to `built`, its check naming Phase 112's
  rows and red sets and Phase 70's M4 and M5); the roster row
  `docs/arcs/lowering-and-emit-arc.md:679` to `built`; `docs/definitions/status-ledger.md`; the catalog row (`docs/elements/catalog.md:741`), whose family list gains the crossing entries, in place;
  PRB-196 in `records/lenses/problems.md` to `FIXED` with `E310` and Phase 112 as owner, in
  place with no line added, by the session.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** today P1 and P2 refuse naming the linked runtime, P4 refuses as a partial
  application, P5 as a branch that is no constructor (§2, probed); Phase 70 holds R7 and R8 as
  refusals; no Phase 112.
- **Expected:** Phase 112 green, four rows and five mutants at their pins; Phase 70 green with
  R7 and R8 accepted, M1 at `R1 R2 R3 R4 R5 R6 `, M3 unchanged, M4 at `R7 `, M5 at `R8 `;
  Phases 5, 25, 26, 28, 57, 58, 60, 61, 65, 90, 116, 122 and the rest of the suite green at the saved baseline; the build's first agreement
  at `C1 == C2`.
- **Named phase:** Phase 112, "a label the lowering invents is one no source name spells
  (E310)", and Phase 70.
- **Mutant:** Phase 112's M1 to M4 each restore one family's old spelling and redden exactly
  the row whose source name collides with it; Phase 70's M4 and M5 restore `$lit<n>` and
  `$b<n>` and redden R7 and R8 alone. Phase 57 green is the witness that `disp?` and the
  arm-probe prune read the new head (`tools/test/closure-dispatch.sh:149-152`, M11, M12, M14,
  run against it), and Phases 57 and 60 green with their tags unchanged witness that the
  probes read the constructors through the module. Phase 5 green witnesses that `cw-entry` and
  `cw-entry-of` agree on `#(entry:c)`: if they part, no entry links and its profiled rows
  refuse, while its M6 and M7 (`tools/test/syscall-manifest.sh:285`, `:296`) keep their reds.
- **Done when:** Phase 112 and Phase 70 are green on the promoted binary with every mutant at
  its pinned red set, `C1 == C2` held at the build, and `corpus.tsv`'s diff is the `prose-lint`
  row alone.

## 5. Residue and links

- **Deliberately unbuilt:** the prior-art `FD` row, owed to a `research` run (design
  `:198-202`), save the GHC precedent §2 cites from `FD-203`; removing `specialize` (`optimize.chiral:258-275`, ⚑ `:255-271` before `E263`), to whichever row next
  touches `optimize.chiral` (design row 4); `str-sub`'s missing clamp under every other
  `str-starts-with` caller, `E176`'s; the two `prelude.chiral` comments, left so 38 corpus
  blobs hold still.
- **Follow-on:** `X18`'s join labels moved to `E319` (`docs/arcs/parts/emitted-speed-X18.md:432`,
  ⚑ cited `:201-202` as `X18`'s own, 2026-11-18), which appends `lbl-cont`, `#(cont:n)`, to this
  module (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:85`);
  `E316` appends `lbl-w`, `#(w:<global>)`, after `lbl-b` (`E316` SPEC `:115-116`); `E297`'s cells inherit `#(lit:n)` through
  `lit-label` with no edit of their own; `E294`, `E295`, `E300` and `E316` per §2's table.
- **Related:** [[arcs/parts/lowering-and-emit-LE44]], [[arcs/parts/checker-core-CK53]],
  `E272`, `E294`, `E295`, `E297`, `E300`, `E261`, `E316`, `E319`, PRB-196.

## 6. SPEC audit, 2026-11-09

`pipeline-audit` at SPEC level, the working tree at `190e1bfe`. **Verdict: PASS.** No
blocking FLAG.

**What holds.** Every `lib/`, `prog/` and `tools/test/` line §2 and §3 cite was opened and
carries what the SPEC says. A grep for string literals opening `$`, for `name "$"`, `#spec`
and `$armprobe` over `lib` returns the nineteen invented-name lines of the design's census
(`docs/arcs/parts/lowering-and-emit-LE44.md:50-67`) and no other: `closconv.chiral:1112`,
`:1350`, `:1351`, `:1440`, `:1475`; `closconv-driver.chiral:243`, `:249`, `:258`;
`compile-back.chiral:367`, `:388`; `specialize-singleton.chiral:195`; `lower.chiral:363`,
`:365`, `:369`; `optimize.chiral:262`; `emit-core.chiral:148`, `:219`, `:357`, `:412`, with
`cap<n>` at `closconv.chiral:1110` and `closconv-driver.chiral:168`, `:231` left by the design.
§3 step 1 edits each. The two prefix readers outside `lib` (`e256-closure-dispatch.prog:64`,
`e258-seal-probe.prog:46`) and `disp?` move to `lbl-kind?`. A grep of `tools/test/*.sh` and
`prog/gate-*.chiral` for the moved code fragments finds `apply-word.sh:310` and
`opt-census.sh:297` alone, which step 1 moves; Phase 57's M3 (`closure-dispatch.sh:138`)
needles `u-apply-name`, which keeps its name, and its M11 to M14 (`:149-152`) needle no moved
line. The old spellings left in gate files sit in row descriptions and comments
(`prog/gate-closure-dispatch.chiral:198`, `:206-207`, `:393-394`; `capture-fields.sh:152`,
`:155`; `apply-word.sh:227-231`); no want string names one. No root of
`tools/test/samples/e39/corpus.tsv` is a file step 1 edits, and `prog/prose-lint.prog:42` is
the one root importing `lowering/`.

**The image.** A probe with a closure use, a non-tail case and two string literals, compiled by
`bin/chirality-bin` under `tools/contain/contain.sh -m 1024 -t 60`, printed `v 42 6`, exited
20, and is 70,008 bytes, the figure §2 records. `readelf` finds no section headers and no
symbol table, and none of `$applyn`, `$clo`, `$k0`, `$p`, `f$0`, `$lit`, `$b0`, `#spec`,
`use1`, `compile-main` or `heapptr` occurs in it. `#spec` has no caller
(`optimize.chiral:270-271` is its one reach) and reaches no string table. No module under
`lib/lowering` sorts or folds a map in order; the label table is read by
`m-insert-new` and `m-lookup` alone (`asm-reloc.chiral:79`, `:86`). The listing instance prints
labels (`lib/lowering/listing/mach.chiral:93`, `:118`) for `prog/e259-region-buffer.prog`
alone, and `prog/gate-region-buffer.chiral` holds no want on a label.

**Needles.** Each of Phase 112's M1 to M4 and Phase 70's M4 and M5 needles matches the
module text of step 1 once, and `opt-census.sh`'s new M5 pattern `(lbl-shut "case" ` matches
once. PRB-196's repros (`records/lenses/problems.md:2688`) are each a row: `$applyn1` P4,
`$clo` P5, `f$0` P1, `g$0` P2, `$lit0` and `$b0` Phase 70's flipped R7 and R8. Its `#spec`
clause has no caller to row.

**Fixes.**

| # | where | defect | fix |
|---|---|---|---|
| F1 | §3 step 1, `lbl-kind?` | `and` takes two evaluated arguments (`lib/prelude/prelude.chiral:169-170`), so the length test guarded nothing and `str-starts-with` read past a short name, against §2's `disp?` row | the guard is a `case`, with a sentence after the module saying why |
| F2 | §3 step 1, Phase 70 | `gdl-mut-names` (`prog/gate-duplicate-label.chiral:253`) is `"M0 M1 M2 M3 "`, compared whole by the judge's `M` row (`:269-271`); M4 and M5 handed in without it redden that row | `gdl-mut-names` becomes `"M0 M1 M2 M3 M4 M5 "` and the row's text names six |
| F3 | §3 step 2 | the `run_phase` line went "after Phase 111's", and `run-tests.sh` holds no `run_phase 111` (`E300` is unbuilt) | the line goes at the end of the block, after Phase 111's once `E300` lands |

**Prior art.** Unpinned, as §2 and the design (`:198-202`) state; the owed `FD` row is §5's
residue.

## 7. Revisit against the landings since the audit, 2026-11-18

Trigger: every commit after this SPEC's audit (`c21ca425`) in a file it cites, re-taken at
`6229a31f` with binary `9a34400c` (2,113,912 B): `E263` (`4b05b72b`), `E278` and `E279`
(`38f1263f`), `E315` a5 (`f623649b`), `E261` (`ac52688e`), `E314` (`7ca76a97`), `E260`
(`2409f649`) and `E322` (`6fd43edc`); `E329` built (`1a61cabc`) in `tools/contain/` alone; and
`E316`'s design and SPEC, which use this element's module and land after it. `E269` landed at
`00c32fdd` during the run, in `kernel.chiral` (`Sig` holds at `:241-251`), `corpus.tsv`'s
`prose-lint` row and one `run_phase` line, re-read at `f076c9e4`; the probes ran on `9a34400c`,
and `E269` edits no lowering file. Records row LE-16.

**Verdict: AMEND.** Shape A stands and Phase 112 is free. Details moved, each marked ⚑ above.

- **Lines.** `E263` moved `lower.chiral` (`:369`, `:371`, `:375`), `optimize.chiral` (`:266`),
  `emit-core.chiral` (`:156-157`, `:229`, `:367`, `:422`, `lit-label`'s callers `:175`, `:587`)
  and `listing/mach.chiral` (`lbl-list` `:39`). `E260` and `E261` moved `Sig` to
  `kernel.chiral:241-251` and the comments to `compile-emit.chiral:340-341` and
  `compile-front.chiral:259`. Every other cited line holds at its number: `closconv.chiral`'s five
  (`E322` edited in place and appended after `:1475`), `closconv-driver.chiral`'s, `disp?`,
  `probe-name`, `lift-lifted` at `:195`, the probes, Phase 57's, 60's and 70's needles and pins,
  `Q` at `gate-region-buffer.chiral:309` and `:331`.
- **The census.** Twelve families, where the audit's grep found eleven: `E261`'s crossing entry,
  `<c> entry`, built after it. Safe today by a space, which ends an atom, and outside the one
  module. It joins as `#(entry:c)`, `cw-entry-of` keeping a first test that allocates nothing.
  No other invention site appeared (grep of every added `lib` line since `c21ca425` for `str-cat`
  and string literals).
- **`E316`.** It appends `lbl-w` after `lbl-b`; the module still ends there. It named the shift of
  `specialize-singleton.chiral:78-84` as owed here. The import now joins `:16`, as every lib
  import joins an existing line (the form `E322` set at `closconv.chiral:25`), so nothing shifts
  and `alloc.chiral:12` and `verification.md:447` stay true. The probes' imports stay a line of
  their own, which `E316` counts.
- **Probes.** All six and their controls, the closure-family constructor probe and the image
  check re-ran on `9a34400c`; each reads as tabled, and no label, ` entry` included, reaches an
  ELF. `effect-row.sh` now resolves corpus roots under `tools/test/samples/e39/mods:lib`
  (`E315`); `prose-lint` still holds every moved file and `holds`, which records no hash, holds
  `crossing-wraps`.
- **Phase 112** is free at `f076c9e4`; the block now ends at `run_phase 67` (`:433`). Phases 5,
  65 and 122 join the baseline.

## 8. SPEC audit after the revisit, 2026-11-18

`pipeline-audit` at SPEC level, the tree at `95f761b6` with binary `fcaa7e2e` (`E269` built at
`00c32fdd`), gating §7's amendment. **Verdict: PASS.** No blocking FLAG. Every fix edits a
line in place, so no line this SPEC holds moves and the citations into it (`E316`, `E318`,
`E319`, `E322`, `records/lowering-and-emit.md` LE-16) still land where they did.

**The twelfth family belongs here.** The design's call forbids a collision "for every family
present and future that calls the module" and names the defect a new invention site outside
it opens, "a new invention site reopens the hole silently" (design §4 Shape A, §3). `E261`'s
`<c> entry` is that site: a name the lowering builds per crossing and the label table holds
(`compile-emit.chiral:208-213`), outside the fixed runtime labels and hand routine names the
design leaves out (§1 non-goals). A row of its own would leave one family on a second
convention beside `checker-core-CK53.md:232`'s. The seal exits (`"seal-arr exit"` and its two
kin, `lib/lowering/tal/erase.chiral:200-201`, `seal-erase.chiral:116`) also hold a space but
are prim names erase routes to `nb-id`, never a label, so neither this element nor its census
covers them.

**The first test allocates nothing.** `str-find` is `nb-bfind` over `nb-bfind-from` and
`nb-match` (`lib/lowering/tal/bytes.chiral:330-385`), with no `ti-bnew` on its path, and
`lbl-entry-open` is a literal, a `ti-lit` the emitter writes as one `lea` to a data cell
(`emit-core.chiral:175`). Measured on `fcaa7e2e`, a program holding §3's module text and
`cw-entry-of` as rewritten: 100,000 calls on a non-entry label grow the heap by 800,000 B,
the same as `E261`'s reader and as a reader that returns `(none)` without testing, so the 8 B
per call is the result's constructor and the test adds none. The rewrite inverts
`#(entry:put)` and `#(entry:close)` to their wrappers and answers none for `#(entry:)`,
`#(entry:`, `#(entry:put`, `a#(entry:put)`, an unknown crossing and `#(applyn:1)`;
`lbl-kind?` reads `#(applyn:3)` as `applyn`, a four-byte `#(ap` as nothing without reading
past it, and `#(probe:1:c)` as no `p`. `str-sub l 8 (- (str-len l) 1)` takes start and end
(`lib/prelude/string.chiral:23`), and the guard at 9 keeps both inside the string.

**`module/loader` moves no emitted byte or corpus row beyond `holds`.** `lib/surface/parse.chiral:44`
imports the loader, so 41 roots under `prog/` and `tools/test/samples/` reach `crossing-wraps`
(each resolved, 2026-11-18). Of Phase 58's roots, `prose-lint` and `holds` alone hold it.
`holds` runs `load-source` in process, reads the leaf only through `cw-lookup`
(`loader.chiral:472`), and records `-` in both hash cells, so its row stays. The tree pins
two other image hashes: Phase 61's `Q` (`prog/gate-region-buffer.chiral:331`), whose root
resolves to `prelude/prelude` and `ports/stdio`, and the `E185_BASE_REV` comparison, which
compares two compilers on one blob. No `tools/test/samples/` file pins another. The loader's
closure already holds `prelude/string` and `prelude/ord`; `erase` and `sys-linkage` gain both
through the join, and `prog/e265-transparent.prog`, Phase 90's generator, is the one root
that newly holds them, with no name in common. `E314`'s census row for the cut
(`tools/bounds-census/census.tsv:43`) is pinned to its tree, and Phase 116 reads the table and
never re-derives it, so the edit there reddens nothing.

**Phase 112** is free: no `run_phase 112` at `95f761b6`, and no SPEC, design or record outside
this element's lane claims it (`E316` and `E319` name it this element's). The block ends at
`run_phase 67` (`tools/test/run-tests.sh:433`); §3 step 2 appends after it. The registration
witness (`prog/gate-registration.chiral`, G1, G2, G5) asks only that the new script be
dispatched once.

**The joins.** Each of the eight lines §3 names is an import line at HEAD
(`closconv.chiral:25` already carries three, `E322`'s form). `chirality_imports` reads every
`(import …)` on a line (`bin/chirality-resolve.sh:115-117`). No line moves, so every external
`file:line` into the eight files resolves where it did; the citations of the import lines
themselves (`compile-back.chiral:20`, `specialize-singleton.chiral:16`, `lower.chiral:21`,
`crossing-wraps.chiral:20`) claim what the line held and keep it, and those already stale
(`crossing-wraps.chiral:20` cited for the `openat` row, `compile-back.chiral:20` for
`skip-diag`) were stale before. Two claims are content and change with the join: the leaf as
prelude-only, answered in §2's place row, and the leaf's own header, which step 1 now restates.
`ledger.md:514` and `problems.md:1902` cite `crossing-wraps.chiral:83` as the entry label,
which the line stays.

**Probes**, re-run on `fcaa7e2e` under `contain.sh -m 1024 -t 900`, one at a time, from
§7's sources: P1, P2, P4, P5, R7 and R8 each exit 1 with §2's message (P4 now opens
`no emitted label for entry compile-main |`; R7 and R8 read `duplicate label (the emitter
defines this label for itself)`); each control exits 20 printing its line in 70,008 B; the
`$k0_0` constructor probe and its control print `v 42 7`. No ELF holds `$applyn`, `$clo`,
`$k0`, `$p`, `f$0`, `$lit`, `$b0`, `#spec`, `$armprobe`, `use1`, `compile-main`, `heapptr`,
`nb-sys`, ` entry` or `wrap-put`, and none has section headers. §3's module text is 23 lines,
balanced, each mutant needle of Phases 112, 70 and `opt-census.sh` matching it once.

**Fixes.**

| # | where | defect | fix |
|---|---|---|---|
| F1 | §3 step 1, comments | the join makes `crossing-wraps.chiral:1` ("as prelude-only data") false, and `:17-19` states the space rule; the comment rule named only spellings | the header restated in place at its line count, both places named |
| F2 | §2, the module's place | `prelude/ord` enters beside `prelude/string`, and three readers call the leaf prelude-only (N27 design `:212`, `E262` SPEC `:59`, `E267` SPEC `:142`) | the row names `prelude/ord`, the 41 roots and the one that gains both, and answers the three readers |
| F3 | §2, serial edits | `E262` and `E298`, both audited, edit `crossing-wraps.chiral` above `cw-entry` and were absent | named in the paragraph, with their lines |
| F4 | §3 steps 0 and 1, §4 | 41 roots reach the leaf, Phase 90's and 116's subjects among them, and the baseline named neither nor the rest of the suite | Phases 90 and 116 named, the suite at its saved baseline |
| F5 | §3 step 1, size | the module is 23 lines and the sites 24 lines in 8 files; the step said 24 and 19 | the counts corrected |
| F6 | §3 step 3 | the catalog row (`docs/elements/catalog.md:741`) lists the families and omits the twelfth | the row gains the crossing entries in place |

**Prior art.** As §2 states: `FD-203` pins GHC's worker named by a fresh unique
(`records/findings.md:5986`); Lean 4's inaccessible names, `gensym` and the `.L` prefix stay
owed to a `research` run (§5). The build does not wait on them.
