---
row: enforcement/N49
arc: enforcement
title: the mutant derivation, per element and on every run (FD-73 §7, M1 to M5)
kind: tool
origin: new
req: 6
status: draft
updated: 2026-10-03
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
  or `(mu-survived (label Str) (obs Obs))` (`lib/evidence/test-floor.chiral:423-425`),
  and a `Gate` cannot be built without one (`:394-396`). The bank has no shard
  that derives a mutant set. The concept is FD-73's; the shards below are its
  parts, and `N48`'s part records the same absence on the gate side.

| what exists | where | rung | reached by |
|---|---|---|---|
| the mutant harness: count, substitute, build, compare to base, fixpoint, run a phase under a compiler | `tools/test/mutant.sh:105-245` | IMPLEMENTED | Phases 3, 4 and 6 source it (`:25-31`); the `--matrix` driver is run by hand |
| the compiler-equivalence check M2 names | `mutant_differs`, `tools/test/mutant.sh:157` | IMPLEMENTED | `mut_matrix_one` (`:306`) |
| the seam that puts a chosen compiler under a phase | `CHIRALITY_COMPILE`, used by `mutant_red` (`tools/test/mutant.sh:167-172`) | IMPLEMENTED | the matrix driver and the three phases |
| seven declared mutants: four `qtt` table arms, two kernel binder audits, one parse rule | `tools/test/mutant.sh:254-294` | IMPLEMENTED, hand-written | the matrix driver |
| the scratch rule: every mutant tree and compiler lands under `MUT_WORK` | `tools/test/mutant.sh:90-95` | IMPLEMENTED | every `mutant_build` |
| the refusal sites, 59, keyed (module, `def`, arm, ordinal) | `docs/arcs/parts/enforcement-N48.md` §2, §5 | designed at `402e982`, minted `E210` at `3ebcb23` (⚑ *Audit 2026-10-03*), unbuilt | `N48`'s enumerator, owed |
| the fixture manifest and residue, one per profile | `tools/test/census/kernel.manifest`, named by `N48` §5 | designed; the directory does not exist | nothing |
| the census rule: every site accounted, block on unlisted, stale, unowned | `docs/decisions/decision-census-gates.md` | ruled 2026-10-03 | `N48`, and this row |
| the cost ruling: cost picks a mutant's tier and exempts none | `records/author-calls.md:549` | ruled 2026-10-03 | `N11`, `N44`, `N45`, this row |
| the tier rows: changed lines per change, the full set at promotion | `enforcement/N44`, widened to FD-73 §7 C1 | open | |
| the rule mutant per arm over the kernel | `checker-core/CK26`, `docs/arcs/checker-core-arc.md:224` | open, unminted | |
| the arm-level baseline: 2 of 38 arms carry a rule mutant | `docs/definitions/status-ledger.md:199` ⚑ *Audit 2026-10-03: was `:201`; the QTT core row moved* | measured 2026-10-01 | nothing re-derives it |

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
   (`kernel.chiral:869`), `(_ (tc-err (r-judged (subj-none) (jg-pi-dom))))`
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
   (`kernel.chiral:618-622`): the scrutinee forced to `true`, the case replaced
   by its `true` arm, and the `false` arm's refusal replaced by the `true` arm's
   body. All three accept every index and all three build. Their compilers hash
   `2445e422`, `66aef969` and `97a5c083`, three distinct binaries, each distinct
   from the base `36b280be`. This compiler's one shipped rewrite is `fold`
   (`lib/lowering/compile-back.chiral:247`, ⚑ *Audit 2026-10-03: was `:250`, `lower-defs`' head; `:247` is the `fold` call*), and it normalized none of the three.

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
| **total** | | | | **774** |

A boolean case is counted by its `(true` arm. A functional kernel has no
statements, and a case decision is the nearest unit. At a refusal site in a
boolean arm, deleting the check is selecting the success arm, so RD and arm
select coincide at those 25 sites.

**The helper modules sit outside the count.** `N48`'s kernel profile is
`kernel.chiral` and `loader.chiral`. `lib/typing/qtt.chiral` (78 L) and
`lib/typing/refine.chiral` (168 L) hold predicates the premises call.
`refine.chiral` carries 12 relational sites, 8 logical, 6 arithmetic and 13
boolean cases. `qtt.chiral`'s `qfits` and `qjoin` are tables of nullary
constructors, which none of the five operators reach; `mutant.sh`'s four `qtt`
mutants (`:255-278`) are constructor replacements.

## 3. The delta

1. **No generator.** Every mutant in the tree is a hand-written anchor and
   replacement (`tools/test/mutant.sh:254-294`). Nothing produces M1 from the
   code, and nothing keys a mutant to a site so it survives a line move.
2. **The build is six times slower than it has to be.** `mutant_build` copies
   the tree, re-resolves it and searches 80 KB in bash per mutant (probe 1).
   774 mutants at 6.5 s is 84 minutes of building alone.
3. **No kill matrix.** `mut_matrix_one` (`:298-322`) runs whole phases and
   records `RED` or `green` per phase. Nothing records a kill per fixture, so
   nothing can compute subsumption, and a refusal that changes arm without
   changing exit code reads as survived (probe 6).
4. **The reduction and the score are absent.** No instrument computes dynamic subsumption, a
   required set, or the ratio FD-73 asks for.
5. **No live-mutant accounting.** The matrix prints `SURVIVED EVERY PHASE`
   (`:320`) and nothing else; no residue keys a live mutant, owns it, or
   blocks on it.
6. **TCE as built separates an inert mutant from the base and does nothing
   more.** `mutant_differs` compares one mutant to the base. No step groups
   mutants by output, so duplicates are never dropped; probe 8 also measures
   that this compiler's output separates mutants with one meaning.
7. **No site attribution.** `N48`'s multi-site arms wait on this row for it: three two-site `Judg` arms (`jg-empty-case`,
   `jg-refine-i64`, `jg-refine-unproved`) and five other-`Reason` arms (`r-unbound` 4 sites, `r-redeclared` 4, `r-usage` 3, `r-linear` 3, `r-arity` 2). ⚑ *Audit 2026-10-03: was the three two-site arms alone; `E210`'s design counts eight (`docs/arcs/parts/enforcement-N48.md:68-69`, `:217-218`)*.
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
  two differ.
