---
row: baseline-alignment/AL11
arc: baseline-alignment
title: Phase 12 runs the candidate compiler. The judge passes `CHIRALITY_COMPILE` on each child's command, the bounded run keeping its empty envp. Owns PRB-175
kind: tool
origin: new
req: 1
status: audited
updated: 2026-11-18
---

# baseline-alignment/AL11: Phase 12 runs the candidate compiler

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Provenance.** Element 1 of the joint design
[[arcs/parts/baseline-alignment-AL1]], split out 2026-11-18 because
`tools/pack/pack.py` mints one element per row. The sections below are that
design's sections for PRB-175 alone, and §7 carries the DESIGN audit that
passed element 1 (`53898e2d`). The umbrella row `AL1`, "repair every gate that
can pass by looking at nothing", stays open; this row leaves it open.

## 1. The obligation

- **The row:** a gate that claims to judge the candidate compiler builds every
  subject with the candidate. Today Phase 12 judges the promoted binary under
  any candidate.
- **Serves:** requirement 1 of [[arcs/baseline-alignment-arc]], "No gate in the
  tree can pass by looking at nothing."
- **Goal:** [[goals/presentability]], condition 3, "They can run the tests and
  read the result, and a green suite means what it says. Observed by every gate
  row naming a mutant that is actually run."

## 2. What the tree holds

Measured 2026-11-18 at the working tree over `c95724d4`.

- **Bank.** No bank holds this row's concept, a gate reaching the subject it
  names. Searched `docs/banks/INDEX.md`: [[banks/verification]] holds what is
  verified and by which floor, and names no candidate routing. The nearest
  refraction is the coverage map's obligation "the suite judges the candidate
  in every phase" (`docs/definitions/verification-coverage.md:132`), derived
  from `docs/definitions/working-discipline.md:19-21` ("you test that binary").
  The instance below is a measured defect at cited lines, so no feature is
  being named; the missing bank is reported for the session (§5 Q10).

### 2a. PRB-175: the bounded run's child environment

| what exists | where | rung | reached by |
|---|---|---|---|
| the bounded run's child, mode 0: execve with envp one NULL word | `lib/lowering/tal/sys.chiral:2540-2544` in `nb-cmd-child` (`:2487`) | IMPLEMENTED | every `proc-spawn` (`lib/runtime/proc.chiral:222`), so every `gj-run-argv` |
| mode 1, ELF bytes: execveat with envp `[NULL]` | `lib/lowering/tal/sys.chiral:295-301` in `nb-sys-exec-elf` (`:277`) | IMPLEMENTED | `nb-run-elf` (`:489`), the test floor's `run-elf` (`lib/evidence/test-floor.chiral:97`); `gj-run` takes mode 0, through `gj-run-argv` (`lib/evidence/gate-judge.chiral:165-167`) |
| the judge floor's spawn, no env parameter | `gj-run-argv`, `lib/evidence/gate-judge.chiral:164`, `:168-183` | IMPLEMENTED (E208, E241, E257) | 24 of the 25 judges under `prog/gate-*.chiral`; `prog/gate-registration.chiral` spawns nothing |
| the empty envp as stated policy | `docs/elements/specs/E33-process-spawn-SPEC.md:190`, residue: "validated `envp` parameter" | DESIGNED, unminted | nothing |
| the front door's compiler choice | `bin/chirality:61-65`, `CHIRALITY_COMPILE` else `bin/chirality-bin` | IMPLEMENTED | every `bin/chirality compile/check/run` |
| Phase 12's front end: no `CC`, requires the promoted binary | `tools/test/test-floor.sh:30`, `:38-46`; its claim at `:22-24` | IMPLEMENTED | `run_phase 12`, `tools/test/run-tests.sh:156` |
| Phase 12's judge spawns `bin/chirality` with no compiler named | `gtf-compile`, `prog/gate-test-floor.chiral:171-174`; `gtf-check`, `:176-179`; called at `:269`, `:311`, `:334` | IMPLEMENTED | the run, reject and mutant rows |
| the working form: the judge names the compiler in the child's command | `gi-compile`, `prog/gate-i64-str.chiral:216-221`, header `:9-14`; front end `tools/test/i64-str.sh:94-95` | IMPLEMENTED (E273) | Phase 71 |
| the same fact recorded at E273's build | `records/substrate-floor.md:68` | record | nothing acted on it |

