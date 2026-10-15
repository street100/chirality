---
element: E205
slug: keccak-p-1600-nr-five
title: **Keccak-p[1600, nr] as five step primitives and the round over them**
design: arcs/parts/crypto-primitives-K2.md
status: audited
updated: 2026-10-15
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
LFSR bits, with their gate rows, in shell until step 1N ports them to the native form, which waits on `crypto-primitives/K24`. ⚑ 2026-10-14, re-audit (§6): the family is rostered and minted, E245 (`crypto-primitives/K66`) for the type former, the operations and the views, and E247 (`K71`) for their lowering, and K24 minted as E248. Steps 2 to 5 wait on E245 and E247 through step 1N, which waits on E248 step 4.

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
  permutation (`K4`, `K19`). No inverse step ships in the module. ⚑ *2026-10-15, revisit (§9): the remedy for that cost stays a non-goal, `emitted-speed/X1` to `X3` under `K20`'s law. The permutation's figure is this element's, and step 4 pins it (`docs/arcs/parts/crypto-primitives-K20.md:209`).*

## 2. What the code forces

Measured 2026-10-03 at `f580d31`. Every probe below is a scratch file compiled
with `bin/chirality compile <file> -o <elf>` and run, and every scratch file is
removed.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the lane | `Bits 64` (`docs/arcs/parts/crypto-primitives-K2.md:452`) | no `Bits` type anywhere under `lib/` (`grep -rn Bits lib` returns nothing). The integer is `I64` and the `Op` sum holds sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`). No roster row in any arc builds the family: `docs/arcs/crypto-primitives-arc.md` is the one arc naming `Bits n`, and no row there builds it | constrains: commits 2 to 5 wait on the family's row ⚑ 2026-10-14, re-audit: the family's rows are E245 and E247; after E247 step 2, `Op` gains one constructor, `op-bits`, carrying the operation and the width (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:153-157`) |
| `I64` at the top bit | the design's probes used `I64` lanes and kept them out of the signature (`:452`) | measured, probe A below: logical and arithmetic right shift, left shift, XOR and a two-shift rotate are each correct on a word whose top bit is set, with runtime operands and with literal ones | agrees as a fact. The module stays on `Bits 64`, since the design rules the `I64` lane out |
| the rotate | the module calls the rotate at `Bits 64`, its owner open (`:364`, `records/author-calls.md:668`) | no rotate constructor (`lib/prelude/prelude.chiral:36-39`). The two-shift idiom on `I64` returns its input at offset 0 with a runtime count (probe A), because the count is masked before the shift, which the design measured at `docs/arcs/parts/crypto-primitives-K2.md:177-190` | constrains: commit 3 waits on `records/author-calls.md:668` ⚑ 2026-10-14, re-audit: `:668` ruled (a), the family owns the rotate. `rotl` is E245 step 3's, stored under the resolved name `"rotl 64"` and lowered by E247 step 2 to `op-bits`, `x-rol-imm` at a literal count and `x-rol-cl` at a computed one (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:163-164`) |
| the state record | 25 named lanes, no array (`docs/arcs/parts/crypto-primitives-K2.md:450`) | the precedent is sixteen fields (`lib/crypto/chacha.chiral:66-69`). Probe C builds a 25-field record, destructures it, rebuilds it in a fixed reindexing, and lowers | agrees |
| the round count's carrier | as amended under `records/author-calls.md:671` (CP-15): one binder that is both index and value, `(w k Nr)` over `(data Nr () (n12) (n24))`, the round window a two-arm case on it (`:450`, `:471`). Drafted against the earlier text, one type index with a runtime witness beside it on the two-part shape of `region-open` (`:267-272`, `lib/memory/mem-region.chiral:27-28`); the translation still puts it at quantity 0 and derives the first round from it at build (`docs/translations/keccak-p.md:209-210`) | probe B: a quantity-0 index over a two-constructor sum checks, lowers and refuses a mismatched index; a body that cases on it is refused with "linear binder usage mismatch" (`lib/typing/diag.chiral:366`). So the separate witness carries no tie to the index, and a 12-round index beside a 24-round witness type-checks. A quantity-ω binder over the same sum is both index and value, with the precedent `(w n I64)` at `lib/protocol/grid.chiral:131`. No pass evaluates a body at build: `specialize` is built and unadopted (`docs/definitions/status-ledger.md:227`) | agrees with the amended design: the quantity-ω binder is the form `records/author-calls.md:671` rules, and commit 4 writes the window as a two-arm case on it |
| ι's round index | ι takes the round index as published (`:454-459`) | probe D: `(refine I64 (>= 0) (< 24))` is proven under a loop guarded `(<i i 24)` and `(<=i 0 i)`, and refused with "cannot prove refinement" (`lib/typing/diag.chiral:456`) when the lower guard is dropped | constrains: the round loop carries both guards |
| the constants' evaluation site | total functions; who evaluates them waits on `records/author-calls.md:629` (`:459`) | no pass evaluates a total function early (the row above). The module evaluates them at run time until one does | constrains: the functions are the source under either answer, and only the call site moves ⚑ 2026-10-14, re-audit: `:629` ruled (c), the compiler precomputes a value known at build only under `enforcement/N32`'s totality judgment, and N32 is open and unminted (`docs/arcs/enforcement-arc.md:586`). ρ's counts, closed and pure at their sites, are what N32 would fold. ι's constant reads the round loop's index, which no closed term holds, so no fold reaches it while the round is a loop. Both run at run time; steps 2 and 3 count the cost |
| the build rule | no file in the compiler's closure imports `crypto/` (`:419-423`) | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0. The one importer of `crypto/` is `lib/crypto/poly1305.chiral:17` | agrees: no generations are owed |
| the gate harness | a new gate beside `tools/test/crypto.sh` | the fixture prints and bash asserts (`tools/test/crypto.sh:13-16`); a mutant is a `sed` over a scratch `lib/` copy, since the compiler-rebuild harness scores a module outside the closure as inert (`:55-61`); `build_raw` at `:226-234` compiles and runs a fixture against a given `lib/`. The pin `KECCAKIV1600` is tracked, `grep -c '^After '` on it returns 240, and each `After` line is followed by the state as five lines of five 64-bit words in hex | agrees ⚑ 2026-10-14, CP-39: this row measured the shell harness at `f580d31`, before E208. The harness is now E208's floor, and §3 gives its form. A scratch native probe under `bin/chirality run` read the compiler's closure blob, 904,072 bytes, through `gj-read-path` and counted 23 `(module ` and 0 `(module crypto/` in 0.36 s wall, the counts `grep` gives, so C1 is writable as a judge row |
| printing a lane | the gate prints lanes | `i64->str` faults on the minimum `I64` (`records/lenses/problems.md:1094`, PRB-78), and a lane takes that value. Probe A's nibble printer, `(band (shr v (* 4 i)) 15)` per digit, prints `8000000000000000` | constrains: the fixture prints lanes by nibble and never calls `i64->str` on one ⚑ 2026-10-14, re-audit: probe A spells `I64` operations as they read at `f580d31`. After E245 step 2c they are `bandi` and `shri` (`records/author-calls.md:737`), and at `Bits 64` a shift by `(* 4 i)` is an open count, refused (`docs/arcs/parts/crypto-primitives-K66.md:236`). So the fixture prints a lane through the view, `(bandi (shri (bits->i64 v) (* 4 i)) 15)`, since `I64`'s shifts take any count (`:236`, what it does not reach) |
| building a lane in the fixture | the fixture builds input states | a hex literal does not lex (`lib/crypto/chacha.chiral:22`), and `records/author-calls.md:626` admits `0x` with a `Bits` width. The `I64` views of `Bits n` are named operations under `:626` | constrains: the fixture needs a `Bits 64` literal or an `I64`-to-`Bits 64` view from the family's row |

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

