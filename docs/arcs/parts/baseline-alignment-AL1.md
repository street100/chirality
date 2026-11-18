---
row: baseline-alignment/AL1
arc: baseline-alignment
title: repair every gate that can pass by looking at nothing. First named instance: phases 29 and 30, `tools/test/encoding.sh:77-78` and `tools/test/recording.sh:109-110`, read `CC` and never `CHIRALITY_COMPILE`, so they judge `bin/chirality-bin` under any candidate ⚑ *2026-10-01: the phases 29 and 30 instance repaired at `948b64f`; `AL10`'s probe is what keeps the class from returning.*
kind: tool
origin: new
req: 1
status: draft
updated: 2026-11-18
---
> 2026-11-18: split into two rows, [[arcs/parts/baseline-alignment-AL11]] (element 1, PRB-175, audited) and [[arcs/parts/baseline-alignment-AL12]] (element 2, PRB-90, Q12 settled); this file stays as the joint design and its audit.

# baseline-alignment/AL1: repair every gate that can pass by looking at nothing

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Scope of this run.** AL1 is the class row. This design takes the two
instances the minor-hole triage of 2026-11-18 sorted IMPORTANT and homed here:
PRB-175 (Phase 12 under a candidate runs the promoted compiler) and PRB-90
(`chirality check` passes what does not lower). Phases 29 and 30 were AL1's
first instance and are repaired at `948b64f` (arc `:87`). PRB-01, also homed on
AL1 by the triage, is outside this run (§5 Q9).

## 1. The obligation

- **The row:** a gate that claims to judge the candidate compiler builds every
  subject with the candidate, and `chirality check` refuses a file one of whose
  own definitions does not lower. Today Phase 12 judges the promoted binary under
  any candidate, and `check` answers OK over a def that cannot lower, with or
  without an entry.
- **Serves:** requirement 1 of [[arcs/baseline-alignment-arc]], "No gate in the
  tree can pass by looking at nothing."
- **Goal:** [[goals/presentability]], condition 3, "They can run the tests and
  read the result, and a green suite means what it says. Observed by every gate
  row naming a mutant that is actually run."

## 2. What the tree holds

Measured 2026-11-18 at the working tree over `c95724d4`.

- **Bank.** No bank holds this row's concept, a gate reaching the subject it
  names. Searched `docs/banks/INDEX.md`: [[banks/verification]] holds what is
  verified and by which floor, and names no candidate routing;
  [[banks/profile]] says the profile judgments run on `chirality check`'s path,
  "compiles and discards the ELF" (`docs/banks/profile.md:41-43`, `:200`), the
  claim PRB-90 tests. The nearest refraction is the coverage map's obligation
  "the suite judges the candidate in every phase"
  (`docs/definitions/verification-coverage.md:132`), derived from
  `docs/definitions/working-discipline.md:19-21` ("you test that binary"). Both
  instances below are measured defects at cited lines, so no feature is being
  named; the missing bank is reported for the session (§5 Q10).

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

### 2b. PRB-90: what `check` lowers

| what exists | where | rung | reached by |
|---|---|---|---|
| the stub entry appended when the blob greps no `(def compile-main` | `bin/chirality:177-178`; the comment `:161-165` says "the loader has already checked every def by then" | IMPLEMENTED | every `chirality check` of an entry-less file |
| the front peels EVERY global; a def that does not peel leaves an `sk-peel` record | `peel-globals`, `lib/lowering/compile-front.chiral:357-370`; `FR` "carries the WHOLE program", `:440-442` | IMPLEMENTED (E243) | `bridge-sig`, `:481-491` |
| the back lowers every peeled def; one it cannot lower is skipped, "not fatal" | `lower-pool`, `lib/lowering/compile-back.chiral:259-276`; `prune-fix` drops defs whose callees went, `:218-223` | IMPLEMENTED | `back-program-x`, `:433-450` |
| a skip refuses only when the entry reaches it | `bridge-sig`'s entry test, `compile-front.chiral:487-488`; emit's `no emitted label for entry`, `lib/lowering/compile-emit.chiral:405-406`; the skip list joins the message at `lib/lowering/compile-all.chiral:60-64` | IMPLEMENTED | `compile-all`, `:65-69` |
| the skip reasons | `SkReason`: `sk-extern`, `sk-callee`, `sk-defunc`, `sk-peel`, `lib/lowering/skip-diag.chiral:15-16` | IMPLEMENTED | the blame chain |
| the declared module extents, the root's forms after the last marker | `lib/module/resolve.chiral:342`, `:385`; `lib/module/loader.chiral:122-140`; `bo-` reader of the same extents, `lib/evidence/blob-owner.chiral:15-25` | IMPLEMENTED | the loader's datasheets; E219's judge |
| the three failure classes on one exit code | `lib/lowering/compile-all.chiral` `fr-err`, `br-err`, `elf-err` each to `ca-err`; `prog/compiler.prog:16-20` exits 1 | IMPLEMENTED | PRB-02, roster row `AL2` |

