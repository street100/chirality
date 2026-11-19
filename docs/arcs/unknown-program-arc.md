---
node: arc-unknown-program
layer: navigation
related: [arcs/README, goals/enforcement, goals/independent-judgment, banks/attack-position, banks/evidence-and-split, category-bridge, bug-classes, arcs/enforcement-arc, arcs/checker-core-arc, arcs/syscall-custody-arc, arcs/lowering-and-emit-arc, arcs/bridge-arc, arcs/surface-syntax-arc, arcs/crypto-primitives-arc, arcs/runtime-loading-arc, status-ledger, decisions/decision-work-ids, index]
status: current
updated: 2026-11-08
---

# Arc: unknown-program

- goals: [[goals/enforcement]], condition 1: "Every class in [[bug-classes]] and
  every capability in [[status-ledger]] sits at ENFORCED, or its row says why it
  does not," for the classes of `docs/banks/attack-position.md` Shard 8 that the
  register holds (`docs/definitions/bug-classes.md:76` the fuel budget, `:409`
  covert and timing channels, `:444` source that displays differently, `:475` a
  speculated read, `:476` Rowhammer) and those it owes. **The arc's aim has no
  goal condition.** `docs/goals/enforcement.md:198-200` puts an adversary who
  controls the source out of that goal's reach, and no goal file states that a
  program runs only when it shows itself legitimate. That half reads
  `UNWRITTEN`, and an amendment to [[goals/enforcement]] or a new goal is an
  author call. ⚑ **Ruled 2026-11-18, `records/author-calls.md:772`: an amendment to [[goals/enforcement]], queue MO192.** ⚑ **Written 2026-11-19: [[goals/enforcement]] condition 6.** [[goals/independent-judgment]] condition 5
  (`docs/goals/independent-judgment.md:44-47`) and its row
  `independent-judgment/J8` draw the same line, error against adversary, on the
  ledger.
- reserved element block: **none**. Rows carry arc-local ids per
  [[decisions/decision-work-ids]] spelling `UP`, for unknown program:
  `unknown-program/UP1` upward. A grep for `UP` followed by digits over
  `docs/`, `records/` and `.planning/` returned nothing, measured 2026-11-08.
- build-state authority: [[status-ledger]]
- checklist: none yet

## Why this arc exists

The author ruled at `records/author-calls.md:758`, option (c): every def carries
one of four bound forms, and the fourth, cost over fuel (`enforcement/N74`,
`docs/arcs/enforcement-arc.md:1665`), is for code whose cost no static check
reaches. The same ruling directs gates that answer everything one would want to
know about a program one did not write, which `enforcement/N75` (`:1666`)
rosters as one row. The aim the author set in session on 2026-11-08: the only
program that runs is one that can show it is legitimate, by a proof the checker
accepts or by a record of gates it passed. Shard 8
(`docs/banks/attack-position.md:142-173`) swept the position and found
twenty-five classes in six families and a residue, and `records/findings.md`
FD-175 (`:5586-5603`) names the published method behind each family. This arc
schedules them.

Three further points from the same session shape the roster. Each open
soundness hole the checker cannot yet refuse gets a detector of its use, and the
detector retires when the hole's element builds. Peer exchange takes no family
of its own: an inbound crossing verifies (`docs/definitions/category-bridge.md:40-44`)
and the trusted checker re-checks an untrusted producer's certificate
(`:68-69`), so a sender that strips its type system gains nothing. The residue
is a well-typed lie about the outside world, which no gate decides and which is
held by agreement across independent sources (`:70-71`).

## What the tree already holds

Measured 2026-11-08, bank first: [[banks/attack-position]] Shard 8 is the
position's list, and [[banks/evidence-and-split]] holds agreement where proof
runs out.