**Probes, run 2026-11-18, each under `tools/contain/contain.sh -m 1024 -t 600`,
judges built by `judge_build` with the promoted binary, the parent's
`CHIRALITY_COMPILE=/bin/false`.**

- P1, the child's environment. A judge whose child is `/bin/sh -c` exiting 7 when
  `CHIRALITY_COMPILE` is set, 5 when `HOME` is set, 3 otherwise: **exit 3**, with
  the parent printing both variables set. The child gets neither, so the cause
  PRB-175 names by reading is confirmed by a run. Peak 33 MB.
- P2, Phase 12's two forms under the stub. One judge, two children compiling
  `tools/test/samples/e168_empty_floor.prog` through `bin/chirality`: today's
  `gtf-compile` command exits **0** and writes a 2,150,776-byte ELF, built by
  `bin/chirality-bin`; Phase 71's form with `CHIRALITY_COMPILE="$3"`, `$3` the
  stub, exits **1** and writes 0 bytes. Peak 32 MB. This is §6's mutant M-ENV
  measured before the build.

**Census: which phases run their children under the promoted compiler while
claiming the candidate.** Read 2026-11-18 over the 48 `run_phase` lines of
`tools/test/run-tests.sh:152-426` and the two unregistered judge front ends.

| class | phases | how the candidate reaches the compile |
|---|---|---|
| the front end compiles with `$CC` itself | 3 to 6, 13 to 20, 24 to 33, 36 to 38 (shell) | `CC="${CHIRALITY_COMPILE:-…}"` in each script; Phases 36 and 37 also `export CHIRALITY_COMPILE` (`tools/test/membrane.sh:27`) |
| the front end hands the judge a `cc` line and the judge spawns that path | 41 to 46, 57 to 61, 70, 72, 73, 74, 79, 81, 95, 100; unregistered `n-ary-return.sh`, `transparent.sh` | `echo "cc $CC"`, e.g. `tools/test/positivity.sh:57`; the judge's child is `"$0" <blob` with `$0` the path (`prog/gate-positivity.chiral:80`) |
| the front end builds the ELFs with `$CC` and the judge only runs them | 42, 43, 44, 50, 56 | `"$CC" <blob`, e.g. `tools/test/pin.sh:71` |
| the judge spawns `bin/chirality` and names the compiler | 71 | `CHIRALITY_COMPILE="$3" exec "$0" compile`, `prog/gate-i64-str.chiral:220` |
| **the judge spawns `bin/chirality` and names no compiler** | **12 alone** | the child's envp is `[NULL]`, so `bin/chirality:62` falls through to `bin/chirality-bin` |

Every judge itself is built by the promoted binary on purpose
(`tools/test/judge.sh:54`, witnessed by `prog/gate-registration.chiral:1326`).
The census is a reading; `AL10`'s probe is what turns it into a run.

## 3. The delta

Phase 12's judge names no compiler to the front door it spawns, and the bounded
run hands its child no environment, so the front door falls back to the
promoted binary. Missing: the compiler under test named to every child the
judge spawns, and a row in Phase 12 that goes red when it is not. The empty
envp itself is not the delta (§4 shape A1).

**Verdict:** a real delta.

## 4. The shapes

### Shape A1: the judge names the compiler in the child's command (Phase 71's form)
- **Form:** `tools/test/test-floor.sh` reads `CC` as every other front end does
  and adds a `compiler <path>` line; `gtf-compile` and `gtf-check` take it and
  run `CHIRALITY_COMPILE="$3" exec "$0" compile|check …`, the form at
  `prog/gate-i64-str.chiral:220`. The bounded run keeps its empty envp.
- **Costs:** two files, no `lib/` edit, no promotion.
- **Forbids:** a child seeing any variable the judge did not write into its
  command. Wanted: the one variable that reaches the child is named in the
  judge's source, and its value came from the front end on stdin.

### Shape A2: `proc-spawn` gains a validated env list
- **Form:** a `(List Str)` env parameter on `proc-spawn` and `gj-run-argv`,
  marshalled like argv into `nb-cmd-child`'s envp, as E33's residue proposes
  (`docs/elements/specs/E33-process-spawn-SPEC.md:190`).
- **Costs:** `lib/lowering/tal/sys.chiral`, `lib/runtime/proc.chiral`, the
  judge floor and the call sites of the 24 judges that spawn; a compiler promotion.
- **Forbids:** nothing more than A1. It is the general form, and no consumer in
  the tree needs it: A1 reaches the child with an argument.

