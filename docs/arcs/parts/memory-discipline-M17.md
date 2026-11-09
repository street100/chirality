---
row: memory-discipline/M17
arc: memory-discipline
title: the arena's committed pages advised huge, so a fresh page costs one fault per 2 MiB instead of one per 4 KiB
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-08
---

# memory-discipline/M17: the arena's committed pages advised huge

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**The row's id.** The roster carries this row at `docs/arcs/memory-discipline-arc.md:239`
under the id `memory-discipline/M16`, and the next line, `:240`, carries the kernel-buffer
row under the same id. That row is designed and minted (`docs/arcs/parts/memory-discipline-M16.md`,
`E298` at the last row of `docs/elements/catalog.md`). This design takes `M17`, the next
free id (`M1` to `M16` are rostered at `:100-110`, `:206-208`, `:238-240`), and the arc
row at `:239` owes the renumbering. This run does not edit the arc.

Measured 2026-11-08 at `HEAD` `689ffaa6` to `d5270151` (other lanes committed during the
run; nothing under `lib/lowering/tal`, `lib/lowering/x64` or `lib/lowering/compile-emit.chiral`
cited here moved), against `bin/chirality-bin` sha256 `ff0f419d6e1920a4…`. Probes live in
the session scratchpad's `m16p/`: `probe.py` (64 GiB `PROT_NONE` reserve and a commit, in
the entry stub's shape), `cap.py` (the same under a cgroup cap), `inject.py` (the shipped
compiler and a ChaCha ELF run under `ptrace`, a `madvise` injected after each `PROT_RW`
`mprotect`, then the program left to run). Every probe ran through `tools/contain/contain.sh`,
peak 1,105 MB, load average 1.4 to 3.0 from other lanes throughout.

## 1. The obligation

- **The row:** a fresh arena page stops costing one page fault per 4 KiB on the growing
  path. The kernel's own fault count for an allocation-heavy run falls by the factor the
  mechanism buys, read through the column E282's tracer already prints, with the zero
  contract kept and no new way for a run to fail.
- **Serves:** the author's direction of 2026-11-08 to build the highest-value
  optimizations first (`.planning/DISPATCH-QUEUE.md:1262`, re-ranked at `:1296`, where this
  row is item 3). Within [[arcs/memory-discipline-arc]] it is held to requirement 1
  (`docs/arcs/memory-discipline-arc.md`, requirement 1, peak bounded): the mechanism may
  raise peak by at most one 2 MiB tail, and §2.3 measures that. Requirement 4 places it:
  the change is a Linux crossing in the target floor (`lib/lowering/tal/sys.chiral`), and
  no `Mach` field and no `Alloc` instance changes. No numbered requirement of this arc names
  wall clock. Its home is this arc because the code is the arena's.
- **Goal:** [[goals/local-ai]], condition 6 (a CPU is enough): the compiler compiling
  itself and the suite are the measured subjects.

## 2. What the tree holds

**Bank.** [[banks/memory]] holds the arena under the bump allocator and names no page
policy. No bank names transparent huge pages or prefaulting; a grep of `docs/banks/` for
`HUGEPAGE`, `POPULATE` and `transhuge` returns nothing. The concept is one crossing on an
existing shard, so no bank is built for it. FD-147 (`records/findings.md:4905`) is the one
finding on this ground: it pins `mmap(2)` (KEMMAP2) and `madvise(2)` (KEMADVISE2) and settles
the zero promise on the arena's path.

### 2.1 The syscalls the arena issues today

