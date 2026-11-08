---
row: enforcement/N72
arc: enforcement
title: the per-target timing model: each counted unit of `N30`'s cost grade (`E38`) mapped to time on one processor, kept in the target's `.profile` and calibrated by measuring known programs, ruled by the author 2026-10-03, option (a), inside CI17 (`records/author-calls.md:770`). Seconds never enter a type. Owed by `docs/arcs/parts/enforcement-N30.md`
kind: tool
origin: new
req: 1
status: designed
updated: 2026-11-08
---

# enforcement/N72: the per-machine timing model

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
> Measured at `b1275bb3`, 2026-11-07, with the committed `bin/chirality-bin`
> (sha256 prefix `17a6769dc042e467`). §2's timing run is reproduced in full
> there so it can be re-taken.

## 1. The obligation

- **The row:** for each machine a program is built for, a model maps each
  counted unit of `E38`'s cost grade (steps, heap words) to time on that
  processor. The model is calibrated by running a known benchmark set on the
  machine, and it states its measured error. A gate holds the projection for
  every benchmark at or above its slowest measured run, or the model is refused.
  Seconds are shown as an estimate with its band beside the exact count, and
  they never enter a type (`docs/arcs/enforcement-arc.md:1656`).
- **The ruling it carries out:** CI17's ⚑, option (a), 2026-10-03
  (`records/author-calls.md:770`): "a timing model per target kept in its
  `.profile`, mapping each counted unit to time on that processor, calibrated
  by measuring known programs on the real machine and stated with its measured
  error; a gate holds the projection for a benchmark set at or above the
  measured worst case, or the model is wrong". `enforcement/N30` §5 row 14
  left it as an owed row (`docs/arcs/parts/enforcement-N30.md:224`), and this
  row is that row.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]] (the row's `req` cell,
  `docs/arcs/enforcement-arc.md:1656`), through the class *time or fuel budget
  exceeded* at `docs/definitions/bug-classes.md:76`, `DESIGNED`, owner `E38`.
  The budgets that class is held to are stated in time: the tool budget at
  `records/author-calls.md:55` and the per-step budgets of `:654` part (2). A
  count in steps meets a budget in milliseconds only through this model.
- **Goal:** [[goals/enforcement]], condition 1.

## 2. What the tree holds

- **Bank:** [[banks/profile]] is the home, since the model is reached through a
  profile. A profile is "exactly four things bound together"
  (`docs/banks/profile.md:28`): a name, a manifest of modules, a frozen port
  set, and a target that is a requirement type (`:36`). None of the four is a
  machine, and the bank holds no shard for timing. [[banks/memory]] shard 8
  (`docs/banks/memory.md:196`) is the cost grade's bank and is stale against
  CI17, which `enforcement/N30` §3 item 7 already carries. No bank names a
  timing model. The concept is two shards: a data clause the profile form
  gains, and a calibration tool.

