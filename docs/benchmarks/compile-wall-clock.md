---
node: benchmarks-compile-wall-clock
layer: benchmark
related: [benchmarks/README, benchmarks/test-suite-wall-clock, benchmarks/crypto-kernel-allocation, arcs/parts/lowering-and-emit-LE45, arcs/emitted-speed-arc]
status: measured
updated: 2026-11-09
---

# The compile's wall clock, split, and the suite's, per phase

The performance wave's baseline (`.planning/DISPATCH-QUEUE.md` §Performance wave,
re-ranked): one fixture compile split into resolve, load, lower and emit; the
self-build; the suite's wall clock per phase; and the contention probe the problem
lens owes for the four-second compile that read red at 300 s beside another suite
(PRB-199, `records/lenses/problems.md`). It is taken before any of the wave's six
items lands, and the wave re-takes it after each landing. This document states no
bar.

**Headline.** A floor-sized fixture compile (`e168_cap_thread.prog`, 70 modules)
takes **4.18 s** median through `bin/chirality compile` (band 3.34 to 5.27 s, ten
runs): the shell resolver **27.5 %**, the load (parse, elaborate, type-check,
totality, specialize) **40.8 %**, closure pass and bridge 8.7 %, the back lowering
7.4 %, emit 9.4 %, the front door's own shell 6.2 %. The self-build takes **2.56 s**
median, 91 % of it user time. The suite ran **30 m 45 s**, 1175 passed and 0
failed; its slowest phase is Phase 61 at 198 s, 10.7 %. One compile beside the suite
ran 1.5x its quiet median, with no `memory.events` `high` or `max` and no file
refaults in either cgroup.

## Host, date, rig

```
date      2026-11-08T23:10:39-05:00 to 2026-11-09T00:19:45-05:00
kernel    Linux 6.12.109 #1 SMP PREEMPT_DYNAMIC, x86_64
cpu       Intel(R) Xeon(R) Processor, 2496.000 MHz, 12 vCPU, no pinning
memory    MemTotal 8153320 kB, MemAvailable 7.0 GB at start, no swap
thp       always [madvise] never
head      caab75a09669a866f09f6eff1e88be49784380c3 at the start;
          d334e1e0 when the suite started (docs only between them: no path
          under lib/, prog/, bin/ or tools/ changed)
compiler  bin/chirality-bin sha256 ff0f419d6e1920a40b667c36d38ab07a7b77fe63e878b95985be08b992c0fe06, 2,048,376 B
resolver  bin/chirality-resolve.sh sha256 e633085b132b6846cb59ae2be5fef2a4e02c2bd07b94e3326768d90f50a1d6ea
front     bin/chirality sha256 ca52b23afb43e392157fbca346da96875001942cc1ce055a1297aac2011a0977
shells    bash 5.2.15, python 3.11.2 (the timing harness only)
```

`bin/chirality-bin` is the fixpoint of the tree's compiler sources: all fifteen
self-builds below are byte-identical to it. The working tree held other lanes'
uncommitted edits, none under `lib/` or `prog/` source the compiler reads. One of
them is in `tools/test/run-tests.sh` (a `run_phase 46` line for an uncommitted
`peel-index.sh`, and `run_phase 81` moved to the end), so the suite measured here
is HEAD's suite plus Phase 46.

