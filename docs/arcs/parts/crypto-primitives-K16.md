---
row: crypto-primitives/K16
arc: crypto-primitives
title: the law gate at Keccak-f[1600], checks 2 to 8 of §The gate at Keccak-f[1600]
kind: tool
origin: new
req: 3
status: audited
updated: 2026-10-04
---

# crypto-primitives/K16: the law gate at Keccak-f[1600]

The roster cell is at `docs/arcs/crypto-primitives-arc.md:217`. Its title still
reads *"run exhaustively at the smallest member of each family"*, and four ⚑
lines narrow it. The last one governs this design: ⚑ **RESCOPED 2026-10-03
against `records/author-calls.md:661`.** The law gate runs at Keccak-f[1600]
alone: checks 2 to 6 and 8 of §The gate at Keccak-f[1600], with bijectivity
shown per step and by the round trip on samples (check 7). The Matryoshka
embedding, f[25]'s cycle and degree statements, the pass over 2^25 states and
the cost the design was to measure all leave the row. The resume list at `:1144`
reads the same scope as *"`element-design` of `K16`, checks 2 to 8"*.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** on the Keccak-p[1600, nr] module that ships, each of the five
  steps is checked against its published law: χ over every row value (check 2),
  π over the 25 positions (3), ρ on the 1600 unit states (4), ι's 24 constants
  against the pin and the LFSR (5), and θ by its definition, its linearity and
  its two identities (6). The permutation is run against its inverse on sampled
  states at 24 rounds and at 12 (7), and with ι removed the round commutes with a
  rotation along `z` (8). Each check is run in the suite, and each mutant the
  check names is built and turns that check red.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:107-109`), *"Correctness is checked by laws
  and by a differential, beside the vectors."* The clause *"a law gate runs at
  the smallest member of a family"* (`:109`) has lapsed. Under `:661` it reads as
  the gate at the one width (`:134`, *"so do the law gate at the smallest member
  of a family and the unmeasured pass over 2^25 states"*).
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04 at `ccbd29b`. Each line below was opened at the cited place.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`). This row is two of
  its shards. Shard 3, the native behavioural suite
  (`docs/banks/verification.md:137`), is the suite the gate runs in. Shard 7,
  expectation provenance and the run-the-mutant rule (`:260-264`), is the rule
  *"every gate row names a mutant and runs it"*, built for gates written on the
  test floor as `ExProv` (`lib/evidence/test-floor.chiral:51-61`). No bank names
  Keccak. The permutation's own shards are the translation, E205's module, E205's
  gate and the arc's gate section, all listed below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ten checks: run, against, proves and mutant for each, at `w = 64` | `docs/arcs/crypto-primitives-arc.md:1016-1078`; checks 2 to 8 at `:1024-1064` | DESIGNED | E205's SPEC §4, the translation's check table |
