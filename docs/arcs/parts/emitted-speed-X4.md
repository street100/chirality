---
row: emitted-speed/X4
arc: emitted-speed
title: the per-pass switch: one transformation turned on alone and graded against the self-hosting fixpoint without editing the pipeline, which is how `dead`'s `33 passed, 9 failed` was taken
kind: tool
origin: new
req: 2
status: audited
updated: 2026-11-07
---

# emitted-speed/X4: the pass set as a value the pipeline takes, and a grade that builds a compiler from it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a transformation is turned on by naming it, with every other
  pass in a chosen state, and the compiler that results is built to its
  self-hosting fixpoint and put under the suite, so the grade the header above
  `opt-tfns` records for `fold` and `dead` (`lib/lowering/compile-back.chiral:229-236`)
  is taken by a tool run and no source edit. The header says of its own
  figures that `dead` alone read `33 passed, 9 failed` by "two single-pass
  builds", and the arc records that "the measurement was taken by editing the
  pipeline" (`docs/arcs/emitted-speed-arc.md:140`).
- **Serves:** requirement 2 of [[arcs/emitted-speed-arc]], "**Every
  transformation this arc adds is graded alone before it ships, and the
  compiler still reproduces itself.**" (`docs/arcs/emitted-speed-arc.md:261-266`),
  whose observable is "a grade for the pass by itself in the form the header
  above `opt-tfns` already carries for `dead` and `fold`, taken without editing
  the pipeline". The arc's first back-edge makes the switch a precondition for
  shipping any pass (`:171-175`), and three designed passes wire behind it:
  `E264` (`docs/arcs/parts/emitted-speed-X3.md:489`), `X10`
  (`docs/arcs/parts/emitted-speed-X10.md:365`) and `X11`
  (`docs/arcs/parts/emitted-speed-X11.md:251-252`, `:386`).
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**", through `E264`, the pass requirement 1 rests on
  and requirement 2 gates. `X10` and `X11` reach requirement 7 through the same
  gate.

## 2. What the tree holds

Measured 2026-11-07 on the working tree, `master` at `6e2d211e` with other
lanes' uncommitted hunks in `lib/` (`sys.chiral`, `proc.chiral`,
`lib/evidence/*`, `render.chiral`, per the session's opening status). The
compiler blob from `prog/compiler.prog` is 1,030,618 B, sha256 prefix
`dfdbc6b20964a89659d2cfe7`. `bin/chirality-bin` (sha256 prefix
`17a6769dc042e467f5fc6345`, 1,757,560 B) built it into a `C1` of 2,007,416 B
that differs from itself at char 98, so the tracked binary predates those
hunks; `C2` and `C3` agree at 2,023,800 B, sha256 prefix
`2de4de90b5a1519b81cae565`, and `C3` is the base every probe below builds
from. Host `claude-sandbox`, 12 vCPU, 7,443,892 kB available, `/proc/loadavg`
1.02 to 1.23. Probes ran from a scratch copy of `lib/` and `prog/` in the
session scratchpad, one at a time.

- **Bank:** [[banks/verification]]. Its Shard 1 is the self-host fixpoint, and
  the bank states that what it proves is stability, and correctness is outside it
  (`docs/banks/verification.md:115-124`), with "A compiler that miscompiles
  *consistently* fixpoints perfectly" at `:103`. Shard 3 is the behavioural
  suite (`:137`) and Shard 7 the run-the-mutant rule (`:260`). A per-pass grade
  composes Shards 1 and 3 under a chosen pipeline, and no shard holds a
  pipeline variant: the bank grades the compiler that ships. Probe `d1` below
  reproduces the bank's claim on today's tree. [[banks/memory]] and
  [[banks/erasure]], which the arc names, hold nothing about grading. No bank
  is added: the switch is one shard of verification, and its home is the
  verification bank's next revisit.

