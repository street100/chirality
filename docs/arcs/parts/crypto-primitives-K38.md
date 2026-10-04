---
row: crypto-primitives/K38
arc: crypto-primitives
title: the mutant set of §The gate at Keccak-f[1600], the *Mutant* line of each of the ten checks at `w = 64`
kind: tool
origin: new
req: 3
status: audited
updated: 2026-10-04
---

# crypto-primitives/K38: the mutant set of the gate at Keccak-f[1600]

The roster cell is at `docs/arcs/crypto-primitives-arc.md:239`. Its title reads
*"for each check at each rung, the mutant it must convict ... A mutant no check at
its rung convicts is a finding against the rung"*, and one ⚑ governs this design:
⚑ **2026-10-03, against `records/author-calls.md:661`.** *"The mutant set is the
last column of §The gate at Keccak-f[1600], one or more per check, all at
`w = 64`. Rung 2 is withdrawn, and its two mutants are convicted there by θ's and
ρ's unit-state checks."* The gate section says the same at `:1104`: *"`K38`'s
mutant set is the *Mutant* line of each check."*

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** each of the ten checks of §The gate at Keccak-f[1600] names the
  mutants it must convict. Each mutant is built from the module that ships, at
  `w = 64`, run through its check, and turns that check red. A mutant that no
  check turns red is a finding against the gate (`docs/arcs/crypto-primitives-arc.md:1003-1004`).
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:107`), *"Correctness is checked by laws and
  by a differential, beside the vectors."* Its ladder gives each rung three parts,
  the third *"for each check, the mutant that check must convict"*, and its
  observable reads *"each named mutant, built and run, turns its check red. A
  mutant that no check at its rung convicts is recorded as a finding against
  that rung."* Under `:661` the rungs are the ten checks (`:134`, the table at
  `:1094-1101`).
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04 at `a873aef`. Each line below was opened at the cited place.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`). This row is shard 7,
  expectation provenance and the run-the-mutant rule (`docs/banks/verification.md:260-264`):
  *"every gate row names a mutant *and runs it*."* The rule's home is
  `docs/definitions/testing-floors.md:287-290`: *"A gate row must **name a mutant
  that falsifies it, and the mutant must be RUN**"*. No bank names Keccak or a
  crypto mutant. The enforcement lane's derived-mutant shards are listed below
  because they are the generic machinery that could own this row.

**The set itself.** Ten *Mutant* lines, read at the cited lines. 23 mutants are
named, not counting check 1's *"every mutant of checks 2 to 6"*:

| check | *Mutant* line | named | runs in | built and run today |
|---|---|---|---|---|
| 1, per-step dumps | `docs/arcs/crypto-primitives-arc.md:1022` | 2, plus every mutant of 2 to 6 | E205's gate, step 4 | no |
| 2, χ over a row | `:1028` | 2 | E205, step 2 | no |
| 3, π over 25 positions | `:1034` | 2 | E205, step 2 | no |
| 4, ρ's offsets | `:1040` | 3 | E205, steps 1 and 3 | 2 of 3: M1 *"one offset changed"*, M2 *"two offsets equal"* (`tools/test/keccak-p.sh:211-214`) |
| 5, ι's constants | `:1046` | 3 | E205, steps 1 and 2 | 1 of 3: M3 *"the LFSR read at t + 1"* (`tools/test/keccak-p.sh:215-216`) |
| 6, θ | `:1052` | 3 | E205, step 3 | no |
| 7, inverse round trip | `:1058` | 2 | E205, step 5, waits on `records/author-calls.md:674` | no |
| 8, symmetry without ι | `:1064` | 2 | E205, step 4 | no |
| 9, each representation | `:1070` | 2 | `crypto-primitives/K15` (`:216`), `K14`, `K51` | no |
| 10, the 12-round member | `:1076` | 2 | E205, step 4, parts (a) and (b) | no |

Check 9's two named mutants are both on representations, not on the
bit-indexed half: the interleaved form is `K14`'s and the byte-wide form `K51`'s
(`:1103`; E205 SPEC `:291-292`), and `K15`'s design runs them only once its slot
holds an admitted form (`docs/arcs/parts/crypto-primitives-K15.md:197-201`, Q8
at `:271`). The bit-indexed half has no named mutant in the arc; `K15`'s design
names its own (`:140-145`).

