---
node: banks/benchmarking
layer: bank
tier: depth
related: [benchmarks/README, banks/verification, banks/memory, banks/profile, banks/attack-position, decision-timing-gate-run, bug-classes, glossary, status-ledger, open-edges]
status: draft
updated: 2026-11-08
---

# Bank: benchmarking

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** The monolith is **the benchmark suite**: one harness,
> one table of kernels, one number per kernel read off a wall clock. Here a speed
> figure is a sum of instruments, each answering one question from its own home:
> an outside control, a tracer inside the shipped bytes, a grade per pass set, a
> per-machine timing model with its gate, and a rule for which run a figure is.
> Two designs owed this bank: `docs/arcs/parts/emitted-speed-X5.md:233` (Q13)
> found the conventions at `docs/benchmarks/README.md:54-78` with no bank, and
> `docs/arcs/parts/emitted-speed-X6.md:39-44` found no bank that holds a cost
> instrument. The recurring misfire is a ratio quoted without its control, its
> binary, its pass set or the run it was read from. Build-state: none of the five shards' elements
> is in `records/conformance-map.md` or [[status-ledger]], so state comes from
> the ledger's own rows, every one `design` (`docs/elements/ledger.md:533-538`).

---

## 1. The concept in chirality

**The one-sentence truth.** A speed figure here carries its control, its binary
by sha256, its backend's pass set, its host and date, and the run it was read
from, and each of those has its own instrument; a comparison between two
programs quotes the fastest run with the band beside it, and a gate over seconds
holds the slowest.

**What benchmarking IS.**

- **A figure against a named outside control.** Requirement 3 of
  [[arcs/emitted-speed-arc]] asks for "one doc under `docs/benchmarks/` whose
  figures name `bin/chirality-bin` by sha256, carry a host block and a date,
  name the backend behind them, and quote a band against a named outside
  control" (`docs/arcs/emitted-speed-arc.md:267-270`), and carries the ratio it
  should reach as OWED (`:271-273`).
- **A count read inside the shipped bytes.** Requirement 4 attributes what a
  change bought on the tree's own terms: arena bytes split into cells against
  byte cells beside the counter's one sum, and the stack-slot traffic
  (`docs/arcs/emitted-speed-arc.md:274-280`).
- **A pass graded alone, with the compiler still reproducing itself.**
  Requirement 2 (`docs/arcs/emitted-speed-arc.md:261-266`).
- **Counted units mapped to seconds on one machine, with a gate.** CI17's ruling
  has "a gate holds the projection for a benchmark set at or above the measured
  worst case, or the model is wrong" (`records/author-calls.md:770`).
- **Ordered in time.** The outside-control figure "has to be taken **before** the
  pass lands" (`docs/arcs/emitted-speed-arc.md:176-179`), since a figure taken
  afterward spans two changes.

**What it IS NOT.**

- **A wall-clock number with no control.** The 2026-08-02 band against
  `gcc -O2` measured a Python-hosted backend absent from this tree
  (`docs/goals/emitted-speed.md:218`), so it records another compiler.
- **A gate on a ratio to an outside control.** No project FD-93 read gates on one
  (`records/findings.md:3591`), and requirement 3 states none.
- **The test suite's own wall clock.** `docs/benchmarks/test-suite-wall-clock.md`
  times the suite; it is listed at `docs/benchmarks/README.md:15-19` with every
  figure predating the 2026-08-31 migration.
- **The fixpoint.** Two equal generations prove stability
  (`docs/banks/verification.md:115-124`); the pass-set grade (Shard 4) reads
  the fixpoint as one of three readings.
- **A routine's arithmetic idiom chosen for speed.** FD-165
  (`records/findings.md:5355`) found that the i64 digit loops of musl, Rust, Go
  and the JDK divide by a constant and leave the multiply-high to the compiler.
  That pins how a routine prints `INT64_MIN` and measures no time; no shard here
  leans on it, and `E285`'s renderer prints its integers through `i64->str`
  (`E273`) whatever that loop's speed.
- **Constant time.** A spread across runs of one input is the host's; a timing
  channel is a spread across secrets (§3, C2).

