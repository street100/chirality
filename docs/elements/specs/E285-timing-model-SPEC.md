---
element: E285
slug: timing-model
title: **The per-machine timing model**
design: arcs/parts/enforcement-N72.md
status: audited
updated: 2026-11-08
---

# E285 SPEC: **The per-machine timing model**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N72.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** each machine a program is built for has one B-referent model
  module, `lib/evidence/timing-model-<host>.chiral`, typed by the A library
  `lib/evidence/timing.chiral` and listed in the B registry
  `lib/evidence/timing-models.chiral`. The module holds the benchmark set with each
  benchmark's count read from `E38`'s synthesis, at least two sessions of at least 20
  interleaved readings per benchmark in elapsed milliseconds, the host line, the compiler
  hash, and its stated coefficients, band and verdict. Phase 82 re-derives the figures
  and the verdict from the readings and refuses a module whose statement differs; the
  verdict admits the model only when every benchmark's projection, held out or fitted,
  sits at or above that benchmark's slowest run pooled over the sessions, and otherwise
  names each benchmark under it. A profile takes `(timing <module-key>)`, and
  `prog/timing-render.chiral` prints, for one def under one profile,
  `time <= T s, band P to T s` with the exact count on the line beneath, or
  `time unbounded` with its reason. Seconds enter no type and no judgment of the compiler.
- **Chosen shape:** Shape A, homed by H2, counted by K1 (design §5,
  `docs/arcs/parts/enforcement-N72.md:281-283`); the gated run is each benchmark's slowest,
  pooled over the module's sessions (row 4, `:305`, settled by
  [[decisions/decision-timing-gate-run]]). The two questions row 4 and §7 leave to this
  SPEC are settled below.
- **Non-goals:** `E38` itself, every count this element reads; budgets stated in seconds
  (`records/author-calls.md:55`, unreviewed); the counted instruction layer (`E282`, row
  13); a check that a binary runs on the machine it was projected for (row 15, a named
  limit); a crossing's time, which stays unbounded (row 8); the word's time once release
  lands (row 7, `E38`'s release stage with `E82`); Shape B's per-construct columns.

### The two settlements

**1. How the projection is built, and where the shown figure sits.** Over a model `m`,
with every reading of every session pooled (row 11, `:312`):

| quantity | definition |
|---|---|
| `fast b`, `slow b` | the least and the greatest reading of benchmark `b`, in ms, over all sessions |
| `c_step` | the least integer picoseconds with `c_step · S_b >= fast b` for every word-free fit benchmark |
| `c_word` | the least integer picoseconds at or above 0 with `c_step · S_b + c_word · W_b >= fast b` for every allocating fit benchmark |
| `sigma` | the greatest `ceil(1000 · slow b / fast b)` over the fit benchmarks, per mille |
| point `P_b` | `c_step · S_b + c_word · W_b` |
| top `T_b` | `ceil(P_b · sigma / 1000)`, the gated projection |
| verdict | admitted when `T_b >= slow b` for every benchmark, fitted and held out; refused otherwise, naming each `b`. Every check that fails adds its reason, in the order step 1 lists them, and the verdict carries them all |

Every product goes through `mulhu`'s test (row 5, `lib/prelude/prelude.chiral:74`); a
product that overflows, or a count with a top part, is unbounded, and a benchmark whose
projection is unbounded is refused. The renderer shows `T` as the figure, the band `P`
to `T` beside it, and the count beneath. `T` is shown rounded up to the millisecond and `P`
rounded down, so the printed band encloses the derived one.

The reasoning. (a) The point comes from the fastest runs because the minimum is the
better predictor of a point, within 6.5% on the held-out kernels
([[decisions/decision-timing-gate-run]] :206-207; `enforcement-N72.md:127-130`), and
within 3.3% on the audit's fresh run (`:401-426`). (b) The band is one measured factor
because the spread is the host's: the slowest run was 1.9x to 4.5x the fastest across
four unlike kernels and pinning did not narrow it (`:135-138`). One factor per machine is
the ruling's "stated with its measured error" (`records/author-calls.md:770`), and taking
it from the fit set alone keeps the held-out kernels a validation (row 10, `:311`; FD-82
§5, "Measured execution times are compared against predicted", PCWCET:445). (c) The
other construction, coefficients solved from the slowest runs, solves a two-unit system
over maxima the decision's own source calls noise-driven (PBBENCHTOOLS:410, decision
:92), and k1's slowest run enters `c_word` through the subtraction. Over the archived
readings (`.planning/wip-2026-11-07/scratch/n72/raw21.txt`, `raw21p.txt`, all eight ELFs,
integer arithmetic, 2026-11-08, no new run) the settled construction leaves one of four
held-out benchmarks under its slowest unpinned, none pinned and one pooled (k3 at
`2·10^7`, its top 0.686 of its slowest 981 ms); the slowest-run fit leaves two, one and
two (k3 at 0.525 and 0.844 pooled). (d) The shown figure is the top: the decision removes
the fastest run because seconds shown over the exact count would sit under 20 of 21
measured runs (decision :101, P2 at `PRINCIPLES.md:67-68`), and the same reason governs
which end of the band is printed as the estimate.

The consequence, stated so nobody reads it as a defect: on the archived pooled readings
this model is refused at k3 `2·10^7`. The decision's check 5 reads a refusal on a host
whose slowest run is 4.5x its fastest as a true statement about that host (decision
:178-190). Phase 82 holds the verdict a module states equal to the derived one, so a
refused model is a committed fact, and the renderer prints `time unbounded: model <key>
refused (under k3-2e7)` for it.

**2. Elapsed time, or CPU time less steal.** Elapsed time: `CLOCK_MONOTONIC` in ms,
through `time-mono`, read before the spawn and after the reap. (a) The ruling's quantity
is time "on that processor", calibrated "on the real machine", and its consumers, the
tool budget and the per-step budgets, are met or missed in elapsed time (decision :117,
:208-213). (b) The gated run includes the machine's interruptions (decision :115, P3 at
`PRINCIPLES.md:88-90`); a clock that subtracts the host's time carries the minimum's
argument into the clock, and the decision removed that argument for the statistic (§2,
:101). (c) The code: `wait4` is called with a null `rusage`
(`lib/lowering/tal/sys.chiral:465-475`), so no built crossing reads a child's CPU time,
and steal is accounted per CPU in `/proc/stat`'s `cpu` lines (decision :156-164) while a
child moves across 12 vCPUs, so subtracting it needs a per-task reading no port offers.
CPU time less steal is a second clock built from new crossings inside the compiler's
closure, bought for a narrower band nobody has measured (decision :211-213).