| what exists | where | rung | reached by |
|---|---|---|---|
| the cost grade's counted units, steps and heap words, with their rules | `docs/arcs/parts/enforcement-N30.md:193-207`; the step unit settled at `:213`; `E38` catalog row `docs/elements/catalog.md:168` | DESIGNED; N30 `status: blocked` on `records/author-calls.md:758`, `:759` and on `enforcement/N56` | nothing |
| a crossing costs its extern table entry, or top | `docs/arcs/parts/enforcement-N30.md:201` | DESIGNED | nothing |
| the heap falsifier: `heap-allocated` delta held at or below the bound times 8 B | `docs/arcs/parts/enforcement-N30.md:253-254` | DESIGNED | nothing |
| the built profile form: name, ports, target, memory clause, total flag | `Profile` at `lib/typing/kernel.chiral:65-66`; parsed at `lib/surface/parse.chiral:1071`; 5 `mk-profile` lines tree-wide (grep) | IMPLEMENTED | the emit gate reads ports, the totality gate reads the flag |
| `.profile` as a file kind: the entry, the target, the modules, the port set, the guarantees | `docs/decisions/decision-program-kinds.md:79`; zero files (`records/author-calls.md:57`); no row until placed (`docs/arcs/file-types-arc.md:258`) | DESIGNED | nothing |
| a profile is shared by programs, and one program builds under two profiles | `docs/decisions/decision-program-kinds.md:86-89` | settled | n-a |
| per-machine B-referent data, one file a new backend replaces | `lib/lowering/tal/target-linux.manifest:1-5`, module `(cat B)` at `:18` | built (`E76`) | the syscall check |
| the arena cursor, total bytes ever allocated | `heap-allocated` at `lib/ports/process.port:36` | built | `tools/bench/crypto-kernel.sh`, E200's measurement |
| a monotonic clock in milliseconds | `time-mono` at `lib/ports/clock.port:32` | declared; ⚑ 2026-11-08 nothing under `lib/lowering/` lowers it and no `Clock` can be acquired (GAP-36, CN-04), so E285's step 1 names its own clock | its consumers |
| a widening unsigned multiply, the overflow test for a product | `mulhu` at `lib/prelude/prelude.chiral:74` (`E189`) | built | its consumers |
| a timing harness: two warm-ups, ten runs, min/median/max of real, user and sys, host header | `tools/bench/crypto-kernel.sh:113-122`, `:128-131` | tool, outside dispatch | by hand |
| the benchmark conventions: host and date on every figure, the min to max band reported | `docs/benchmarks/README.md:52`, `:50` | settled | n-a |
| the wall clock as a recorded number that sets no bar, the author's 2026-09-01 ruling | `docs/benchmarks/README.md:29` | ruled | n-a |
| a tracer counting retired instructions per block under ptrace | `docs/arcs/parts/emitted-speed-X6.md:106-107`, packet `:307` | DESIGNED, minted `E282`, specced | nothing |
| a reference evaluator | `lib/evidence/interp.chiral:17-20`: the pure core over its own `Term`, globals and primitives deferred | SEEDED | nothing |

**The host, measured 2026-11-07.** 12 vCPUs, `Intel(R) Xeon(R) Processor` at
2,496 MHz under libkrun, clocksource `tsc` with `constant_tsc` and
`nonstop_tsc`, 8,153,320 kB. `/sys/bus/event_source/devices` lists
`breakpoint msr power software tsc` and no `cpu` PMU, and
`perf_event_paranoid` reads 2, so this guest exposes no cycle or instruction
counter. `perf` and `valgrind` are absent. Load average during the runs was
0.8 to 1.7.

**The timing run.** Four loop kernels, each a self-recursive def over `i`
iterations, entered from `compile-main` with the trip count multiplied by
`(bget (pack-u32 256) 1)` so nothing folds, the arena delta printed. Steps and
heap words per iteration are hand counts under `enforcement/N30`'s rules
(`docs/arcs/parts/enforcement-N30.md:193-201`), read as one step per
application, case scrutiny and primitive operation, a constructor application
one step and `1 + k` words.

| kernel | the recursive arm | steps | words | heap per iteration, measured |
|---|---|---|---|---|
| k1 | `(k1 (bxor (+ a i) 7) (- i 1))` | 6 | 0 | 0 B |
| k2 | `(k2 (- i 1) (cons i acc))` | 5 | 3 | 24 B (240,000,008 over 10^7, 8 B the `nil`) |
| k3 | `(case (mk a i) ((mk x y) (k3 (+ (bxor x 3) y) (- i 1))))`, `mk` a two-field constructor | 8 | 3 | 24 B (240,000,000 over 10^7) |
| k4 | three `(bxor (+ … i) c)` pairs, then the call | 10 | 0 | 0 B |

Every kernel's loop guard is `(case (<i 0 i) (true …) (false …))`. The
measured heap equals `1 + k` words for every constructor, the rule
`enforcement/N30` draws from `lib/lowering/x64/mach.chiral:489`.

Each kernel was compiled at two trip counts (k1, k4 at 10^8 and 2·10^8; k2, k3
at 10^7 and 2·10^7) and the eight ELFs run in 21 interleaved rounds after one
warm-up each, `ulimit -s unlimited`, timed by bash `time`. One session ran
unpinned and one under `taskset -c 11`. The 168 runs of a session took about
80 s. Nanoseconds per iteration at the larger trip count:

| kernel | unpinned min | unpinned max | pinned min | pinned max | max over min |
|---|---|---|---|---|---|
| k1 | 2.02 | 4.88 | 1.85 | 4.90 | 2.4x, 2.6x |
| k2 | 9.95 | 22.20 | 10.40 | 21.20 | 2.2x, 2.0x |
| k3 | 10.85 | 49.05 | 11.20 | 25.60 | 4.5x, 2.3x |
| k4 | 3.16 | 6.10 | 3.12 | 6.57 | 1.9x, 2.1x |