The ladder's other mutant columns (`docs/arcs/crypto-primitives-arc.md:191-196`)
are accounted for by the rung table at `:1094-1101`. Rung 0's pass to checks 2
to 6 (drift (a) below), rung 1's to checks 1 to 7, rung 2's two to checks 4 and 6
(the cell's ⚑), and rung 3's to check 1. Rung 4's two, a pruning bound that cuts
the minimum and Hamming weight counted in place of restriction weight (`:195`),
are the trail-search tool's and are held with `crypto-primitives/K37` (`:238`,
`open`; `:1099`). Rung 5's rerun at one plane (`:196`) lapsed with that rung's
rescope to `K39`'s two published arrangements (`:1100`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the ten checks with their *Mutant* lines, and the sentence that a mutant no check convicts is a finding against the gate | `docs/arcs/crypto-primitives-arc.md:1016-1078`, `:1003-1004`; the set named at `:1104` | DESIGNED | E205's SPEC §4 |
| **E205's audited SPEC, whose §4 table lists, per check, *"mutants run, each from the arc"*, for checks 1 to 8 and 10, each at the step it lands at** | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237` (`status: audited`, `:6`) | SPEC, audited | steps 1 to 5 |
| the SPEC's mutant rule: each row of the table run by `sed` in a scratch `lib/` copy, or a scratch fixture for an inverse mutant; a `sed` that changes nothing refuses; done when *"every listed mutant red"* | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:246-256` | SPEC, audited | phase 38 |
| check 9 is not E205's: *"the bit-indexed form is `crypto-primitives/K15`'s ... This module is the plain form those compare against"* | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:236`, `:291-292` | SPEC | `K15`, in design now |
| **the convicting mechanism, built:** each mutant carries a pinned verdict vector over the gate's rows; the run must match it or the phase fails. A needle that matches other than once, a mutation that leaves the file unchanged, and a mutant that does not build are each `bad`, never a pass | `tools/test/keccak-p.sh:195-208`; `verdicts` at `:146`; exit 1 on any `bad` at `:219-220` | the module's generators SEEDED (`docs/definitions/status-ledger.md:227`, under the SEEDED heading at `:218`); the gate runs in the suite | `tools/test/run-tests.sh:395`, phase 38 |
| why the gate does not use `tools/test/mutant.sh`: the module sits outside the compiler's closure, so a compiler-rebuild mutant scores inert | `tools/test/keccak-p.sh:30-32`; `tools/test/mutant.sh:1-80` | IMPLEMENTED, for compiler rules | phases 3, 4, 6 |
| `K16` closed into E205: checks 2 to 8 and their mutants are E205's gate rows; it left the set as a set to this row | `docs/arcs/parts/crypto-primitives-K16.md:79`, `:87-89`, `:153-157` (`status: audited`, `:8`) | audited | — |
| the judge floor every new gate runs on, with its *port protocol*: *"same-input verdict differential over base and mutants"* | ledger `docs/elements/ledger.md:479`; `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:364` (`status: draft`, `:6`) | SPEC, draft; another agent builds it | nothing yet |
| **E211, the mutant derivation:** *"per refusal profile on every run, candidate mutants generated from the source ... its dynamically subsuming set as the required set"* | `docs/elements/ledger.md:482`; catalog `docs/elements/catalog.md:660`; design `docs/arcs/parts/enforcement-N49.md:19-25` | design | nothing |
| E211's reach: a refusal profile exists for an element with a closed refusal sum, and the first is the kernel. *"A pass that refuses nothing has G1 empty ... its gates come from `N49` and requirement 7's value checks"*, yet `N49` lists *"a mutation profile for an element with no refusal sum ... on the full-compiler route with a value oracle"* as **needed and unrostered**, and *"this row mutates nothing there"* | `docs/arcs/parts/enforcement-N48.md:199-202`, `:247`; `docs/arcs/parts/enforcement-N49.md:409` | needed, unrostered | — |
| **E213, the mutant witness:** reddens on *"a row in no run mutant's red set"*, a required mutant unrun, a live derived mutant unowned; a row with no run mutant reads *"gated, unproven"* | `docs/elements/ledger.md:484`; catalog `docs/elements/catalog.md:662`; design `docs/arcs/parts/enforcement-N11.md:155-171` | design | nothing |
| E210, the gate derivation, per refusal profile | `docs/elements/ledger.md:481`; `docs/arcs/parts/enforcement-N48.md:17-22` | design | nothing |
| the enforcement rule a crypto gate is read under: *"a gate reads as enforced only when its derived mutants ran and were killed"* | `docs/arcs/enforcement-arc.md:376`, `:390` | requirement | — |
| `K56`, `K57`, `K59` name their own mutants in their own cells: Poly1305 *"a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted"*; ChaCha20 *"one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20"*; Shamir *"a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares"* | `docs/arcs/crypto-primitives-arc.md:1221`, `:1222`, `:1224`; `K56` and `K57` take requirement 3 *"in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]"* | open | — |
| the built pair's gate, two hand mutants, the same scratch-`lib/` shape | `tools/test/crypto.sh:56`, `:302-304`, `:387`; phase 31 at `tools/test/run-tests.sh:367` | gated | the suite |
| the rulings the gate is written under: no new shell gate (`:546`); a native judge is raw `.chiral` plus `.port` (`:698`) | `records/author-calls.md:546`, `:698` | ruled | E208 |