A refinement lowers as its base (`lib/lowering/compile-front.chiral:97`), so an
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
The judge is a raw entry module (`records/author-calls.md:698`), entry `gate-keccak-p-main`, importing `evidence/gate-judge` and `evidence/expect` and never `crypto/keccak-p` (`docs/arcs/parts/enforcement-N10.md:222`), with no `extern` and no `porttype`. Each child runs through `gj-run` under a written `Deadline` with its four arms kept apart, rows are `gj-row` or `ex-has`, and the module ends in `gj-tally` (`tools/test/samples/e208_floor_judge.chiral:46-47`, `:86-89`, `:538`). K16's law rows, checks 2 to 8 (`docs/arcs/parts/crypto-primitives-K16.md:208`), compute each expected side in the judge from its KECCAKREF formula under `pv-meaning` and read the module only through the fixture's output (`docs/arcs/parts/crypto-primitives-K16.md:217`). A row that reads a pin reads it through K24's `pin-open` and pin reader under `pv-fixed`, so it waits on `crypto-primitives/K24` (`docs/decisions/decision-pin-digest.md:63`): step 1N's P1, G1 and G3, and checks 1, 10(a) and 10(b) at step 4. ⚑ 2026-10-14, re-audit: K24 is E248, and `pin-open` with its reader lands at E248 step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`). ⚑ *2026-10-15, revisit CP-62: the imports read `evidence/gate-judge` and `evidence/expect` alone. They are those, `evidence/pin` for `pin-open` (E248 step 4's module, E248 SPEC `:211-217`), `evidence/pin-text` for E248 step 2's `RC` and lane parsers and for `pin-word64`, through which the judge reads every record word (E248 SPEC `:138`, CP-59), and `evidence/keccak-inv` from E249 step 1 (E249 SPEC `:157`), and still never `crypto/keccak-p`.*
Fixed sample states are `Bits 64` constants written once in the fixture source, so a run is reproducible and the fixture holds no RNG. The judge reads each sample back from the fixture's output and holds no copy, since a child runs with no argument to receive one (`lib/evidence/gate-judge.chiral:135-136`). No pin holds them, so no sample row waits on K24. ⚑ 2026-10-14, CP-39: this ran each mutant by `sed` in `tools/test/crypto.sh:55-61`'s scratch `lib/` and drew the samples from bash, `sha256sum` over a counter; `records/author-calls.md:546`, `:547` and `:698` make every gate native, and E208's floor is live (`638e264`). ⚑ 2026-10-14, re-audit, PRB-118 (`records/lenses/problems.md:1658`): a judge holding a child's stdout grew to 1,224,348 KB after one 3.1 MB capture and failed its fourth fork. Printed as whole states, checks 4 and 6 over the 1600 unit states are about 680 KB each and check 1's dumps about 100 KB, and each module mutant re-runs the whole fixture. So the fixture writes its record lines through `gj-write-path` (`lib/evidence/gate-judge.chiral:374-375`) to a path the front end writes into each built source, its stdout carrying only the write's result, and the judge reads the file through `gj-read-path` after each run, E248's form (`tools/test/samples/e248_text_probe.chiral:12-16`). ⚑ *2026-10-15, revisit CP-62, the records' form, which this left unnamed:* the records checks 2 to 6 read, and step 5's samples, are written in E249 §3's grammar (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:85-121`), `<step> <set> <index> <25 in words> <25 out words>`, by the step that lands each check, so E205's rows and E249's read one file. Step 2 fixes the `chi law` record count, which E249's L-χ pins (E249 SPEC `:306`). ⚑ *2026-10-15, re-audit (§8): the file also holds lines no E249 row reads: check 1's 240 dumps, check 6's states outside the unit states, and checks 8 and 10's. Each takes the same five fields, split on single spaces and read through `pin-word64` (E249 SPEC `:102`), under a set word other than `law`, `p24` and `p12`, named by the step that writes it. So E249's rows, which select by step and set (E249 SPEC `:112-119`), and their record-count guards (`:303-309`) meet E205's records alone. E249 §3 gives no rule for a set it does not name, and the sentence that its reader passes over one is owed there.*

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
- **Target, change, size and wait.** `tools/test/keccak-p.sh` rewritten as the front end this section's opening gives, its heredoc fixture moved to `tools/test/samples/e205_keccak_p_fixture.chiral`, and new `prog/gate-keccak-p.chiral`. The `run_phase 38` line (`tools/test/run-tests.sh:395`) stays as it is, since `enforcement/N39` keeps a ported gate's phase number (`docs/arcs/enforcement-arc.md:593`), and the module is untouched. Step 1's rows become judge rows with the same names and reach. P1 checks the pin's digest against its `.meta` through K24's `pin-open`, and its 24 `RC` and 25 `RhoOffset` lines. C1 checks that the compiler's closure blob, which the front end resolves, holds no `(module crypto/` (§2's harness row). G1 and G3 compare against the pin lines step 1 quotes, read through K24's reader under `pv-fixed`. G2, distinctness, is `pv-meaning` on check 4's citation (`docs/arcs/crypto-primitives-arc.md:1038`). M1 to M3 keep their edits (`tools/test/keccak-p.sh:211-216`), and each is a mutant fixture handed in with its base and edited source, its whole red set pinned. Size S, about 40 front-end lines and 200 judge lines. It waits on K24's SHA-256 and pin reader, one element under `docs/decisions/decision-pin-digest.md`. A port that drops P1 is option N, eliminated because this gate checks the digest today (`:63`). A native gate beside the shell one is the second gate K16's Shape A forbids, so the rows of steps 2 to 5 wait on this step. It is a step of its own: step 1 is built and its module does not change, and the wait on K24 is this step's alone. ⚑ 2026-10-14: the heading read *"Waits on `crypto-primitives/K24`"*; K24 minted as E248 (`0e58ae1`), its SHA-256 on `Bits 32`. P1's digest is carried in the judge, copied from the `.meta`, and handed to `pin-open` as its second argument (E248's Q12, `docs/arcs/parts/crypto-primitives-K24.md:216`); P1 reads no `.meta` at run time. ⚑ 2026-10-14, re-audit: so "against its `.meta`" above reads as the digest copied from it, and "K24's" as E248's. The waits, in order: E248 step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`), after its step 3 on E245 step 3 as amended under `records/author-calls.md:737` (c), whose re-audit is owed with steps 2a to 2c and 3a (CP-54; `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md` §7, its closing *Re-audit* paragraph, cited by section since that file is moving in the working tree), and on E247 step 3, and after its step 2 on E245 steps 2 and 4 and E247 step 2 (E248 SPEC `:128`, `:147`). The fixture and judge are written after E245 step 2c, so an `I64` operation is spelled `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari`. G3 places each constant's seven bits at 0, 1, 3, 7, 15, 31 and 63 written out, at `Bits 64` against E248's `Bits 64` RC reader (CP-46), or by `shli` and `bori` on `I64` then `i64->bits`; the walked `2^j − 1` of `tools/test/keccak-p.sh:165` is an open count at `Bits 64` and is refused (`docs/arcs/parts/crypto-primitives-K66.md:236`).

### Step 2: the state, π, χ and ι. Waits on the `Bits n` family's row and on step 1N
- **Target:** `lib/crypto/keccak-p.chiral`, new `KeccakSt` and defs `pi`, `chi`,
  `iota`; the gate.