Fitting one coefficient per unit on k1 (steps) and k2 (words), then projecting
k3 and k4, which the fit never saw:

| statistic | ps per step | ps per word | k3 error | k4 error |
|---|---|---|---|---|
| min, unpinned | 337 | 2,756 | +1.0% | +6.5% |
| min, pinned | 309 | 2,951 | +1.1% | -0.7% |
| max, unpinned | 813 | 6,044 | -49.8% | +33.3% |
| max, pinned | 816 | 5,707 | -7.6% | +24.2% |

Four readings follow from the run.

1. **Two units, two coefficients.** A steps-only model projects k2 at 5.9x and
   6.7x below its measured minimum and k3 at 4.0x and 4.5x below. At the
   minimum the two-coefficient model projects the held-out kernels within
   6.5%, inside FD-82's 5 to 34% for published timing analyses.
2. **The heap word is mostly the operating system here.** k2's fastest run read
   0.199 s real and 0.049 s user, so three quarters of its time is system time,
   the first touch of fresh arena pages X6 measured faulting once each. k1's
   fastest read 0.404 s real and 0.395 s user.
3. **The spread is the host's.** The slowest of 21 runs is 1.9x to 4.5x the
   fastest, and pinning to one vCPU did not narrow it. Max-based coefficients
   are 2.4x and 2.6x the min-based ones and project the held-out kernels 50%
   low to 33% high.
4. **The minimum drifts between sessions.** k1 at 10^8 read a minimum of
   0.177 s unpinned and 0.207 s pinned, 17% apart, so an error band taken in one
   session under-states the next.

**Prior art, from the tree's pinned rows.** FD-82 §3 (`records/findings.md:3356`):
a timing model is trusted only when validated by measurement, "Measured
execution times are compared against predicted" bounds (PCWCET:445, §5 at
`:3360`); overestimation runs 5 to 15% on processors without caches and 15 to
50% with them; EmBounded composed AARA's counts with per-block times from aiT
to land under 34% above the worst measured run, at 190.5 person-months; a
measured maximum is the lower edge of the gap, since it under-reports the true
worst case. FD-93 (`:3579`, §1 at `:3583`, §2 at `:3585`): published
performance gates use a counted metric wherever one exists, retired
instructions resolving 0.1%; a timed gate needs a 5 to 10% margin and at least
ten interleaved runs, ideally twenty; Chen and Revels gate on the minimum
because "variations never" reduce the run time; a cloud machine's min to max
range is about 150% of the mean. Queries over `records/findings.md` for `gas
schedule`, `gas cost`, `fuel meter`, `BHive`, `uops`, `icount` and
`params-estimator` return 0, and `calibrat` and `cost model` return nothing on
the subject. **Pinned at FD-170** (`records/findings.md:5450`, 2026-11-08): Ethereum
prices per fork from a target time per block and reprices after measured
underpricing; NEAR takes the higher of wall time and a QEMU instruction count
on minimum hardware; Aptos fits least squares over medians; Wasmtime's fuel
is uncalibrated; none holds a price at or above the slowest run. Still
unpinned: measurement-based probabilistic timing analysis for the band. None of it changes §5's call, which rests on the run
above.

**The position sweep does not apply.** This row designs no primitive that
builds, formats, parses, frees, indexes or crosses. It reads one clause through
the built profile parser and prints integers through `i64->str` (`E273`).

## 3. The delta

1. **A model value and its projection.** No module holds per-unit time
   coefficients, an error band or the readings they came from, and nothing
   multiplies a count into time with overflow refused.
2. **A home a profile can name.** The built profile form carries no reference to
   a machine (`lib/typing/kernel.chiral:65-66`).
3. **A count source for calibration.** `E38`'s first build costs a call into
   the def's own recursion group at top (`docs/arcs/parts/enforcement-N30.md:201-202`),
   so every loop benchmark's synthesized cost is unbounded. The calibration
   needs the executed count of a known loop, and nothing derives it.
4. **A runner and a fit.** `tools/bench/crypto-kernel.sh:113-122` times by hand
   and prints; nothing turns readings into coefficients or checks the
   coefficients against the readings.
5. **A gate.** No row reddens when a coefficient projects a benchmark below its
   slowest measured run.
6. **A display.** No renderer shows seconds beside a count.
7. **A finding against `E38`'s step and heap units**, carried to that element
   (§5 rows 6 and 7): the step rule leaves open whether a primitive application
   is one step or two, and once release lands the time of the heap tracks two
   quantities the watermark pair does not both carry.