| when | where | syscall, arguments |
|---|---|---|
| reserve, once, in the entry stub | `lib/lowering/compile-emit.chiral:62-74`, `reserve-bytes` at `:50` | `mmap(0, 64 GiB, PROT_NONE, MAP_PRIVATE\|MAP_ANONYMOUS = 0x22, -1, 0)`. No `MAP_NORESERVE` (FD-147 §0) |
| first commit, in the entry stub | `:83-89`, `init-commit` at `:51` | `mprotect(base, 256 KiB, PROT_READ\|PROT_WRITE)` |
| every later commit | `nb-arena-commit`, `lib/lowering/tal/sys.chiral:133-164` | ceiling test, then `mprotect(from, to - from, 3)` at `:146`; a refusal exits 2 through `nb-arena-fail` (`:120-123`, `exit_group`), an overrun of the reservation exits 1; success publishes `to` into `heapend` (`:159`) |
| growth | `nb-arena-grow`, `:176-204`, called from x64's `arena-grow` stub in `x-fin` (`lib/lowering/x64/mach.chiral:559`) when a bump passes `heapend` | the doubling arm (`:197-200`) commits up to `end + (end - base)`; the need arm (`:189-196`) commits `end + need` rounded up to 4 KiB, `M11`'s rounding |

Nothing populates and nothing advises. Each committed page takes its first write as a page
fault. Under `alloc-fixed` the arena never grows: `x-alo` traps past `heapend`
(`mach.chiral:457`, `:483`), so that policy lives in the stub's 256 KiB and never reaches
`nb-arena-commit` (`docs/benchmarks/crypto-kernel-allocation.md`, "The instrument":
`x-alo` and `x-bnw` only under `alloc-fixed`).

**Commit against touch.** The doubling arm makes the committed size `256 KiB * 2^k`. A run
that touches 634 MiB commits 1,024 MiB, measured: the compiler compiling
`prog/prose-lint.prog` issues 13 `PROT_RW` mprotects totalling 1,024 MiB (`inject.py`,
`committed_mb=1024`), and the ChaCha subject `sA` at N = 100,000 the same 13 and 1,024 MiB
for 577,600,000 B allocated. Commit runs from equal to touch up to just under twice it.

### 2.2 How faults are counted, and the zero contract

- **The instrument.** `tools/bench/step-count.py --faults K` reads `ru_minflt` from `wait4`
  over K untraced runs (`step-count.py:70-79`). `docs/benchmarks/crypto-kernel-allocation.md`
  §4 reads every subject's faults within 6 pages of the arena pages its arms predict:
  "Every fresh arena page faults once", `sA` 141,014 to 141,021 against 141,016.
