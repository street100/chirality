---
element: E205
slug: keccak-p-1600-nr-five
title: **Keccak-p[1600, nr] as five step primitives and the round over them**
design: arcs/parts/crypto-primitives-K2.md
status: audited
updated: 2026-10-14
---

# E205 SPEC: **Keccak-p[1600, nr] as five step primitives and the round over them**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K2.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

**E205 cannot be built today.** Its lane is `Bits 64`, a member of the
spelled-width family that `records/author-calls.md:626` rules and that no arc
has rostered, and four of the plan's six commits wait on that family. Commit 1
is built (`82f6ce0`) and complete by itself: the generators of ρ's offsets and ι's
LFSR bits, with their gate rows, in shell until step 1N ports them to the native form, which waits on `crypto-primitives/K24`.

- **After this runs:** `lib/crypto/keccak-p.chiral` holds Keccak-p[1600, nr] as
  a record of 25 named `Bits 64` lanes, five step defs θ, ρ, π, χ and ι each with
  its own signature, a round applying them in the published order, and a
  permutation whose round count admits 12 and 24 alone and runs the last `nr` of
  the 24 rounds. Phase 38's native judge `prog/gate-keccak-p.chiral`, fed by the front end `tools/test/keccak-p.sh`, runs checks 1 to 8 and 10(a)(b) of the
  arc's gate, and every mutant those checks name turns its row red. ⚑ 2026-10-14, CP-39: this named the shell script as the gate; `records/author-calls.md:546`, `:547` and `:698` make every gate native, and E208's floor is live (`638e264`).
- **Chosen shape:** Shape A, the design's §5 call
  (`docs/arcs/parts/crypto-primitives-K2.md:328-329`), as restated at one width
  in §One width (`:439-478`): one state record with no width index, five
  top-level step defs, the round count the module's one type index. ρ's offsets
  and ι's constants come from their formulas by total functions (`:454-459`).
