---
element: E282
slug: cell-trace
title: **A tracer that counts what a cell and a slot cost per block**
design: arcs/parts/emitted-speed-X6.md
status: audited
updated: 2026-11-08
---

# E282 SPEC: **A tracer that counts what a cell and a slot cost per block**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X6.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `tools/bench/crypto-kernel.sh trace` prints, for `sI`, `sR1`,
  `sD`, `sF`, `sA` and `sB`, the per-block instructions retired, stack-slot loads and
  stores, cell field reads and writes, and arena bytes per allocator arm (`x-alo`,
  `x-galo`, `x-bnw`, `x-gbnw`), each read by `tools/bench/step-count.py` under
  `ptrace` and taken as `(N3 - N1) / 2`, beside the minor faults of an untraced
  N = 100,000 run; and `docs/benchmarks/crypto-kernel-allocation.md` carries that run
  as the dated baseline, with its two wrong or stale sentences corrected and the clause
  the new section falsifies (`:66-67`) ⚑.
- **Chosen shape:** Shape A, a single-step tracer outside the compiler
  (`docs/arcs/parts/emitted-speed-X6.md` §4 Shape A, §5 Q1), reading the shipped bytes
  with no change to them.
- **Non-goals:** no time figure from a traced run (design Q7); no bar on any figure and
  no phase in `tools/test/run-tests.sh` (Q6, §4 here); no conformer but x64; no
  per-function attribution; no line under `lib/` or `prog/`; no change to the `alloc`,
  `sites`, `time` or `xor` modes, to the shared host block, or to what `all` runs; no
  `trace` mode in `tools/bench/neuron-loop.sh` (§5); no count of `E281`'s `gcc` binary.

## 2. What the code forces

### Prior art for the forks this SPEC takes

