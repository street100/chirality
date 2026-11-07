---
node: decision-timing-gate-run
layer: decision
related: [arcs/parts/enforcement-N72, arcs/parts/enforcement-N30, arcs/parts/emitted-speed-X5, arcs/enforcement-arc, goals/enforcement, working-discipline, records/author-calls, records/findings]
status: settled
updated: 2026-11-07
---

# Decision: the timing model's gate holds every projection at or above the slowest measured run

Derived 2026-11-07 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for the call at `records/author-calls.md:768`, opened the same day from
`docs/arcs/parts/enforcement-N72.md` §5 row 4. Every citation was read against
the tree at `0ebab953`, on files with no uncommitted hunk. The adversarial check
ran in the same run and revived no option; the author keeps a veto.

## 0. The fork

`enforcement/N72` maps `E38`'s counted units, steps and heap words, to seconds
on one machine. The ruling it carries out has "a gate holds the projection for a
benchmark set at or above the measured worst case, or the model is wrong"
(`.planning/DISPATCH-QUEUE.md:621`). N72's §2 ran four loop kernels in 21
interleaved rounds per session, two sessions, and measured each kernel's slowest
run at 1.9x to 4.5x its fastest, pinning to one vCPU leaving the spread as wide
(`docs/arcs/parts/enforcement-N72.md:108-113`). The question: which of a
benchmark's runs is the one its projection must sit at or above.