**How it is realized today (evidence).** Two shell drivers under `tools/bench/`
and one conventions section. `tools/bench/crypto-kernel.sh` has modes `alloc`,
`time`, `xor`, `sites` and `all` (`:9`), brackets each subject between two
reads of `heap-allocated` (`:65-67`), and times each ELF ten runs after two
warm-ups, printing min, median and max (`bench` at `:113-122`).
`tools/bench/neuron-loop.sh` writes its C subjects in a heredoc (`gen_c` at
`:132`) and times both sides by band (`:205-218`). Neither has a `gcc` mode on a
library kernel, a tracer, a grade or a timing model: `crypto-kernel.sh` holds no
`gcc` or `trace` string (grep, 2026-11-08), and `lib/lowering/passes.chiral`,
`lib/evidence/timing.chiral`, `tools/test/pass-set.sh`, `tools/bench/step-count.py`
and `docs/benchmarks/chacha20-gcc-control.md` do not exist (`ls`, 2026-11-08).
`tools/test/run-tests.sh` registers no bench or timing phase (grep, 2026-11-08).

---

## 2. The refraction: the shards, their homes, their build-state

### Shard 1: the conventions and the two drivers · **BUILT (tools, no element)**
- **What.** The rules every figure under `docs/benchmarks/` keeps: host and date
  per result (`docs/benchmarks/README.md:59-61`); the min to max band with the
  load named (`:50-53`); a checksum as exit code for scale tests (`:54-58`);
  inputs at run time and a sink cross-checked across sides (`:59-62`).
- **Home.** `docs/benchmarks/README.md:54-78`; the drivers under `tools/bench/`.
- **Build-state.** Built and run by hand. `crypto-kernel.sh` was built
  2026-09-07 and `neuron-loop.sh` 2026-10-30
  (`docs/arcs/parts/emitted-speed-X5.md:64`, `:68`). Stale text: the README says
  "Five docs live here" (`docs/benchmarks/README.md:10`) over six entries, and
  the directory holds fourteen files (`ls`, 2026-11-08); `:44` says "all four
  docs"; `:63-66` names `scaffold/bench/` as the codegen harness, which was
  evicted with the Python backend (`docs/arcs/parts/emitted-speed-X5.md:61`).
  The ChaCha20 doc says "**No `gcc` comparison.** The baseline is in-tree."
  (`docs/benchmarks/crypto-kernel-allocation.md:308`), and the neuron doc's
  chirality subjects carry their inputs as constants
  (`docs/benchmarks/neuron-loop-allocation.md:43-46`). The 2026-09-01 ruling
  that records a wall clock and sets no bar covers `E173`'s matcher
  (`docs/benchmarks/README.md:28-29`), scoped there by the X5 audit
  (`docs/arcs/parts/emitted-speed-X5.md:313-316`).

### Shard 2: the outside control · **BUILD (E281)**
- **What.** ChaCha20's block on `bin/chirality-bin` against the same algorithm
  under `gcc -O2` on one host. Each side reads its block count at run time,
  prints the folded first output word, and is checked against the other and, at
  one block, against RFC 8439's vector 3840405776. Each side runs at two lengths
  of its own, the four runs interleaved within each of three passes, eleven runs
  per length; the figure is the per-block slope with its band and a ratio band
  (`docs/elements/specs/E281-gcc-control-SPEC.md:16-27`).
- **Home.** A `gcc` mode in `tools/bench/crypto-kernel.sh`, outside `all`, and
  `docs/benchmarks/chacha20-gcc-control.md`
  (`docs/elements/specs/E281-gcc-control-SPEC.md:56`, `:69`).
- **Build-state.** `design`, SPEC audited (`docs/elements/ledger.md:534`). The
  slope exists because a single shared length measures process start: the C
  side's process floor is a median of 17.8 ms and 20,000 blocks of C sit inside
  it, while the chirality side allocates 5,776 B per block and reclaims none
  (`docs/arcs/parts/emitted-speed-X5.md:92`, `:95-96`). The design's probe read
  72x by minima and 46x to 81x by medians under rising load, and the SPEC quotes
  it nowhere as the figure (`docs/elements/specs/E281-gcc-control-SPEC.md:28-32`).
  The 1,000,000-block length is C-only, 5.78 GB being 69% of the host's memory
  on the chirality side (`:65`). The pass set behind the figure is `fold` and
  `x64-peep`, read from source at run time (`:62`), since the shipping `emit`
  passes `x64-peep` (`lib/lowering/x64/emit.chiral:11-12`) beside `opt-tfns`'s
  `fold` (`lib/lowering/compile-back.chiral:251-254`).

