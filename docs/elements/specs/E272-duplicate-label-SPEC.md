---
element: E272
slug: duplicate-label
title: **Every label the emitted image defines is defined once**
design: arcs/parts/lowering-and-emit-LE36.md
status: audited
updated: 2026-11-07
---

# E272 SPEC: **Every label the emitted image defines is defined once**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE36.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** the assembler's label table inserts each label with `m-insert-new`,
  and a label it already holds comes back from `assemble` as a value. `emit-elf-m` turns
  that value into `elf-err`, rendered
  `duplicate label (the emitter defines this label for itself): <l>`, and
  `zero-subject.chiral` refuses on it too. A def named any of the six labels `x-fin` defines
  (`heapptr`, `heapbase`, `heapend`, `heapreserve`, `arena-grow`, `nb-heap-allocated`), or
  named `$lit0` or `$b0`, is refused at `chirality check` with that line. PRB-131's fixture
  moves into Phase 12's reject group under a `; want:` line. A new native Phase 70 refuses it
  and seven more collisions, runs its control, keeps `first-dup-go`'s message on its own
  case, and runs three compiler mutants. A program whose labels are unique emits the same
  bytes as today.
- **Chosen shape:** Shape D, the table refuses, as a value (design §5). The design rejected
  Shape C because a halt inside `assemble` ends `run-src` and skips `compile-all`'s retry
  (`lib/evidence/test-floor.chiral:142-145`, `lib/lowering/compile-all.chiral:51-64`).
  Shape E leaves `prog/zero-subject.chiral:99` open, Shape A misses `$lit0` and `$b0`, and
  Shape B changes the surface. `first-dup-go` stays, unchanged (design §5, question 2).
- **The message, settled here (audit residue R1).** The design's text, "an object def
  takes a label the emitter defines", would be wrong for a linked runtime routine named
  after a `fin` label or spelled `$…`. No such routine exists today (audit §7), but the
  text would still be false the day one does. The rule names only what holds wherever it
  fires. On `emit-elf-m`'s path `first-dup-go` has already refused every pair of `TIFn`
  labels (`lib/lowering/compile-emit.chiral:391-392`). So any duplicate the table finds
  includes at least one label the emitter places itself: a `fin` label, a `$lit<i>` or a
  `$b<n>`. The other definition can be an object def, a runtime routine or a second
  emitter label, and the message does not name it. Classifying it would mean tagging the
  `Asm` list in `place`, which design §5 question 4 declined. The catalog row
  (`docs/elements/catalog.md:703`) and the ledger row (`docs/elements/ledger.md:525`) carry
  the design's text, and step 3 rewrites both to this one.
- **Non-goals:**
  - `first-dup-go`'s message and its split are `lowering-and-emit/LE18`'s (`E154`). Phase 18's
    `M13` (`tools/test/pretty.sh:572-577`) is unchanged.
  - Mangling labels by owner (`LE18`), whether `$` is legal in a surface name (`LE18`, design
    question 5), and moving the cells to an RW segment (`LE15`, `E34`) are out of scope.
  - `lib/memory/arena.chiral:37`'s `arena-grow` is not touched (design question 6). The
    module fails to load first.

## 2. What the code forces

