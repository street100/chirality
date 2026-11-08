---
row: emitted-speed/X6
arc: emitted-speed
title: the residual instrument: `x-alo` traffic separated from `x-galo` traffic in the counter, and the stack-slot traffic a de-boxed product moves, so the claim about what the cells cost is measured
kind: tool
origin: new
req: 4
status: audited
updated: 2026-11-07
---

# emitted-speed/X6: a tracer that counts what a cell and a slot cost per block

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a tool, run over the crypto-kernel subjects, reports per 64-byte
  block the arena bytes each allocator arm hands out, the stack-slot loads and
  stores the code executes, the cell field reads and writes, and the
  instructions retired. Today's figures are recorded with it before any pass in
  this arc changes emission, so the re-run after the pass shows where the cost
  of a removed cell went.
- **Serves:** requirement 4 of [[arcs/emitted-speed-arc]], "**What the change
  bought is measured on this tree's own terms.** Observed: a dated re-run of
  `tools/bench/crypto-kernel.sh` on the same host block with the residual
  attributed, the counter separating `x-alo` traffic from `x-galo` traffic, and
  the stack-slot traffic the de-boxed lanes take"
  (`docs/arcs/emitted-speed-arc.md:274-280`).
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**" Requirement 4 measures what the producer rows `X1`,
  `X2`, `X3` and `X13` buy toward it.

## 2. What the tree holds

Measured 2026-11-07. The bank comes first.

- **Bank:** none holds a cost instrument. [[banks/memory]] Shard 1 holds the
  arena whose cursor the counter reads (`docs/banks/memory.md:87-97`), and
  [[banks/verification]] places an instrument by the pipeline stage its branch
  point sits below (`docs/banks/verification.md:74-77`). This row's instrument
  sits below emission and reads the emitted ELF alone. This run is confined to
  its one artifact and builds no bank.
- **Position sweep:** the row designs a bench tool under `tools/bench/` and no
  chirality primitive. It parses only ELFs the tree's own compiler has just
  emitted. No position in [[banks/attack-position]] applies.

### The instrument as built

| what exists | where | rung | reached by |
|---|---|---|---|
| `heap-allocated`, the cursor read out as `heapptr - heapbase`, exact for total bytes ever handed out | `lib/ports/process.port:36`; `nb-heap-allocated` at `lib/lowering/x64/mach.chiral:565-579` | IMPLEMENTED | `tools/bench/crypto-kernel.sh:65-67`; `tools/bench/neuron-loop.sh:45`, `:50` |
| four bump arms: `x-alo` traps on overflow (`lib/lowering/x64/mach.chiral:483`, `x-trap` at `:461`), `x-galo` grows (`:515`), `x-bnw` traps for byte cells (`:657`), `x-gbnw` grows for byte cells (`:691`) | `lib/lowering/x64/mach.chiral` | IMPLEMENTED | the `Alloc` record's `cell` and `bytes` fields (`lib/memory/alloc.chiral:18-24`), dispatched from `ti-cona` and `ti-bnew` at `lib/lowering/mach/emit-core.chiral:155`, `:167` |
| the shipping emit binds `alloc-growing` at all three of its entry points, so every cell goes through `x-galo` and every byte cell through `x-gbnw` | `lib/lowering/x64/emit.chiral:4`, `:9`, `:12`, `:15`; `lib/memory/alloc-growing.chiral:18-21` | IMPLEMENTED | every compile |
| `alloc-fixed`, the one binder of `x-alo` and `x-bnw`, with zero importers; Phase 56 compiles it as an overlay | `lib/memory/alloc-fixed.chiral:18-21`; `lib/memory/alloc.chiral:5-6` | IMPLEMENTED, off the shipping path | Phase 56 |
| `E259`'s buffers allocate through `ti-bnew`, so the cursor counts them | `nb-buf-new-t` at `lib/lowering/tal/bytes.chiral:909-913` | built | `buf-new` |
| the static site count, `lea rcx,[rax+sz]` matched by size | `tools/bench/crypto-kernel.sh:143-156` | built | by hand |
| the memory machine: every virtual register in a stack slot at `slotd r = -8(r+1)` off `rbp` | `lib/lowering/x64/mach.chiral:7-9`, `:45` | IMPLEMENTED | every function |
| the cell's field store and field load, `mov [rax+8(i+1)],rcx` and `mov rax,[rax+8(i+1)]` | `x-store-field`, `x-load-field` at `lib/lowering/x64/mach.chiral:441`, `:445` | IMPLEMENTED | every `ti-cona` and every `case` on a cell |
| run-10 timing, min/median/max | `tools/bench/crypto-kernel.sh:113-122`, `:158-168` | built | by hand |

