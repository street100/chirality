---
row: enforcement/N49
arc: enforcement
title: the mutant derivation, per element and on every run (FD-73 §7, M1 to M5)
kind: tool
origin: new
req: 6
status: audited
updated: 2026-11-19
---

# enforcement/N49: the mutant derivation, per element and on every run

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** for each refusal profile `N48` declares, a committed instrument
  generates the profile's candidate mutants (FD-73 §7 M1), drops the ones whose
  compiled output matches the base or another mutant (M2), runs the survivors
  against `N48`'s fixtures into a kill matrix (M3), reduces the matrix to its
  dynamically subsuming set (M4), and accounts every live mutant as a fixture
  owed or a listed equivalent (M5), on every run at the tier its cost picks. It
  prints killed over generated minus listed-equivalent beside the required
  set's size.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]], as widened 2026-10-03:
  *"the minimal mutant set its code requires (`N49`), with every unfixtured
  premise and every live mutant a listed residue entry with a reason. A gate
  with no run mutant is the basic layer and reads gated, unproven; a gate reads
  as enforced only when its derived mutants ran and were killed. Cost decides
  which tier runs a mutant (`N44`) and exempts none."*
- **Goal:** [[goals/enforcement]], condition 4, read by cell M. It feeds
  condition 1 through `N21`'s class roll-up.

## 2. What the tree holds

Measured 2026-10-03 at `402e982`, in a scratch directory under this session's
scratchpad. Nothing under `lib/`, `prog/` or `bin/` was written.

- **Bank:** [[banks/verification]] Shard 7 holds the run-the-mutant rule and its
  typed carrier. `MutRun` is `(mu-killed (label Str) (base Obs) (mutated Obs))`
  or `(mu-survived (label Str) (obs Obs))` (`lib/evidence/test-floor.chiral:486-488`, ⚑ *2026-11-19: read `:423-425`*),
  and a `Gate` cannot be built without one (`:622`, ⚑ *2026-11-19: read `:394-396`*). The bank has no shard
  that derives a mutant set. The concept is FD-73's; the shards below are its
  parts, and `N48`'s part records the same absence on the gate side.

| what exists | where | rung | reached by |
|---|---|---|---|
| the mutant harness: count, substitute, build, compare to base, fixpoint, run a phase under a compiler | `tools/test/mutant.sh:105-245` | IMPLEMENTED | Phases 3, 4 and 6 source it (`:25-31`); the `--matrix` driver is run by hand ⚑ *2026-11-19: the harness spans `:105-255`; the header still names Phases 3, 4 and 6, and `E213`'s design counts five dispatched phases sourcing it, 3, 4, 6, 36 and 37 (`docs/arcs/parts/enforcement-N11.md:47`, `:282`; ⚑ *Audit 2026-11-19: read "`E213`'s audit counts five sourcing scripts" at `:370`, which holds item 5's judge counts*); `--matrix` now writes a per-phase `matrix.tsv` row, §7 item 3* |
| the compiler-equivalence check M2 names | `mutant_differs`, `tools/test/mutant.sh:160` | IMPLEMENTED | `mut_matrix_one` (`:308`, ⚑ *2026-11-19: read `:157` and `:306`*) |
| the seam that puts a chosen compiler under a phase | `CHIRALITY_COMPILE`, used by `mutant_red` (`tools/test/mutant.sh:174-182`, ⚑ *Audit 2026-11-19: read `:174-183`* ⚑ *2026-11-19: read `:167-172`*) | IMPLEMENTED | the matrix driver and the three phases |
| seven declared mutants: four `qtt` table arms, two kernel binder audits, one parse rule | `tools/test/mutant.sh:264-304` ⚑ *2026-11-19: read `:254-294`* | IMPLEMENTED, hand-written | the matrix driver |
| the scratch rule: every mutant tree and compiler lands under `MUT_WORK` | `tools/test/mutant.sh:90-95` | IMPLEMENTED | every `mutant_build` |
| the refusal sites, 59, keyed (module, `def`, arm, ordinal) | `docs/arcs/parts/enforcement-N48.md` §2, §5 | designed at `402e982`, minted `E210` at `3ebcb23` (⚑ *Audit 2026-10-03*), unbuilt | `N48`'s enumerator, owed ⚑ *2026-11-19: 81 sites in 56 `def`s over four modules; `E210`'s design revisited (EN-95) and re-audited PASS (§8), its SPEC scaffolded at `b2882ce1`; the walk is `lib/evidence/gate-census.chiral`, §7 item 1* |
| the fixture manifest and residue, one per profile | `tools/test/census/kernel.manifest`, named by `N48` §5 | designed; the directory does not exist | nothing ⚑ *2026-11-19: now one `.chiral` data module of `GjEntry`s per profile, `tools/test/census/refusal-kernel.chiral` (`docs/arcs/parts/enforcement-N48.md` §7 item 7), unbuilt* |
| the census rule: every site accounted, block on unlisted, stale, unowned | `docs/decisions/decision-census-gates.md` | ruled 2026-10-03 | `N48`, and this row |
| the cost ruling: cost picks a mutant's tier and exempts none | `records/author-calls.md:549` | ruled 2026-10-03 | `N11`, `N44`, `N45`, this row |
| the tier rows: changed lines per change, the full set at promotion | `enforcement/N44`, widened to FD-73 §7 C1 | open | |
| the rule mutant per arm over the kernel | `checker-core/CK26`, `docs/arcs/checker-core-arc.md:226` ⚑ *2026-11-19: read `:224`* | open, unminted | |
| the arm-level baseline: 2 of 38 arms carry a rule mutant | `docs/definitions/status-ledger.md:222` ⚑ *2026-11-19: read `:199`* ⚑ *Audit 2026-10-03: was `:201`; the QTT core row moved* | measured 2026-10-01 | nothing re-derives it |

**The probes.** Ten builds, run against the committed `bin/chirality-bin`
(1,261,944 bytes) on this box's 12 cores.

1. **What a mutant costs today.** `mutant_build` on the declared
   `strip-binder-off` mutant, five runs: 6,509, 6,526, 6,622, 7,330 and
   9,011 ms, median **6.5 s**. Split by stage: the tree copy of `lib`, `prog`
   and `bin` 0.18 s; the blob resolve 1.5 s; the compile 0.73 to 0.99 s; and
   `mut_count` plus `mut_sub`, the pure-bash search over the 80,580-byte
   `kernel.chiral`, about 4 s, of which `mut_count` alone is 2.1 to 3.0 s. Bash
   parameter expansion is 60% of the build.
2. **The blob carries the source verbatim.** `chirality_blob_file "lib:prog"
   prog/compiler.prog` emits 857,311 bytes that hold each module's text, comments
   included: the anchor above occurs once in the blob. So a mutant can be
   applied once to a blob resolved once per run.
3. **A blob splice builds the same compiler in a sixth of the time.** The same
   mutation applied at its byte offset with `head -c` and `tail -c`, then
   compiled, five runs: splice 42 to 52 ms, compile 992 to 1,046 ms, **1.05 s**
   per mutant. The output is byte-identical to `mutant_build`'s compiler.
4. **A census-sized blob compiles in 0.17 s.** A probe `.prog` importing
   `prelude/prelude`, `ports/ports` and `surface/parse` resolves to 361,544 bytes
   holding the kernel and the loader, and compiles to 397,688 bytes in 163 to
   166 ms over three runs. A binary that runs `N48`'s fixtures in process
   carries the mutant kernel at that cost.
5. **A fixture check under a mutant costs 75 to 80 ms**, through
   `CHIRALITY_COMPILE=<mutant> bin/chirality check`, process start and prelude
   included.
6. **The kill reads the arm.** An accept-template mutant at the `jg-pi-dom` site
   (`kernel.chiral:1160`, ⚑ *2026-11-19: read `:869`; the base half re-run at HEAD, §7 item 1*), `(_ (tc-err (r-judged (subj-none) (jg-pi-dom))))`
   rewritten to `(_ (tc-ok stuck nil))`, builds and differs from the base. On the
   fixture `(def f (-> 3 I64) (lam (x) 1))` the base prints `load: pi domain is
   not a type` and the mutant prints `load: definition type is not a type`. Both
   exit 1. A gate that asserts refusal alone reads this mutant as survived; one
   that compares the refusal's arm kills it.
7. **An ill-typed mutant is stillborn.** `(case (in-range c ix)` rewritten to
   `(case (str-eq c ix)` is refused by the base compiler with `load: type
   mismatch` and builds nothing. It is `mutant.sh`'s failure way 2
   (`:46-47`), and it is no survival.
