---
row: crypto-primitives/K72
arc: crypto-primitives
title: the typed inverse module, check 7's five inverses. **The problem it solves**: check 7 runs the permutation forward and back and asks for the starting state, and the backward steps exist nowhere in the tree (`records/author-calls.md:674`). `:674` rules them test-side, in their own module under `lib/evidence/` that imports no crypto module; `lib/crypto/` and `E205`'s gate hold none of them. **Typing**: each inverse is typed over the same `Bits 64` lane type as the step it undoes and indexed by that step, so a judge cannot pair one step's inverse with another; `:674` adds the step's secrecy label, which waits on `K68`. **Gate**: the law that each inverse after its forward step is the identity, one gate row per step on that step's own domain (the 32 row values, the 25 markers and the 1600 unit states, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:213-214`), then the round trip; no checker in the tree proves function equality, so each law is a row. The mutants are check 7's, ρ⁻¹ rotating the forward way and the constants added in forward order. **Consumer**: `E205` step 5 (`E205` SPEC `:207-219`). **Owed outside this arc**: the load-time refusal of any non-judge module importing it, with `enforcement/N53` and `N54` (UNS-55, `records/lenses/unspoken.md:759`). **Waits on** `E245`, for the lane type
kind: tool
origin: new
req: 3
status: draft
updated: 2026-10-14
---

# crypto-primitives/K72: the typed inverse module, check 7's five inverses

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the five inverse steps θ⁻¹, ρ⁻¹, π⁻¹, χ⁻¹ and ι⁻¹, the round
  inverse and the permutation inverse at 12 and 24 rounds exist as one pure
  module under `lib/evidence/` that imports no crypto module; each inverse
  accepts only a state its own forward step produced; and phase 38's judge
  runs each inverse after its forward step on that step's domain, then the
  round trip, with every row convicted by a mutant that is built and run.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]], "**Correctness
  is checked by laws and by a differential, beside the vectors.**"
  (`docs/arcs/crypto-primitives-arc.md:107`), through check 7 of §The gate at
  Keccak-f[1600] (`:1054-1058`). Requirement 6 binds it: no identity,
  principal or permission type enters the module.
- **Goal:** [[goals/own-web]], condition 4, the primitives.

## 2. What the tree holds

Measured 2026-10-14 at `6d989a1b`. The probes Q1 to Q7 below are scratch files
run with `bin/chirality run` on the promoted `bin/chirality-bin` (built at
`e81a2950`), with `I64` lanes standing in for `Bits 64`, and removed with the
run's scratch. The inverse constructions were checked by a scratch model of the
forward steps written from KECCAKREF (§4, *The constructions*).

- **Bank.** No bank names an inverse step. The nearest are
  [[banks/verification]], whose rule binds every row here, *"A gate row must
  name a mutant that breaks it **and the mutant must be run.**"*
  (`docs/banks/verification.md:95-96`), and `docs/definitions/testing-floors.md`
  Rule 1 (`:108-113`): a comparison covers only what its two legs do not
  share. The judge floor E208 has no bank row and is cited at its ledger row.
  The concept is a sum of shards, below, and its one new shard is the module.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ruling: test-side, own module under `lib/evidence/`, no crypto import, typed over `Bits 64` and indexed by the step, a law row per step then the round trip | `records/author-calls.md:674` | DESIGNED | this row, E205 step 5 |
| check 7: `P⁻¹(P(s)) = s` and `P(P⁻¹(s)) = s` on sampled states at 24 and 12 rounds, θ⁻¹ by check 6's polynomial, π⁻¹ by `M⁻¹`, χ⁻¹ by check 2's table, ρ⁻¹ the offsets reversed, ι its own inverse; mutants ρ⁻¹ forward and the constants in forward order | `docs/arcs/crypto-primitives-arc.md:1054-1058` | DESIGNED | E205 §4's check 7 row |
| the consumer: step 5, its re-audit wait on this row, and the route it names for `P(P⁻¹(s))` | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207-219` | DESIGNED | E205 step 5, not implement-ready (§6 verdict) |
| the forward module today: `rho-off` and `rc-bit` on `I64`, no state, no step | `lib/crypto/keccak-p.chiral:25-61` | IMPLEMENTED (step 1, `82f6ce0`) | phase 38 |
| the forward steps θ, ρ, π, χ, ι, the round and the permutation over a 25-lane `St` | E205 steps 2 to 4 | DESIGNED | waits on E245, E247, E248 |
| the fixture prints checks 2 to 6's records to a file through `gj-write-path`, which the judge reads after each run (PRB-118's route) | E205 SPEC `:136`; `lib/evidence/gate-judge.chiral:374` | DESIGNED | E205 step 1N onward |
| the lane type `Bits 64` and its operations, decision 6's names (`bxor`, `band`, `bnot`, `rotl`, `rotr`, `bits->i64`, `i64->bits`), a rotate count closed and pure, a literal count in `[0, 64)` | `docs/arcs/parts/crypto-primitives-K66.md:236`, `:239`; `docs/decisions/decision-bits-op-names.md` §4 | DESIGNED (E245, E247) | E205, E248 |
| `eq` at `Bits` collides with `Ord`'s constructor | `records/author-calls.md:739` | open ⚑ 2026-10-14, design audit: `dissolved` to (b3) at `83d56a3f`, before this design's commit; `Bits` keeps `eq` and `Ord`'s constructors become `less`, `equal`, `greater` (`docs/decisions/decision-ord-verdict-names.md`). Row 13 is unchanged: nothing here calls `eq` | E245 step 3, row A1 |
| a hex literal for a `Bits 64` constant | E245 step 5, waiting on `surface-syntax/SY6` (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:370`) | DESIGNED | nothing yet |
| KECCAKIV's lane-word lines and its `RC[..][0][0] = <hex16>` lines parsed to `Bits 64` | `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:128-133` (step 2); `lib/evidence/pin-text.chiral:14-15` | DESIGNED | E205 checks 1, 5, 10 |
| the judge floor: `gj-read-path`, `gj-run`, `gj-row`, `gj-tally`, `gj-write-path` | `lib/evidence/gate-judge.chiral:87`, `:154`, `:222`, `:237`, `:374` | IMPLEMENTED (E208, `docs/elements/ledger.md:479`) | every native judge |
| a mutant judge built over a scratch `lib/` with one edit, `JB_LIB` | `tools/test/gate-judge.sh:90-98` | IMPLEMENTED | phase 41 |
| a mutant judge's lines baked into a copy, never carrying `mode full`, so it runs a reduced row set and no mutant of its own | `tools/test/samples/e208_floor_judge.chiral:34-39` | IMPLEMENTED | phase 41 |
| a judge's import closure holds no module defining what it judges | `docs/arcs/parts/enforcement-N10.md:222` | IMPLEMENTED | E208 |
| a refusal of any non-judge importer of a module | `enforcement/N53`, `N54` (`docs/arcs/enforcement-arc.md:607-608`) | open ⚑ 2026-10-14, design audit: neither cell names this refusal. `:607` refuses a name its module neither defines nor imports and `:608` keeps a type's constructors in its module; `records/author-calls.md:674` is what owes the refusal *"with `enforcement/N53` and `N54` (UNS-55)"* | none |
| a child holding a large stdout grows its judge past fork | `records/lenses/problems.md:1658` (PRB-118) | OPEN, owner none | E205, E244, E248 route by file |
| an erased data-term index at a concrete constructor lowers | `docs/elements/ledger.md:496` (E243, `design`; steps 1 and 2 at `aff047bc`, `e81a2950`, in the promoted binary) | IMPLEMENTED in source, its gate owed ⚑ 2026-10-14, design audit: the ledger's rung is `design` and governs. Steps 1 and 2 are committed; the gate (`tools/test/peel-index.sh`, `tools/test/samples/e243/`, its `run-tests.sh` line) sits uncommitted in this working tree, another lane's work in flight. Fork A1 and §6 state the wait | K55's O21 and O23 (`records/lenses/gaps.md:405`) |
| one binder as index and value at once over a two-member sum | `records/author-calls.md:671`, precedent `lib/protocol/grid.chiral:131` | ruled | E205 step 4 |