- **Change:** `KeccakSt`, constructor `keccak-st`, 25 fields of `Bits 64` named by coordinate, no index. `pi`
  rebuilds `KeccakSt` reading each field from the lane the matrix of check 3 names
  (`docs/arcs/crypto-primitives-arc.md:1030`), with no operation. `chi` applies
  check 2's row formula lane-wise with XOR, AND and complement. `iota` takes
  `KeccakSt` and a round index typed `(refine I64 (>= 0) (< 24))`, assembles that
  round's constant from `rc-bit` at the positions step 1 checked, and XORs it
  into lane `(0, 0)`. Gate rows: checks 2, 3 and 5 as the arc runs them, with
  their mutants. ⚑ 2026-10-14, E245's DESIGN audit (`docs/arcs/parts/crypto-primitives-K66.md:431-435`): `iota` writes `rc-bit`'s seven bit positions as literals, 0, 1, 3, 7, 15, 31 and 63, since a walked position is an open count. ⚑ 2026-10-14, re-audit, the cost: each `rc-bit` call runs `rc-walk` for `j + 7 ir` steps (`lib/crypto/keccak-p.chiral:51-61`), so round `ir` takes `21 + 49 ir` calls of `rc-step`, 14,028 over 24 rounds and 10,542 over 12, at run time and with no fold to reach them (§2). Unmeasured; the step records check 5's wall time beside the rows and sets no bar. ⚑ *2026-10-15, revisit CP-62, PRB-121 (`records/lenses/problems.md:1700-1711`): this step named the state `St`, with no constructor named. `lib/crypto/chacha.chiral:66` declares `(data St () (st …))`, a second data type of one name is refused at load (`lib/module/loader.chiral:586`), and `resolve` looks a constructor up by `assoc` in one list across the blob (`lib/surface/surface.chiral:124`), so a program holding Keyak and ChaCha20-Poly1305 (`crypto-primitives/K58`) would fail to load, and a second `st` would meet ChaCha's, refused or shadowed, unmeasured. The two states also differ in width, field count and lane type under one spelling, which the regularity test refuses (`docs/definitions/design-principles.md:20-26`). Step 2 is unbuilt, so the name moves here, `KeccakSt` and `keccak-st`, which nothing under `lib/`, `prog/` or `tools/` declares. The general question, whether two modules' declarations may share a name in one blob, stays at `records/author-calls.md:740` option (c) and `enforcement/N53`; this rename asks nothing of either.* ⚑ *2026-10-15, re-audit (§8), the records this step writes, in E249 §3's grammar (§3's opening): `chi law`, one record a state of check 2's run, `index` its sequence number; `pi law 0`, check 3's marker state; and `iota law 0` to `23`, check 5's state at round `ir`, `index` the round. The `chi law` count is the number of states that place each of the 32 row values at each of the 320 rows, at least 32. The step writes it in the fixture and states it beside check 2's row, and L-χ's guard reads it (E249 SPEC `:306`). Since the fixture holds no RNG, a state's other rows are fixed, and check 2's neighbouring-row mutant, red on its pinned set, is what shows they vary enough.* ⚑ *2026-10-15, revisit (§9): `pi`, `chi` and `iota` each take the state at quantity 1, `(1 s KeccakSt)`. `round` passes each the state it holds at quantity 1, and a quantity-1 binder handed to a quantity-ω parameter is refused (§9, Q8). Each def cases the state once and rebuilds it once, so its body reads the lanes freely.*
- **Size:** M, about 110 module lines and 150 gate lines.
- **Waits on:** `Bits 64` with XOR, AND and complement at the width, a shift at
  the width to place a constant's bits, and the fixture's literal or view (§2).
  None of these has a roster row; `records/author-calls.md:626` owes them. Step 1N comes first, since it gives the native gate these rows land in. ⚑ 2026-10-14, re-audit: they are E245's `bxor`, `band`, `bnot`, `shl` and `i64->bits` (steps 3 and 4), lowered at 64 by E247 step 2, and step 1N's wait through E248 already holds both, so this step adds no wait of its own.

### Step 3: θ and ρ. Waits on step 2 and on `records/author-calls.md:668`
- **Target:** `lib/crypto/keccak-p.chiral`, defs `theta`, `rho`; the gate.
- **Change:** `theta` by its column-parity definition (check 6,
  `docs/arcs/crypto-primitives-arc.md:1048`), the column read at `z − 1` a
  rotation by one. `rho` rotates each named lane by `rho-off` of its
  coordinates. Gate rows: check 4 on the 1600 unit states and check 6, with
  their mutants. ⚑ 2026-10-14, E245's DESIGN audit (`docs/arcs/parts/crypto-primitives-K66.md:431-435`): each ρ rotate is written at its lane with literal coordinates, `(rho-off x y)` a closed pure count (`docs/arcs/parts/crypto-primitives-K66.md:236`), through no helper that takes them. ⚑ *2026-10-15, re-audit (§8), the records this step writes, in E249 §3's grammar (§3's opening): `rho law` and `theta law` over the 1600 unit states, `index` the state's number `i`, the bit set at lane `⌊i/64⌋` in `x + 5y` order and bit `i mod 64` (E249 SPEC `:114-115`). Check 6's other states, its linearity pairs, kernel and odd-parity samples and the zero state, go under a set word of their own and never under `law`, so L-θ's guard of 1600 `theta law` records (E249 SPEC `:303`) counts the unit states alone.* ⚑ *2026-10-15, revisit (§9): `theta` and `rho` take the state at quantity 1, `(1 s KeccakSt)`, as step 2's defs do.*
- **Size:** M, about 70 module lines and 120 gate lines.
- **Waits on:** a rotate at `Bits 64`, whose owner is open at `:668` between the
  family, `emitted-speed/X8`, and two shifts and an OR. ⚑ 2026-10-14, re-audit: `:668` ruled (a), so the rotate is E245's `rotl` lowered by E247 step 2 (§2), held by step 1N's wait; the heading's wait on `:668` is met. **The cost, until `enforcement/N32` folds a closed pure count:** each `(rho-off x y)` runs at run time, a `rho-walk` of `t + 1` frames for the lane reached at step `t` (`lib/crypto/keccak-p.chiral:25-35`), 300 frames a round, 7,200 over 24 rounds and 3,600 over 12, and each rotate takes the computed-count form `x-rol-cl`. K66 measured a computed count at about 2.8 ns over one bitwise operation on the two-shift form (`docs/arcs/parts/crypto-primitives-K66.md:126-128`, `:436-440`); on `x-rol-cl` and with the walks the cost is unmeasured. The step records check 4's wall time over the 1600 unit states beside the rows, and step 4 check 1's, each setting no bar.

### Step 4: the round and the permutation. Waits on step 3
- **Target:** `lib/crypto/keccak-p.chiral`, defs `round`, `keccak-p` and the
  round-count carrier; the gate.
- **Change:** `round` applies θ, ρ, π, χ and ι in the order of
  KECCAKREF:166 "R = i ◦c ◦p ◦r ◦q, with" read right to left. `keccak-p` takes
  the count and a state and runs rounds `24 − nr` to 23, the window
  `docs/translations/keccak-p.md:273` states, so the 12-round member starts at
  round 12. The count is one binder `(w k Nr)` over `(data Nr () (n12) (n24))`,
  index and value at once (`records/author-calls.md:671`), and the window is a
  two-arm case on it: `n12` starts at round 12 and `n24` at round 0. ⚑ *2026-10-15, revisit (§9): the state's quantity was unstated (`docs/elements/specs/E206-keccak-sponge-SPEC.md:71`). `keccak-p` is `(-> (w k Nr) (-> (1 s KeccakSt) KeccakSt))`, and `round` takes the state at quantity 1 beside the round index, as every `E251` def takes it (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:57`). At quantity 1 the permutation accepts a session's quantity-1 field, a quantity-1 parameter, an `E251` result over either, and a state bound at ω, which it may take again. At ω it refuses the first three (§9, Q2, Q4b, Q4c). The quantity is erased, and both forms allocate the same bytes a call (Q9).* ⚑ *2026-10-15, re-audit (§10): the def that runs rounds `24 − nr` to 23, which `keccak-p`'s two arms call, takes the state at quantity 1 as well, for Q8's reason; the probes' `rounds` did.*
  Gate rows: check 1 on both published examples, the second chained from the
  first; check 8, whose round without ι is composed in the fixture from the four
  exported steps; check 10(a) and (b). Every mutant those checks name. Checks 1, 10(a) and 10(b) read their pins through K24's reader (this section's opening). ⚑ 2026-10-14, re-audit: E248 step 4's. ⚑ *2026-10-15, revisit (§9), the permutation's allocation, which `crypto-primitives/K20` decision 7 sends here (`docs/arcs/parts/crypto-primitives-K20.md:209`): rows A24 and A12. The fixture reads `heap-allocated` (`lib/ports/process.port:36`) around N and 2N chained calls of `keccak-p`, at `n24` and at `n12`, on a state bound at ω, with no other call between. The figure is the delta per added call, the reading E244's R5p takes (E244 SPEC `:137`). Each figure is pinned exact at build with 0 as the stated target, `K20`'s form (`K20.md:205`): a figure other than its pin is red, either sign, and the commit that moves it re-pins it. The zero belongs to `emitted-speed/X1` to `X3` under `K20`'s law (`docs/arcs/emitted-speed-arc.md:326-328`), and no row here sets it. By form each step returns one `KeccakSt`, 208 B (`lib/lowering/x64/mach.chiral:517`), so the prediction is 1,040 B a round: 24,960 B at `n24`, `K20`'s figure, and 12,480 B at `n12`, unmeasured. Mutant M-A: `round` cases its result and rebuilds it, one more construction a round, red at A24 and A12 alone, by 4,992 B and 2,496 B.* ⚑ *2026-10-15, re-audit (§10): the judge compares the reading at 2N less the reading at N against N times the pin, so a remainder is red and no division hides it. The prediction counts the five state constructions alone, so it holds while θ keeps its ten parity words in binders and χ works lane-wise (step 2); a parity carried across a call as a five-word product, as E249's `ki-th-par` returns `KiFive` (E249 SPEC `:185`), adds 48 B a round. A 25-lane `I64` stand-in of steps 2 to 4 read 24,960 B and 12,480 B a call, and its M-A 4,992 B and 2,496 B more (§10).*
- **Size:** M, about 40 module lines and 160 gate lines. ⚑ *2026-10-15, revisit (§9): A24, A12 and M-A add about 25 fixture and judge lines.*
- **Waits on:** step 3 alone. Q1 is ruled, so the window needs no build-time pass.

### Step 5: check 7's records, the fixed samples at 24 and at 12. Waits on step 4 ⚑ *2026-10-15, revisit CP-62: the heading read "check 7, the round trip through the inverses. Waits on step 4 and on `crypto-primitives/K72`". K72 minted as E249, whose SPEC is audited (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md` §6) and builds the inverses and the round trip; this step keeps the records they read.*
- **Target:** the fixture `tools/test/samples/e205_keccak_p_fixture.chiral` alone. ⚑ *2026-10-15, revisit CP-62: this read "the fixture and `prog/gate-keccak-p.chiral` only", each inverse mutant an `edit` of a scratch copy of the fixture, and at the re-audit an inverse mutant a judge over a scratch `lib/` holding K72's module (text at `d3871eb6`). The module is E249's `lib/evidence/keccak-inv.chiral`, imported by the judge alone, and its mutants MI1 to MI6, MX1 and MX2 are E249's (E249 SPEC §4), so neither the judge nor the front end changes at this step.*
- **Change:** the fixture writes the records of E249 §3's grammar (E249 SPEC `:85-121`) through `gj-write-path` to the record file of §3's opening, one record a line:
  `<step> <set> <index> <25 in words> <25 out words>`, its fields split on single spaces (E249 SPEC `:102`), `index` decimal, each word 16 lowercase hex digits by §2's nibble printer, the lanes in KECCAKIV's `x + 5y` word order (`KECCAKIV1600:61-66`). This step adds the `iota p24` and `iota p12` records: each fixed sample state `s` of §3's opening, at least two, beside `(keccak-p n24 s)` in one record and beside `(keccak-p n12 s)` in another, `index` its sequence number.
  Checks 2 to 6's law records, each input beside its output and tagged by step, are written in the same grammar by the step that lands each check (§3's opening): `chi law`, `pi law` and `iota law` at step 2, `rho law` and `theta law` at step 3. E205's own rows and E249's read the one record file, and this step rewrites none of them.
  The rows that read these records are E249's (E249 SPEC §4), which composes each
  inverse with its forward step first, on that step's own domain, the
  32 row values, the 25 markers and the 1600 unit states, rows L-θ to L-ι, so a wrong inverse
  turns a row red before the round trip runs. Then RT24 and RT12 run `P⁻¹(P(s)) = s` and RT′24 and RT′12 run
  `P(P⁻¹(t)) = t` on this step's samples at 24 and at 12 rounds, `P` applied by E249's apply child, which imports this module and never the inverses (E249 SPEC step 4). Rows: none of this step's own; no row reads the samples until RT24's domain guard at E249 step 3, at least 2 and pinned at build (E249 SPEC `:308`), so a fixture writing too few is red there. Mutants: none of this step's own. ρ⁻¹
  rotating the forward way and the constants in forward order are E249's MI1 and MI2, beside MI3 to MI6. E205's module-mutant red sets stay pinned over E205's own rows, and E249's rows read the base fixture's records. ⚑ *2026-10-15, revisit CP-62: the change read "the five inverses, test-side": θ⁻¹ by check 6's polynomial, ρ⁻¹ by the offsets turned the other way, π⁻¹ by the inverse matrix, χ⁻¹ by check 2's 32-entry table, ι as its own inverse, written in this gate, with the two mutants as this step's. E249's module supersedes the inverses, D1's leap schedule supersedes χ⁻¹ by table, and its E2 apply child supersedes the route by which the fixture read `P⁻¹(s)` from the judge's file (E249 SPEC `:378-401`).*