**The quiet-machine rule.** Before the first run, the contained groups were polled
for any populated group with `memory.max` of 2 GB or more. None was populated at the
first poll (2026-11-08T23:09:16), so the wait was **0 s**. A 1024 MB group of another
lane (an audit sweep, then `effect-row.sh`, then `apply-word.sh`) came and went throughout; each
measurement below logged the populated groups beside it, and the method says how
many runs had one. A second suite (another lane's, at 3072 MB) started at 23:50
after this one ended; the one measurement taken beside it (the Phase 7 sweep) was
discarded and re-taken after a second wait of **1,500 s** (25 polls at 60 s, until 2026-11-09T00:17:42).

## Method

- **Containment.** Every measured command ran as
  `tools/contain/contain.sh -m 2048 -t 900 -- python3 -I rus.py LABEL -- bash -c '<cmd>'`,
  one at a time, never `CHIRALITY_UNCONTAINED`. The suite ran as
  `tools/test/run-tests.sh` bare, which contains itself at 3072 MB. The contention
  probe's compile ran at `-m 1024`.
- **The instrument.** Neither `/usr/bin/time` nor `ts` is installed. `rus.py`
  (session scratch, 16 lines, given under Re-running) forks the command, `wait4`s it and prints wall
  (`time.monotonic`), `ru_utime`, `ru_stime`, `ru_maxrss`, `ru_minflt`, `ru_majflt`
  and the exit code. `wait4`'s rusage covers the child and every descendant it
  reaped, so a shell pipeline's forks count; `ru_maxrss` is the largest single
  process, not the sum. Wall includes process start.
- **Runs.** Items 1 and 2 ran as five interleaved rounds (every measurement once per
  round), twice: ten runs per row. The first five ran beside the other lane's 1024
  MB group in 33 of 105 measurements, the second five in 56; the band did not narrow
  in the runs with no other group populated, so the tables quote all ten. Min,
  median and max are given; no run is dropped.
- **The stage split.** `bin/chirality check` is a full compile with the ELF thrown
  away (`bin/chirality:161-165`), so the CLI cannot separate checking from lowering.
  Three scratch drivers, each `prog/compiler.prog` with its `compile-main` cut short,
  were compiled by `bin/chirality-bin` from the unchanged library and run on the
  same blob as the compiler:
  `st1` runs `front-load` (`lib/lowering/compile-front.chiral:511-518`: the load,
  `tot-gate`, `specialize-singletons`, `seal-erase`); `st2` adds `front-round`
  (`:519-520`, closure conversion and the bridge); `st3` adds `back-program-x`
  (`lib/lowering/compile-back.chiral:427`). The full compiler adds `emit-elf-m`
  (`lib/lowering/compile-emit.chiral:376`). A stage's cost is the difference of
  medians; each driver pays process start and the read of the blob once, as the
  compiler does.
- **The resolvers.** The shell provider is the build rule's recipe
  (`docs/definitions/working-discipline.md:27-28`). `prog/resolve.prog` takes a
  module key and cannot bundle a `.prog` root
  (`docs/arcs/parts/lowering-and-emit-LE45.md` §2), so the native side ran LE45's two
  scratch drivers unchanged, rebuilt with `bin/chirality-bin`: `fileroot`
  (`bundle-src`, the library as built) and `stream` (the library's
  `resolve-all-list` and `rev-mods`, each module `put` in turn). Both read
  `-L lib`, `-L prog` and a file path on stdin.
- **The suite.** Every output line was stamped with bash's `$EPOCHREALTIME` as it
  arrived; a phase's time runs from its `=== Phase N:` banner to the next banner.
  A sampler read the suite's cgroup every 5 s: `memory.current`, `memory.events`
  (`high`, `max`, `oom_kill`) and `memory.stat` (`workingset_refault_file`,
  `workingset_refault_anon`, `pgmajfault`, `pgfault`).

## 1. Import resolution alone

Commands, from `/workspace/chirality`:

```
. bin/chirality-resolve.sh; chirality_blob_file lib:prog <root> > blob                 # shell
printf -- '-L lib\n-L prog\n%s\n' <root> | stream   > blob                            # native, streamed
printf -- '-L lib\n-L prog\n%s\n' <root> | fileroot > blob                            # native, bundle-src
```

Wall in seconds over ten runs (min, median, max); user and system are medians;
RSS is the largest process; faults are the range.

| root | provider | wall min | median | max | user | sys | RSS | minor faults | major faults |
|---|---|---|---|---|---|---|---|---|---|
| `prog/compiler.prog`, 64 modules, 1,048,174 B | shell | 0.867 | **1.038** | 1.291 | 0.482 | 0.415 | 7.0 MB | 56,421–59,081 | 2,649–2,943 |
| | native streamed | 0.112 | **0.130** | 0.241 | 0.059 | 0.023 | 19.1 MB | 5,544–5,592 | 20–41 |
| | native `bundle-src` | 0.427 | 0.562 | 0.663 | 0.475 | 0.056 | 144.6 MB | 37,684–37,745 | 23–36 |
| `e168_cap_thread.prog`, 70 modules, 1,162,769 B | shell | 0.989 | **1.151** | 2.528 | 0.534 | 0.456 | 6.9 MB | 61,798–64,303 | 2,800–3,188 |
| | native streamed | 0.110 | **0.147** | 0.376 | 0.070 | 0.024 | 20.4 MB | 5,881–5,923 | 18–32 |
| | native `bundle-src` | 0.525 | 0.750 | 1.272 | 0.612 | 0.082 | 177.9 MB | 46,194–46,242 | 20–37 |
| `e100_poly_ho.prog`, 3 modules, 19,189 B | shell | 0.076 | 0.102 | 0.117 | 0.029 | 0.030 | 7.0 MB | 4,210–4,347 | 229–281 |
| | native streamed | 0.012 | 0.018 | 0.021 | 0.006 | 0.003 | 7.0 MB | 732–759 | 17–34 |
| | native `bundle-src` | 0.012 | 0.018 | 0.024 | 0.002 | 0.006 | 7.0 MB | 751–779 | 20–43 |

**Every native blob is byte-identical to the shell's**: 60 `cmp`s (three roots, two
drivers, ten runs), no difference. The shell's blobs agree across all ten runs.