8. **TCE merged none of three semantically identical mutants.** At `ctx-lookup`
   (`kernel.chiral:682-686`, ⚑ *2026-11-19: read `:618-622`*): the scrutinee forced to `true`, the case replaced
   by its `true` arm, and the `false` arm's refusal replaced by the `true` arm's
   body. All three accept every index and all three build. Their compilers hash
   `2445e422`, `66aef969` and `97a5c083`, three distinct binaries, each distinct
   from the base `36b280be`. This compiler's one shipped rewrite is `fold`
   (`lib/lowering/compile-back.chiral:254`, ⚑ *Audit 2026-10-03: was `:250`, `lower-defs`' head; `:247` is the `fold` call* ⚑ *2026-11-19: read `:247`; `:254` is the `fold` call in `opt-tfns`*), and it normalized none of the three.

**The candidate count.** Taken by `grep -oF` over both modules with `;`
comments stripped. It counts text occurrences, so the generator's own count on
its first run is the figure of record.

| operator | sites in `kernel.chiral` | sites in `loader.chiral` | mutants per site | candidates |
|---|---|---|---|---|
| rule-disable (RD), one per refusal site | 45 | 14 | 1 | 59 |
| ROR on `<i`, `<=i`, `=i` (the prelude's three relations, `lib/prelude/prelude.chiral:48`) | 29 | 2 | 4: the other two, `true`, `false` | 124 |
| ROR on `str-eq` | 29 | 6 | 2: `true`, `false` | 70 |
| LCR on `and`, `or` | 35 | 0 | 3: the other, `true`, `false` | 105 |
| AOR on `+`, `-` | 40 | 0 | 4: the other four of `+ - * / %` | 160 |
| UOI: `not` on a boolean scrutinee, or one removed | 67 + 1 | 18 | 1 | 86 |
| arm select, the statement-deletion analog: a boolean case replaced by one arm | 67 | 18 | 2 | 170 |
| **total** | | | | **774** ⚑ *2026-11-19: 1,174 over the profile's four modules, §7 item 4* ⚑ *Audit 2026-11-19: 1,177; the loader holds 27 boolean cases, §8 item 1* |

A boolean case is counted by its `(true` arm. A functional kernel has no
statements, and a case decision is the nearest unit. At a refusal site in a
boolean arm, deleting the check is selecting the success arm, so RD and arm
select coincide at those 25 sites.

**The helper modules sit outside the count.** `N48`'s kernel profile is
`kernel.chiral` and `loader.chiral`. `lib/typing/qtt.chiral` (78 L) and
`lib/typing/refine.chiral` (168 L, ⚑ *2026-11-19: 203 L*) hold predicates the premises call.
`refine.chiral` carries 12 relational sites, 8 logical, 6 arithmetic and 13
boolean cases. `qtt.chiral`'s `qfits` and `qjoin` are tables of nullary
constructors, which none of the five operators reach; `mutant.sh`'s four `qtt`
mutants (`:265-288`, ⚑ *Audit 2026-11-19: read `:255-278`*) are constructor replacements.

## 3. The delta

1. **No generator.** Every mutant in the tree is a hand-written anchor and
   replacement (`tools/test/mutant.sh:264-304`, ⚑ *Audit 2026-11-19: read `:254-294`*). Nothing produces M1 from the
   code, and nothing keys a mutant to a site so it survives a line move.
2. **The build is six times slower than it has to be.** `mutant_build` copies
   the tree, re-resolves it and searches 80 KB in bash per mutant (probe 1).
   774 mutants at 6.5 s is 84 minutes of building alone.
3. **No kill matrix.** `mut_matrix_one` (`:308-335`, ⚑ *Audit 2026-11-19: read `:298-322`*) runs whole phases and
   records `RED` or `green` per phase. Nothing records a kill per fixture, so
   nothing can compute subsumption, and a refusal that changes arm without
   changing exit code reads as survived (probe 6).
4. **The reduction and the score are absent.** No instrument computes dynamic subsumption, a
   required set, or the ratio FD-73 asks for.
5. **No live-mutant accounting.** The matrix prints `SURVIVED EVERY PHASE`
   (`:333`, ⚑ *Audit 2026-11-19: read `:320`*) and nothing else; no residue keys a live mutant, owns it, or
   blocks on it.
6. **TCE as built separates an inert mutant from the base and does nothing
   more.** `mutant_differs` compares one mutant to the base. No step groups
   mutants by output, so duplicates are never dropped; probe 8 also measures
   that this compiler's output separates mutants with one meaning.
7. **No site attribution.** `N48`'s multi-site arms wait on this row for it: three two-site `Judg` arms (`jg-empty-case`,
   `jg-refine-i64`, `jg-refine-unproved`) and five other-`Reason` arms (`r-unbound` 4 sites, `r-redeclared` 4, `r-usage` 3, `r-linear` 3, `r-arity` 2). ⚑ *Audit 2026-10-03: was the three two-site arms alone; `E210`'s design counts eight (`docs/arcs/parts/enforcement-N48.md:68-69`, `:217-218`)*. ⚑ *2026-11-19: ten arms at 31 sites (`docs/arcs/parts/enforcement-N48.md` §7 item 1, as audited), §7 item 1.*
8. **No tier split executed.** `N44` places the tiers; nothing computes what a
   change tier runs.

**Verdict:** a real delta. Every piece the build half needs is built and
measured: the scratch rule, the compiler seam, the base comparison, the typed
`MutRun`. The derivation and the analysis are missing whole.

## 4. The shapes

All three use `N48`'s enumerator for the site list and the RD candidates, and
`N48`'s manifest for the fixtures and the residue. They differ in how a mutant
is built and how a fixture is run against it.

### Shape A: extend `mutant.sh`
- **Form:** a generator emits `mut_each` lines; the bash driver builds each with
  `mutant_build` and runs the phases the manifest names with `mutant_red`.
- **Costs:** 6.5 s a mutant to build, 84 minutes for 774 before any test runs.
  A cell is a phase, so the matrix is mutants by phases and a per-fixture kill
  needs one phase per fixture. The judgment, subsumption and the census, lands
  in bash, against requirement 5.
- **Forbids:** nothing the others allow.

### Shape B: blob splice, full compiler, one check per fixture
- **Form:** resolve the compiler's blob once per run. A native generator emits
  each mutant as a byte splice into it. The shell splices, compiles with the
  base compiler, hashes, and runs each fixture through `bin/chirality check`
  under `CHIRALITY_COMPILE`.
- **Costs:** 1.05 s a build (probe 3), 13.5 minutes for 774; plus 80 ms a
  fixture (probe 5), so 5.2 minutes at the five fixtures of `N48`'s first
  manifest and about 93 minutes at the roughly 90 a full kernel manifest
  holds (59 negatives, the G3 cases, 16 `infer` positives and the loader
  forms).
- **Forbids:** a kill observed anywhere but the shipped compiler's front end.

### Shape C: blob splice into the census's own blob, fixtures in process
- **Form:** as B, except the blob spliced is `N48`'s census program in an
  observer mode, which imports the kernel and the loader. Each mutant builds a
  census binary whose kernel is the mutant; one process runs every fixture in
  process and prints one observation per fixture (accepted, or the refusal's
  `Reason` constructor). An unmutated analysis process compares each
  observation to the base's, which is the `MutRun` shape: `mu-killed` when the
  two differ. ⚑ *2026-11-19: the census became a judge that may not hold the kernel (`records/author-calls.md:545`), so the spliced program is a probe outside every judge's closure, and it observes the rendered refusal line, §7 item 2.*
- **Costs:** 0.22 s a build (probe 4 plus the splice), 2.8 minutes for 774.
  Fixture time in process is unmeasured, since the census is unbuilt; probe 5's
  80 ms with process start is its ceiling, so the first run is at most 8
  minutes serial. The kill is observed in a binary that ships nowhere, so the
  claim it makes about the shipped compiler needs a cross-check. ⚑ *2026-11-19: the probe's closure, the compiler's front, measured 630,116 B and 2.25 to 3.35 s a build under a concurrent suite; probe 4 no longer bases the figure, §7 item 5.*
- **Forbids:** a fixture that only a whole phase can express. A manifest fixture
  must be a source file the census loads.

**Or, the tree settles it:** it does not. B and C trade the fidelity of the
observer against a factor of five in build time and the process-per-fixture
overhead.

## 5. The call

- **Chosen: Shape C for the matrix, with B's route over the required set at
  promotion as its cross-check.** C makes the full set cheap enough to run on
  every promotion and the change tier cheap enough to run on every change, and
  cost may pick a tier and nothing else (`records/author-calls.md:549`). The
  required set is small by construction; building it as full compilers and
  running them through the phases the manifest names checks that a kill seen in
  the census binary is a kill in the shipped compiler, and catches kills only a
  phase sees. A disagreement between the routes blocks. ⚑ *2026-11-19: the call holds on fixture cost, the observer is the probe of §7 item 2 with rows X1 to X3, and the build ratio is re-based in §7 item 5.*

**The derivation, step by step.**

- **Mutant key.** `N48`'s site key (module, `def`, arm constructor, ordinal in
  the `def`) for RD; for an operator, (module, `def`, operator, ordinal of the
  operand in the `def`, replacement). A line move churns neither.
- **M1, generation.** Native. The reader gives offsets per toplevel form only
  (`FormPos`, `lib/surface/sexp.chiral:35-36`), so a mutant is a replacement of
  one whole `def` at its offset, the `def` re-printed with one sub-form changed.
  RD: where the refusal arm's sibling binds nothing, the refusal arm takes the
  sibling's body, which is the premise negated; elsewhere the refusal becomes
  its result sum's accept template, one per sum, declared in the profile:
  `(tc-ok stuck nil)`, `(ck-ok nil)`, `(u-ok nil)`, `(ft-ok nil)`,
  `(esc-ok stuck)`, the `cr-ok` of an empty `CaseSt`, and for `LoadR` the
  `ld-ok` of the enclosing `def`'s `Sig` parameter (probe 6 is the template
  working; ⚑ *2026-11-19: `(port-ok)` and `compile-front`'s `(fl-ok sig)` join, §7 item 4*). The five operators as in §2's table. Textually identical edits are
  merged before any build.