| | option |
|---|---|
| (a) | the slowest of the benchmark's measured runs, pooled over every session the model module records |
| (b) | the fastest of at least 20 interleaved runs, the spread shown as the band; the design's recommendation (`enforcement-N72.md:318-328`) |
| (b') | the slowest of the per-session minima, which absorbs the 17% drift of the minimum between sessions (`enforcement-N72.md:139-141`) |
| (c) | a percentile, such as the 90th |

(b') was written down nowhere before this run. A fifth candidate, a different
clock, changes what one run measures and composes with every row above; §5
check 2 places it.

## 1. The ground

- **The ruling, read in full and in scope.** CI17's ⚑, option (a), ruled by the
  author 2026-10-03 (`.planning/DISPATCH-QUEUE.md:621`): a timing model per
  target, "calibrated by measuring known programs on the real machine and stated
  with its measured error; a gate holds the projection for a benchmark set at or
  above the measured worst case, or the model is wrong; seconds are always shown
  as an estimate with its error band, the counted bound beneath them exact." The
  same entry names its source, "FD-82: published timing analyses overestimate by
  15 to 50% with caches", and its consumers, "the tool budget
  (`records/author-calls.md:55`) and the per-step budgets of `:654` part (2)".
  Its subject is this gate, and it is cited here for the gate alone.
- **What the ruling's source calls the measured worst case.** FD-82 §3
  (`records/findings.md:3356`) reads Wilhelm et al.: measuring a task's test
  cases "determines the minimal observed and maximal observed execution times.
  These will, in general, overestimate the BCET and underestimate the WCET"
  (PCWCET:125-127). FD-82 §5 (`:3360`) reads the validation the ruling's gate
  copies, "Measured execution times are compared against predicted" bounds
  (PCWCET:445), and EmBounded's result, a "bound less than 34% above the worst
  measured runtime" (PCAARA20:633). The overestimation figures the ruling quotes
  are taken "as compared with measured times" (PCWCET:1936-1937). In that source
  the measured worst case is the maximal observed execution time, and the minimal
  observed time sits on the best-case side.
- **What makes one run differ from the next.** Processor state: instruction
  times "may vary by several orders of magnitude, depending" on it (PCWCET:256),
  and a WCET ranges over those states. Chen and Revels attribute "Virtually all
  timing variations" to "delays caused by flushing" cache lines, "task switching
  to background OS processes, or similar events" (PBCHENREVELS:753-759).
- **P2.** "exact cost is undecidable, so the type carries an over-approximate
  bound" (`PRINCIPLES.md:67-68`). `E38`'s ceiling is checked "conservative, never
  a runtime meter" (`docs/elements/specs/E38-graded-cost-SPEC.md:131`).
- **P3.** Interior compute "spends time and memory, so non-termination and
  unbounded allocation affect the world by *running*" (`PRINCIPLES.md:88-90`),
  and time is "the boundary with the substrate you are running on" (`:105-106`).
- **P6, turned on the work.** "No claim rests on one witness." (`PRINCIPLES.md:255`).
- **The 2026-09-01 wall-clock ruling.** It records the wall clock and "sets no
  bar" (`docs/benchmarks/README.md:28-29`). The X5 audit scoped it to `E173`'s
  matcher (`docs/arcs/parts/emitted-speed-X5.md:313-314`), and
  `records/author-calls.md:55` asks whether to extend it. CI17's (a), ruled a
  month later, puts a gate over this model's seconds. The 2026-09-01 ruling does
  not reach N72.
- **The tree's own uses of the minimum.** `E266` promotes on the self-compile's
  wall time, "best of five with `C0`" and `C3` runs interleaved
  (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:193-194`).
  X5 quotes "the minima's ratio over all passes as the point" with the min to max
  of every per-pass ratio as the band (`emitted-speed-X5.md:224`). Both compare
  two programs, a build against its parent and a binary against `gcc -O2`.
  Neither checks a projection.
- **FD-93** (`records/findings.md:3579`). Every gate it read compares a program to
  its own history (§5, `:3591`). BenchmarkTools judges on the minimum as "a robust
  estimator for the location parameter of the time distribution"
  (PBBENCHTOOLS:407), and the same page calls the maximum "a primarily
  noise-driven outlier" that "can change drastically between benchmark trials"
  (PBBENCHTOOLS:410). The absolute step budgets this model serves are read "at a
  percentile or near-worst", which FD-93 §5 says "fits a worst-case bound".
- **The benchmark conventions.** "Report the real min–max *band*"
  (`docs/benchmarks/README.md:50`), for every figure in the benchmark docs (`:44`).

## 2. Eliminations

| option | removed by |
|---|---|
| (b) | **The ruling** (`.planning/DISPATCH-QUEUE.md:621`), a standing author ruling, which `.planning/protocol/reconcile.md:62-65` makes a constraint. Read through the source the ruling cites, the fastest observed run overestimates the best case (PCWCET:125-127). It is the far end from the worst case the ruling names, and holding the projection above it reads "measured worst case" as its contrary. **P2's predicate** (`PRINCIPLES.md:67-68`), an over-approximate bound: a projection at the fastest run sits below 20 of 21 measured runs, so the seconds shown over the exact count under-state what the machine measured. **P6's predicate** (`:255`): the gate's claim rests on one run, the fastest, and checks nothing against the other twenty. **The consumers the ruling names**: a per-step budget is read near-worst (FD-93 §5, PBINP:3980), and a projection at the minimum passes steps measured 1.9x to 4.5x over it (`enforcement-N72.md:108-113`) |
| (b') | Each session's minimum is that session's fastest run, so (b')'s projection sits below every other run of every session. It falls to the ruling, P2, P6 and the consumers on (b)'s grounds |
| (c) | **The ruling.** A 90th percentile is exceeded by a tenth of the runs, and the ruling's gate refuses a model a measured run exceeds. **P2.** The gate would pass a projection its own readings exceed. INP's 75th percentile (PBINP:4000) is the statistic of a budget over a population of page loads. It places a budget, and a budget at any percentile sits at or under an upper projection, so (a) serves it. A budget's statistic belongs to `records/author-calls.md:55` and lies outside this fork |

## 3. The surviving option, (a)

The gate holds each benchmark's projection at or above the slowest of that
benchmark's measured runs, over every session the model module records.

| test | (a) |
|---|---|
| the ruling | the slowest measured run is the measured worst case in the ruling's own source (PCWCET:125-127, PCAARA20:633) |
| P2, `PRINCIPLES.md:67-68` | a projection at or above the slowest run over-approximates every run |
| P6, `:255` | the slowest run bounds every run, so the claim is checked against all 21 readings of a session |
| P3, `:88-90`, `:105-106` | what a run spends on a machine includes that machine's interruptions, and the ruling calibrates "on the real machine" |
| `docs/benchmarks/README.md:50` | the band from fastest to slowest is the claim, and its top is the gated figure |
| the consumers | the tool budget and the per-step budgets are met or missed in elapsed time, read near-worst (FD-93 §5); an upper projection serves a budget at any statistic at or under it |
| `enforcement-N72.md:312`, row 11 | the module pools sessions, so it records the slowest run so far; a later run over the projection refutes the model, which is the ruling's "or the model is wrong" |
| `enforcement-N72.md:313`, row 12 | the dispatched judge reads committed readings and stays deterministic; a slow run reaches it as a new reading, written by the machine-local run |

## 4. Precedent

Read under `docs/decisions/decision-inspiration-policy.md`.

- **WCET validation** (FD-82 §3 and §5). A timing model's bound is compared
  against measured runs and must sit above the worst of them (PCWCET:445,
  PCAARA20:633), and the measured maximum under-states the true worst case
  (PCWCET:126-127). It bakes in that the quantity bounded is the task's time on
  the hardware over every state the hardware can be in. Chirality shares it:
  `E38`'s grades are upper bounds (P2) and the model maps them onto one
  processor. It transfers.
- **Performance gates** (FD-93 §1). BenchmarkTools and Nanosoldier judge on the
  minimum (PBBENCHTOOLS:407, PBCHENREVELS:759), benchstat on the median
  (PBBENCHSTAT:352). They answer whether a program moved against its own history.
  They bake in that noise stands between the question and its answer, so the
  estimator removes it, and the page that recommends the minimum calls the
  maximum noise (PBBENCHTOOLS:410). The timing model's question is how long a
  run takes on the machine, noise included, so the assumption does not transfer
  to this gate. It does transfer to the tree's comparisons, where `E266` and X5
  already use the minimum.
- **Absolute step budgets** (FD-93 §4 and §5). RAIL, INP and Miller state budgets
  per step, read at a percentile or near-worst (PBINP:4000, PBINP:3980), and
  Miller asks that variability go unperceived (PBMILLER68:749). In this tree those
  budgets read the model, and a near-worst budget needs a projection that covers
  the slow runs.

## 5. The adversarial check

Six revivals tried. None held.

1. *"The measured worst case" means the worst benchmark of the set, each
   benchmark read at its fastest run.* The ruling's gate holds the projection
   "for a benchmark set", benchmark by benchmark, and its source puts the
   fastest observed run on the best-case side (PCWCET:125-127). Taking the worst
   over benchmarks and the best over runs mixes the two ends.
2. *Interference from other processes lies outside a task's WCET, so the slowest
   wall-clock run measures the host.* Chen and Revels list "task switching to
   background OS processes" beside cache flushes (PBCHENREVELS:753-759), and cache
   state lies inside the worst case (PCWCET:256); the minimum removes both.
   Separating the host's time from the program's is a choice of clock. This guest
   accounts steal time, 438,078 ticks in the `cpu` line of `/proc/stat` read
   2026-11-07, so CPU time less steal is open to a runner that reads it. A clock
   decides what one run measures, and under any clock the gate holds the slowest
   run of it. It revives none of (b), (b') and (c), and §6 leaves it open.
3. *Every published gate uses the minimum or the median* (FD-93). Those gates
   answer a location question (PBBENCHTOOLS:407). The step budgets FD-93 reads,
   the kind this model serves, sit near-worst (FD-93 §5). The tree's comparisons,
   `E266` and X5, keep the minimum, and this note leaves them as they are.
4. *The maximum of a right-skewed distribution grows with the run count and "can
   change drastically between benchmark trials" (PBBENCHTOOLS:410), so (a) gates
   on an unstable figure and a percentile is the robust upper statistic.* The
   growth is the measured maximum approaching the true worst case from below
   (PCWCET:126-127). A gate that reddens on a new slow run reports a model the
   machine has refuted, which is the ruling's own clause, and the dispatched judge
   stays deterministic because it reads committed readings
   (`enforcement-N72.md:313`). A percentile passes a model its readings exceed,
   which P2 removes.
5. *Under (a) the model N72 designed fails its own gate on this host, so (a)
   leaves the element unfinishable here.* From `enforcement-N72.md:108-123`:
   coefficients fitted to the slowest runs project the held-out k3 49.8% low
   unpinned and 7.6% low pinned, so that model is refused in both sessions. A
   projection built as the minimum's fit times the fit set's slowest-over-fastest
   ratio, 2.65x pinned and 2.42x unpinned (both k1's), covers k3 (2.29x) and k4
   (2.11x) pinned and misses k3 unpinned, whose ratio is 4.52x. That is arithmetic
   over the design's figures, done 2026-11-07, and no new run. The element is the
   module, the runner, the judge and the renderer, and its mutants run whatever
   one machine's verdict is (the ledger row at `enforcement-N72.md:339-340`). A model
   refused on a host whose slowest run is 4.5x its fastest is a true statement
   about that host. An open precondition of the proper answer is queued work and
   never a reason to recommend less (`.planning/protocol/reconcile.md:126-128`).
6. *The ruling's words are the session's option, which the author picked, and
   the author may never have weighed the minimum against the maximum.* The
   register reads a ruling by its words. A different intent reaches the tree
   through the author's veto.

## 6. Consequences and what it leaves open

- **N72's row 4 resolves to (a)**, and the design's status moves from `blocked`
  to `designed` (`docs/arcs/parts/enforcement-N72.md` §5 row 4, §7). Its §5
  recommendation of the fastest run is superseded there, and its §2 measurements
  stand.
- **The projection's construction is N72's.** Whether the gated figure comes
  from coefficients fitted to the slowest runs or from the minimum's fit carried
  up by a measured spread, and where the shown point sits inside the band, are
  the model's form, for its SPEC. §5 check 5 measured how each fares on §2's
  readings. The minimum stays the better predictor of a point, within 6.5% on
  the held-out kernels (`enforcement-N72.md:127-130`).
- **The clock.** N72's runner reads `time-mono` around each child
  (`enforcement-N72.md:292`), which is elapsed time. No text read here
  settles whether the model's runs are elapsed time or CPU time less steal.
  Elapsed time is what the ruling's consumers are met or missed in; CPU time less
  steal would narrow the band on this guest by an amount nobody has measured. The
  gate's statistic is (a) under either.
- **Comparisons keep the minimum.** `E266`'s promotion rule and X5's ratio
  compare programs and are untouched.
- **The author's veto.** A veto makes `records/author-calls.md:768` `ruled` for
  the author's answer and this note `superseded`
  (`.planning/protocol/reconcile.md:152-154`).