- **Costs:** 0.22 s a build (probe 4 plus the splice), 2.8 minutes for 774.
  Fixture time in process is unmeasured, since the census is unbuilt; probe 5's
  80 ms with process start is its ceiling, so the first run is at most 8
  minutes serial. The kill is observed in a binary that ships nowhere, so the
  claim it makes about the shipped compiler needs a cross-check.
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
  phase sees. A disagreement between the routes blocks.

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
  working). The five operators as in §2's table. Textually identical edits are
  merged before any build.
- **The identity control.** Every run first builds the un-mutated `def`
  re-printed through the same path. Its binary must equal the base's byte for
  byte, or the run aborts: a re-printer that moves bytes would make every
  mutant differ and M2 blind. This is `mutant.sh`'s silent-failure list
  (`:39-54`) with a fifth entry.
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
  string. Nothing in it is committed, because the suite moves it.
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
  is now killed or no longer generated, and an entry with no reason or owner.
- **The score.** killed over (generated minus listed-equivalent), a listed equivalent being a keyed entry (M5, `records/author-calls.md:625`), where
  generated counts the distinct built mutants after M2, and TCE-equivalent and
  duplicate mutants are printed beside it and excluded. Printed beside the
  required set's size and M1's total. The census pins the accounting and leaves the counts unpinned.