- **Size:** S, about 30 fixture lines. ⚑ *2026-10-15, revisit CP-62: this read "M to L, about 200 gate lines, θ⁻¹ the largest".*
- **Waits on:** step 4 alone, for `keccak-p` at `n24` and `n12`. ⚑ *2026-10-15, revisit CP-62: this read "Q2 (§5)", and at the re-audit K72's element, its SPEC, and a re-spec against it; this is the re-spec. It also read that the per-step law is computed by the judge on the fixture's printed outputs and that `P(P⁻¹(s))` takes the judge writing `P⁻¹(s)` to a path the fixture reads. Both are E249's: its L rows read this file's records, and its apply child runs `P` on a file E249's judge writes, the fixture reading no file (E249 SPEC `:63-64`, step 4). E249 step 1 waits on this step, so check 7's rows land at E249 steps 1 to 4, after it (§4).*

## 4. Conformance gate

The gate is the arc's ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1078`.
This element runs eight of them whole and one in part. Checks 2 to 8 are `crypto-primitives/K16`'s law rows, closed into this gate (`docs/arcs/parts/crypto-primitives-K16.md:208`, `:216-217`), check 7's inverses test-side pending `records/author-calls.md:674`, and the table's last column is `K38`'s mutant set (`docs/arcs/crypto-primitives-arc.md:239`). Every row is a row of phase 38's native judge (§3). The column *lands at step* is unchanged, and a row that reads a pin lands no earlier than K24 (§3, step 1N). ⚑ 2026-10-14, re-audit: `:674` is ruled, the inverses are `crypto-primitives/K72`'s module (§3 step 5), and K24 is E248. ⚑ *2026-10-15, revisit CP-62: K72 minted as E249, its SPEC audited; check 7's row lands at E249 steps 1 to 4, over step 5's records.*

| check | runs in this gate | lands at step | mutants run, each from the arc |
|---|---|---|---|
| 1, each step of each round (`:1018`) | yes, 240 dumps | 4 | a constant from the wrong round; ι dropped; every mutant of checks 2 to 6 |
| 2, χ over a row (`:1024`) | yes | 2 | the complement dropped from `a[x + 1]`; χ reading a bit from a neighbouring row |
| 3, π over 25 positions (`:1030`) | yes | 2 | a lane map splitting the 24-cycle; the inverse matrix in place of the forward one |
| 4, ρ's offsets (`:1036`) | yes | 1 and 3 | one offset changed; every rotation the other way; two offsets equal |
| 5, ι's constants (`:1042`) | yes | 1 and 2 | a constant from the wrong round; the LFSR index shifted by one; a constant added to another lane |
| 6, θ (`:1048`) | yes | 3 | one column's parity in place of two; the second column read at `z`; a constant added after θ |
| 7, the inverse round trip (`:1054`) | yes, inverses test-side, `K72`'s module under `lib/evidence/` (`records/author-calls.md:674`), E249's `lib/evidence/keccak-inv.chiral` and rows L-θ to L-ι, RT24, RT12, RT′24, RT′12, K-X1 and K-X2 (E249 SPEC §4) | 5 for the records; the rows at E249 steps 1 to 4 ⚑ *2026-10-15, revisit CP-62: this read "5"* | ρ⁻¹ rotating the forward way; the constants in forward order: E249's MI1 and MI2, beside MI3 to MI6, MX1 and MX2, each red set E249's |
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
  prints `ok` and every mutant in the table turns at least one row red. ⚑ *2026-10-15, revisit CP-62: check 7's rows are E249's and print `ok` after E249 step 4 (E249 SPEC §4, *Expected*), which waits on this step's records. After step 5 alone, the rows of checks 1 to 6, 8 and 10(a)(b) print `ok` and their mutants are red; check 7 is green once E249 step 4 lands.* ⚑ *2026-10-15, revisit (§9): after step 4, A24 and A12 read their pinned figures and M-A is red at both.*
- **Named phase:** "the Keccak-p[1600, nr] permutation (E205)", `keccak-p.sh`,
  at the number step 1 registers, 38 (`tools/test/run-tests.sh:395`), which step 1N keeps.
- **Mutant:** each row of the table, built by the front end's `edit` in a scratch `lib/` copy for
  a module mutant and in a scratch copy of the fixture for an inverse mutant, and run by the judge through `gj-run`. An edit whose needle does not match once, or that changes nothing, is refused (`tools/test/gate-judge.sh:45-54`), and the judge reads a mutant source equal to its base as red (`prog/gate-shamir.chiral:641`).
  Each mutant row pins its whole red set, and a mutant whose red set is empty reads red as a survivor (`prog/gate-shamir.chiral:649`), the guard `K38` owes this rule (`docs/arcs/parts/crypto-primitives-K38.md:260-263`). A mutant that hangs is pinned on `gj-timed-out` (`tools/test/samples/e208_floor_judge.chiral:507-516`). ⚑ 2026-10-14, CP-39: this ran each mutant by `sed`, refused when it changed nothing, as `tools/test/crypto.sh:55-61` does. ⚑ 2026-10-14, re-audit: an inverse mutant is no longer a fixture edit; it is an edit of K72's module and a judge built over it (§3 step 5). ⚑ *2026-10-15, revisit CP-62: K72 is E249, and its MI1 to MI6 are those judges, built and pinned by E249 (E249 SPEC §4); no inverse mutant is E205's.*
- **Done when:** `prog/gate-keccak-p.chiral`'s `gj-tally` exits 0 through the front end `tools/test/keccak-p.sh` with every listed row `ok` and
  every listed mutant red, and `tools/test/run-tests.sh` shows its phase green.