| group | what exists today | where | rung |
|---|---|---|---|
| the position | Shard 8: 26 rows, each with family, FD-175 precedent and holder | `docs/banks/attack-position.md:146-173` | doc |
| the research | FD-175, six sections; every source unpinned, pinning queued as MO112 | `records/findings.md:5590-5601`, `.planning/DISPATCH-QUEUE.md:1193` | doc |
| the rows this arc realizes | `N74` cost over fuel and `N75` the gate battery, both `open`; `N73` the per-step bound sits beside them and stays the enforcement arc's | `docs/arcs/enforcement-arc.md:1664-1666` | DESIGNED |
| the cost seat | `N30`, the cost grades of the kernel semiring, `designed`, element `E38` at `design` | `docs/arcs/enforcement-arc.md:584`, `docs/elements/ledger.md:115`; the fuel-budget class reads DESIGNED at `docs/definitions/bug-classes.md:76` | DESIGNED |
| an evaluator with fuel | the reference tal interpreter answers `r-oot` on fuel out (`lib/lowering/tal/eval.chiral:34`). Fuel falls by one per call and the callee's spend is never returned (`:143-175`), so it bounds call depth, and total work under a fuel of n grows with the call tree's width to the power n. `eval-prim2` answers 0 for every operator past the five arithmetic ones (`:97-106`). It omits the sys face (`:11`). Nothing imports it | `docs/definitions/status-ledger.md:240`, owners `enforcement/N8` (`E18`) and `N13` | SEEDED |
| a source evaluator | `lib/evidence/interp.chiral`, `E15`, a `=>` process over the pure fragment with no fuel, zero importers | `docs/arcs/lowering-and-emit-arc.md:296` (`LE19`) | SEEDED |
| the checker's fuel verdict | `v-fuel` reserved; conversion carries no fuel in this build | `lib/typing/kernel-core.chiral:18-22`, `:43` | DESIGNED |
| the checker bomb | `checker-core/CK49`, a refusal that evaluates nothing, `specced` as `E289` | `docs/arcs/checker-core-arc.md:667` | DESIGNED |
| the host watchdog | `tools/contain/contain.sh`: a cgroup memory cap, a time cap, its own pid namespace, no tty, one line reporting exit, peak and OOM | `tools/contain/contain.sh:1-30` | tooling, shell |
| the effect row | the pure ambient `seat-none` and the membrane refused at the call (`E171`); a crossing outside the profile's port set refused at emit | `lib/typing/kernel.chiral:591`, `:1070`; `lib/lowering/compile-emit.chiral:389` | ENFORCED (`E171`) |
| the syscall set | the permitted set `SC1` built (`E76`); the seccomp default-deny filter `SC3` open (`E77`); the checker's crossing refusal `SC6` specced (`E261`) | `docs/arcs/syscall-custody-arc.md:178` and its roster | mixed |
| declared reach | the module datasheet, `E161`, built | `docs/elements/ledger.md:309` | built |
| linear handles | a record with a quantity-1 field registered linear at load, `CK31`, built (`E242`); a closure over a linear value, `E260`, at `design` | `docs/arcs/checker-core-arc.md:231`, `docs/elements/ledger.md:513` | ENFORCED for records, DESIGNED for closures |
| the extern table | `N70`, every compiler-known extern admitted at its fixed type, `specced` as `E262` | `docs/arcs/enforcement-arc.md:624` | DESIGNED |
| the image | one RWX `PT_LOAD`; the W^X split is a named follow-on, and the typed W^X loader is `E20` at `design` | `lib/lowering/x64/elf.chiral:59-64`, `records/memory-discipline.md:162` (MD-17), `docs/arcs/runtime-loading-arc.md:102` | IMPLEMENTED |
| emitted opcodes | no `clflush`, `lfence`, `mfence` or `rdtsc` under `lib/lowering`, by grep 2026-11-08; the speculated-read emit rule is unrostered | `docs/definitions/bug-classes.md:475` | none |
| open soundness holes | PRB-146 to PRB-149 and PRB-177 `OPEN`, each with its repro; PRB-102 `OPEN`, the reader accepting bidi controls and confusables, owned by `surface-syntax/SY8`, blocked on the typed-text call | `records/lenses/problems.md:2041-2080`, `:2452`, `:1435`; `docs/arcs/surface-syntax-arc.md:197` | none |
| pair comparison in the tree | `LE20` (`E169`) and `N13` compare the source evaluator with the tal evaluator on one program; both open | `docs/arcs/lowering-and-emit-arc.md:297`, `docs/arcs/enforcement-arc.md:567` | DESIGNED |
| a measured timing test | `crypto-primitives/K54` Shape D, dudect, set aside because no named mutant reddens it every run | `docs/arcs/parts/crypto-primitives-K54.md:195-206` | doc |
| the verdict vocabulary | `Judg` at `lib/typing/diag.chiral:99`, and `Reason` at `lib/typing/diag.chiral:126` | `lib/typing/diag.chiral` | ENFORCED in part, per [[goals/enforcement]] condition 2 |
| native judges | 15 `prog/gate-*.chiral` files, the shape a battery judge takes | `prog/gate-effect-row.chiral` and siblings | ENFORCED in part |
| inbound verification | CUT with the Python oracle; the generic re-checker is `bridge/C5`, open | `docs/definitions/status-ledger.md:229`, `docs/arcs/bridge-arc.md` roster | none |