- **The identity control.** Every run first builds the un-mutated `def`
  re-printed through the same path. Its binary must equal the base's byte for
  byte, or the run aborts: a re-printer that moves bytes would make every
  mutant differ and M2 blind. This is `mutant.sh`'s silent-failure list
  (`:39-55`, ⚑ *Audit 2026-11-19: read `:39-54`*) with a fifth entry.
- **Stillborn.** A mutant the base compiler refuses is counted and listed by
  operator and leaves the denominator. It is neither killed nor live.
- **M2, TCE.** The shell prints a hash per binary; the analysis groups them.
  Equal to the base: equivalent, its reason computed on every run (compiled
  output identical), with no hand entry. Equal to another mutant: a duplicate,
  and the lower key represents the group. Probe 8 sets the expectation: this
  compiler normalizes little, so TCE here catches mutants that change no
  compiled byte, and semantic duplicates pass it. Those meet in M4.
- **M3, the kill matrix.** Rows are mutants, columns the manifest's fixtures in
  manifest order, each cell a `MutRun`: killed when the observation differs from
  the base's (another arm, accepted where the base refused, refused where it
  accepted, a crash, or a timeout). A crash ends the process; the run resumes at
  the next fixture in a fresh one, and the crash is that fixture's observation.
  Stored per run in scratch as one TSV: key, operator, status, the kill bit
  string. Nothing in it is committed, because the suite moves it. ⚑ *2026-11-19: the run's matrix is `$T/derived/<profile>.trace` in `E213`'s grammar, no TSV, §7 item 6.*
- **M4, the required set.** Mutants with identical kill strings form one class.
  A class is required when no other non-empty kill set is a strict subset of
  its own (MUTMINIMAL:406). One representative per required class. Recomputed
  on every run; with 774 rows and about 90 columns the pairwise check is
  trivial. A live mutant has an empty kill set and is outside this relation.
- **M5, the live census.** On `decision-census-gates`' rule. A live mutant at a
  site whose `N48` obligation is already a residue entry is owed by that entry,
  computed with no new line. Any other live mutant needs an entry in the
  profile's manifest keyed by its mutant key: `fixture owed`, with the
  obligation it adds and its owning row, or `equivalent`, with the argument. ⚑ *Audit 2026-10-03: Q10 is ruled at `records/author-calls.md:625`. An `equivalent` entry counts only when it constructs with a typed key whose type names the requirement and its element, minted by a ceremony with factors and spent once; it is `.m.case` data, and its type carries its evidence rung (identical bytes, a bounded differential, an argument), the element composing at the weakest. Until the key exists no entry counts: a written argument is a proposal, which accounts the mutant for this census and leaves it live in the score and in Q8. TCE equivalents need no entry.*
  The owner comes from a `def`-to-row map in the manifest beside `N48`'s
  arm-to-row map (`eval-term`, `conv` and the NbE `def`s map to
  `checker-core/CK7`). Blocks on a live mutant unlisted, an entry whose mutant
  is now killed or no longer generated, and an entry with no reason or owner. ⚑ *2026-11-19: the manifest is a `.chiral` module of `GjEntry`s read by `gj-residue`, apart from `E210`'s, §7 item 7.*
- **The score.** killed over (generated minus listed-equivalent), a listed equivalent being a keyed entry (M5, `records/author-calls.md:625`), where
  generated counts the distinct built mutants after M2, and TCE-equivalent and
  duplicate mutants are printed beside it and excluded. Printed beside the
  required set's size and M1's total. The census pins the accounting and leaves the counts unpinned.
- **Site attribution for `N48`.** A fixture is attributed to a site when that
  site's RD mutant kills it. For a multi-site arm where no single RD mutant
  kills (another site fires with the same arm), the mutant with every site of the arm
  disabled runs; one per arm, eight extra builds at `E210`'s count. ⚑ *Audit 2026-10-03: read "a two-site arm ... the pair mutant ... three pairs, three extra builds"; §3 item 7 names the eight.* ⚑ *2026-11-19: ten arms, ten extra builds, §7 item 1.*
- **A gate's reading.** A fixture keyed to a site reads enforced when that
  site's RD mutant ran and the fixture killed it; until then it reads gated,
  unproven. That is the ruling's text applied to FD-73's M1, where the RD mutant
  is the premise negated.

**The tiers.** Cost picks the tier and exempts nothing.

| tier | runs | cost, measured basis |
|---|---|---|
| change: a change touching a profile module | per changed line, one mutant: RD when the line holds a site, else the first operator that applies in the order ROR, LCR, AOR, UOI, arm select (MUTGOOGLE:211, deterministic so a rerun repeats it); plus the last promotion's required set, re-run against the current fixtures | (changed lines + required) x 0.22 s, plus fixtures |
| promotion | the full M1 for every profile, M2 to M5 recomputed, the required set stored; then the required set as full compilers through B and the phases the manifest names | 774 x 0.22 s = 2.8 min of builds for the kernel profile, plus fixtures; the required set x 1.05 s plus its phases ⚑ *2026-11-19: 1,174 builds of the probe, re-based in §7 item 5* ⚑ *Audit 2026-11-19: 1,177 builds, and the whole run is one heavy job, §8 item 3* |

The change tier re-runs the stored required set because a fixture deleted or
weakened shows as a required mutant gone live, which the changed-line mutants
alone would miss. Where each tier is triggered is `N44`'s.

**What this row computes and what it does not edit.** The tool is native
tooling under `prog/` and `tools/test/`, outside the compiler closure:
`prog/compiler.prog`'s blob holds no `evidence/` module, measured. Its edits
owe no fixpoint. The mutants are compiler source. Each exists as a blob in
`MUT_WORK`'s scratch directory (`tools/test/mutant.sh:90-95`), is built by the
base compiler, judges only fixtures, and is deleted with the directory. No
mutant is written under `lib/`, `prog/` or `bin/`, and none can be promoted,
because none is ever a file in the tree. ⚑ *2026-11-19: a judge on `E208`'s floor in raw `.chiral` (`records/author-calls.md:698`), a library under `lib/evidence/` and a probe, §7 item 8.*

**The first run prints.** Over the kernel profile, at the commit it runs on:

```
mutant-derive  profile kernel  typing/kernel module/loader typing/port-gate lowering/compile-front(4 defs)  <commit>
identity       re-printed defs compile byte-identical to base: ok   observer agrees with $CC: <f> of <f>
M1 generated   <1177>  rd <81>  ror <296>  lcr <198>  aor <216>  uoi <132>  arm <254>
   stillborn   <n>    per operator ...
M2 tce         equivalent <n> (<p>%)  duplicate <n> (<p>%)       C programs: 7% and 21% (MUTTCE:22)
M3 matrix      <m> mutants x <f> fixtures  killed <k>  live <l>
M4 required    <r> classes  (<p>% of M1)                         Siemens: 1.2% (MUTMINIMAL:733)
M5 live        <l> = owed at an unfixtured site <a> + keyed equivalent <e> + proposed equivalent <q> + fixture owed <o> + UNLISTED <u>
attribution    jg-empty-case :1758 <fixture|masked|none>  :1770 <...>
               jg-refine-i64 :1855 <...>  :1856 <...>
               jg-refine-unproved :1889 <...>  :1890 <...>   then one line each: jg-ctor-arity jg-kind-not-erased r-unbound r-redeclared r-usage r-linear r-arity
score          <k> / (<g> - <e>) = <s>%   beside required <r>
cross-check    required set through the full compiler: <r> agree, <d> disagree
```