- **Site attribution for `N48`.** A fixture is attributed to a site when that
  site's RD mutant kills it. For a multi-site arm where no single RD mutant
  kills (another site fires with the same arm), the mutant with every site of the arm
  disabled runs; one per arm, eight extra builds at `E210`'s count. ⚑ *Audit 2026-10-03: read "a two-site arm ... the pair mutant ... three pairs, three extra builds"; §3 item 7 names the eight.*
- **A gate's reading.** A fixture keyed to a site reads enforced when that
  site's RD mutant ran and the fixture killed it; until then it reads gated,
  unproven. That is the ruling's text applied to FD-73's M1, where the RD mutant
  is the premise negated.

**The tiers.** Cost picks the tier and exempts nothing.

| tier | runs | cost, measured basis |
|---|---|---|
| change: a change touching a profile module | per changed line, one mutant: RD when the line holds a site, else the first operator that applies in the order ROR, LCR, AOR, UOI, arm select (MUTGOOGLE:211, deterministic so a rerun repeats it); plus the last promotion's required set, re-run against the current fixtures | (changed lines + required) x 0.22 s, plus fixtures |
| promotion | the full M1 for every profile, M2 to M5 recomputed, the required set stored; then the required set as full compilers through B and the phases the manifest names | 774 x 0.22 s = 2.8 min of builds for the kernel profile, plus fixtures; the required set x 1.05 s plus its phases |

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
because none is ever a file in the tree.

**The first run prints.** Over the kernel profile, at the commit it runs on:

```
mutant-derive  profile kernel  lib/typing/kernel.chiral lib/module/loader.chiral  <commit>
identity       re-printed defs compile byte-identical to base: ok
M1 generated   <774>  rd <59>  ror <194>  lcr <105>  aor <160>  uoi <86>  arm <170>
   stillborn   <n>    per operator ...
M2 tce         equivalent <n> (<p>%)  duplicate <n> (<p>%)       C programs: 7% and 21% (MUTTCE:22)
M3 matrix      <m> mutants x <f> fixtures  killed <k>  live <l>
M4 required    <r> classes  (<p>% of M1)                         Siemens: 1.2% (MUTMINIMAL:733)
M5 live        <l> = owed at an unfixtured site <a> + keyed equivalent <e> + proposed equivalent <q> + fixture owed <o> + UNLISTED <u>
attribution    jg-empty-case :1334 <fixture|masked|none>  :1346 <...>
               jg-refine-i64 :1418 <...>  :1419 <...>
               jg-refine-unproved :1452 <...>  :1453 <...>   then one line each: r-unbound r-redeclared r-usage r-linear r-arity
score          <k> / (<g> - <e>) = <s>%   beside required <r>
cross-check    required set through the full compiler: <r> agree, <d> disagree
```