**Correction to PRB-90's mechanism.** The row and the triage read "nothing in
the file is lowered". The code says otherwise: the front peels every global
and the back lowers every def it can (rows above), and emit runs its gates over
every lowered function (`emit-elf-m`, `compile-emit.chiral:381-395`). What the
check is blind to is the **skip**: a def that does not lower is dropped by
design, and the drop refuses only when the entry reaches it. So the stub
entry is one route to the hole and the hole is wider than the stub.

- P3, run 2026-11-18 under `tools/contain/contain.sh -m 1024 -t 600`: PRB-90's
  own probe body as `env-probe`, **beside a real `(def compile-main (=> I64 I64)
  (lam (n) 7))`**, `chirality check` prints OK, rc 0, peak 16 MB. A file that
  carries an entry passes over a def that cannot lower. Refusing entry-less
  files would leave this green.

**Who relies on today's behaviour.** Read 2026-11-18.

| caller | what it checks | relies on |
|---|---|---|
| Phase 3, `tools/test/check-cli.sh:60-79` | 7 rows, every source entry-less | the stub; its 3 OK rows (`:60-65`) need it, the 4 refusals happen at load |
| Phase 4, `tools/test/profile-target.sh:74-173` | 34 `check` rows, one with a `compile-main` (`:93`) | the stub, for every OK row |
| Phase 15, `tools/test/row.sh:346-350` | `lib/protocol/apc.chiral`, `lib/protocol/render.chiral` as roots | the stub, as a library check |
| Phase 12 reject and punch rows | every `*_reject_*.prog` and `punch/reject_*.prog` | nothing: each carries `^(def compile-main`, measured by grep, and none carries a skipped root def (census below) |
| Phase 12 run rows | `tools/test/samples/e170_port_twin.prog`, compiled and run to its header's exit | the skip silence: `pe-secret-out` (`:74`) is dropped at peel and never called |
| Phase 57, `prog/gate-closure-dispatch.chiral:186-211` | R15, R22, R24, R25, R26, R27, R29 compile and run fixtures that carry a def which does not lower | the skip silence, as E256's stated law: R15 reads "a closure whose arm does not lower refuses only what uses it" (`:186`) |
| Phase 7, `tools/test/run-tests.sh:181-203` | every root with a `compile-main`, compiled by `$CC` directly | the skip silence, for any root def unreachable from its entry |

**Census at audit, 2026-11-18, over `d929df7e`.** A probe compiler built by the
promoted binary from `lib/lowering/compile-all.chiral`'s own pieces (`front-load`,
`front-round`, `back-program-x`) printed the first round's skip list for every
`.chiral` and `.prog` file under `lib/`, `prog/` and `tools/test/samples/`, each
blobbed as `chirality check` blobs it, under `tools/contain/contain.sh -m 1024 -t 600`,
peak 390 MB. A skip is counted against the root when its name, or its prefix
before `$`, is a `def` of the root file.

| measured | count |
|---|---|
| files | 867: 111 under `lib/`, 248 under `prog/`, 508 under `tools/test/samples/` |
| refused before the back (resolve, load, front) | 249 |
| reach the back's skip list | 618 |
| of those, carrying at least one skipped root def | **82**: 12 `lib/`, 13 `prog/`, 57 samples |
| skipped root defs, by reason | 371: 206 `callee`, 141 `extern`, 23 `peel`, 1 `defunc` |
| `check` rows newly refusing | 0 of Phase 3's 7, 0 of Phase 4's 34 (each run with a logging compiler as `CHIRALITY_COMPILE`), 0 of Phase 15's 3, 0 of Phase 12's 22 reject and punch rows |
| `compile` rows newly refusing | Phase 7: `prog/scriba/samples/t7_pty_cap.prog`, `prog/scriba/scriba-test-b1.prog` (and `e42_supervisor_accept.prog`, already known-failing); Phase 12: `e170_port_twin.prog`; Phase 57: 7 rows |