Absences carry the same weight. `B13`, a counter or profile instrument, is
"blocked in this sandbox" (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:282`);
`D12`, an instruction-count instrument, is "absent" (`:384`); `B14`, a timing
gate in the suite, is "absent" (`:283`). In this sandbox on 2026-11-07 `perf`,
`valgrind`, `gdb` and `qemu-x86_64` are absent, `objdump`, `readelf` and
`python3` are present, and `/proc/sys/kernel/perf_event_paranoid` reads `2`. An
emitted ELF carries no section table and no symbols, one `RWE` `PT_LOAD`
(`readelf -S`, `-s`, `-l` on the `sB` subject).

The benchmark doc names this row's two halves among what it does not establish
(`docs/benchmarks/crypto-kernel-allocation.md:309-313`). Its claim that the
counter "counts bytes handed out by `x-alo` and `x-galo`", called "the only two
allocation paths a compiled program takes" (`:63-65`), reads wrong against
today's tree: the paths a shipped program takes are `x-galo` and `x-gbnw`, and
`x-alo` is emitted nowhere on it (probe P2).

### The probes

Host block, printed by the driver's own header: 2026-11-07T17:19:34-05:00, head
`ac3f1423` with other lanes' uncommitted `lib/` hunks in the working tree, 12
vCPU, `Intel(R) Xeon(R) Processor` at `cpu MHz` 2496.000, `MemTotal` 8,153,320
kB, `bin/chirality-bin` sha256 prefix `17a6769dc042e467f5fc6345`. Every subject
was generated into the scratch directory through `TMPDIR`; nothing under `lib/`
or `prog/` was touched.

**P1, the ladder.** `tools/bench/crypto-kernel.sh alloc`: `sI` 136, `sR1` 592,
`sD` 4,696, `sF` 4,832, `sA` 5,776 and `sB` 0 bytes per iteration over 1,000,
byte for byte the ladder at `docs/benchmarks/crypto-kernel-allocation.md:84-91`.

**P2, sites by arm.** A scan for each arm's bound check: `cmp rcx,[rip+d]`
followed by `jbe +2; ud2` is a trapping site (`x-alo`, `x-bnw`,
`lib/lowering/x64/mach.chiral:491-493`, `:669-671`), followed by `jbe +7; call`
a growing one (`:520-522`, `:695-697`), and a growing site is a cell when
`lea rcx,[rax+imm32]` stands right before the compare (`:519`).

| ELF | trapping sites | `x-galo` sites | `x-gbnw` sites |
|---|---|---|---|
| `sA`'s subject | 0 | 57 | 76 |
| `bin/chirality-bin` | 0 | 11,982 | 76 |

So the `x-alo` arm is zero on the shipping path by construction, and the
counter's one number is the cell arm plus the byte arm.

**P3, the tracer.** A 64-line Python script single-steps the subject under
`ptrace(PTRACE_SINGLESTEP)` through `ctypes`, counting from the first entry to
`nb-heap-allocated` to the second, the window the subject itself brackets
(`tools/bench/crypto-kernel.sh:65-67`). Per step it reads the bytes at `rip`: a
REX.W `mov` with ModRM `[rbp+disp32]` is a slot load (`8b`) or store (`89`);
`48 8b 80` is a field read and `48 89 88` a field write; at each commit
`mov [rip+d],rcx` (`enc-stheap`, `lib/lowering/x64/mach.chiral:427`) it adds
`rcx - *heapptr` to the arm P2's scan assigned that site. Each subject was built
at N = 1 and N = 3, and per block is (N3 - N1) / 2, an exact integer in every
column.

| subject | instructions | slot loads | slot stores | field reads | field writes | `x-galo` B | `x-gbnw` B |
|---|---|---|---|---|---|---|---|
| `sB`, 80 quarter rounds with the lanes as parameters | 27,360 | 6,640 | 7,040 | 0 | 0 | 0 | 0 |
| `sI`, `block-init` | 1,453 | 387 | 392 | 16 | 16 | 136 | 0 |
| `sD`, init and ten double rounds | 31,824 | 7,901 | 7,837 | 496 | 496 | 4,696 | 0 |
| `sA`, the whole `chacha-block` | 57,177 | 16,337 | 14,525 | 528 | 512 | 4,832 | 944 |

What the table establishes:

- **The arms sum to the counter.** `sA`'s 4,832 + 944 is the 5,776 P1 prints,
  and the split is the one
  `docs/benchmarks/crypto-kernel-allocation.md:89-90`, `:98-101` derived by
  arithmetic. `sD`'s N = 1 run printed its own `heap-allocated` delta, 4,696,
  equal to the tracer's arm.
- **The field counts are a known answer.** `sD`'s 496 writes are 80 `Q4` at
  four fields and 11 `St` at sixteen, one `block-init` and ten `dround`
  (`lib/crypto/chacha.chiral:72-96`); its 496 reads are each of those cells
  taken apart once.
- **The cells cost 11% in instructions.** Ten double rounds with their cells,
  `sD` less `sI`, retire 30,371 instructions, 7,514 slot loads and 7,445 slot
  stores. `sB`, the same arithmetic with no product, retires 27,360, 6,640 and
  7,040. The difference is 3,011 instructions, 874 loads and 405 stores per
  block, against a wall-clock ratio `sD`/`sB` of 2.2 to 2.3x
  (`docs/benchmarks/crypto-kernel-allocation.md:200`). Instruction count
  accounts for about 1.11x of it.
- **Half of every retired instruction is a slot move.** 13,680 of 27,360 in
  `sB`, 15,738 of 31,824 in `sD`.

**P4, faults.** Each subject untraced at N = 100,000, five runs, `ru_minflt`
from `wait4`: `sB` 107 to 109, `sD` 114,748 to 114,754, `sA` 141,117 to 141,118.
`sD`'s excess over `sB`, 114,640, is within 8 pages of 100,000 x 4,696 / 4,096 =
114,648, and `sA`'s 141,009 within 7 of 141,016: every fresh arena page faults
once. That is the `sys` share the doc saw at `:215-219`, now a count stable to
a few pages. The same runs' timings stay out of this design: `/proc/loadavg` read 1.60 and
`sB`'s user time ran 0.316 to 0.677 s, outside the doc's quiet band, so another
lane held the machine (`docs/benchmarks/README.md:50-53`, the load named with
any ratio).

**P5, the slot class is complete on this conformer.** A byte scan of `sB`'s
ELF finds no `[rbp+disp8]` form, no `rsp`-relative SIB form, and no ALU, `lea`,
immediate, shift or group opcode with an `rbp` operand. The two REX.W `mov`
opcodes are the whole slot class on today's x64 conformer.

**Cost of the tracer, measured.** 27,416 windowed steps for `sB` at N = 1 ran in
1.4 s and 171,568 for `sA` at N = 3 in 5.4 to 7.8 s, the unwindowed steps
included, so about 30 to 50 µs a step. The eight runs behind the table took
under 30 s together.

## 3. The delta

1. **The `x-alo`/`x-galo` split measures nothing on today's tree.** `x-alo` is
   reached only through `alloc-fixed`, which nothing on the shipping path
   imports, and P2 finds zero trapping sites in a subject and in the compiler.
   The split that carries information is the cell arm against the byte arm,
   `x-galo` against `x-gbnw`, which the counter sums and the doc separated by
   hand. A tool reporting all four arms answers the row's wording and that
   split at once, and still shows a program built under `alloc-fixed`.
2. **Nothing counts slot traffic, field traffic or instructions retired.** P3
   shows each is countable today over the shipped bytes with no `lib/` change,
   cross-checked exactly against the counter.
3. **The baseline is owed before the passes land.** `E263` to `E266` all read
   `design` (`docs/elements/ledger.md:516-519`). Taken after `E264` the figure
   spans two emissions and the before half is gone, the reason the arc gives
   for taking its outside control first in time
   (`docs/arcs/emitted-speed-arc.md:176-179`).
4. **Two sentences of the benchmark doc are wrong or stale:** the allocation
   paths at `docs/benchmarks/crypto-kernel-allocation.md:63-65` and the
   unmeasured split at `:312-313`.

**Verdict:** a real delta. One tool, one driver mode, one doc section, and no
`lib/` or `prog/` line.

The arc's requirement 4 names the degenerate split. Its wording is a trigger
for a revisit of the arc, which this run does not write.

## 4. The shapes

### Shape A: a single-step tracer outside the compiler

- **Form:** P3 made a tool. `tools/bench/step-count.py` takes a static ELF,
  scans it for commit sites and their arms and for `nb-heap-allocated`, runs it
  under `ptrace`, and prints instructions, slot loads and stores, field reads
  and writes, and bytes per arm for the window between the first and second
  counter read. It refuses a run whose arms do not sum to the subject's printed
  delta, whose window count differs from two, or whose commit sites the scan
  cannot classify. `crypto-kernel.sh trace` runs it over the six subjects at N = 1 and
  3 and prints the per-block difference beside P4's fault count.
- **Costs:** about 120 lines of Python and 35 of shell, sized in §6. About
  30 to 50 µs a step, so N stays small and the per-block figure is a
  difference, exact because the kernel is deterministic. The decoder reads the
  x64 conformer's encodings, cited above, and P5 shows the slot class complete
  today.
- **Forbids:** timing: a traced run's clock is meaningless, so time stays the
  `time` mode's. Large N. Another conformer, until its encodings are added.
  Per-function attribution, since the ELF carries no symbols and the label
  offsets `emit-with` returns (`lib/lowering/mach/emit-core.chiral:562`) are not
  written beside it. When `B3`'s location vocabulary lands (`:272` there), a slot move
  changes meaning and the tool's output says which class it counts.

### Shape B: metered emission

- **Form:** a third `Alloc` instance and a metering wrapper around the x64
  `Mach` that follow each slot access and each allocation with an increment of a
  counter cell, read by new externs; a compile option selects them.
- **Costs:** a blob picks exactly one fn-bearing `Alloc` instance because
  `specialize-singletons` refuses two (`lib/memory/alloc.chiral:9-12`), so a
  metered compile is a second compiler blob or an option threaded through
  `emit`, inside the compiler's closure and under the BUILD RULE. Half of every
  retired instruction is a slot move (P3), so an increment per slot move roughly
  doubles the memory operations of the code it measures.
- **Forbids:** measuring the shipped bytes. It measures a sibling build whose
  instruction stream differs from the one under study. It does run at full
  speed and any N.

### Shape C: a second cursor in the shipping runtime

- **Form:** each `x-galo` site also adds its size to a cell-bytes cursor beside
  `heapptr`, read by a second extern, the row's wording taken literally.
- **Costs:** one read-modify-write per allocation in every program the
  compiler emits, the compiler's own emission changing (BUILD RULE to
  `C2 == C3`), and a new crossing in `ports/process`.
- **Forbids:** nothing a program needs, and it answers one of the row's two
  halves: slot traffic stays uncounted. Every shipped program pays for a bench
  question.

### Shape D: an outside binary instrumentation tool

- **Form:** Cachegrind or Callgrind over the subject; per-instruction counts
  dumped and classed into slot moves by address.
- **Costs:** `valgrind` is absent from this sandbox (measured), so the build
  installs software into the environment. The ELF has no symbols, so classing
  by address still needs P2's scan. Whether `valgrind` admits the growing
  arena's 64 GiB `PROT_NONE` reservation (`reserve-bytes`,
  `lib/lowering/compile-emit.chiral:50`) is unverified. The sources are
  unpinned.
- **Forbids:** nothing Shape A allows, and it adds a cache simulation, which is
  what would attribute the part of the 2.2x that P3's instructions and P4's
  faults leave unexplained.

Two forms fall in a line each. Hardware counters are blocked (`B13`). Static
counts times hand-derived call counts cannot tell a site that runs from one
that does not, the caveat at `docs/benchmarks/crypto-kernel-allocation.md:153-157`.

**Prior art.** No `FD` row pins a dynamic instrumentation tool or `ptrace`. A
grep of `records/findings.md` for `valgrind`, `cachegrind`, `callgrind`,
`ptrace`, `single-step`, `singlestep`, `DynamoRIO` and `instruction count`
returns no row about either; its `Pin` matches are "Pins added". Pinned at FD-169
(`records/findings.md:5429`, 2026-11-08): `ptrace(2)` single-stepping with `rip`
read per step windows any address without symbols and states no per-step cost;
Cachegrind counts exactly at 20x to 100x and keys by source line, so no address
window; Callgrind's `--dump-instr=yes` records addresses; Pin's per-instruction
call receives the address; `perf stat` gates by time only. Valgrind's
address-space ceiling against a 64 GiB reservation stays unread. Pin as the third published
shape.

## 5. The call

- **Chosen:** Shape A. It measures the bytes that ship with no change to them,
  it touches nothing in the compiler's closure, it is verified working in this
  sandbox today (P3), and its bytes per arm agree exactly with the counter on
  every subject. B and C each change emission to observe it, and C answers half
  the row. D waits on an install and an unverified address-space question, and
  stays the named route to a cache attribution.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which shape | RESOLVED: A | P2 to P5; B and C change what the compiler emits, so each runs `build-new → test → promote` (`docs/definitions/working-discipline.md:15-21`), and A sits where "everything that is not the compiler has no ceremony" (`:72`) |
| 2 | The `x-alo`/`x-galo` split as worded | RESOLVED: the tool prints all four arms; on the shipping path `x-alo` and `x-bnw` read 0 by construction | `lib/lowering/x64/emit.chiral:9-15`, `lib/memory/alloc.chiral:5-6`, P2. The `x-alo` column answers the row's words with a zero by construction, and the informative split is cells against byte cells in a tracer beside the counter, so requirement 4 (`docs/arcs/emitted-speed-arc.md:274-280`) and the roster title owe a `revisit` (RESCOPE) before requirement 4 can close on this tool; out of this run |
| 3 | Python in `tools/bench/` | RESOLVED: as the driver already does | `tools/bench/crypto-kernel.sh:148-155` embeds `python3` for the site scan |
| 4 | When the baseline is taken | RESOLVED: at this element's build, before `E264`, `E265` or `E266` promotes; `E263` alone moves no figure | `docs/arcs/emitted-speed-arc.md:176-179`; `docs/arcs/parts/emitted-speed-X2.md:26-28`; P3's table is the provisional baseline on `17a6769d…` |
| 5 | The re-run after the pass | DEFERRED(`E264`, `E266`) | the arc's requirement 4 closes on the re-run once the producers land; `X3`'s ledger row carries `heap-allocated` rows already (`docs/elements/ledger.md:517`) and takes `crypto-kernel.sh trace` beside them at its SPEC; `E266`'s SPEC is already written (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`) and names no trace run, so its re-run rides requirement 4's dated re-run |
| 6 | A gate over the figures | RESOLVED: none; the observable is a dated doc | `docs/arcs/emitted-speed-arc.md:274-280`; a bar would need the target ratio and the budget `records/author-calls.md:54-55` leave open |
| 7 | Time | RESOLVED: the tracer reports none | the `time` mode stays the clock (`tools/bench/crypto-kernel.sh:158-168`) |
| 8 | Coupling to the conformer's encodings | RESOLVED: the decoder cites them, and the run refuses on an arm sum, a window count or an unclassified commit. A cell popped from `E83`'s free lists (`docs/arcs/parts/memory-discipline-M3.md:467`) stores no `heapptr` and moves no counter, so neither the scan nor the sum sees it; once `E83` ships, its reuse sites are an arm the decoder classes or refuses, at this element's SPEC | P2, P3, P5; `lib/lowering/x64/mach.chiral:427`, `:441`, `:445`, `:461`, `:491-493`, `:519-522` |
| 9 | `neuron-loop.sh` as a second consumer | DEFERRED to the SPEC | it brackets with `heap-allocated` (`tools/bench/neuron-loop.sh:45`, `:50`); whether each subject reads it exactly twice is unmeasured here |