- **The zero contract.** `E255`, built, Phase 56 (`docs/elements/ledger.md:508`), pins a
  fresh cell reading zero past a growth under both policies. FD-147 grounds it on
  KEMMAP2:175 "its contents are initialized to zero." for `MAP_ANONYMOUS`, with no
  qualifier on page size. `E82`'s reset zeroes by a fill (`rep stosq`,
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:511`) and never calls
  `madvise`, so no reset splits a huge page.
- **The arena never frees.** `records/author-calls.md:749` is open with (a) recommended: bulk
  reclamation only. A huge page is therefore never left partly resident by a free.

### 2.3 Probes

**This host.** `/sys/kernel/mm/transparent_hugepage/enabled` reads `always [madvise] never`,
`defrag` reads `always defer defer+madvise [madvise] never`, `shmem_enabled` reads `never`.
Kernel 6.12.109, 12 vCPU, `MemTotal` 8,153,320 kB. The virtio balloon (`virtio0`, device 5)
negotiates free page reporting, and `page_reporting_order` reads 9: every free 2 MiB block
is reported to the host.

**P1, the mechanism alone** (`probe.py`, a 64 GiB `PROT_NONE` reserve, commit, then every
byte written; medians; faults from `/proc/self/stat`, the counter `ru_minflt` sums):

| shape | 64 MiB, 9 reps: faults, total ms | 256 MiB, 5 reps: faults, total ms |
|---|---|---|
| today: `mprotect`, lazy faults | 16,384, 29.6 | 65,552, 112.2 |
| `mprotect` then `MADV_POPULATE_WRITE` | 16,384, 22.9 (15.1 in the madvise) | 65,552, 81.8 |
| `mmap(MAP_FIXED\|MAP_POPULATE)` over the range | 16,384, 21.3 | 65,553, 85.7 |
| `MADV_HUGEPAGE` on the reserve, lazy | 32, 10.4 | 137, 38.3 |
| `MADV_HUGEPAGE` then `MADV_POPULATE_WRITE` | 32, 13.4 | 146, 53.0 |

Both huge rows read `AnonHugePages` equal to the whole range. Every populated range read
zero on a sampled page per 61. The reserve's base came back 2 MiB-aligned in every run.
**Populated faults are counted.** The kernel charges each page a populate call faults in to
the task's minor-fault count, so under either populate shape the tracer's column does not
move.

**P2, the shipped compiler** (`inject.py` on `bin/chirality-bin` compiling the 1,084,563 B
blob of `prog/prose-lint.prog`, 9 interleaved reps):

| run | faults | wall median | user median | sys median | maxrss |
|---|---|---|---|---|---|
| control (a `getpid` injected at each commit) | 162,288 to 162,306 | 3.122 s | 2.777 s | 0.315 s | 650,356 kB |
| `MADV_HUGEPAGE` on each committed chunk | 17,240 to 17,244 | 3.124 s | 2.690 s | 0.435 s | 650,696 kB |
| `MADV_POPULATE_WRITE` on each committed chunk, 5 reps, cap 2,048 MB | 278,586 to 278,589 | 3.403 s (control 3.184 s) | | 0.305 s (control 0.260 s) | 1,115,508 kB |
| the same under the default cap of 1,024 MB (`bin/chirality:43`) | killed | | | | `oom_kill=1`, SIGKILL inside the injected madvise |

One whole-reservation huge run read `thp_fault_alloc` +284, `thp_fault_fallback` 0 and
`compact_stall` 0 in `/proc/vmstat`. 284 huge pages are 568 MiB of arena. The 17,240 faults
left are the stack under `ulimit -s unlimited` (stack memory is outside THP, KEMADVISE2:374),
the binary and the first 2 MiB.

**P3, the ChaCha subject** `sA` (`tools/bench/crypto-kernel.sh`'s generator, N = 100,000,
577,600,000 B, compiled by `bin/chirality compile`; 9 interleaved reps):

| run | faults | wall median | sys | maxrss |
|---|---|---|---|---|
| control | 141,146 to 141,163 | 0.772 s | 0.167 to 0.240 | 563,968 kB |
| `MADV_HUGEPAGE` on each committed chunk | 917 to 920 | 0.765 s | 0.048 to 0.350 | 565,260 kB |

The huge runs split in two: three at 0.048 to 0.088 s sys and 0.536 to 0.627 s wall, six at
0.13 to 0.35 s sys and 0.67 to 1.07 s wall. The control's sys never split. The reading
consistent with the host above: a huge page comes from a free 2 MiB block, which free page
reporting has handed back to the host, so its first touch also faults on the host and shows
as guest sys time. A 4 KiB page comes from low-order free lists the balloon does not report.
The split is this VM's. A host without free page reporting (shredtower) is unmeasured.

**P4, the failure under a cgroup cap** (`cap.py`, 256 MiB under a 128 MB `memory.max`): with
`MADV_POPULATE_WRITE` the process is killed inside the madvise, which never returns
`ENOMEM`; with `MADV_HUGEPAGE` it is killed at the touch that crosses the cap, as today.
KEMADVISE2:675 states it: "the process can be killed at any moment when the system runs out
of memory."

**The row's premise, measured.** "A quarter of wall clock" is `sA`'s
(`docs/benchmarks/crypto-kernel-allocation.md:216`). For the compiler compiling a large
program, sys is 0.26 to 0.46 s of 2.7 to 4.9 s wall, 8% to 12%, and faults are part of that.
Row D6 of `docs/benchmarks/OPT-CANDIDATES-2026-09.md:378` names a reclaim or rewind point as
its remedy. This row takes the fault half of D6 and none of its reclaim.

### 2.4 Prior art

- **The JVM** offers both shapes as opt-in flags. `-XX:+UseTransparentHugePages` madvises the
  Java heap; `-XX:+AlwaysPreTouch` touches every heap page at startup, the populate shape,
  bought for later latency. Shipilëv measures pre-touch as faster under THP, and recommends
  the kernel's `madvise` mode over `always`.
- **Go** marked all new heap memory `MADV_HUGEPAGE` on Linux, then stopped mutating huge
  page state in the 1.21 series: `MADV_COLLAPSE`, and faults on `MADV_HUGEPAGE` memory under
  the `madvise` defrag mode, can enter direct reclaim (issue 63335), and a heap that returns
  memory grew under `max_ptes_none` (issue 64332). The first applies here. The second needs
  frees, which this arena does not do (§2.2).

Unpinned, read 2026-11-08 through web search: https://shipilev.net/jvm/anatomy-quarks/2-transparent-huge-pages,
https://golang.org/issue/63335, https://golang.org/issue/64332,
https://go.googlesource.com/proposal/+/refs/heads/master/design/59960-heap-hugepage-util.md,
https://www.kernel.org/doc/html/v6.17/admin-guide/mm/transhuge.html. Owed to an `FD` row
(§7).

## 3. The delta

1. `nb-arena-commit` asks the kernel for nothing beyond `PROT_RW`, so every arena page
   faults alone: 141,147 faults for `sA`, 162,289 for one large compile (§2.3).
2. No `madvise` crossing exists: `lib/lowering/tal/target-linux.manifest:26-30` registers
   `mmap` 9, `mprotect` 10 and `munmap` 11, and no number 28.
3. No gate reads the fault count. §4 of the benchmark is a measurement run by hand.
4. The THP setting the gain depends on is written nowhere in the tree.

**Verdict:** a real delta, one crossing and one gate. The populate shapes the row names are
measured worse than today on this tree's growth curve (§2.3, P2 and P4), so the delta is
the huge-page advice alone.

## 4. The shapes

### Shape A: `MAP_POPULATE` on each commit mapping

- **Form:** `nb-arena-commit` replaces `mprotect` with
  `mmap(from, to - from, PROT_RW, MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED|MAP_POPULATE, -1, 0)`
  over the reserved range. The commit today is an `mprotect` and owns no mapping, so this
  shape adds `MAP_FIXED` remapping inside the reservation.
- **Costs:** the whole commit is zeroed up front. Under doubling that is up to just under
  twice the touch: 1,024 MiB for 634 MiB touched. P1 buys 24% to 28% of the fault time, P2
  loses: 278,588 faults, 1,115,508 kB resident and a slower median. A populate that cannot
  complete is not reported (KEMMAP2:382 "call doesn't fail if the mapping cannot be
  populated").
- **Forbids:** nothing new. It moves the cgroup kill to commit and enlarges it to the
  commit (P2: killed at 1,024 MB on a compile that peaks at 650 MB).

### Shape B: `MADV_POPULATE_WRITE` on the committed range

- **Form:** after the `mprotect` at `sys.chiral:146`, `madvise(from, to - from, 23)`.
- **Costs:** a kernel floor of Linux 5.14 (KEMADVISE2:628). The same up-front zeroing and
  the same resident and cap costs as A (P2). An error comes back as a value, KEMADVISE2:638
  "MADV_POPULATE_WRITE does not hide errors,", but a cgroup cap kills before any error
  returns (P4, KEMADVISE2:675). The tracer's column does not move (P1), so the row's gate
  cannot see it.
- **Forbids:** a fault after a successful commit.

### Shape C: `MADV_HUGEPAGE` on each committed chunk, faults left lazy

- **Form:** after the `mprotect` at `sys.chiral:146` succeeds,
  `madvise(from, to - from, MADV_HUGEPAGE = 14)`, its result discarded, then `heapend` is
  published as today. One new wrapper `nb-sys-madvise` (nr 28) and its manifest row.
- **Costs:** one syscall per growth, 12 per large run. Resident memory rounds up to a
  2 MiB page at the cursor (KEMADVISE2:325-326); measured +340 kB on the compile and
  +1,292 kB on `sA`. The gain depends on the host's THP mode (`always` or `madvise`), and
  under the `madvise` defrag mode a fault may enter direct reclaim (Go, §2.4). On this VM
  the wall clock does not move in median (§2.3). The first 2 MiB stays in 4 KiB pages: the
  stub's 256 KiB is never advised, so the first PMD straddles two VMAs.
- **Forbids:** nothing a program can observe. Contents, protection and failure stay as
  today.

### Shape D: C and B together

- **Form:** both madvises on each chunk.
- **Costs:** B's floor, resident and cap costs, and slower than C alone in P1 (53.0 ms
  against 38.3 ms at 256 MiB).

## 5. The call

- **Chosen: Shape C.** It is the only shape measured no worse than today on every axis: the
  fault count falls 154-fold on `sA` and 9.4-fold on the compile (the arena's share
  512-fold, the remainder stack), resident grows by under one huge page, the cap's failure
  stays where it is, and the wall-clock median holds. A and B zero a commit the doubling arm
  sizes up to twice the touch, are slower on the compile, and turn a compile that fits the
  default cap into a SIGKILL. B also hides from the tracer. D inherits B's costs.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which policy of E268's grid takes it | RESOLVED: `alloc-growing` | The advice sits in `nb-arena-commit`, which only the growing path reaches (`mach.chiral:559`). `alloc-fixed` lives in the stub's 256 KiB (§2.1), smaller than one huge page, so it changes nothing there. No `Alloc` field and no `Mach` hook changes, so `E268`'s goldens, which are hook emissions, do not move. `E268` is at `design` (`docs/elements/ledger.md:521`); whichever builds second re-runs the other's gate |
| 2 | The zero contract | RESOLVED: kept | KEMMAP2:175 carries no page-size qualifier, and P1 read zero across fully huge-backed ranges. Phase 56 (`E255`) re-runs unchanged after promotion. Its Z6 cell is 8 MiB past a growth, so after this row it lands in huge pages on a host whose mode is not `never`; the SPEC shows that with `thp_fault_alloc` around Z6 |
| 3 | The failure under a cgroup cap | RESOLVED: unchanged, a kill at first touch | P4 measures it. The populate shapes would move it to commit and enlarge it, still a SIGKILL (KEMADVISE2:675), so `nb-arena-fail` could not report it under any shape. Its codes 1 and 2 stay as they are. A huge charge that fails falls back to 4 KiB pages (`transhuge.rst`, owed in §7), so no new failure exists. The honest report is the harness's: `contain.sh` prints `oom_kill` (`tools/contain/contain.sh:140-143`) |
| 4 | `madvise`'s result | RESOLVED: discarded | It is advice. `EINVAL` on a kernel without `CONFIG_TRANSPARENT_HUGEPAGE` (KEMADVISE2:388-389) costs speed and no byte. The gate's host verdict (§5c) is where a missing gain becomes visible |
| 5 | The kernel floor and the profile | RESOLVED: no new floor, the THP mode stated | `MADV_HUGEPAGE` is in Linux since 2.6.38 (KEMADVISE2:308). The manifest row for 28 carries a comment naming the dependency: `enabled` at `always` or `madvise` gives the gain, `never` gives today's faults. The benchmark record names the mode it ran under |
| 6 | Advise per chunk, or the whole reservation once | RESOLVED: per chunk | Per chunk is stateless and needs no new cell. The whole reservation at the stub would advise the first 256 KiB too and win one PMD, at the price of re-laying the 224-byte stub, whose jumps and `call` offset are hand-counted (`compile-emit.chiral:41-49`) |
| 7 | `M11`'s 4 KiB rounding on the need arm | RESOLVED: kept | A need-arm target ending inside a 2 MiB page leaves that page's head in 4 KiB pages, at most 511 extra faults per need-arm growth. The doubling arm's targets are `base + 256 KiB * 2^k`, whole huge pages from 2 MiB up. Rounding the need arm to 2 MiB buys under 2 MiB of faults and is not taken |
| 8 | Direct reclaim under `defrag=madvise` | RESOLVED: measured, not gated | Go's issue 63335. P2's run read `compact_stall` 0. The step 2 record carries `compact_stall` and `thp_fault_fallback` beside each wall-clock figure |
| 9 | The row's value on this VM | carried to the orchestrator, not this design's | §2.3: neutral wall clock in median here, bimodal on `sA` by free page reporting, unmeasured on bare metal. Where the row ranks in the performance wave is the queue's order (`.planning/DISPATCH-QUEUE.md:1296`), and this design reports the measurement to it |

No NEEDS-AUTHOR.

## 5c. The gate

Every gate is chirality, judge native, front end shell (`records/author-calls.md:546`, `:547`);
every row owes a run mutant (`:549`). Phase 101, `tools/test/arena-huge.sh` and
`prog/gate-arena-huge.chiral`, on the Phase 61 judge pattern.

- **The host row first.** The front end reads `/sys/kernel/mm/transparent_hugepage/enabled`.
  At `never`, or with the file absent, every fault row prints `HOST` with the mode read and
  the phase does not print a pass. `E257`'s host refusal as its own verdict is the precedent.
- **The reading.** For each subject, `ru_minflt` and `ru_maxrss` from `wait4`, five untraced
  runs, min and max, as `step-count.py --faults` does. The ratio is faults per resident
  4 KiB page, `faults / (maxrss_kb / 4)`. It needs no constant: today it reads 0.998 on the
  compile and 0.999 on `sA`; after, 0.106 and 0.0065 (§2.3).
- **Row F1, `sA`:** the ChaCha subject at N = 100,000 reads a ratio at or below 1/4.
- **Row F2, one compile:** the compiler under test compiling a fixed blob reads a ratio at or
  below 1/4. The SPEC picks the blob; P2's `prose-lint.prog` peaks at 650 MB, and a blob
  the suite already compiles is kinder to a loaded box.
- **Run mutants,** each red on F1 and F2. Both patch bytes of the built subject ELF and of a
  copy of the compiler binary, so neither needs a compiler build:
  M-ADVICE, the advice immediate 14 rewritten to 0 (`MADV_NORMAL`), the flag removed;
  M-NOCALL, the syscall number 28 rewritten to 39 (`getpid`), the madvise dropped. The SPEC
  finds the byte pattern and proves it unique in each image.
- **The zero row** is Phase 56, unchanged and green.
- **Measured, not gated:** wall, user and sys medians before and after for `sA` and the
  compile, interleaved, with load average, the THP mode, `thp_fault_alloc`,
  `thp_fault_fallback` and `compact_stall` deltas, recorded in
  `docs/benchmarks/crypto-kernel-allocation.md` beside §4, and the self-build's wall clock
  beside the performance wave's baseline.

## 6. The mint packet

- **Elements:** one. The crossing, its manifest row and the call in `nb-arena-commit` are one
  change; the gate is its check.
- **Band:** `UNASSIGNED`. The arc's `E81-E85` are minted ([[decisions/decision-lane-split]]);
  the next free number at mint.
- **Phase:** 101. `tools/test/run-tests.sh:423-424` registers 95 and 100; 96 to 99 are named
  in specs and parts; no file under `docs/`, `.planning/`, `tools/` or `records/` names 101
  today (grep, 2026-11-08). The mint re-checks, since other lanes are designing in parallel.
- **Catalog row:**
  `| E<NN> | **The arena's committed pages advised huge.** nb-arena-commit follows each successful PROT_RW mprotect with madvise(from, to - from, MADV_HUGEPAGE), its result discarded, through a new nb-sys-madvise wrapper (nr 28) and its target-linux.manifest row, so a fresh arena page faults once per 2 MiB where THP is in always or madvise mode; contents, protection and failure unchanged; alloc-growing only, alloc-fixed never commits past the stub | law | madvise(2) MADV_HUGEPAGE (KEMADVISE2:308-346, pinned at FD-147's source); JVM -XX:+UseTransparentHugePages; Go's heap marking and its 1.21 retreat (issues 63335, 64332; unpinned, owed to an FD row) | published-pattern | the performance wave's item 3 (2026-11-08); row D6's fault half; sA 141,147 faults to 919 and one compile 162,289 to 17,242, measured; populate shapes measured worse on the doubling curve | SH |`