**What the three questions from the brief measure to.**

1. *Named per check, derived, or both?* Named. The set is a list of hand-named
   mutants per check, and the one place it lives in build form is E205's §4 table
   (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:226-237`), which
   copies the arc's *Mutant* lines check for check. E211 derives nothing here:
   its unit is a refusal profile over a closed refusal sum, the permutation
   refuses nothing, and the no-refusal-sum profile it would need is unrostered
   (`docs/arcs/parts/enforcement-N49.md:409`). The module also sits outside the
   compiler's closure (`tools/test/keccak-p.sh:30-32`), so E211's full-compiler
   route would score it inert as `mutant.sh` does.
2. *What convicts "a mutant no check convicts is a finding"?* E205's gate, and
   today only in part. A mutant whose vector does not match its pin is `bad`
   and the phase exits 1 (`tools/test/keccak-p.sh:206-207`, `:220`). Nothing
   refuses a pin with no `FAIL` in it: `mutant()` (`:195-208`) compares the
   observed vector with the pinned one and never reads whether the pin reddens
   a row, so a survivor pinned `G1:ok G2:ok G3:ok` prints `ok` and the phase
   stays green. The rule's owner is E205, whose *Done when* requires *"every
   listed mutant red"* (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:254-255`);
   the mechanical guard, a mutant whose pin holds no `FAIL` is `bad`, is owed
   to E205's gate and is named in §6. The converse, a check row no mutant turns
   red, is E213's (`docs/arcs/parts/enforcement-N11.md:163-164`). With the guard,
   the finding is a red phase, which the problem lens records
   (`records/lenses/README.md:17`); no instrument writes a `records/` row of its
   own.
3. *Per object or generic?* Per object. Each object's cell names its own mutants
   (`:1221`, `:1222`, `:1224`), and they run in that object's own gate. The
   generic discipline exists twice over and is not this arc's: the run-the-mutant
   rule (`docs/definitions/testing-floors.md:287-290`) and E213's witness. *"The
   form `K38` fixes"* reads as: a *Mutant* line per check, each mutant run in the
   object's own gate and pinned to the rows it turns red.

**Drift, reported for the orchestrator and written nowhere by this run.**

- (a) Rung 0's cell (`docs/arcs/crypto-primitives-arc.md:191`) still names *"χ
  over a 4-bit row, which the bijectivity check convicts"* and a ρ mutant convicted
  *"at every width where the change survives reduction mod `w`"*. Check 2's
  *Mutant* line (`:1028`) carries neither. A 4-bit row does not exist in a module
  of 5-lane rows. Under `:1104` the *Mutant* lines govern, so these lapse, and no
  ⚑ says so for the mutant column.
- (b) `:1003-1004` attributes the survivor finding to `K38`; once this row closes,
  the finding is E205's gate, under the no-`FAIL`-pin guard owed in §6 (and the
  check 9 gate's for check 9).