No NEEDS-AUTHOR. Every row derives from a measurement, a settled document, or
an element that exists.

**Siblings.** `X4` is minted as `E280` and `X5` is designed; neither gates
it. `X5`'s outside control is a `gcc` binary, which has no `nb-heap-allocated`, so
the tool refuses it on the window count; counting it needs a window of its own.

## 6. The mint packet

- **Elements: one.** The tool, the driver mode and the baseline section
  constrain each other: the doc section is the tool's first output and the
  mode is how it is re-run.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-21`), so the mint takes the next number
  free tree-wide.
- **Catalog row:**
  `| E<NN> | **A tracer that counts what a cell and a slot cost per block.** tools/bench/step-count.py single-steps a static ELF the tree's compiler emitted under ptrace, between the first and second entry to nb-heap-allocated, and prints instructions retired, stack-slot loads and stores (a REX.W mov to or from [rbp+disp32], the only slot form the x64 conformer emits), cell field reads and writes, and arena bytes per allocator arm (x-alo, x-galo, x-bnw, x-gbnw), each commit site classed by a scan of its bound check; it refuses a run whose arms do not sum to the subject's printed heap-allocated delta, whose window count is not two, or whose commit sites the scan cannot class. tools/bench/crypto-kernel.sh trace runs it over sI, sR1, sD, sF, sA and sB at N = 1 and 3 and prints the per-block difference beside the minor faults of an untraced N = 100,000 run | tool | ptrace(2) PTRACE_SINGLESTEP; Cachegrind's instruction and data reference counts as the published shape of the same reading (unpinned, owed research) | OURS | requirement 4 of the emitted-speed arc: the counter sums two arms and nothing counts slots; measured 2026-11-07 on 17a6769d, x-alo has 0 sites on the shipping path, sA splits 4,832 B of cells from 944 B of byte cells, ten double rounds with their cells retire 3,011 more instructions than the same arithmetic without (11%, against a 2.2 to 2.3x wall clock), half of all retired instructions are slot moves, and every fresh arena page faults once; designed by emitted-speed/X6 | SH |`