| the published permutation the checks read: round order, bit indexing, round count, the 12-round member | `docs/arcs/crypto-primitives-arc.md:1006-1014` | DESIGNED | the checks |
| what the gate does not prove: no whole-state bijectivity | `docs/arcs/crypto-primitives-arc.md:1080-1090`; limit LIM-24 at `records/lenses/limits.md:327`, `state: accepted`, ruled 2026-10-03 | recorded | E205's SPEC `:257-259` |
| the rung mapping: rung 0 to checks 2 to 6, rungs 1 and 2 withdrawn into checks 1 to 8, `K38`'s mutants as each check's *Mutant* line | `docs/arcs/crypto-primitives-arc.md:1092-1104` | DESIGNED | this row, `K38` |
| the translation the steps are read from: 38 properties, with check-by-check instruments | `docs/translations/keccak-p.md:5` (`status: current`), check table `:298-308`; the inverses as properties 6, 9, 12, 14 and 33 at `:121`, `:124`, `:127`, `:129`, `:148` | audited | E205 |
| **E205's SPEC, which already plans checks 1 to 8 and 10(a)(b) as rows of E205's own gate, each with the mutants the arc names** | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237` (`status: audited`, `:6`); the deliverable states it at `:28-29` | SPEC, audited | E205's steps 1 to 5 |
| where each check lands in E205's plan: check 2 at step 2, 3 at step 2, 4 at steps 1 and 3, 5 at steps 1 and 2, 6 at step 3, 7 at step 5, 8 at step 4 | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:229-235`; steps at `:138-219` | SPEC, audited | none built past step 1 |
| E205's SPEC names this row as a non-goal and as *"The law gate over the steps: `crypto-primitives/K16`"*. The pointer comes from `K2`'s design, which wrote it while `K16` was the gate at the smallest member (`docs/arcs/parts/crypto-primitives-K2.md:345`). That scope lapsed under `records/author-calls.md:661`, and the SPEC's own §4 holds the checks themselves | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:43`, `:298` | — | the contradiction is §3's |
| check 7's inverses, written test-side in E205's gate, each composed with its forward step first; mutants ρ⁻¹ rotating the forward way and the constants in forward order | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207-219`, Q2 at `:276-280` | SPEC, waits on `:674` | nothing |
| the open author call on where the five inverses live, (a) test-side, (b) an inverse-module row, (c) unrun; `unreviewed` | `records/author-calls.md:674` | open | E205 step 5 |
| `rho-off` and `rc-bit`, the constant generators, 61 lines | `lib/crypto/keccak-p.chiral:25-35`, `:42-61` | SEEDED, the ledger's section at `docs/definitions/status-ledger.md:218` | the gate fixture only (`docs/definitions/status-ledger.md:227`) |
| phase 38: rows G1, G2 and G3 cover check 4's offsets and distinctness and check 5's constants against `KECCAKIV1600`; mutants M1 to M3 killed; 221 lines of shell | `tools/test/run-tests.sh:395`; `tools/test/keccak-p.sh:13-28` | a gate runs and its mutants are killed, for checks 4 and 5's constant halves; the ledger files E205 step 1 as SEEDED (`docs/definitions/status-ledger.md:218`, `:227`) | the suite |
| no state, step, round or permutation: steps 2 to 5 wait on the `Bits n` family | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:18-22`, `:57`; `records/author-calls.md:626` | — | — |
| the rotate that checks 4 and 6 run through has no owner yet | `records/author-calls.md:668` (`unreviewed`); E205 step 3 waits on it, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:180-189` | open | — |
| the ruling: every gate is chirality, no new shell gate; a gate needed before E208 lands waits for E208; `keccak-p.sh` ports under `enforcement/N39` | `records/author-calls.md:546` | ruled | E208 SPEC `:453-459` lists `keccak-p.sh` in the closed seed of shell gates |
| the ruling: a native judge is raw `.chiral` plus `.port`, no `.prog`, its entry a def named by `--entry` | `records/author-calls.md:698`; `bin/chirality:89-97` | ruled | — |
| the judge floor E208: `gj-read-path`, `gj-stdin-lines`, `gj-run` over `proc-spawn`, `gj-row`, `gj-residue`, `gj-tally`; `judge_build` with the promoted binary | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:44-56`, `:77-81` (`status: draft`, `:6`) | SPEC | nothing: `lib/evidence/gate-judge.chiral` and `tools/test/judge.sh` are absent (measured, `ls`) |
| the floor's shape: the build half (probes and mutant builds by `$CC`) stays shell, and the judgment is native. The judge's import closure holds no module that defines what it judges | `docs/arcs/parts/enforcement-N10.md:214-226` | DESIGNED | E208 |
| the port of the existing shell gates, `keccak-p.sh` among them | `docs/arcs/enforcement-arc.md:593`, `enforcement/N39`, `open`, waits on E208 | open | — |
| the neighbour rows that divide the gate: check 9 is `K15`'s; checks 1, 4 and 5 read the vectors `K24` declares; each check's *Mutant* line is `K38`'s set | `docs/arcs/crypto-primitives-arc.md:216`, `:225`, `:239`; `:1103-1104` | open | — |
| the field laws of the pair and of Shamir, which this row's title once named (*"the field axioms"*) | `docs/arcs/crypto-primitives-arc.md:1221` (`K56`, the field's laws at the prime on samples), `:1222` (`K57`, the quarter round's inverse as a law), `:1224` (`K59`, GF(256)'s laws over all 65,536 pairs) | open | — |