- (c) `K56` and `K57` (`:1221`, `:1222`) cite *"the form ... `K38` fix[es]"*; the
  form is now E205's §4 table and harness.
- (d) E205's SPEC still runs its mutants by `sed` in shell (`:251-253`), against
  `records/author-calls.md:546`. `K16`'s design already names that revisit
  (`docs/arcs/parts/crypto-primitives-K16.md:240-243`); it covers the mutants too.

**Prior art.** FD-73 (`records/findings.md:2818`) pins the published mutation
methods: generated operator sets, compiler-equivalence filtering, dynamic
subsumption, and the adequacy score. Crypto's published test practice is vectors
(FD-54, `records/findings.md:1439-1460`). A grep of `records/findings.md` for
*mutation* beside *crypt*, *keccak* or *cipher* matched no row. Whether published
crypto libraries run mutation testing on their kernels, and with which operator
set, is unpinned and owed research. It does not bear on the close: requirement 3
asks for named mutants, and those exist.

## 3. The delta

Subtract §2 from §1 and no element is left. The set is defined, check by check,
at `docs/arcs/crypto-primitives-arc.md:1016-1078`. Every mutant of checks 1 to 8
and 10 is already a planned row of E205's audited gate
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:226-237`), three of them
built and killed at phase 38. Check 9's two are `K14`'s and `K51`'s, run
through the slot `K15` designs. The survivor rule is E205's by its *Done when*
(`:254-255`); its mechanical half, refusing a pin that reddens no row, is a
guard in E205's own gate and not an element. A K38 element would hold a list
E205's SPEC already holds and run mutants E205's gate already runs.

What the row's work leaves, none of it an element:

1. **The set's completeness under a derived reading.** Enforcement requirement 6
   says a gate reads ENFORCED only once its derived mutants have run
   (`docs/arcs/enforcement-arc.md:390`). For a module with no refusal sum and
   outside the compiler's closure, that needs a mutation profile `N49` names as
   needed and unrostered (`docs/arcs/parts/enforcement-N49.md:409`). The gap is
   the enforcement lane's, and its suggested home is there. Until the profile
   exists, E205's gate tops out at its named mutants.
2. **The gate's language.** The revisit of E205's SPEC against `:546` and `:698`,
   already owed by `K16`, carries the mutants with the rows.
3. **The drifts (a) to (d) of §2.**

**Verdict:** `closed`, into E205 (checks 1 to 8 and 10), with check 9's two
mutants to `crypto-primitives/K14` and `K51` through `K15`'s slot. The run-the-mutant rule and E213 are the generic discipline; `K56`,
`K57` and `K59` keep their own mutant lists. The row mints nothing.

## 4. The shapes

closed by §3. Three forms were weighed, and they are kept because they fix what
the close commits to.

### Shape A: the set stays each check's *Mutant* line, run in the owning gate
- **Form:** E205's gate runs checks 1 to 8 and 10 with each mutant pinned to its
  verdict vector, as at `tools/test/keccak-p.sh:211-216`; on E208's floor the
  build half makes each mutant's artifact and the native judge compares base and
  mutant vectors under the port protocol (E208 SPEC `:364`). Check 9's two run
  in `K15`'s slot once `K14` and `K51` admit their forms. `K56`, `K57` and `K59` do the same in their own gates.
- **Costs:** nothing new. The revisit `K16` named.
- **Forbids:** a mutant listed apart from the gate that runs it, which is what lets
  the two drift.

### Shape B: a mutant-set element over the crypto gates
- **Form:** mint a tool that holds the crypto mutants as declared data, one table
  for every object, and checks each against its gate's output.
- **Costs:** a second home for E205's §4 table and the arc's *Mutant* lines, plus
  an amendment to E205's audited SPEC. It also duplicates E213, whose fold
  already reads every gate's per-mutant vectors.
- **Forbids:** nothing the tree wants forbidden.

### Shape C: the crypto set derived, E211-style
- **Form:** generated operator mutants over `lib/crypto/keccak-p.chiral`, killed
  against E205's fixtures, the survivors as residue.
- **Costs:** a mutation profile for a non-refusal element outside the compiler's
  closure, which `N49:409` names as owed to enforcement.
- **Forbids:** nothing. It **adds to** the named set and does not replace it,
  since requirement 3 names its mutants by check. It is enforcement's, not this
  row's.

The tree settles it for A: E205's SPEC is audited with the set as its own
(`:6`, `:226-237`), and `K16` closed on the same ground.

## 5. The call

- **Chosen:** closed by §3, Shape A.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the mutant set need an element of its own? | RESOLVED: no | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:226-237` lists every mutant of checks 1 to 8 and 10 as audited gate rows, and `:236` gives check 9 to `K15` |
| 2 | What convicts a mutant no check turns red? | DEFERRED(E205): its *Done when* `:254-255` requires every listed mutant red; the gate's guard refusing a pin with no `FAIL` is owed (§6), since `tools/test/keccak-p.sh:195-208` checks only that a vector matches its pin | The converse, a row no mutant reddens, is E213's (`docs/elements/ledger.md:484`) |
| 3 | Is the set named, derived, or both? | RESOLVED: named, by requirement 3 (`docs/arcs/crypto-primitives-arc.md:107` ff.). A derived set adds to it under enforcement requirement 6 (`docs/arcs/enforcement-arc.md:390`) | the derivation for a non-refusal element is unrostered at `docs/arcs/parts/enforcement-N49.md:409`, enforcement's to open |
| 4 | Is `K38` per object or a generic discipline? | RESOLVED: per object | `K56`, `K57`, `K59` carry their own mutants (`:1221`, `:1222`, `:1224`); the generic rule is `docs/definitions/testing-floors.md:287-290` and E213 |
| 5 | Shell or native for the mutant runs | DEFERRED(E205), the SPEC revisit against `records/author-calls.md:546` and `:698` that `K16` Q4 names (`docs/arcs/parts/crypto-primitives-K16.md:216`) | the rulings fix native judgment with the build half in shell (`docs/arcs/parts/enforcement-N10.md:214-226`); where E205's rows land is that revisit's, as in `K16` |
| 6 | Where check 9's mutants run | DEFERRED(`crypto-primitives/K14`, `K51`), through `crypto-primitives/K15`'s slot | `docs/arcs/crypto-primitives-arc.md:1103`; `docs/arcs/parts/crypto-primitives-K15.md:197-201`, Q8 `:271`; `K15`'s design is in flight |
| 7 | Check 7's inverse mutants | DEFERRED(E205), step 5, which waits on `records/author-calls.md:674` | that call is open and is not answered here |