No gate in the tree runs a program it did not check. Every shard above serves a
checked program or the compiler's own output.

## What is missing, and its structure

| group | owns |
|---|---|
| G0 the seat | a metered run with a named effect row, in the evaluator and on the native image, and the verdict each gate answers. Realizes `N74` |
| GA resources | growth of cost with input; exhaustion itself is G0's fuel |
| GB authority | every crossing attempted, denied or not, read against declared reach; handles open at exit |
| GC flow | pairs of runs that differ only in a secret, compared on every observable; timing by dudect |
| GD behaviour | runs under varied clock, environment and host compared; edge inputs and declared properties under fuel |
| GE malicious use | per-hole detectors; checking itself metered; output bombs; escapes; replay against split personality |
| GF physical | speculative gadgets; flush and hammer shapes; fault injection; agreement across targets |
| GR the residue | the class no gate decides, named and held by agreement |
| GX admission | which record lets a program run, and the battery as a dispatched phase. Realizes `N75` with GA to GF |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| GE -> G0 | against the numbering | the checker runs before the seat does, and an unknown program can bomb it. `UP13` precedes any source reaching the checker from outside, so one row of GE gates G0 |
| GE -> GX | against the numbering | admission trusts the checker's acceptance, and an open soundness hole makes that acceptance false. `UP11` and `UP12` are what let a static pass admit at all while a PRB is open |
| GF -> GB, GC, GF | against the numbering | while the image is one RWX segment a program can write code after any scan, so every image scan and every trace is a claim about the image as loaded. `UP15`'s limit, and `E20` beneath it, bound every row that reads emitted code |
| GX -> G0 | against the numbering | what counts as admitting evidence (`UP22`, folded into `E359`) fixes the verdict kinds `UP3` carries |
| GD <-> GC | sideways | `UP7` and `UP9` share one comparator over traces; whichever builds first builds it |
| GR -> outside | out of the arc | peer exchange needing no family rests on the port's re-check, and inbound verification is CUT (`docs/definitions/status-ledger.md:229`). Until `bridge/C5` builds, the claim holds as doctrine and has no code |

## REQUIREMENTS

1. **Running out is a value.** A program run unseen runs under fuel threaded
   through every step and priced in `N30`'s units, with a named effect row, and
   ends in a fuel-out verdict when the fuel is spent. Observed: a non-halting
   fixture answers fuel-out inside `tools/contain/contain.sh` under its cap, and
   a mutant that stops charging fuel is convicted by the time cap.
2. **Every Shard 8 class has a gate or a named holder.** Each of the 25 classes
   has a verdict that names it, a hostile fixture that trips it, a benign fixture
   that passes it, a run mutant of the detector (`records/author-calls.md:549`),
   and a [[bug-classes]] row with an owner. Observed: one dispatched phase prints
   a count per class, and a class with no fixture pair is a failing line.