No `FD` row pins `ptrace(2)`, Valgrind, Pin or DynamoRIO. A grep of
`records/findings.md` on 2026-11-07 for `valgrind`, `cachegrind`, `callgrind`,
`ptrace`, `single-step`, `singlestep`, `dynamorio` and `objdump` returns two lines,
both about TRESOR's debug registers (`:3469`, `:4345`), neither about counting. The
design's research is pinned since at FD-169 (`records/findings.md:5429`): ptrace
single-stepping windows by address with no stated per-step cost, Cachegrind counts
exactly at 20x to 100x keyed by source line, Callgrind and Pin window by address,
`perf stat` by time only. No figure here leans on them: the method is verified
by the design's own probe and by the known answers of §4. This SPEC takes three forks
of its own, each this tree's convention derived from the conformer's encodings, with no
published source read: the tracer reads the cursor itself at both window entries; a cell
write outside a bump commit refuses the run; and a slot known answer counts slot moves
inside commit sites against the encodings that emit them.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/x64/mach.chiral:573-581` ⚑ | the window opens and closes at `nb-heap-allocated` | a leaf: `mov rsi,[rip+d]` (`heapbase`), `mov rax,[rip+d]` (`heapptr`), `sub rax,rsi`, `ret`, the probe's needle `48 8b 35 .. 48 8b 05 .. 48 29 f0 c3` | agrees; constrains: the needle must match once, and the second load's target is `&heapptr`, so the tool takes the cursor's address from it and needs no symbol |
| `lib/lowering/x64/mach.chiral:503`, `:526`, `:679`, `:700`; `lib/lowering/compile-emit.chiral:61-104`; `lib/lowering/x64/mach.chiral:545-559` | every cursor advance is a commit `mov [rip+d],rcx` (`enc-stheap`, `:427`) at one of four arms | the four arms are the only `e-stheap "heapptr"` emitters in `lib/lowering/`; the entry stub writes `heapptr` by absolute address before `main`, outside the window; `arena-grow` loads `heapend` and writes no cursor | agrees; constrains: completeness is checkable, every `48 89 0d` in the image resolving to `&heapptr` must be a classified commit |
| `lib/lowering/x64/mach.chiral:487-503`, `:515-526`, `:661-679`, `:693-700` | P2's classes: `jbe +2; ud2` trapping, `jbe +7; call` growing, a cell when `lea rcx,[rax+imm32]` stands before the compare | as the design reads; the cell's size is that `lea`'s immediate, `8 * (1 + fields)` (`:517` ⚑) | agrees; constrains: the tool keeps each cell site's field count, `imm/8 - 1`, for the cell identity below |
| `lib/lowering/x64/mach.chiral:437`, `:441`, `:475`, `:619` | field writes are `48 89 88` | `x-store-field` is used only by `x-alo-fields` (`:475`), so only at cell commits; the tag store `48 c7 00` (`x-store-tag`, `:437`) only at `:495`, `:524`; the byte cell's length store is `48 89 08` (`:619`), a different form | constrains: inside the window field writes equal the fields of the cell commits, and tag stores equal the cell commits, by construction today. That identity is what a free-listed cell breaks (below) |
| `lib/lowering/x64/mach.chiral:103-109` ⚑, `:475`, `:524`, `:694`, `:699` | half of all instructions are slot moves; the class is two REX.W `mov` opcodes with ModRM `[rbp+disp32]` (P5) | a cell commit with `f` fields executes `f` slot loads (`x-load-rcx`, `48 8b 8d`) and one slot store (`x-store-rax`, `48 89 85`); a byte commit executes two slot loads (`:694`, `:699`) and one store, when no grow retries | constrains: this is the slot known answer the ledger row asked the SPEC to choose (§4, KA3). The probe also counts `4c` (REX.WR) and an `8d` `lea` on the same ModRM; the tool keeps both, `lea` as its own printed column |
| `docs/arcs/parts/memory-discipline-M3.md:467`; `docs/elements/ledger.md:174` | the design audit: a cell `E83` pops from a free list stores no `heapptr`, so the scan and the sum miss it; the SPEC owes an arm or a refusal | `E83` reads `design`; no free list, pop or reuse is emitted in `lib/lowering/x64/mach.chiral` or `lib/memory/` (grep on 2026-11-07), so there is no encoding to class | constrains: **a refusal.** A popped or reused cell writes its tag and fields with no bump commit, so it breaks the cell identity of the row above when written through the conformer's own tag or field forms, and the tool refuses the run naming the excess. An arm waits on `E83`'s emitted encoding; §5 names the home |
| `tools/bench/crypto-kernel.sh:9`, `:133-190` | a `trace` mode beside the others | one `if [ "$MODE" = x ] \|\| [ "$MODE" = all ]` block per mode; `all` is the doc's four-pass re-run | constrains: the block tests `"$MODE" = trace` alone, so `all` neither runs it nor changes, as `E281` does for `gcc` |
| `tools/bench/crypto-kernel.sh:57-72`, `:74-110`, `:124-126` | the six subjects at N = 1 and 3 | `gen` writes each subject once with `$N` (and `sB`'s `$A = 80N`) left for `build` to substitute; every subject brackets one `heap-allocated` pair and prints `<label> <delta> sink=<r>` (`:33-36`, `:68`) | agrees; the tool parses the printed delta as the one match of `(-?\d+) sink=` |
| `tools/bench/crypto-kernel.sh:115-117` | the subject runs as other modes run it | every run is `(ulimit -s unlimited; <elf>)` | constrains: the driver calls the tool inside `(ulimit -s unlimited; python3 …)` so the traced child inherits the limit |
| `tools/bench/neuron-loop.sh:45`, `:50`, `:93-95`, `:108-110`, `:121-123` (design Q9) | whether each subject reads the counter exactly twice was unmeasured | each of the four subjects calls `heap-allocated` once before and once after its loop, and prints `bytes=<d> sink=<s>`, which the same parse reads | agrees by source; unrun. The tool admits these subjects; no mode is built for them |
| `E281`'s `gcc` subject (design audit, Siblings FIX) | the tool refuses it on the window count | a `gcc` binary carries no `nb-heap-allocated` needle and is not the conformer's single-`PT_LOAD` static image | constrains: it is refused earlier, before any step: at the image check (`REFUSE elf`, exit 2) when it carries more than one `PT_LOAD`, else at the label scan (exit 3) ⚑; the intended behaviour |
| `bin/chirality-bin` sha256 prefix on 2026-11-07 | P3's table was taken on `17a6769dc042e467f5fc6345` | the binary in place reads `17a6769dc042e467f5fc6345` | agrees today. `E280` and `E283` may promote before this builds, so KA1 below names the fallback |
| `docs/benchmarks/crypto-kernel-allocation.md:63-65`, `:312-313` | two sentences corrected | ten files under `docs/` cite this document by line (grep on 2026-11-07, among them `E281`'s SPEC and `emitted-speed-X3`, `-X5`, `-X8`); ⚑ `:66-67` reads *"and this file measures none of those"* of stack traffic, which the appended section makes false | constrains: every correction holds its line count, and the baseline section is appended after `:340` |

- **Constraints carried into §3:** the window needle matches once and supplies
  `&heapptr`; every resolving commit is classified or the run refuses; cell sites keep
  their field counts; the cell identity is the free-list refusal; the `trace` block is
  outside `all` and runs the tool under `ulimit -s unlimited`; the doc's corrections hold
  their line counts and the new section is appended.
- **Refusals:** none. The free-list cell is answered inside the chosen shape, by a
  refusal the design's Q8 allows.

## 3. Change plan (ordered, commit-sized)

No step touches `lib/` or `prog/`, so the build rule does not apply: it governs compiler
source, and *"Everything that is not the compiler has no ceremony"*
(`docs/definitions/working-discipline.md:72`), as the design's size line says
(`emitted-speed-X6.md` §6). Subjects are generated under `$W`, outside the tree
(`crypto-kernel.sh:17`). `E281`'s `gcc` mode edits the same driver; the two builds run
one after the other in either order, and the second rebases on the first.

### Step 1: the tracer

- **Target:** new `tools/bench/step-count.py`, grown from the design's probe
  (the 64-line P3 script the design audit re-ran, design §7; a copy sits in the agent
  tier's archive, opened 2026-11-08 ⚑).
- **Change:**
  1. **Image.** Read the ELF; refuse (`REFUSE elf`, exit 2) unless it is ELF64 x86-64
     with exactly one `PT_LOAD`. Map file offset to virtual address through it.
  2. **Window.** Find the `nb-heap-allocated` needle (§2 row 1); refuse
     (`REFUSE label matches=<n>`, exit 3) unless it matches once. Resolve its second
     load's rip-relative target as `&heapptr`.
  3. **Sites.** Scan every `48 3b 0d d32` (`cmp rcx,[rip+d]`) followed by `76 02 0f 0b`
     (trapping) or `76 07 e8` (growing); a cell when `48 8d 88 imm32` stands at the
     compare minus 7, its field count `imm/8 - 1`. Each site's commit is the first
     `48 89 0d d32` after the compare whose target resolves to `&heapptr`, before the next
     site's compare, else `REFUSE site <offset> no commit`. Then every `48 89 0d d32` in
     the image resolving to `&heapptr` must be a classified commit, else
     `REFUSE unclassed commit <offset>`. Both exit 5. Record each site's byte range,
     from the `ldheap` that opens it (`mach.chiral:487`, `:518`, `:661`, `:693`), at the
     compare minus 14 for a cell site and minus 25 for a byte site ⚑, through its commit.
  4. **Trace.** Fork; the child `PTRACE_TRACEME`s, sends stdout to a pipe the parent
     drains after exit, and execs the ELF. Single-step. Count entries to the window
     label; at each entry peek `*heapptr`. While between the first and second entry,
     per step read the 8 bytes at `rip` and count: instructions; slot load (`48`/`4c`,
     `8b`, ModRM `& 0xc7 == 0x85`), slot store (same, `89`), slot `lea` (same, `8d`);
     field read `48 8b 80`, field write `48 89 88`, tag store `48 c7 00`; at a commit
     rip, `rcx - *heapptr` into its arm and one commit to its arm; a slot move whose rip
     lies in a site range into `site_slot_load` / `site_slot_store`; entries to the
     `arena-grow` stub (its push sequence, `mach.chiral:545-547`, matched once) as
     `grows`. Refuse (`REFUSE exit`, exit 8) when the subject exits non-zero or by
     signal.
  5. **Refusals after the run**, in this order, each printing every figure first:
     `REFUSE windows=<n>` (exit 4) unless exactly two entries;
     `REFUSE sum arms=<a> cursor=<c> printed=<p>` (exit 6) unless the four arms sum to
     the cursor's own delta between the two entries and to the one printed delta;
     `REFUSE cell field_wr=<w> fields=<f> tag_wr=<t> cells=<k>` (exit 7) unless field
     writes equal the summed field counts of the window's cell commits and tag stores
     equal the cell commits. Exit 7 is the free-list refusal of §2.
  6. **Output.** One line of `key=value`: `windows instr slot_load slot_store slot_lea
     field_rd field_wr tag_wr alo galo bnw gbnw commits_<arm> sites_<arm> cursor printed
     site_slot_load site_slot_store grows`, sites counted statically over the image.
  7. **`--faults K`:** run the ELF untraced K times under `os.wait4`, print
     `minflt min=<a> max=<b> printed=<p>`, refuse on a non-zero exit.
  8. **`--rips FILE`:** write each distinct window rip with its hit count and class, for
     KA4.
  A comment header names the encodings each pattern reads at `file:line`, and that the
  slot class is the x64 conformer's today, so a `B3` location vocabulary
  (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:272`) changes what it counts.
