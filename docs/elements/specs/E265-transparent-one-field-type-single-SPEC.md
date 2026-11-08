---
element: E265
slug: transparent-one-field-type-single
title: "**The transparent one-field type: a single-constructor type with one field is its field's word**"
design: arcs/parts/emitted-speed-X1.md
status: audited
updated: 2026-11-08
---

# E265 SPEC: **The transparent one-field type: a single-constructor type with one field is its field's word**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X1.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `70f908a4` in the working tree, every cited `lib/` line re-read today.
The design measured at `f91daa76`, before `E259` (`4171db0c`) added 13 lines of
`prim2lib-table` rows to `lib/lowering/tal/erase.chiral`, so the design's `:198-202`
(`i-con` arm), `:248` (`boxed-of` at the case) and `:276` (`erase-fn`) read `:211-215`,
`:263` and `:291-295` here; `:69-83` and every `bytes.chiral` line it cites are unchanged.
No compile probe ran. Two static counts were taken by scratch scripts: the one-field
census, 15 declarations under `lib/` and `prog/` (the design's fifteen, by name), and
`prog/compiler.prog`'s import closure, 62 files holding the design's seven. The SPEC
audit re-read every cited `lib/` line at `6a955832`: `E273` (`6d9fcd28`) rewrote three
routines of `lib/lowering/tal/bytes.chiral`, and its lines below are re-pinned there, one
line up; `erase.chiral`, `compile-back.chiral`, `optimize.chiral` and `ir.chiral` are
unchanged.

**Order.** After `E259` (built). Serial with `E263` in either order, preferring `E263`
first: both edit `erase.chiral` and `lib/lowering/compile-back.chiral`, and `E263`'s
audited SPEC pins `erase.chiral:209`, `:258` and `compile-back.chiral:61-146`
(`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md` step 2), lines this element
moves. Whichever lands second carries the other's forms (§2, the `E263` row). `E266`
shares no source file with this element and goes in either order, one build at a time.
Both move every image, so both owe the three image pins (§2, every image): `corpus.tsv`'s
`elf-sha256` column and Phase 61's `Q` are recomputed from the compiler under test and
Phase 25's base revision names the promoting commit, so whichever lands second re-records
and re-pins over the first from its own candidate, as `E273` step 2 (`4d82c946`) did for
all three. `E264` (`X3`) has no SPEC; it builds after this element and
reads `data-class` (step 1) for its candidate set (§5). `E82`'s audited SPEC adds one
`prim2lib-table` row and a `scope-lib` beside `buf-lib`, regions this element does not
edit, so the two go in either order and re-take each other by text. `E282`'s baseline,
which requirement 4 wants before this element promotes
(`docs/arcs/emitted-speed-arc.md:275`), is taken: `docs/benchmarks/crypto-kernel-allocation.md:342-347`,
2026-11-08 at `657fba4e`.

**Another session's claims.** `E284` (`X9`) pins `op-parse` at `erase.chiral:90-108` and
mutates it by text needle (`docs/elements/specs/E284-op-roundtrip-SPEC.md:273`, `:279`), and
its probe imports `lowering/tal/erase`. Step 1 replaces `:69-83`, above `op-parse`, so those
line numbers move and the needles hold; the new top-level names enter the probe's namespace,
and step 1 greps them against it. `E284`'s step 0 re-takes its sites and counts each
mutant needle once in its file (`docs/elements/specs/E284-op-roundtrip-SPEC.md:129-131`),
and its three needles in `erase.chiral` sit in `op-parse`, which no text of step 1 repeats
(§2, other gates' needles). `E280` (`X4`) edits `compile-back.chiral:225-254`
(`docs/elements/specs/E280-pass-set-grade-SPEC.md:76`) and also re-signs `lower-defs`,
`lower-pool`, `probe-disps` and `back-program-x` with a pass set first, `back-program`
passing `shipping-passes` (`E280-pass-set-grade-SPEC.md:78`, `:142-144`): it edits
`back-program`'s `lower-defs` call (`compile-back.chiral:343`), `back-program-x`'s
parameter list and its `lower-pool` and `probe-disps` calls (`:427`, `:432`, `:438`).
Step 1 adds one `seam-offender` case around each of the same two bodies (`:341-345`,
`:427-431`). The two touch the same functions on different lines; `E280` re-reads its
targets and re-pins a moved line (`E280-pass-set-grade-SPEC.md:20-21`), step 0 here does
the same, and each keeps `closure-dispatch.sh`'s three needles in this file byte-identical
and once (§2, other gates' needles; `E280-pass-set-grade-SPEC.md:88`). `E280`'s own needles,
`(opt-tfn ps t)` and `(pass-on? ps (p-peep))`, are text it writes, and step 1 writes
neither. `E281` and `E282` are built and touch no file here. `E273` is built; its line
moves in `bytes.chiral` are re-pinned below, and its step 2 is the precedent for the
three image pins.

## 1. Deliverable

- **After this runs:** erasure classifies every data type by its constructor list as
  carrier, enum, transparent or cell; a transparent constructor erases to no instruction and
  a `case` on a transparent type erases to its one branch, under a per-function register
  renaming, so a one-field value carries no tag and no cell at a direct call, a closure, a
  type variable and another value's field; `nb-bover-t` reads `Cover` and `Pix` as their
  field words; an extern lowered by a hand routine whose signature meets a transparent type
  is refused at compile unless its row is listed as written for the field word.
- **Chosen shape:** Shape B, the one-field type is its field
  (`docs/arcs/parts/emitted-speed-X1.md` §5, questions 2 to 4), with the two-field-and-up
  half recorded as `X3`'s (question 1).
- **Non-goals:**
  - A per-type rule for two fields or more (Shape C) and the tagless cell (Shape D),
    refused at design questions 1 and 6.
  - The quantity-0 field occupying a word (`w2`), design question 5.
  - Any change to typed TAL, `check.chiral`, `eval.chiral` or `fold`. The register keeps its
    `tt-data` type above the seam.
  - `X3`'s candidate predicate. `E264` reads the classifier (§5).

## 2. What the code forces

### Prior art for the forks this SPEC takes

`records/findings.md` `FD-156` (`:5184-5203`) pins the four sources the catalog row names
(H2010CH4, OC52ATTR, MLTONSIMPTY, LEANINDTY) and finds none contradicting Shape B. Two of
its findings bind this SPEC. First, Lean and Haskell's FFI condition the field-word form on
the declaration being visible at the use (`FD-156` §6 (b)); a hand routine is the one use
that cannot see the rule, which is why step 1 adds the seam refusal and why it lists rows
by name. Second, every source that speaks of an extern seam hands the foreign side the field
itself (§6 (c)), which is what `nb-bover-t` reads after step 1. The renaming is MLton's
"Transparent" constructor applied to the erased form only, with the typed name kept, so
`FD-156` §6 (e)'s recursion exception does not arise. The SPEC's own fork, how to state the
renaming, is settled by reusing the tree's renamer (below) and needed no outside source.
`FD-156`'s `NOT SETTLED` items (i) to (iv) bear on no step here.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the classifier, `erase.chiral:69-83` | `all-nullary` true on `nil` (`:70`), `is-enum` its one wrapper (`:74-75`), two callers | as assumed: `boxed-of` (`:79-83`) and the `i-con` arm (`:213`) are the callers, and a grep of `lib/`, `prog/` and `tools/` finds the rule's one other statement, the comment at `lib/lowering/tal/ir.chiral:5-7` | agrees |
| the `i-con` arm, `erase.chiral:211-215` | erases to `n-con` or `n-cona` | `erase-instr` answers one `XI` holding one `NInstr` (`:26`, `:198`), so it has no way to answer "no instruction" | constrains: the drop sits in `erase-instr-onto` (`:233-246`), whose result is code onto a tail, and `erase-instr`'s arm answers an `xi-err` for a transparent constructor that reaches it |
| the case, `erase.chiral:259-263` | the class read off the first branch, as `boxed-of` reads it | `boxed-of` reads the first branch's constructor through `dname-of` (`:80-83`) and answers false on no branch (`:80`) | agrees: a case with branches reads its class there, and a case with none keeps today's erasure, `boxed` false, which `emit-code` meets as an immediate compare with no load (`lib/lowering/mach/emit-core.chiral:520`) |
| the renaming's seat, `erase-fn` `erase.chiral:291-295` | computed per function before it erases | `erase-fn` holds the whole `TFn` body before `erase-block` runs; `compile-back.chiral:191` is its one caller outside the file, and no file outside `erase.chiral` calls `erase-block`, `erase-instr` or `erase-term` (grep) | agrees: `erase-fn` keeps its signature `(List DData) TFn -> XF` |
| the renamer, `lib/lowering/upper/optimize.chiral:199-229` | the precedent for the walk | `rmap-block` renames every read and write of a `Block` through a `(List (Pair I64 I64))` with `rf` (`:199-200`), exhaustive over the ten `Instr` forms (`:204-215`); its one caller is `specialize-raw`, reached by nothing (design §2) | constrains: step 1 calls `rmap-block` itself. `erase.chiral` imports `lowering/upper/optimize`, which imports only `prelude/prelude` and `lowering/tal/ssa` (`:28-29`), so no cycle; the two already share one namespace in `compile-back.chiral:16-17`. `E263` step 2 widens `rmap-*` for its list forms (`optimize.chiral:209`, `:226` in its SPEC), so the renaming follows `E263` in either order |
| single assignment | a register is defined once per function | `lower.chiral:110` states it ("A monotonic fresh-register counter threaded through a state St gives single-assignment tal"), and `tail-branches` threads `St` across sibling branches (`:410-421`). Nothing checks it: `check.chiral:166` extends `REnv` by `renv-cons`, which shadows a second definition | constrains: the collector refuses a renamed register defined twice, so the renaming never rests on an unchecked invariant |
| the register forms after `E263` | `i-call` and `t-ret` carry one register (`lib/lowering/tal/ssa.chiral:30`, `:41`) | `E263` step 2 makes them `dsts` and `srcs` lists and `TalSig`'s `ret` a `rets` list (its SPEC step 2) | constrains: whichever lands second extends the collector's `i-call` arm to every `dst`, and `seam-offender` to every result type |
| `nb-bover-t`, `lib/lowering/tal/bytes.chiral:776-809` | two `ti-tcase … true` unwraps, `Cover` into r3 and `Pix` into r4 | as assumed (`:778`, `:780`); r3 is read at `:783`, `:791`, `:799`; r4 at `:791`, `:799`; the routine is the last in `native-lib` (`:824`) | agrees. Removing the unwraps reads r1 for r3 and r2 for r4 at those five sites; `nregs` stays 22 |
| the header at `bytes.chiral:644-651` | true until this element | it says "Every other ti-tcase in this file, in sys.chiral and in sys-linkage.chiral reads an immediate tag (boxed = false)", and `lib/lowering/tal/sys.chiral` holds six `ti-tcase … true` (`:493`, `:2667`, `:2694`, `:2766`, `:2858`, `:2896`, in `E241`'s runners), each over a sum built by a hand routine | constrains: step 1 rewrites the header whole. The six read sums, so none is transparent |
| every image | the change reaches the compiler's emission (seven types in its closure) | `native-lib` is linked whole into every image (`lib/lowering/compile-emit.chiral:379`) and `nb-bover-t` is its last routine, so its shorter body moves every byte after it in every image | constrains: three gates pin an image, and step 1 or step 2 moves each as `E273` step 2 did (`4d82c946`). Phase 58's `corpus.tsv` records each compiling sample's `elf-sha256` and compares it on every run (`tools/test/effect-row.sh:23`, `:88-89`); step 1 re-records it with `--record`, the `elf-sha256` column the only one moved. Phase 61's `Q` pins the sha256 of `q_no_buffer`'s ELF under the promoted compiler (`prog/gate-region-buffer.chiral:309`, the want at `:331`, `E273`'s note at `:557-561`); step 1 re-pins it from the candidate. Phase 25's R6 compares the fixture's ELF under the binary at `E185_BASE_REV` with the compiler under test, byte for byte (`tools/test/apply-word.sh:147`, `:206-216`), and the default names the commit holding the last promoted binary that moved every image (`:371-382`, the seventh such move); step 1 expects R6 red alone, and step 2 moves the default to step 1's commit. The other 64-hex pins in `tools/test/` are script hashes (`doc.sh:593-594`, `face.sh:542-543`, `pretty.sh:478-479`, `render-doc.sh:504-505`, `row.sh:661-662`), and `prog/` holds no other (grep for a quoted 64-hex string) |
| Phase 33's weight row | `bover`'s output unchanged | G5 compares `bover`'s arena bytes against an eighth of the arena (`tools/test/span-over.sh:494`) and prints `WANT_BOVER` as a note (`:163`, `:493`); its mutants M1 and M5 edit `nb-bover-go` in a `sed` range that ends at `^(def nb-bover-t` (`:558`) | agrees: the two `Cover` and `Pix` cells leave G5 lower and under its bound, and no needle reads `nb-bover-t` |
| the seam | "a row that lowers one later meets the field word, and the SPEC owes the check that says so at the seam" (design §4 Shape B, Forbids) | `back-program` (`compile-back.chiral:341-345`) and `back-program-x` (`:427-431`) each hold the program's whole extern table as `(List (Pair Str TalSig))` and the `DData` list, and `BR` carries `br-err` (`:133`), which `compile-all.chiral:41` surfaces. Of the externs in `lib/` and `prog/`, two name a one-field type: `bover` (`lib/prelude/prelude.chiral:130`) and `secret-reveal` (`lib/capability/secret.chiral:41`), which no row lowers (grep of `lib/lowering/`) | constrains: the check is `seam-offender` in `erase.chiral` (which holds `prim2lib-table` and imports `crossing-wraps`), called in both entries before lowering; `field-word-rows` lists `bover`. `prim-table`'s three seal exits read carriers (`compile-back.chiral:65-71`) |
| the namespace | new names are free | `erase.chiral` is imported by `compile-back.chiral`, `compile-emit.chiral`, `tools/test/samples/e181_pretty.prog` (Phase `pretty.sh` G9, `:564`) and `E284`'s probe, and `prog/zero-subject.chiral` reaches it through `compile-emit` alone (`:5`), so its closure gains `optimize.chiral` too. A grep finds none of `DClass`, `dc-carrier`, `dc-enum`, `dc-transparent`, `dc-cell`, `data-class`, `class-of`, `tp-collect`, `tp-resolve`, `seam-offender`, `field-word-rows`, `names-transparent?` in `lib/`, `prog/` or `tools/`; a scratch def-name check of `e181_pretty.prog`'s closure against `optimize.chiral` finds no collision, and the audit's check of `zero-subject.chiral`'s own names against `optimize.chiral`'s 57 finds none. Every other importer of `compile-back` or `compile-all` already holds `optimize` | constrains: step 1 re-greps the names, and builds `e181_pretty.prog`, `zero-subject.chiral` (Phase 56) and `E284`'s probe if it exists, before promoting |
| other gates' needles in these files | not named | `erase.chiral`: Phase 33's M3 deletes the line holding `(cons (pair "bover" "nb-bover")` and rewrites the closer `    nil` with 39 `)` at `:156` (`tools/test/span-over.sh:587-589`); `extern-honesty.sh:156` reads `(cons (pair "brepeat" "nb-brepeat")`; `E284`'s MU2 and MU8 read `(true (some (op-bor)))`, `(true (some (op-shl)))` and `op-parse`'s last line (`E284-op-roundtrip-SPEC.md:273`, `:279`). `compile-back.chiral`: `closure-dispatch.sh:149`, `:150`, `:152`, M11, M12 and M14 at `:439`, `:421`, `:425`. `bytes.chiral`: Phase 33's M1, M5 and OVER address the range from `ti-fn "nb-bover-go"` to `^(def nb-bover-t` (`span-over.sh:557`, `:625`, `:642`), and PLACE the `native-lib` lines `:823-824` (`:665-667`) | constrains: step 1 writes none of these texts, edits none of these lines, and counts each needle once after its edit. `field-word-rows` holds the bare string `"bover"`, and no `(pair "bover" …)` text enters the file. Phase 33's M3 keeps its reading: with the row deleted, `seam-offender` sees no hand routine for `bover` and lowering refuses as today |
| the reach census | new roots are reached | `prog/gate-registration.chiral` G9 (`:43-50`) blocks a top-level `prog/*.prog` that no non-comment line of a run-set script names and that `tools/test/census/gate-reach.chiral` does not list. Step 2's generator is named by its driver and its judge by `judge_build`; `prog/e265-self-heap.prog` is run by hand at step 0 and step 1; no phase runs it | constrains: step 1 adds one `gate-reach.chiral` entry for the self-heap root, with its reason and `emitted-speed/X1` as owner, so the registration witness stays green at step 1's suite run |

- **Constraints carried into §3:** the drop lives in `erase-instr-onto`; the renaming is
  `rmap-block` under a map the collector builds and guards; the seam check sits in both
  back entries; `corpus.tsv` is re-recorded, Phase 61's `Q` re-pinned and Phase 25's base
  revision moved; the header is rewritten; the new names are re-grepped; the foreign
  needles are kept and counted; the self-heap root is listed in the reach census.
- **Refusals:** none. Every target admits Shape B.

## 3. Change plan (ordered, commit-sized)

Two commits and one promotion. Step 1 is compiler source; step 2 is the gate and touches no
file in `prog/compiler.prog`'s closure.

### Step 0: re-checks, no commit

- Phase 90 free: no `run_phase 90` in `tools/test/run-tests.sh` and no SPEC, arc or record
  naming it (72 to 89 are claimed in `docs/elements/specs/`, 81 registered at `:419` in the
  working tree, `:418` at `6a955832`).
- Phase 25's R6 green at its default with the promoted binary, and Phase 61's `Q` green;
  each read into the baseline, since step 1 moves both.
- `E263`'s state in `docs/elements/ledger.md`; if built, its forms in `ssa.chiral`,
  `erase.chiral` and `optimize.chiral` are read and the collector covers them.
- Every line cited in §2 re-read; a moved line is re-pinned in the commit and not re-decided.
- The gate-check baseline saved for the suite, ledger-lint and the lens check.
- With the promoted binary at the build's `HEAD`: the R subjects of §4 compiled and run, each
  checksum as §4 states, R1, R2 and R3 reading today's figures (the design's `w1`: `listW`
  40,008 B, `listI64` 24,008 B, `closure` 16,000 B). This is the run of the R rows'
  mutant, the classifier absent.
- `prog/e265-self-heap.prog` built by the promoted binary and fed the blob the BUILD RULE
  feeds, its `heap-allocated` delta around `compile-all` recorded.

### Step 1: the classifier, the renaming, the seam and the hand routine

- **Target:** `lib/lowering/tal/erase.chiral`; `lib/lowering/compile-back.chiral`;
  `lib/lowering/tal/bytes.chiral`; `lib/lowering/tal/ir.chiral`;
  `tools/test/samples/e39/corpus.tsv`; `prog/gate-region-buffer.chiral` (`Q`'s want);
  `tools/test/census/gate-reach.chiral` (one entry); new `prog/e265-self-heap.prog`.
- **Change:**
  - `erase.chiral`, the classifier in place of `:69-83`:
    `(data DClass () (dc-carrier) (dc-enum) (dc-transparent) (dc-cell))`;
    `data-class : (List DCtor) -> DClass`, reading the list itself: `nil` is `dc-carrier`;
    every constructor nullary is `dc-enum`; exactly one constructor with exactly one field
    type is `dc-transparent`; anything else is `dc-cell`. `class-of : (List DData) -> Str ->
    (Maybe DClass)` through `find-ddata`. `boxed-of` keeps its name and callers and answers
    true exactly when the first branch's class is `dc-cell`. `all-nullary` stays as
    `data-class`'s helper; `is-enum` goes.
  - `erase.chiral`, the collector: `tp-collect`, a walk over a `Block` answering the
    renaming pairs and the list of every register defined (each `Instr`'s `dst`, each
    branch's `dsts`). A transparent `i-con` adds `(dst, src)` and refuses any `srcs` other
    than one register; a `tt-case` whose first branch's class is `dc-transparent` adds
    `(d, src)` for that branch's one `dst` and refuses a second branch or a second `dst`.
    It recurses into every branch body and the default. `tp-resolve` chases each pair's
    source through the pairs, bounded by their count, so a chain `W2` over `W` over `I64`
    maps both registers to the innermost source. A key defined more than once refuses with
    `erase: register <r> is defined twice under the transparent renaming`.
  - `erase.chiral`, the walk: `erase-fn` runs `tp-collect` and `tp-resolve`, then erases
    `(rmap-block pairs body)`. `erase-instr-onto` gains an `i-con` arm that answers the tail
    unchanged for `dc-transparent` and defers to `erase-instr` otherwise. `erase-instr`'s
    `i-con` arm cases on `class-of` with no wildcard: `dc-enum` to `n-con`, `dc-cell` to
    `n-cona`, `dc-transparent` and `dc-carrier` to an `xi-err` naming the constructor,
    `none` to `xi-err` as `:212` does today. `erase-term`'s `tt-case` arm: a first branch of
    class `dc-transparent` erases to that branch's body and drops the default; every other
    case erases as today.
  - `erase.chiral`, the seam: `field-word-rows : (List Str)` holding `"bover"`;
    `names-transparent? : (List DData) -> (List Str) -> TalTy -> Bool`, true when a
    `tt-data` is `dc-transparent`, or one of its type arguments is, or (for a `dc-cell`
    type) one of its constructors' field types is, the `List Str` the names already
    visited; `seam-offender : (List (Pair Str TalSig)) -> (List DData) -> (Maybe Str)`,
    the first extern that `prim2lib` or `cw-lookup crossing-wraps` lowers, absent from
    `field-word-rows`, whose argument or result types satisfy `names-transparent?`. Its
    text: `extern <op> meets a transparent type at a hand routine: its row must be written
    for the field word (E265)`.
  - `erase.chiral`: `(import "lowering/upper/optimize")` after `:23`; the header's
    `:5-7` states the four classes.
  - `compile-back.chiral`: `back-program` and `back-program-x` call `seam-offender` on the
    table and `DData` list they already build, `(some m)` answering `br-err m` (in
    `back-program-x`, `(pair (br-err m) nil)`); about 8 lines.
  - `bytes.chiral`: `nb-bover-t` loses the two `ti-tcase … true` wrappers and their
    `nil`/`none` closers; the reads of r3 become r1 and of r4 become r2 at `:783`, `:791`
    and `:799`. The header at `:644-651` is rewritten: `Cover` and `Pix` arrive as their
    `Bytes` words (E265), and the routine destructures nothing. The `native-lib` comment at
    `:819-822` keeps its text.
  - `ir.chiral:5-7`: one clause, a one-constructor one-field type is its field's word.
  - `prog/e265-self-heap.prog`: a root supplying its own `compile-main` beside
    `lowering/compile-all`, as `prog/compiler.prog`'s header permits, tracing
    `heap-allocated` before and after `compile-all`. It is a measuring root and imports
    nothing the compiler does not.
  - `gate-reach.chiral`: one `gj-entry` for `prog/e265-self-heap.prog`, its reason that it
    is a measuring root run by hand at this SPEC's step 0 and step 1 and that a phase
    running it would compile the compiler on every suite run, its owner
    `emitted-speed/X1`.
  - `gate-region-buffer.chiral:331`: `Q`'s want set to the sha256 of `q_no_buffer`'s ELF
    under the candidate, with a dated note appended at the file's end as `E273`'s
    (`:557-561`).
- **Order inside the step, each run one at a time through `tools/contain/contain.sh -m
  1024 -t 900` or `bin/chirality`:**
  1. Edit `erase.chiral`, `compile-back.chiral` and `ir.chiral`, leaving `bytes.chiral`.
     Build `C1` with the promoted binary and run Phase 33 with `C1` as the compiler under
     test: mutant MB, `nb-bover-t` still unwrapping, predicted red at G1 to G4 (the tag
     load at r1 reads the mask's length word, compares it with 0, and either takes no arm
     or faults). Record the red set. `C1` is discarded.
  2. Edit `bytes.chiral`. Run the BUILD RULE in full
     ([[working-discipline]]): `C1` from the promoted binary, then `C2`, `C3`, a non-empty
     check before every `cmp`, a stop at `C4`. The change touches emission and seven of the
     fifteen types sit in the blob, so the expected first agreement is `C2 == C3`
     (`docs/definitions/working-discipline.md:35-41`).
  3. With the candidate: every suite subject and the self-compile pass `seam-offender`
     (a refusal here is a hand routine that builds or reads a transparent type, and stops
     the step for a `revisit` of the design); Phase 33 green; `effect-row.sh --record`
     re-records `corpus.tsv`, and the diff moves only `elf-sha256`; `Q` re-pinned from the
     candidate; every foreign needle of §2 counted once in its file; the suite green beside
     step 0's baseline with every subject's output unchanged, Phase 25 alone red and at R6
     alone, R1 to R5 ok, which step 2 closes; `prog/e265-self-heap.prog` built by the
     candidate and run on the same blob, its figure recorded beside step 0's.
  4. Promote.
- **Size:** about 125 lines of `lib/`: `erase.chiral` about 110 (classifier 15, collector
  and resolver 50, the walk's arms 15, seam 30), `compile-back.chiral` 8, `bytes.chiral`
  12 changed and net 6 fewer, `ir.chiral` 1; the self-heap root about 25; `corpus.tsv`
  re-recorded, `Q` re-pinned with a six-line note, one census entry. M.
- **Commit:** one, by pathspec, naming `C2 == C3`, MB's red set and the two self-compile
  figures. The design's size (about 90 lines in `erase.chiral`) did not count the seam
  check, which its §4 owed to this SPEC.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: Phase 90

- **Target:** new `prog/e265-transparent.prog` (the generator), new
  `prog/gate-transparent.chiral` (the judge), new `tools/test/transparent.sh` (the
  driver), new `tools/test/samples/e265/` (the R subjects), one line of
  `tools/test/run-tests.sh`, `tools/test/apply-word.sh` (`E185_BASE_REV`'s default),
  `docs/elements/ledger.md:518`, the roster row in
  `docs/arcs/emitted-speed-arc.md:327`, rows appended at the end of
  `records/emitted-speed-arc.md`.
- **Change:** §4's rows and mutants. The generator imports `prelude/prelude`,
  `lowering/tal/ssa` and `lowering/tal/erase`, builds the C, E and S fixtures as values,
  and prints one line per row; it is built as `compile-main` through
  `tools/test/judge.sh`'s `judge_blob` (`:45`). The judge, built by the promoted binary
  through `judge_build` (`:51`), imports `prelude/prelude`, `prelude/string` and
  `ports/stdio` and reads the generator's lines and the R subjects' lines on stdin, so its
  closure holds no module it judges (`records/author-calls.md:545-546`). The driver
  compiles each R subject with the compiler under test, runs it under `ulimit -s 8192`,
  builds each generator mutant over a scratch `lib/` with one edit refused unless its
  needle matches once (`tools/test/region-buffer.sh:59-67`'s `edit`), and hands the judge
  every line. `run_phase 90 "the transparent one-field type (E265)"   transparent.sh` after
  Phase 81's line, staged alone: the working tree holds an uncommitted line in that file.
  `apply-word.sh`: `E185_BASE_REV`'s default (`:147`) and the header naming it (`:38-41`)
  move to step 1's commit, the commit holding the promoted binary, with a note appended
  below the last command as the seventh move's (`:371-382`): R6 green up to this change
  (step 0) and red only for it (step 1, order 3), the fixture's sizes under both binaries;
  Phase 25 then runs green. The ledger
  row to `built` with the phase named; the roster row to `built`; the `w1` figures before
  and after and the two self-compile figures appended to `records/emitted-speed-arc.md`.
- **Size:** about 450 lines: generator 175, judge 150, driver 95, nine subjects 30, the
  `apply-word.sh` pin and its note about 12. M.
- **Build:** no compiler source changes. The step re-checks that none of its files is in
  `prog/compiler.prog`'s closure and leaves step 1's promoted binary in place.

## 4. Conformance gate

- **Baseline:** Phase 90 does not exist. Every fielded type is a cell: the design's `w1`
  measured `listW` at 40,008 B, `listI64` at 24,008 B and `closure` at 16,000 B for 1,000
  elements on 2026-11-07, and step 0 re-reads them on the promoted binary.
- **Expected:** Phase 90 green with every row `ok` and each mutant's red set as predicted.
  - **C, the classifier** (`data-class` on literal constructor lists): C1 `nil` reads
    `carrier`; C2 two nullary constructors read `enum`; C3 one nullary constructor reads
    `enum`; C4 one constructor of one field reads `transparent`; C5 two constructors of one
    field each read `cell`; C6 one constructor of two fields reads `cell`; C7 one fielded
    and one nullary constructor read `cell`.
  - **E, erasure** (`erase-fn` on hand-built typed `TFn`s and `DData`, the generator
    printing each result's count of `n-cona`, `n-con` and `n-case`, and the register its
    `n-ret` reads): E1 `r1 = i-con W w [r0]; t-ret r1` erases to no node and `n-ret 0`;
    E2 a `tt-case` on `W` in r0 binding r1 and returning r1 erases to `n-ret 0` with no
    `n-case`; E3 `W2` over `W` over `I64`, built in two `i-con`s and taken apart in two
    nested cases, erases to `n-ret 0` with no `n-case` and no node; E4 a two-field `P`
    built from r0 and r1 erases to one `n-cona` and `n-ret 2`; E5 `S` with `s1 (x I64)` and
    `s2 (y I64)` erases `s1`'s `i-con` to one `n-cona`; E6 a case on `W` with its branch and
    a default holding an `i-const` erases to `n-ret 0` with no `n-case` and no `n-const`;
    E7 a case on `W` with a default alone erases to one `n-case`, `boxed` false; E8 a
    function defining the key of a transparent `i-con` again by `i-const` is refused with
    the step 1 text naming the register; E9 an enum constructor erases to one `n-con`.
  - **S, the seam** (`seam-offender` over the live `prim2lib-table` and `crossing-wraps`):
    S1 `bover` at the prelude's signature with `Cover` and `Pix` transparent reads `none`;
    S2 `str->bytes` stated at `(talsig (cons (tt-data "W" nil) nil) (tt-bytes))` reads
    `some "str->bytes"`; S3 `buf-new` stated returning a constructorless `Buf` reads
    `none`; S4 `be-peek` stated returning a two-constructor sum one of whose fields is `W`
    reads `some "be-peek"`; S5 `str->bytes` stated at `(tt-data "List" (cons (tt-data "W"
    nil) nil))` reads `some "str->bytes"`; S6 `read`, a `crossing-wraps` row and no
    `prim2lib-table` row, stated returning `W`, reads `some "read"`; S7 `secret-reveal`,
    which no row lowers, stated returning a one-constructor one-field `RevealR`, reads
    `none`.
  - **R, end to end** (subjects in `tools/test/samples/e265/`, compiled by the compiler under
    test, each loop 1,000 iterations with `heap-allocated` read around it, every checksum
    500,500 unless stated): R1 a `(List W)` built and summed allocates what the same list
    over `I64` allocates; R2 `mkw` passed as a value and called through `$apply` allocates
    0 B in the loop; R3 a `(List W2)` of `W2` over `W` over `I64` allocates what R1's `I64`
    list allocates; R4 `(data BH () (bh (1 b Backend)))` wrapping `backend-open`'s handle,
    unwrapped by a case and consumed once by `be-peek` and `backend-close`, compiles, prints
    the base string and exits 0; R5 `(data R () (r (kids (List R))))` building a complete
    binary tree of depth 10 counts 2,047 nodes; R6 a case on `W` with its arm and a `_` arm,
    summed over the loop, and a case with `_` alone answering 7, both print as stated; R7 a
    program whose one lambda captures one `I64`, applied through a higher-order function in
    the loop, prints its checksum, its allocation recorded; R8 a `(List P)` of two-field `P`
    allocates R1's `I64` list plus 24,000 B and a `(List S)` plus 16,000 B, a cell of
    `8 * (1 + fields)` B each (`lib/lowering/x64/mach.chiral:515-517`). Every R subject
    prints the same checksums under the pre-step binary at step 0.
- **Named phase:** Phase 90, `tools/test/transparent.sh`, judged by
  `prog/gate-transparent.chiral`.
- **Mutants, each run:** ten generator mutants, each the generator rebuilt over a scratch
  `lib/` with one edit to `erase.chiral`, plus MB and the R rows' mutant, which are runs of
  compilers the build produces anyway.
  - MW, `data-class` answering `dc-transparent` for one constructor of one or two fields:
    C6 red; E4 red, the collector refusing two sources.
  - MR, the collector adding no pair at a transparent case: E2 red (`n-ret 1`, the field
    register unbound), E3 red.
  - MT, `nil` read as `dc-transparent`: C1 red, S3 red.
  - MN, `nil` read as `dc-enum`: C1 red. No erasure row can see it, since a constructorless
    type has no `i-con` and no case arm (design §2).
  - MC, `data-class` reading the first constructor's field count alone: C5 and C7 red, E5
    red.
  - MS, `seam-offender` answering `none`: S2, S4, S5 and S6 red.
  - MF, `field-word-rows` emptied to `nil`: S1 red (`some "bover"`), the listed row's
    exemption convicted.
  - MQ, `seam-offender` asking `prim2lib` alone, the `cw-lookup` half dropped: S6 red.
  - MX, `seam-offender` skipping the lowered test, every extern in the table weighed: S7
    red.
  - MD, the collector's defined-twice refusal removed: E8 red, `erase-fn` answering
    `xf-ok`.
  - MB, `nb-bover-t` left unwrapping: Phase 33 red at G1 to G4, run at step 1, order 1.
  - The pre-step binary as the compiler under test: R1, R2 and R3 red with the design's
    figures, run at step 0.
  - Each red set is predicted in the judge and compared, as Phase 61's are.
- **Beside the phase:** every other phase green beside step 0's baseline, Phase 33 among
  them, every suite subject's output unchanged, Phase 58's N61 green against the
  re-recorded `corpus.tsv`, Phase 61 green against the re-pinned `Q`, Phase 25 green
  against the moved base revision after step 2, and the registration witness green with
  the self-heap root listed.
- **Done when:** Phase 90 is green with MW, MR, MT, MN, MC, MS, MF, MQ, MX and MD each
  reading its predicted red set, MB's and the pre-step binary's red sets are in step 1's
  commit, Phase 25's R6 red set (R6 alone) is in step 2's note, the self-compile's
  `heap-allocated` before and after is in `records/emitted-speed-arc.md`, and the promoted
  binary came out of a build that reached `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `X3`'s candidate predicate, "one field or more"
    (`docs/arcs/parts/emitted-speed-X3.md:233-234`). `E264` has no SPEC; it builds after
    this element and reads `data-class`'s `dc-cell` for its products, so the rule has one
    home. Design question 8 lets either build second; this SPEC's order puts `E264` second.
  - The quantity-0 field taking a word (design question 5, probe `w2`); the owed erasure
    bank shard carries it.
  - The erasure bank's shard for the unboxed product, owed once this element builds
    (design §2; `E263`'s SPEC residue): [[banks/erasure]], through `doc.py`.
  - `secret-reveal` has no lowering row; a row added later meets `seam-offender`, and
    joining `field-word-rows` is where its routine is written for `RevealR`'s field word.
  - `E82`'s word row states "at least one constructor, all nullary" over surface `Term`s
    (its SPEC `:276`) while `data-class` states it over `DData`; the two read different
    levels and stay two statements until a shared home is designed.
- **Follow-on:** `E264` (`emitted-speed/X3`), which reads the classifier. Requirement 8's
  first half (`docs/arcs/emitted-speed-arc.md:322`) is R1 and R2.
- **Related:** [[arcs/parts/emitted-speed-X1]], [[arcs/emitted-speed-arc]],
  [[goals/emitted-speed]], [[banks/erasure]], [[benchmarks/OPT-CANDIDATES-2026-09]],
  `docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md`,
  `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`,
  `records/findings.md` `FD-153`, `FD-156`; `E82`, `E200`, `E256`, `E259`, `E263`, `E264`,
  `E266`, `E273`, `E280`, `E284`.

## 6. SPEC audit, 2026-11-08

Read against the working tree at `6a955832` with other lanes' uncommitted hunks. No
phase, build or lint ran; static reads and greps only.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `erase.chiral`, `compile-back.chiral`, `ssa.chiral`, `lower.chiral`, `check.chiral`, `emit-core.chiral`, `mach.chiral`, `compile-emit.chiral`, `compile-all.chiral` and doc citation opened and holds. FIXes: `bytes.chiral` re-pinned one line up after `E273` (`6d9fcd28`); `back-program-x` `:427-430` to `:427-431`, its `datas` binding at `:431`; the renamer `:199-230` to `:199-229`; Phase 81's line `:418` to `:419` in the working tree |
| 2 | Code-forces honesty | the seam check is within the design: Shape B's Forbids ends "the SPEC owes the check that says so at the seam" (`docs/arcs/parts/emitted-speed-X1.md:249`), and `FD-156` §6 (c) calls it "X1's stated consequence and its owed SPEC check" (`records/findings.md:5198`). The ledger row's Check (`docs/elements/ledger.md:518`) names no seam clause; that edit is the session's. FIXes: "No other gate pins an image hash" missed two, Phase 25's R6 base revision (`tools/test/apply-word.sh:147`) and Phase 61's `Q` (`prog/gate-region-buffer.chiral:331`), both moved by `E273` step 2 (`4d82c946`) for the same cause, now in §2, step 1 and step 2. `E280` edits `back-program` and `back-program-x` as well as `:225-254` (`E280-pass-set-grade-SPEC.md:78`, `:142-144`); stated, with the shared foreign needles. A row for every foreign needle in the three files added. `prog/zero-subject.chiral` added to the namespace row. The self-heap root would redden the registration witness's G9 at step 1; one census entry added |
| 3 | Plan sizing | step 1 one commit carrying the build rule, its expected first agreement `C2 == C3` correct for an emission change reaching the blob; step 2 one commit, no compiler source. The `Q` re-pin rides step 1, since it is a sha of an ELF; the base revision rides step 2, since it names step 1's commit |
| 4 | Gate soundness | every mutant is run, the generator ones over a scratch `lib/` with a counted needle. FIXes: no row read the `crossing-wraps` half or the lowered test of `seam-offender`, and no mutant convicted S1 or E8; S6 and S7 and mutants MF, MQ, MX and MD added, MS's red set extended to S6. Each red set derives from the plan: MF {S1}, MQ {S6}, MX {S7}, MD {E8} |
| 5 | Residue | every `E#` named is minted; `E264` has no SPEC, as stated |

**Build order.** `E263`, then this element, `E266` either side, then `E264`, holds:
`E263`'s pinned lines move under this element and the second carries the other's forms
(§2, the `E263` row); `E266` shares no source file. `corpus.tsv` is re-recorded whole from
the compiler under test by `effect-row.sh --record`, and `Q` and the base revision are read
off the promoting candidate and commit, so whichever of the two lands second re-records and
re-pins over the first with nothing to merge. `E266`'s audited SPEC re-records `corpus.tsv`
(its step 2) and carries no step for Phase 25's base revision or Phase 61's `Q`, which its
stub moves in every image; `records/lenses/problems.md` PRB-178 records that.

**Another session's elements.** `E284` re-takes its needles by count at its step 0, and its
three `erase.chiral` needles lie in `op-parse`, which step 1 does not edit or repeat; if it
lands first, step 1 builds its probe, whose closure gains `optimize.chiral`'s names, all of
them already beside `compile-front`, `x64/mach`, `stdio` and `fd` in the compiler's closure
or `prog/optimizer-census.prog`'s. `E280` and this element edit the same two functions on
different lines and each re-reads before editing.

**Prior art.** `FD-156` pins the four sources and its §6 (b) and (c) carry the seam check;
the audit ran no new query.

**Not verified here.** No red set was measured: MB's, the pre-step binary's and the ten
generator mutants' are derived. Whether any extern in the compiler's closure reaches a
transparent type through a cell type's field is left to step 1's own run, which stops on a
refusal; the static claim covers direct naming only.