| what exists | where | rung | reached by |
|---|---|---|---|
| the per-TFn pass seat: `opt-tfns` maps `(fold t)` over one def's TFns, hard-coded | `lib/lowering/compile-back.chiral:250-254` | IMPLEMENTED | `lower-pool` at `:275`, `probe-arms` at `:394` |
| the header recording `fold` alone at `42 passed, 0 failed` and `dead` alone at `33 passed, 9 failed` over `tools/test/row.sh`, and `dead` wired whole at `293 passed, 98 failed` | `lib/lowering/compile-back.chiral:229-236` | recorded measurement | nothing re-takes it |
| `fold`, `dead`, and `optimize` composing them as `dead (fold fn)` | `lib/lowering/upper/optimize.chiral:142`, `:196`, `:269` | IMPLEMENTED | `fold` by `opt-tfns`; `dead` and `optimize` by nothing on the shipping path |
| the emit seat's two transformations: the peephole `x64-peep`, and parameter-register residency as `emit-program`'s last argument. `emit` runs the peephole with residency off, `emit-truthful` runs neither, `emit-param` runs both | `lib/lowering/x64/emit.chiral:6-15`, `lib/lowering/mach/emit-core.chiral:570-579` | IMPLEMENTED | `emit` by `emit-elf-m` (`lib/lowering/compile-emit.chiral:394`) and `prog/zero-subject.chiral:99`; `emit-truthful` and `emit-param` by nothing |
| the pool seat: `prune-fix` over the whole erasable pool at both back entries, where `E264`, `X10` and `X11` are designed to sit | `back-program` `lib/lowering/compile-back.chiral:341-345` through `lower-defs` `:278-281`; `back-program-x` `:427-434` | IMPLEMENTED | `ca-round` (`lib/lowering/compile-all.chiral:39`), `prog/e259-region-buffer.prog` |
| the shipping entry: `compile-main` reads fd 0 and calls `(compile-all src "compile-main")`, two arguments and no other input | `prog/compiler.prog:15-20`, `lib/lowering/compile-all.chiral:65-69` | IMPLEMENTED | the BUILD RULE |
| the seam that puts a chosen compiler under the suite: `CHIRALITY_COMPILE` in the CLI, and `run-tests.sh` taking it as its compiler | `bin/chirality:21-23`, `:55-59`; `tools/test/run-tests.sh:48-50` | IMPLEMENTED | `tools/test/mutant.sh`, and every phase through `bin/chirality` |
| a scratch-tree compiler builder: `mutant_build` substitutes a counted literal in a copy of `lib/` and builds; `mutant_fixpoints` runs generations to agreement. Its header names the silent failure of an anchor that matches nothing | `tools/test/mutant.sh:130`, `:238`, `:41-46` | IMPLEMENTED | Phases 3, 4 and 6 (`tools/test/mutant.sh:25-29`) |
| the census, a hand-copy of the per-TFn loop with `fold` written in, because "This root measures the path that ships, so it folds and does not DCE" | `prog/optimizer-census.prog:4-6`, `:34-37` | built, unregistered | `tools/test/opt-census.sh` by hand |
| an environment reader for a compiled program: none that lowers. `render.chiral` records "env-open does not lower, so TERM cannot be read", and the entry stub's crossings are mmap, mprotect, write and exit_group, with no argv read | `lib/protocol/render.chiral:194-195`, `lib/lowering/compile-emit.chiral:44` | absent | nothing |
| the gate-registration rule: a green gate takes the first free phase number, this file the only authority | `tools/test/run-tests.sh:357-359` | ruled 2026-09-06 | every phase |
| every gate is chirality, a judge built by `judge_build` | `records/author-calls.md:545-546` | ruled 2026-10-03 | Phase 41 onward |
| the standing author decision the arc hands this row: the `(regs …)` profile clause, held "when two profiles actually diverge", listed among the standing author decisions the heading marks open and for the author alone, beside the default register discipline, held "only when a tier forces a cost (none has)" | `docs/benchmarks/OPTIMIZATIONS-TODO.md:90`, `:96-97`; the hand-off at `docs/arcs/emitted-speed-arc.md:552-555` | open | nothing |

### Probes

Each probe substitutes one counted literal in the scratch copy, which is the
pipeline edit this row exists to retire, builds `G1` with `C3`, then runs
generations to agreement with a cap at `G4` (`docs/definitions/working-discipline.md:47-51`).
The output sweep compiles every root under `prog/samples/*.prog` that needs no
network, pty or child process, 24 roots, with each compiler through
`CHIRALITY_COMPILE`, runs each with stdin closed under a 10 s limit, and
hashes stdout, stderr and the exit code together.