Two consequences carry into §3. `time-mono` reads milliseconds (`nb-now-ms` divides the
nanosecond field by 10^6, `sys.chiral:1377-1393`), so the judge refuses a benchmark whose
fastest run reads under 100 ms, which keeps the clock's step at 1% or less. The spawn path
(`E241`'s cgroup, the fork, the `execve`, the reap) lies inside every reading; it raises
the readings and so both coefficients, the direction P2 tolerates, and step 2 measures it
once and records the figure in its commit.

## 2. What the code forces

Read on 2026-11-08 in the working tree at `66dfeab1`. Other lanes' uncommitted hunks sit
in `lib/runtime/proc.chiral`, `lib/lowering/tal/sys.chiral`,
`lib/lowering/tal/target-linux.manifest`, `lib/evidence/gate-judge.chiral`,
`host-stop.chiral`, `test-floor.chiral` and `tools/test/run-tests.sh`. None of the files
this SPEC edits carries one except `run-tests.sh`; `proc.chiral` and the three evidence
files are imported by the runner and the judge, and step 0 carries that.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the profile value, `lib/typing/kernel.chiral:65-66` | one clause on the profile form | `Profile` is `mk-profile` over name, ports, target, `memory (Maybe Str)`, `total Bool`. Four sites destructure it: `kernel.chiral:265`, `lib/typing/totality-check.chiral:134`, `lib/lowering/compile-front.chiral:431`, and the builder at `lib/surface/parse.chiral:1071` | constrains: a sixth field `(timing (Maybe Str))`, and each of the four sites gains one binder |
| the clause, `parse.chiral:941-944`, `:1025-1041`, `:1047-1073`, `MfErr` `:817-836`, `mf-msg` `:842-865` | the profile names the module "as it names its other modules" (`decision-program-kinds.md:79`) | the built form names no module: `ports`, `target`, `memory`, `total`, looked up by head (`mf-find-clause`, `:972-990`). `(memory d)` resolves its symbol against a closed list at parse (`:1036`). The registry lies outside the compiler, so parse cannot resolve a timing key | constrains: parse checks the shape, one symbol, and stores it; the renderer resolves the key against the registry and refuses an unknown one. One `MfErr` arm, `mf-timing-shape`. The design's phrase describes the unbuilt `.profile` kind, and the shape stands |
| Phase 4's mutant M3, `tools/test/profile-target.sh:265-271` | not named | M3's needle is the whole text of `mf-known-clause`'s body | constrains: step 5 rewrites the needle to the new body; M3's red set is unchanged |
| B data beside an A mechanism, `lib/lowering/tal/target-linux.manifest:1-18` | the model module as the manifest holds syscall numbers | the manifest imports its mechanism (`sys-check`) and declares `(module lowering/tal/target-linux (cat B) (alt tal))`, holding one typed def | agrees: the model module imports `evidence/timing`, declares `(cat B)` and holds one `TmModel` def |
| the clock, `lib/ports/clock.port:32` | `time-mono` built (`enforcement-N72.md:67`) | declared and lowered nowhere: `lib/lowering/tal/crossing-wraps.chiral` holds no row for time or a clock; `docs/arcs/sys-face-arc.md:80` lists it among twelve externs with no lowering; the floors `nb-sys-clock-gettime` and `nb-now-ms` exist (`sys.chiral:1377-1393`). No `Clock` can be acquired: `lib/ports/` declares no acquisition, and `prog/samples/e42_supervisor_accept.prog:24-28` stubs `clock-open` "no rung-1 referent yet" | constrains: an ordering. The runner and the sessions wait on `sys-face/SF4` (`docs/arcs/sys-face-arc.md:181`), which wants the routing row and has no `Clock` acquisition named. The design's row at `:67` overstates the rung; the call is unchanged |
| the spawn, `lib/runtime/proc.chiral:193-231` | the process ports per `records/author-calls.md:698` | `proc-spawn` under a written `Deadline` and `Grace`, `wait` returning a decoded `ExitStatus`; `wait4`'s `rusage` is null (`sys.chiral:465`) | agrees, and it fixes settlement 2's code reason |
| the overflow test, `prelude.chiral:73-74` | `mulhu` refuses an overflowing product | `mulhu` is the unsigned high half; an `I64` product can carry a zero high half and a set sign bit | constrains: `tm-mul` answers unbounded when `(mulhu a b)` is nonzero or `(* a b)` is negative, operands non-negative |
| the count source, `E38` | K1: `E38`'s synthesis over the loop template, the self-call priced one step and zero callee (`:259-268`) | `E38` is unbuilt. Its SPEC is triaged dead (`docs/elements/specs/E38-graded-cost-SPEC.md:13-15`); its redesign `enforcement/N30` is `status: blocked` on `records/author-calls.md:758`, `:759` and `enforcement/N56`. The first build's rules: a variable costs nothing, a case costs its scrutinee, one step and the `join` of its arms, an application its arguments, one step and the callee's seat, and "a call into the def's own recursion group costs top" (`docs/arcs/parts/enforcement-N30.md:197-202`); synthesis rides `TcR` and `CkR`, the seat on `t-pi` (`:246-248`) | constrains: an ordering, and K1's obligation stays on `E38`'s first build (design audit check 3, `enforcement-N72.md:396`). Step 3 reads the iteration's cost through `E38`'s own case rule, the false arm replaced by a variable; the self-call priced through a zero seat written on the def's type in the probe's copy of the `Sig`, synthesized outside the def's check |
| the judge floor, `lib/evidence/gate-judge.chiral`, `tools/test/judge.sh:1-40` | a native judge | `judge_build` builds a raw entry with the promoted binary; `JB_LIB` builds over a scratch `lib/`; `seal.sh:47-104` builds probes over each mutant's scratch `lib/` | agrees: every library mutant is a probe built over a scratch `lib/`, and no mutant compiler is built |
| the phase number, `tools/test/run-tests.sh:416` | 80 | the last registered phase is 61; 62 to 79 are claimed by SPECs, 80 by `E84` and 81 by `E07` (grep of `docs/elements/specs/`; `E279`'s SPEC records the split) | constrains: 82 |
| the compiler closure, `prog/compiler.prog` | not named | `chirality_blob_file "lib:prog" prog/compiler.prog` resolves 64 modules and the root in the working tree of 2026-11-08, `typing/kernel` and `surface/parse` among them, no `evidence/` module and not `runtime/proc` | constrains: only step 5 is compiler source; steps 1 to 4 check the closure's blob byte-identical and promote nothing |
| the renderer's order, `enforcement-N72.md:296-298` | "the projection with its band beneath the exact count" | the ruling reads "seconds are always shown as an estimate with its error band, the counted bound beneath them exact" (`records/author-calls.md:770`) | constrains: the ruling's order, seconds above, the count beneath |

- **Constraints carried into §3:** the sixth `Profile` field and four binders; shape-only
  parse of the key, resolution in the renderer; M3's needle; `tm-mul`'s two-part test;
  the 100 ms floor; steps 2 and 4 after `sys-face/SF4`, steps 3 to 5 after `E38`'s first
  build; the count read through `E38`'s case rule and a zero seat; one promotion, at
  step 5.
- **Refusals:** none. `E38`'s recursion-group rule is the one place the code may refuse
  K1: if its first build keys the top on the callee's name so that no seat overrides it,
  step 3 stops and a `revisit` on `E38`'s SPEC runs with this SPEC as the trigger.

### Prior art

FD-82 §3 and §5 (`records/findings.md:3356`, `:3360`): a timing model is validated by
comparing measured runs against predicted bounds (PCWCET:445), and the maximal observed
time sits on the worst-case side (PCWCET:125-127). FD-93 §1 (`:3583`): at least 10 runs,
ideally 20, interleaved (PBBENCHSTAT:375-380); a timed gate carries a margin of 5 to 10%.
Here the margin is `sigma`, measured per machine on the fit set, since FD-93's fixed
margins hold a program against its own history (decision §4) and do not transfer as
figures. Queries over `records/findings.md`: `MBPTA`, `extreme value`,
`params-estimator`, `gas schedule` and `error band` return 0; `steal` (3), `rusage` (1),
`CPU time` (4) and `fuel` (7) match rows on other subjects. **Owed research, unpinned:**
how published calibrations pick the clock on a virtualized host (elapsed, CPU, CPU less
steal); measured high-water mark plus margin practice and measurement-based probabilistic
timing analysis for the band. The gas and fuel question is pinned since at FD-170
(`records/findings.md:5450`): Ethereum fixes each price per fork from a target time
per block and reprices after measurement shows underpricing (EXP by 4 to 8, SLOAD by 4),
NEAR takes the higher of wall time and a QEMU instruction count against 1 Tgas per ms,
Aptos fits least squares over median times, Wasmtime's fuel is one per operator and
never calibrated; none holds a price at or above the slowest run, so this element's
gate is stricter than every surveyed meter. Neither settlement leans on them.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`) when its files
> lie in the compiler's closure. Only step 5 does, and it leaves emission alone, so it
> should converge at `C1 == C2`. Steps 1 to 4 touch `lib/evidence/`, `prog/` roots outside
> `prog/compiler.prog`'s closure and `tools/`; each checks the closure's blob
> byte-identical to the one its own step 0 run saved, non-empty before the `cmp`, and
> promotes nothing.

**The waits.**

| step | waits on | compiler closure |
|---|---|---|
| 1 the library, the probe, Phase 82 | nothing | no |
| 2 the runner and the benchmark roots | `time-mono` routed, `sys-face/SF4`'s wanted routing row, and a `Clock` the raw runner can acquire, which `SF4` does not name and no roster row owns: `enforcement/N29` hands caps to `main`, and `env-open` is the interim precedent (`lib/ports/clock.port:35-40`). `SF4`'s state column reads `built` while nothing lowers `time-mono`, so step 0 reads the code, not the row | no |
| 3 the count | `E38`'s first build promoted: `records/author-calls.md:758` and `:759` ruled, `enforcement/N56` landed, `N30` designed, `E38` re-specced and built | no |
| 4 the first model module | steps 2 and 3 | no |
| 5 the clause and the renderer | step 4 (a registry row) and `E38` (a def's cost) | yes, `C1 == C2` |
| 6 the tree reads the change | step 5 | no |

Steps 1 and 2 read nothing of `E38`, and each is complete with its own rows. The ledger
row stays below `built` until step 5.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - Record which waits are discharged: `E38`'s roster and ledger state, and whether
    `lib/lowering/tal/crossing-wraps.chiral` routes `time-mono` and `lib/ports/` acquires
    a `Clock`. A step whose wait is open is not started.
  - `git diff --stat HEAD -- lib prog`. Steps 1 to 4 promote nothing and may run beside
    other lanes' hunks; a hunk in a file the judge or the runner imports
    (`runtime/proc`, `evidence/gate-judge`, `host-stop`, `test-floor`) is named in the step's
    commit. Before step 5 it must name no file, since the promotion compiles all of `lib/`.
  - `run-tests.sh` carries other lanes' lines; every step that changes it stages its own
    lines alone by `E258`'s recipe (`docs/elements/specs/E258-sandboxed-seal-SPEC.md` step
    1, the `run-tests.sh` item).
  - Phase 82: a grep of `docs/elements/specs/` and `run-tests.sh` shows it unclaimed;
    otherwise the next free.
  - Save the closure's blob, `chirality_blob_file "lib:prog" prog/compiler.prog`, its
    sha256 and size; save the `gate-check` baseline and
    `python3 tools/lens/lens.py check`'s count.
  - Step 0 runs again at the start of every step, and that step compares against its own
    run: other lanes edit closure files (`lowering/tal/sys`, `lowering/tal/target-linux`
    today) and promote between steps, and steps 3 to 5 wait months on `E38`.
- **Size:** 0 lines.

### Step 1: the library, the probe and Phase 82 (waits on nothing)
- **Targets and change:**
  - `lib/evidence/timing.chiral`, `(module evidence/timing (cat A) (alt upper))`, about 260
    lines. Data: `TmCnt` (`tm-fin S W`, `tm-top`); `TmRole` (`tm-fit`, `tm-held`);
    `TmBench` (name, `TmCnt`, role); `TmRun` (round, bench, ms); `TmSession` (date,
    label, `List TmRun`); `TmHost` (cpu, vcpus, mhz, clocksource, note); `TmWhy`, a closed
    sum: `tm-few-sessions`, `tm-few-runs b s`, `tm-under-floor b`, `tm-no-step-fit`,
    `tm-unbounded b`, `tm-under b`; `TmVerdict` (`tm-admitted`, `tm-refused (List
    TmWhy)`); `TmStated` (c-step, c-word, sigma, verdict); `TmModel` (key, host, compiler
    hash, benches, sessions, stated); `TmPs` (`tm-ps v`, `tm-unb`). Functions:
    `tm-mul` (settlement 1's test, §2), `tm-ceil`, `tm-ms->ps`, `tm-runs-of`, `tm-fastest`,
    `tm-slowest`, `tm-step-coef`, `tm-word-coef`, `tm-sigma`, `tm-point`, `tm-top`,
    `tm-verdict`, `tm-derive` (to a `TmStated`), `tm-agree` (stated against derived),
    `tm-project` (a count to `TmPs` point and top), `tm-render` (the two lines). The
    verdict checks, in order: at least two sessions; at least 20 readings of every
    benchmark in every session; every fastest run at or above 100 ms; a word-free fit
    benchmark exists; every projection bounded; every top at or above its slowest. These
    spellings are §4's mutant needles and occur once each in the file:
    `(tm-ceil (tm-ms->ps (tm-fastest m b)) (tm-steps b))` in `tm-step-coef`;
    `(tm-word-coef m cs)` in `tm-derive`; `(tm-ms->ps (tm-slowest m b))` in `tm-verdict`;
    `((tm-held) false)` in `tm-is-fit`; `(case (=i (mulhu a b) 0)` in `tm-mul`;
    `(tm-runs-in (tm-sessions m) b)` in `tm-runs-of`; `(tm-show-up top)` in `tm-render`;
    `(<i (length (tm-sessions m)) 2)`, `(<i (tm-fastest m b) 100)` and
    `(<i (length rs) 20)` in `tm-verdict`. The header states settlement 1 and 2 and cites
    this SPEC and the decision.
  - `prog/e285-timing-probe.prog`, a raw entry at `(=> I64 I64)`, about 160 lines, after
    `prog/e258-seal-probe.prog`. It holds the fixtures X1 to X9 inline, a reading list
    built as the fastest, the slowest and 18 readings at their integer midpoint, and prints
    one line per row of §4's X table. From step 4 it also prints, for each registry row,
    `registry <key>`, `agree <key> yes|no`, `coef <key> ...`, `verdict <key> ...` and one
    `bench-count <key> <bench> <S> <W>` per benchmark.
  - `prog/gate-timing-model.chiral`, the judge, entry `gate-timing-model-main`, about 220
    lines at this step, on `prog/gate-seal.chiral`'s form: it compiles each probe blob
    with the promoted binary, runs it through `gj-run`, pins every row, and pins each
    mutant's red set.
  - `tools/test/timing-model.sh`, the front end, about 110 lines, with `seal.sh`'s `edit`,
    `scratch`, `mutant` and `m` (`:47-104`), building and judging nothing itself: the probe
    resolved over `lib/` and over each mutant's scratch `lib/`, MU1 to MU10 of §4.
  - `tools/test/run-tests.sh`: after the last `run_phase` line,
    `run_phase 82 "the per-machine timing model (E285)"   timing-model.sh`, and the phase
    list in the header comment, staged alone.
- **Build:** no promotion. The closure's blob byte-identical to step 0's. Phase 82 green
  with X1 to X9 and MU1 to MU10 at their pinned red sets; the registration witness
  (`tools/test/registration.sh`) green over the new script, its reach census recorded
  with `--record` if it moves; the full suite against step 0's baseline.
- **Size:** L. About 260 lines of library, 160 of probe, 220 of judge, 110 of front end, 1
  in `run-tests.sh`. Commit 1.

### Step 2: the runner and the benchmark roots (waits on `sys-face/SF4`)
- **Targets and change:**
  - `prog/timing-run.chiral`, a raw entry module, entry `timing-run-main`, imports from
    `.port` files and `runtime/proc` only (`records/author-calls.md:698`), about 130
    lines. Input lines on stdin: `rounds <n>`, `label <text>`, `date <yyyy-mm-dd>`, then
    `bench <name> <elf>` in order. It runs every benchmark once untimed (`warm <name>`),
    then `n` rounds, each round every benchmark once in the listed order, each run under
    `proc-spawn` with a written `Deadline` of 60 s, reading `time-mono` before the spawn
    and after `wait`. It prints one `run <round> <name> <ms>` line per run in execution
    order, `floor <name> below` for each benchmark whose fastest run reads under 100 ms,
    a child that does not exit 0 as `failed <round> <name> <status>` with exit 1, and
    last the `tm-session` form of the module's syntax, ready to append. The warm pass is
    the call `(tr-warm bs)`, §4's MU11 needle.
  - `tools/bench/timing/k1-1e8.prog`, `k1-2e8.prog`, `k2-1e7.prog`, `k2-2e7.prog`,
    `k3-1e7.prog`, `k3-2e7.prog`, `k4-1e8.prog`, `k4-2e8.prog`: the archived kernels
    (`.planning/wip-2026-11-07/scratch/n72/k*-*.prog`) carried over unchanged in body, each
    with a header naming E285, its kernel's template and its trip count; about 18 lines
    each.
  - `tools/bench/timing/calibrate.sh`, about 70 lines, headed
    `# not-a-phase: a machine-local timed run; its readings are committed into a model module and phase 82 judges them`
    (row 12, `enforcement-N72.md:313`). It resolves and compiles the eight roots with
    `bin/chirality-bin`, builds the runner through `judge_build`, and pipes the lines in;
    it times nothing itself.
  - Phase 82: N1 below; `tools/test/samples/e285/n1_a.prog` and `n1_b.prog`, entries that
    return 0; MU11, an edit of a scratch copy of `prog/timing-run.chiral`.
- **Build:** no promotion; the closure's blob byte-identical. Phase 82 green with N1 and
  MU11. The spawn path's cost, read once as N1's readings, goes in the commit message.
- **Size:** M. About 130 lines of runner, 145 of roots, 70 of front end, 40 of judge and
  front-end lines, two roots. Commit 2.

### Step 3: the count (waits on `E38`'s first build)
- **Precondition:** confirm against the built `E38` that a term's cost synthesizes against
  a `Sig`, that an application reads its callee's cost from the callee's seat when no
  recursion group is open, and that the seat on `t-pi` can be written with a zero cost. If
  the recursion-group top cannot be overridden by a seat, stop with nothing written and
  report the `revisit` on `E38`'s SPEC (§2, Refusals).
- **Targets and change:**
  - `lib/evidence/timing-count.chiral`, `(cat A)`, about 120 lines, importing the front
    end and `E38`'s synthesis. For a loaded `Sig`, a def name and a trip count: the def's
    body must be `(lam (...) (case (<i 0 i) (true BODY) (false R)))` with every `case` in
    `BODY` holding one arm and `BODY` ending in the one self-call (`enforcement-N72.md:259-268`);
    otherwise `outside the loop template: <def>`. The iteration cost is `E38`'s synthesis
    of the body with its false arm replaced by a variable of the result type; the exit
    cost the same with the true arm replaced. A variable costs nothing and a case takes
    the `join` of its arms (`enforcement-N30.md:197-200`), so `E38`'s own case rule
    supplies the guard and no rule is restated here. The self-call is priced through a
    zero cost written on the def's own seat in the probe's copy of the `Sig`. Words read
    the residual; a part whose peak differs from its residual is refused as
    `release present: enforcement-N72 row 7`. The total is
    `trips · iteration + exit` per unit through `tm-mul`. The template check is the
    needle `(tc-template-ok body)`, §4's MU12.
  - `prog/timing-count.chiral`, entry `timing-count-main`, about 40 lines: input
    `bench <name> <def> <trips> <role> <blob>`, output the `tm-bench` form of the module's
    syntax per benchmark and an `it <def> <s> <w> exit <s> <w>` line.
  - Phase 82: C1 to C5; `tools/test/samples/e285/c5_branch_body.prog`, a loop whose
    `BODY` cases on `(<i a 0)` with two arms; MU12.
- **Build:** no promotion; the closure's blob byte-identical. Phase 82 green with C1 to C5
  and MU12. Where C1 to C4's iteration counts differ from N72 §2's hand counts
  (`enforcement-N72.md:91-96`: 6, 5, 8, 10 steps; 0, 3, 3, 0 words), the commit names the
  `E38` rule that differs, N72's row 6 reading (`:307`), and C1 to C4 pin `E38`'s numbers.
- **Size:** M. About 160 lines, one root, about 40 lines of judge. Commit 3.

### Step 4: the first model module (waits on steps 2 and 3)
- **Machine-local, not a phase:** two sessions of `calibrate.sh`, 21 rounds each, on
  different days, one unpinned and one under `taskset -c 11`, as N72 §2 did; the
  audit's fresh run moved the minimum 33% across days where §2's two same-day sessions
  moved it 17% (`enforcement-N72.md:139-141`, `:401-426`). The host line from
  `/proc/cpuinfo` and the clocksource; the compiler hash, the sha256 of the
  `bin/chirality-bin` that compiled the eight ELFs.
- **Targets and change:**
  - `lib/evidence/timing-model-ccbox.chiral`, `(module evidence/timing-model-ccbox (cat B)
    (alt upper))`, importing `evidence/timing`: one def `ccbox` of type `TmModel` holding
    the eight `tm-bench` forms from step 3's probe (k1 and k2 `tm-fit`, k3 and k4
    `tm-held`, row 10), the two sessions from the runner, and the `TmStated` the probe
    prints for it. A header: B because its correctness rests on measurement, the
    settlements, and how to append a session. About 360 lines, 336 of them runs.
  - `lib/evidence/timing-models.chiral`, `(cat B)`, about 15 lines:
    `(def timing-models (List (Pair Str TmModel)) (cons (pair "evidence/timing-model-ccbox" ccbox) nil))`.
    Adding a machine is one module and one row here, as a backend adds one manifest row.
  - Phase 82: R1, R2, C6; the front end lists `lib/evidence/timing-model-*.chiral` as
    `model <key>` lines and runs the count probe over the eight roots; MU15 and MU16.
    MU2, MU4 and MU6 are run against R1 and its membership in their red sets is pinned
    from the committed readings.
- **Build:** no promotion; the closure's blob byte-identical. Phase 82 green. The verdict
  the module states is whatever the readings give; a refused module is committed as
  refused (§1, settlement 1's consequence).
- **Size:** M. About 375 lines of data, about 40 of judge and front end. Commit 4.

### Step 5: the clause and the renderer (the promotion)
- **Targets and change:**
  - `lib/typing/kernel.chiral:65-66`: `mk-profile` gains `(timing (Maybe Str))` after
    `memory`; `:265` gains a binder. 2 lines.
  - `lib/typing/totality-check.chiral:134`, `lib/lowering/compile-front.chiral:431`: one
    binder each. 2 lines.
  - `lib/surface/parse.chiral`: `mf-known-clause` (`:941-944`) reads
    `(lam (h) (or (str-eq h "ports") (or (str-eq h "target") (or (str-eq h "memory") (or (str-eq h "total") (str-eq h "timing")))))))`;
    `mf-timing-of`, after `mf-memory-of` (`:1025-1041`), answering `(mf-ok none)` when the
    clause is absent, `(mf-ok (some k))` for exactly one symbol, else
    `(mf-bad (mf-timing-shape))`; `MfErr` gains `(mf-timing-shape)` after
    `mf-memory-unknown` (`:834`) and `mf-msg` its text, `profile timing clause is (timing module-key)`;
    `handle-profile-body` (`:1047-1073`) cases `mf-timing-of` after `mf-memory-of` and
    passes the key to `mk-profile`. About 22 lines. The needles of MU13 and MU14 are
    `(str-eq h "timing")` and the `(mf-ok (some k))` arm of `mf-timing-of`.
  - `tools/test/profile-target.sh`: M3's needle (`:269-270`) set to the new body, its
    replacement and red set unchanged; the grammar comment at `:6` gains `[(timing k)]`.
    3 lines.
  - `prog/timing-render.chiral`, entry `timing-render-main`, about 90 lines: stdin's first
    line `<profile> <def>`, the rest a blob. It loads the blob through the front end,
    finds the profile, reads its timing key, looks the key up in `timing-models`, and reads
    the def's cost as `E38` synthesizes it for a global reference
    (`enforcement-N30.md:249-250`). It prints, in this order of precedence:
    `time: no timing model in profile <p>`; `unknown timing model <key>` with exit 1;
    `time unbounded: count unbounded`, decided before the model's figures are read, so P4
    holds whatever verdict this host's module states;
    `time unbounded: model <key> disagrees with its readings` when `tm-agree` fails;
    `time unbounded: model <key> refused (<reasons>)`; else `tm-render`'s first line. Beneath it always
    `count <S|unbounded> steps <W|unbounded> words`, then the model's host and date line.
  - Phase 82: K1, K2, P1 to P5; five roots under `tools/test/samples/e285/`; MU13, MU14.
- **Byte census:** `E261`'s form (`docs/elements/specs/E261-port-gate-SPEC.md:120`): every
  root under `lib/` and `prog/` holding `^(def compile-main`, less symlinks, its blob cut
  once from the base commit, compiled serially under the promoted binary and under the
  candidate; every root agrees, refusals included. The record goes in the scratchpad, its
  counts in the commit message.
- **Build:** `C1 == C2` expected, since emission is untouched. Phases 4 and 82 green, the
  full suite against step 0's baseline. Promotion.
- **Size:** M. About 28 lines of compiler source in four files, 3 in `profile-target.sh`,
  about 90 of renderer, about 60 of judge and front end, five roots. Commit 5.

### Step 6: the tree reads the change
- **Target:** `docs/elements/ledger.md:538` to `built` with Phase 82 named;
  `docs/definitions/status-ledger.md`, `E285`'s rung; the roster row `enforcement/N72`
  in `docs/arcs/enforcement-arc.md:1656`; [[banks/profile]], a timing shard naming the
  clause, the registry and the renderer.
- **Size:** S, docs only. Commit 6.

**Totals:** seven steps, six commits, one promotion at step 5. Against design §6's 8
files and 600 lines (`enforcement-N72.md:341-346`): the library, runner, renderer and
clause land near the estimate (about 690 lines); the gate is larger by the probe, the
count step and sixteen mutants, and the model module by its 336 runs.

## 4. Conformance gate

- **Baseline:** step 0's `gate-check` baseline; Phase 82, every file named in §3 and
  `tools/test/samples/e285/` absent; a profile carrying `(timing k)` refused today with
  `unknown profile clause timing`.
- **Expected:** Phase 82 green on one line, every row `ok`, every mutant at its pinned red
  set; Phase 4 green with M3 at its moved needle; every other phase as the baseline.
- **Named phase:** 82, `run_phase 82 "the per-machine timing model (E285)"   timing-model.sh`.
- **Form:** each verdict is a row of `prog/gate-timing-model.chiral`, built by
  `judge_build` and run as `timing-model.sh`'s last command, its inputs on stdin as lines:
  `cc`, `tmp`, `probe <label> <blob>` per probe and lib, `fx <name> <blob>` per root,
  `model <key>` per module file. A probe row compiles the probe's blob with the promoted
  binary, runs it through `gj-run` and reads its lines; a check row compiles a root with
  `cc` and reads the exit and stderr. Every deadline is the judge's
  (`records/author-calls.md:546`, `:547`). Fixture readings are fastest, slowest and 18 at
  the midpoint, per benchmark per session.

**The library rows (step 1).** Benchmarks f1 `fit (10^9, 0)`, f2 `fit (10^8, 10^8)`, h1
`held (5·10^8, 5·10^7)`; readings in ms, fastest/slowest.

| row | fixture | expected |
|---|---|---|
| X1 | `fx-tight`: two sessions, f1 200/400, f2 300/450, h1 230/460 | `coef fx-tight 200 2800 2000`; `verdict fx-tight admitted`. f1's top equals its slowest exactly |
| X2 | `fx-between`: X1, h1 230/500 in both sessions | `coef` as X1; `verdict fx-between refused under h1`: its top, 480 ms, sits between its fastest and slowest |
| X3 | `fx-pooled`: X1, h1 230/500 in session 2 alone | `verdict fx-pooled refused under h1` |
| X4 | X1's coefficients over `(tm-fin 2^62 0)` | `project unbounded` |
| X5 | X1's coefficients over `(tm-top)` | `project unbounded` |
| X6 | `tm-render` of X1 over `(tm-fin 5·10^8 5·10^7)`, host `fixture host`, date `2026-11-08` | `time <= 0.480 s, band 0.240 to 0.480 s, model fx-tight (fixture host, calibrated 2026-11-08)` then `count 500000000 steps 50000000 words` |
| X7 | `fx-one`: X1, session 1 alone | `verdict fx-one refused few-sessions` |
| X8 | `fx-floor`: X1, h1 90/180 | `verdict fx-floor refused under-floor h1` |
| X9 | `fx-19`: X1, session 2 holding 19 readings of f2 | `verdict fx-19 refused few-runs f2 2` |

**The runner row (step 2).** N1: the runner over `n1_a` and `n1_b`, `rounds 3`: the run
lines read `warm n1-a`, `warm n1-b`, then rounds 1 to 3 each `n1-a` before `n1-b`, each
`<ms>` a non-negative integer, then `floor n1-a below` and `floor n1-b below`, then one
`tm-session` form holding six runs; exit 0.

**The count rows (step 3).** C1 to C4: the count probe over k1 to k4 at their smaller trip
counts prints the `it` line and the `tm-bench` form, pinned at step 3 (§3 step 3). C5:
`c5_branch_body` refused, `outside the loop template: k5`.

**The model rows (step 4).** R1: for every registry row, `agree <key> yes`, its verdict
and coefficients as stated. R2: the `model <key>` set equals the `registry <key>` set. C6:
every `bench-count` line equals the count probe's total for that root.

**The clause and renderer rows (step 5).**

| row | input | expected |
|---|---|---|
| K1 | `cc` over `p1_ccbox.prog`, a profile carrying `(timing evidence/timing-model-ccbox)` | check OK |
| K2 | `cc` over `p5_malformed.prog`, `(timing)` | exit 1, `profile timing clause is (timing module-key)` |
| P1 | the renderer over `p1_ccbox.prog`, def `f` of constant cost | the line the committed verdict gives, pinned at step 5, then the count line |
| P2 | `p2_unknown.prog`, `(timing evidence/timing-model-nowhere)` | `unknown timing model evidence/timing-model-nowhere`, exit 1 |
| P3 | `p3_none.prog`, no timing clause | `time: no timing model in profile P`, then the count line |
| P4 | `p4_top.prog`, a self-recursive `f` | `time unbounded: count unbounded`, then `count unbounded steps ...` |
| P5 | the renderer over `p5_malformed.prog` | the load refusal, `profile timing clause is (timing module-key)` |

**The mutants**, each run: a probe, runner or renderer built over a scratch `lib/` (or a
scratch copy of its `prog/` root) with one edit, its needle matched exactly once and the
file changed, else the base source handed in and read red. Each mutant's whole red set is
pinned; an empty red set fails, and a set that misses its pin prints each red row's
observation.

| mutant | edit | red set | what it shows |
|---|---|---|---|
| MU1 `step-low` | `timing.chiral`: `tm-step-coef`'s ceiling minus 1 | X1, X2, X3, X6, X7, X8, X9; R1; P1 | a coefficient one picosecond low projects f1 under its slowest run, and a module stating the true figure disagrees |
| MU2 `fastest-gated` | `tm-verdict`: `(tm-ms->ps (tm-slowest m b))` to `(tm-ms->ps (tm-fastest m b))` | X2, X3; R1 and P1 as step 4 and 5 pin | a top between the fastest and the slowest run is refused (row 4) |
| MU3 `word-zero` | `tm-derive`: `(tm-word-coef m cs)` to `0` | X1, X2, X3, X6, X7, X8, X9; R1; P1 | the allocating fit benchmark, the k2 of the fixtures, is refused under one coefficient |
| MU4 `held-out-fit` | `tm-is-fit`: `((tm-held) false)` to `((tm-held) true)` | X2, X3; R1 as step 4 pins | a held-out benchmark moved into the fit admits what validation refuses (row 10) |
| MU5 `overflow-finite` | `tm-mul`: `(case (=i (mulhu a b) 0)` to `(case true` | X4 | an overflowing product reads unbounded, never its low half |
| MU6 `first-session` | `tm-runs-of`: the sessions list to its first session alone | X3; R1 as step 4 pins | the slowest run is pooled over every session (row 11) |
| MU7 `point-shown` | `tm-render`: `(tm-show-up top)` to `(tm-show-up point)` | X6; P1 if the committed model is admitted | the shown figure is the gated top (settlement 1 (d)) |
| MU8 `sessions-off` | `(<i (length (tm-sessions m)) 2)` to `false` | X7 | a one-session model is refused |
| MU9 `floor-off` | `(<i (tm-fastest m b) 100)` to `false` | X8 | the clock's floor holds (settlement 2) |
| MU10 `runs-off` | `(<i (length rs) 20)` to `false` | X9 | at least 20 readings per session (row 10, FD-93) |
| MU11 `warm-off` | `prog/timing-run.chiral`: `(tr-warm bs)` to `unit` | N1 | the warm pass runs before round 1 |
| MU12 `template-off` | `timing-count.chiral`: `(tc-template-ok body)` to `true` | C5 | a branching body is refused, since its count is a bound |
| MU13 `clause-unknown` | `parse.chiral`: `(str-eq h "timing")` to `false` | P1, P2, P4, P5 | the renderer's front end knows the clause |
| MU14 `clause-unstored` | `parse.chiral`: `mf-timing-of`'s `(mf-ok (some k))` to `(mf-ok none)` | P1, P2, P4 | the key reaches the `Profile` |
| MU15 `registry-drop` | `timing-models.chiral`: the `ccbox` row removed | R2, P1, P4 | every model file is registered and judged |
| MU16 `count-edited` | `timing-model-ccbox.chiral`: k2 at `10^7`'s word count plus 1 | C6; R1 as step 4 pins | the module's counts are `E38`'s, re-derived every run |

C1 to C4, X5, K1 and K2 are controls with no mutant aimed at them; X5 and N1's sequence
are green under every mutant but MU11, and K1 and K2 under all, since no mutant compiler
is built. A row red outside its pin is a defect in the edit or the row, and the judge
prints it.

- **Done when:** Phase 82 reads green with every row of steps 1 to 5 `ok` and MU1 to MU16
  at their pinned red sets, the committed model module's stated figures and verdict equal
  the judge's derivation over at least two sessions, and step 5's byte census finds every
  `lib/` and `prog/` root unchanged.

## 5. Residue and links

- **Deliberately unbuilt:**
  - K1's obligation on `E38`'s first build, a zero seat that prices the self-call when no
    recursion group is open: `E38`'s SPEC, re-run after `enforcement/N30` unblocks;
    refused there, a `revisit` on `E38` with this SPEC as the trigger;
  - `time-mono`'s routing row and a `Clock` acquisition: `sys-face/SF4`, and the profile
    handing caps to `main`: `enforcement/N29`;
  - N72 §2's row at `enforcement-N72.md:67` reads `time-mono` `built`; it is declared
    and unlowered. A `revisit` of the design, this SPEC's §2 clock row the trigger,
    corrects the rung; the call is unchanged;
  - the step unit's overlap (N72 row 6) and the word once release lands (row 7): `E38`;
  - a model for a second machine (shredtower): one module and one registry row under this
    element, no roster row owed;
  - a model calibrated under an older compiler: the module names its hash and the renderer
    prints it; no row reddens on a promotion, which would redden every promotion. C6
    reddens when `E38`'s counts move;
  - budgets in seconds: `records/author-calls.md:55`; Shape B's columns and the counted
    layer: row 13, `E282`; row 15's machine check: a named limit;
  - the owed research of §2's prior art: a `research` run and an `FD` row.
- **Follow-on:** `E38` (steps 3 to 5 wait on it), `E282` (a counted layer under Shape A),
  `E266` and X5 keep the minimum for comparisons (decision §6).
- **Related:** [[arcs/parts/enforcement-N72]], [[arcs/enforcement-arc]] `N30`, `N56`,
  `N29`; [[arcs/sys-face-arc]] `SF4`; [[decisions/decision-timing-gate-run]];
  [[banks/profile]]; [[records/findings]] FD-82, FD-93; `records/author-calls.md:546`,
  `:698`, `:758`, `:759`, `:768`, `:770`; [[working-discipline]].

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E285 --audit spec`) and the working tree.
The base `66dfeab1` that §2 names is in the reflog. Of the files this SPEC edits, only
`tools/test/run-tests.sh` carries another lane's hunk, as §2 says.

**Verdict: PASS.** Two FLAGs, neither blocking.

- **Citation truth.** Every `file:line` was opened: `kernel.chiral:65-66`, `:265`;
  `totality-check.chiral:134`; `compile-front.chiral:431`; `parse.chiral:817-836`, `:834`,
  `:842-865`, `:941-944`, `:972-990`, `:1025-1041`, `:1036`, `:1047-1073`, `:1071`, and
  no other `mk-profile` site in `lib/`, `prog/` or `tools/`; `target-linux.manifest:1-18`;
  `clock.port:32`; `crossing-wraps.chiral`, no time row; `sys.chiral:465-475`,
  `:1377-1393`; `e42_supervisor_accept.prog:24-28`; `proc.chiral:193-231`;
  `prelude.chiral:73-74`; `seal.sh:47-104`; `judge.sh:1-40`; `run-tests.sh:416`;
  `working-discipline.md:15-50`; `E261`'s `:120`; `E38`'s `:13-15`; N30 `:197-202`,
  `:246-248`, `:249-250`; N72 `:67`, `:91-96`, `:127-130`, `:135-141`, `:259-268`,
  `:281-283`, `:292`, `:296-298`, `:305`, `:307`, `:311-313`, `:341-346`, `:396`,
  `:401-426`; the decision's `:92`, `:101`, `:115`, `:117`, `:156-164`, `:178-190`,
  `:206-213`; `author-calls.md:55`, `:546`, `:547`, `:698`, `:758`, `:759`, `:768`, `:770`;
  `findings.md:3356`, `:3360`, `:3583`; `PRINCIPLES.md:67-68`, `:88-90`;
  `decision-program-kinds.md:79`; `sys-face-arc.md:80`, `:181`; `ledger.md:538`;
  `enforcement-arc.md:1656`. Settlement 1 (c) recomputed over `raw21.txt` and
  `raw21p.txt` with N72's hand counts: one, none and one held-out benchmark under, pooled
  k3 at `2·10^7` 0.686 of 981 ms, as stated. FIXes: the phase row read 80 and its claim
  list was stale; Phase 82 is unclaimed in `docs/elements/specs/` and `run-tests.sh`
  (62 to 79 claimed, 80 `E84`, 81 `E07`), and `calibrate.sh`'s header and step 5's
  Build line said phase 80; the compiler closure resolves 64 modules and the root, not
  72, a figure `E262`'s SPEC took at `4171db0c`; M3 is `profile-target.sh:265-271` and
  its needle `:269-270`.
- **Code-forces honesty.** Every target in §2 was opened. The clock row is the SPEC's own
  finding: N72 `:67` calls `time-mono` built, nothing lowers it (`sys-face-arc.md:80`) and
  no `Clock` can be acquired. §5 routed the correction to a `doc-audit`; it is new
  information against an audited design, so it now names a `revisit` of the design with
  §2's clock row as the trigger. Neither settlement contradicts the design or the
  decision: the gate still holds each projection at or above the slowest run pooled over
  sessions, the band is the decision's check 5 construction, and elapsed `CLOCK_MONOTONIC`
  is the decision's §6 reading of N72 `:292`. CI17 (`author-calls.md:770`) asks for an
  error band with the count beneath, as the renderer prints.
- **Plan sizing.** Seven steps, six commits. Step 1 reads fixtures, no clock and no `E38`,
  and lands alone. Steps 2 and 4 wait on the clock, steps 3 to 5 on `E38`. Only step 5
  edits closure files, under the build rule with `C1 == C2` and the byte census. FIX: the
  waits table named `SF4` for a `Clock` acquisition it does not carry; it now names the
  acquisition as unowned, N29 and `env-open`'s interim form as the routes, and that `SF4`'s
  state reads `built` while nothing lowers. FIX: steps 1 to 4 compared the closure's blob
  to step 0's, which other lanes' closure edits and the months before `E38` would break;
  step 0 now runs again at each step's start and each step compares against its own run.
- **Gate soundness.** X1 to X9 recomputed: X1 `200 2800 2000` with tops 400, 600 and 480,
  X2 and X3 480 under 500, X6 0.240 to 0.480. Each mutant's red set was derived by hand.
  FIXes: MU1's X7 to X9 hold only when a refusal lists every failing check, now stated in
  settlement 1's verdict row; MU1's X6 holds only when `P` is shown rounded down (239.55 ms
  against 240), now stated beside `T` rounded up; P4 printed the refused line whenever the
  committed model is refused, which the archived readings predict, and MU1 to MU6 would
  then redden it outside their pins, so the renderer decides an unbounded count before it
  reads the model; MU15 removes the only registry row, so R1 holds vacuously and P4
  reddens: `R2, P1, P4`; MU16's one extra word moves no ceiling over a k2 count near
  `3·10^7`, so R1 joins MU2's form, `C6; R1 as step 4 pins`. The judge is native on
  `gate-seal.chiral`'s form and the shell front end judges nothing, per `:546`.
- **Residue.** Every `E#` named is minted: `E38`, `E82`, `E241`, `E258`, `E261`, `E266`,
  `E282`.
- **Prior art.** §2 states FD-82 and FD-93, the queries run with no match, and three
  questions as owed research. Neither settlement leans on them.

FLAG, tier, not blocking: settlement 1 (c) cites the archived readings and step 2 the
kernels under `.planning/wip-2026-11-07/scratch/n72/`, archived in `records/probes/session-294b32ac.tar.xz` (⚑ 2026-11-08, the tier flag closed). Step 2 carries the
kernels into `tools/bench/timing/`; the readings have no tracked home. Clerical for the
session: give them one under `records/` and repoint.

FLAG, not blocking: a `Clock` for the raw runner has no roster owner. Step 2 cannot start
until one exists. Clerical for the session: amend `SF4`'s wanted line or seat it under
`enforcement/N29`, then repoint the waits table.

Not verified: the library and runner needles occur once each, since those files do not
exist yet; MU5's low half, 0 for `2^62 · 200`, assumes the fixture's coefficient.