Below it (⚑ *Audit 2026-10-03: the attribution block widened to eight arms and M5 split keyed from proposed equivalents, per §3 item 7 and M5* ⚑ *2026-11-19: the block above names four modules, M1 at 1,174, the observer's agreement on the identity line and ten arms at their HEAD lines, §7 items 1, 2 and 4* ⚑ *Audit 2026-11-19: M1 1,177, `uoi` 132 and `arm` 254 in the block above, §8 item 1*), a table per operator (generated, stillborn, equivalent, duplicate,
killed, live, required) and, on a block, the tree view `N48` defines with each
live mutant under its `def` and the one-line fix. The per-operator table is the
measurement FD-73 §8 found in no source: the score, the TCE rate and the
subsumption shrink on a type checker's refusal code, split by operator, which
also answers MUTDOMSEL:56's question of which operators the artifact needs. The
first reading is written to a record with its date before any manifest entry is
touched. ⚑ *2026-11-19: a `CR-mutant-<n>` row written by the front end's `--record` route, §7 item 8.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How a mutant is applied and built | RESOLVED: a whole-`def` splice into a blob resolved once per run, compiled by the base compiler; the census blob at both tiers, the compiler blob for the promotion cross-check | probes 1 to 4 |
| 2 | What TCE catches here | RESOLVED: mutants that change no compiled byte, and textual duplicates; semantic duplicates pass it and merge in M4 by kill string | probe 8; FD-73 §3 MUTTCE:22 sets the C baseline the first run compares against |
| 3 | Kill-matrix storage and the reduction | RESOLVED: one TSV per run in scratch, left uncommitted; classes by identical kill string, required where no strict subset exists | MUTMINIMAL:406; FD-73 §8, the set moves with the suite ⚑ *2026-11-19: the run's file is `$T/derived/<profile>.trace` in `E213`'s grammar, §7 item 6* |
| 4 | The tiers | RESOLVED as tabled; the triggers are DEFERRED(`enforcement/N44`) | `records/author-calls.md:549`; FD-73 §7 C1 |
| 5 | Does a refusal compare by exit code or by arm | RESOLVED: by observation, the arm included | probe 6, a mutant only the arm convicts |
| 6 | The operator set for a functional checker | RESOLVED: RD plus FD-73's five, with arm select as the statement-deletion analog; each operator's yield printed on every run | FD-73 §1, MUTDOMSEL:56 asks for selection specialized to the artifact, and the per-operator table measures it |
| 7 | The helper modules `qtt.chiral` and `refine.chiral` | DEFERRED(`enforcement/N48`, minted `E210` at `3ebcb23`, ⚑ *Audit 2026-10-03*): the mutation module set is the profile's module set, which grows when `N48`'s G3 reads helpers one level down; constructor replacement joins the operator set then, since `qtt`'s tables are reached by none of the five | §2, the helper modules ⚑ *2026-11-19: `E210` derives the module set, four modules; §7 item 4 takes three whole and the four `def`s of `compile-front` that decide its site* |
| 8 | Is the element ENFORCED at a threshold score | RESOLVED: at zero live mutants other than listed equivalents, a listed equivalent being a keyed entry (M5; ⚑ *Audit 2026-10-03: by `records/author-calls.md:625`, a proposed one leaves its mutant live*). M4 is computed from killed mutants, so "the required set killed" holds by construction and cannot be the test | `records/author-calls.md:549`; FD-73 §8 found no threshold in any source |
| 9 | Does the first run land blocking | RESOLVED: yes, every live mutant declared | `N48` §5 Q4, by the same derivation from `decision-census-gates` |
| 10 | Who may write an `equivalent` entry | RESOLVED by the author: an entry counts only under a typed key a factored ceremony mints, which changes need a key and which factors set per profile, the canonical profile most hardened; until the key exists no entry counts (M5) | `records/author-calls.md:625`, ruled 2026-10-03. ⚑ *Audit 2026-10-03: read NEEDS-AUTHOR at `2b9fd0d`; the key's design sits with `tool-authority/TA14`'s revisit and the key-custody ceremony* ⚑ *2026-11-19: the capability lands at the commit through `enforcement/N51` (`docs/arcs/enforcement-arc.md:605`, `records/author-calls.md:557`)* |

**NEEDS-AUTHOR, carried out.** Q10. ⚑ *Audit 2026-10-03: ruled at `records/author-calls.md:625` by a shape the recommendation below did not hold, a typed key in place of a session-written entry counted apart; this paragraph stands as the record.* In plain words: deciding that a mutant is
equivalent to the original program is undecidable in general (FD-73 §3,
MUTSURVEYJH:532), so every `equivalent` entry is a person's or a session's
argument. An entry takes the mutant out of the denominator for good, and a wrong
one is a hole the score stops showing. The census rule lets a session write a
residue entry with a reason and an owner; this entry is the one kind that also
raises the score. **Recommendation:** a session may write it, with the argument
stated so a reader can check it, and the run prints session-written equivalents
as their own count beside the score until an audit run or the author marks
each reviewed. TCE equivalents need no entry. The `records/author-calls.md` row
is owed; this run does not write that file. ⚑ *Audit 2026-10-03: written, `records/author-calls.md:625`.*

`status` stays `draft`, on `N48`'s precedent: Q10 decides who writes an entry
and leaves the shape unchanged. An orchestrator reading the skill's rule
strictly may set `blocked`. ⚑ *Audit 2026-10-03: Q10 is ruled, so no question stands open.*

## 6. The mint packet

- **Elements:** one. The generator, the splice-build-observe loop, the matrix,
  the reduction and the live census share the mutant key and the manifest, so
  they constrain each other and mint together. It stays apart from `N48`'s
  element: that one owns the site list, the fixtures and the gate census; this
  one builds mutants and owns the matrix.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:40-48`); the allocator takes the next
  number free tree-wide, as `N48`'s packet does.
- **Catalog row:** ⚑ *Audit 2026-10-03: the track cell read `enforcement`; now the catalog's track `SH`, as `E208`'s to `E210`'s.* ⚑ *2026-11-19: the minted row lags; replacement at §7 item 11.* ⚑ *Audit 2026-11-19: the row below is that replacement, moved here so §6 is the one packet; it read as `docs/elements/catalog.md:660` reads.*
  `| E211 | **The mutant derivation**: per refusal profile on every run, candidate mutants generated from the source (one rule-disable per refusal site, ROR, LCR, AOR, UOI and arm select), built by blob splice in scratch into a probe outside every judge's closure, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix against the profile's fixtures written in E213's trace grammar, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a keyed equivalent, blocking on unlisted, stale and unowned; killed over generated minus listed-equivalent printed beside the required set's size | tool | FD-73 §7 M1-M5, C1; MUTMINIMAL:406; MUTTCE:22 | published method, adapted | every mutant in the tree is a hand-written needle, mutant.sh's seven and each native judge's own; 2 of the 38 arms counted 2026-10-01 carry a rule mutant | SH |`
- **Ledger row:** ⚑ *Audit 2026-10-03: was five cells in no header's order; now `docs/elements/ledger.md`'s six, `| E# | Module | State | Title | Cites | Track |`, as `E208`'s to `E210`'s.* ⚑ *2026-11-19: the minted row lags; replacement at §7 item 11.* ⚑ *Audit 2026-11-19: the row below is that replacement, moved here; it read as `docs/elements/ledger.md:482` reads.*
  `| E211 | mutant-derive | design | The mutant derivation: per refusal profile on every run, candidate mutants generated from the source and built by blob splice into an observer probe in scratch, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix written to $T/derived/<profile>.trace in E213's grammar, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a keyed equivalent, blocking on unlisted, stale and unowned; a native judge on E208's floor | enforcement/N49 | SH |`
- **Size:** about 600 native lines in `prog/mutant-derive.prog`: generation and
  `def` re-printing 250, matrix read, TCE grouping, subsumption and the score
  200, the live census and the print 150, on `prog/shape-census.prog`'s 671 for
  a reader walk with a printed table. About 40 lines added to `N48`'s census for
  the observer mode. About 120 lines of `tools/test/mutant-derive.sh` for the
  splice, the compiles, the hashes and the resumed observer runs; the shell
  holds no judgment, and the build half moves native under `enforcement/N40`.
  About 50 manifest lines for the `def`-to-row map and the accept templates. Two
  dispatch lines. Five files. ⚑ *2026-11-19: re-sized at §7 item 10.*
- **Related:** [[records/findings]] FD-73; [[decisions/decision-census-gates]];
  `enforcement/N48` (`E210`), `N44`, `N11`, `N21`, `N45`, `N40`, `N38` (`E209`), `N10` (`E208`); `records/author-calls.md:625`; `checker-core/CK26`,
  `CK7`.

**Seams.**

| row | reads from N49 | gives N49 |
|---|---|---|
| `enforcement/N48` (`E210`) | site attribution for every multi-site arm (⚑ *Audit 2026-10-03: was the three two-site arms*); each live mutant as a fixture owed or an equivalent | the site list and key, the fixtures, the observer mode, the manifest ⚑ *2026-11-19: the observer is no mode of its census, which is a judge; a probe, §7 item 2, by `docs/arcs/parts/enforcement-N48.md:296`; ten multi-site arms* |
| `enforcement/N44` | the tier table above | where each tier runs |
| `enforcement/N11` | the matrix, the required set and the live census, beside the run's traces ⚑ *2026-11-19: as `$T/derived/<profile>.trace` through `trc-parse`, the required set by library call, §7 item 6* | a block on a required mutant unrun, and on a live mutant with neither an owed fixture nor an equivalent entry (`docs/arcs/parts/enforcement-N11.md:162-166`; ⚑ *Audit 2026-10-03*) |
| `enforcement/N21` | each class's M cell, through its arms' sites | the class-to-arm map |
| `enforcement/N45` | its hand mutants become this element's first derived rows for those gates | the 33 rows as the first cross-profile test |
| `checker-core/CK26` | the RD mutant per site is its rule mutant per arm | the per-arm fixtures it owes through `CK8` and kin |
| `enforcement/N38` (`E209`) | per run and profile, the kill matrix restricted to a row's named `def`s, and the listed equivalents; ENFORCED is zero live mutants there other than a listed equivalent (Q8) | nothing. ⚑ *Audit 2026-10-03: row added; `N38` relies on it (`docs/arcs/parts/enforcement-N38.md:154`, `:251-252`, `:332`)* ⚑ *2026-11-19: `E209` step 6 reads the derived file through `trc-parse` and the `def` from the mutant's name through this element's library, §7 item 9* |
| `E208` (`enforcement/N10`) | the analysis as a judge program on its floor: every gate is chirality (`records/author-calls.md:545-546`), and this element blocks | the floor, a native judge built by the promoted binary (`docs/arcs/parts/enforcement-N10.md:172`). ⚑ *Audit 2026-10-03: row added; `N10` minted `E208`*. The shell build half stays until `enforcement/N40` ⚑ *2026-11-19: raw `.chiral` with `.port` crossings by `records/author-calls.md:698`; `gj-residue`, `gj-run-argv`, `gj-write-path` and the `CR-` form reused, §7 items 3 and 8* |