| probe | substitution | anchor count | fixpoint | size | sweep against `C3` |
|---|---|---|---|---|---|
| `s0` | none, the shipping pipeline | n/a | `C2 == C3` | 2,023,800 B | the reference |
| `d1` | `opt-tfns` runs `(dead t)` in place of `(fold t)` | 1 | `G2 == G3`, `G3 == G4` | 2,023,800 B, 883,469 bytes differing from `C3` | **1 of 24 differs**: `t1_child_ctty.prog` prints nothing where `C3`'s build prints `X`, twice each |
| `e0` | `opt-tfns` runs `t` unchanged, no per-TFn pass | 1 | `G2 == G3`, `G3 == G4` | 2,023,800 B, 878,440 bytes differing | 24 of 24 equal |
| `p1` | `emit-param` in place of `emit` at the emit seat | 1 | `G2 == G3` | 2,019,704 B | 24 of 24 equal |
| `n1` | `emit-truthful` in place of `emit`, the peephole off | 1 | `G2 == G3` | 2,040,184 B | 24 of 24 equal |

Each generation took 3.1 to 4.7 s wall, over 12 timed builds; the 2026-09-29
figure was 0.79 s on an 851,722 B blob (`records/author-calls.md:117`). A
graded set therefore costs about 9 to 14 s to reach `G3` before any phase
runs, and the suite measured 8m46s at `e81a295` on 2026-10-13
(`docs/definitions/status-ledger.md:115-116`).

Three readings follow.

1. **The fixpoint does not separate `dead` from a correct pipeline.** `d1`
   converges at the same generation and the same size as `e0` and `s0`, and
   only the output sweep convicts it. Sizes move in 4,096 B steps (`p1` and
   `n1` sit 4,096 B and 16,384 B off `s0`), so equal size says little; the
   byte comparison and the sweep carry the reading. The sample's comment says it "ALWAYS
   writes one marker byte" (`prog/samples/t1_child_ctty.prog:3-4`); the write
   is `(let (_ (write-fd 1 marker-no)) 1)` at `:24`, a bound crossing lowered
   as an `i-prim` (`lib/lowering/tal/crossing-wraps.chiral:2-3`) whose result
   nothing reads, and `droppable?` drops any `i-prim` whose destination is
   unused (`lib/lowering/upper/optimize.chiral:171-174`). A grade is a fixpoint
   **and** a run of the outputs, and `dead` is the tree's one transformation
   known to fail it, which makes it the switch's calibration subject.
2. **The transformations a switch can select today are four.** `fold` and the
   peephole ship; `dead` and residency are built and off. Both off-state
   pipelines and both on-state alternatives build and fixpoint, so each is a
   real setting and none is a phantom.
3. **The substitution form works and is fragile in the way `mutant.sh` names.**
   Each probe needed one anchor, and the pool passes designed for both back
   entries need two each (`docs/arcs/parts/emitted-speed-X11.md:251-252`).

### Prior art

No `records/findings.md` row pins a per-pass switch. Searched for `bisect`,
`fdisable`, `-passes=`, `fno-`, `pass manager`, `PassManager` and `nanopass`:
the only match is FD-55's nanopass reading (`records/findings.md:1475`,
`:1483`), whose driver evaluates each pass's output over a corpus, which is the
per-pass check and leaves the selection mechanism unstated. **Pinned at FD-168**
(`records/findings.md:5412`, 2026-11-08): GCC's `-fdisable-<pass>` and
`-fenable-<pass>` (reserved for debugging GCC), LLVM's `-passes=` pipeline string
with `-print-changed` naming the passes that changed the program, and GHC's
`-fno-*` flags, each a run-time flag of the shipping binary, Shape A's form;
GCC's `make bootstrap` compares stage 2 with stage 3 and answers pass or fail;
none of the three grades a pass set. No claim below rests on them.

## 3. The delta

Four things are missing once §2 is subtracted.

1. **The pipeline has no pass set.** Each seat names its transformation in the
   source: `fold` at `compile-back.chiral:254`, `emit` at `compile-emit.chiral:394`.
   A setting other than the shipping one exists only as an edited copy, which
   is how probes `d1` to `n1` were taken.
2. **No grade runs a chosen pipeline end to end.** `mutant.sh` builds a
   compiler from an edited tree and scores a phase against it, which is a
   mutant's verdict on a gate. A grade is the reverse reading: the pipeline is
   the subject, the fixpoint and every root's output are the verdict, and the
   tree has no tool that reports it in the header's form.
3. **Nothing proves a grading build computes the shipping pipeline at the
   shipping setting.** Without that control a grade of `P` against "the
   shipping set" compares against a second copy that may have drifted.
4. **The census mirrors the shipping loop by hand** (`prog/optimizer-census.prog:4-6`, the loop at `:132-140`),
   so a pass added to the shipping set leaves the census on the old loop until
   someone edits it.