### Shard 3: the inside tracer · **BUILD (E282)**
- **What.** A single-step tracer that counts, per 64-byte block, the
  instructions retired, the stack-slot loads and stores, the cell field reads
  and writes, and the arena bytes per allocator arm, between the first and second
  entry to `nb-heap-allocated` (`docs/elements/specs/E282-cell-trace-SPEC.md:18-25`).
  It refuses a run whose arms do not sum to the subject's printed delta, whose
  window count differs from two, or whose commit sites it cannot class
  (`docs/elements/ledger.md:535`).
- **Home.** `tools/bench/step-count.py` and a `trace` mode in
  `tools/bench/crypto-kernel.sh`; the baseline appended to
  `docs/benchmarks/crypto-kernel-allocation.md`.
- **Build-state.** `design`, SPEC audited (`docs/elements/ledger.md:535`). The
  design's 64-line probe established, on `17a6769d…`: the arms sum to the
  counter, `sA`'s 4,832 B of cells plus 944 B of byte cells being the 5,776 B
  the counter prints; ten double rounds with their cells retire 3,011 more
  instructions per block than the same arithmetic with none, 11% against a
  wall-clock ratio of 2.2 to 2.3x; half of every retired instruction is a slot
  move (`docs/arcs/parts/emitted-speed-X6.md:117-143`). Every fresh arena page
  faults once (`:145-150`). The `x-alo` arm has zero sites in a shipped subject
  and in the compiler, since the shipping emit binds `alloc-growing` at every
  entry (`:98-104`). The free-list arm waits on `E83`, which emits no reuse
  today (`docs/elements/specs/E282-cell-trace-SPEC.md:236-241`).

### Shard 4: the pass-set grade · **BUILD (E280)**
- **What.** The pass set as a value: `compile-all-p ps src entry` compiles under
  a list of `Pass` constructors, `shipping-passes` is `(p-fold p-peep)`, and
  `tools/test/pass-set.sh --grade '<names>'` builds a compiler from a named set
  to `G4` and prints three readings from a native judge: the generation of first
  agreement, `N passed, M failed` per phase, and the sample roots whose output
  differs from the shipping root's (`docs/elements/specs/E280-pass-set-grade-SPEC.md:33-42`).
- **Home.** `lib/lowering/passes.chiral` and the seats it threads through; Phase
  76 (`docs/elements/ledger.md:533`).
- **Build-state.** `design`, SPEC audited (`docs/elements/ledger.md:533`). The
  grade it automates was taken by editing the pipeline: the header above
  `opt-tfns` records `fold` alone at `42 passed, 0 failed` and `dead` alone at
  `33 passed, 9 failed` by "two single-pass builds"
  (`lib/lowering/compile-back.chiral:229-237`). FD-168 (`records/findings.md:5412`)
  found GCC, LLVM and GHC naming a pass set by flags or a pipeline string, and
  none grading one; GCC's bootstrap compares stage 2 with stage 3 pass or fail.
  This shard measures correctness per pass set and no time: it decides which
  backend a figure from Shard 2 or 3 is a figure of.

### Shard 5: the per-machine timing model and its gate · **BUILD (E285)**
- **What.** One B-referent model module per machine holding per-benchmark
  readings in elapsed milliseconds over at least two sessions of at least 20
  interleaved runs, picoseconds per step and per heap word, a band factor
  `sigma`, the host line and the compiler hash. Phase 82 re-derives the figures
  and refuses a module whose statement differs; the verdict admits the model
  only when every benchmark's top projection `T_b` sits at or above its slowest
  pooled run. A profile names the module by `(timing <key>)`, and a renderer
  prints `time <= T s, band P to T s` with the exact count beneath
  (`docs/elements/specs/E285-timing-model-SPEC.md:18-30`, `:48-63`).