**Needed and unrostered.**

| what | why it is needed | suggested home |
|---|---|---|
| the key that lets an `equivalent` entry count: a typed capability minted by a ceremony with factors, which changes need it set per profile | without it no `equivalent` entry counts and every equivalent mutant stays live (M5) | `tool-authority/TA14`'s revisit and the key-custody ceremony, by `records/author-calls.md:625`. ⚑ *Audit 2026-10-03: replaces the row that asked for Q10's author-calls row, written at `:625`* ⚑ *2026-11-19: rostered, `enforcement/N51` (`docs/arcs/enforcement-arc.md:605`)* |
| `N48`'s enumerator in a `lib/` module both programs import | `N48` §6 places it in `prog/gate-census.prog`, and a `.prog` is no import target | a revisit of `enforcement/N48` against this part ⚑ *2026-11-19: discharged, `lib/evidence/gate-census.chiral` (`docs/arcs/parts/enforcement-N48.md` §7 item 7)* |
| a mutation profile for an element with no refusal sum (`fold`, `closconv`), on the full-compiler route with a value oracle | the lowering passes have no `N48` profile, so this row mutates nothing there | `enforcement`, beside `N23` and `N24` ⚑ *2026-11-19: `compile-front`'s lowering `def`s fall here too, §7 item 4* |
| `mutant_build` moved to the resolve-once blob splice | Phases 3, 4 and 6 build their mutants at 6.5 s each, 4 s of it bash search | `enforcement/N44`, which owns where `mutant.sh` runs |
| a revisit of `checker-core/CK26` against this part | its rule mutant per arm is this row's RD half, computed | a `revisit` run, no new row |
| the first run's reading as a record row | FD-73 §8's unmeasured line gets its first figure | `records/enforcement-arc.md`, at build ⚑ *2026-11-19: a `CR-mutant-<n>` row in `records/census-readings.md`, §7 item 8* |

## 7. What moved by 2026-11-19

Re-taken at `300baad5` against drift since 2026-10-03 and the three consumers specced since: `E213` (`docs/elements/specs/E213-gate-witness-SPEC.md`, audited at `6c680a5f`, its derived half waiting on `E210` and this element, `:79`, `:160-170`, `:828-833`), `E209` (`docs/elements/specs/E209-ledger-check-SPEC.md`, its step 6, L2's derived reading, owed to a revisit when this element builds, `:493-503`), and `E210` (`docs/arcs/parts/enforcement-N48.md`, revisited EN-95 and re-audited PASS in its §8, `:386-429`). Shape C and the call stand. The observer changes and the matrix changes carrier; both are folded below.

1. **The vocabulary and the sites.**
   ⚑ §2 and §3 item 7 read 59 refusal sites in two modules and eight multi-site arms until 2026-11-19.
   - By `E210`'s walk as audited: `Judg` 52 arms, `Reason` 11, 81 sites in 56 `def`s over `lib/typing/kernel.chiral` (59), `lib/module/loader.chiral` (20), `lib/typing/port-gate.chiral:110` and `lib/lowering/compile-front.chiral:545` (`enforcement-N48.md` §7 item 1). Ten arms are built at more than one site, 31 sites. The five other-`Reason` arms with two or more sites are the five §3 item 7 names, ⚑ *Audit 2026-11-19: at HEAD `r-unbound` 5, `r-redeclared` 4, `r-usage` 4, `r-linear` 4, `r-arity` 2, 19 sites (`enforcement-N48.md:322`); §3 item 7's counts are October's*.
   - Probe 6's base half, re-run at HEAD under `tools/contain/contain.sh`: `bin/chirality check` on `(def f (-> 3 I64) (lam (x) 1))` prints the one stderr line `load: pi domain is not a type`, exit 1, peak 8 MB. The site is `kernel.chiral:1160`.
   - Moved anchors, re-taken: `MutRun` `lib/evidence/test-floor.chiral:486-488`, `Gate` `:622`; `ctx-lookup` `kernel.chiral:682-686`; the `fold` call `compile-back.chiral:254`; `refine.chiral` 203 lines; `CK26` `checker-core-arc.md:226`; the QTT core row `status-ledger.md:222`, still 2 of 38 arms with a rule mutant. Held: `qtt.chiral` 78 lines, `FormPos` `lib/surface/sexp.chiral:35-36`, `prelude.chiral:48`, `decision-lane-split.md:40-48`, `prog/shape-census.prog` 671 lines, `mutant.sh:39-56` and `:90-95`.
   - The attribution block's site lines are `:1758`, `:1770`, `:1855`, `:1856`, `:1889`, `:1890`, and the arms printed one line each gain `jg-ctor-arity` and `jg-kind-not-erased`. The all-sites mutant per arm is ten builds.
2. **The observer is a probe.**
   ⚑ §4 Shape C and §5 read the spliced program as *"`N48`'s census program in an observer mode, which imports the kernel and the loader"*, observing the refusal's `Reason` constructor, until 2026-11-19.
   - Why it moved. `E210`'s census is now a judge, and `records/author-calls.md:545` holds a judge's closure to no module that defines what it judges (`enforcement-N48.md` §7 item 4, and its §8 item 5 at `:414` names this seam as drifted). And no entry above the loader returns a `Reason`: `lib/module/load-batch.chiral:81` and `:104` relay every def-batch and porttype refusal as text.
   - What it is. A program built by `$CC` from a blob with the mutant spliced in, entering at the compiler's front as `prog/e270-entry-probe.prog` does (`compile-front` at `compile-main`), so it takes the path `bin/chirality check` takes from source to refusal. It is the subject: it asserts nothing, always exits 0, and no judge imports it.
   - What it observes. For each fixture the judge hands it, in order, one line: `obs <id> accepted`, or `obs <id> refused <line>`, where `<line>` is the whole rendered refusal the front returns, the text `$CC` prints on stderr for that fixture (`load: pi domain is not a type` above). It closes with `obs end <n>`. A crash ends the process and the run resumes at the next fixture in a fresh one, the crashed fixture observing `crash`; a mutant probe's deadline, signal or cgroup fault is that fixture's `crash`, as `test-floor.chiral:515-518` reads a mutant's abnormal end; HOST comes only from the floor's `host-stop`.
   - What a kill reddens. A mutant kills a fixture when its observation differs from the base probe's. In the derived trace (item 6) that is the fixture's row reading `bad` on the mutant's line, a row keyed by `E210`'s fixture key, so the gate row a kill reddens is the `E210` fixture's own row.
   - The probe's own rows, each a row of this element's judge, each with a mutant that must redden it:
     - **X1, observer agreement**: under the identity-built base probe, every fixture's observation equals the line `E210`'s index pins for it (or `accepted` where the index expects acceptance). Reddened by XM1, a probe printing `accepted` for every fixture, and XM2, a probe printing the `Reason` constructor's name in place of the line.
     - **X2, route agreement**: at promotion, every required mutant's probe vector equals the vector `E210`'s census phase gives under that mutant built as a full compiler (route B). Reddened by XM4, route B's run handed the base compiler in place of the mutant's.
     - **X3, the splice applied**: each mutant's spliced blob holds the mutant `def`'s text once and the base `def`'s text nowhere, and differs from the base blob. Reddened by XM3, a splice that writes the base `def`'s re-print for every mutant, which would otherwise read every mutant TCE-equivalent and pass with nothing live.
   - Its blind spot reads live. A kernel mutant that the front accepts and the later passes refuse reads equal to the base under the probe, so it is live and owes an entry; on the front's path the probe errs only toward live, since both builds run the same front on the same fixture, and X2 checks that over the required set. X1 and X2 compare two builds of one source, so they check the harness and say nothing about the kernel: agreement of versions built without forced diversity buys little (FD-222).
   - The ids X1 to X3 and XM1 to XM4 are this design's; the SPEC names the rows.
3. **Built since.**
   ⚑ §2's table read the hand-written harness as the whole of what was built until 2026-11-19.
   - Nothing generates a mutant from the code, keys one to a site, records a kill per fixture, or computes subsumption: every mutant in the tree is a hand-written needle, `mutant.sh`'s seven (`:264-304`) and each native judge's own, as `prog/gate-default-arm.chiral` edits `typing/kernel` by needle in `tools/test/default-arm.sh`.
   - Built pieces this element now reuses: `E208`'s floor, built, with `gj-run-argv` (`lib/evidence/gate-judge.chiral:164-168`) for a child under a deadline, `gj-residue` (`:349`) whose four findings are M5's blocks, `gj-write-path` (`:417`) for a file written whole, the `CR-` reading's form (E208 SPEC `:150-183`), and `judge_build`. The identity control has a built precedent: a judge's `M0`, *"the base, built by the mutants' own path over an unedited scratch lib/"* (`prog/gate-default-arm.chiral:194`).
   - `mutant.sh`'s `--matrix` now records each mutant's per-phase cells, `UNBUILT` and `INERT` to `$MUT_WORK/matrix.tsv`, reads a host-stopped leg `VOID` (E257), and checks each mutant's self-hosting fixpoint (`:238-255`, `:308-335`). It is still run by hand and still records phases, so §3 items 3 and 5 hold.
   - Specced, unbuilt: `E210`'s library `lib/evidence/gate-census.chiral` (the site list, keys and fixture index; the needed row at `:408` is discharged by it) and `E213`'s grammar in `lib/evidence/gate-trace.chiral`.
4. **The mutation set and the candidates.**
   ⚑ §2's count read 774 over `kernel.chiral` and `loader.chiral` until 2026-11-19.
   - `E210` derives a profile's modules from the sum (`enforcement-N48.md` §7 item 5), so Q7's module set is four. `kernel.chiral`, `loader.chiral` and `port-gate.chiral` are mutated whole. Of `compile-front.chiral`, M1 takes the four `def`s that decide its one site, `entry-dom-ok`, `entry-cod-ok`, `entry-refused` and `entry-gate` (`:540-556`), by the reach `E210` already reads: a maker one call level up, a helper one level down. The other 59 `def`s are lowering, outside this sum, and fall to the needed row at `:409`. The profile declares that `def` set, and the census blocks on a site-holding `def` outside it.
   - Accept templates gain `(port-ok)` for `PortR` (`port-gate.chiral:32`) and `(fl-ok sig)` for `FL`, the enclosing `def`'s `Sig` (`compile-front.chiral:518`). A site whose sum has no declared template blocks.
   - The count at HEAD, by §2's method (`grep -oF` with `;` comments stripped, text occurrences; the generator's first count is the figure of record):

     | operator | kernel | loader | port-gate | compile-front, 4 `def`s | candidates |
     |---|---|---|---|---|---|
     | RD | 59 | 20 | 1 | 1 | 81 |
     | ROR on `<i`, `<=i`, `=i`, x4 | 33 | 2 | 0 | 0 | 140 |
     | ROR on `str-eq`, x2 | 39 | 38 | 1 | 0 | 156 |
     | LCR, x3 | 53 | 11 | 0 | 2 | 198 |
     | AOR, x4 | 54 | 0 | 0 | 0 | 216 |
     | UOI | 96 + 4 | 27 + 1 | 3 | 1 | 132 |
     | arm select, x2 | 96 | 27 | 3 | 1 | 254 |
     | **total** | | | | | **1,177** |

     Kernel and loader alone give 1,155 against October's 774 (⚑ *Audit 2026-11-19: the table read the loader's boolean cases as 26, UOI 131, arm select 252, 1,174 and 1,152; `grep -oF '(true'` over `loader.chiral` gives 27, §8 item 1*). The RD and arm-select coincidence at boolean refusal arms stays uncounted here; the generator merges textually identical edits.