Below it (⚑ *Audit 2026-10-03: the attribution block widened to eight arms and M5 split keyed from proposed equivalents, per §3 item 7 and M5*), a table per operator (generated, stillborn, equivalent, duplicate,
killed, live, required) and, on a block, the tree view `N48` defines with each
live mutant under its `def` and the one-line fix. The per-operator table is the
measurement FD-73 §8 found in no source: the score, the TCE rate and the
subsumption shrink on a type checker's refusal code, split by operator, which
also answers MUTDOMSEL:56's question of which operators the artifact needs. The
first reading is written to a record with its date before any manifest entry is
touched.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How a mutant is applied and built | RESOLVED: a whole-`def` splice into a blob resolved once per run, compiled by the base compiler; the census blob at both tiers, the compiler blob for the promotion cross-check | probes 1 to 4 |
| 2 | What TCE catches here | RESOLVED: mutants that change no compiled byte, and textual duplicates; semantic duplicates pass it and merge in M4 by kill string | probe 8; FD-73 §3 MUTTCE:22 sets the C baseline the first run compares against |
| 3 | Kill-matrix storage and the reduction | RESOLVED: one TSV per run in scratch, left uncommitted; classes by identical kill string, required where no strict subset exists | MUTMINIMAL:406; FD-73 §8, the set moves with the suite |
| 4 | The tiers | RESOLVED as tabled; the triggers are DEFERRED(`enforcement/N44`) | `records/author-calls.md:549`; FD-73 §7 C1 |
| 5 | Does a refusal compare by exit code or by arm | RESOLVED: by observation, the arm included | probe 6, a mutant only the arm convicts |
| 6 | The operator set for a functional checker | RESOLVED: RD plus FD-73's five, with arm select as the statement-deletion analog; each operator's yield printed on every run | FD-73 §1, MUTDOMSEL:56 asks for selection specialized to the artifact, and the per-operator table measures it |
| 7 | The helper modules `qtt.chiral` and `refine.chiral` | DEFERRED(`enforcement/N48`, minted `E210` at `3ebcb23`, ⚑ *Audit 2026-10-03*): the mutation module set is the profile's module set, which grows when `N48`'s G3 reads helpers one level down; constructor replacement joins the operator set then, since `qtt`'s tables are reached by none of the five | §2, the helper modules |
| 8 | Is the element ENFORCED at a threshold score | RESOLVED: at zero live mutants other than listed equivalents, a listed equivalent being a keyed entry (M5; ⚑ *Audit 2026-10-03: by `records/author-calls.md:625`, a proposed one leaves its mutant live*). M4 is computed from killed mutants, so "the required set killed" holds by construction and cannot be the test | `records/author-calls.md:549`; FD-73 §8 found no threshold in any source |
| 9 | Does the first run land blocking | RESOLVED: yes, every live mutant declared | `N48` §5 Q4, by the same derivation from `decision-census-gates` |
| 10 | Who may write an `equivalent` entry | RESOLVED by the author: an entry counts only under a typed key a factored ceremony mints, which changes need a key and which factors set per profile, the canonical profile most hardened; until the key exists no entry counts (M5) | `records/author-calls.md:625`, ruled 2026-10-03. ⚑ *Audit 2026-10-03: read NEEDS-AUTHOR at `2b9fd0d`; the key's design sits with `tool-authority/TA14`'s revisit and the key-custody ceremony* |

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
- **Catalog row:** ⚑ *Audit 2026-10-03: the track cell read `enforcement`; now the catalog's track `SH`, as `E208`'s to `E210`'s.*
  `| E<NN> | **The mutant derivation**: per refusal profile on every run, candidate mutants generated from the source (one rule-disable per refusal site, ROR, LCR, AOR, UOI and arm select), built by blob splice in scratch, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix against the profile's fixtures, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a listed equivalent, blocking on unlisted, stale and unowned; killed over generated minus listed-equivalent printed beside the required set's size | tool | FD-73 §7 M1-M5, C1; MUTMINIMAL:406; MUTTCE:22 | published method, adapted | the tree's seven mutants are hand-written and 2 of 38 arms carry one | SH |`
- **Ledger row:** ⚑ *Audit 2026-10-03: was five cells in no header's order; now `docs/elements/ledger.md`'s six, `| E# | Module | State | Title | Cites | Track |`, as `E208`'s to `E210`'s.*
  `| E<NN> | mutant-derive | design | The mutant derivation: per refusal profile on every run, candidate mutants generated from the source and built by blob splice in scratch, compiler-equivalent and duplicate mutants dropped, a per-fixture kill matrix, its dynamically subsuming set as the required set, and every live mutant a fixture owed or a keyed equivalent, blocking on unlisted, stale and unowned | enforcement/N49 | SH |`