- **Home.** `lib/evidence/timing.chiral` (A), `lib/evidence/timing-models.chiral`
  (B registry), one `lib/evidence/timing-model-<host>.chiral` per machine,
  `prog/timing-render.chiral` (`docs/elements/specs/E285-timing-model-SPEC.md:18-21`, `:28`).
- **Build-state.** `design`, SPEC audited (`docs/elements/ledger.md:538`). The
  design's run fitted two coefficients on two kernels and projected two held-out
  kernels within 6.5% at the minimum, while steps alone missed the allocating
  kernels by 4.0x to 6.7x; the slowest of 21 runs was 1.9x to 4.5x the fastest,
  pinned or not (`docs/arcs/parts/enforcement-N72.md:83-138`). On the archived
  pooled readings the settled construction is refused at k3 `2·10^7`, which the
  SPEC records as a true statement about the host
  (`docs/elements/specs/E285-timing-model-SPEC.md:84-90`). Three things stand
  between it and a build: `time-mono` is declared (`lib/ports/clock.port:32`)
  and lowered nowhere under `lib/lowering/` (grep, 2026-11-08), so the runner
  waits on `sys-face/SF4` (`docs/arcs/sys-face-arc.md:181`); `E38`, every count
  it reads, is unbuilt (`docs/elements/ledger.md:115`); and N30, `E38`'s
  redesign, is blocked on `records/author-calls.md:758`, `:759` and
  `enforcement/N56` (`docs/elements/specs/E285-timing-model-SPEC.md:131`).
  ⚑ The design's §2 lists `time-mono` as built
  (`docs/arcs/parts/enforcement-N72.md:67`); the SPEC found it lowered nowhere
  (`docs/elements/specs/E285-timing-model-SPEC.md:128`), and the design row
  still reads built.