**What the gate does not prove** is at `docs/arcs/crypto-primitives-arc.md:1080-1090`:
no check shows the module a bijection over every state, the session's second
reading at `records/author-calls.md:661` and LIM-24.

## 5. Residue and links

**Questions this SPEC put, both ruled.** ⚑ *Read "one ruled and one open" until the re-audit of 2026-10-14.*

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
  checks. ⚑ **Ruled 2026-10-14, (a) refined, `records/author-calls.md:674`:** test-side, in their own module under `lib/evidence/` importing no crypto module, each inverse typed over `Bits 64` and indexed by its step, one law row per step then the round trip; rostered as `crypto-primitives/K72`, which step 5 waits on.

**Open author calls the plan meets.** `records/author-calls.md:668` stands in
front of step 3. `:629` decides who evaluates step 1's functions, and no step
waits on it. `:660` decides where the constant-time judgment lives; no step
waits on it, and the module's grade placement stays owed (`docs/arcs/parts/crypto-primitives-K2.md:472`). ⚑ 2026-10-14, re-audit: `:668` is ruled (a) and `:629` ruled (c) under `enforcement/N32`, both 2026-10-14, so no step waits on an open call; `:629`'s answer moves no call site until N32 builds.

**Deliberately unbuilt, with the home that owns it.**
- The `Bits n` family, its rotate, byte order and `I64` views: owed by
  `records/author-calls.md:626`, with no roster row in any arc. Steps 2 to 5 wait
  on it. ⚑ 2026-10-14, re-audit: minted as E245 and E247; byte order is `K67` and the secrecy label `K68`.
- Check 9: `K14` and `K51` for their representations, each against this module. No bit-indexed form is built (`records/author-calls.md:702`). ⚑ 2026-10-14, CP-38: this line gave that form to `crypto-primitives/K15`, which closes on this gate.
  That form's one reach past checks 1 to 8 and 10 was the fixed samples (`docs/arcs/parts/crypto-primitives-K15.md:155-156`). Check 7 runs the same samples through test-side inverses the module does not compute, and checks 2 to 6 fix each step on its own domain (`docs/arcs/crypto-primitives-arc.md:1024-1052`), so a mutant passing them and check 1 is right at every row value, position, unit state, constant and step order, and wrong only on some whole state, which takes a step made nonlinear or non-local. A comparison on samples meets that mutant only by hitting it, which is LIM-24's limit. Check 7 waits on Q2 (`records/author-calls.md:674`); while it is unrun the samples go unread, and no named mutant survives. ⚑ 2026-10-14, re-audit: Q2 is ruled, and check 7 waits on `K72`. ⚑ *2026-10-15, revisit CP-62: K72 is E249; check 7 reads the samples at E249 steps 3 and 4, after step 5 writes them.*
- Check 10(c) and the four hash and XOF answer files: the sponge module
  `crypto-primitives/K4` carries hash and XOF at 24 rounds. TurboSHAKE runs the
  12-round member inside a sponge, and no roster cell names a 12-round sponge;
  that routing is owed to a revisit of the arc.
- The published vectors as declared data, and the SHA-256 `pin-open` and pin reader that step 1N and checks 1 and 10 wait on: `crypto-primitives/K24` (`docs/decisions/decision-pin-digest.md`). ⚑ 2026-10-14, re-audit: minted as E248; its step 1 is built (`7c3b9a76`) and steps 2 to 4 are pending.
- The law gate over the steps: `crypto-primitives/K16`.
- Allocation per step: `crypto-primitives/K20`. The state in place: `K52`. A
  narrow-word target: `K53`. ⚑ *2026-10-15, revisit (§9): `K20` holds the law and the gate. The permutation's figure is pinned here, step 4's A24 and A12, and its zero is `emitted-speed/X1` to `X3`'s.*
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

**Follow-on:** the `Bits n` family's roster rows; `K24`, `K4`, `K19`. ⚑ 2026-10-14, re-audit: the family's rows are E245 and E247, K24 is E248, and check 7's inverses are `K72`. `K15` and `K16` close into this gate. The native judge on E208's floor (`docs/arcs/parts/enforcement-N10.md:215-226`) is §3's opening and step 1N, and it holds §4's rows 1 to 8 and 10 and no row for check 9. `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`) reads `keccak-p.sh` ported once step 1N lands.
`K14`'s admission rows for a representation compare against this module's dumps, and land with the form.

**Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K2]],
[[translations/keccak-p]], [[definitions/working-discipline]],
[[records/author-calls]], [[records/lenses/limits]], [[records/lenses/problems]].

## 6. SPEC re-audit, 2026-10-14

**Why it ran.** The SPEC read `audited` from `d0b36b4` and moved three times
after: the revisit against E208's floor (CP-39, `e177db71`), the revisit
against `records/author-calls.md:702` (CP-38, `847bf573`), and the clerical
pass of `545984e7`. Since then `:674`, `:668` and `:629` were ruled, E245,
E247 and E248 minted, `:737` dissolved to (c), and PRB-118 opened. Every fix
below is appended to the line it corrects, so no line from 1 to 318 moved and
every citation into this file still lands.

**Citations opened.** All of §2's file citations, §3's and §4's into
`tools/test/`, `lib/evidence/gate-judge.chiral`,
`tools/test/samples/e208_floor_judge.chiral`, `prog/gate-shamir.chiral`, the
arc's ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1090`, K2, K15,
K16, K24, K38 and K66 at their cited lines, `docs/arcs/enforcement-arc.md:586`
and `:593`, and the author-call rows at `:546`, `:547`, `:621`, `:626`,
`:629`, `:660`, `:661`, `:668`, `:671`, `:674`, `:698`, `:702` and `:737`.
Four had drifted since `f580d31` and are re-pointed in place:
`lib/crypto/chacha.chiral:42-45` to `:66-69` and `:18` to `:22`,
`docs/definitions/status-ledger.md:212` to `:227`, and
`lib/lowering/compile-front.chiral:69` to `:97`. No citation reaches
`.planning/`.

**Fixes, each on its line.**
1. `:668` ruled (a): §2's rotate row, step 3's wait and §5's open calls. The
   rotate is E245's `rotl`, stored as `"rotl 64"` and lowered by E247 step 2
   to `op-bits`, `x-rol-imm` or `x-rol-cl`.
2. `:629` ruled (c) under `enforcement/N32`, which is unminted: §2's
   evaluation-site row and §5. ρ's counts are what N32 would fold; ι's
   constant reads the loop's round index and no fold reaches it.
3. The price, which the SPEC did not state. Step 3: 300 `rho-walk` frames a
   round, 7,200 over 24 rounds and 3,600 over 12, each rotate on
   `x-rol-cl`, against K66's 2.8 ns measured on the two-shift form. Step 2:
   `21 + 49 ir` `rc-step` calls a round, 14,028 over 24 and 10,542 over 12.
   Both are counted from `lib/crypto/keccak-p.chiral:25-61` and neither is
   timed, so each step records a wall time and sets no bar.
4. `:674` ruled (a) refined: step 5's heading, target and wait, §4's check 7
   row and *Mutant* line, and §5's Q2. The inverses are `K72`'s module under
   `lib/evidence/`, an inverse mutant is a judge built over a scratch `lib/`,
   and step 5 is re-specced against K72's SPEC.
5. The family rostered: §1, §2's lane row, step 2's wait and §5. E245 and
   E247 hold it, and step 2 adds no wait past step 1N's.
6. Step 1N's waits written in order through E248 step 4, its steps 3 and 2,
   E245 steps 2 to 4 with 2a to 2c and 3a under re-audit (CP-54), and E247
   steps 2 and 3. The text's `.meta` comparison now reads as the carried
   digest its own ⚑ states.
7. The names. After E245 step 2c an `I64` operation is `bandi` to `sari`.
   §2's nibble printer `(band (shr v (* 4 i)) 15)` becomes
   `(bandi (shri (bits->i64 v) (* 4 i)) 15)`, since `(* 4 i)` is an open count
   at `Bits 64`. G3's walked bit position `2^j − 1` is written out at
   `Bits 64`, or built on `I64` and viewed. Probe A keeps the spellings it ran.
8. PRB-118: the fixture's large outputs go through `gj-write-path` to a file
   the judge reads, E248's form. Checks 4 and 6 over the unit states are about
   680 KB each when printed as whole states, and every module mutant re-runs
   the fixture.

**Mutants.** M1 to M3 keep their needles and their red sets, G1, G1 and G2,
and G3, and no rename reaches the needles. Each row of §4's table names the
check that kills it, and each red set is pinned whole at build, with the
survivor guard (`prog/gate-shamir.chiral:649`). Check 7's two mutants move to
K72's module.