- **Ledger row:**
  `| E<NN> | bench | design | The residual tracer: tools/bench/step-count.py over ptrace, a trace mode in tools/bench/crypto-kernel.sh, the per-block baseline and the corrected paths sentence (:63-65) and split sentence (:312-313) in docs/benchmarks/crypto-kernel-allocation.md. Check: the trace mode on the design's compiler reproduces emitted-speed/X6 P3's table exactly; sD's field writes equal 80 x 4 + 11 x 16 = 496; each arm sum equals the subject's printed heap-allocated delta; mutants for the scan skipping x-gbnw commits (sA refused on the sum), the window keyed to the wrong label (refused on the count) and a commit site left unclassed (refused by name), each run and convicted; a slot known answer derived from the conformer's encodings, chosen at the SPEC; taken before E264, E265 or E266 promotes | SH |`
- **Size:** three files, no `lib/` or `prog/`. `tools/bench/step-count.py`
  about 120 lines: P3's script is 64 lines without the refusals, the argument
  handling and P4's fault run. `tools/bench/crypto-kernel.sh` about 35 lines for
  the `trace` mode, against the `sites` mode's 14 (`:143-156`).
  `docs/benchmarks/crypto-kernel-allocation.md` about 70 lines: the baseline
  table with its host block, and the two corrected sentences. No BUILD RULE and
  no phase, since nothing in the compiler's closure moves and the observable is
  a document.
