# Dispatch queue

Serial. One agent at a time, per `docs/decisions/decision-dispatch-cadence.md` and
`.planning/protocol/dispatch.md`. The next run goes out after the previous one has
returned, been verified and been committed.

Opened 2026-09-28 from the author's priority order for what makes an outside
reader look at this tree, most important first: self-verification, error
handling, crypto, text tools, file types. `.planning/archive/handoffs/CRYPTO-DISPATCH-QUEUE.md`
stays the history of the crypto runs, and its live runs are pulled in here so
there is one queue.

## How the author calls move

Author calls are the bottleneck: `ledger-lint` check AK counts 41 `unreviewed`
rows in `records/author-calls.md` on 2026-09-28. They go to the author as one
batch after the dispatch work in flight has finished. The author ruled that on 2026-09-28 because interleaving gets messy.

Each call in a batch opens with a plain summary: what the thing is in one line,
why it matters, the options in ordinary words, and a recommendation. Row ids and
line citations follow as reference. The author holds this project by intuition
and the tree is documented densely so a session can keep up, so the summary is
where a session bridges the two. A call answered in session is written to its
row the same turn.

**Refined 2026-10-01, one call at a time.** The author asked *"Gimme decisions 1
by 1 for a bit"* and then sorted two calls out of the ballot: of one, *"This is a
research question not a decision"*, and of the next, *"Web research necessary
too"*, then *"Web research for the other one. Also do it so the decision can be
made before we move on to the one you just tried to move to"*. So a call is put
to the author only when its answer is the author's. A call the tree's
principles or measurements settle goes to reconcile. A call that turns on the
outside world gets its `research` run first, and the call is put with the
finding behind it before the next call is raised.

## Resume here, 2026-10-03

A session ran wave 1 of the phase-1 baseline (§The order, below) and took the
author's calls one at a time. Everything below is committed; a new session
starts here, then `.planning/protocol/dispatch.md`, then the arc files.

**Cadence, the author's:** one design run and one call-update or reconcile run
may be live at once (§The order). Calls go to the author one at a time, each
opening with a plain summary, and a ruling is written to its row the same turn.
A prompt that hands an agent an author quote names the quote's subject.

**Designed this stretch (pre-mint, wave 1):** `enforcement/N46` (`76aee00`,
the raw-layer rule), `N47` (`d61ee39`, the prelude primitives to
`lib/ports/prim.port`, binary byte-identical), `N35` (`b00c163`), `N48`
(`402e982`), `N49` (`2b9fd0d`); `checker-core/CK28` (`976a8af`), `CK27`
(`1eafe72`); `tool-authority/TA14` (`47278fe`); `surface-syntax/SY6`
(`81269c5`).

**Ruled by the author this stretch**, each in its register row or decision:
[[decisions/decision-program-kinds]] (five kinds; the raw layer `.port` and
`.chiral`; a port keeps the types its crossings use; the four data forms
move out), [[decisions/decision-census-gates]], gates and mutants (an
unmutated gate is gated-unproven; applied at `70a780b`), `:541` written casts,
not-equal spelled `!=`, the mint classes (a capability is coded and compiled;
installing a change runs an instance ceremony that creates and homes keys),
`:98` D (the byte instructions check and trap), kernel rules as data (yes).

**Dissolved by reconcile and checked:** `:540`
([[decisions/decision-tal-word-top]]), `:84`
([[decisions/decision-preserve-check-line]]), `:113`
([[decisions/decision-fixpoint-phase]]), `:86`
([[decisions/decision-created-def-origin]]).

**Open with the author, next in order:**
1. Who may write an `equivalent` mutant entry (`N49` Q10). Recommended: a
   session writes it with its argument; the run counts session-written entries
   apart until an audit run or the author reviews each.
2. Hex and binary literals (`SY6` Q6). Recommended: decimal only now.
3. Then the register's other enforcement calls (`:545` to `:548`, `:552`,
   `:553`, `:556` to `:558`, `:564`), and `:119` to reconcile.

