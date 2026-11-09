---
element: E268
slug: allocation-grid-every-alloc-instance
title: "**The allocation grid: every Alloc instance emits through every conforming Mach alone**"
design: arcs/parts/memory-discipline-M7.md
status: audited
updated: 2026-11-08
---

# E268 SPEC: **The allocation grid: every Alloc instance emits through every conforming Mach alone**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M7.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `ec7a57d6`. The design measured at `66a27e5d` and its audit at `3cb14a43`; since
then `E259` step 1 (`4171db0c`) added `sgt` and `spt` to `Mach`, to `listing` and to
`emit-instr`, so every line number below was re-read at `ec7a57d6` and the design's `:133-136`
for the growing entries reads `:136-139` here. `git status --short -- lib prog bin` lists two
untracked paths outside every target (`prog/demo/passman-min`, `prog/gate-peel-index.chiral`),
so the probes below ran over a `lib/` equal to `HEAD`'s, on the promoted `bin/chirality-bin`
(sha256 `bb9240af0174…`), each compile under `tools/contain/contain.sh -m 1024`, sources in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/p/`.
`pack.py E268 --spec --start` wrote the scaffold and moved the roster cell
(`docs/arcs/memory-discipline-arc.md:106`) from `minted` to `specced`.

**Queue item MO17** (`.planning/DISPATCH-QUEUE.md:1009`) owed a revisit of requirement 4's
wording against `M7`. It has landed: `docs/arcs/memory-discipline-arc.md:78` now reads
*"Every `Alloc` instance reaches a target through `Mach` fields alone, on every conforming
`Mach`"* and names `E268`'s grid as its observation, with the MD-15 correction at `:79`. This
SPEC builds against that wording and depends on nothing further from it; the queue row is
closable.

## 1. Deliverable

- **After this runs:** Phase 91 compiles `emit-core` through the `listing` `Mach` once under
  `alloc-growing` and once under `alloc-fixed`, over one `TIFn` holding every `TInstr` that
  reaches an `Alloc` hook, and a native judge compares each listing line to its golden; the
  growing arms render by their own words, so each golden names the `Mach` field its policy
  reached, and three mutants redden named rows.
- **Chosen shape:** Shape B, the listing grid as a gate phase
  (`docs/arcs/parts/memory-discipline-M7.md:237-260`, called at `:289-293`), with the
  rendering change of §5 question 4 (`:300`).
- **Non-goals:**
  - a second instruction set, its `Mach` or its encoder (design §5 question 2, deferred to
    `crypto-primitives/K13`);
  - the TAL interpreter `eval` (question 3, `lowering-and-emit/LE20`);
  - the refusal text a second `Mach` construction prints (question 6, `E184`);
  - the `x64` cells: they are the compiler's own build and Phase 56 (design `:251-252`);
  - `asm-reloc`'s x86-64 shapes (`lib/lowering/mach/asm-reloc.chiral:12-18`, `:98-114`), owed
    to the second encoder;
  - per-profile selection of a discipline, `memory-discipline/M5`;
  - an unused import of an ISA module that constructs no `Mach`, such as `lowering/x64/elf`,
    which the design leaves allowed (`:256-259`);
  - Phase 56's overlays, which stay `x64` mutants and never enter the grid.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the two subject roots | one root per instance, importing it by name, so `alloc-fixed` needs no overlay (design `:129-133`) | a root importing `emit-core`, `listing`, `memory/alloc` and `memory/alloc-fixed`, calling `(emit-with listing alloc-fixed …)`, compiles at `ec7a57d6` at 44 MB peak and prints the same six lines as its `alloc-growing` twin (42 MB). P2 and P3 re-measured after `E259` | agrees |
| how a cell renders its listing | P2 printed the listing (design `:103-117`) | `prog/e259-region-buffer.prog:53-62` renders `emit-fn`'s `Asm` list and drops every `a-rel` at its `_` arm (`:59`), so P6's bytes would never print. `emit-with` (`lib/lowering/mach/emit-core.chiral:562-566`) runs `assemble`, whose `mat-chunks` materializes each `a-rel` through `apply-enc` (`asm-reloc.chiral:119-132`) | constrains: each root prints `emit-with`'s `Bytes`. Measured: P6's overlay prints `48 8b 05 dd ff ff ff` ahead of `r1 = alloc tag 3 r0` this way |
| the label P6 relocates against | P6 consed `(a-rel 7 e-ldheap "pf")` (design `:158-164`) | `resolve-label` halts on a label no chunk defines (`asm-reloc.chiral:77-81`); `emit-fn` places the `TIFn`'s name as its one label (`emit-core.chiral:530-541`) | constrains: the subject's `TIFn` is named `e268-grid` and M-ENC's relocation names `e268-grid` |
| the hook lines in `listing` | two strings at `:134`, `:136` and the comment at `:133` (design `:126-128`, `:322-323`) | the growing entries are `:136-137` (`galo`, its E91 comment on `:136`) and `:138-139` (`gbnw`). `" = alloc tag "` also occurs at `:77` (`alo`) and `" = bytes-new len="` at `:84` (`bnw`) | constrains: each edit is anchored on its entry's field comment (`; galo (E91`, `; gbnw (E91)`), so the trapping entries keep their words |
| who reads those words | nothing imports `listing` but `E259`'s gate (design `:322-324`) | `prog/e259-region-buffer.prog:37` imports it; a grep for `alloc tag`, `bytes-new len`, `alloc-grow` and `bytes-new-grow` over `prog/`, `tools/test/` and `lib/` outside `listing` returns nothing | agrees: no Phase 61 verdict reads an allocation line |
| the build rule for the `listing` edit | no promotion (design `:326-327`) | the resolved blob of `prog/compiler.prog` closes 64 modules by `(end-module` lines (72 `end-module "…"` matches, eight of them placeholder strings), `memory/alloc` and `memory/alloc-growing` among them and no `lowering/listing` | constrains: the edit is outside the compiler's closure, so its blob is byte-identical; step 1 shows that and builds `C1` as the build rule's witness (§3) |
| the subject's instructions | `ti-cona`, `ti-bnew`, and `E82`'s `ti-rmark`, `ti-rexit` (design `:238-241`) | `emit-instr` reaches an `Alloc` hook at two sites at `ec7a57d6` (`emit-core.chiral:155`, `:167`; `grep -o "((alo-"` counts 2). `E82` adds `((alo-renter disc) m dst)` and `((alo-rexit disc) m lo hi)` (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:320-323`), `E84` adds `((alo-room disc) m dst len)` for `ti-broom` (`E84` SPEC `:336-341`), `E83` adds `alo-drop`, `alo-pop`, `alo-reuse` and `alo-mark` sites (`E83` SPEC `:241-242`). Neither audited SPEC names this grid | constrains: the judge counts the `((alo-` sites in `emit-core.chiral` against the subject's hook instructions (row K, mutant M-SEAM), so a later hook that lands outside the grid reddens Phase 91 at its own build |
| `E83`'s listing entries | each growing field renders its own word (question 4) | `E83` SPEC `:83` gives four texts over six fields, so `x-gpop` and `x-pop` both print `pop`, and `x-gruse` and `x-ruse` both print `reuse`; `E84` SPEC `:355-356` prints `room` and `room-fixed` apart | constrains: none at this build while `E83` is unbuilt. ⚑ 2026-11-08: `E83`'s re-SPEC (MD-19) names `gpop`/`gruse` apart from `pop`/`reuse` and joins this grid's goldens |
| the mutants | an import overlay (P4) and a byte bypass in P6's curried form (design `:248-251`) | P4 re-measured: `alloc-growing` with `(import "lowering/x64/mach")` added refuses the growing root, rc 1, no ELF, 59 MB peak, the skip chain naming `mach-galo` and `mach-gbnw`. P6 re-measured as three one-line edits of the live instance: an import of `lowering/mach/asm-reloc` on the `mach` import's line, `ag-cell` defined on the `(def alloc-growing Alloc` line, `    mach-galo` replaced by `    ag-cell`; it compiles at 40 MB | constrains: both mutants are edits through the front end's `edit` (`tools/test/zero-contract.sh:50-58`), so they track `E82`'s `renter` and `rexit` as built and need no overlay file |
| the phase number | numbered at SPEC (design `:326`) | `tools/test/run-tests.sh:411-418` registers 56, 57, 58, 60, 61, 71, 72 and 81 at `HEAD`; 72 to 90 are claimed by SPECs; a grep for `Phase 91`, `run_phase 91` and `phase 91` over `docs/`, `records/`, `.planning/`, `tools/` and `prog/` returns nothing | constrains: Phase 91, re-checked at step 0 |
| Phase 7 | not stated | Phase 7 compiles every root defining `compile-main` under `lib/` and `prog/` (`run-tests.sh:183-186`) | constrains: the two subject roots join Phase 7's sweep, its compiled count rising by 2 |
| attack positions | not stated | the element frees and indexes nothing of its own; it builds no byte buffer (the listing bytes come from `assemble`); its one crossing is `gj-run`'s spawn of a pre-built ELF (`lib/evidence/gate-judge.chiral:165-170`), unchanged since `E208`. The `listing` edit changes two literals of a renderer that reads no run-time string as directives, Shard 2's position, held by construction (`docs/banks/attack-position.md:90-95`); the judge splits only the lines its own front end hands it and the subjects' output, so Shard 4's parser position meets no untrusted input | agrees: no shard of [[banks/attack-position]] owes a class table, and none is copied |

- **Constraints carried into §3:** `emit-with` in each root; the `TIFn` named `e268-grid`;
  the `listing` edits anchored on the field comments; row K over `emit-core.chiral`; the two
  design mutants as edits; Phase 91; Phase 7's count plus 2.
- **Refusals:** none. The live files admit Shape B.

### The build order

| element | state | files shared with `E268` | order |
|---|---|---|---|
| `E259` | built (`docs/elements/ledger.md:512`) | `listing/mach.chiral` (its `sgt`, `spt` at `:140-145`) | done. Its gate reads access lines only |
| `E82` | SPEC audited, unbuilt (`ledger.md:173`) | `listing/mach.chiral` (two entries appended after `E259`'s, `E82` SPEC `:331`), `alloc-growing.chiral` and `alloc-fixed.chiral` (`renter`, `rexit`, `:313-315`), `emit-core.chiral`, `ir.chiral`, `run-tests.sh` (Phase 63) | **first.** Its `ti-rmark` and `ti-rexit` are the subject's, and its hook lines are two of the goldens. The blocking condition (design `:328`) |
| `E84` | SPEC audited, unbuilt (`ledger.md:175`) | `listing/mach.chiral` (two entries, its SPEC `:355-356`), `emit-core.chiral`, `alloc*.chiral`, `run-tests.sh` (Phase 80) | either. Landed first, step 0 takes its `ti-broom` into the subject. Landed after, row K reddens at its build until its builder adds the line of step 0's `E84` addendum to both roots and both goldens |
| `E83` | SPEC re-audited after MD-19 (Shape F, allocation marks, four hook arms with `alo-mark`) | `listing/mach.chiral`, `emit-core.chiral`, `alloc*.chiral`, `ir.chiral`, `run-tests.sh` (Phase 87) | after `E268` by expectation. Landed first, step 0 stops: its step 0 waits on this element (MD-19) |
| `E288` | SPEC audited, unbuilt (`ledger.md:541`) | `run-tests.sh` only (Phase 84) | either; each `run_phase` line is staged alone |

No file is shared with `E275`, `E7` or `E276`. The claims of another session (`X4` to `X6`,
`X9`, `CK32` to `CK35`, `LE36`, `LE37`, `SU19`, `N71`, `N72`) hold no SPEC that names these
files at `ec7a57d6`; step 0 re-takes every needle by text, which catches a later edit.

### Prior art

FD-155 (`records/findings.md:5167`) pins the placement's precedent: OCaml 5.2.0, Go 1.23.0 and
MLKit keep the allocation request and its policy in shared code and the bump, clear or reset
sequence per instruction set. Its title records that *"none checks the split through a
non-executing backend"*, so the gate has no pinned precedent and stands on P4, P5 and P6
(design `:196-199`). One source is unpinned and owed as research: LLVM's per-target codegen
tests compare emitted assembly text against `CHECK` lines through `FileCheck`, a golden over a
listing; a `grep` for `FileCheck` over `records/findings.md` returns nothing. It is a precedent
for the golden's form only, and nothing in this SPEC leans on it.

## 3. Change plan (ordered, commit-sized)

**Where the build happens.** In a detached worktree `W` of `HEAD` under `/workspace/wt-<session>/`
(`06c180ca`), so another lane's uncommitted edit never enters a mutant's `lib/` copy:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit and run of step 1 happens under `W`. Every compile goes through
`tools/contain/contain.sh`, one at a time. No stash, reset or tree-wide `git` in the shared
tree.

### Step 0: the preconditions, the census, the baseline
- **Target:** none in the tree.
- **Stop with nothing written on any miss:**
  - `docs/elements/ledger.md` reads `built` for `E82`, with Phase 63 in `run-tests.sh`.
    `lib/lowering/tal/ir.chiral` holds `(ti-rmark (dst I64))` and `(ti-rexit (lo I64) (hi I64))`;
    `alloc-growing.chiral` and `alloc-fixed.chiral` bind `renter` to `mach-crd` and `rexit` to
    `mach-zsp`. Record `listing`'s two `E82` entries by their texts: the SPEC predicts
    `r<d> = mark` and `zero r<lo> r<hi>` (`E82` SPEC `:331`); the goldens take the built text.
  - **The hook census.** `grep -o "((alo-" lib/lowering/mach/emit-core.chiral | wc -l` reads 4,
    at `alo-cell`, `alo-bytes`, `alo-renter`, `alo-rexit`. It reads 5 with `alo-room` when
    `E84` is built: apply the `E84` addendum below. Any other count, or any other accessor,
    stops the run and is a `revisit` of this SPEC with the census as trigger.
  - Phase 91 is free: no `run_phase 91` in `run-tests.sh` and none claimed under
    `docs/elements/specs/` or in `.planning/DISPATCH-QUEUE.md`. If taken, use the next number
    that collides with nothing and say so.
  - None of `prog/e268-grid-growing.prog`, `prog/e268-grid-fixed.prog`,
    `prog/gate-alloc-grid.chiral`, `tools/test/alloc-grid.sh` exists.
  - **Re-take the needles by text in `W`.** Each matches exactly once (`grep -cF`), its line
    recorded beside the `ec7a57d6` line here: in `listing/mach.chiral`,
    `; galo (E91: renders as alo -- growth is an epilogue detail, not a per-site decision)`
    (`:136`) and `; gbnw (E91)` (`:138`); in `alloc-growing.chiral`,
    `(import "lowering/mach/mach")` (`:12`), `(def alloc-growing Alloc` (`:18`), `    mach-galo`
    (`:20`); in `emit-core.chiral`, `((alo-bytes disc) m dst len)` (`:167`).
  - Record each other lane's uncommitted edit on a step 1 path in the shared tree
    (`git status --short --`); at `ec7a57d6` that is `tools/test/run-tests.sh`. It does not stop
    the build: the land stages this element's line alone.
- **Baseline:** a `gate-check` baseline at `HEAD`, saved beside the run.
- **The `E84` addendum**, taken only when the census reads 5: each root's `TIFn` gains
  `(t-seq (ti-broom 6 2) …)` after the `ti-bnew` and its `nregs` reads 7, so line 1 of both
  goldens reads `enter nregs=7`; the growing golden gains `r6 = room len=r2` and the fixed
  golden `r6 = room-fixed len=r2` as line 7, each a hook line (`room` is `mach-grm` or
  `mach-frm`, `E84` SPEC `:340-341`, `:355-356`), and the lines from `r5 = mark` on are 8 to 10; A0 and B0
  want exactly 10 lines, A10 and B10 join the rows, so §4 counts 27; K's want is 5 and
  M-SEAM's census reads 4; M-MACH's predicted set runs `A0` to `A10`; M-ENC's `[A4]` and
  M-SEAM's `[B6 K]` hold. In the other order the same edits are `E84`'s to make, in its
  step 2, the commit that adds `alo-room` (PRB-179).
- **Size:** none.

### Step 1: the listing words, the subject, the judge, Phase 91 (one commit, no promotion)
- **Targets and changes:**
  - `lib/lowering/listing/mach.chiral`, 3 lines. On the `galo` entry (`:136-137`) the string
    `" = alloc tag "` reads `" = alloc-grow tag "` and its comment reads
    `; galo (E268: renders its own word, so a listing names the policy that reached it)`;
    on the `gbnw` entry (`:138-139`) `" = bytes-new len="` reads `" = bytes-new-grow len="`
    and its comment reads `; gbnw (E268)`. The `alo` and `bnw` entries (`:76-77`, `:83-84`) are
    untouched. This settles design question 4 (`:300`): on `x64` growth is decided per site
    (P1, `x-galo` 5 B and one relocation longer than `x-alo`), which the old comment denied.
  - **The build rule's witness** for that edit
    (`docs/definitions/working-discipline.md:15-72`). Under `W`:
    `chirality_blob_file "lib:prog" prog/compiler.prog` before the edit and after it, both
    non-empty, `cmp` equal, which shows the edit outside the compiler's closure. Then
    `C1` from the after-blob by `bin/chirality-bin` under `(ulimit -s unlimited; …)` inside
    `tools/contain/contain.sh`, non-empty, `cmp C1 bin/chirality-bin` equal. Equal blobs and
    `C1` equal to the promoted binary are the fixpoint; nothing is promoted. A differing blob
    or a differing `C1` stops the step, reported with sizes and the first differing char.
  - `prog/e268-grid-growing.prog`, new, about 25 lines. A header naming Phase 91, the judge
    and this SPEC; imports `prelude/prelude`, `lowering/tal/ir`, `lowering/mach/asm-reloc`,
    `lowering/mach/emit-core`, `lowering/listing/mach`, `memory/alloc`, `memory/alloc-growing`,
    `ports/stdio`, and no `lowering/x64` module. One `TIFn`:

    ```
    (ti-fn "e268-grid" 1 6
      (t-seq (ti-rmark 4)
      (t-seq (ti-cona 1 3 (cons 0 nil))
      (t-seq (ti-const 2 5)
      (t-seq (ti-bnew 3 2)
      (t-seq (ti-rmark 5)
      (t-seq (ti-rexit 4 5)
      (ti-ret 1))))))))
    ```

    `compile-main` cases the `Pair` that `(emit-with listing alloc-growing (cons f nil) nil)`
    answers (`emit-core.chiral:562`), prints its `Bytes` by `put (bytes->str b)` and answers 0. The head of the probe this extends, without the two
    `E82` arms, printed P2's six lines at `ec7a57d6`.
  - `prog/e268-grid-fixed.prog`, new, the same with `memory/alloc-fixed` and `alloc-fixed`.
  - `prog/gate-alloc-grid.chiral`, new, about 150 lines: the judge, entry
    `gate-alloc-grid-main`, a raw entry module on `evidence/gate-judge` and `evidence/expect`
    as `prog/gate-zero-contract.chiral:38-44` is. Its stdin lines:

    ```
    growing <elf>     prog/e268-grid-growing.prog built over lib/
    fixed <elf>       prog/e268-grid-fixed.prog built over lib/
    core <path>       lib/lowering/mach/emit-core.chiral
    mut <label> <base-src> <mut-src> <growing-elf> <fixed-elf> <core>   one per mutant
    ```

    It runs each ELF by `gj-run` under a 60 s deadline, splits the standard output on newlines
    and judges the rows of §4. A mutant row checks its source pair as
    `gate-zero-contract.chiral:173-187` does (both non-empty, unequal), runs the base rows'
    logic over the mutant's two ELFs and its `core`, and compares the red set it prints with
    its pin. The pins are read from the first run on the promoted compiler (rank 4, labelled
    `pv-derived`, as `gate-zero-contract.chiral:24-26`); a first-run set that differs from
    §4's prediction stops the step and is reported.
  - `tools/test/alloc-grid.sh`, new, about 70 lines, the front end, in
    `tools/test/zero-contract.sh`'s form (`:26-58`, `:122-124`): `CC` from
    `CHIRALITY_COMPILE` or `bin/chirality-bin`, `judge.sh` sourced, `CHIRALITY_NO_CACHE=1`. A
    `cell LIB ROOT OUT` helper resolves `ROOT` over `LIB:$REPO/prog` and pipes it into `$CC`
    under `ulimit -s unlimited`, leaving `OUT` only when non-empty. It builds both cells over
    `lib/`, then three mutants, each in a fresh scratch copy of `lib/` with `edit`'s
    exactly-once needles, both cells rebuilt over it, its edited source and its `emit-core`
    copied out before the copy is removed:
    - **M-MACH** (P4): in `memory/alloc-growing.chiral`, `(import "lowering/mach/mach")` reads
      `(import "lowering/mach/mach") (import "lowering/x64/mach")`.
    - **M-ENC** (P6): in `memory/alloc-growing.chiral`, `(import "lowering/mach/mach")` reads
      `(import "lowering/mach/mach") (import "lowering/mach/asm-reloc")`;
      `(def alloc-growing Alloc` reads
      `(def ag-cell (-> Mach (-> I64 I64 (List I64) (List Asm))) (lam (m) (lam (dst tag fs) (cons (a-rel 7 e-ldheap "e268-grid") ((mach-galo m) dst tag fs))))) (def alloc-growing Alloc`;
      `    mach-galo` reads `    ag-cell`.
    - **M-SEAM**: in `lowering/mach/emit-core.chiral`, `((alo-bytes disc) m dst len)` reads
      `((mach-gbnw m) dst len)`, a site that reaches a growing `Mach` field past the seam.

    A refused edit hands in an empty mutant source, which the judge reads red. It builds the
    judge by `judge_build "$REPO/prog/gate-alloc-grid.chiral" gate-alloc-grid-main` and runs
    it last with the lines on stdin. It builds and judges nothing else, and holds no `timeout`
    (`records/author-calls.md:546`).
  - `tools/test/run-tests.sh`: one line after the last `run_phase` line,
    `run_phase 91 "the allocation grid (E268)"   alloc-grid.sh`, staged alone through a
    scratch index as `E288` lands its line, so another lane's uncommitted line stays out.
- **Size:** ~M. About 275 lines over six new or changed files and one `run_phase` line.

### Step 2: the tree reads the change
- **Targets:** `docs/elements/ledger.md:521`, `E268` to `built`, Check naming Phase 91, three
  mutants and row K; `docs/elements/catalog.md`'s `E268` row, *"Two mutants redden it"* reading
  three with M-SEAM and K named; the roster cell at `docs/arcs/memory-discipline-arc.md:106` to
  `built`; `docs/arcs/lowering-and-emit-arc.md:122`'s G5 row gains `listing`'s first reach for
  allocation, Phase 91 (design `:334-335`).
- **Size:** ~S.

## 4. Conformance gate

- **Baseline:** step 0's `gate-check`. Phase 91 absent; Phase 7 at its baseline count.
- **Expected:** Phase 91 green on one line, 25 rows; Phase 7's compiled count up by 2 with no
  new failure; every other phase as the baseline.
- **Named phase:** 91, `run_phase 91 "the allocation grid (E268)"   alloc-grid.sh`.

**The goldens.** Each line is its own row. A hook line carries `pv-meaning` citing the
instance's field and the `listing` entry it reaches; every other line is `pv-derived`, pinned
from the promoted compiler's run (design `:245-248`). Line numbers are at `ec7a57d6` and move
with `E82`.

| line | growing (`A`) | fixed (`B`) | kind |
|---|---|---|---|
| 1 | `enter nregs=6` | `enter nregs=6` | pinned |
| 2 | `param 0 -> r0` | `param 0 -> r0` | pinned |
| 3 | `r4 = mark` | `r4 = mark` | hook: `renter` is `mach-crd` in both, `E82`'s entry |
| 4 | `r1 = alloc-grow tag 3 r0` | `r1 = alloc tag 3 r0` | hook: `cell` is `mach-galo` (`alloc-growing.chiral:20`, `listing` `:136-137`) or `mach-alo` (`alloc-fixed.chiral:19`, `listing` `:76-77`) |
| 5 | `r2 = const 5` | `r2 = const 5` | pinned |
| 6 | `r3 = bytes-new-grow len=r2` | `r3 = bytes-new len=r2` | hook: `bytes` is `mach-gbnw` (`alloc-growing.chiral:21`, `listing` `:138-139`) or `mach-bnw` (`alloc-fixed.chiral:20`, `listing` `:83-84`) |
| 7 | `r5 = mark` | `r5 = mark` | hook, as line 3 |
| 8 | `zero r4 r5` | `zero r4 r5` | hook: `rexit` is `mach-zsp` in both, `E82`'s entry |
| 9 | `ret r1` | `ret r1` | pinned |

**The rows, 25.**

| row | reads | want |
|---|---|---|
| A0 | the growing ELF | ran, exit 0, exactly 9 lines |
| A1 to A9 | line *n* of its output | the golden's line *n*; a failure prints both |
| B0, B1 to B9 | the fixed ELF, as A | as A, the fixed golden |
| K | `((alo-` sites in `core`, by `gj-count-from` (`gate-judge.chiral:372-378`) | 4, the subject's hook instructions (`pv-meaning`, `emit-core.chiral`'s `emit-instr`) |
| M0 | the `mut` labels | `M-MACH M-ENC M-SEAM`, in that order |
| M-MACH, M-ENC, M-SEAM | the mutant's red set over A, B and K | its pin |

A cell whose ELF is absent or did not exit 0 reds its row 0 and every line row it owns, since
an empty text matches no golden line.

**The mutants, each run, and what each breaks.**

| mutant | breaks | predicted red set |
|---|---|---|
| M-MACH | a hook module imports the module that constructs the `x64` `Mach`; the growing root is refused at compile while A0 over `lib/` is green beside it, and the source pair shows the import as the one difference (P4) | `[A0 A1 A2 A3 A4 A5 A6 A7 A8 A9]` |
| M-ENC | a hook emits x86-64 bytes no `Mach` field produced, through `asm-reloc`, with no ISA import (P6); line 4 carries `48 8b 05` and a displacement ahead of its text, no newline among them, so the line count holds | `[A4]` |
| M-SEAM | `emit-core` reaches a growing `Mach` field directly at `ti-bnew`; the fixed cell's line 6 reads `bytes-new-grow`, and the hook census reads 3. Before step 1's `listing` edit, line 6 would read alike in both cells (P3), which this mutant shows | `[B6 K]` |

- **Done when:** `tools/test/alloc-grid.sh` run alone prints 25 passed, 0 failed, with the
  three mutant pins equal to the predicted sets, and the suite reads the baseline plus Phase 91
  and Phase 7's two new roots.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the second instruction set and its column of the grid: `crypto-primitives/K13`, through
    `docs/decisions/decision-backend.md:90-92`;
  - `eval`'s arms for `E82`'s prims: `lowering-and-emit/LE20`;
  - P4's message, which names `listing` and `mach-galo` for a second `Mach` construction:
    `E184`, whose SPEC owes P4 as an input (design `:302`, `:331-333`);
  - `asm-reloc`'s x86-64 encoder shapes inside shared code: the second encoder, with design
    question 2;
  - the `FileCheck` precedent, unpinned: a `research` run when a SPEC leans on it;
  - a hook site spelled other than `((alo-` in `emit-core.chiral`, or reached from another
    file: row K counts that one spelling in that one file, which is every site at `HEAD` and
    every site `E82`, `E83` and `E84` specify, and step 0's census stops on any other.
- **Follow-on:**
  - `E84`: landed after `E268`, its step 2 adds `alo-room` and row K reddens in that commit,
    so the same commit makes the step 0 addendum's edits to both roots and the judge. Its
    audited SPEC carries no branch for that order: a `revisit` AMEND owes it in step 0 (record
    whether Phase 91 is registered, re-take the roots' and the judge's needles), step 2 (the
    join) and §4 (Phase 91 green after step 2, 27 rows), PRB-179.
  - `E83`: landed after `E268`, its four hook arms (`alo-drop`, `alo-pop`, `alo-reuse`,
    `alo-mark`) join the subject the same way in the commit that adds them, K and M-SEAM's census
    4 higher; its `listing` entries (its SPEC `:83`) print `gpop`, `gruse` and `gbump-mark` apart
    from `pop`, `reuse` and `bump-mark`, so P3's defect has no instance. Landed before, step 0 stops and this SPEC is revisited.
  - MO17 is landed (`docs/arcs/memory-discipline-arc.md:78-79`); the queue row is closable.
- **Related:** [[arcs/parts/memory-discipline-M7]], [[arcs/memory-discipline-arc]],
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md`,
  `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`,
  `docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md`,
  `docs/elements/specs/E259-region-indexed-buffer-SPEC.md`,
  `docs/elements/specs/E288-hbufs-16-bit-stores-proven-SPEC.md`, `E81`, `E184`, `E255`,
  FD-155, [[decisions/decision-backend]], [[banks/memory]], [[banks/verification]],
  [[arcs/lowering-and-emit-arc]].

## 6. Audit (SPEC level, 2026-11-08)

Run by `pipeline-audit` at `HEAD` `3c99f70c`; `git status --short -- lib prog bin` lists only
the two untracked paths §2's preamble names, so every target read equals `HEAD`'s. One probe,
on the promoted `bin/chirality-bin` under `tools/contain/contain.sh -m 1024`, over a
`git archive` of `lib/` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/aud/`: step
1's `listing` edit applied by its field-comment anchors and M-SEAM's needle applied once, the
drafter's fixed root compiled at 40 MB peak and printed `r3 = bytes-new-grow len=r2` as its
fifth line where its golden reads `r3 = bytes-new len=r2`, the other five lines P2's, with
`grep -o "((alo-"` reading 1 in the mutant `emit-core` (2 at `HEAD`, so 3 against 4 after
`E82`). M-SEAM's `[B6 K]` holds on that reading. `prog/compiler.prog`'s blob was resolved and
holds no `lowering/listing`. No compiler build, suite or census ran.

**Verdict: PASS.** Every defect was mechanical and is fixed in place; no question needs the
author. One hole outside this file is registered as PRB-179.

| # | check | finding | outcome |
|---|---|---|---|
| 1 | citation truth | `run-tests.sh` registers 56, 57, 58, 60, 61, 71, 72, 81 at `:411-418`, with no 59; the compiler blob closes 64 modules, its 72 `end-module "…"` matches counting eight placeholders; MD-17 is at `records/memory-discipline.md:162`, absent from the arc; RANK 4 is `gate-zero-contract.chiral:24-26`; `emit-with` answers a `Pair` (`emit-core.chiral:562`), which the drafter's root cases | FIX, each in place. Every other `file:line` read as cited |
| 2 | code-forces honesty | every target in §2 was opened; Shape B is kept. Row K and M-SEAM sit inside it: Shape B's subject holds *"every `TInstr` that reaches an `Alloc` hook"* (design `:238-241`) and its forbid is scoped to *"the `TInstr`s the subject holds"* (`:256-257`), so K is the check that keeps that "every" true at later builds, and M-SEAM is the mutant charter check 4 owes K. M-SEAM also reads the placement the design found built, allocation leaving `emit-core` only through `Alloc` hooks (`:206-209`). The catalog and ledger text change at step 2 is the build reporting a third mutant, stated there | holds |
| 3 | plan sizing | step 1 is one commit of about 275 lines over six files and one `run_phase` line, the `lib/` edit carrying the build rule's witness (blob `cmp`, `C1` equal, no promotion); step 2 is docs | holds |
| 4 | gate soundness | 25 rows count out (A0 to A9, B0 to B9, K, M0, three mutants). Each mutant is built by the front end and judged; M-MACH and M-ENC are P4 and P6 re-measured, M-SEAM probed above. The `E84` addendum fixed only K and two golden lines: line 1's `nregs`, the line count, the row count and M-MACH's set also move, and it now says so | FIX |
| 5 | residue | every `E#` named is minted; `K13`, `LE20`, `M5` are roster rows. K's reach (one spelling in one file) is now a named limit | FIX |
| 6 | attack position | no shard owes a table: the `listing` edit is two literals of Shard 2's renderer, held by construction, and the judge parses only its own front end's lines | confirmed, §2 row amended |

**The joins when a later element adds an `Alloc` hook site.** Row K reddens in the commit that
adds the site, so the joining edits ride that commit:

| order | carrier | steps |
|---|---|---|
| `E84` first | this SPEC | step 0's census reads 5 and step 1 takes the addendum |
| `E268` first | `E84`'s SPEC | step 0 records Phase 91 and re-takes the roots' and judge's needles; step 2, which adds `alo-room` at `emit-core.chiral:167`, adds `ti-broom` to both roots, the two golden lines and line 1's `nregs=7`, and K at 5, 27 rows, M-MACH to `A10`; §4 expects Phase 91 green after step 2. Absent at `HEAD` (`E84` SPEC step 0 names `E82`, `E262` and others as landing first, never `E268`), so a `revisit` AMEND is owed now, PRB-179 |
| `E83` either way | `E83`'s re-SPEC after MD-17 | its four hook arms join the roots and goldens after the `ti-bnew`, K and M-SEAM's census rise by 4, and its growing fields render apart from its fixed ones (§5, its SPEC `:83`). Landed first, this SPEC's step 0 stops |

**Prior art.** FD-155 stands as §2 states it. The `FileCheck` precedent stays unpinned and
nothing leans on it; its `research` run is owed only when a SPEC does.

**Next step:** build `E82`, then implement this SPEC; `E84`'s revisit against PRB-179 runs
before `E84` builds if `E268` lands first.