**Verdict per step.**
- Step 1: built, `82f6ce0`; unchanged.
- Step 1N: PASS. It waits on E248 step 4, and the chain is stated.
- Step 2: PASS, behind step 1N.
- Step 3: PASS, behind step 2; `:668`'s wait is met, and the computed-count
  cost is stated, unmeasured.
- Step 4: PASS, behind step 3.
- Step 5: not implement-ready. It waits on `crypto-primitives/K72`, which is
  open and unminted. Its target, rows and mutants are re-specced against K72's
  SPEC, which also settles how `P(P⁻¹(s))` runs. That is a dependency and not
  an author call. ⚑ *2026-10-15, revisit CP-62: re-specced against E249's audited SPEC, §3 step 5 and §7.*

No author-tier FLAG. `status: audited` stands for steps 1 to 4, and step 5
is gated again by the revisit that follows K72's SPEC. ⚑ *That revisit is §7.*

**Prior art.** None of these fixes takes a new fork. Each applies a ruling:
`:674`, `:668`, `:629` and `:737`. A search of `records/findings.md` for
`inverse` and `rotate` found no row on where a Keccak test suite keeps its
inverse steps, or what a computed-count rotate costs. The second is a
measurement this tree owes, and steps 2 and 3 take it.

**Owed outside this file.**
- `docs/elements/ledger.md:476`. E205's dependency reads `—`; it waits on
  E245, E247 and E248. Its *"ρ's offsets and ι's constants computed at
  build"* holds only once N32 folds ρ's counts, and no fold reaches ι's.
- `docs/arcs/crypto-primitives-arc.md:203`, the K2 cell, and
  `docs/arcs/parts/crypto-primitives-K2.md:459`. Both still read the
  evaluation site as unruled, against `:629` (c). That ι's constants stay at
  run time under a round loop belongs to N32's design, or to K2's.
- `docs/arcs/parts/crypto-primitives-K66.md:436-440`. It prices ρ's
  computed count on the two-shift form, and E247 lowers it to `x-rol-cl`.
- `K72`'s design, which must take: the round trip `P(P⁻¹(s))`, which neither
  the judge nor the fixture can compose alone; inverse mutants as mutant
  judges; and the PRB-118 output route. ⚑ *2026-10-15, revisit CP-62: taken by E249, its apply child (step 4), MI1 to MI6 (§4) and the record file (§3).*
- PRB-118's owner, which is none (`records/lenses/problems.md:1658`). This
  gate meets the problem at steps 3 and 4.

## 7. Revisit, 2026-10-15: step 5 against E249's SPEC

**Trigger.** E249, minted from `crypto-primitives/K72`, SPEC audited
(`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md` §6). Its §5
names the edit step 5 owes (`:378-401`), its audit adds the judge's import list
and §4's *Expected* (`:396-400`, §6 question 10), and E248 step 2 now exports
`pin-word64` (E248 SPEC `:138`, CP-59). **Verdict: AMEND.** Step 5's shape
holds as a step of this element's gate. Its content moves to E249, and the
step keeps the fixture's records. Every correction is on its own line and
marked ⚑; no line from 1 to 417 moved.

**What moved, each on its line.**
1. Step 5 (`:207-219`): the fixture alone, writing the `iota p24` and
   `iota p12` sample records in E249 §3's grammar, size S, waiting on step 4
   alone. The inverses, χ⁻¹ by table, the two inverse mutants and the
   judge-to-fixture route are E249's module, D1, MI1 to MI6 and the E2 apply
   child. Lines 213 and 214 still name the three domains the law rows run on.
2. The record form (`:136`). E249 offers two branches (`:383-385`): step 5
   writes checks 2 to 6's records, or steps 2 and 3 already write them in the
   grammar and step 5 adds the samples. E249's L-χ reads *"the record count
   E205 step 2 fixes"* (`:306`), and steps 2 and 3 are unbuilt. So the second
   branch is taken: steps 2 and 3 write their checks' records once, in the one
   form both elements' rows read, and no step rewrites another's writer.
3. The judge's imports (`:135`): `evidence/pin` and `evidence/pin-text` beside
   `evidence/gate-judge` and `evidence/expect`, and `evidence/keccak-inv` from
   E249 step 1. `evidence/pin` was missing before this trigger, though step 1N
   already reads `pin-open` through it (E248 SPEC `:211-217`). It is added on
   the same line because the list is the one E249's audit names.
4. §4: check 7's row (`:234`) lands at E249 steps 1 to 4 with E249's mutants,
   *Expected* (`:247-248`) reads check 7 green after E249 step 4, and the
   *Mutant* line (`:253`) puts every inverse mutant in E249.
5. PRB-121 (`:165`, `:167-168`, `:171`, `:174`): the state is `KeccakSt`,
   constructor `keccak-st`. The rename is taken on its own grounds and waits
   on no author call. `:740` asks whether a declaration may shadow a prim,
   and reaches two modules' data types only through its option (c), a
   namespace. Under (a) or (b), PRB-121 stands whatever `:740` rules. Data
   type redeclaration is refused at load today (`lib/module/loader.chiral:586`),
   with no open call against it, and step 2 is the last point where the rename
   costs no code. Regularity refuses one spelling for ChaCha's sixteen `I64`
   words and Keccak's twenty-five `Bits 64` lanes
   (`docs/definitions/design-principles.md:20-26`). The name is spelled out
   because E249 holds `KStep` and `KiSt` (E249 SPEC `:56`), and `KSt` beside
   them reads as one of theirs. Prior art names the type for the permutation
   and its width: XKCP's `KeccakP1600_state` (XKCPAVR8C:301, quoted at
   `records/findings.md:3383`, FD-83).

**Still holding.** Steps 1 to 4 keep their verdicts. The rename and the
record form are details of steps 2 and 3. No shape or wait moves, and E205's
module-mutant red sets stay pinned over its own rows. No author-tier FLAG.

**Owed.** A SPEC-level `pipeline-audit` bounded to step 5 (`:207-219`), the
record-form sentence at `:136`, the import line at `:135`, and §4's check 7
row, *Expected* and *Mutant* lines. Step 5 is implement-ready once it passes.

**Prior art.** No new fork in the inverse half: E249's run searched
`records/findings.md` for where a test suite keeps a permutation's inverse and
found none (E249 SPEC `:428-432`). For the name, a search of `records/findings.md`
headings for `namespace`, `qualified` and `name collision` found no row on how
module systems keep two modules' type names apart. The XKCP spelling above is
the one pinned source. No research is owed for this AMEND. The class question
belongs to `:740` (c) and `enforcement/N53`.


## 8. SPEC re-audit, 2026-10-15: step 5 and §7's lines

**Scope.** Bounded to what §7 owes: step 5 (`:207-219`), the record-form
sentence at `:136`, the import line at `:135`, §4's check 7 row (`:234`),
*Expected* (`:247-248`) and *Mutant* (`:253`), and the PRB-121 rename in step 2
(`:165-174`). Each fix is in place on its line, and no line from 1 to 479 moved.

**Citations opened.** E249 SPEC `:56`, `:63-66`, `:85-121`, `:157`, `:211-236`,
`:303-313`, `:378-401` and §6's status; E248 SPEC `:128-141` and `:211-221`;
`lib/evidence/pin-text.chiral:124-129` (`pt-hexv`, case-blind);
`lib/evidence/gate-judge.chiral:87`, `:134-136`, `:374-375`;
`lib/module/loader.chiral:586`; `lib/surface/surface.chiral:124`;
`lib/crypto/chacha.chiral:66`; `docs/definitions/design-principles.md:20-26`;
`records/lenses/problems.md:1700-1711`; `records/author-calls.md:740`;
`records/findings.md:3383` under FD-83's heading at `:3369`;
`tools/test/samples/e248_text_probe.chiral:12-16`;
`tools/test/samples/e208_floor_judge.chiral:507-516`;
`tools/test/gate-judge.sh:45-54`; `prog/gate-shamir.chiral:641`, `:649`;
`docs/arcs/parts/crypto-primitives-K38.md:260-263`; `KECCAKIV1600:61-66`,
`:137`; the arc's checks 2 to 7 at `docs/arcs/crypto-primitives-arc.md:1024-1058`;
`d3871eb6`'s step 5. One range was short and is widened: `pin-open`'s
signature is at E248 SPEC `:217`, so `:211-213` reads `:211-217` at `:135` and
`:445`.