**Owed, in order:**
1. An enforcement `revisit` homing two items: the `:98` D ruling (the trap in
   `i-bget`/`i-bput`, cost measured first) and PRB-112 (a module names
   another's defs without importing it). Plus a `checker-core` row for the
   kernel rules as data, after `N48`.
2. Revisits of settled parts against the rulings: `enforcement-N15` (`:540`,
   `:541`), `tool-authority-TA14` (the ceremony ruling), `checker-core-CK27`
   (`!=`), `enforcement-N11` (Q6 ruled), `checker-core/CK26` against `N49`,
   and the three texts spelling `ft-created` as a fifth arm
   (`enforcement-arc.md:1154`, `decision-def-partition` §1, the `E184` SPEC).
3. The rest of wave 1's designs: the reader rows `SY5`, `SY7` to `SY12`;
   `diagnostics/L6` to `L8`; `memory-discipline/M10`; `syscall-custody/SC6`;
   `independent-judgment/J9`; `concurrency/CC1`; `enforcement/N42`.
4. Then wave 2: `pipeline-audit` DESIGN on each designed row, then the mint.

## Running

The author gave a green light on 2026-09-29, *"dispatch next stages for all, green light"*, after three concurrent runs the same day. Two run at once: one writer over the tools and one read-only review. Writers over docs and arcs wait, because a tool fix checks the docs they would be writing.

| # | run | serves | writes |
|---|---|---|---|
| none | the queue resumes at `LE25` (name lookup through maps), design stage. FD-57 leaves its design one question: whether per-pass `Map Str` is later replaced by id-keyed maps, which would make it an improper split | | |
| KR1-KR4 | **done 2026-09-30, FD-58 to FD-61.** A second session ran the crypto research pre-wave beside this queue, by the author's request, 2026-09-29:** *"id like if you could work parallel to the other active agent working on optimizations and enforcement"*. One agent live in that session at a time. It writes `.planning/sources/` pins and one `FD` row per run, leaves the suite to this queue, and leaves `records/findings.md` uncommitted while the author's FD-52 to FD-54 are. The list is in `docs/arcs/crypto-primitives-arc.md` §Resume state | crypto | `.planning/sources/`, `records/findings.md` |
| KT1 | `revisit` `docs/arcs/crypto-primitives-arc.md` against the author's direction of 2026-09-30, verbatim: *"Can we pursue real tests focusing on the keccak spine? lets sort out a process where you create proper tests (like creating mini versions of the idea true to the math, in stages)"*, and on the scoping: *"carefully scope it out without killing the sandbox"*. The proposal put to the author the same day, which the run tests against the tree: a ladder of mini versions, each rung reproducing a published number before its instrument is pointed at an own configuration. Rung 0, each step alone (χ over one 5-bit row, θ, ρ, π, ι), exhaustive. Rung 1, Keccak-f[25] over all 2^25 states: bijectivity, cycle structure, degree growth (`KECCAKREF` §4.3, `:1778`). Rung 2, f[50] and f[100]: the round law, diffusion rounds (`KECCAKREF:1751-1755`), ι breaking z-symmetry. Rung 3, b = 200 to 1600 against XKCP intermediate values per step. Rung 4, the trail-search tool calibrated on published bounds (`KECCAKTRAILS:988-993`, `XOODOODESIGN`). Rung 5, own configurations at toy size, starting at `planes = 1`. At every rung two representations agree and each check names the mutant it convicts. Same session, one agent, no suite | crypto | the arc file and one `records/crypto-primitives.md` row |

## Next, in order

**Anything that runs the suite runs alone**, from 2026-09-29: three suite runs failed on Error 24 whenever a second agent was live. Only read-only work may overlap a run that does not touch the suite.

The author asked on 2026-09-29 for the language fixes to go one by one through the full pipeline, vertically, *"until precomputing"*, which the author holds for discussion. Order by measured cost from the profile: erase once and `lower-defs` cons-then-reverse; name lookup through a map; constructor tags once; `str-split` by index and a linear byte builder; word-wide byte compare and copy (checked rewrite); constants once, region reset, inlining (waits on the author's `emitted-speed-arc.md` edits), register-resident values.

| # | run | serves | waits on |
|---|---|---|---|
| next | DT-06 with DT-02, then DT-03, DT-06 with DT-02, DT-05, DT-11, DT-09 with DT-08, DT-10 with DT-13, DT-12, one at a time, from `.planning/DOC-TOOLSET-REVIEW-2026-09.md`. DT-07 waits on the author | tooling | `tools/ledger-lint/ledger-lint.py` |

## Earlier running rows

| # | run | serves | writes |
|---|---|---|---|
| D1 | **done**, see Done. The documentation toolset reviewed for capability, correctness and ergonomics, report only, changes dispatched after the author reads it. Third live agent, by the author's one-off exception, 2026-09-29: *"i honestly wouldnt mind if you also dispatched a few documentation toolset improvements in another agent (must orient and research and report before we dispatch again for changes)"* | tooling | `.planning/DOC-TOOLSET-REVIEW-2026-09.md` |
| O1 | optimization gaps, **stopped 2026-09-29 by an API safeguard (`reasoning_extraction`) right after the orchestrator asked it to narrate as it worked**; it wrote nothing. A re-run would log dated results into its artifact in place of narration, and waits on the author. The brief: the highest-value day-sized items in the test and compile process, specified and missed. **Run alongside V1 by the author's one-off exception, 2026-09-29:** *"You can dispatch this one alongside current the usage is a bit better and i want to test how heavy 2 will be on my limits"*. The serial rule stands otherwise | speed | `.planning/OPTIMIZATION-GAPS-2026-09.md` |

## Waves

The author ruled on 2026-09-29 that work moves in horizontal waves by stage:
*"first wave is research and premint with a major focus on fully outlining
everything when one element reveals another is needed and not captured. then we
can work on mint wave and etc"*. A wave is a stage swept across every row. Agents
stay serial, one live at a time.

| wave | stage | exits when |
|---|---|---|
| 1 | research, then `element-design` on every row with no design | no design names a need the roster does not hold |
| 1b | reconcile, `.planning/protocol/reconcile.md`: every call wave 1 raised and every register row naming the arc's rows, one per run, each `DISSOLVED` verdict followed by its adversarial check | every call reads `dissolved`, or `unreviewed` with a plain summary |
| 2 | mint: `pipeline-audit` DESIGN on every design | every design PASS or BLOCKED on a carried call |
| 3 | `design-to-spec` on every minted element | every minted element holds a SPEC |
| 4 | `pipeline-audit` SPEC | every SPEC PASS or BLOCKED |
| 5 | implement, one element at a time under the BUILD RULE | the suite is green on each |

Every design prompt asks for a "needed and unrostered" table in its residue and
forbids editing the roster. The discoveries are batched into one arc `revisit`,
and each new row takes its own design inside wave 1.

**Scope of the current wave run: the enforcement arc**, with the speed rows as
checked rewrites. Rows already minted before this wave (`N2` `E185`, `N6` `E16`,
`N7` `E17`, `N8` `E18`, `N9` `E70`, `N1` `E184`, `N20` `E198`) enter at wave 3.
`N14` and `N18` are designed and enter at wave 2.

### Wave 1, enforcement

The author's 2026-09-29 direction the enforcement wave serves: *"we need to be honest
by actually building everything to support goals, and we need to optimize pretty
bad"*, with speed rows added to the enforcement arc as checked rewrites.

| # | run | waits on |
|---|---|---|
| E3 | `element-design` on each unminted, undesigned row, one run each: `N23` (designed), `N24` (designed), `N10` (designed), `N11` (designed), `N12` (designed), `N13` (designed), `N15` (a run was stopped by the harness 2026-09-29 and left a partial file uncommitted; re-run after reconcile), `N16`, `N17`, `N19`, `N21`, `N22` | E2 |
| E4 | **Done 2026-10-01, `c150aa6`, EN-40: RESCOPE, rows `N39` to `N45`, `N35` widened, 64 items disposed one per line in the arc's resume entry. Next: `element-design` on `N42`.** `revisit` folding every "needed and unrostered" discovery into its roster. Standing from E2: an interprocedural constant fact for `X10` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:80-81`, emitted-speed condition 3 has no arc), a lift form for a quantity-0 value (waits on `records/author-calls.md:117`) ⚑ *2026-10-01: ruled (a) at `records/author-calls.md:118` after FD-64. A quantity-0 value is never lifted; where a compile-time marker lives is G3 in `.planning/GRADE-ARCHITECTURE.md`.*, and a region profiler (`records/findings.md:1527`). From `N23`: `eval-prim` covering fold's ops and `dead`'s path, answering `r-err` for an unknown op, and a literal table in `tal-eval` (`lib/lowering/tal/eval.chiral:86-95`, `:131`), owed a row in this arc, and a condition holding the compiler's own time and memory (`goal-open` amendment of emitted-speed, the author's). From `N24`: fold's static case dispatch, its third rule (`lib/lowering/upper/optimize.chiral:57`, `:124-136`), has no rule-level check. From the coverage map, U1-U10 in `docs/definitions/verification-coverage.md` §needed (phases 29 and 30 never test the candidate; check P reads `[ok]` on a subject that appears in no file; nothing triggers L2 or L3; `prose-lint --regress` as a gate; totality by default; the effect rule per compile; the tal-evaluator cross-check; `ddc-fold` over verdicts with formulation in `Prov`; the alignment register; adequacy per pair of cores). From call 1's ruling: the in-compile half of `N23` and `N13`, on the map and queued, with its three preconditions (PRB-70's reach over `eval.chiral` and `interp.chiral`, a compile budget, type-drawn inputs as evidence) and `interp.chiral:68` made total. From `N10`: one gate port per script under its port rule; the build steps made native; the `prose-lint` switch that never happened (`tools/prose-lint/prose-lint.sh:86-113`, text-tools P1); `mkdir` and `unlink` crossings (zero-python); `run-filter` ignoring its input (`lib/runtime/proc.chiral:133-148`, tool-authority). From `N11`: the suite tally reads the five `N ok, M FAIL` phases or refuses a log with no tally (`tools/test/run-tests.sh:134-138`), 50 rows run uncounted; `mutant.sh`'s matrix under a phase (PRB-55); falsifiers for `profile-target.sh`'s 11 uncovered rows (PRB-56) and `linear-mint.sh`'s 22; the three held-out gates' mutants reach a run; E168's `Gate` carries one `MutRun` per gate (`lib/evidence/test-floor.chiral:641`). From `N12`: one compiler function returning the shipped pre-erase program, so no census measures a stale copy (`prog/optimizer-census.prog:153-163` against `lib/lowering/compile-back.chiral:252-274`, lowering-and-emit, inside the closure); each TFn's own signature checked equal to its source signature (`lib/lowering/tal/check.chiral:293-298`). From `N13`: `interp.chiral` gains globals, prims, strings, constructors by name and a case default (`lib/evidence/interp.chiral:17-20`, `:31-38`), and returns a closed result with fuel where it now returns `(v-lit -1)` (`:52`, `:58`, `:105`), lowering-and-emit beside `LE19`; the checked `Sig` returned beside the lowered program (`lib/lowering/compile-front.chiral:369-373`), extending `N12`'s item. Then every row E3 surfaces, and a design for each new row. Repeats until a pass adds nothing | E3 |
| V0 | call 2 is paused: its register row reads `dissolved` by derivation (`ad95e20`), and the author has since said *"yes the tests count as the compiler checking itself"*, with self-verification proper coming from distinct judgment cores and their alignment, *"including where everything should agree and where not everything should"*. The row is left as it stands until the map lands and the author rules | V1 |
| E5 | reconcile, one call per run, in this order, as the author asked on 2026-09-29 (*"serially research and present updated summaries ... reseach against principles properly to filter for correct approaches"*). Each `DISSOLVED` is followed by its check run, and a call that needs a source gets a research run first. Order: 1 where the value check runs (`:116`); 2 whether a gate-side `ck-prog` discharges `N8` and goal condition 3; 3 census gates pin invariants or whole counts (`E201`, `N12`); 4 `N10`'s three; 5 `N11`'s three; 6 T1 over every definition or a counted reach; 7 lifting a quantity-0 value (`:117`, ⚑ ruled 2026-10-01 at `:118`, leaves the order); 8 a goal condition for the compiler's own time and memory; 9 the preserve-check tier line (`:83`) and the region owner (`:118`); 10 the fixpoint compare (`:112`); 11 `J1`; 12 `EV3` (`:52`); 13-15 checks H, M and AM; 16 `K2`'s number; 17 the three file-type calls. Calls held only in a design artifact get a register row first. **One at a time with the author**, ruled 2026-09-29: *"we'll go 1 by 1 too i need to make final call on each one before we move on"*. Each call's result goes to the author when it returns, and the next call waits for the author's ruling | E4 |

### Wave 1, the full-enforcement cascade

Opened 2026-10-01 by [[decisions/decision-full-enforcement]]. [[bug-classes]]
now carries 86 obligations and 54 classes, each with an `owner` cell; the goal,
the ledger and the enforcement arc already moved (`4f2f1f7` to `ab8881d`). What
is left is one `revisit` per arc whose `owner` cells name it, each folding those
obligations into its roster and adding [[goals/enforcement]] to its goal line,
then the design runs on the rows that open. Serial, one agent at a time.

| # | run | serves | waits on |
|---|---|---|---|
| FE1 | `element-design` on `enforcement/N28` to `N38`, one run each, inside wave 1 beside E3. `N35` (`eval-prim`'s comparison arms) first: `N23` names it as its first precondition | goal conditions 1, 3, 4 | nothing |
| FE2 | **Done 2026-10-01, `b1679e0`, LE-04: RESCOPE, `LE31` the closure gate for three arcs, `LE32` the interpreter's extern face, `LE33` one entry returning the pre-erase program and the checked `Sig`; `LE19` and `LE22` widened. Next: design `LE31`.** `revisit` [[arcs/lowering-and-emit-arc]]: the closure-assertion instrument as a `tool` row serving requirement 2 of `checker-core`, `lowering-and-emit` and `substrate-floor` (none exists; every closure scan asserts the opposite direction) | condition 4 | nothing |
| FE3 | **Done 2026-10-01, `a5e2e55`, ER-02: RESCOPE, `EV17` the `elf-err` sum (with E204's `:351`), `EV18` `tot-holdout` as a value beside `CK21`; `EV12` and `EV15` widened; `str->i64` was already `EV14`. Next: design `EV18` beside `CK21`.** `revisit` [[arcs/errors-as-values-arc]]: J for the four gated refusals that answer in text (`SysR` and `elf-err` at `compile-emit.chiral:354`, `:357`; `tot-holdout`; the relayed `SheetErr`), beside `EV7`; a failure arm for `str->i64` | condition 2 | nothing |
| FE4 | **Done 2026-10-01, `114ca90`, CK-06: RESCOPE, `CK21` to `CK28` (PRB-106 at `CK27`, PRB-107 at `CK28`), `CK18` widened, `CK19` reads 38. Next: design `CK28`.** `revisit` [[arcs/checker-core-arc]]: a termination `Judg` arm; `E47`, the enforce-by-default flip, held by no arc (UNS-12); `CK18`'s data-result linearity hole; `CK19`'s denominator, 38; rows for the six loader declaration judgments, `r-unbound`, the `rl-shape` fence and the `kernel.chiral:920` and `loader.chiral:566` sites; a rule mutant per arm, which no `CK` row asks for | conditions 1, 2, 4 | nothing |
| FE5 | **Done 2026-10-01: memory-discipline `2f4f1bb`, MD-04, `M10` the zero-contract pin; substrate-floor `f131fc6`, SU-04, `SU17` a guarded stack and `SU18` its gate, one register row on the unlimited-stack policy.** `revisit` [[arcs/memory-discipline-arc]] (uninitialized read: a pin on the zero contract `M2` and `M3` must keep) and [[arcs/substrate-floor-arc]] (stack exhaustion) | condition 1 | nothing |
| FE6 | **Done 2026-10-01: tool-authority `056b993`, TA-01, `TA13` to `TA16` (TA14 the mint refusal, a probe shows two `Fd`s from one descriptor); syscall-custody `ca2e010`, SC-01, `SC6` the port check at check time.** `revisit` [[arcs/tool-authority-arc]] (no capability minted from a raw value beyond `TA6`; crossings declared outside `lib/ports/` beyond `TA12`'s five) and [[arcs/syscall-custody-arc]] (the port-check at check time, requirement 3) | condition 1 | nothing |
| FE7 | **Done 2026-10-01, `fc6375e`, IJ-01: RESCOPE, `J6` to `J11` (referee, core order, ledger row, tal cross-check U7, alignment register U9, adequacy U10). Next: design `J9`.** `revisit` [[arcs/independent-judgment-arc]]: the referee that names the disagreeing legs, the strict order of cores for soundness, and a row for requirement 4 (GAP-06) | [[goals/independent-judgment]] | nothing |
| FE8 | **Done 2026-10-01, `e728d62`, OT-01: `O4` to `O12`, eight `OT` elements and GAP-08's row; six on triage question G, now a register row; E55, E73 to bridge and E60 to native-protocol, unrostered there.** `revisit` [[arcs/ownership-and-trust-arc]], planning only per [[decisions/decision-scope]]: rows for `E44`, `E45`, `E52`, `E54`, `E56`, `E57`, `E59`, `E60`, `E62`, `E73`, `E74`. The arc's own text says nineteen OT elements are owed a row | [[goals/ownership-and-trust]] | nothing |
| FE9 | **Done 2026-10-01, `9ad8b5c`: [[arcs/concurrency-arc]], 11 rows `CC1` to `CC11`, six requirements, four research questions named (R1 to R4). Next: design `CC1`.** `arc-open` concurrency under [[goals/enforcement]] condition 1: data races, deadlock, time-of-check to time-of-use, memory ordering. No arc fits, and nothing in the tree points at them | condition 1 | nothing |
| FE10 | **Done 2026-10-01, `dd2e9ce` and `6379e11`: sixteen register rows, homing-triage call B and the two syntax-rework shapes among them.** register rows in `records/author-calls.md`, which need no ruling: the eight NEEDS-AUTHOR with no row (`N10` Q5 to Q7, `N11` Q5 to Q7, `N12` Q8, `N13` Q3), `E201`'s R2, whether a gate may depend on git history (`N36`), and `E161`'s homing (`records/homing-triage.md:216`) | condition 4 | nothing |
| FE11 | lens upkeep: UNS-05 (`E38`, homed at `N30`) and UNS-06 (`E39`, homed at `N25`) are stale; `E52` has no lens row | presentability | nothing |
| FE12 | **All three done 2026-10-01.** Unit-lane `ffa8402` HOLDS, U1 handed to `baseline-alignment/AL1` (`3ff780a`, BA-46, with `AL10` the stub-candidate probe; U2 found closed at `16afd16`). Presentability `8cae4fb`, BA-47, `D7` and `D8`; the graft-dating item goes to `baseline-alignment/AL9`, owed a widening, and U4 has a register row. **Text-tools done 2026-10-01, `a87d4e2`, TT-03: `A1` (E151, E152, E156; Phase 9 owed; PRB-111) and `A2` (the `prose-lint` switch). Unit-lane and presentability remain.** `revisit` [[arcs/unit-lane-arc]] (Phases 29 and 30 grade the shipped binary under `CHIRALITY_COMPILE`), [[arcs/text-tools-arc]] (a row for Phase 9, `E156`), [[arcs/presentability-arc]] (`ledger-lint` AI dates rows by graft commits in a shallow clone) | condition 4 | nothing |

**For reconcile (E5), left for that run:** `records/author-calls.md:94` asks whether
the goal gets a sixth condition for memory safety, and condition 1 now claims the
memory classes; `:99` asks whether condition 4 quantifies over gate rows or bug
classes, and condition 4 still reads gate rows. Both may dissolve under the
decision, and that is a reconcile run's verdict to give.

⚑ *Both ruled by the author on 2026-10-01, before reconcile reached them:
`:94` (a), condition 1 covers the memory classes; `:99` (a), condition 4
counts gate rows and `enforcement/N21` serves condition 1. R1 below carries the
arc edit `:99` leaves.*

### From the 2026-10-01 rulings

The author ruled seven calls in session on 2026-10-01 (`records/author-calls.md`
`:94`, `:96`, `:97`, `:99`, `:118`, `:538`, `:539`). Each ruling is written to its
row. These are the edits the rulings leave in other artifacts. Serial, one
agent at a time.

| # | run | serves | waits on |
|---|---|---|---|
| R1 | **Done 2026-10-01, `67a92a9`.** edit [[arcs/enforcement-arc]]: `N21`'s requirement cell 6 becomes 1, since `:99` makes the class census condition 1's | [[goals/enforcement]] condition 1 | nothing |
| R2 | **Done 2026-10-01, `962e0c1`, EN-41: both questions ruled as recommended; `N25` reads `draft`, ready for its design audit once the G3 note lands.** `revisit` `docs/arcs/parts/enforcement-N25.md`: its NEEDS-AUTHOR 1 and 2 are answered by `:539` (a bare `=>` is the top row) and `:538` (a leading `(row ...)` item) | condition 1 | nothing |
| R3 | **Done 2026-10-01, `7d8dd16`, CK-07: question 4 ruled as recommended, `CK20` reads `draft`.** `revisit` `docs/arcs/parts/checker-core-CK20.md`: its NEEDS-AUTHOR 4 is answered by `:538` (`->1` and `=>1`) | condition 1 | nothing |
| R3b | `revisit` `docs/arcs/parts/checker-core-CK20.md` against `enforcement-N25.md` (`962e0c1`): `CK20`'s question 3 rests on the seat's equality in `conv-struct`, and `N25` moves the seat to subsumption in `subtype` (`enforcement-N25.md:190-193`, `:223-225`, `:352`). CK-07 reads it as likely HOLDS, since `m` stays by equality | condition 1 | nothing |
| R4 | **Done 2026-10-01, `fa150e3`, DG-04: Shape E designed (the part had recommended A); an inverted range traps too, a flagged derivation for the author; `L5` blocked on question 7 alone.** `revisit` `docs/arcs/parts/diagnostics-L5.md`: its Q9 is answered by `:97`, a trap at `nb-bslice`, so `L5` unblocks and `E176` builds Shape E | condition 1 | nothing |
| R5 | **Done 2026-10-01, `6afb288`, DG-03: `diagnostics/L6`, the 87 `str-sub` sites plus 115 unclassified `bslice` calls.** a roster row in [[arcs/diagnostics-arc]] beside `L5` for the audit of the 87 class-C2 guard sites `:97` pulls in | condition 1 | R4 |
| R6 | **Done 2026-10-01: two rows in [[bug-classes]], 66 classes.** split [[bug-classes]]'s buffer overread and overwrite row in two per `:96` (c), after FD-63: *an access leaves its buffer*, enforced by the trap on every access path, and *a reachable call traps*, cell J, owed by `N18` to `N22` | condition 1 | nothing |
| R7 | **Done 2026-10-01, `6afb288`: `diagnostics/L7`, its own row; `L8` traps five more routines, `bover` among them (PRB-110).** ⚑ *2026-10-01, measured by E4: `bget` never reaches `nb-bget`. `erase-prim` inlines it as `n-bget` (`lib/lowering/tal/erase.chiral:163-164`), so the table row at `:135` is unused and the trap belongs at the inline read, beside `L5`. `records/author-calls.md:96` carries the same misreading.* `bget` traps too. It lowers to `nb-bget` (`lib/lowering/tal/erase.chiral:135`) apart from `nb-bslice`, and reads past its buffer today. A row beside `E176`'s trap work in `diagnostics/L5`, or under `enforcement/N20`; until it lands the first half of R6 cannot read ENFORCED | condition 1 | R4 |

**The rest of the register, screened the same day.** The session screened the
remaining enforcement calls for derivable answers. `:84`, `:86`, `:113`, `:119`,
`:540`, `:541` and `:542` are settled by the tree's principles, its
measurements or published surveys, so each goes to E5's reconcile with an
answer the author can veto. `:85` needs a clerical close: its body records most
of its six decisions as settled. The screen counted three calls as the author's
own, a language-design call, a policy call and a homing call. `:118` was the
first, and was ruled. The session's record does not name the other two, so the
next author batch screens again rather than guessing.

**Two queues live in working files.** The grade-architecture queue, `G1` to
`G5`, is in `.planning/GRADE-ARCHITECTURE.md` §Queue. The syntax rework's five
research runs, FD-66 to FD-70, are in `.planning/SYNTAX-REWORK.md` §Research in
flight. ⚑ Those five went out at once on 2026-10-01, which departs from the
serial cadence above. Each writes pins under its own prefix and its row to the
session's scratch directory, and the rows are merged into
`records/findings.md` one at a time.

⚑ *All five landed and merged 2026-10-01 (`38eee3a`, `7099e6a`, `90e17ad`,
`d56c5aa`, `9af6319`).* Next from them:

| # | run | serves | waits on |
|---|---|---|---|
| SR6 | **Done 2026-10-01, `13c83be`, SS-01: RESCOPE, `SY5` to `SY12`, the eleven rules and eight classes disposed; `SY1` stays `open` pending its decision note. Next: design `SY2`, then `SY5`.** `revisit` [[arcs/surface-syntax-arc]] against FD-66 to FD-70 and the `SY1` ruling of 2026-10-01 (`records/author-calls.md`, the stage-4 fork row): the eleven reader rules in `.planning/SYNTAX-REWORK.md` §The reader the five findings support become roster rows, PRB-102 to PRB-104 their evidence, and the arc's goal line gains [[goals/enforcement]] condition 1 for the syntax classes | [[goals/readable-surface]] condition 4 | nothing |
| SR8 | **Revisit done 2026-10-01, `c529153`, FT-08: RESCOPE, `K4` to `K6` and `M1` to `M3`. The split schema is `M1` and the `MAP.md` amendment is `M3`, each its own run now. Next: design `M1`.** the kind map the author outlined 2026-10-01 (`.planning/FILE-KIND-STRUCTURES.md` §Amended 2026-10-01): collect the raw split schema from `splitting-law`, `joining-law` and `MAP.md` into one; amend `MAP.md` §Extensions (`.prog` becomes the coder view, so where an entry lives reopens); `revisit` [[arcs/file-types-arc]] against the map | [[goals/readable-surface]] condition 4 | nothing |
| SR7 | the form inventory, `.planning/FORM-INVENTORY.md`, extracted from `lib/surface/` and the loader for the author's review; dispatched 2026-10-01. It is the draft `surface-syntax/SY2`'s design adopts | [[goals/readable-surface]] condition 4 | nothing |

### The order, the author's, 2026-10-03

The author, verbatim: *"do you think we should schedule file types and lanuage
beyond raw chirality for after enforcement? Im thinking full lowering and
enforcement being fully establish with tuned raw syntax is a better baseline to
start that from"*, and clarifying: *"i mean file types beyond .chiral .port and
.profile"*.

| phase | what |
|---|---|
| 1, the baseline | enforcement and full lowering; the raw layer `.chiral` and `.port` ([[decisions/decision-program-kinds]], `enforcement/N46`, `N47`, `tool-authority/TA15`); `.profile` as the typed compiler entrypoint; tuned raw syntax, the reader rows `surface-syntax/SY5` to `SY12`; the bug-fix rows; the semiring, capability and user models; crypto ([[arcs/crypto-primitives-arc]]), added 2026-10-03 |
| 2, after it | the coder view `.prog` (`surface-syntax/SY3`, `SY4`), the `.m.<facet>` family and `file-types`' view rows, and the language above raw |

The author, 2026-10-03, verbatim: *"Ok yes crypto on this list and we also need
a final reup task which is reevaluating enforcement in the light of the new
primitives added. Crypto is shaping well and will be an absolutely massive
boost to security if we can apply all the different levels we can"*.

**The order within phase 1, the author's, 2026-10-03:** *"Id like to make sure
everything we can enforce pre-crypto is enforced, cleanup raw form, do crypto,
and reapply new primitives that crypto will provide to completely alter the
level of security we can provide pre rung 2."* So: enforcement pre-crypto, then
the raw-form cleanup, then crypto, then `RE1`. ⚑ **Refined by the author the same day, verbatim:** *"also the order to clarify is gates assurance features devel and integrate, then bug classes, then raw form cleanup, then optimizations beyond what we placed directly in enforcement, then crypto, then phase 2 can be fleshed out"*. So phase 1 runs in six steps. (1) The gates and assurance features, developed and integrated. (2) The bug classes. (3) The raw-form cleanup. (4) The optimizations beyond the ones placed directly in enforcement. (5) Crypto. (6) `RE1`, which stays last in phase 1 by the author's earlier words in its own row. Phase 2 is fleshed out after that. *The session's reading, for the author's veto.* Step 1 is [[goals/enforcement]] conditions 2 to 5: the judgment vocabulary and attribution (`N1`, `N33`), the typed-assembly floor and checked rewrites (`N6` to `N9`, `N12` to `N17`, `N19`, `N23`, `N24`, `N32`, `N34`, `N35`, `N41` to `N43`), and the gate tier with its mutants and derivation (`N10`, `N11`, `N21`, `N36` to `N40`, `N44`, `N45`, `N48`, `N49`). Step 2 is condition 1's classes: safety and effects (`N18`, `N20`, `N22`, `N25` to `N31`), `syscall-custody`, the checker-core and errors-as-values rows, and memory discipline. Step 4 is `CI17`, `CI20` (inlining, which already stood ahead of crypto), `CI21`, `CI22` and `records/author-calls.md:653`. Step 5 is all of [[arcs/crypto-primitives-arc]].

**Cadence for calls, the author's, 2026-10-03:** *"Lets continue calls you can
dispatch parallel to do call updates or do in line if needed while you keep
those going."* Reconcile and call-recording runs may go out beside the design
wave, one of each live at once.

| # | run | serves | waits on |
|---|---|---|---|
| RE1 | the last item of the phase-1 list, run once everything else on it has cleared. The author, clarifying 2026-10-03: *"we need to do that once we clear this list so it needs to be the last item on this roadmap"*. The task: `revisit` [[goals/enforcement]] and [[arcs/enforcement-arc]] against the crypto primitives as built. Every class in [[bug-classes]] is re-read for each level a primitive can add: a run-time witness beside the type (`.planning/SEMIRING-MODELS-DISCUSSION.md` §Grades with witnesses), a seal, a MAC over evidence, a register-anchored key. Each class whose enforcement a primitive strengthens gains a row or a widened row; the goal's state section is re-measured ⚑ *The author, 2026-10-03, on the forged-pointer and type-confusion routes EN-45 measured: "yeah we need cryptographic verification typed and paired with typing to solve quite a wide range a forgeability issues (or not solve but handle because the minimum is that its not just the type system enforcing) but we cant patch that until we do pre-crypto enforcement and then crypto". So every forgeability class is handled on two axes at minimum, the type rule and a typed cryptographic check beside it; the type half lands in pre-crypto enforcement (extern signature agreement at `enforcement/N28`, the checker's crash routes at `checker-core/CK28`), and RE1 adds the cryptographic half to each.* ⚑ **Scope widened by the author 2026-10-03, verbatim:** *"wait 3 is supposed to be rereading all of canonical and entirely integrating crypto security features appropriately everywhere appropriate not just bug stuff with crypto. We want ALL verification to also use crypto and splitting and etc. to further enhance what we can provide for detecting everything that shouldnt happen"*. So RE1 is not a pass over [[bug-classes]] alone. It rereads everything the canonical profile fixes, and it places the crypto primitives (seal, MAC over evidence, keyed hash, register-anchored key) and splitting (shares, the guarded combine, compartments) wherever they make a violation detectable. Every verification the tree runs is in scope, not only the bug-class cascade. That includes the gates and their mutants, the typed-assembly floor, the checked rewrites, the compiler's attestation of its own work, the fixpoint and promotion, the ledger and records, the build and boot path, storage and the wire. *The session's reading, for the author's veto: "canonical" is the canonical profile, the most hardened default; a weaker profile may opt out of a placement with its reason stated. RE1 likely spans many runs, one per area, sized when the area list is drawn.* | [[goals/enforcement]] condition 1, and every goal whose verification the canonical profile carries | every other phase-1 item cleared, the crypto primitives among them |

### Derived test obligations, the author's, 2026-10-03

On gates and mutants: *"Gates without mutants are the first basic layer of
verification of a program being a provable program, but none are a trust sign.
Required focus but so is actual mutants"*, confirmed on the reading that an
unmutated gate is reported as gated and unproven and never as enforced. Then,
on deriving the amounts: *"Yes this earns a place in enforcement and bug fixes
for sure if we can programmatically predetermine the tests any one feature
requires acrost all features constantly, with the rest of this type system and
the bug fixes arc? You'd have to be specifically absuing everything the compiler
says the wrong way to get a broken program for like 60% of cases"*.

| # | run | serves | waits on |
|---|---|---|---|
| DT1 | **Done 2026-10-03, FD-73 (`5e8b9e7`).** `research`: mutation adequacy and mutation score; minimal mutant sets by subsumption; equivalent-mutant detection in practice and its undecidable core; adequacy criteria for checkers and specifications (MC/DC and kin); deriving a gate set from a specification's obligations. One `FD` row, the question being how a tree computes, per element and continuously, the gates its obligations require and the mutant set its code requires | [[goals/enforcement]] conditions 1 and 4 | a free lane |
| DT2 | **Done 2026-10-03, `18270f2`, EN-44: `N48` gates and `N49` mutants derived per element; `N11`, `N21`, `N38`, `N44`, `N45` widened; requirement 6 moved. Owed: `status-ledger` splits ENFORCED into gated-unproven and enforced, `bug-classes:34` moves M inside ENFORCED, goal condition 1's cell list, `N11`'s part revisit, a checker-core revisit for `CK26`. Design order: `N48`, `N49`.** `revisit` [[arcs/enforcement-arc]] against DT1's row: a row that derives each element's required gates from [[bug-classes]] and its judgment arms, and its required mutant set from fixed operators and subsumption, checked by `N11`'s witness on every run; `N21`, `N11`, `N44`, `N45` and `checker-core/CK26` read as its parts or seams. The 60% figure is the author's aim and is measured, by this row's census, before any document states it | condition 1 | DT1 |

### The roster pass of 2026-10-01, and what it left

The author asked on 2026-10-01 to round out roster coverage before the waves.
Eighteen revisits and one `arc-open` ran serially, each folding the cascade's,
the design parts' and the sibling revisits' unrostered items into one arc. Every
item got a line in its arc's resume entry: covered, a new row, another arc's, or
an author call. Rows opened: enforcement `N39`-`N45`, checker-core `CK21`-`CK28`,
surface-syntax `SY5`-`SY12`, file-types `K4`-`K6` and `M1`-`M3`,
lowering-and-emit `LE31`-`LE33`, errors-as-values `EV17`-`EV18`, diagnostics
`L6`-`L8` and `V5`, tool-authority `TA13`-`TA16`, syscall-custody `SC6`,
memory-discipline `M10`, substrate-floor `SU17`-`SU18`, independent-judgment
`J6`-`J11`, text-tools `A1`-`A2`, presentability `D7`-`D8`, baseline-alignment
`AL10`, zero-python `Z10`, ownership `O4`-`O12`, and [[arcs/concurrency-arc]]
`CC1`-`CC11`. Defects filed: PRB-109 to PRB-111.

Left, each small and none blocking the design wave:

| # | owed | kind |
|---|---|---|
| RP1 | **Done 2026-10-01, `1611f2a`: rows renamed `ownership-and-trust/O#`.** `pack.py` resolves `ownership/O#` to a missing `ownership-arc.md`; no ownership row can be designed | tool fix, dispatched |
| RP2 | `baseline-alignment/AL9` names the graft-dating instance of check AI (presentability BA-47) | revisit |
| RP3 | `enforcement/N30` names stack depth beside the space grade (SU-04); `N20`'s census counts 34 externs and `bover` is the 35th (DG-03, PRB-110) | revisit, AMEND |
| RP4 | bridge rows for `E55` and `E73`, a native-protocol row for `E60` (OT-01) | revisits |
| RP5 | §REQUIREMENTS text trails new rows in checker-core, syscall-custody, memory-discipline (a seventh, the zero contract), substrate-floor (the stack bound), independent-judgment, ownership, diagnostics requirement 5 | revisits, one per arc |
| RP6 | `emitted-speed` condition 3 has no arc; the interprocedural constant fact for `X10` waits on it (EN-40 item 1) | `arc-open` |
| RP7 | **Mostly done 2026-10-01, `d8eaf34`, `dc3e47d`: G, R and U read 0. Left: `enforcement-arc.md:557-558` (N13, N14 rows) cite `compile-back.chiral:268-271`, now `:265-266`; `LE27.md:47-48` describe `erase-list`, which E203 removed.** stale code citations measured by the pass: `N12:247` (`lower-defs` now `:249-267`), `records/author-calls.md:117` (`opt-tfns` at `:243`), `N10:351`'s `prose-lint.sh` spans, `x64/mach.chiral:655` naming a `test_native` that does not exist; `errors-as-values-arc.md:257`, `:258`, `:260` cite `bug-classes` lines one off after the R6 split (`400f97c` fixed the ten the lint saw) | doc-audit |
| RP8 | **Superseded 2026-10-01: `ac06ee2` taught AH multi-element cells and the pre-SPEC cutoff; nine post-cutoff rows without a SPEC are a register row.** `text-tools/A1` fires two AH findings: check AH reads a multi-element cell as one id, and `E152` has no design or SPEC (built 2026-08-22, before design-before-mint). `lowering-and-emit/LE17` fires the same pair | a lint call or a homing convention, the author's |

### Before the enforcement waves start, 2026-10-01

Asked by the author the same day: what this session left rough that the waves
need first. In order, each with what it unblocks.

1. ⚑ *Done 2026-10-01: R1 to R7 landed, with R3b opened for `CK20`'s question 3.* **The edits today's rulings left, R1 to R7.** Mechanical, no call. The
   design runs on `N25`, `CK20` and `L5` read parts that still list answered
   questions as open, so these go before any design run touches them.
2. ⚑ *Done 2026-10-01: eleven rows in [[bug-classes]] §Classes found 2026-10-01.*
   **Classes [[bug-classes]] lacks, which condition 1 quantifies over.**
   - The syntax and source classes FD-66 and FD-68 name: optional delimiters,
     assignment for comparison, precedence, fallthrough, look-alike and bidi
     source, read-time evaluation. The list holds none of them.
   - A checker that accepts a program which crashes, PRB-107. Today a
     `declare` and a later `def` of another type both load.
   - A refinement whose operator silently changes meaning, PRB-106.
   - An integer literal that wraps, PRB-108.
   - An error result dropped unhandled, `G5`.

   One [[bug-classes]] pass adds them with owners. PRB-106 and PRB-107 fold
   into `FE4`, the checker-core revisit. PRB-108 and the syntax classes go to
   `SR6`.
3. **The register's derivable calls, wave 1b.** `:84` gates `N13` and `N14`,
   `:86` gates `E184`'s R1 and R7, `:113` the fixpoint phase, `:119` the region
   class, `:540` and `:541` gate `N15`, `:542` gates `N16`. `:85` needs a clerical
   close. Two author-only calls the screen counted went unnamed and are
   screened again before the batch.
4. ⚑ *Ruled 2026-10-01: `G2` is FD-65, and `G3` is ruled as recommended in [[records/author-calls]]. The decision note under `docs/decisions/` is owed before `N30` and `N25` are designed.* ⚑ *Note written 2026-10-01: [[decisions/decision-grade-factors]] (`ae3ee66`).*
   **The grade factor set, `G2` then `G3` in `.planning/GRADE-ARCHITECTURE.md`.**
   `enforcement/N30` (`E38`) locks the factor list and `N25` gives the effect
   row; both read as provisional until the factor-set decision says whether
   authority and binding time are factors and what the row is checked as. The
   other enforcement rows proceed without it.
5. **The gates in a cloud checkout.** At a 50-commit clone the suite is red on
   history it lacks and its headline prints `0 failed` beside three failures.
   Wave 5 exits on a green suite, so `N11`'s tally fix and `N36`'s
   depth-independence come before implementation, or the environment's clone
   depth is raised.
6. **Cadence.** The serial rule above stands. Five research runs went out at
   once on 2026-10-01 as a departure; whether the waves stay strictly serial is
   the author's, and `.planning/protocol/dispatch.md` §What a fan-out costs
   carries the measured price of running wide.

Not needed for enforcement and left for later: `SR6`, `SR8`, the kind map, the
typed text system, UNS-52 on requiring meaningful logic tests.

## Held from before the waves

These keep their order and join a wave when their arc's turn comes.

| # | run | serves | waits on |
|---|---|---|---|
| 2e | register `E201` as phase 34, and flip `EV12` to `built`. The diff is built and held, saved outside the tree | error handling | the R2 call below |
| 2f | `revisit` `docs/arcs/parts/errors-as-values-EV12.md` §4b: a file past `MAX-DEPTH` is read and counted, and the design says it errors | error handling | nothing |
| 3c | `E202` SPEC audit, then implement. The SPEC's done-when names a red suite that `90e9b4d` repaired | error handling | nothing |
| 3e | `revisit` `E201`'s register so its arm-name rule reads `res-val` and `res-why` before any boundary adopts `Result` | error handling | before run 8 |
| 3b | design `EV2`, `bind` and `map-err` over `E202`'s type | error handling | nothing |
| 3d | amend `docs/arcs/errors-as-values-arc.md` to the `E201` readings: its 76, 47, 30 and 202 are hand counts, and requirement 5 reads 30 where the committed predicate reads 33 | error handling | nothing |
| 4 | gate `K2` before it mints (was crypto queue 4b) | crypto | nothing for the audit, the `CRY` band for the mint |
| 5 | write the Keccak translation, off the gather `9a46243` ran (was crypto queue 6) | crypto, `crypto-primitives/K1` | nothing |
| 6 | `K2` spec and build, then `K3` and `K4`: one permutation, and hash, XOF, MAC and KDF as configurations of it | crypto | run 4, run 5 |
| 7 | differential of `prog/paren-audit.prog` against `tools/paren-audit/paren-audit.py`, then retire the Python (`PRB-60`). Then `prog/resolve.prog` (`PRB-59`) | text tools | nothing |
| 8 | `EV5`, `lib/protocol/apc.chiral`, the first adoption outside the compiler's closure | error handling | `EV3` |
| 9 | design `independent-judgment/J2` and `J5` | self-verification | `J1` |
| 10 | `file-types/E1`, the five emitters return `Doc` | file types | nothing |
| 11 | `README.md`'s suite figures: it reads 321 assertions and 87 roots from 2026-09-01, and the suite measured 441 and 95 on 2026-09-28 | presentability | nothing |

## Paused

Crypto queue runs 2, 4, 8, 9, 10, 12 and the open half of 13. Each widens the
crypto roster or walks `.planning/REACH-MODEL.md` against it, and the roster grew
from 25 rows to 36 between 2026-09-07 and 2026-09-22 with no module built. They
resume when `K4` is built.

## Owed to the author, blocking the queue

| call | blocks |
|---|---|
| `records/author-calls.md` the fixpoint phase call: the author read the compare as a manual step of the BUILD RULE on 2026-09-28, unconfirmed | `lowering-and-emit/LE24` |
| `J1`, ratify `docs/decisions/decision-formulation-distinctness.md` §3 | run 9 |
| `EV3`, condition 1 over the whole tree or the compiler only. The E201 SPEC splits it three ways: which predicate the ruling binds (any `Str` in the error arm, or a bare `Str`), whether the allowed count is the total or the outside-closure one, and whether EV1's wide arm-name rule is the intended one | run 8, and `E201`'s allowed value |
| the `CRY` band, or mint next free under the 2026-09-06 ruling that bands are advisory | `K2`'s mint in run 4 |
| the three file-types calls: facet mapping, mint shape, module key | `file-types/K1` to `K3` |
| check H: the not-equal operator is spelled `<>` or `!=`, and whether `op->symop` refuses a token it does not know. `lib/module/loader.chiral:20` reads any unknown token as not-equal | repointing H |
| check M: repoint it at one resolver root shadowing another, or delete it | M |
| does a census gate pin invariants or whole counts. `E201`'s R2 pins all fourteen readings whole, so almost any new `def` under `lib/` or `prog/` turns the suite red until someone re-reads the pin. `N12` faces the same question. Recommended for both: pin what a requirement gates, and print the other readings to be cited by date. No register row holds it yet | registering `E201` at phase 34, and `N12` |
| `95e8043` cites `FD-55` at working-tree line numbers in `records/findings.md`, which resolve only while the author's FD-52 to FD-54 are uncommitted. Repoint by id, or re-check once the author commits | nobody, clerical |
| the reader's depth guard: `MAX-DEPTH` at `lib/surface/sexp.chiral:44` is read by nothing, so a file nested past it crashes the reader. A defect to route, owed a `PRB` row | nobody yet |
| check AM: what counts as a quoted standard, any line naming it or only the pin-citation form. A standard written with a space is never gated today, `PRB-99` | closing `PRB-99` |

## Done

| # | run | landed |
|---|---|---|
| LE27 | `E203`, each function erased once: designed, audited PASS, minted, built `direct`. `C1 == C2`, C2 on HEAD's blob reproduced the old binary, suite alone 441 and 96 roots, phases 29 and 30 with `CC`. Self-compile 0.79 s to 0.73 s, 358 to 331 MiB. Agents: 92k, 87k, 63k tokens | this commit |
| R3 | text-tools RESCOPE against FD-56: requirement 5 (fastest published total algorithm), row `P5` (derivative automaton over a pattern list, literal prefilter, lazy fixed-capacity cache), record TT-02, one call registered (the cache capacity, a number only the author sets). AK 43 to 44, 252 violations unchanged | this commit |
| R2 | compute primitives research, FD-57, 25 pins. Constant division by `mulhu` (`A22`), `INT64_MIN` through an unsigned magnitude (PRB-78), word-wide compare and copy inside the 8-byte cell rounding, bit ops waiting on a unary IR form and a stated x86-64 level no document names. Hashing: a pure pass holds no seed, so an ordered map keeps the log bound, and interning is the faster shape. Open for `LE25`'s design: whether per-pass `Map Str` is later replaced by id-keyed maps, which would make it an improper split | this commit |
| R1 | text primitives research | `3022b41`, FD-56 |
| LE28 | `lower-defs` conses and reverses once. `C1 == C2`, C2 on HEAD's blob reproduced the old binary, the suite passed alone on C2 (441, 96 roots), phases 29 and 30 passed with `CC` exported. Self-compile 0.81 s to 0.79 s, 385 to 358 MiB. Row set `direct` | this commit |
| O1b | optimization gaps: 13 day-sized items, 11 never specified. `ledger-lint` F and AI memoized would take the lint from about 95 s to 10 s; Phase 7's subshell discards the resolver cache; items 2 to 6 take the suite from about 357 s to 265 s. The optimization items wait on the author's pick | `.planning/OPTIMIZATION-GAPS-2026-09.md` |
| DT-04 | `ledger-lint` exit codes 4, 3, 1, 2, 0; a check that cannot run errors; T, P, U, AD, Z, AI, S and ten more read their real subject. 231 to 238, then 236 after two moved citations were repointed. ⚑ Two agents running at once hit the VM's open-file limit (Error 24); the DT-04 run cleared it with a VM-wide cache drop, and the optimization run tried the same and was denied | `16afd16` |
| DT-01 | `pack.py` bundles are read-only, `--start` writes, one forward-only roster table, `--reopen` for REOPEN, unknown flags refused. Owed: `decision-design-before-mint.md:144-149` and `tools/README.md:16` describe the old default | `460ed88` |
| V1 | the verification coverage map, `docs/definitions/verification-coverage.md`, draft: four layers, 39 checks, L1 runs 3 of 14 owed-or-run, L2 1 of 22, L3 2 of 10, L4 none of 16. Ten questions for the author and ten discoveries (U1-U10). Verified U1: `run-tests.sh` never exports `CC`, so phases 29 and 30 test `bin/chirality-bin` whatever candidate is chosen | `a9dfb01` |
| E3f | `N13` designed, `status: blocked` on three calls: T1 reads the checked `Sig` through a bridge into `interp`'s own `Term`, adopts `E169` half (a), shares corpus and verdict with `N23`. Neither evaluator can run what it judges yet | `acc4455` |
| E3e | `N12` designed, `status: blocked` on two calls: the compiler's output accepts whole, 1,549 TFns and 38,333 across every root, and `opt-census`'s 31 refusals were its own. `opt-census.sh` is red at HEAD, held out | `d08013b` |
| E3d | `N11` designed, `status: blocked` on three author questions: trace lines per mutant and a witness that folds them. At least 34 counted rows have no run mutant, and the suite's 441 omits 50 rows that run | `644fc8d` |
| E3c | `N10` designed, `status: blocked` on three author questions: a native judge floor built by the promoted binary, a native registration witness, and a port rule where shell and native agree row by row before one commit switches and deletes | `87b41e6` |
| E3b | `N24` designed: each fold rule checked once against a bash reference from the definition, over eight operands including the imm32 edges, nine mutants, about 20 s as a phase, nothing in the closure. For the audit: its `mach.chiral:1005-1013` means `lib/lowering/x64/mach.chiral`, and three files carry that name | `15b80fa` |
| E3a | `N23` designed, `status: blocked` on the placement call. `eval-prim` returns a made-up `0` for 35 of 40 lowered ops, so both sides of a rewrite agree on it. Self-compile 0.78 s, 394 MB | `ef3b1ba` |
| L0 | lowering-and-emit RESCOPE: requirement 7 and `LE25` to `LE30`, the compiler's own passes | `cfc7add` |
| E2 | enforcement RESCOPE: requirement 7, rows `N23` (per-rewrite value check) and `N24` (each fold arm checked once), `N7` amended so `dead` re-enters only under `N23`. Three calls registered, AK 40 to 43. `docs/arcs/README.md:165` is stale and sits in the author's dirty file | `95e8043` |
| E1 | `FD-55`: every checked-rewrite design pays for its check per pass, once, or per compile, and each lands on a row the tree holds. Beating C by precomputing has evidence on general programs a generator specializes. Committed without the author's uncommitted FD-52 to FD-54 | `3bf4fa7` |
| 3a | `E202` SPEC, phase 35, four census readings move | `dcb2b6d` |
| fix | the suite was red from `4e9649f`, a gate committed without its phase. The gate now declares itself out until R2 is ruled | `90e9b4d` |
| 3 | `EV1` design audit PASS, eleven corrections, every wide-rule figure reproduced off `E201`. Minted `E202`, `Result` | `70c0191` |
| 2c | check AL fails when `xlat check` reaches no verdict, three mutants run | `fe5fd88` |
| 2d | `E201` built: register, instrument, fixtures and gate, 14 passed against the real index. Bare `Str` error arms read 33 where the arc said 30, a `Str` anywhere 49 where it said 47. Compiler blob unchanged. Not yet a suite phase | `4e9649f` |
| 2b | `E201` SPEC audit: PASS, nine corrections, the three EV3 flags carried as non-blocking | `edd9a6c` |
| 2 | `E201` SPEC: fifteen register rows, phase 34, six gate rows and eight mutants, the allowed count held as one ratchet-down value | `92a51b2` |
| 1 | check AM: `xlat unpinned` 2m37s to 2.5s, byte-identical to the old output, a pipefail race that let an unpinned quote pass removed, and a run that cannot finish now fails. Full `ledger-lint` 4m10s to 1m14s. H and M stay Vacuous on author calls | `fa4461a`, `PRB-99` |

## The key-stall session's queue (appended 2026-10-02)

Appended at the end so no line another file cites moves. One agent at a time.

| # | run | serves | waits on |
|---|---|---|---|
| GS1 | `research` on the families [[records/enforcement-arc]] EN-42 lists: interval usage semirings and a lax map from `{0, 1, ω}`, indexed bounds, fractional shares as a partial algebra, principals, scopes, per-event counts, and a static grade checked again at run time | the superseding grade decision | nothing |
| GS2 | the decision that supersedes `docs/decisions/decision-grade-factors.md` and `decision-graded-kernel` point 1's freeze, ruled 2026-10-02 (`records/author-calls.md` row "How `docs/decisions/decision-grade-factors.md` stands") | `enforcement/N30` | GS1 |
| KC-W1 | the key-custody arc's first wave: research rows `KC1` to `KC9`, then `KC11`'s consistency pass and `KC26`'s locality gate | key custody | nothing |
| CM-W1 | the chirality machine arc's first wave: designs for `CM2` and `CM7`, research for `CM5`, `CM16` and `CM18` | the chirality machine | nothing |
| KR-L | `revisit` `docs/arcs/crypto-primitives-arc.md` against the author's rejection of the range-of-Keccak ladder and the f[800] anchor, both quoted in the arc's "Resume, 2026-10-02" | the crypto arc | nothing |
| RA-1 | **Done 2026-10-02: Q4 ruled (b) with mutual verification, `ac718ea`; Q5 set per instance by its profile, `ceb5582`.** review `.planning/ROOT-AUDIT.md`'s resolutions section with the author, then put Q4 (where authority originates) and Q5 (who may start a succession) one at a time | key custody, the chirality machine | the resolutions run |
| RA-2 | one `doc-audit` per tracked text the resolutions list as owed an amendment, starting with `docs/definitions/secure-datum-model.md:66-71` and `:123-126` | no root | RA-1 |
| KC-W2 | `key-custody` `KC73` to `KC81`'s designs, after KC-W1 | key custody | KC-W1 |

**For a new session.** Orient from `.planning/protocol/dispatch.md`, then these
resume points: `docs/goals/key-custody.md` and `docs/goals/chirality-machine.md`
"State, 2026-10-02", the "Resume, 2026-10-02" sections at the ends of
`docs/arcs/crypto-primitives-arc.md` and `docs/arcs/chirality-machine-arc.md`,
`docs/arcs/key-custody-arc.md`'s appended roster, and the rulings appended at the
end of `records/author-calls.md` from line 599. Every file in this tree that is
cited by line number takes new rows at its end.

## The ceremony and its factors, first (appended 2026-10-02)

The author, 2026-10-02 (`records/author-calls.md:610`): *"The ceremony and factors bit needs to be really fleshed out and secure because its going to be used everywhere quick"*, and *"the dedication is like it's own mini core positionally and needs to be handled properly"*. This goes ahead of RA-2 and KC-W1, since the texts RA-2 amends would cite a ceremony nobody has designed whole.

| # | run | serves | waits on |
|---|---|---|---|
| CF1 | **Done 2026-10-02, KS-61: RESCOPE, `KC82` the ceremony whole, `KC83` the factor set, `KC84` the dedication; `KC32`, `KC75`, `KC76` amended. Left: `KC20`, `KC31`, `KC42` read incomplete against `:605`, a revisit each; `decision-ceremony.md` owed before `KC82`'s design, ⚑ written 2026-10-02.** `revisit` `docs/arcs/key-custody-arc.md` against `records/author-calls.md:605` and `:607` to `:611`: held capabilities as ceremony factors, the precedent `:611` sets; the ceremony as one profile-configurable whole (today split across `KC62`, `KC73` to `KC76`, `KC20`, `KC31`, `KC32`, `KC42`), its factors, and the dedication as its own row. RESCOPE expected | key custody, every root `.planning/ROOT-AUDIT.md` resolves by M-ceremony | nothing |
| CF2 | `element-design` on `KC82`, then `KC83`, then `KC84`, one run each | key custody | CF1 |

Left by `KC82`'s design (`bf1cd16`) and the N1 ruling (`records/author-calls.md:612`), appended 2026-10-03:

| # | run | serves | waits on |
|---|---|---|---|
| CF3 | `revisit` `docs/arcs/parts/key-custody-KC82.md` against `:612`: prevention first, the record a sealed split truth, the broken-record response profile-set with canonical the full handling, question 2 amended. Held by the author 2026-10-03: *"Not yet we will full cover later"* | key custody | the author |
| CF4 | `revisit` `KC20`, `KC31`, `KC42` against `:605`, one run each (KS-61's open gap) | key custody | nothing |
| CF5 | `KC82`'s needed-and-unrostered U1 to U5 (`docs/arcs/parts/key-custody-KC82.md:306-315`): the parser's `guarantees` clause, a canonical profile, requirement-against-provided subtyping, re-genesis, successor admission. Each to its arc by one `revisit` | key custody, profiles | CF3 for U4 |
| CF6 | `research` RQ1 to RQ6 (`docs/arcs/parts/key-custody-KC82.md:316-326`), one per run, RQ2 (tamper-evident logs, tail truncation) first under `:612` | key custody | nothing |
| CU1 | **Returned 2026-10-03: `.planning/CAPABILITY-USER-MODEL.md`, A1 to A9, 56 inventory rows, X1 to X11, Q1 to Q7 for the author.** the capability and user model as the semiring's input: a read-only inventory, `.planning/CAPABILITY-USER-MODEL.md`, then reviewed with the author in session, then a `goal-open`. Dispatched 2026-10-03 on the author's direction: *"the best way to universalize this would be the new semiring stuff we need to fully integrate with this. Basically we can have semiring need to get proper input from user and capability model and then the build is pretty semantically straightforward and probably pretty small overall"*, and the same day: *"This is where we need the highest level of security outside judgement core right? Im thinking full rounded cryptographic verification of responses. Needs to be wildly hard to forge. And also become the precedent we can upgrade core with"* | the grade decision (GS2), key custody | nothing |

## Authenticity, every surface rostered for research (appended 2026-10-03)

The author, 2026-10-03: *"Can we make sure all of these needing coverage are pre minted for research with a bit of pre pre minting research to expand? How much can we add to simiring? What new capabilities and primitives are needed?"*, after the session listed nine authenticity surfaces beyond the factor model (code, data at rest with context binding, freshness, channels and peers, the trusted path, typed domain separation, key binding, post-compromise recovery, independent provenance) and the residues outside the ceiling (correct versus authentic, channels beyond timing, access patterns, below the software, availability). Serial, after CU1 returns.

| # | run | serves | waits on |
|---|---|---|---|
| AU0 | **Done 2026-10-03, FD-72: nine surfaces placed (grade, index, effect or witness) with home arcs, six added by the taxonomies, a five-part primitive set, three semiring-axis candidates.** `research`, the pre-pre-mint scout: expand the surface list against published taxonomies, and for each surface name the threat, the primitive, the typed capability, whether it is a semiring axis, a type index, an effect or a run-time witness, and the arc that should home it. Also, from the author the same day: the semiring itself under verification (*"Also semiring itself needs to be fully cryptographically verified too right? Sheesh"*), and the typed primitives that make verification the cheap path (*"We need to make it really straightforward to do with better primitives ngl"*), against `.planning/CAPABILITY-USER-MODEL.md` §4 to §6 and §9. One `FD` row | key custody, crypto, the grade decision | ⚑ CU1 returned 2026-10-03 |
| AU1 | one `revisit` per home arc AU0 names, each rostering its surfaces as research rows with the scout's questions, serial | the same | AU0 |
| AU2 | GS1 widened: the semiring families it researches include the axes AU0 marks as semiring candidates | GS2 | AU0 |

## Tracked docs the 2026-10-02 and 2026-10-03 rulings leave stale (appended 2026-10-03)

The rulings are in `records/author-calls.md:599` to `:616`. These tracked texts do not yet carry them. Serial, one run each.

| # | run | carries | waits on |
|---|---|---|---|
| DU1 | `revisit` `docs/decisions/decision-ceremony.md` | `:612` (prevention first, the record a sealed split truth, the broken-record response profile-set with canonical the full handling) and `:614` (a user's dedication made in ceremony) | nothing |
| DU2 | `revisit` `docs/arcs/key-custody-arc.md` | `:614` (`KC84` generalized from succession to every capability a user is allowed; the user as its own access verifier, a row), `:612` on `KC74`, and FD-72's surfaces homed in this arc (AU1's share); from `.planning/ENCRYPTION-MAP.md` §Memory, 2026-10-03: the service compartment kind (`records/author-calls.md`, the service row), a design row for the outer layer, the register vault and the masked window beside `KC62`, and `:589` answered as session keys in registers and nothing of any bundle | DU1 |
| DU3 | the decision superseding `docs/decisions/decision-grade-factors.md` (GS2) | `:607`, `:615`, `:616`, and the two senses of factor | GS1 |
| DU4 | `docs/definitions/permission-model.md` rewritten against the capability and user model goal, once that goal opens | the goal-open after Q4 to Q7 |
| DU5 | ledger-lint check R misreads a cell that lists four names beside four citations (`docs/arcs/parts/key-custody-KC82.md:99`: it pairs `secret-wipe` with `:21`, and the cell's `:45` is right). A tool fix | nothing |

## Two lanes, from 2026-10-03

The author, 2026-10-03: *"Dont worry about this one in going to have one agent working on dispatching everything pre crypto while this track is going to center back on crypto itself"*. One session dispatches everything before crypto, the type-level half of the capability and user model among it (`.planning/CAPABILITY-USER-MODEL.md` Q6). This session's track centers on crypto: `crypto-primitives`, FD-72's primitive set, and the crypto side of `key-custody`. Each lane keeps one agent live at a time and commits by pathspec.

## The optimization story (appended 2026-10-03)

The author, 2026-10-03: *"Need to expand using crypto to verify crypto, using crypto to cache crypto faster at different levels, etc. Can i have you inspect optimization story? we should have a very high cieling. Dare i say a lot better than c just because of how we csn relayer primtives and abuse type systems and precomp"*. This opens the precomputing discussion the author held on 2026-09-29 (`.planning/DISPATCH-QUEUE.md:50`).

| # | run | serves | waits on |
|---|---|---|---|
| CO1 | **Returned 2026-10-03: `.planning/CRYPTO-OPTIMIZATION.md`, 460 lines. Thirteen measured numbers in the whole tree, one self-hosted ratio against gcc (`str-eq`, 3.4x), no crypto ratio against C, every ops-per-byte figure estimated. Q1 to Q5 for the author. Agent cost about 340k tokens.** the optimization story inspected against the tree's measurements, a read-only working file `.planning/CRYPTO-OPTIMIZATION.md`: the levers by level, crypto verifying crypto, crypto caching crypto, the ceiling against C with what is measured and what is claimed, and what each lever needs to be real. Reviewed with the author in session. The author on the per-byte claim, the same day: *"tuned c is the per byte max anyway thats like literally the whole specialization throwing away everything else"*, so parity at the primitive is the ceiling for everyone and the system-level claims are where the tree pulls ahead | emitted speed, crypto | nothing |
| DU6 | the stale statements CO1 found: `.planning/CRYPTO-MODEL.md:496` and `.planning/CRYPTO-TRANSLATION.md:64` say `E189` is unbuilt and the 5-limb form unavailable, and `mulhi`, `mulhu` are bound at `lib/prelude/prelude.chiral:73-74` since 2026-09-09; `docs/goals/emitted-speed.md:211`, `:284-288` and `docs/benchmarks/OPT-CANDIDATES-2026-09.md:296-297`, `:349` count 15 constructors where the sum has 16; FD-57 cites the lift call at `records/author-calls.md:117`, which is `:118` and ruled. One `doc-audit` per file | nothing |

## The stranger seam as problems (appended 2026-10-03)

| # | run | serves | waits on |
|---|---|---|---|
| CS1 | **Done 2026-10-03, CP-08: RESCOPE. Seven rows restated as problems in place, `K40` to `K43` opened (shares over disjoint routes, key distribution through a relationship, binding a key to a name, the relay question), core 32 rows and seam 11 listed at `docs/arcs/crypto-primitives-arc.md:621-670`, research KS1 to KS7 at `:576-584`. The run gave cold contact no research row, on the author's words; reversible.** `revisit` [[arcs/crypto-primitives-arc]] against `records/author-calls.md:627`: the stranger-seam rows become problem rows with candidate solves and the research each owes; the roster is grouped as the core (the permutation, entropy, XOR and a pad, Poly, Shamir, the custody interfaces) and the stranger seam, linkable per profile; the relay question rostered | crypto, the reach model | nothing |
| CS2 | the research rows KS1 to KS7 (`docs/arcs/crypto-primitives-arc.md:576-584`), one `research` run each, serial. Order from the author, 2026-10-03, *"Alright fine spec kem and pake under this lense"*: KS5 **(done 2026-10-03, FD-74: a symmetric PAKE is black-box impossible; five KEM-based compilers, one IETF draft, every efficient route ends at ML-KEM; no efficient construction has a quantum-oracle proof; constant time on every password step; nine open items for `K12`'s design)** first, then KS1 (relays), KS2, KS3, KS4, KS6, KS7. Then `element-design` on `K12`, `K7`, `K10`, `K25` under the lens: once per pairing, on stall-class devices, off the message path, the PAKE first and cold contact second | crypto | CS1 |
| DU7 | the amendments CS1 found owed outside the arc: `.planning/REACH-MODEL.md:509`, `:510`, `:518`, `:521` assume public-key work at every pairing and ceremony and hold no row for shares, MAC tokens or key binding; `:528` says egress is blocked; `native-protocol/N1` (`:60`) and `N4` (`:63`) assume a public-key handshake per link; `key-custody` holds no pairing row; the relay model has no home beyond `K43` | revisits, one per file |
| CO2 | **Done 2026-10-03, CP-09: RESCOPE. Requirements 5 and 7 amended (the 4 KB floor, the wire gate, per-layer and per-hop costs stated); `K44` to `K49` opened; `K2`, `K14`, `K19`, `K24`, `K29` widened; twelve measurements owed at `docs/arcs/crypto-primitives-arc.md:732-761`; research `KO1` to `KO7` at `:770-776`. Drift worth knowing: on an unlinkable route a hop costs an open, a payload peel and a hash (reach §12), and the keyed snapshot saves nothing at f[1600] for short inputs.** `revisit` [[arcs/crypto-primitives-arc]] against `records/author-calls.md:628` and `.planning/CRYPTO-OPTIMIZATION.md`: the 4 KB floor into requirement 5, the wire budget into requirement 7, and the optimization levers as rows with their security conditions: precomputed keyed states and cached working keys (secret, in custody), public precomputation at compile time, verification cached as tags (binding object, verifier identity and version, epoch, use; dying with the epoch; never outranking the original's rung), multi-stream and hardware representations under the differential, layer and hop costs as stated numbers; and wire erasure by quantity 0, the author's 2026-10-03 question *"Yknow how like procedural generation exists? Howcome nobody used that to optmize a communication protocol to minimize amount on wire"*: a message field that is a total pure function of state both sides provably hold is erased from the wire and re-derived, the membrane, totality and the differential making the derivation safe, the entropy floor and divergence its limits; and plaintext-layer minimization, the author's 2026-10-03 clarification *"pre-send, computer minimizes the size of the content, sends, and the content is re extendended at the reciever computer"*: type-derived packed encoding, marks as the shared dictionary, a deterministic shared predictor as a profile choice, all before the seal and inside the domain, with compression contexts typed by secrecy label so the CRIME shape has no spelling; per-program generators named by mark, total and pure, their expansion bounded by the mark's size before a byte is accepted; padding to typed size classes as the answer to length leaking content (the author, 2026-10-03: *"if we write the internet protocol we can make different generators used by different programs and also compress before encryption and send"*). Serial, after KS5 | crypto, emitted speed | KS5 |
| CO3 | the research rows `KO1` to `KO7` (`docs/arcs/crypto-primitives-arc.md:770-776`), one `research` run each, serial, when the author picks the order; `KO1` (the cache law's precedent) is what every cache row cites. Each run has cost 150k to 450k tokens this session | crypto | the author's pick |
| CO4 | the `K2` design audit reads its widened cell (`docs/arcs/crypto-primitives-arc.md:203`), since the draft design of 2026-09-23 predates it | crypto | nothing |
| FF1 | **Done 2026-10-03, FD-75: a partial fit. A per-key budget removes the chosen-input attacks and not the expansion attacks, which need no chosen input; a floor on expansion rounds; two carriers the section named do not exist; speeds pinned. `.planning/ENCRYPTION-MAP.md` corrected from it. Cost over 400k tokens.** `research`, dispatched 2026-10-03 on the author's *"honestly dispatch research and expansion of this right now i want to see how good a match this shapes up to be"*: Farfalle against this tree's carriers. The construction and its published limits; each published attack and what it needs (data under one key, chosen structure, rounds, the rolling function); degree and trail bounds per round count; re-keying and data limits as a design tool (fresh re-keying, ISAP, AEAD limits); published speed; random access to the expansion for the masked window; which carrier removes which precondition and what remains. One FD row, then the session expands `.planning/ENCRYPTION-MAP.md` §Two tiers from it | crypto, `crypto-primitives/K19` | nothing |
| SM1 | `goal-open` for the author's aim of 2026-10-03, quoted whole in `.planning/ENCRYPTION-MAP.md` §The aim this map is sized against: a full system in 256 MB of storage, small in every category, scriba as the terminal, the canvas viewer in the browser's place, shrednet for communication, storage that compresses without loss and churns little. Check `docs/goals/own-web.md`, `native-stack.md`, `display.md` and `self-hosting.md` first for where the repo already states it The goal's first principle, from the session of 2026-10-03 and the author's *"our goal is to actually fully use the semantic. There's quite a few axis to shrink which should add up"*: store the generator and the surprise. A value is held as a generator named by mark, the corrections to it and its certainty, in three kinds: derivable, predicted with a correction, and raw. The axes: capture as an estimate, prediction across time and across space, a recipe for grain and texture, programs for what is rendered, names and structural sharing, packed typed values, and heavier predictors as a small factor on top. Two tiers of compute: a light predictor live (24 cycles a pixel at 1080p60 and 7 at 1440p120 on one 3 GHz core, arithmetic), a heavy one in the background that re-stores smaller and leaves reading light. No size is claimed before a mini version is measured on raw frames. Pinned evidence: `records/findings.md` FD-77 | the author's aim | the author's word to open it |
| SM2 | **Research run done 2026-10-03, FD-77 (181k tokens, 28 tool calls): about 20 to 30% per codec generation; the fast AV1 decoders are 66 to 78% assembly; rav1d about 5% slower than dav1d on the same assembly, Wuffs faster than C; learned codecs desynchronize on floating point and the fix is integer arithmetic; ZPAQ has carried its decoder in the archive since 2009. No source ties compression ratio to language or modularity. Owed: lossless audio and video ratios, RVC, Structured Audio, Daala.** later, outside the crypto track, the author 2026-10-03: *"later on outside of this eventually i also want to cover video codecs and etc ... if we can provide better primitives and modulate better using primitives for our own interpretation we should have a much higher cieling"*. A `research` run first (the best published codecs by compression and by quality, how they are built, the modular precedents: MPEG reconfigurable video coding, MPEG-4 structured audio, integer networks for learned codecs), then a goal. The session's answer of that day was from memory and unpinned | the author's aim (SM1) | the author's word |

## For a new session, 2026-10-03

Orient from `.planning/protocol/dispatch.md`. Then, for the crypto track:

1. `.planning/CRYPTO-COVERAGE.md`: every attack surface beside what covers it, its state, what is left, the open author calls and the runs owed. Start here.
2. `.planning/ENCRYPTION-MAP.md`: the design worked with the author on 2026-10-03: what is sealed with what and when, memory with no clear byte in RAM, services and their classes, storage, sharing and revocation, the sizing rules, what each level costs, and the aim it is sized against.
3. `records/author-calls.md:607` to `:639`: the rulings, each with the author's words.
4. `.planning/CAPABILITY-USER-MODEL.md` and `.planning/CRYPTO-OPTIMIZATION.md`: the two inventories, their questions ruled or registered.
5. The arcs' resume sections: `docs/arcs/crypto-primitives-arc.md` and `docs/arcs/key-custody-arc.md`, each revisited last in this session (rows CP-08 to CP-10, KS-61 and after).

The author asked that calls go one at a time, each put with substance and worked in session, and that anything about the outside world be searched and pinned before it is asserted. Research runs carry two or three questions and a hard stop. The size goal waits as SM1 with its first principle written on the row.

| # | run | serves | waits on |
|---|---|---|---|
| DW1 | **Done 2026-10-03, CP-10: RESCOPE. Requirement 3 on the machine's stages at f[800] and f[1600], rung 5 on arrangements, `K19` the 12-round duplex with its margin, `K5`, `K22`, `K27`, `K28`, `K3`, `K4`, `K45`, `K46` restated, `K50` the commitment opened, `K26`'s construction open with research `KM1`, a resume section at the end.** `revisit` [[arcs/crypto-primitives-arc]] against `:621`, `:637` to `:639`, FD-75 and the arc's own ladder ruling (KR-L folded in): the ladder on the machine's stages, rung 5 re-scoped, `K19` as the 12-round duplex, `K5`, `K22`, `K27`, `K28` restated for the name and the commitment and the tag rule, the wide-block row's construction with Farfalle out. Dispatched 2026-10-03 | crypto | nothing |
| DW2 | **Done 2026-10-03, KS-62: RESCOPE. `KC85` to `KC94` opened (the service compartment, the outer layer, the classes, the measured key chain, the vault and masked window as a proposal, sharing, revocation, the user as a verifier, two research rows), ten rows amended, a resume section. One fork inside `:634` registered as its own row. Owed from it: a revisit of `docs/goals/key-custody.md`, which names no service and no outer layer (DW4).** `revisit` [[arcs/key-custody-arc]], queue row DU2's scope with `:634` to `:636`: the service compartment kind and the four classes, the outer layer, the register vault and the masked window, sharing and revocation, `:589` answered, `KC84` generalized by `:614`, `KC74` under `:612`, `KC39` and `KC47` closed by `:617`, `:619`, `:591` | key custody | DW1 |
| DW3 | **Done 2026-10-03, KS-63: AMEND. The dedication generalized in place, an "Amended 2026-10-03" section appended (`docs/decisions/decision-ceremony.md:191-327`). DU1 and DU2 are discharged by DW2 and DW3.** `revisit` `docs/decisions/decision-ceremony.md`, queue row DU1's scope with the service classes | key custody | DW2 |
| DW4 | `revisit` `docs/goals/key-custody.md` against `:634` to `:636` and KS-62: the goal names no service and no outer layer. Owed, left for the next session | key custody | the author's word |

## The calls of 2026-10-03, pre-crypto lane, and what they leave owed (appended 2026-10-03)

The author, 2026-10-03: *"Lets continue calls so we can integrate calls into docs in full afterwards"*. Every ruling is in its `records/author-calls.md` row; these are the tracked texts that do not yet carry them. Serial, one run each, after the calls.

| # | run | carries | waits on |
|---|---|---|---|
| CI1 | `revisit` `docs/arcs/parts/enforcement-N10.md` (Q5 to Q7) and `enforcement-N11.md` (Q5); `N10` then to its design audit; [[goals/enforcement]] condition 5 counts no exception bucket | `:545` to `:548` | nothing |
| CI2 | `revisit` `docs/arcs/parts/enforcement-N49.md` Q10 and its residue entry; the capability that gates a change to a test requirement goes to `tool-authority/TA14`'s revisit as a seam | `:625` | nothing |
| CI3 | `revisit` `docs/arcs/parts/surface-syntax-SY6.md` against (c) and the spelled-width ruling; roster rows for the `Bits n` family (kernel, lowered by `lowering-and-emit`), shaped bit vectors, typed byte order, and a secrecy label on bits after `GS2` | `:626`, FD-76 | nothing |
| CI4 | `revisit` [[arcs/enforcement-arc]]: requirement 7 widened to translations, `N13` Q3, `N36`, `N43`'s first precondition, a row for the promotion and commit gate | `:552`, `:553`, `:556` to `:558` | nothing |
| CI5 | `revisit` `docs/arcs/parts/enforcement-N16.md` Q1 | `:542` | nothing |
| CI6 | `revisit` [[arcs/checker-core-arc]]: rows for sized types and lexicographic measures beside `CK22`; the evaluator core's totality posture once ruled | `:555` | nothing |
| CI7 | `revisit` [[arcs/memory-discipline-arc]] against the region ruling (`E22`, `E41`, `SU15`, `SU16`), the allocation gap, and FD-78's twelve categories once the author sorts them | `:74`, `:119`, FD-78, EN-45 (the ten classes landed `996a75f`; their roster rows are owed) | nothing |
| CI8 | `revisit` [[arcs/substrate-floor-arc]]: `SU17` unblocks on a stack bound per profile | `:564` | nothing |
| CI9 | the shorthand schema's design under rules 1 and 5, then the `E154` revert row after mangling and an ambiguity refusal | `:115`, `:121` | nothing |
| CI10 | `docs/decisions/decision-inspiration-policy.md` amended by addition; one `research` run per VERIFY caveat | `:116` | nothing |
| CI11 | `revisit` [[arcs/file-types-arc]] rows `M3`, `K6` against the entry in the profile and the five kinds | `:561`, `:563` | nothing |
| CI12 | a phase-2 goal's rows for dependent records (`E48`) and `F64` (`E153`); the float determinism research first | `:555` | the float research |

## The crypto register sweep (appended 2026-10-03)

The author, 2026-10-03: *"first we are going with poly for quite a bit"*, then *"We're going to continue calls and making sure we're actuallty covering all calls (crypto only)"*.

- **Ruled.** ChaCha20 and Poly1305 stay and are used for a long first stretch (`records/author-calls.md:80`), beside the one machine of `:639`.
- **Registered.** Ten crypto forks that lived only in `.planning`, the arcs and FD-74, at `records/author-calls.md:657` to `:666`. The carrying lane's notes sit on the rows the other lane reviewed at `47c7b1b`, and `:629` to `:633` are reviewed.
- **Where the walk resumes.** `.planning/CRYPTO-COVERAGE.md` §The call census holds all 36 open calls in the order they go to the author, one at a time. First: `:78`, the width, ⚑ ruled 2026-10-03, f[1600] alone. `:661` ruled 2026-10-03, no small members. Next: `:660`.
- **Stale in this file.** §Owed to the author still lists the `CRY` band, which `records/author-calls.md:69` answers: bands are advisory and the arc mints the next free number.
- **Research the walk waits on**, one run each on the author's pick: `KC9` for `:582`; `KC3` and `KC94` for `:589`, `:600` and `:662`; KS7 for `:659`; KS1 for `:665`.
| CI13 | `research`, the coverage map: every [[bug-classes]] section and FD-72's authenticity surfaces mapped onto CWE-1000's ten pillars and onto STRIDE, each pillar read empty, thin or full, ending in a list of unplotted axes with their pillar. Asked for by the author 2026-10-03. The run states how full each pillar is, whatever the result | [[goals/enforcement]] condition 1 | the termination research (the `TP` run) |
| CI14 | `research`: per-step cost, bounding and projecting it meaningfully, for `:654` part (3): static resource analysis by type (automatic amortized resource analysis, RAML), cost semantics, worst-case execution time analysis, typed time bounds in reactive languages (RT-FRP and kin, which FD-80 could not reach), and how a projected bound is checked against a measured run. The author ruled it as important as termination itself | [[goals/enforcement]] condition 1, `:55`, `:564` | CI13 |
| CI15 | rows for `:654` parts (1) and (2): `checker-core/CK22`'s landing with its counted partial list, and a productive-process form with its stop branch, by one `revisit` of [[arcs/checker-core-arc]] after FD-80 | `:654` | nothing |

## The width ruled (appended 2026-10-03)

`records/author-calls.md:78`: Keccak-f[1600] alone on every target, and the author's goal that an 8-bit device run it, slower. The call walk resumes at `:661`.

| # | run | serves | waits on |
|---|---|---|---|
| CW1 | **Done 2026-10-03, CP-11: RESCOPE, with FD-83 as its research. Twenty lines amended in place, the ladder on f[1600] alone, `K51` (the byte-wide form), `K52` (the state in place) and `K53` (a narrow-word target) opened at `docs/arcs/crypto-primitives-arc.md:936-938`, what the 8-bit goal still owes at `:960-971`. Rungs 1, 2 and 4 wait on `:661`.** `revisit` [[arcs/crypto-primitives-arc]] against `records/author-calls.md:78`: requirement 3's ladder at the one anchor, f[1600], where CP-10 left it at f[800] and f[1600], with `K16` and `K24` on that anchor; `K14`'s candidates gain a byte-wide form for an 8-bit target; a state updated in place, through the linear sponge state `K4` and `K19` decide; `K13` states a target whose word is narrower than the language's integer; `K2`'s draft design read against one width. One `research` question goes first or with it: published code size, RAM and cycles for Keccak-f[1600] on an 8-bit CPU, pinned | crypto | nothing |
| CW2 | `revisit` [[arcs/lowering-and-emit-arc]] against `crypto-primitives/K53` (`docs/arcs/crypto-primitives-arc.md:945-958`): lowering the 64-bit integer to a narrower word, and a backend beyond x86-64, where `lib/lowering/` holds one machine encoder. That arc is the pre-crypto lane's | the 8-bit goal of `records/author-calls.md:78` | that lane |
| CW3 | queue row CO4 widened: the `K2` design audit also reads `docs/arcs/parts/crypto-primitives-K2.md` against one width, since the draft names f[800] once | crypto | nothing |

## Owed to the crypto lane from the enforcement session (appended 2026-10-03)

Raised in the enforcement session's review of `.planning/ENCRYPTION-MAP.md` and `docs/definitions/secure-datum-model.md`, on the premise the author set: the target is the chirality OS, keys are whole only inside a ceremony, so a device reaching memory is hardware abuse. One run each, by the crypto lane.

| # | owed | kind |
|---|---|---|
| CL1 | the masked RAM window reuses keystream when a line is overwritten, so two snapshots of one line give the XOR of its two plaintexts; a per-write version enters the mask. Asked for by the author as a doc fix to the map's §Memory and the secure-datum model | doc fix |
| CL2 | side-channel security as its own ask: timing, cache and power channels on the crypto and on the critical sections, against co-resident programs as well as hardware, beside the constant-time judgment `records/author-calls.md:660`. Asked for by the author | research, then a row |
| CL3 | performance held for re-approach: the cost of sealing per cold line and per layer is unmeasured, and is re-approached once caching and the typed handling of encrypted pieces are fleshed out enough to measure and optimize. Asked for by the author, who expects the crypto to be most of the load once the rest is optimized | note, then measurement |
| CL4 | the storage sorter, the author's direction 2026-10-03: *"it would be a sorter with its own interpretation of storage to use as an interface checked separately"*. One component owns layout behind `put` and `get` by name, writes only full uniform sealed blocks under sealed resolution, and is judged by its own verifier; owed: compaction that looks like ordinary traffic, crash consistency joined to the rollback tree (`records/author-calls.md:619`), deduplication within a compartment (`:635`), the resolution map stored in the same blocks, and whether memory pools share it. ⚑ *Refined by the author the same day: system space and storage space are separate regions, storage being pictures, video and for now games, so large moves in storage never resort the system region; the system is tiny, so the full sorter and its rearrangements cost little there, and the region sizes are the one thing size may reveal. The session's reading for the author to veto: storage is coarse fixed sealed chunks under sealed resolution; the count of chunks written between two snapshots stays visible in the canonical profile, a steady rewrite rate an option; game code takes the code-integrity path wherever it is stored; which region a file goes to is typed.* ⚑ *Settled with the author the same day for the storage region: no padding and no steady rewrite for media; sizes round up to a geometric class, the Padmé shape, so exact size leaves the picture ⚑ *corrected by FD-85: Padmé's worst overhead is 11.11% and it keeps a size to within about 2% at 1 GB, not to an order of magnitude; only power-of-two rounding or a coarser base leaves the order of magnitude alone, and which the storage region takes is put back to the author*; ⚑ *ruled by the author after FD-85: storage rounds to powers of two, since its slack is free space and costs nothing real until the disk is nearly full, which leaves only the order of magnitude; the wire takes Padmé, its overhead at most 11.11% of real bandwidth and a size kept to about 2%*; the slack is left as free space, which is sealed noise and indistinguishable, so the rounding stores nothing and only weakens for the newest writes when the disk is nearly full; stronger hiding is an opt-in profile. The same rounding rule serves the wire's size classes (CL5, `K49`).* ⚑ *The owed items worked and accepted by the author the same day, the design the session's; outside designs named from memory, to pin before rows: **crash consistency** by copy-on-write, sealed blocks never overwritten in place, an update writing new blocks, then a new root, then the swap, so one keyed tree carries crash safety, the rollback check of `records/author-calls.md:619` and a fresh version per write (no keystream reuse on disk); recovery accepts a root at the unlocker's counter or one ahead, and the counter moves only after the device confirms its flush; commits are batched. **Deduplication** within a compartment (`:635`) is a second reference to existing blocks found by keyed mark, freed by a sweep from the current roots inside the sorter; that a duplicate adds no blocks is the accepted leak. **The resolution map** is the tree's interior nodes, block-sized and sealed like any block; the root's slot at boot is derived under the navigation key and rotates among a few candidates.* ⚑ *Flash history, settled with the author the same day after the inline research: flash keeps old physical copies (Wei et al., FAST 2011), and they are sealed blocks, bulk ones carrying no meaningful information and system ones hidden, padded and moving, so the history says nothing about content; deniability of hidden data is not a goal, so no sequential-write requirement is laid on the sorter. What the history does reach is deletion: an old sealed copy and its old wrapped key persist, and come back if the parent key is ever obtained later. The session's reading, kept for the author's veto: deletion is key destruction with the parent's key rotated and the siblings re-wrapped, the shape of the revoke ruling at `records/author-calls.md:636`.* ⚑ *Agreed by the author after FD-85: on flash an old wrapped key is itself a stale copy (Wei et al., FAST 2011), so deletion rotates every key on the path up to one that was never written to flash, the storage root held in registers or recombined in a ceremony.* Prior art to pin first | research, then a row |
| CL5 | the wire's useful padding, the author's direction 2026-10-03: *"for wire stuff i already wanted to pursue useful padding where we just kinda shove things together to fixed packets and handle on either side ordering"*. Streams packed into fixed sealed packets, per-stream order inside the seal; owed: a send deadline against fill, parity as filler against coupled loss, a typed scheduler, volume under a fixed rate or cover, sequence numbers erased by `K47`. Beside `K48` and `K49`. ⚑ *The owed items worked and accepted by the author the same day, the design the session's; outside designs named from memory, to pin before rows: **latency against fill** by the send clock when cover runs, each tick sending what is ready, else a deadline per traffic class typed on the stream; **coupled loss** by interleaving each stream across packets with parity in the free space (erasure codes); **scheduling** by a fair-queuing discipline with priority classes from the stream's type, a component checked on its own like the sorter, starvation-freedom a checked property; **volume** by geometric rate classes, the storage rounding applied to time, constant-rate cover an opt-in; **sequence numbers** as a short truncated counter inside the seal, full erasure by `K47` kept for links known reliable (`KO4` researches the truncated form).* Prior art to pin first | research, then a row |
| CW4 | **Done 2026-10-03, CP-12: RESCOPE. The gate at f[1600] written as ten checks with pins and mutants (`docs/arcs/crypto-primitives-arc.md:991-1148`), rungs 1 and 2 withdrawn, `K37` held, 27 lines amended in place, LIM-24 the limit. Requirement 9 appended after it by the session: guarantees by signature, minimums by profile.** `revisit` [[arcs/crypto-primitives-arc]] against `records/author-calls.md:661`: the ladder's rungs restated at f[1600] with no small member, the replacement gate written out check by check with its pins, requirement 2 and `K2` without a width index, `K16`, `K24` and `K37` restated, the limit on bijectivity named. Then the design parts `crypto-primitives-K1.md` and `-K2.md`, drafts of 2026-09-23, read against one width with no index | crypto | nothing |
| CW5 | **Done 2026-10-03, CP-13 and CP-14, both AMEND: each design stands at one object, Keccak-p[1600, nr] at 12 and 24 rounds, and is ready for its DESIGN audit. Ascon-p ruled out at `records/author-calls.md:667`.** `revisit` the design parts `docs/arcs/parts/crypto-primitives-K1.md`, then `-K2.md`, each against `records/author-calls.md:78` and `:661` and its amended roster cell, one run each; then `K2`'s design audit (CO4, CW3) | crypto | nothing |
| CW6 | `revisit` [[arcs/crypto-primitives-arc]] against its requirement 9: each roster row read for its four placements and its profile minimums, the Coverage column added; owed a published 12-round duplex vector pinned in `K24` before `K19` is gated | crypto | the grade decision (GS2) for the carriers' names |
| CL6 | code on the CPU reaching the key registers, ruled by the author 2026-10-03 as rows taken to enforcement, not statements: *"I think we need to ratify pre-mints so these actually end up enforced"*. Three rows through design, audit and mint: `key-custody/KC62` (the register root's obligations, pre-mint today); a new row beside it, register custody made exclusive, a check refusing any module but the custody module that emits key-register access, with a gate and a run mutant; a new row for machine code verified on the CPU, verified immediately before trust by a typed witness, sensitive code run from a fresh seal, restored on mismatch, split verifiers, changes only through a ceremony, its home key custody unless the author places it with the boot and code floor. The named limit, the author's: code put on the CPU below the OS can read any register, and nothing in software answers it before the chirality machine's own silicon | rows, then design | the author's placement of the third row |
| CW7 | **Done 2026-10-03: both PASS (`6fe4da9`, `228a748`). `K1`'s translation written and audited at TRANSLATE level, PASS, `docs/translations/keccak-p.md` `current`, 130 citations. `K2`'s mint waits on the author's word: it writes the shared catalog and ledger, and a subagent's mint attempt was refused by the harness.** `pipeline-audit` DESIGN on `crypto-primitives/K1`, then on `K2`, one run each | crypto | nothing |
| CW8 | left by CP-14, for the arc's next revisit (with CW6): the row that carries requirement 2's capacity refusal, since the module takes no capacity; a row that builds the step inverses the gate's check 7 runs; and who evaluates the build-time constants, `.planning/CRYPTO-OPTIMIZATION.md` Q1, the open call at `records/author-calls.md:629` | crypto | `:629` for the last |
| CW9 | `element-design` on `crypto-primitives/K47` (wire erasure), then `K48` (minimization), read for a slow, lossy radio link. The author, 2026-10-03, on shrinking what is sent over the wire with the Keccak-f[1600] primitives: *"i know we need to fully outline that mechanism anyway"*. The design states the bytes on air per packet: the packed payload, the tag under `records/author-calls.md:637`, and the few counter bits a lossy link needs so an unsent nonce survives a lost packet; and what pairing costs on air against pairing off it. Ascon-p stays as ruled at `:667`; the author reopened it as a question the same day and the session's answer is that the permutation changes no byte on the wire | crypto, the reach model | the design audits (CW7) |
| CL7 | memory protection, canonical, settled with the author 2026-10-03 after the session's inline research (sources owed a pinned `FD` row, run CL9). Everything in memory is sealed TRESOR style, resolution included (the name-to-location mapping, `key-custody/KC81`, the map's `M5`, renamed from navigation); sizes are rounded to classes; positions move on a standard schedule, not on every access. No all-memory ORAM, canonical or required: its measured cost in hardware controllers, about 30x latency per access, over 100x bandwidth, half of RAM reserved, is paid against a bus watcher the author's premise makes silicon abuse. What carries the residue is a type rule: **no memory address is computed from a secret**, the secrecy label refusing secret-dependent indexing as it refuses secret-dependent branching, one rule with the constant-time judgment (`records/author-calls.md:660`, CL2); a lookup that must be keyed by a secret uses an oblivious structure for that lookup alone. ORAM in a memory controller is a chirality-machine item | rows, then design | CL9 |
| CL8 | the padding primitive, worked with the author 2026-10-03: a value has an outside view, a size class, and an authorized view, the real type, the padding a quantity-0 part with no runtime presence. Realized by packing into uniform sealed blocks under sealed resolution in storage and memory (nothing stored for the slack), and by derived or useful filler on the wire (CL5). One geometric rounding rule serves storage, memory and the wire's size classes (CL4) | a row, then design | CL9 for the rounding rule's pins |
| CL9 | `research`, pinning what the session read inline on 2026-10-03 for CL4 and CL7: Path ORAM, the hardware ORAM controller and Path ORAM design-space measurements, Flat ORAM, Wei et al. on erasing flash, the multiple-snapshot attack, write-only ORAM (Blass et al.), DataLair, and Padmé's rounding bound | one `FD` row | nothing |
| CW10 | `element-design` on `crypto-primitives/K3`, the sponge and duplex translation, where hashing starts; then `K4`, the sponge module (hash, any-length output, key derivation); then `K19`, the 12-round duplex | crypto | nothing for `K3` |
| CW11 | carried from the audits, for the author or the other lane: the owner of the 64-bit rotate, which the `Bits n` family of `records/author-calls.md:626` owes and no arc rosters; whether an erased index over a closed sum lowers, so the round count can refuse all but 12 and 24 (`K2` measures it at spec); FIPS 202's export-control duty, a possible records row | crypto, the pre-crypto lane | the author |
| CL10 | rung 1 on a host OS, ruled by the author 2026-10-03: *"Basically we accept that rung 1 is weaker but still implement as much as we can and in a way that when we reach self host stage the extending is straightfoward to plug in"*. At rung 1 a host kernel saves registers to RAM, critical sections cannot disable interrupts and debug registers are out of reach, so register custody is unavailable; sealing at rest and short plaintext windows stay. Everything that runs at rung 1 is built behind the custody interface `key-custody/KC62` already writes complete so a debug-register or a secure-world implementation can meet it, and the chirality OS's implementation plugs in behind the same interface. The session's reading, for the author's veto: the rung grade (`records/author-calls.md:616`) names which implementation a profile runs, so a value whose type requires the OS rung's custody does not type-check under a rung-1 profile and no rung-1 claim exceeds what it delivers | rows, then design | nothing |
| CL11 | device writes into what the hardware reads directly (code, page tables, interrupt tables, device rings), ruled by the author 2026-10-03: *"cpu + ram (any) is the security goal for something running only chirality or only chirality with gated opaque drivers. So without iommu guarantees are a hard priority before iommu"*. `docs/definitions/secure-datum-model.md:4`'s premise stands, no IOMMU relied on; the guarantees are built to hold on any CPU and RAM first, and the IOMMU is a later independent layer. The session's candidate shape, for the research run CL12 to test: sensitive code loaded from its seal immediately before use into a location derived under a key, verified in the section that runs it with interrupts off, so a device must hit an unknown target inside a short window; the page tables covering that code verified at entry; gated opaque drivers confined to their own rings ⚑ *Settled by the author after FD-87 and FD-89, which found no software-only defense that stops a device's write and refuted the session's moving-target bound as stated: "you cant prevent you can only handle impact as best as you can ... Split shares, encrypt, and hide resolution, and you have a really high difficulty requirement for successful forgery once you abuse all that you have for detection and response (self healing). It's about yes you cannot stop a dma write but you can have such a system forgeing a real mystical write is ridiculously hard because there is so much self verification and splitting of truth going on that you're basically guaranteed to be detected and just have your write dealt off and written over". Prevention of a device write is a named limit; the guarantee is on impact, `docs/definitions/secure-datum-model.md` §1's exponential cost. The session's reading, for the author's veto: a forged write into sealed data fails its tag on use, disagrees with the split copies and is restored from the versioned copy; a forged write into code or page tables, which the hardware runs unchecked, can run once before verification sees it, so its reach is one layer's working key for one detection window (`records/author-calls.md:604`), after which self-verification restores the code from its seal and detection re-keys the exposed layer. The moving-target engineering of FD-89's four conditions is not pursued unless measured later.* | research, then rows | CL12 |
| CL12 | `research`: DMA writes on a machine with no IOMMU, against a TRESOR-style register-key design: TRESOR-HUNT and kin (a device patching kernel code to copy the key registers out), what any software-only defense has achieved (verification before entry, randomized code placement, self-checksumming code, software attestation by timing such as Pioneer and SWATT, PatchGuard and its bypasses, LKRG), what CPU caching does to a write that lands mid-section (instruction cache, TLB), and what stays undefended | one `FD` row | nothing |
| CL13 | `revisit` `docs/definitions/secure-datum-model.md` against the 2026-10-03 rulings, ruled by the author the same day: *"drop decoys, restate entropy stuff (its a more complicated model), 3 is correct, 4 just needs to add that we need to also use crypto and truth split to further reinforce the type system. multiple and crypto required to break in a way the program actually only gets performance benefits is the mindset"*. Four edits: (1) the chaff and decoy layer (`:84-86`) is dropped; (2) uniform entropy (`:81-83`) is restated as the shape model it is, sealed bytes uniform by construction, the rest being sizes rounded (CL4, CL7), positions moving, the readable header minimal, and the more complicated model the author names worked in that restatement; (3) navigation is renamed resolution, sealed TRESOR style, a snapshot defense, with secret-indexed lookups held by the no-secret-address rule (CL7); (4) the threat model states the author's premise, any CPU and RAM with no IOMMU relied on (CL11), the device-write gap and its shape, code on the CPU as the type system's axis (CL6), silicon abuse as the named limit, and adds that cryptography and split truth (`PRINCIPLES.md` §5) reinforce the type system, so a break needs several independent axes, cryptography among them. The author's mindset, verbatim above; the session's reading, for veto: each layer is arranged so the program it protects gains performance from it (verified-once tags, precomputed keyed state, sealed caches) and never pays for security in its semantics | doc revisit | CL12 |
| CI16 | `revisit` [[bug-classes]] against FD-81 and the author's two-axis rule (queue RE1's ⚑), ruled by the author 2026-10-03: the crypto column added now, and in the same run as FD-81's unplotted axes. (1) Every row gains a crypto cell: the primitive (seal, tag, keyed mark, register key, signature, none), the level (memory, storage, wire, code, cache, verdict, ceremony) and the state (owed, designed, built, none needed with its reason); a class with crypto owed and no site in `.planning/ENCRYPTION-MAP.md`, and a map site serving no class, are listed as residue for the crypto lane. (2) FD-81's unplotted axes enter as rows with owners and crypto cells, axis 24 (maintainability) ruled by the author 2026-10-03: *"maintainability is a methodology and bookkeeping and readibility problem so all that's relevant to bug classes would be like, error feedback upgrades and tools in chirality that replace git"*. So maintainability itself stays out of the list, its reason written at the scope line (`:11`), and two failure classes enter: error feedback that fails its reader (a diagnostic that misleads, or omits the cause or the site), owned by [[arcs/diagnostics-arc]]; and the failures a chirality tool replacing git must refuse (history altered, a change of unverifiable origin, a merge that loses a change silently), which no goal or arc holds today, so its owner reads unrostered. (3) Stale text found by EN-45: `:52` and `:87` read `E75` held by no arc where `enforcement/N28` holds it, `:74` cites `x64/mach.chiral:459` where the trap is `:461` | doc revisit | nothing |
| CW12 | **`K3` designed 2026-10-03 (`bc984b5`), `blocked` on `records/author-calls.md:670`, the commitment's capacity. `K2` minted as E205 (`d0cf2f8`). FD-86 pins the Keyak v2 specification, one Lake Keyak vector and the SHA-3 and SHAKE known answers.** Next, in order: `design-to-spec` on E205; `K3`'s DESIGN audit once `:670` is ruled; `translate keccak-sponge`, then `translate keyak` | crypto | `:670` for the audit and the sponge |
| CW13 | `research`, one question: what the Keccak team says of Keyak's standing today. FD-86 found Keyak removed from XKCP on 2023-09-13 (commit `3dcb0dd`), one published Lake Keyak vector, and no per-session vector file. The run pins why it was removed, what the designers recommend for a keyed duplex over Keccak-p[1600, 12] now, and whether a published successor arrangement exists. It bears on `records/author-calls.md:639`, which adopts the 12-round duplex as Keyak arranges it | crypto, `K19` | the author's word |
| CW14 | `research` for `records/author-calls.md:660`, held by the author 2026-10-03. The question, put so it can come back `no`: does sealing memory and resolving secrets into registers on use change what a constant-time rule must cover, beyond the classic three (no secret branch, no secret index, no variable-time instruction)? Three parts, hard stop: what published leakage models say an observer sees, and how verified tools state them; what register-keyed sealed-memory systems (TRESOR, RamCrypt and successors) are published to leak through access pattern and timing, with the attacks; how secret-indexed access is served and at what published cost. The session's own guess at an answer was written to the register and removed the same hour as ungrounded; the run starts from the sources and from no framing of the session's. It shares ground with `key-custody/KC3` and `KC94` | crypto, key custody | the E205 spec run returning |
| CL14 | `research`, a hypothesis that can come back no, from FD-87: does relocating the interrupt table, its handlers, the page tables and sensitive code on a period shorter than a full scan of RAM, with bus-activity detection that triggers a rearrange and a re-key, defeat a TRESOR-HUNT-class device in practice? Covers published re-randomization schemes with measured periods (Shuffler, TASR and kin), whether a device-raised interrupt reaches a section running with interrupts off, and BARM's limits. Asked for by the author 2026-10-03 | one `FD` row | CI16 |
| CI17 | the native cost analysis, `records/author-calls.md:654` part (3), settled with the author 2026-10-03 after FD-82 and FD-84, the design the session's: cost rides every arrow as a second grade beside the usage semiring, an additive count published as a monoid-graded effect (FD-84), in counted units, steps and heap cells, never seconds; bounds are stated over the sizes the termination work provides, termination and cost staying two structures that share them; integer loops pay from refinement potential in a linear logic, checked not inferred; inference where it reaches, hand-written bounds checked elsewhere, the rest marked unbounded and counted as a falling residue; a function argument carries its cost in its type, quantity 1 making a closure's cost sound. **The heap grade is peak live cells with release, not cells allocated**, settled when the author asked whether reclamation was a hole the design passed over: allocation consumes, in-place reuse of a dying linear cell carries its cost across (`memory-discipline/M3`), leaving a region returns its cells (`M2`, `M9`), the bound is the high-water mark; zeroing or sealing freed secret data (`M10`, FD-78's stale-data class) is charged to steps. So the cost grade and the reclamation rows (`M2`, `M3`, `M9`, `E22`'s allocator half) are designed together. Prerequisites first, owed by both: integer overflow refused (`docs/definitions/bug-classes.md:86`, overflow wraps silently today) and PRB-101 closed (`records/lenses/problems.md:1420`, a closure returned across a def boundary drops its captured linear value to ω). ⚑ *Seconds, ruled by the author the same day, option (a): a timing model per target kept in its `.profile`, mapping each counted unit to time on that processor, calibrated by measuring known programs on the real machine and stated with its measured error; a gate holds the projection for a benchmark set at or above the measured worst case, or the model is wrong; seconds are always shown as an estimate with its error band, the counted bound beneath them exact. FD-82: published timing analyses overestimate by 15 to 50% with caches. On the chirality machine's own silicon the model becomes exact. It serves the tool budget (`records/author-calls.md:55`) and the per-step budgets of `:654` part (2).* | rows, then design | CI18 |
| CI18 | `research`: cost analysis that returns resources, a question that can come back no: Hofmann and Jost's heap-space analysis with deallocation (2003) and its successors, how RAML and later AARA work bound peak live heap under freeing and in-place reuse, and any cost analysis over region-based memory | one `FD` row | CL14 |
| CL15 | the crypto residue EN-46 found between [[bug-classes]]' crypto column and `.planning/ENCRYPTION-MAP.md`: classes with crypto owed and no map site, `bug-classes.md:87` (FFI signature disagreement), `:402`'s memory half (a capability forged from a raw value), `:449` (the checker accepts a program that crashes), `:468` (type confusion), `:469` (a pointer forged from an integer), the git-replacement row, and in part `:416` and the weak-algorithm row's randomness half; map sites serving no class, M5 (resolution), W3 (a hop's key material), W7 (a message key, forward secrecy). Each gets a site or a class, or a stated reason | map revisit | nothing |
| CW15 | **E205 specced 2026-10-03 (`810a207`): step 1 buildable now, steps 2 to 5 wait on the `Bits n` family, which holds no roster row (CI3, the pre-crypto lane). The round count ruled (a) at `records/author-calls.md:671`.** Owed, in order: `revisit` `docs/arcs/parts/crypto-primitives-K2.md:450` against `:671`, then the SPEC's round-count lines; `pipeline-audit` SPEC on E205; then step 1's build | crypto | nothing |
| CI19 | the order of the error work, ruled by the author 2026-10-03: *"i mean everything about error feedback and error classes and errors as values. Needs test requirements to be very strict in the most effective ways we can provide. If we can do it as part of general enforcement so error stuffs arcs can be lined up after than we are in the shape im looking for"*. The test-requirement rows are built inside general enforcement first: `enforcement/N48` (each element's gates derived from its rules' premises, one negative fixture per premise), `N49` (each element's mutant set from fixed operators and one rule-disable per refusal site, reduced by subsumption, with equivalent entries gated by the capability of `records/author-calls.md:625`), `N11` (the witness that every gate has a run mutant, on every run), and the ENFORCED rung requiring M (`:549`). Only then do the error arcs run: [[arcs/diagnostics-arc]] (error feedback), [[arcs/errors-as-values-arc]] (the whole-tree conversion ruled at `:52`), and the error classes of [[bug-classes]] (`:450` the dropped error, the error-feedback row, the exceptional-condition row). The held errors-as-values runs (§Held from before the waves, `2e`, `2f`, `3b` to `3e`, `8`) wait on `N48` and `N49` built, not designed, so each converted boundary's done-condition is its derived gates passing and its derived mutants killed | ordering | `N48`, `N49`, `N11` built |
| CW16 | **`K3`'s DESIGN audit PASS 2026-10-03, 33 lines fixed in place.** Next: `translate keccak-sponge`, which waits on nothing. `translate keyak` waits on CW13, Keyak's standing, since its invariant core would rest on one vector with no intermediate states | crypto | nothing for the sponge |
| CW17 | `research`, asked by the author 2026-10-03 after FD-88 named three hardware leaks with no general software fix. The question, put so it can come back `no`: do the cost-raising moves this tree already uses against a memory-reading device (computing on shares, refresh, a budget per key, chaff, fixed cadence, short residency, sealing every write freshly) have published counterparts against silent stores, data-dependent prefetchers and frequency-scaling leaks, and what does each published counterpart cost and fail to cover? Three parts, hard stop: masking and threshold implementations against power-class leaks; whether sealed or randomized memory contents are published to defeat silent-store and prefetcher attacks; re-keying and trace budgets as a side-channel defence. Starts from the sources and from no framing of the session's | crypto, key custody, `records/author-calls.md:660` and `:662` | the author's word |
| CI20 | inlining pulled into phase 1, ahead of the crypto build, ruled by the author 2026-10-03, option (a): FD-49 measured a surviving step boundary at 5.43x against 1.14x when `gcc -O3` inlines the same Keccak factoring, and the crypto stack runs at many layers. Rows `emitted-speed/X10` to `X12` (`docs/arcs/emitted-speed-arc.md:36-50`) move into phase 1 with a type-driven policy, the session's design: a known function used at quantity 1 is always inlined, since it is never duplicated; quantity 0 has nothing to inline; a pure, total callee may be inlined, duplicated, reordered or precomputed, and once `CI17`'s cost grade lands it is inlined when its counted cost is below the boundary's; an effect in the row forbids duplication; the graded substitution `uscale` (`lib/typing/qtt.chiral:65-69`) is what an inline preserves; every inline is a value-checked rewrite judged outside the compiler (`records/author-calls.md:558`), so a bad inline refuses the compile | rows, then design | nothing for quantity-1 and pure-total inlining; `CI17` for the cost threshold |
| CI21 | reclamation's open half, ruled by the author 2026-10-03: *"dynamimc through careful static is the most faithful description of what we'd do. So basically a but fancy"*. Canonical reclamation is fully static, with no runtime collector and no reference counts: linear values freed or reused in place at their last use (`memory-discipline/M3`), phase-scoped values in regions freed whole under the `runST`-style seal (`M2`, `M9`), freed secret data zeroed or sealed by its secrecy label (`M10`, `GS2`). The session's reading of "dynamic through careful static", for the author's veto: what other systems handle at run time is decided statically here, sharing that outlives a phase moves to a longer-lived region by a checked transfer at the phase boundary (the copy-out `E82` already names), region polymorphism lets one function serve regions of different lifetimes, and each long-lived region's size is bounded by `CI17`'s cost grade, so the region leak MLKit met (from memory, `CI18` to pin) is refused at compile time. Reference counting is not in the canonical form | rows, then design, with `CI17` | `CI18` |
| CI22 | secure caching, ruled by the author 2026-10-03, (a) with (b): identical pure, total expressions are computed once and identical immutable values share one cell, automatically, the types proving the sharing unobservable; a pure, total function's results are remembered where `CI17`'s cost grade shows recomputation costs more than the lookup and the storage, with a per-function declaration able to override; an entry outside registers is tagged under the cache law (`crypto-primitives/K45`), bound to owner, verifier, epoch and use, and dies with the epoch; sharing across compartments needs a dedication, canonical a key and a dedication (`records/author-calls.md:635`); a lookup keyed by a secret is a secret-dependent address and falls under `CL7`'s rule, an oblivious structure or no memoization; results may be cached across programs under the mark of the function and its arguments on the same terms | rows, then design | `CI17` for the cost threshold |
| CL16 | `research`, for `records/author-calls.md:656` before it is put again, asked for by the author 2026-10-03: does sealing every byte in RAM, with resolution hidden, defeat speculative out-of-bounds reads (Spectre variant 1), a question that can come back no? Covers: speculation window length on current x86 and ARM cores against the cost of one unseal (a permutation call); whether memory encryption has been studied as a Spectre defense, and whether hardware memory encryption (SME, TME, SEV) leaves plaintext in the cache; in-CPU data-sampling attacks (MDS, ZombieLoad, RIDL and kin) and their mitigations, since sealing cannot reach registers and internal buffers; the cost of index masking (`array_index_nospec`) and of a speculation barrier. The session's reading to test: sealing is the canonical defense, index masking a near-free second axis, and the in-CPU leaks belong to the side-channel ask CL2 | one `FD` row | CI18 |
| CI23 | `research`, for `records/author-calls.md:55` before it is put again, asked for by the author 2026-10-03 under the session's four-kind split, which the run tests and may refute: (1) parity with the best published implementation for kernels (crypto, hashing, compression), (2) a multiple of an outside control for tools that have one (`prose-lint` against `mawk`, the matcher against RE2), ratcheting down, (3) a ratchet against the tool's own last promoted baseline for tools with no equivalent (the compiler, the checker, the ported gates), (4) an absolute latency per step for interactive processes, with the static peak-heap bound of `CI17` as the memory budget wherever it reaches. Covers: how performance budgets are set and gated in practice (regression gates against a baseline with a noise margin, benchmark controls), the published human response thresholds (the 100 ms and frame-time figures and their sources), measurement noise on a shared machine and what margin a ratchet needs to avoid false failures, and whether any project gates against an outside control | one `FD` row | CL16 |
| CI24 | the independence rule ratified by the author 2026-10-03 (`records/author-calls.md:641`), and the builds it needs marked on the roadmap: `docs/decisions/decision-formulation-distinctness.md` moves from `status: draft` with a dated ratification line; `independent-judgment/J1` reads settled. To build, in [[arcs/independent-judgment-arc]]'s rows: the closure-disjointness check (a judge's transitive imports intersected with the subject's defining modules, the walk `tools/test/pretty.sh` already runs, made a gate); the build-independence check (each judge built by a binary promoted before the artifact under test, recorded and checked); the formulation declared and recorded on every leg; `Prov`'s new fields (§5 of the decision); the referee repointed from bytes to verdicts (`J6`), with the E166 pair as the standing refused fixture and a run mutant; then `J7` (soundness only along a strict order of cores), `J8` (the ledger telling error from adversary), `J10` (the alignment register), `J11` (adequacy per pair), and the second cores `J3` and `J9`. §7 question 2 ruled the same day (`records/author-calls.md:101`): the C legs are archived, their code (`ddc-legc` and `ddc-legcc`, the latter the CompCert leg, at `lib/evidence/ddc.chiral:162` and `:183`, and the C-emitting `Mach` of `E166` and `tal-c` of `E167`) moved out of the build to an archive location and kept for a possible CompCert route, recorded as never used as a judge. §7 question 3 ruled the same day, option (a): `ddc-fold` is generalized over a comparison passed as a parameter, so byte comparison (`bytes=?`, the trusting-trust check) and verdict comparison (`J6`'s referee) are two instances of one fold, after the file's own rule at `lib/evidence/ddc.chiral:110-112`; the byte instance must reproduce today's result on every input, held by its existing gate and a run mutant. §7 question 4 ruled the same day, option (a): each leg's import closure and building binary live in its `Prov`, so a verdict carries the evidence of its own independence and the pure core checks it; the closure walk `tools/test/pretty.sh:552-573` runs is ported to chirality to compute it. §7 question 5, an element block for the arc, is settled by the 2026-09-06 ruling at `records/author-calls.md:69`, bands advisory and overlap allowed, so the arc mints the next free number; the author keeps a veto. All five §7 questions are answered. | rows, then design | nothing |
| CW18 | `research`, queued on the author's word 2026-10-03 (`records/author-calls.md:660`): declassification rules. The question, put so it can come back with no single rule: how do published information-flow systems state when a secret-derived value may be released, and which statement fits the three releases a keyed mode makes on purpose, the yes or no of a tag check, a ciphertext, and a length? Three parts, hard stop: the published dimensions of declassification and the named policies (what, who, where, when; robust declassification); how languages and verified tools for constant-time crypto spell a release and what they require around it; what goes wrong when a release is unguarded, with the published attacks. Starts from the sources and from no framing of the session's. One `FD` row. `docs/definitions/open-edges.md:60-78` names this rule as the open residue of the information-flow seat | `:660`, the order call at `:672`, the grade decision (GS2) | the audit in flight returning |
| CW19 | **The home and the order ruled 2026-10-03: `crypto-primitives/K54`, last in the crypto arc (`records/author-calls.md:672`). The decision's revisit stays owed.** left by the ruling at `records/author-calls.md:660`: a `revisit` of `docs/decisions/decision-full-enforcement.md` against it, since the decision files constant time as build-deferred; and a home row for the constant-time primitive, by one `revisit` of the owning arc, since `E60` and `native-protocol/N5` each hold half | crypto, enforcement | CW18 |
| CW20 | **`keccak-sponge` audited at TRANSLATE level 2026-10-03, PASS, `current`, 175 citations; 14 defects fixed in place, its property list completed, the invariant core pinned for padding, suffix bits and bit order.** Next on the hashing path: `element-design` on `crypto-primitives/K4`, the sponge module. The suffix call is `records/author-calls.md:673`. C12, a linear sponge state, holds no register row and two translations cite the arc for it | crypto | nothing for `K4`'s design |

## New ground, each its own pipeline item (appended 2026-10-03)

Asked for by the author 2026-10-03: every piece of new ground the session's research found is established as a separate pipeline item, a `research` run first and then a row in its owning arc, so none stays a sentence inside another row. Each was found unbuilt or unpublished by the finding named.

| # | new ground | found by | owning arc, proposed | first stage |
|---|---|---|---|---|
| NG1 | a region's size bound derived by inference, not written by hand, and an overflow refused at compile time; it stands where the MLKit added a collector | FD-90 | `memory-discipline` | research |
| NG2 | space bounds under freeing, reuse and regions for higher-order code; every published system is first-order | FD-90, FD-84 | `checker-core`, with `memory-discipline` | research |
| NG3 | the checked transfer of data that outlives a phase into a longer-lived region, typed and bounded | FD-90 | `memory-discipline` | research |
| NG4 | space bounds for a process meant to run forever, where streams and channels blocked Hughes and Pareto | FD-90, FD-80 | `checker-core`, beside the productive form of `records/author-calls.md:654` | research |
| NG5 | the zeroing or sealing of freed secret data charged to the step count | FD-90 | `memory-discipline`, with `CI17` | design |
| NG6 | cost bounds that survive an optimizing back end, every rewrite keeping the bound | FD-90 | `enforcement`, beside requirement 7's per-rewrite check | research |
| NG7 | a byte string's length as a cost potential; only sketched in RaRust, built by nobody | FD-84 | `checker-core` | research |
| NG8 | a cost bound run as a build gate; no published project does | FD-82 | `enforcement` | design |
| NG9 | a stop that arrives from outside a process meant to run forever, typed; no source types a signal or a kill | FD-80 | `checker-core`, with `concurrency` | research |
| NG10 | elementary functions by one fixed algorithm with no CPU dispatch, the alternative to a correctly rounded library | FD-79 | phase-2 float goal, `E153` | research |
| NG11 | the padding primitive, a size class outside and the real type inside with the padding a quantity-0 part (CL8), never found published as a typed form | the session, unresearched | `crypto-primitives`, with `memory-discipline` | research |
| NG12 | a `runST`-style seal paired with a size bound; none found | FD-90 | `memory-discipline`, `M9` | research |
| CI25 | the register's block form, ruled by the author 2026-10-03 (`records/author-calls.md:642`): one tool run converting every row to `### AC-NN <name>` with one field per line, repointing every line citation into the register to its id, check AK rewritten to read fields and refuse an off-set status token, and the two protocol texts amended. Runs after every integration run above that cites the register by line | tool run | `CI1` to `CI24`'s integration runs |

## Crypto track, resume here (written 2026-10-03, end of session)

A new session reads this block and `.planning/CRYPTO-COVERAGE.md`'s first section, then works. Everything named here is committed. One agent at a time, model `opus`, commits by pathspec; the pre-crypto lane is live in the same tree.

**Nothing is in flight.** The declassification research, CW18, landed as `records/findings.md` FD-92 and is committed. Its answer: no single published rule covers the three releases a keyed mode makes. Delimited release covers the tag check's bit and the length. A ciphertext is released by assertion in every tool read, and no published policy guarantees it. The finding has been put to the author in chat and no call is recorded from it yet. It feeds `crypto-primitives/K54` and the open residue at `docs/definitions/open-edges.md:78-79`.

**Ruled today, each in its register row.** `:78` Keccak-f[1600] alone on every target, an 8-bit device a goal, a second width set aside. `:661` no small Keccak members. `:667` no Ascon. `:670` the commitment at a capacity of 512, and `:673` exactly SHAKE256, suffix included. `:671` the round count as one binder that is tag and value. `:660` constant time is a primitive to develop, and `:672` it is `crypto-primitives/K54`, last in the arc.

**Built today.**

| artifact | state |
|---|---|
| `docs/translations/keccak-p.md` | `current`, audited at TRANSLATE level |
| `docs/translations/keccak-sponge.md` | `current`, audited at TRANSLATE level |
| `docs/arcs/parts/crypto-primitives-K1.md`, `-K2.md`, `-K3.md` | each audited PASS at DESIGN level |
| E205, the permutation module (`K2`) | minted and specced; the SPEC is a draft, unaudited |
| [[arcs/crypto-primitives-arc]] | CP-11 to CP-14; the gate at f[1600] as ten checks (`:991-1148`); requirement 9; rows `K51` to `K54` |
| findings | FD-83 (8-bit), FD-86 (Keyak and known answers), FD-88 (sealed memory and constant time), and the declassification row CW18 returns |

**Next runs, in order.**

1. `element-design` on `crypto-primitives/K4`, the sponge module: hash, any-length output, key derivation. It reads `docs/translations/keccak-sponge.md`. Nothing blocks it.
2. `revisit` `docs/arcs/parts/crypto-primitives-K2.md:450` against `:671`, then `pipeline-audit` SPEC on E205.
3. E205's step 1, the constant generators. It is the one step buildable today. It adds a suite phase, so it runs alone.
4. `research` CW13, Keyak's standing, then `translate keyak`, then `element-design` on `K19`. `translate keyak` waits on CW13.
5. On the author's word: `research` CW17, published counterparts to the tree's cost-raising moves against the hardware leaks.
6. Arc revisits owed: CW6 with CW8 (requirement 9 per row, the capacity refusal's row, the step inverses), CW9 (the wire mechanism for a slow lossy link), CW19 (`decision-full-enforcement` against `:660`).

**Blocked outside this lane.** E205's steps 2 to 5 wait on the `Bits n` family, ruled at `:626`, with no code and no roster row (CI3). The secrecy label and `K54` wait on the grade decision (GS2). The narrow-word lowering is CW2.

**Calls to put next, one at a time.** `:668` who builds the 64-bit rotate. `:669` the export-control duty. `:662` the masked window, now with FD-88: a memory seal that repeats is a published attack, so the proposal needs a fresh value in every seal. Then `.planning/CRYPTO-COVERAGE.md` §The call census from `:658`.

**The session's readings awaiting the author's veto.** No width index and a 64-bit lane (`:661`). The bijectivity limit accepted (LIM-24). The keyed capacity of 256, matching Keyak's published parameter. `K37` held. On `:660`: the primitive is three mechanisms and the full-enforcement decision owes a re-read. On `:672`: sites that compare on a secret are named limits until `K54`.

**What this session learned to do.**

- An idea the author floats is a research row phrased so it can come back `no`. Nothing built on it goes into a tracked file.
- Check the tree before putting a call. `:660` was put three times as open when the docs had settled most of it.
- A translation's claim to list every property was false in both documents written today. The TRANSLATE audit counts from the pin.
- `tools/ledger-lint/ledger-lint.py` takes five minutes and runs in full on any flag but `--only`. Run it once per checkpoint.
- A subagent may not mint. The orchestrator runs `pack.py <row> --mint` after a PASS.
- Arcs, parts, the register and findings are cited by line. Edit a line in place, append at the end.
- Runs cost 120k to 240k tokens each.

## Enforcement calls track, resume here (written 2026-10-03, end of session)

A new session on this track reads this block, then `.planning/protocol/dispatch.md`, then works. The crypto track has its own block above (§Crypto track, resume here); the two tracks share this file and `records/author-calls.md` and commit by pathspec.

**`CL16` landed before handoff as FD-91.** Sealing stops speculative reads of memory (a window of 192 to 352 micro-ops against an unseal of thousands of instructions); it does not stop variant 1 inside the critical section, where a mispredicted branch turns a register into an address, nor register-file leaks (Gather Data Sampling, Zenbleed), which hit the registers CL7 keeps plaintext in. Hardware memory encryption leaves plaintext in cache. Masking measured 10% on Octane and full load hardening 10 to 50%, against `lfence` on every branch at 2.8x, so masking is cheap next to a barrier and not near-free. The session's reading put to the author at `records/author-calls.md:656` is partly refuted by it; put the call back with FD-91.

**Next, in order.**
1. The research queue, one agent at a time: `CL16` (if not landed), then `CI23` (tool budgets under the four-kind split), then the padding prior art still unpinned for `CL4` and `CL5` (Tor cells, Sphinx, QUIC, parity as padding, copy-on-write stores, fair queuing, truncated counters).
2. Put back to the author once their research lands: `records/author-calls.md:656` (speculative reads; the session's reading was sealing canonical plus index masking as a second axis) and `:55` with `:54` and `:633` (budgets and the speed ratio, under the four kinds).
3. The register's remaining calls on this track, one at a time with a plain summary, ids after: `:647` (the per-def typeability letter and where the module record lives), `:648` (a gate landing with most subjects declared failing), `:649` to `:652` (the verification map's level split, where a quorum of cores runs, the alignment register, a check below the typed assembly), `:653` (which optimization items first; the session recommended compiler-side over shell-side, since every gate ports), `:655` (canonical `F64` choices, phase 2). Display, file-type and phase-2 rows wait for their phase.
4. Two questions put to the author and never answered: whether every element's derived test requirements also include type-generated inputs (`enforcement/N43`) and differential checks against the reference interpreter (`N13`, `N23`); and where `CL6`'s third row (machine code verified on the CPU) is homed, key custody or the boot and code floor.
5. Then the integration pass, serial: `CI1` to `CI24`, `CI7`'s FD-78 rows, the `NG1` to `NG12` new-ground items each as its own pipeline item, and last `CI25`, the register's block-form conversion, which repoints every line citation once.

**Ruled this stretch, each in its row.** The register reviewed whole (every open row on this track carries a plain summary and a recommendation); calls `:52`, `:74`, `:85`, `:115`, `:116`, `:119`, `:121`, `:545` to `:548`, `:552`, `:553`, `:555` to `:558`, `:564`, `:625`, `:626`, `:641` to `:646`, `:654` ruled; `:59`, `:93`, `:114` dissolved; `:561`, `:563` ruled from the program-kinds decision. Directions recorded in queue rows `CI13` to `CI25`, `CL1` to `CL16` (for the crypto lane) and `NG1` to `NG12`. Findings FD-76, FD-78 to FD-82, FD-84, FD-85, FD-87, FD-89, FD-90; [[bug-classes]] 66 to 101 classes with a crypto cell on every row (EN-45, EN-46).

## Enforcement calls track, resume here (written 2026-10-04, wound down for a sandbox rebuild)

This block supersedes the one above. A new session reads it, then `.planning/protocol/dispatch.md`, then works. The cadence is at most three agents per session, under the sharing conditions in `docs/decisions/decision-dispatch-cadence.md` (one writer per file, one agent on the gate, no tree-wide git, and each commit checked on the branch). The crypto lane (session "MAJOR CRYPTO STUFF") has agreed not to run `tools/test/run-tests.sh` until `E208` lands. Tell it when `E208` is built, and give it the native gate form from the SPEC.

**The phase-1 order is the author's** (`:260` above): gates and assurance features, then bug classes, then raw form, then optimizations, then crypto, then `RE1` (widened to every verification under the canonical profile, `:269`), then phase 2.

**Landed this stretch.**
- Findings FD-93 (`CI23`, budgets) and FD-94 (`CL5`, wire padding).
- Revisits: `CI1` (N10 EN-47; N11 EN-48, EN-49, EN-51, EN-52) and `CI6` (checker-core CK-08, `CK29`/`CK30`).
- Minted: `E208` N10 the judge floor, `E209` N38 the ledger check, `E210` N48 the gate derivation, `E211` N49 the mutant derivation, `E213` N11 the mutant witness.
- The `E208` SPEC at `d243607`.
- `N35`'s design audit PASS at `cbeccad`, not minted.
- Rulings recorded: `:546` no new shell gate (`b1567cb`), and `:547` (b) every comparator ports (`959f22f`).

**Stopped mid-run at the wind-down, so each goes out again from the start.** Their partial diffs are saved outside the tree at `/root/.claude/projects/-workspace-chirality/wip-2026-10-04/`. Read them for what the run had found, and do not apply them blind.
1. The `E208` SPEC audit (`pipeline-audit` SPEC level). On PASS, `--mark audited`, then the implement run, serial by step, the suite this lane's alone.
2. The `CI4` revisit of `docs/arcs/enforcement-arc.md` against `:552`, `:553` and `:556` to `:558`. It also clears these stale arc lines: N39 waiting on N10 Q5, N45's `OWED`, the disposition list's N10/N11 Q5 to Q7, N38's rung-split note and its `req` cell `1, 6`, and `mutant.sh:144` → `:146`. Mint nothing while it holds the arc.
3. The `N13` design audit: Q6's `.planning` citation, Q8's `not-a-phase:` route, and the seam to `N35`'s `r-halt`/`v-bytes`.

**Then, in order.**
- Mint `N35` after `CI4`.
- The SPECs for `E209`, `E210`, `E211` and `E213`, on the `lib/evidence/` homes the `E208` SPEC sets.
- The remaining floor and tooling designs and audits of step 1.

**Calls with the author, one at a time, in full.**
- Call 3 is open and was put in full: `records/author-calls.md:656`, speculative reads, with FD-91. Recommended (b): an index mask on every checked access, a barrier where a mask cannot reach, sealing as a separate layer, and the register-file leaks as a named limit.
- Then:
  - `:625`'s `.m.case` storage against phase-1 file kinds
  - judges as `.prog` while the coder-view `.prog` is phase 2
  - `:55` with `:54` and `:633`, with FD-93
  - `:647` to `:655`
  - the two unanswered questions: `N43`'s generated inputs and differential checks, and `CL6`'s third row
  - what follows phase 1: phase 2, rung 2, or both

## Crypto track, resume here (written 2026-10-04, end of the second session)

Supersedes §Crypto track, resume here of 2026-10-03 above. A new session reads this block, then works. Up to three agents live (`docs/decisions/decision-dispatch-cadence.md`), model `opus`, one writer per file, commits by pathspec; the enforcement lane is live in the same tree and **holds `tools/test/run-tests.sh` until E208 lands**. No new gate is written in shell (`records/author-calls.md:546`); E208's session will send the native gate form when it is built.

**Elements this session.** E205 step 1 built (`82f6ce0`, phase 38, 494 passed). Minted: E206 (`K4`, sponge, design `blocked` on `:675`), E217 (`K5`, the mark, hands E207 an `x-name` arm), E207 (`K23`, domain separator, SPEC audited, both steps buildable but its gate waits on E208), E212 (`K27`, output length), E214 (`K36`, key-and-context index), E215 (`K18`, randomness), E216 (`K35`, derivation tree). Designed and blocked on calls: `K30` (`:682-683`), `K47` (`:676`), `K48` (`:677-679`), `K49` (`:680-681`), `K50` (`:685`). E206 SPEC `blocked`.

**Findings.** FD-95 (64-bit tag on the duplex: S/2^tau, generic only), FD-96 (compression beside secrets, KO5), FD-97 (Linux entropy: restore repeats). **Lenses.** PRB-113 (q1 record not linear), PRB-114 (`and` guards learn nothing), GAP-28 (no private constructor), GAP-29 (a concrete index does not lower), GAP-30 (entropy by path), GAP-31 (`Secret` does not lower). These four language pieces, with PRB-112, gate most crypto builds: none has an owner or a roster row.

**Calls registered this session, put to the author in chat 2026-10-04, none ruled yet:** `:674` (inverses test-side), `:675` (E206 waits for L or ships N), `:676` (counter form on a lossy link), `:677-679` (codec pass, adaptive state, generator budget), `:680` (integrity on the label, or per-span secrecy), `:681` (radio rounding unit), `:682-683` (counter across restart, forgery odds per key), `:684` (serial edges), `:685` (commitment for domain names), `:686-687` (keyed snapshot kept or closed, its carrier), `:688-691` (early reader, a machine with no generator, VMs without vmgenid, cost-model terms), `:692-693` (keyed tree, chaining length), `:694-695` (a signed claim's and a link open's position class), `:696-697` (which sites carry a Poly1305 tag and which a duplex tag; a Poly1305 key from a duplex squeeze). CW13 still waits on the author's word. Readings awaiting veto: key derivation at capacity 512 (K4), exact labels for tags with no meet (K27 audit), `x-wrap` and the keyed name at 128 (K27), the canonical kernel conditions (E215 law 4, CP-30).

**Also designed since:** E215, E216, E217 minted; `K6`, `K13`, `K33`, `K44` designed and blocked on the calls above; their DESIGN audits run once their calls are ruled. LIM-27 from K33. Findings FD-97, FD-98; LIM-25, LIM-26, GAP-30 to GAP-32; CP-15 to CP-31.

**Next runs, in order, none needing the author.**
1. When E208 lands: rewrite the gate sections of the E205, E206, E207 SPECs against its native form, then build E207 (both steps). The stopped build's notes: the module printed every label right; the 8-byte-stop mutant needs a timeout harness expecting exit 124; M7 and M8 need multi-needle replacement; M8 reads `non-exhaustive case` on stderr; AUSP800185:469 carries a trailing period.
2. Revisits owed: E214 for E216's `Node` (its `derive` and check 3); E207's SPEC for `d-stage s` and `d-epoch`; E207 for `x-seal`'s length (with K19); E215 for the root's min-entropy (at least 256 bits); `docs/arcs/parts/crypto-primitives-K23.md:67` (the data-term index checks today); the E206 SPEC's stale `:146` references after `:675`.
3. Designs: `K19` after CW13, `K6`, `K44`, `K42` (publication record, a condition from K50), `K33`. Audits owed on K30, K47, K48, K49, K50 once their calls are ruled.
4. Research owed: whether a fixed-nonce keyed duplex call (E217's keyed name, one nonce per domain key) sits inside Keyak's published claims, before K30 or K19 gates it; `K35-R1` (adaptive holder of inner nodes), vmgenid across hypervisors incl. libkrun (FD-97), robust declassification enforcement (K49), a Keccak duplex at tau = 64 instantiated (FD-95).
5. Outside the lane, reported: `docs/banks/capability.md:282`, `:295-302`, `:506` do not credit E171; `records/conformance-map.md:100` Effect membrane row stale; `docs/elements/ledger.md:329` E185 body says spelling open.

**Coverage, 2026-10-04, on the author's "we're trying to cover all primitives for crypto security full round" and "they solve different issues" (Poly1305 and ChaCha20 against the duplex).** CP-32 rostered `K55` (one-time key), `K56` (Poly1305), `K57` (ChaCha20), `K58` (the RFC 8439 AEAD), `K59` (Shamir), research `KP1` to `KP3`. A read-only sweep then listed about 22 primitives with no K row. **Next session, first run:** one `revisit` of the arc's roster against that sweep, adding rows for the custody-layer gaps, which cite no K row: (1) the whole-key and per-share commitments checked at unlock (`key-custody` KC31, KC39, `records/author-calls.md:617`), a possible offline guessing oracle; (2) the lock AEAD's key-committing property (KC1, KC14); (3) KC31's XOR masks over factor answers, owed `K55` and `K34`; (4) robust share decoding, verifiable sharing, share refresh (KC2, KC9, `docs/decisions/decision-quorum-store.md:44`), classic VSS resting on discrete log; (5) the hash-chained audit record (KC74); (6) outer-layer, compartment and per-datum encryption (KC86, KC56, ownership-and-trust O13, O14). Then: the hash-pinned base binaries and the reproducible-build hash consensus (`docs/arcs/enforcement-arc.md:590`, `.planning/RUNG2-MICROVM-MAP.md:258`), trust in code with no K row; the inner primitives `K34` imports if it adopts Argon2 (BLAKE2b) or scrypt (Salsa20/8, PBKDF2-HMAC-SHA256); X25519 and the Curve25519 field only if `:659`'s combiner keeps a classical leg. Closed by ruling, no row owed: BLAKE2s (`:79`), Ed25519, SPAKE2, AES and TRESOR, Ascon, SHA3 variants. External, not built: SEV, FIDO2 `hmac-secret`, TOTP, ORAM. Tooling, no adversary: sha256 `.meta` pins, md5, FNV-1a block ids.

**Stale passages framing ChaCha20 and Poly1305 as retiring or a stand-in, to correct with ⚑ lines:** `.planning/CRYPTO-TRANSLATION.md:404-405`; `.planning/CRYPTO-OPTIMIZATION.md:89`; `.planning/ROUTE-ATTACK-AXES.md:90`, `:375`; `.planning/ENCRYPTION-MAP.md:44`; `.planning/CRYPTO-COVERAGE.md:27`, `:31`, `:54`; `.planning/CRYPTO-MODEL.md:35-36`, `:57-61`, borderline `:71`, `:516`; `docs/arcs/native-protocol-arc.md:59`, `:67`, `:82` (the other lane's file, N1 and N10). The register's `:639` and `:80` stand as rulings; their tension is `:696`.


## Enforcement lane, E208 first (appended 2026-10-04)

The enforcement lane works one blocker end to end: `E208` built whole, so the crypto lane writes its gates natively. `.planning/E208-UNBLOCK-ROADMAP.md` holds the waves, their gates and their state, and a session on this lane resumes there. It supersedes the order in §Enforcement calls track of 2026-10-04 for `E208`; that block's other items wait until the roadmap's wave 4 hands over.

## Crypto track, resume here (written 2026-10-04, third session)

Supersedes §Crypto track, resume here of 2026-10-04 (second session) for what moved; its rules stand. Dispatch ran research and pre-mint design while the enforcement lane builds E208. No run touched `tools/test/run-tests.sh`. Python through `terminal` heredocs or `-c`, and `execute_code`, were held at approval prompts repeatedly and killed four runs; dispatch prompts now forbid both, probes run as `bin/chirality run <file>` with a `compile-main` def (no `--entry`).

**Minted:** E219 (`K17`, user-naming refusal; LIM-28), E220 (`K59`, Shamir over GF(256)), E221 (`K62`, share refresh). **Closed into E205:** `K16`, `K38`. **Translations current:** `shamir-gf256`, `aead-chacha20-poly1305` (known-gaps filled). **Rostered:** `K60` to `K65` by CP-33.

**Designed and blocked on calls:** `K12` (`:657`, `:706`), `K15` (`:702`), `K20` (`:715`), `K24` (`:700`), `K28` (`:716`, closes into E217 once ruled), `K42` (`:705`), `K55` (`:704`), `K56` (`:707`), `K57` (`:708`), `K58` (`:708`, `:702`/`:707`, `:714`), `K60` (`:710`, `:711`), `K61` (`:709`), `K63` (`:684`), `K64` (`:712`), `K65` (`:713`, and K50 on `:685`). Each design's audit, where not yet run, follows its ruling.

**Findings:** FD-99 (fixed nonce per key), FD-101 (no key commitment), FD-102 (Poly1305 bound), FD-104 (ChaCha attacks), FD-106 (Shamir), FD-107 (guessing oracle at unlock), FD-108 (tamper-evident logs), FD-109 (VSS without DL), FD-110 (proactive refresh), FD-111 (storage seals and rollback), FD-112 (reproducible builds). **Lenses:** PRB-115 (ChaCha20 short-key read and counter wrap, live), PRB-116 (`bslice` negative start reads before buffer, live), LIM-28, LIM-29.

**Calls registered this session, none ruled:** `:699` to `:716`. Rulings that unblock most: `:702`+`:707` (second form: K15, K56, K58); `:675`/`:687`/`:704` (carrier fork); `:708` (ChaCha20 entry, fixes PRB-115); `:684`; `:710`-`:711`; `:712`; `:713`.

**Next, needing no author:** SPECs of E219, E220, E221 (E220/E221 translation current; all gates wait on E208); research `KS1`-`KS4`, `KS6`, `KS7`, `KO1`-`KO7`, `KM1`, `KG3`; designs of open rows not gated (e.g. `K21`, `K22`, `K29`, `K34` after KG3); arc clerical edits each design reported (K56/K57 cells' mutant and "form K16/K38" drift, LIM-24 owed lines, "smallest member" wording, K61/K54 cell drift); E205 SPEC revisit against `:546`/`:698` with the survivor guard (after E208).

## To the crypto lane: E208's floor is live, write gates natively (appended 2026-10-07)

**The hold on `tools/test/run-tests.sh` is released.** `E208` steps 1 to 3 are built (`638e264`): the judge floor `lib/evidence/gate-judge.chiral`, the builder `tools/test/judge.sh`, and phase 41, the floor judged by itself, 21 of 21, suite 517 passed, gate PASSED. Under it, `E241` gives every child a deadline, a cgroup kill and stderr apart (`34af25c`), and `E240` gives the read-only open (`7c7686e`). One agent on the suite at a time still holds across both lanes (`docs/decisions/decision-dispatch-cadence.md`). Every new gate is native (`records/author-calls.md:546`, `:547`, `:698`). The rewrites of the `E205`, `E206`, `E207` SPECs' gate sections (this queue's crypto block, item 1) go ahead now.

**The native gate form, as built in phase 41.** Worked example: `tools/test/gate-judge.sh` and `tools/test/samples/e208_floor_judge.chiral`.

1. **Dispatch.** One line, `run_phase <first free n> "<title> (E<#>)" <gate>.sh`, after the last `run_phase` line (`tools/test/run-tests.sh:396`). The registration block below it stays byte-identical. Phase 41 is taken; 39 and 40 are claimed by the E206 and E207 SPECs.
2. **Front end, `tools/test/<gate>.sh`, builds and never judges.** Fixtures and probes are built with `$CC` through `chirality_blob_file` (`gate-judge.sh:57-62`). The judge is built only by `judge_build <root.chiral> <entry> <out>` (`tools/test/judge.sh:41-48`), which pipes into `bin/chirality-bin` and never reads `CHIRALITY_COMPILE`. Mutants are built over a scratch `lib/` with `JB_LIB=` (`:84-94`), each edit refused unless its needle matches once and the file changes (`edit()`, `:44-53`). Inputs go to the judge as `<key> <path>` lines on stdin, and the judge runs last (`:123-126`). No `timeout`, no `2>file`, no `sha256sum`.
3. **Judge, a raw `.chiral` entry module.** Imports `evidence/gate-judge` and `evidence/expect` (`e208_floor_judge.chiral:36-37`), declares no `extern` and no `porttype`, entry `<basename>-main` (`:358`). Constants under `pv-meaning` labels citing their source (`:41-62`). Children run through `gj-run` / `gj-run-argv` under a written `Deadline` (`:77-81`, `:165`): exited, signaled, timed out and spawn error are four separate arms, and stderr is its own observation (`ob-stderr`). Rows are `gj-row` on `ex`, or `ex-has` for a substring of a diagnostic (`:59-64`), and the module ends in `gj-tally` (`:366`).
4. **Mutants.** A mutant judge gets its inputs baked in (`:84`, `gate-judge.sh:80-83`), runs through `gj-run`, and its whole red set is pinned (`e208-mut-row`, `:293-313`). A mutant that hangs is pinned on the outer `gj-timed-out` (`e208-mt`, `:338-347`); this is the form for E207's 8-byte-stop mutant, read as timed out and never as exit 124. A diagnostic on stderr (E207's M8, `non-exhaustive case`) is an `ex-has` row on `ob-stderr`. Multi-needle edits are `gj-edit`.
5. **Pins and hex.** A pin's digest is checked by `crypto-primitives/K24`'s SHA-256 instrument under [[decisions/decision-pin-digest]], and hex text is K24's pin reader. Neither is on this floor; a gate that reads a pin waits on K24.

**Known, not blocking.** A mutant judge killed by its outer deadline leaves an empty cgroup pair under `/sys/fs/cgroup` (the inner run's directory is never removed, so the outer `rmdir` reads `EBUSY`); a fix in `E241`'s spawn path is owed, beside GAP-33. `ledger-lint` check P reads `judge.sh` not consulting `CHIRALITY_COMPILE` as a finding, which is the builder rule working; the check owes an exemption.

`E208` steps 4 to 8 (the dispatch-table reader, the witness switched native, closure rows, reach census, the dead orchestrator deleted) continue on the enforcement lane and change nothing in this form.

## To the enforcement lane: what the crypto lane waits on (appended 2026-10-14)

The reverse of the 2026-10-07 note above. Each ask names the enforcement-side row, its state today, the crypto work it holds, and what crypto needs from it. The crypto lane builds none of these. An ask whose only consumer is crypto is not here; it is rostered in `docs/arcs/crypto-primitives-arc.md` instead (the list at the end).

| # | ask | row, state 2026-10-14 | crypto it holds | crypto needs |
|---|---|---|---|---|
| 1 | a name its module neither defines nor imports is refused | `enforcement/N53` (PRB-112), `designed`, blocked on `records/author-calls.md:732` (whether an import carries names onward) | the three linear records with kept constructors ruled at `:675`/`:687`/`:704`: `E206` the sponge (`K4`), `K55` the one-time key, `K44` the keyed snapshot. `E207` waits on `E206` | a crypto module's names and constructors unreachable by blob order |
| 2 | a module exports a type and keeps its constructors | `enforcement/N54` (GAP-28), `open`, no design | the same three; and `E214`'s refusal holds over provenance only once constructors are kept (`docs/arcs/parts/crypto-primitives-K36.md:240`) | an importer names the type; only the defining module builds or cases it |
| 3 | a def at a concrete type index lowers | `lowering-and-emit/LE34` (GAP-29), building as `E243` | `K55`'s 32-byte consumer (`docs/arcs/parts/crypto-primitives-K55.md:103`, O9), `E212`'s Q7 (`docs/arcs/parts/crypto-primitives-K27.md:251`), `K57`'s typed key and nonce | the O9 case `K55` adds: the def lowers when called directly, as it already does when passed as an argument |
| 4 | a mutant judge killed by its outer deadline leaves no cgroup | `E241`'s spawn path, GAP-33, owed (this queue, 2026-10-07 block) | `E207`'s 8-byte-stop mutant, pinned on `gj-timed-out`; every hanging crypto mutant leaves a cgroup pair per run | the inner run's directory removed before the outer `rmdir` |
| 5 | `ledger-lint` check P exempts `tools/test/judge.sh` | owed (this queue, 2026-10-07 block) | every native crypto gate's front end reads as a finding | the exemption |
| 6 | a mutation profile for a module with no refusal sum, outside the compiler's closure | needed and unrostered at `docs/arcs/parts/enforcement-N49.md:409` | `E205`'s gate tops out at its named mutants under enforcement requirement 6 (`docs/arcs/parts/crypto-primitives-K38.md:176-182`) | a roster row on `enforcement` |
| 7 | early evaluation on a totality verdict | `enforcement/N32` (`docs/arcs/enforcement-arc.md:586`); `records/author-calls.md:629` unreviewed | `K2`'s widening; `E205` evaluates its constants at run time until it lands. Not blocking | `N32` naming a crypto module's derivation as a consumer |
| 8 | the verdict cache | unrostered; home `enforcement` or `independent-judgment` (`docs/arcs/crypto-primitives-arc.md:784-791`) | `K45` Q13 | a roster row in one of the two |
| 9 | `bslice` with a negative start traps | PRB-116, `OPEN`, no roster home | measured by `K58`'s design; every crypto slice over a computed offset | a home, `enforcement` or `lowering-and-emit` |

Not enforcement's, for the record: GAP-31 (custody's `Secret` lowering) is `key-custody/KC17`'s and holds `K55`'s `otk-draw`; the grade carrier is queue row `GS2` and holds `K45`, `K46` and `K49`.

**Crypto-direct, rostered on the crypto arc instead** (by an arc `revisit`, owed now): `Shamir`'s public precomputation, Lagrange weights fixed per factor set (`docs/arcs/crypto-primitives-arc.md:825-833`); size-class padding on the message path for `K49` (`:815-820`); the XKCP Keyak unit-test pin, `K19-R1` (`docs/arcs/parts/crypto-primitives-K19.md:269`); `K15` closed into `E205` and `K14`'s admission widened (CP-38); and the `Bits n` spelled-width family with its 64-bit rotate, once `records/author-calls.md:668` is ruled (a), since `K2` is its only consumer. The `.planning/CRYPTO-OPTIMIZATION.md` Q1 to Q5 (`:367-451`) are registered as author calls, not rows.

**Added 2026-10-14, later, to the enforcement asks above.**

| # | ask | row, state | crypto it holds | crypto needs |
|---|---|---|---|---|
| 10 | a judge that reads a pin under `.planning/sources/` imports `evidence/pin`, the hash's own judge exempt by name | needed and unrostered (`docs/arcs/parts/crypto-primitives-K24.md` §7); home beside `enforcement/N54` | without it a ported judge reads its pin through `gj-read-path` with no digest, which `docs/decisions/decision-pin-digest.md:63` eliminates | a load-time check |
| 11 | `emitted-speed/X8` revisited against `records/author-calls.md:668` | X8 designs `rotl`/`rotr` as `I64` ops (`docs/arcs/parts/emitted-speed-X8.md:274`) | `:668` gives the rotate to the `Bits n` family (`crypto-primitives/K66`), so X8's `I64` externs would be a second surface for one instruction | X8's constructors read as the family's lowering |

**Crypto-direct, rostered on the crypto arc instead:** the `Bits n` family's lowering (the width carried to erase, `Op` constructors and encoders for `rotl`, `rotr`, `ltu`, `leu`, `bnot` as `xor` with imm32 −1 at `lib/lowering/x64/mach.chiral:855`, masking below 64), from `docs/arcs/parts/crypto-primitives-K66.md`'s needed-and-unrostered table; its consumers are `K66` and, at width 32, `K24` (`records/author-calls.md:734`). A bank for machine words is owed in `docs/banks/`.

## Crypto track, resume here (written 2026-10-14)

Supersedes §Crypto track, resume here of 2026-10-04 (third session) for what moved; its rules stand. Cadence: three agents live, one stage of one unit each, horizontal waves, implement last and one at a time.

**Landed 2026-10-14.** E205 SPEC revisited twice (CP-38, CP-39): no survivor at check 9, the gate native, step 1N ports phase 38 and waits on K24, steps 2 to 5 on K66. K19 minted as E244 (`01b562b`). K24 revisited (CP-40) and audited BLOCKED on `records/author-calls.md:734`. Arc revisit CP-41: K66 to K70 rostered, K15 closed into E205. K66 designed (`c9b396f`). K55 revisited (CP-42). FD-127 (KO7). Calls ruled: `:629`, `:668`, `:683`, `:684`, `:696`, `:732`; `:697` dissolved and checked (`docs/decisions/decision-poly1305-key-generator.md`); `:735` the author's direction on access. Opened: `:733`, `:734`, UNS-54, UNS-55. The asks to enforcement are this queue's 2026-10-14 block and its addendum.

**Live at writing:** K66 DESIGN audit, K58 revisit against `:714`, K55 DESIGN audit.

**Next, in order, as slots free:**
1. `:734` reconcile with research, the author's *"Research im not sure. No shortcuts"*: whether the `Bits n` family reaches test instruments. K24's mint and so E205's path wait on it.
2. `:685` check against the author's hypothesis: that the planned handling leaves only a short-lived chance of reproducing and using a 16-byte keyed name, by where it is placed.
3. A lineup review of K55 to K58 together, after K58 returns: the cells that still read `K15` live or a second Poly1305 form, `:733` (ChaCha20's second form), and the owed K55 cell edits (CP-42).
4. Research on nonce handling: the author's question whether the nonce wants *"an axis easy for the permitted to track but hard for an attacker to mimic"*; nonce-misuse-resistant modes over a duplex, derived nonces at rest, and the split between the sender's uniqueness and the receiver's replay check. `:682` waits on it.
5. K69 revisit: the author's *"needs a goal of the row re-eval right?"*; state the row's goal, then keep or close it on a measurement.
6. The `Bits n` lowering row, crypto-direct, rostered once K66's audit says whether the mint needs it.
7. Research KO3, KO6, KS6, KL1, KL2, K19-R1, serial.
8. Last: UNS-55's frozen class, a large research run against what the tree holds (author, 2026-10-14).

**Implement wave, last, one at a time:** K24 (after `:734`), E205 step 1N, K66, E205 steps 2 to 5.

**Author calls still open for the crypto lane:** `:674` (typed inverse module), `:682` (nonce, after item 4), `:733`, `:734`, `:692`/`:693`, `:685`, `:657`/`:659`. Held for the author's veto, not to be called until the above clears: K19's knot at one piston, `:697`'s dissolution, `:735`'s four constraints.

**Added to the 2026-10-14 resume block, after `381a5e8`.** `:674` ruled (a) refined, `:692` ruled (c), `:682` given as a provisional direction. Owed from them: the typed inverse module rostered on the crypto arc (held until now, CP-41) with the next arc revisit, beside the `Bits n` lowering row; E205's SPEC re-audit reads check 7 against `:674` as ruled; K6's and K29's designs revisited against `:692` (c); item 4's nonce research confirms `:682`'s derived nonce at rest.

**Added after `7596134` (E245 minted from K66).** Owed from K66's audit: E205's SPEC step 2 writes ι's seven bit positions as literals and step 3 writes each ρ rotate at literal coordinates through no helper that takes them (into E205's SPEC re-audit); the family's lowering row is rostered before E245's SPEC (crypto-direct, with the inverse module, in the next arc revisit); until `enforcement/N32` folds a closed pure count, ρ's 25 counts take the computed-count path, about 2.8 ns a rotate. Held for the author's veto with the others: K66 F1, the closed pure count rule (`docs/arcs/parts/crypto-primitives-K66.md` §7).

**Added after `37a815c` (E246 minted from K55).** Owed: K30's site table gains the AEAD's row (a token whose value is the RFC's nonce, for the seal-side one-time-key vector); K58's A2 reads that only the seal calls the MAC consumer, and its A1 (the nonce `otk-chacha0` returns) goes to E246's SPEC; `docs/decisions/decision-poly1305-key-generator.md`'s K55 line citations re-pointed to the revised rules; GAP-29 notes that O23 lowers its strict case on the promoted binary ahead of E243's gate. Enforcement ask 2 (N54) gains E246 as a consumer of its question (2), answerable by typing the kernel's key at `Kb` with no kept def. Lineup review still owed after the arc revisit: K56's and K57's design revisits, K30, K34, K59 and K60 cells.

**Added after `1ff010d` (K57, CP-45).** Owed: the arc's K57 cell (`:1222`) gains CP-45's ⚑ line, applied with the next arc edit once K71's `--start` move is committed; K58's design `:601-605` gives the three caller edits to its part 5 under `:714`; a home for ChaCha20's test-side inverse quarter round (K72 widened beyond the permutation, or a fork row); revisits of K57 and K56 against E245 for their words at `Bits 32`, after K71. `:733` is in reconcile (it gates K57's and K58's mints). Research owed: how published ChaCha20 libraries hide reduced-round internals; Wycheproof's ChaCha20 and AEAD edge cases.

**Added after `31f82cd` (K71 designed).** Owed from K71's residue: a `research` run pinning SDM Vol. 1's zero-extension of 32-bit writes and the REX.W-less add/sub/cmp/shift/xor/movsxd/mov entries, before K71's SPEC closes, with an FD row that also records the X86ROL pin; a `revisit` of E218 (the reference interpreter) against the resolved Bits names; K67's design to produce zero-extended 32-bit loads; X8's revisit (asks row 11) reads K71 decision 18; a bank for words and the machine operation set; a unary prim form (B6) only if the redundant load at erase is measured to matter. E245's SPEC and K71's SPEC read each other at the carrier (K71 decisions 1 to 3), so they are specced as a pair.

**Added after `464c63e` (E247 minted from K71).** Owed: E245's SPEC implements the resolved name on the kernel's application (E247 decisions 2 and 3) and takes the `Bits 32` extern refusal as a lowering rule; E245 and E247 are specced as a pair. `docs/benchmarks/OPT-CANDIDATES-2026-09.md:275` cites `erase-prim` at `:153-157`, now `:158-162`. Still owed from earlier returns: K21's cell (it names a Lagrange cache owner no row holds since K69 closed, CP-47); E220's SPEC revisit against requirement 5 for PRB-117, read with `:715` (in reconcile); K48's design revisit for its codec round trip (CP-44); the K30, K34, K59, K60 cell edits (CP-42, CP-43); research on the SDM zero-extension and REX.W-less encodings with an FD row recording X86ROL.

**Added after `0e58ae1` (E248 minted from K24).** Spec wave started: E245's SPEC first, then E247's against it, then E248's. Citation drift into K24's design, owed as one clerical pass once K56's revisit is committed: K56.md:137, :292, K57.md:163, :316, K59.md:282 cite K24 `:177` for Shape B (now `:155-171`, its call `:197`); the same K56/K57 lines and K58.md:258, :537 cite Q9 at `:193` (now `:213`); K19.md:73 cites `:101` (now `:104-106`) and `:191` (now `:211`); decision-pin-digest.md:222 cites `:155-164` (now `:175-183`); the E208 SPEC at `:1000` cites `:138-146` (now `:155-165`); K66.md:235 still reads K24 on masked `I64`. E205 SPEC step 1N and E220 SPEC `:485` gain the wait through E248 on E245 and E247 (CP-46).

**Added to the enforcement asks, after `106ec37`.** Ask 2 (`enforcement/N54`, kept constructors) gains a sub-ask its open questions (1) to (3) do not name: a registered gate's reach into a kept def. `crypto-primitives/K56`'s gate and phase 31's G3 call `poly1305-mac` on raw keys and `f-mul`/`f-final` directly, and E246's kernel is kept to its record's module (`docs/arcs/parts/crypto-primitives-K55.md:412-414`; `K56.md` §7 Q19); under E246's `Kb` route the judge cannot build a `Kb` either, so that route alone does not serve a gate. Consumers to add to N54's row: E246 (its question (2)), E248 (the `Pin` constructor, which E248's audit found needs no N54 for mint or build, named for completeness), K56's gate.

**Added to the cross-lane asks, after the E220 revisit (CP-49).** Row 12: `memory-discipline/M8`, the in-place indexed byte write (`docs/arcs/memory-discipline-arc.md:107`), blocked on `M9`'s seal (`:108`), which waits on E39's effect-row seat. Every crypto kernel's per-block zero under `records/author-calls.md:715` (narrowed) waits on it: E220 step 7 measured Shamir's output assembly quadratic with the arithmetic at 0 B, and ChaCha20, Poly1305 and the AEAD return products per block the same way (`:715`'s measurements). The tree has no in-place byte write (`lib/prelude/prelude.chiral:96-101`; `bput-u8` at `lib/lowering/tal/bytes.chiral:610-619` returns a fresh cell). M8's row does not list a crypto consumer; it gains E220 step 7, and E246 to E248's SPECs through K57's and K58's output form.

**Added after FD-132.** E244's SPEC owes, for its gate row 9 to reproduce XKCP's global tag (KEYAKUNIT:146): a core entry admitting a 0 B key and nonce and raw keys of 16 to 32 B with nonces of 0 to 150 B (the public entries' 32 B key cannot run it); the start tag made and checked, which waits on research K19-R3; forget at start (KEYAKMOTOR:696-698), a design amendment to `docs/arcs/parts/crypto-primitives-K19.md`'s Shape A; τ 128 only. The tag has not been computed from an XKCP build; the session counts are FD-132's own loop count. Research owed: K19-R3 (whether a start tag is acceptable), K19-R4 (SUPERCOP's LakeKeyak `encrypt.c`).

**Added to the cross-lane asks, after CP-52.** Row 13: a load-time importer refusal, a module importable only by a named module and by judges under `lib/evidence/`. Two crypto consumers rest on it with nothing holding it: E244's gate-only core (`docs/arcs/parts/crypto-primitives-K19.md` §5 Q4) and K72's typed inverse module (`records/author-calls.md:674`). It stands on `enforcement/N53` and `N54` and is the in-instance half of UNS-55. Home: `enforcement`, beside N53.

## Crypto track, resume here (written 2026-10-14, late)

Supersedes the 2026-10-14 resume block above for what moved; its rules and the asks blocks stand.

**Minted today:** E244 (K19, duplex), E245 (K66, `Bits n`), E246 (K55, one-time key), E247 (K71, lowering), E248 (K24, pin checker). **Closed:** K15 (into E205), K69 (CP-47). **Rostered:** K66-K72. **SPECs:** E245 drafted (`adbb013`), audit live. **Decisions settled by derivation, each checked:** poly1305-key-generator (`:697`), domain-commitment (`:685`), instrument-word-width (`:734`), chacha20-second-form (`:733`); inner-loop-zero superseded (`:715` narrowed). **Research landed:** FD-127 to FD-133.

**Live at writing:** E245 SPEC audit; `:693` reconcile (K6's last blocker).

**Next, in order:**
1. E244 bounded DESIGN re-audit (Q4; gate rows 1, 9, 11, 15, 16), then its SPEC.
2. E245 SPEC: apply audit; `--mark audited` on PASS. Then E247's SPEC against E245's C1-C12, then E248's, then E205 SPEC re-audit.
3. K6 DESIGN audit after `:693`. K29 revisit against `:692` (c) and K6's step types.
4. K57 revisit against E245 (words at `Bits 32`); K56 the same; K57/K58/K56 DESIGN audits once `:715` is ruled (K58, K56 wait on it).
5. Research: KO3, KO6, KS6; the DAE and Deck-SANSE proofs for `:736`; published shared-name practice for `:737`; Wycheproof/codec PER for K48.
6. Clerical: K29, K42, K45, K63, K64 cells and arc `:207` (CP-51); K21-K45 `0x85` contest; GAP-34 owner KC62 revisit (key-custody lane).
7. Implement wave, last, one at a time: E245 steps 1-4, E247, E248, E205 step 1N then 2-5; E220 step 6.

**For the author, end of run:** `:715` (a)/(g), `:736`, `:737`, `:738`, `:657`/`:659`, the frozen class (UNS-55, set last); veto items: K19's knot at Π = 1, K66's closed-count rule, `:735`'s four constraints, `:697`/`:685`/`:734`/`:733` dissolutions, K6's F1 (keying is no compute cost), the five OpenSSL-minted ChaCha20 blocks.

**Added after E245's SPEC audit.** E245 SPEC: steps 1, 2, 4 PASS, step 3 BLOCKED on `records/author-calls.md:737`, step 5 on SY6; not marked audited while step 3 blocks. Owed: research on type-directed operator resolution and a name shared between a sized word and an unbounded integer, then reconcile `:737`, then re-audit step 3; a `revisit` of K71 (E247) against "the kernel returns no term" (`lib/typing/kernel.chiral:411-412`), its sentence at `K71.md:282-283`; E247's SPEC carries the E245 audit's four points (two-width conversion names with `op-bits` carrying the second, R15 retired and ME convicted at a run row, C8's 64-only view row at `Bits 32`, a `BitsW`/`bits-widths` agreement row).

**Added after E244's bounded re-audit (PASS, §9).** Ask 13 (the importer refusal) gains a candidate first form: a suite-time census over `evidence/blob-owner` in E219's form (phase 44), red when any extent other than the named module and a `lib/evidence/` judge references a guarded name; it binds the tree and not code outside it, so the load-time refusal stays owed. E244's gate row 16 takes it as row 16a from the core's first build, by the audit's reading (F2, for the author's batch). Owed: FD-132 §4's "every byte comes from one function" excepts loop 1's `ABC`/`DEF` (KEYAKGEN:474), edited once no research run holds `records/findings.md`; a local XKCP build under `UT_OUTPUT` before a red row 9 is read as a module defect. Next: E244's SPEC (core step now; entries' step waits on `:738`).

**Added after `214e6c85` (E244 SPEC drafted).** Owed: a shared home for the Keccak lane load and read, imported by E206 and E244, unrostered (it sits inside E206's blocked step 1); a `revisit` of K19's Q4 wording, since the floor's judge imports no module it judges and the fixture roots make the core's calls (E244 SPEC FLAG 1); K19's text that row 8's ω mutant waits on the carrier is stale, PRB-113 being FIXED by E242; E244's SPEC audit. Row 16a stays marked for the author's batch.

**Added after E247's SPEC.** Owed in K71's design: the size line (`:420`) and the `ttype` mutant (`:454`) move to `ntalty->talty` (E247 SPEC F3); decision 20 (`:363`) states that `C1` differs from the tracked binary at every `Op` site, `op-bits` making `Op` a boxed sum (F1). Phases claimed: 47 E245, 48 E244, 49 E247.

**Added after `ab14a1be`, to the enforcement asks (row 14).** PRB-118 (`records/lenses/problems.md:1658`): a native judge capturing a child's stdout grows its RSS far past the output and the fourth child fails to fork. Crypto gates route large records through `gj-write-path` to a file meanwhile (E248 step 1, E205 checks 4 and 6, E244 row 9, K72). The likely home is `enforcement/E241`'s spawn path. Crypto-direct: none; it is a floor defect.

**Added after the 2026-10-14 SPEC wave.** E245 re-audit (`9ab1ff1f`): 2a-2c and 3a PASS, step 3 BLOCKED on F5, now `records/author-calls.md:739` (`Bits` `eq` against `Ord`'s constructor `eq`), reconcile live. E205 re-audit (`d3871eb6`): steps 1N-4 PASS, `audited` stands, step 5 waits on K72. E244 audited (`79373181`): step 1 waits on K67, not E206. E247 marked audited (`975d8f92`). Designs live: K72 (inverses), K67 (byte order). Owed: a `revisit` of K19 Q4 (E244 FLAG 1, the fixture roots, and τ among the core's inputs); E206's revisit against GAP-28 (E244 note); K72 and K67 DESIGN audits after their designs; E247's `eq` rows under `:739`.

**Added after `7dce6390` (K67 designed).** DESIGN audit live. Owed once it mints: E244 SPEC `:59`, `:146` read `load-le 64`/`store-le 64` (`:465` answered); E206 SPEC `:74`, `:143` wait on K67 and the state map's home; E248 SPEC `:162-173` move onto `load-be 32`/`store-be 32` (order: step 3 waits on K67, or a revisit after K67 builds; `:290` answered); E245 SPEC §5 link, the generator gains four names (18 to 22 at width 64); E247 SPEC `:346` and K71.md:473 discharged; K57/K58 take `load-le 32`/`store-le 32`. Research: an `X86BSWAP` pin with its FD row; an FD row on byte-order prior art (HACLHASHDEFS:293-294, JASMINEXPR:143, HXGOSHA3:45-56, Rust's `from_le/be/ne_bytes`). Possible lens row: a top-level `Bytes` def referenced in a loop costs about 1 µs a reference (K67 probe, audit confirming).

**Added after `3905959e`.** `:739` dissolved and checked (`9571a092`), K66 flagged; `:740` opened (declaration shadowing beyond the `Bits` table, reconcile after E245 step 3 builds). K67 DESIGN audit BLOCKED on `:741` (trap form; reconcile live); K73 (state map) rostered; PRB-120 registered. The E248 order is forced: E248 builds on `I64`, K67 builds, then a revisit moves E248 onto `load-be 32`/`store-be 32`. K72 DESIGN audit PASS (`E2` apply child kept, check 7's Run line literal); mint waits on a `research` run pinning Daemen 1995 (`cs.ru.nl/~joan/papers/JDA_Thesis_1995.pdf`, SHA-256 `d6b3d5f1947dbcacc28ac7b24c06839c1ca3406a3755af05bc3f1eed1fd710c5`, §6.6.2 p. 103) with its FD row, then the catalog row's cite, then `--mint`. CP-55 records the K72 run's Tier O read (author's question: re-derive C3's factors and D1's schedule by a run that never read KeccakTools?). Live: E245 revisit against `:739`, `:741` reconcile, K19 Q4 revisit.

**Added after `ef9661cd`, to the cross-lane asks (row 15).** `records/author-calls.md:741` dissolved to (a) and checked (`docs/decisions/decision-bounds-trap-form.md`, settled): a `Bits` load past its buffer jumps to the bounds class's one fail routine, so `crypto-primitives/K67`'s load waits on E176's routine commit (E176 `design`, no SPEC; `diagnostics/L5` blocked on its question 7). The routine can land as its own commit ahead of `L6`'s trap commit. Owed in the diagnostics rows: E176's SPEC fixes the routine, status, line format and how an inline site names its operation and bound; `L7` takes the same answer for `bget`; `L8`'s row picks up the pool's −22 endings (`sys.chiral:1087`, `:1148`, `:1155`, `:1171`); a doc audit of `diagnostics-L5.md:756`'s attribution. Crypto-direct owed: FD-137 §1's Go reading (amd64 calls `panicBounds` over a per-site table, GORTPANIC:208-213), once no run holds `records/findings.md`.

**Also landed.** E245 re-audited PASS and marked audited (`ce3dfe6e`): steps 1-4 with 2a-2d, 3a, 3b are implement-ready in `:214-215` order. Live: K73 design, Daemen 1995 pin, K67 revisit against `:741`.

**Added after `a52afdeb` (K73 designed, blocked).** `:742` opened (a state-map range past byte 200), reconcile live. PRB-121: `chacha.chiral:66`'s `St` and E205's specced `St` collide at load; an E205 SPEC revisit renames before step 2 builds, or `:740`. Owed once `:742` settles: K73's DESIGN audit. Owed edits: E206 SPEC `:74`, `:143` (byte layer to `ks-*`, pads by `ks-xor-byte`); E244 SPEC `:59`, `:146` (Piston operations onto the four defs, an R5a sub-row read from G9); K67's many-word-store limit (`K67.md:209-212`) owned by K73; N54's design inherits K73 decision 3a (`St`'s constructor exported to `crypto/keccak-state`). Research: an FD row on XKCP's SnP and Motorist as the state map's surface and bound handling, with XKCP's partial-lane `AddBytes` pinned.

**Added after `3463995d`, to the cross-lane asks (row 16).** E204 (built `491936ed`) refuses to emit when a native-lib routine holds a `ti-sys` or calls outside native-lib (`lib/lowering/compile-emit.chiral:292-297`, `:310-315`, `:350-351`; its mutant E1 is `nb-id` calling `nb-arena-fail`, E204 SPEC:245). That is the call `nb-bslice`'s trap needs, so E176's routine, L8's five routines and any guard lowered through `prim2lib` meet it; `diagnostics-L5.md:333-339`'s "constructible today" predates E204. E176's SPEC settles it once for the class; a revisit trigger for L5. It does not bind E250's inline load or an inline guard.

**Also landed.** E249 (K72) minted and SPEC'd (`6c500ed6`), its SPEC audit live; E250 (K67) minted (`d43a2255`), SPEC live. `:742` dissolved to a range guard (`docs/decisions/decision-state-map-range-guard.md`, FD-139), adversarial check live; owed after it: the guard's roster row, K73's revisit (decision 5, G8, M-NOGUARD per range, Waits on, `:202` attribution), `:741`'s Owed line narrower than its note (E176 names the form among three).

## Crypto track, resume here (written 2026-10-15)

Supersedes the 2026-10-14 (late) block for what moved; its rules, the asks blocks and the "Added after" lists stand. Cadence: three agents live, one stage of one unit each, implement last and one at a time.

**Minted since:** E249 (K72, inverses), E250 (K67, byte order), E251 (K73, state map), E252 (K74, range guard). **Rostered:** K73, K74. **Calls dissolved and checked:** `:739` (Ord's verdicts renamed), `:741` (bounds trap form), `:742` (state-map range guard); `:740` open (declaration shadowing, reconcile after E245 step 3 builds). **Lens:** PRB-120 (top-level def evaluated per reference), PRB-121 (`St` collision, owned by E205 step 2 as `KeccakSt`), PRB-122 (`dead` would drop a trapping prim). **Research:** FD-136 to FD-141. **Records:** CP-55 to CP-63.

**SPEC status.** Audited: E205 (all five steps), E244, E245 (steps 1-4 with 2a-2d, 3a, 3b; step 5 waits on SY6), E247, E248 (step 1 built), E249, E250 (re-audit against PRB-122 live). Drafted: E251 (audit live), E252 (SPEC live).

**Build order (implement wave, one at a time, when called):** E245 steps 1, 2, 2a, 2b, 2c, 2d, 3, 3a, 3b, 4 → E247 steps 1-3 → E248 steps 2-4 → E205 steps 1N, 2-5 → E249 → E250 steps 1-2 (step 3 waits on E176's routine, cross-lane ask 15) → E252 (waits on E176) → E251 → E244 (waits on E205 step 4, E250, E251) → E220 step 6. E206 and E207 stay blocked on N53/N54.

**Cross-lane asks added:** 14 (PRB-118 to E241's spawn path), 15 (E176's fail routine as its own commit, for E250/E252), 16 (E204's closed library against E176's routine).

**Owed, non-implement:** E251 audit → mark; E252 SPEC → audit → mark; E250 re-audit → stands; K29 revisit against `:692` (c); K57/K56 revisits against E245 (`Bits 32` words) and E250 (`load-le 32`); K6 DESIGN audit (blocked on `:693`); E206 SPEC `:74`/`:143` and E244 SPEC `:59`/`:146` onto E251's defs (E244 gains an R5a-map sub-row); research: XKCP SnP surface FD row (K73 decision 9), LLVM/Go unread-access FD row (CP-63), KO3, KO6, KS6, DAE/Deck-SANSE for `:736`, K48 codec PER; doc audit of E27/E151/E173 prose quoting `Ord`'s old constructors; `diagnostics-L5.md:756` attribution.

**For the author, end of run:** rulings `:715` (a)/(g), `:736`, `:738`, `:693` (48 vs 32), `:657`/`:659`, the frozen class (UNS-55); vetoes on the dissolutions `:685`, `:697`, `:733`, `:734`, `:737`, `:739`, `:741`, `:742`; K19's knot at Π = 1, K66's closed-count rule, `:735`'s constraints, K6's F1, the five OpenSSL-minted ChaCha20 blocks, E244's row 16a (F2); CP-55's question (re-derive K72's two own evaluations by a run that never read KeccakTools).

**Added after `7c74da81`.** E251, E252 SPECs audited and marked; E250 re-audited against PRB-122 (stands); E244 revised onto E251 (CP-64, re-audit live); K29 revised under the band (CP-65), K6 revised for K29's exports (CP-66), K6 revisit against FD-134 live. Owed: E207's revisit for six arms (`DigestUse` `g-leaf`/`g-node`/`g-root`, `DuplexUse` `x-leaf`/`x-node`/`x-root` with `Band` as `x-root`'s field; `x-name` 0x84 also missing from its SPEC); E244's revisit for a tokenless entry over K6's three labels on `name`'s framing (step 3), K19 Q8 gaining them; K29 and K6 DESIGN audits (both blocked: K29 on `:717`, K6 on `:693`); K45 Q10 answers K29 Q5 (row 5 still DEFERRED), a K29 revisit. E250's one-line-edit revisit live.

**Added after `f1291b3d`.** Minted: E253 (K57, ChaCha20 at `Bits 32`, SPEC live), E254 (K56, Poly1305 at `Bits 32`, SPEC live). E207 revised (CP-71, CP-72) and re-audited: `x-name`, `d-epoch` in step 1, `d-stage s` held. E205 at quantity 1 with A24/A12 (CP-68), re-audited. E244, E250, E252 re-audited. K6 DESIGN audit BLOCKED on `:693` alone. `:743` dissolved and checked (XKCP source reads as Tier O breaches, CP-75); `:744` (the wider pin class, two GPL pins) reconcile live. Owed: the 42 HXXKCP/KEYAKMOTOR lines re-pointed by owner runs; one Tier O run under `decision-xkcp-source-reads.md` §7's four conditions; ⚑ in FD-76, -132, -133, -139, -142 and `:742`; a pin for K57's five OpenSSL-minted blocks (`crypto-primitives-K57.md` §7 holds the bytes and command); FD rows for SODIUMCHACHA20/EXP/WYCHEPROOFCCP (after `:744`), poly1305-donna (Tier F, read by K56's audit at `e6ad6e0`, unpinned), LLVM/Go unread access (CP-63); K58 revisit (`le-u64` to `store-le 64`, the segment tail form under `:715` (a)); E244 revisit for K6's tokenless entry at K6's mint; a boot-chain stage-set roster row (K35 Q6, for `d-stage s`); the policy's egress drift (`decision-inspiration-policy.md:95`, `:167` against ruled `:116`), a doc audit.

## Crypto track, resume here (written 2026-10-15, late)

Supersedes the 2026-10-15 block for what moved; its rules and every "Added after" list stand.

**Minted since:** E253 (K57, ChaCha20 at `Bits 32`), E254 (K56, Poly1305 at `Bits 32`). **SPECs audited:** E205, E207, E244, E245 (1-4), E247, E248, E249, E250, E251, E252, E254. **E253 SPEC** `blocked` on R1, which CP-76 settled at (ii): next a clerical clearing of R1 in the SPEC (`:16-21`, `:65`, `:81-107`, `:136-138`, `:155-156`, `:178`, `:485-499`), then its SPEC audit (check m13's form). **Designs:** K6 blocked on `:693` alone (audited); K29 blocked on `:717`; K58 blocked on Q17 (revisit against `:733` owed) and `:715` (mint gate). **Calls:** `:739`, `:741`, `:742`, `:743` dissolved and checked; `:740` open; `:744` NARROWED (two forks for the author). **Records:** CP-55 to CP-78. **Research:** FD-136 to FD-142.

**Next, non-implement:** E253 SPEC R1 clearing and audit; K56 Q5 revisit (the one-gate rule's grain, gating E254 step 2's `crypto.sh` edit); K58 revisit against `:733`; the `:743` re-pointing (42 lines) by owner runs; E248 SPEC §5 naming `pin-rows` as E254's; K57's OpenSSL-block pin; FD rows owed (SODIUMCHACHA20/EXP/WYCHEPROOFCCP after `:744` fork 1; SWE-at-Google and LLVM policy for CP-76; LLVM/Go unread access for CP-63).

**Implement wave (on the author's call, one at a time):** E245 steps 1, 2, 2a-2d, 3, 3a, 3b, 4 → E247 1-3 → E248 2-4 → E205 1N, 2-5 → E249 → E250 1-2 → E252 step 1 → E254 step 1 (waits on nothing) → E251 → E253 → E254 2-3 → E244 → E207 step 1 (check N53/N54 status) → E220 step 6. E250 step 3, E252 step 2 and everything through them wait on E176's routine (cross-lane asks 15, 16).

## Enforcement punch track, resume here (written 2026-11-07, session chirality-9e)

To every other instance in this tree: read before touching `lib/typing/`, `tools/test/run-tests.sh` or `records/lenses/problems.md`.

**What this track holds in the working tree, uncommitted, all cross-cited.** Commit by pathspec; a bare commit sweeps the memory-discipline lane's E259 and M7 hunks (21 files under `lib/`).
- Probes and findings: `tools/test/samples/punch/` (19 fixtures, README), PRB-130 to PRB-136 and PRB-139 in `records/lenses/problems.md`, GAP-37 to GAP-41 in `gaps.md`, FD-152 and FD-154 in `records/findings.md` with pins under `.planning/sources/`, PRB-101 and CN-02 re-widened (the ω escape needs no closure), bug-classes dated cells.
- Rosters: `checker-core/CK32`, `CK33`, `CK34`, `CK35`; `syscall-custody/SC7` folded into `SC6`; `lowering-and-emit/LE36`, `LE22` built; `substrate-floor/SU19`; `enforcement/N71`.
- **Phase 12 built and registered**: `tools/test/test-floor.sh` over `prog/gate-test-floor.chiral`, `run_phase 12` at `run-tests.sh:148`, line 22 reads PORTED, the :452 echo removed. Live tree 2026-11-07: `test-floor: 39 passed, 0 failed`. The punch rejects sit in it as KNOWN_ACCEPT by PRB id and go red the day a fix lands. **The memory-discipline lane's `run_phase 60 seal.sh` is in the same file; both lines stay.**
- **E260** (CK20, closure over a linear value is linear, `=>1` on the Pi): minted, SPEC `docs/elements/specs/E260-closure-linear-SPEC.md` **blocked** on the seal call below.
- **E261** (SC6+SC7, check-time port gate and H8 re-keyed per crossing): minted, SPEC **audited**, build-ready.
- **CK35** (type variable carries no linearity, `(type n q)`): designed, audited, **blocked** on the default call below.

**Two author calls open, at the end of `records/author-calls.md`.** (1) `:757` the seal under a linear arrow, NARROWED by reconcile to (d) the seal binds its block's mark as a multiplicity variable, or (e) a second seal form at `=>1`; options (a), (b), (c) eliminated, (c) by a counterexample that compiles today and reads a `Lin` twice. (2) `:756` the `(type 0)` default: unrestricted with `(type1 0)` opt-in re-marks 2 signatures; linear-capable with `(typew 0)` opt-out re-marks 87 of 93 and 14 of 15 data types; reconcile live.

**Build order, blocked on the memory-discipline lane.** E261 step 1 and E260 step 1 both edit `lib/typing/diag.chiral` and `kernel.chiral`; the compiler builds from the whole working tree. **Neither starts until the E259/M7 hunks are committed and the binary promoted.** Memory-discipline lane: append a line under this block when that lands, with the commit. Then E261 steps 1, 2, 3 (step 0 commits the three alias fixtures by pathspec), then E260 once `:757` is ruled, then CK35 mint and SPEC once `:756` is ruled.

**Id collisions.** `problems.md` took PRB-137 and PRB-138 from another lane while this track appended; always re-read the last `### PRB-` before numbering. Same for `### FD-` (FD-153 was taken mid-run; this track's are FD-152 and FD-154).

**Seams this track touches that are yours.** `E258` (seal): E260 rule 1 refuses K4 or K2 unless `:757` is ruled; do not re-pin Phase 60 rows until then. `E259`: if it lands after E260, marking its sealed blocks is E259's. `E39` Phase 58 C8, C10: in the same position as K2. `enforcement/N46`, `lowering-and-emit/LE23`: Phase 12 carries `e170_fixed_digest` and `e170_port_zeros` as KNOWN_RED with your rows as owner (`records/lowering-and-emit.md` LE-06, LE-07).

Full punch report with every probe: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/PUNCH-REPORT.md` (session scratch, not tracked; the tracked record is the rows above).

**Added after `8eae1e6a` (2026-11-07, later).** FD-158 pinned Walker, Alms, System F° and Rust `thread::scope`: the containment rule sits at the abstraction rule and no surveyed system has E260's rule 3. The seal call `:757` re-entered reconcile on it and **DISSOLVED** to an unlisted option (f): rule 3 replaced by marking a closure from what it captures when the arrow is formed, one seal form, block `(=>1 …)`, `A` unmarked; K2, K4, C8, C10 keep their verdicts with no text changed. Note `docs/decisions/decision-seal-block-mark.md`, draft until its adversarial check (live). Consequences: a `revisit` of `checker-core/CK20` rule 3 (E260 SPEC step 3) and of `memory-discipline/M9`, then E260's build. The `(type 0)` call `:756` dissolved to arm (a) and the adversarial check **revived** an unlisted arm (a-i): signatures as (a), plain `(type 0)` unrestricted and `(type1 0)` opt-in; a `data` parameter's universe derived from its own fields' quantities, as E242 already reads `LVec`. NARROWED to (a) against (a-i), the author's; both agree on every signature. CK35's mint waits on it. `decision-universe-quantity-default.md` is `superseded`. Memory-discipline lane: M9's revisit is on your file once the check settles; do not re-pin Phase 60 before it.

**Added after `1a83ab39`.** The seal note is **settled**: its check held with two corrections (both block Pis at `loader.chiral:488-489` take the mark; the variable-domain case stays `CK35`'s). **Memory-discipline lane: the `revisit` of `M9` against `docs/decisions/decision-seal-block-mark.md` is yours now**; E258's `seal-fixed-ty` marks both Pis and K2, K4, C8, C10 keep their text. The `revisit` of `CK20` rule 3 (E260 design and SPEC step 3) is live on this track. The one author call left on this track is `:756`, (a) against (a-i), and `CK35`'s mint waits on it.

**Added after `1119c547`.** E260 revisited (CK-12, AMEND: rule 3 is formation-time marking in `build-pis`, both seal Pis marked, `mux-step` spelled `=>1`) and its SPEC re-audited **PASS, audited**. **Both E260 and E261 are audited and build-ready, serial, E261 first (smaller, `C1 == C2`), then E260 (`C2 == C3`).** Still gated: `lib/lowering/tal/sys.chiral`, `target-linux.manifest`, `lib/runtime/proc.chiral` and `lib/evidence/*` carry another lane's uncommitted hunks and two of them are in the compiler closure, so a promotion now would bake half-done work into `bin/chirality-bin`. Whichever lane holds them: commit and promote, then append a line here; this track's next move is E261 step 0. The `M9` revisit (memory-discipline lane) and the `:756` ruling (author) are the other two waits.

**Added after `29bf4396` (2026-11-07, hole wave).** The author's direction: every hole row runs to an audited SPEC, and the builds are a separate later wave. This track now holds the design scaffolds for `checker-core/CK32`, `CK33`, `CK34` (roster rows read `designed`; parts under `docs/arcs/parts/`), with `lowering-and-emit/LE36`, `substrate-floor/SU19` and `enforcement/N71` next, then DESIGN audits, mints, SPECs and SPEC audits in that order. No `lib/` edit on this track until the build wave. `CK35`'s mint still waits on `:756`. Do not touch these parts files or the four arc files' roster rows for those ids while this block is the last one.

## Memopts track, resume here (2026-11-07, after `c9376ad6`)

The list is every memory and optimization item before crypto in the author's phase-1 order (`:260`, steps 2 and 4): [[arcs/memory-discipline-arc]] `M1` to `M13`, [[arcs/emitted-speed-arc]] `X1` to `X17`, the cost grade `enforcement/N30` (CI17) with `N72`, reclamation CI21, inlining CI20, caching CI22, and `records/author-calls.md:653`. Every hole named in the session has a row or a line here. Three agents at most, model `opus`; one heavy job at a time; commits by pathspec. Attack-class sweeps for a primitive in an exposed position are the session's, inline, before the design is dispatched (`docs/banks/attack-position.md`).

| # | work | row | waits on |
|---|---|---|---|
| MO1 | `revisit` of `M4` as the secure sized byte builder, Shard 1's class table | `E84` | live |
| MO2 | `element-design` | `X11` | live |
| MO3 | `pipeline-audit` DESIGN | `X10` | nothing |
| MO4 | `element-design` | `X15`, then `X16` | `X11` for `X15`'s structure |
| MO5 | inline sweep of [[banks/attack-position]] Shard 6, then `element-design` | `X17` | the session's sweep |
| MO6 | `element-design` | `N72`, `LE37` | nothing |
| MO7 | `pipeline-audit` DESIGN on `N30`; the grade-signature note `N56` before `E38`'s SPEC; then the texts still on the old coeffect shape: [[banks/memory]] shard 8, `lib/typing/qtt.chiral:7-10`, `E38`'s catalog title and ledger module, `N30`'s roster title, CI17's `M10` reference (zeroing on release is `E82`'s) | `N30`, `N56` | `:758`, `:759` |
| MO8 | `element-design` re-run from §8 | `M3` (`E83`) | nothing |
| MO9 | `research` `NG1`, then `element-design` | `M13` | `:762` for the design |
| MO10 | `element-design` | `M12` | `E82` built; `:761` |
| MO11 | `revisit` of `substrate-floor/SU15`, which names "a collector outside the TCB" (`docs/arcs/substrate-floor-arc.md:200`), against CI21 | `SU15` | nothing |
| MO12 | `revisit` of [[bug-classes]] against FD-159: size arithmetic before allocation (CWE-680), a trusted length (CWE-130), output length as a channel (CWE-203), byte truncation (CWE-197), the compiler deleting a clear (CWE-14) | the register | nothing |
| MO13 | `element-design` | `X4`, `X5`, `X6`, `X9` | nothing |
| MO14 | `pipeline-audit` DESIGN, then mint | `X8` | nothing |
| MO15 | Phase 60's row P rebuilt so a mutant reddens it (MD-11 finding 1) | `E258` | nothing |
| MO16 | the unboxed-products bank, `tools/doc/doc.py new-bank` | `X1` to `X3` | nothing |
| MO17 | `revisit` of [[arcs/memory-discipline-arc]] requirement 4's wording against `M7` | `M7` (`E268`) | nothing |
| MO18 | the re-measure of E262's E-F8 | `checker-core/CK33` | `E262` built |
| MO19 | `research`: GHC's static argument transformation and SpecConstr, pinned | `X10` | nothing |
| MO20 | attack-position Shards 3 to 7 swept inline at the first design in each position: Shard 3 with the next `lib/protocol/` writer, Shard 4 the next parser, Shard 5 with `MO8`, Shard 6 with `MO5`, Shard 7 with `N70` | the bank | the first design |
| MO21 | builds, one heavy job at a time: `E257` step 2 promote and step 3 re-records; `E262`; `E82`; `E263`; `E266`; `E259` step 2; SPECs then builds for `E264`, `E265`, `E267`, `E268` | as named | the build rule |

Rows opened 2026-11-07 for holes: `M12`, `M13` (MD-13); `X15`, `X16`, `X17`; `N72`; `LE37`; PRB-141 (`LE37`), PRB-142 (`M4`), PRB-143 (`CK22`); PRB-122 widened by `X14`'s finding; `N32`'s cell takes `X12`'s R2. Author calls open on this list: `:653`, `:749`, `:758` to `:764`.

**Added after the `E84` revisit (MD-14).** `M4` amended: `E84` is a linear typed builder with the cursor in its type, and the kernel carries the cursor today. Rows opened for its gaps: `checker-core/CK36` (the `band` transfer function, blocking computed bytes; owns GAP-23's first), `CK37` (closed index arithmetic), `CK38` (a guard under `and`), `errors-as-values/EV19` (a failed allocation as a value everywhere). The linear sum (`c < n` giving `c + 1 <= n`) stays `E41`'s at `substrate-floor/SU16`. `E259`'s ledger cell reads `built`; the bank's Shard 1 takes the three new classes and the corrected remanence cell. Queue lines added: **MO22** §9.8's research run on published typed builders, then **MO23** `pipeline-audit` DESIGN on `M4`, then `E84`'s SPEC; **MO24** `element-design` on `CK36`, ahead of `E84`'s build; **MO25** `element-design` on `CK37`, `CK38`, `EV19`; MO12's register revisit takes the three classes as well.

**Added after `24b3d8d0`.** Hole wave, designs all audited PASS and minted: `CK32` → **E269** (default arm judged as the named arms), `CK33` → **E270** (entry's declared type judged against the stub), `CK34` → **E271** (uninhabitable refinement refused at `check-refine`), `LE36` → **E272** (duplicate label as a value through `emit`). `SU19` and `N71` designed, audits next. SPECs scaffolded for E269 to E272, runs live. New lens rows: PRB-140 (`entails` hole at a bound, `CK10`), PRB-141 (`str->i64` wraps, unowned). E261 SPEC's non-goals now say N71 writes no `crossing-wraps` row (GAP-36's). The `lowering-and-emit` arc's `:180-181`-style "mints nothing" line in `substrate-floor-arc.md` goes false at `SU19`'s mint; corrected then.

**Added after the X11 design.** `X18` opened (join points in TAL, enabler `B5`), owning X11's refused multi-leaf sites; requirement 7's second half counts calls to pool functions; `N23`'s cell covers the pool passes; X11's and X15's cells match the design, X15 a widening of X11's pass. Queue: **MO26** `pipeline-audit` DESIGN on `X11`; **MO27** `element-design` on `X18`; MO3's X10 re-audit waits on `:765`, `:766`.

**Added after `0f3977e1`.** `SU19` → **E273** (i64->str over the unsigned magnitude); the substrate-floor arc now mints. The `str->i64` row this track filed as PRB-141 collided with the memopts lane's PRB-141 (`560c12d1`, which appended after this track's `87c2b3f1` without re-reading the last id) and is renumbered **PRB-144** at the end of `problems.md`; every cite moved. E269, E270, E271 SPECs are `draft`, audits live or next; E272 and E273 SPEC runs next; `N71` audit live. Phase numbers claimed by fresh SPECs: 67 E269, 68 E270, 69 E271; E272 and E273 take 70 and 71 unless `run-tests.sh` says otherwise. Any lane adding a `run_phase` line: re-read this.

**Added after the CK36 design.** `CK36` widened to four bitwise rules; `CK39` opened (a refinement pushed into `case` arms and `let` bodies), which `E84`'s `esc-char` and `cc-at` sites also wait on; PRB-145 (JSON `\u` with non-hex digits decodes to a byte) owned by `E84`'s rewrite; GAP-23's bitwise part owned by `CK36`. Queue: **MO28** `pipeline-audit` DESIGN on `CK36`; **MO29** `research` pinning eBPF's tnum, LLVM's KnownBits and ConstantRange, and Liquid Haskell's `Data.Bits` specifications for `CK36`; **MO30** `element-design` on `CK39`, and `E84`'s SPEC step 0 takes `CK36` and `CK39`.

**Added after the X11 audit (BLOCKED on `:767`).** X11's fixes made in place (a total register map, the count re-read before each inline, X10 a seat order only). `N23`'s cell quantifies over the shipping path and cites `tal-eval` at `eval.chiral:130`; X11's cell cites `optimize.chiral:145-146`, `:170-173`. Queue: **MO31** `research` pinning GCC's stack-frame growth limit and LLVM's recursive-caller stack guard beside FD-51 §2, which they qualify (sources and hashes in `docs/arcs/parts/emitted-speed-X11.md` §8); MO26's re-audit waits on `:767`.

**Added after the CK36 audit (PASS, minted `E275`).** Two soundness defects fixed in the design (an operand counts non-negative only if its ceiling is too, R7/MT4; the six-step smear, R8/MT5). `CK36` to `CK39` regrouped G3 with the other refinement rows; the arc's exclusion of transfer functions carves out `E275`. For `E84`'s SPEC: read `E275` as check-side, so a let-bound value loses its range and `bor`, `bxor`, `shr` need no mask, against `docs/arcs/parts/memory-discipline-M4.md` §10.5 K-a and §10.6 question 16. Queue: **MO32** `design-to-spec` on `E275`; MO29's research is owed beside it.

**Added after the CK39 design.** `CK39`'s cell corrected (Q3 stays refused); `CK40` opened for a soundness hole, a `let`'s binder fact escaping (PRB-146, the checker accepts `5 < 5`). For `E84`'s SPEC: sexp's `esc-char` also needs `CH-NL` and `CH-TAB` declared at `byte` (`lib/surface/sexp.chiral:61-62`). Queue: **MO33** `pipeline-audit` DESIGN on `CK39`; **MO34** `element-design` on `CK40`, ahead of `E84`'s build since every `(< n)` index is a consumer; **MO35** `research` pinning bidirectional checking's prior art for `CK39` (Dunfield and Krishnaswami 2021, Pierce and Turner 2000, Liquid Types 2008).

**Added after `eaa21de8` (hole wave complete to the SPEC stage).** Every hole row is at an audited SPEC and no `lib/` or `prog/` line has moved: **E260, E261, E269, E270, E271, E272, E273, E274**, all `status: audited`. Phases claimed: 67 E269, 68 E270, 69 E271, 70 E272, 71 E273; E274 adds rows to E262's Phase 62 and no phase. The build wave is separate and the author's to open. Proposed serial order, each at the build rule: E261 (`C1 == C2`, step 0 commits the alias fixtures) → E260 (`C2 == C3`) → E269 → E270 → E271 (these three share `kernel.chiral`, `diag.chiral` and Phase 24's arm count, each re-takes the count at step 0) → E272 → E273 (`C2 == C3`, moves Phase 25's byte pin) → E274 after E262 is built. Fixture moves out of `tools/test/samples/punch/` happen in each element's step 1, so Phase 12's known-accept list shrinks as each lands. Still gated by the other lane's `lib/` hunks (`sys.chiral`, `proc.chiral`, `lib/evidence/*`) and the uncommitted `run_phase 46` line. Waiting on the author: `:756` for `CK35`'s mint. Research pins owed by the designs run now, one at a time (all write `records/findings.md`): wildcard over a linear sum (E269), entry signature rules (E270), uninhabited refinements in Liquid Haskell, Ada, F* (E271), assembler duplicate symbols (E272), `INT_MIN` printing in production libraries (E273), Rust `Copy` (CK35). Revisit of `N71` §5 row 10 against E274's SPEC live; `N70:300` revisit waits on E274's build.

**Added after the E84 DESIGN audit (PASS, audited).** One class answer broke and is fixed: the block binds its own length, so a length read twice through an effectful term cannot type as one. The route is live in built `E259` (PRB-147: 4,000 bytes into a 16 B cell, exit 65); `checker-core/CK41` opened for the kernel rule. PRB-145 widened (`"\u1Z00"`, refused per digit). Bank Shard 1 takes two classes. `E84`'s catalog and ledger rows written from §10.7. Queue: **MO36** `element-design` on `CK41`, first in line, a live overrun in a promoted element; **MO37** `design-to-spec` on `E84` (`pack.py E84 --spec --start`), its SPEC counting every root the narrowed `bget` refuses, and taking `CK36`, `CK39`, `CK40`, `CK41` in step 0; **MO38** `revisit` of `E262`'s SPEC adding `E84`'s four names and two carriers to the extern table, and the `be-base` forge over `Bbuf` (M4 §11, forge1, exit 236) as a row; MO12's register revisit takes PRB-147's class (an effectful index substituted into a type) and the read half's owners `diagnostics/L7`, `enforcement/N22`.

**Added after the CK40 design.** Refuse at the `let` (Shape A, `jg-let-escapes`); PRB-146 widened to any value naming the binder. Rows opened: `CK42` (an unresolved variable re-aimed at the outermost binder, PRB-148), `CK43` (a refined parameter's fact dropped for a non-atomic pure operand, PRB-149). Queue: **MO39** `pipeline-audit` DESIGN on `CK40`; **MO40** `element-design` on `CK42`, `CK43`; MO35's research takes let well-formedness (Liquid Types 2008, Dunfield and Krishnaswami 2013 and 2021, a dependent kernel's ζ rule).

**Added after `37aa3581`.** Research pins owed by the hole designs are all in: FD-161 (wildcard over a linear sum: GHC refuses, Idris 2 charges nothing in a `case` arm, Rust drops; none has E269's rule), FD-162 (entry signature: GHC, Rust, Go judge at compile time, C leaves it undefined), FD-163 (duplicate symbols: `as` and `llvm-mc` refuse at assembly, `ld` and `lld` at link, `ld` silently replaces `_edata`, `__bss_start`, `_end`), FD-164 (uninhabitable refinements: Liquid Haskell, Ada, F* all accept), FD-165 (`INT_MIN` printing: musl, Rust, Go over the unsigned magnitude; gcc emits E273's `mul`, `shr 3` pair), FD-166 (type-parameter default: no surveyed language makes an unwritten parameter unrestricted; none derives a parameter's quantity from a data type's fields). Every design and SPEC that said "unpinned" now cites its row. `:756` carries FD-166; it is still the author's. `N71` revisited (EN-74, AMEND: Phase 62). **This track is idle until the author opens the build wave or rules `:756`.** Note for the memopts lane: FD-160 is committed (in this track's `7509baf3`, the hunk was not separable) but its `BLD*` pins under `.planning/sources/` are still untracked; commit them.

**Added after the CK41 design.** Shape D: a dependent seat takes a pure argument when the ambient is effectful, `jg-dep-effectful`; no call site changes. PRB-147 widened (region-state read, `bbuf-grow`, `1` seats); PRB-146 and PRB-149 each measured reaching an `E259` overrun (exit 65), so `CK40`, `CK41` and `CK43` all sit ahead of `E84`'s build and close live overruns in a promoted element. Queue: **MO41** `pipeline-audit` DESIGN on `CK41`; **MO42** `research` on effectful arguments at dependent arrows (F*, Liquid Haskell's A-normalization, Lean 4's `(← e)`, Idris 2 and Agda); MO12's register row for this class is owed by `M4` §11.4 and `CK41`.

**Gates at `d0d4fc60`.** Lens 38 findings (baseline 25; none on this track's rows). Ledger-lint 1533 (baseline 1113 at `9f17b3f4`); about 103 lines name this track's files, all in three heuristic classes: [B] reads the designs' probe labels `P1` to `P11` as the retired principle scheme, [G] resolves a bare `:N` in a multi-file cell against the wrong file, [R] wants a function's `def` line where the design cites the arm inside it. The audits re-opened every cited span, so this is the lint's grammar meeting the design form (CK31 and the baseline's 450 [R] carry the same), not drift; whether checks B, G and R learn the probe table and the in-function cite, or the design form changes, is a tool question for the author. Pre-existing MALFORMED `MLTONSSADOC:36` in findings.md is not this track's.

**Added after the E275 SPEC audit (PASS, audited).** Land step hardened against a moved tip. Rows: PRB-150 (the tip moved under commits today, orphaning `d5b3c2fb`, `992d8d0c`, `ee0f7428`) and PRB-151 (`registration.sh --record` in a worktree names the base) owned by `enforcement/N51`, whose cell takes the shared land rule. Queue: **MO43** `E275`'s build adds two mutants the audit probed, R5 (`(none (some bt-top))` to `(none (some 255))`) and R6 (`(constraint (some 0) (some h) nil nil)` to `(some (- h 1))`), each needle once, no A row red; **MO44** `revisit` of `docs/definitions/working-discipline.md` for a worktree build and a land rule shared by every SPEC (PRB-150); **MO45** `E275` build, blocked while another lane's uncommitted `run_phase 46` line sits in `tools/test/run-tests.sh`.

**Added after the CK41 audit (PASS, minted).** D2, the syntactic dependence test, replaces D1, so `CK41` builds without `CK42`; `CK43` after `CK41`. PRB-147 and PRB-148 widened (a5, d1, d2, b1 to b3; a4). `CK42`'s design told its case neutral must carry the arms. For `CK41`'s SPEC: the seat-row half of the dependence test needs a witness at a `1` or `w` seat outside a case, or a mutant dropping it reddens nothing. Queue: **MO46** `design-to-spec` on `CK41`'s element.

**Added after the CK42 design.** Shape A: `n-case` and `n-unresolved` replace `stuck`; no shipping code changes, one fixture (`tools/test/samples/e170_infer_arms.prog:182-187`) gains two arms. PRB-148 takes k1 to k5, PRB-149 takes k6 and k6c. Queue: **MO47** `pipeline-audit` DESIGN on `CK42`; **MO48** `research` on how NbE kernels represent and compare a stuck case (Abel's habilitation, Abel, Coquand and Dybjer; Coquand 1996; the elaboration-zoo's absence; Rocq's `Zcase`; Lean 4's stuck `casesOn`; Agda's blocked eliminations).

**Added after the E276 SPEC.** Phase 73; `E277` told to take 74; `CK42`'s audit told its new arms owe `neut-top` and `val-top` walks. For `E276`'s SPEC audit (MO49): the design's MT1 red set is wrong under the completed clause (R9, R15 refuse at the arm), and a dangling level refused at a case arm prints "case branch type mentions branch binders"; since `ensure-escapes` now takes its refusal as a parameter, the dangling-level form gets its own message in this element. A land step stops while another lane edits a file it commits (`records/lenses/problems.md` today): MO44's land rule commits a HEAD-based copy of each shared file through the index, as this session does, instead of refusing. Queue: **MO49** `pipeline-audit` SPEC on `E276`.

**Added after the CK42 audit (PASS, minted).** Landing order in the kernel series: `CK14` (positivity, PRB-16) before `CK42`, and `CK43` with or before `CK42`; `E276`'s `neut-top` walks `n-case`'s environment. PRB-149 takes v2c and v2d, PRB-16 takes v3 to v3c. For `CK42`'s SPEC (MO50): the cheap arm-equality short cut (identical source terms and converting environments, no evaluation), which spares a type compared with itself from PRB-16's hang, is the SPEC's to weigh. Queue: **MO50** `design-to-spec` on `CK42`'s element; **MO51** the requirement mapping of `CK40` to `CK43` ("self-hosting condition 4, through requirement 3", where the arc serves condition 4 by requirements 1, 2 and 6) set right in each design and roster cell in one pass.

**Added after the E277 SPEC.** Phase 74; step 0 waits on `E275` then `E276`. PRB-148 takes the row route (w3, w3v); MO50's `E278` SPEC names it. Queue: **MO52** `pipeline-audit` SPEC on `E277`; **MO53** once `E278` builds, a `revisit` of `E277` replacing D2's syntactic test with D1's at two fresh levels, dropping the over-refusal R11 pins (a let-bound row whose evaluation drops the binder, a sound program refused); **MO54** the suite's cost as gates land: `E277`'s gate alone is about 260 compiles and 8 mutant compiler builds, so a measurement of the suite's wall time per phase (`:653` item 8) runs before more heavy gates register.

**Added after the CK43 design.** Shape A: every refinement operand passes `operand-ok?` in `eval-term`'s `t-refine` arm or the refinement is `unresolved`; zero call sites refused; built with `E278` in one build, after `E277`. PRB-149 takes three more routes; PRB-152 (declare plus def plus a function value fails at emit) owned by the new `lowering-and-emit/LE38`. Queue: **MO55** `pipeline-audit` DESIGN on `CK43`; **MO56** `element-design` on `LE38`; MO35's research takes Liquid Types' A-normal form and DML's non-index argument at an index seat.

**Added after the E276 SPEC audit (PASS, audited).** A dangling level gets its own message (`jg-esc-dangling`, "inferred type mentions a binder already out of scope", wording the author may change); the land step builds its commit through a scratch index and moves `master` with `update-ref` only if still `$H`. `E277`'s audit told the new counts and shifts. CK40's design §5 MT1 text corrected in place. Queue: **MO57** reproduce PRB-153 (a case arm matching `Reason` or `Judg` in `lib/typing/diag.chiral:20-25`'s comment), then route it; **MO58** `E276`'s build adds a mutant for a dangling check that reads only refinement facts, which no row catches today; **MO59** `E276` build, after `E275`, blocked on the uncommitted `run_phase 46` line.

**Added with MO50's dispatch.** PRB-16's owner `checker-core/CK14` is `built` (`E7`) while PRB-16 stays open (mutual negative data accepted, v3). Queue: **MO60** `revisit` of `CK14`'s design against PRB-16 and `CK42`'s audit (v3 to v3c), REOPEN expected, ahead of `E278`'s build unless `E278`'s SPEC removes the dependence.

**Claim (punch track session, after `57180634`).** The author's "everything is holes" covers the memopts block above as well. This session takes, to the audited-SPEC stage and no further, the MO rows whose wait column reads `nothing` and that no addendum above says another instance is moving: MO3 (X10 DESIGN audit, if X11's `:767` block does not also block it), MO6 (`N72`, `LE37` designs), MO11 (`SU15` revisit), MO12 (bug-classes revisit against FD-159), MO13 (`X4`, `X5`, `X6`, `X9` designs), MO14 (`X8` audit, mint), MO16 (the unboxed-products bank), MO17 (`M7` wording revisit), MO19 (`X10` research). It does not touch MO1, MO2, MO4, MO5, MO7 to MO10, MO15, MO18, MO20, MO21, nor `M4`/`E84`, `X11`, `CK36` to `CK43`, which the addenda show live elsewhere. Any instance already on one of the claimed rows: append a line under this and this session drops it.

**Added after the E277 SPEC audit (PASS, audited).** R2's parse fixed, step 0's re-take made exact (`grep -nxF`), A5 cut (its fixtures refuse before the re-check and Phase 61 judges them), size about 35 lines, land through a scratch index. `E277`'s ledger row drops the A5 claim. For `E277`'s first green run (MO61): the judge's census reads its 346 files through `read-all-str`, and the first run records that it read all of them before the count is pinned. Queue: **MO61** `E277` build, after `E275` and `E276`.

**Added after the CK43 audit (PASS, minted).** `fold-atoms` returns `(Maybe Constraint)` so the drop arms read `none` as `unresolved` (the deletion would not have compiled); gate gains R12 (f01) and A7. PRB-149 takes f01 to f11; `CK37`'s cell notes the evaluator fold. Queue: **MO62** `design-to-spec` on `CK43`'s element, for one build with `E278`.