Two emit entry points, `emit-truthful` and `emit-param`, are the switch's off
and on positions for two transformations with nothing to select them
(`lib/lowering/x64/emit.chiral:8-15`), which is the arc's "three emit entry
points, one reached" (`docs/arcs/emitted-speed-arc.md:142`). The switch
reaches them and they retire into it.

**Verdict:** a real delta.

## 4. The shapes

The pass set has to reach three seats: the per-TFn seat, the emit seat, and the
pool seat where the designed passes go. It has to apply to every program the
graded compiler compiles, the compiler's own blob included, because the grade
is a fixpoint of the compiler under that set.

### Shape A: one binary, the set read at run time

- **Form.** `bin/chirality-bin` reads the pass set from an environment variable
  or argv at `compile-main`, defaulting to the shipping set, and threads it to
  the seats. A grade sets the variable for the build and for every phase.
- **Costs.** The threading Shape B pays, plus a reader the tree lacks: no
  environment read lowers and the entry stub reads no argv (§2), so the stub
  of every program changes to carry `argc`, `argv` or `envp` through to `main`,
  and the shipping compiler gains an input beyond its blob. Read from a file
  or a header line on fd 0 instead, the stub stays as it is and the other
  costs stand: an input beyond the blob, a parse, and a set any caller of the
  shipping binary can choose. A stray variable
  in a user's shell changes emitted bytes with no mark in the source or the
  output, which is the risky shape opted into silently, where P4 wants it loud
  (`PRINCIPLES.md:126-129`). The set arrives as text and is parsed, which puts
  the switch in a parse position under [[banks/attack-position]].
- **Forbids.** Nothing a grade wants. It permits every compile of every user
  program to run a pass set nobody graded.

### Shape B: the set is a value, and the grading root supplies it

- **Form.** A closed sum `Pass` names each built transformation, `p-fold`,
  `p-dead`, `p-peep` and `p-param`, and `shipping-passes` is the list
  `(p-fold p-peep)`. `compile-all-p` takes the list and threads it to the
  per-TFn seat (`opt-tfns`, through `lower-pool`, `probe-arms` and
  `probe-disps`), to both back entries, and to `emit-elf-m`'s emit call.
  `compile-all` is `compile-all-p shipping-passes`, so `prog/compiler.prog`,
  `prog/wield.prog` and `lib/evidence/test-floor.chiral` keep their calls, and
  `back-program` and `emit-elf` keep their signatures the same way. The grade
  writes a scratch root, `prog/compiler.prog` with the list replaced by the set
  under test spelled as constructors, builds it with the promoted compiler,
  runs it to its fixpoint, and puts the agreed generation under the named
  phases and the root sweep through `CHIRALITY_COMPILE`.
- **Costs.** One new module and a parameter through 17 call sites and 7
  definitions in `compile-back.chiral` and `compile-all.chiral`, counted by
  grep for `opt-tfns` (3), `lower-pool` (4), `lower-defs` (1),
  `probe-arms` (2), `probe-disps` (4), `back-program-x` (1) and `ca-round` (2),
  plus `emit-elf-m`. The shipping compiler's input stays its blob alone. A
  graded binary differs from `bin/chirality-bin` by its root, so equality is
  read off what each emits (§5 question 4).
- **Forbids.** A pass set outside the source: no user compile can run an
  ungraded set, since only a root that names one builds it. A misspelt pass is
  a compile error at the root, where a string list would run nothing and look
  green, the failure `mutant.sh` records for a stale anchor (`tools/test/mutant.sh:43-46`).

### Shape C: substitution in a scratch tree, mechanised

- **Form.** The probes of §2, made a tool: per pass, a declared anchor and
  replacement at each seat it touches, built and graded as `mutant.sh` builds a
  mutant. No `lib/` change.
- **Costs.** Nothing in `lib/`. One anchor per seat per pass, two for each pool
  pass, each a literal that rots when its line is edited, counted and refused
  on mismatch as `mutant_build` does.
- **Forbids.** Nothing, and it grades an edited source: the shipped pipeline
  and the graded one are two texts, so a pass's grade and its wiring can
  disagree. Requirement 2 reads "taken without editing the pipeline", which
  this shape does on every run.

### Shape D: a `(passes …)` profile clause

- **Form.** A program's profile names the passes run on it, as the open
  `(regs …)` clause would name a register discipline.
- **Costs.** A profile is per program. Grading a pass over the suite then needs
  every root to carry the clause, or an override that is Shape A or B. It also
  decides the standing question of whether a profile may set code-generation
  knobs, which `docs/benchmarks/OPTIMIZATIONS-TODO.md:90` holds open and says
  never to self-resolve.