**The probes.** Each is on the promoted binary.

| probe | form | result |
|---|---|---|
| Q1 | `(data KStep () (ks-theta) (ks-rho) (ks-pi) (ks-chi) (ks-iota))`, `(data Out ((s KStep)) (out (a I64)))`, an inverse `(=> (Out ks-theta) I64)` called on a value built at `(=> I64 (Out ks-theta))` | loads, lowers, exit 10 |
| Q2 | Q1 with a `(Out ks-theta)` handed to the inverse of ρ | `load: type mismatch` |
| Q3 | a parse site `(-> (w s KStep) (=> I64 I64 (Maybe (Out s))))` that returns `some` only when the record's tag equals the code of `s` | lowers, exit 7 |
| Q4 | Q3 handed a record tagged for another step | `none`, exit 99 |
| Q5 | Q3's result read at `ks-rho` and handed to the inverse of θ | `load: type mismatch` |
| Q6 | each inverse `(Out s) → (Out <the step before s>)`, the round inverse as their composition, the permutation inverse over `(w k IvNr)` with `(data IvNr () (iv12) (iv24))` | loads, lowers, exit 102 |
| Q7 | Q6's round with π⁻¹ and ρ⁻¹ swapped | `load: type mismatch` |

**Prior art.** KECCAKREF gives four of the five inverses and points away for
the fifth. ρ⁻¹ is KECCAKREF:676 "are the same but the direction is reversed.",
π⁻¹ is KECCAKREF:617 "The inverse ofp is deﬁned byM−1.", and θ⁻¹ is
multiplication by `1 + ȳQ` with `Q = 1 + (1 + x + x⁴z)⁻¹`
(KECCAKREF:507-520), computed by its authors through the change of variable
KECCAKREF:532 "change of variablest = x−2z. We havex = t192 and x4z = t193, yielding:"
and dense, KECCAKREF:539 "For all values ofw = 2ℓ, the Hamming weight of the polynomial ofq−1 is of the orderb/2.".
For χ⁻¹ it cites a thesis, KECCAKREF:372 "have algebraic degree 2. We refer to [20, Section 6.6.2] for an algorithm for computing the",
which is J. Daemen, *Cipher and hash function design strategies based on
linear and differential cryptanalysis*, PhD thesis, K.U.Leuven, 1995
(KECCAKREF:2538). This run fetched it (HTTP 200, `cs.ru.nl/~joan/papers/JDA_Thesis_1995.pdf`,
SHA-256 `d6b3d5f1947dbcacc28ac7b24c06839c1ca3406a3755af05bc3f1eed1fd710c5`)
and read §6.6.2, p. 103: χ is invertible for odd length, a seed fixes one
component and a leap of distance 2 recovers the next, and the method *"is
inherently sequential"*. It is **unpinned**: pinning writes `.planning/sources/`,
outside this run's surface, and the pin is owed (§5, research). A search of
`records/findings.md` for `inverse`, `KeccakTools`, `Daemen` and `seed and leap`
found no row on an inverse step; the one KeccakTools row is FD-60's tool survey
(`records/findings.md:1832`).

⚑ **A Tier O read, disclosed.** Before the inspiration policy's crypto table
was checked, this run fetched and read KeccakTools' `Sources/Keccak-f.h` and
`Keccak-f.cpp` (commit `3473478b`), which hold an inverse of each step. The
policy places *"any third-party implementation source"* at Tier O
(`docs/decisions/decision-inspiration-policy.md:149`), so it may be run and not
read, and FD-60 records its licence as undeclared (`records/findings.md:1832`).
The files were deleted from the run's scratch, and nothing below rests on them:
each construction in §4 is derived from KECCAKREF or the thesis and checked
against KECCAKREF's own route or check 2's table. Whether the read needs a
record is the author's to say (§5, row 12). ⚑ **2026-10-14, design audit.** "Derived from KECCAKREF or the thesis" is narrower than the truth for two constructions, and the record is owed. θ⁻¹'s object is KECCAKREF:507-536; C3's evaluation of it, `p⁻¹` as seven sparse factors, is stated in no paper this tree pins and rests on the algebra Fork C writes out in full. χ⁻¹'s leap is the thesis's; D1's fixed schedule from the guess `x = y`, six leaps in place of a data-dependent seed, is this design's, and D2's vanishing argument is what shows it correct. Each of the two is complete and checkable from this file alone, and the audit re-derived both on a model of its own (§7). A `records/crypto-primitives.md` row recording the read is owed, its text in §7.

## 3. The delta

Nothing in the tree computes any inverse step, and nothing types a Keccak state
by the step that produced it. The forward steps are DESIGNED, the lane type is
DESIGNED, and the judge floor that would run the rows is built. Subtracting §2
leaves:

1. **The module.** `lib/evidence/keccak-inv.chiral`, importing the preludes
   alone: its own 25-lane state record, since it may not import `St` from
   `crypto/keccak-p`; the step index and the step-indexed state; the five
   inverses; the round and permutation inverses; and the parse and compare
   helpers a judge calls.
2. **Three constructions the tree has never written.** θ⁻¹ as a sparse
   evaluation of a dense polynomial; χ⁻¹ on lanes, bitsliced, from a leap the
   thesis states bit by bit; ρ⁻¹'s 25 counts as literals, since the forward's
   `rho-off` is unreachable without a crypto import and decision 3 refuses a
   count passed as a parameter (`docs/arcs/parts/crypto-primitives-K66.md:236`).
3. **ι⁻¹'s constants from somewhere.** The forward derives them from an LFSR
   the module cannot import.
4. **Check 7's rows and mutants in phase 38's judge**, and a disposition of
   `P(P⁻¹(s)) = s`, which neither the judge nor the fixture can compute alone
   (E205 SPEC `:219`).
5. **The output route** for the rows, under PRB-118, and for the inverse mutant
   judges' own stdout.

**Verdict:** a real delta.

## 4. The shapes