No question here needs the author.

## 6. The mint packet

- **Elements:** none. §3 closes the row into E205, with check 9 to
  `crypto-primitives/K14` and `K51` through `K15`'s slot.
- **Band:** none drawn.
- **Catalog row:** none.
- **Ledger row:** none.
- **Roster:** the row's `state` moves `designed` to `closed`, and its element
  cell names `E205` (check 9's mutants to `K14` and `K51`). That is an edit to the
  arc, which this run does not write.
- **Owed, named for the orchestrator and written nowhere by this run:**
  - in the arc, drifts (a) to (c) of §2: rung 0's lapsed mutant column at `:191`,
    the `K38` pointer at `:1003-1004`, and `K56` and `K57`'s *"form `K38`
    fix[es]"* at `:1221-1222`;
  - in the enforcement lane, a roster row for `N49:409`'s mutation profile for a
    non-refusal element, which a crypto gate needs before it can read ENFORCED
    under `docs/arcs/enforcement-arc.md:390`;
  - the E205 SPEC revisit `K16` already named, which carries the mutants with the
    rows (drift (d)), and adds to its *Mutant* rule (`:251-253`) a guard that a
    mutant whose pinned vector reddens no row is `bad`, so a survivor cannot be
    pinned green. `tools/test/keccak-p.sh:195-208` lacks it today; M1 to M3 each
    pin a `FAIL`, so nothing passes on it now;
  - prior-art research: whether published crypto libraries mutation-test their
    kernels, and with which operators.
- **Size:** 0 files and 0 lines in `lib/`, `prog/` and `tools/`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K16]],
  [[arcs/parts/enforcement-N11]], [[arcs/parts/enforcement-N49]],
  [[arcs/parts/enforcement-N48]], [[banks/verification]], [[testing-floors]].

Every `E#` named here is already minted: E205, E208, E210, E211 and E213.
