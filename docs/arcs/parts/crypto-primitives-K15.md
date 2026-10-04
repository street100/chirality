---
row: crypto-primitives/K15
arc: crypto-primitives
title: the differential gate at Keccak-f[1600], check 9 of §The gate at Keccak-f[1600]
kind: tool
origin: new
req: 3
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K15: the differential gate at Keccak-f[1600]

The roster cell is at `docs/arcs/crypto-primitives-arc.md:216`. Its title reads
*"the differential gate: two representations of one object agree, which is the
floor `docs/definitions/testing-floors.md` records as cut"*. Two ⚑ lines narrow
it, and the last one governs this design: ⚑ **2026-10-03, against
`records/author-calls.md:661`.** Rungs 1 and 2 are withdrawn and rung 4 is held,
so the agreement runs at `b = 1600` alone. It compares the lane-sliced form with
the bit-indexed form, and each admitted representation with the plain form,
which is check 9 of §The gate at Keccak-f[1600] (`:1066-1070`). Small widths
and exhaustive whole-state passes are ruled out.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a second form of Keccak-p[1600, nr] exists in the tree. It is
  written bit by bit from the published definition and shares no step code with
  the module that ships. It is first checked against the published per-step
  dumps on its own. Then a native gate runs it beside the lane-sliced module on
  the inputs of checks 1 and 7, at 24 rounds and at 12, compares the two states
  after every step of every round, and names the first step and round where they
  disagree. The same gate has a slot where each representation `K14` admits is
  compared against the plain form on those inputs. Each mutant the gate names is
  built, and each one turns the gate red.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:107-109`), *"Correctness is checked by laws
  and by a differential, beside the vectors. Observable: a differential gate
  names two representations of one object and runs in the suite"*.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04 at `bdd0441`. Each line below was opened at the cited
place. `bdd0441` is one commit past the scaffold `a873aef` and touches
`docs/arcs/parts/crypto-primitives-K38.md` and three pins, none of them read here.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`). Two shards bear on
  this row. Shard 5, the Python oracle, was the tree's one differential second
  opinion, and it is CUT (`docs/banks/verification.md:206-212`;
  `docs/definitions/testing-floors.md:71`;
  `docs/decisions/decision-scope.md:115`). Shard 7, expectation provenance
  (`lib/evidence/test-floor.chiral:51-61`), gives each gate's expected side a
  rank: `pv-fixed` for a committed artifact and its digest, `pv-meaning` for a
  value that follows from a published law. The bank sets two cautions that this
  design has to answer. A differential covers only what lies below its branch
  point (`docs/definitions/testing-floors.md:108-113`). Two providers that are
  wrong the same way still agree, so a common-mode expectation is not an
  expectation (`docs/banks/verification.md:588-593`, E161 G0). No bank names
  Keccak.