LE45 §2 measured the same three columns on 2026-11-08 at `01f01c06`. Reproduced
here, not copied: shell on the compiler root 1.265 and 1.586 s there, 0.867 to
1.291 s here; streamed 0.147 to 0.170 s there, 0.112 to 0.241 s here; `bundle-src`
0.646 and 0.945 s there, 0.427 to 0.663 s here; the fixture's shell 1.253 s there,
median 1.151 s here. The native peaks agree (148 MB and 21 MB there, 144.6 MB and
19.1 MB `ru_maxrss` here; the shell's 9 MB there is a group peak, its largest process
7 MB here). The finding stands: the streamed resolver is **8x** the shell on a
large root and **6x** on a three-module one, and `concat-mods` is most of
`bundle-src`'s cost.

The shell's system time is nearly its user time, and its major faults run about
2,900 per large root against about 30 for one native process: each forked helper
faults its binary's pages in. The process count was not re-counted here (LE45: 267
for the compiler root, 291 for the fixture).

**Phase 7's shape**, LE45's 112-root row, re-taken as one run per leg: every root
`grep -rl '^(def compile-main' lib prog` finds (no symlinks), each resolved as
`run-tests.sh:190` resolves it, then each non-`_reject_` blob compiled as
`run-tests.sh:191` compiles it.