- **Size:** about 160 lines of Python, above the design's 120: the cursor peek, the
  completeness pass, the cell identity and the site ranges are the difference. M.

### Step 2: the `trace` mode

- **Target:** `tools/bench/crypto-kernel.sh`: usage `:9`, and one block after `:190`,
  `if [ "$MODE" = trace ]; then … fi`.
- **Change:** usage reads `[alloc|time|xor|sites|all|trace]`, with a comment line that
  `all` does not run `trace`. The block prints `== trace, per 64-byte block, (N3-N1)/2 ==`;
  for `s` in `sI sR1 sD sF sA sB`, `build` at N = 1 and N = 3 into `$W/e-$s-1`,
  `$W/e-$s-3`, runs the tool on each inside `(ulimit -s unlimited; …)`, and stops the
  mode with the tool's exit code on any refusal. Per column it prints `(v3 - v1) / 2`, and
  `ODD <subject> <column>` with exit 9 when a difference is odd, since the kernel is
  deterministic and the design found every column exact. Then `== faults, untraced
  N=100000, five runs ==`: per subject, `build` at 100,000 and `--faults 5`, printing the
  min to max beside `100000 * (galo + gbnw per block) / 4096` arena pages. Rows print as
  one table: subject, instructions, slot loads, slot stores, slot `lea`, field reads,
  field writes, the four arms, faults min to max, predicted pages.