5. **The cost, re-based.**
   ⚑ §4 Shape C and the promotion row read 0.22 s a build from probe 4's 361,544-byte census blob until 2026-11-19.
   - The probe's closure is the front's. `prog/e270-entry-probe.prog` resolves to 630,116 bytes in 2.19 s and compiles to 803,199 bytes, byte-identical across three compiles of the resolved blob, at 2.25, 2.73 and 3.35 s and about 225 MB peak each, under `contain.sh` with a suite running on the box. These are ceilings; the SPEC measures on an idle box.
   - At 2.25 s, 1,177 builds are 44 minutes serial (⚑ *Audit 2026-11-19: read 1,174*). Cost picks the tier and exempts nothing (`records/author-calls.md:549`); the change tier's (changed lines + required) x one build is unchanged in form.
   - The call holds on fixture cost. The probe's closure is 56% of the full compiler's blob (1,129,439 B, E213 SPEC `:108`), so B's build is no longer five times C's; B still pays a process per fixture (probe 5, 75 to 80 ms), C one process per mutant. ⚑ *Audit 2026-11-19: probe 5's figure goes through `bin/chirality check`, whose bash resolve neither route pays per mutant; `$CC` over a resolved blob refuses in 9 ms (`docs/elements/specs/E210-gate-census-SPEC.md:91`). So B's penalty is about 9 ms per mutant and fixture plus the back half on an accepted fixture, and the margin is about two to one, unmeasured on one basis. The call holds on item 2's ground: C's kills are B's, and C errs only toward live, which costs residue and exempts nothing (§8 item 3).*