**The seams with the neighbouring rows.** The orchestrator's three facts hold at
their lines. `K15` (`:216`) owns check 9, the lane-sliced form against the
bit-indexed form and each admitted representation against the plain form. This
row compares no two representations. `K24` (`:225`) owns the published numbers
as declared data, and checks 4 and 5 read the 25 offsets and 24 constants it
declares. This row transcribes no vector. `K38` (`:239`) owns the mutant set as
a set, read off each check's *Mutant* line (`:1104`). This row runs the mutants
of checks 2 to 8 and does not decide what a complete set is. The field laws of
the pair and of Shamir are in the cells of `K56`, `K57` and `K59` (`:1221-1224`),
so *"the field axioms"* in this row's title has passed to them. `K56` and `K57`
also take requirement 3 *"in the form `K15`, `K16`, `K24` and `K38` fix at
f[1600]"* (`:1221`, `:1222`). With this row closed, the form `K16` gives them is
E205's gate (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`),
judged natively as Shape A below.

**Laws the cell once named that no check carries.** The 2026-09-30 ⚑ in the cell
named *"χ's weight tables, θ's kernel and branch number, π's cycle"*. The
governing ⚑ of 2026-10-03 replaces that list with checks 2 to 6 and 8. π's cycle
is check 3 and θ's kernel is check 6. χ's weight tables and θ's branch number
are in no check. The translation lists them as properties 21, 28 and 30
(`docs/translations/keccak-p.md:136`, `:143`, `:145`), among the published
properties no check of the gate tests (`:158-160`). Rung 0's cell still quotes
the weight tables as its published numbers (`docs/arcs/crypto-primitives-arc.md:191`).
FD-58 (`records/findings.md:1681`) and FD-60 (`:1880`) name this row as where a
step's tables, degree growth and the linear layer's invariant-subspace check
could be carried. Each is a law on one step of E205's module and would land as
a row beside check 2 or 6 in E205's gate, so none reopens the delta. Whether any
of them is owed at all is the author's.

**Prior art.** The published tests for the permutation are vectors: XKCP's
intermediate-value files (FD-54, `records/findings.md:1439-1460`). The Keccak
team's analysis code is a trail search, KeccakTools (FD-60, `:1832`). No `FD`
row pins a published suite that checks Keccak-p's step laws as laws. A grep of
`records/findings.md` for *property-based* and *property test* matches nothing,
and *law gate* matches only this row's own name. Whether XKCP or KeccakTools
ships step-law tests is unpinned and is owed research. It does not bear on the
close.

## 3. The delta

Subtract §2 from §1 and no element is left for this row to mint. Every check
the row names already sits, in the audited E205 SPEC, as a row of E205's gate
with the arc's mutants: checks 2 to 8 at
`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:229-235`, each placed at
one of steps 1 to 5. Check 7's inverses are placed test-side in that gate
(`:207-219`), pending `records/author-calls.md:674`. The steps follow the gate's
order: a step def and the rows that check it land in one commit (`:133`). So a
second element that owns checks 2 to 8 would gate a module E205 builds, at
checks E205's SPEC already runs, and it would mint the build of planned work.

Three things the row's work owes are real, and none of them is an element:

1. **The gate's language.** E205's SPEC adds the rows of steps 2 to 5 to
   `tools/test/keccak-p.sh` (`:28`, `:208`, `:251-255`). The SPEC was audited at
   `d0b36b4`, 2026-10-03 23:13. The clause *"No new gate is written in shell"*
   was added to `records/author-calls.md:546` at `b1567cb`, 23:56 the same night,
   and E208's SPEC closes the shell list over `keccak-p.sh` (`:453-459`). By that
   ruling, checks 2 to 8 are judged natively on E208's floor, and growing a
   shell script the ruling closed is the thing it stops. Bringing the SPEC up to
   date is a revisit of E205's SPEC. It is no new element.
2. **The native judge's form.** No SPEC fixes it yet. §4 gives it as the shape
   that revisit inherits.