**The grammar.** Step 5's record matches E249 §3: the five fields in E249's
order, lanes in `x + 5y` order (`KECCAKIV1600:61-66`), lowercase words, read
case-blind through `pin-word64` (E248 SPEC `:138`, on `pt-hexv`), the samples
tagged `iota` under `p24` and `p12`, at least two, `index` a sequence number.
Two details E249 states and step 5 left implicit are now written on `:210`:
the single-space split (E249 SPEC `:102`) and the decimal index (`:95`).

**The branch.** Steps 2 and 3 writing checks 2 to 6's records agrees with
L-χ (E249 SPEC `:306`), which takes its count from step 2, and with E249's
second branch (`:384-385`). But neither step's text carried the obligation, and
three gaps followed from that:
1. Step 2 named no `chi law` count. The arc runs every row value at every row
   (`docs/arcs/crypto-primitives-arc.md:1025`). The sentence on `:174` sets the
   count as the number of states that cover takes, at least 32. Check 2's
   neighbouring-row mutant, pinned red, shows the fixed neighbours vary enough.
   The count stays a build fact, since the arrangement decides whether that
   mutant is caught; one cyclic arrangement leaves some bits uncaught.
2. Check 6 runs states outside the unit states: linearity pairs, kernel and
   odd-parity samples, and the zero state (`:1049`, `:1052`). L-θ's guard asks
   for exactly 1600 `theta law` records, each equal to its unit state (E249
   SPEC `:303`). So the sentence on `:186` keeps check 6's other states off
   `law`.
3. Check 1's dumps and checks 8 and 10's states share the one record file
   (`:136`). E249 §3 lists three set words and says nothing of a line under
   another. The sentence on `:136` gives every E205-only line the same five
   fields under a set word of its own. **Owed outside this file:** a sentence
   in E249 §3 saying its reader passes over a set it does not name. It is
   clerical and must land before E249 step 1 builds. It is no author call.

**The imports.** Step 1N reads `pin-open` (P1) and the pin lines (G1, G3).
`pin-open` is `evidence/pin`'s, E248 step 4 (E248 SPEC `:211-217`), so the
missing import was a real gap, and it is now on `:135`. The judge imports
`evidence/keccak-inv`, and E249's closure rows allow that. K-X1 bounds the
module's own closure to itself and `prelude/` (E249 SPEC `:312`), so the
judge's closure still holds no `crypto/keccak-p`, and `:135`'s "never" stands.
K-X2 bounds only the apply child (`:313`), which imports `crypto/keccak-p` and
never the inverses (`:214-215`).

**The rename.** Nothing in `lib/`, `prog/` or `tools/` declares or names
`KeccakSt` or `keccak-st`, as a type, a constructor or a `def`. Step 1's
mutant needles (`tools/test/keccak-p.sh:211-216`) name no state. Steps 2 to 4's
rows and mutants are named by behaviour (§4's table), not by text. So the
rename leaves every needle, row and mutant as it was. One risk is outside the
rename. M1 and M2's needle `(true 0)` matches once in the module today. A step
that adds a second `(true 0)` gets that mutant refused by `edit`
(`tools/test/gate-judge.sh:48-49`). The refusal is loud, but it is a re-pin
owed at that step.

**Docs that still spell E205's state `St`**, each for a revisit or doc audit
(listed, not edited):
- `docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:66` and
  `:556`: *"the apply child holds one `St`"*. The child builds E205's state,
  so this is the one a build reads.
- `docs/arcs/parts/crypto-primitives-K73.md`, E251's design: `:89`, `:120`,
  `:128`, `:137`, `:142`, `:146`, `:153-165`, `:184`, `:187` (the type
  `(data KsOut () (ks-o (b Bytes) (1 s St)))`), `:189`, `:194`, `:213`,
  `:240`, `:293`, `:298`, `:316-320`, `:380`, `:391-398`, `:463`.
- `docs/elements/ledger.md:504` and `docs/elements/catalog.md:682`, E251's
  rows.
- `docs/decisions/decision-state-map-range-guard.md:58`, `:118`, `:130`.
- `docs/arcs/crypto-primitives-arc.md:1388`.
- Settled history that names the old spelling: `docs/arcs/parts/crypto-primitives-K66.md:24`,
  `crypto-primitives-K67.md:197`, `:308`, `:477`,
  `crypto-primitives-K72.md:54`, `:120`, `:323`,
  `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:450`, and
  K2's forms at `docs/arcs/parts/crypto-primitives-K2.md:267-304`, which this
  SPEC already supersedes.
- E251's SPEC (`docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md`)
  is another lane's working-tree file. It spells no `St` today.

**Step 5's wait and size.** It needs `keccak-p` at `n24` and `n12`, which is
step 4, and the record writer and nibble printer, which come from steps 2 and
3 and step 1N's write route. All of these sit behind step 4, so "step 4 alone"
holds. Nothing of E249 comes before it, since E249 step 1 waits on this step
(E249 SPEC `:124`), so there is no cycle. S, about 30 fixture lines: at least
two states of 25 `Bits 64` constants and four record writes through a writer
that already exists. No row is the step's own; RT24's guard is the first to
read its output (`:216`).

**§4.** Check 7's row (`:234`), *Expected* (`:247-248`) and *Mutant* (`:253`)
agree with E249 §4: its rows and mutants, check 7 green after E249 step 4, and
no inverse mutant of E205's.

**Verdict: PASS.** No author-tier FLAG. `status: audited` stands for steps 1N
to 5, and step 1 is built. Step 5 is implement-ready behind step 4.

**Prior art.** No new fork. Every fix applies E249's audited grammar or the
arc's checks, and §7's search covers the name.

## 9. Revisit, 2026-10-15: the state's quantity and the permutation's allocation

**Trigger.** E244's SPEC re-audit,
`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:604-611`
(fix 5) and `:671-673` (owed). Step 4 stated no quantity for `keccak-p`'s
state, which E206 had already found (E206 SPEC `:71`). E205 held no allocation
row, and `crypto-primitives/K20` decision 7 sends that pin here
(`docs/arcs/parts/crypto-primitives-K20.md:209`). **Verdict: AMEND.** The
shape holds and two details were missing. Every correction is appended to the
line it corrects, `:47`, `:174`, `:186`, `:200`, `:203`, `:204`, `:248` and
`:300`, so no line from 1 to 593 moved.

**Probes.** Fifteen scratch files ran on the tracked `bin/chirality-bin` at
`ef2ff228` through `bin/chirality compile`, outside the tree. `St` is a
two-field `I64` record standing for `KeccakSt`, `Sq` a session holding it in a
quantity-1 field `(sq (1 s St))`, `kp` the permutation at quantity 1 and `kw`
the same body at ω. Each body is a two-arm case on `(w k Nr)` into a round loop
guarded `(<i i 24)`, and each round composes two steps.

| probe | the call | result |
|---|---|---|
| Q1 | the session's field binder to `kp`, E244's Spark | loads, exit 21 |
| Q2 | the same binder to `kw` | refused, "field binder usage mismatch" |
| Q3 | the binder's lanes rebuilt, then `kw` | loads, exit 21 |
| Q4a | `(kp n12 (s2 5 s))`, a quantity-1 step's result over the field binder | loads |
| Q4b | the same through `kw` | refused, "field binder usage mismatch" |
| Q4c | `(kw n12 (s2 5 s))` with `s` a quantity-1 parameter | refused, "linear binder usage mismatch" |
| Q4d | the same through `kp` | loads |
| Q4e, Q4f | `s` an ω parameter, through `kw` and through `kp` | both load |
| Q5 | one ω-bound state read, then passed to `kp` at `n24` and at `n12`, step 5's samples | loads, and equals `kw` |
| Q6 | one field binder passed to `kp` twice | refused, "field binder usage mismatch" |
| Q7 | a `kp` whose body uses its `s` twice | refused, "linear binder usage mismatch" |
| Q8 | a `kp` at quantity 1 calling ω steps on `s` | refused, "linear binder usage mismatch" |
| Q9 | `heap-allocated` across 1,000 and 2,000 calls | per call: `kp` on the field binder 592 B; rebuild and `kw` 616 B; ω-held, `kp` and `kw` each 576 B |

Q9 reads as follows. 576 B is the 24 step constructions of 24 B, `8(1 + 2)`
(`lib/lowering/x64/mach.chiral:517`). 16 B is the session's rebuild. The
rebuild that ω forces costs one more construction a call, 24 B here and 208 B
for `KeccakSt`. The quantity itself costs nothing. ⚑ *2026-10-15, re-audit (§10): Q9 ran at `n12`, twelve rounds of two steps, so 576 B is 24 constructions; the ω-held figures are one 1,000-call reading each.*

**The call.** Quantity 1, on three grounds.
1. *The callers' forms.* Quantity 1 admits every shape probed: a session's
   field (Q1), a quantity-1 parameter (Q4d), an `E251` result over either
   (Q4a), and an ω-bound state, taken again (Q4f, Q5). At ω the first three
   are refused (Q2, Q4b, Q4c). Q4b and Q4c also narrow E244's condition at
   `:530`: at ω, Spark on an `E251` result loads only if that call's own state
   is ω-bound, which E244's block loop provides (Q4e). The only route around
   the refusal is Q3's rebuild, 208 B a call.
2. *`E251`'s quantity 1.* Every def over the state map takes `(1 s KeccakSt)`
   (`E251` SPEC `:57`), so the map and the permutation share one signature
   over one state.
3. *The secret-bearing state's linearity.* E244's session and E206's entries
   hold the state at quantity 1 (E206 SPEC `:70`). A permutation at ω cannot
   take that state without a copy of its 25 lanes. At quantity 1 the chain
   holds through the permutation, and a second use is refused (Q6, Q7). The
   quantity binds the body and asks nothing of a caller holding ω, so the
   fixture, check 8's composition and E249's apply child, all ω-held, are
   unchanged.

Q8 carries the call down the module. A quantity-1 `keccak-p` cannot hand its
state to an ω `round` or step, so `round`, θ, ρ, π, χ and ι take the state at
quantity 1 (`:174`, `:186`, `:200`). Each cases the state once and rebuilds it
once, the forms Q1's steps took. A lane binder is unrestricted, so θ's
parities read each lane as often as they need. The mutants of §4 edit lanes,
constants and maps, and none of them reaches the state binder.

**The allocation row.** Step 4 holds A24 and A12 (`:203`). They are read as
E244's R5p reads the permutation (E244 SPEC `:137`), each pinned exact at
build with 0 as the stated target. The zero belongs to `emitted-speed/X1` to
`X3` under `K20`'s law. The prediction is 1,040 B a round, five constructions,
which gives `K20`'s 24,960 B at `n24`. The figure is unmeasured. M-A, one
extra construction a round, shows the rows read the delta. The rows land at
step 4 because step 5 adds no module code.

**Prior art.** The three published permutations pinned in this tree each take
the caller's one state and give it back, with no copy. XKCP updates it in
place through `KeccakP1600_plain8_state *` (HXXKCP:208, :223, :228, the pin
under FD-76). Jasmin rebinds the one name, `state = __keccakf1600_ref(state);`
(JADEKECCAKREF:101). HACL*'s spec maps value to value,
`let state_permute (s:state) : Tot state` (HACLSPECSHA3:89). Both of those are
pins under FD-139. None of them types a quantity, and quantity 1 is that shape
written in this tree's form. No `FD` row covers a linear or affine typing of a
permutation's state (a `grep` of `records/findings.md` for `linear type`,
`affine`, `uniqueness` and `&mut` found none). No source is leaned on past the
three pins, so no research is owed.