### Shard 6: the run-selection rule · **DECISION (settled 2026-11-07)**
- **What.** Which of a benchmark's runs a figure is. A comparison between two
  programs quotes the minimum as its point with the min to max band: `E266`
  promotes on "best of five with `C0`" and `C3` runs interleaved
  (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:193-194`),
  and X5 quotes "the minima's ratio over all passes as the point"
  (`docs/arcs/parts/emitted-speed-X5.md:224`). A gate over a projection in
  seconds holds it at or above the slowest measured run, pooled over every
  session (`docs/decisions/decision-timing-gate-run.md:107-108`).
- **Home.** [[decisions/decision-timing-gate-run]], derived for the call at
  `records/author-calls.md:768`, now `dissolved`.
- **Build-state.** Settled on paper; its one consumer is Shard 5, unbuilt. The
  split follows the question. BenchmarkTools judges on the minimum as a location
  estimator and calls the maximum "a primarily noise-driven outlier"
  (FD-93, `docs/decisions/decision-timing-gate-run.md:87-93`); that answers
  whether a program moved against its own history, so it stays with the
  comparisons (`:132-140`). WCET validation compares a bound against measured
  runs and puts the maximal observed time on the worst-case side (FD-82 §3,
  `records/findings.md:3356`; `docs/decisions/decision-timing-gate-run.md:51-61`),
  so the gate takes the slowest. The fastest run, the slowest per-session
  minimum and a percentile each fall to the ruling, P2 and P6 (`:97-103`). The
  clock is elapsed time, settled by the SPEC
  (`docs/elements/specs/E285-timing-model-SPEC.md:92-105`).

### The attack-position sweep

[[banks/attack-position]] lists the classes per position. Each shard against
the seven positions, with what holds each class that reaches it:

| shard | position taken | class | held by |
|---|---|---|---|
| 1 | none: shell drivers outside the language; `crypto-kernel.sh` embeds `python3` for the site scan (`tools/bench/crypto-kernel.sh:148-155`) | none | n-a |
| 2 | the parser (Shard 4, unswept): the chirality subject reads its count by `str->i64` over `(read 0 20)` | input taken and trusted, CWE 20 (`CVCWECSV:12`): any byte outside `0`-`9` reads the whole count as 0 (`lib/prelude/prelude.chiral:139-161`), so a malformed count runs no blocks and posts a fast figure | gate: every timed run's sink must equal its length's checked value, and mutant MN writes the counts with a newline and must read `DISAGREE` (`docs/elements/specs/E281-gcc-control-SPEC.md:204-206`) |
| 3 | the parser (Shard 4), outside the language: Python reads an ELF the tree's compiler just emitted | a malformed image | refusal: more than one `PT_LOAD` exits 2, a missing label exits 3 (`docs/elements/specs/E282-cell-trace-SPEC.md:67`, `:94`); the design reads the position as not applicable to a chirality primitive (`docs/arcs/parts/emitted-speed-X6.md:343`) |
| 4 | none: a scratch root and a native judge printing counts | none | n-a |
| 5 | the byte builder's arithmetic row (Shard 1): a time product computed by multiplication | a product that wraps, CWE 190 (`CVCWECSV:165`), reads as a small finite projection that passes | gate: `tm-mul` answers unbounded when `mulhu` is nonzero or the product is negative (`docs/elements/specs/E285-timing-model-SPEC.md:130`), with a mutant for an overflowing product read as finite (`docs/elements/ledger.md:538`) |
| 5 | input trusted: a model module states its coefficients and verdict | a stated figure trusted, the CWE 130 shape (`CVCWECSV:113`) | gate: Phase 82 re-derives every figure from the readings and refuses a module whose statement differs (`docs/elements/specs/E285-timing-model-SPEC.md:24-27`) |
| 5 | the formatter (Shard 2): the renderer prints integers | format string, CWE 134 | construction, as Shard 2 of the bank holds it |
| 5 | the crossing (Shard 7, unswept): the runner spawns each benchmark and reads the clock | the classes Shard 7 lists | the runner uses built crossings and designs none; the clock's lowering is `sys-face/SF4`'s (`docs/arcs/sys-face-arc.md:181`), and that row's design meets the unswept position |
| 5 | output read downstream (Shard 3): seconds shown to a person | a budget read from the shown point | construction: the shown figure is the top `T`, the band `P` to `T` beside it (`docs/elements/specs/E285-timing-model-SPEC.md:60-63`) |
| 6 | none: a rule | none | n-a |

Every subject in the drivers runs RFC 8439's public test key
(`tools/bench/crypto-kernel.sh:25-31`), so no shard handles a secret and the
timing-channel rows, CWE 203 and 208 (`docs/banks/attack-position.md:79`), draw
nothing from benchmarking itself; C2 places the channel. No class found here is
missing from [[bug-classes]].

---

## 3. Cross-cuts: where a shard of "benchmarking" IS a shard of another concept

**C1 · The model's count IS the cost grade (Shard 5 ↔ [[banks/memory]] Shard 8,
`E38`).** The timing model multiplies `E38`'s counted units, steps and heap
words, into seconds, and seconds never enter a type
(`docs/arcs/parts/enforcement-N72.md:22-28`). FD-82 found that a bound reaches
seconds only through a second analysis with a validated timing model
(`records/findings.md:3348`), and FD-84 lists "the link to seconds" as out of
reach for a native type-based analysis (`records/findings.md:3416`). So the
grade is exact and machine-free, the model is per machine and measured, and the
class *time or fuel budget exceeded* is held by the first and read through the
second (`docs/definitions/bug-classes.md:76`, owner `E38`, `DESIGNED`). The
memory bank's Shard 8 is stale against CI17 (`docs/arcs/parts/enforcement-N72.md:51-53`).

**C2 · The band IS NOT the timing channel (Shards 2, 3, 5 ↔
[[banks/attack-position]]).** A benchmark's spread is runs of one input on one
host: the slowest of 21 runs was 1.9x to 4.5x the fastest and pinning did not
narrow it (`docs/arcs/parts/enforcement-N72.md:135-138`). A timing channel is
time varying with a secret, CWE 208 at `docs/banks/attack-position.md:79` and
the secret index at `:133-134`, held by an information-flow grade and constant
time at the floor, neither built (`docs/definitions/bug-classes.md:409`). The
two share a stopwatch and nothing else. The tracer's count is exact per block
(`docs/arcs/parts/emitted-speed-X6.md:113-115`), which makes it the instrument a
constant-time differential across two keys would read; neither E282's SPEC nor
the emitted-speed arc names that reading, and no row owns it.

**C3 · The `bench` category IS the ledger's home for the instruments (Shards 2,
3 ↔ `docs/elements/ledger.md`).** X5's packet named the category, new to the
ledger, and X6 proposed the same (`docs/arcs/parts/emitted-speed-X5.md:249-251`);
both minted rows read `bench` (`docs/elements/ledger.md:534-535`). The axis is
"what an element is" (`:23`). The model files as `timing` (`:538`) and the grade
as `lowering` (`:533`), so the concept spans three categories and the bank is
where they meet.

**C4 · The tracer IS a verification instrument placed by its branch point
(Shard 3 ↔ [[banks/verification]]).** That bank places each instrument below
its branch point and ranks it by where its expectation came from
(`docs/banks/verification.md:75-78`). The tracer sits below emission and reads
the shipped ELF alone (`docs/arcs/parts/emitted-speed-X6.md:39-44`), and its
expectations are known answers from the source's structure: `sD`'s 496 field
writes are 80 `Q4` at four fields and 11 `St` at sixteen (`:131-134`), and the
arm sum equals the counter (`:126-130`). The grade (Shard 4) is that bank's
fixpoint taken under a chosen pass set and read as a number.

**C5 · The heap word's time IS the first-touch fault (Shards 3, 5 ↔
[[banks/memory]] Shard 1).** Every fresh arena page faults once
(`docs/arcs/parts/emitted-speed-X6.md:145-150`), and on the allocating kernel
k2 three quarters of the fastest run is system time
(`docs/arcs/parts/enforcement-N72.md:131-134`). The word coefficient prices the
arena's growth, and once release lands it tracks a quantity the watermark pair
does not carry (`:309`, row 7, deferred to `E38`).

**C6 · The model's home IS a profile clause (Shard 5 ↔ [[banks/profile]]).**
The profile names the model by `(timing <key>)`, a sixth field on `Profile`
(`lib/typing/kernel.chiral:65-66`; `docs/elements/specs/E285-timing-model-SPEC.md:124`).
The profile bank holds no timing shard (`docs/arcs/parts/enforcement-N72.md:47-55`),
and parse checks the clause's shape while the renderer resolves the key, since
the registry lies outside the compiler (`docs/elements/specs/E285-timing-model-SPEC.md:125`).

---

## 4. Native → chirality translation (the misfire → the correction)

- **"Chirality is 1.4x `gcc -O2`."** → Correction: that band measured
  `scaffold/chirality/native.py`, a backend absent from this tree
  (`docs/goals/emitted-speed.md:218`). A figure names the binary by sha256, the
  host, the date, the pass set and the control (requirement 3,
  `docs/arcs/emitted-speed-arc.md:267-270`); Shard 2 is the first to meet it.
- **"Build the benchmark suite."** → Correction: each instrument answers one
  question and none registers a phase. X5 rejected a general control harness as
  a registry with one real consumer
  (`docs/arcs/parts/emitted-speed-X5.md:181-190`), and a timing gate in the
  suite is absent (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:283`). The one
  gated figure in this bank is the model's verdict, judged over committed
  readings so the phase stays deterministic
  (`docs/arcs/parts/enforcement-N72.md:314`).