Out of this row: `E38` itself (every count this row reads), budgets stated in
seconds (`records/author-calls.md:55`), and the counted instruction layer
(`emitted-speed/X6`, `E282`).

**Verdict:** a real delta.

## 4. The shapes

Three axes, each with candidates.

### The model's form

**Shape A: one coefficient per counted unit, linear.** Time is
`c_step · steps + c_word · words`, the coefficients in integer picoseconds,
fitted per machine as an upper bound over the benchmark set.
- *Costs:* two numbers per machine and a benchmark per unit.
- *Forbids:* a projection that sees what kind of step ran. §2's run measures
  the cost of that at 6.5% or less on the held-out kernels at the minimum.

**Shape B: one coefficient per construct.** Application, case, each primitive
and each constructor width priced apart.
- *Costs:* `E38`'s carrier becomes a vector of counts in place of one `ℕ∞` per
  unit, which changes its algebra, its residue and its refusal; a benchmark per
  construct.
- *Forbids:* nothing more than A. The precision it buys sits under a run spread
  of 1.9x to 4.5x on this host. Rejected for now. A machine whose spread
  is small enough to show A's residuals is where it returns, as more columns.

**Shape C: per-block times on the binary.** EmBounded's composition (FD-82
§5): source counts times aiT's worst-case time per block.
- *Costs:* a timing analysis of the binary per processor, a hardware model the
  vendor validates (PCWCET:442), and 190.5 person-months on the one published
  instance.
- *Forbids:* a model this tree can calibrate itself. Rejected.

**Shape D: two stages, units to retired instructions to seconds.** The first
stage is exact (FD-93: instructions resolve 0.1%), measured by X6's tracer.
- *Costs:* depends on `E282` (`emitted-speed/X6`), specced and unbuilt.
- *Forbids:* nothing, and it misses the dominant cost here. Single-stepping
  counts user instructions, and three quarters of k2's time is system time
  (§2 reading 2), so the word coefficient is a time coefficient regardless.
  Deferred to X6 as a counted layer under A.

### Where the model lives

**H1: coefficients written in each profile.** The literal reading of
"kept in its `.profile`".
- *Forbids:* one calibration serving every program on a machine. A profile is
  shared by programs and a program builds under several profiles
  (`docs/decisions/decision-program-kinds.md:86-89`), so every profile built for
  one machine repeats its numbers, the regularity defect
  `docs/definitions/design-principles.md:22` names.

**H2: one B-referent data module per machine, which the profile names.** The
profile form gains a `(timing <key>)` clause naming the module, as it names its
other modules (`docs/decisions/decision-program-kinds.md:79`). The module holds
the readings, the coefficients, the band, the host description, the date and
the compiler hash, as `target-linux.manifest` holds one backend's syscall
numbers as B data (`lib/lowering/tal/target-linux.manifest:1-5`).
- *Costs:* one clause on the profile form, and five `mk-profile` lines.
- *Forbids:* nothing the ruling asks for.

**H3: beside the backend in `target-linux.manifest`.**
- *Forbids:* two machines on one backend. This sandbox and shredtower both run
  the Linux backend and need different numbers. Rejected.

### Where calibration gets its counts

**K1: `E38`'s own synthesis over a fixed loop template.** Every benchmark is
`(case (<i 0 i) (true BODY) (false R))` with `BODY` free of branches and
ending in the one self-call. The executed count is
`trips · (guard + cost(BODY)) + guard + cost(R)`, with `cost` read from
`E38`'s synthesis and the self-call priced at its one step and zero callee
cost.
- *Costs:* one query on `E38`'s synthesis; the benchmark set is held to the
  template, which all four of §2's kernels fit.
- *Forbids:* a benchmark whose iterations differ. That is wanted, since a
  branch inside `BODY` turns the count into a bound.

**K2: a counting evaluator.** `lib/evidence/interp.chiral` extended to count
under `E38`'s rules.
- *Costs:* a second statement of the step rules, which drifts from the first;
  the evaluator covers the pure core alone with globals and primitives
  deferred (`lib/evidence/interp.chiral:17-20`), so every kernel in §2 is out
  of its reach today.
- *Forbids:* nothing. It would also falsify `E38`'s bounds, which is
  `E38`'s gate to want.

## 5. The call