- **The session's readings this SPEC rests on, for the author's veto**
  (`records/author-calls.md:661`, `ruled` on the small members; these two
  readings are the session's): the module carries no width index and a lane is
  64 bits; bijectivity over every state is shown by no check, the limit
  `records/lenses/limits.md` LIM-24 names.
- **Non-goals:** the byte-wide form (`crypto-primitives/K51`), the state updated
  in place (`K52`), a narrow-word target (`K53`), the representation registry
  (`K14`), a second, bit-indexed form of the permutation (unbuilt, `records/author-calls.md:702`), the law gate
  (`K16`), the vector tier as declared data (`K24`), the allocation cost the
  design measured (`K20`), a fused round (a composition owing a proof of
  equality under `records/author-calls.md:621`), the secrecy label and grades
  (`records/author-calls.md:626` expansion 4, `:660`), and every mode over the
  permutation (`K4`, `K19`). No inverse step ships in the module.

## 2. What the code forces

Measured 2026-10-03 at `f580d31`. Every probe below is a scratch file compiled
with `bin/chirality compile <file> -o <elf>` and run, and every scratch file is
removed.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the lane | `Bits 64` (`docs/arcs/parts/crypto-primitives-K2.md:452`) | no `Bits` type anywhere under `lib/` (`grep -rn Bits lib` returns nothing). The integer is `I64` and the `Op` sum holds sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`). No roster row in any arc builds the family: `docs/arcs/crypto-primitives-arc.md` is the one arc naming `Bits n`, and no row there builds it | constrains: commits 2 to 5 wait on the family's row |
| `I64` at the top bit | the design's probes used `I64` lanes and kept them out of the signature (`:452`) | measured, probe A below: logical and arithmetic right shift, left shift, XOR and a two-shift rotate are each correct on a word whose top bit is set, with runtime operands and with literal ones | agrees as a fact. The module stays on `Bits 64`, since the design rules the `I64` lane out |
| the rotate | the module calls the rotate at `Bits 64`, its owner open (`:364`, `records/author-calls.md:668`) | no rotate constructor (`lib/prelude/prelude.chiral:36-39`). The two-shift idiom on `I64` returns its input at offset 0 with a runtime count (probe A), because the count is masked before the shift, which the design measured at `docs/arcs/parts/crypto-primitives-K2.md:177-190` | constrains: commit 3 waits on `records/author-calls.md:668` |
| the state record | 25 named lanes, no array (`docs/arcs/parts/crypto-primitives-K2.md:450`) | the precedent is sixteen fields (`lib/crypto/chacha.chiral:42-45`). Probe C builds a 25-field record, destructures it, rebuilds it in a fixed reindexing, and lowers | agrees |
| the round count's carrier | as amended under `records/author-calls.md:671` (CP-15): one binder that is both index and value, `(w k Nr)` over `(data Nr () (n12) (n24))`, the round window a two-arm case on it (`:450`, `:471`). Drafted against the earlier text, one type index with a runtime witness beside it on the two-part shape of `region-open` (`:267-272`, `lib/memory/mem-region.chiral:27-28`); the translation still puts it at quantity 0 and derives the first round from it at build (`docs/translations/keccak-p.md:209-210`) | probe B: a quantity-0 index over a two-constructor sum checks, lowers and refuses a mismatched index; a body that cases on it is refused with "linear binder usage mismatch" (`lib/typing/diag.chiral:366`). So the separate witness carries no tie to the index, and a 12-round index beside a 24-round witness type-checks. A quantity-ω binder over the same sum is both index and value, with the precedent `(w n I64)` at `lib/protocol/grid.chiral:131`. No pass evaluates a body at build: `specialize` is built and unadopted (`docs/definitions/status-ledger.md:212`) | agrees with the amended design: the quantity-ω binder is the form `records/author-calls.md:671` rules, and commit 4 writes the window as a two-arm case on it |
| ι's round index | ι takes the round index as published (`:454-459`) | probe D: `(refine I64 (>= 0) (< 24))` is proven under a loop guarded `(<i i 24)` and `(<=i 0 i)`, and refused with "cannot prove refinement" (`lib/typing/diag.chiral:456`) when the lower guard is dropped | constrains: the round loop carries both guards |
| the constants' evaluation site | total functions; who evaluates them waits on `records/author-calls.md:629` (`:459`) | no pass evaluates a total function early (the row above). The module evaluates them at run time until one does | constrains: the functions are the source under either answer, and only the call site moves |
| the build rule | no file in the compiler's closure imports `crypto/` (`:419-423`) | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0. The one importer of `crypto/` is `lib/crypto/poly1305.chiral:17` | agrees: no generations are owed |
| the gate harness | a new gate beside `tools/test/crypto.sh` | the fixture prints and bash asserts (`tools/test/crypto.sh:13-16`); a mutant is a `sed` over a scratch `lib/` copy, since the compiler-rebuild harness scores a module outside the closure as inert (`:55-61`); `build_raw` at `:226-234` compiles and runs a fixture against a given `lib/`. The pin `KECCAKIV1600` is tracked, `grep -c '^After '` on it returns 240, and each `After` line is followed by the state as five lines of five 64-bit words in hex | agrees ⚑ 2026-10-14, CP-39: this row measured the shell harness at `f580d31`, before E208. The harness is now E208's floor, and §3 gives its form. A scratch native probe under `bin/chirality run` read the compiler's closure blob, 904,072 bytes, through `gj-read-path` and counted 23 `(module ` and 0 `(module crypto/` in 0.36 s wall, the counts `grep` gives, so C1 is writable as a judge row |
| printing a lane | the gate prints lanes | `i64->str` faults on the minimum `I64` (`records/lenses/problems.md:1094`, PRB-78), and a lane takes that value. Probe A's nibble printer, `(band (shr v (* 4 i)) 15)` per digit, prints `8000000000000000` | constrains: the fixture prints lanes by nibble and never calls `i64->str` on one |
| building a lane in the fixture | the fixture builds input states | a hex literal does not lex (`lib/crypto/chacha.chiral:18`), and `records/author-calls.md:626` admits `0x` with a `Bits` width. The `I64` views of `Bits n` are named operations under `:626` | constrains: the fixture needs a `Bits 64` literal or an `I64`-to-`Bits 64` view from the family's row |

**Probe A, top bit on `I64`.** A def `rt` adds 0 to its argument so no
operand reaches an operation as a literal; `x` is `(rt (- 0 9223372034707259384))`,
the word `0x8000000080008008`. Output, hex by nibble:

```
x          8000000080008008
shr x 1    4000000040004004
sar x 1    c000000040004004
shl x 1    0000000100010010
bxor x 1   8000000080008009
shr x 63   0000000000000001
sar x 63   ffffffffffffffff
shl 1 63   8000000000000000
shr, sar on the literal: 4000000040004004, c000000040004004
rotl x 1   0000000100010011
rotl x 0   8000000080008008
rotl x 44  0800880000000800
rotl x 63  4000000040004004
```

`rotl` is `(bor (shl v n) (shr v (- 64 n)))` with `n` passed through `rt`.
`fold-prim` folds `+ - * / %` alone (`lib/lowering/upper/optimize.chiral:60-67`),
so the literal rows ran through the emitted shift as well.

**Probe B, the round count's carrier.** Each file declares
`(data Nr () (n12) (n24))` and `(data St ((k Nr)) (st (a I64)))`.

| form | result |
|---|---|
| `(-> (0 k Nr) (=> I64 I64))`, called `(perm n12 5)` | checks, lowers, prints 6 |
| `(-> (0 k Nr) (-> (St k) (St k)))`, called at `n24` | checks, lowers, prints 42 |
| `(-> (St n12) (St n24))` as the identity | refused, "type mismatch" |
| a `(St n12)` passed where `n24` is named | refused, "type mismatch" |
| a quantity-0 `k` cased on in the body | refused, "linear binder usage mismatch" |
| `(-> (w k Nr) (-> (St k) (St k)))`, body adds `12` for `n12` and `0` for `n24` | checks, lowers, prints 112 and 100 |
| the quantity-ω form handed a `(St n12)` at `n24` | refused, "type mismatch" |
| `(0 k (refine I64 (>= 12) (<= 24) (!= 13) … (!= 23)))`, called at 12 and 24 | checks, lowers |
| the same, called at 13, at 25, or at the runtime `n` | refused, "cannot prove refinement" |
| `(+ 1 true)`, the negative control | refused, "true checked against a non-data type" |

A refinement lowers as its base (`lib/lowering/compile-front.chiral:69`), so an
erased refinement also leaves the body nothing to read. The record-of-functions
gap at `lib/lowering/upper/specialize-singleton.chiral:99-118` is reached by
none of these forms, since no index sits on a record holding functions.

**Probe C, the 25-lane record.** A record of 25 `I64` fields, a def rebuilding it
with field `i` read from field `(7i + 3) mod 25`, run once and 25 times; both
print 211003, the value the reindexing predicts.

**Probe D, ι's index.** `(def at (-> (refine I64 (>= 0) (< 24)) I64) …)` called
from a loop from 12 under both guards prints 420; with `(<=i 0 i)` removed the
file is refused.

- **Constraints carried into §3:** the module's build follows the family's row;
  ρ and θ follow `:668`; the round count is the binder `:671` rules; the round loop
  guards its index on both sides; the fixture prints by nibble and builds lanes
  through the family's literal or view.
- **Refusals:** none. The live code admits Shape A and every form it names.

## 3. Change plan (ordered, commit-sized)

Every commit touches `lib/crypto/keccak-p.chiral`, outside the compiler's
closure (§2), so `docs/definitions/working-discipline.md`'s generations clause
does not reach it: no compiler is rebuilt and none is promoted. Each commit
re-runs the closure check of §2 and expects 0. Each commit's gate rows land with
it, in phase 38's one native gate: K16's Shape A forbids a second gate over this module (`docs/arcs/parts/crypto-primitives-K16.md:183-186`). The front end `tools/test/keccak-p.sh` builds and never judges. It builds the fixture `tools/test/samples/e205_keccak_p_fixture.chiral` with `$CC` through `chirality_blob_file` (`tools/test/gate-judge.sh:56-62`), each module mutant as that fixture over a scratch `lib/` with one `edit` (`:45-54`, `:88-98`), the compiler's closure blob for C1, and the judge `prog/gate-keccak-p.chiral` with `judge_build` (`tools/test/judge.sh:41-48`), which it runs last with its inputs as `<key> <path>` lines on stdin (`tools/test/gate-judge.sh:128-132`). It holds no `timeout`, no `2>file` and no `sha256sum`.
The judge is a raw entry module (`records/author-calls.md:698`), entry `gate-keccak-p-main`, importing `evidence/gate-judge` and `evidence/expect` and never `crypto/keccak-p` (`docs/arcs/parts/enforcement-N10.md:222`), with no `extern` and no `porttype`. Each child runs through `gj-run` under a written `Deadline` with its four arms kept apart, rows are `gj-row` or `ex-has`, and the module ends in `gj-tally` (`tools/test/samples/e208_floor_judge.chiral:46-47`, `:86-89`, `:538`). K16's law rows, checks 2 to 8 (`docs/arcs/parts/crypto-primitives-K16.md:208`), compute each expected side in the judge from its KECCAKREF formula under `pv-meaning` and read the module only through the fixture's output (`docs/arcs/parts/crypto-primitives-K16.md:217`). A row that reads a pin reads it through K24's `pin-open` and pin reader under `pv-fixed`, so it waits on `crypto-primitives/K24` (`docs/decisions/decision-pin-digest.md:63`): step 1N's P1, G1 and G3, and checks 1, 10(a) and 10(b) at step 4.
Fixed sample states are `Bits 64` constants written once in the fixture source, so a run is reproducible and the fixture holds no RNG. The judge reads each sample back from the fixture's output and holds no copy, since a child runs with no argument to receive one (`lib/evidence/gate-judge.chiral:135-136`). No pin holds them, so no sample row waits on K24. ⚑ 2026-10-14, CP-39: this ran each mutant by `sed` in `tools/test/crypto.sh:55-61`'s scratch `lib/` and drew the samples from bash, `sha256sum` over a counter; `records/author-calls.md:546`, `:547` and `:698` make every gate native, and E208's floor is live (`638e264`).

### Step 1: the public-constant generators. Waits on nothing. Built, `82f6ce0`
- **Target:** new `lib/crypto/keccak-p.chiral`, `(module crypto/keccak-p (cat A) (alt upper))`
  on `lib/crypto/chacha.chiral:15`'s form; new `tools/test/keccak-p.sh`; one
  `run_phase 38` line in `tools/test/run-tests.sh`: 37 is the last registered
  (`:389`), 34 is claimed by `tools/test/shape-census.sh:2-3` and 35 by
  `docs/elements/specs/E202-result-one-carrier-polymorphic-payload-SPEC.md:154`.
- **Change:** `rho-off`, the offset of lane `(x, y)` from the generating formula
  KECCAKREF:176 "r : a[x][y][z] ←a[x][y][z −(t + 1)(t + 2)/2]," with
  KECCAKREF:177 "with t satisfying 0 ≤t < 24 and" `(x, y)` the image of `(1, 0)`
  under the matrix of rows `(0 1)` and `(2 3)` over GF(5) applied `t` times, and
  the origin's KECCAKREF:188 "or t = −1 if x = y = 0,", reduced
  KECCAKREF:677 "modulo the lane length." at 64, returning an `I64` rotation
  amount. `rc-bit`, the LFSR output of KECCAKREF:210 "xt mod x8 + x6 + x5 + x4 + 1",
  returning 0 or 1. Both total over their finite domain. Gate rows: the 25
  offsets against KECCAKIV1600:28 "+++ The rho offsets +++" through
  KECCAKIV1600:54 "RhoOffset[4][4] = 14", and pairwise distinct; the seven bits
  KECCAKREF:205 "RC[ir][0][0][2j −1] =rc[j + 7ir] for all0 ≤j ≤ℓ," places in
  each of the 24 constants, against the bits of KECCAKIV1600:3 "RC[00][0][0] = 0000000000000001"
  through KECCAKIV1600:26 "RC[23][0][0] = 8000000080008008" at those positions.
  Mutants: one offset changed, and two offsets made equal (check 4's); the LFSR
  read at an index shifted by one (check 5's).
- **Size:** S, about 60 module lines and 120 gate lines. **Open call it meets:** who evaluates these, `records/author-calls.md:629`. The module evaluates them here, and a later answer moves the call site and keeps the function.

### Step 1N: phase 38 ported to the native form. Waits on E248 (from `crypto-primitives/K24`), and through it on E245 and E247
- **Target, change, size and wait.** `tools/test/keccak-p.sh` rewritten as the front end this section's opening gives, its heredoc fixture moved to `tools/test/samples/e205_keccak_p_fixture.chiral`, and new `prog/gate-keccak-p.chiral`. The `run_phase 38` line (`tools/test/run-tests.sh:395`) stays as it is, since `enforcement/N39` keeps a ported gate's phase number (`docs/arcs/enforcement-arc.md:593`), and the module is untouched. Step 1's rows become judge rows with the same names and reach. P1 checks the pin's digest against its `.meta` through K24's `pin-open`, and its 24 `RC` and 25 `RhoOffset` lines. C1 checks that the compiler's closure blob, which the front end resolves, holds no `(module crypto/` (§2's harness row). G1 and G3 compare against the pin lines step 1 quotes, read through K24's reader under `pv-fixed`. G2, distinctness, is `pv-meaning` on check 4's citation (`docs/arcs/crypto-primitives-arc.md:1038`). M1 to M3 keep their edits (`tools/test/keccak-p.sh:211-216`), and each is a mutant fixture handed in with its base and edited source, its whole red set pinned. Size S, about 40 front-end lines and 200 judge lines. It waits on K24's SHA-256 and pin reader, one element under `docs/decisions/decision-pin-digest.md`. A port that drops P1 is option N, eliminated because this gate checks the digest today (`:63`). A native gate beside the shell one is the second gate K16's Shape A forbids, so the rows of steps 2 to 5 wait on this step. It is a step of its own: step 1 is built and its module does not change, and the wait on K24 is this step's alone. ⚑ 2026-10-14: the heading read *"Waits on `crypto-primitives/K24`"*; K24 minted as E248 (`0e58ae1`), its SHA-256 on `Bits 32`. P1's digest is carried in the judge, copied from the `.meta`, and handed to `pin-open` as its second argument (E248's Q12, `docs/arcs/parts/crypto-primitives-K24.md:216`); P1 reads no `.meta` at run time.

### Step 2: the state, π, χ and ι. Waits on the `Bits n` family's row and on step 1N
- **Target:** `lib/crypto/keccak-p.chiral`, new `St` and defs `pi`, `chi`,
  `iota`; the gate.
- **Change:** `St`, 25 fields of `Bits 64` named by coordinate, no index. `pi`
  rebuilds `St` reading each field from the lane the matrix of check 3 names
  (`docs/arcs/crypto-primitives-arc.md:1030`), with no operation. `chi` applies
  check 2's row formula lane-wise with XOR, AND and complement. `iota` takes
  `St` and a round index typed `(refine I64 (>= 0) (< 24))`, assembles that
  round's constant from `rc-bit` at the positions step 1 checked, and XORs it
  into lane `(0, 0)`. Gate rows: checks 2, 3 and 5 as the arc runs them, with
  their mutants. ⚑ 2026-10-14, E245's DESIGN audit (`docs/arcs/parts/crypto-primitives-K66.md:431-435`): `iota` writes `rc-bit`'s seven bit positions as literals, 0, 1, 3, 7, 15, 31 and 63, since a walked position is an open count.
- **Size:** M, about 110 module lines and 150 gate lines.
- **Waits on:** `Bits 64` with XOR, AND and complement at the width, a shift at
  the width to place a constant's bits, and the fixture's literal or view (§2).
  None of these has a roster row; `records/author-calls.md:626` owes them. Step 1N comes first, since it gives the native gate these rows land in.

### Step 3: θ and ρ. Waits on step 2 and on `records/author-calls.md:668`
- **Target:** `lib/crypto/keccak-p.chiral`, defs `theta`, `rho`; the gate.
- **Change:** `theta` by its column-parity definition (check 6,
  `docs/arcs/crypto-primitives-arc.md:1048`), the column read at `z − 1` a
  rotation by one. `rho` rotates each named lane by `rho-off` of its
  coordinates. Gate rows: check 4 on the 1600 unit states and check 6, with
  their mutants. ⚑ 2026-10-14, E245's DESIGN audit (`docs/arcs/parts/crypto-primitives-K66.md:431-435`): each ρ rotate is written at its lane with literal coordinates, `(rho-off x y)` a closed pure count (`docs/arcs/parts/crypto-primitives-K66.md:236`), through no helper that takes them.
- **Size:** M, about 70 module lines and 120 gate lines.
- **Waits on:** a rotate at `Bits 64`, whose owner is open at `:668` between the
  family, `emitted-speed/X8`, and two shifts and an OR.

### Step 4: the round and the permutation. Waits on step 3
- **Target:** `lib/crypto/keccak-p.chiral`, defs `round`, `keccak-p` and the
  round-count carrier; the gate.
- **Change:** `round` applies θ, ρ, π, χ and ι in the order of
  KECCAKREF:166 "R = i ◦c ◦p ◦r ◦q, with" read right to left. `keccak-p` takes
  the count and a state and runs rounds `24 − nr` to 23, the window
  `docs/translations/keccak-p.md:273` states, so the 12-round member starts at
  round 12. The count is one binder `(w k Nr)` over `(data Nr () (n12) (n24))`,
  index and value at once (`records/author-calls.md:671`), and the window is a
  two-arm case on it: `n12` starts at round 12 and `n24` at round 0.
  Gate rows: check 1 on both published examples, the second chained from the
  first; check 8, whose round without ι is composed in the fixture from the four
  exported steps; check 10(a) and (b). Every mutant those checks name. Checks 1, 10(a) and 10(b) read their pins through K24's reader (this section's opening).
- **Size:** M, about 40 module lines and 160 gate lines.
- **Waits on:** step 3 alone. Q1 is ruled, so the window needs no build-time pass.

### Step 5: check 7, the round trip through the inverses. Waits on step 4 and on Q2
- **Target:** the fixture and `prog/gate-keccak-p.chiral` only. Each inverse mutant is an `edit` of a scratch copy of the fixture, which the front end builds. ⚑ 2026-10-14, CP-39: this read `tools/test/keccak-p.sh` and its fixture.
- **Change:** the five inverses, test-side, each from the published inverse
  check 7 cites (`docs/arcs/crypto-primitives-arc.md:1054-1058`): θ⁻¹ by
  check 6's polynomial, ρ⁻¹ by the offsets turned the other way, π⁻¹ by the
  inverse matrix, χ⁻¹ by check 2's 32-entry table, ι as its own inverse. Each
  inverse is first composed with its forward step on that step's own domain, the
  32 row values, the 25 markers and the 1600 unit states, so a wrong inverse
  turns a row red before the round trip runs. Then `P⁻¹(P(s)) = s` and
  `P(P⁻¹(s)) = s` on the fixed samples at 24 and at 12 rounds. Mutants: ρ⁻¹
  rotating the forward way; the inverse adding the constants in forward order.
- **Size:** M to L, about 200 gate lines, θ⁻¹ the largest.
- **Waits on:** Q2 (§5), which places the inverses in this gate.

## 4. Conformance gate

The gate is the arc's ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1078`.
This element runs eight of them whole and one in part. Checks 2 to 8 are `crypto-primitives/K16`'s law rows, closed into this gate (`docs/arcs/parts/crypto-primitives-K16.md:208`, `:216-217`), check 7's inverses test-side pending `records/author-calls.md:674`, and the table's last column is `K38`'s mutant set (`docs/arcs/crypto-primitives-arc.md:239`). Every row is a row of phase 38's native judge (§3). The column *lands at step* is unchanged, and a row that reads a pin lands no earlier than K24 (§3, step 1N).

| check | runs in this gate | lands at step | mutants run, each from the arc |
|---|---|---|---|
| 1, each step of each round (`:1018`) | yes, 240 dumps | 4 | a constant from the wrong round; ι dropped; every mutant of checks 2 to 6 |
| 2, χ over a row (`:1024`) | yes | 2 | the complement dropped from `a[x + 1]`; χ reading a bit from a neighbouring row |
| 3, π over 25 positions (`:1030`) | yes | 2 | a lane map splitting the 24-cycle; the inverse matrix in place of the forward one |
| 4, ρ's offsets (`:1036`) | yes | 1 and 3 | one offset changed; every rotation the other way; two offsets equal |
| 5, ι's constants (`:1042`) | yes | 1 and 2 | a constant from the wrong round; the LFSR index shifted by one; a constant added to another lane |
| 6, θ (`:1048`) | yes | 3 | one column's parity in place of two; the second column read at `z`; a constant added after θ |
| 7, the inverse round trip (`:1054`) | yes, inverses test-side | 5 | ρ⁻¹ rotating the forward way; the constants in forward order |
| 8, symmetry without ι (`:1060`) | yes | 4 | χ applied differently at one slice; a round differing from the next by more than ι |
| 9, each representation (`:1066`) | no | none | each representation is `K14`'s or `K51`'s and is compared in its own gate against this module, the plain form; check 9's two mutants (`:1070`) are mutants of a representation and land there. No bit-indexed form is built (`records/author-calls.md:702`), and no module mutant is left to it: each mutant in rows 1 to 8 and 10 is red at its own row, and the agreement mutants `crypto-primitives/K15` named are red at checks 1 and 4 or are mutants of its instrument (`docs/arcs/parts/crypto-primitives-K15.md:213-217`). No survivor remains, so the gate gains no rank-2 row. ⚑ 2026-10-14, CP-38: this cell gave the bit-indexed form to `crypto-primitives/K15` (`docs/arcs/crypto-primitives-arc.md:216`); `:702` closes K15 on checks 1 to 8 and 10 |
| 10, the 12-round member (`:1072`) | (a) and (b) | 4 | the member on rounds 0 to 11's constants; the member run as the first twelve rounds |

Check 10(c) runs TurboSHAKE128's vectors, which put the member inside a sponge,
and `KATSHA3256`, `KATSHA3512`, `KATSHAKE128` and `KATSHAKE256` test hash and XOF
modes. None is a check on the permutation, and §5 names their homes.

- **Baseline:** as specced, no `lib/crypto/keccak-p.chiral` and no `tools/test/keccak-p.sh`. Since `82f6ce0`, step 1's shell gate is phase 38 (`tools/test/run-tests.sh:395`), with rows P1, C1 and G1 to G3 and mutants M1 to M3 (`tools/test/keccak-p.sh:13-28`), which step 1N ports.
  Suite phase 31 runs `crypto.sh` over ChaCha20 and Poly1305
  (`tools/test/run-tests.sh:367`) and is untouched.
- **Expected:** after step 1, the new phase prints its offset and LFSR rows `ok`
  and three mutants red. After step 1N, the judge's tally holds the same rows and mutants, each mutant killed with its pinned red set. After step 5, every row of checks 1 to 8 and 10(a)(b)
  prints `ok` and every mutant in the table turns at least one row red.
- **Named phase:** "the Keccak-p[1600, nr] permutation (E205)", `keccak-p.sh`,
  at the number step 1 registers, 38 (`tools/test/run-tests.sh:395`), which step 1N keeps.
- **Mutant:** each row of the table, built by the front end's `edit` in a scratch `lib/` copy for
  a module mutant and in a scratch copy of the fixture for an inverse mutant, and run by the judge through `gj-run`. An edit whose needle does not match once, or that changes nothing, is refused (`tools/test/gate-judge.sh:45-54`), and the judge reads a mutant source equal to its base as red (`prog/gate-shamir.chiral:641`).
  Each mutant row pins its whole red set, and a mutant whose red set is empty reads red as a survivor (`prog/gate-shamir.chiral:649`), the guard `K38` owes this rule (`docs/arcs/parts/crypto-primitives-K38.md:260-263`). A mutant that hangs is pinned on `gj-timed-out` (`tools/test/samples/e208_floor_judge.chiral:507-516`). ⚑ 2026-10-14, CP-39: this ran each mutant by `sed`, refused when it changed nothing, as `tools/test/crypto.sh:55-61` does.
- **Done when:** `prog/gate-keccak-p.chiral`'s `gj-tally` exits 0 through the front end `tools/test/keccak-p.sh` with every listed row `ok` and
  every listed mutant red, and `tools/test/run-tests.sh` shows its phase green.

**What the gate does not prove** is at `docs/arcs/crypto-primitives-arc.md:1080-1090`:
no check shows the module a bijection over every state, the session's second
reading at `records/author-calls.md:661` and LIM-24.

## 5. Residue and links

**Questions this SPEC put, one ruled and one open.**

- **Q1. The round count's quantity. Ruled (a) on 2026-10-03,
  `records/author-calls.md:671`.** One quantity-ω binder over
  `(data Nr () (n12) (n24))`, index and value at once, the window a two-arm
  case. Probe B measured it the one form that refuses a count outside 12 and 24
  and a 12-round call on rounds 0 to 11, with a built precedent at
  `lib/protocol/grid.chiral:131`. The options it set aside were (b) the design's
  two-part shape, whose witness the index does not constrain, and (c) a
  quantity-0 index whose window is derived at build, which waits on `records/author-calls.md:629` and
  on a pass the lowering lacks. The revisit the ruling owed is done:
  `records/crypto-primitives.md` CP-15 amended
  `docs/arcs/parts/crypto-primitives-K2.md:272`, `:450` and `:471`.
- **Q2. Where check 7's inverses live.** The design leaves it owed (`:465`).
  Options: (a) test-side in this element's gate; (b) a roster row for an inverse
  module; (c) check 7 unrun until another row builds them. Recommended: (a).
  Nothing in the product calls an inverse, and check 7 is one of this element's
  checks.

**Open author calls the plan meets.** `records/author-calls.md:668` stands in
front of step 3. `:629` decides who evaluates step 1's functions, and no step
waits on it. `:660` decides where the constant-time judgment lives; no step
waits on it, and the module's grade placement stays owed (`docs/arcs/parts/crypto-primitives-K2.md:472`).

**Deliberately unbuilt, with the home that owns it.**
- The `Bits n` family, its rotate, byte order and `I64` views: owed by
  `records/author-calls.md:626`, with no roster row in any arc. Steps 2 to 5 wait
  on it.
- Check 9: `K14` and `K51` for their representations, each against this module. No bit-indexed form is built (`records/author-calls.md:702`). ⚑ 2026-10-14, CP-38: this line gave that form to `crypto-primitives/K15`, which closes on this gate.
  That form's one reach past checks 1 to 8 and 10 was the fixed samples (`docs/arcs/parts/crypto-primitives-K15.md:155-156`). Check 7 runs the same samples through test-side inverses the module does not compute, and checks 2 to 6 fix each step on its own domain (`docs/arcs/crypto-primitives-arc.md:1024-1052`), so a mutant passing them and check 1 is right at every row value, position, unit state, constant and step order, and wrong only on some whole state, which takes a step made nonlinear or non-local. A comparison on samples meets that mutant only by hitting it, which is LIM-24's limit. Check 7 waits on Q2 (`records/author-calls.md:674`); while it is unrun the samples go unread, and no named mutant survives.
- Check 10(c) and the four hash and XOF answer files: the sponge module
  `crypto-primitives/K4` carries hash and XOF at 24 rounds. TurboSHAKE runs the
  12-round member inside a sponge, and no roster cell names a 12-round sponge;
  that routing is owed to a revisit of the arc.
- The published vectors as declared data, and the SHA-256 `pin-open` and pin reader that step 1N and checks 1 and 10 wait on: `crypto-primitives/K24` (`docs/decisions/decision-pin-digest.md`).
- The law gate over the steps: `crypto-primitives/K16`.
- Allocation per step: `crypto-primitives/K20`. The state in place: `K52`. A
  narrow-word target: `K53`.
- `i64->str` on the minimum `I64`: PRB-78, owner none.

**Drift found.** `docs/translations/keccak-p.md:194` says a shift of 64 has never
run here; `:357` now cites this SPEC's measurement. The design measured it
(`docs/arcs/parts/crypto-primitives-K2.md:177-190`) and probe A re-measures it
with a runtime count: the two-shift rotate returns its input at offset 0 on
`I64`. `records/author-calls.md:668` carries the correction to its reason
against option (c). `docs/translations/keccak-p.md:209-210` still puts the
round count at quantity 0 with the first round derived at build, which
`records/author-calls.md:671` replaced. What a shift by the full width ought
to mean stays open as `C34`.

**Follow-on:** the `Bits n` family's roster rows; `K24`, `K4`, `K19`. `K15` and `K16` close into this gate. The native judge on E208's floor (`docs/arcs/parts/enforcement-N10.md:215-226`) is §3's opening and step 1N, and it holds §4's rows 1 to 8 and 10 and no row for check 9. `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`) reads `keccak-p.sh` ported once step 1N lands.
`K14`'s admission rows for a representation compare against this module's dumps, and land with the form.

**Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K2]],
[[translations/keccak-p]], [[definitions/working-discipline]],
[[records/author-calls]], [[records/lenses/limits]], [[records/lenses/problems]].