3. **Two drifts in the arc**, reported for the orchestrator and not written
   here. (a) `docs/arcs/crypto-primitives-arc.md:1089-1090` and `:1122-1123` say
   a limit row is owed at `records/lenses/limits.md`, but LIM-24 exists there at
   `:327`. (b) The cell's title and requirement 3's `:109` still say *"smallest
   member of each family"*, which `:134` lapses in prose only. (c) `K56` and
   `K57` (`:1221`, `:1222`) take their requirement 3 form from `K16`, which now
   points to E205's gate. (d) Rung 0's cell (`:191`) still quotes χ's weight
   tables, which no check reads (§2).

**Verdict:** `closed`. E205 owns checks 2 to 8 and their mutants: SPEC'd and
audited, with step 1 built and gating check 4's offsets and check 5's constants
at phase 38. `K15`, `K24` and `K38` own the seams beside it. The row mints
nothing. The gate's language is owed to a revisit of E205's SPEC against
`records/author-calls.md:546` and `:698`, deferred in §5.

## 4. The shapes

closed by §3. The two forms the row could have taken were weighed first, and
they are kept below because they fix the form the deferred revisit inherits.

### Shape A: checks 2 to 8 stay E205's gate rows, and the row closes
- **Form:** E205's gate runs checks 1 to 8 and 10(a)(b), as its audited SPEC
  says (`:221-237`). On E208's floor the gate is split in two. The build half
  stays in `tools/test/keccak-p.sh`, which per `docs/arcs/parts/enforcement-N10.md:224-228`
  builds the fixture ELF and each mutant fixture with `$CC` over a scratch
  `lib/`. The judgment half is a native judge: raw `.chiral` holding the logic
  and the entry def, with its crossings imported from a `.port`, and no `.prog`
  (`records/author-calls.md:698`). It imports `evidence/gate-judge`, takes the
  artifact paths on stdin (`gj-stdin-lines`), runs each ELF (`gj-run`), checks
  each row (`gj-row`) and prints the tally (`gj-tally`). Expected values are
  labelled. Values read from `KECCAKIV1600` carry `pv-fixed` with the pin's path
  and digest. Values computed from a published formula carry `pv-meaning` citing
  the KECCAKREF line: χ's row formula (`:200`), π's matrix (`:189`), θ's
  column-parity sum (`:167-175`), and ι's LFSR (`:205`, `:210`). The judge's
  import closure excludes `crypto/keccak-p` (`docs/arcs/parts/enforcement-N10.md:222`).
  It computes each law's expected side along its own path from the formula, and
  it reads the module only through the fixture's printed output.
- **Costs:** one revisit of E205's SPEC. E205's steps 2 to 5 also wait on E208
  being built. Nothing new is minted.
- **Forbids:** a second gate over the same module, and check 1's mutants split
  across two phases. Check 1's *Mutant* line includes *"every mutant of checks 2
  to 6"* (`docs/arcs/crypto-primitives-arc.md:1022`), so one gate has to see both
  rows. That is the intended effect.

### Shape B: a separate law-gate element over E205's module
- **Form:** mint a new element. It holds checks 2 to 8 as its own native phase,
  E205's gate keeps checks 1 and 10, and check 7's inverses go wherever `:674`
  places them.
- **Costs:** an amendment to E205's audited SPEC at `:28-29` and `:221-237` to
  remove five checks. Two phases over one module, with each step's def landing
  in one element and its law rows in another, which the SPEC's rule of one
  commit per step and its rows (`:133`) refuses. Check 1's cross-check mutants
  would need both gates. An element number for work that is already planned.
- **Forbids:** nothing the tree wants forbidden. Its one gain is a law tier
  readable apart from the vector tier, and the check table's column for each
  check's instrument (`docs/translations/keccak-p.md:298-308`) already gives
  that.