### Shape A3: inherit the judge's environment
- **Form:** pass the judge's own envp through `nb-cmd-child`.
- **Costs:** small in code.
- **Forbids:** nothing, which is its defect. Every variable of the session
  reaches every child: `CHIRALITY_CONTAINED` would tell a child `bin/chirality`
  to skip its own containment (`bin/chirality:43`, `tools/contain/contain.sh:71`),
  and `LD_PRELOAD` or `PATH` would change what runs. An inherited environment is
  an authority the bounded run (E241, E257) would hand on unnamed. ⚑ *2026-11-18: the `CHIRALITY_CONTAINED` harm runs the other way. Inherited, the variable makes a child `bin/chirality` exec in place in the judge's bounded group, under the parent's cap (`docs/arcs/parts/baseline-alignment-AL13.md` P4), where the deadline's `cgroup.kill` reaches it. Without it the child escapes to a root-level group the kill misses (AL13 P1, reproduced by its audit, §7). E329 has `contain.sh` read nesting from `/proc/self/cgroup`, which gives the in-place exec whatever the environment. A3 stays rejected for `LD_PRELOAD`, `PATH` and the authority handed on unnamed (BA-49).*

**Prior art.** No `FD` row pins the fork; `grep -n -i 'bazel\|action_env\|env -i\|hermetic' records/findings.md` matched none on topic. Unpinned and owed to a `research` run: Bazel's `--incompatible_strict_action_env` and `--action_env=NAME`, which pass named variables to actions and strip the rest (A1's shape at build-system scale); Nix builders started from a cleared environment.

## 5. The call

**Shape A1**, because the tree already holds the form and its witness (Phase
71, `prog/gate-i64-str.chiral:216-221`), it touches no `lib/` file, and E33's
spec already names A2 as residue for the day a child needs a variable it
cannot be handed as an argument. The variable reaching the child is named in
source, by one name, so it is an argument written into a command and no
ambient authority.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Pass the environment through the bounded run, or name the compiler another way? | RESOLVED: another way, a `compiler` line on the judge's stdin and one variable in the child's command | A1 above; `prog/gate-i64-str.chiral:9-14`, `:220` is the settled form; E33 SPEC `:190` holds the general envp as residue |
| 2 | Which variables pass to a judge's child? | RESOLVED: none through the spawn. `CHIRALITY_COMPILE` alone, written by the judge into the `/bin/sh -c` command from the value its front end handed it | the judge's source names it; P1 measures that nothing else arrives (no `HOME`, no `CHIRALITY_CONTAINED`, so a child `bin/chirality` re-enters `contain.sh` under the judge's cgroup, the safe direction) ⚑ *2026-11-18: the parenthetical is false. With no `CHIRALITY_CONTAINED`, the re-entered `contain.sh` moves the compile out of the judge's cgroup and the suite's cap into a root-level `chirality-contain-*` group, and the compile survives the deadline's `cgroup.kill` (`docs/arcs/parts/baseline-alignment-AL13.md` P1, reproduced by its audit, §7). Phase 12's judge spawned `bin/chirality` with an empty envp before E313 too, so the escape is older than this row and E313 did not cause it. E329 (`docs/elements/specs/E329-contain-nested-by-cgroup-SPEC.md`) closes it in `contain.sh` for every caller by reading nesting from `/proc/self/cgroup`. After that the compile execs in place in the bounded group, under the parent's cap (AL13 P4). The disposition stands on the first ground alone, one variable named in the judge's source, and E313 owes no change (BA-49).* |
| 3 | Which phases run children under the promoted compiler while claiming the candidate? | RESOLVED: Phase 12 alone, by reading | §2a census; the run that confirms it is roster row `AL10` |
| 8 | The stub-candidate probe across the suite | DEFERRED(`baseline-alignment/AL10`) | the class witness; this design's rows witness the instance inside its own phase |
| 10 | No bank for "a gate reaches its subject" | reported | the session decides whether a bank is owed; this design names no feature, only a measured defect |

Question numbers are the joint design's, kept so citations into it still read.
No NEEDS-AUTHOR.

**Position sweep.** Not applicable: the element designs no primitive that
builds, formats, parses, frees, indexes or crosses. A1 edits a judge's child
command.

## 6. The mint packet

- **Elements: one.** A harness edit with no promotion.
- **Band:** `UNASSIGNED`. The arc holds none; it mints the next free number
  tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).