- **Size:** about 600 native lines in `prog/mutant-derive.prog`: generation and
  `def` re-printing 250, matrix read, TCE grouping, subsumption and the score
  200, the live census and the print 150, on `prog/shape-census.prog`'s 671 for
  a reader walk with a printed table. About 40 lines added to `N48`'s census for
  the observer mode. About 120 lines of `tools/test/mutant-derive.sh` for the
  splice, the compiles, the hashes and the resumed observer runs; the shell
  holds no judgment, and the build half moves native under `enforcement/N40`.
  About 50 manifest lines for the `def`-to-row map and the accept templates. Two
  dispatch lines. Five files.
- **Related:** [[records/findings]] FD-73; [[decisions/decision-census-gates]];
  `enforcement/N48` (`E210`), `N44`, `N11`, `N21`, `N45`, `N40`, `N38` (`E209`), `N10` (`E208`); `records/author-calls.md:625`; `checker-core/CK26`,
  `CK7`.

**Seams.**

| row | reads from N49 | gives N49 |
|---|---|---|
| `enforcement/N48` (`E210`) | site attribution for every multi-site arm (⚑ *Audit 2026-10-03: was the three two-site arms*); each live mutant as a fixture owed or an equivalent | the site list and key, the fixtures, the observer mode, the manifest |
| `enforcement/N44` | the tier table above | where each tier runs |
| `enforcement/N11` | the matrix, the required set and the live census, beside the run's traces | a block on a required mutant unrun, and on a live mutant with neither an owed fixture nor an equivalent entry (`docs/arcs/parts/enforcement-N11.md:162-166`; ⚑ *Audit 2026-10-03*) |
| `enforcement/N21` | each class's M cell, through its arms' sites | the class-to-arm map |
| `enforcement/N45` | its hand mutants become this element's first derived rows for those gates | the 33 rows as the first cross-profile test |
| `checker-core/CK26` | the RD mutant per site is its rule mutant per arm | the per-arm fixtures it owes through `CK8` and kin |
| `enforcement/N38` (`E209`) | per run and profile, the kill matrix restricted to a row's named `def`s, and the listed equivalents; ENFORCED is zero live mutants there other than a listed equivalent (Q8) | nothing. ⚑ *Audit 2026-10-03: row added; `N38` relies on it (`docs/arcs/parts/enforcement-N38.md:154`, `:251-252`, `:332`)* |
| `E208` (`enforcement/N10`) | the analysis as a judge program on its floor: every gate is chirality (`records/author-calls.md:545-546`), and this element blocks | the floor, a native judge built by the promoted binary (`docs/arcs/parts/enforcement-N10.md:172`). ⚑ *Audit 2026-10-03: row added; `N10` minted `E208`*. The shell build half stays until `enforcement/N40` |

**Needed and unrostered.**

| what | why it is needed | suggested home |
|---|---|---|
| the key that lets an `equivalent` entry count: a typed capability minted by a ceremony with factors, which changes need it set per profile | without it no `equivalent` entry counts and every equivalent mutant stays live (M5) | `tool-authority/TA14`'s revisit and the key-custody ceremony, by `records/author-calls.md:625`. ⚑ *Audit 2026-10-03: replaces the row that asked for Q10's author-calls row, written at `:625`* |
| `N48`'s enumerator in a `lib/` module both programs import | `N48` §6 places it in `prog/gate-census.prog`, and a `.prog` is no import target | a revisit of `enforcement/N48` against this part |
| a mutation profile for an element with no refusal sum (`fold`, `closconv`), on the full-compiler route with a value oracle | the lowering passes have no `N48` profile, so this row mutates nothing there | `enforcement`, beside `N23` and `N24` |
| `mutant_build` moved to the resolve-once blob splice | Phases 3, 4 and 6 build their mutants at 6.5 s each, 4 s of it bash search | `enforcement/N44`, which owns where `mutant.sh` runs |
| a revisit of `checker-core/CK26` against this part | its rule mutant per arm is this row's RD half, computed | a `revisit` run, no new row |
| the first run's reading as a record row | FD-73 §8's unmeasured line gets its first figure | `records/enforcement-arc.md`, at build |