3. **Every open soundness hole has a live detector, and only open ones do.**
   Observed: each `OPEN` soundness PRB in `records/lenses/problems.md` (today
   PRB-102, PRB-146 to PRB-149, PRB-177) maps to one detector, and a check fails
   on an open PRB with none or a closed PRB whose detector still runs.
4. **A verdict is a value with its evidence and a kind.** Each gate answers in
   the `Judg`/`Reason` vocabulary with its inputs, fuel and trace digest, marked
   proof, gate or evidence. Observed: a statistical pass or a scanner's silence
   carries kind evidence, and no evidence verdict admits a program alone.
5. **Only a program that shows itself legitimate runs.** On the canonical
   profile a program runs when the checker accepts it with one of the four bound
   forms, or when its battery record covers every class with no failing verdict;
   a program that passes leaves the battery for its proven bound
   (`records/author-calls.md:758`). Before either holds, an admitted program
   runs only for the battery, inside the envelope, and on the canonical profile
   for nothing else (`records/author-calls.md:797`). Another profile may admit
   use runs earlier only while the run cell holds an early-use grant, minted by
   the `early-use` ceremony or by a guard the profile names over the battery
   record, never by a bare setting (`E359`,
   `docs/arcs/parts/unknown-program-UP25.md:230-300`). Observed: a fixture with
   neither is refused before any step that is not a gate, and a use run with no
   early-use grant is refused. ⚑ **2026-11-19, from `E359`:** the requirement
   read "refused before its first step", which the battery's own runs of the
   program contradict under `E359`'s four stages (`:758`, *"just do gates until
   it isn't arbitrary anymonre"*).
6. **The residue is named and claimed by no gate.** Observed: a decision states
   which outputs are claims about the outside world, held by agreement across
   independent sources, and the battery's report lists them apart from its
   verdicts.

## Roster