### Element 1: Phase 12 builds under the compiler it names

- **Shape:** A1. **Pipeline:** `direct`. The tree settles the form
  (`prog/gate-i64-str.chiral:216-221`), so it mints and goes to implement with
  no SPEC.
- **Phase:** none new. Phase 12 gains rows.
- **Gate.**
  - S1: the front end writes a stub compiler (a two-line script exiting 1) into
    the scratch directory and hands it as `stub <path>`; `gtf-compile` under the
    stub refuses `e168_empty_floor.prog` (built nothing, nonzero).
  - S2: `gtf-check` under the stub refuses the same fixture.
  - S3: under the `compiler` line, the same fixture builds and runs to its
    header's exit, so S1 and S2 are red for the stub's reason alone.
  - M-ENV, run: a judge built from a copy whose two commands lack the
    `CHIRALITY_COMPILE="$3"` prefix reads S1 and S2 red. Predicted by P2 (today's
    form exits 0 under the stub). The outer judge spawns the mutant judge
    through `gj-run-judge`, the H4 form (`prog/gate-run-cgroup.chiral:259`).
  - After the build, Phase 12 is run once with `CHIRALITY_COMPILE` naming a
    stub and goes red on every run and reject row.
- **Catalog row:**
  `| E<NN> | **Phase 12 builds under the compiler it names**: tools/test/test-floor.sh reads CC and hands it as a compiler line; gtf-compile and gtf-check run CHIRALITY_COMPILE="$3" exec bin/chirality, Phase 71's form; stub rows S1 to S3 and a run mutant hold it | tool | Phase 71's judge (prog/gate-i64-str.chiral:216-221); Bazel strict action env (pinning owed) | internal | PRB-175: the bounded run's child gets envp [NULL] (lib/lowering/tal/sys.chiral:2540-2544), so Phase 12's children fall back to bin/chirality-bin under any candidate; measured 2026-11-18, P1 and P2 of docs/arcs/parts/baseline-alignment-AL11.md | SH |`
- **Ledger row:**
  `| E<NN> | test-floor | design | Phase 12 builds under the compiler it names: a compiler line, CHIRALITY_COMPILE in the child's command, stub rows S1 to S3, mutant M-ENV | baseline-alignment/AL11, PRB-175 | SH |`
- **Size:** 2 files changed, about 70 lines: `tools/test/test-floor.sh` +8
  (the `CC` read at the pattern of `tools/test/i64-str.sh:33-35`, the
  `compiler` and `stub` lines, the stub script, the mutant judge's build),
  `prog/gate-test-floor.chiral` +60 (two signatures, three rows, the mutant
  spawn, the header). Basis: `gi-compile` is 4 lines; a row in this judge is
  about 10. PRB-175 closes FIXED on Phase 12 green with M-ENV at its pin.

- **Related:** [[arcs/baseline-alignment-arc]] rows `AL1`, `AL10`, `AL12`;
  [[records/lenses/problems]] PRB-175; [[verification-coverage]] `:132`;
  `records/author-calls.md:546` (no new gate in shell), `:548` (mutant
  witnesses native).

Every `E#` named here is already minted. The follow-on is roster row `AL10`,
which exists.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level over the joint design, the working tree at
`d929df7e`, committed as `53898e2d`. **Verdict for this element: PASS.**
Element 2 (PRB-90) was BLOCKED on Q12 and is carried by
[[arcs/parts/baseline-alignment-AL12]].

**FIXes applied to the citations this element leans on.**

- The mode 1 row's "reached by" read "`gj-run` of a built ELF". It now names
  `nb-run-elf` (`lib/lowering/tal/sys.chiral:489`) and the test floor's
  `run-elf` (`lib/evidence/test-floor.chiral:97`), and records that `gj-run`
  takes mode 0 through `gj-run-argv` (`lib/evidence/gate-judge.chiral:165-167`).
- The judge count read 25 judges under `prog/gate-*.chiral`. It is 24 of the
  25: `prog/gate-registration.chiral` spawns nothing. Shape A2's cost carries
  the same correction.
- The membrane citation read `tools/test/membrane.sh:11`. The export is at
  `:27`.

**Recorded.** The verdict and the FIXes above are those of `53898e2d`, read
from its message and its diff; the audit left no further record of what it
re-read. The mint is the session's:
`python3 tools/pack/pack.py baseline-alignment/AL11 --mint` is owed.