**Owed outside this file.**
- E206 SPEC `:71`: the permutation-call row's "unless `E205` step 4 declares
  its state parameter at quantity 1" is met (`:200`), so no permutation call
  rebuilds the 25 lanes.
- E244 SPEC `:530`: with `keccak-p` at quantity 1, Spark loads on a
  quantity-1 binder and on an `E251` result over one (Q1, Q4a, Q4d). Neither of
  the two conditions is needed, and no rebuild of the 25 lanes is on that
  path. Q4b and Q4c narrow that line's ω reading as above. R5p's per-call
  figure at `n12` is E205's A12 pin.
- `docs/arcs/parts/crypto-primitives-K20.md:209`: decision 7's pin is E205
  step 4's A24 and A12, and the prediction it carries is A24's.
- `E251`: nothing. Its defs are already at quantity 1.

## 10. SPEC re-audit, 2026-10-15: §9's quantity and allocation rows

**Scope.** `:174`, `:186`, `:200`, `:203-204`, `:248` and §9. **Verdict: PASS.**
Three fixes are appended to the lines they correct, `:200`, `:203` and `:633`,
so no line from 1 to 692 moved.

**Probes.** Six scratch files ran on the tracked `bin/chirality-bin`, last
changed at `e81a2950` and so the binary §9 used, through `bin/chirality
compile`, outside the tree. Each is written fresh: `KSt` is a 25-field `I64`
record standing for `KeccakSt`, `Sq` a session holding it at quantity 1, and five
steps each `(-> (1 s KSt) KSt)`, ι's beside a round index. Each step cases the
state once and rebuilds it once. The θ stand-in binds five column parities and
reads every lane twice, the ρ stand-in calls `rho-off` at literal coordinates,
and the ι stand-in places seven `rc-walk` bits at 0, 1, 3, 7, 15, 31 and 63, both
imported from `crypto/keccak-p`. `round`, the round loop and `kp` are all at
quantity 1.

| probe | the call | result |
|---|---|---|
| Q1′ | a session's field binder to `kp` at `n24`, the binder's lanes read inline | loads, exit 104 |
| Q5′ | one ω-bound state passed to `kp` at `n24` and at `n12` and then read | loads, two distinct outputs |
| Q8′ | a quantity-1 `kp` handing `s` to an ω step | refused, "linear binder usage mismatch" |
| QC | check 1's and check 8's fixture forms: a step's result let-bound and read twice, then θ, ρ, π and χ composed on an ω state and ι applied | loads, exit 0 |
| QA | `heap-allocated` around 100 and 200 chained `kp` calls on an ω state, at `n24` and at `n12` | 2,496,000 and 4,992,000 B at `n24`, 1,248,000 and 2,496,000 B at `n12`: 24,960 B and 12,480 B a call, with no fixed residue |
| QM | QA with `round` casing its result and rebuilding it, M-A | 29,952 B and 14,976 B a call, the outputs equal to QA's |

**The quantity-1 signature.** Q1′, Q5′ and Q8′ reproduce §9's Q1, Q5 and Q8.
QC shows check 1's per-step reads, check 8's four-step composition and step 5's
samples load with every step at quantity 1, since a step's `KeccakSt` result is
unrestricted. E249's apply child builds each state from words it parses and
passes it to `keccak-p`, the ω-held form of Q5′ (E249 SPEC step 4); E249's own
module never calls E205's steps, since its inverses run on `KiSt`. E251's defs
take and return the state at quantity 1 and do not call `keccak-p`; a caller
handing `keccak-p` an E251 result or a `KsOut` field is §9's Q4a or Q1. A
lane binder under a quantity-1 case is unrestricted, as θ's stand-in needs.
Fix 1: the round loop is a def of its own, and Q8 forces it to quantity 1;
`:200` now says so.

**A24 and A12.** The method holds: `heap-allocated` is `heapptr − heapbase`
(`lib/lowering/x64/mach.chiral:565-579`), `arena-grow` commits more of the reserved arena (`lib/lowering/tal/sys.chiral:166`)
and moves neither, and the bump pointer only advances, so the difference of two
readings is the bytes allocated between them. Chaining from an ω state leaves
nothing per run outside the calls, and QA's readings at N are exact multiples
of N. The prediction holds by form: each step allocates one `KeccakSt`, 208 B
(`mach.chiral:517`), θ's parities and ι's constant are words in registers, and
`rho-walk` and `rc-walk` recurse without a construction, so a round is 1,040 B.
Fix 2: the prediction assumes θ binds its parities and χ works lane-wise, and
`:203` names the 48 B a round a five-word parity product would add. Fix 3: a
per-call figure got by division hides a remainder, so `:203` has the judge
compare the difference against N times the pin. The pin form is `K20`'s
(`docs/arcs/parts/crypto-primitives-K20.md:205`), exact, with 0 the stated
target and either sign red. M-A changes no output, so its red set is A24 and
A12 alone; QM's deltas are 4,992 B and 2,496 B, 24 and 12 times 208 B.

**The mutant needles.** `edit` refuses a needle that does not match exactly one
line (`tools/test/gate-judge.sh:46-51`). Quantity 1 adds the text `(1 s
KeccakSt)` to each signature. Those lines carry their def's name, and no
mutant of steps 2 and 3 edits a signature or the state binder, so the change
leaves every needle's count as it was. The one case pattern each def opens
with is the same text in all five, and it was the same at ω; no mutant edits
it.

**Citations.** Every citation in scope opens on what it is cited for:
`lib/ports/process.port:36`, `mach.chiral:517`, E244 SPEC `:137`, `:530`,
`:604-611` and `:671-673`, E206 SPEC `:70-71`, E251 SPEC `:57`, `K20.md:205`
and `:209`, `docs/arcs/emitted-speed-arc.md:326-328`, HXXKCP:208, :223 and :228,
JADEKECCAKREF:101 and HACLSPECSHA3:89, the last three pinned under FD-139
(`records/findings.md:4525`).

**Prior art.** No new fork; §9's search stands.