Every row names its precedent from FD-175 by section, or says FD-175 has none,
and its dependency.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `unknown-program/UP1` | the metered evaluator: fuel threaded through every step, the callee's spend returned to the caller, each step priced in `N30`'s counted units, fuel-out answered as a value, and each crossing a call through a named effect row that logs it allowed or denied. Starts from `lib/lowering/tal/eval.chiral`, whose fuel bounds depth only (`:143-175`). Precedent: Wasmtime fuel, the same program and fuel stopped at the same point; Broken Metre, gas priced apart from real cost diverging up to 50x, answered by pricing from the grade (FD-175 §2). Depends on `N30` (`E38`) and `enforcement/N8` (`E18`), whose interpreter answers 0 for comparisons (`:97-106`) | G0 | primitive | bind | 1 | open | `unminted` |
| `unknown-program/UP2` | the native run cell: an emitted image run under a memory cap, a step and time cap, its own pid namespace, an empty environment with no inherited descriptor past the declared ones and a fixed clock, and a default-deny syscall filter in log mode, every attempt recorded. Precedent: Wasm modules declare their imports at load (FD-175 §1). Depends on `tools/contain/contain.sh`, `syscall-custody/SC1` (`E76`) and `SC3` (`E77`) ⚑ **2026-11-19, from `UP25`'s design:** a "log mode" filter built on `SECCOMP_RET_LOG` lets the call through, so it records an attempt without refusing it; the run cell's refusal must use a refusing action, with logging beside it ⚑ **2026-11-19, from `E359`'s SPEC audit:** the cell's filter refuses through `SECCOMP_RET_USER_NOTIF` (an errno refusal is never recorded), checks the architecture and x32, and refuses `seccomp` and `prctl`; this row owes how the cell enters the image with `execve` refused after entry ⚑ *2026-11-19, from `E359`'s revisit (`records/unknown-program.md` UP-04): a sealed build runs in this cell through `E360`'s launcher; the cell's filter admits `prctl` only at PR_GET_DUMPABLE and PR_SET_DUMPABLE 0, and its supervisor continues exactly two execs, the cell's entry of the launcher and the launcher's one `execveat`, after reading `/proc` and the path, argv and envp from the process's memory* | G0 | tool | connect | 1, 2 | open | `unminted` |
| `unknown-program/UP3` | the verdict record: every battery gate answers a `Judg`/`Reason` value carrying inputs, fuel, trace digest and a kind, proof, gate or evidence. Precedent: dudect, where a pass does not prove constant time, which is the evidence kind (FD-175 §4). Depends on [[goals/enforcement]] condition 2's cell J and on `E359` (which folded `UP22`) for what each kind admits ⚑ **2026-11-19, from `E359`'s SPEC audit:** this row keeps the verdict record's constructor, which `E359`'s stage transitions take as evidence | G0 | law | bind | 4 | open | `unminted` |
| `unknown-program/UP4` | cost growth: inputs searched with steps and peak memory as the fitness, and the program run at several input sizes with its growth fitted against a declared or proven bound. Precedent: SlowFuzz, 41x on insertion sort and about 300x on bzip2; growth fitting found no source (FD-175 §3). Depends on `UP1`'s step count, `N30` (`E38`) for the bound, `checker-core/CK29` (`E47`) for sizes | GA | tool | new | 2 | open | `unminted` |
| `unknown-program/UP5` | the attempt log: every effect or system call outside the declared row, and every read of an absent source (environment, file, network, clock), a verdict, with attempted reach read against the datasheet's declared reach. Precedent: Wasm declared imports (FD-175 §1); FD-175 has none for the ambient probe. Depends on `UP1`, `UP2`, `E161`, `syscall-custody/SC6` (`E261`) for the static refusal | GB | tool | connect | 2 | open | `unminted` |
| `unknown-program/UP6` | handles at exit: handles still open at exit and a second close each a verdict, for every handle kind the type system does not yet hold linear; a kind's check retires when its type holds it. FD-175 has none. Depends on `checker-core/CK31` (`E242`) and `E260` | GB | tool | new | 2 | open | `unminted` |
| `unknown-program/UP7` | the pair-run comparator: the program run on pairs of inputs differing only in the part declared secret, with public outputs, exit code, allocation sizes, the address and size trace and the step count compared. Precedent: secure multi-execution; hypertesting's violating trace pairs (ICSE 2024); QuickCheck noninterference, where testing unwinding beats testing the property (FD-175 §4). Depends on `UP1`'s trace; a program carrying a flow proof is held by the checker instead (`docs/definitions/bug-classes.md:409`, `E44`, `E59`, `E60`, held by no arc) | GC | tool | new | 2 | open | `unminted` |
| `unknown-program/UP8` | timing by dudect: fixed against random input classes, Welch's t over steps and over wall time on the native cell, recorded as evidence; its run mutant plants a secret-keyed delay, which answers the gate rule `K54` Shape D could not meet. Precedent: dudect, \|t\| over about 4.5 to 5 a leak, a pass no proof (FD-175 §4). Depends on `UP2`, `UP3`; one tool with `crypto-primitives/K54` as a second consumer | GC | tool | new | 2, 4 | open | `unminted` |
| `unknown-program/UP9` | the varied-run comparator: repeated runs and runs under varied clock, inputs, environment and host compared, divergence a verdict; it answers determinism and the dormant trigger alike. Precedent: Wasmtime, where fuel alone does not make a run deterministic (FD-175 §2); FD-175 has none for dormant triggers. Depends on `UP1`, `UP2`, and `UP7`'s comparator | GD | tool | new | 2 | open | `unminted` |
| `unknown-program/UP10` | edge inputs and declared properties: coverage-guided input generation under fuel, each trap, wrong answer or fuel-out on a small input a verdict, and each declared property tested over generated inputs. Precedent: QuickCheck (FD-175 §4); coverage-guided fuzzing is named in the bank and has no FD-175 source. Depends on `UP1`, and shares `UP4`'s search | GD | tool | new | 2 | open | `unminted` |
| `unknown-program/UP11` | per-hole detectors: one detector per open soundness PRB, matching its trigger's shape in source, run before checking; it retires when the hole's element builds, and a check pairs open PRBs with live detectors. Today PRB-146, PRB-147, PRB-148, PRB-149, PRB-177. FD-175 has none; each PRB's repro is the precedent. Depends on the PRB register and the closing elements (`E277` to `E279` for the named routes of PRB-147 to PRB-149, MD-17) | GE | tool | new | 3 | open | `unminted` |
| `unknown-program/UP12` | the source-display detector while PRB-102 is open: unknown source carrying bidi controls, invisible characters or confusable identifiers refused before reading; it retires when `surface-syntax/SY8` builds the reader's refusal. Precedent: Trojan Source, CVE-2021-42574 and CVE-2021-42694, mitigated by refusing unterminated bidi controls (FD-175 §5). Depends on PRB-102 and `SY8`, blocked on the typed-text call | GE | tool | new | 3 | open | `unminted` |
| `unknown-program/UP13` | checking metered: conversion takes fuel and answers `v-fuel` (`lib/typing/kernel-core.chiral:43`), a refusal evaluates nothing (`E289`, whose rows S0 to S2 reached 1024 MB in the quote), and checking unknown source runs inside `UP2`'s cap. FD-175 has none; `E289` is the in-tree precedent. Depends on `checker-core/CK49` (`E289`) and `N74` | GE | law | bind | 1, 2 | open | `unminted` |
| `unknown-program/UP14` | output bombs: output size held to its declared bound, and the expansion ratio measured where a consumer decodes it. Precedent: bzip2's 300x under SlowFuzz (FD-175 §3). Depends on `UP1` and `N30` (`E38`)'s space grade for the bound | GE | tool | new | 2 | open | `unminted` |
| `unknown-program/UP15` | escapes: an unknown program reaches the outside only through the extern table at fixed types, carries no hand TAL and no computed jump; a write to code stays a named limit while the image is one RWX segment. Precedent: Java's complex verifier led to sandbox escapes (FD-175 §1). Depends on `enforcement/N70` (`E262`), MD-17's RWX segment (`lib/lowering/x64/elf.chiral:59-64`) and `E20` for the split | GE | law | connect | 2 | open | `unminted` |
| `unknown-program/UP16` | split-personality replay: the native run's crossings recorded at the filter with no other instrumentation, and replayed into the instrumented evaluator, divergence a verdict. Precedent: Balzarotti et al., record on a reference host and replay in the analysis host (FD-175 §5). Depends on `UP1`, `UP2`, `UP5`'s log as the recording | GE | tool | new | 2 | open | `unminted` |
| `unknown-program/UP17` | speculative gadgets: emitted code scanned for a bounds check followed by a load it should guard, and run under forced misprediction; a scan's hit is a verdict and its silence evidence. Precedent: oo7 (all fifteen v1 patterns), SpecFuzz, Teapot, and Kasper's finding that pattern scanners are imprecise (FD-175 §6). Depends on `UP2`, `UP3`; the structural fix is the unrostered emit rule at `docs/definitions/bug-classes.md:475` | GF | tool | new | 2, 4 | open | `unminted` |
| `unknown-program/UP18` | flush and hammer shapes: the image's opcode set held to the set `lib/lowering/x64/mach.chiral` emits, so a flush or timer instruction in an image is a verdict, and row-hammering access patterns found statically. Precedent: Flush+Flush evades counter-based detection; MASCAT; clflush is x86's alone (FD-175 §6). Depends on `UP15`, since an RWX image can write its opcodes after the scan; `docs/definitions/bug-classes.md:476` stays a named limit | GF | tool | new | 2 | open | `unminted` |
| `unknown-program/UP19` | fault injection: the emitted code run under several fault models at once, instruction skips of 1 to 10 and register bit flips, each result compared with the clean run. Precedent: software glitch simulators; FIVER and FIRMER; a countermeasure for one fault model weakening another (FD-175 §6). Depends on `UP2` | GF | tool | new | 2 | open | `unminted` |
| `unknown-program/UP20` | agreement across targets: the evaluator and the native image run on the same inputs and compared, the evaluator fixing overflow and division. Precedent: Wasmtime's relaxed SIMD and NaN (FD-175 §2). Depends on `enforcement/N8` (`E18`) and `lowering-and-emit/LE20` (`E169`), which compares source with tal | GF | tool | connect | 2 | open | `unminted` |
| `unknown-program/UP21` | the residue: an output whose truth is a claim about the outside world is named as residue, held by agreement across independent sources, and kept out of every verdict. FD-175 has none; the doctrine is `docs/definitions/category-bridge.md:70-71`. Depends on [[banks/evidence-and-split]] and `bridge/C5` | GR | decision | new | 6 | open | `unminted` |
| `unknown-program/UP22` | admission: the canonical profile runs a program accepted with one of the four bound forms (`records/author-calls.md:758`), or one whose battery record covers every class with no failing verdict and no evidence verdict standing alone; a passing program leaves the battery for its proven bound, and an unbounded mark stays absent until `N74` and `N75` are judged strong enough. FD-175 §1, the consumer validates and the producer is never trusted. Depends on `N74`, `checker-core/CK22`'s flip, `UP3`, `UP11` ⚑ **2026-11-19: folded into `E359` (`unknown-program/UP25`), which carries every clause and these dependencies** | GX | decision | new | 5 | folded | `E359` |
| `unknown-program/UP23` | the battery phase: one dispatched suite phase over a hostile corpus and a benign corpus, a fixture pair per class, each detector with a run mutant, a count printed per class. Precedent: FD-175 as a whole, one method per family. Depends on every GA to GF row and `records/author-calls.md:549` | GX | tool | new | 2 | open | `unminted` |
| `unknown-program/UP24` | a battery gate for the sealed build: the gate runs a program's `(placement … (observer sealed))` build and asserts that the seal's rows X1 to X5 hold (dumpable 0, no tracer already attached, `perf_event_paranoid` at least 1, `/proc` present, a `memfd_secret` page held), so a program nobody trusted that declares sealed is observed sealed. From `lowering-and-emit/LE58`'s design (`docs/arcs/parts/lowering-and-emit-LE58.md` §5e row 13, §7); the battery itself is `enforcement/N75`. **Blocking condition**: `LE58` minted ⚑ **2026-11-19, from `E360` (LE58's re-audit):** under `:790`'s (g) this gate installs the root set-group-id launcher and runs the canonical build through it, so X4's meaning changed; the row names X1 to X5 only and owes the launcher's rows | GX | tool | new | 2 | designed | `unminted` |
| `unknown-program/UP25` | the admission ceremony for unchecked code (`docs/decisions/decision-capability-model.md` item 5; the author, 2026-11-19: "unchecked ceremony to force checked and secure that unchecked time"): unchecked code enters only through a ceremony that records who admitted it and under which grants, sends it toward the checked path (typed, then judged, or accepted with one of `records/author-calls.md:758`'s four bound forms), and until then runs only inside the secured envelope: `UP2`'s run cell, `UP1`'s fuel, `syscall-custody/SC3` and `SC9`, and the seal floor (`lowering-and-emit/LE58`), with its grants held at the floor the ceremony set. The design states what is admitted at each stage, what ends the unchecked time (checked, refused, or expired), and the ceremony's factors under `docs/decisions/decision-ceremony.md`. **Blocking condition**: none to design ⚑ **2026-11-19, DESIGN audit: blocked on `records/author-calls.md:797`** (real use in stage 2); 11 fixes in place. `:797` ruled 2026-11-19: not on the canonical profile, a profile admits it through a ceremony or another checked means. ⚑ **2026-11-19, re-audit of stage 2 and question 3b: PASS**; a profile reaches use runs in stage 2 only through an early-use grant, minted by an `early-use` ceremony (a third `KC82` member) or a guard the profile names over the battery record, the envelope unchanged and results marked; ready to mint | GX | decision | new | 5 | specced | `E359` |

### Coverage

Run 2026-11-08.

- **Every requirement is served.** 1 by `UP1`, `UP2`, `UP13`; 2 by `UP2`,
  `UP4` to `UP10`, `UP13` to `UP20`, `UP23`; 3 by `UP11`, `UP12`; 4 by `UP3`,
  `UP8`, `UP17`; 5 by `UP22` (folded) and `UP25` (`E359`); 6 by `UP21`.
- **Every row serves a requirement.** All 23 carry a `req`.
- **Every origin holds against the section above.** `bind` rows start from a
  shard listed there: `UP1` the tal evaluator, `UP3` the `Judg` vocabulary,
  `UP13` `v-fuel` and `E289`. `connect` rows join built or specced pieces:
  `UP2` the contain tool and the syscall rows, `UP5` the datasheet and the
  crossing refusal, `UP15` the extern table and the image, `UP20` the two
  evaluators. The `new` rows have no shard in the tree; the grep for emitted
  flush and timer opcodes and the absence of any gate that runs an unchecked
  program are the measurements behind them.
- **Every Shard 8 class has a holder.** The 25 classes map as follows. GA:
  `:148` `UP1`, `UP2`; `:149` `UP4`. GB: `:150` `UP5`; `:151` `UP2`, `UP5`;
  `:152` `UP6`. GC: `:153`, `:155`, `:156` `UP7`; `:154` `UP8`. GD: `:157`
  `UP9`; `:158` the port's verify, `bridge/C5`, outside this arc; `:159`, `:160`
  `UP10`. GE: `:161` `UP11`; `:162` `UP13`; `:163` `UP14`; `:164` `UP15`;
  `:165` `UP12`; `:166` `UP9`; `:167` `UP16`. GF: `:168` `UP17`; `:169`, `:170`
  `UP18`; `:171` `UP19`; `:172` `UP20`. The residue `:173` is `UP21`.

### `N74` and `N75`, folded

`enforcement/N74` (`docs/arcs/enforcement-arc.md:1665`) is realized by `UP1`
(the evaluator and its fuel), `UP2` (the same bound on the native image), `UP13`
(fuel applied to checking itself) and `UP22` (the hand-off from fuel to a proven
bound). `enforcement/N75` (`:1666`) is realized by `UP3` to `UP12`, `UP14` to
`UP20` and `UP23`. Both rows stay in the enforcement arc as the obligations;
this arc carries their build.

## Resume state

Opened 2026-11-08 from `records/author-calls.md:758`, Shard 8 and FD-175, queue
row MO113 (`.planning/DISPATCH-QUEUE.md:1193`). No row designed, none minted.

- FD-175's sources are unpinned; MO112 pins them, and every precedent cited in
  the roster leans on that pin before a design quotes it.
- The goal half is `UNWRITTEN`: the adversarial aim needs an author call to
  amend [[goals/enforcement]] or open a goal. ⚑ Written 2026-11-19 as [[goals/enforcement]] condition 6 (`:772`, MO192).
- [[bug-classes]] holds rows that touch several of the 25 classes: the five in
  the header, and `:67` ambient authority, `:73` non-termination, `:74`
  unbounded allocation, `:75` handle and fd leaks, `:449` the checker accepting
  a program that crashes. Those rows hold the class for checked code. No sweep
  of the 25 against the register has run; requirement 2 owes it, a row added
  where none fits and this arc named as owner of each class's unknown-program
  half.
- First designs in dependency order: `UP1`, `UP13`, `UP22`. `UP1` shares
  `lib/lowering/tal/eval.chiral` with `enforcement/N8` and `N13`, so one writer
  holds that file at build time.