- **Size:** about 45 lines of shell. S.

### Step 3: the baseline in the benchmark doc

- **Target:** `docs/benchmarks/crypto-kernel-allocation.md` `:63-65`, `:66-67` ⚑,
  `:312-313`, and a section appended after `:340`.
- **Change:** run step 2's mode on the binary in place, output saved in the run's
  scratchpad. `:63-65`, held at three lines: the counter counts every bump arm, and a
  shipped program takes `x-galo` and `x-gbnw` (`lib/lowering/x64/emit.chiral:4-15`),
  `x-alo` and `x-bnw` being reached only through `alloc-fixed`; line 65 keeps its
  trailing sentence. `:66-67`, held at two lines ⚑: the counter says nothing about stack
  traffic, and the appended section counts slot moves, not register pressure or spill.
  `:312-313`, held at two
  lines: the four-arm split is measured in the appended section, `x-alo` reading 0 by
  construction. The appended section: the host block verbatim, the binary's sha256
  prefix and `HEAD`; the method (the window, the arms, the per-block difference, the
  faults run); the table verbatim; what it establishes, the design's P3 bullets restated
  only where this run's figures carry them; KA1 to KA4 and the five mutants of §4 with
  outcomes and date; its limits: x64 only, no time figure, no per-function attribution,
  the baseline taken before `E264`, `E265` or `E266` promotes
  (`docs/arcs/emitted-speed-arc.md:176-179`), and a free-listed cell refused until `E83`
  emits one. Its re-run line is `tools/bench/crypto-kernel.sh trace`.