6. **The matrix is `E213`'s derived trace.**
   ⚑ M3 and Q3 read *"one TSV per run in scratch"* until 2026-11-19.
   - `E213` fixed the carrier: `$T/derived/<profile>.trace`, read with `trc-parse`, no TSV reader built, and this element's SPEC adopts it or opens a revisit there (E213 SPEC `:160-170`). This design adopts it.
   - The base line holds one row per fixture in `E210`'s index for the profile, id the fixture's key, `<line>` its index line (⚑ *Audit 2026-11-19: the 1-based line of the fixture's entry in `E210`'s index module, an integer and a view aid no verdict reads, as `E213` reads a row's line, E213 SPEC `:101`, `:278`*), `ok` when the base probe's observation equals the pinned line: X1, row for row. Each mutant line carries one distinct built mutant after M2, `matched=1` when X3 holds, `built=no` for a stillborn one, and a row `bad` where its observation differs from the base's, so `trc-covers` is the kill set and `trc-runs?` excludes the stillborn. TCE-equivalent and duplicate mutants get no line; this element's own rows count them.
   - `E213`'s text reads one line *"per derived mutant and phase ... the phase's own base line read under that mutant compiler"* (`:163-166`). One file has one base line, and a mutant line's rows must be exactly its ids (`trc-r-rows`, `:290`), so phases cannot share it. Here the rows are the profile's fixtures; route B's phase runs are judged inside this element (X2), and a kill only a phase sees is an X2 disagreement, a fixture owed in `E210`'s index. That wording is owed to `E213`'s derived-half revisit.
   - Names. A mutant's name is its key in `E213`'s alphabet, 1 to 64 bytes (`trc-id?`, `:276`): the module path with `.` for `/`, the `def`, the operator as a word (`rd`, `ror`, `lcr`, `aor`, `uoi`, `arm`), the ordinal, and the replacement as a word (`lt`, `le`, `eq`, `add`, `sub`, `mul`, `div`, `mod`, `true`, `false`, `not`), since `<`, `=`, `+` and `%` fall outside it; an RD mutant's name is `E210`'s site key. 42 of the 391 `def`s in the four modules hold `?` (22) or `>` (20). No `def` there holds `_` or `.`, so one escape on `_` spells them injectively today; the SPEC fixes it, one library function both this element and `E209`'s step 6 call, and a name that collides or exceeds 64 bytes blocks. The longest `module.def` is 41 bytes, so an operator key fits.
   - Bounds. 1,177 mutant lines (⚑ *Audit 2026-11-19: read 1,174*) and a base line sit under `trc-r-bound`'s 4,096 lines; a line of about 150 rows under 65,536 bytes.
   - The required set. M4 is a library function over a `TrcTrace`, which `E213` calls for its required-mutant block, as it calls `E210`'s for the required gates. The change tier re-runs the last promotion's required set, so that set is stored in the tree, written whole by the promotion route, read by one parser, with no reading of git history (`records/author-calls.md:553`). Its home is the SPEC's.
7. **The residue.**
   ⚑ M5 read the profile's manifest under `tools/test/census/` until 2026-11-19.
   - This element's entries live in their own `.chiral` data module per profile, the first `tools/test/census/mutant-kernel.chiral`: each live mutant a `GjEntry` keyed by its name, read by `gj-residue`, beside the `def`-to-row map and the accept templates. It is apart from `E210`'s `refusal-kernel.chiral` so each judge's stale finding reads its own entries. `gj-residue` has no duplicate finding (`gate-judge.chiral:298-302`), so the judge refuses a second entry per key, as `E210` does.
   - A live mutant at a site whose obligation is an `E210` residue entry is owed by that entry and needs no line here, unchanged. `equivalent` entries count only under `:625`'s key; item 12.
8. **File kinds and the record.**
   ⚑ §5 and §6 read *"native tooling under `prog/` and `tools/test/`"*, `prog/mutant-derive.prog`, about 40 lines in `N48`'s census for the observer, and the first reading *"written to a record"*, until 2026-11-19.
   - The library: generation, the `def` re-printer, the key and its escape, M2 to M5 and the required set, under `lib/evidence/`, outside the compiler's closure (registration C1). `lib/surface/sexp.chiral` has no printer, so the re-printer is this element's, and the identity control is its check.
   - The judge: raw `.chiral` on `E208`'s floor, built by `judge_build` with the promoted binary (`records/author-calls.md:698`). It imports `surface/sexp` to read source, as `E210`'s judge does, and none of `typing/kernel`, `module/loader` and `typing/diag` (`:545`).
   - The probe: item 2, built by `$CC`, the kind `prog/e270-entry-probe.prog` set.
   - The front end in `tools/test/`: the splice, the compiles, the hashes and the resumed probe runs, holding no judgment. G8 refuses a run-set line naming a judge's basename outside a `judge_build` call (`prog/gate-registration.chiral:35-38`), so the front end's basename differs from the judge's.
   - The dated reading: a `CR-mutant-<n>` row in `records/census-readings.md`, written only by the front end's `--record` route (E208 SPEC `:150-183`), feeding the view and the change since; no verdict reads it.
9. **The seams.**
   - `E213`: reads the derived file with `trc-parse` and the required set by library call (item 6). Its W8 to W10 stay its revisit's (`:828-833`). This element's own rows print through `E213`'s floor function like every native judge.
   - `E209`: step 6 reads the derived file *"through the reader E211's SPEC places in `lib/evidence/`"* (`:498-499`, ⚑ *Audit 2026-11-19: read `:497-498`*); that reader is `trc-parse`, with this element's name-to-`def` function beside it. ENFORCED for a derived clause is zero live mutants in the named `def`s other than keyed equivalents (Q8), unchanged.
   - `E210`: gives the site list and keys, the fixture index with its pinned lines (X1's reference) and the profile's module set; reads site attribution for its ten multi-site arms. Its §8 item 5 owed this element the observer, folded at item 2. Its keys are at most 58 bytes (`enforcement-N48.md` §8 item 5), inside `trc-id?`.
   - `N44`, `N21`, `N45`, `CK26`: unchanged.
10. **Size.**
    ⚑ §6 read about 600 native lines in one `.prog`, 40 in `N48`'s census, 120 of shell and 50 manifest lines, five files, until 2026-11-19.
    Unmeasured: the library about 450 (generation and re-printing 250, M2 to M5 and the required set 200), the judge about 200 (rows X1 to X3, the census, the view, the reading route), the probe about 40 against `prog/e270-entry-probe.prog`'s 28, the front end about 150, the residue module about 80, the stored required set, and one dispatch line. Seven files.
11. **Minted rows lag the packet.** Replacement text, for whoever edits those files:
    - `docs/elements/catalog.md:660`, whole row:
      ⚑ *Audit 2026-11-19: this replacement now stands in §6 (`:374`), the one packet; it read:* `| E211 | **The mutant derivation**: per refusal profile on every run, candidate mutants generated from the source (one rule-disable per refusal site, ROR, LCR, AOR, UOI and arm select), built by blob splice in scratch into a probe outside every judge's closure, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix against the profile's fixtures written in E213's trace grammar, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a keyed equivalent, blocking on unlisted, stale and unowned; killed over generated minus listed-equivalent printed beside the required set's size | tool | FD-73 §7 M1-M5, C1; MUTMINIMAL:406; MUTTCE:22 | published method, adapted | every mutant in the tree is a hand-written needle, mutant.sh's seven and each native judge's own; 2 of the 38 arms counted 2026-10-01 carry a rule mutant | SH |`
    - `docs/elements/ledger.md:482`, whole row:
      ⚑ *Audit 2026-11-19: now in §6 (`:376`); it read:* `| E211 | mutant-derive | design | The mutant derivation: per refusal profile on every run, candidate mutants generated from the source and built by blob splice into an observer probe in scratch, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix written to $T/derived/<profile>.trace in E213's grammar, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a keyed equivalent, blocking on unlisted, stale and unowned; a native judge on E208's floor | enforcement/N49 | SH |`
    - `docs/arcs/enforcement-arc.md:603`: `tools/test/mutant.sh:157` becomes `tools/test/mutant.sh:160`, and *"statement deletion"* becomes *"arm select, the statement-deletion analog"*; ⚑ *Audit 2026-11-19: and *"whose built compiler is byte-identical to the base"* becomes *"whose built probe is byte-identical to the base's"*, since the binary compared is the probe (item 2).*
12. **Rulings since.** `records/author-calls.md:545` moves the observer (item 2) and bounds the judge's imports (item 8). `:546` and `:547` leave one shell front end with no judgment. `:553` places the stored required set in the tree (item 6). `:556`, *"Nothing should ever check itself"*, is met by the identity control and X1 to X3, which check the harness by a second route, and their limit is item 2's last point. `:557` lands `:625`'s key at the commit through `enforcement/N51` (`docs/arcs/enforcement-arc.md:605`), rostered, unminted; the needed row at `:407` is that row now. `:698` is item 8. `:552` and `:558` do not reach this part. [[decisions/decision-census-gates]] is unchanged since 2026-10-03 (`af7dea9b`).
13. **The position**, against [[banks/attack-position]]. This element parses a subject's output, the mutant probe's observation stream, which is Shard 3's gate-log position seen from the judge (`docs/banks/attack-position.md:351-365`, FD-220); parses compiler source and a residue module, Shard 4's (`:105-108`); reads lines the front end hands it; writes the derived trace, which `E213` and `E209` parse in `E213`'s grammar, a position `E213` holds; and writes a `CR-mutant-<n>` row its next run reads back.

    | class | CWE | how `E211` holds it |
    |---|---|---|
    | a forged result: an observation spells another fixture's, so a mutant reads killed or live where no run showed it | 117 | the probe's stdout has one writer, the probe; a fixture is loaded and never run; each observation names the id the judge handed, in order; the refusal line is one field to the end of the line and a name in it one reader symbol (`E210` §7 item 4); X1 compares every base observation to `$CC`'s pinned line |
    | a forged host stop | 117 | HOST only from the floor's `host-stop`; a mutant probe's deadline, signal or cgroup fault is that fixture's `crash`; the base probe's is a failing X1 row |
    | one line read as two | 117, 93 | a control byte in an observation is refused; one observation per handed fixture, closed by `obs end <n>`; for a mutant, a refused stream is a `garbled` observation from its first bad line, a kill only where the base's differs; for the base it blocks |
    | a separator inside a field, or a field missing or extra | 1286 | fixed fields, `obs`, the id, `accepted` or `refused` and the line; any other shape is `garbled` as above |
    | two lines for one key, or lines that disagree | 1288 | a second observation per id is `garbled` (mutant) or blocks (base); in the derived file, `trc-r-dup`; a second residue entry per key is refused (item 7) |
    | a truncated or partial stream | 1286 | a line without its terminator is never read; the first fixture with no whole line is the crashed one, and the run resumes at the next in a fresh process |
    | a line naming a fixture or mutant that does not exist, or an entry still listed for one gone | 20 | an id the judge did not hand is `garbled`; `gj-residue`'s stale and unlisted findings over mutant names |
    | nothing read taken for no failure | 20 | fail closed: a profile with no mutant generated, an identity control that differs, a splice that matched nothing (X3), a base probe that prints nothing, and a derived file `trc-parse` refuses, each block |
    | a flood from the probe | 400 | the floor's deadline per probe run and 65,536 bytes per observation line, as `trc-r-bound`; over it is `garbled` |
    | two readers of one input disagree | 436 | the probe's path against the shipped compiler's: X1 on every fixture under the base, X2 over the required set by route B; one parser, `trc-parse`, for every reader of the derived file |
    | a mutation that applied nothing or applied elsewhere | 20 | X3 and `matched` (`mutant.sh`'s failure way 1, `:42-45`); the identity control for the re-printer |
    | handed lines from the front end forged or doubled | 1286, 1288 | written by the harness and no subject; fixed fields, names from the alphabet, a second line per name refused |
    | a name read differently by two readers | 180 | keys come from parsed forms; one escape function serves this element and `E209`; a collision or a name over 64 bytes blocks (item 6) |
    | untrusted data deserialized; compressed input; recursive expansion | 502, 409, 776 | the residue is a typed `.chiral` module compiled into the judge; source is read as `Sexp` forms; nothing is compressed or expanded |
    | invalid source read; uncontrolled recursion | 1286, 674 | the compiler's reader, `surface/sexp`; a read failure blocks; the reader's own bound, the limit `E210` names |
    | a forged, doubled or torn `CR-mutant` row | 117, 93, 1288, 1286 | as `E210`'s `CR-refusal` row (`enforcement-N48.md` §8 item 6): it feeds the view and the next number, the last head wins, and the file is written whole through `gj-write-path` |

    The limit: the probe and the compiler are two builds of one source, so X1 and X2 catch a harness defect and no kernel defect, and the generator shares the compiler's reader as `E210`'s census does.
14. **Prior art.** FD-73 is the method, unchanged: generation, TCE, the kill matrix and dynamic subsumption (MUTMINIMAL:406, MUTTCE:22). FD-222 bounds what the observer's agreement with the compiler buys (item 2). FD-220 gives the stream's classes. Owed research, unpinned: whether a published mutation tool observes its kills in a binary other than the shipped one and how it cross-checks them (mutant schemata are the candidate precedent), and Stryker's report schema and PIT's XML, which EN-92 already owes; `grep -c 'schemata\|Stryker' records/findings.md` is 0.
15. **Status.** `draft`. The observer, the matrix's carrier, the mutation set, the file kinds and rows X1 to X3 change what an audit gates, so the DESIGN audit re-runs before the SPEC, as it did for `E210` and `E213`. ⚑ *Audit 2026-11-19: `audited`, PASS, §8.*

## 8. The audit, 2026-11-19

The DESIGN gate, re-run after EN-98's AMEND, at `c622aedc`. Fixes sit on the lines they correct, each with its old reading in a ⚑ beside it, and no line above moved.

1. **Citation truth.** Every `file:line` in §7 and in each ⚑ of 2026-11-19 was re-read at HEAD. These were wrong and are fixed in place:
   - The `mutant.sh` anchors outside §2's table kept October's lines. They now read `:174-182` (`:52`), `:265-288` for the four `qtt` mutants (`:134`), `:264-304` (`:139`), `:308-335` for `mut_matrix_one` (`:144`), `:333` for `SURVIVED EVERY PHASE` (`:151`) and `:39-55` for the silent-failure list (`:244`).
   - `:50`'s ⚑ cited `enforcement-N11.md:370` for five sourcing scripts. That line holds item 5's judge counts. The five phases, 3, 4, 6, 36 and 37, are at `:47` and `:282`.
   - The loader holds 27 boolean cases, not 26. `grep -oF '(true'` over `lib/module/loader.chiral` gives 27, with or without comments stripped, and the file is unchanged since `300baad5`. So UOI is 132, arm select 254, M1 1,177, and kernel plus loader 1,155. The fix lands at `:121`, `:292`, `:312`, `:325`, `:455-459`, `:463` and `:471`, and the 44 minutes holds. The other cells re-count as tabled: ROR 33 and 2, `str-eq` 39, 38 and 1, LCR 53, 11 and 2, AOR 54, `not` 4 and 1, kernel cases 96, port-gate 3, `compile-front` 1.
   - `:486`: `E209`'s quote sits at `:498-499`.
   - `:420`: the five other-`Reason` arms' counts at HEAD are added.
   - `:468`: the base row's `<line>` is defined as `E213`'s integer.
   - Held: `test-floor.chiral:486-488`, `:622` and `:515-518`; `kernel.chiral:1160`, `:682-686` and the six attribution lines; `compile-back.chiral:254`; `refine.chiral` at 203 lines and `qtt.chiral` at 78; `checker-core-arc.md:226`; `status-ledger.md:222`; `sexp.chiral:35-36`; `prelude.chiral:48`; `decision-lane-split.md:40-48`; `shape-census.prog` at 671 lines; `mutant.sh:42-47`, `:90-95`, `:105-255`, `:160`, `:238-255` and `:308`; `port-gate.chiral:32` and `:110`; `compile-front.chiral:518`, `:540-556` and `:545`, with 63 `def`s, 59 outside the four; `load-batch.chiral:81` and `:104`; `prog/e270-entry-probe.prog` at 28 lines, calling `compile-front` at `compile-main`; `gate-judge.chiral:164-168`, `:298-302`, `:349` and `:417`; `gate-default-arm.chiral:194`; `gate-registration.chiral:35-38`; E208 SPEC `:150-183`; E213 SPEC `:79`, `:108`, `:160-170`, `:163-166`, `:276`, `:290`, `:296` and `:828-833`; E209 SPEC `:493-503`; `enforcement-N48.md:296`, `:322` and `:414`; `records/author-calls.md:545-547`, `:549`, `:552`, `:553`, `:556-558`, `:625` and `:698`; `enforcement-arc.md:603` and `:605`; `attack-position.md:105-108` and `:351-365`; FD-220 and FD-222.
   - Names: 391 `def`s in the four modules, 42 holding `?` (22) or `>` (20), none holding `_` or `.`. The longest `module.def` is 41 bytes.
2. **Phantom feature.** None. Nothing in `lib/`, `prog/` or `tools/` generates a mutant from source, keys one to a site, records a kill per fixture or computes dynamic subsumption; the `subsum` hits are type subsumption. §7 item 3's pieces are reuse.
3. **Shape honesty.** A, B and C are three shapes.
   - **Sizing against the one-heavy-job rule.** Builds: 1,177 at 2.25 to 3.35 s under load, 44 to 66 minutes. Fixtures: at about 150 index rows (item 6), with E210 SPEC `:91`'s 9 ms for `$CC` over a resolved blob as the ceiling, 1,177 x 150 x 9 ms is about 26 minutes. So the kernel profile's promotion tier is up to about 90 minutes serial, plus route B over the required set.
   - That makes it one heavy job:
     - it runs serially and alone, with no suite, compiler generation or other census live beside it;
     - it holds one probe binary at a time. A binary whose hash equals the base's or an earlier one's runs no fixture, the comparison `mutant_differs` makes (`tools/test/mutant.sh:160`), and each binary is deleted once observed, keeping its hash;
     - each build and probe run sits under the suite's `contain.sh` cap with the floor's deadline, at about 225 MB a build (§7 item 5);
     - the SPEC measures a ten-mutant slice on an idle box before any full run.
   - Where the measured full set sits among the tiers is `N44`'s (Q4), under `records/author-calls.md:549`. None of this changes the shape.
   - **The call's margin.** On one-basis estimates (the closure is 56% of the compiler's, a fixture costs 9 ms), C costs about half of B, against October's factor of five (§7 item 5's ⚑). The call holds because both routes run one front on one fixture. C's kills are therefore B's: a kill only a later pass sees reads live and owes an entry, and X2 checks the required set by B. If the SPEC measures B as no dearer than C, that is a revisit trigger for §5, since fidelity would then cost nothing.
4. **Decision discipline.**
   - `:545` holds. The judge imports none of `typing/kernel`, `module/loader` or `typing/diag`, and the promoted binary builds it. The probe is the subject: `$CC` builds it (`docs/arcs/parts/enforcement-N10.md:224`) and no judge imports it.
   - `:546` and `:547` hold: there is one shell front end. Its hash-equality skip (item 3) is `mutant.sh`'s comparison, and the judge re-derives the groups from the printed hashes.
   - `:549` holds. C's blind spot reads live, so the route exempts no mutant.
   - `:553` holds: the stored required set is in the tree, and no verdict reads history.
   - `:556` holds through the identity control and X1 to X3, with the limit §7 items 2 and 13 name.
   - `:698` holds. It bars a judge from `.prog`, and the probe is no judge.
   - `:552` and `:558` do not reach this part.
   - Q4's DEFERRED target and the needed rows point at rostered rows: `N44`, `N51` and `N40`. That is the reading `E210`'s audit gave its own (`enforcement-N48.md:410`).
   - [[decisions/decision-census-gates]] `:34` has a residue entry name its `file:line`. Here an entry is keyed by the mutant's name, and its `def`'s `file:line` is printed in the view on every run. That is the reading `E210`'s audit gave its site key (`enforcement-N48.md:409`).
   - The judge's rows beyond X1 to X3 each owe a run mutant by `:549`: the identity control, the name block, item 13's fail-closed blocks, M4 and M5. `gj-residue`'s four findings are `E208`'s rows and carry its mutants. The SPEC names the rest.
5. **Seams.**
   - **`E210`'s SPEC** (`6f92ba19`, draft):
     - The index binds file fixtures only (`docs/elements/specs/E210-gate-census-SPEC.md:99`), so the matrix's columns are file fixtures. An obligation fixtured inline is `E210`'s residue entry and no column here.
     - Its whole-line compare (`:91`) is X1's reference.
     - A fixture blob with no `compile-main` takes the stub `bin/chirality check` appends (`bin/chirality:177-178`). The probe calls `compile-front` at `compile-main`, and the front refuses an absent entry (`compile-front.chiral:486`), so without the stub every accepted fixture would redden X1 at the base. The probe and `E210`'s runner read one resolved blob per fixture.
     - Until the key line exists (`:74-75`, needed and unrostered), the observation is the rendered line, as `enforcement-N48.md:414` reads.
   - **`E213`**:
     - The derived file is adopted.
     - The `ptrace` key (`a1e78963`) names the phase trace and does not touch this file. The judge writes this file whole through `gj-write-path`, to a path the front end hands in (`gate-judge.chiral:411-415`), so it has one writer.
     - The "per mutant and phase" wording stays owed to its revisit (§7 item 6).
   - **`E209`**: step 6 reads through `trc-parse` and this element's name-to-`def` function (`:498-499`), unchanged.
6. **The position.**
   - Shard 3's nine classes (`docs/banks/attack-position.md:357-365`) and Shard 4's eight CWEs each have a row in §7 item 13's table.
   - Shard 8, a program nobody trusted run against gates, does not reach. Every mutated `def` is pure: `grep -c '(=> '` is 0 over `kernel.chiral`, `loader.chiral`, `port-gate.chiral` and `compile-front.chiral:540-556`. So a mutant probe's crossings are the base probe's stdin read and `put`, which also backs the table's one writer. A mutant that loops meets the floor's deadline.
7. **The mint packet.**
   - `E211` is minted (`docs/arcs/enforcement-arc.md:603`), so `--mint` refuses the row, and this gate's flip is the status.
   - §6 is the one packet. Its rows now read as amended (`:374`, `:376`), and §7 item 11 points there.
   - `docs/elements/catalog.md:660` and `docs/elements/ledger.md:482` each lag and take §6's rows whole. `docs/arcs/enforcement-arc.md:603` takes §7 item 11's three replacements. This run edited none of those files.
   - One element, no band (`decision-lane-split.md:40-48`). Every `E#` named is minted.
8. **Prior art.**
   - FD-73 is the method, FD-222 bounds what the observer's agreement buys, and FD-220 gives the stream's classes.
   - Owed research, unpinned, unchanged: mutant schemata, which compile every mutant into one program and observe kills in a binary other than the shipped one, as the observer's precedent; and Stryker's report schema and PIT's XML (EN-92). `grep -c 'schemata\|Stryker' records/findings.md` is 0, and the SPEC can proceed without them.
9. **Verdict.** PASS. `status: audited`. Next: `design-to-spec` for `E211`.