The tree settles it for A. E205's SPEC was audited with checks 2 to 8 as its
own (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:6`, `:224`), and
B only moves those checks from one owner to another.

## 5. The call

- **Chosen:** closed by §3, Shape A. Checks 2 to 8 are E205's, with the form
  above handed to the revisit of E205's SPEC.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does checks 2 to 8 need an element of its own? | RESOLVED: no | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237` places all seven in E205's gate with their mutants, and the SPEC is audited (`:6`) |
| 2 | Where check 7's five inverses live | DEFERRED(E205), step 5, which waits on `records/author-calls.md:674` | `:674` is `unreviewed`, with options (a), (b) and (c). This design takes no option and does not say where check 7 runs under any of them. Under each option the work lands in E205's gate or in a row that `:674` itself would create, so none leaves an element for this row to mint |
| 3 | Shell or native judgment for checks 2 to 8 | RESOLVED: native | `records/author-calls.md:546`, *"No new gate is written in shell"*, and a gate needed before E208 lands waits for E208 |
| 4 | Where the native rows are written, and in what file kind | DEFERRED(E205), a revisit of its SPEC against `records/author-calls.md:546` and `:698` | the SPEC's step 2 to 5 rows are planned for `tools/test/keccak-p.sh` (`:28`, `:251-255`), which predates the clause at `b1567cb`. The file kind is `.chiral` plus `.port`, by `:698`. The existing step 1 rows, G1 to G3, port under `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`) |
| 5 | Whether a law's expected value may be computed by calling the module | RESOLVED: no | `docs/arcs/parts/enforcement-N10.md:222`: a judge's import closure holds no module that defines what it judges. Each law's expected side is computed from the cited formula under `pv-meaning` |
| 6 | Whether the gate shows bijectivity over every state | RESOLVED: no; LIM-24 | `docs/arcs/crypto-primitives-arc.md:1080-1090`, `records/lenses/limits.md:327`; ruled at `records/author-calls.md:661`, the session's second reading open to veto |
| 7 | The field laws of Poly1305, ChaCha20 and GF(256) | RESOLVED: not this row's | the arc gives each to its own row: `crypto-primitives/K56`, `K57` and `K59` carry their laws in their cells (`docs/arcs/crypto-primitives-arc.md:1221`, `:1222`, `:1224`). Those rows are unminted, so this states scope and is no deferral |

**What checks 2 to 8 wait on, in E205's order.** E208 built: the floor and
`judge_build`, with E208's SPEC amended from `.prog` judges (`:83-85`, `:132-139`)
to `:698`'s form. The `Bits n` family (`records/author-calls.md:626`) for checks
2, 3 and 5's lane half. `records/author-calls.md:668`'s rotate for checks 4 and 6.
E205 step 4's round for check 8. `records/author-calls.md:674` for check 7.

No question here needs the author. `:674` is already registered and is
deferred, not answered.

## 6. The mint packet

- **Elements:** none. §3 closes the row: checks 2 to 8 are E205's
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`).
- **Band:** none drawn.
- **Catalog row:** none.
- **Ledger row:** none.
- **Roster:** the row's `state` moves `designed` to `closed`, and its element
  cell names `E205`. That is an edit to the arc, which this run does not write.
- **Owed, named for the orchestrator and written nowhere by this run:**
  - a `revisit` of `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md`
    against `records/author-calls.md:546` and `:698`, so that steps 2 to 5 land
    their rows as a native judge on E208's floor in Shape A's form, and so that
    `:43` and `:298` stop naming `K16` as the owner of the law gate;
  - in the arc, the two drifts of §3 item 3: the owed-limit lines at `:1089-1090`
    and `:1122-1123` against LIM-24, the stale *"smallest member"* wording at
    `:109` and `:217`, `K56` and `K57`'s pointer to the form `K16` fixes, and
    rung 0's weight-table numbers that no check reads;
  - next in the arc's order (`docs/arcs/crypto-primitives-arc.md:1144`): the
    designs of `K24`, `K15` and `K38`.
- **Size:** 0 files and 0 lines in `lib/`, `prog/` and `tools/`. The revisit
  above touches one SPEC.
- **Related:** [[arcs/crypto-primitives-arc]], [[translations/keccak-p]],
  [[arcs/parts/crypto-primitives-K2]], [[arcs/parts/enforcement-N10]],
  [[records/author-calls]], [[records/lenses/limits]], [[banks/verification]].

Every `E#` named here is already minted: E205 and E208.