- **Ledger row:**
  `| E<NN> | arena-huge | design | Check: a native gate, phase 101, with a host row reading transparent_hugepage/enabled (HOST at never); rows F1 (sA at N=100000) and F2 (one compile) each reading ru_minflt over ru_maxrss/4 at or below 1/4 over five untraced runs; mutants M-ADVICE (advice 14 to 0) and M-NOCALL (syscall 28 to 39), byte patches of the subject ELF and of a compiler copy, each red on F1 and F2; Phase 56 unchanged and green; wall clock recorded, not gated; BUILD RULE converging, since every image linking nb-arena-grow moves | memory-discipline/M17, E255, E90 | SH |`
- **Steps:** two. Step 1: `nb-sys-madvise-t` in `sys.chiral` (about 5 lines with its
  comment, beside `nb-sys-mprotect-t` at `:113`), its registration in the table at `:2939`,
  three instructions in `nb-arena-commit`'s success arm between `:146` and `:159`, one
  manifest row with its comment; build, fixpoint and promotion. Step 2: the gate phase, a
  front end of about 90 lines and a judge of about 150, the `run_phase` line, and the
  benchmark record.
- **Size:** 6 files: `lib/lowering/tal/sys.chiral` (about 10 lines),
  `lib/lowering/tal/target-linux.manifest` (2), `tools/test/arena-huge.sh` (new),
  `prog/gate-arena-huge.chiral` (new), `tools/test/run-tests.sh` (1),
  `docs/benchmarks/crypto-kernel-allocation.md` (a section). Basis: the wrapper copies
  `nb-sys-mprotect-t`'s three-argument form; the gate copies Phase 61's layout.