The tree settles three things, and they are not choices here: the module's
home and its import refusal (`records/author-calls.md:674`), the lane type
(`:674`, `K66.md:239`), and ρ⁻¹'s literal counts (`K66.md:236`; the module
cannot reach `rho-off`). It also settles the mutant judge's form
(`tools/test/gate-judge.sh:90-98`, `e208_floor_judge.chiral:34-39`). Five
forks remain.

### Fork A: what carries the step index

- **A1, the state indexed by the step that produced it.** `(Out s)` over
  `(data KStep () …)`, and each inverse maps `(Out s)` to `(Out <the step
  before s>)`: ι⁻¹ `(Out ks-iota)` to `(Out ks-chi)`, χ⁻¹ to `(Out ks-pi)`,
  π⁻¹ to `(Out ks-rho)`, ρ⁻¹ to `(Out ks-theta)`, θ⁻¹ to `(Out ks-iota)`, where
  `ks-iota` also marks a round boundary and the permutation's input. A judge
  reads a fixture record into `(Out s)` at one site generic in `(w s KStep)`,
  which returns `none` unless the record's own tag names `s` (Q3, Q4).
  **Costs:** one wrapper per state, measured to lower (Q1, Q6) on E243's
  promoted steps, so the module's typing waits on E243 staying in the binary.
  **Forbids:** an inverse handed another step's output (Q2, Q5) and a round
  inverse composed in any order but θ⁻¹ ∘ ρ⁻¹ ∘ π⁻¹ ∘ χ⁻¹ ∘ ι⁻¹ (Q7). The
  index constrains the module's own code as well as the judge's.
- **A2, the index on the inverse.** `(data Inv ((s KStep)) (inv (f (-> KiSt
  KiSt))))` and an `undo` generic in `s` applying an `(Inv s)` to an `(Out
  s)`. **Costs:** a function-valued field at a concrete index, which no probe
  here tried, and GAP-32 records a neighbouring form, a callback applied at a
  concrete type, failing to lower (`records/lenses/gaps.md:439`). **Forbids:** the judge's
  mispairing only; the round's composition stays untyped.
- **A3, names alone.** **Forbids** nothing, and `:674` asks for the index.

### Fork B: where ι⁻¹'s constants come from

- **B1, from the pin.** The judge reads KECCAKIV1600:3-26's 24 `RC` lines
  through E248 step 2's parser into a 24-field `RcTab` and hands it to the
  permutation inverse; `ki-rc-at` selects by a round index refined to
  `[0, 24)`. **Costs:** the permutation inverse takes a table argument, and its
  rows wait on E248 steps 2 and 4, which E205 step 1N already waits on, so
  step 5 gains no wait. **Forbids:** a transcription, and a constant shared with
  the forward's LFSR, so the round trip also compares the forward's constants
  against the publication.