Re-taken at 00:17 with no 2 GB group populated (the streamed and compile legs ran
beside another lane's 1024 MB `apply-word.sh`):

| leg | wall | user | sys | minor faults | major faults | result |
|---|---|---|---|---|---|---|
| shell provider, 112 roots | **42.837 s** | 19.347 | 16.168 | 2,350,768 | 121,821 | |
| native streamed, 112 roots | **4.948 s** | 1.730 | 0.744 | 151,040 | 2,483 | 112 of 112 blobs byte-identical to the shell's |
| `bin/chirality-bin` on each shell blob, 104 roots | **36.636 s** | 31.144 | 4.293 | 2,662,062 | 3,961 | 101 compiled, 3 failed: the three `KNOWN_FAIL` roots |

LE45 measured 49.753 s and 5.421 s for the two resolve legs; this run's legs beside
the other suite (discarded) read 47.759 s, 4.920 s and 36.724 s. **Across the tree's
roots the shell resolve costs more than the compile**: 0.38 s a root against 0.35 s,
54 % of the two legs. The legs sum to 79.5 s, and Phase 7 inside the suite (§4)
took 64.8 s 55 minutes earlier. That gap is not explained, and is left unexplained
rather than guessed; it is the size of the run-to-run wobble the stage drivers show
in §2.

## 2. One fixture compile, split

Commands:

```
bash bin/chirality check   <fixture>                              # CLI check
bash bin/chirality compile <fixture> -o elf                       # CLI compile, end to end
ulimit -s unlimited; st1 < blob; st2 < blob; st3 < blob           # stage drivers on the shell blob
ulimit -s unlimited; bin/chirality-bin < blob > elf               # the compile proper
```

| measure | `e168_cap_thread` min | median | max | user | sys | RSS | minor faults | `e100_poly_ho` min | median | max |
|---|---|---|---|---|---|---|---|---|---|---|
| CLI `check` | 3.549 | 4.380 | 5.356 | 3.447 | 0.739 | 652 MB | 231,602–234,399 | 0.137 | 0.171 | 0.206 |
| CLI `compile` | 3.335 | **4.181** | 5.266 | 3.252 | 0.715 | 652 MB | 231,639–233,967 | 0.147 | **0.179** | 0.213 |
| resolve, shell (§1) | 0.989 | 1.151 | 2.528 | 0.534 | 0.456 | 7 MB | 61,798–64,303 | 0.076 | 0.102 | 0.117 |
| `st1`, load | 1.121 | 1.704 | 2.910 | 1.633 | 0.060 | 120 MB | 31,167–31,219 | 0.014 | 0.019 | 0.030 |
| `st2`, + closure and bridge | 1.505 | 2.069 | 2.832 | 1.965 | 0.079 | 151 MB | 39,141–39,207 | 0.016 | 0.020 | 0.033 |
| `st3`, + back lowering | 1.874 | 2.378 | 3.552 | 2.199 | 0.141 | 370 MB | 94,952–95,023 | 0.019 | 0.021 | 0.054 |
| compile proper, + emit | 2.189 | **2.771** | 4.244 | 2.505 | 0.228 | 652 MB | 167,051–167,095 | 0.034 | 0.039 | 0.067 |

The CLI's ELF and the compile proper's ELF are byte-identical in every run, and
`check` costs what `compile` costs: it is the same compile.

**The split, as shares of the CLI compile's median:**

| leg | `e168_cap_thread` | share | `e100_poly_ho` | share |
|---|---|---|---|---|
| resolve (shell provider) | 1.151 s | **27.5 %** | 0.102 s | **57 %** |
| load: parse, elaborate, type-check, totality, specialize (`st1`) | 1.704 s | **40.8 %** | 0.019 s | 11 % |
| closure pass and bridge (`st2` less `st1`) | 0.365 s | 8.7 % | 0.001 s | 1 % |
| back lowering (`st3` less `st2`) | 0.309 s | 7.4 % | 0.001 s | 1 % |
| emit (compile proper less `st3`) | 0.393 s | 9.4 % | 0.018 s | 10 % |
| the front door's shell: `mktemp`, `grep`, `chmod`, bash start | 0.262 s | 6.2 % | 0.038 s | 21 % |
| **lower and emit together** | 1.067 s | **25.5 %** | 0.020 s | 11 % |

On the minima instead of the medians the fixture's shares come out resolve 29.7 %,
load 33.6 %, lower and emit 32.0 %, front door 4.7 %: the same order. The stage
deltas on `e100_poly_ho` sit inside the run-to-run wobble except emit, which carries
a fixed cost of about 18 ms and 2,500 page faults (10 MB) even for a three-module
program.

Two readings:

- **The load is the largest leg of the compile proper**, 61 % of the fixture's
  2.77 s, and almost all user time. Lowering and emit together are 39 %.
- **Memory grows in the back half.** The load holds 120 MB; the back lowering takes
  it to 370 MB and emit to 652 MB. The minor faults track it page for page:
  167,051 faults × 4 KiB is 652 MiB, the arena faulting each fresh page once.

## 3. The self-build

```
. bin/chirality-resolve.sh; chirality_blob_file lib:prog prog/compiler.prog > blob
(ulimit -s unlimited; bin/chirality-bin < blob > C1)
```

| measure | min | median | max |
|---|---|---|---|
| wall, fifteen runs | 1.998 s | **2.556 s** | 2.940 s |
| wall, the last five, no other group populated | 1.998 s | 2.254 s | 2.797 s |
| user (median) | | 2.341 s | |
| sys (median) | | 0.213 s | |
| peak RSS | | 623 MB (`ru_maxrss` 637,940 kB; contain peak 638 MB) | |
| minor faults | 159,616 | | 159,645 |
| major faults | 37 | | 50 |
| `cmp C1 bin/chirality-bin` | | identical, fifteen of fifteen | |

**Where it goes.** User 91.3 % of CPU, system 8.7 % (pooled over the fifteen); CPU
is 99.2 % of wall, so the build does not wait on anything. 159,6xx faults × 4 KiB is 623.5 MiB:
every page of the peak is faulted once and none is returned. If every system
second were page faults, a fault costs at most 1.33 µs, and the faults' ceiling on
the self-build is 0.213 s, 8.3 % of the median wall.

The stage split of the self-build, from the same drivers on the compiler's blob:

| stage, ten runs | min | median | max | user | RSS | minor faults | share of the paired self-build median, 2.575 s |
|---|---|---|---|---|---|---|---|
| `st1`, load | 0.950 | 1.086 | 1.709 | 1.021 | 114 MB | 29,485–29,516 | **42.2 %** |
| `st2`, + closure and bridge | 1.241 | 1.437 | 2.060 | 1.345 | 143 MB | 37,098–37,130 | 13.6 % |
| `st3`, + back lowering | 1.612 | 1.877 | 2.304 | 1.727 | 349 MB | 89,706–89,746 | 17.1 % |
| compile proper, + emit | 1.998 | 2.575 | 2.940 | 2.349 | 623 MB | 159,616–159,645 | 27.1 % |

The self-build's emit reads 0.70 s against the fixture's 0.39 s, though both ELFs are
about 2 MB (2,048,376 B and 2,109,816 B). Each is a difference of medians of
separate drivers, inside the wobble of §2; the gap is not explained.

## 4. The suite, per phase

`tools/test/run-tests.sh`, bare, started 2026-11-08T23:19:01-05:00 at `d334e1e0`,
load average 1.37. Result: `assertions: 1175 passed, 0 failed`, `compile-only: 101
roots built, 0 failed`, `gate PASSED`, `contain.sh: rc=0 peak=2236MB cap=3072MB
oom_kill=0`. **Wall 1,845.0 s, 30 m 45 s**, from the start of the command to its
exit line; the phases sum to 1,844.8 s and the preamble is 0.19 s. One run: the
suite was not repeated, so this is a point and not a band (the September page found
9 % between two back-to-back runs, `docs/benchmarks/test-suite-wall-clock.md`).
User and system time for the suite were not captured.

**The five slowest:**

| phase | what | wall | share | peak sampled |
|---|---|---|---|---|
| 61 | the region-indexed buffer (E259) | **198.3 s** | **10.7 %** | 1,983 MB |
| 100 | the bounded run (E241) | 125.2 s | 6.8 % | 304 MB |
| 57 | closure dispatch, one sum (E256) | 117.2 s | 6.3 % | 365 MB |
| 59 | a run's cgroup removed on every path (E257) | 103.8 s | 5.6 % | 350 MB |
| 36 | the membrane refused at the call (E171) | 86.6 s | 4.7 % | 627 MB |

The five are 34.1 % of the suite; the next three (58 at 82.6 s, 37 at 78.9 s, 12 at
77.9 s) bring eight phases to 47.6 %. Phase 61 carried the contention probe's 6.9 s
(§5) and is the one phase that probe may have slowed.

Every phase, in run order (peak is the largest 5 s sample of the suite's
`memory.current`, so a phase shorter than 5 s reads 0):

| phase | wall s | share | peak MB | phase | wall s | share | peak MB |
|---|---|---|---|---|---|---|---|
| 1 | 0.2 | 0.0 % | 0 | 33 | 24.8 | 1.3 % | 391 |
| 2 | 4.8 | 0.3 % | 9 | 36 | 86.6 | 4.7 % | 627 |
| 3 | 26.7 | 1.4 % | 422 | 37 | 78.9 | 4.3 % | 156 |
| 4 | 57.4 | 3.1 % | 167 | 38 | 7.7 | 0.4 % | 35 |
| 5 | 11.4 | 0.6 % | 610 | 41 | 14.7 | 0.8 % | 40 |
| 6 | 36.6 | 2.0 % | 163 | 42 | 8.5 | 0.5 % | 203 |
| 12 | 77.9 | 4.2 % | 55 | 43 | 20.3 | 1.1 % | 958 |
| 7 | 64.8 | 3.5 % | 582 | 44 | 68.9 | 3.7 % | 1,732 |
| 13 | 22.7 | 1.2 % | 160 | 45 | 20.9 | 1.1 % | 352 |
| 14 | 23.1 | 1.3 % | 28 | 46 | 37.9 | 2.1 % | 212 |
| 15 | 41.7 | 2.3 % | 27 | 50 | 14.7 | 0.8 % | 314 |
| 16 | 4.9 | 0.3 % | 25 | 56 | 29.7 | 1.6 % | 393 |
| 17 | 11.9 | 0.6 % | 23 | 57 | 117.2 | 6.3 % | 365 |
| 18 | 17.0 | 0.9 % | 26 | 58 | 82.6 | 4.5 % | 365 |
| 19 | 52.2 | 2.8 % | 184 | 59 | 103.8 | 5.6 % | 350 |
| 20 | 1.1 | 0.1 % | 0 | 60 | 28.3 | 1.5 % | 398 |
| 24 | 44.1 | 2.4 % | 604 | 61 | 198.3 | 10.7 % | 1,983 |
| 25 | 31.6 | 1.7 % | 171 | 70 | 20.5 | 1.1 % | 284 |
| 26 | 9.3 | 0.5 % | 179 | 71 | 8.6 | 0.5 % | 31 |
| 27 | 18.4 | 1.0 % | 170 | 72 | 39.7 | 2.2 % | 103 |
| 28 | 19.1 | 1.0 % | 200 | 73 | 29.1 | 1.6 % | 107 |
| 29 | 4.5 | 0.2 % | 38 | 79 | 21.4 | 1.2 % | 124 |
| 30 | 4.3 | 0.2 % | 37 | 95 | 5.6 | 0.3 % | 105 |
| 31 | 0.8 | 0.0 % | 0 | 100 | 125.2 | 6.8 % | 304 |
| 32 | 14.0 | 0.8 % | 345 | 81 | 39.8 | 2.2 % | 412 |
| | | | | registration | 10.7 | 0.6 % | 1,202 |

**The suite's own memory counters, start to end** (362 samples): `memory.events`
`high` 0, `max` 0, `oom_kill` 0 in every sample; `workingset_refault_file` 0 and
`workingset_refault_anon` 0 in every sample; `pgmajfault` 1,199 to 1,532,245;
`pgfault` 40,035 to 84,650,928. A lone suite never touched its cap and refaulted no
page. Its 84.6 million minor faults are 323 GiB of fresh 4 KiB pages; at the
self-build's ceiling of 1.33 µs a fault they bound the suite's fault time at about
113 s, 6 %. Its 1.53 million major faults with no swap are file pages read on first
touch, the rate the forked helpers of §1 show.

## 5. The contention probe (PRB-199)

Once, while the suite above ran: when its `memory.current` first read 1,800 MB or
more (1,821 MB, 23:44:22, inside Phase 61), the sampler started

```
tools/contain/contain.sh -m 1024 -t 900 -- python3 -I rus.py probe -- \
  bash -c 'bash bin/chirality compile tools/test/samples/e168_cap_thread.prog -o probe.elf'
```

and read the suite's cgroup before and after it.

| measure | quiet, ten runs (§2) | beside the suite | ratio |
|---|---|---|---|
| wall | 3.335 / **4.181** / 5.266 s | **6.409 s** | 1.53x the median, 1.22x the max |
| user | 3.252 s | 4.354 s | 1.34x |
| sys | 0.715 s | 1.741 s | 2.43x |
| minor faults | 231,639–233,967 | 232,916 | same |
| major faults | 3,071–3,551 | 3,353 | same |
| peak | 652 MB | 672 MB (contain) | |

| counter | suite before | suite after | probe's own group at its end |
|---|---|---|---|
| `memory.events` `high` | 0 | 0 | 0 |
| `memory.events` `max` | 0 | 0 | 0 |
| `workingset_refault_file` | 0 | 0 | 0 |
| `workingset_refault_anon` | 0 | 0 | 0 |
| `pgmajfault` | 1,308,709 | 1,310,306 (+1,597) | 3,351 |
| `memory.current` | 1,909 MB | 1,907 MB (2,080 MB at the next samples) | |

**Reading.** The compile slowed by half, and the slowdown is CPU and system time,
not faults: its fault counts did not move, and its system time more than doubled.
No refault climbed in either group and neither touched `high` or `max`. The 75x of
PRB-199 did not reproduce at this load, one suite and one compile, where the suite
stayed at least 0.8 GB under its cap (peak 2,236 MB of 3,072 MB). This neither
confirms nor clears the memory-cgroup suspect: the suspect needs a group pressed
against its `memory.max`, and nothing here was. A probe beside two suites, with the
counters read inside the suite whose judge times out, is what would test it.

## 6. What the numbers rank

The six items, against what was measured. A share here is a ceiling on what the
item can remove from the leg it touches, except where the item's own replacement
was measured.

**For compile time:**

1. **`LE45`, the one-provider resolver.** The only item whose saving is measured
   rather than bounded: shell 1.151 s to streamed 0.147 s on the fixture, about
   **1.0 s of 4.18 s, 24 %**; 0.084 s of 0.179 s, **47 %**, on the three-module
   sample, where the shell provider is most of the compile. It moves the CLI and
   every judge's build; it does not move the self-build, which starts from a
   resolved blob.
2. **`X19`, the register allocator.** The compile proper is 91 % user time in
   chirality-emitted code (the compiler is its own output), so the items that speed
   emitted code are the ones that act on the compile proper, 66 % of a fixture
   compile, and on all of the self-build. Of those, X19 targets the largest measured share:
   E282 traced half of every retired instruction as a slot move
   (`docs/benchmarks/crypto-kernel-allocation.md` §4). That trace is of crypto
   kernels; the compiler's own instruction mix was not traced, so the share X19
   reaches in the compiler is the largest candidate and is unmeasured.
3. **`E263` to `E265`, unboxing**, and **`X11`, called-once inlining**, act on the
   same user time, with no measured share in the compiler.
4. **`E84`, the sized byte builder.** Its emitter half is bounded by the emit leg:
   0.39 s, 9.4 % of the fixture compile, 14 % of the compile proper; about 27 % of
   the self-build by the stage split above. Its serialization half is emitted-code
   speed, as item 2.
5. **`M17`, arena huge pages.** Bounded by system time: 8.3 % of the self-build,
   0.228 s of the fixture's 2.77 s compile proper. M17's own measurement already
   found faults down 99 % with median wall clock unmoved (commit `24d3578a`);
   these numbers agree that there is little to take.

**For the suite:** the suite is built of compiles. Every judge builds through
`chirality_blob_file` (87 call sites, LE45 §2), so each build pays the resolve
share of §2: 27 % on a floor-sized fixture, 57 % on a small one, and 54 % across the
tree's 112 roots (§1, Phase 7's shape). Phase 7 alone would drop from 79.5 s of legs
to 41.6 s, about 38 s or 2 % of the suite; every other phase's builds pay the same
toll, uncounted here.
**`LE45` ranks first for the suite on these numbers**; the emitted-code items
(`X19` first) rank next, acting on the compile leg of every build and on the judges'
own run times; `E84` follows on the emit leg; `M17` last, bounded at about 6 % by
the suite's fault count. The per-phase table names where the suite's time sits, not
what each phase spends it on: the split of a phase into resolve, compile and run was
not measured.