- **"Report the minimum of N; the rest is noise."** → Correction: the minimum is
  the point of a comparison and the band is the claim
  (`docs/benchmarks/README.md:62-65`); the text-matcher doc quotes "min-of-11,
  band 7.8x to 18.5x" (`:27`). A gate over seconds holds the slowest run
  (Shard 6), since a projection at the fastest sits under 20 of 21 measured runs
  (`docs/decisions/decision-timing-gate-run.md:101`).
- **"Read it with `perf stat`."** → Correction: this guest lists no `cpu` PMU
  and `perf_event_paranoid` reads 2, and `perf` and `valgrind` are absent
  (`docs/arcs/parts/enforcement-N72.md:75-80`). The tracer counts retired
  instructions by single-stepping at 30 to 50 µs a step
  (`docs/arcs/parts/emitted-speed-X6.md:160-163`), and FD-169 pins the
  published shapes (`records/findings.md:5429`).
- **"Gate the build on the ratio to C."** → Correction: no project FD-93 read
  gates on an outside ratio (`records/findings.md:3591`), and the target ratio
  is the author's open call (`records/author-calls.md:54`, `:633`, both
  `unreviewed`).
- **"Price operations like a gas schedule."** → Correction: FD-170 found every
  fitted schedule resting on a mean, a median or a slope, and none holding a
  price at or above the slowest run (`records/findings.md:5450`); Shard 5's gate
  is stricter than each.