| what exists | where | rung | reached by |
|---|---|---|---|
| check 9: *Run*, *Against*, *Proves* and *Mutant* | `docs/arcs/crypto-primitives-arc.md:1066-1070` | DESIGNED | `:1103`, *"Check 9 is `K15`'s agreement and `K14`'s admission at `b = 1600`"* |
| check 9's *Against* names *"The plain form is checks 1 to 6"*. Its two mutants are both on representations: one lane's two interleaved words swapped, and the byte-wide rotation whose bit part shifts the wrong way. **No mutant is named for the bit-indexed half** | `:1067`, `:1070` | DESIGNED | §3 |
| E205's audited SPEC runs checks 1 to 8 and 10(a)(b) and refuses check 9: *"the bit-indexed form is `crypto-primitives/K15`'s … every other form is `K14`'s or `K51`'s. This module is the plain form those compare against"* | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:236`; non-goal at `:42`; the unbuilt list at `:291-292`; `status: audited` at `:6` | SPEC, audited | none built past step 1 |
| the plain form's only built part: `rho-off` and `rc-bit`, 52 non-blank lines. `rc-step` multiplies by `x` modulo the polynomial `369` | `lib/crypto/keccak-p.chiral:25-35`, `:42-61` | SEEDED (`docs/definitions/status-ledger.md:218`) | phase 38, `tools/test/keccak-p.sh` (221 lines), rows G1 to G3 |
| the plain form's steps 2 to 5 wait on the `Bits n` family and on the rotate's owner | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:18-22`; `records/author-calls.md:626`, `:668` (`unreviewed`) | — | — |
| E205's fixed sample states, which are check 7's inputs: `sha256sum` over a counter, written into the fixture | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135-136` | SPEC | E205 step 5 |
| **a bit-indexed form of Keccak-p, in any language** | none. `grep -rli keccak lib prog tools` returns `lib/crypto/keccak-p.chiral`, `tools/test/keccak-p.sh` and `tools/test/run-tests.sh` alone, and `grep -rli 'bit-indexed'` over the same three trees returns nothing | — | — |
| **a differential harness that compares two forms of one object** | none live. `lib/evidence/ddc.chiral` compares bytes (`bytes=?`, `:54`) over compiler legs, and its verdict functions have no caller (`docs/banks/verification.md:28-30`). `lib/evidence/interp.chiral` (109 lines) and `lib/lowering/tal/eval.chiral` are the reference interpreters that `enforcement/N13` and `N23` would run against compiled code (`docs/arcs/enforcement-arc.md:567`, `:577`). Their object is the compiler, and neither has an importer for any such purpose | — | — |
| the precedent for where a reference form lives: *"E15: the golden reference interpreter"* sits in `lib/evidence/` | `lib/evidence/interp.chiral:1`; `MAP.md:129`, *"evidence/ cross-checked truth"* | built | — |
| the published bit-indexed definition, pinned: the state bit `A[x, y, z] = S[w(5y + x) + z]`, θ, ρ, π, χ as Algorithms 1 to 4 over triples `(x, y, z)`, `rc` as Algorithm 5's shift register, ι as Algorithm 6, the rounds of Algorithm 7 running `12 + 2l − nr` to `12 + 2l − 1`, and the bit order inside a byte in Algorithm 10 | FIPS202:17, `:21-26`, `:35` (pin IDs, the arc's `PIN:LINE` form); the same indexing at `KECCAKREF:160` | pinned | `docs/translations/keccak-p.md:97` cites FIPS202 for π |
| the published dumps the reference is calibrated on: 240 `After` lines, each state given as five lines of five 64-bit lanes in hex and never as bytes. Bytes appear only at each example's input and output, beside the lanes at input (`:58-67`, `:864`) and alone at output (`:859`, `:1665`) | KECCAKIV1600:56, `:70-75`, `:862`; `grep -c '^After'` returns 240 | pinned | phase 38 reads the constants alone |
| the judge floor E208: a child's stdout observed as `(ob-stdout (b Bytes))` and compared by `bytes=?`; `gj-run`, `gj-row`, `gj-tally`; a port protocol in which two tools run on the same inputs and their verdict vectors must agree | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:40-56`, `:364-372`; **`status: draft`** (`:6`) | SPEC, draft | nothing: `lib/evidence/gate-judge.chiral` and `tools/test/judge.sh` are absent (`ls`) |
| the floor's shape: the build half (fixtures and mutant builds) stays shell, the judgment is native, and *"its import closure holds no module that defines what it judges"* | `docs/arcs/parts/enforcement-N10.md:214-226`; Q5 at `:276` | DESIGNED | E208 |
| a reference computation is *"written in chirality along a path that never calls what it checks"*, held by Q5's closure condition and proven by the gate's run mutants | `docs/arcs/parts/enforcement-N10.md:278` (Q7) | DESIGNED | E208 |
| the rulings: no new gate in shell (`:546`); a native judge is raw `.chiral` plus `.port` (`:698`); gates are claimed against error only | `records/author-calls.md:546`, `:698`; `docs/arcs/parts/enforcement-N10.md:276` | ruled | — |
| the open call on how a native judge checks a pin's hash | `records/author-calls.md:700`, `unreviewed`, opened by `K24` | open | every native crypto judge that reads a pin |
| formulation distinctness is *"declared. No mechanical test exists"*, *"assertable only"* | `docs/decisions/decision-formulation-distinctness.md:73` | decided | — |
| rows that take their agreement from this row: `K14`'s admission (`:215`), `K51`'s byte-wide form (`:936`), `K47`'s two ends' derivations, `K48`'s round trip, and `K56`/`K57`'s *"form written from RFC 8439 … in the form `K15` … fix"* | `docs/arcs/crypto-primitives-arc.md:215`, `:703-704`, `:936`, `:1221-1222` | open | — |
| the neighbour designs that left check 9 here: `K16` closed into E205 with check 9 named as this row's; `K38` closed with *"Check 9's two belong to the gate `K15` designs"* | `docs/arcs/parts/crypto-primitives-K16.md:83-84`; `docs/arcs/parts/crypto-primitives-K38.md:146`, `:164` | audited / draft | — |
| `K2`'s design paired `K15` with a fused round compared against the five defs (Shape B). E205 took Shape A, so that pairing lapsed, and check 9 now names the lane-sliced form against the bit-indexed one | `docs/arcs/parts/crypto-primitives-K2.md:284-289`, `:343-350` | lapsed | — |