- **Forbids.** A grade over programs that declare no profile.

## 5. The call

- **Chosen:** Shape B. It is the one shape that takes the grade with no edit
  and adds no input to the shipping compile: A pays B's threading and a new
  reader in every program's entry stub on top, for a setting any shell can
  change unseen; C edits the pipeline on every run, which requirement 2's words
  refuse; D cannot grade the suite without falling back to A or B. Under B the
  graded pipeline and the shipped one are the same code at two values, and
  promoting a pass onto the shipping set is one constructor added to
  `shipping-passes` after its grade ran that code.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One fork or two with the `(regs …)` clause | RESOLVED: two. The switch decides how the pipeline takes its pass set and builds a grading root; whether a profile may set code-generation knobs stays the standing decision, and this element builds nothing a profile reads | The arc hands this question to this design (`docs/arcs/emitted-speed-arc.md:552-555`). A grade needs the set to reach every program the graded compiler compiles, its own blob included, and a profile reaches one program (§4 D). If the author rules a clause in, it is a second producer of the same `Pass` list. `docs/benchmarks/OPTIMIZATIONS-TODO.md:96-97` stays open; grading residency (`p-param`) measures the cost that "only when a tier forces a cost" waits on and ships nothing. No row in `records/author-calls.md` carries the `(regs …)` decision, which stands only in `OPTIMIZATIONS-TODO.md`, so registering it there is owed, a clerical step for the session |
| 2 | A set or an order | RESOLVED: a set. Each seat runs its passes in the order the seat fixes, and the switch gates them | Each pass's design fixes its seat and order: `X11` after `X10` and before `E264` at both back entries (`docs/arcs/parts/emitted-speed-X11.md:251-252`), `X10` after `prune-fix` and before `E264` (`docs/arcs/parts/emitted-speed-X10.md:365`). The per-TFn seat keeps `optimize`'s order, `fold` then `dead` (`lib/lowering/upper/optimize.chiral:269`) |
| 3 | Which sets requirement 2's grade reads | RESOLVED: the singleton `{P}`, in the header's form, and the pass designs' off-and-on rows read `shipping-passes` against `shipping-passes` with `P` added | Requirement 2's "by itself" (`docs/arcs/emitted-speed-arc.md:262-264`) is the header's "`fold` alone", "`dead` alone" (`lib/lowering/compile-back.chiral:234-235`). `E264`'s and `X11`'s checks read "every suite subject's output equal with the pass off and on through X4's switch" (`docs/arcs/parts/emitted-speed-X3.md:477`, `docs/arcs/parts/emitted-speed-X11.md:373`). One list value carries both |
| 4 | What proves a grading root at `shipping-passes` is the shipping pipeline | RESOLVED: a control row. The grading root built at `shipping-passes` compiles `prog/compiler.prog`'s blob byte-identically to the shipping root `prog/compiler.prog` at its agreed generation built from the same tree; `bin/chirality-bin` stands in for that generation only where it is that generation | The two binaries differ by their roots, so the row compares what each emits. §2 measured the tracked binary's `C1` differing from `C2` at char 98 under other lanes' hunks, so a row read against `bin/chirality-bin` itself goes red with a correct switch whenever the tree is ahead of the promotion. It is one build and two compiles, plus the shipping series where the tracked binary is not that generation, about 9 to 14 s each at §2's rate |
| 5 | A grade's verdict | RESOLVED: three readings per set. The generation of first agreement, capped at `G4`; `N passed, M failed` per named phase under the agreed generation, the whole suite by default; and the roots whose output differs from the shipping set's, named | The fixpoint alone passes `dead` (§2 probe `d1`, and `docs/banks/verification.md:101-104`); the header's form is the phase tally; the root sweep is the reading that convicted `d1`. The BUILD RULE's cap is `docs/definitions/working-discipline.md:47-51` |
| 6 | Is the grade a phase | RESOLVED: no. The switch's own gate is a phase; a grade is a run the pass's build makes before the pass joins the shipping set | Requirement 2 says graded "before it ships" (`docs/arcs/emitted-speed-arc.md:261`), a build step. The switch's gate takes the first free number under `tools/test/run-tests.sh:357-359`, its judge native under `records/author-calls.md:545-546`. The grade's three readings are computed by that judge, and the shell front end builds and runs only, as `tools/test/closure-dispatch.sh:4-9` does: `:546` stops the shell tier growing |
| 7 | Which phases see the graded pipeline | RESOLVED: every phase that compiles through `CHIRALITY_COMPILE`. A phase that builds its own compiler from `lib/` builds the shipping set and grades nothing about `P`, and the grade lists those phases by name beside its tally | `tools/test/run-tests.sh:350-353` records Phase 24's rows running "A COMPILER BUILT FROM THE lib/ UNDER TEST". Which phases do so today is this element's SPEC's first measurement, below |
| 8 | How many phases build their own compiler | DEFERRED to this element's SPEC, as its first measurement before any build step | It needs every phase script read for `judge_build`, `mutant_build` and direct blob builds. No phase ran in this stage, by the run's instruction |
| 9 | The census | RESOLVED: the census root calls the per-TFn seat with `shipping-passes` in place of its own `fold` loop, so the shipping set it measures is the one the pipeline runs; a grade re-runs it from a scratch census root at the graded set, which is requirement 2's "re-pinned" | `prog/optimizer-census.prog:34-37` mirrors the loop by hand today; requirement 2 names `tools/test/opt-census.sh` re-pinned (`docs/arcs/emitted-speed-arc.md:265`) |
| 10 | The two unreached emit entries | RESOLVED: `emit-truthful` and `emit-param` retire into one entry taking the peephole and residency settings; `emit` stays the shipping wrapper `prog/zero-subject.chiral:99` calls | `lib/lowering/x64/emit.chiral:8-15`; the arc's grading shard "three emit entry points, one reached" (`docs/arcs/emitted-speed-arc.md:142`). §2 probes `p1` and `n1` show both settings build and fixpoint |
| 11 | The pool seat | RESOLVED: this element threads the set to both back entries and writes no pool seat function. The first pool pass to build writes the seat both entries call | A seat with no pass in it constrains nothing, and `PRINCIPLES.md:223-224` holds that "every rule, tool and check must earn its keep". `E264` is minted and builds after this element (`docs/arcs/parts/emitted-speed-X3.md:489`) |
| 12 | `dead`'s defect | RESOLVED: out of scope. `dead` is the switch's calibration subject, convicted by the gate's row; its repair is `E17`'s remaining work, as the header states | `lib/lowering/compile-back.chiral:236-237` |