---

## 5. What's genuinely new / unbuilt: the honest residue

1. **The outside control, `E281`: BUILD, `design`.** Its figure is the "before"
   of `E263` to `E266` and has to precede them
   (`docs/arcs/emitted-speed-arc.md:176-179`). Owed: an AMEND `revisit` on
   `emitted-speed/X5` for the pass set and the "every length" check
   (`docs/elements/specs/E281-gcc-control-SPEC.md:218-225`). When `E280` lands
   the mode's `emit` needle stops matching and it exits 3 (`:226-229`).
2. **The tracer, `E282`: BUILD, `design`.** The baseline is owed before `E264`,
   `E265` or `E266` promotes (`docs/elements/ledger.md:535`); the free-list arm
   waits on `E83`; a cache attribution of the 2.2x that instructions and faults
   leave unexplained waits on an install and Valgrind's unread address-space
   ceiling (`docs/elements/specs/E282-cell-trace-SPEC.md:250-252`). Its doc
   correction is owed too: `docs/benchmarks/crypto-kernel-allocation.md:63-65`
   calls `x-alo` and `x-galo` "the only two allocation paths a compiled program
   takes", and the shipped paths are `x-galo` and `x-gbnw`.
3. **The pass-set grade, `E280`: BUILD, `design`.** Serial with every element
   that edits `compile-back`, `compile-all`, `compile-emit` or `x64/emit`
   (`docs/elements/specs/E280-pass-set-grade-SPEC.md:23-29`).
4. **The timing model, `E285`: BUILD, `design`, gated twice.** On
   `sys-face/SF4` for the clock and on `E38`'s first build for the counts
   (Shard 5). Owed research, unpinned: how published calibrations pick a clock
   on a virtualized host, and measurement-based probabilistic timing analysis
   for the band (`docs/elements/specs/E285-timing-model-SPEC.md:156-158`). A
   named limit: nothing checks that a binary runs on the machine it was
   projected for (`docs/arcs/parts/enforcement-N72.md:317`, row 15).
5. **The ratio and the budget: author calls.** The target ratio
   (`records/author-calls.md:54`, `:633`) and a shipped tool's budget (`:55`),
   all `unreviewed`. This bank's shards produce the figures they would read.
6. **The README.** The count at `docs/benchmarks/README.md:10` and `:44` and the
   evicted harness at `:63-66`; [[goals/emitted-speed]] condition 5 owns the
   list (`docs/arcs/parts/emitted-speed-X5.md:346-348`).
7. **A constant-time differential over the tracer's count: unowned.** C2. No row
   names it.

**Do not describe as missing:** the arena counter `heap-allocated`
(`lib/ports/process.port:36`), exact for total bytes handed out; the two drivers
and their band timing; the conventions. Gradient: the conventions and an
in-tree control are built and run by hand; the outside control, the tracer and
the grade are each one SPEC from a build with no `lib/` line for the first two;
the model is two named builds away.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[benchmarks/README]]: the conventions, Shard 1; its
  "Shared conventions" section should point here for the instruments.
- [[arcs/emitted-speed-arc]]: requirements 2, 3 and 4 are Shards 4, 2 and 3.
- [[arcs/parts/emitted-speed-X5]], [[arcs/parts/emitted-speed-X6]],
  [[arcs/parts/emitted-speed-X4]], [[arcs/parts/enforcement-N72]]: the designs,
  two of which owed this bank.
- [[decisions/decision-timing-gate-run]]: Shard 6.
- [[benchmarks/crypto-kernel-allocation]], [[benchmarks/neuron-loop-allocation]]:
  the measured figures the drivers produce.
- [[banks/verification]]: the tracer and the grade as instruments (C4).
- [[banks/memory]]: the cost grade and the arena (C1, C5).
- [[banks/profile]]: the `(timing <key>)` clause (C6).
- [[banks/attack-position]], [[bug-classes]]: the sweep and the timing channel (C2).
- [[status-ledger]]: the authority for build-state once these elements reach it.