**Drift against the orchestrator's facts.** The listed facts all hold at their
lines, with two exceptions. (1) E208's SPEC is `status: draft`, not audited
(`:6`). It still reads a judge as a `.prog` (`:77-81`), which `:698` overrode
and which `K16` already reported (`docs/arcs/parts/crypto-primitives-K16.md:221-223`).
(2) `docs/definitions/testing-floors.md` records the *Python oracle* as cut
(`:71`). It does not record differential testing as a whole as cut. Its Rules 1
and 2 (`:108-124`) still govern any differential, and this row's cell reads more
into `:71` than the line says.

**Prior art.** FD-49 §6 (`records/findings.md:1068-1076`) surveys five
families that pair a fast form with a specification, and four of them verify
the fast form rather than derive it. Jasmin's Keccak *"starts from a reference
implementation, which is proved correct"* (`SHA3JASMIN:3488`, quoted at
`:1073`). HACL\*/EverCrypt prove refinements equivalent to a trusted spec
(`:1074`). `K2`'s design read this as *"what this tree can actually supply is a
differential over test vectors and not an equality"*
(`docs/arcs/parts/crypto-primitives-K2.md:292-294`). XKCP ships self-tests beside
its implementations (`XKCPREAD:94`), and those are pinned only as the README
line. Whether they compare implementations with each other or only with known
answers is unpinned. A grep of `records/findings.md` for *cryptofuzz*,
*wycheproof* and *differential fuzz* returns 0. Differential fuzzing across
crypto libraries is a published practice (Cryptofuzz is one, from memory and
unpinned), and it is owed research. It does not bear on the shape chosen below,
which is fixed inputs and not fuzzing, because the arc rules the inputs to those
of checks 1 and 7 (`:1066`).

## 3. The delta

Subtract §2 from §1 and a real delta remains, of three parts. E205 explicitly
refuses check 9 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:236`),
so unlike `K16` and `K38` this row cannot close into E205.

1. **The second form.** No bit-indexed Keccak-p exists anywhere in the tree. It
   is new code: FIPS202's Algorithms 1 to 7 over the string `S`, with ρ's walk,
   π's index map and `rc` computed by its own code. It calls nothing from
   `crypto/keccak-p`. It also needs no `Bits 64` and no rotate. A bit is an
   `I64` that is 0 or 1, read with `bget`, `shr` and `band`
   (`lib/prelude/prelude.chiral:67-71`, `:97`). So it is the one form of the
   permutation the tree can run before `records/author-calls.md:626` and `:668`
   are answered.
2. **Calibrating the second form.** A differential between two forms that are
   each unchecked shows only that they agree, and the bank warns about a
   common-mode expectation (`docs/banks/verification.md:588-593`). So the
   reference earns its `pv-meaning` label first, by reproducing the 240
   published dumps (`KECCAKIV1600:56`, `:862`) and check 10(a)'s twelve-round
   span on its own, with its own mutants. E205's check 1 does this for the
   lane-sliced form and does not reach this one.
3. **The agreement judge, and the representation slot.** A native judge on
   E208's floor that reads two fixture outputs and names the first step and
   round that differ. It has a slot for each representation `K14` admits:
   another fixture, converted back to `S`, compared against the plain form.
   No harness that compares two forms of one object exists (§2), and E208
   gives only the byte comparison and the run.

**A finding against check 9, recorded and not resolved here.** Check 9 names no
mutant for its bit-indexed half (`:1070`). The arc gives no mutant that checks
1 to 8 miss and the bit-indexed comparison catches. Checks 2 and 3 are
exhaustive, 4 and 6 fix the linear steps on unit states, and check 1 sees every
step on two inputs. This design names the mutants check 9 must convict
(§4 Shape A). Each is also convicted elsewhere. ⚑ *Audit 2026-10-04:* the one
candidate this paragraph left to the SPEC, the module loading its lanes in the
wrong byte order, has no site. E205's SPEC settles it: the module holds 25
`Bits 64` lanes and takes and returns them, the fixture builds input states as
lanes and prints lanes by nibble, and each published dump is five lines of five
64-bit words (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:65-67`,
`:124`; `KECCAKIV1600:70-75`). Byte order is the `Bits n` family's
(`:288`), so a byte-reversed load is a mutant of whichever fixture converts
lanes to `S`, not of the module. So no named mutant of the module is convicted
by the bit-indexed comparison alone. Its only reach past checks 1 to 8 and
10 is input coverage: the fixed samples, where no published dump exists. The
slot does not need the bit-indexed form, since E205's SPEC names the module
itself as the plain form the representations compare against (`:236`). Whether
the bit-indexed half is built on requirement 3's naming of it is Q11, the
author's. The row's lasting value is the slot `K14`, `K51` and `K56`/`K57`'s
pattern pass through, plus a runnable reference permutation ahead of the module.