- **What the SPEC owes:** the exact TAL of the call and its register numbering inside
  `nb-arena-commit`'s frame (16 registers today, `:134`); whether the compiler's image and the
  image pins move (`tools/test/samples/e39/corpus.tsv`, Phase 25's base, Phase 61's `Q`), the
  PRB-178 lesson; the entry stub unchanged, by byte comparison; `E268`'s grid re-run if it has built; the
  mutants' byte patterns and their uniqueness; the F2 blob; the Z6 huge-page reading; and
  the `FD` row of §7 landed before its own audit.
- **Related:** [[arcs/memory-discipline-arc]], `docs/arcs/parts/memory-discipline-M10.md`,
  `docs/elements/specs/E255-zero-contract-pinned-SPEC.md`,
  `docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md`,
  `docs/elements/specs/E90-arena-grow-crossing-SPEC.md`,
  `docs/benchmarks/crypto-kernel-allocation.md` §4.

## 7. Research owed

One `FD` row, through `research`, with `tools/xlat/xlat.sh` pins:

1. `MADV_HUGEPAGE`'s semantics and its cost, already in the pinned KEMADVISE2 at
   `:308-346` and `:384-390`: the waste sentence (`:325-326`), the alignment condition
   (`:318-320`), the `CONFIG_TRANSPARENT_HUGEPAGE` dependency.
2. `MAP_POPULATE` (KEMMAP2:376-387) and `MADV_POPULATE_WRITE` (KEMADVISE2:628-675), pinned,
   for the rejected shapes' record.
3. `Documentation/admin-guide/mm/transhuge.rst` at 6.12, unpinned: the `enabled` and
   `defrag` modes, direct reclaim under `madvise`, the memcg charge fallback
   (`thp_fault_fallback_charge`), and the zeroing of an anonymous huge page.
4. `mm/memory.c` at 6.12, unpinned: `mm_account_fault` charging a fault taken for GUP,
   populate's path, to the task's `min_flt`, which P1 measures.
5. The anonymous-mapping alignment to 2 MiB (`thp_get_unmapped_area` for anonymous memory),
   measured here on every run, unpinned.
6. Free page reporting at `page_reporting_order` 9, the balloon's `REPORTING` feature, as the
   cause of §2.3's split: a hypothesis from the host's configuration, unproven by a probe.
7. The JVM and Go sources of §2.4.