What the 82 hold. Higher-order and polymorphic library defs, which lower only
where a use specializes them: `map-list`, `filter`, `foldl` and the rest of
`lib/prelude/list.chiral`, with `map.chiral`, `maybe.chiral`, `alist.chiral`,
`set.chiral`, `lib/typing/effect-row.chiral` (`extern: higher-order application`).
Record projections returning functions, `lib/lowering/mach/mach.chiral` and
`lib/memory/alloc.chiral` (`body is not a lambda chain`). `Secret` and refined
defs dropped at peel, `lib/capability/secret.chiral:53`, `tools/test/samples/e276/a1.chiral:3`.
Type-level defs dropped at peel, `SecT` in `tools/test/samples/e243/audit_a6.prog:5`.
Invented names seen: `<def>$<n>` (`emit-code$1`, `win-draw-one$0`) and the
program-wide dispatchers `$applyn1` to `$applyn3`, which no root def owns.

## 3. The delta

Two defects, independent in files, gate and cost.

1. **PRB-175.** Phase 12's judge names no compiler to the front door it spawns,
   and the bounded run hands its child no environment, so the front door falls
   back to the promoted binary. Missing: the compiler under test named to every
   child the judge spawns, and a row in Phase 12 that goes red when it is not.
   The empty envp itself is not the delta (§4 shape A1).
2. **PRB-90.** The compile pipeline drops a def that does not lower and refuses
   only when the entry reaches it. Missing: a refusal for a skipped def the
   checked file itself defines, on every compile, so `check` (and `compile`)
   cannot answer OK over a definition that has no object code. Missing too: a
   native gate that holds it with run mutants.

**Verdict:** a real delta, two parts.

## 4. The shapes

### PRB-175

#### Shape A1: the judge names the compiler in the child's command (Phase 71's form)
- **Form:** `tools/test/test-floor.sh` reads `CC` as every other front end does
  and adds a `compiler <path>` line; `gtf-compile` and `gtf-check` take it and
  run `CHIRALITY_COMPILE="$3" exec "$0" compile|check …`, the form at
  `prog/gate-i64-str.chiral:220`. The bounded run keeps its empty envp.
- **Costs:** two files, no `lib/` edit, no promotion.
- **Forbids:** a child seeing any variable the judge did not write into its
  command. Wanted: the one variable that reaches the child is named in the
  judge's source, and its value came from the front end on stdin.

#### Shape A2: `proc-spawn` gains a validated env list
- **Form:** a `(List Str)` env parameter on `proc-spawn` and `gj-run-argv`,
  marshalled like argv into `nb-cmd-child`'s envp, as E33's residue proposes
  (`docs/elements/specs/E33-process-spawn-SPEC.md:190`).
- **Costs:** `lib/lowering/tal/sys.chiral`, `lib/runtime/proc.chiral`, the
  judge floor and the call sites of the 24 judges that spawn; a compiler promotion.
- **Forbids:** nothing more than A1. It is the general form, and no consumer in
  the tree needs it: A1 reaches the child with an argument.

#### Shape A3: inherit the judge's environment
- **Form:** pass the judge's own envp through `nb-cmd-child`.
- **Costs:** small in code.
- **Forbids:** nothing, which is its defect. Every variable of the session
  reaches every child: `CHIRALITY_CONTAINED` would tell a child `bin/chirality`
  to skip its own containment (`bin/chirality:43`, `tools/contain/contain.sh:71`),
  and `LD_PRELOAD` or `PATH` would change what runs. An inherited environment is
  an authority the bounded run (E241, E257) would hand on unnamed. ⚑ *2026-11-18: the `CHIRALITY_CONTAINED` harm runs the other way. Inherited, the variable makes a child `bin/chirality` exec in place in the judge's bounded group, under the parent's cap (`docs/arcs/parts/baseline-alignment-AL13.md` P4), where the deadline's `cgroup.kill` reaches it. Without it the child escapes to a root-level group the kill misses (AL13 P1, reproduced by its audit, §7). E329 has `contain.sh` read nesting from `/proc/self/cgroup`, which gives the in-place exec whatever the environment. A3 stays rejected for `LD_PRELOAD`, `PATH` and the authority handed on unnamed (BA-49).*