- **Related:** [[arcs/emitted-speed-arc]], [[benchmarks/crypto-kernel-allocation]],
  [[benchmarks/OPT-CANDIDATES-2026-09]] (`B13`, `B14`, `D12`), [[banks/memory]],
  [[banks/verification]], `E259`, `E263`, `E264`, `E265`, `E266`,
  `emitted-speed/X3`, `emitted-speed/X5`, `emitted-speed/X13`.

## 7. DESIGN audit, 2026-11-07

Read against the working tree, `master` at `d074e196` with other lanes'
uncommitted hunks in `lib/`, `prog/` and `tools/test/run-tests.sh`, and
`bin/chirality-bin` at sha256 prefix `17a6769dc042e467f5fc6345`, 1,757,560 B at the design's HEAD (⚑ 2,023,800 B on 2026-11-08, the figure is dated),
the binary P1 to P5 name. `docs/arcs/parts/enforcement-N72.md:72`, `:314` cite
this file at `:106-107` and `:307`, so every FIX above edits in place and holds
the line count.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2 and §5 opened in the live tree and says what the design says: the four arms at `mach.chiral:483`, `:515`, `:657`, `:691`, `x-trap` `:461`, `enc-stheap` `:427`, the field forms `:441`, `:445`, `nb-heap-allocated` `:565-579`; `emit.chiral:4-15` binds `alloc-growing` at all three entries; `alloc.chiral:5-6`, `:9-12`, `:18-24`; `emit-core.chiral:155`, `:167`, `:562`; the driver's brackets `:65-67`, sites mode `:143-156`, timing `:113-122`, `:158-168`; the bench doc's `:63-65`, `:84-91`, `:153-157`, `:200`, `:215-219`, `:309-313`; `B13` `:282`, `B14` `:283`, `D12` `:384`; ledger `:516-519`, `X3` as `E264` at `:517`. FIXes: `B3` is a location vocabulary (`OPT-CANDIDATES-2026-09.md:272`), not a register allocator; question 6's open bar is the target ratio and the budget, `:54-55`, not `:55` alone; P4's fault count drifts a few pages run to run, so "deterministic" became "stable to a few pages". `lib/crypto/chacha.chiral:72-96` holds `Q4`, `qround` and `dround`; `block-init` is at `:114`, which the field-count derivation also leans on |
| 2 | Phantom feature | no bank and no tool counts slot, field or instruction traffic; the counter sums every bump arm. The delta is real. The premise holds: `x-alo` and `x-bnw` are reached only through `mach-alo` and `mach-bnw` (`lib/lowering/mach/mach.chiral:91`, `:99`), bound only by `alloc-fixed`, which nothing in `lib/` or `prog/` imports; Phase 56 copies it over `alloc-growing` in a scratch tree (`tools/test/zero-contract.sh:78-79`). A scan of `bin/chirality-bin` for `cmp rcx,[rip+d]` finds 12,058 sites, 0 trapping, 11,982 cell and 76 byte, and no `jbe +2; ud2` anywhere; `sA`'s subject reads 0, 57, 76 |
| 3 | Shape honesty | four distinct shapes, and the call holds against each. B and C change emission to observe it and run the BUILD RULE; C answers half the row; D waits on an install and an unverified address-space question. A breakpoint-per-block variant of A is faster but needs a block decoder and reads the same bytes; it is a SPEC choice inside A, not a fifth shape |
| 4 | Decision discipline | question 2 FIX: the row is answered by its words only through a zero, so requirement 4 and the roster title owe a `revisit` (RESCOPE) naming the cell against byte-cell split and the tracer beside the counter; that revisit is a session stage, not an author call. Question 5 FIX: `E266`'s SPEC is written and carries no trace run, so its re-run rides requirement 4. Question 8 FIX: `E83`'s free-list reuse (`memory-discipline-M3.md:467`, audited) stores no `heapptr`, so a reused cell escapes the scan and the sum; the SPEC owes it an arm or a refusal. Siblings FIX: `X4` is minted (`E280`), and the tool as specified refuses `X5`'s `gcc` binary on the window count |
| 5 | Mint packet | band `UNASSIGNED` matches `docs/arcs/emitted-speed-arc.md:16-21`. Catalog row 7 columns, ledger row 5. `E259`, `E263` to `E266` are minted. One element holds: the doc section is the tool's first output and the mode its re-run |
| 6 | Position sweep | a bench tool that parses only ELFs this tree's compiler emitted; not applicable |