- **Size:** about 80 lines. M.

## 4. Conformance gate

- **Phase: none.** The design's Q6 sets the observable as a dated document with no bar,
  since the bar would need the target ratio and the budget `records/author-calls.md:54-55`
  leave open. The ruling that every gate is chirality (`records/author-calls.md:546`)
  reaches a check that grades the compiler; this tool grades nothing, and its refusals are
  the instrument's own preconditions, run by the tool on every invocation and registered
  in no suite, the reading `E281`'s SPEC took for its agreement check. A later row that
  turns any figure into a gate owes it in chirality on `N10`'s judge floor. Phases 76 and
  77 are not touched.
- **Baseline:** no tool counts slot, field or instruction traffic, and the counter sums
  every arm (`tools/bench/crypto-kernel.sh:65-67`). The design's P3, on
  `17a6769dc042e467f5fc6345`, per block: `sB` 27,360 instructions, 6,640 slot loads,
  7,040 stores, 0 fields, 0 bytes; `sI` 1,453, 387, 392, 16, 16, 136, 0; `sD` 31,824,
  7,901, 7,837, 496, 496, 4,696, 0; `sA` 57,177, 16,337, 14,525, 528, 512, 4,832, 944.
- **Known answers, each run once by the implementing run:**
  - **KA1, the replay.** When `bin/chirality-bin` still hashes
    `17a6769dc042e467f5fc6345`, the mode's `sB`, `sI`, `sD` and `sA` rows equal P3 cell
    for cell. Otherwise the tool run on the eight ELFs the design audit re-ran (design §7,
    `x6/` in that session's scratchpad) gives the same cells ⚑; if both are gone, KA1 is
    reported not run and the doc says so.
  - **KA2, fields from source.** `sD`'s field writes equal 80 × 4 + 11 × 16 = 496, from
    80 `Q4` and 11 `St` (`lib/crypto/chacha.chiral:72-96`, `:114`).
  - **KA3, slots from the encodings.** On every subject at N = 1 and 3, with `grows=0`,
    `site_slot_load` equals the cell commits' summed fields plus twice the byte commits,
    and `site_slot_store` equals all commits (`mach.chiral:475`, `:524`, `:694`, `:699`).
  - **KA4, the class is complete.** For `sA` at N = 3, `--rips` against a linear
    `objdump -D -b binary -m i386:x86-64 --adjust-vma=<vaddr>` of the `PT_LOAD`, each rip
    absent from its instruction starts decoded alone with `--start-address`: every rip
    classed slot decodes as `mov` with a `QWORD PTR [rbp-0x…]` operand, every rip classed
    slot `lea` as `lea` on one, no other executed rip has an `rbp` memory operand, and no
    executed rip has an `rsp` memory operand (`x-store-rsp`, `mach.chiral:1622-1624`,
    stores a stack argument; a scan of `sA`'s image on 2026-11-08 finds none) ⚑.
    This runs P5 over executed code, whose `rsp` and ALU halves the design audit did not
    re-run.
- **Mutants, each run once on a scratch copy of the tool or of the driver under the
  implementing run's scratchpad, each needle refused unless it matches once:**
  - **MG**, the accumulator skips commits classed `x-gbnw`: `sA` at N = 1 refused on the
    sum, exit 6; `sD` passes, which shows the refusal is the byte arm's.
  - **MW**, the window's entry address keyed to the `arena-grow` push sequence, which
    matches once, while `&heapptr` is still resolved from the real needle ⚑; the arena
    commits 256 KiB up front (`lib/lowering/compile-emit.chiral:51`), so N = 1 never
    grows: refused `windows=0`, exit 4.
  - **MU**, the highest-offset classified commit dropped from the site table: refused
    `unclassed commit <offset>`, exit 5, naming that offset.
  - **MF**, the field-write pattern widened to any `48 89` with ModRM mod `10`: `sD` at
    N = 1 refused on the cell identity, exit 7, with the arms still summing, which shows
    the free-list refusal reads the writes and not the commits.
  - **MO**, the driver's halving edited to `(v3 - v1 + 1) / 2` beside the odd test
    applied to `v3 - v1 + 1`: `ODD`, exit 9, on the first subject.
- **Done when:** the mode on the binary in place exits 0 with six rows, KA1 to KA4 read
  as stated, MG, MW, MU, MF and MO each give their predicted refusal and exit code, and
  every figure in the appended section of `docs/benchmarks/crypto-kernel-allocation.md`
  is a line of that run.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The free-list arm. `E83` (minted, `design`) emits no pop or reuse today, so the tool
    refuses a reused cell written through the tag or field forms and cannot class one.
    When `E83` builds, its subjects stop this mode at exit 7 until an arm is added; the
    arm is `E83`'s to carry at its SPEC or a `revisit` of this element's, with `E83`'s
    build as the trigger. A reuse written through neither form escapes the identity too,
    and that same revisit owes it.
  - Requirement 4's wording and the roster title read the `x-alo`/`x-galo` split, which
    the tool answers with a zero by construction: the `revisit` (RESCOPE) of
    [[arcs/emitted-speed-arc]] the design's Q2 names, a session stage, out of this run.
  - The re-run after the producers land, design Q5: `E264`'s SPEC takes the `trace` run
    beside its `heap-allocated` rows; `E266`'s re-run rides requirement 4's dated re-run.
  - A `trace` mode in `tools/bench/neuron-loop.sh`: the tool admits its subjects by
    source (§2); no row owns the mode, and opening one is the arc session's.
  - A count of `E281`'s `gcc` binary: it needs a window of its own; no row owns it.
  - A cache attribution of the part of the 2.2x that instructions and faults leave
    unexplained: Shape D, waiting on an install and Valgrind's address-space ceiling
    against the 64 GiB reservation, unpinned research.
  - FD-169 pins §2's research (2026-11-08); Valgrind's 64 GiB ceiling stays unread.
- **Follow-on:** `E263` to `E266`, whose "after" this is the "before" of; `E281`, the
  sibling bench element on the same driver.
- **Related:** [[arcs/parts/emitted-speed-X6]], [[arcs/emitted-speed-arc]] requirement 4,
  [[benchmarks/crypto-kernel-allocation]], [[benchmarks/OPT-CANDIDATES-2026-09]] (`B3`,
  `B13`, `B14`, `D12`), [[arcs/parts/memory-discipline-M3]], `E83`, `E259`, `E280`,
  `E281`.

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E282 --audit spec`) and the working tree at
`HEAD` `be5b7235`. None of the files the SPEC reads (`tools/bench/crypto-kernel.sh`,
`tools/bench/neuron-loop.sh`, `lib/lowering/x64/mach.chiral`, `lib/lowering/x64/emit.chiral`,
`lib/lowering/compile-emit.chiral`, `lib/crypto/chacha.chiral`,
`docs/benchmarks/crypto-kernel-allocation.md`) is among the dirty paths. `bin/chirality-bin`
hashes `17a6769dc042e467f5fc6345`, 1,757,560 B, the binary P3 names.

**Verdict: PASS.** No FLAG.

- **Citation truth.** Every `file:line` was opened. The driver's `:9`, `:17`, `:33-36`,
  `:57-72`, `:65-68`, `:74-110`, `:115-117`, `:124-126`, `:133-190`; `neuron-loop.sh:45`,
  `:50`, `:93-95`, `:108-110`, `:121-123`; `mach.chiral:427`, `:437`, `:441`, `:461`,
  `:475`, `:487-503`, `:515-526`, `:545-547`, `:619`, `:661-679`, `:693-700`;
  `compile-emit.chiral:61-104`, where the stub writes `heapptr` by `48 a3` at `:79-80`;
  `emit.chiral:4-15`; `chacha.chiral:72-96`, `:114`; `ledger.md:174`;
  `memory-discipline-M3.md:467`; `OPT-CANDIDATES-2026-09.md:272`; the arc's `:176-179`;
  `findings.md:3469`, `:4345`; `author-calls.md:54-55`, `:546`; `working-discipline.md:72`
  all hold, apart from the three spans fixed below. The four `e-stheap "heapptr"` sites are
  the only ones in `lib/`. Ten files under `docs/` other than this one cite the benchmark
  doc by line, and it is 340 lines.
- **Code-forces honesty.** The cell identity holds by construction: `x-store-field` is
  called only from `x-alo-fields`, `x-store-tag` only at `:495` and `:524`, and no other
  emitter in `lib/` writes `48 89 88` or `48 c7 00`. The free-list answer is sound: a reused
  cell's tag or field writes exceed what the window's bump commits allocated and stop the
  run at exit 7, and §5 hands the arm to `E83`, minted at `design`, with its build as the
  revisit trigger. No shape the design settled is re-decided.
- **Plan sizing.** Three steps, each one commit, none under `lib/` or `prog/`. The build
  rule is `build-new → test → promote` over compiler source (`working-discipline.md:15-24`,
  `:67-70`) and `:72` gives the rest no ceremony. No phase: `:546` rules gates, and a tool
  that grades nothing and runs in no suite is not one, the reading `E281`'s audit took.
- **Gate soundness.** The archived P3 probe, re-run on ELFs rebuilt from the design's
  `.prog` sources by the binary in place (byte-identical to the design audit's), and an
  audit extension of it adding the cell identity, the site slots, the needles and the
  commit census, give on all twelve subjects at N = 1 and 3: two windows; arms summing to
  the cursor and the printed delta; field writes equal to the cell fields and tag stores to
  cell commits (sR1 and sF included); `grows=0`; one window needle, one push sequence, 133
  sites and 133 `heapptr` stores, none unclassed. Per block: P3's table cell for cell;
  `sD` 496 field writes; `sA` site slot loads 574 = 512 + 2 × 31 and stores 123 = 92 + 31
  at N = 1. So KA1 to KA3 read as stated, and MG (`sA` byte arm 944, `sD` 0 at N = 1), MU,
  MF and MO each have a derivable red set. KA4 was not run here.
- **Residue.** Every `E#` named is minted (`E83`, `E259`, `E263` to `E266`, `E280`, `E281`).
- **Prior art.** No `FD` row pins `ptrace(2)`, Cachegrind or Pin; §2 and §5 carry them as
  owed research and no figure leans on them.

**FIX (applied in place, each marked ⚑ above).**

1. §2: the window leaf is `mach.chiral:573-581`, its `ret` at `:581`; the cell size is
   `:517`; the slot encodings are `:103-109`.
2. §2, `gcc` row: step 1.1 refuses a binary with more than one `PT_LOAD` at the image
   check, exit 2, before the label scan.
3. Step 1 and KA1: the `.planning/` paths were a tier violation and KA1's named the wrong
   place, since the archive holds the probe and the `.prog` sources and not the ELFs. Both
   now cite the design's §7.
4. Step 1.3: each site range's start, the compare minus 14 for a cell and minus 25 for a
   byte cell, measured against the `ldheap` at those offsets.
5. Step 3 and §1: `:66-67` says the file measures no stack traffic, which the appended
   section falsifies; it is corrected at two lines.
6. KA4: it claimed P5's `rsp` half and checked only `rbp`; it now asserts no executed `rsp`
   memory operand.
7. MW: replacing the needle itself would mis-resolve `&heapptr` and refuse at exit 5 before
   any step. The mutant now moves only the window's entry address, and the no-grow at N = 1
   is cited to `init-commit`.

**Next:** `pack.py E282 --mark audited`, then the build.