### PRB-90

#### Shape B1: refuse a check with no entry
- **Form:** `check` on a file with no `compile-main` exits with a stated reason.
- **Costs:** the front door alone, plus Phases 3, 4 and 15 rewritten.
- **Forbids:** checking a library module. Leaves P3 green: a file with an
  entry still passes over a def that does not lower. Rejected on that.

#### Shape B2: a root def that does not lower refuses, on every compile
- **Form:** after the last round, `compile-all` refuses when the skip list names
  a def the root extent defines (the forms after the last `(end-module …)`,
  the whole blob when there is no marker), unless the def is type-level. The
  message names each such def and its `SkReason`. The stub entry stays and
  stops hiding anything, since every root def must now lower.
- **Costs:** `lib/lowering/compile-all.chiral`, a root-extent name set from the
  front, a promotion with the fixpoint; a census of the roots and check callers
  that carry a non-lowering root def today (§6, SPEC step 0).
- **Forbids:** a root carrying a definition with runtime presence that has no
  object code. Wanted: such a def is dead or broken, and AL6 says each
  deliberate dead one carries a limit row.

#### Shape B3: a check mode that refuses root skips, `compile` unchanged
- **Form:** as B2 inside `check` only.
- **Costs:** a mode signal into a compiler that reads stdin only
  (`prog/compiler.prog:16-20`): an argv flag or a second binary.
- **Forbids:** what B2 forbids, for `check` alone. It makes `check` and
  `compile` two answers, against `bin/chirality:161-164`, "the same front end,
  no second implementation to drift".

**Prior art.** No `FD` row pins either fork; `grep -n -i 'bazel\|action_env\|env -i\|hermetic\|dead code\|unused function' records/findings.md` matched none on topic. Unpinned and owed to a `research` run: Bazel's `--incompatible_strict_action_env` and `--action_env=NAME`, which pass named variables to actions and strip the rest (A1's shape at build-system scale); Nix builders started from a cleared environment; C compilers emit object code for every function of a translation unit whatever its reachability (B2), against `cargo check`, which stops before code generation and so misses errors raised only there (the blindness B2 closes).

## 5. The call

- **PRB-175: Shape A1**, because the tree already holds the form and its
  witness (Phase 71, `prog/gate-i64-str.chiral:216-221`), it touches no `lib/`
  file, and E33's spec already names A2 as residue for the day a child needs a
  variable it cannot be handed as an argument. The variable reaching the child
  is named in source, by one name, so it is an argument written into a command
  and no ambient authority.
- **PRB-90: Shape B2**, because P3 shows the stub is a route and the skip is the
  hole, and `bin/chirality:161-164` rules out B3's two answers.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Pass the environment through the bounded run, or name the compiler another way? | RESOLVED: another way, a `compiler` line on the judge's stdin and one variable in the child's command | A1 above; `prog/gate-i64-str.chiral:9-14`, `:220` is the settled form; E33 SPEC `:190` holds the general envp as residue |