No NEEDS-AUTHOR question.

**The position sweep does not apply.** Under Shape B the switch reads no
outside input: the pass set is constructors in a root, so nothing is built,
formatted, parsed, freed, indexed or crossed from data a program receives.
Shape A would have put a parser on the environment, and that is one of its
costs in §4.

## 6. The mint packet

- **Elements:** one. The pass set, its threading, the retired emit entries,
  the census's shared seat and the grading tool constrain each other: the
  control row is sound only because the shipping entry and the grading root
  call the same `compile-all-p`, and the tool's set is the type the pipeline
  takes, so they cannot ship apart.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-21`) and mints the next free number
  tree-wide.
- **Catalog row:**
  `| E<NN> | **The pass set as a value, and a grade that builds a compiler from it.** A closed sum Pass names each built transformation (p-fold, p-dead, p-peep, p-param) and shipping-passes is (p-fold p-peep). compile-all-p takes the list and threads it to the per-TFn seat, to both back entries and to the emit seat; compile-all is compile-all-p shipping-passes, so the shipping compile reads its blob and nothing else. emit-truthful and emit-param retire into one emit entry taking the peephole and residency settings. The census calls the per-TFn seat at shipping-passes. A grade writes a scratch root naming a set as constructors, builds it with the promoted compiler to its fixpoint, capped at G4, and reports the generation of agreement, N passed and M failed per phase under that generation, and the roots whose output differs from the shipping set's | tool | the nanopass driver's per-pass evaluation over a corpus (FD-55, NANOPASSJFP:66); tools/test/mutant.sh's CHIRALITY_COMPILE seam; GCC -fdisable, LLVM -passes and -opt-bisect-limit, GHC -fno-* owed as research and unpinned | internal | requirement 2 of the emitted-speed arc: the header's fold-alone and dead-alone grades were taken by editing the pipeline (lib/lowering/compile-back.chiral:229-236). Measured 2026-11-07 by substitution in a scratch tree: dead alone fixpoints at G2 == G3 at the shipping size and changes 1 of 24 sample outputs (t1_child_ctty loses its marker byte), no per-TFn pass, residency on and the peephole off each fixpoint with 24 of 24 equal; E264, X10 and X11 wire behind it; designed by emitted-speed/X4 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The per-pass switch: lib/lowering/passes.chiral (Pass, shipping-passes), compile-all-p and the pass set threaded through ca-round, back-program-x, lower-pool, lower-defs, probe-arms, probe-disps, opt-tfns and emit-elf-m, with compile-all, back-program and emit-elf keeping their signatures at shipping-passes; one emit entry for the peephole and residency settings in place of emit-truthful and emit-param; prog/optimizer-census.prog on the shared per-TFn seat; the grade as a mode of the gate's front end, which builds and runs while the judge computes the three readings (records/author-calls.md:546). Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), registered at the first free phase number, with rows: the grading root at shipping-passes compiling prog/compiler.prog's blob byte-identically to the shipping root's agreed generation built from the same tree; the root at (p-dead) convicted on a fixture whose crossing result is discarded, its output differing from the shipping set's; the root at nil emitting differently from (p-fold) on a fixture with a foldable constant; the root without p-peep emitting differently from shipping-passes on a peephole fixture; mutants for the per-TFn seat ignoring the set (the p-dead row passes), the emit seat ignoring p-peep (the peephole row passes) and the grade scoring under bin/chirality-bin with CHIRALITY_COMPILE dropped (the p-dead row passes), each convicted; the SPEC's first step counting the phases that build their own compiler from lib/; BUILD RULE to its first agreement, expected at C1 == C2 since emission at shipping-passes is unchanged (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** about ten files and 330 lines. `lib/lowering/passes.chiral`, new,
  about 25 (the sum, the list, a membership test). `compile-back.chiral`
  about 35, from the 17 call sites and 7 definitions counted in §4 B and a
  per-TFn seat of about 8. `compile-all.chiral` about 12 (`compile-all-p`,
  `ca-round`'s parameter, the `emit-elf-m` call). `compile-emit.chiral` about 8.
  `x64/emit.chiral` about zero net, two entries become one.
  `prog/optimizer-census.prog` about 5. The gate's front end with the grade
  mode, about 150 in shell that builds and runs and compares nothing, on the basis of `mutant_build` and
  `mutant_fixpoints` (`tools/test/mutant.sh:130-160`, `:238-263`), which build
  and fixpoint a compiler from a scratch tree in about 55 lines; the judge about
  80 plus the grade's three readings, which the SPEC re-counts; three fixtures about 30, and one `run_phase` line.
- **Order:** before `E264`, `X10` and `X11`, each of which wires behind the
  switch. It edits `compile-back.chiral`, which `E259` and `E82` also edit
  (`docs/arcs/parts/emitted-speed-X3.md:491-492`), so it builds serial with
  them, one at a time. The grade's cost, about 9 to 14 s per set to `G3` and
  the suite's run beside it, is what MO54's per-phase suite measurement in the
  queue weighs before the gate registers.
- **Related:** [[arcs/parts/emitted-speed-X3]], [[arcs/parts/emitted-speed-X10]],
  [[arcs/parts/emitted-speed-X11]], [[banks/verification]],
  `records/findings.md` FD-55.

Every `E#` named here is already minted: `E17`, `E82`, `E259`, `E264`. The
prior art §2 named is pinned at FD-168 (2026-11-08).

## 7. DESIGN audit, 2026-11-07

Read against the working tree, `master` at `d074e196` with other lanes'
uncommitted hunks in `lib/`, `prog/` and `tools/test/run-tests.sh`. Probes ran
in a scratch copy of `lib/`, `prog/` and `bin/` under
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/x4audit/`,
one build at a time, with `bin/chirality-bin` sha256 prefix
`17a6769dc042e467f5fc6345`, 1,757,560 B.

**Verdict: PASS.** No author-tier FLAG. Nothing cites this file by line, so
the FIXes below edit in place.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2 and §5 opened in the live tree. FIXes: `bin/chirality`'s `_compiler` is `:55-59`, not `:54-58`; in `tools/test/run-tests.sh` the `CHIRALITY_COMPILE` read is `:48-50`, Phase 24's quote `:350-353` and the registration rule `:357-359`, a three-line shift from the hunk above `:45` that the working tree carries; §3 item 4 cited the census's comment for its loop, now `:4-6` and the loop at `:132-140`. The 17 call sites and 7 definitions of §4 B recount exactly, and no caller outside `compile-back.chiral` and `compile-all.chiral` reaches a threaded definition except through `compile-all`, `back-program` (`prog/e259-region-buffer.prog:150`) or `emit-elf` |
| 2 | Phantom feature | no bank holds a pipeline variant; [[banks/verification]] grades the shipped compiler only (`:100-104`, `:115-124`). `emit-truthful` and `emit-param` have no caller in `lib/`, `prog/`, `tools/` or `bin/`, so retiring them breaks nothing. The delta is real |
| 3 | Shape honesty | four distinct shapes. Shape A's stub cost holds for an environment or argv read only; FIX: a file or a fd 0 header avoids the stub change, and A's other costs, which decide the call, stand. Reading 1 FIX: sizes move in 4,096 B steps, so "the same size" carries nothing; the byte comparison and the sweep carry it |
| 4 | Decision discipline | question 4's control compared against `bin/chirality-bin`, which §2 itself shows behind the tree (`C1` differs from `C2` at char 98), so the row would go red with a correct switch whenever the tree runs ahead of a promotion. FIX: the reference is the shipping root's agreed generation from the same tree, in question 4 and the ledger row. Question 6 FIX: `records/author-calls.md:546` stops the shell tier growing, and the native gates' front ends build and judge nothing (`tools/test/closure-dispatch.sh:4-9`), so the grade's three readings are computed by the judge, in question 6, the ledger row and the size. Question 1 FIX: the `(regs …)` decision has no `records/author-calls.md` row (grep for `regs` there finds none) and stands only in `docs/benchmarks/OPTIMIZATIONS-TODO.md:96`; registering it is owed to the session. Question 8 defers to this element's own SPEC as a measurement, which holds |
| 5 | Mint packet | band `UNASSIGNED` matches `docs/arcs/emitted-speed-arc.md:16-21`. Both rows carry the catalog's 7 and the ledger's 5 columns. `E17`, `E82`, `E259` and `E264` are minted. The one-element reason holds: the control row is sound only because both roots call one `compile-all-p` |
| 6 | Position sweep | the `Pass` sum reads no outside input; not applicable. The grade tool writes a scratch root from the operator's set, refused at compile when a name is misspelt |

**Probe re-run, `s0` and `d1`.** The working tree's `prog/compiler.prog` blob
resolves to 1,030,618 B, sha256 prefix `dfdbc6b20964a89659d2cfe7`, as §2 says.
`bin/chirality-bin` builds a `C1` of 2,007,416 B differing from `C2` at char
98; `C2 == C3` at 2,023,800 B, sha256 prefix `2de4de90b5a1519b81cae565`. With
the one anchor at `compile-back.chiral:254` changed to `(dead t)`, `C3` builds
`G1`, and `G2 == G3 == G4` at 2,023,800 B, sha256 prefix
`43afd38d8564cdb5c5b1a007`, 883,469 bytes differing from `C3`. Generations took
3.8 to 4.5 s. `t1_child_ctty.prog` compiled by `C3` writes `X` and exits 1;
compiled by `G3` it writes nothing and exits 1. The exit code alone does not
convict it either, so the sweep's hash over stdout is the reading that does.
`e0`, `p1`, `n1` and the other 23 sweep roots were not re-run.

**The call against its strongest alternative.** Shape C costs nothing in
`lib/` and is the strongest rejection. It loses on substance as well as on
requirement 2's words: under C the graded text and the shipped text are two
texts, and a grade proves nothing about the wiring that later ships. Under B
the grading root is the only text that differs, and question 4's control
covers it. A run-time read through a file or a fd 0 header, the strongest form
of A, still hands every caller of the shipping binary an ungraded set and puts
a parser in front of the compile. B holds.

**Rulings honoured.** `records/author-calls.md:545-546`: the judge built by
the promoted binary, which `tools/test/judge.sh:54` hard-wires, and the shell
front end now builds and compares nothing. `emitted-speed/X12` (audited,
closed) leaves its pass, and so its grade, to `X11`. `X10`'s audit is BLOCKED
on F1 and F2 (`records/author-calls.md:765-766`), neither touching the switch;
`X11`'s F1 (`:767`) neither. `X13` and `X14` are drafts and name no switch.
MO54's per-phase suite measurement is named in §6's order.

**Not verified here.** Probes `e0`, `p1`, `n1` and the 24-root sweep beyond
`t1_child_ctty`; the 2026-10-13 suite time; how many phases compile through
`CHIRALITY_COMPILE`, question 8's measurement. Native gates whose judge
compiles its probe with the promoted binary, as
`tools/test/closure-dispatch.sh:15-17` reads, would grade nothing about `P`,
so the count may be small. The prior art of §2 stays owed research.

**Next step.** The session runs `python3 tools/pack/pack.py emitted-speed/X4 --mint`
and opens the `(regs …)` row in `records/author-calls.md`.