**Probe re-run.** The design's P3 script is
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/x6/slotwin2.py`,
64 lines, though §2 does not name it. Re-run on the design's eight ELFs, it
reproduces every cell of P3's table and every derived figure: 27,360, 6,640,
7,040 for `sB`; 1,453, 387, 392, 16, 16, 136 for `sI`; 31,824, 7,901, 7,837,
496, 496, 4,696 for `sD`; 57,177, 16,337, 14,525, 528, 512, 4,832, 944 for
`sA`; 3,011 instructions (11.0%), 874 loads and 405 stores; 13,680 of 27,360
and 15,738 of 31,824 slot moves. `sA-1` and `sD-1` rebuilt from their `.prog`
by `bin/chirality` are byte-identical to the design's ELFs. P4 at
N = 100,000, five runs each: `sB` 98 to 110, `sD` 114,743 to 114,750, `sA`
141,110 to 141,111 minor faults, a few pages off the design's ranges and inside
its 8-page claim. P5 was checked only for the `[rbp+disp8]` `mov` forms on
`sA`, none found; its `rsp` SIB and ALU-operand halves were not re-run. P1 was
not re-run; its ladder is the doc's at `:84-91`.

**Prior art.** No `FD` row pins `ptrace(2)`, Valgrind or Pin; the design names
them as owed research and the shape it picks is verified by its own probe, so
no figure here leans on an unpinned source.

**Next:** `pack.py emitted-speed/X6 --mint`, then the arc's requirement 4
`revisit` (RESCOPE).