**Verdict:** a real delta. One element: the bit-indexed reference, its
calibration, and the agreement judge with its representation slot.

## 4. The shapes

Three forms. They differ in where the instrument lives and in how much of it is
generic. The tree does not settle the choice: E205's SPEC refuses check 9
(`:236`), and no module or row holds a comparison of two forms.

### Shape A: one element at Keccak-f[1600], the pattern fixed and no shared module
- **Form:**
  - **The reference.** `lib/evidence/keccak-bits.chiral`, raw `.chiral`
    (`records/author-calls.md:698`), on the precedent of the reference
    interpreter (`lib/evidence/interp.chiral:1`). The state is FIPS202's string
    `S`, 200 bytes, read bit by bit with Algorithm 10's order inside a byte.
    Each step computes each output bit from its algorithm's formula over
    `(x, y, z)`: θ from the column parities `C[x, z]` and `D[x, z]`, ρ by
    Algorithm 2's walk on `(x, y)` with the offset applied to `z`, π by
    `A[(x + 3y) mod 5, x, z]`, χ by its row formula, and ι by Algorithm 6 over
    Algorithm 5's eight-bit register. The rounds run as Algorithm 7 indexes
    them, so `nr = 12` is rounds 12 to 23. The formulations that differ from
    the module are declared here, because distinctness is assertable only
    (`docs/decisions/decision-formulation-distinctness.md:73`): storage (a bit
    string against 25 lane words), ρ (an index shift against a word rotate), π
    (a bit index map against lane renaming), θ (per-bit column parity against
    lane XOR and a 1-bit rotate), and `rc` (Algorithm 5's shift register against
    `rc-step`'s multiply by `x`, `lib/crypto/keccak-p.chiral:44-49`).
  - **The fixtures.** Two ELFs built by the shell build half
    (`docs/arcs/parts/enforcement-N10.md:224-226`). They print the state as the
    200 bytes of `S` after θ, ρ, π, χ and ι of every round, on the inputs of
    checks 1 and 7: the two published examples and E205's fixed samples, at 24
    and at 12 rounds. One fixture imports the reference and the other imports
    `crypto/keccak-p`. The build half extends `tools/test/keccak-p.sh`, which
    already builds E205's fixture, so no new shell file is written (`:546`).
  - **The judge.** Native on E208's floor. Calibration rows compare the
    reference fixture's dumps with `KECCAKIV1600`'s, under `pv-fixed`.
    Agreement rows compare the two fixtures' streams with `bytes=?` per dump,
    under `pv-meaning` citing FIPS202's algorithm lines, and on a miss print the
    first `(input, round, step)` that differs. The judge imports neither form:
    both are observed as artifacts, so its import closure holds no module that
    defines what it judges (`docs/arcs/parts/enforcement-N10.md:222`), and the
    reference is a computation along a path that never calls the module (`:278`).
  - **The slot.** For a representation `K14` admits, one more fixture that
    converts that form back to `S` after every step, and one more set of
    agreement rows against the plain form's fixture. Each lane of the
    multi-stream form is compared against a sequential run, as `:1066` says.
    The slot is empty until `K14` admits a form.
  - **Mutants.** Calibration: θ's second column read at `z`; Algorithm 5's tap
    set changed; π's index `(x + 3y)` read as `(3x + y)`; the byte's bit order
    reversed in `S`. Each of these is a mutant of the reference, red at its
    first dump. Agreement: one ρ offset changed in the module, red at round 0's
    ρ dump on the chained example, which checks 1 and 4 also convict; the
    plain-form fixture's lane-to-`S` conversion byte-reversed, a mutant of the
    instrument and not of the module (§3); and the reference's `nr = 12`
    window run as rounds 0 to 11, red at the first ι dump. Representation:
    check 9's two (`:1070`), which land with the form that carries them.
  - **The pattern other rows take.** `K56` and `K57` ask a form written from
    RFC 8439 *"in the form `K15` … fix"* (`:1221-1222`). What this row fixes is
    the pattern: the reference is written from the published definition as its
    own fixture, calibrated on the published vectors before any agreement row,
    compared after every published intermediate on the published inputs and
    fixed samples, and judged with neither form imported. Each object's
    reference, inputs and dump points are its own, so each lands in its own
    row's gate.
- **Costs:** one element of about 600 lines (§6). The reference's run time is
  unmeasured. FIPS202's per-bit form spends a call per bit, about 1600 per
  step, and `lib/prelude/prelude.chiral:96-104` has no byte-write extern and
  no one-byte constructor, so each output byte is `bslice` of `pack-u32`
  (`:98`, `:101`) and each step builds its output by `bcat` (`:99`). The plain
  form's fixture prints `S` from `Bits 64` lanes, which needs the family's byte
  view (`records/author-calls.md:626`), so it lands with E205 step 4 and not before. A probe at the SPEC measures one
  permutation. If that is too slow for the sample count, the fallback is the
  same formulas over 25 words read bit by bit, the indexing of `KECCAKREF:160`,
  which keeps every distinct formula but storage.
- **Forbids:** the reference shipping, or being called by any product module.
  It sits in `lib/evidence/`, outside the compiler's closure and outside
  `crypto/`. It also forbids an agreement row before the reference passes its
  own calibration. Both are intended.

### Shape B: a generic differential module first, Keccak as its first consumer
- **Form:** `lib/evidence/differential.chiral` holds a labelled-dump format
  `(input, round, step, bytes)`, a first-divergence locator and an input-set
  descriptor. Keccak's reference and fixtures are its first instance, and
  `K14`, `K51`, `K47`, `K48`, `K56` and `K57` each plug in later.
- **Costs:** a module shaped by one consumer. E208 already gives the comparison
  (`ob-stdout` and `bytes=?`, E208 SPEC `:40-43`), so the module adds only the
  locator and a format, and the format has to guess the intermediates of
  ChaCha20's quarter round, Poly1305's limbs and `K47`'s two ends, none of which
  is designed. Every later consumer is open and unminted.
- **Forbids:** an object whose intermediates do not fit the format, until the
  module is reshaped.

### Shape C: fold check 9 into E205's gate by a revisit, and close the row
- **Form:** the bit-indexed form written test-side in E205's gate, as check 7's
  inverses are planned (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207-219`),
  with `K15` closed into E205 as `K16` and `K38` were.
- **Costs:** a revisit that reverses an audited non-goal (`:42`, `:236`). It
  also gives one gate a second implementation of what it gates, and check 9's
  representation half still has no owner, since `K14` and `K51` are not E205's.
  The reference could not run until E205's steps land, though it needs neither
  `Bits n` nor the rotate.
- **Forbids:** running the reference ahead of the module, and a slot owned
  apart from the plain form's own gate.

## 5. The call

- **Chosen:** Shape A. E205's audited SPEC refuses check 9 (`:236`), which
  rules out C as a close. B builds a generic module for consumers none of which
  is designed, on top of a comparison E208 already holds. A fixes the one
  object the arc's check 9 names, and states the pattern `K56` and `K57` take.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does check 9 need an element of its own, or does it close into E205 as checks 1 to 8 did? | RESOLVED: its own | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:236` and `:42` refuse it; `docs/arcs/crypto-primitives-arc.md:1103` gives it to this row |
| 2 | Per-object or generic instrument? | RESOLVED: per-object in code, with the pattern fixed in §4 Shape A | the generic half, comparing two observations, is E208's (`ob-stdout`, `bytes=?`, E208 SPEC `:40-43`). `K56` and `K57` are unminted, so this states scope and defers nothing. Each writes its RFC 8439 form and runs its agreement in its own gate in this pattern. `K47` and `K48` compare two ends of one protocol, not two forms of one object, and take only the pattern |
| 3 | A differential imports two forms, and a judge never imports what it judges | RESOLVED: the judge imports neither form | both forms are fixture artifacts built by the shell build half and observed as `ob-stdout` (`docs/arcs/parts/enforcement-N10.md:222`, `:224-226`). The reference is a computation along a path that never calls the module (`:278`, Q7) |
| 4 | Both forms are compiled by one compiler, so a compiler defect common to both is common-mode | RESOLVED: accepted and stated | `docs/definitions/testing-floors.md:108-113` (Rule 1): the agreement covers the two formulations and not the compiler under them. Gates are claimed against error only (`docs/arcs/parts/enforcement-N10.md:276`). The reference's calibration against the pin is the rank-2 anchor outside both forms (`docs/banks/verification.md:588-593`) |
| 5 | Is a reference of comparable size to the module *"a rewrite wearing a differential's clothes"*? | NEEDS-AUTHOR, folded into Q11 | ⚑ *Audit 2026-10-04:* drafted RESOLVED on a reading Rule 2's text does not carry. Rule 2 (`docs/definitions/testing-floors.md:115-124`) prices any new translator by its ratio to what it tests, and the reference, about 200 lines against the module's 280 (§6), sits at 1:1.4, beside the 1:1.3 row it scores ✗. A distinct formulation is declared, not tested (`docs/decisions/decision-formulation-distinctness.md:73`), so it does not lift the ratio. §4 still declares the five formulas that differ |
| 6 | Where the reference lives | RESOLVED: `lib/evidence/` | `lib/evidence/interp.chiral:1`, the reference interpreter, and `MAP.md:129`. Raw `.chiral` by `records/author-calls.md:698` |
| 7 | How the calibration rows confirm `KECCAKIV1600` is the pinned file | DEFERRED(`crypto-primitives/K24`), which opened `records/author-calls.md:700` | `:700` is `unreviewed`. This design takes no option. The calibration rows read the pin under whatever `:700` rules, as E205's native rows will |
| 8 | Which representations fill the slot, and what evidence admits them | DEFERRED(`crypto-primitives/K14`, `K51`) | this row fixes the comparison and the inputs. Admission, the bit-interleaved form's unpinned intermediates (`KECCAKIMPL:2161`, check 9's *Against*) and the byte-wide form are those rows' |
| 9 | Where check 7's inverses live | not this row's | `records/author-calls.md:674` stays unanswered. This row reads check 7's *inputs*, E205's fixed samples (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135-136`), and no inverse |
| 10 | The SPEC-dependent uniqueness of the byte-order mutant (§3) | RESOLVED: not unique, and not a module mutant | ⚑ *Audit 2026-10-04, was DEFERRED(E205):* E205's SPEC settles lanes (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:65-67`, `:124`), and byte order is the `Bits n` family's (`:288`). This row prints `S` as bytes either way |
| 11 | Is check 9's bit-indexed half built, when it convicts no module mutant checks 1 to 8 and 10 miss and its ratio is one Rule 2 scores ✗? | NEEDS-AUTHOR | requirement 3 (`docs/arcs/crypto-primitives-arc.md:107-109`) and check 9's *Run* (`:1066`) name the bit-indexed form; `docs/definitions/testing-floors.md:106` and Rule 2 (`:115-124`) say a differential that convicts nothing new at 1:1.4 is not worth building. Two settled docs disagree, so the run does not choose. The question is in the audit's report |

**What this row waits on, in order.** E208 built and its SPEC amended to `:698`'s
form, before any native row runs. Nothing else blocks the reference and its
calibration. The agreement rows also wait on E205 step 4, the round
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:191-204`), which waits on
`records/author-calls.md:626` and `:668`. Until then the agreement rows are
unbuilt and not `PEND`, since they land with E205 step 4.

Q11 needs the author, and Q5 folds into it. `:674` and `:700` are registered,
and this design answers neither.

## 6. The mint packet

- **Elements:** one. The reference, its calibration, and the agreement judge
  with its slot constrain each other: an agreement row is valid only after the
  reference passes calibration, and the reference has no consumer apart from
  the agreement. So one element covers all three.
- **Band:** `UNASSIGNED`. The arc holds no band
  (`docs/arcs/crypto-primitives-arc.md`, §the arc, *"reserved element block:
  none"*). The mint takes the next free number tree-wide; the catalog's last
  row is E218 (`docs/elements/catalog.md:667`).
- **Catalog row** (columns of `docs/elements/catalog.md:432`):
  `| E<NN> | **The differential gate at Keccak-f[1600]: a bit-indexed form written from FIPS 202 agrees with the lane-sliced module after every step.** A reference in lib/evidence/ computes each step bit by bit over the string S from FIPS 202 Algorithms 1 to 7, with its own ρ walk, π index map and rc shift register, and calls nothing in crypto/keccak-p. It is calibrated on KECCAKIV1600's 240 dumps and the twelve-round span first. A native judge on E208's floor reads the two forms' fixture dumps on the inputs of checks 1 and 7, at 24 and 12 rounds, and names the first step and round that differ. Each representation crypto-primitives/K14 admits enters as one more fixture compared against the plain form. Check 9 of the arc's gate | Not built | FIPS 202 Keccak-p[1600, nr], Algorithms 1 to 7 (SPEC) | SH |`
- **Ledger row** (columns of `docs/elements/ledger.md:476`'s table):
  `| E<NN> | keccak-bits | design | The differential at Keccak-f[1600]: a bit-indexed reference from FIPS 202 in lib/evidence/, calibrated on the 240 dumps, agreeing with E205 after every step on checks 1 and 7's inputs, with a slot for K14's admitted forms; judged natively on E208's floor | E205, E208 | SH |`
- **Roster:** the row's element cell takes the minted `E#`. That is an edit to
  the arc, which this run does not write.
- **Size:** about 600 lines in three to four files. The reference is about 200
  lines in `lib/evidence/keccak-bits.chiral`, against E205's 280 module lines
  across its steps (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:159`,
  `:175`, `:187`, `:204`), since the per-bit form needs no rotate and no lane
  record. The two fixtures are about 80 lines. The judge is about 250 lines:
  calibration over 240 dumps plus check 10(a)'s span, agreement rows, and the
  first-divergence report. The calibration rows compare against dumps given as
  hex lanes, so the judge converts each lane to `S`'s eight bytes, least
  significant first (FIPS202:35); that parser is about 40 of its lines unless
  `crypto-primitives/K24`'s reader lands first. The build half adds about 60 lines to
  `tools/test/keccak-p.sh`. The basis is E205's per-step estimates and phase
  38's 221 lines for three rows and three mutants (`tools/test/keccak-p.sh`).
  The reference's run time per permutation is unmeasured (§4 Costs).
- **Owed, named for the orchestrator and written nowhere by this run:**
  - in the arc, check 9's *Mutant* line (`:1070`) gains the bit-indexed half's
    mutants from §4, and the finding of §3 that no named mutant is unique to
    that half;
  - the cell's title reading `docs/definitions/testing-floors.md` as recording
    *the differential* cut, where `:71` cuts the Python oracle;
  - research: whether XKCP's self-tests run implementations against each other,
    and the differential-fuzzing literature for crypto libraries, neither of
    them pinned.
- **Related:** [[arcs/crypto-primitives-arc]], [[translations/keccak-p]],
  [[arcs/parts/crypto-primitives-K16]], [[arcs/parts/crypto-primitives-K38]],
  [[arcs/parts/crypto-primitives-K2]], [[arcs/parts/enforcement-N10]],
  [[banks/verification]], [[testing-floors]], [[records/author-calls]].

Every `E#` named here is already minted: E205, E208 and E218.