**Plainly.** For compile time the numbers rank `LE45` first: the one saving
measured, a quarter of a fixture compile and half of a small one. `X19` ranks second
and has the largest ceiling, the compile proper's user time, but its share of the
compiler's own instructions is unmeasured. `E84`'s emitter half and `M17` are bounded small,
at most about a tenth of a fixture compile each. For the suite the order is the same, with
`LE45` further ahead, because the suite's builds are mostly small and a small
build's cost is mostly the shell resolver.

## What was not measured

- The suite was run once. Its total is a point; the September page's 9 %
  run-to-run spread is the nearest band.
- The suite's user and system time, and any phase's split into resolve, compile and
  the judge's own run. The resolver's suite-wide share is inferred from §2 and
  Phase 7, not measured across every phase.
- The number of resolves and compiles the suite performs.
- The compiler's own retired-instruction mix (slot moves, field moves), so X19's,
  E263 to E265's and X11's shares in compile time are unbounded here.
- Process counts per resolve (LE45's 267 and 291 were not re-counted).
- PRB-199 at its own load: two or three suites at once. The probe ran beside one.
- Global `/proc/vmstat` reclaim counters; only the two cgroups were read.
- `memory.high` is unset on contained groups, so `high` events cannot fire; the
  `max` count is the one that would.

## Re-running

Nothing in the tree was changed to take these numbers. The scripts that took every
table (`bench12.sh`, `bench3.sh`, `suite.sh`, `p7.sh`, `quietrerun.sh`) and every raw
log sit in session 294b32ac's scratchpad under `cwc/`, which does not outlive the
session. What a re-take needs is below: the harness, and the deepest stage driver.
`st1` is the same file ending at `front-load`'s `fl-ok` arm, `st2` at
`front-round`'s `fr-ok` arm. `stream` and `fileroot` are LE45's drivers as §2 of
that design describes them. Rebuild each with the `bin/chirality-bin` under test,
run the commands above in the same order, and compare a row only with the same row
over the same roots (`docs/benchmarks/test-suite-wall-clock.md` §The method).

```
# rus.py LABEL -- CMD...: fork, exec, wait4; one line: label wall user sys maxrss_kB minflt majflt rc
import os, sys, time
label = sys.argv[1]; argv = sys.argv[3:]
t0 = time.monotonic()
pid = os.fork()
if pid == 0:
    try:
        os.execvp(argv[0], argv)
    finally:
        os._exit(127)
_, st, ru = os.wait4(pid, 0)
wall = time.monotonic() - t0
rc = os.waitstatus_to_exitcode(st)
sys.stderr.write("RUS %s wall=%.3f user=%.3f sys=%.3f maxrss_kB=%d minflt=%d majflt=%d rc=%d\n" % (
    label, wall, ru.ru_utime, ru.ru_stime, ru.ru_maxrss, ru.ru_minflt, ru.ru_majflt, rc))
sys.exit(rc if rc >= 0 else 128 - rc)
```

```
; scratch stage driver: front-load, front-round, back-program-x; no emit
(import "lowering/compile-all")
(def compile-main (=> I64 I64)
  (lam (n)
    (let (src (bytes->str (read-fd-all 0)))
      (case (front-load src)
        ((fl-err m) (do (trace m) 1))
        ((fl-ok sig)
          (case (front-round sig "compile-main" nil)
            ((fr-err m) (do (trace m) 1))
            ((fr-ok defs datas prims ports dsk)
              (case (back-program-x defs datas prims dsk)
                ((pair br fails)
                  (case br
                    ((br-err m) (do (trace m) 1))
                    ((br-ok fns lits skips) (do (put "S3 ok\n") 0))))))))))))
```