Read 2026-11-07 in the working tree. The session's opening `git status` lists no edit to
`asm-reloc.chiral`, `emit-core.chiral`, `x64/emit.chiral`, `compile-emit.chiral`,
`prog/zero-subject.chiral`, `lib/prelude/map.chiral`, `prog/gate-test-floor.chiral` or
`tools/test/test-floor.sh`. It does list edits by other sessions to
`lib/lowering/tal/sys.chiral`, `lib/lowering/tal/target-linux.manifest`,
`lib/runtime/proc.chiral`, three `lib/evidence/` files and `tools/test/run-tests.sh`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/mach/asm-reloc.chiral:68-74`, `offs->tree` | swap `m-insert` for `m-insert-new` and refuse on `none` | `m-insert-new` returns `(Maybe (Map K V))`, and its `eq` arm answers a bare `none` that carries no key (`lib/prelude/map.chiral:113-127`, `:124`). `offs->tree` holds `l` at the insert (`:73`) | constrains: `offs->tree` returns its own two-armed sum carrying `l`, so the build adds two data declarations where design §4 counted one |
| `asm-reloc.chiral:161-166`, `assemble` | returns a sum: the bytes and offsets, or the label | `assemble` builds `offs` with `place`, the tree with `offs->tree`, then `materialize` (`:163-166`). No name in `lib/` or `prog/` uses `AsmR`, `asm-ok`, `asm-dup`, `TblR`, `tbl-ok` or `tbl-dup` (grep, 2026-11-07) | agrees: on the duplicate arm `materialize` is never called, as the design's rule says |
| `asm-reloc.chiral:56-58`, `:63-66` | the premise comment rewritten | `:56-58` says `emit-elf` refuses duplicates. `:66` says the returned list is read by "compile-emit + the python harness", and no Python harness reads it | constrains: both comments are rewritten in step 1 |
| `lib/lowering/mach/emit-core.chiral:562-579` | three signatures pass the sum through | `emit-with`, `emit-with-peep` and `emit-with-param` each end in `(assemble …)` in tail position, with the result type `(Pair Bytes (List (Pair Str I64)))` written in each signature | agrees: three signature edits and no body change |
| `lib/lowering/x64/emit.chiral:8-15` | three entries pass it through | `emit-truthful`, `emit` and `emit-param` each tail-call an `emit-with-*`. A grep of `lib/`, `prog/` and `tools/` finds no caller of `emit-truthful` or `emit-param` | agrees: three signature edits. The two uncalled entries change type with no caller to follow |
| callers of `assemble` and `emit` | seven signatures and two case sites (audit §7) | grep: `assemble` at `emit-core.chiral:564`, `:572`, `:578`; `emit` at `compile-emit.chiral:394` and `prog/zero-subject.chiral:99` alone (the `emit` in `tools/test/samples/e173_matcher.prog:198` is a local) | agrees |
| `compile-emit.chiral:394-410`, `emit-elf-m` | the duplicate arm answers `elf-err` | `(case (emit image …) ((pair code offs) …))`, one arm. The arm's closing parentheses end the whole `let` nest at `:410` | constrains: the existing arm's pattern becomes `((asm-ok code offs)` with its body and closers byte-identical, and the new arm goes before it on its own line |
| `compile-emit.chiral:14`, `:153`, `:159-161` | none named | three comments state that `emit` returns `(Pair Bytes offsets)` and that `elf-err` means a missing entry label | constrains: rewritten in step 1. A comment edit counts as a change |
| `prog/zero-subject.chiral:97-102`, `zs-elf` | refuses on the duplicate arm | `zs-elf` is `=>`, imports `ports/stdio`, which declares `trace` (`lib/ports/stdio.port:12`), and answers `0` after `put` | agrees: the new arm writes the message with `trace` and answers `1`. No fixed subject in the file reaches it, see §5 |
| `lib/evidence/test-floor.chiral:142-145`, `compile-all.chiral:58-64` | callers keep reporting a failed build | both read `elf-err` through `ca-err`. `prog/compiler.prog:20` turns `ca-err` into `trace` and exit 1 | agrees: `chirality check` refuses with exit 1 and the message on stderr |
| `lib/lowering/x64/mach.chiral:543-601`, `x-fin` | six labels, after all code | the `a-label` order is `arena-grow`, `nb-heap-allocated`, then after `(a-align 4096)` `heapptr`, `heapbase`, `heapend`, `heapreserve` (`:545`, `:573`, `:585`, `:589`, `:593`, `:597`) | agrees. `place` conses, so `heapreserve` is the first label `offs->tree` inserts. §4's M3 names a label of its own so that its red set does not rest on that order |
| the emitted bytes of a program that compiles today | unchanged (design §4, Shape D costs) | `place` and `mat-chunks` are unchanged. A unique label set takes `m-insert-new`'s `some` arm at every step, and `materialize` reads the tree only through `m-lookup` | agrees: no emitted byte moves, and the promotion should converge at `C1 == C2` |
| Phase 12, `tools/test/test-floor.sh:41-44`, and `prog/gate-test-floor.chiral` | the punch fixture moves under the element | the reject group is every `*_reject_*.prog` under `tools/test/samples/` (`:43`), and each row is `chirality check` read on exit and needle (`gtf-rej-row`, `prog/gate-test-floor.chiral:303-324`). The run group reads only `e168_*` and `e170_*` (`:41-42`). The `punch` group reads only `punch/reject_*.prog` (`:44`). `gtf-known-accept` (`:229-237`) lists `reject_*` names alone | constrains: the refused fixture can join the reject group by a rename, as `E271` moves its own (`docs/elements/specs/E271-refine-empty-SPEC.md`, step 1). The control has no Phase 12 slot and goes under Phase 70. No `gtf-ka` row names either fixture, so none is removed |
| the phase number, `tools/test/run-tests.sh:405-413` | design §6 named its own phase | `run_phase` lines run to 61. `E269`, `E270` and `E271` claim 67, 68 and 69 in their SPECs. A grep of `docs/elements/specs/` and `tools/test/` finds no claim on 70 | constrains: Phase 70 |
| `tools/test/run-tests.sh` in the working tree | none named | `run_phase 46` (`:407`) is an uncommitted line for the untracked `tools/test/peel-index.sh` (the session's `git status`) | constrains: step 2's commit takes `run-tests.sh` only after that line lands or is removed (step 0) |
| the promotion's blob | none named | `chirality_blob_file "lib:prog" prog/compiler.prog` reads the working tree whole (`docs/definitions/working-discipline.md:26-28`), so the uncommitted `lib/` edits above would ride into the promoted binary | constrains: step 0 stops while another session's `lib/` or `prog/` edit is uncommitted |
| a native gate | the gate's judgment half in chirality | `records/author-calls.md:546` rules that every new gate is chirality with no shell transition. `tools/test/linear-record.sh` is the form: a front end that builds the inputs and the mutant compilers, and a judge on `lib/evidence/gate-judge.chiral` whose `gj-run` reads exit, stdout and stderr (`:130-131`) | agrees |

- **Constraints carried into §3:** two sums; the existing case arm in `emit-elf-m` byte-identical
  under a new pattern; five comments rewritten; Phase 70; the control moves under Phase 70
  and the refused fixture moves into Phase 12; the `run-tests.sh` and blob preconditions.
- **The gate goes past design §6's two mutants.** Design §6 names C1, the control, with no
  mutant that would turn it red. `records/author-calls.md:549` treats a row with no mutant
  run against it as gated but unproven. §4 therefore adds M3, a table that refuses on every
  insert, which turns C1 red and shows that the rows read the label. The rule, the rows, M1
  and M2 are design §6's, and only the message is reworded (§1).
- **Refusals:** none. The status stays `draft`.

### Prior art

Design §2 states it, and this run adds nothing to the rule. C requires one external
definition per used identifier (`CN1570:8733`). It keeps the implementation's own names
apart by reserving spellings (`CN1570:10049-10050`) and leaves a program that defines one
undefined (`CN1570:10064-10066`), all pinned under FD-40. That undefined behaviour is
today's P1, P9, G2, G4 and H1. CWE 694, "Use of Multiple Resources with Duplicate
Identifier" (`CVCWECSV:592`, FD-81), names P1's mechanism. A grep of `records/findings.md`
for "multiple definition", "already defined" and "duplicate symbol" matches nothing. The
assembler's and linker's refusal of a symbol defined twice is pinned since at FD-163
(`records/findings.md:5315`): `as` and `llvm-mc` refuse at assembly, `ld` and `lld` at
link, and `ld` silently replaces a program's `_edata`, `__bss_start` and `_end`.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 changes compiler
> source but leaves the bytes it emits alone (§2, the emitted bytes), so its promotion
> should converge at `C1 == C2`. Here `C1 == C2` is also the byte check on the largest
> image in the tree: `C1` is the compiler blob assembled by the old table and `C2` the same
> blob assembled by the new one. A `C2 == C3` agreement would mean emission moved, which
> contradicts §2. Stop and report it with the sizes and the first differing char.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - No uncommitted edit by another session under `lib/` or `prog/`. At this run's start
    `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/target-linux.manifest`,
    `lib/runtime/proc.chiral`, `lib/evidence/{gate-judge,host-stop,test-floor}.chiral`,
    `prog/samples/a5_proc_spawn.prog` and `prog/shilpa/turn.chiral` carry one. The blob
    takes the tree whole. Until those land, stop and report, with nothing written.
  - `tools/test/run-tests.sh` carries no uncommitted line that is not this element's
    (`run_phase 46`, `:407`, at this run's start).
  - Phase 70 is still free: no `run_phase 70` in `run-tests.sh` and no SPEC claiming it. If it
    is taken, use the next free number and say so.
  - `tools/test/samples/e272_reject_def_named_heapptr.prog`, `tools/test/samples/e272/`,
    `tools/test/duplicate-label.sh` and `prog/gate-duplicate-label.chiral` do not exist.
  - Re-run the audit's census: no `ti-fn "…"` under `lib/lowering/` names a `fin` label or
    begins with `$`, and the only `a-label` sites in `lib/lowering/` are `emit-core.chiral`
    and `x-fin`. If either has moved, the message's claim in §1 needs re-reading before step 1.
  - Write §4's ten row sources in the scratchpad and run each on the promoted binary with
    `(ulimit -s unlimited; bin/chirality check FILE)` and `run FILE`. R1 to R8 pass `check`.
    C1 prints `alloc 42` and exits 20. C2 is refused with
    `duplicate label (an object def collides with the linked runtime): nb-bcat`. R1 run
    prints nothing and exits 1 (P1).
  - Save the `gate-check` baseline at the base commit.
- **Size:** 0 lines.

### Step 1: the table refuses, the refusal reaches every caller, the fixture moves
- **Targets and change:**
  - `lib/lowering/mach/asm-reloc.chiral`:
    - The comment at `:56-58` becomes: the cons builds the list in placement order
      reversed, and uniqueness is checked where the list becomes the table, in
      `offs->tree`. At `:63-66`, "compile-emit + the python harness" becomes "`emit-elf-m`
      and `zero-subject`".
    - Before `offs->tree`, the table's sum, then `offs->tree` replaced:
      ```
      ; E272: each label enters the table once. A label already held comes back
      ; as a value, so every caller of `assemble` reports it where it reports a
      ; failed emit; the table never keeps one definition and drops the other.
      (data TblR () (tbl-ok (t (Map Str I64))) (tbl-dup (label Str)))
      (def offs->tree (-> (List (Pair Str I64)) (Map Str I64) TblR)
        (lam (xs acc)
          (case xs
            (nil (tbl-ok acc))
            ((cons p rest)
              (case p ((pair l o)
                (case (m-insert-new Str I64 str-cmp l o acc)
                  ((some t) (offs->tree rest t))
                  (none (tbl-dup l))))))))))
      ```
      The needles `(case (m-insert-new Str I64 str-cmp l o acc)` (M1) and
      `((some t) (offs->tree rest t))` (M3) each occur once in the file.
    - Before `assemble`, the result sum, then `assemble` replaced:
      ```
      (data AsmR () (asm-ok (code Bytes) (offs (List (Pair Str I64)))) (asm-dup (label Str)))
      ; assemble a chunk list into (machine code, label offset table), or the
      ; first label it finds defined twice
      (def assemble (=> (List Asm) AsmR)
        (lam (xs)
          (let (offs (place xs 0 (the (List (Pair Str I64)) nil)))
            (case (offs->tree offs (m-empty Str I64))
              ((tbl-dup l) (asm-dup l))
              ((tbl-ok tree) (asm-ok (materialize xs 0 tree) offs))))))
      ```
  - `lib/lowering/mach/emit-core.chiral:562`, `:570`, `:576`: each signature's result
    `(Pair Bytes (List (Pair Str I64)))` becomes `AsmR`. Bodies unchanged.
  - `lib/lowering/x64/emit.chiral:8`, `:11`, `:14`: the same three result types become
    `AsmR`.
  - `lib/lowering/compile-emit.chiral`:
    - At `:394-395`, `((pair code offs)` becomes `((asm-ok code offs)`. Before it, on a
      line of its own:
      `((asm-dup l) (elf-err (str-cat "duplicate label (the emitter defines this label for itself): " l)))`.
      Every closing parenthesis at `:410` is unchanged. The needle
      `(first-dup-go image nil)` (M2) occurs once in the file.
    - The comments at `:14` and `:153` name `AsmR` in place of the pair. The one at
      `:159-161` adds the duplicate label to what `elf-err` carries.
  - `prog/zero-subject.chiral:99-102`: `((pair code offs)` becomes `((asm-ok code offs)`,
    and before it goes
    `((asm-dup l) (do (trace (str-cat "duplicate label: " l)) 1))`. The text is shorter than
    `emit-elf-m`'s because `zs-elf` runs no `first-dup-go`, so a duplicate there can be two of
    its own `TIFn`s, and §1's claim that one side is the emitter's would not hold.
  - The fixture's move into Phase 12:
    `tools/test/samples/punch/runs_def_named_heapptr.prog` moves to
    `tools/test/samples/e272_reject_def_named_heapptr.prog`. That path is inside the reject
    glob and outside the punch one (`tools/test/test-floor.sh:43-44`). The file gains two
    header lines above its imports:
    `; E272: a def named after a label the emitter defines is refused (PRB-131).` and
    ``; want: exit 1, `duplicate label (the emitter defines this label for itself): heapptr` ``.
    Its four program lines are byte-identical. `prog/gate-test-floor.chiral` is not edited,
    because no `gtf-ka` row names either punch fixture (§2). `punch/README.md` describes the
    naming scheme and lists no file, so it is not edited either.
- **Why the move rides with the promotion:** before the rule, the renamed fixture passes
  `check` and Phase 12's reject row turns red (`gtf-rej-row`, `:303-324`). After the rule,
  leaving it in `punch/` means no phase reads it. The control does not move here. It moves
  in step 2 with the phase that reads it.
- **Check:** promotion, `C1 == C2`, each artifact non-empty before its `cmp`. Under the
  candidate (`CHIRALITY_COMPILE`): Phase 7 green, since any root under `lib/` or `prog/`
  holding a duplicate would now be refused; Phase 12 green, with the moved fixture refused
  on its `; want:` line and the nine `gtf-ka` rows unchanged; Phase 18 green with `M13`
  still reading `first-dup-go`'s message; Phase 56 (`zero-contract.sh`, `zero-subject.chiral`'s
  only reader) green; Phase 2 green, since `run-src` reaches `emit-elf-m`; every other
  phase as the step 0 baseline.
- **Size:** M. Compiler source about 30 lines in 5 files: `asm-reloc` 22, `emit-core` 3,
  `x64/emit` 3, `compile-emit` 1 plus 3 comments, `zero-subject` 1. One fixture moved with
  2 header lines. Commit 1.

### Step 2: Phase 70
- **Targets:**
  - `prog/gate-duplicate-label.chiral`, new: a raw entry module on
    `lib/evidence/gate-judge.chiral` in the form of `prog/gate-linear-record.chiral`, entry
    `gate-duplicate-label-main`, with §4's rows and mutants listed in its header.
  - `tools/test/duplicate-label.sh`, new: its front end in the form of
    `tools/test/linear-record.sh`, using the same `edit` (needle once, file changed), `blob`
    and `judge_build`. It resolves the ten row sources under `lib:prog` with nothing
    appended, since each defines its own `compile-main` (a second one fails
    `duplicate label`, `tools/test/linear-record.sh:14-16`). It builds the M0 to M3
    compilers from `prog/compiler.prog` over scratch `lib/` copies and hands the judge
    their paths and the blob paths as lines. The rows import `prelude/prelude` and
    `ports/stdio` and the mutants edit only the compiler, so one set of blobs serves every
    compiler.
  - The samples, each the four lines of PRB-131's fixture with the def and its one call
    renamed:
    - `tools/test/samples/punch/control_def_renamed_heapptr.prog` moves to
      `tools/test/samples/e272/c1_hp_ctl.prog`, byte-identical.
    - New: `tools/test/samples/e272/r2_heapbase.prog`, `r3_heapend.prog`,
      `r4_heapreserve.prog`, `r5_arena_grow.prog`, `r6_nb_heap_allocated.prog`,
      `r7_lit0.prog` (def `$lit0`), `r8_b0.prog` (def `$b0`) and `c2_nb_bcat.prog`
      (def `nb-bcat`).
    - None is named `*_reject_*`, so Phase 12 does not read them. Phase 7 reads only `lib/`
      and `prog/`.
  - `tools/test/run-tests.sh`, after the last phase line:
    `run_phase 70 "a label the emitter defines is refused as a def (E272)" duplicate-label.sh`.
    `registration.sh` reads the new script. If its reach census moves, record the move with
    `--record`.
- **Check:** Phase 70 green with M0 to M3 pinned. Registration witness green. Every other
  phase as after step 1. No compiler source changes, so there is no promotion.
- **Size:** M. About 110 lines of judge, 70 of front end, and 9 samples of 4 lines (one
  moved). Commit 2.

### Step 3: the tree reads the change
- **Targets:** `docs/elements/ledger.md:525` to `built`, naming Phase 70, with its check
  rewritten to §4's rows and mutants and the message to §1's text.
  `docs/elements/catalog.md:703`: the message changes to §1's text. The roster row
  `lowering-and-emit/LE36` (`docs/arcs/lowering-and-emit-arc.md:313`) to `built`. PRB-131's
  `state:` and `evidence:` lines (`records/lenses/problems.md:1836`, `:1843`) are edited in
  place with no line added. The evidence moves to
  `tools/test/samples/e272_reject_def_named_heapptr.prog`,
  `tools/test/samples/e272/c1_hp_ctl.prog` and Phase 70, and `compile-emit.chiral:369`
  becomes `:399` (audit residue R4, PRB-131's part). A row is appended at the end of
  `records/lowering-and-emit.md` with the promotion's sizes and the three mutants' red sets.
  The arc's own repoints (`:361`, `:369`, requirement 5's `:304-305`) stay the session's
  (audit residue R4).
- **Size:** S, docs only. Commit 3.

**Totals:** four steps, three commits, one promotion, at step 1. Compiler source is about 30
lines over 5 files, against design §6's estimate of about 33 over the same 5. The gate is
about 216 lines against §6's 90 plus 32. The difference is the front end, the judge's
mutant machinery and M3.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0. Phase 12 green without the
  fixture. `tools/test/duplicate-label.sh` and `prog/gate-duplicate-label.chiral` absent.
  On the base binary, R1 to R8 compile, R1 runs silent to exit 1, R3 and R5 break once the
  arena grows (G2, G4), and R6 captures the crossing (H1).
- **Expected:** Phase 70 green on one line, every row `ok`, and every mutant's red set as
  pinned. Phase 12 green with `e272_reject_def_named_heapptr.prog` refused on its `; want:`
  line. Phase 18 unchanged. Every other phase as the baseline.
- **Named phase:** 70,
  `run_phase 70 "a label the emitter defines is refused as a def (E272)" duplicate-label.sh`.
- **Form:** every verdict is a row of `prog/gate-duplicate-label.chiral`, built by
  `judge_build` with the promoted binary and run as the front end's last command
  (`records/author-calls.md:546`). Its import closure holds none of `lowering/mach/asm-reloc`,
  `lowering/compile-emit` and `prelude/map`. The judge compiles each blob with each compiler
  as a child through `gj-run`, reading exit and stderr. For C1 it also runs the ELF and reads
  exit and stdout. `D` below is the needle
  `duplicate label (the emitter defines this label for itself): `, and a refused row
  matches `D` followed by its own label. A bare `duplicate label` does not count, because
  that prefix is `first-dup-go`'s too.

| row | sample | verdict |
|---|---|---|
| R1 | `tools/test/samples/e272_reject_def_named_heapptr.prog`, a def `heapptr` (PRB-131) | refused, exit 1, stderr holds `D` + `heapptr` |
| R2 | `e272/r2_heapbase.prog` | refused, exit 1, `D` + `heapbase` |
| R3 | `e272/r3_heapend.prog` (G2) | refused, exit 1, `D` + `heapend` |
| R4 | `e272/r4_heapreserve.prog` | refused, exit 1, `D` + `heapreserve` |
| R5 | `e272/r5_arena_grow.prog` (G4) | refused, exit 1, `D` + `arena-grow` |
| R6 | `e272/r6_nb_heap_allocated.prog` (H1) | refused, exit 1, `D` + `nb-heap-allocated` |
| R7 | `e272/r7_lit0.prog`, a def `$lit0`; the program interns `"alloc "` and `"\n"`, so `$lit0` is placed (P9) | refused, exit 1, `D` + `$lit0` |
| R8 | `e272/r8_b0.prog`, a def `$b0`; `native-lib` leads the image and its first case takes `$b0` (P10) | refused, exit 1, `D` + `$b0` |
| C1 | `e272/c1_hp_ctl.prog`, PRB-131's control (P2) | compiles; the ELF prints `alloc 42` and exits 20 |
| C2 | `e272/c2_nb_bcat.prog`, a def `nb-bcat` (P8) | refused, exit 1, stderr holds `duplicate label (an object def collides with the linked runtime): nb-bcat` and not `D` |

**The mutants.** Each is a literal patch to one module of a scratch `lib/`, refused unless
its needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`), and each
is a compiler built from `prog/compiler.prog` over that `lib/` and run over every row. If an
edit is refused, the front end hands in the base source as that mutant's, and the judge
reads it red. The judge asserts each mutant's source differs from the base, runs M0 green on
every row, and pins each mutant's full red set. The first green run records each set. If a
recorded set differs from the prediction below, it is reported with each row's cause before
it is pinned. A mutant whose red set is empty fails the phase.

| mutant | module | patch | predicted red set |
|---|---|---|---|
| M0 | none | a compiler built by the mutants' path over an unedited scratch `lib/` | empty |
| M1 | `lowering/mach/asm-reloc.chiral` | `(case (m-insert-new Str I64 str-cmp l o acc)` becomes `(case (some (m-insert Str I64 str-cmp l o acc))`: today's replacing insert | R1 to R8: each compiles, exit 0 |
| M2 | `lowering/compile-emit.chiral` | `(first-dup-go image nil)` becomes `(first-dup-go nil nil)`: the function-label refusal emptied | C2: refused by the table with `D` + `nb-bcat` in place of `first-dup-go`'s message. This shows each refusal names its own case (design question 2) |
| M3 | `lowering/mach/asm-reloc.chiral` | `((some t) (offs->tree rest t))` becomes `((some t) (tbl-dup "e272-m3"))`: the table refuses on its first insert, naming a label no row defines | C1: refused. R1 to R8: refused, naming `e272-m3` and not their own, so every R row is shown to read its label. C2 stays green, since `first-dup-go` fires first. The set does not depend on which label `x-fin` places last (§2) |

- **Done when:** the promotion converges at `C1 == C2`; Phase 70 is green with M0 to M3
  pinned and each red set as predicted or reported; Phase 12 reads the moved fixture
  refused on its `; want:` line; Phase 18 and Phase 56 are green; the registration witness
  is green; and the suite otherwise matches the step 0 baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The message names the emitter's own label and not the other definition (§1). If one is
    ever wanted, classifying it means tagging the `Asm` list in `place`. That is design §5
    question 4's, and no roster row owns it.
  - `zero-subject.chiral`'s duplicate arm is reached by none of its three fixed subjects,
    and no row exercises it. Phase 56 shows its `asm-ok` arm is unchanged. A duplicate there
    would be two of its hand-written `TIFn`s or an emitter defect, and M3 models the second
    through `emit-elf-m`.
  - `first-dup-go`'s message, which says "an object def collides with the linked runtime" even
    when the collision is object against object: `lowering-and-emit/LE18` (`E154`).
  - `$` in a surface identifier: `lowering-and-emit/LE18` (design question 5).
  - `lib/memory/arena.chiral`'s owner (design, *Needed and unrostered*).
  - GNU `as` and `ld` refusing a symbol defined twice: a `research` run, an `FD` row.
  - The arc's own repoints (audit residue R4): the session's.
- **Follow-on:** the `doc-audit` of [[bug-classes]] citing this row
  (`docs/definitions/bug-classes.md:94`, design *Needed and unrostered*);
  `lowering-and-emit/LE18` (`E154`) splits `first-dup-go`'s message beside this one;
  `lowering-and-emit/LE15` (`E34`) moves the cells into an RW segment.
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/parts/lowering-and-emit-LE36]], `E34`,
  `E154`, `E271`, `records/lenses/problems.md` PRB-131, [[records/findings]] FD-40, FD-81.