- **B2, decimal literals** through `i64->bits`, the form E245's C10 lowers to a
  typed constant (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:163`).
  **Costs:** 24 transcribed constants, 13 with the top bit set (KECCAKIV1600:3-26) and so
  negative in decimal, which no reader checks against the pin's hex; hex waits
  on `SY6`.
- **B3, a third LFSR** on `I64` inside the module. **Costs:** a second copy of
  `rc-walk`'s formula and its 14,028 steps over 24 rounds (E205 §6, fix 3), and
  a shared formula is common to both legs under Rule 1.

### Fork C: how θ⁻¹ is evaluated

The object is KECCAKREF's: `θ⁻¹ = 1 + ȳQ`, `Q = 1 + p⁻¹`, `p = 1 + x + x⁴z`
in `GF(2)[x, z]/⟨1 + x⁵, 1 + z⁶⁴⟩`. On lanes, with `C` the column parity of
the input, `θ⁻¹(b) = b + (x + x⁴z)·p⁻¹·C`, so the dense part is `p⁻¹` applied
to five lanes.

- **C1, `Q` written out.** Its 170 terms (measured, below) at literal rotate
  counts, about 850 `rotl` and 850 `bxor` per call, and about 170 literal sites
  in a helper called five times with its lanes permuted.
- **C2, `Q` as five constant masks walked bit by bit.** A bit test at an open
  position, which decision 3 refuses at `Bits` and the `I64` view admits, and
  about 25 × 170 = 4,250 lane XORs per call.
- **C3, `p⁻¹` as seven sparse factors.** The unit group of
  `GF(2)[x]/(1 + x⁵) ⊗ GF(2)[z]/(1 + z)⁶⁴` is `GF(2)* × GF(16)*` over a 2-group
  of exponent 64, so its exponent divides 960 and `p⁻¹ = p⁹⁵⁹`. In
  characteristic 2, `p^(2^k) = 1 + x^(2^k) + x^(4·2^k) z^(2^k)`, three terms.
  959 has ones at bits 0 to 5 and 7 to 9; the three factors at `k ≥ 6` carry no
  `z` and multiply to `1 + x² + x³`. So `p⁻¹` is six factors with rotate counts
  1, 2, 4, 8, 16 and 32, and one without: each factor maps lane `x` to
  `C[x] ⊕ C[x − a] ⊕ rotl(C[x − b], c)` at literal `a`, `b`, `c`. **Costs:**
  120 `bxor` and 35 `rotl` per call against θ's 50 and 5, and a derivation the
  reader must follow. **Measured** on the scratch model: `Q` from C3 equals `Q`
  from KECCAKREF's own route, `(1 + t¹⁹² + t¹⁹³)⁻¹ mod (1 + t³²⁰)` by extended
  Euclid mapped back through `t = x⁻²z`; `Q` has 170 of 320 terms and no
  constant term, so `1 + ȳQ` has 851 terms, of the order of b/2 as KECCAKREF:539 states;
  and θ⁻¹ ∘ θ is the identity on all 1600 unit states. ⚑ 2026-10-14, design
  audit, re-derived on the audit's own model: the exponent claim holds, and `p`'s
  order is 192 = 2⁶ · 3, the 3 from the `GF(16)*` component, where
  `1 + α + α⁴` lies in `GF(4)*` at `α` a fifth root of unity. So `p⁻¹` is also
  `p¹⁹¹`, whose bits are 0 to 5 and 7: the factors at `k = 8` and `k = 9`,
  `1 + x + x⁴` and `1 + x² + x³`, multiply to 1, and the seven factors are the
  same. The six `z` factors carry `(x-shift, rotate)` terms `(1,0)(4,1)`,
  `(2,0)(3,2)`, `(4,0)(1,4)`, `(3,0)(2,8)`, `(1,0)(4,16)`, `(2,0)(3,32)` beside
  1; their product with `1 + x² + x³` equals `p⁹⁵⁹`; the count is 20 `bxor`
  for the parity, 70 and 30 `rotl` for the factors, 5 and 5 for `(x + x⁴z)`,
  25 for the broadcast, so 120 and 35; and each factor dropped alone turns L-θ red.

### Fork D: how χ⁻¹ is evaluated

The thesis's leap, written for Keccak's χ (KECCAKREF:200): from
`y_i = x_i + (x_{i+1} + 1) x_{i+2}`, and `y_{i+1} = x_{i+1}` whenever
`x_{i+2} = 1`, `x_i = y_i + (y_{i+1} + 1) x_{i+2}`.

- **D1, six leaps per plane.** Start from the guess `x = y` and apply the leap
  at `i = 0, 3, 1, 4, 2, 0`, each step `i − 2` round the odd cycle. Lane-wise
  over a plane: 6 `bnot`, 6 `band` and 6 `bxor`, 90 operations per call against
  χ's 75. Sequential within a plane, as the thesis says, and no rotate.
  ⚑ 2026-10-14, design audit: the thesis seeds at a data-dependent position
  (its §6.6.2, a seed where `y_{i+1} = 1`); the fixed schedule from the guess is
  this design's. It is correct because the second leap, at `i = 3`, already
  equals D2's `x₃`: the guess's error enters `x₀` as `c₀c₂x₄` with
  `c_j = y_{j+1} + 1`, and `c₃c₀c₂x₄` vanishes by D2's argument, so `x₃`, `x₁`,
  `x₄`, `x₂` and the recomputed `x₀` are exact. The audit's model confirms it on
  all 32 row values both ways, and five leaps (MI4) err on 4 of the 32.
- **D2, the leap unrolled once round the cycle**, every term past the third
  vanishing on a factor `(y_j + 1) y_j`:
  `x_i = y_i + (y_{i+1} + 1)(y_{i+2} + (y_{i+3} + 1) y_{i+4})`, degree 3 as
  KECCAKREF:2244 states. 150 operations per call, each output lane
  independent.
- **D3, check 2's 32-entry table per row.** 320 rows, five bits each extracted
  at an open position, which `Bits` refuses (decision 3), so the work runs on
  `I64` views with a table index per row.
- **Measured** on the scratch model: D1 and D2 each invert χ on all 32 row
  values and on random states.

### Fork E: `P(P⁻¹(s)) = s`, and the route it would need

The judge may not import `crypto/` and the fixture may not import this module,
so `P` and `P⁻¹` meet only as text in a file.

- **E1, the fixture re-run.** The judge writes `P⁻¹(s)` through
  `gj-write-path` to a path baked into the fixture, then runs the fixture a
  second time, which applies `P`. **Costs:** a second full fixture run, which
  carries checks 4 and 6's 1600 unit states and every rotate walk, and a
  fixture whose output depends on whether a file exists.
- **E2, an apply child.** A second probe beside the fixture, importing
  `crypto/keccak-p`, `evidence/gate-judge` and `evidence/pin-text`, reads the
  judge's lines and writes `P` of each. **Costs:** about 40 child lines, about
  20 front-end lines, one more `$CC` build and one more `gj-run`, and output of
  about 1.6 KB for two samples at two counts, far below PRB-118's 3.1 MB.
- **E3, check 7's samples moved into the judge.** The judge writes `s` and
  `P⁻¹(s)` before the one fixture run, and the fixture reads them through
  `gj-read-path` and prints `P(s)` and `P(P⁻¹(s))`. **Costs:** about 25 fixture
  lines and a hex reader in the fixture; E205 §3's *"The judge reads each sample
  back from the fixture's output and holds no copy"* (`:136`) changes for check
  7; the module mutants' fixtures read the same file.
- **E4, no route: the second equation is the first at other samples.** Each
  inverse in this module is a bijection by its form and its law row: θ⁻¹, ρ⁻¹
  and π⁻¹ are linear by form (`bxor` and literal rotates alone), and a linear
  map that sends the basis `θ(e_i)` onto every `e_i` is onto, so invertible;
  χ⁻¹ is row-local by form and onto each row's 32 values by its law row; ι⁻¹ is
  an XOR. So `P⁻¹` is a bijection, and for any `t`,
  `P(P⁻¹(t)) = t` holds exactly when `P⁻¹(P(s)) = s` holds at `s = P⁻¹(t)`.
  Check 7's samples are fixed constants chosen without reference to `P`, so a
  set `P⁻¹(T)` is no more and no less representative than the fixture's own.
  The judge runs `P⁻¹ ∘ P` on every sample the fixture prints, at 24 and 12,
  and the gate's text states the equivalence. **Costs:** check 7's *Run* line
  (`docs/arcs/crypto-primitives-arc.md:1055`) and E205 step 5 read both
  equations as separate runs, and both owe an amendment. **Forbids:** nothing a
  sample adds: the evidence lever is the sample count, which costs one line
  each in the fixture. ⚑ 2026-10-14, design audit: the algebra holds, and two
  things keep it from replacing a run. Its premises, θ⁻¹, ρ⁻¹ and π⁻¹ linear
  and χ⁻¹ row-local *by form*, are properties of the source that review holds
  and no row checks, so the equivalence rests on a reading where the second
  equation rests on a run. And the settled text is check 7's *Run* line, which
  runs both equations (`docs/arcs/crypto-primitives-arc.md:1055`); `:674`
  rules where the inverses live and how they are typed, and its *"then the
  round trip"* names check 7's round trip without restating or narrowing it.
  E4 is not chosen (§5).

## 5. The call

- **Chosen:** A1, B1, C3, D1, E4. A1 because the index then constrains the
  module's own composition as well as the judge, and it is the one form
  measured to lower; B1 because the constants are read from the publication
  with no transcription and the wait already exists; C3 because it is the same
  polynomial at 155 operations against about 1,700 or 4,250, with every count a
  literal; D1 because it is the thesis's own sequential method at 90
  operations, and D2 stays as the derivation that shows D1 correct; E4 because
  the second equation adds no evidence a sample does not, under a bijection the
  rows already establish, and every route that runs it spends a child, a run or
  a moved sample to compute a consequence. E2 is the priced fallback should the
  audit hold check 7's text literally. ⚑ **2026-10-14, design audit: E2, the
  fallback, replaces E4.** The audit holds check 7's text: no ruling or revisit
  narrows its *Run* line, and E4 rests on properties no row checks (Fork E).
  E2 meets the line as written at about 60 lines, keeps E205 §3's rule that the
  judge holds no sample copy, and leaves the fixture's output independent of
  any file the judge writes. The bijection argument stays as what the gate's
  *Proves* text states beside the run.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Home, imports, lane type | RESOLVED | `records/author-calls.md:674`: `lib/evidence/keccak-inv.chiral`, module `evidence/keccak-inv`, `(cat A)`, importing `prelude/prelude` and `prelude/list` alone, every top-level name prefixed `ki-` because the judge's blob also holds `gj-`, `ex-` and `pin-` names. Lanes are `Bits 64`, `K66.md:239` |
| 2 | The state record | RESOLVED, its own | `KiSt`, 25 fields of `Bits 64` named by coordinate as `docs/arcs/parts/crypto-primitives-K2.md:450` names E205's, since `St` sits in `crypto/keccak-p`, which `:674` refuses. The two records meet only as text |
| 3 | The step index | RESOLVED, A1 | `:674`, *"indexed by that step, so a judge cannot pair one step's inverse with another"*; Q1 to Q7. The parse site is `:671`'s form, one binder index and value at once |
| 4 | ρ⁻¹'s counts | RESOLVED, 25 literal sites, `rotr` by the offset | `K66.md:236` decision 3 and the import refusal. The offsets are KECCAKIV1600:30-54's, measured equal to `rho-off`'s formula at every lane (`docs/arcs/crypto-primitives-arc.md:1036-1040`). `rotr` is decision 6's (`K66.md:239`) and reads KECCAKREF:676 directly; the origin's offset is the literal 0 |
| 5 | π⁻¹ | RESOLVED, `M⁻¹` as a record rebuild | KECCAKREF:617. `M⁻¹` over GF(5) has rows `(1 3)` and `(1 0)`: lane `(x, y)` of the output is lane `(y, 2x + 3y)` of the input read back, with no operation |
| 6 | ι⁻¹'s constants | RESOLVED, B1 | `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:131-132`; E205 step 1N already waits on E248 step 4. `docs/decisions/decision-pin-digest.md` governs the read |
| 7 | θ⁻¹ | RESOLVED, C3 | KECCAKREF:507-536 is the object; the factorization is algebra, checked against KECCAKREF's route on the scratch model and pinned in the gate by θ⁻¹'s law row on the unit-state basis |
| 8 | χ⁻¹ | RESOLVED, D1 | KECCAKREF:372-373 and DAEMEN95:5035-5036 (the seed and the leap), :5055 (Proposition 6.3), FD-138; the six-leap schedule is this design's own (CP-55); checked against check 2's table on all 32 values |
| 9 | `P(P⁻¹(s)) = s` | RESOLVED, E4 | the bijection argument in Fork E, `:674`'s *"then the round trip"*, and verification.md:95-96 (a row no mutant can turn red beyond another row adds a row and no evidence). Owed: the arc's check 7 *Run* and *Proves* lines and E205 step 5 restate it, by a `revisit` of each. ⚑ **2026-10-14, design audit: RESOLVED, E2**, on check 7's *Run* line (`docs/arcs/crypto-primitives-arc.md:1055`), the settled text. `:674` does not narrow it, and `docs/banks/verification.md:95-96` asks that a row name a mutant that is run; it does not say a row sharing its mutants adds no evidence. The judge writes `P⁻¹(t)` for each fixture sample `t` at 24 and 12 through `gj-write-path`; an apply child importing `crypto/keccak-p`, `evidence/gate-judge` and `evidence/pin-text`, and never `evidence/keccak-inv`, writes `P` of each; the judge reads it back and compares with `t`. No revisit of the *Run* line is owed |
| 10 | The secrecy label on each inverse's lanes | DEFERRED, `crypto-primitives/K68` | `:674` *"and secrecy label as the step it undoes"*; K68's carrier waits on `GS2` (`docs/arcs/crypto-primitives-arc.md:1346`). Every value here is a public test state |
| 11 | χ⁻¹'s source pin | RESOLVED 2026-10-14, `DAEMEN95` pinned, FD-138 (`ce4fb595`) | the thesis, fetched and read, unpinned. A `research` run pins it under `tools/xlat/xlat.sh` and writes the `FD` row the citation resolves into. ⚑ 2026-10-14, design audit: owed **before mint**. This file quotes it (§2) and the catalog row the mint writes cites it, and a stage quotes only from a pin, with an unpinned source dispatched before the artifact is accepted. D1's correctness does not rest on it (D2 and L-χ carry that), so the pin changes no shape. The audit fetched the same bytes (SHA-256 `d6b3d5f1…710c5`, matching) and found §6.6.2, *Global invertibility*, opening on p. 103, with the seed, the leap of distance 2, Proposition 6.3 on p. 104, and *"is inherently sequential"* |
| 12 | The Tier O read of KeccakTools' source | reported; it decides nothing here | §2's disclosure. Nothing here rests on it; whether a `records/` row is owed is the author's to say, and this run writes none. ⚑ 2026-10-14, design audit: a row is owed, and writing it is clerical. A breach of a settled decision is a fact about the tree's provenance, CP-05 is the precedent for recording a reading-policy fact in `records/crypto-primitives.md`, and this draft is the only place the fact sits today. The row's text is in §7. Whether the breach changes anything is still the author's |
| 13 | `eq` at `Bits` | RESOLVED, not used | every compare runs through `bits->i64` and `=i`, per lane, so nothing here waits on `records/author-calls.md:739` |
| 14 | Byte order | RESOLVED, not met | the fixture's records and the pin are lanes as 64-bit hex words (the form at KECCAKIV1600:61-66), read by E248 step 2's word parser, so no state is loaded from bytes and nothing waits on `crypto-primitives/K67` |
| 15 | The output route under PRB-118 | RESOLVED | the rows read the fixture's record file through `gj-read-path` (E205 §3, `:136`) and add no stdout capture. Each law row is one row over its whole domain whose failing reason carries the count of failures and the first failing index, never a state, so an inverse mutant judge prints about ten lines; 1600 failing states printed whole would be about 680 KB, PRB-118's size class |
| 16 | Inverse mutants | RESOLVED, mutant judges in a reduced mode | `tools/test/gate-judge.sh:90-98` builds each over a scratch `lib/` with one edit; `e208_floor_judge.chiral:34-39` bakes its lines without `mode full`, so it runs this row's rows alone, reads the base fixture's record file and runs no fixture and no mutant. Each red set pinned whole, with the survivor guard (`prog/gate-shamir.chiral:649`). ⚑ 2026-10-14, design audit: under row 9's E2 the reduced mode also runs the base apply child once, on its own `P⁻¹` output, so RT′24 and RT′12 see the mutant; it still runs no fixture and no mutant |
| 17 | The non-judge importer refusal | DEFERRED, `enforcement/N53`, `N54` | `:674`; `docs/arcs/enforcement-arc.md:607-608`. Until they land, the refusal holds by review and by C1's kind of closure row only |

### The interface

| name | type | what |
|---|---|---|
| `KStep` | `(data KStep () (ks-theta) (ks-rho) (ks-pi) (ks-chi) (ks-iota))` | the step a state last went through; `ks-iota` also marks a round boundary |
| `KiSt` | 25 fields of `Bits 64`, named by coordinate | the state |
| `Out` | `(data Out ((s KStep)) (ki-out (st KiSt)))` | a state indexed by its step |
| `IvNr` | `(data IvNr () (iv12) (iv24))` | the round count, `:671`'s form |
| `RcTab` | 24 fields of `Bits 64` | the round constants, from the pin |
| `ki-read` | `(-> (w s KStep) (=> Str (List (Bits 64)) (Maybe (Out s))))` | a record's tag and 25 lanes; `some` only at its own step |
| `ki-rc-tab` | `(=> (List (Bits 64)) (Maybe RcTab))` | exactly 24 words |
| `ki-iota-inv` | `(=> (Out ks-iota) (Bits 64) (Out ks-chi))` | XOR into lane (0, 0) |
| `ki-chi-inv` | `(=> (Out ks-chi) (Out ks-pi))` | D1, six leaps per plane |
| `ki-pi-inv` | `(=> (Out ks-pi) (Out ks-rho))` | `M⁻¹` |
| `ki-rho-inv` | `(=> (Out ks-rho) (Out ks-theta))` | 24 `rotr` and the origin, literal counts |
| `ki-theta-inv` | `(=> (Out ks-theta) (Out ks-iota))` | C3, seven factors |
| `ki-round-inv` | `(=> (Out ks-iota) (Bits 64) (Out ks-iota))` | the composition, one order only |
| `ki-perm-inv` | `(-> (w k IvNr) (=> RcTab (Out ks-iota) (Out ks-iota)))` | rounds 23 down to 12 or 0 |
| `ki-st` | `(-> (0 s KStep) (=> (Out s) KiSt))` | the state, generic in the erased step |
| `ki-diff` | `(=> KiSt KiSt I64)` | lanes that differ, through `bits->i64` and `=i` |

### The gate rows, in phase 38's judge

Each reads E205's fixture records through the record file; the expected side is
the input state, under `pv-meaning` on check 7's citation, and the constants
under `pv-fixed` on the pin.

| row | domain | law |
|---|---|---|
| L-θ | check 6's 1600 unit states | `θ⁻¹(θ(e)) = e`. With θ⁻¹ linear by form, the basis fixes it exactly |
| L-ρ | check 4's 1600 unit states | `ρ⁻¹(ρ(e)) = e` |
| L-π | check 3's marker state | `π⁻¹(π(m)) = m` |
| L-χ | check 2's states over the 32 row values | `χ⁻¹(χ(s)) = s` |
| L-ι | check 5's state at each of the 24 rounds | `ι⁻¹(ι(s, ir), RC[ir]) = s`, the constant read from the pin |
| RT24, RT12 | every sample the fixture prints at each count | `P⁻¹(P(s)) = s`; by Fork E it is also `P(P⁻¹(t)) = t` at `t = P(s)` ⚑ 2026-10-14, design audit: at `t = P(s)` that is `P` applied to both sides and holds with no bijection; the clause is dropped, and RT′ runs the reverse equation |
| RT′24, RT′12 | every sample `t` the fixture prints at each count | `P(P⁻¹(t)) = t`, `P⁻¹(t)` computed in the judge and `P` applied by the apply child (row 9), read back through `gj-read-path`. Added by the design audit, 2026-10-14 |

**What the rows cannot see**, Rule 1's common mode: the `Bits` lowering is
shared by both legs, so `rotl` and `rotr` swapped together pass every law here.
E247's B5 (`rotl x 1` against `rotr x 1`, `docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:280`)
and check 1's 240 dumps convict that, and nothing here claims to.

### The mutants

Each is one edit of this module in a scratch `lib/`, a mutant judge built over
it. The red sets were measured on the scratch model; no build exists to run them on.
⚑ 2026-10-14, design audit: every red set below is **`unmeasured`** on the
module. A scratch model is a third program, so its red sets are predictions.
What the models ran: each of C3's seven factors dropped alone turns L-θ red
(this run's and the audit's), and five leaps in place of six err on 4 of χ's 32
row values (the audit's). No model ran MI1, MI2, MI5, MI6 or any RT or RT′ row.
The SPEC pins each set at build. RT′24 and RT′12 join every set, since each
mutant changes `P⁻¹` on the samples.

| mutant | edit | red set |
|---|---|---|
| MI1 | ρ⁻¹ at lane (1, 0) rotating the forward way, `rotr` to `rotl` (check 7's first) | L-ρ, RT24, RT12, RT′24, RT′12, unmeasured |
| MI2 | the permutation inverse running its rounds in forward order (check 7's second) | RT24, RT12, RT′24, RT′12, unmeasured |
| MI3 | θ⁻¹ without its first factor | L-θ (model), RT24, RT12, RT′24, RT′12, unmeasured |
| MI4 | χ⁻¹ with five leaps in place of six | L-χ (model), RT24, RT12, RT′24, RT′12, unmeasured |
| MI5 | π⁻¹ as the forward matrix | L-π, RT24, RT12, RT′24, RT′12, unmeasured |
| MI6 | ι⁻¹ adding its constant to lane (1, 0) | L-ι, RT24, RT12, RT′24, RT′12, unmeasured |

MI3 to MI6 are not check 7's: they make each law row falsifiable, as
`docs/banks/verification.md:95-96` asks of every row. Every one of the seven
factors, dropped alone, turns L-θ red on the model.

### Cost, in this tree's terms

Per call, at `Bits 64`, counted from the constructions: θ⁻¹ 120 `bxor` and 35
`rotl` (θ: 50 and 5); χ⁻¹ 30 each of `bnot`, `band` and `bxor` (χ: 25 each);
ρ⁻¹ 24 `rotr` at literal counts (ρ: 24 `rotl` and E205's 300 `rho-walk` frames
a round, §6 fix 3); π⁻¹ none; ι⁻¹ one `bxor` and no LFSR. A round inverse is
about 270 operations against the forward's 155, and the permutation inverse
6,480 at 24 rounds. The rows' work in the judge: L-θ about 248,000 operations
over the unit states and L-ρ about 38,400, besides parsing 3,200 records of 25
lanes. No `Bits` code runs in the tree yet, so no wall time is measured; the SPEC
records each row's wall time beside it and sets no bar, as E205 steps 2 and 3
do.

## 6. The mint packet

- **Elements:** one. The module, its rows in phase 38's judge and its six mutant
  judges constrain each other (the rows read the module's interface, the
  mutants edit it), so one element covers them. E205 step 5 keeps the fixture's
  records the rows read (each tagged by its step, the input beside the output,
  the samples at 24 and 12) and is re-specced against this element's SPEC, as
  E205 §6 already states.
- **Band:** `UNASSIGNED`. The arc holds no block, so it takes the next free
  number tree-wide at mint.
- **Catalog row:**
  `| E<NN> | **The Keccak-p[1600] inverse steps, test-side and typed by the step they undo.** evidence/keccak-inv, importing the preludes alone and no crypto module, under records/author-calls.md:674: a 25-lane Bits 64 state of its own, a state indexed by the step that produced it, and θ⁻¹, ρ⁻¹, π⁻¹, χ⁻¹ and ι⁻¹ each from that step's output to its predecessor's, so a misordered round inverse or a mispaired judge is refused at load; θ⁻¹ as KECCAKREF's 1 + ȳQ with (1 + x + x⁴z)⁻¹ evaluated as seven sparse factors, χ⁻¹ as Daemen's leap in six steps a plane, ρ⁻¹ at 25 literal counts, ι⁻¹ with the constants read from the pin; the round and permutation inverses at 12 and 24. Phase 38's judge runs each inverse after its forward step on that step's domain and P⁻¹ ∘ P on the samples, and P ∘ P⁻¹ on the same samples through an apply child that imports the permutation and not this module, with six mutant judges | tool | OURS | Not built | KECCAKREF §2.3.2.1 and the step inverses (:507-536, :617, :676); DAEMEN95:5035-5036, :5050, :5071-5072 (FD-138); KECCAKIV1600 round constants | SH |`
  ⚑ 2026-10-14, design audit: the row above carries row 9's E2. *"Daemen 1995
  §6.6.2 (unpinned)"* is replaced by the pin's key before the mint runs (row 11).
- **Ledger row:**
  `| E<NN> | keccak-inv | design | the Keccak-p[1600] inverse steps, test-side under :674: a step-indexed state, the five inverses each typed from its step's output to its predecessor's, the round and permutation inverses at 12 and 24, the constants from the pin, check 7's law rows, both round-trip equations (the reverse through an apply child) and six mutant judges in phase 38 | E205, E208, E243, E245, E247, E248 | SH |`
- **Size:** one new module, about 250 lines: the types and helpers about 60,
  θ⁻¹ about 70 (seven factors at five lanes and the parity), ρ⁻¹ about 30 (25
  literal sites), χ⁻¹ about 25, π⁻¹ about 15, the constant table and selector
  about 30, the round and permutation inverses about 20. The basis is E205's own
  estimates for the forward steps, about 220 module lines (steps 2 to 4), with
  θ⁻¹ at about three times θ. Phase 38's judge gains about 150 lines for seven
  rows and six mutant rows, against step 5's estimate of about 200
  (E205 SPEC `:218`), and `tools/test/keccak-p.sh` about 20 for six mutant
  judges and the baked reduced mode. Three files. ⚑ 2026-10-14, design audit,
  row 9's E2: four files. The apply child, a new sample under
  `tools/test/samples/`, about 40 lines; the front end gains about 20 for its
  `$CC` build and baked path; the judge gains RT′24 and RT′12 and one `gj-run`.
  The apply child imports `crypto/keccak-p`, so it waits where the fixture does,
  on E205 step 4.
- **Waits on:** E245 (the type, the operations under decision 6's names after
  step 2c, the views), E247 step 2 (their lowering at 64), E248 steps 2 and 4
  (the word parsers and `pin-open`), E243 (its gate, so the step index's
  lowering stays measured), and E205 steps 2 to 4 for the records its rows read.
  E208 is built.
- **Owed outside this packet:** a `revisit` of check 7 at
  `docs/arcs/crypto-primitives-arc.md:1054-1058` against row 9 (its *Run*
  line's second equation and its *Against* line's *"χ⁻¹ check 2's table"*,
  which reads as the table the law row checks); E205 step 5's re-spec
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207-219`); the
  thesis pin and its `FD` row (row 11); `enforcement/N53` and `N54` (row 17).
  ⚑ 2026-10-14, design audit: under row 9's E2 the check 7 revisit owes no
  *Run* line change; what remains is its *Against* line's *"χ⁻¹ check 2's
  table"*, which D1 meets as a function, L-χ fixing it on all 32 values, and a
  revisit may reword. The thesis pin moves before the mint. Added: the
  `records/crypto-primitives.md` row for row 12's read (§7).
- **Related:** [[arcs/crypto-primitives-arc]], [[records/author-calls]],
  [[banks/verification]], `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md`.

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, over `python3 tools/pack/pack.py
crypto-primitives/K72 --audit design` at `ef0e604d`. **Verdict: PASS on the
charter, with no author-tier FLAG. The mint waits on owed research,** the
thesis pin and its `FD` row (row 11), and it did not run. The roster row stays
`designed`. Every fix is a ⚑ appended to the line it corrects, except three
that are edited in place: the mutant table's red sets, the E2 clause in the
catalog and ledger rows, and the new RT′ row.

**Check 1, citation truth.** Opened on their claims: KECCAKREF:151, :160,
:167, :175, :189, :200, :201, :205, :210, :214, :372-373, :507-536, :539,
:617, :676, :2244 and :2538; KECCAKIV1600:3, :26, :30-31, :54 and :61-66;
`records/author-calls.md:671`, `:674` and `:739`;
`docs/arcs/crypto-primitives-arc.md:1036-1058`, `:1346` and `:1407`;
`docs/banks/verification.md:95-96`; `docs/definitions/testing-floors.md:108-113`;
`lib/evidence/gate-judge.chiral:87`, `:154`, `:222`, `:237` and `:374`;
`tools/test/gate-judge.sh:88-98`; `tools/test/samples/e208_floor_judge.chiral:34-39`;
`docs/arcs/parts/enforcement-N10.md:222`; `docs/arcs/enforcement-arc.md:607-608`;
`records/lenses/problems.md:1658`; `records/lenses/gaps.md:405` and `:439`;
`records/lenses/unspoken.md:759`; `docs/elements/ledger.md:479` and `:496`;
`lib/protocol/grid.chiral:131`; `docs/arcs/parts/crypto-primitives-K66.md:236`
and `:239`; `docs/arcs/parts/crypto-primitives-K2.md:450`; the E245 SPEC at
`:163` and `:370`, the E247 SPEC at `:280`, the E248 SPEC at `:128-133` and
`:211`; `lib/evidence/pin-text.chiral:14-15`; `prog/gate-shamir.chiral:649`;
`records/findings.md:1832`; `docs/decisions/decision-inspiration-policy.md:149`.
Four fixes. `:739` was `dissolved` to (b3) at `83d56a3f`, before this design's
commit, and §2 read it open. `enforcement-arc.md:607-608` do not name the
non-judge importer refusal; `:674` owes it with them, and §2 says so now.
E243's rung is the ledger's `design`, and §2 now says its gate is uncommitted
in this tree. Row 9 read `verification.md:95-96` as saying that a row sharing
its mutants adds no evidence, and the lines say only that a row names a mutant
that is run.

**Check 2, phantom feature.** None. `lib/`, `prog/` and `tools/` hold no
`theta-inv`, `chi-inv`, `rho-inv`, `pi-inv` or `keccak-inv`. `lib/evidence/`
holds nine modules and none computes a Keccak step. No bank names the concept.

**Check 3, shape honesty.** Forks A to E list distinct shapes, and the three
settled points each carry their citation. Three results re-derived on the
audit's own model, a script file in the run's scratch written from KECCAKREF
alone, removed with the scratch:
- **θ⁻¹ as `p⁹⁵⁹`.** The unit group of
  `GF(2)[x,z]/⟨1 + x⁵, 1 + z⁶⁴⟩ ≅ A × GF(16)[u]/(u⁶⁴)`, with `A` the local ring
  `GF(2)[u]/(u⁶⁴)` and `u = 1 + z`, has exponent `lcm(64, 15) = 960`. `p` is a
  unit: it is 1 at `x = z = 1`, and `1 + ω` with `ω` in `GF(4)` at `z = 1` and
  `x` a fifth root of unity. Measured: `p · p⁹⁵⁹ = 1`; `p`'s order is 192, so
  `p⁻¹ = p¹⁹¹` as well, the same seven factors; the factors at `k ≥ 6`
  multiply to `1 + x² + x³`; the product of the seven equals `p⁹⁵⁹`;
  `Q = (x + x⁴z) p⁻¹ = 1 + p⁻¹` has 170 terms and no constant, equal to `Q`
  by KECCAKREF:532-536's route, extended Euclid mod `1 + t³²⁰` mapped back
  through `t = x⁻²z`; the lane evaluation counts 120 `bxor` and 35 `rotl` a
  call, as §5 states; θ⁻¹ ∘ θ is the identity on all 1600 unit states, and both
  compositions on 200 random states; each factor dropped alone turns L-θ red.
- **χ⁻¹ as D1.** χ is a bijection on the 32 row values, D1 inverts it on all
  32 both ways, D2 inverts it on all 32, and five leaps err on 4 of the 32.
  The schedule's correctness is now argued in Fork D, from D2.
- **π⁻¹.** `M⁻¹ = [[1, 3], [1, 0]]` over GF(5) (det `M` = 3, inverse 2), and
  the rebuild row 5 states inverts π both ways on a random state.

**Check 4, decision discipline.** One defect, fixed. Row 9 was RESOLVED E4
against the settled text it serves. Check 7's *Run* line runs
`P⁻¹(P(s)) = s` and `P(P⁻¹(s)) = s` (`docs/arcs/crypto-primitives-arc.md:1055`).
`:674` rules the inverses' home, their typing, a law row per step and *"then
the round trip"*. It names check 7's round trip without restating it, and
reading it as permission to drop half the check stretches a quote past its
subject. Nothing else amends the line. So both equations run, and the
design's own priced fallback, E2, is the answer. The bijection argument holds
as algebra, and it does not replace a run, because its premises, linear and
row-local *by form*, are properties of the source that only review checks.
Under E2 the RT rows lose a tautological clause, RT′24 and RT′12 join the
gate, the mutant judges' reduced mode runs the apply child once, the size is
four files, and no revisit of the *Run* line is owed. Rows 10 and 17 defer to
roster rows that exist, `K68` and `N53` and `N54`, as `K63` and `K64` defer
to `K19`. Row 11 now reads as owed before the mint. Row 12 now reads as owing
a record, which is clerical; the breach's consequences stay the author's.

**Check 5, mint packet.** The band reads `UNASSIGNED`, and the arc holds none.
The catalog row has the catalog's cells and the ledger row the ledger's.
`keccak-inv` is a fresh slug, and every `E#` it names is minted: E205, E208,
E243, E245, E247, E248. One element holds, since the module, its rows and its
mutants constrain each other. The catalog and ledger rows now carry E2. The
catalog row's *"(unpinned)"* gives way to the pin's key before the mint.

**The questions put to this audit.**
1. *The bijection argument.* Answered in check 4: E2.
2. *θ⁻¹ as `p⁹⁵⁹`.* Holds; check 3. The order is 192, which divides 960.
3. *χ⁻¹.* Inverts χ on all 32 row values; check 3.
4. *The inspiration policy.* Every construction is stated by a pinned paper or
   derived in full here: ρ⁻¹ at KECCAKREF:676, π⁻¹ at :617, θ⁻¹'s object at
   :507-536, χ⁻¹'s leap at the thesis's §6.6.2 by way of KECCAKREF:372, and ι⁻¹
   as an XOR. Two evaluations come from no paper: C3's seven factors and D1's
   fixed schedule. §2's disclosure said everything came from the papers, and
   now names both. Each is derived in full in this file, and both were
   re-derived here without KeccakTools, which this audit did not fetch or read.
   Whether either matches the read source is unknown, since finding out would
   take a second read. The disclosure is adequate as a disclosure, and a
   record is owed, because a draft design is rewritten and a record is not.
   The text to append to `records/crypto-primitives.md` as its next CP row:

   > ### CP-<next> the K72 design run read KeccakTools' implementation source, a Tier O object, before it checked the reading policy
   >
   > - state:    FIXED
   > - claim:    `docs/decisions/decision-inspiration-policy.md:149` places *"any third-party implementation source"* at Tier O, run and never read, and FD-60 (`records/findings.md:1832`) records KeccakTools' licence as none declared, its survey having opened no source file.
   > - measured: **2026-10-14.** The `element-design` run on `crypto-primitives/K72` (`ef0e604d`) fetched and read KeccakTools' `Sources/Keccak-f.h` and `Sources/Keccak-f.cpp` at commit `3473478b`, which hold an inverse of each Keccak-f step, before it checked the policy's crypto table. It deleted both from its scratch and disclosed the read in the design's §2. The design audit did not fetch or read KeccakTools. It found each chosen construction stated by a pinned paper or derived in full in the design: ρ⁻¹ at KECCAKREF:676, π⁻¹ at KECCAKREF:617, θ⁻¹'s object at KECCAKREF:507-536, χ⁻¹'s leap at Daemen 1995 §6.6.2 (cited at KECCAKREF:372), ι⁻¹ as an XOR. Two evaluations are the design's own and no paper states them, θ⁻¹'s `p⁻¹` as seven sparse factors and χ⁻¹'s fixed six-leap schedule from the guess `x = y`. The audit re-derived both on a model of its own. Whether either matches the read source is unknown, since checking would be a second read.
   > - evidence: `docs/arcs/parts/crypto-primitives-K72.md` §2, §4 Forks C and D, §5 rows 7, 8 and 12, §7; `docs/decisions/decision-inspiration-policy.md:149`; `records/findings.md:1832`
   > - checked:  2026-10-14
   > - element:  `crypto-primitives/K72`, designed. The read is closed by deletion and re-derivation. Whether the two own evaluations need re-deriving by a run that never read the source is the author's.
5. *The thesis pin.* Owed before the mint; row 11.
6. *E243.* It is a wait, and it is stated: Fork A1's costs and §6's waits. Q1
   and Q6 lower only on a binary carrying E243's steps 1 and 2. Those steps are
   committed, its ledger rung is `design`, and its gate sits uncommitted in this
   tree, in another lane. A2 is unprobed, so the module has no typed fallback if
   E243 regresses.
7. *E205 step 5.* Consistent with the E205 SPEC's §6. Step 5 is not
   implement-ready, and §6 has it re-specced against this element's SPEC, the
   round trip, the inverse mutants as mutant judges and the PRB-118 route
   handed here (§6, *Owed outside this file*). §6 of this file keeps for E205
   the tagged records, the input beside the output, and the samples at 24 and
   12. E205's own text that the re-spec replaces: step 5's *Change* and *Size*
   lines, §4's check 7 row, and step 5's route for `P(P⁻¹(s))`, the fixture
   reading the judge's file, which E2 replaces with the apply child.
8. *Mutant red sets.* Marked `unmeasured` on the module, with what each model
   actually ran named.

**Prior art.** No new fork was opened, and no search was run past the
design's. The thesis was fetched once, to check §2's paraphrase and the
digest, and it is not pinned here.

**Owed outside this file.** The thesis pin and its `FD` row, before the mint;
then `pack.py crypto-primitives/K72 --mint`. The CP row above. A wording
revisit of check 7's *Against* line (`docs/arcs/crypto-primitives-arc.md:1056`),
*"χ⁻¹ check 2's table"*, which D1 meets as a function. E205 step 5's re-spec
against this element's SPEC, carrying E2's apply child.