| 2 | Which variables pass to a judge's child? | RESOLVED: none through the spawn. `CHIRALITY_COMPILE` alone, written by the judge into the `/bin/sh -c` command from the value its front end handed it | the judge's source names it; P1 measures that nothing else arrives (no `HOME`, no `CHIRALITY_CONTAINED`, so a child `bin/chirality` re-enters `contain.sh` under the judge's cgroup, the safe direction) ⚑ *2026-11-18: the parenthetical is false. With no `CHIRALITY_CONTAINED`, the re-entered `contain.sh` moves the compile out of the judge's cgroup and the suite's cap into a root-level `chirality-contain-*` group, and the compile survives the deadline's `cgroup.kill` (`docs/arcs/parts/baseline-alignment-AL13.md` P1, reproduced by its audit, §7). E329 closes it in `contain.sh` for every caller by reading nesting from `/proc/self/cgroup`. The disposition stands on the first ground alone, and AL11 (`E313`), which carries this element, owes no change (BA-49).* |
| 3 | Which phases run children under the promoted compiler while claiming the candidate? | RESOLVED: Phase 12 alone, by reading | §2a census; the run that confirms it is roster row `AL10` |
| 4 | `check` with no entry: lower every def, or refuse? | RESOLVED: lower every def, and refuse any root def that does not | B2; B1 leaves P3 green |
| 5 | Which skipped defs refuse? | RESOLVED in principle: a def of the root extent with runtime presence. A type-level def has none and is exempt, [[banks/erasure]] shards A and D. Imported modules' skips stay silent; each library is checked as its own root (Phase 15's form) | the exact predicate over `sk-peel` reasons and invented names (`f$0`, lifted closures, E310's labels) is fixed by the SPEC's census, measured with the candidate |
| 6 | `compile` too, or `check` alone? | RESOLVED: both | `bin/chirality:161-164` |
| 7 | Exit code of the new refusal | DEFERRED(`baseline-alignment/AL2`) | raised as a lowering-class value (`br-err`'s class) so AL2's split lands it without a second edit |
| 8 | The stub-candidate probe across the suite | DEFERRED(`baseline-alignment/AL10`) | the class witness; this design's rows witness each instance inside its own phase |
| 9 | PRB-01, no emit-stage refusal in Phase 3 | DEFERRED(`baseline-alignment/AL3`) | homed on AL1 by the triage; outside this dispatch; it is residue of the repaired check gate, AL3's subject |
| 10 | No bank for "a gate reaches its subject" | reported | the session decides whether a bank is owed; this design names no feature, only two measured defects |
| 11 | Imported non-lowering defs, e.g. the env family | DEFERRED(`sys-face/SF4`) | PRB-89's owner; B2 does not reach them by design (Q5) |
| 12 | B2's predicate against the audit census (§2b): a def that lowers only where a use specializes it, and E256's law that a def which does not lower "refuses only what uses it" | NEEDS-AUTHOR, raised by the design audit 2026-11-18 | as stated, B2 refuses `chirality check lib/prelude/list.chiral` and 11 other `lib/` roots, and turns 7 Phase 57 rows red |

One NEEDS-AUTHOR, Q12, raised at audit.

**Position sweep.** Not applicable: neither part designs a primitive that
builds, formats, parses, frees, indexes or crosses. A1 edits a judge's child
command; B2 adds a refusal over the compiler's own skip list.

## 6. The mint packet

- **Elements: two.** PRB-175's repair and PRB-90's touch disjoint files, run
  under different gates, and constrain nothing in each other: A1 is a harness
  edit with no promotion, B2 a compiler change that lands under the
  serialized-promotion rule. AL1 stays the class row and is not closed by
  either.
- **Band:** `UNASSIGNED`. The arc holds none; each mints the next free number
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
  `| E<NN> | **Phase 12 builds under the compiler it names**: tools/test/test-floor.sh reads CC and hands it as a compiler line; gtf-compile and gtf-check run CHIRALITY_COMPILE="$3" exec bin/chirality, Phase 71's form; stub rows S1 to S3 and a run mutant hold it | tool | Phase 71's judge (prog/gate-i64-str.chiral:216-221); Bazel strict action env (pinning owed) | internal | PRB-175: the bounded run's child gets envp [NULL] (lib/lowering/tal/sys.chiral:2540-2544), so Phase 12's children fall back to bin/chirality-bin under any candidate; measured 2026-11-18, P1 and P2 of docs/arcs/parts/baseline-alignment-AL1.md | SH |`
- **Ledger row:**
  `| E<NN> | test-floor | design | Phase 12 builds under the compiler it names: a compiler line, CHIRALITY_COMPILE in the child's command, stub rows S1 to S3, mutant M-ENV | baseline-alignment/AL1, PRB-175 | SH |`
- **Size:** 2 files changed, about 70 lines: `tools/test/test-floor.sh` +8
  (the `CC` read at the pattern of `tools/test/i64-str.sh:33-35`, the
  `compiler` and `stub` lines, the stub script, the mutant judge's build),
  `prog/gate-test-floor.chiral` +60 (two signatures, three rows, the mutant
  spawn, the header). Basis: `gi-compile` is 4 lines; a row in this judge is
  about 10. PRB-175 closes FIXED on Phase 12 green with M-ENV at its pin.

### Element 2: a root definition that does not lower is refused

- **Shape:** B2. **Pipeline:** SPEC next (`design-to-spec`). The predicate over
  skip reasons and invented names (Q5) and the census need the live code read.
- **Phase:** **114**, the next free: `run_phase 113` is claimed by
  `docs/elements/specs/E311-pi-slot-reads-resolved-over-SPEC.md` and
  `.planning/DISPATCH-QUEUE.md`, and no `Phase 114` or `run_phase 114` appears
  in `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/` or
  `.planning/` (grep 2026-11-18).
- **Gate, Phase 114:** a native judge, `prog/gate-root-lowers.chiral`, front end
  `tools/test/root-lowers.sh`, fixtures under `tools/test/samples/e<NN>/`, the
  compiler under test handed as a `cc` line and as `CHIRALITY_COMPILE` in the
  child's command (Element 1's form).
  - R1: an entry-less root holding PRB-90's `env-probe` body: `check` refuses,
    naming `env-probe` and `extern does not lower: env-open`.
  - R2: P3's file, the same def beside a real `compile-main`: `check` refuses
    the same way, and `compile` refuses with the same line.
  - R3: an entry-less root whose defs all lower: `check` OK.
  - R4: a root with a type-level def: `check` OK.
  - R5: a root importing a module whose own def does not lower: `check` OK,
    the stated scope of Q5.
  - R0: on the promoted base, R1 and R2 read OK; this is the row that shows the
    phase can see the defect it gates.
  - Mutants, run. M1, the refusal unwired in `compile-all`: a mutant compiler
    built over a scratch `lib/` (the form at `tools/test/open-ro.sh:122`), R1
    and R2 red. M2, the ownership filter widened to every skip: R5 red. M3, the
    type-level exemption dropped: R4 red. M2 and M3 run over a small subject
    importing the classifier alone, built over a scratch `lib/`, Phase 71's
    `mut` form, so only M1 builds a compiler.
  - The census beside it: Phases 3, 4, 7, 12 and 15 re-run on the candidate;
    each newly refusing root or check row is either repaired or recorded with
    its def and reason before promotion.
- **Catalog row:**
  `| E<NN> | **A root definition that does not lower is refused**: compile-all refuses when the last round's skip list names a def of the root extent with runtime presence, naming each def and its SkReason; type-level defs and imported modules' skips exempt; check and compile agree; Phase 114 | law | C compilers emit every function of a translation unit; cargo check's stop before codegen (both pinning owed) | internal | PRB-90: a def that does not lower is skipped and refuses only when the entry reaches it (lib/lowering/compile-back.chiral:259-276), so chirality check answers OK over it with or without an entry (P3, 2026-11-18); the stub at bin/chirality:177-178 is one route | SH |`
- **Ledger row:**
  `| E<NN> | compile-all | design | A root definition that does not lower is refused, on check and compile alike; Phase 114, rows R0 to R5, mutants M1 to M3 | baseline-alignment/AL1, PRB-90, AL2 | SH |`
- **Size:** about 8 files, 350 to 450 lines. `lib/lowering/compile-all.chiral`
  +30 (the refusal inside `ca-round`, `:34-64`), the root-extent name set and
  the classifier +40 (the front or `lib/lowering/skip-diag.chiral`), the judge
  +220 (basis: `prog/gate-linear-record.chiral`, 253 lines, a judge of the same
  shape), the front end +100 (basis: `tools/test/linear-record.sh`, 116),
  five fixtures +40, `tools/test/run-tests.sh` +1, `bin/chirality:161-165` and
  the help text reworded, `docs/banks/profile.md:41-43` and `:200` reworded to
  what `check` then does. Plus one promotion at the fixpoint and the census.
  PRB-90 closes FIXED on Phase 114 green with M1 to M3 at their pins.

- **Related:** [[arcs/baseline-alignment-arc]] rows `AL2`, `AL3`, `AL10`;
  [[records/lenses/problems]] PRB-90, PRB-175, PRB-01, PRB-02, PRB-03, PRB-89;
  [[verification-coverage]] `:132`; `records/author-calls.md:546` (no new gate in
  shell), `:547`, `:548` (mutant witnesses native).

Every `E#` named here is already minted. The follow-ons are roster rows that
exist: `AL2`, `AL3`, `AL10`, `sys-face/SF4`.