- **Chosen:** Shape A, homed by H2, counted by K1. A is the form §2 measured
  projecting held-out kernels within 6.5% at the minimum; H2 states each
  machine's numbers once; K1 reads the one statement of the step rules.

**The element, as chosen.** A model module per machine holds the per-benchmark
readings, `c_step` and `c_word` in picoseconds, the band, the host line
(CPU model, vCPU count, clocksource, date) and the compiler hash. A projection
function multiplies through `mulhu`'s overflow test and reads an overflow, or
a top count, as unbounded. A native runner, a raw `.chiral` program on
`ports/clock` and the process ports per the judge ruling at
`records/author-calls.md:698`, runs each benchmark ELF in at least 20
interleaved rounds, reads `time-mono` around each child, and prints the
readings a model module is written from. A judge re-derives the coefficients
from the module's own readings and holds every projection at or above the
slowest measured run of its benchmark. The profile form takes `(timing <key>)`. A renderer
outside the kernel reads a cost judgment's counts and the profile's model and
prints the projection with its band beneath the exact count; the kernel's
judgments carry counts alone.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The model's form | RESOLVED: Shape A | §2's run: two units fit, one does not; Shape B's precision sits under the host's spread; Shape C's cost (FD-82 §5) |
| 2 | Where the model lives | RESOLVED: H2 | The profile names its modules (`docs/decisions/decision-program-kinds.md:79`); profiles and programs are many to many (`:86-89`); one statement per machine (`docs/definitions/design-principles.md:22`). "Kept in its `.profile`" holds as the profile naming the module |
| 3 | The count source | RESOLVED: K1 | One statement of the step rules (`docs/definitions/design-principles.md:22`); K2's evaluator reaches none of the kernels (`lib/evidence/interp.chiral:17-20`) |
| 4 | Which run of a benchmark the gate holds the projection at or above: the slowest, the fastest, or a percentile | RESOLVED: the slowest of each benchmark's measured runs, pooled over the module's sessions, by derivation 2026-11-07 ([[decisions/decision-timing-gate-run]]) | The ruling reads "the measured worst case" (`records/author-calls.md:770`), and the source it cites calls the maximal observed time the worst-case side (PCWCET:125-127). The fastest run and a percentile both hold the projection under runs the gate recorded. Was NEEDS-AUTHOR, registered at `records/author-calls.md:768`, now `dissolved`; §7. How the projection is built, where the shown point sits in the band, and whether the runner times elapsed time or CPU time less steal are this row's SPEC's (§7) |
| 5 | Coefficient arithmetic | RESOLVED: integer picoseconds, a product checked by `mulhu` (`lib/prelude/prelude.chiral:74`), overflow and top shown as unbounded | The prelude declares no floating type; §2's coefficients, 309 to 6,044 ps, fit an `I64` with room |
| 6 | Whether a primitive application is one step or two | DEFERRED(`E38`) | `docs/arcs/parts/enforcement-N30.md:193-194` counts "one per application" and "one per primitive operation" and leaves the overlap open. Either reading calibrates once `E38`'s SPEC fixes it; §2's hand counts read one |
| 7 | The heap's time once release lands | DEFERRED(`E38`, its release stage with `E82`) | §2 reading 2: on this target the word's time is mostly the first-touch fault, which tracks peak growth, while field writes track words allocated. The watermark pair carries peak and residual (`docs/arcs/parts/enforcement-N30.md:111-114`) and no allocation volume. Equal while nothing frees; the release stage owes either a volume count or a field write charged as a step |
| 8 | A crossing's time | RESOLVED: never projected | A crossing costs its table entry or top (`docs/arcs/parts/enforcement-N30.md:201`); a syscall's time is the host's, so its entry stays top and its projection reads unbounded |
| 9 | Where seconds are shown | RESOLVED: a renderer outside the kernel | "Seconds never enter a type" (`docs/arcs/enforcement-arc.md:1656`); the verdict of a compile is the same on every machine |
| 10 | The benchmark set and the run count | RESOLVED: §2's four kernels at two trip counts each, fitted on k1 and k2 and validated on k3 and k4, at least 20 interleaved rounds | FD-93's interleaving and run count (`records/findings.md:3583`); one benchmark per unit to fit and the rest held out, the validation PCWCET:445 asks for |
| 11 | The band across sessions | RESOLVED: the module pools at least two sessions' readings and its band spans them | §2 reading 4: the minimum moved 17% between two sessions |
| 12 | Where the gate runs | RESOLVED: the judge is a dispatched phase over the committed readings, deterministic; taking new readings is a machine-local run, declared `not-a-phase:` with that reason | A timed run on a shared host flakes (§2 reading 3; FD-93's cloud range); the fit over recorded readings is a counted check |
| 13 | The counted instruction layer | DEFERRED(`E282`, `emitted-speed/X6`) | Shape D; X6's tracer is designed (`docs/arcs/parts/emitted-speed-X6.md:307`) |
| 14 | Budgets in seconds | out of scope | The author's call at `records/author-calls.md:55`, unreviewed; this row supplies the projection a budget would read |
| 15 | The model's machine against the running machine | named limit | The module names its host and the renderer prints it; nothing checks at run time that a binary runs on the machine it was projected for |

**The NEEDS-AUTHOR question as it was put. Superseded 2026-11-07 by row 4 and §7: the gate holds the slowest measured run.**

- *Q4.* The model turns a count into seconds for one machine, and your ruling
  has a gate hold the projection at or above the measured worst case. On this
  sandbox one program's slowest of 21 runs is 1.9x to 4.5x its fastest, and
  pinning to one CPU did not narrow it. Held above the slowest run, every
  estimate here is about 2.4x wide and the gate fails whenever the host has a
  bad moment. Held above the fastest of 20 interleaved runs, the gate measures
  the program's own cost, since noise only adds time, and the spread is shown
  as the band. Recommended: the fastest, with the band. On the chirality
  machine's own silicon the two converge.

## 6. The mint packet

- **Elements:** one. The clause names the module, the judge checks the module,
  the runner writes its readings and the renderer reads both, so each part
  constrains the next.
- **Band:** `E184-E189` is spent; the next number free tree-wide, the
  allocator's (`docs/decisions/decision-lane-split.md:44-49`).
- **Catalog row:**
  `| E<NN> | **The per-machine timing model**: a B-referent module per machine holding benchmark readings, picoseconds per step and per heap word, the band, the host and the compiler hash, named by the profile's (timing <key>) clause; projection through mulhu's overflow test with top and overflow unbounded; a native runner timing loop-template benchmarks in interleaved rounds with counts from E38's synthesis; a judge re-deriving the coefficients and holding every projection at or above the slowest measured run of its benchmark, pooled over the module's sessions; a renderer showing seconds with the band beneath the exact count, outside the kernel | tool | WCET timing models validated by measurement, the maximal observed run as the measured worst case (Wilhelm et al., TECS 2008); gas schedules and fuel metering as priced counted operations (unpinned, owed research) | PAPER | CI17's seconds, ruled (a) 2026-10-03; measured 2026-11-07 on b1275bb3, two coefficients fitted on two kernels project two held-out kernels within 6.5% at the minimum, one coefficient misses allocating kernels by 4.0x to 6.7x, and the host's slowest run is 1.9x to 4.5x its fastest; the gate's run settled by decision-timing-gate-run; designed by enforcement/N72 | SH |`
- **Ledger row:**
  `| E<NN> | timing | design | The per-machine timing model: model module, (timing <key>) profile clause, projection, native runner, judge, renderer. Check: the judge as a phase over the committed readings with mutants for a coefficient one picosecond low (a benchmark projected under its slowest measured run), the judge reading each benchmark's fastest run in place of its slowest (a model between the two admitted), the word coefficient zeroed (k2 refused), a held-out kernel moved into the fit, and an overflowing product read as finite; the runner reproduces each reading within the module's band on its machine | SH |`
- **Size:** about 8 files and 600 lines, unmeasured. Basis: the model module
  near 60 (eight readings and the header fields); projection, fit and judge
  logic near 250, beside `lib/typing/qtt.chiral`'s 78 for an algebra of the
  same width; the runner near 120; the profile clause near 25 across
  `lib/surface/parse.chiral` and `lib/typing/kernel.chiral:65-66` with five
  `mk-profile` lines; the renderer near 40; a gate script near 100.
- **Order:** the SPEC waits on `E38`'s first build, which waits on
  `records/author-calls.md:758`, `:759` and `enforcement/N56`; this row's mint
  waits on nothing, Q4 settled by `:768` (§7, [[decisions/decision-timing-gate-run]]).
- **Related:** [[arcs/enforcement-arc]] `N30`, `N56`; [[arcs/emitted-speed-arc]]
  `X6` (`E282`); [[arcs/memory-discipline-arc]] `M2` (`E82`), `M5` (`E85`);
  [[arcs/file-types-arc]] `M3`; [[records/findings]] FD-82, FD-93;
  `records/author-calls.md:55`, `:654`, `:768`.

## 7. Q4 reconciled

**2026-11-07, verdict `DISSOLVED`.** The reconcile run on
`records/author-calls.md:768` settled Q4 to the slowest run, and
[[decisions/decision-timing-gate-run]] carries the derivation. CI17's ruling has
the gate hold "the projection for a benchmark set at or above the measured worst
case" (`records/author-calls.md:770`), and FD-82, which the ruling cites,
reads measured runs as giving "the minimal observed and maximal observed
execution times", which "overestimate the BCET and underestimate the WCET"
(PCWCET:125-127). The fastest run, §5's recommendation, falls to that ruling,
to P2's over-approximate bound (`PRINCIPLES.md:67-68`), since it sits under 20 of
21 runs, and to "No claim rests on one witness" (`:255`). The slowest of the
per-session minima falls on the same grounds, and a percentile passes a model
its own readings exceed. FD-93's minimum answers whether a program moved against
its history (PBBENCHTOOLS:407), so it stays with `E266`'s promotion rule and X5's
ratio and does not carry to this gate. The note's adversarial check tried six
revivals and none held. Its check 5 measured, from §2's tables, that
coefficients fitted to the slowest runs leave held-out k3 under its slowest in
both sessions, and that the minimum's fit times the fit set's spread covers both
held-out kernels pinned and misses k3 unpinned, 4.52x against 2.42x. The
projection's construction, where the shown point sits in the band, and whether
the runner times elapsed time or CPU time less steal are left to this row's
SPEC. Status moves from `blocked` to `designed`. With Q4 settled, §6's order
leaves the SPEC waiting on `E38`'s first build. The author keeps a veto.

## 8. DESIGN audit, 2026-11-08

Read against the working tree, `master` at `5637b167` with other lanes'
uncommitted hunks in `lib/`, `prog/` and `tools/test/run-tests.sh`, and
`bin/chirality-bin` at sha256 prefix `17a6769dc042e467f5fc6345`, the binary §2
names. `docs/arcs/parts/emitted-speed-X6.md:328` cites `:72` and `:314`, and
`docs/decisions/decision-timing-gate-run.md` cites `:108-123`, `:127-130`,
`:139-141`, `:292`, `:312`, `:313`, `:318-328` and `:339-340`, so every FIX
above edits in place and holds the line count at 378.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2 and §5 opened in the live tree and says what the design says: `enforcement-arc.md:1656`; `bug-classes.md:76`; `author-calls.md:55`, `:57` ("zero files"), `:654`, `:698`, `:758`, `:759`, `:768`; `profile.md:28`, `:36`; `memory.md:196`; `catalog.md:168`; N30 `:111-114`, `:193-207`, `:201-202`, `:213`, `:224`, `:253-254`; `kernel.chiral:65-66`, `parse.chiral:1071`, five `mk-profile` lines; `decision-program-kinds.md:79`, `:86-89`; `file-types-arc.md:258`; `process.port:36`, `clock.port:32`, `prelude.chiral:74`; `crypto-kernel.sh:113-122`, `:128-131`; `benchmarks/README.md:29`, `:47`, `:50`; X6 `:106-107`, `:307`; `interp.chiral:17-20`; `mach.chiral:489`; `findings.md:3356`, `:3360`, `:3579`, `:3583`, `:3585`; `design-principles.md:22`; `PRINCIPLES.md:67-68`, `:255`; `decision-lane-split.md:44-49`. FIX: the manifest's `(cat B)` module line is `:18`, where four citations under `records/` place it. FLAG, tier, non-blocking: the title, §1, row 4 and §7 cite CI17's ruling at `records/author-calls.md:770`, its only home; the roster row, N30 and the decision cite it the same way. Clerical for the session: append the ruling to `records/author-calls.md` and repoint |
| 2 | Phantom feature | no module under `lib/`, `prog/` or `tools/` holds a timing coefficient, a picosecond figure or a `(timing …)` clause, and [[banks/profile]] has no timing shard. The delta is real |
| 3 | Shape honesty | three axes of distinct shapes. Shape A against B and C holds on a fresh run (below): A's held-out residuals are 1% to 3%, under a spread of 1.5x to 2.5x. D still misses the dominant cost, k2's user time being under a fifth of its real time. H1 repeats a machine's numbers per profile; H3 cannot hold two machines on one backend. K2 reaches none of the kernels (`interp.chiral:17-20`). K1's query on `E38`'s synthesis, BODY priced with the self-call at one step, is a SPEC obligation on `E38`'s first build, which §6's order already waits on |
| 4 | Decision discipline | row 4 RESOLVED cites [[decisions/decision-timing-gate-run]], `settled`, the dissolve of `:768` by a reconcile run, with the author's veto kept. FIX, Q4 carried through: §1, §3 item 5, the element text and §6's catalog and ledger rows now say the slowest measured run where they said "the measured case"; the plain question at `:318` is marked superseded and kept, since the decision cites it as option (b); the catalog row's prior-art cell named the minimum (Chen and Revels) as the timed statistic, which the decision's §4 keeps to comparisons, and now names the maximal observed run. FIX: row 4 now names the SPEC's two open questions, the projection's construction with the shown point, and the runner's clock (elapsed time against CPU time less steal), as §7 does. FIX: `emitted-speed/X6` is minted as `E282`, `specced`, so row 13's DEFERRED, §2's tracer row, Shape D, §3 and Related now name it. Rows 6 and 7 defer to `E38`, minted |
| 5 | Mint packet | band: `E184-E189` spent, next free tree-wide per `decision-lane-split.md:44-49`. Catalog row 7 columns, ledger row 5. FIX: the ledger row gains a mutant for the judge reading each benchmark's fastest run in place of its slowest, the falsifier of row 4. `E38`, `E82`, `E85`, `E282`, `E266`, `E273` are minted. One element holds: the clause, module, runner, judge and renderer each constrain the next |
| 6 | Position sweep | reads one clause through the built parser and prints integers; not applicable |

**Calibration re-run.** The archived kernels at
`.planning/wip-2026-11-07/scratch/n72/` recompiled with the committed binary;
k2 and k3 print heap 240,000,008 and 240,000,000 at 10^7, as §2 reads. `fit.py`
over the archived `raw21.txt` and `raw21p.txt` reproduces every cell of §2's
two tables and the steps-only ratios 5.9x, 6.7x, 4.0x, 4.5x. A fresh run,
2026-11-08, 21 interleaved rounds per session, one unpinned and one under
`taskset -c 11`, load average 0.3 to 1.3 on 12 vCPUs:

| reading | §2, 2026-11-07 | fresh, unpinned and pinned |
|---|---|---|
| ps per step, ps per word, at the minimum | 337, 2,756; 309, 2,951 | 196, 2,224; 208, 2,319 |
| held-out k3 and k4 error, at the minimum | +1.0%, +6.5%; +1.1%, -0.7% | -1.9%, +3.3%; -2.5%, -1.0% |
| steps-only miss, k2 and k3 | 5.9x, 4.0x; 6.7x, 4.5x | 7.8x, 5.4x; 7.7x, 5.3x |
| slowest over fastest, k1 to k4 | 1.9x to 4.5x | 1.5x to 2.0x; 1.6x to 2.5x |
| held-out error, fitted to the slowest runs | k3 -49.8%, -7.6% | k3 +6.3%, -37.5% |

Reproduced: two coefficients project the held-out kernels within 6.5% at the
minimum, and steps alone miss the allocating kernels by a factor of 4 or more.
Moved with the host: the spread is narrower today, the steps-only miss wider,
and k1's minimum at 10^8 is 0.119 s against 0.177 s, 33% faster across days,
which row 11's pooling exists for. Under the gate row 4 settles, the fit to the
slowest runs covers both held-out kernels unpinned and leaves k3 under its
slowest pinned; §7's minimum-times-spread construction now misses k3 pinned
(2.17x against 2.51x) where §2 missed it unpinned. Either construction is
refused in some session on this host, which the decision's check 5 already
reads as a true statement about the host; the construction stays the SPEC's.

**Prior art.** WCET validation and the timed statistic rest on FD-82 and FD-93,
pinned. How published systems price counted operations by measured time
(Ethereum's gas schedule, NEAR's parameter estimator, Wasmtime's fuel) and
measurement-based probabilistic timing analysis remain unpinned, owed research
for the SPEC. No figure here leans on them.

**Next:** `pack.py enforcement/N72 --mint`.
